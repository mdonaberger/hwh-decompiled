// law: THE LIVE TEXT SCROLL — the editor's production `TextCoreSys` host
// for the ord33 script pane (round 148). The C++ list window's scroll
// machinery, at the ord33 object shapes (`hwh_logic::textcore`, MAIN16
// .DLL gid 0x1100):
//
// * THE LINE BLOCK (the DA data block, the dynarray ListObj header law
//   dynarray.rs:128-184): the DA header at 0x1000 — +0x04 count LONG,
//   +0x08 items far, +0x0c cap; the lines ride 256-B slots (the C's
//   0x100-B line records) at 0x2000 + i·0x100, NUL-terminated (the
//   textlist.rs:43-48 BYTE LAW).
// * THE TEXT OBJECT (ID049E/IE055D's 0x14-B shape): +0x04 = the pane's
//   CURRENT LINE LENGTH (the register fn46's LEN1 compare rides —
//   [INFERENCE] TextOf refreshes it on select; the lane exposes
//   `sync_line_len`), +0x08 = the DA header, +0x0c = the top row.
// * THE CLIP (IL12A8 fn42's 0x14-B ClipObj): +0x04 len = hi−lo, +0x08
//   the DA, +0x0c lo, +0x10 hi — `set_view` rides clip_set33 (the pane
//   resize law), `top_for` rides clip_get33 (the +0xc + off read with
//   the 0x13e9 UNSIGNED-bounds assert).
//
// THE SEEK (fn46 ScrollSeek IN1424): the target row's far rides the
// text-base build (`list→+8/+0xa + this→+0xc` — the u16-wrap law);
// LEN1(row) == this→+4 → Move1(row slot, base + top·0x100) — THE STRIDE
// COPY: the top row's text is re-filled into the target slot (the C's
// row-scroll refill). Mismatch arms: ds:0x2305 (short) / ds:0x2331
// (long) asserts, logged.
//
// The foreign externs (seg5 DA ops, seg7 waves, seg34 entry, seg24
// tokens, seg48 fetch, seg51 clip init/drop, the APIVTBL +0x560 slot)
// are the log-only arms of this host — the scroll lane calls only the
// seg1 string pair, the deref set, seg51 init/drop, and seg29 asserts.
//
// THE HOST SPLIT: `Host` is the extern table (the arena the derefs and
// string ops ride); `Pane` is the object graph (the clip + the DGROUP
// instance tally); `TextScroll` wires the two — the engine calls take
// three disjoint borrows (&mut host, &mut tally, &mut slot).
#![allow(dead_code)]

use std::collections::BTreeMap;

use hwh_logic::actor::FarPtr;
use hwh_logic::textcore::{
    self as tc, ClipObj, TextCoreSys, CLIP_VT, DG_22BC, DG_22E1, SZ_CLIP_14,
};
use hwh_logic::textlist::Tally;

/// The DA header far (the line list object).
const DA_FAR: FarPtr = FarPtr(0x1000);
/// The text object far (the pane's scroll state).
const TEXT_FAR: FarPtr = FarPtr(0x1100);
/// The clip object far.
const CLIP_FAR: FarPtr = FarPtr(0x1200);
/// The line block base (256-B slots — the C's line-record stride).
const LINES_BASE: u32 = 0x2000;
const LINE_STRIDE: u32 = 0x100;

/// The extern table: the object + line-block arena and the log.
#[derive(Debug, Clone, Default)]
pub struct Host {
    heap: BTreeMap<u32, Vec<u8>>,
    log: Vec<String>,
    next: u32,
}

impl Host {
    fn line_far(row: u32) -> FarPtr {
        FarPtr(LINES_BASE + row * LINE_STRIDE)
    }

    fn write_dword_raw(&mut self, p: FarPtr, off: u16, v: u32) {
        let b = self
            .heap
            .entry(p.0)
            .or_insert_with(|| vec![0u8; LINE_STRIDE as usize]);
        let i = off as usize;
        if i + 4 <= b.len() {
            b[i..i + 4].copy_from_slice(&v.to_le_bytes());
        }
    }

    fn read_text(&self, far: FarPtr) -> String {
        self.heap
            .get(&far.0)
            .map(|b| {
                let end = b.iter().position(|&c| c == 0).unwrap_or(b.len());
                String::from_utf8_lossy(&b[..end]).into_owned()
            })
            .unwrap_or_default()
    }
}

impl TextCoreSys for Host {
    // -- seg1: the far heap + the string lib --------------------------------
    fn far_alloc(&mut self, cb: u16) -> bool {
        self.log.push(format!("far_alloc({cb:#x}) -> ok"));
        true // the live GUI heap never exhausts in the lane's budget
    }
    fn far_free(&mut self, p: FarPtr) {
        self.log.push(format!("far_free({p:#010x})"));
    }
    fn halloc(&mut self, cb: u16) -> FarPtr {
        self.next += 0x10;
        let r = FarPtr(self.next);
        self.log.push(format!("halloc({cb:#x}) -> {r:#010x}"));
        r
    }
    /// seg1:0x0f52 Len1 — the NUL-terminated strlen over the slots.
    fn len1p(&mut self, s: FarPtr) -> u16 {
        match self.heap.get(&s.0) {
            Some(b) => b.iter().position(|&c| c == 0).unwrap_or(b.len()) as u16,
            None => 0,
        }
    }
    /// seg1:0x0f26 Move1 — the NUL-INCLUSIVE copy (the BYTE LAW).
    fn move1p(&mut self, dst: FarPtr, src: FarPtr) {
        let src_bytes = self.heap.get(&src.0).cloned().unwrap_or_else(|| vec![0u8]);
        let n = src_bytes
            .iter()
            .position(|&c| c == 0)
            .unwrap_or(src_bytes.len() - 1);
        if let Some(d) = self.heap.get_mut(&dst.0) {
            let take = n.min(d.len() - 1);
            d[..=take].copy_from_slice(&src_bytes[..=take]);
        }
        self.log.push(format!("move1p({dst:#010x}, {src:#010x})"));
    }
    fn cmp_block1(&mut self, _d: FarPtr, a: FarPtr, b: FarPtr, n: u16) -> i16 {
        let ra = self.heap.get(&a.0).map(|v| &v[..]).unwrap_or(&[]);
        let rb = self.heap.get(&b.0).map(|v| &v[..]).unwrap_or(&[]);
        let k = (n as usize).min(ra.len()).min(rb.len());
        ra[..k].cmp(&rb[..k]) as i16
    }
    fn copy1b(&mut self, dst: FarPtr, src: FarPtr, n: u16) {
        let bytes = self
            .heap
            .get(&src.0)
            .map(|v| v[..(n as usize).min(v.len())].to_vec())
            .unwrap_or_default();
        if let Some(d) = self.heap.get_mut(&dst.0) {
            let k = bytes.len().min(d.len());
            d[..k].copy_from_slice(&bytes[..k]);
        }
        self.log
            .push(format!("copy1b({dst:#010x}, {src:#010x}, {n:#x})"));
    }

    // -- seg5: the DynArray op family (the lane's log-only twins) -----------
    fn op7e8(&mut self, lst: FarPtr, key: FarPtr) {
        self.log.push(format!("op7e8({lst:#010x}, {key:#010x})"));
    }
    fn find5(&mut self, lst: FarPtr, key: FarPtr) -> i32 {
        self.log.push(format!("find5({lst:#010x}, {key:#010x})"));
        -1
    }
    fn init5(&mut self, lst: FarPtr) {
        self.log.push(format!("init5({lst:#010x})"));
    }
    fn initk5(&mut self, lst: FarPtr, key: i32) {
        self.log.push(format!("initk5({lst:#010x}, {key})"));
    }
    fn op841(&mut self, lst: FarPtr, a: FarPtr) {
        self.log.push(format!("op841({lst:#010x}, {a:#010x})"));
    }
    fn op90e(&mut self, lst: FarPtr, a: FarPtr) {
        self.log.push(format!("op90e({lst:#010x}, {a:#010x})"));
    }
    fn remove5(&mut self, lst: FarPtr, idx: i32) {
        self.log.push(format!("remove5({lst:#010x}, {idx})"));
    }
    fn opc72(&mut self, lst: FarPtr, a: FarPtr) {
        self.log.push(format!("opc72({lst:#010x}, {a:#010x})"));
    }
    fn ins5(&mut self, lst: FarPtr, a: FarPtr, b: FarPtr, c: i32) {
        self.log
            .push(format!("ins5({lst:#010x}, {a:#010x}, {b:#010x}, {c})"));
    }
    fn opd30(&mut self, lst: FarPtr, a: FarPtr) {
        self.log.push(format!("opd30({lst:#010x}, {a:#010x})"));
    }

    // -- seg55: the EH release ladder ---------------------------------------
    fn push_free55(&mut self, ent: FarPtr, flag: u16) -> u16 {
        self.log.push(format!("push_free55({ent:#010x}, {flag})"));
        0
    }
    fn vt_slot0_release(&mut self, ent: FarPtr) {
        self.log.push(format!("vt_slot0_release({ent:#010x})"));
    }

    // -- foreign far-field derefs (the read/write law) -----------------------
    fn read_ptr_field(&mut self, p: FarPtr, off: u16) -> FarPtr {
        FarPtr(self.read_dword_field(p, off))
    }
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32 {
        match self.heap.get(&p.0) {
            Some(b) if (off as usize) + 4 <= b.len() => u32::from_le_bytes([
                b[off as usize],
                b[off as usize + 1],
                b[off as usize + 2],
                b[off as usize + 3],
            ]),
            _ => 0,
        }
    }
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16 {
        match self.heap.get(&p.0) {
            Some(b) if (off as usize) + 2 <= b.len() => {
                u16::from_le_bytes([b[off as usize], b[off as usize + 1]])
            }
            _ => 0,
        }
    }
    fn write_dword_field(&mut self, p: FarPtr, off: u16, v: u32) {
        self.write_dword_raw(p, off, v);
    }
    fn write_ptr_field(&mut self, p: FarPtr, off: u16, v: FarPtr) {
        self.write_dword_raw(p, off, v.0);
    }
    fn write_byte_field(&mut self, p: FarPtr, off: u16, v: u8) {
        if let Some(b) = self.heap.get_mut(&p.0) {
            if (off as usize) < b.len() {
                b[off as usize] = v;
            }
        }
    }

    // -- seg29: sub-object init/drop + asserts --------------------------------
    fn sub_init29(&mut self, p: FarPtr) {
        self.log.push(format!("sub_init29({p:#010x})"));
    }
    fn sub_drop29(&mut self, p: FarPtr, flag: u16) {
        self.log.push(format!("sub_drop29({p:#010x}, {flag})"));
    }
    fn err_assert29(&mut self, cell: u16) {
        self.log.push(format!("err_assert29({cell:#x})"));
    }

    // -- seg7: the wave ops (log-only — the pane rides no waves) ---------------
    fn wave_init7(&mut self, p: FarPtr) {
        self.log.push(format!("wave_init7({p:#010x})"));
    }
    fn wave_drop7(&mut self, p: FarPtr, flag: u16) {
        self.log.push(format!("wave_drop7({p:#010x}, {flag})"));
    }
    fn dyn_list_put7(&mut self, lst: FarPtr, op: u16, v: i32, a: u16) {
        self.log
            .push(format!("dyn_list_put7({lst:#010x}, {op:#x}, {v}, {a:#x})"));
    }
    fn wave_scan7(&mut self, p: FarPtr) -> i32 {
        self.log.push(format!("wave_scan7({p:#010x})"));
        0
    }
    fn wave_count7(&mut self, p: FarPtr) -> u16 {
        self.log.push(format!("wave_count7({p:#010x})"));
        0
    }
    fn wave_done7(&mut self, p: FarPtr) {
        self.log.push(format!("wave_done7({p:#010x})"));
    }

    // -- seg34: the entry/text-list family -------------------------------------
    fn entry_adopt34(&mut self, dst: FarPtr, src: FarPtr) {
        self.log
            .push(format!("entry_adopt34({dst:#010x}, {src:#010x})"));
    }
    fn release34(&mut self, obj: FarPtr, flag: u16) {
        self.log.push(format!("release34({obj:#010x}, {flag})"));
    }
    fn text_list_init34(&mut self, buf: FarPtr, src: FarPtr) -> FarPtr {
        self.log
            .push(format!("text_list_init34({buf:#010x}, {src:#010x})"));
        buf
    }

    // -- seg24: the token/list family --------------------------------------------
    fn token_read24(&mut self, w: FarPtr, id: u16, p: FarPtr) {
        self.log
            .push(format!("token_read24({w:#010x}, {id:#x}, {p:#010x})"));
    }
    fn token_count24(&mut self, w: FarPtr, id: u16, r: FarPtr) -> u16 {
        self.log
            .push(format!("token_count24({w:#010x}, {id:#x}, {r:#010x})"));
        0
    }
    fn token_get24(&mut self, idx: u16) -> FarPtr {
        self.log.push(format!("token_get24({idx:#x})"));
        FarPtr(0)
    }
    fn list_fetch24(&mut self, lst: FarPtr, idx: i32) -> FarPtr {
        self.log.push(format!("list_fetch24({lst:#010x}, {idx})"));
        FarPtr(0)
    }

    // -- seg48 / seg51: the fetch + the clip pair ----------------------------------
    fn fetch48(&mut self, x: u16, flag: u16) -> i32 {
        self.log.push(format!("fetch48({x:#x}, {flag})"));
        0
    }
    fn clip_init51(&mut self, p: FarPtr) {
        self.log.push(format!("clip_init51({p:#010x})"));
    }
    fn clip_drop51(&mut self, p: FarPtr, flag: u16) {
        self.log.push(format!("clip_drop51({p:#010x}, {flag})"));
    }

    // -- the [0x4f0c] APIVTBL +0x560 slot (fn45's text query) -----------------------
    /// The pane's line-text getter: the slot fills the 256-B buffer with
    /// the CURRENT row's text (the C++ API contract — the typeahead
    /// lane reads it back through fn66's KeyTest66).
    fn api_text_560(&mut self, buf: &mut [u8; 0x100], a: u16, b: u16) {
        let row = self.read_dword_field(TEXT_FAR, 0x0c) / LINE_STRIDE; // the top row
        if let Some(bytes) = self.heap.get(&Host::line_far(row).0) {
            let n = bytes
                .iter()
                .position(|&c| c == 0)
                .unwrap_or(bytes.len())
                .min(0xff);
            buf[..=n].copy_from_slice(&bytes[..=n]);
        }
        self.log
            .push(format!("api_text_560(row {row}, a {a:#x}, b {b:#x})"));
    }
}

/// The live scroll pane: the ord33 object graph (clip + instance tally)
/// over the `Host` arena, plus the pane's row bookkeeping.
#[derive(Debug, Clone, Default)]
pub struct TextScroll {
    host: Host,
    clip: Option<ClipObj>,
    tally: Tally,
    rows: u32,
    /// The last-applied (rows, view) — the GUI pane calls `set_view`
    /// per frame; the C++ re-runs ClipSet per RESIZE, so the lane
    /// re-runs it only when the pair moves (the tally rides resize
    /// count, like the C++'s DGROUP gInstCount).
    last_resize: (u32, u32),
}

impl TextScroll {
    /// The ctor: fresh DA (count 0) + text object (+8 = DA); the clip
    /// lands with the first `set_view` (fn42 owns its 0x14 B).
    pub fn new() -> TextScroll {
        let mut t = TextScroll {
            host: Host::default(),
            clip: None,
            tally: Tally(0),
            rows: 0,
            last_resize: (u32::MAX, u32::MAX),
        };
        t.host.heap.insert(DA_FAR.0, vec![0u8; 16]);
        t.host.heap.insert(TEXT_FAR.0, vec![0u8; 0x14]);
        t.host.write_dword_raw(TEXT_FAR, 0x08, DA_FAR.0); // +0x08 = the DA
        t.host.write_dword_raw(DA_FAR, 0x08, LINES_BASE); // items far
        t
    }

    /// REBUILD the line block from the pane's strings (the C's line
    /// records: 255 chars + NUL; the DA count rides).
    pub fn set_lines(&mut self, lines: &[&str]) {
        for (i, s) in lines.iter().enumerate() {
            let far = Host::line_far(i as u32);
            let mut slot = vec![0u8; LINE_STRIDE as usize];
            for (j, b) in s.bytes().take(255).enumerate() {
                slot[j] = b;
            }
            self.host.heap.insert(far.0, slot);
        }
        self.rows = lines.len() as u32;
        self.host.write_dword_raw(DA_FAR, 0x04, self.rows); // the DA count
        if self.rows != self.last_resize.0 {
            self.last_resize = (u32::MAX, u32::MAX); // the range rides a new count
        }
    }

    pub fn rows(&self) -> u32 {
        self.rows
    }

    /// THE PANE RESIZE (fn42 ClipSet): range [0, rows−view] — the
    /// scrollable top range; re-runs only when the pair moves.
    pub fn set_view(&mut self, view: u32) {
        let hi = self.rows.saturating_sub(view);
        if self.last_resize == (self.rows, view) {
            return;
        }
        self.last_resize = (self.rows, view);
        tc::clip_set33(
            &mut self.host,
            &mut self.tally,
            CLIP_FAR,
            &mut self.clip,
            DA_FAR,
            0,
            hi as i32,
        );
    }

    /// THE TOP READ (fn44 ClipGet): lo + off with the 0x13e9 UNSIGNED
    /// bounds (the oversized arm rides the ds:0x22e1 assert and the C's
    /// `xor dx,dx` ZERO return).
    pub fn top_for(&mut self, off: u32) -> u32 {
        match self.clip.as_ref() {
            Some(c) => tc::clip_get33(&mut self.host, c, off as i32) as u32,
            None => 0,
        }
    }

    /// The clip's stored window (the gate's field view): (+0x04 len,
    /// +0x0c lo, +0x10 hi).
    pub fn window(&self) -> (u32, u32, u32) {
        match &self.clip {
            Some(c) => (c.dword(0x04), c.dword(0x0c), c.dword(0x10)),
            None => (0, 0, 0),
        }
    }

    /// THE SELECT (fn46 ScrollSeek): the target row's far rides the
    /// text-base law; LEN1(row) == this→+4 → the Move1 STRIDE COPY
    /// re-fills the target slot from the top row.
    pub fn seek_row(&mut self, row: usize) {
        tc::scroll_seek33(&mut self.host, TEXT_FAR, Host::line_far(row as u32));
    }

    /// The pane's CURRENT-LINE-LENGTH register refresh (the [INFERENCE]
    /// TextOf-on-select law): this→+4 = LEN1(row).
    pub fn sync_line_len(&mut self, row: usize) {
        let n = self.host.len1p(Host::line_far(row as u32));
        self.host.write_dword_raw(TEXT_FAR, 0x04, n as u32);
    }

    /// Store the pane's top row (the text object's +0x0c — the seek's
    /// stride-copy source and the APIVTBL getter's row).
    pub fn set_top(&mut self, top: u32) {
        self.host.write_dword_raw(TEXT_FAR, 0x0c, top * LINE_STRIDE);
    }

    /// The row slot's text (post-seek the pane displays this).
    pub fn row_text(&self, row: u32) -> String {
        self.host.read_text(Host::line_far(row))
    }

    /// The clip dtor (fn43): tally −1 FIRST, vt stamp, ClipDrop51,
    /// flag&1 FarFree. The GUI lane keeps one clip for its lifetime.
    pub fn close_clip(&mut self) {
        tc::clip_free33(&mut self.host, &mut self.tally, CLIP_FAR, self.clip.as_mut(), 0);
        self.clip = None;
    }

    pub fn tally(&self) -> i32 {
        self.tally.0
    }
    pub fn log(&self) -> &[String] {
        &self.host.log
    }
}

/// The band's cited stamps (kept live for the docs/gates).
pub const CLIP_VT_STAMP: u32 = CLIP_VT;
pub const CLIP_SZ: u16 = SZ_CLIP_14;
pub const ASSERT_RANGE: u16 = DG_22BC;
pub const ASSERT_CLIPGET: u16 = DG_22E1;
