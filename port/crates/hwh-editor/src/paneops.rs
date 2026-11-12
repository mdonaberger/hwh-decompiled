// law: THE LIVE PANE OPS — the script pane's per-op dispatch as the
// ord45 pane's DispId45 (MAIN16.DLL gid 0x1160, NU05A9 fn10 0x05a9,
// 578 B). The C++ pane op = (di, si): di == 3 runs the THREE Ord42Query
// calls in the pinned order 3 / 0xf / 0x10 (0x05ff/0x0621/0x0643 — the
// layout engine's scroll-delta candidates for the Make-Visible op) and
// the max ladder (the 66-cmp/jle signed law): all zero → r = −1 (the
// row is already at the pane top — no scroll op); q1 > q2 → r = q1
// (the top-align delta); q2 > q3 → r = q2 (the bottom-align delta);
// TIES FALL TO q3 (the 0x10 sum cell — NOT a true max). Other di run
// ONE query. Then bx = di − 2 (WORD wrap); bx > 0x11 (ja — UNSIGNED) →
// Assert29(0x2c3a) and return; the 18-case cs-jump table routes onto
// the rendered heads — bx 0 → ord12:0x0942, 1 → 0x09b8, 2 →
// ord35:0x1536 (the pair48 relay), 3 → 0x0b78, 4 → 0x091f — each
// head's ITEM fetched INSIDE the case by Ord24Get(+8, si). The result
// rides [bp-6] (`TextPane::r_bp6`, the C's epilogue slot). The
// Make-Visible law (the ord42 engine surface, [INFERENCE] on the metric
// values, BYTE-pinned on the call order + ladder): id 3 = the delta
// that puts the row at the window TOP (idx − top), 0xf = the delta that
// puts it at the BOTTOM (idx + 1 − fit − top), 0x10 = the SUM cell;
// q1 > q2 is the always-true arm (q1 − q2 = fit − 1), so the pane's
// standing law is THE TOP-ALIGN: r = idx − top, new top = top + r =
// idx. Production host of the `hwh_logic::textlist` TextPane port.

use hwh_logic::textlist::{PaneHost, TextList, TextPane, EH_CELL_2C3A};

/// THE LIVE PANE OPS: the pane object + the layout-engine host (the
/// +8 item array, the query answers in CALL ORDER, the routed-head
/// census). The GUI Script pane rides `make_visible` for its
/// scroll-until-visible clamp; raw `op` drives the table arms.
#[derive(Debug, Default, Clone)]
pub struct PaneOps {
    pane: TextPane,
    host: OpsHost,
}

/// The ord42 layout engine + the head-slot recorder. Query answers are
/// a QUEUE consumed in call order — the triple-query ORDER law is
/// gated, not assumed.
#[derive(Debug, Default, Clone)]
pub struct OpsHost {
    items: Vec<u32>,
    queue: Vec<(u16, i32)>,
    qlog: Vec<u16>,
    routed: Vec<(u16, u32)>,
    asserts: usize,
}

impl PaneOps {
    /// The pane's item count (+0xc) + the +8 item array (row ids, one
    /// cell per row — Ord24Get's source).
    pub fn set_rows(&mut self, rows: usize) {
        self.host.items = (0..rows as u32).collect();
        self.pane.count = rows as i32;
        self.pane.items_h8 = 1;
    }

    /// THE MAKE-VISIBLE OP (di == 3): the three deltas queued in the
    /// pinned order (top-align 3, bottom-align 0xf, sum 0x10), the
    /// triple-query + the max ladder, the bx-1 head (ord12:0x09b8)
    /// routing the row's item. Returns Some(r) (the [bp-6] delta; the
    /// caller's top += r), None for the −1 no-op arm (row at the top).
    pub fn make_visible(&mut self, idx: usize, top: usize, fit: usize) -> Option<i32> {
        let q1 = idx as i32 - top as i32; // id 3: the TOP-align delta
        let q2 = (idx + 1) as i32 - fit as i32 - top as i32; // 0xf: BOTTOM
        self.host.queue = vec![(3, q1), (0xf, q2), (0x10, q1 + q2)]; // sum cell
        self.op(3, idx as u16, 0, 0);
        let r = self.pane.r_bp6;
        if r == -1 {
            None
        } else {
            Some(r)
        }
    }

    /// THE RAW DISPATCH: `DispId45` (NU05A9 fn10 0x05a9) — di == 3
    /// drains the queued triple, other di run ONE query (the queue's
    /// head answers, [INFERENCE] one metric per op id); bx routes the
    /// head; r lands in [bp-6].
    pub fn op(&mut self, di: u16, si: u16, a: u32, b: u32) {
        self.host.qlog.clear(); // the census rides the LAST op (one op
        self.host.routed.clear(); // per GUI event)
        self.pane.disp_id(a, b, si, di, &mut self.host);
    }

    /// [bp-6] — the last op's ladder result.
    pub fn r(&self) -> i32 {
        self.pane.r_bp6
    }

    /// The query ids the last op rang, in call order (the triple-query
    /// law: [3, 0xf, 0x10] for di == 3).
    pub fn qlog(&self) -> &[u16] {
        &self.host.qlog
    }

    /// The routed-head census (slot offset, item = Ord24Get(+8, si)).
    pub fn routed(&self) -> &[(u16, u32)] {
        &self.host.routed
    }

    /// Clear the per-op logs (the GUI runs one op per event).
    pub fn clear_log(&mut self) {
        self.host.qlog.clear();
        self.host.routed.clear();
        self.host.queue.clear();
    }

    /// Load the layout engine's answers for a raw `op` (the gates drive
    /// the ladder arms; the GUI lane rides `make_visible`).
    pub fn set_queue(&mut self, q: Vec<(u16, i32)>) {
        self.host.queue = q;
    }

    /// Assert29(0x2c3a) hits (the bx > 0x11 arm).
    pub fn asserts(&self) -> usize {
        self.host.asserts
    }
}

impl PaneHost for OpsHost {
    fn ord24_get(&mut self, _arr: u32, i: i32) -> u32 {
        // The heads' per-case item fetch: +8 array, (i16) index law.
        self.items.get(i as usize).copied().unwrap_or(0)
    }
    fn ord42_query(&mut self, _this: &mut TextPane, _a: u32, _b: u32, _c: u16, d: u16) -> i32 {
        self.qlog.push(d); // the call-ORDER census (0x05ff/0x0621/0x0643)
        self.queue
            .iter()
            .position(|(id, _)| *id == d)
            .map_or(0, |p| self.queue.remove(p).1)
    }
    fn ord12_call(&mut self, off: u16, item: u32) {
        self.routed.push((off, item)); // the five rendered heads
    }
    fn ord35_call(&mut self, off: u16, item: u32, _pair: u32) {
        self.routed.push((off, item)); // bx 2 = the 0x1536 pair relay
    }
    fn assert29(&mut self, cell: u16) {
        debug_assert_eq!(cell, EH_CELL_2C3A, "the lane's assert cell");
        self.asserts += 1; // 0x07d9
    }
    fn text_release33(&mut self, _item: u32) {}
    fn ord44_relink(&mut self, _this: &mut TextPane) {}
    fn ord44_bind(&mut self, _this: &mut TextPane, _p0: u32, _w2: u16, _p4: u32, _c: u16, _d: u16) {}
    fn find5(&mut self, _lst: u32, _key: u32) -> i32 {
        -1
    }
    fn add5(&mut self, _lst: u32, _key: u32) {}
    fn find42(&mut self, _this: &mut TextPane, _zero: u32) -> u32 {
        0
    }
    fn ord42_extents(&mut self, _this: &mut TextPane) -> (i32, i32) {
        (0, 0)
    }
    fn ord42_sync(&mut self, _this: &mut TextPane) {}
    fn ord12_fwd3(&mut self, _off: u16, _a: u16, _b: u16, _c: u16) {}
    fn ord12_fwd4(&mut self, _off: u16, _a: u16, _b: u16, _c: u16, _d: u16) {}
    fn ord12_fwd2(&mut self, _off: u16, _a: u16, _b: u16) {}
    fn ord2_insert(&mut self, _sel: u32, _s: &[u8], _a: i32, _b: i32, _c: i32, _d: i32, _e: i32) {}
    fn ord8_add(&mut self, _sel: u32, _item: &TextList) {}
    fn ord10_show(&mut self, _pair: &[u8]) {}
    fn ord33_release(&mut self, _l: &mut TextList, _flag: u16) {}
    fn line_extract_1d6a(&mut self, _l: &TextList, _a: i32, _b: i32) -> TextList {
        Default::default()
    }
    fn ord33_build(&mut self, _l: &TextList) -> Vec<u8> {
        Vec::new()
    }
    fn trio_reg55(&mut self) {}
    fn eh_release55(&mut self, _obj: &TextList, _flag: u16) -> u16 {
        0
    }
    fn itab_rel0(&mut self, _obj: &TextList, _flag: u16) {}
    fn api_clip_open(&mut self) {}
    fn api_clip_close(&mut self) {}
    fn u60_get_hwnd(&mut self) -> u16 {
        0
    }
    fn u137_open(&mut self, _hwnd: u16) {}
    fn u138_close(&mut self) {}
    fn u139_fetch(&mut self, _fmt: u16) -> u16 {
        0
    }
    fn u142_fetch(&mut self, _fmt: u16) -> u16 {
        0
    }
    fn k18_lock(&mut self, _h: u16) -> Vec<u8> {
        Vec::new()
    }
    fn k19_unlock(&mut self, _h: u16) {}
    fn k20_size(&mut self, _h: u16) -> i32 {
        0
    }
    fn sub_set_dirty14(&mut self, _sub: u32) {}
    fn vt_redraw(&mut self, _this: &mut TextPane, _e16: i32, _e12: i32) {}
}
