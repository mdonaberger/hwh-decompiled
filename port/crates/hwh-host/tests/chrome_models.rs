//! Wave-1 src2 chrome gates (ticket SRC2-GATES): the mock `ChromeHost`
//! over `hwh-host::chrome`'s MenuItem family (band 0x10c0). The far heap
//! the C stores its ctor fields into is the machine's [`Heap`]; the mock
//! hands out node handles in `FarAlloc` order over a pre-seeded heap, so
//! the allocation and the `dx:ax` field write-backs land in one heap the
//! gates read. The mock is emitted mechanically from the trait signature
//! (generator: /tmp/gen_mocks.py); law cites = src2 module + in-span offset.
#![allow(dead_code, clippy::type_complexity, clippy::too_many_arguments)]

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

use hwh_host::chrome::{ChromeHost, FieldRef, NodeRef};

/// The recording mock of `ChromeHost` (generator: /tmp/gen_mocks.py).
/// Every method pushes a canonical `name(args)` record, then hands out
/// its own scripted FIFO value, falling back to the type default (0 /
/// None / FarPtr(0); bool probes default true).
#[derive(Default)]
pub struct MockChromeHost {
    /// The ordered call log — one `name(args)` entry per extern.
    pub calls: Vec<String>,
    pub ret_alloc_copy: VecDeque<Option<NodeRef>>,
    pub ret_cache_load: VecDeque<Option<NodeRef>>,
    pub ret_count_of52: VecDeque<u16>,
    pub ret_dispatch_f0: VecDeque<u8>,
    pub ret_dispatch_f1: VecDeque<u8>,
    pub ret_dispatch_f2: VecDeque<u8>,
    pub ret_dispatch_f3: VecDeque<u8>,
    pub ret_dispatch_f5: VecDeque<u8>,
    pub ret_eh_release55: VecDeque<u16>,
    pub ret_entry_query: VecDeque<Option<NodeRef>>,
    pub ret_fmt_label10: VecDeque<u16>,
    pub ret_fwd14_attach: VecDeque<Option<NodeRef>>,
    pub ret_fwd14_big: VecDeque<bool>,
    pub ret_fwd14_open: VecDeque<Option<NodeRef>>,
    pub ret_fwd14_table: VecDeque<Option<NodeRef>>,
    pub ret_is_sep_ch10: VecDeque<bool>,
    pub ret_is_word_ch10: VecDeque<bool>,
    pub ret_item_slot48: VecDeque<bool>,
    pub ret_iter_first4: VecDeque<Option<NodeRef>>,
    pub ret_iter_next8: VecDeque<Option<NodeRef>>,
    pub ret_list_holder_at: VecDeque<u8>,
    pub ret_obj_drop: VecDeque<u16>,
    pub ret_ord10_get: VecDeque<u16>,
    pub ret_ord15_map: VecDeque<u16>,
    pub ret_ord24_get: VecDeque<Option<NodeRef>>,
    pub ret_ord2_find119e: VecDeque<Option<NodeRef>>,
    pub ret_ord2_get: VecDeque<Option<NodeRef>>,
    pub ret_ord40_has: VecDeque<bool>,
    pub ret_ord49_q: VecDeque<Option<NodeRef>>,
    pub ret_ord51_test: VecDeque<bool>,
    pub ret_ord5_cut: VecDeque<Option<NodeRef>>,
    pub ret_probe40: VecDeque<bool>,
    pub ret_probe51: VecDeque<bool>,
    pub ret_probe51e1e: VecDeque<bool>,
    pub ret_q346: VecDeque<i32>,
    pub ret_query_buf: VecDeque<bool>,
    pub ret_query_state: VecDeque<Option<NodeRef>>,
    pub ret_query_verify: VecDeque<bool>,
    pub ret_rec_fmt: VecDeque<u16>,
    pub ret_scan5: VecDeque<u16>,
    pub ret_scene_get2: VecDeque<Option<NodeRef>>,
    pub ret_span_iterate: VecDeque<bool>,
    pub ret_tally_free: VecDeque<u16>,
    pub ret_token_rec8_verify: VecDeque<bool>,
    pub ret_text_list_init: VecDeque<Option<NodeRef>>,
    pub ret_token_commit_entry3: VecDeque<Option<NodeRef>>,
    pub ret_token_commit_fetch28: VecDeque<Option<NodeRef>>,
    pub ret_token_commit_fetch_c: VecDeque<Option<NodeRef>>,
    pub ret_token_contains: VecDeque<bool>,
    pub ret_token_diff8: VecDeque<Option<NodeRef>>,
    pub ret_token_dispose_entry3: VecDeque<Option<NodeRef>>,
    pub ret_token_dispose_fetch_e: VecDeque<Option<NodeRef>>,
    pub ret_token_dispose_find2: VecDeque<Option<NodeRef>>,
    pub ret_token_drop_lookup: VecDeque<Option<NodeRef>>,
    pub ret_token_entry_a: VecDeque<Option<NodeRef>>,
    pub ret_token_eval_find: VecDeque<Option<NodeRef>>,
    pub ret_token_eval_query3: VecDeque<i32>,
    pub ret_token_eval_result2: VecDeque<Option<NodeRef>>,
    pub ret_token_menu_adjust: VecDeque<bool>,
    pub ret_token_menu_fetch: VecDeque<Option<NodeRef>>,
    pub ret_token_menu_iterate: VecDeque<bool>,
    pub ret_token_menu_measure: VecDeque<i32>,
    pub ret_token_menu_pair2: VecDeque<Option<NodeRef>>,
    pub ret_token_menu_probe: VecDeque<bool>,
    pub ret_token_menu_rect3: VecDeque<bool>,
    pub ret_token_menu_step: VecDeque<Option<NodeRef>>,
    pub ret_token_obj_open: VecDeque<u16>,
    pub ret_token_obj_query: VecDeque<bool>,
    pub ret_token_place: VecDeque<bool>,
    pub ret_token_popup_entry: VecDeque<bool>,
    pub ret_token_table_fetch: VecDeque<Option<NodeRef>>,
    pub ret_token_view_ok: VecDeque<bool>,
    pub ret_vt_at: VecDeque<u8>,
    pub ret_wvt_at10: VecDeque<i32>,
    /// The next node handle the mock hands out (FarAlloc order).
    pub node: NodeRef,
}

impl MockChromeHost {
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
impl ChromeHost for MockChromeHost {
fn far_alloc(&mut self, cb: u16) -> Option<NodeRef> {
    { self.node += 1; let n = self.node; self.push(&format!("far_alloc(cb={cb:#x}) -> node={n:#x}")); Some(n) }
}

fn far_free(&mut self, n: NodeRef) {
    self.push(&format!("far_free({n:#x})"));
}

fn alloc_copy(&mut self, cb: u16) -> Option<NodeRef> {
    self.push(&format!("alloc_copy({cb:#x})"));
    next(&mut self.ret_alloc_copy)
}

fn tally_free(&mut self, n: NodeRef, extra: u16) -> u16 {
    self.push(&format!("tally_free({n:#x}, {extra:#x})"));
    next(&mut self.ret_tally_free)
}

fn delete_obj(&mut self, n: NodeRef, flag: u16) {
    self.push(&format!("delete_obj({n:#x}, {flag:#x})"));
}

fn array_assert(&mut self, msg: u16) {
    self.push(&format!("array_assert({msg:#x})"));
}

fn menu_base_refresh(&mut self, mb: NodeRef) {
    self.push(&format!("menu_base_refresh({mb:#x})"));
}

fn menu_base_tick(&mut self, mb: NodeRef, a: u16) {
    self.push(&format!("menu_base_tick({mb:#x}, {a:#x})"));
}

fn menu_field2(&mut self, fld: FieldRef) {
    self.push(&format!("menu_field2({})", fmt_dbg(fld)));
}

fn menu_field1(&mut self, fld: FieldRef) {
    self.push(&format!("menu_field1({})", fmt_dbg(fld)));
}

fn menu_field1b(&mut self, fld: FieldRef, mb: NodeRef) {
    self.push(&format!("menu_field1b({}, {mb:#x})", fmt_dbg(fld)));
}

fn menu_field2b(&mut self, fld: FieldRef, mb: NodeRef) {
    self.push(&format!("menu_field2b({}, {mb:#x})", fmt_dbg(fld)));
}

fn menu_set_cell3(&mut self, fld: FieldRef, mb: NodeRef, en: u16) {
    self.push(&format!("menu_set_cell3({}, {mb:#x}, {en:#x})", fmt_dbg(fld)));
}

fn menu_set_cell(&mut self, fld: FieldRef, en: u16) {
    self.push(&format!("menu_set_cell({}, {en:#x})", fmt_dbg(fld)));
}

fn menu_set_cell2(&mut self, fld: FieldRef, en: u16) {
    self.push(&format!("menu_set_cell2({}, {en:#x})", fmt_dbg(fld)));
}

fn menu_fwd41(&mut self, a: NodeRef, b: i32) {
    self.push(&format!("menu_fwd41({a:#x}, {b:#x})"));
}

fn menu_base_init18d0(&mut self, node: NodeRef) {
    self.push(&format!("menu_base_init18d0({node:#x})"));
}

fn menu_base_cleanup191a(&mut self, node: NodeRef, flag: u16) {
    self.push(&format!("menu_base_cleanup191a({node:#x}, {flag:#x})"));
}

fn scene_get2(&mut self, h: Option<NodeRef>) -> Option<NodeRef> {
    self.push(&format!("scene_get2({})", fmt_dbg(h)));
    next(&mut self.ret_scene_get2)
}

fn scene_thing_new30(&mut self, p: NodeRef, tag: u16) {
    self.push(&format!("scene_thing_new30({p:#x}, {tag:#x})"));
}

fn prop_new9(&mut self, p: NodeRef, tag: u16) {
    self.push(&format!("prop_new9({p:#x}, {tag:#x})"));
}

fn cache_put(&mut self, p: NodeRef) {
    self.push(&format!("cache_put({p:#x})"));
}

fn obj_drop(&mut self, p: NodeRef, flag: u16) -> u16 {
    self.push(&format!("obj_drop({p:#x}, {flag:#x})"));
    next(&mut self.ret_obj_drop)
}

fn script_win_show(&mut self, w: Option<NodeRef>, mode: u16) {
    self.push(&format!("script_win_show({}, {mode:#x})", fmt_dbg(w)));
}

fn obj_free(&mut self, p: NodeRef) {
    self.push(&format!("obj_free({p:#x})"));
}

fn cache_load(&mut self, selfp: Option<NodeRef>, name: i32) -> Option<NodeRef> {
    self.push(&format!("cache_load({}, {name:#x})", fmt_dbg(selfp)));
    next(&mut self.ret_cache_load)
}

fn stage_abort(&mut self, st: NodeRef) {
    self.push(&format!("stage_abort({st:#x})"));
}

fn script_win_close(&mut self, w: Option<NodeRef>, mode: u16) {
    self.push(&format!("script_win_close({}, {mode:#x})", fmt_dbg(w)));
}

fn stage_init50(&mut self, p: NodeRef, tag: u16) {
    self.push(&format!("stage_init50({p:#x}, {tag:#x})"));
}

fn stage_init53(&mut self, p: NodeRef, tag: u16) {
    self.push(&format!("stage_init53({p:#x}, {tag:#x})"));
}

fn stage_loop(&mut self, st: NodeRef, on: u16) {
    self.push(&format!("stage_loop({st:#x}, {on:#x})"));
}

fn script_goto(&mut self, target: Option<NodeRef>, line: u16) {
    self.push(&format!("script_goto({}, {line:#x})", fmt_dbg(target)));
}

fn script_send(&mut self, p: NodeRef, arg: u16) {
    self.push(&format!("script_send({p:#x}, {arg:#x})"));
}

fn play_ping(&mut self, h: Option<NodeRef>) {
    self.push(&format!("play_ping({})", fmt_dbg(h)));
}

fn menu_ping44(&mut self, h: Option<NodeRef>) {
    self.push(&format!("menu_ping44({})", fmt_dbg(h)));
}

fn api_msg(&mut self, lit: u16, a: i32) {
    self.push(&format!("api_msg({lit:#x}, {a:#x})"));
}

fn api_help(&mut self, lit: u16, a: i32) {
    self.push(&format!("api_help({lit:#x}, {a:#x})"));
}

fn rec_fmt(&mut self, buf: NodeRef, fmt: u16, hi: u16, lo: u16, s: u16) -> u16 {
    self.push(&format!("rec_fmt({buf:#x}, {fmt:#x}, {hi:#x}, {lo:#x}, {s:#x})"));
    next(&mut self.ret_rec_fmt)
}

fn entry_init10(&mut self, fresh: NodeRef, entry: Option<NodeRef>) {
    self.push(&format!("entry_init10({fresh:#x}, {})", fmt_dbg(entry)));
}

fn entry_query(&mut self, obj: NodeRef, key: NodeRef) -> Option<NodeRef> {
    self.push(&format!("entry_query({obj:#x}, {key:#x})"));
    next(&mut self.ret_entry_query)
}

fn entry_release(&mut self, obj: NodeRef, flag: u16) {
    self.push(&format!("entry_release({obj:#x}, {flag:#x})"));
}

fn text_list_init(&mut self, buf: NodeRef, src: Option<NodeRef>) -> Option<NodeRef> {
    self.push(&format!("text_list_init({buf:#x}, {})", fmt_dbg(src)));
    next(&mut self.ret_text_list_init)
}

fn insert_line34(&mut self, l: NodeRef, idx: i32, src: NodeRef) {
    self.push(&format!("insert_line34({l:#x}, {idx:#x}, {src:#x})"));
}

fn append_char34(&mut self, l: NodeRef, ch: u8) {
    self.push(&format!("append_char34({l:#x}, {ch:#x})"));
}

fn xfer34(&mut self, dst: u16, src: NodeRef) {
    self.push(&format!("xfer34({dst:#x}, {src:#x})"));
}

fn ord34_end1(&mut self, buf: NodeRef) {
    self.push(&format!("ord34_end1({buf:#x})"));
}

fn grow34(&mut self, buf: NodeRef, cb: i32) {
    self.push(&format!("grow34({buf:#x}, {cb:#x})"));
}

fn flush34(&mut self, buf: NodeRef) {
    self.push(&format!("flush34({buf:#x})"));
}

fn sub_init12cc(&mut self, dst: NodeRef, idx: i32) {
    self.push(&format!("sub_init12cc({dst:#x}, {idx:#x})"));
}

fn ord26_add1ab7(&mut self, l: NodeRef, it: NodeRef) {
    self.push(&format!("ord26_add1ab7({l:#x}, {it:#x})"));
}

fn rec_init47eb(&mut self, src: NodeRef, dst: NodeRef) {
    self.push(&format!("rec_init47eb({src:#x}, {dst:#x})"));
}

fn ord2_find119e(&mut self, sel: NodeRef, step: i32, to: i32, from: i32) -> Option<NodeRef> {
    self.push(&format!("ord2_find119e({sel:#x}, {step:#x}, {to:#x}, {from:#x})"));
    next(&mut self.ret_ord2_find119e)
}

fn ord2_ins66(&mut self, sel: NodeRef, z1: i32, z2: i32, z3: i32, a: i32, b: i32, scratch: NodeRef) {
    self.push(&format!("ord2_ins66({sel:#x}, {z1:#x}, {z2:#x}, {z3:#x}, {a:#x}, {b:#x}, {scratch:#x})"));
}

fn ord2_set(&mut self, sel: NodeRef, v: i32) {
    self.push(&format!("ord2_set({sel:#x}, {v:#x})"));
}

fn ord2_get(&mut self, sel: NodeRef) -> Option<NodeRef> {
    self.push(&format!("ord2_get({sel:#x})"));
    next(&mut self.ret_ord2_get)
}

fn ord2_tail2(&mut self, q1: NodeRef, q2: NodeRef, sel: NodeRef) {
    self.push(&format!("ord2_tail2({q1:#x}, {q2:#x}, {sel:#x})"));
}

fn ord42_extents(&mut self, this: NodeRef, r0: &mut i32, r1: &mut i32) {
    self.push(&format!("ord42_extents({this:#x}, {}, {})", fmt_dbg(r0), fmt_dbg(r1)));
}

fn ord42_extents_at(&mut self, this: NodeRef, r0: FieldRef, r1: FieldRef) {
    self.push(&format!("ord42_extents_at({this:#x}, {}, {})", fmt_dbg(r0), fmt_dbg(r1)));
}

fn ord42_fill3(&mut self, r: Option<NodeRef>, zero: i32, this: NodeRef) {
    self.push(&format!("ord42_fill3({}, {zero:#x}, {this:#x})", fmt_dbg(r)));
}

fn ord42_move(&mut self, a: Option<NodeRef>, b: Option<NodeRef>, this: NodeRef) {
    self.push(&format!("ord42_move({}, {}, {this:#x})", fmt_dbg(a), fmt_dbg(b)));
}

fn ord24_get(&mut self, arr: FieldRef, i: i32) -> Option<NodeRef> {
    self.push(&format!("ord24_get({}, {i:#x})", fmt_dbg(arr)));
    next(&mut self.ret_ord24_get)
}

fn sync45(&mut self, this: NodeRef, item: Option<NodeRef>) {
    self.push(&format!("sync45({this:#x}, {})", fmt_dbg(item)));
}

fn gate45(&mut self, this: NodeRef, gate: u16) {
    self.push(&format!("gate45({this:#x}, {gate:#x})"));
}

fn set_pair324(&mut self, this: NodeRef, slot: FieldRef, item: NodeRef, z: i32, tag: i32) {
    self.push(&format!("set_pair324({this:#x}, {}, {item:#x}, {z:#x}, {tag:#x})", fmt_dbg(slot)));
}

fn pair_clear45(&mut self, this: NodeRef, slot: FieldRef) {
    self.push(&format!("pair_clear45({this:#x}, {})", fmt_dbg(slot)));
}

fn pair_apply45(&mut self, this: NodeRef, slot: FieldRef, gate: u16, siw: u16) {
    self.push(&format!("pair_apply45({this:#x}, {}, {gate:#x}, {siw:#x})", fmt_dbg(slot)));
}

fn probe40(&mut self, this: NodeRef) -> bool {
    self.push(&format!("probe40({this:#x})"));
    next_or(&mut self.ret_probe40, true)
}

fn ord40_has(&mut self, this: NodeRef) -> bool {
    self.push(&format!("ord40_has({this:#x})"));
    next_or(&mut self.ret_ord40_has, true)
}

fn ord40_gate6(&mut self, this: NodeRef) {
    self.push(&format!("ord40_gate6({this:#x})"));
}

fn q346(&mut self, this: NodeRef, r: i32, tag: i32, out: &mut i32) -> i32 {
    self.push(&format!("q346({this:#x}, {r:#x}, {tag:#x}, {})", fmt_dbg(out)));
    next(&mut self.ret_q346)
}

fn sync2f8(&mut self, this: NodeRef) {
    self.push(&format!("sync2f8({this:#x})"));
}

fn ord5_cut(&mut self, l: FieldRef, i: i32) -> Option<NodeRef> {
    self.push(&format!("ord5_cut({}, {i:#x})", fmt_dbg(l)));
    next(&mut self.ret_ord5_cut)
}

fn add5(&mut self, l: NodeRef, key: i32) {
    self.push(&format!("add5({l:#x}, {key:#x})"));
}

fn ord5_remove(&mut self, l: NodeRef, key: i32) {
    self.push(&format!("ord5_remove({l:#x}, {key:#x})"));
}

fn eh_release55(&mut self, obj: NodeRef, flag: u16) -> u16 {
    self.push(&format!("eh_release55({obj:#x}, {flag:#x})"));
    next(&mut self.ret_eh_release55)
}

fn relay10a0(&mut self, this: NodeRef, pair: Option<NodeRef>, sel: i32, id: u16, minus1: u16) {
    self.push(&format!("relay10a0({this:#x}, {}, {sel:#x}, {id:#x}, {minus1:#x})", fmt_dbg(pair)));
}

fn notify_2daa(&mut self, this: NodeRef) {
    self.push(&format!("notify_2daa({this:#x})"));
}

fn trio_reg55(&mut self) {
    self.push("trio_reg55()");
}

fn iter_first4(&mut self, it: NodeRef) -> Option<NodeRef> {
    self.push(&format!("iter_first4({it:#x})"));
    next(&mut self.ret_iter_first4)
}

fn iter_next8(&mut self, it: NodeRef) -> Option<NodeRef> {
    self.push(&format!("iter_next8({it:#x})"));
    next(&mut self.ret_iter_next8)
}

fn item_slot48(&mut self, item: NodeRef, it: NodeRef) -> bool {
    self.push(&format!("item_slot48({item:#x}, {it:#x})"));
    next_or(&mut self.ret_item_slot48, true)
}

fn fn4_slot(&mut self, obj: FieldRef) {
    self.push(&format!("fn4_slot({})", fmt_dbg(obj)));
}

fn rel0(&mut self, obj: NodeRef, flag: u16) {
    self.push(&format!("rel0({obj:#x}, {flag:#x})"));
}

fn wvt_at10(&mut self, it: NodeRef) -> i32 {
    self.push(&format!("wvt_at10({it:#x})"));
    next(&mut self.ret_wvt_at10)
}

fn wvt_add14(&mut self, it: NodeRef) {
    self.push(&format!("wvt_add14({it:#x})"));
}

fn wvt_put38(&mut self, it: NodeRef, sel: i32) {
    self.push(&format!("wvt_put38({it:#x}, {sel:#x})"));
}

fn vt_at(&mut self, list: NodeRef, idx: i32) -> u8 {
    self.push(&format!("vt_at({list:#x}, {idx:#x})"));
    next(&mut self.ret_vt_at)
}

fn list_holder_at(&mut self, list: NodeRef, idx: i32) -> u8 {
    self.push(&format!("list_holder_at({list:#x}, {idx:#x})"));
    next(&mut self.ret_list_holder_at)
}

fn ord51_ctor(&mut self, obj: NodeRef) {
    self.push(&format!("ord51_ctor({obj:#x})"));
}

fn ord53_build(&mut self, a: NodeRef, b: NodeRef, l1: i32, l2: i32, z: i32, fresh: NodeRef) {
    self.push(&format!("ord53_build({a:#x}, {b:#x}, {l1:#x}, {l2:#x}, {z:#x}, {fresh:#x})"));
}

fn ord52_build(&mut self, pair: NodeRef, item: NodeRef, fresh: NodeRef, v: i32) {
    self.push(&format!("ord52_build({pair:#x}, {item:#x}, {fresh:#x}, {v:#x})"));
}

fn ord52_build2(&mut self, a: NodeRef, b: NodeRef, l1: i32, l2: i32, fresh: NodeRef) {
    self.push(&format!("ord52_build2({a:#x}, {b:#x}, {l1:#x}, {l2:#x}, {fresh:#x})"));
}

fn ord51_test(&mut self, a: NodeRef, b: NodeRef) -> bool {
    self.push(&format!("ord51_test({a:#x}, {b:#x})"));
    next_or(&mut self.ret_ord51_test, true)
}

fn ord52_add(&mut self, fresh: NodeRef, z: i32, t: NodeRef, s1: i32, s2: i32, w: u16) {
    self.push(&format!("ord52_add({fresh:#x}, {z:#x}, {t:#x}, {s1:#x}, {s2:#x}, {w:#x})"));
}

fn probe51(&mut self, l: NodeRef) -> bool {
    self.push(&format!("probe51({l:#x})"));
    next_or(&mut self.ret_probe51, true)
}

fn probe51e1e(&mut self, it: NodeRef) -> bool {
    self.push(&format!("probe51e1e({it:#x})"));
    next_or(&mut self.ret_probe51e1e, true)
}

fn ol41_init(&mut self, obj: NodeRef) {
    self.push(&format!("ol41_init({obj:#x})"));
}

fn ol41_done(&mut self, obj: NodeRef, flag: u16) {
    self.push(&format!("ol41_done({obj:#x}, {flag:#x})"));
}

fn ol48_init(&mut self, obj: NodeRef) {
    self.push(&format!("ol48_init({obj:#x})"));
}

fn ol48_done(&mut self, obj: NodeRef, flag: u16) {
    self.push(&format!("ol48_done({obj:#x}, {flag:#x})"));
}

fn ord50_rel35b(&mut self, h: Option<NodeRef>, local: NodeRef) {
    self.push(&format!("ord50_rel35b({}, {local:#x})", fmt_dbg(h)));
}

fn add_remove94(&mut self, this: NodeRef, id: Option<NodeRef>, add: bool) {
    self.push(&format!("add_remove94({this:#x}, {}, {add})", fmt_dbg(id)));
}

fn rebuild2004(&mut self, this: NodeRef) {
    self.push(&format!("rebuild2004({this:#x})"));
}

fn gate_2401(&mut self, this: NodeRef, v: u8) {
    self.push(&format!("gate_2401({this:#x}, {v:#x})"));
}

fn gate_1e01(&mut self, this: NodeRef, mode: u16, v: u16) {
    self.push(&format!("gate_1e01({this:#x}, {mode:#x}, {v:#x})"));
}

fn apply_1eba(&mut self, item: Option<NodeRef>, this: NodeRef) {
    self.push(&format!("apply_1eba({}, {this:#x})", fmt_dbg(item)));
}

fn apply_1f6f(&mut self, item: Option<NodeRef>, this: NodeRef) {
    self.push(&format!("apply_1f6f({}, {this:#x})", fmt_dbg(item)));
}

fn scan_3365(&mut self, this: NodeRef) {
    self.push(&format!("scan_3365({this:#x})"));
}

fn write_eb6(&mut self, this: NodeRef) {
    self.push(&format!("write_eb6({this:#x})"));
}

fn scan_20d8(&mut self, this: NodeRef) {
    self.push(&format!("scan_20d8({this:#x})"));
}

fn anchor_f84(&mut self, this: NodeRef, sel: i32) {
    self.push(&format!("anchor_f84({this:#x}, {sel:#x})"));
}

fn writer39be(&mut self, this: NodeRef, r0: NodeRef, r1: NodeRef, a: i32, b: i32) {
    self.push(&format!("writer39be({this:#x}, {r0:#x}, {r1:#x}, {a:#x}, {b:#x})"));
}

fn ord50_sel(&mut self, w: Option<NodeRef>, id: i32, v: u16) {
    self.push(&format!("ord50_sel({}, {id:#x}, {v:#x})", fmt_dbg(w)));
}

fn ord50_mode(&mut self, w: Option<NodeRef>, a: u16, b: u16, c: u16) {
    self.push(&format!("ord50_mode({}, {a:#x}, {b:#x}, {c:#x})", fmt_dbg(w)));
}

fn ord10_get(&mut self) -> u16 {
    self.push("ord10_get()");
    next(&mut self.ret_ord10_get)
}

fn ord50_pos28(&mut self, w: Option<NodeRef>, pos28: Option<NodeRef>, n: u16) {
    self.push(&format!("ord50_pos28({}, {}, {n:#x})", fmt_dbg(w), fmt_dbg(pos28)));
}

fn ord15_map(&mut self, v: u8) -> u16 {
    self.push(&format!("ord15_map({v:#x})"));
    next(&mut self.ret_ord15_map)
}

fn ord50_wrap(&mut self, w: Option<NodeRef>, a: u16, b: u16, c: u16, d: u16, t: u16) {
    self.push(&format!("ord50_wrap({}, {a:#x}, {b:#x}, {c:#x}, {d:#x}, {t:#x})", fmt_dbg(w)));
}

fn err_fmt1(&mut self, buf: NodeRef) {
    self.push(&format!("err_fmt1({buf:#x})"));
}

fn err_fmt2(&mut self, msg: u16, zero: u16, buf: NodeRef) {
    self.push(&format!("err_fmt2({msg:#x}, {zero:#x}, {buf:#x})"));
}

fn fmt_label10(&mut self, src: FieldRef, a: i32, b: i32, msg: u16, w1: u16, w2: u16) -> u16 {
    self.push(&format!("fmt_label10({}, {a:#x}, {b:#x}, {msg:#x}, {w1:#x}, {w2:#x})", fmt_dbg(src)));
    next(&mut self.ret_fmt_label10)
}

fn tmp80_ctor(&mut self, obj: NodeRef, cb: i32) {
    self.push(&format!("tmp80_ctor({obj:#x}, {cb:#x})"));
}

fn tmp80_get(&mut self, obj: NodeRef) {
    self.push(&format!("tmp80_get({obj:#x})"));
}

fn tmp80_construct(&mut self, obj: NodeRef, a: NodeRef) {
    self.push(&format!("tmp80_construct({obj:#x}, {a:#x})"));
}

fn tmp80_release(&mut self, a: NodeRef, flag: u16, obj: NodeRef) {
    self.push(&format!("tmp80_release({a:#x}, {flag:#x}, {obj:#x})"));
}

fn scan5(&mut self, b1: &mut [u16; 2], b2: &mut [u16; 2], b3: &mut [u16; 2], b4: &mut [u16; 2], fmt: u16, src: NodeRef) -> u16 {
    self.push(&format!("scan5({}, {}, {}, {}, {fmt:#x}, {src:#x})", fmt_words(b1), fmt_words(b2), fmt_words(b3), fmt_words(b4)));
    next(&mut self.ret_scan5)
}

fn api_send54c(&mut self, d1: i32, d2: i32, kind: u16, id: u16, state: u16, msg: u16) {
    self.push(&format!("api_send54c({d1:#x}, {d2:#x}, {kind:#x}, {id:#x}, {state:#x}, {msg:#x})"));
}

fn proxy_init_n(&mut self, fresh: NodeRef) {
    self.push(&format!("proxy_init_n({fresh:#x})"));
}

fn res_proxy_load4(&mut self, fresh: NodeRef, flag: u8, ver: i32, id: u16) {
    self.push(&format!("res_proxy_load4({fresh:#x}, {flag:#x}, {ver:#x}, {id:#x})"));
}

fn res_proxy_store8(&mut self, fresh: NodeRef, data: i32) {
    self.push(&format!("res_proxy_store8({fresh:#x}, {data:#x})"));
}

fn load_proxy_load4(&mut self, fresh: NodeRef, parent: NodeRef) {
    self.push(&format!("load_proxy_load4({fresh:#x}, {parent:#x})"));
}

fn load_proxy_vt0c(&mut self, fresh: NodeRef, parent: NodeRef) {
    self.push(&format!("load_proxy_vt0c({fresh:#x}, {parent:#x})"));
}

fn res_release_vt8(&mut self, proxy: NodeRef, node: NodeRef) {
    self.push(&format!("res_release_vt8({proxy:#x}, {node:#x})"));
}

fn res_release_vt0c(&mut self, proxy: NodeRef, node: NodeRef) {
    self.push(&format!("res_release_vt0c({proxy:#x}, {node:#x})"));
}

fn buf_proxy_flush10(&mut self, proxy: NodeRef, node: NodeRef) {
    self.push(&format!("buf_proxy_flush10({proxy:#x}, {node:#x})"));
}

fn module_invalidate_driver(&mut self) {
    self.push("module_invalidate_driver()");
}

fn module_clear_driver(&mut self) {
    self.push("module_clear_driver()");
}

fn invalidate_entry(&mut self, a: u16, b: u16, c: u16, d: u16) {
    self.push(&format!("invalidate_entry({a:#x}, {b:#x}, {c:#x}, {d:#x})"));
}

fn dispatch_f0(&mut self, base: (u16, u16), slot: u16) -> u8 {
    self.push(&format!("dispatch_f0({}, {slot:#x})", fmt_dbg(base)));
    next(&mut self.ret_dispatch_f0)
}

fn dispatch_f1(&mut self, base: (u16, u16), slot: u16, p: i32) -> u8 {
    self.push(&format!("dispatch_f1({}, {slot:#x}, {p:#x})", fmt_dbg(base)));
    next(&mut self.ret_dispatch_f1)
}

fn dispatch_f2(&mut self, base: (u16, u16), slot: u16, p1: i32, p2: i32, a: u16, b: u16) -> u8 {
    self.push(&format!("dispatch_f2({}, {slot:#x}, {p1:#x}, {p2:#x}, {a:#x}, {b:#x})", fmt_dbg(base)));
    next(&mut self.ret_dispatch_f2)
}

fn dispatch_f3(&mut self, base: (u16, u16), slot: u16, a: u16, b: u16, c: u16) -> u8 {
    self.push(&format!("dispatch_f3({}, {slot:#x}, {a:#x}, {b:#x}, {c:#x})", fmt_dbg(base)));
    next(&mut self.ret_dispatch_f3)
}

fn dispatch_f5(&mut self, base: (u16, u16), slot: u16, b: u16) -> u8 {
    self.push(&format!("dispatch_f5({}, {slot:#x}, {b:#x})", fmt_dbg(base)));
    next(&mut self.ret_dispatch_f5)
}

fn token_table_fetch(&mut self, key: u16, off: u16, seg: u16) -> Option<NodeRef> {
    self.push(&format!("token_table_fetch({key:#x}, {off:#x}, {seg:#x})"));
    next(&mut self.ret_token_table_fetch)
}

fn token_view_ok(&mut self, view_pair: i32) -> bool {
    self.push(&format!("token_view_ok({view_pair:#x})"));
    next_or(&mut self.ret_token_view_ok, true)
}

fn token_tagged_call(&mut self, tag_hi: u16, tag_lo: u16, seg: u16, off: u16) {
    self.push(&format!("token_tagged_call({tag_hi:#x}, {tag_lo:#x}, {seg:#x}, {off:#x})"));
}

fn token_rec8_init(&mut self, dst: NodeRef, w0: u16, w1: u16) {
    self.push(&format!("token_rec8_init({dst:#x}, {w0:#x}, {w1:#x})"));
}
fn token_rec8_verify(&mut self, rec: NodeRef, view_pair: i32) -> bool {
    self.push(&format!("token_rec8_verify({rec:#x}, {view_pair:#x})"));
    next_or(&mut self.ret_token_rec8_verify, true)
}

fn token_eval_arm15(&mut self, si: u16, view_pt: NodeRef, z1: i32, z2: i32, tok_pair: i32, r_off: u16, r_seg: u16, a4: u16, a5: u16, out_a: NodeRef) {
    self.push(&format!("token_eval_arm15({si:#x}, {view_pt:#x}, {z1:#x}, {z2:#x}, {tok_pair:#x}, {r_off:#x}, {r_seg:#x}, {a4:#x}, {a5:#x}, {out_a:#x})"));
}

fn token_eval_arm10(&mut self, si: u16, di: u16, view_pt: NodeRef, r_off: u16, r_seg: u16, a4: u16, a5: u16, out_a: NodeRef) {
    self.push(&format!("token_eval_arm10({si:#x}, {di:#x}, {view_pt:#x}, {r_off:#x}, {r_seg:#x}, {a4:#x}, {a5:#x}, {out_a:#x})"));
}

fn token_eval_find(&mut self, obj: NodeRef, a1: u16) -> Option<NodeRef> {
    self.push(&format!("token_eval_find({obj:#x}, {a1:#x})"));
    next(&mut self.ret_token_eval_find)
}

fn token_obj_open(&mut self, obj: NodeRef) -> u16 {
    self.push(&format!("token_obj_open({obj:#x})"));
    next(&mut self.ret_token_obj_open)
}

fn token_obj_query(&mut self, obj: NodeRef, open: u16) -> bool {
    self.push(&format!("token_obj_query({obj:#x}, {open:#x})"));
    next_or(&mut self.ret_token_obj_query, true)
}

fn token_obj_ctor(&mut self, obj: NodeRef) {
    self.push(&format!("token_obj_ctor({obj:#x})"));
}

fn token_obj_term(&mut self, obj: NodeRef) {
    self.push(&format!("token_obj_term({obj:#x})"));
}

fn token_eval_result2(&mut self, word0: u16, out_a: i32) -> Option<NodeRef> {
    self.push(&format!("token_eval_result2({word0:#x}, {out_a:#x})"));
    next(&mut self.ret_token_eval_result2)
}

fn token_eval_query3(&mut self, out_a: i32, a1: u16) -> i32 {
    self.push(&format!("token_eval_query3({out_a:#x}, {a1:#x})"));
    next(&mut self.ret_token_eval_query3)
}

fn token_eval_arm3(&mut self, res_lo: u16, res_hi: u16, one: u16) {
    self.push(&format!("token_eval_arm3({res_lo:#x}, {res_hi:#x}, {one:#x})"));
}

fn token_commit_fetch28(&mut self, obj: NodeRef, si: u16) -> Option<NodeRef> {
    self.push(&format!("token_commit_fetch28({obj:#x}, {si:#x})"));
    next(&mut self.ret_token_commit_fetch28)
}

fn token_commit_entry8(&mut self, a2: u16, di: u16, view_pt: NodeRef, off28: u16, seg28: u16, a6: u16, a7: u16, out1c: NodeRef) {
    self.push(&format!("token_commit_entry8({a2:#x}, {di:#x}, {view_pt:#x}, {off28:#x}, {seg28:#x}, {a6:#x}, {a7:#x}, {out1c:#x})"));
}

fn token_commit_fetch_c(&mut self, a4: u16) -> Option<NodeRef> {
    self.push(&format!("token_commit_fetch_c({a4:#x})"));
    next(&mut self.ret_token_commit_fetch_c)
}

fn token_commit_entry3(&mut self, off2: u16, seg2: u16, view_pair: i32) -> Option<NodeRef> {
    self.push(&format!("token_commit_entry3({off2:#x}, {seg2:#x}, {view_pair:#x})"));
    next(&mut self.ret_token_commit_entry3)
}

fn token_commit_select(&mut self, si: u16, word0: u16) {
    self.push(&format!("token_commit_select({si:#x}, {word0:#x})"));
}

fn token_commit_select2(&mut self, si: u16, res: u16) {
    self.push(&format!("token_commit_select2({si:#x}, {res:#x})"));
}

fn token_commit_select3(&mut self, si: u16, out1c: i32) {
    self.push(&format!("token_commit_select3({si:#x}, {out1c:#x})"));
}

fn token_commit_release(&mut self, off2: u16, seg2: u16) {
    self.push(&format!("token_commit_release({off2:#x}, {seg2:#x})"));
}

fn token_dispose_find2(&mut self, obj: NodeRef, w14: u16) -> Option<NodeRef> {
    self.push(&format!("token_dispose_find2({obj:#x}, {w14:#x})"));
    next(&mut self.ret_token_dispose_find2)
}

fn token_dispose_arm10(&mut self, a4: u16, si: u16, view_pair: NodeRef, off28: u16, seg28: u16, w1a: u16, w18: u16, out_a: NodeRef) {
    self.push(&format!("token_dispose_arm10({a4:#x}, {si:#x}, {view_pair:#x}, {off28:#x}, {seg28:#x}, {w1a:#x}, {w18:#x}, {out_a:#x})"));
}

fn token_dispose_fetch_e(&mut self, a6: u16) -> Option<NodeRef> {
    self.push(&format!("token_dispose_fetch_e({a6:#x})"));
    next(&mut self.ret_token_dispose_fetch_e)
}

fn token_dispose_move2(&mut self, out_pt: NodeRef, v: i32) {
    self.push(&format!("token_dispose_move2({out_pt:#x}, {v:#x})"));
}

fn token_dispose_entry3(&mut self, off3: u16, seg3: u16, view_pair: i32) -> Option<NodeRef> {
    self.push(&format!("token_dispose_entry3({off3:#x}, {seg3:#x}, {view_pair:#x})"));
    next(&mut self.ret_token_dispose_entry3)
}

fn token_dispose_do4(&mut self, off: u16, seg: u16, out_a1: u16, out_a0: u16) {
    self.push(&format!("token_dispose_do4({off:#x}, {seg:#x}, {out_a1:#x}, {out_a0:#x})"));
}

fn token_dispose_do4b(&mut self, off: u16, seg: u16, w1a: u16, w18: u16) {
    self.push(&format!("token_dispose_do4b({off:#x}, {seg:#x}, {w1a:#x}, {w18:#x})"));
}

fn token_dispose_release(&mut self, off3: u16, seg3: u16) {
    self.push(&format!("token_dispose_release({off3:#x}, {seg3:#x})"));
}

fn token_drop_lookup(&mut self, key: u16) -> Option<NodeRef> {
    self.push(&format!("token_drop_lookup({key:#x})"));
    next(&mut self.ret_token_drop_lookup)
}

fn token_diff8(&mut self, a: NodeRef, b: NodeRef) -> Option<NodeRef> {
    self.push(&format!("token_diff8({a:#x}, {b:#x})"));
    next(&mut self.ret_token_diff8)
}

fn token_popup_entry(&mut self, res_off: u16, res_seg: u16, z1: i32, a: u16, c: u16, z2: i32, z3: i32, mode: i32, e: u16, ten: u16, twelve: u16, fourteen: u16, flag: u16, sixteen: u16, eighteen: u16) -> bool {
    self.push(&format!("token_popup_entry({res_off:#x}, {res_seg:#x}, {z1:#x}, {a:#x}, {c:#x}, {z2:#x}, {z3:#x}, {mode:#x}, {e:#x}, {ten:#x}, {twelve:#x}, {fourteen:#x}, {flag:#x}, {sixteen:#x}, {eighteen:#x})"));
    next_or(&mut self.ret_token_popup_entry, true)
}

fn token_pair_release(&mut self, off: u16, seg: u16) {
    self.push(&format!("token_pair_release({off:#x}, {seg:#x})"));
}

fn fwd14_open(&mut self) -> Option<NodeRef> {
    self.push("fwd14_open()");
    next(&mut self.ret_fwd14_open)
}

fn fwd14_attach(&mut self, res_off: u16, res_seg: u16, fp_off: u16, fp_seg: u16) -> Option<NodeRef> {
    self.push(&format!("fwd14_attach({res_off:#x}, {res_seg:#x}, {fp_off:#x}, {fp_seg:#x})"));
    next(&mut self.ret_fwd14_attach)
}

fn fwd14_table(&mut self, a: u16, off: u16, seg: u16) -> Option<NodeRef> {
    self.push(&format!("fwd14_table({a:#x}, {off:#x}, {seg:#x})"));
    next(&mut self.ret_fwd14_table)
}

fn fwd14_big(&mut self, res_off: u16, res_seg: u16, z_lo: u16, z_hi: u16, d: u16, e: u16, f: u16, g: u16, h: u16, i: u16, lg: i32, j: u16, k: u16, l: u16, m: u16, zero: u16, n: u16, o: u16) -> bool {
    self.push(&format!("fwd14_big({res_off:#x}, {res_seg:#x}, {z_lo:#x}, {z_hi:#x}, {d:#x}, {e:#x}, {f:#x}, {g:#x}, {h:#x}, {i:#x}, {lg:#x}, {j:#x}, {k:#x}, {l:#x}, {m:#x}, {zero:#x}, {n:#x}, {o:#x})"));
    next_or(&mut self.ret_fwd14_big, true)
}

fn fwd14_result(&mut self, off: u16, seg: u16) {
    self.push(&format!("fwd14_result({off:#x}, {seg:#x})"));
}

fn token_entry_a(&mut self, off: u16, seg: u16) -> Option<NodeRef> {
    self.push(&format!("token_entry_a({off:#x}, {seg:#x})"));
    next(&mut self.ret_token_entry_a)
}

fn token_entry_b(&mut self, a1: u16, p2: u16, p3: u16, w14: u16, w16: u16) {
    self.push(&format!("token_entry_b({a1:#x}, {p2:#x}, {p3:#x}, {w14:#x}, {w16:#x})"));
}

fn token_entry5(&mut self, a: u16, b: u16, c: u16, z1: u16, z2: u16) {
    self.push(&format!("token_entry5({a:#x}, {b:#x}, {c:#x}, {z1:#x}, {z2:#x})"));
}

fn token_entry7(&mut self, a: u16, b: u16, c: u16, d: u16, e: u16, z1: u16, z2: u16) {
    self.push(&format!("token_entry7({a:#x}, {b:#x}, {c:#x}, {d:#x}, {e:#x}, {z1:#x}, {z2:#x})"));
}

fn token_entry9(&mut self, a1: u16, a2: u16, z1: i32, z2: i32, v: i32, zlo: u16, zhi: u16, a3: u16, a4: u16) {
    self.push(&format!("token_entry9({a1:#x}, {a2:#x}, {z1:#x}, {z2:#x}, {v:#x}, {zlo:#x}, {zhi:#x}, {a3:#x}, {a4:#x})"));
}

fn token_contains(&mut self, inner: Option<NodeRef>, view_pair: i32) -> bool {
    self.push(&format!("token_contains({}, {view_pair:#x})", fmt_dbg(inner)));
    next_or(&mut self.ret_token_contains, true)
}

#[allow(clippy::type_complexity)]
fn token_place(&mut self, a7: i32, a8: u16, cur_off: u16, cur_seg: u16, view_pt: NodeRef, res_off: u16, res_seg: u16, a4: u16, a5: u16, a6: i32, off14: u16, seg14: u16, w16: u16, w18: u16, out_pt: NodeRef) -> bool {
    self.push(&format!("token_place({a7:#x}, {a8:#x}, {cur_off:#x}, {cur_seg:#x}, {view_pt:#x}, {res_off:#x}, {res_seg:#x}, {a4:#x}, {a5:#x}, {a6:#x}, {off14:#x}, {seg14:#x}, {w16:#x}, {w18:#x}, {out_pt:#x})"));
    next_or(&mut self.ret_token_place, true)
}

fn token_move_tagged(&mut self, pt: i32, id: u16) {
    self.push(&format!("token_move_tagged({pt:#x}, {id:#x})"));
}

fn token_nudge(&mut self, rec: NodeRef, dy: u16, dx: u16) {
    self.push(&format!("token_nudge({rec:#x}, {dy:#x}, {dx:#x})"));
}

fn span_iterate(&mut self) -> bool {
    self.push("span_iterate()");
    next_or(&mut self.ret_span_iterate, true)
}

fn span_fetch(&mut self, pt: NodeRef) {
    self.push(&format!("span_fetch({pt:#x})"));
}

fn token_menu_place_p(&mut self, off_p: u16, seg_p: u16, obj: NodeRef) {
    self.push(&format!("token_menu_place_p({off_p:#x}, {seg_p:#x}, {obj:#x})"));
}

fn token_menu_place12(&mut self, off12: u16, seg12: u16, obj: NodeRef) {
    self.push(&format!("token_menu_place12({off12:#x}, {seg12:#x}, {obj:#x})"));
}

fn token_menu_set70(&mut self, d2: u16, d4: u16, obj: NodeRef) {
    self.push(&format!("token_menu_set70({d2:#x}, {d4:#x}, {obj:#x})"));
}

fn token_menu_set_f6(&mut self, off: u16, seg: u16, obj: NodeRef) {
    self.push(&format!("token_menu_set_f6({off:#x}, {seg:#x}, {obj:#x})"));
}

fn token_menu_set104(&mut self, obj: NodeRef) {
    self.push(&format!("token_menu_set104({obj:#x})"));
}

fn token_menu_start12(&mut self, off_p: u16, seg_p: u16, cur: i32, rect: NodeRef) {
    self.push(&format!("token_menu_start12({off_p:#x}, {seg_p:#x}, {cur:#x}, {rect:#x})"));
}

fn token_menu_rect12(&mut self, off12: u16, seg12: u16, w1a: i32, rect: NodeRef) {
    self.push(&format!("token_menu_rect12({off12:#x}, {seg12:#x}, {w1a:#x}, {rect:#x})"));
}

fn token_menu_fetch(&mut self, d2: u16, d4: u16) -> Option<NodeRef> {
    self.push(&format!("token_menu_fetch({d2:#x}, {d4:#x})"));
    next(&mut self.ret_token_menu_fetch)
}

fn token_menu_pair2(&mut self, t16: Option<NodeRef>, d2: u16, d4: u16) -> Option<NodeRef> {
    self.push(&format!("token_menu_pair2({}, {d2:#x}, {d4:#x})", fmt_dbg(t16)));
    next(&mut self.ret_token_menu_pair2)
}

fn token_menu_measure(&mut self, h: NodeRef, rect: NodeRef) -> i32 {
    self.push(&format!("token_menu_measure({h:#x}, {rect:#x})"));
    next(&mut self.ret_token_menu_measure)
}

fn token_menu_delta(&mut self, rect: NodeRef, d1: u16, d2: u16) {
    self.push(&format!("token_menu_delta({rect:#x}, {d1:#x}, {d2:#x})"));
}

fn token_menu_advance(&mut self, d2: u16, d4: u16, off_p: u16, seg_p: u16, rect: NodeRef, a_off: u16, a_seg: u16) {
    self.push(&format!("token_menu_advance({d2:#x}, {d4:#x}, {off_p:#x}, {seg_p:#x}, {rect:#x}, {a_off:#x}, {a_seg:#x})"));
}

fn token_menu_mode7(&mut self) {
    self.push("token_menu_mode7()");
}

fn token_menu_mode2(&mut self) {
    self.push("token_menu_mode2()");
}

fn token_menu_iterate(&mut self) -> bool {
    self.push("token_menu_iterate()");
    next_or(&mut self.ret_token_menu_iterate, true)
}

fn token_menu_probe(&mut self) -> bool {
    self.push("token_menu_probe()");
    next_or(&mut self.ret_token_menu_probe, true)
}

fn token_menu_step(&mut self, off_e: u16, seg_e: u16) -> Option<NodeRef> {
    self.push(&format!("token_menu_step({off_e:#x}, {seg_e:#x})"));
    next(&mut self.ret_token_menu_step)
}

fn token_menu_adjust(&mut self, w16: u16, w18: u16, h: NodeRef) -> bool {
    self.push(&format!("token_menu_adjust({w16:#x}, {w18:#x}, {h:#x})"));
    next_or(&mut self.ret_token_menu_adjust, true)
}

fn token_menu_rect3(&mut self, x: NodeRef, y: NodeRef, z: NodeRef) -> bool {
    self.push(&format!("token_menu_rect3({x:#x}, {y:#x}, {z:#x})"));
    next_or(&mut self.ret_token_menu_rect3, true)
}

fn token_menu_pair_op(&mut self, d2: u16, d4: u16, seg16: u16, off16: u16, b: NodeRef, a: NodeRef) {
    self.push(&format!("token_menu_pair_op({d2:#x}, {d4:#x}, {seg16:#x}, {off16:#x}, {b:#x}, {a:#x})"));
}

fn token_menu_pair12a(&mut self, off16: u16, seg16: u16, off12: u16, seg12: u16, obj: NodeRef) {
    self.push(&format!("token_menu_pair12a({off16:#x}, {seg16:#x}, {off12:#x}, {seg12:#x}, {obj:#x})"));
}

fn token_menu_pair12b(&mut self, off16: u16, seg16: u16, a: NodeRef, b: NodeRef) {
    self.push(&format!("token_menu_pair12b({off16:#x}, {seg16:#x}, {a:#x}, {b:#x})"));
}

fn token_menu_finish(&mut self, off16: u16, seg16: u16, off_p: u16, seg_p: u16, r: NodeRef, c4: NodeRef) {
    self.push(&format!("token_menu_finish({off16:#x}, {seg16:#x}, {off_p:#x}, {seg_p:#x}, {r:#x}, {c4:#x})"));
}

fn token_menu_finish5(&mut self, off16: u16, seg16: u16, off_p: u16, seg_p: u16, r: NodeRef) {
    self.push(&format!("token_menu_finish5({off16:#x}, {seg16:#x}, {off_p:#x}, {seg_p:#x}, {r:#x})"));
}

fn token_menu_final(&mut self, rect: NodeRef) {
    self.push(&format!("token_menu_final({rect:#x})"));
}

fn query_state(&mut self, a: u16, b: u16) -> Option<NodeRef> {
    self.push(&format!("query_state({a:#x}, {b:#x})"));
    next(&mut self.ret_query_state)
}

fn query_pair(&mut self, r_off: u16, r_seg: u16, a1: u16, a2: u16) {
    self.push(&format!("query_pair({r_off:#x}, {r_seg:#x}, {a1:#x}, {a2:#x})"));
}

fn query_verify(&mut self, r1o: u16, r1s: u16, r2o: u16, r2s: u16, r3o: u16, r3s: u16) -> bool {
    self.push(&format!("query_verify({r1o:#x}, {r1s:#x}, {r2o:#x}, {r2s:#x}, {r3o:#x}, {r3s:#x})"));
    next_or(&mut self.ret_query_verify, true)
}

fn query_buf(&mut self, a1: u16, a2: u16, a3: u16, a4: u16, buf: NodeRef) -> bool {
    self.push(&format!("query_buf({a1:#x}, {a2:#x}, {a3:#x}, {a4:#x}, {buf:#x})"));
    next_or(&mut self.ret_query_buf, true)
}

fn query_commit(&mut self, r_off: u16, r_seg: u16, buf: NodeRef) {
    self.push(&format!("query_commit({r_off:#x}, {r_seg:#x}, {buf:#x})"));
}

fn query_fin(&mut self, r_off: u16, r_seg: u16) {
    self.push(&format!("query_fin({r_off:#x}, {r_seg:#x})"));
}

fn sort_verify(&mut self, v: NodeRef) {
    self.push(&format!("sort_verify({v:#x})"));
}

fn ord49_q(&mut self, p: NodeRef) -> Option<NodeRef> {
    self.push(&format!("ord49_q({p:#x})"));
    next(&mut self.ret_ord49_q)
}

fn count_of52(&mut self, w: u16) -> u16 {
    self.push(&format!("count_of52({w:#x})"));
    next(&mut self.ret_count_of52)
}

fn is_word_ch10(&mut self, c: u8) -> bool {
    self.push(&format!("is_word_ch10({c:#x})"));
    next_or(&mut self.ret_is_word_ch10, true)
}

fn is_sep_ch10(&mut self, c: u8) -> bool {
    self.push(&format!("is_sep_ch10({c:#x})"));
    next_or(&mut self.ret_is_sep_ch10, true)
}

fn far_free1(&mut self, p: NodeRef) {
    self.push(&format!("far_free1({p:#x})"));
}

fn far_free10(&mut self, p: NodeRef) {
    self.push(&format!("far_free10({p:#x})"));
}

fn delete1(&mut self, p: NodeRef) {
    self.push(&format!("delete1({p:#x})"));
}
}

// ===========================================================================
// THE GATES — band 0x10c0's MenuItem family. Assertions are the C's
// observables: node registration (the FarAlloc size + handle), the stamped
// cells, the field stores at the C's offsets, the gInstCount arithmetic,
// and the dtor call ORDER. Cites = src2 module + in-span offset.
// ===========================================================================
mod gates {
    use super::*;
    use hwh_host::chrome::{band_10c0::*, dgroup, Machine};

    /// The gates' machine: the mock hands out node handles in FarAlloc
    /// order, so the heap is pre-seeded with one slot per handle the mock
    /// will name (0x22 = the largest ctor size, SIZE_BUF).
    fn machine(host: MockChromeHost) -> Machine<MockChromeHost> {
        let mut m = Machine::new(host);
        for _ in 0..32 {
            m.heap.alloc(dgroup::SIZE_BUF);
        }
        m
    }

    /// MI025C @ 0x025c MenuItemBaseCtor: the null arm news 0x14 and runs
    /// MenuBaseInit18d0 (0x0288) BEFORE the stamp pair; +0xc = −1L, +8 = 0L,
    /// +4 = 0L; gInstCount += 1 (0x02c8). A non-null `this` skips the
    /// allocation and re-inits in place (for the same +1).
    #[test]
    fn menu_item_base_ctor_news_0x14_inits_the_base_then_stamps_and_bumps_ginstcount() {
        let mut m = machine(MockChromeHost::default());
        let n = MenuItemBaseCtor(&mut m, None).expect("FarAlloc(0x14)");
        assert_eq!(n, 1, "the node is the first FarAlloc handle");
        assert_eq!(m.host.hit("far_alloc", 0), "far_alloc(cb=0x14) -> node=0x1");
        assert_eq!(m.host.hit("menu_base_init18d0", 0), format!("menu_base_init18d0({n:#x})"));
        assert_eq!(m.heap.u16_at(n, 0), dgroup::STAMP_MENU_ITEM_BASE);
        assert_eq!(m.heap.u16_at(n, 2), 0);
        assert_eq!(m.heap.i32_at(n, 0xc), -1);
        assert_eq!((m.heap.i32_at(n, 8), m.heap.i32_at(n, 4)), (0, 0));
        assert_eq!(m.g.g_inst_count, 1);
        // The in-place arm: no second allocation, one more instance.
        let same = MenuItemBaseCtor(&mut m, Some(n)).unwrap();
        assert_eq!(same, n);
        assert_eq!(m.host.hits("far_alloc").len(), 1, "a live `this` is re-initialized");
        assert_eq!(m.g.g_inst_count, 2);
        assert_eq!(m.host.hits("menu_base_init18d0").len(), 2);
    }

    /// MI0331 @ 0x0331 MenuItemCtor: the null arm news 0x1c, chains the
    /// BASE ctor (0x035d — the push-cs near call: the 0x14/0x1a36 stamp pair
    /// lands and is then overwritten), restamps 0x1a2a, and pins [0x10] = 1,
    /// [4] = 0L, [8] = 0L, [0x18] = 0L (the owned sub-object cell MD03EF
    /// deletes), [0x12] = id (WORD), [0x14] = thing (LONG); gInstCount is
    /// bumped TWICE (0x02c8 base + 0x03bb derived).
    #[test]
    fn menu_item_ctor_chains_the_base_ctor_stamps_0x1a2a_and_pins_the_id_and_thing_cells() {
        let mut m = machine(MockChromeHost::default());
        let n = MenuItemCtor(&mut m, None, 0x1234, -7).expect("FarAlloc(0x1c)");
        assert_eq!(m.host.hit("far_alloc", 0), "far_alloc(cb=0x1c) -> node=0x1");
        // The base ctor ran on the DERIVED node (one allocation, not two).
        assert_eq!(m.host.hits("far_alloc").len(), 1);
        assert_eq!(m.host.hits("menu_base_init18d0").len(), 1);
        // The derived stamp overwrote the base's 0x1a36 (0x0373 after 0x029f).
        assert_eq!(m.heap.u16_at(n, 0), dgroup::STAMP_MENU_ITEM);
        assert_eq!(m.heap.u16_at(n, 2), 0);
        // The C's field stores, at the C's offsets.
        assert_eq!(m.heap.u16_at(n, 0x10), 1);
        assert_eq!(m.heap.i32_at(n, 4), 0);
        assert_eq!(m.heap.i32_at(n, 8), 0);
        assert_eq!(m.heap.i32_at(n, 0x18), 0, "the owned sub-object cell starts null");
        assert_eq!(m.heap.u16_at(n, 0x12), 0x1234, "[0x12] = id (0x03a8)");
        assert_eq!(m.heap.i32_at(n, 0x14), -7, "[0x14] = thing (0x03b2)");
        // The base ctor's +0xc = −1L survives the derived ctor.
        assert_eq!(m.heap.i32_at(n, 0xc), -1);
        assert_eq!(m.g.g_inst_count, 2, "base 0x02c8 + derived 0x03bb");
    }

    /// MI02D8 @ 0x02d8 MenuItemDtor: gInstCount −= 1 FIRST (0x02ed — so a
    /// null node still decrements); the base stamp pair is re-written;
    /// MenuBaseCleanup191a(node, 0) (0x0308); flag & 1 → FarFree (0x0318).
    #[test]
    fn menu_item_dtor_decrements_first_restamps_the_base_and_frees_only_on_flag1() {
        let mut m = machine(MockChromeHost::default());
        m.g.g_inst_count = 10;
        let n = MenuItemCtor(&mut m, None, 1, 2).unwrap();
        assert_eq!(m.g.g_inst_count, 12);
        MenuItemDtor(&mut m, Some(n), 1);
        assert_eq!(m.g.g_inst_count, 11);
        assert_eq!(m.heap.u16_at(n, 0), dgroup::STAMP_MENU_ITEM_BASE, "restamped 0x0303");
        assert_eq!(m.heap.u16_at(n, 2), 0, "restamped 0x02fd");
        assert_eq!(
            m.host.hit("menu_base_cleanup191a", 0),
            format!("menu_base_cleanup191a({n:#x}, 0x0)")
        );
        assert_eq!(m.host.hit("far_free", 0), format!("far_free({n:#x})"));
        // The C's FarFree is the mock's node release: the handle is gone.
        assert_eq!(m.host.hits("far_free").len(), 1, "flag & 1 → FarFree");
        // flag & 1 == 0 → the node stays live; the null arm only decrements.
        m.g.g_inst_count = 0;
        let n2 = MenuItemCtor(&mut m, Some(n), 0, 0).unwrap();
        MenuItemDtor(&mut m, Some(n2), 0);
        assert_eq!(m.host.hits("far_free").len(), 1, "flag & 1 == 0 → no second FarFree");
        assert_eq!(m.g.g_inst_count, 2 - 1);
        MenuItemDtor(&mut m, None, 1);
        assert_eq!(m.g.g_inst_count, 2 - 1 - 1, "the null arm still decrements");
    }

    /// MD03EF @ 0x03ef MenuItemDtorEx (the MCD1968 delete shape): counter
    /// −= 1 (0x0410) → restamp 0x1a2a → the owned [0x18] cell, when live,
    /// refunds `(WORD)TallyFree(e2, 0)` INTO gInstCount (0x045f — the WORD
    /// is SIGNED: 0xffff refunds −1) and is deleted through vtable slot 0
    /// with 3 (0x046a) → MenuItemDtor(node, 0) (the base restamp + cleanup)
    /// → flag & 1 → FarFree.
    #[test]
    fn menu_item_dtor_ex_refunds_the_owned_cell_tally_and_deletes_it_through_slot0_with_3() {
        let mut m = machine(MockChromeHost::default());
        m.g.g_inst_count = 10;
        let n = MenuItemCtor(&mut m, None, 9, -3).unwrap();
        assert_eq!(m.g.g_inst_count, 12);
        // The owned sub-object cell MD03EF deletes (node 5, armed by hand).
        m.heap.set_far_at(n, 0x18, Some(5));
        m.host.ret_tally_free.push_back(6);
        MenuItemDtorEx(&mut m, Some(n), 1);
        // 12 − 1 (0x0410) + 6 (0x045f) − 1 (the chained MenuItemDtor).
        assert_eq!(m.g.g_inst_count, 12 - 1 + 6 - 1);
        assert_eq!(m.heap.u16_at(n, 0), dgroup::STAMP_MENU_ITEM_BASE, "the dtor's restamp");
        assert_eq!(
            m.host.seq(),
            vec![
                "far_alloc(cb=0x1c) -> node=0x1".to_string(),
                "menu_base_init18d0(0x1)".to_string(),
                "tally_free(0x5, 0x0)".to_string(),
                "delete_obj(0x5, 0x3)".to_string(),
                "menu_base_cleanup191a(0x1, 0x0)".to_string(),
                "far_free(0x1)".to_string(),
            ]
        );
        assert_eq!(m.host.hits("far_free"), vec!["far_free(0x1)"], "flag & 1 → FarFree");
    }

    /// MD03EF's refund law is the (WORD) SIGNED add: 0xffff refunds −1; an
    /// empty [0x18] cell skips BOTH the refund and the deleting vcall.
    #[test]
    fn menu_item_dtor_ex_signed_word_refund_and_the_empty_owned_cell_arm() {
        let mut m = machine(MockChromeHost::default());
        let n = MenuItemCtor(&mut m, None, 0, 0).unwrap();
        m.g.g_inst_count = 0;
        m.heap.set_far_at(n, 0x18, Some(7));
        m.host.ret_tally_free.push_back(0xffff);
        MenuItemDtorEx(&mut m, Some(n), 0);
        assert_eq!(m.g.g_inst_count, -1 + (-1) - 1, "the WORD refund 0xffff = −1");
        assert_eq!(m.host.hits("delete_obj"), vec!["delete_obj(0x7, 0x3)"]);
        assert!(m.host.hits("far_free").is_empty(), "flag & 1 == 0 → no FarFree");
        // The empty arm.
        let n2 = MenuItemCtor(&mut m, None, 0, 0).unwrap();
        let before = m.host.calls.len();
        MenuItemDtorEx(&mut m, Some(n2), 0);
        assert_eq!(
            m.host.seq()[before..],
            ["menu_base_cleanup191a(0x2, 0x0)"],
            "no owned cell → no TallyFree, no deleting vcall"
        );
    }

    /// The ctor/dtor round trip: the MenuItem family registers ONE node per
    /// ctor (the C's `new` result is the caller's handle) and releases it
    /// exactly once, and gInstCount nets to zero across the pair.
    #[test]
    fn menu_item_ctor_dtor_round_trip_nets_the_instance_counter_and_the_node_registration() {
        let mut m = machine(MockChromeHost::default());
        let n = MenuItemCtor(&mut m, None, 0x21, 0x99).unwrap();
        assert_eq!(n, 1, "the ctor registers node 1");
        MenuItemDtorEx(&mut m, Some(n), 1);
        assert_eq!(m.g.g_inst_count, 0, "+2 ctor, −2 for the dtor pair");
        assert_eq!(m.host.hits("far_alloc").len(), 1);
        assert_eq!(m.host.hits("far_free").len(), 1);
        assert_eq!(m.host.hits("menu_base_init18d0").len(), 1);
        assert_eq!(m.host.hits("menu_base_cleanup191a").len(), 1);
        assert_eq!(m.host.hits("far_free"), vec!["far_free(0x1)"], "unregistered once");
    }
}

// ===========================================================================
// MC3A0.CPP gates (ticket MC3A0-1058): the token family (HH16 seg 12,
// gid 0x1058) over `hwh-host::chrome::band_1058`. Cites = MC3A0 in-span
// byte offsets.
// ===========================================================================
mod mc3a0_gates {
    use super::*;
    use hwh_host::chrome::band_1058::*;
    use hwh_host::chrome::Machine;

    fn machine(host: MockChromeHost) -> Machine<MockChromeHost> {
        let mut m = Machine::new(host);
        for _ in 0..160 {
            m.heap.alloc(0x40);
        }
        m
    }

    /// TokenSwap @ 0x03a0: swap the [0x1316] cell, return the old.
    #[test]
    fn token_swap_swaps_g_token_off_and_returns_the_old_03b2() {
        let mut m = machine(MockChromeHost::default());
        m.g.g_token_off = 0x1111;
        let old = TokenSwap(&mut m, 0x2222);
        assert_eq!(old, 0x1111, "0x03b2: old = gTokenOff");
        assert_eq!(m.g.g_token_off, 0x2222, "0x03bd: gTokenOff = w");
    }

    /// TokenInit2 @ 0x03c8: entry A (off, seg) result discarded (0x03f1),
    /// then entry B with (r->[0], p2, p3, tok+0x16, tok+0x14).
    #[test]
    fn token_init2_calls_entry_a_then_entry_b_with_the_0xc_dword_and_field_words_03ec_040e() {
        let mut m = machine(MockChromeHost::default());
        let tok = m.heap.alloc(0x20).unwrap();
        m.heap.set_i32_at(tok, 0xc, 0x0000_00aa); // r dword
        m.heap.set_u16_at(tok, 0x14, 0x1414);
        m.heap.set_u16_at(tok, 0x16, 0x1616);
        let tf = tok as u16;
        let ts = (tok >> 16) as u16;
        TokenInit2(&mut m, Some(tok), 0x7777, 0x8888);
        assert_eq!(m.host.hit("token_entry_a", 0), format!("token_entry_a({tf:#x}, {ts:#x})"), "0x03ec (off, seg)");
        assert_eq!(
            m.host.hit("token_entry_b", 0),
            "token_entry_b(0xaa, 0x7777, 0x8888, 0x1616, 0x1414)",
            "0x040e: (r->[0], p2, p3, tok+0x16, tok+0x14)"
        );
    }

    /// TokenFwd3 @ 0x041d: (a, b, c, 0, 0) — zeros are the LAST args.
    #[test]
    fn token_fwd3_pushes_the_two_literal_zeros_last_042e() {
        let mut m = machine(MockChromeHost::default());
        TokenFwd3(&mut m, 1, 2, 3);
        assert_eq!(m.host.hit("token_entry5", 0), "token_entry5(0x1, 0x2, 0x3, 0x0, 0x0)");
    }

    /// TokenFwd5 @ 0x068c: (a..e, 0, 0).
    #[test]
    fn token_fwd5_pushes_the_two_literal_zeros_last_069d() {
        let mut m = machine(MockChromeHost::default());
        TokenFwd5(&mut m, 1, 2, 3, 4, 5);
        assert_eq!(m.host.hit("token_entry7", 0), "token_entry7(0x1, 0x2, 0x3, 0x4, 0x5, 0x0, 0x0)");
    }

    /// TokenFwd7 @ 0x0a8d: v = the [0x131c] dword (0x0a9f), entry9(a1, a2,
    /// 0L, 0L, v, z.lo, z.hi, a3, a4).
    #[test]
    fn token_fwd7_loads_the_131c_dword_and_splits_z_into_word_halves_0a9f() {
        let mut m = machine(MockChromeHost::default());
        m.g.ptr131c = 0x7777_3333;
        TokenFwd7(&mut m, 0x11, 0x22, 0x0000_bbaa, 0x44, 0x55);
        assert_eq!(
            m.host.hit("token_entry9", 0),
            "token_entry9(0x11, 0x22, 0x0, 0x0, 0x77773333, 0xbbaa, 0x0, 0x44, 0x55)"
        );
    }

    /// TokenFwd3b @ 0x0ad2: near-calls Fwd7 with (a1, a2, 0L, a3, a4).
    #[test]
    fn token_fwd3b_forwards_with_a_long_zero_z_0af3() {
        let mut m = machine(MockChromeHost::default());
        m.g.ptr131c = 0x1234;
        TokenFwd3b(&mut m, 1, 2, 3, 4);
        assert_eq!(
            m.host.hit("token_entry9", 0),
            "token_entry9(0x1, 0x2, 0x0, 0x0, 0x1234, 0x0, 0x0, 0x3, 0x4)"
        );
    }

    /// TokenEval di==0 arm @ 0x04b7-0x04e4: arm15 with the tokPair dword
    /// by value, then the si fetch + the half/2 view subtracts.
    #[test]
    fn token_eval_di0_arm_runs_arm15_then_the_si_fetch_and_half_scale_04bb_05d0() {
        let mut m = machine(MockChromeHost::default());
        m.g.token1318 = 0x5555_1111;
        m.g.view62ea = 0x0000_2000;
        m.g.table631a = (0xaaa, 0xbbb);
        m.g.flag_2b5e = 0; // the result2 arm 0x05e8
        m.host.ret_token_obj_query.push_back(false); // past the open/query gate 0x0493
        m.host.ret_token_eval_find.push_back(Some(9));
        m.heap.set_i32_at(9, 0xc, 8); // half/2 = 4
        m.heap.set_i32_at(9, 0x10, 12); // half/2 = 6
        m.host.ret_token_table_fetch.push_back(Some(10)); // 0x0567 si fetch
        m.heap.set_far_at(10, 2, Some(11));
        m.heap.set_u16_at(11, 0, 0x40);
        m.heap.set_u16_at(11, 2, 0x80);
        m.host.ret_token_eval_result2.push_back(Some(12));
        m.heap.set_u16_at(12, 8, 0xbeef);
        let res = TokenEval(&mut m, 0x01, 0x00, 0x00, 0x04, 0x05); // di = a3 = 0 -> arm15
        let names = m.host.names();
        assert!(names.contains(&"token_eval_arm15"), "0x04dc arm15 ran: {names:?}");
        assert!(names.contains(&"token_table_fetch"), "0x0567 si fetch ran");
        assert!(names.contains(&"token_rec8_init"), "0x057e rec8 init ran");
        assert!(names.contains(&"token_rec8_verify"), "0x05d8 verify ran");
        assert!(names.contains(&"token_eval_result2"), "0x05f9 result2 ran (flag_2b5e==0)");
        assert_eq!(res, 0xbeef, "0x060c res = es:[bx+8]");
        assert_eq!(m.host.hits("token_obj_term").len(), 3, "0x0659/0x0666/0x0673 exit run");
    }

    /// TokenEval di!=0 arm @ 0x0502-0x055b: arm10 + the di fetch + verify.
    #[test]
    fn token_eval_di_ne0_arm_runs_arm10_then_verify_0502() {
        let mut m = machine(MockChromeHost::default());
        m.g.view62ea = 0x1000;
        m.g.table631a = (0xaaa, 0xbbb);
        m.host.ret_token_obj_query.push_back(false);
        m.host.ret_token_eval_find.push_back(Some(9));
        m.heap.set_i32_at(9, 0xc, 0);
        m.heap.set_i32_at(9, 0x10, 0);
        m.host.ret_token_table_fetch.push_back(Some(10)); // 0x050a di fetch
        m.host.ret_token_table_fetch.push_back(Some(10)); // 0x0567 si fetch
        m.heap.set_far_at(10, 2, Some(11));
        m.heap.set_u16_at(11, 0, 1);
        m.heap.set_u16_at(11, 2, 2);
        m.host.ret_token_rec8_verify.push_back(false); // 0x0549 -> flag=1
        m.host.ret_token_rec8_verify.push_back(true); // 0x05d8 -> pass
        m.g.flag_2b5e = 0;
        m.host.ret_token_eval_result2.push_back(Some(12));
        m.heap.set_u16_at(12, 8, 0x777);
        let res = TokenEval(&mut m, 0x01, 0x05, 0x07, 0x04, 0x05);
        assert!(m.host.names().contains(&"token_eval_arm10"), "0x0502 arm10 ran");
        let f = m.host.hits("token_table_fetch");
        assert_eq!(f.len(), 2, "0x050a di fetch + 0x0567 si fetch");
        assert_eq!(f[0], "token_table_fetch(0x7, 0xaaa, 0xbbb)", "0x050a key=di");
        assert_eq!(f[1], "token_table_fetch(0x5, 0xaaa, 0xbbb)", "0x0567 key=si");
        assert_eq!(res, 0x777);
    }

    /// TokenEval query3 arm @ 0x0615-0x0656: flag_2b5e != 0, q3 != 0 ->
    /// arm3(resLw[0], resLw[1], 1).
    #[test]
    fn token_eval_query3_arm_runs_arm3_with_one_0649() {
        let mut m = machine(MockChromeHost::default());
        m.g.view62ea = 0x1000;
        m.g.table631a = (0xaaa, 0xbbb);
        m.g.flag_2b5e = 1; // 0x05e8 -> query3 arm
        m.host.ret_token_obj_query.push_back(false);
        m.host.ret_token_eval_find.push_back(Some(9));
        m.heap.set_i32_at(9, 0xc, 0);
        m.heap.set_i32_at(9, 0x10, 0);
        m.host.ret_token_table_fetch.push_back(Some(10));
        m.heap.set_far_at(10, 2, Some(11));
        m.heap.set_u16_at(11, 0, 1);
        m.heap.set_u16_at(11, 2, 2);
        m.host.ret_token_rec8_verify.push_back(true);
        m.host.ret_token_eval_query3.push_back(0x0002_0001); // resLw != 0
        let res = TokenEval(&mut m, 0x01, 0x05, 0x00, 0x04, 0x05);
        assert_eq!(m.host.hit("token_eval_arm3", 0), "token_eval_arm3(0x1, 0x2, 0x1)", "0x0649: (resLw[0], resLw[1], 1)");
        assert_eq!(res, 0, "0x0680 res stays 0 on the arm3 path");
    }

    /// TokenCommit early arm @ 0x06db: a4==0 -> TokenEval forward, return 0.
    #[test]
    fn token_commit_a4_zero_forwards_to_token_eval_and_returns_0_06db() {
        let mut m = machine(MockChromeHost::default());
        m.host.ret_token_obj_query.push_back(false); // let the forwarded Eval past the open/query gate
        let res = TokenCommit(&mut m, 0x11, 0x22, 0x33, 0x00, 0x55, 0x66, 0x77);
        assert_eq!(res, 0, "0x06f3 return res=0");
        let names = m.host.names();
        assert!(names.contains(&"token_obj_ctor"), "the forwarded TokenEval ran: {names:?}");
        assert!(names.contains(&"token_eval_find"));
    }

    /// TokenCommit main path @ 0x07b6-0x0838: the select + release ladder.
    #[test]
    fn token_commit_main_path_select_release_ladder_07b6_0838() {
        let mut m = machine(MockChromeHost::default());
        m.g.view62ea = 0x1000;
        m.g.table631a = (0xaaa, 0xbbb);
        m.host.ret_token_obj_query.push_back(false);
        m.host.ret_token_commit_fetch28.push_back(Some(20));
        m.host.ret_token_commit_fetch_c.push_back(Some(21));
        m.host.ret_token_commit_entry3.push_back(Some(22)); // rec2 != 0 -> select + res
        m.heap.set_u16_at(22, 0, 0x4242);
        let res = TokenCommit(&mut m, 0x11, 0x22, 0x00, 0x09, 0x55, 0x66, 0x77);
        let names = m.host.names();
        let i8 = names.iter().position(|&n| n == "token_commit_entry8").unwrap();
        let ic = names.iter().position(|&n| n == "token_commit_fetch_c").unwrap();
        let ie = names.iter().position(|&n| n == "token_commit_entry3").unwrap();
        let is = names.iter().position(|&n| n == "token_commit_select").unwrap();
        let ir = names.iter().position(|&n| n == "token_commit_release").unwrap();
        assert!(i8 < ic && ic < ie && ie < is && is < ir, "0x075b < 0x07bf < 0x07d7 < 0x07ec < 0x082d: {names:?}");
        assert_eq!(res, 0x4242, "0x07fb res = *(WORD far *)rec");
        assert_eq!(m.host.hits("token_obj_term").len(), 3, "0x083b/0x0848/0x0855 the doubled &obj4e");
    }

    /// TokenDispose @ 0x086e: the a6==0 arm near-calls TokenEval and
    /// returns di=0 (0x08d6-0x08f0); the viewOk/tagged preamble ran first.
    #[test]
    fn token_dispose_a6_zero_tagged_call_then_eval_forward_08c2_08f0() {
        let mut m = machine(MockChromeHost::default());
        m.g.view62ea = 0x1000;
        m.host.ret_token_obj_query.push_back(false); // past the Eval open/query gate
        let rec = m.heap.alloc(0x30).unwrap();
        let w14p = m.heap.alloc(4).unwrap();
        m.heap.set_far_at(rec, 0x14, Some(w14p));
        m.heap.set_u16_at(rec, 0x1a, 0x1a);
        m.heap.set_u16_at(rec, 0x18, 0x18);
        let di = TokenDispose(&mut m, Some(rec), 0x04, 0x05, 0x00, 0x07);
        assert_eq!(di, 0, "0x08f0 return di=0");
        let t = m.host.hits("token_tagged_call");
        assert_eq!(t.len(), 1, "0x08c2 the tagged call ran once");
        assert_eq!(
            t[0],
            format!("token_tagged_call(0xfe20, 0xfd80, {:#x}, {:#x})", (rec >> 16) as u16, rec as u16),
            "0x08c2 (0xfe20, 0xfd80, seg, off)"
        );
        assert!(m.host.names().contains(&"token_eval_find"), "0x08dc the near TokenEval ran");
    }

    /// TokenDispose viewOk gate @ 0x08b0: view fails -> return 0 BEFORE
    /// the tagged call.
    #[test]
    fn token_dispose_view_ok_gate_returns_before_the_tagged_call_08b0() {
        let mut m = machine(MockChromeHost::default());
        m.host.ret_token_view_ok.push_back(false);
        let rec = m.heap.alloc(0x30).unwrap();
        let di = TokenDispose(&mut m, Some(rec), 1, 2, 3, 4);
        assert_eq!(di, 0);
        assert_eq!(m.host.hits("token_tagged_call").len(), 0, "0x08b0 short-circuits before 0x08c2");
        assert_eq!(m.host.names(), vec!["token_view_ok"]);
    }

    /// TokenRaise @ 0x0afd: si!=0, hasCur=0, hasPost=1 -> tokenMoveTagged.
    #[test]
    fn token_raise_move_tagged_arm_0c39() {
        let mut m = machine(MockChromeHost::default());
        m.g.view62ea = 0x1000;
        m.g.table631a = (0xaaa, 0xbbb);
        let rec = m.heap.alloc(0x30).unwrap();
        let rp = m.heap.alloc(0x20).unwrap();
        m.heap.set_far_at(rec, 0x14, Some(rp));
        m.heap.set_u16_at(rec, 0x2c, 0); // cur = 0:0 0x0b4c
        m.heap.set_u16_at(rp, 0, 0x99); // recPair->[0] the move id
        m.host.ret_token_table_fetch.push_back(Some(30)); // cur
        m.heap.set_far_at(30, 2, Some(31)); // contains inner
        m.host.ret_token_contains.push_back(true); // hasPost = 1 (0x0ba9)
        m.host.ret_token_place.push_back(true); // done = 1 (0x0bfd)
        m.host.ret_token_contains.push_back(false); // hasCur = 0 (0x0c22)
        let r = TokenRaise(&mut m, Some(rec), 0x50, 0x60, 1, 2, 0, 0, 8, 9);
        assert_eq!(r, 1, "0x0c71 done from place");
        assert_eq!(m.host.hits("token_move_tagged").len(), 1, "0x0c39 hasPost && !hasCur -> moveTagged");
        assert_eq!(m.host.hits("token_nudge").len(), 0);
        assert_eq!(m.host.hits("token_tagged_call").len(), 1, "0x0bb4");
    }

    /// TokenRaise nudge arm @ 0x0c4d: si==0 -> hasPost=0, hasCur=0 -> nudge.
    #[test]
    fn token_raise_nudge_arm_0c4d_0c69() {
        let mut m = machine(MockChromeHost::default());
        m.g.view62ea = 0x1000;
        let rec = m.heap.alloc(0x30).unwrap();
        let rp = m.heap.alloc(0x20).unwrap();
        m.heap.set_far_at(rec, 0x14, Some(rp));
        m.heap.set_u16_at(rec, 0x2c, 0);
        m.heap.set_u16_at(rp, 0x16, 0x10); // dy base
        m.heap.set_u16_at(rp, 0x14, 0x20); // dx base
        m.host.ret_token_place.push_back(true);
        let r = TokenRaise(&mut m, Some(rec), 0x50, 0x60, 1, 2, 0, 0, 8, 0); // si = a9 = 0
        assert_eq!(r, 1);
        assert_eq!(m.host.hits("token_move_tagged").len(), 0);
        assert_eq!(m.host.hits("token_nudge").len(), 1, "0x0c69 nudge ran (si==0 -> hasPost==0)");
    }

    /// TokenDrop @ 0x0c7c: lookup then the 12-word Raise forward.
    #[test]
    fn token_drop_lookup_then_raise_forward_0c8e_0c9f() {
        let mut m = machine(MockChromeHost::default());
        m.g.view62ea = 0x1000;
        let rec = m.heap.alloc(0x30).unwrap();
        m.host.ret_token_drop_lookup.push_back(Some(40));
        m.host.ret_token_place.push_back(true);
        TokenDrop(&mut m, Some(rec), 0x77, 3, 4, 0x5566, 6, 7);
        assert_eq!(m.host.hit("token_drop_lookup", 0), "token_drop_lookup(0x77)", "0x0c8e");
        let p = m.host.hits("token_place");
        assert_eq!(p.len(), 1);
        assert!(p[0].contains(&format!("{:#x}", 40u16)), "0x0cb2/0x0cb5 the res pair rides two word pushes: {p:?}");
    }

    /// TokenPopup @ 0x0ccc: two fetches, diff8, the 19-word entry with
    /// mode = [0x1320] and flag = (si!=0), then pair release.
    #[test]
    fn token_popup_entry_farm_0cf3_0db8() {
        let mut m = machine(MockChromeHost::default());
        m.g.table631a = (0xaaa, 0xbbb);
        m.g.mode1320 = 0x0bad_f00d;
        m.host.ret_token_table_fetch.push_back(Some(50)); // r1 (key1=si)
        m.host.ret_token_table_fetch.push_back(Some(51)); // r2 (key2)
        m.heap.set_far_at(50, 2, Some(52));
        m.heap.set_far_at(51, 2, Some(53));
        m.host.ret_token_diff8.push_back(Some(54));
        m.host.ret_token_popup_entry.push_back(true);
        let ok = TokenPopup(&mut m, 0x22, 0x11, 1, 2, 3, 4, 5, 6, 7, 8);
        assert_eq!(ok, 1, "0x0dc0 al");
        let f = m.host.hits("token_table_fetch");
        assert_eq!(f[0], "token_table_fetch(0x11, 0xaaa, 0xbbb)", "0x0cf3 key1=si");
        assert_eq!(f[1], "token_table_fetch(0x22, 0xaaa, 0xbbb)", "0x0d0c key2");
        assert!(m.host.names().contains(&"token_diff8"), "0x0d62");
        let e = m.host.hit("token_popup_entry", 0);
        assert!(e.contains("0xbadf00d"), "0x0d8e the mode dword: {e}");
        assert_eq!(m.host.hits("token_pair_release").len(), 1, "0x0db8");
    }

    /// TokenFwd14 else arm @ 0x0e05: table fetch + deref+2, no open/result.
    #[test]
    fn token_fwd14_null_fp_arm_table_deref_big_no_result_0e05() {
        let mut m = machine(MockChromeHost::default());
        m.g.table631a = (0xaaa, 0xbbb);
        m.host.ret_fwd14_table.push_back(Some(70));
        m.heap.set_far_at(70, 2, Some(71)); // res = the dword at t3+2
        m.host.ret_fwd14_big.push_back(false);
        let r = TokenFwd14(&mut m, None, 0x0c, 0, 1, 2, 3, 4, 5, 6, 0, 7, 8, 9, 10, 11, 12);
        assert_eq!(r, 0, "0x0e68 the spilled al");
        let names = m.host.names();
        assert!(!names.contains(&"fwd14_open"), "0x0de4 open only on the fp arm");
        assert!(!names.contains(&"fwd14_result"), "0x0e72 result only on the fp arm");
        assert!(names.contains(&"fwd14_table"));
        assert!(names.contains(&"fwd14_big"));
    }

    /// TokenFwd14 fp arm @ 0x0ddd: open + attach(res pair FIRST) + big +
    /// result.
    #[test]
    fn token_fwd14_fp_arm_open_attach_big_result_0de4_0e7d() {
        let mut m = machine(MockChromeHost::default());
        m.g.table631a = (0xaaa, 0xbbb);
        m.host.ret_fwd14_open.push_back(Some(60));
        m.host.ret_fwd14_big.push_back(true);
        let fp = m.heap.alloc(4).unwrap();
        let r = TokenFwd14(&mut m, Some(fp), 0xc, 0x1122_3344, 1, 2, 3, 4, 5, 6, 0, 7, 8, 9, 10, 11, 12);
        assert_eq!(r, 1, "0x0e80 al");
        let names = m.host.names();
        let io = names.iter().position(|&n| n == "fwd14_open").unwrap();
        let ia = names.iter().position(|&n| n == "fwd14_attach").unwrap();
        let ib = names.iter().position(|&n| n == "fwd14_big").unwrap();
        let ir = names.iter().position(|&n| n == "fwd14_result").unwrap();
        assert!(io < ia && ia < ib && ib < ir, "0x0de4 < 0x0def < 0x0e2a < 0x0e72: {names:?}");
    }

    /// TokenFwd14b @ 0x0e8a: fp=NULL, z=0L forward.
    #[test]
    fn token_fwd14b_forwards_fp_null_z_zero_0e9b() {
        let mut m = machine(MockChromeHost::default());
        m.g.table631a = (0xaaa, 0xbbb);
        m.host.ret_fwd14_table.push_back(Some(70));
        m.heap.set_far_at(70, 2, Some(71));
        m.host.ret_fwd14_big.push_back(true);
        let r = TokenFwd14b(&mut m, 1, 2, 3, 4, 5, 6, 7, 0x8899, 8, 9, 10, 11, 12, 13);
        assert_eq!(r, 1);
        assert!(!m.host.names().contains(&"fwd14_open"), "0x0ec9 fp = NULL always");
    }

    /// TokenSpan @ 0x0ed7: outside a bound -> 1 (0x0f24); exhaustion -> 0.
    #[test]
    fn token_span_outside_bound_returns_1_and_exhaustion_returns_0_0f24_0f38() {
        let mut m = machine(MockChromeHost::default());
        m.g.g_token_off = 0x10;
        m.host.ret_span_iterate.push_back(true); // one point fetched
        // span_fetch is a mock no-op, pt stays 0: si = 0 - 0x2000 = -0x2000
        let r = TokenSpan(&mut m, 0x1000, 0x2000);
        assert_eq!(r, 1, "0x0f24 |si| >= gTokenOff");
        let mut m2 = machine(MockChromeHost::default());
        m2.g.g_token_off = 0x10;
        m2.host.ret_span_iterate.push_back(false);
        assert_eq!(TokenSpan(&mut m2, 0, 0), 0, "0x0f38 mov al,0");
    }

    /// TokenMenu @ 0x0f43: the setup ladder — ctors in byte order, then
    /// placeP/set70/setF6/set104, pair2+release, and the exit-run order.
    #[test]
    fn token_menu_setup_and_exit_run_order_0fce_1733() {
        let mut m = machine(MockChromeHost::default());
        m.g.pair62d2 = (0xd2, 0x62);
        m.g.pair6316 = (0x16, 0x63);
        m.g.menu1324 = 0x1234_5678; // 0x0f5d read
        m.g.g_token_off = 0x10;
        let rec = m.heap.alloc(0x40).unwrap();
        let arg = m.heap.alloc(8).unwrap();
        let rece = m.heap.alloc(0x20).unwrap();
        let recp = m.heap.alloc(0x20).unwrap();
        let q = m.heap.alloc(8).unwrap();
        m.heap.set_far_at(rec, 2, Some(q));
        let out = m.heap.alloc(8).unwrap();
        m.host.ret_token_menu_fetch.push_back(Some(80));
        m.host.ret_token_menu_pair2.push_back(Some(81));
        m.host.ret_token_menu_measure.push_back(0x0001_0000);
        m.host.ret_token_menu_iterate.push_back(false); // exit the walk at once
        m.host.ret_token_obj_query.push_back(false); // past the 0x1034 gate
        let r = TokenMenu(&mut m, Some(rec), Some(arg), Some(rece), None, 0, 0, 0, Some(recp), 0, 0, 0, Some(out));
        let names = m.host.names();
        assert_eq!(m.host.hits("token_obj_ctor").len(), 4, "rec12 null -> obj6a ctor skipped (0x100d-0x1017)");
        let pp = names.iter().position(|&n| n == "token_menu_place_p").unwrap();
        let s70 = names.iter().position(|&n| n == "token_menu_set70").unwrap();
        let sf6 = names.iter().position(|&n| n == "token_menu_set_f6").unwrap();
        let s104 = names.iter().position(|&n| n == "token_menu_set104").unwrap();
        assert!(pp < s70 && s70 < sf6 && sf6 < s104, "0x1045 < 0x106f < 0x1082 < 0x1096: {names:?}");
        assert!(m.host.hit("token_menu_set70", 0).starts_with("token_menu_set70(0xd2, 0x62, 0x"), "0x1067 the [0x62d2] pair");
        assert!(names.contains(&"token_menu_pair2"), "0x10f1-0x1116");
        assert_eq!(m.host.hits("token_obj_term").len(), 5, "0x16c9/0x16ec/0x170d/0x171b/0x1729 (obj6a skipped)");
        assert_eq!(m.host.hits("token_pair_release").len(), 2, "0x111f setup + 0x16de exit");
        assert_eq!(r, 1, "0x1775 more = (si|di)==0 = 1 when both zero");
    }

    /// TokenMenu more==0 else arm @ 0x1756-0x1771: cur advances by
    /// recP->[0x16]/[0x14] and is written through outFar.
    #[test]
    fn token_menu_not_more_advances_cur_by_recp_1756() {
        let mut m = machine(MockChromeHost::default());
        m.g.pair62d2 = (0xd2, 0x62);
        m.g.pair6316 = (0x16, 0x63);
        m.g.g_token_off = 0x10;
        let rec = m.heap.alloc(0x40).unwrap();
        let rece = m.heap.alloc(0x20).unwrap();
        let recp = m.heap.alloc(0x20).unwrap();
        m.heap.set_u16_at(recp, 0x16, 0x30); // cur[0] += 0x30
        m.heap.set_u16_at(recp, 0x14, 0x50); // cur[1] += 0x50
        let q = m.heap.alloc(8).unwrap();
        m.heap.set_far_at(rec, 2, Some(q));
        let out = m.heap.alloc(8).unwrap();
        m.host.ret_token_menu_fetch.push_back(Some(80));
        m.host.ret_token_menu_pair2.push_back(Some(81));
        m.host.ret_token_menu_measure.push_back(0);
        m.host.ret_token_menu_iterate.push_back(false);
        m.host.ret_token_obj_query.push_back(false);
        // si=3, di=4 -> more = 0
        let r = TokenMenu(&mut m, Some(rec), None, Some(rece), None, 0, 0, 0, Some(recp), 3, 4, 0, Some(out));
        assert_eq!(r, 0, "0x1775 more=0 (si/di nonzero)");
        assert_eq!(m.heap.u16_at(out, 0), 3u16.wrapping_add(0x30), "0x1756 cur[0] += recP->[0x16]");
        assert_eq!(m.heap.u16_at(out, 2), 4u16.wrapping_add(0x50), "0x1760 cur[1] += recP->[0x14]");
    }

    /// TokenQuery @ 0x1781: the 6-call ladder in byte-true C order.
    #[test]
    fn token_query_six_call_ladder_1793_1854() {
        let mut m = machine(MockChromeHost::default());
        m.host.ret_query_state.push_back(Some(90)); // r1
        m.host.ret_query_state.push_back(Some(91)); // r2
        m.host.ret_query_verify.push_back(false); // first verify fails
        m.host.ret_query_buf.push_back(true);
        m.host.ret_query_verify.push_back(true);
        let r2 = TokenQuery(&mut m, 1, 2, 3, 4);
        assert_eq!(r2, Some(91), "returns r2 in dx:ax");
        let seq = m.host.names();
        assert_eq!(
            &seq[..],
            &["query_state", "query_state", "query_pair", "query_pair", "query_verify", "query_buf", "query_commit", "query_verify", "query_fin"],
            "0x1793/0x179e/0x17a9/0x17bd/0x17e3/0x17eb/0x182c/0x1819/0x184e"
        );
        let p = m.host.hits("query_pair");
        assert_eq!(p[0], format!("query_pair({:#x}, {:#x}, 0x1, 0x2)", 91u16, 0), "0x17a9 (r2.off, r2.seg, a1, a2)");
        assert_eq!(p[1], format!("query_pair({:#x}, {:#x}, 0x3, 0x4)", 90u16, 0), "0x17bd (r1.off, r1.seg, a3, a4)");
    }

    /// Sort2Far @ 0x1869: two rounds, v array, two sortVerify, out writes.
    #[test]
    fn sort2far_two_rounds_187b_1906() {
        let mut m = machine(MockChromeHost::default());
        let a = m.heap.alloc(8).unwrap();
        let b = m.heap.alloc(8).unwrap();
        let out = m.heap.alloc(8).unwrap();
        for (i, w) in [0x11u16, 0x22, 0x33, 0x44].iter().enumerate() {
            m.heap.set_u16_at(a, 2 * i as u16, *w);
        }
        for (i, w) in [0x55u16, 0x66, 0x77, 0x88].iter().enumerate() {
            m.heap.set_u16_at(b, 2 * i as u16, *w);
        }
        Sort2Far(&mut m, Some(a), Some(b), Some(out));
        assert_eq!(m.host.hits("sort_verify").len(), 2, "0x18a6/0x18ee");
        assert_eq!(m.heap.u16_at(out, 0), 0x33, "0x18ae out[0]=v[1]=a[2]");
        assert_eq!(m.heap.u16_at(out, 4), 0x55, "0x18b7 out[2]=v[2]=b[0]");
        assert_eq!(m.heap.u16_at(out, 2), 0x44, "0x18f6 out[1]=v[1]=a[3]");
        assert_eq!(m.heap.u16_at(out, 6), 0x66, "0x18ff out[3]=v[2]=b[1]");
    }

    /// Sort3Far @ 0x1911: the six-arm signed sort over +0/+2/+4/+6.
    #[test]
    fn sort3far_six_arms_signed_1922_1a1e() {
        let mut m = machine(MockChromeHost::default());
        let w = m.heap.alloc(8).unwrap();
        for (i, v) in [4i16, 3, 2, 1].iter().enumerate() {
            m.heap.set_u16_at(w, 2 * i as u16, *v as u16);
        }
        Sort3Far(&mut m, w);
        let got: Vec<u16> = (0..4).map(|i| m.heap.u16_at(w, 2 * i)).collect();
        assert_eq!(got, vec![1, 2, 3, 4], "the six-arm pass pair sorts w[0..4]");
        let w2 = m.heap.alloc(8).unwrap();
        for (i, v) in [1i16, -1, 0, 2].iter().enumerate() {
            m.heap.set_u16_at(w2, 2 * i as u16, *v as u16);
        }
        Sort3Far(&mut m, w2);
        let got2: Vec<i16> = (0..4).map(|i| m.heap.u16_at(w2, 2 * i) as i16).collect();
        assert_eq!(got2, vec![-1, 0, 1, 2], "jge/jle signed compares 0x192f");
    }
}
