// law: THE LIVE SAVE TABLE — the editor's production `SaveSys` host over
// the ported ord-32 farm (`hwh_logic::savetable`, MAIN16.DLL gid 0x10f8).
// The C++ object graph, kept at the C's shapes:
//
// * the cast table `CastList` (roster) with its FIVE-cell SubCell
//   (`CAST_CELLS = 5` — the five cast wells; cell `di = slot mod 5`, the
//   five-well distribution the Character-well lane rides — [INFERENCE] on
//   the CallScan21 key law, HN08B6 walks di 0..5 verbatim);
// * each cell's FarList IS the ord-24/5 data block (`cells` are the FAR
//   dwords; `push_cell` == OrdPut5 0x0593 law, `count` rides the vec),
//   so `list_fetch24` (seg24:0x0ec1) is the same-span twin the gates run
//   the FIFO on — here it reads the REAL cells. The cells live on the
//   `Sys` (the extern table owns the heap the fetches deref); the
//   `Engine` re-knits them into `cast.cells` around every engine call;
// * the ENTRY records (0x24-B ord-24 rows) live in `entries` at the C's
//   field offsets (SaveEntry: +0x10 gate, +0x12 key, +0x16 payload,
//   +0x1a ext, +0x1e slot);
// * the PAYLOAD objects are the 0x22-B instance records (`DUPREC_CB`)
//   whose +0x14 byte is THE DIRTY byte — the deref-through-arg law is
//   the `(far, off) → byte` maps, the same cells the mock scripts.
//
// THE FLUSH STREAM (fn13 HN08B6): `flush()` runs `cast_flush_dirty` and
// hands back the flush-slot arms in C++ order — `Hit(si, di)` per dirty
// cell (the ds:0x2200 literal arm) then the single `End` (ds:0x221d).
// FLUSH DOES NOT CLEAR (the HN08B6 law): the clear is `clear_dirty()` —
// fn08 CastClearDirty.
//
// Staging is the editor lane's entry point (the C's fills ride
// CastImport/CastCarve — seg29 lanes not wired to the GUI yet): one
// payload + one entry per slot, appended to the `slot mod 5` cell.
#![allow(dead_code)]

use std::collections::BTreeMap;

use hwh_logic::actor::{Far, FarList, FarPtr};
use hwh_logic::roster::{CastList, SubCell, CAST_CELLS};
use hwh_logic::savetable::{
    self as st, SaveEntry, SaveSys, DG_CARVE_ERR, DG_FLUSH_A, DG_FLUSH_B, DUPREC_CB,
    ENT_OFF_DIRTY, SUBREC_VT,
};
use hwh_logic::textlist::Tally;

/// One arm of the [0x4f0c]+0x54c flush slot (fn13's vcall).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum FlushArm {
    /// 0x0940: the dirty-cell hit — `(si, di, ds:0x2200)`.
    Hit { si: u16, di: u16 },
    /// 0x0967: the tail — `(ds:0x221d)`, LAST.
    End,
}

/// The extern table: the C's heap + the deref-through-arg cells + the
/// flush slot + the five cell data-blocks (the SubCell's FarLists).
#[derive(Debug, Clone, Default)]
pub(crate) struct Sys {
    /// The far-field byte cells — the dirty bytes at payload+0x14.
    bytes: BTreeMap<(u32, u16), u8>,
    /// The far-field word cells (fn25's +1 key copy lane).
    words: BTreeMap<(u32, u16), u16>,
    /// The far-field dword cells (fn07's ent+0x14 index lane).
    dwords: BTreeMap<(u32, u16), i32>,
    /// The staging index: slot → payload object (the doc's cast table is
    /// slot-keyed for this lane).
    payloads: Vec<(i16, FarPtr)>,
    /// The FIVE cell data-blocks (the HInit1(h, 0x10, …) block's cells —
    /// each FarList IS the ord list; data = stable 0x7000+di identity).
    cell_lists: Vec<FarList>,
    arms: Vec<FlushArm>,
    /// The extern log: one cite per foreign far call (diagnostics).
    log: Vec<String>,
    next_far: u32,
}

impl Sys {
    fn alloc(&mut self, _cb: u16) -> FarPtr {
        // The C's heap: seg1:0x402a FarAlloc — the live host hands out
        // 16-aligned identities (the paragraph law's granularity).
        self.next_far += 0x10;
        FarPtr(self.next_far)
    }

    fn cell_mut(&mut self, lst: FarPtr) -> Option<&mut FarList> {
        self.cell_lists.iter_mut().find(|c| c.data == lst)
    }

    fn cell_of(&self, lst: FarPtr) -> Option<&FarList> {
        self.cell_lists.iter().find(|c| c.data == lst)
    }

    /// Mark one staged slot's payload DIRTY (the payload+0x14 store law
    /// fn22 HV1736 rides per entry).
    fn set_dirty(&mut self, slot: i16) {
        if let Some((_, p)) = self.payloads.iter().find(|(s, _)| *s == slot) {
            self.bytes.insert((p.0, ENT_OFF_DIRTY), 1);
        }
    }

    fn is_dirty(&self, slot: i16) -> bool {
        self.payloads
            .iter()
            .find(|(s, _)| *s == slot)
            .and_then(|(_, p)| self.bytes.get(&(p.0, ENT_OFF_DIRTY)))
            .copied()
            .unwrap_or(0)
            != 0
    }
}

impl SaveSys for Sys {
    // ---- seg1: the allocator + the handle heap ---------------------------
    fn far_alloc(&mut self, cb: u16) -> FarPtr {
        self.log.push(format!("far_alloc({cb:#x})"));
        self.alloc(cb)
    }
    fn far_free(&mut self, p: FarPtr) {
        self.log.push(format!("far_free({p:#010x})"));
    }
    fn halloc1(&mut self, cb: u32) -> FarPtr {
        self.log.push(format!("halloc1({cb:#x})"));
        self.alloc(if cb == 0 { 0 } else { 0x10 })
    }
    fn hinit1(&mut self, h: FarPtr, esize: u16, n: u16, tag: u16, lit: FarPtr) {
        self.log
            .push(format!("hinit1({h:#010x}, {esize:#x}, {n}, {tag:#x}, {lit:#010x})"));
    }
    fn hfree1(&mut self, h: FarPtr, a: u16, b: u16, c: u16, d: u16, lit: FarPtr) {
        self.log
            .push(format!("hfree1({h:#010x}, {a}, {b}, {c:#x}, {d:#x}, {lit:#010x})"));
    }

    // ---- seg34/seg33: the entry + text family ----------------------------
    fn fetch34(&mut self, rec: FarPtr, slot: u16, idx: i32) -> i32 {
        self.log.push(format!("fetch34({rec:#010x}, {slot:#x}, {idx})"));
        -1 // the seg34 token fetch's end-of-stream sentinel
    }
    fn entry_adopt34(&mut self, dst: FarPtr, src: FarPtr) {
        self.log.push(format!("entry_adopt34({dst:#010x}, {src:#010x})"));
    }
    fn entry_query34(&mut self, obj: FarPtr, key: FarPtr) -> FarPtr {
        self.log.push(format!("entry_query34({obj:#010x}, {key:#010x})"));
        FarPtr(0)
    }
    fn entry_release34(&mut self, obj: FarPtr, flag: u16) {
        self.log.push(format!("entry_release34({obj:#010x}, {flag})"));
    }
    fn text_list_init34(&mut self, buf: FarPtr, src: FarPtr) {
        self.log.push(format!("text_list_init34({buf:#010x}, {src:#010x})"));
    }
    fn list_release33(&mut self, lst: FarPtr, flag: u16) {
        self.log.push(format!("list_release33({lst:#010x}, {flag})"));
    }
    fn list_init33(&mut self, p: FarPtr, n: i32) {
        self.log.push(format!("list_init33({p:#010x}, {n})"));
    }

    // ---- seg19 / seg25 ----------------------------------------------------
    fn entry_key19(&mut self, lst: FarPtr) -> FarPtr {
        self.log.push(format!("entry_key19({lst:#010x})"));
        FarPtr(0)
    }
    fn name_get25(&mut self, ent: FarPtr, buf: FarPtr) {
        self.log.push(format!("name_get25({ent:#010x}, {buf:#010x})"));
    }
    fn sub_copy25(&mut self, dst: FarPtr, src: u16, a: FarPtr, b: FarPtr) {
        self.log.push(format!("sub_copy25({dst:#010x}, {src}, {a:#010x}, {b:#010x})"));
    }

    // ---- seg24: the indexed fetch -----------------------------------------
    /// seg24:0x0ec1 `ListFetch24(lst, idx)` — the live host reads the
    /// cell's REAL dword cells (the FarList IS the data block).
    fn list_fetch24(&mut self, lst: FarPtr, idx: i32) -> FarPtr {
        match self.cell_of(lst).and_then(|c| c.cells.get(idx as usize)) {
            Some(&far) => FarPtr(far),
            None => FarPtr(0), // the null arm the walks skip (0x0911)
        }
    }

    // ---- seg5: the ord-list ops --------------------------------------------
    /// seg5:0x95b `OrdPut5(lst, key)` — append on the live cells.
    fn ord_put5(&mut self, lst: FarPtr, key: FarPtr) {
        if let Some(c) = self.cell_mut(lst) {
            c.push_cell(key.0);
        }
    }
    fn remove5(&mut self, lst: FarPtr, idx: i32) {
        if let Some(c) = self.cell_mut(lst) {
            if (idx as usize) < c.cells.len() {
                c.cells.remove(idx as usize);
                c.count = c.cells.len() as u32;
            }
        }
    }
    fn insert5(&mut self, lst: FarPtr, idx: i32, key: FarPtr) {
        if let Some(c) = self.cell_mut(lst) {
            c.cells.insert(idx.min(c.cells.len() as i32) as usize, key.0);
            c.count = c.cells.len() as u32;
        }
    }

    // ---- seg29 / seg51: error + sub init -----------------------------------
    fn err_build29(&mut self, cell: FarPtr) {
        self.log.push(format!("err_build29({cell:#010x})")); // ds:0x2263
        let _ = DG_CARVE_ERR;
    }
    fn err_assert29(&mut self, cell: FarPtr) {
        self.log.push(format!("err_assert29({cell:#010x})")); // ds:0x2294
    }
    fn sub_init29(&mut self, p: FarPtr) {
        self.log.push(format!("sub_init29({p:#010x})"));
    }
    fn sub_drop29(&mut self, p: FarPtr, flag: u16) {
        self.log.push(format!("sub_drop29({p:#010x}, {flag})"));
    }
    fn release51(&mut self, p: FarPtr, flag: u16) {
        self.log.push(format!("release51({p:#010x}, {flag})"));
    }

    // ---- seg54 / seg55: the message pair + the refund -----------------------
    fn cell_msg54(&mut self, out: FarPtr, lit: FarPtr, z: i32, n: u16, p: FarPtr) {
        self.log.push(format!("cell_msg54({out:#010x}, {lit:#010x}, {z}, {n}, {p:#010x})"));
    }
    fn msg_build55(&mut self, buf: FarPtr, str: FarPtr) {
        self.log.push(format!("msg_build55({buf:#010x}, {str:#010x})"));
    }
    fn push_free55(&mut self, p: FarPtr, flag: u16) -> u16 {
        self.log.push(format!("push_free55({p:#010x}, {flag})"));
        0
    }

    // ---- seg6: the script window ---------------------------------------------
    fn script_rel6(&mut self, kind: u16, v: u16, h: FarPtr) {
        self.log.push(format!("script_rel6({kind:#x}, {v:#x}, {h:#010x})"));
    }
    fn script_h(&mut self) -> FarPtr {
        FarPtr(0) // the [0x4f48] cell: no script window open in the GUI
    }

    // ---- foreign far-field reads/writes (the deref-through-arg law) ----------
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16 {
        self.words.get(&(p.0, off)).copied().unwrap_or(0)
    }
    fn write_word_field(&mut self, p: FarPtr, off: u16, v: u16) {
        self.words.insert((p.0, off), v);
    }
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> i32 {
        self.dwords.get(&(p.0, off)).copied().unwrap_or(0)
    }
    fn read_byte_field(&mut self, p: FarPtr, off: u16) -> u8 {
        self.bytes.get(&(p.0, off)).copied().unwrap_or(0)
    }
    fn write_byte_field(&mut self, p: FarPtr, off: u16, v: u8) {
        self.bytes.insert((p.0, off), v);
    }

    // ---- the [0x4f0c]+0x54c flush slot (fn13's arms) ---------------------------
    fn flush_hit(&mut self, si: u16, di: u16, lit: FarPtr) {
        debug_assert_eq!(lit, FarPtr(DG_FLUSH_A)); // 0x0940 rides ds:0x2200
        self.arms.push(FlushArm::Hit { si, di });
    }
    fn flush_end(&mut self, lit: FarPtr) {
        debug_assert_eq!(lit, FarPtr(DG_FLUSH_B)); // 0x0967 rides ds:0x221d
        self.arms.push(FlushArm::End);
    }

    // ---- the vcall slot seams ---------------------------------------------------
    fn rows_v04(&mut self, l: FarPtr) {
        self.log.push(format!("rows_v04({l:#010x})"));
    }
    fn rec_v00(&mut self, p: FarPtr, flag: u16) {
        self.log.push(format!("rec_v00({p:#010x}, {flag})"));
    }
}

/// The live save table: the ord-32 object graph + the flush stream.
/// `Sys` is the extern table (the heap the derefs ride); the cast table
/// and its entry records are the graph the engine functions walk.
#[derive(Debug, Clone, Default)]
pub struct SaveTable {
    sys: Sys,
    cast: CastList,
    entries: BTreeMap<Far, SaveEntry>,
    tally: Tally,
}

impl SaveTable {
    /// The five-well table (the `CastSubNew(+0x17, 5L)` shape, 0x02a4):
    /// five cell lists at stable data identities 0x7000+di; the SubCell
    /// count = 5 (the CastCellGet bound).
    pub fn new() -> SaveTable {
        let lists: Vec<FarList> = (0..CAST_CELLS)
            .map(|di| FarList {
                data: FarPtr(0x7000 + di as u32),
                ..Default::default()
            })
            .collect();
        SaveTable {
            sys: Sys { cell_lists: lists.clone(), next_far: 0x1000, ..Sys::default() },
            cast: CastList {
                cells: SubCell {
                    vt: FarPtr(0x1978),
                    count: CAST_CELLS as u32,
                    handle: FarPtr(0x9000),
                    cells: lists,
                },
                ..CastList::default()
            },
            entries: BTreeMap::new(),
            tally: Tally(0),
        }
    }

    /// STAGE one slot: payload `FarAlloc(0x22)` (the DUPREC shape) + the
    /// 0x24-B entry record (`key12 = slot`, gate 1, live slot 0) appended
    /// to the `slot mod 5` cell (the OrdPut5 0x0593 law).
    pub fn stage(&mut self, slot: i16) -> Far {
        let payload = self.sys.alloc(DUPREC_CB);
        let ent = self.sys.alloc(0x24);
        self.entries.insert(
            ent.0,
            SaveEntry {
                gate10: 1,
                key12: slot as u16,
                payload,
                ext1a: 0,
                slot1e: 0,
            },
        );
        self.sys.payloads.push((slot, payload));
        let di = slot.rem_euclid(CAST_CELLS as i16) as usize;
        if let Some(cell) = self.sys.cell_lists.get_mut(di) {
            cell.push_cell(ent.0); // the OrdPut5 count law (push_cell)
        }
        // The SubCell mirrors the Sys cell it identities (the walks read
        // `count` off the FarList; the fetches deref the Sys cells).
        self.cast.cells.cells[di].count = self.sys.cell_lists[di].count;
        ent.0
    }

    /// Mark one staged slot's payload DIRTY (the payload+0x14 store law
    /// fn22 HV1736 rides per entry).
    pub fn set_dirty(&mut self, slot: i16) {
        self.sys.set_dirty(slot);
    }

    pub fn is_dirty(&self, slot: i16) -> bool {
        self.sys.is_dirty(slot)
    }

    /// THE CELL MIRROR: the SubCell's counts ride the Sys cells (the
    /// engine walks read `(count, data)` off the FarList; OrdPut5/5-ops
    /// mutate the Sys side) — refresh before every engine call.
    fn sync_counts(&mut self) {
        for (i, c) in self.cast.cells.cells.iter_mut().enumerate() {
            c.count = self.sys.cell_lists[i].count;
        }
    }

    /// fn09 CastAnyDirty over the live table.
    pub fn any_dirty(&mut self) -> bool {
        self.sync_counts();
        let r = st::cast_any_dirty(&mut self.sys, &mut self.cast, &self.entries) != 0;
        self.sync_counts();
        r
    }

    /// fn08 CastClearDirty over the live table.
    pub fn clear_dirty(&mut self) {
        self.sync_counts();
        st::cast_clear_dirty(&mut self.sys, &mut self.cast, &self.entries);
        self.sync_counts();
    }

    /// fn13 CastFlushDirty: the flush-slot arms in C++ order (hits in
    /// di-then-si order, the ds:0x221d tail LAST). Flush does NOT clear.
    pub fn flush(&mut self) -> Vec<FlushArm> {
        self.sync_counts();
        self.sys.arms.clear();
        st::cast_flush_dirty(&mut self.sys, &mut self.cast, &self.entries);
        self.sync_counts();
        self.sys.arms.clone()
    }

    /// The flush stream re-read as slots: every dirty entry resolved to
    /// its `key12` slot, in cell-walk order (di-then-si) — the live
    /// writer's work list.
    pub fn dirty_slots(&mut self) -> Vec<i16> {
        self.sync_counts();
        let mut out = Vec::new();
        for di in 0..CAST_CELLS {
            let (cnt, data) = match st::cell_fetch(&mut self.sys, &mut self.cast.cells, di) {
                Some(c) => (c.count, c.data),
                None => (0, FarPtr(0)),
            };
            let mut si: i32 = 0;
            while si < cnt as i32 {
                let ent = self.sys.list_fetch24(data, si);
                if let Some(e) = self.entries.get(&ent.0) {
                    if e.payload.0 != 0
                        && self
                            .sys
                            .bytes
                            .get(&(e.payload.0, ENT_OFF_DIRTY))
                            .copied()
                            .unwrap_or(0)
                            != 0
                    {
                        out.push(e.key12 as i16);
                    }
                }
                si += 1;
            }
        }
        self.sync_counts();
        out
    }

    /// The instance tally (the DGROUP 0x10 gInstCount cell).
    pub fn tally(&self) -> i32 {
        self.tally.0
    }
}

/// The self-band vt stamp (SUB_VT = seg32:0x1984), cited.
pub const SUB_VT: u32 = SUBREC_VT;
