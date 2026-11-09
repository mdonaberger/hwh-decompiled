//! Engine-core band gates (src2 wave 3, MAIN16 seg 27 / gid 0x10d0): the
//! DGROUP ss:[0x10] counter laws (ctor/dtor gInstCount, the −4 new-arms,
//! the −13 Dup net, the Drain's movzx add), the DEAD [bp-0x16] tally law,
//! the stamp pairs (tag/method word order), the list orders (the flag
//! ladder 1,4,2,8; the Append-All walk; the Drain pop-and-decrement),
//! and the menu/heap put/get shapes for the five band Obj variants.
//! law: core.rs (G27B06D8…GF1DCB, the 33-module band).

use std::collections::VecDeque;

use hwh_logic::actor::{Far, FarPtr, Obj};
use hwh_logic::core;

// ---------------------------------------------------------------------------
// The recording mock of CoreSys (the src2_models MockSys convention):
// every method pushes a canonical `name(args)` record, then hands out its
// own scripted FIFO value, falling back to the type default.
// ---------------------------------------------------------------------------

/// Pop the next scripted value, else the type default.
fn next<T: Default>(q: &mut VecDeque<T>) -> T {
    q.pop_front().unwrap_or_default()
}

/// The recorded shape of a far value (the C's seg:off pair, 8 hexes).
fn fp(p: FarPtr) -> String {
    format!("{:#010x}", p.0)
}

fn opt_fp(p: Option<FarPtr>) -> String {
    p.map(fp).unwrap_or_else(|| "0x00000000".into())
}

#[derive(Default)]
pub struct MockCore {
    /// The ordered call log — one `name(args)` entry per extern.
    pub calls: Vec<String>,
    pub ret_entry_query: VecDeque<FarPtr>,
    pub ret_text_list_init: VecDeque<FarPtr>,
    pub ret_lookup_fmt: VecDeque<u16>,
    pub ret_lookup_a: VecDeque<u16>,
    pub ret_lookup_b: VecDeque<u16>,
    pub ret_fetch12: VecDeque<FarPtr>,
    pub ret_entry_bounded_get: VecDeque<FarPtr>,
    pub ret_read_word_field: VecDeque<u16>,
    pub ret_read_dword_field: VecDeque<u32>,
    pub ret_format_label: VecDeque<i16>,
    pub ret_pose_init7: VecDeque<i32>,
    pub ret_pose_init7b: VecDeque<i32>,
    pub ret_pose_get7: VecDeque<u16>,
    pub ret_pose_pair7: VecDeque<i32>,
    pub ret_ref_array_fetch: VecDeque<FarPtr>,
    pub ret_ref_array_fetch_at: VecDeque<FarPtr>,
    pub ret_ref_array_remove_at: VecDeque<FarPtr>,
    pub ret_tally_free: VecDeque<u16>,
    pub ret_ref_array_call727: VecDeque<u16>,
    pub ret_apiv_create: VecDeque<FarPtr>,
    pub ret_apiv_commit_query: VecDeque<u16>,
    pub ret_fstrcmp: VecDeque<i16>,
}

impl MockCore {
    /// The ordered extern NAMES (args stripped) — the sequence laws.
    pub fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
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
    fn push(&mut self, s: &str) {
        self.calls.push(s.to_string());
    }
}

#[allow(clippy::too_many_arguments)]
impl core::CoreSys for MockCore {
    // -- seg34 -----------------------------------------------------------------
    fn entry_init10_ctor(&mut self, _obj: &mut core::MenuEntry, src: FarPtr) {
        self.push(&format!("entry_init10_ctor(&obj, {})", fp(src)));
    }
    fn entry_query(&mut self, _obj: &core::MenuEntry, key: FarPtr) -> FarPtr {
        self.push(&format!("entry_query(&obj, {})", fp(key)));
        next(&mut self.ret_entry_query)
    }
    fn entry_init10(&mut self, node: FarPtr, entry: FarPtr) {
        self.push(&format!("entry_init10({}, {})", fp(node), fp(entry)));
    }
    fn entry_init10_local(&mut self, node: FarPtr, _entry: &core::MenuEntry) {
        self.push(&format!("entry_init10_local({}, &obj)", fp(node)));
    }
    fn entry_ctor_new(&mut self, fresh: FarPtr, entry: FarPtr) {
        self.push(&format!("entry_ctor_new({}, {})", fp(fresh), fp(entry)));
    }
    fn entry_release(&mut self, _obj: &mut core::MenuEntry, flag: u16) {
        self.push(&format!("entry_release(&obj, {flag:#x})"));
    }
    fn entry_release_far(&mut self, obj: FarPtr, flag: u16) {
        self.push(&format!("entry_release_far({}, {flag:#x})", fp(obj)));
    }
    fn text_list_init(&mut self, _obj: &mut core::MenuEntry, src: Option<FarPtr>) -> FarPtr {
        self.push(&format!("text_list_init(&obj, {})", opt_fp(src)));
        next(&mut self.ret_text_list_init)
    }
    fn text_list_init_far(&mut self, buf: FarPtr, src: Option<FarPtr>) -> FarPtr {
        self.push(&format!("text_list_init_far({}, {})", fp(buf), opt_fp(src)));
        next(&mut self.ret_text_list_init)
    }
    fn list_append_str(&mut self, list: FarPtr, str_cell: u16) {
        self.push(&format!("list_append_str({}, {str_cell:#x})", fp(list)));
    }
    fn list_append_str_long(&mut self, list: FarPtr, v: i32) {
        self.push(&format!("list_append_str_long({}, {v})", fp(list)));
    }
    // -- seg40 -----------------------------------------------------------------
    fn entry_base_ctor(&mut self, node: FarPtr, thing: FarPtr, what: u16, color_idx: i32) {
        self.push(&format!(
            "entry_base_ctor({}, {}, {what:#x}, {color_idx})",
            fp(node),
            fp(thing)
        ));
    }
    // -- seg58 / seg12 -----------------------------------------------------------
    fn entry_bounded_get(&mut self, thing: FarPtr, idx: u16) -> FarPtr {
        self.push(&format!("entry_bounded_get({}, {idx:#x})", fp(thing)));
        next(&mut self.ret_entry_bounded_get)
    }
    fn fetch12(&mut self, out_a: u16) -> FarPtr {
        self.push(&format!("fetch12({out_a:#x})"));
        next(&mut self.ret_fetch12)
    }
    // -- seg9 -------------------------------------------------------------------
    fn menu_init9(&mut self, node: FarPtr, a: u16, color: i32) {
        self.push(&format!("menu_init9({}, {a:#x}, {color})", fp(node)));
    }
    fn menu_cleanup9(&mut self, node: FarPtr, flag: u16) {
        self.push(&format!("menu_cleanup9({}, {flag:#x})", fp(node)));
    }
    fn menu_assign9(&mut self, node: FarPtr, r: FarPtr) {
        self.push(&format!("menu_assign9({}, {})", fp(node), fp(r)));
    }
    // -- seg45/44 -----------------------------------------------------------------
    fn popup_remove45(&mut self, vtbl: FarPtr, thing: FarPtr, w48: u16) {
        self.push(&format!(
            "popup_remove45({}, {}, {w48:#x})",
            fp(vtbl),
            fp(thing)
        ));
    }
    fn popup_hide_thing44(&mut self, vtbl: FarPtr, thing: FarPtr) {
        self.push(&format!("popup_hide_thing44({}, {})", fp(vtbl), fp(thing)));
    }
    // -- seg1 / 54 / 55 -------------------------------------------------------------
    fn lookup_fmt(
        &mut self,
        str_cell: u16,
        key: FarPtr,
        out_a: &mut u16,
        out_b: &mut u16,
        field: FarPtr,
    ) -> u16 {
        self.push(&format!(
            "lookup_fmt({str_cell:#x}, {}, {})",
            fp(key),
            fp(field)
        ));
        *out_a = next(&mut self.ret_lookup_a);
        *out_b = next(&mut self.ret_lookup_b);
        next(&mut self.ret_lookup_fmt)
    }
    fn err_box54(&mut self, _buf: &mut u16, lit: FarPtr, _a: i32, _b: i32, _c: i32, _n: u16, _d: i32) {
        self.push(&format!("err_box54({})", fp(lit)));
    }
    fn err_box2(&mut self, a: FarPtr, _b: &mut u16) {
        self.push(&format!("err_box2({})", fp(a)));
    }
    fn format_label(
        &mut self,
        _buf: &mut core::LabelBuf,
        str_cell: u16,
        a: u16,
        b: u16,
        c: u16,
    ) -> i16 {
        self.push(&format!("format_label({str_cell:#x}, {a:#x}, {b:#x}, {c:#x})"));
        next(&mut self.ret_format_label)
    }
    fn err_box1(&mut self, _out: &mut u16, lit: FarPtr, _a: i32, _b: i32, _c: i32, _n: u16, _d: i32) {
        self.push(&format!("err_box1({})", fp(lit)));
    }
    fn report_error(&mut self, msg_cell: u16) {
        self.push(&format!("report_error({msg_cell:#x})"));
    }
    fn fstrcmp(&mut self, a: FarPtr, b: FarPtr) -> i16 {
        self.push(&format!("fstrcmp({}, {})", fp(a), fp(b)));
        next(&mut self.ret_fstrcmp)
    }
    // -- far-field reads ------------------------------------------------------------
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16 {
        self.push(&format!("read_word_field({}, {off:#x})", fp(p)));
        next(&mut self.ret_read_word_field)
    }
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32 {
        self.push(&format!("read_dword_field({}, {off:#x})", fp(p)));
        next(&mut self.ret_read_dword_field)
    }
    // -- seg7 ------------------------------------------------------------------------
    fn pose_init7(&mut self, node: FarPtr, kind: u16, a: u16, b: u16, c: i16) -> i32 {
        self.push(&format!(
            "pose_init7({}, {kind:#x}, {a:#x}, {b:#x}, {c})",
            fp(node)
        ));
        next(&mut self.ret_pose_init7)
    }
    fn pose_cleanup7(&mut self, node: FarPtr, flag: u16) {
        self.push(&format!("pose_cleanup7({}, {flag:#x})", fp(node)));
    }
    fn pose_field7(&mut self, node: FarPtr, idx: u16, field: FarPtr) {
        self.push(&format!(
            "pose_field7({}, {idx:#x}, {})",
            fp(node),
            fp(field)
        ));
    }
    fn pose_mode7(&mut self, node: FarPtr, mode: u16, val: u16) {
        self.push(&format!("pose_mode7({}, {mode:#x}, {val:#x})", fp(node)));
    }
    fn pose_init7b(&mut self, node: FarPtr) -> i32 {
        self.push(&format!("pose_init7b({})", fp(node)));
        next(&mut self.ret_pose_init7b)
    }
    fn pose_cleanup7b(&mut self, node: FarPtr, flag: u16) {
        self.push(&format!("pose_cleanup7b({}, {flag:#x})", fp(node)));
    }
    fn pose_set7(&mut self, node: FarPtr, w: u16, v: i32, z: u16) {
        self.push(&format!("pose_set7({}, {w:#x}, {v}, {z:#x})", fp(node)));
    }
    fn pose_get7(&mut self, node: FarPtr) -> u16 {
        self.push(&format!("pose_get7({})", fp(node)));
        next(&mut self.ret_pose_get7)
    }
    fn pose_pair7(&mut self, node: FarPtr) -> i32 {
        self.push(&format!("pose_pair7({})", fp(node)));
        next(&mut self.ret_pose_pair7)
    }
    fn pose_done7(&mut self, node: FarPtr) {
        self.push(&format!("pose_done7({})", fp(node)));
    }
    // -- seg29 / seg28 ------------------------------------------------------------------
    fn warn29(&mut self, str_cell: u16) {
        self.push(&format!("warn29({str_cell:#x})"));
    }
    fn base_init(&mut self, node: FarPtr) {
        self.push(&format!("base_init({})", fp(node)));
    }
    fn list_finalize(&mut self, node: FarPtr, extra: u16) {
        self.push(&format!("list_finalize({}, {extra:#x})", fp(node)));
    }
    fn list_ctor(&mut self, list: FarPtr) {
        self.push(&format!("list_ctor({})", fp(list)));
    }
    fn list_dtor(&mut self, list: FarPtr, tag: u16) {
        self.push(&format!("list_dtor({}, {tag:#x})", fp(list)));
    }
    // -- seg24/seg5/seg48 ref-array band ---------------------------------------------------
    fn ref_array_fetch(&mut self, arr: FarPtr, idx: i32) -> FarPtr {
        self.push(&format!("ref_array_fetch({}, {idx})", fp(arr)));
        next(&mut self.ret_ref_array_fetch)
    }
    fn ref_array_fetch_at(&mut self, list: FarPtr, idx: i32) -> FarPtr {
        self.push(&format!("ref_array_fetch_at({}, {idx})", fp(list)));
        next(&mut self.ret_ref_array_fetch_at)
    }
    fn ref_array_append(&mut self, list: FarPtr, entry: FarPtr) {
        self.push(&format!("ref_array_append({}, {})", fp(list), fp(entry)));
    }
    /// The band's pop-and-decrement contract (the interior RefArrayBase
    /// +9 count cell; the scripted entry pops, the count rides with it).
    fn ref_array_remove_at(&mut self, node: &mut core::PoseNode, idx: i32) -> FarPtr {
        self.push(&format!("ref_array_remove_at(&posenode, {idx})"));
        let e = next(&mut self.ret_ref_array_remove_at);
        if !e.is_null() {
            node.count -= 1;
        }
        e
    }
    fn tally_free(&mut self, entry: FarPtr, extra: u16) -> u16 {
        self.push(&format!("tally_free({}, {extra:#x})", fp(entry)));
        next(&mut self.ret_tally_free)
    }
    fn delete_entry(&mut self, e: FarPtr) {
        self.push(&format!("delete_entry({})", fp(e)));
    }
    fn ref_array_call727(&mut self, vtbl: FarPtr, slot: u16, item: FarPtr) -> u16 {
        self.push(&format!(
            "ref_array_call727({}, {slot:#x}, {})",
            fp(vtbl),
            fp(item)
        ));
        next(&mut self.ret_ref_array_call727)
    }
    fn ref_array_drop7(&mut self, vtbl: FarPtr, w: u16, a: u16, b: u16) {
        self.push(&format!(
            "ref_array_drop7({}, {w:#x}, {a:#x}, {b:#x})",
            fp(vtbl)
        ));
    }
    // -- the APIVTBL slots ------------------------------------------------------------------
    fn apiv_create(
        &mut self,
        items: FarPtr,
        extra: u16,
        help: u16,
        tpl: FarPtr,
        node: FarPtr,
        style: i32,
    ) -> FarPtr {
        self.push(&format!(
            "apiv_create({}, {extra:#x}, {help:#x}, {}, {}, {style})",
            fp(items),
            fp(tpl),
            fp(node)
        ));
        next(&mut self.ret_apiv_create)
    }
    fn apiv_dispose(&mut self, popup_id: FarPtr) {
        self.push(&format!("apiv_dispose({})", fp(popup_id)));
    }
    fn apiv_show(&mut self, popup_id: FarPtr) {
        self.push(&format!("apiv_show({})", fp(popup_id)));
    }
    fn apiv_hide(&mut self, popup_id: FarPtr) {
        self.push(&format!("apiv_hide({})", fp(popup_id)));
    }
    fn apiv_add_item(&mut self, popup_id: FarPtr, item: FarPtr) {
        self.push(&format!("apiv_add_item({}, {})", fp(popup_id), fp(item)));
    }
    fn apiv_count_commit(&mut self, popup_id: FarPtr, count: u16) {
        self.push(&format!("apiv_count_commit({}, {count:#x})", fp(popup_id)));
    }
    fn apiv_commit_query(&mut self, popup_id: FarPtr) -> u16 {
        self.push(&format!("apiv_commit_query({})", fp(popup_id)));
        next(&mut self.ret_apiv_commit_query)
    }
    // -- the node's own callback slot ------------------------------------------------------------
    fn cb_invoke(&mut self, cb: FarPtr, arg: FarPtr) {
        self.push(&format!("cb_invoke({}, {})", fp(cb), fp(arg)));
    }
}

type M = core::Machine<MockCore>;

fn machine() -> M {
    core::Machine::new(MockCore::default())
}

/// A fresh heap slot of the given band object.
fn put_menu(m: &mut M) -> Far {
    let h = m.heap.alloc(core::SZ_MENU_NODE).unwrap();
    m.heap.put(h, Obj::MenuNode(Box::default()));
    h
}
fn put_pose26(m: &mut M) -> Far {
    let h = m.heap.alloc(core::SZ_POSE26).unwrap();
    m.heap.put(h, Obj::Pose26(Box::default()));
    h
}
fn put_posenode(m: &mut M) -> Far {
    let h = m.heap.alloc(core::SZ_POSE_NODE).unwrap();
    m.heap.put(h, Obj::PoseNode(Box::default()));
    h
}
fn put_poserec(m: &mut M) -> Far {
    let h = m.heap.alloc(core::SZ_POSE_REC).unwrap();
    m.heap.put(h, Obj::PoseRec(Box::default()));
    h
}

// ---------------------------------------------------------------------------
// The constants (the stamp-tag / size law cells).
// ---------------------------------------------------------------------------

#[test]
fn band_constants_and_the_obj_extension_block() {
    assert_eq!(core::SZ_MENU_NODE, 0x4a);
    assert_eq!(core::SZ_MENU_ENTRY, 0x10);
    assert_eq!(core::SZ_POSE26, 0x26);
    assert_eq!(core::SZ_POSE_NODE, 0x2b);
    assert_eq!(core::SZ_POSE_REC, 0x20);
    // &MenuEntryMethods[2] / [25] (the tag pair, G27B06D8 A1).
    assert_eq!(core::MENU_TAG, 0x0ddc);
    assert_eq!(core::MENU_TAG2, 0x0e38);
    assert_eq!(core::MENU_METHODS, 0x0dd4);
    assert_eq!(core::POSE26_TAG, 0x0467); // &PoseClassMethods[2]
    assert_eq!(core::ZUNIT_TAG, 0x1327); // &ZUnitMethods[2]
    assert_eq!(core::POSE_TAG, 0x1e37); // &PoseMethods[2]
    assert_eq!(core::OBJ_VARIANTS_ADDED.len(), 5);
    // The method tables ride as data (the stamp views +2·4).
    assert_eq!(core::POSE_CLASS_METHODS.len(), 7);
    assert_eq!(core::ZUNIT_METHODS.len(), 6);
}

// ---------------------------------------------------------------------------
// The MenuEntry node family: gInstCount, the stamps, the dispatch.
// ---------------------------------------------------------------------------

/// G27B06D8 + GB07E5: the ctor bumps ss:[0x10] on EVERY arm; the dtor
/// decrements FIRST (before the null test) and re-writes the kill stamps.
#[test]
fn ctor_dtor_ginstcount_balance_and_kill_stamps() {
    let mut m = machine();
    let n1 = core::menu_entry_ctor(&mut m, None, FarPtr(0x0022_0011), 0x0007).unwrap();
    let n2 = core::menu_entry_ctor(&mut m, None, FarPtr(0x0022_0012), 0x0008).unwrap();
    let n3 = core::menu_entry_ctor(&mut m, None, FarPtr(0x0022_0013), 0x0009).unwrap();
    assert_eq!(m.inst_count, 3); // inc dword ss:[0x10] ×3 (0x074a)
    assert_eq!((n1, n2, n3), (1, 2, 3));
    // The stamp PAIRS law: tag 0x0ddc / tag2 0x0e38, method words raw 0.
    let n = m.heap.menunode(n2).unwrap();
    assert_eq!(n.tag, core::MENU_TAG);
    assert_eq!(n.method_off, 0);
    assert_eq!(n.tag2, core::MENU_TAG2);
    assert_eq!(n.method_off2, 0);
    assert_eq!(n.thing(), FarPtr(0x0022_0012)); // the +0x44/+0x46 pair
    assert_eq!(n.w48, 0x0008); // 0x0740-0x0749
    // EntryBaseCtor(node, thing, 4, (LONG)ColorIndex()=2) — 0x071?-class.
    assert_eq!(
        m.sys.hit("entry_base_ctor", 1),
        "entry_base_ctor(0x00000002, 0x00220012, 0x4, 2)"
    );
    // dtor: dec FIRST (observable: a null node still decrements, no calls).
    core::menu_entry_dtor(&mut m, Some(n1), 1); // si&1 → FarFree
    assert_eq!(m.inst_count, 2);
    assert!(m.heap.menunode(n1).is_none()); // the free shape (0x0834-0x0845)
    let before = m.sys.calls.len();
    core::menu_entry_dtor(&mut m, None, 0); // the null arm: ONLY the dec
    assert_eq!(m.inst_count, 1);
    assert_eq!(m.sys.calls.len(), before);
    assert_eq!(m.sys.names()[before - 1..before], ["menu_cleanup9"]); // dtor(n1)'s arm
}

/// The dtor's kill-stamp RE-WRITE (0x0807-0x081e) on a non-freeing flag.
#[test]
fn dtor_rewrites_the_stamp_pair() {
    let mut m = machine();
    let h = put_menu(&mut m);
    if let Some(n) = m.heap.menunode_mut(h) {
        n.tag = 0x9999;
        n.tag2 = 0x8888;
        n.method_off = 0xabcd;
    }
    core::menu_entry_dtor(&mut m, Some(h), 2); // si&1 == 0 → no free
    let n = m.heap.menunode(h).unwrap();
    assert_eq!(n.tag, core::MENU_TAG);
    assert_eq!(n.tag2, core::MENU_TAG2);
    assert_eq!(n.method_off, 0);
    assert_eq!(m.sys.calls, vec!["menu_cleanup9(0x00000001, 0x0)"]);
    assert_eq!(m.inst_count, -1);
}

/// G27B06D8's failed-alloc arm: FarAlloc 0 → the ctor SKIPS the base
/// ctor and stamps, the `done:` arm bumps the count anyway (0x074a).
#[test]
fn ctor_alloc_failure_arm_still_bumps() {
    let mut m = machine();
    m.heap.alloc_fails = true;
    let slot = core::menu_entry_ctor(&mut m, None, FarPtr(0x0001_0001), 0);
    assert_eq!(slot, None);
    assert_eq!(m.inst_count, 1);
    assert!(m.sys.calls.is_empty());
}

/// MNE075A: the from-item ctor rides item+0x44/+0x46 (the thing) and
/// item+0x48 (w48) — the pushes are `es:[item+0x46]` then `es:[item+0x44]`.
#[test]
fn from_item_carries_thing_and_w48() {
    let mut m = machine();
    let item = put_menu(&mut m);
    if let Some(n) = m.heap.menunode_mut(item) {
        n.set_thing(FarPtr(0x0022_0011));
        n.w48 = 0x9911;
    }
    let fresh = core::menu_entry_from_item(&mut m, None, item).unwrap();
    assert_eq!(fresh, 2);
    assert_eq!(m.inst_count, 1); // the `done:` bump (GA04C4's near twin)
    let n = m.heap.menunode(fresh).unwrap();
    assert_eq!(n.thing(), FarPtr(0x0022_0011));
    assert_eq!(n.w48, 0x9911);
    assert_eq!(n.tag, core::MENU_TAG);
    assert_eq!(n.tag2, core::MENU_TAG2);
    assert_eq!(
        m.sys.calls,
        vec!["entry_base_ctor(0x00000002, 0x00220011, 0x4, 2)"]
    );
}

/// GB0871: the null-src arm = alloc + FromItem(+1) + `sub ss:[0x10],0xe`
/// (−14, the ONLY sub-constant tally in the band) → NET −13; r = fresh;
/// MenuAssign9(node, r); r->[0x48] = node->[0x48] (the 0x08f9-0x0906 copy).
#[test]
fn dup_null_src_arm_net_minus13_and_w48_copy() {
    let mut m = machine();
    let node = put_menu(&mut m);
    if let Some(n) = m.heap.menunode_mut(node) {
        n.set_thing(FarPtr(0x0022_0011));
        n.w48 = 0x1234;
    }
    let r = core::menu_entry_dup(&mut m, node, None).unwrap();
    assert_eq!(r, 2);
    assert_eq!(m.inst_count, -13); // +1 (FromItem 0x08bb) −14 (0x08c1)
    assert_eq!(m.sys.names(), ["entry_base_ctor", "menu_assign9"]);
    assert_eq!(m.sys.hit("menu_assign9", 0), "menu_assign9(0x00000001, 0x00000002)");
    let fresh = m.heap.menunode(r).unwrap();
    assert_eq!(fresh.w48, 0x1234); // the r->[0x48] = node->[0x48] store
    assert_eq!(fresh.thing(), FarPtr(0x0022_0011));
}

/// GB0871's branchless merge (0x08cf-0x08e1): non-null src OVERWRITES the
/// parked alloc arm — no allocation, no tally, r = src, the w48 copy rides.
#[test]
fn dup_src_arm_merges_branchlessly() {
    let mut m = machine();
    let node = put_menu(&mut m);
    let src = put_menu(&mut m);
    if let Some(n) = m.heap.menunode_mut(node) {
        n.w48 = 0x1234;
    }
    if let Some(n) = m.heap.menunode_mut(src) {
        n.w48 = 0x7777;
    }
    let r = core::menu_entry_dup(&mut m, node, Some(src)).unwrap();
    assert_eq!(r, src);
    assert_eq!(m.inst_count, 0); // the alloc arm never ran
    assert_eq!(m.sys.calls, vec!["menu_assign9(0x00000001, 0x00000002)"]);
    assert_eq!(m.heap.menunode(src).unwrap().w48, 0x1234);
    // The failed-alloc + null-src arm: r = 0:0 (BYTE LAW round 86: the
    // C's `mov [bp-4],[bp-6], dx/ax` @seg27 0x089f-0x08a2 always stores
    // New's return — on failure that IS 0:0, and the merge @0x08cf-0x08d2
    // READS it into menu_assign9 — the decomp's "dead store" gloss was
    // wrong, the store is live and load-bearing).
    m.heap.alloc_fails = true;
    let r0 = core::menu_entry_dup(&mut m, node, None);
    assert_eq!(r0, None);
    assert_eq!(m.sys.hit("menu_assign9", 1), "menu_assign9(0x00000001, 0x00000000)");
    assert_eq!(m.inst_count, 0);
}

/// MTC0C6A: the 0bb1 call takes the thing as ONE LONG + node->w48; the
/// compares are DWORDS (thing vs param_3, index vs the return).
#[test]
fn entry_matches_dword_compares() {
    let mut m = machine();
    let node = put_menu(&mut m);
    if let Some(n) = m.heap.menunode_mut(node) {
        n.set_thing(FarPtr(0x0007_0001));
        n.w48 = 5;
    }
    m.sys.ret_entry_bounded_get.push_back(FarPtr(9)); // the fetched entry
    assert_eq!(core::entry_matches(&mut m, node, 9, 0x0007_0001), 1);
    assert_eq!(m.sys.hit("entry_bounded_get", 0), "entry_bounded_get(0x00070001, 0x5)");
    assert_eq!(core::entry_matches(&mut m, node, 8, 0x0007_0001), 0); // index
    assert_eq!(core::entry_matches(&mut m, node, 9, 0x0007_0002), 0); // thing
}

/// GB0BE1/GB0C18: VTB2 (ds:[0x4f50/0x4f52], NOT the APIVTBL) drives
/// PopupRemove45(vtbl, thing, w48); UnlinkHide adds PopupHideThing44
/// with the thing pair ONLY (add sp,8 — no w48 word).
#[test]
fn unlink_and_unlink_hide_dispatch_shapes() {
    let mut m = machine();
    assert_eq!(m.vtb2, FarPtr(0x4f52_4f50)); // the cell-ADDRESS pair law
    let node = put_menu(&mut m);
    if let Some(n) = m.heap.menunode_mut(node) {
        n.set_thing(FarPtr(0x0022_0011));
        n.w48 = 0x7;
    }
    core::menu_entry_unlink(&mut m, node);
    assert_eq!(
        m.sys.calls,
        vec!["popup_remove45(0x4f524f50, 0x00220011, 0x7)"]
    );
    m.sys.calls.clear();
    core::menu_entry_unlink_hide(&mut m, node);
    assert_eq!(
        m.sys.calls,
        [
            "popup_remove45(0x4f524f50, 0x00220011, 0x7)",
            "popup_hide_thing44(0x4f524f50, 0x00220011)"
        ]
    );
}

/// GC0CDA: MenuInit9(node, 4, (LONG)ColorIndex()); key = p2->[8] (66
/// dword); LookupFmt(ds:0x1f88, key, &outA, &outB, node+0x48) — scan != 3
/// takes the ErrBox54+ErrBox2 shared 13-word block; thing = ThingFetch12
/// (outA), stored dx→+0x46 FIRST then ax→+0x44.
#[test]
fn create_scan_and_fetch_laws() {
    let mut m = machine();
    let node = put_menu(&mut m);
    m.sys.ret_read_dword_field.push_back(0x0009_0008); // p2->[8]
    m.sys.ret_lookup_fmt.push_back(3); // scan ok
    m.sys.ret_lookup_a.push_back(0x0041); // outA (the scanned id)
    m.sys.ret_fetch12.push_back(FarPtr(0x0012_0041)); // the dx:ax thing
    let slot = core::menu_entry_create(&mut m, Some(node), FarPtr(0x0040_0010)).unwrap();
    assert_eq!(slot, node);
    assert_eq!(m.inst_count, 1); // 0x0dc1
    assert_eq!(
        m.sys.names(),
        ["menu_init9", "read_dword_field", "lookup_fmt", "fetch12"]
    );
    assert_eq!(m.sys.hit("menu_init9", 0), "menu_init9(0x00000001, 0x4, 2)");
    assert_eq!(m.sys.hit("read_dword_field", 0), "read_dword_field(0x00400010, 0x8)");
    assert_eq!(
        m.sys.hit("lookup_fmt", 0),
        "lookup_fmt(0x1f88, 0x00090008, 0x00000049)" // node+0x48 field
    );
    assert_eq!(m.sys.hit("fetch12", 0), "fetch12(0x41)");
    let n = m.heap.menunode(node).unwrap();
    assert_eq!(n.thing(), FarPtr(0x0012_0041)); // seg-first store order
    assert_eq!(n.tag, core::MENU_TAG);
    // The scan-miss arm: the shared 13-word block (0x0d79-0x0da8).
    let node2 = put_menu(&mut m);
    m.sys.ret_lookup_fmt.push_back(2);
    core::menu_entry_create(&mut m, Some(node2), FarPtr(0x0040_0010));
    assert_eq!(
        m.sys.names()[4..],
        ["menu_init9", "read_dword_field", "lookup_fmt", "err_box54", "err_box2", "fetch12"]
    );
    assert_eq!(m.sys.hit("err_box54", 0), "err_box54(0x00081a05)"); // FAR_8_1A05
    assert_eq!(m.sys.hit("err_box2", 0), "err_box2(0x000819d1)"); // FAR_8_19D1
    assert_eq!(m.inst_count, 2); // every create bumps
}

// ---------------------------------------------------------------------------
// The MenuEntryInit Z-triples: the chained-expression forwarding laws.
// ---------------------------------------------------------------------------

/// GA0048 Z1: r = node; the EntryInit10 fills the node from the
/// EntryQuery dx:ax (the chained value crosses as the ARGUMENT, values
/// not slots); the release retires the local; the tally += 4 is DEAD.
#[test]
fn z1_query_dxax_forwards_into_entry_init10() {
    let mut m = machine();
    let node = FarPtr(0x10d0_004a);
    m.sys.ret_entry_query.push_back(FarPtr(0x0007_0001));
    let r = core::menu_entry_init1(&mut m, node, FarPtr(0x0005_0005), FarPtr(0x0006_0006));
    assert_eq!(r, node); // r = node (0x00a5/0x00a8, pop-reclaimed)
    assert_eq!(
        m.sys.names(),
        ["entry_init10_ctor", "entry_query", "entry_init10", "entry_release"]
    );
    assert_eq!(
        m.sys.hit("entry_init10", 0),
        "entry_init10(0x10d0004a, 0x00070001)" // the query's dx:ax return
    );
    assert_eq!(m.sys.hit("entry_release", 0), "entry_release(&obj, 0x2)"); // flag 2
}

/// GA011A/Z2: TextListInit returns `this` — the built list's dx:ax IS
/// Z1's src (the hoisted-key chained expression); GA01D9/Z3-key feeds
/// the KEY as the list source (the key-alias law).
#[test]
fn z2_list_this_forwards_as_z1_src() {
    let mut m = machine();
    let node = FarPtr(0x10d0_011a);
    m.sys.ret_text_list_init.push_back(FarPtr(0x0009_0009));
    m.sys.ret_entry_query.push_back(FarPtr(1));
    let r = core::menu_entry_init_list1(&mut m, node, FarPtr(0x0008_0008), FarPtr(0x0007_0007));
    assert_eq!(r, node);
    assert_eq!(
        m.sys.names(),
        [
            "text_list_init",
            "entry_init10_ctor",
            "entry_query",
            "entry_init10",
            "entry_release",
            "entry_release"
        ]
    ); // the near chain 0x015e, the trailing release 0x016f
    assert_eq!(m.sys.hit("text_list_init", 0), "text_list_init(&obj, 0x00080008)");
    assert_eq!(m.sys.hit("entry_init10_ctor", 0), "entry_init10_ctor(&obj, 0x00090009)");
    // The key-alias twin: TextListInit(&obj, key) — the key IS the list.
    m.sys.ret_text_list_init.push_back(FarPtr(0x0002_0002));
    core::menu_entry_init_key1(&mut m, node, FarPtr(0xdead_beef), FarPtr(0x0002_0002));
    assert_eq!(m.sys.hit("text_list_init", 1), "text_list_init(&obj, 0x00020002)");
    assert_eq!(m.sys.hit("entry_init10_ctor", 1), "entry_init10_ctor(&obj, 0x00020002)");
}

/// MEI1380B Z3 (the MEMBER wrapper): obj = MenuEntry(KEY) — the ctor
/// runs off the key (0x153e); Z1's key argument is &obj, COMMONED from
/// the ctor's dx:ax (the frame-slot far [bp-0x12], ROUND-5 law 5).
#[test]
fn z3_ctor_runs_off_key_and_commons_obj() {
    let mut m = machine();
    let node = FarPtr(0x10d0_1511);
    let r = core::menu_entry_init_wrap(&mut m, node, FarPtr(0x0003_0003), FarPtr(0x0004_0004));
    assert_eq!(r, node);
    assert_eq!(
        m.sys.names(),
        [
            "entry_init10_ctor", // obj = MenuEntry(key) @ 0x153e
            "entry_init10_ctor", // Z1's own local obj (src = list)
            "entry_query",
            "entry_init10",
            "entry_release", // Z1's release
            "entry_release"  // the wrap's own
        ]
    );
    assert_eq!(m.sys.hit("entry_init10_ctor", 0), "entry_init10_ctor(&obj, 0x00040004)");
    assert_eq!(m.sys.hit("entry_init10_ctor", 1), "entry_init10_ctor(&obj, 0x00030003)");
    // &obj = ss:[bp-0x12] → the port's frame-slot far value.
    assert_eq!(m.sys.hit("entry_query", 0), "entry_query(&obj, 0x0000ffee)");
}

/// The byte-identical law: all TEN Z renders (units 1/2/3 + the Z-run)
/// leave the live count untouched (the [bp-0x16] tally += 4 is the DEAD
/// local — the wave-1 law, round-52 gate) and every one returns `node`.
#[test]
fn z_units_are_tally_invariant_and_return_node() {
    let mut m = machine();
    m.inst_count = 7;
    let node = FarPtr(0x10d0_0048);
    let k = FarPtr(0x0006_0006);
    let s = FarPtr(0x0005_0005);
    assert_eq!(core::menu_entry_init1(&mut m, node, s, k), node);
    assert_eq!(core::menu_entry_init_list1(&mut m, node, s, k), node);
    assert_eq!(core::menu_entry_init_key1(&mut m, node, FarPtr(0), k), node);
    assert_eq!(core::menu_entry_init2(&mut m, node, s, k), node);
    assert_eq!(core::menu_entry_init_list2(&mut m, node, s, k), node);
    assert_eq!(core::menu_entry_init_key2(&mut m, node, FarPtr(0), k), node);
    assert_eq!(core::menu_entry_init3(&mut m, node, s, k), node);
    assert_eq!(core::menu_entry_init_list3(&mut m, node, s, k), node);
    assert_eq!(core::menu_entry_init_key3(&mut m, node, FarPtr(0), k), node);
    assert_eq!(core::menu_entry_init(&mut m, node, s, k), node);
    assert_eq!(core::menu_entry_init_list(&mut m, node, s, k), node);
    assert_eq!(core::menu_entry_init_wrap(&mut m, node, s, k), node);
    assert_eq!(m.inst_count, 7); // the dead-local law, twelve renders
}

/// GB0982: the bounded get rides p2->[0x48] read FIRST (the deepest
/// push, 0x09a2) then p2->[0x44] as the LONG thing; the four chained
/// constructions run before the newest-first release unwind (obj3, obj2,
/// obj), then EntryInit10(node, &obj4) 0x0a71 and obj4's release; r = node.
#[test]
fn build_reads_w48_first_and_unwinds_newest_first() {
    let mut m = machine();
    let node = put_menu(&mut m);
    m.sys.ret_read_word_field.push_back(0x5); // p2->[0x48] (FIRST)
    m.sys.ret_read_dword_field.push_back(0x0033_0022); // p2->[0x44]
    let r = core::menu_entry_build(&mut m, node, FarPtr(0x0050_0020), 0);
    assert_eq!(r, core::far_ptr(node)); // r = node (0x0a79/0x0a7c)
    assert_eq!(
        &m.sys.names()[..3],
        ["read_word_field", "read_dword_field", "entry_bounded_get"]
    );
    assert_eq!(m.sys.hit("read_word_field", 0), "read_word_field(0x00500020, 0x48)");
    assert_eq!(m.sys.hit("read_dword_field", 0), "read_dword_field(0x00500020, 0x44)");
    assert_eq!(m.sys.hit("entry_bounded_get", 0), "entry_bounded_get(0x00330022, 0x5)");
    // The near 0x09fd target: init2(&obj, &obj, p2) — the src IS the
    // [bp-0x12] frame slot, the key IS p2.
    assert_eq!(m.sys.hit("entry_init10_ctor", 0), "entry_init10_ctor(&obj, 0x0000ffee)");
    assert_eq!(m.sys.hit("entry_query", 0), "entry_query(&obj, 0x00500020)");
    // The unwind tail: three releases (obj3, obj2, obj) → Init10(node,
    // &obj4) → obj4's release (0x0a34-0x0a92).
    assert_eq!(
        &m.sys.names()[m.sys.names().len() - 5..],
        ["entry_release", "entry_release", "entry_release", "entry_init10_local", "entry_release"]
    );
    assert_eq!(m.sys.hit("entry_init10_local", 0), "entry_init10_local(0x00000001, &obj)");
}

/// GB0AFA: FormatLabel(&buf, ds:0x1f76, 4, **src→+0x44→+0x15, src->[0x48])
/// — the DOUBLE-les deref; the −1 handle takes ErrBox1(FAR_8_1BF3) THEN
/// ErrBox2(FAR_8_1BBF); the &buf frame far ([bp-0xb4]) feeds TextListInit;
/// EntryInit10(node, &obj); r = node.
#[test]
fn format_double_les_and_error_arm() {
    let mut m = machine();
    let node = put_menu(&mut m);
    let src = FarPtr(0x0050_0020);
    m.sys.ret_read_word_field.push_back(0x2a); // src->[0x48] 0x0b1a
    m.sys.ret_read_dword_field.push_back(0x0027_0015); // **src→+0x44 0x0b1e
    m.sys.ret_read_word_field.push_back(0x11); // *(thing)+0x15 0x0b25
    m.sys.ret_format_label.push_back(-1); // the error arm
    let r = core::menu_entry_format(&mut m, node, src);
    assert_eq!(r, core::far_ptr(node));
    assert_eq!(
        m.sys.names(),
        [
            "read_word_field",
            "read_dword_field",
            "read_word_field",
            "format_label",
            "err_box1",
            "err_box2",
            "text_list_init",
            "entry_init10_local",
            "entry_release"
        ]
    );
    assert_eq!(m.sys.hit("format_label", 0), "format_label(0x1f76, 0x4, 0x11, 0x2a)");
    assert_eq!(m.sys.hit("err_box1", 0), "err_box1(0x00081bf3)"); // FAR_8_1BF3
    assert_eq!(m.sys.hit("err_box2", 0), "err_box2(0x00081bbf)"); // FAR_8_1BBF
    // &buf = ss:[bp-0xb4] → the port's frame-slot far value.
    assert_eq!(m.sys.hit("text_list_init", 0), "text_list_init(&obj, 0x0000ff4c)");
    assert_eq!(m.sys.hit("entry_init10_local", 0), "entry_init10_local(0x00000001, &obj)");
    // The good-handle arm: no ErrBox1/2.
    m.sys.calls.clear();
    m.sys.ret_format_label.push_back(0);
    core::menu_entry_format(&mut m, node, src);
    assert_eq!(
        m.sys.names(),
        ["read_word_field", "read_dword_field", "read_word_field", "format_label",
         "text_list_init", "entry_init10_local", "entry_release"]
    );
}

// ---------------------------------------------------------------------------
// The GA025C pose-class family (the 0x26 node).
// ---------------------------------------------------------------------------

/// GA025C: PoseInit7(node, kind, 1, 2, -1); the 0x0467 stamp; +6 = 0xe,
/// +8 = 0xd; TextListInit(node+0x16, 0L); the flag ladder appends in the
/// BYTE ORDER 1,4,2,8 (bit0→1e7d, bit2→1eb5, bit1→1efc, bit3→1f52) after
/// the unconditional 1e5c; every path (the alloc-fail fall-through too)
/// bumps the count at 0x035c.
#[test]
fn pose_create_stamp_cells_and_flag_ladder_order() {
    let mut m = machine();
    let h = put_pose26(&mut m);
    let r = core::pose_create(&mut m, Some(h), 3, 0b1111).unwrap();
    assert_eq!(r, h);
    assert_eq!(m.inst_count, 1);
    let p = m.heap.pose26_mut(h).unwrap();
    assert_eq!(p.tag, core::POSE26_TAG);
    assert_eq!(p.method_off, 0);
    assert_eq!(p.w6, 0xe);
    assert_eq!(p.w8, 0xd);
    assert_eq!(m.sys.hit("pose_init7", 0), "pose_init7(0x00000001, 0x3, 0x1, 0x2, -1)");
    assert_eq!(m.sys.hit("text_list_init_far", 0), "text_list_init_far(0x00000017, 0x00000000)");
    let appends = m.sys.hits("list_append_str");
    // The ladder order as decoded: 1e5c, then bit0, bit2, bit1, bit3.
    let cells: Vec<String> = appends
        .iter()
        .map(|s| s.rsplit(", 0x").next().unwrap().trim_end_matches(')').to_string())
        .collect();
    assert_eq!(cells, ["1e5c", "1e7d", "1eb5", "1efc", "1f52"]);
    // All five append into the embedded list block (node+0x16 = 0x17).
    assert!(appends.iter().all(|s| s.contains("list_append_str(0x00000017")));
    // The bit-01 pair: the ladder order is 1e7d THEN 1efc (the 1,4,2,8 law).
    m.sys.calls.clear();
    core::pose_create(&mut m, Some(h), 0, 0b0011);
    let hits = m.sys.hits("list_append_str");
    assert_eq!(hits.len(), 3);
    assert!(hits[1].ends_with("0x1e7d)"), "{}", hits[1]);
    assert!(hits[2].ends_with("0x1efc)"), "{}", hits[2]);
    // The alloc-fail path falls THROUGH to the tally (0f 84 d2 00).
    m.heap.alloc_fails = true;
    assert_eq!(core::pose_create(&mut m, None, 0, 0), None);
    assert_eq!(m.inst_count, 3); // the null path bumps TOO
}

/// GA036C: the destroy mirror — dec FIRST, the SAME stamp (the
/// kill-marker), EntryRelease(node+0x16, 2), PoseCleanup7(node, 0),
/// si&1 → FarFree; returns node (the C render).
#[test]
fn pose_destroy_mirror() {
    let mut m = machine();
    let h = put_pose26(&mut m);
    if let Some(p) = m.heap.pose26_mut(h) {
        p.tag = 0;
    }
    let r = core::pose_destroy(&mut m, Some(h), 1);
    assert_eq!(r, Some(h));
    assert_eq!(m.inst_count, -1); // dec FIRST (0x0381)
    assert_eq!(
        m.sys.names(),
        ["entry_release_far", "pose_cleanup7"]
    );
    assert_eq!(m.sys.hit("entry_release_far", 0), "entry_release_far(0x00000017, 0x2)");
    assert_eq!(m.sys.hit("pose_cleanup7", 0), "pose_cleanup7(0x00000001, 0x0)");
    assert!(m.heap.pose26_mut(h).is_none()); // FarFree 0x03c0-0x03d1
    // The re-stamp law on a non-freeing flag.
    let h2 = put_pose26(&mut m);
    core::pose_destroy(&mut m, Some(h2), 2);
    assert_eq!(m.heap.pose26_mut(h2).unwrap().tag, core::POSE26_TAG);
    // null node: ONLY the dec.
    let before = m.sys.calls.len();
    core::pose_destroy(&mut m, None, 1);
    assert_eq!(m.inst_count, -3);
    assert_eq!(m.sys.calls.len(), before);
}

/// GA03D9 PoseReset1: PoseField7(node, 0xa, node+0x16); PoseMode7 ×2
/// (modes 1 and 3, val 0); return 1 (mov ax,1 @ 0x0428).
#[test]
fn pose_reset1_field_and_modes() {
    let mut m = machine();
    let n = FarPtr(0x10d0_03d9);
    assert_eq!(core::pose_reset1(&mut m, n), 1);
    assert_eq!(
        m.sys.calls,
        [
            "pose_field7(0x10d003d9, 0xa, 0x10d003ef)",
            "pose_mode7(0x10d003d9, 0x1, 0x0)",
            "pose_mode7(0x10d003d9, 0x3, 0x0)"
        ]
    );
}

/// GA042F/GA044A: the dead compare + `74 00` empty-if leaves NO call
/// observable; PoseNoop is the 21-B empty twin.
#[test]
fn pose_query99_and_noop_are_quiet() {
    let m = machine();
    core::pose_query99(FarPtr(1), 0, 0, 0x63);
    core::pose_query99(FarPtr(1), 0, 0, 1);
    core::pose_noop();
    core::pose_rec_noop();
    assert!(m.sys.calls.is_empty());
}

// ---------------------------------------------------------------------------
// The GD10A4 Z-unit family (the 0x20 record).
// ---------------------------------------------------------------------------

/// GD10A4/GD1105: create = PoseInit7b + the 0x1327 stamp + [0x1e] =
/// 0xffff + tally (every path); destroy = dec FIRST + re-stamp +
/// PoseCleanup7b + si&1 → FarFree.
#[test]
fn pose_rec_create_destroy_stamp_id_and_count() {
    let mut m = machine();
    let h = core::pose_rec_create(&mut m, None).unwrap();
    assert_eq!(m.inst_count, 1);
    assert_eq!(m.sys.calls, vec!["pose_init7b(0x00000001)"]);
    {
        let p = m.heap.poserec_mut(h).unwrap();
        assert_eq!(p.tag, core::ZUNIT_TAG);
        assert_eq!(p.method_off, 0);
        assert_eq!(p.w1e, 0xffff); // 0x10ec-0x10f2
    }
    core::pose_rec_destroy(&mut m, Some(h), 1);
    assert_eq!(m.inst_count, 0);
    assert_eq!(m.sys.hit("pose_cleanup7b", 0), "pose_cleanup7b(0x00000001, 0x0)");
    assert!(m.heap.poserec_mut(h).is_none());
    // The alloc-fail fall-through bumps as well (the `done:` label).
    m.heap.alloc_fails = true;
    assert_eq!(core::pose_rec_create(&mut m, None), None);
    assert_eq!(m.inst_count, 1);
    assert_eq!(m.sys.names(), ["pose_init7b", "pose_cleanup7b"]);
}

/// GD115E PoseRecSetup: node->[8] = w BEFORE PoseSet7; PoseGet7 TWICE
/// (the first DISCARDED — the call count is the observable, the second
/// value stores [0x1e]); ListAppendStr(node+0xe, PosePair7); the
/// SIGNED `cdq; idiv 0x64` rem vs [0x1e]−1 → Warn29(ds:0x1f94) on
/// mismatch, PoseDone7 EITHER WAY (the falls-through FLAG semantic).
#[test]
fn pose_rec_setup_double_get_and_warn_law() {
    let mut m = machine();
    let h = put_poserec(&mut m);
    // The match arm: w8 = 0xC350 → rem = −36 as u16 = 0xFFDC; w1e =
    // 0xFFDD (the SECOND get7) → expect 0xFFDC: no warn.
    m.sys.ret_pose_get7.push_back(0x1111); // discarded (0x1196)
    m.sys.ret_pose_get7.push_back(0xffdd); // stored 0x11ab
    m.sys.ret_pose_pair7.push_back(0x1122_3344);
    core::pose_rec_setup(&mut m, h, 0xc350, -7);
    assert_eq!(
        m.sys.names(),
        [
            "pose_set7",
            "pose_get7",
            "pose_get7",
            "pose_pair7",
            "list_append_str_long",
            "pose_done7"
        ]
    );
    assert_eq!(m.sys.hit("pose_set7", 0), "pose_set7(0x00000001, 0xc350, -7, 0x0)");
    assert_eq!(
        m.sys.hit("list_append_str_long", 0),
        "list_append_str_long(0x0000000f, 287454020)" // node+0xe, the dx:ax
    );
    assert_eq!(m.heap.poserec_mut(h).unwrap().w1e, 0xffdd); // the SECOND get
    // The mismatch arm: 205 % 100 = 5 ≠ 9 − 1 → Warn29(ds:0x1f94), THEN
    // PoseDone7 (the target falls into it either way).
    m.sys.calls.clear();
    m.sys.ret_pose_get7.push_back(0);
    m.sys.ret_pose_get7.push_back(9);
    core::pose_rec_setup(&mut m, h, 205, 0);
    assert_eq!(m.sys.names(), ["pose_set7", "pose_get7", "pose_get7", "pose_pair7",
        "list_append_str_long", "warn29", "pose_done7"]);
    assert_eq!(m.sys.hit("warn29", 0), "warn29(0x1f94)");
    assert_eq!(m.heap.poserec_mut(h).unwrap().w8, 205); // the 0x1176 store
}

/// GD123C: the loop-BOTTOM test (jmp first): the G_ARRAY dword count at
/// +4 is RE-READ per test (unsigned vs the movsx index); per item:
/// RefArrayFetch(G_ARRAY, i) → RefArrayCall727(G_VTB1, 8, item) — the
/// LAST result wins (the di = ax FLAG idiom). GD12AE: the verbatim
/// (vtbl, 0, 8, w) marshal.
#[test]
fn pose_rec_count_walk_and_drop8() {
    let mut m = machine();
    assert_eq!(m.g_array, FarPtr(0x5076_5074));
    assert_eq!(m.g_vtb1, FarPtr(0x4f46_4f44));
    // Three items: the count is read FOUR times (3 iterations + exit).
    for _ in 0..4 {
        m.sys.ret_read_dword_field.push_back(3);
    }
    m.sys.ret_ref_array_fetch.push_back(FarPtr(0x000a_0001));
    m.sys.ret_ref_array_fetch.push_back(FarPtr(0x000a_0002));
    m.sys.ret_ref_array_fetch.push_back(FarPtr(0x000a_0003));
    m.sys.ret_ref_array_call727.push_back(7);
    m.sys.ret_ref_array_call727.push_back(9);
    m.sys.ret_ref_array_call727.push_back(11);
    assert_eq!(core::pose_rec_count(&mut m), 11); // the LAST wins
    assert_eq!(
        m.sys.names(),
        [
            "read_dword_field", "ref_array_fetch", "ref_array_call727",
            "read_dword_field", "ref_array_fetch", "ref_array_call727",
            "read_dword_field", "ref_array_fetch", "ref_array_call727",
            "read_dword_field"
        ]
    );
    assert_eq!(m.sys.hit("read_dword_field", 0), "read_dword_field(0x50765074, 0x4)");
    assert_eq!(m.sys.hit("ref_array_fetch", 1), "ref_array_fetch(0x50765074, 1)");
    assert_eq!(
        m.sys.hit("ref_array_call727", 2),
        "ref_array_call727(0x4f464f44, 0x8, 0x000a0003)"
    );
    // The empty array: zero items → return 0, NO fetches.
    m.sys.calls.clear();
    assert_eq!(core::pose_rec_count(&mut m), 0);
    assert_eq!(m.sys.names(), ["read_dword_field"]);
    core::pose_rec_drop8(&mut m, 0x12);
    assert_eq!(m.sys.hit("ref_array_drop7", 0), "ref_array_drop7(0x4f464f44, 0x0, 0x8, 0x12)");
}

/// MID12DA: (SIGNED word@+8 / 100) * 1000 + word@+0x1e * 100 + 6 — the
/// 16-bit `cdq; idiv` + imul 0x3e8/0x64 + word add (the ROUND-1 FIX:
/// the WORD locals; wrap is behavior).
#[test]
fn menu_id_signed_div_formula() {
    let mut m = machine();
    let h = put_menu(&mut m);
    {
        let n = m.heap.menunode_mut(h).unwrap();
        n.base.0[4] = 0x3a; // word@+8 = 0x013a = 314
        n.base.0[5] = 0x01;
        n.mid.0[2] = 7; // word@+0x1e
        n.mid.0[3] = 0;
    }
    assert_eq!(core::menu_id(&mut m, h), 3 * 1000 + 7 * 100 + 6); // 3706
    {
        // The signed arm: word@+8 = 0x8032 → −32718; −32718/100 = −327
        // (truncating, cdq;idiv); (−327 as u16)·1000 wraps; +100 +6.
        let n = m.heap.menunode_mut(h).unwrap();
        n.base.0[4] = 0x32;
        n.base.0[5] = 0x80;
        n.mid.0[2] = 1;
    }
    assert_eq!(core::menu_id(&mut m, h), 786); // 0x0312, the u16 wrap
    let raw = m.heap.alloc(4).unwrap(); // a raw (ctor-less) slot: the missing-node arm
    assert_eq!(core::menu_id(&mut m, raw), 6); // 0/100·1000 + 0·100 + 6
}

// ---------------------------------------------------------------------------
// The popup pose-node family (PSC1594 / PSR1698 / PSD1706 / GE160C).
// ---------------------------------------------------------------------------

/// PSC1594: alloc 0x2b, BaseInit, the 0x1e37 stamp (METHOD-FIRST — the
/// tag cell carries the [2] far value, the method word stores raw 0),
/// ListCtor(node+5), PoseReset (the far call), tally++.
#[test]
fn pose_ctor_stamp_reset_and_count() {
    let mut m = machine();
    let h = core::pose_ctor(&mut m, None).unwrap();
    assert_eq!(m.inst_count, 1);
    assert_eq!(m.sys.names(), ["base_init", "list_ctor"]);
    assert_eq!(m.sys.hit("list_ctor", 0), "list_ctor(0x00000006)"); // node+5
    let p = m.heap.posenode(h).unwrap();
    assert_eq!(p.tag, core::POSE_TAG); // 0x1e37 (the DISCREPANCY verdict)
    assert_eq!(p.method_off, 0);
    // PoseReset ran (0x166c): the node is fresh — the reset law below.
    assert_eq!(p.mode, 1);
    assert_eq!(p.popup_id, FarPtr::NULL);
    // The null-alloc fall-through bumps too.
    m.heap.alloc_fails = true;
    assert_eq!(core::pose_ctor(&mut m, None), None);
    assert_eq!(m.inst_count, 2);
}

/// PSR1698 PoseReset: every resettable cell CLEARS (popupId, mode→1,
/// selection, cb, arg, the label block) — the store order is byte-pinned,
/// the observable is the all-cleared shape.
#[test]
fn pose_reset_clears_every_cell() {
    let mut p = core::PoseNode {
        tag: 0x1e37,
        mode: 0,
        count: 9,
        popup_id: FarPtr(0x0005_0001),
        labels: [1, 2, 3, 4],
        selection: 7,
        cb: FarPtr(0x0009_0009),
        arg: FarPtr(0x0008_0008),
        ..Default::default()
    };
    core::pose_reset(&mut p);
    assert_eq!(p.popup_id, FarPtr::NULL);
    assert_eq!(p.mode, 1);
    assert_eq!(p.selection, 0);
    assert_eq!(p.cb, FarPtr::NULL);
    assert_eq!(p.arg, FarPtr::NULL);
    assert_eq!(p.labels, [0, 0, 0, 0]);
    assert_eq!(p.count, 9); // the RefArrayBase count is NOT reset
    assert_eq!(p.tag, 0x1e37); // the stamp is NOT reset
}

/// PSD1706: dec FIRST; the method-first re-stamp; MenuCreateDrain (the
/// FAR call after the tag stores — NOT PoseReset); the gated Dispose
/// (popupId != 0:0); ListDtor(node+5, 2) push-2-first; ListFinalize;
/// mode&1 → FarFree.
#[test]
fn pose_dtor_drains_disposes_and_finalizes() {
    let mut m = machine();
    let h = put_posenode(&mut m);
    {
        let p = m.heap.posenode_mut(h).unwrap();
        p.count = 1;
        p.popup_id = FarPtr(0x0005_0001);
    }
    m.sys.ret_ref_array_remove_at.push_back(FarPtr(0x0040_0040));
    m.sys.ret_tally_free.push_back(2); // the movzx ADD into ss:[0x10]
    core::pose_dtor(&mut m, Some(h), 1);
    // −1 (dec) +2 (tally_free's add) = +1.
    assert_eq!(m.inst_count, 1);
    assert_eq!(
        m.sys.names(),
        [
            "ref_array_remove_at",
            "tally_free",
            "delete_entry",
            "apiv_dispose",
            "list_dtor",
            "list_finalize"
        ]
    );
    assert_eq!(m.sys.hit("apiv_dispose", 0), "apiv_dispose(0x00050001)");
    assert_eq!(m.sys.hit("list_dtor", 0), "list_dtor(0x00000006, 0x2)"); // push 2 FIRST
    assert_eq!(m.sys.hit("list_finalize", 0), "list_finalize(0x00000001, 0x0)");
    assert!(m.heap.posenode(h).is_none()); // m&1 → FarFree
    // The ungated shapes: empty node → no drain, no Dispose.
    let h2 = put_posenode(&mut m);
    m.sys.calls.clear();
    core::pose_dtor(&mut m, Some(h2), 2);
    assert_eq!(m.sys.names(), ["list_dtor", "list_finalize"]);
    assert_eq!(m.heap.posenode(h2).unwrap().tag, core::POSE_TAG); // re-stamped
    assert_eq!(m.inst_count, 0); // +1 −1
}

/// GE160C PoseCreateE: the ctor's twin — BaseInit, the stamp, ListOpen28
/// (= ListCtor, node+5), PoseReset, then MenuAppendAll through the
/// (a, b) WORD PAIR packed as the src far (off-low — the 4-word
/// add-sp-8 block); the null alloc bumps and skips (0x1636 fall-through).
#[test]
fn pose_create_e_packs_the_word_pair_src() {
    let mut m = machine();
    m.sys.ret_read_dword_field.push_back(0); // the src count → empty walk
    let h = core::pose_create_e(&mut m, None, 0x1122, 0x3344).unwrap();
    assert_eq!(m.inst_count, 1);
    assert_eq!(m.sys.names(), ["base_init", "list_ctor", "read_dword_field"]);
    assert_eq!(m.sys.hit("list_ctor", 0), "list_ctor(0x00000006)"); // node+5
    // pack_fp(a=off, b=seg) — the far the 0x1680 call rides.
    assert_eq!(m.sys.hit("read_dword_field", 0), "read_dword_field(0x33441122, 0x4)");
    let p = m.heap.posenode(h).unwrap();
    assert_eq!(p.tag, core::POSE_TAG);
    assert_eq!(p.mode, 1); // PoseReset ran 0x166c
    m.heap.alloc_fails = true;
    assert_eq!(core::pose_create_e(&mut m, None, 0, 0), None);
    assert_eq!(m.inst_count, 2); // the fall-through bump
}

// ---------------------------------------------------------------------------
// The append / drain / latch / commit machinery.
// ---------------------------------------------------------------------------

/// MA18B2: `new MenuEntry(entry)` allocates 0x10; the ctor runs only on
/// the non-null arm; the tally −4 is INSIDE that arm (0x18fc); the
/// append rides node+5 with the fresh (0:0 on alloc failure).
#[test]
fn append_single_new_expression_law() {
    let mut m = machine();
    let node = put_posenode(&mut m);
    core::menu_append(&mut m, node, FarPtr(0x0007_0007));
    assert_eq!(m.inst_count, -4); // the 0x18fc in-arm sub
    assert_eq!(m.sys.names(), ["entry_ctor_new", "ref_array_append"]);
    assert_eq!(m.sys.hit("entry_ctor_new", 0), "entry_ctor_new(0x00000002, 0x00070007)");
    assert_eq!(m.sys.hit("ref_array_append", 0), "ref_array_append(0x00000006, 0x00000002)");
    // The heap SHAPE: the fresh object is the 0x10 MenuEntry16 variant.
    assert!(matches!(m.heap.get(2), Some(Obj::MenuEntry16(_))));
    // The alloc-failure arm: NO ctor, NO −4, the append rides 0:0.
    m.heap.alloc_fails = true;
    core::menu_append(&mut m, node, FarPtr(0x0007_0007));
    assert_eq!(m.inst_count, -4);
    assert_eq!(m.sys.hit("ref_array_append", 1), "ref_array_append(0x00000006, 0x00000000)");
    assert_eq!(m.sys.names()[..], ["entry_ctor_new", "ref_array_append", "ref_array_append"]);
}

/// MAA17C7: the walk's per-iteration order is the count RE-READ (src+4,
/// unsigned) → the alloc-first new (push 0x10, 0x17ef) → the FETCH
/// (RefArrayFetchAt, ix = i) → the ctor → the −4 INSIDE the armed region
/// (0x1832) → RefArrayAppend(node+5, fresh) → i++.
#[test]
fn append_all_loop_order_and_inarm_tally() {
    let mut m = machine();
    let node = put_posenode(&mut m);
    let src = FarPtr(0x0030_0000);
    for _ in 0..3 {
        m.sys.ret_read_dword_field.push_back(2); // the re-read count
    }
    m.sys.ret_ref_array_fetch_at.push_back(FarPtr(0x0007_00a0));
    m.sys.ret_ref_array_fetch_at.push_back(FarPtr(0x0007_00b0));
    core::menu_append_all(&mut m, node, src);
    assert_eq!(m.inst_count, -8); // −4 per constructed entry
    assert_eq!(
        m.sys.names(),
        [
            "read_dword_field", "ref_array_fetch_at", "entry_ctor_new", "ref_array_append",
            "read_dword_field", "ref_array_fetch_at", "entry_ctor_new", "ref_array_append",
            "read_dword_field"
        ]
    );
    assert_eq!(m.sys.hit("read_dword_field", 0), "read_dword_field(0x00300000, 0x4)");
    assert_eq!(m.sys.hit("ref_array_fetch_at", 1), "ref_array_fetch_at(0x00300000, 1)");
    assert_eq!(m.sys.hit("entry_ctor_new", 0), "entry_ctor_new(0x00000002, 0x000700a0)");
    assert_eq!(m.sys.hit("ref_array_append", 1), "ref_array_append(0x00000006, 0x00000003)");
}

/// MCD1968: WHILE the +9 count is non-zero (re-read per test): remove@0
/// → (non-null) TallyFree, its WORD return ZERO-EXTENDED INTO the live
/// count (0x19c1/0x19c5), `delete e2` (slot 0, flag 3); the tail clears
/// node->selection (0x21).
#[test]
fn drain_pop_decrement_and_tally_add() {
    let mut m = machine();
    let h = put_posenode(&mut m);
    {
        let p = m.heap.posenode_mut(h).unwrap();
        p.count = 3;
        p.selection = 5;
    }
    m.sys.ret_ref_array_remove_at.push_back(FarPtr(0x7777_0001));
    m.sys.ret_ref_array_remove_at.push_back(FarPtr(0x7777_0002));
    m.sys.ret_ref_array_remove_at.push_back(FarPtr(0x7777_0003));
    m.sys.ret_tally_free.push_back(1);
    m.sys.ret_tally_free.push_back(0);
    m.sys.ret_tally_free.push_back(1);
    core::menu_create_drain(&mut m, h);
    assert_eq!(m.inst_count, 2); // the movzx ADD of 1+0+1
    assert_eq!(m.sys.names(), ["ref_array_remove_at", "tally_free", "delete_entry",
        "ref_array_remove_at", "tally_free", "delete_entry",
        "ref_array_remove_at", "tally_free", "delete_entry"]);
    assert_eq!(m.sys.hit("tally_free", 0), "tally_free(0x77770001, 0x0)"); // add sp,6
    assert_eq!(m.sys.hit("delete_entry", 2), "delete_entry(0x77770003)"); // slot 0
    let p = m.heap.posenode(h).unwrap();
    assert_eq!(p.count, 0); // the pop-and-decrement consumed the list
    assert_eq!(p.selection, 0); // the tail store 26 c7 47 21
    // An empty node: the loop-body never runs, the selection clear rides.
    m.sys.calls.clear();
    let h2 = put_posenode(&mut m);
    core::menu_create_drain(&mut m, h2);
    assert!(m.sys.calls.is_empty());
}

/// MTL1A18 SetLabels: the four words copy IN ORDER into the +0x19 block.
#[test]
fn set_labels_copies_the_block_in_order() {
    let mut m = machine();
    let h = put_posenode(&mut m);
    core::set_labels(&mut m, h, &[0xaa11, 0xbb22, 0xcc33, 0xdd44]);
    assert_eq!(m.heap.posenode(h).unwrap().labels, [0xaa11, 0xbb22, 0xcc33, 0xdd44]);
    // The shape law: SetLabels makes NO extern calls (pure stores).
    assert!(m.sys.calls.is_empty());
}

/// MM1A68 MenuMode: THE LATCH — gated on popupId != 0:0; TWO SEPARATE
/// ifs (the 0x1ab7 redundant re-test keeps them independent): SHOW
/// (+0x238) only on 0→nonzero, HIDE (+0x23c) only on nonzero→0; the mode
/// byte writes LAST, from the param (no spill, 0x1ad7-0x1adа).
#[test]
fn menu_mode_latch_two_independent_ifs() {
    let mut m = machine();
    let h = put_posenode(&mut m);
    m.heap.posenode_mut(h).unwrap().popup_id = FarPtr(0x0002_0001);
    core::menu_mode(&mut m, h, 1); // 0 → 1: SHOW
    core::menu_mode(&mut m, h, 2); // 1 → 2: NEITHER (mode≠0, cur≠0)
    core::menu_mode(&mut m, h, 0); // 2 → 0: HIDE
    assert_eq!(m.sys.names(), ["apiv_show", "apiv_hide"]);
    assert_eq!(m.sys.hit("apiv_show", 0), "apiv_show(0x00020001)"); // +0x238
    assert_eq!(m.sys.hit("apiv_hide", 0), "apiv_hide(0x00020001)"); // +0x23c
    assert_eq!(m.heap.posenode(h).unwrap().mode, 0); // the LAST write
    // The null-popup gate: the mode byte rides, NO slot calls.
    m.sys.calls.clear();
    let h2 = put_posenode(&mut m);
    core::menu_mode(&mut m, h2, 1);
    assert!(m.sys.calls.is_empty());
    assert_eq!(m.heap.posenode(h2).unwrap().mode, 1);
}

/// POP1AE2: the labels[2]/[3] gate WRAPS the body; step 2 the gated
/// Dispose; step 3 Create(items = the +0x19 label block, extra 0,
/// help ds:0x1fb4, template _ZUMEND, node, style 4) with the dx:ax
/// stored STRAIGHT into +0x15 (NEW-4); step 4 the null id →
/// ReportError(0x1fb5) + early return; step 5 mode==0 → Hide; step 6
/// the per-entry AddItem with the ONE-les (f8, fa) pair; step 7
/// CountCommit(id, selection + 1).
#[test]
fn popup_commit_seven_steps() {
    let mut m = machine();
    let h = put_posenode(&mut m);
    {
        let p = m.heap.posenode_mut(h).unwrap();
        p.labels = [0, 0, 0xaa, 0xbb]; // the gate pair
        p.popup_id = FarPtr(0x0005_0001); // the committed old popup
        p.count = 1;
        p.selection = 4;
    }
    m.sys.ret_apiv_create.push_back(FarPtr(0x0006_0002)); // the new id
    m.sys.ret_ref_array_fetch.push_back(FarPtr(0x0008_0040)); // node+5, 0
    m.sys.ret_read_word_field.push_back(0x0022); // ent->f8 (off)
    m.sys.ret_read_word_field.push_back(0x0011); // ent->fa (seg) — ONE les
    core::popup_commit(&mut m, h);
    assert_eq!(
        m.sys.names(),
        [
            "apiv_dispose",
            "apiv_create",
            "apiv_hide",
            "ref_array_fetch",
            "read_word_field",
            "read_word_field",
            "apiv_add_item",
            "apiv_count_commit"
        ]
    );
    assert_eq!(m.sys.hit("apiv_dispose", 0), "apiv_dispose(0x00050001)"); // step 2
    assert_eq!(
        m.sys.hit("apiv_create", 0),
        "apiv_create(0x0000001a, 0x0, 0x1fb4, 0x10d01338, 0x00000001, 4)" // steps 3
    );
    let p = m.heap.posenode(h).unwrap();
    assert_eq!(p.popup_id, FarPtr(0x0006_0002)); // the straight dx:ax store
    assert_eq!(m.sys.hit("ref_array_fetch", 0), "ref_array_fetch(0x00000006, 0)"); // step 6
    assert_eq!(
        m.sys.hit("apiv_add_item", 0),
        "apiv_add_item(0x00060002, 0x00110022)" // pack_fp(f8, fa)
    );
    assert_eq!(m.sys.hit("apiv_count_commit", 0), "apiv_count_commit(0x00060002, 0x5)"); // sel+1
    // The gate arms: labels[2] == 0 || labels[3] == 0 (the jne law).
    m.sys.calls.clear();
    let h2 = put_posenode(&mut m);
    m.heap.posenode_mut(h2).unwrap().labels = [0, 0, 0xaa, 0];
    core::popup_commit(&mut m, h2);
    assert!(m.sys.calls.is_empty());
    m.heap.posenode_mut(h2).unwrap().labels = [0, 0, 0, 0xbb];
    core::popup_commit(&mut m, h2);
    assert!(m.sys.calls.is_empty());
    m.heap.posenode_mut(h2).unwrap().labels = [0x11, 0x22, 0xaa, 0xbb];
    core::popup_commit(&mut m, h2); // the pair opens the body
    assert_eq!(m.sys.names()[0], "apiv_create");
    // Step 4: the null Create → ReportError + the inline epilogue.
    m.sys.calls.clear();
    let h3 = put_posenode(&mut m);
    m.heap.posenode_mut(h3).unwrap().labels = [0, 0, 1, 2];
    m.sys.ret_apiv_create.push_back(FarPtr::NULL);
    core::popup_commit(&mut m, h3);
    assert_eq!(m.sys.names(), ["apiv_create", "report_error"]);
    assert_eq!(m.sys.hit("report_error", 0), "report_error(0x1fb5)");
    assert_eq!(m.heap.posenode(h3).unwrap().popup_id, FarPtr::NULL);
}

/// MO1C36 MenuOpen: the (DWORD) bounds test first (a plain `mov al,0`
/// miss — ROUND-1 FIX); the +0x21 store; the COMMITTED (popup≠0:0)
/// CountCommit(id, selection+1) 3-word block; return 1.
#[test]
fn menu_open_bounds_and_commit() {
    let mut m = machine();
    let h = put_posenode(&mut m);
    {
        let p = m.heap.posenode_mut(h).unwrap();
        p.count = 2;
        p.selection = 5;
        p.popup_id = FarPtr(0x0002_0001);
    }
    assert_eq!(core::menu_open(&mut m, h, 2), 0); // 2 <= 2: the miss
    assert_eq!(m.heap.posenode(h).unwrap().selection, 5); // store NOT reached
    assert!(m.sys.calls.is_empty());
    assert_eq!(core::menu_open(&mut m, h, 1), 1);
    assert_eq!(m.heap.posenode(h).unwrap().selection, 1);
    assert_eq!(m.sys.calls, vec!["apiv_count_commit(0x00020001, 0x2)"]); // sel+1
    // The un-committed arm: return 1, NO CountCommit.
    m.sys.calls.clear();
    let h2 = put_posenode(&mut m);
    m.heap.posenode_mut(h2).unwrap().count = 1;
    assert_eq!(core::menu_open(&mut m, h2, 0), 1);
    assert!(m.sys.calls.is_empty());
    assert_eq!(m.heap.posenode(h2).unwrap().selection, 0);
}

/// MF1CE0 MenuFind: the register-si walk, UNSIGNED (DWORD)i < count
/// (re-read); the compare rides the string far STORED AT name+8 vs the
/// one stored AT e+8 (the ROUND-1 REWRITE); hit → i, miss → −1.
#[test]
fn menu_find_first_hit_and_miss() {
    let mut m = machine();
    let h = put_posenode(&mut m);
    m.heap.posenode_mut(h).unwrap().count = 2;
    let name = FarPtr(0x0001_0050);
    m.sys.ret_ref_array_fetch.push_back(FarPtr(0x0008_0040));
    m.sys.ret_ref_array_fetch.push_back(FarPtr(0x0008_0041));
    // Per iteration: read(name+8) = the label, read(e+8) = the entry's.
    m.sys.ret_read_dword_field.extend([0x0006_0006, 0x0005_0005, 0x0006_0006, 0x0004_0004]);
    m.sys.ret_fstrcmp.push_back(-1); // i = 0: miss
    m.sys.ret_fstrcmp.push_back(0); // i = 1: HIT
    assert_eq!(core::menu_find(&mut m, h, name), 1);
    assert_eq!(
        m.sys.names(),
        ["ref_array_fetch", "read_dword_field", "read_dword_field", "fstrcmp",
         "ref_array_fetch", "read_dword_field", "read_dword_field", "fstrcmp"]
    );
    assert_eq!(m.sys.hit("ref_array_fetch", 0), "ref_array_fetch(0x00000006, 0)"); // node+5
    assert_eq!(m.sys.hit("read_dword_field", 0), "read_dword_field(0x00010050, 0x8)");
    assert_eq!(m.sys.hit("fstrcmp", 0), "fstrcmp(0x00050005, 0x00060006)"); // e+8 vs nm+8
    assert_eq!(m.sys.hit("fstrcmp", 1), "fstrcmp(0x00040004, 0x00060006)");
    // The all-miss walk: −1, the full count walked.
    m.sys.calls.clear();
    m.sys.ret_fstrcmp.push_back(1);
    m.sys.ret_fstrcmp.push_back(1);
    assert_eq!(core::menu_find(&mut m, h, name), 0xffff);
    assert_eq!(m.sys.names().iter().filter(|n| **n == "fstrcmp").count(), 2);
}

/// FS1C99 FindSelect (the MO1C36 include law): the far MenuFind call
/// 0x1cb7; miss → `mov al,0` (NOT the pilot's 0xff00); the hit runs the
/// NEAR MenuOpen 0x1cd4 and returns ITS al.
#[test]
fn find_select_near_call_law() {
    let mut m = machine();
    let h = put_posenode(&mut m);
    {
        let p = m.heap.posenode_mut(h).unwrap();
        p.count = 2;
        p.selection = 9;
        p.popup_id = FarPtr(0x0003_0002);
    }
    m.sys.ret_ref_array_fetch.push_back(FarPtr(0x0008_0040));
    m.sys.ret_read_dword_field.extend([0x0006_0006, 0x0005_0005]); // label, entry
    m.sys.ret_fstrcmp.push_back(0); // hit at i = 0
    assert_eq!(core::find_select(&mut m, h, FarPtr(0x0001_0050)), 1);
    assert_eq!(m.heap.posenode(h).unwrap().selection, 0); // MenuOpen's store
    assert_eq!(
        m.sys.hit("apiv_count_commit", 0),
        "apiv_count_commit(0x00030002, 0x1)" // MenuOpen's commit (0+1)
    );
    // The miss arm: al = 0, selection untouched, NO commit.
    m.sys.calls.clear();
    let h2 = put_posenode(&mut m);
    m.heap.posenode_mut(h2).unwrap().count = 1;
    m.heap.posenode_mut(h2).unwrap().selection = 9;
    m.sys.ret_ref_array_fetch.push_back(FarPtr(0x0008_0040));
    m.sys.ret_read_dword_field.extend([0x0006_0006, 0x0005_0005]);
    m.sys.ret_fstrcmp.push_back(1);
    assert_eq!(core::find_select(&mut m, h2, FarPtr(0x0001_0050)), 0);
    assert_eq!(m.heap.posenode(h2).unwrap().selection, 9);
    assert_eq!(m.sys.names().iter().filter(|n| **n == "apiv_count_commit").count(), 0);
}

/// SC1D7B SetCallbacks: the two dword stores (+0x23 cb, +0x27 arg).
#[test]
fn set_callbacks_two_dword_stores() {
    let mut m = machine();
    let h = put_posenode(&mut m);
    core::set_callbacks(&mut m, h, FarPtr(0x0009_1234), FarPtr(0x0008_5678));
    let p = m.heap.posenode(h).unwrap();
    assert_eq!(p.cb, FarPtr(0x0009_1234));
    assert_eq!(p.arg, FarPtr(0x0008_5678));
    assert!(m.sys.calls.is_empty()); // pure stores
}

/// GF1DCB CommitDispatch (the APIVTBL +0x254 slot): CommitQuery rides
/// the node's popupId; selection = count − 1 (the dec ax rides the
/// return, ONE expression); the node's OWN +0x23 method pointer fires
/// with the +0x27 LONG arg (seg-first), gated on the dword test.
#[test]
fn commit_dispatch_query_dec_and_cb() {
    let mut m = machine();
    let h = put_posenode(&mut m);
    {
        let p = m.heap.posenode_mut(h).unwrap();
        p.popup_id = FarPtr(0x0005_0001);
        p.cb = FarPtr(0x0009_0009);
        p.arg = FarPtr(0x0008_0008);
        p.selection = 9;
    }
    m.sys.ret_apiv_commit_query.push_back(3);
    core::commit_dispatch(&mut m, h);
    assert_eq!(m.heap.posenode(h).unwrap().selection, 2); // count − 1
    assert_eq!(m.sys.names(), ["apiv_commit_query", "cb_invoke"]);
    assert_eq!(m.sys.hit("apiv_commit_query", 0), "apiv_commit_query(0x00050001)");
    assert_eq!(m.sys.hit("cb_invoke", 0), "cb_invoke(0x00090009, 0x00080008)");
    // The null-cb arm: the selection store rides, the callback does not.
    m.sys.calls.clear();
    let h2 = put_posenode(&mut m);
    m.sys.ret_apiv_commit_query.push_back(0);
    core::commit_dispatch(&mut m, h2);
    assert_eq!(m.sys.names(), ["apiv_commit_query"]);
    assert_eq!(m.heap.posenode(h2).unwrap().selection, 0xffff); // 0 − 1
}

/// GF1DA8 CommitForward: the two-word forwarder passes ONLY its SECOND
/// far parameter ([bp+0xa/0xc]) on — the first is the ?-semantic spare.
#[test]
fn commit_forward_drops_its_first_argument() {
    let mut m = machine();
    let h = put_posenode(&mut m);
    m.heap.posenode_mut(h).unwrap().popup_id = FarPtr(0x0005_0001);
    m.sys.ret_apiv_commit_query.push_back(1);
    core::commit_forward(&mut m, FarPtr(0xdead_beef), h); // h is Far
    assert_eq!(m.sys.calls, vec!["apiv_commit_query(0x00050001)"]);
    assert_eq!(m.heap.posenode(h).unwrap().selection, 0);
}

// ---------------------------------------------------------------------------
// The trivial returns + the heap put/get shapes.
// ---------------------------------------------------------------------------

/// MCI0CC2 ColorIndex is `mov ax,2; retf` (the census label was wrong);
/// GD1221 PoseRecGetMinus1 is the double 0xffff literal (−1L).
#[test]
fn color_index_is_two_and_get_minus1_is_minus_one() {
    assert_eq!(core::color_index(), 2);
    assert_eq!(core::pose_rec_get_minus1(), -1);
}

/// The band's five Obj variants: alloc → put → typed-accessor get, the
/// wrong-variant shape reads None, free empties the slot (the C's
/// FarAlloc/FarFree put/get shapes).
#[test]
fn heap_put_get_shapes_for_the_five_band_variants() {
    let mut m = machine();
    let menu = m.heap.alloc(core::SZ_MENU_NODE).unwrap();
    m.heap.put(menu, Obj::MenuNode(Box::default()));
    let e16 = m.heap.alloc(core::SZ_MENU_ENTRY).unwrap();
    m.heap.put(e16, Obj::MenuEntry16(core::MenuEntry::default()));
    let p26 = m.heap.alloc(core::SZ_POSE26).unwrap();
    m.heap.put(p26, Obj::Pose26(Box::default()));
    let pnode = m.heap.alloc(core::SZ_POSE_NODE).unwrap();
    m.heap.put(pnode, Obj::PoseNode(Box::default()));
    let prec = m.heap.alloc(core::SZ_POSE_REC).unwrap();
    m.heap.put(prec, Obj::PoseRec(Box::default()));
    assert!(m.heap.menunode(menu).is_some());
    assert!(matches!(m.heap.get(e16), Some(Obj::MenuEntry16(_))));
    assert!(m.heap.pose26_mut(p26).is_some());
    assert!(m.heap.posenode(pnode).is_some());
    assert!(m.heap.poserec_mut(prec).is_some());
    // The wrong-variant shapes: None, no panic.
    assert!(m.heap.pose26_mut(pnode).is_none());
    assert!(m.heap.menunode_mut(prec).is_none());
    assert!(m.heap.posenode(menu).is_none());
    // The free shape.
    m.heap.free(menu);
    assert!(m.heap.menunode_mut(menu).is_none());
    assert_eq!(core::far_ptr(menu), FarPtr(menu as u32)); // the slot's far value
}


