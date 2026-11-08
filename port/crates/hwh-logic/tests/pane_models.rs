//! Wave-4 gates — the GUI-side pane seams (src2 MAIN16 gid 0x1160, the
//! ord45 text-list pane the editor drives): `ReleaseAll45`/`ShowHide45`
//! (NT025C fns 3-4), the pair-gate quad `PairSet45`/`PairClear45`/
//! `PairApply45`/`Gate45` (fns 5-8), `Sync45` (fn9), `DispId45`'s
//! triple-query + cs-jump table (NU05A9 fns 10), `Relink45`'s five-refetch
//! copy law + `Reload45` (fns 11-12), and the six ord12 forwarders
//! (fns 13-18) — each gate asserts a value, a call ORDER, or a counter,
//! citing its src2 module + in-span offset.
//! law: textlist.rs (NT025C 0x1160:0x025c..0x0536; NU05A9
//! 0x1160:0x05a9..0x0a58). Recorder idiom copied from tests/core.rs /
//! tests/textlist_models.rs (round-62 facts 1-6: FIFO-per-method, ONE
//! packed-LONG counter cell where applicable).

use std::collections::VecDeque;

use hwh_logic::textlist::{
    fwd_217, fwd_94, fwd_ad1, fwd_b27, fwd_b5b, fwd_b78, GateSlot, PaneHost, TextPane,
    EH_CELL_2C3A, ORD12_0942, ORD12_091F, ORD12_09B8, ORD12_0B78, ORD35_1536, ORD35_15C4,
    ORD35_1646, ORD35_16C8, ORD35_174A,
};

// ---------------------------------------------------------------------------
// The full-PaneHost recorder (the tests/textlist_models.rs MockPane shape:
// one canonical `name(args)` record per extern, one scripted FIFO per
// returning method).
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
        self.push(format!(
            "ord44_bind(&pane, {}, {}, {}, {}, {})",
            hw(p0),
            w(w2),
            hw(p4),
            w(c),
            w(d)
        ));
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
            "ord2_insert({}, [{} bytes], {}, {}, {}, {}, {})",
            hw(sel),
            s.len(),
            a,
            b,
            c,
            d,
            e
        ));
    }
    fn ord8_add(&mut self, sel: u32, item: &hwh_logic::textlist::TextList) {
        self.push(format!("ord8_add({}, len={})", hw(sel), item.len));
    }
    fn ord10_show(&mut self, pair: &[u8]) {
        self.push(format!("ord10_show([{} bytes])", pair.len()));
    }
    fn ord33_release(&mut self, _l: &mut hwh_logic::textlist::TextList, flag: u16) {
        self.push(format!("ord33_release(&l, {})", w(flag)));
    }
    fn line_extract_1d6a(
        &mut self,
        l: &hwh_logic::textlist::TextList,
        a: i32,
        b: i32,
    ) -> hwh_logic::textlist::TextList {
        self.push(format!("line_extract_1d6a(&l(len={}), {}, {})", l.len, a, b));
        hwh_logic::textlist::TextList {
            vt: hwh_logic::textlist::TXT_VT,
            len: next(&mut self.ret_line_extract_len),
            buf: vec![0],
            cap: 1,
        }
    }
    fn ord33_build(&mut self, l: &hwh_logic::textlist::TextList) -> Vec<u8> {
        self.push(format!("ord33_build(&l(len={}))", l.len));
        next(&mut self.ret_ord33_build)
    }
    fn trio_reg55(&mut self) {
        self.push("trio_reg55()".into());
    }
    fn eh_release55(&mut self, _obj: &hwh_logic::textlist::TextList, flag: u16) -> u16 {
        self.push(format!("eh_release55(&l, {})", w(flag)));
        next(&mut self.ret_eh_release55)
    }
    fn itab_rel0(&mut self, _obj: &hwh_logic::textlist::TextList, flag: u16) {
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

/// NT025C 0x1160:0x025c `ReleaseAll45` fn3 (110 B): loop si over +0xc (the
/// 0x029c movsx SIGN-extended bound compare) — item = Ord24Get(+0x18, si)
/// (0x028a) then TextRelease33(item) (0x0294) per iteration — then
/// +0x48 = 0L (0x02ad) and +0x4c = 0 (0x02b9).
#[test]
fn release_all_walks_pair_and_zeroes_the_tail_cells() {
    let mut h = MockPane::default();
    let mut p = TextPane { count: 2, rel_h18: 0x00a80018, ..TextPane::default() };
    p.release_all(&mut h);
    assert_eq!(
        h.names(),
        ["ord24_get", "text_release33", "ord24_get", "text_release33"],
        "one Get+Release pair per item, in loop order"
    );
    assert_eq!(h.hit("ord24_get", 0), "ord24_get(0x00a80018, 0)");
    assert_eq!(h.hit("ord24_get", 1), "ord24_get(0x00a80018, 1)");
    assert_eq!(p.pair48, 0, "+0x48 zeroed");
    assert_eq!(p.f4c, 0, "+0x4c zeroed");
}

/// NT025C fn3 the 0x029c movsx law: a NEGATIVE +0xc count sign-extends
/// below the u16 si on the first compare — the walk never runs, but the
/// +0x48/+0x4c zeroing still lands (it is unconditional tail code).
#[test]
fn release_all_negative_count_skips_the_walk_not_the_zeroing() {
    let mut h = MockPane::default();
    let mut p = TextPane { count: -1, pair48: 0xdeadbeef, f4c: 7, rel_h18: 0x11000011, ..Default::default() };
    p.release_all(&mut h);
    assert!(h.names().is_empty(), "no extern fires when the bound is negative");
    assert_eq!(p.pair48, 0);
    assert_eq!(p.f4c, 0);
}

/// NT025C 0x1160:0x02ca `ShowHide45` fn4 (90 B): flag byte [bp+0xa] != 0 →
/// ReleaseAll45 FIRST (the 0x02e8 push-cs NEAR); then +0x91 = 1 (0x02f1),
/// +0xbb = 0 (0x02fa), +0x92 = 1 (0x0303), +0x91 = 1 AGAIN (0x030c — the
/// pinned double write), and Ord44Relink LAST (0x0319).
#[test]
fn show_hide_flag_gates_the_release_and_relink_is_last() {
    // flag = 0: the release arm is skipped, the byte writes + relink still run.
    let mut h = MockPane::default();
    let mut p = TextPane::default();
    p.show_hide(0, &mut h);
    assert_eq!(h.names(), ["ord44_relink"], "flag 0 skips ReleaseAll45");
    assert_eq!((p.b91, p.b92, p.bbb), (1, 1, 0));

    // flag = 1: ReleaseAll45 precedes Ord44Relink.
    let mut h2 = MockPane::default();
    let mut p2 = TextPane { count: 1, rel_h18: 0x22000022, ..Default::default() };
    p2.show_hide(1, &mut h2);
    assert_eq!(h2.tail(2), ["text_release33", "ord44_relink"], "release arm first, relink last");
}

/// NT025C 0x1160:0x0324 `PairSet45` fn5 (101 B): the double gate
/// (slot->[0] != d1, the 0x033c 66-cmp signed; && !slot->[+9], 0x034a):
/// inside, slot->[0]/[+4] = d1/d2, +0x8 = 1, Gate45(this, flag) (0x0377
/// push-cs NEAR), then +0x9 = 1 LAST. Any blocked gate records nothing.
#[test]
fn pair_set_gates_on_d1_and_armed_then_sets_armed_last() {
    let mut h = MockPane::default();
    let mut p = TextPane { gate88: -1, ..Default::default() };
    let mut slot = GateSlot::default();
    p.pair_set(&mut slot, 5, 7, 0x21, &mut h);
    assert_eq!((slot.d0, slot.d4, slot.chg, slot.armed), (5, 7, 1, 1), "the arm ladder");
    assert_eq!(p.gate88, -1, "Gate45 ran: -1 is armed-negative, 0x21 != 0x12, -1 <= 0x21 → unchanged");

    // Same d1 again: the 0x033c 66-cmp blocks — no field, no Gate45, no host traffic.
    let before = p.gate88;
    p.pair_set(&mut slot, 5, 9, 0, &mut h);
    assert_eq!(slot.d4, 7, "d2 NOT re-stored when d1 matches");
    assert_eq!(p.gate88, before, "Gate45 not re-run");

    // A disarmed-but-equal-d1 slot still blocks; an armed slot with a NEW d1
    // also blocks (the 0x034a !+9 arm).
    let mut slot2 = GateSlot { d0: 5, armed: 1, ..GateSlot::default() };
    p.pair_set(&mut slot2, 9, 9, 0, &mut h);
    assert_eq!(slot2.d0, 5, "armed slot blocks the set");
    assert!(h.names().is_empty(), "PairSet45 itself drives no externs — Gate45 is a near call");
}

/// NT025C 0x1160:0x0389 `PairClear45` fn6 (72 B): !slot->[+9] &&
/// slot->[0] != 0 → slot->[0] = 0, +0x4 = 0, +0x8 = 1. NO Gate call, no
/// externs; an armed slot or a zero d0 leaves the slot untouched.
#[test]
fn pair_clear_zeroes_only_disarmed_nonzero_slots() {
    let mut slot = GateSlot { d0: 3, d4: 9, chg: 0, armed: 0 };
    TextPane::pair_clear(&mut slot);
    assert_eq!((slot.d0, slot.d4, slot.chg), (0, 0, 1));

    let armed = GateSlot { d0: 3, d4: 9, chg: 0, armed: 1 };
    let mut s = armed;
    TextPane::pair_clear(&mut s);
    assert_eq!(s, armed, "armed slot untouched");

    let mut zero = GateSlot { d0: 0, d4: 9, chg: 0, armed: 0 };
    TextPane::pair_clear(&mut zero);
    assert_eq!(zero.d4, 9, "d0 == 0 skips the clear");
}

/// NT025C 0x1160:0x03d1 `PairApply45` fn7 (171 B): slot->[+8] != 0 →
/// Ord44Bind(this, slot->[0..2], +2, slot->[+4..6], si, di) (0x0410);
/// slot->[0] == 0 → Gate45(this, (LONG)(int)si) (0x042f); item =
/// Ord24Get(+0x8, di) (0x0450); Sync45 (0x045d); then +0x8 = 0 AND
/// +0x9 = 0. A quiet slot (+8 == 0) records NOTHING.
#[test]
fn pair_apply_binds_then_gates_then_syncs_then_disarms() {
    let mut h = MockPane::default();
    let mut p = TextPane {
        items_h8: 0x44440008,
        sync_h38: 0x38000038,
        gate88: -1,
        ..Default::default()
    };
    let mut slot = GateSlot { d0: 0xaabbccdd, d4: 0x11223344, chg: 1, armed: 1 };
    h.ret_find5.push_back(-1); // Sync45's Find5 misses → Add5
    p.pair_apply(&mut slot, 5, 2, &mut h);
    assert_eq!(
        h.names(),
        ["ord44_bind", "ord24_get", "find5", "add5"],
        "bind → get → sync (find miss → add); NO Gate45 (d0 != 0)"
    );
    assert_eq!(
        h.hit("ord44_bind", 0),
        "ord44_bind(&pane, 0xaabbccdd, 0xaabb, 0x11223344, 0x0005, 0x0002)",
        "the off:seg split: +2 = bits 16..31 of slot->[0]"
    );
    assert_eq!(h.hit("ord24_get", 0), "ord24_get(0x44440008, 2)", "the +0x8 array at di");
    assert_eq!((slot.chg, slot.armed), (0, 0), "both slot bytes cleared LAST");
}

/// NT025C fn7 the 0x041a law: slot->[0] == 0 routes Gate45(this,
/// (LONG)(int)si) INSIDE the apply — with si = 0x12 the 0x12 sentinel
/// arms −2 (the fn8 0x04af feffffff store).
#[test]
fn pair_apply_zero_slot_gates_with_si_and_the_12_sentinel() {
    let mut h = MockPane::default();
    let mut p = TextPane { items_h8: 0x44440008, gate88: -1, ..Default::default() };
    let mut slot = GateSlot { d0: 0, d4: 1, chg: 1, armed: 0 };
    h.ret_find5.push_back(0); // hit → no Add5
    p.pair_apply(&mut slot, 0x12, 0, &mut h);
    assert_eq!(p.gate88, -2, "Gate45(si=0x12) → the terminal-gate sentinel");
    assert!(!h.names().contains(&"add5"), "Find5 hit short-circuits Sync45");
}

/// NT025C 0x1160:0x03d1 fn7 quiet slot: +0x8 == 0 → the WHOLE body is
/// skipped — no bind, no gate, no get/sync, and the slot bytes stay.
#[test]
fn pair_apply_quiet_slot_records_nothing() {
    let mut h = MockPane::default();
    let mut p = TextPane { gate88: -1, ..Default::default() };
    let mut slot = GateSlot { d0: 7, d4: 8, chg: 0, armed: 1 };
    p.pair_apply(&mut slot, 1, 1, &mut h);
    assert!(h.names().is_empty());
    assert_eq!(slot, GateSlot { d0: 7, d4: 8, chg: 0, armed: 1 });
}

/// NT025C 0x1160:0x047c `Gate45` fn8 (93 B; the ord43 quad's OrdGate45
/// slot): g = +0x88; g >= 0 (the 0x0497 jge — SIGNED) → return; the
/// 0x04af arm: g == 0x12 || gate == 0x12 → +0x88 = −2 (the terminal gate
/// id 18 sentinel — the g-side arm is DEAD under the early return, the
/// byte-identical C carries it); else +0x88 > gate (0x04cf, signed) →
/// +0x88 = gate (the min law, only downward).
#[test]
fn gate45_sentinel_min_and_early_return_laws() {
    // the 0x12 sentinel on the GATE arg.
    let mut p = TextPane { gate88: -1, ..Default::default() };
    p.gate45(0x12);
    assert_eq!(p.gate88, -2, "gate == 0x12 → −2");

    // the min law: only downward, signed.
    let mut p2 = TextPane { gate88: -1, ..Default::default() };
    p2.gate45(-99);
    assert_eq!(p2.gate88, -99, "-1 > -99 → clamped DOWN to -99");

    let mut p3 = TextPane { gate88: -9, ..Default::default() };
    p3.gate45(5);
    assert_eq!(p3.gate88, -9, "-9 <= 5 → unchanged (only downward)");

    let mut p4 = TextPane { gate88: -1, ..Default::default() };
    p4.gate45(0x30);
    assert_eq!(p4.gate88, -1, "-1 <= 0x30 → unchanged");

    // the early return: a non-negative gate never moves, even for 0x12.
    let mut p5 = TextPane { gate88: 1, ..Default::default() };
    p5.gate45(0x12);
    assert_eq!(p5.gate88, 1, "g >= 0 returns before the sentinel arm");
}

/// NT025C 0x1160:0x0536 `Sync45` fn9 (115 B): key = [bp+0xa];
/// Find5(+0x38, key) != −1 → return 1 with NO add; else Add5(+0x38, key)
/// (0x059a) and return 0.
#[test]
fn sync45_hit_returns_one_miss_adds_and_returns_zero() {
    let mut h = MockPane::default();
    let mut p = TextPane { sync_h38: 0x38000038, ..Default::default() };
    h.ret_find5.push_back(3); // found
    assert_eq!(p.sync45(0x51, &mut h), 1);
    assert_eq!(h.names(), ["find5"]);
    assert_eq!(h.hit("find5", 0), "find5(0x38000038, 0x00000051)");

    h.ret_find5.push_back(-1); // miss
    assert_eq!(p.sync45(0x52, &mut h), 0);
    assert_eq!(h.tail(2), ["find5", "add5"]);
    assert_eq!(h.hit("add5", 0), "add5(0x38000038, 0x00000052)");
}

/// NU05A9 0x1160:0x05a9 `DispId45` fn10 the di == 3 head (0x05cb..0x06b7):
/// THREE Ord42Query calls with the pinned ids 3 / 0xf / 0x10 (0x05ff/
/// 0x0621/0x0643) and the ladder that ties fall OUT of (q1 > q2 → q1;
/// q2 > q3 → q2; else q3 — ties fall to r3, NOT a true max). The result
/// rides the [bp-6] slot the C carries to its tail; the OBSERVABLE is the
/// query order/ids.
#[test]
fn disp_id_di3_queries_the_three_ids_in_order() {
    let mut h = MockPane::default();
    let mut p = TextPane::default();
    h.ret_ord42_query.push_back(1);
    h.ret_ord42_query.push_back(1);
    h.ret_ord42_query.push_back(1);
    p.disp_id(0xa000000a, 0xb000000b, 7, 3, &mut h);
    assert_eq!(
        h.names(),
        ["ord42_query", "ord42_query", "ord42_query", "ord24_get", "ord12_call"],
        "di == 3 → exactly three queries, then the bx=1 case head routes"
    );
    assert_eq!(h.hit("ord42_query", 0), "ord42_query(&pane, 0xa000000a, 0xb000000b, 0x0007, 0x0003)");
    assert_eq!(h.hit("ord42_query", 1), "ord42_query(&pane, 0xa000000a, 0xb000000b, 0x0007, 0x000f)");
    assert_eq!(h.hit("ord42_query", 2), "ord42_query(&pane, 0xa000000a, 0xb000000b, 0x0007, 0x0010)");
}

/// NU05A9 fn10 other di: ONE Ord42Query with di itself (the 0x06d5 arm).
/// di = 0x13 keeps bx = 0x11 IN range (ja not taken) but 0x11 is not one
/// of the five rendered heads — the 13 further table words route per the
/// DATA table, and the port's match records nothing.
#[test]
fn disp_id_other_di_single_query() {
    let mut h = MockPane::default();
    let mut p = TextPane::default();
    h.ret_ord42_query.push_back(9);
    p.disp_id(1, 2, 4, 0x13, &mut h);
    assert_eq!(h.names(), ["ord42_query"]);
}

/// NU05A9 fn10 the 0x06e2/0x06e7 law: bx = di − 2 (WORD wrap);
/// bx > 0x11 (ja — UNSIGNED) → Assert29(0x2c3a) (0x07d9) and return with
/// NO case body. di = 1 wraps to 0xffff → asserts; di = 0x14 → 0x12 →
/// asserts; di = 2..0x13 route the cases.
#[test]
fn disp_id_out_of_range_bx_asserts_2c3a() {
    // di = 1 → bx wraps to 0xffff.
    let mut h = MockPane::default();
    let mut p = TextPane::default();
    h.ret_ord42_query.push_back(0);
    p.disp_id(0, 0, 0, 1, &mut h);
    assert_eq!(h.tail(1), ["assert29"]);
    assert_eq!(h.hit("assert29", 0), &format!("assert29({})", w(EH_CELL_2C3A)));

    // di = 0x14 → bx = 0x12 > 0x11.
    let mut h2 = MockPane::default();
    let mut p2 = TextPane::default();
    h2.ret_ord42_query.push_back(0);
    p2.disp_id(0, 0, 0, 0x14, &mut h2);
    assert_eq!(h2.names(), ["ord42_query", "assert29"], "one query, then the assert");
}

/// NU05A9 fn10 the 18-case cs-jump table routes onto the FIVE rendered
/// heads (0x070b..0x07cb): each case fetches item = Ord24Get(+0x8, si)
/// INSIDE the case, then: bx 0/1/3/4 → Ord12Call(0x0942 / 0x09b8 /
/// 0x0b78 / 0x091f, item); bx 2 → Ord35Call(0x1536, item, +0x48).
#[test]
fn disp_id_jump_table_routes_the_five_heads() {
    // bx = 0 (di = 2) → ORD12_0942.
    let mut h = MockPane::default();
    let mut p = TextPane { items_h8: 0x88000088, pair48: 0x4848, ..Default::default() };
    h.ret_ord42_query.push_back(0);
    p.disp_id(0, 0, 9, 2, &mut h);
    assert_eq!(h.names(), ["ord42_query", "ord24_get", "ord12_call"]);
    assert_eq!(h.hit("ord24_get", 0), "ord24_get(0x88000088, 9)", "si sign-extended into the get");
    assert_eq!(h.hit("ord12_call", 0), &format!("ord12_call({}, 0x00000000)", w(ORD12_0942)));

    // bx = 1 (di = 3) → ORD12_09B8 (after the three-query head).
    let mut h2 = MockPane::default();
    let mut p2 = TextPane { items_h8: 0x88000088, ..Default::default() };
    for _ in 0..3 {
        h2.ret_ord42_query.push_back(0);
    }
    p2.disp_id(0, 0, 3, 3, &mut h2);
    assert_eq!(h2.tail(2), ["ord24_get", "ord12_call"]);
    assert_eq!(h2.hit("ord12_call", 0), &format!("ord12_call({}, 0x00000000)", w(ORD12_09B8)));

    // bx = 2 (di = 4) → Ord35Call(0x1536, item, +0x48).
    let mut h3 = MockPane::default();
    let mut p3 = TextPane { items_h8: 0x88000088, pair48: 0x4848, ..Default::default() };
    h3.ret_ord42_query.push_back(0);
    p3.disp_id(0, 0, 3, 4, &mut h3);
    assert_eq!(h3.names(), ["ord42_query", "ord24_get", "ord35_call"]);
    assert_eq!(h3.hit("ord35_call", 0), "ord35_call(0x1536, 0x00000000, 0x00004848)");

    // bx = 3 (di = 5) → ORD12_0B78; bx = 4 (di = 6) → ORD12_091F.
    for (di, slot) in [(5u16, ORD12_0B78), (6, ORD12_091F)] {
        let mut hn = MockPane::default();
        let mut pn = TextPane { items_h8: 0x88000088, ..Default::default() };
        hn.ret_ord42_query.push_back(0);
        pn.disp_id(0, 0, 1, di, &mut hn);
        assert_eq!(hn.hit("ord12_call", 0), &format!("ord12_call({}, 0x00000000)", w(slot)), "di {di}");
    }
}

/// NU05A9 0x1160:0x080f `Relink45` fn11 (338 B): pair = Find42(this, 0)
/// (0x082c); per +0xc iteration (the 0x0925 movsx/0f82 bound): item =
/// Ord24Get(+0x8, si), then the FIVE slot calls 0x1536/0x15c4/0x1646/
/// 0x16c8/0x174a IN ORDER (the five-refetch copy law); after the loop:
/// +0x30 != 0 → Reload45(this, +0x30) (0x0953 push-cs NEAR).
#[test]
fn relink_five_refetch_slots_then_conditional_reload() {
    let mut h = MockPane::default();
    let mut p = TextPane {
        items_h8: 0x55000055,
        count: 1,
        reload_src30: 0x77,
        ..Default::default()
    };
    h.ret_find42.push_back(0x1234);
    p.relink(&mut h);
    assert_eq!(h.hit("find42", 0), "find42(&pane, 0x00000000)");
    assert_eq!(
        h.tail(6),
        [
            "ord24_get",
            "ord35_call",
            "ord35_call",
            "ord35_call",
            "ord35_call",
            "ord35_call"
        ],
        "one get, then the FIVE slots, per item"
    );
    let offs: Vec<String> = h
        .hits("ord35_call")
        .iter()
        .map(|c| c.split(',').next().unwrap().to_string())
        .collect();
    let exp: Vec<String> = [
        ORD35_1536, ORD35_15C4, ORD35_1646, ORD35_16C8, ORD35_174A,
    ]
    .iter()
    .map(|o| format!("ord35_call({}", w(*o)))
    .collect();
    assert_eq!(offs, exp, "the five-refetch slot order");
    assert_eq!(p.reload28, 0x77, "+0x30 != 0 → Reload45 stored +0x28");
}

/// NU05A9 fn11 the quiet tail: +0x30 == 0 → no reload; and a NEGATIVE
/// +0xc count skips the whole walk (the same movsx law as fn3) while
/// Find42 still fires (it precedes the loop).
#[test]
fn relink_negative_count_and_quiet_reload() {
    let mut h = MockPane::default();
    let mut p = TextPane { items_h8: 0x55000055, count: -3, reload_src30: 0, ..Default::default() };
    h.ret_find42.push_back(9);
    p.relink(&mut h);
    assert_eq!(h.names(), ["find42"], "Find42 fires; the walk and reload do not");
    assert_eq!(p.reload28, 0, "+0x28 untouched");
}

/// NU05A9 0x1160:0x0961 `Reload45` fn12 (33 B): +0x28 = [bp+0xa] dword
/// (0x0979) — the ord43 fn4 reload slot, no externs.
#[test]
fn reload45_stores_the_28_cell() {
    let mut p = TextPane::default();
    p.reload45(0xfeedface);
    assert_eq!(p.reload28, 0xfeedface);
}

/// NU05A9 fns 13-18 (0x0982..0x0a58) — the six ord12 forwarders route the
/// EXACT slot offsets with their word marshals: Fwd94 → 0x0a2e (3 words,
/// 0x099d), FwdAd1 → 0x0ad1 (3 words, 0x09c3), FwdB27 → 0x0b27 (4 words —
/// THE Ord12Put slot, 0x09ec), Fwd217 → 0x1217 (3 words, 0x0a12), FwdB5b →
/// 0x0b5b (2 words, 0x0a35 — TWIN = ord27@0x1da8), FwdB78 → 0x0b78 (2
/// words, 0x0a58 — the second twin).
#[test]
fn the_six_forwarders_route_the_exact_ord12_slots() {
    let mut h = MockPane::default();
    fwd_94(&mut h, 1, 2, 3);
    fwd_ad1(&mut h, 4, 5, 6);
    fwd_b27(&mut h, 7, 8, 9, 10);
    fwd_217(&mut h, 11, 12, 13);
    fwd_b5b(&mut h, 14, 15);
    fwd_b78(&mut h, 16, 17);
    assert_eq!(
        h.names(),
        ["ord12_fwd3", "ord12_fwd3", "ord12_fwd4", "ord12_fwd3", "ord12_fwd2", "ord12_fwd2"]
    );
    assert_eq!(h.hit("ord12_fwd3", 0), "ord12_fwd3(0x0a2e, 0x0001, 0x0002, 0x0003)");
    assert_eq!(h.hit("ord12_fwd3", 1), "ord12_fwd3(0x0ad1, 0x0004, 0x0005, 0x0006)");
    assert_eq!(h.hit("ord12_fwd4", 0), "ord12_fwd4(0x0b27, 0x0007, 0x0008, 0x0009, 0x000a)");
    assert_eq!(h.hit("ord12_fwd3", 2), "ord12_fwd3(0x1217, 0x000b, 0x000c, 0x000d)");
    assert_eq!(h.hit("ord12_fwd2", 0), "ord12_fwd2(0x0b5b, 0x000e, 0x000f)");
    assert_eq!(h.hit("ord12_fwd2", 1), "ord12_fwd2(0x0b78, 0x0010, 0x0011)");
}
