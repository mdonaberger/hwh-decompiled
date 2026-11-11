//! Textlist-band gates (src2 wave 3, MAIN16 gid 0x1108/0x1160): the text
//! externs the panes drive, pinned as recorder sequences over the SHARED
//! ds:0x10 tally cell — TextListInit's +1 per construction, the ClipPaste
//! arms (A: the private 0x3a19 format + ARM C walk; B: the CR-strip copy
//! loop; the null-si epilogue), `Grow34`'s `len = Len1(h)` re-derive, and
//! the PropFree `release33 −1` low-word vs `add_tally +1` law on the ONE
//! packed-LONG cell.
//! law: textlist.rs (JW0E42/KB12CC/KC13E5/KD14FA band 0x1108; NX133D fn23
//! band 0x1160; JA025C/JD05FE the prop quartet).

use std::collections::VecDeque;

use hwh_logic::textlist::{
    len1, LineRange, Ord33Host, PaneHost, Prop, PropHost, TextList, TextPane, CF_TEXT, FMT_3A19,
    PROP_VT, TXT_VT,
};

// ---------------------------------------------------------------------------
// Recording mocks (the tests/core.rs MockCore convention: one canonical
// `name(args)` record per extern, one scripted FIFO per method).
// ---------------------------------------------------------------------------

fn next<T: Default>(q: &mut VecDeque<T>) -> T {
    q.pop_front().unwrap_or_default()
}

fn w(v: u16) -> String {
    format!("{v:#06x}")
}

/// The h:u32 far cells render 8 hexes.
fn hw(v: u32) -> String {
    format!("{v:#010x}")
}

fn bytes(b: &[u8]) -> String {
    b.iter().map(|x| format!("{x:#04x}")).collect::<Vec<_>>().join(" ")
}

#[derive(Default)]
pub struct MockOrd33 {
    pub calls: Vec<String>,
    pub ret_ord33_build: VecDeque<Vec<u8>>,
}

impl Ord33Host for MockOrd33 {
    fn ord33_build(&mut self, r: &hwh_logic::textlist::LineRange) -> Vec<u8> {
        self.calls
            .push(format!("ord33_build([{}, {}))", r.start, r.end));
        next(&mut self.ret_ord33_build)
    }
}

#[derive(Default)]
pub struct MockProp {
    pub calls: Vec<String>,
    pub ret_push_free55: VecDeque<u16>,
    pub ret_api_vtbl_148: VecDeque<u16>,
    pub ret_api_vtbl_4: VecDeque<u32>,
    pub ret_far_alloc: VecDeque<u32>,
    pub ret_handle_pair_46: VecDeque<u32>,
    pub ret_handle_word_8: VecDeque<u16>,
}

impl MockProp {
    pub fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }
    pub fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls.iter().map(String::as_str).filter(|c| c.starts_with(&head)).collect()
    }
    pub fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
}

impl PropHost for MockProp {
    fn prop_ops22(&mut self, a: u16, b: u16) {
        self.calls.push(format!("prop_ops22({}, {})", w(a), w(b)));
    }
    fn prop_drop22(&mut self, _p: &Prop, flag: u16) {
        self.calls.push(format!("prop_drop22(&p, {})", w(flag)));
    }
    fn push_free55(&mut self, ent: u32, flag: u16) -> u16 {
        self.calls.push(format!("push_free55({}, {})", hw(ent), w(flag)));
        next(&mut self.ret_push_free55)
    }
    fn api_vtbl_8(&mut self, h8_pair: u32) {
        self.calls.push(format!("api_vtbl_8({})", hw(h8_pair)));
    }
    fn api_vtbl_60(&mut self, _this: &Prop, h8_pair: u32) {
        self.calls.push(format!("api_vtbl_60(&p, {})", hw(h8_pair)));
    }
    fn api_vtbl_148(&mut self, f16: u16, f10: u16, f0e: u16, l0: i32, dg: u16) -> u16 {
        self.calls.push(format!(
            "api_vtbl_148({}, {}, {}, {}, {})",
            w(f16),
            w(f10),
            w(f0e),
            l0,
            w(dg)
        ));
        next(&mut self.ret_api_vtbl_148)
    }
    fn api_vtbl_4(&mut self, f0c: u16, f12: u16, f14: u16) -> u32 {
        self.calls.push(format!("api_vtbl_4({}, {}, {})", w(f0c), w(f12), w(f14)));
        next(&mut self.ret_api_vtbl_4)
    }
    fn block_copy22(&mut self, from_pair: u32, to_h: u32) {
        self.calls.push(format!("block_copy22({}, {})", hw(from_pair), hw(to_h)));
    }
    fn clip_apply22(&mut self, h: u32, r1: [u16; 4], _r2: [u16; 4]) {
        self.calls.push(format!(
            "clip_apply22({}, [{}, {}, {}, {}])",
            hw(h),
            w(r1[0]),
            w(r1[1]),
            w(r1[2]),
            w(r1[3])
        ));
    }
    fn rect_copy1(&mut self, x1: u16, x2: u16, y1: u16, y2: u16) {
        self.calls.push(format!("rect_copy1({}, {}, {}, {})", w(x1), w(x2), w(y1), w(y2)));
    }
    fn release_show2(&mut self, h: u32) {
        self.calls.push(format!("release_show2({})", hw(h)));
    }
    fn release_hide2(&mut self, h: u32) {
        self.calls.push(format!("release_hide2({})", hw(h)));
    }
    fn far_alloc(&mut self, cb: u16) -> u32 {
        self.calls.push(format!("far_alloc({})", w(cb)));
        next(&mut self.ret_far_alloc)
    }
    fn handle_pair_46(&mut self, h: u32) -> u32 {
        self.calls.push(format!("handle_pair_46({})", hw(h)));
        next(&mut self.ret_handle_pair_46)
    }
    fn handle_word_8(&mut self, h: u32) -> u16 {
        self.calls.push(format!("handle_word_8({})", hw(h)));
        next(&mut self.ret_handle_word_8)
    }
    fn itab_rel0(&mut self, ent: u32, flag: u16) {
        self.calls.push(format!("itab_rel0({}, {})", hw(ent), w(flag)));
    }
}

#[derive(Default)]
pub struct MockPane {
    pub calls: Vec<String>,
    pub ret_ord42_extents: VecDeque<(i32, i32)>,
    pub ret_ord42_query: VecDeque<i32>,
    pub ret_find5: VecDeque<i32>,
    pub ret_find42: VecDeque<u32>,
    pub ret_u60_get_hwnd: VecDeque<u16>,
    pub ret_u139_fetch: VecDeque<u16>,
    pub ret_u142_fetch: VecDeque<u16>,
    pub ret_k18_lock: VecDeque<Vec<u8>>,
    pub ret_k20_size: VecDeque<i32>,
    pub ret_eh_release55: VecDeque<u16>,
    pub ret_line_extract_len: VecDeque<u32>,
    pub ret_ord33_build: VecDeque<Vec<u8>>,
}

impl MockPane {
    fn push(&mut self, s: String) {
        self.calls.push(s);
    }
    /// The last N extern NAMES — the ORDER laws.
    pub fn tail(&self, n: usize) -> Vec<&str> {
        self.calls
            .iter()
            .rev()
            .take(n)
            .rev()
            .map(|c| c.split('(').next().unwrap())
            .collect()
    }
    pub fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }
    pub fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls
            .iter()
            .map(String::as_str)
            .filter(|c| c.starts_with(&head))
            .collect()
    }
    pub fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
}

impl PaneHost for MockPane {
    fn ord24_get(&mut self, arr: u32, i: i32) -> u32 {
        self.push(format!("ord24_get({}, {})", hw(arr), i));
        0
    }
    fn text_release33(&mut self, item: u32) {
        self.push(format!("text_release33({})", hw(item)));
    }
    fn ord44_relink(&mut self, _this: &mut TextPane) {
        self.push("ord44_relink(&pane)".into());
    }
    fn ord44_bind(&mut self, _this: &mut TextPane, p0: u32, w2: u16, p4: u32, c: u16, d: u16) {
        self.push(format!("ord44_bind(&pane, {}, {}, {}, {}, {})", hw(p0), w(w2), hw(p4), w(c), w(d)));
    }
    fn find5(&mut self, lst: u32, key: u32) -> i32 {
        self.push(format!("find5({}, {})", hw(lst), hw(key)));
        next(&mut self.ret_find5)
    }
    fn add5(&mut self, lst: u32, key: u32) {
        self.push(format!("add5({}, {})", hw(lst), hw(key)));
    }
    fn ord42_query(&mut self, _this: &mut TextPane, a: u32, b: u32, c: u16, d: u16) -> i32 {
        self.push(format!("ord42_query(&pane, {}, {}, {}, {})", hw(a), hw(b), w(c), w(d)));
        next(&mut self.ret_ord42_query)
    }
    fn find42(&mut self, _this: &mut TextPane, zero: u32) -> u32 {
        self.push(format!("find42(&pane, {})", hw(zero)));
        next(&mut self.ret_find42)
    }
    fn ord42_extents(&mut self, _this: &mut TextPane) -> (i32, i32) {
        self.push("ord42_extents(&pane)".into());
        next(&mut self.ret_ord42_extents)
    }
    fn ord42_sync(&mut self, _this: &mut TextPane) {
        self.push("ord42_sync(&pane)".into());
    }
    fn ord35_call(&mut self, off: u16, item: u32, pair: u32) {
        self.push(format!("ord35_call({}, {}, {})", w(off), hw(item), hw(pair)));
    }
    fn ord12_call(&mut self, off: u16, item: u32) {
        self.push(format!("ord12_call({}, {})", w(off), hw(item)));
    }
    fn ord12_fwd3(&mut self, off: u16, a: u16, b: u16, c: u16) {
        self.push(format!("ord12_fwd3({}, {}, {}, {})", w(off), w(a), w(b), w(c)));
    }
    fn ord12_fwd4(&mut self, off: u16, a: u16, b: u16, c: u16, d: u16) {
        self.push(format!("ord12_fwd4({}, {}, {}, {}, {})", w(off), w(a), w(b), w(c), w(d)));
    }
    fn ord12_fwd2(&mut self, off: u16, a: u16, b: u16) {
        self.push(format!("ord12_fwd2({}, {}, {})", w(off), w(a), w(b)));
    }
    fn assert29(&mut self, cell: u16) {
        self.push(format!("assert29({})", w(cell)));
    }
    fn ord2_insert(&mut self, sel: u32, s: &[u8], a: i32, b: i32, c: i32, d: i32, e: i32) {
        self.push(format!(
            "ord2_insert({}, [{}], {}, {}, {}, {}, {})",
            hw(sel),
            bytes(s),
            a,
            b,
            c,
            d,
            e
        ));
    }
    fn ord8_add(&mut self, sel: u32, item: &TextList) {
        self.push(format!("ord8_add({}, len={})", hw(sel), item.len));
    }
    fn ord10_show(&mut self, pair: &[u8]) {
        self.push(format!("ord10_show([{}])", bytes(pair)));
    }
    fn ord33_release(&mut self, _l: &mut TextList, flag: u16) {
        self.push(format!("ord33_release(&l, {})", w(flag)));
    }
    fn line_extract_1d6a(&mut self, l: &TextList, a: i32, b: i32) -> TextList {
        self.push(format!("line_extract_1d6a(&l(len={}), {}, {})", l.len, a, b));
        TextList { vt: TXT_VT, len: next(&mut self.ret_line_extract_len), buf: vec![0], cap: 1 }
    }
    fn ord33_build(&mut self, l: &TextList) -> Vec<u8> {
        self.push(format!("ord33_build(&l(len={}))", l.len));
        next(&mut self.ret_ord33_build)
    }
    fn trio_reg55(&mut self) {
        self.push("trio_reg55()".into());
    }
    fn ord48_ctor(&mut self, slot: u16) {
        self.push(format!("ord48_ctor({})", w(slot)));
    }
    fn ord48_dtor(&mut self, slot: u16, flag: u16) {
        self.push(format!("ord48_dtor({}, {})", w(slot), w(flag)));
    }
    fn eh_release55(&mut self, _obj: &TextList, flag: u16) -> u16 {
        self.push(format!("eh_release55(&l, {})", w(flag)));
        next(&mut self.ret_eh_release55)
    }
    fn itab_rel0(&mut self, _obj: &TextList, flag: u16) {
        self.push(format!("itab_rel0(&l, {})", w(flag)));
    }
    fn api_clip_open(&mut self) {
        self.push("api_clip_open()".into());
    }
    fn api_clip_close(&mut self) {
        self.push("api_clip_close()".into());
    }
    fn u60_get_hwnd(&mut self) -> u16 {
        self.push("u60_get_hwnd()".into());
        next(&mut self.ret_u60_get_hwnd)
    }
    fn u137_open(&mut self, hwnd: u16) {
        self.push(format!("u137_open({})", w(hwnd)));
    }
    fn u138_close(&mut self) {
        self.push("u138_close()".into());
    }
    fn u139_fetch(&mut self, fmt: u16) -> u16 {
        self.push(format!("u139_fetch({})", w(fmt)));
        next(&mut self.ret_u139_fetch)
    }
    fn u142_fetch(&mut self, fmt: u16) -> u16 {
        self.push(format!("u142_fetch({})", w(fmt)));
        next(&mut self.ret_u142_fetch)
    }
    fn k18_lock(&mut self, h: u16) -> Vec<u8> {
        self.push(format!("k18_lock({})", w(h)));
        next(&mut self.ret_k18_lock)
    }
    fn k19_unlock(&mut self, h: u16) {
        self.push(format!("k19_unlock({})", w(h)));
    }
    fn k20_size(&mut self, h: u16) -> i32 {
        self.push(format!("k20_size({})", w(h)));
        next(&mut self.ret_k20_size)
    }
    fn sub_set_dirty14(&mut self, sub: u32) {
        self.push(format!("sub_set_dirty14({})", hw(sub)));
    }
    fn vt_redraw(&mut self, _this: &mut TextPane, e16: i32, e12: i32) {
        self.push(format!("vt_redraw(&pane, {}, {})", e16, e12));
    }
}

// ---------------------------------------------------------------------------
// Gates
// ---------------------------------------------------------------------------

/// JW0E42 0x1108:0x0e42 `TextListInit` fn30: the null-src arm (0x0ef4 len=0;
/// 0x0f00 cap=1; 0x0f0c HAlloc(1); 0x0f24 *h = 0) and the src arm (0x0e93
/// len = (LONG)(WORD)Len1(src); 0x0eb0 cap = len+1; 0x0ec2 HAlloc; 0x0ee6
/// Move1) BOTH price ds:0x10 += 1 (0x0f2c) — one tally tick per
/// construction, and the vt stamp {0x1de3} lands at +0.
#[test]
fn text_list_init_counts_one_per_construction() {
    let mut t = hwh_logic::textlist::Tally(0);

    let e = TextList::init(None, None, &mut t);
    assert_eq!(t.0, 1, "the null-src arm's +1 (JW0E42 0x0f2c)");
    assert_eq!((e.vt, e.len, e.cap), (TXT_VT, 0, 1), "len=0, cap=1, the vt stamp (0x0ef4/0x0f00)");
    assert_eq!(e.buf, vec![0u8], "*h = 0 — the explicit NUL (0x0f24)");

    let s = TextList::init(None, Some(b"Hi"), &mut t);
    assert_eq!(t.0, 2, "the src arm's +1 — ONE per construction (0x0e93..0x0f2c)");
    assert_eq!((s.len, s.cap), (2, 3), "len = Len1(src) = 2, cap = len + 1 (0x0e93/0x0eb0)");
    assert_eq!(&s.buf[..3], b"Hi\0", "Move1 copies NUL-inclusive (BYTE LAW round 86: seg1:0x0f26 = repne scasb + not cx + rep movsb, len+1)");
}

/// KB12CC 0x1108:0x12cc `TextAlloc2` fn32: cap = n+1 when n > 0 (0x1320 jle
/// / 0x1337), else 1; the n+1 LONG add wraps; tally += 1 (0x1368).
/// KD14FA 0x1108:0x14fa `TextOf` fn36: len = src->[0x10] − src->[0xc] (the
/// 66 sub form, 0x1542); the ord33:0x1c24 dup fires (0x156e) BEFORE the
/// 0x1585 tally tick.
#[test]
fn text_alloc2_and_textof_price_one_tick() {
    let mut t = hwh_logic::textlist::Tally(0);
    let mut h = MockOrd33::default();
    h.ret_ord33_build.push_back(b"DUP\0".to_vec());

    let a = TextList::alloc(None, 5, &mut t);
    assert_eq!((a.len, a.cap), (0, 6), "cap = n + 1 with len 0 (KB12CC 0x1337)");
    assert_eq!(t.0, 1, "TextAlloc2's +1 (KB12CC 0x1368)");

    let r = LineRange { start: 2, end: 7 };
    let o = TextList::of(None, &r, &mut h, &mut t);
    assert_eq!(h.calls, vec!["ord33_build([2, 7))".to_string()],
        "TextDupN(src) is TextOf's only extern (KD14FA 0x156e)");
    assert_eq!((o.len, o.cap), (5, 6), "len = 0x10 − 0xc = 5, cap = len + 1 (KD14FA 0x1542/0x155a)");
    assert_eq!(t.0, 2, "TextOf's +1 AFTER the dup (KD14FA 0x1585)");
}

/// KC13E5 0x1108:0x13e5 `Grow34` fn34: the UNSIGNED ja gate (n > cap,
/// 0x01405); cap = n+1; Move1 + Free1; then `len = (WORD)Len1(h)` (0x01467)
/// — len RE-DERIVES from the actual string, never n. The companion
/// `EntryQuery` law (KC13E5 fn35 0x01486): Grow34(this, +4 + src->+4), the
/// copy at the (WORD)+4 offset, then +4 += src->+4 (0x14e8).
#[test]
fn grow34_rederives_len_from_len1() {
    let mut t = hwh_logic::textlist::Tally(0);
    let mut l = TextList::init(None, Some(b"Susan"), &mut t);
    assert_eq!((l.len, l.cap), (5, 6), "the seeded string");

    l.grow(10);
    assert_eq!(l.cap, 11, "cap = n + 1 (KC13E5 0x01405)");
    assert_eq!(l.len, 5, "len = Len1(h) = 5 — NOT n = 10 (KC13E5 0x01467 THE GROW LAW)");
    assert_eq!(&l.buf[..6], b"Susan\0", "Move1 preserved the string (0x01416..0x01448)");

    // EntryQuery: "Susan" + "X" ⇒ len 6, content "SusanX" — Grow34 priced
    // the phantom space byte out via the re-derive.
    let mut src = TextList::init(None, Some(b"X"), &mut t);
    src.len = 1;
    l.entry_query(&src);
    assert_eq!(l.len, 6, "+4 += src->+4 (KC13E5 0x14e8)");
    assert_eq!(&l.buf[..7], b"SusanX\0", "Move1 at the (WORD)+4 offset (KC13E5 0x014d4)");
}

/// JA025C 0x1108:0x0356 `PropFree` fn04: ds:0x10 −= 1 FIRST (0x0377, before
/// the 0x0382 null skip); the +0x18 arm vcalls APIVTBL+8 (0x03a9); the +0x19
/// arm does `ds:0x10 += (LONG)(WORD)PushFree55(ent, 0)` (0x03d2) — the ONE
/// packed-LONG tally cell: the release33 decrement rides the LOW word, the
/// PushFree result adds onto the SAME cell — then itab[0](ent, 3) and
/// Drop22(p, 0) (0x040c).
#[test]
fn prop_free_counter_is_one_cell_minus_one_plus_push_free() {
    let mut t = hwh_logic::textlist::Tally(10);
    let mut h = MockProp::default();
    h.ret_push_free55.push_back(1);
    let p = Prop {
        vt: PROP_VT,
        h8: 0x88,
        f0c: 0x1234,
        f0e: 1,
        f10: 2,
        f12: 3,
        f14: 4,
        f16: 0xb,
        live18: 1,
        h19: 0x99,
        f1d: 0,
    };
    Prop::free(Some(p), 0, &mut h, &mut t);
    assert_eq!(t.0, 10, "−1 (0x0377) + (LONG)(WORD)PushFree55 = +1 (0x03d2): ONE cell, net 0");
    assert_eq!(
        h.names(),
        vec!["api_vtbl_8", "push_free55", "itab_rel0", "prop_drop22"],
        "the live18 arm, the h19 arm's pair, then Drop22 — in ORDER (JA025C 0x03a9/0x03d2/0x03e2/0x040c)"
    );
    assert_eq!(h.hit("api_vtbl_8", 0), "api_vtbl_8(0x00000088)", "vcall es:[bx+8](&+8 pair)");
    assert_eq!(h.hit("push_free55", 0), "push_free55(0x00000099, 0x0000)", "PushFree55(ent, 0)");
    assert_eq!(h.hit("itab_rel0", 0), "itab_rel0(0x00000099, 0x0003)", "itab[0](ent, 3)");
    assert_eq!(h.hit("prop_drop22", 0), "prop_drop22(&p, 0x0000)", "Drop22(p, 0)");

    // The WORD result zero-extends: (LONG)(WORD)2 → +2 on the SAME cell.
    let mut t = hwh_logic::textlist::Tally(10);
    let mut h = MockProp::default();
    h.ret_push_free55.push_back(2);
    let p = Prop { vt: PROP_VT, h8: 0, f0c: 0, f0e: 0, f10: 0, f12: 0, f14: 0, f16: 0xb, live18: 0, h19: 0x99, f1d: 0 };
    Prop::free(Some(p), 0, &mut h, &mut t);
    assert_eq!(t.0, 11, "−1 + (LONG)(WORD)2 = +1 net — zero-extended, not sign-extended");
    assert_eq!(h.names(), vec!["push_free55", "itab_rel0", "prop_drop22"],
        "live18 == 0 keeps the APIVTBL+8 arm off (JA025C 0x0397 je)");

    // The NULL arm: only the 0x0377 decrement lands.
    let mut t = hwh_logic::textlist::Tally(7);
    let mut h = MockProp::default();
    Prop::free(None, 1, &mut h, &mut t);
    assert_eq!(t.0, 6, "the 0x0377 decrement fires BEFORE the 0x0382 null skip");
    assert!(h.calls.is_empty(), "the null arm calls nothing");
}

/// JD05FE 0x1108:0x0667 `PropLoad` fn12 (JA fn03's 0x0314 near-callee): the
/// +0x148 api slot (0x069c); the +8/+0xa pair from APIVTBL+0x4(+0xc, +0x12,
/// +0x14) (0x06b6..0x06dd — the fn12 header's byte accounting; the body
/// render omits it); FarAlloc(0x14) (0x06de); the SUCCESS path's
/// `ds:0x10 −= 1` quirk (0x0710 — inside the h != 0 arm, AFTER BlockCopy22);
/// +0x19/+0x18/+8/+0x0c stitching (0x0723..0x076c); +0x1d → ReleaseShow2
/// (0x077e) else nothing here.
#[test]
fn prop_load_success_path_decrements_tally() {
    let mut t = hwh_logic::textlist::Tally(0);
    let mut h = MockProp::default();
    h.ret_api_vtbl_148.push_back(0x777);
    h.ret_api_vtbl_4.push_back(0x99);
    h.ret_far_alloc.push_back(0x42);
    h.ret_handle_pair_46.push_back(0xaabb);
    h.ret_handle_word_8.push_back(0xcc);
    let mut p = Prop { vt: PROP_VT, h8: 0x88, f0c: 0xffff, f0e: 1, f10: 2, f12: 3, f14: 4, f16: 0xb, live18: 0, h19: 0, f1d: 0 };
    p.load(&mut t, &mut h);
    assert_eq!(
        h.names(),
        vec![
            "api_vtbl_148", "api_vtbl_4", "far_alloc", "block_copy22", "handle_pair_46",
            "api_vtbl_60", "handle_word_8",
        ],
        "the load ladder's ORDER (JD05FE 0x069c..0x076c)"
    );
    assert_eq!(h.hit("api_vtbl_148", 0),
        format!("api_vtbl_148({}, {}, {}, 0, {})", w(0xb), w(2), w(1), w(hwh_logic::textlist::DG_2396)),
        "+0x148(f16, f10, f0e, 0, ds:0x2396) (JD05FE 0x069c)");
    assert_eq!(h.hit("api_vtbl_4", 0), format!("api_vtbl_4({}, {}, {})", w(0x777), w(3), w(4)),
        "+0x4(+0xc, +0x12, +0x14) — the fresh 148 result feeds it (JD05FE 0x06b6..0x06dd)");
    assert_eq!(h.hit("far_alloc", 0), "far_alloc(0x0014)", "h = FarAlloc(0x14) (JD05FE 0x06de)");
    assert_eq!(h.hit("block_copy22", 0), "block_copy22(0x00000099, 0x00000042)",
        "BlockCopy22(+8, h) sources the api_vtbl_4 pair, not the stale ctor 0x88 (JD05FE 0x0702)");
    assert_eq!(t.0, -1, "THE 0x0710 success-path decrement quirk");
    assert_eq!((p.h19, p.live18, p.h8, p.f0c), (0x42, 1, 0xaabb, 0xcc),
        "the +0x19/+0x18/+8/+0x0c stitches (JD05FE 0x0723/0x072e/0x0736/0x076c)");
    // f1d == 0 → no ReleaseShow2.
    assert!(h.hits("release_show2").is_empty(), "the +0x1d arm is off (JD05FE 0x0774 jz)");
}

/// NX133D 0x1160:0x133d `ClipPaste45` fn23 ARM A (di != 0 — the private
/// 0x3a19 format wins): the OList48 head ctor pair ([bp-0xe] objE then
/// [bp-0x1a] objA, ord48:0x09d2) → TrioReg55 (0x1358) → APIVTBL+0x294 open
/// (0x138f) → Ord42Extents (0x13a5) → U137Open(U60()) (0x13ad/0x13b3) →
/// U142Fetch (0x13bb) → K18Lock (0x13c7) → TextListInit34 (0x13fb, tally
/// +1) → THE −4 QUIRK (0x1402) → K19Unlock (0x141e) → the SECOND U137Open
/// (0x1423) → the ARM C walk → the epilogue → the Ord48Dtor x2 (flag 2)
/// scope-end release after the slot-0x290 close (NX133D epilog).
#[test]
fn clip_paste_arm_a_private_format_and_the_minus4_quirk() {
    let mut t = hwh_logic::textlist::Tally(0);
    let mut h = MockPane::default();
    h.ret_ord42_extents.push_back((10, 20));
    h.ret_ord42_extents.push_back((11, 21));
    h.ret_u60_get_hwnd.push_back(0x5a);
    h.ret_u60_get_hwnd.push_back(0x5a);
    h.ret_u142_fetch.push_back(5);
    h.ret_k18_lock.push_back(b"a< b".to_vec());
    h.ret_eh_release55.push_back(1);
    h.ret_ord33_build.push_back(b"a< b".to_vec());
    let mut pane = TextPane { sel66: 0x40, sub60: 0x60, ..TextPane::default() };
    pane.clip_paste(&mut h, &mut t);

    assert_eq!(h.names()[..2], ["ord48_ctor", "ord48_ctor"],
        "the OList48 head ctor pair BEFORE TrioReg55 (NX133D head: the two [bp-0xe]/[bp-0x1a] locals)");
    assert_eq!(h.hit("ord48_ctor", 0), format!("ord48_ctor({})", w(0xe)), "objE first (declaration order)");
    assert_eq!(h.hit("ord48_ctor", 1), format!("ord48_ctor({})", w(0x1a)), "then objA");
    assert_eq!(h.hit("u142_fetch", 0), format!("u142_fetch({:#06x})", FMT_3A19),
        "U142Fetch(0x3a19) is the FIRST fetch (NX133D 0x13bb)");
    assert_eq!(h.hit("k18_lock", 0), "k18_lock(0x0005)", "text = K18Lock(di)");
    assert_eq!(h.hits("k19_unlock").len(), 1, "the unlock rides the ARM A ladder (NX133D 0x141e)");
    assert_eq!(h.hits("u137_open").len(), 2, "the SECOND U137Open (NX133D 0x1423)");

    // ARM C (the render law): the one-step FindChar ladder admits ONE
    // insert — the whole remaining tail (NX133D 0x15c3..0x185d header note).
    assert_eq!(
        h.names()[12..],
        [
            "line_extract_1d6a", "ord33_build", "ord33_release", "ord10_show", "ord2_insert",
            "eh_release55", "itab_rel0", "sub_set_dirty14", "ord42_extents", "ord42_sync",
            "ord42_extents", "vt_redraw", "api_clip_close", "ord48_dtor", "ord48_dtor",
        ],
        "ARM C's single-tail insert + the epilogue ORDER + the Ord48Dtor x2 (flag 2) AFTER the close \
         (NX133D 0x1722..0x18d8 + the epilog line)"
    );
    assert_eq!(h.hit("line_extract_1d6a", 0), "line_extract_1d6a(&l(len=4), 0, 4)",
        "Extract34(0, len) — the whole tail (NX133D 0x16f4/0x1722)");
    assert_eq!(h.hit("ord2_insert", 0),
        format!("ord2_insert(0x00000040, [{}], -1, -1, 0, 0, 0)", bytes(b"a< b")),
        "Ord2Insert(+0x66, pair, −1, −1, 0, 0, 0) — the Ord33Build'd pair (NX133D 0x1780)");
    assert_eq!(h.hit("ord48_dtor", 0), format!("ord48_dtor({}, {})", w(0x1a), w(2)),
        "~objA first — reverse construction (C++ law [INFERENCE]; the flag-2 pair is header-fact)");
    assert_eq!(h.hit("ord48_dtor", 1), format!("ord48_dtor({}, {})", w(0xe), w(2)), "then ~objE");

    // THE COUNTER: +1 (TextListInit) − 4 (the 0x1402 quirk) + 1
    // (EhRelease55's WORD result) = −2 net on the shared cell.
    assert_eq!(t.0, -2, "+1 −4 +1 on ONE packed-LONG cell (NX133D 0x13fb/0x1402/0x158e)");
}

/// NX133D fn23 ARM B (di == 0 → CF_TEXT): the CR-strip copy loop (0x14df..
/// 0x1523 — skip 0x0a, keep EVERYTHING else incl. CR), the NUL (0x1529),
/// Ord34End1 = SyncLen (0x1537), then Ord2Insert (0x1570) and the fresh
/// release ladder (0x158e/0x15b3).
#[test]
fn clip_paste_arm_b_cr_strip_loop() {
    let mut t = hwh_logic::textlist::Tally(0);
    let mut h = MockPane::default();
    h.ret_ord42_extents.push_back((10, 20));
    h.ret_ord42_extents.push_back((11, 21));
    h.ret_u60_get_hwnd.push_back(0x5a);
    h.ret_u60_get_hwnd.push_back(0x5a);
    h.ret_u142_fetch.push_back(0); // ARM B
    h.ret_u139_fetch.push_back(1);
    h.ret_k20_size.push_back(6);
    h.ret_k18_lock.push_back(b"ab\r\ncd".to_vec());
    h.ret_eh_release55.push_back(1);
    let mut pane = TextPane { sel66: 0x40, sub60: 0x60, ..TextPane::default() };
    pane.clip_paste(&mut h, &mut t);

    assert_eq!(h.hit("u139_fetch", 0), format!("u139_fetch({:#06x})", CF_TEXT),
        "ARM B's U139Fetch(CF_TEXT) (NX133D 0x143e)");
    assert_eq!(h.hit("k20_size", 0), "k20_size(0x0001)", "size = K20Size(si) (NX133D 0x144c)");
    assert!(h.hits("ord10_show").is_empty(), "ARM B never walks ARM C's ord10 path");
    assert_eq!(h.hit("ord2_insert", 0),
        format!("ord2_insert(0x00000040, [{}], -1, -1, 0, 0, 0)", bytes(b"ab\rcd\0\0\0")),
        "CR 0x0d KEPT, LF 0x0a skipped, NUL-terminated — cap = size+1 = 8 carries the slack NULs (NX133D 0x14df..0x1529)");
    // The counter again: +1 −4 +1 = −2.
    assert_eq!(t.0, -2, "ARM B prices the same +1/−4/+1 (NX133D 0x148f/0x1496/0x158e)");
}

/// NX133D fn23 the ARM B null-si epilogue (0x1446 → 0x15c0): si == 0 →
/// straight to the epilogue — no K20Size/K18Lock/init, NO tally movement.
#[test]
fn clip_paste_null_si_straight_to_epilogue() {
    let mut t = hwh_logic::textlist::Tally(5);
    let mut h = MockPane::default();
    h.ret_ord42_extents.push_back((10, 20));
    h.ret_ord42_extents.push_back((11, 21));
    h.ret_u60_get_hwnd.push_back(0x5a);
    h.ret_u60_get_hwnd.push_back(0x5a);
    h.ret_u142_fetch.push_back(0);
    h.ret_u139_fetch.push_back(0);
    let mut pane = TextPane::default();
    pane.clip_paste(&mut h, &mut t);
    assert_eq!(h.tail(8), ["sub_set_dirty14", "ord42_extents", "ord42_sync", "ord42_extents", "vt_redraw", "api_clip_close", "ord48_dtor", "ord48_dtor"],
        "the epilogue's ORDER, ending in the Ord48Dtor x2 (flag 2) scope-end release \
         (NX133D 0x1866..0x18d8 + the epilog line)");
    assert!(h.hits("k20_size").is_empty() && h.hits("k18_lock").is_empty() && h.hits("ord2_insert").is_empty(),
        "the null-si arm skips the whole paste body (NX133D 0x1446)");
    assert_eq!(t.0, 5, "no init, no −4: the shared cell is untouched");
}

/// The WORD strlen the band leans on (seg1:0x0f52): the length to the first
/// NUL — the re-derive source for Grow34/SyncLen.
#[test]
fn len1_is_the_word_strlen() {
    assert_eq!(len1(b"Susan\0rest"), 5, "stops at the first NUL (seg1:0x0f52)");
    assert_eq!(len1(b""), 0, "empty → 0");
}
