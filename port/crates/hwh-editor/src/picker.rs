// law: THE LIVE PICKER GATE — the editor's design-picker popup as the
// ord45 TEXT-LIST PANE (MAIN16.DLL gid 0x1160, band 0x1160: NT025C
// fns 3-9, NU05A9 fns 10-12). The C++ cast screen's popup pane arms a
// PAIR GATE (d1 = the picked label's far-ptr LONG, the +0x02 WORD its
// seg half; d2 = the slot) through PairSet45, the pane gate +0x88 rides
// Gate45's signed-min law (the 0x12 → −2 terminal-id sentinel), and the
// Confirm click runs PairApply45: Ord44Bind the label pair, the d0 == 0
// arm's Gate45(si), Ord24Get(+8, di) fetches the item, Sync45 keys the
// +0x38 list (Find5/Add5), the slot disarms (chg/armed = 0). Closing
// the popup without a pick runs PairClear45 (unarmed && d0 != 0 →
// clear + chg). Production host of the `hwh_logic::textlist` TextPane
// port — same field offsets (+0x88 gate, +0x91/+0x92/+0xbb show bytes),
// same call ORDER. The struct split mirrors the C's participants: the
// PANE object (TextPane), the GATE SLOT far cell (GateSlot), and the
// HOST (the DGROUP-side arrays + far-call recorder = PickerHost, the
// trait object) — three disjoint borrows, exactly the far-call shapes.

use hwh_logic::textlist::{
    GateSlot, PaneHost, TextList, TextPane, ORD35_1536, ORD35_15C4, ORD35_1646, ORD35_16C8,
    ORD35_174A,
};

/// THE LIVE PICKER GATE: the popup's TextPane + its one GateSlot + the
/// host (the +8 item array = design ids, one cell per ACTR design; the
/// +0x38 keyed sync list; the extern log).
#[derive(Debug, Default, Clone)]
pub struct PickerGate {
    pane: TextPane,
    slot: GateSlot,
    host: PickerHost,
}

/// The popup's far-call surface: the recorders the fns drive. The
/// unexposed slots (the ord12/ord35 dispatch heads, the clipboard trio)
/// are inert cells — the picker's click law rides bind, relink's
/// five-slot relight, the sync list, and the release pass.
#[derive(Debug, Default, Clone)]
pub struct PickerHost {
    items: Vec<u32>,
    sync_list: Vec<u32>,
    /// Ord44Bind's arg shapes (d0, w2, d4, si, di) per apply.
    binds: Vec<(u32, u16, u32, u16, u16)>,
    /// relink's five-slot relight census (slot offset, item) — the C++
    /// popup redraws every cell per relink.
    relit: Vec<(u16, u32)>,
    /// Release45/TextRelease33 census (the show-hide release pass).
    released: usize,
    /// THE FORWARDER RELAY census (round 154): (slot offset, words) —
    /// FwdB5b's find probe on the arm, FwdB27's Ord12Put on the apply
    /// (the popup's list-control write-back through the ord12 twin).
    fwd: Vec<(u16, Vec<u16>)>,
    /// Assert29 hits (the disp_id 0x2c3a arm; the picker's di ∈
    /// [2,0x13] keeps this empty — a hit is a lane bug).
    asserts: usize,
}

impl PickerGate {
    /// Open the popup: the pane's +0xc count + the +8 item array (the
    /// design ids) + `ShowHide45(flag = 1)` — the C++ popup-open law:
    /// ReleaseAll (fresh start), the show bytes arm, Ord44Relink lights
    /// every cell (the five-slot copy law per item).
    pub fn open(&mut self, design_ids: &[u32]) {
        self.host.items = design_ids.to_vec();
        self.pane.items_h8 = 1; // the single item-array handle
        self.pane.count = design_ids.len() as i32; // +0xc
        self.show_hide(1);
    }

    /// `ShowHide45` (NT025C fn4 0x02ca) over the picker's cells.
    pub fn show_hide(&mut self, flag: u8) {
        let PickerGate { pane, host, .. } = self;
        pane.show_hide(flag, host);
    }

    /// THE CELL CLICK: `PairSet45` (NT025C fn5 0x0324) — the gate slot
    /// arms (chg, armed) ONLY when d1 differs and the slot is unarmed;
    /// Gate45 rides the arm. Returns whether the slot took the pair.
    pub fn arm(&mut self, design: i32, slot_idx: i32, gate_flag: i32) -> bool {
        let took = (self.slot.d0 as i32) != design && self.slot.armed == 0;
        let PickerGate { pane, slot, host } = self;
        pane.pair_set(slot, design, slot_idx, gate_flag, host);
        // THE FIND RELAY (round 154): FwdB5b (NU05A9 fn17 0x0a1d) →
        // Ord12x0b5b — the C++ popup's find-current pair probe, two
        // words through the ord12 twin.
        host.ord12_fwd2(0x0b5b, design as u16, slot_idx as u16);
        took
    }

    /// THE CLOSE-WITHOUT-PICK: `PairClear45` (NT025C fn6 0x0389).
    pub fn disarm(&mut self) {
        TextPane::pair_clear(&mut self.slot);
    }

    /// THE CONFIRM: `PairApply45` (NT025C fn7 0x03d1) — the change flag
    /// gates the whole lane; Ord44Bind (the far-ptr off:seg split rides
    /// `GateSlot::w2`), the d0 == 0 arm's Gate45(si), Ord24Get(+8, di)
    /// fetches the clicked item (the design id — the returned "picked
    /// kid"), Sync45 keys it into the +0x38 list (0 = first visit, 1 =
    /// already synced), the slot disarms. Returns Some(design) when the
    /// apply fired (None = nothing armed).
    pub fn confirm(&mut self, si: u16, di: u16) -> Option<u32> {
        if self.slot.chg == 0 {
            return None;
        }
        let item = *self.host.items.get(di as usize)?;
        let PickerGate { pane, slot, host } = self;
        pane.pair_apply(slot, si, di, host);
        // THE PUT RELAY (round 154): FwdB27 (NU05A9 fn15 0x09ec) →
        // Ord12x0b27 — the Ord12Put slot: the popup writes the picked
        // pair (sel, item, si, di) back to the list control.
        host.ord12_fwd4(0x0b27, pane.sel66 as u16, item as u16, si, di);
        Some(item)
    }

    /// +0x88 — the pane gate (armed while negative; Gate45's signed-min
    /// law; the 18 → −2 sentinel).
    pub fn gate(&self) -> i32 {
        self.pane.gate88
    }

    /// `Gate45` (NT025C fn8 0x047c) rung directly (the popup's own
    /// gate push).
    pub fn push_gate(&mut self, gate_val: i32) {
        self.pane.gate45(gate_val);
    }

    /// The armed pair (the popup's pending pick: (design, slot)).
    pub fn armed_pair(&self) -> (i32, i32) {
        (self.slot.d0 as i32, self.slot.d4 as i32)
    }

    /// The pending slot's changed/armed bytes (the apply/disarm law).
    pub fn slot_flags(&self) -> (u8, u8) {
        (self.slot.chg, self.slot.armed)
    }

    /// The show bytes (+0x91, +0x92) + the +0xbb zero byte.
    pub fn show_bytes(&self) -> (u8, u8, u8) {
        (self.pane.b91, self.pane.b92, self.pane.bbb)
    }

    /// The +0x38 keyed list (Sync45's Add5 census — each confirmed
    /// design once).
    pub fn synced(&self) -> &[u32] {
        &self.host.sync_list
    }

    /// The apply census (bind calls, in order).
    pub fn binds(&self) -> &[(u32, u16, u32, u16, u16)] {
        &self.host.binds
    }

    /// The relink relight census (the five-slot copy law per cell).
    pub fn relit(&self) -> &[(u16, u32)] {
        &self.host.relit
    }

    /// The Release45 pass census.
    pub fn released(&self) -> usize {
        self.host.released
    }

    /// The forwarder relay census (slot, words) — the popup's list
    /// control traffic (the find probe on the arm + the current-item
    /// put on the apply).
    pub fn fwd(&self) -> &[(u16, Vec<u16>)] {
        &self.host.fwd
    }

    /// Assert29 hits.
    pub fn asserts(&self) -> usize {
        self.host.asserts
    }

    /// The +0x28 reload cell (Relink45's tail: reload_src30 set →
    /// Reload45 copies +0x30 into +0x28).
    pub fn reload28(&self) -> u32 {
        self.pane.reload28
    }

    /// Set the +0x30 reload source ptr (the pane the popup rides).
    pub fn set_reload_src(&mut self, src: u32) {
        self.pane.reload_src30 = src;
    }
}

impl PaneHost for PickerHost {
    fn ord24_get(&mut self, arr: u32, i: i32) -> u32 {
        // Both walks (+8 items, +0x18 release) read the picker's ONE
        // array handle; the (i16) index law rides the callers.
        let _ = arr;
        self.items.get(i as usize).copied().unwrap_or(0)
    }
    fn text_release33(&mut self, _item: u32) {
        self.released += 1;
    }
    fn ord44_relink(&mut self, this: &mut TextPane) {
        // Relink45 (NU05A9 fn11 0x080f): Find42, the per-item FIVE-slot
        // relight, the +0x30 reload tail.
        let _pair = self.find42(this, 0);
        let mut si: u16 = 0;
        while (si as i16 as i32) < this.count {
            let item = self.ord24_get(this.items_h8, si as i16 as i32);
            for off in [ORD35_1536, ORD35_15C4, ORD35_1646, ORD35_16C8, ORD35_174A] {
                self.ord35_call(off, item, this.pair48);
            }
            si += 1;
        }
        if this.reload_src30 != 0 {
            let v = this.reload_src30;
            this.reload45(v);
        }
    }
    fn ord44_bind(&mut self, _this: &mut TextPane, p0: u32, w2: u16, p4: u32, c: u16, d: u16) {
        self.binds.push((p0, w2, p4, c, d));
    }
    fn find5(&mut self, _lst: u32, key: u32) -> i32 {
        self.sync_list.iter().position(|k| *k == key).map_or(-1, |p| p as i32)
    }
    fn add5(&mut self, _lst: u32, key: u32) {
        self.sync_list.push(key);
    }
    fn ord42_query(&mut self, _this: &mut TextPane, _a: u32, _b: u32, _c: u16, _d: u16) -> i32 {
        0
    }
    fn find42(&mut self, this: &mut TextPane, _zero: u32) -> u32 {
        this.pair48
    }
    fn ord42_extents(&mut self, _this: &mut TextPane) -> (i32, i32) {
        (0, 0)
    }
    fn ord42_sync(&mut self, _this: &mut TextPane) {}
    fn ord35_call(&mut self, off: u16, item: u32, _pair: u32) {
        self.relit.push((off, item));
    }
    fn ord12_call(&mut self, _off: u16, _item: u32) {}
    fn ord12_fwd3(&mut self, off: u16, a: u16, b: u16, c: u16) {
        self.fwd.push((off, vec![a, b, c]));
    }
    fn ord12_fwd4(&mut self, off: u16, a: u16, b: u16, c: u16, d: u16) {
        self.fwd.push((off, vec![a, b, c, d]));
    }
    fn ord12_fwd2(&mut self, off: u16, a: u16, b: u16) {
        self.fwd.push((off, vec![a, b]));
    }
    fn assert29(&mut self, _cell: u16) {
        self.asserts += 1;
    }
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
