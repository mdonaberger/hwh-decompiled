// law: THE LIVE PASTE LINE — the script pane's clipboard paste as the
// ord45 pane's ClipPaste45 (MAIN16.DLL gid 0x1160, NX133D fn23 0x133d,
// 1486 B, EH cell 0x2c66). The C++ Edit ▸ Paste: TrioReg55, the APIVTBL
// +0x294 open, the private-format fetch (U142Fetch 0x3a19) gates ARM A
// (lock the formatted block, TextListInit, the −4 gInstCount quirk, the
// SECOND U137Open 0x1423) onto ARM C's per-line walk (the '<'..'>'
// ladder: Ord10Show the speaker pair, Ord2Insert the line, Ord8Add the
// quote); di == 0 runs ARM B (U139Fetch CF_TEXT, K20Size, Grow34, the
// CR-STRIP copy loop 0x14df — skip 0x0a, KEEP 0x0d, the list control's
// CR-broken law —, Ord34End1 = SyncLen, the single Ord2Insert of the
// whole block). The epilogue is the pane refresh: the +0x60 dirty byte,
// Ord42Extents x2, Ord42Sync, the vt +0xc redraw, the +0x290 close, the
// Ord48Dtor x2 scope-end release (reverse construction order
// [INFERENCE]). Production host of the `hwh_logic::textlist`
// clip_paste port — the recorder pins the call ORDER; the GUI's ⌘V
// feeds the OS clipboard through it and appends the CR-broken lines to
// the doc (the list control's twin), the speaker label law riding
// "Label<quote" (Ord10Show/Ord2Insert pair = the GUI's one Para).

use hwh_logic::textlist::{CF_TEXT, FMT_3A19, PaneHost, Tally, TextList, TextPane};

/// THE LIVE PASTE LINE: the pane + the clipboard host + the shared
/// gInstCount cell (the fns' own ctors: the TextListInit +1, the −4
/// quirk; the ARM-C extracts' ctors ride the host's scratch census —
/// the C's ONE cell, ported per-lane).
#[derive(Debug, Default, Clone)]
pub struct ScriptPaste {
    pane: TextPane,
    host: PasteHost,
    tally: Tally,
}

/// The clipboard + pane-refresh recorder. Handles: the CF_TEXT grant
/// (U139Fetch) locks as `7`, the private 0x3a19 block (U142Fetch) as
/// `9`; K18Lock answers with the bytes.
#[derive(Debug, Default, Clone)]
pub struct PasteHost {
    clipboard: Vec<u8>,
    private: Vec<u8>,
    /// Ord2Insert's census (the inserted strings, NUL included).
    inserts: Vec<Vec<u8>>,
    /// Ord10Show's census (the speaker pair = the pane's current label).
    shows: Vec<Vec<u8>>,
    /// Ord8Add census (ARM C's quote add — the rendered ladder leaves
    /// this at 0; a hit means the law changed).
    adds: usize,
    /// U137Open / U138Close / APIVTBL open/close census.
    opens: usize,
    closes: usize,
    api_opens: usize,
    api_closes: usize,
    /// the epilogue census.
    dirty14: bool,
    extents: usize,
    synced: usize,
    redraws: usize,
    ctor_slots: Vec<u16>,
    dtor_slots: Vec<(u16, u16)>,
    /// ARM-C extract ctors' gInstCount (the C's single-cell law, host
    /// scratch side).
    scratch: Tally,
}

impl ScriptPaste {
    /// Feed the OS clipboard text through ClipPaste45 and return the
    /// list control's lines: every Ord2Insert string, CR-split (ARM B's
    /// copy loop keeps CR and drops LF — the 16-bit CRLF law).
    pub fn paste_text(&mut self, text: &str) -> Vec<String> {
        self.host.clipboard = text.as_bytes().to_vec();
        let ScriptPaste { pane, host, tally } = self;
        let base = host.inserts.len(); // the list control appends:
        pane.clip_paste(host, tally); // only THIS paste's rows are new
        Self::rows_from(&host.inserts[base..])
    }

    /// Feed a PRIVATE-format (0x3a19) block = the C++'s formatted paste
    /// (ARM A: lock + TextListInit + ARM C's walk, the SECOND open).
    pub fn paste_private(&mut self, block: &[u8]) -> Vec<String> {
        self.host.private = block.to_vec();
        let ScriptPaste { pane, host, tally } = self;
        let base = host.inserts.len();
        pane.clip_paste(host, tally);
        Self::rows_from(&host.inserts[base..])
    }

    /// The list control's row law: the inserted strings, CR-split, the
    /// NUL (and the Grow34 slack tail) trimmed.
    fn rows_from(inserts: &[Vec<u8>]) -> Vec<String> {
        let joined: Vec<u8> = inserts.iter().flat_map(|s| s.iter().copied()).collect();
        String::from_utf8_lossy(&joined)
            .split('\r')
            .map(|l| l.trim_end_matches('\0').to_string())
            .filter(|l| !l.is_empty())
            .collect()
    }

    /// Ord10Show's LAST pair = the pane's current speaker label (the
    /// GUI law: a marker-less line rides the standing label).
    pub fn label(&self) -> String {
        self.host
            .shows
            .last()
            .map(|s| String::from_utf8_lossy(s).trim_end_matches('\0').to_string())
            .unwrap_or_default()
    }

    /// gInstCount as this lane rang it (ctor +1 per init, the −4 quirk).
    pub fn tally(&self) -> i32 {
        self.tally.0
    }

    /// The inserted raw strings (the Ord2Insert census).
    pub fn inserts(&self) -> &[Vec<u8>] {
        &self.host.inserts
    }

    /// The speaker pairs shown (the Ord10Show census).
    pub fn shows(&self) -> &[Vec<u8>] {
        &self.host.shows
    }

    /// ARM C's Ord8Add census (0 under the rendered ladder).
    pub fn adds(&self) -> usize {
        self.host.adds
    }

    /// The refresh census: (extents, sync, redraw) — the epilogue's law
    /// is (3, 1, 1) per paste.
    pub fn refresh_census(&self) -> (usize, usize, usize) {
        (self.host.extents, self.host.synced, self.host.redraws)
    }

    /// The clipboard session census: (u137 opens, u138 closes,
    /// API +0x294 opens, +0x290 closes).
    pub fn clip_census(&self) -> (usize, usize, usize, usize) {
        (self.host.opens, self.host.closes, self.host.api_opens, self.host.api_closes)
    }

    /// The +0x60 sub-object's dirty byte (the epilogue's far write).
    pub fn dirty(&self) -> bool {
        self.host.dirty14
    }

    /// The OList48 locals' ctor/dtor scope law (0xe then 0x1a; reverse
    /// dtor, flag 2 — [INFERENCE] on the pair).
    pub fn scope(&self) -> (&[u16], &[(u16, u16)]) {
        (&self.host.ctor_slots, &self.host.dtor_slots)
    }
}

impl PaneHost for PasteHost {
    fn ord24_get(&mut self, _arr: u32, _i: i32) -> u32 {
        0
    }
    fn text_release33(&mut self, _item: u32) {}
    fn ord44_relink(&mut self, _this: &mut TextPane) {}
    fn ord44_bind(&mut self, _this: &mut TextPane, _p0: u32, _w2: u16, _p4: u32, _c: u16, _d: u16) {}
    fn find5(&mut self, _lst: u32, _key: u32) -> i32 {
        -1
    }
    fn add5(&mut self, _lst: u32, _key: u32) {}
    fn ord42_query(&mut self, _this: &mut TextPane, _a: u32, _b: u32, _c: u16, _d: u16) -> i32 {
        0
    }
    fn find42(&mut self, _this: &mut TextPane, _zero: u32) -> u32 {
        0
    }
    fn ord42_extents(&mut self, _this: &mut TextPane) -> (i32, i32) {
        self.extents += 1; // the opening r0/r1 + the epilogue's two
        (0, 0)
    }
    fn ord42_sync(&mut self, _this: &mut TextPane) {
        self.synced += 1; // 0x189a
    }
    fn ord35_call(&mut self, _off: u16, _item: u32, _pair: u32) {}
    fn ord12_call(&mut self, _off: u16, _item: u32) {}
    fn ord12_fwd3(&mut self, _off: u16, _a: u16, _b: u16, _c: u16) {}
    fn ord12_fwd4(&mut self, _off: u16, _a: u16, _b: u16, _c: u16, _d: u16) {}
    fn ord12_fwd2(&mut self, _off: u16, _a: u16, _b: u16) {}
    fn assert29(&mut self, _cell: u16) {}
    fn ord2_insert(&mut self, _sel: u32, s: &[u8], _a: i32, _b: i32, _c: i32, _d: i32, _e: i32) {
        self.inserts.push(s.to_vec()); // 0x1570 (ARM B) / 0x1780 (ARM C)
    }
    fn ord8_add(&mut self, _sel: u32, _item: &TextList) {
        self.adds += 1; // 0x17e2 (the unreachable-as-rendered block 2)
    }
    fn ord10_show(&mut self, pair: &[u8]) {
        self.shows.push(pair.to_vec()); // 0x1756 (the label pair)
    }
    fn ord33_release(&mut self, _l: &mut TextList, _flag: u16) {}
    fn line_extract_1d6a(&mut self, l: &TextList, a: i32, b: i32) -> TextList {
        // Ord34's line extract: [a, b) of the buffer (ARM C's per-block
        // slice; its ctor counts on the host's scratch census).
        let lo = (a.max(0) as usize).min(l.buf.len());
        let hi = (b.max(0) as usize).min(l.buf.len());
        TextList::init(None, Some(&l.buf[lo..hi]), &mut self.scratch)
    }
    fn ord33_build(&mut self, l: &TextList) -> Vec<u8> {
        l.dup_buffer() // ord33:0x1c24 renders the TextList into the pair
    }
    fn trio_reg55(&mut self) {} // 0x1358
    fn eh_release55(&mut self, _obj: &TextList, _flag: u16) -> u16 {
        0 // the release ladder returns 0 (the tracked Drop does the work)
    }
    fn itab_rel0(&mut self, _obj: &TextList, _flag: u16) {}
    fn api_clip_open(&mut self) {
        self.api_opens += 1; // 0x138f slot +0x294
    }
    fn api_clip_close(&mut self) {
        self.api_closes += 1; // 0x18d8 slot +0x290
    }
    fn u60_get_hwnd(&mut self) -> u16 {
        1 // the editor frame's window
    }
    fn u137_open(&mut self, _hwnd: u16) {
        self.opens += 1; // 0x13b3, 0x1423/0x1437 — the double-open law
    }
    fn u138_close(&mut self) {
        self.closes += 1; // 0x1546 (ARM B)
    }
    fn u139_fetch(&mut self, fmt: u16) -> u16 {
        // CF_TEXT → handle 7 when the clipboard holds text, else 0.
        if fmt == CF_TEXT && !self.clipboard.is_empty() {
            7
        } else {
            0
        }
    }
    fn u142_fetch(&mut self, fmt: u16) -> u16 {
        // the private format 0x3a19 → handle 9 (the GUI never has it —
        // ARM A rides `paste_private`).
        if fmt == FMT_3A19 && !self.private.is_empty() {
            9
        } else {
            0
        }
    }
    fn k18_lock(&mut self, h: u16) -> Vec<u8> {
        match h {
            9 => self.private.clone(),
            7 => self.clipboard.clone(),
            _ => Vec::new(),
        }
    }
    fn k19_unlock(&mut self, _h: u16) {}
    fn k20_size(&mut self, h: u16) -> i32 {
        match h {
            9 => self.private.len() as i32,
            7 => self.clipboard.len() as i32,
            _ => 0,
        }
    }
    fn sub_set_dirty14(&mut self, _sub: u32) {
        self.dirty14 = true; // 0x1866
    }
    fn vt_redraw(&mut self, _this: &mut TextPane, _e16: i32, _e12: i32) {
        self.redraws += 1; // 0x18cd the +0xc slot
    }
    fn ord48_ctor(&mut self, slot: u16) {
        self.ctor_slots.push(slot); // 0x09d2, declaration order
    }
    fn ord48_dtor(&mut self, slot: u16, flag: u16) {
        self.dtor_slots.push((slot, flag)); // the scope-end pair, flag 2
    }
}
