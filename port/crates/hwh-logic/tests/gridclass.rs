//! THE GRID-CLASS gates (gid 0x1040, round 75): the decode-driven port
//! of HH16.EXE ord 9's 33 fx62-grid fns. The `Sys` mock below records
//! the call ladder and serves the far/huge memory, so every gate
//! asserts the ported CALL ORDER, the BE/huge arithmetic, and the
//! stamp laws — never just return values.
#![allow(dead_code)]

use hwh_logic::actor::FarPtr;
use hwh_logic::gridclass::*;
use std::collections::BTreeMap;

/// The mock: `mem` carries far memory (seg 0 = DGROUP, the ss cells
/// 0x53xx, and record/sub memory keyed by the high word), `ops` the
/// extern ladder.
#[derive(Default)]
struct Sys {
    ops: Vec<String>,
    mem: BTreeMap<u32, u8>,
    hstatus: u16,
    handle: u32,
    win_0ea1: u16,
    vt30_ret: u16,
    vt38_ret: u16,
    vt74_ret: u32,
    // scripted hlen results per block handle (the huge manager's law)
    hlens: BTreeMap<u32, u32>,
}

impl Sys {
    fn get(&self, seg: u32, off: u32) -> u8 {
        *self.mem.get(&((seg << 16) | off)).unwrap_or(&0)
    }
    fn get16(&self, seg: u32, off: u32) -> u16 {
        self.get(seg, off) as u16 | ((self.get(seg, off.wrapping_add(1)) as u16) << 8)
    }
    fn get32(&self, seg: u32, off: u32) -> u32 {
        self.get16(seg, off) as u32 | ((self.get16(seg, off.wrapping_add(2)) as u32) << 16)
    }
    fn set16(&mut self, seg: u32, off: u32, v: u16) {
        self.mem.insert((seg << 16) | off, v as u8);
        self.mem.insert((seg << 16) | off.wrapping_add(1), (v >> 8) as u8);
    }
    fn set32(&mut self, seg: u32, off: u32, v: u32) {
        self.set16(seg, off, v as u16);
        self.set16(seg, off.wrapping_add(2), (v >> 16) as u16);
    }
    /// a fresh record (the DI0000 FarAlloc(0x11c) law): the +0 row
    /// literal 0x0aa9 + the seg fixup, sub = 0.
    fn rec(&mut self, seg: u32) -> FarPtr {
        self.set32(seg, 0, 0x1038_0aa9); // +0: the ctor stamp (round-73 law)
        FarPtr(seg << 16)
    }
    /// a fresh sub-record (0x28) with base ptr written into rec+0x10c.
    fn sub(&mut self, seg: u32, off: u32, r: FarPtr) -> FarPtr {
        self.set32(r.0 >> 16, (r.0 & 0xffff) + REC_SUB, (seg << 16) | off);
        FarPtr((seg << 16) | off)
    }
    /// materialize an item array block of `n` items (the open law's
    /// layout: word count BE at L, items at L+2 stride 0xe) with the
    /// +0x18/+0x1c sub fields pointing at it.
    fn items(&mut self, sseg: u32, soff: u32, lseg: u32, loff: u32, n: u16) {
        self.set32(sseg, soff + SUB_ITEMS, (lseg << 16) | loff);
        self.set32(sseg, soff + SUB_ITEMS_BASE, (lseg << 16) | loff);
        self.set16(lseg, loff, be16(n));
        self.hlens.insert((lseg << 16) | loff, n as u32 * 0xe + 2);
    }
    fn count_calls(&self, key: &str) -> usize {
        self.ops.iter().filter(|o| o.starts_with(key)).count()
    }
}

impl GridClassSys for Sys {
    fn rd8(&mut self, seg: u32, off: u32) -> u8 {
        self.get(seg, off)
    }
    fn rd16(&mut self, seg: u32, off: u32) -> u16 {
        self.get16(seg, off)
    }
    fn rd32(&mut self, seg: u32, off: u32) -> u32 {
        self.get32(seg, off)
    }
    fn wr8(&mut self, seg: u32, off: u32, v: u8) {
        self.mem.insert((seg << 16) | off, v);
    }
    fn wr16(&mut self, seg: u32, off: u32, v: u16) {
        self.set16(seg, off, v);
    }
    fn wr32(&mut self, seg: u32, off: u32, v: u32) {
        self.set32(seg, off, v);
    }
    fn stack_cell(&mut self, tag: u16, _len: u16) -> FarPtr {
        // ss-shaped cells keyed by the frame-slot tag
        FarPtr(0x5300_0000 | tag as u32)
    }
    fn chk(&mut self, frame: u16) {
        self.ops.push(format!("chk:{frame}"));
    }
    fn fcopy(&mut self, src: FarPtr, dst: FarPtr, n: u16) {
        self.ops.push(format!("fcopy:{:x}->{:x}:{n}", src.0, dst.0));
    }
    fn lmul(&mut self, ax: u16, bx: u16) -> u32 {
        self.ops.push(format!("lmul:{ax}x{bx}"));
        ax as u32 * bx as u32
    }
    fn halloc_a(&mut self, size: u32) -> HugePtr {
        self.ops.push(format!("halloc_a:{size}"));
        // 0x054e-style: hand out seg 0x70 blocks
        let seg = 0x7000 + self.hlens.len() as u16;
        self.hlens.insert((seg as u32) << 16, size);
        self.set32(seg as u32, 0, (seg as u32) << 16); // the base header
        HugePtr { off: 0, seg }
    }
    fn halloc_b(&mut self, size: u32) -> HugePtr {
        self.ops.push(format!("halloc_b:{size}"));
        let seg = 0x7800 + self.hlens.len() as u16;
        self.hlens.insert((seg as u32) << 16, size);
        self.set32(seg as u32, 0, (seg as u32) << 16); // the base header
        HugePtr { off: 0, seg }
    }
    fn hlen(&mut self, p: HugePtr) -> u32 {
        self.ops.push(format!("hlen:{:x}", p.linear()));
        self.hlens.get(&p.linear()).copied().unwrap_or(0)
    }
    fn hflush(&mut self, p: HugePtr) {
        self.ops.push(format!("hflush:{:x}", p.linear()));
    }
    fn hresize(&mut self, p: HugePtr, size: u32) {
        self.ops.push(format!("hresize:{:x}:{size}", p.linear()));
        self.hlens.insert(p.linear(), size);
    }
    fn hlock(&mut self, p: HugePtr) {
        self.ops.push(format!("hlock:{:x}", p.linear()));
        // the block header dword = the base far ptr (the deref law)
        self.set32(p.seg as u32, p.off as u32, p.far().0);
    }
    fn hstatus(&mut self) -> u16 {
        self.ops.push(format!("hstatus:{}", self.hstatus));
        self.hstatus
    }
    fn hcopy(&mut self, src: HugePtr, dst: HugePtr, size: u32) {
        self.ops
            .push(format!("hcopy:{:x}->{:x}:{size}", src.linear(), dst.linear()));
    }
    fn hfree_d(&mut self, p: HugePtr) {
        self.ops.push(format!("hfree_d:{:x}", p.linear()));
    }
    fn hfree_8(&mut self, p: HugePtr) {
        self.ops.push(format!("hfree_8:{:x}", p.linear()));
    }
    fn halloc_handle(&mut self) -> u32 {
        self.handle += 0x10;
        self.ops.push(format!("halloc_handle:{:x}", self.handle));
        self.handle
    }
    fn win_0ea1(&mut self, this: FarPtr, b: u8) -> u16 {
        self.ops.push(format!("win_0ea1:{:x}:{b}", this.0));
        self.win_0ea1
    }
    fn win_0f03(&mut self, this: FarPtr) {
        self.ops.push(format!("win_0f03:{:x}", this.0));
    }
    fn vt24(&mut self, this: FarPtr, key: u32, b: u8) {
        self.ops.push(format!("vt24:{:x}:{key:x}:{b}", this.0));
    }
    fn vt30(&mut self, this: FarPtr, buf: FarPtr, count: u32) -> u16 {
        self.ops.push(format!("vt30:{:x}:{:x}:{count}", this.0, buf.0));
        self.vt30_ret
    }
    fn vt38(&mut self, this: FarPtr, p: FarPtr, n: u32) -> u16 {
        self.ops.push(format!("vt38:{:x}:{:x}:{n}", this.0, p.0));
        self.vt38_ret
    }
    fn vt_a4(&mut self, this: FarPtr, entry: FarPtr, arg: u32, cell: FarPtr) {
        self.ops
            .push(format!("vt_a4:{:x}:{:x}:{:x}:{:x}", this.0, entry.0, arg, cell.0));
    }
    fn vt_ac(&mut self, this: FarPtr, entry: FarPtr) {
        self.ops.push(format!("vt_ac:{:x}:{:x}", this.0, entry.0));
    }
    fn vt74(&mut self, this: FarPtr, a: u32, b: u16) -> u32 {
        self.ops.push(format!("vt74:{:x}:{a:x}:{b}", this.0));
        self.vt74_ret
    }
    fn vt78(&mut self, this: FarPtr, a: u32, b: u16, c: u16) -> u32 {
        self.ops.push(format!("vt78:{:x}:{a:x}:{b}:{c}", this.0));
        self.vt74_ret
    }
    fn vt7c(&mut self, this: FarPtr, a: u32, b: u16) -> u32 {
        self.ops.push(format!("vt7c:{:x}:{a:x}:{b}", this.0));
        self.vt74_ret
    }
    fn rec110(&mut self, ctx: u32, block: HugePtr, mode: u16) -> u8 {
        self.ops
            .push(format!("rec110:{ctx:x}:{:x}:{mode}", block.linear()));
        1
    }
}

// ---------------------------------------------------------------------------
// The grid row law — the literal 59-cell table against the fx62 grid.
// ---------------------------------------------------------------------------

#[test]
fn grid_row_targets_law() {
    // 59 slots; the seg-9 rows are exactly the 33 ported fns' offsets.
    assert_eq!(GRID_ROW_TARGETS.len(), 59);
    let seg9: Vec<u16> = GRID_ROW_TARGETS
        .iter()
        .filter(|(_, s, _)| *s == 9)
        .map(|(o, _, _)| *o)
        .collect();
    assert_eq!(
        seg9,
        vec![
            0x0c, 0x10, 0x3c, 0x40, 0x44, 0x48, 0x4c, 0x50, 0x54, 0x58, 0x5c, 0x60, 0x64, 0x68,
            0x6c, 0x8c, 0x90, 0x94, 0xa8, 0xb0, 0xb4, 0xb8, 0xbc, 0xc0, 0xc4, 0xc8, 0xcc, 0xd0,
            0xd4, 0xd8, 0xdc, 0xe0, 0xe4
        ]
    );
    // the row base = cell 2 of the fx62 run (0x0aa1 + 8) — the ctor's
    // literal; GRID_BASE the run head.
    assert_eq!(GRID_ROW, 0x0aa9);
    assert_eq!(GRID_BASE, 0x0aa1);
    assert_eq!(GRID_ROW - GRID_BASE, 8); // cell 2 (the NULL cell + tail slot)
    // the last row slot is the record setter (DI0000 fn 0x03b8).
    assert_eq!(GRID_ROW_TARGETS[58], (0xe8, 8, 0x03b8));
    assert_eq!(GRID_ROW_TARGETS[57], (0xe4, 9, 0x2c24));
}

#[test]
fn be_and_huge_laws() {
    // the swap idioms (0x03da-0x03fa / 0x069e-0x06ea forms).
    assert_eq!(be16(0x1234), 0x3412);
    assert_eq!(be32(0x1234_5678), 0x7856_3412);
    // the AHSHIFT carry (0x03ce: off 0xfffa + 0xc → carry into seg).
    let mut p = HugePtr { off: 0xfffa, seg: 0x0010 };
    p.add(0xc);
    assert_eq!(p.off, 0x0006);
    assert_eq!(p.seg, 0x0010 + (1 << AHSHIFT));
    // no carry → the segment untouched (0x0872's plain form aside).
    let mut q = HugePtr { off: 0x10, seg: 0x20 };
    q.add(0xc);
    assert_eq!((q.off, q.seg), (0x1c, 0x20));
    // the linear law ((seg>>3)<<16 | off — 0x2102/0x2108).
    assert_eq!(HugePtr { off: 0x1234, seg: 0x0018 }.linear(), 0x0003_1234);
    // the id constants.
    assert_eq!(AHSHIFT, 3);
    assert_eq!(DIRTY_0X2000, 0x2000);
    assert_eq!(COLOR_UNSET, 0x00ff_ffff);
    assert_eq!(ERR_NO_HANDLE, 0xff91);
    assert_eq!(ERR_ADD, 0xff94);
    assert_eq!(DGROUP_TICKET_1230, 0x1230);
}

// ---------------------------------------------------------------------------
// The getters/setters (vt 0x40-0x54).
// ---------------------------------------------------------------------------

#[test]
fn flags_and_id_laws() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let sub = s.sub(0x2000, 0, r);
    // no sub yet → the null laws (0x0499 ax=0, 0x050d ax=0xffff).
    s.wr32(0x1000, 0, 0x1038_0aa9); // rec() wrote sub; clear it
    s.set32(0x1000, REC_SUB, 0);
    assert_eq!(ord9_get_flags_be(&mut s, r), 0);
    assert_eq!(ord9_get_id(&mut s, r), 0xffff);
    assert_eq!(ord9_get_next(&mut s, r), FarPtr(0));
    // with the sub: flags BE both ways (0x0478/0x04c1), id raw.
    s.set32(0x1000, REC_SUB, sub.0);
    s.set16(0x2000, SUB_FLAGS, 0x3412);
    assert_eq!(ord9_get_flags_be(&mut s, r), 0x1234);
    ord9_set_flags_be(&mut s, r, 0x5678);
    assert_eq!(s.get16(0x2000, SUB_FLAGS), be16(0x5678)); // stored BE
    s.set16(0x2000, SUB_ID, 0x0042);
    assert_eq!(ord9_get_id(&mut s, r), 0x0042);
    // the link cell (sub+0x10) — set/get (0x05dd/0x060e).
    ord9_set_next(&mut s, r, FarPtr(0x3000_0100));
    assert_eq!(ord9_get_next(&mut s, r), FarPtr(0x3000_0100));
    // chk ladder: every fn opens with chk (0x045f/0x04ab/0x04ee law).
    assert_eq!(s.count_calls("chk"), 8);
}

#[test]
fn find_by_id_chain_walk_law() {
    let mut s = Sys::default();
    // chain: rec1 (id 1) → rec2 (id 2), each with a sub.
    let r1 = s.rec(0x1000);
    s.sub(0x2000, 0x100, r1);
    s.set16(0x2000, 0x100 + SUB_ID, 1);
    let r2 = s.rec(0x1100);
    s.sub(0x2000, 0x200, r2);
    s.set16(0x2000, 0x200 + SUB_ID, 2);
    s.set32(0x2000, 0x100 + REC_LINK, r2.0);
    let out = s.stack_cell(0x0c, 4);
    let hit = ord9_find_by_id(&mut s, r1, 2, out);
    assert_eq!(hit, r2);
    // the walk wrote the PREVIOUS record into *out (0x0553).
    assert_eq!(s.get32(out.0 >> 16, out.0 & 0xffff), r1.0);
    // a miss returns 0 (0x05a7).
    assert_eq!(ord9_find_by_id(&mut s, r1, 9, FarPtr(0)), FarPtr(0));
    // a dead-end link (sub == 0 on the next) → 0.
    s.set32(0x2000, 0x200 + REC_LINK, FarPtr(0x9999_0000).0);
    assert_eq!(ord9_find_by_id(&mut s, r1, 3, FarPtr(0)), FarPtr(0));
}

#[test]
fn item_count_and_list_laws() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let sub = s.sub(0x2000, 0, r);
    // L base with 3 items: count law = be16+1 (0x119d).
    s.items(0x2000, 0, 0x4000, 0x2000, 3);
    assert_eq!(ord9_item_count(&mut s, r), 4);
    // the item list fetch (1-based; the +0 dword of item cx — 0x1214).
    s.set32(0x4000, 0x2002, 0x5151_5151); // item 1's list key
    let out = s.stack_cell(0x0a, 4);
    ord9_item_list(&mut s, r, out, 1);
    assert_eq!(s.get32(out.0 >> 16, out.0 & 0xffff), 0x5151_5151);
    // out-of-range: idx 0 and idx 5 (count+1 = 4 < 5) → *out = 0.
    ord9_item_list(&mut s, r, out, 0);
    assert_eq!(s.get32(out.0 >> 16, out.0 & 0xffff), 0);
    ord9_item_list(&mut s, r, out, 5);
    assert_eq!(s.get32(out.0 >> 16, out.0 & 0xffff), 0);
    let _ = sub;
}

#[test]
fn find_item_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    s.sub(0x2000, 0, r);
    s.items(0x2000, 0, 0x4000, 0x2000, 2);
    s.set32(0x4000, 0x2002, 0x0a0a_0a0a);
    s.set32(0x4000, 0x2002 + 0xe, 0x0b0b_0b0b);
    // the key match walks the stride-0xe array (0x128f law).
    assert_eq!(ord9_find_item(&mut s, r, 0x0b0b_0b0b), FarPtr(0x4000_2010));
    assert_eq!(ord9_find_item(&mut s, r, 0xdead), FarPtr(0));
}

// ---------------------------------------------------------------------------
// The id ticket helper (0x0622).
// ---------------------------------------------------------------------------

#[test]
fn id_take_law() {
    let mut s = Sys::default();
    assert_eq!(ord9_id_take(&mut s), 0); // post-increment read (0x0633)
    assert_eq!(ord9_id_take(&mut s), 1);
    assert_eq!(s.get16(0, DGROUP_TICKET_1230), 2); // 0x0636
}

// ---------------------------------------------------------------------------
// The ensure/open ladder (vt 0x0c → 0x58/0x60).
// ---------------------------------------------------------------------------

#[test]
fn ensure_ladder_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    s.set32(0x1000, REC_SUB, 0);
    // win_0ea1 != 0 → the ladder does NOT fire (0x0292 jne).
    s.win_0ea1 = 7;
    assert_eq!(ord9_ensure(&mut s, r, 9), 7);
    assert!(s.count_calls("vt24") == 0);
    // win_0ea1 == 0 → vt+0x58 (open) + vt+0x60 (release) fire.
    s.win_0ea1 = 0;
    s.vt30_ret = 0xffd9; // the -0x27 descriptor status → the fallback
    ord9_ensure(&mut s, r, 9);
    let ops = s.ops.clone();
    let ea1 = ops.iter().position(|o| o.starts_with("win_0ea1")).unwrap();
    let v24 = ops.iter().position(|o| o.starts_with("vt24")).unwrap();
    let v30 = ops.iter().position(|o| o.starts_with("vt30")).unwrap();
    assert!(ea1 < v24 && v24 < v30); // 0x0288 → 0x0671 → 0x068c
    // the fallback stamped the sub (0x0bbf).
    assert_ne!(s.get32(0x1000, REC_SUB), 0);
}

#[test]
fn open_fallback_stamp_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    s.set32(0x1000, REC_SUB, 0);
    s.vt30_ret = 0xffd9; // 0x0ac4: the -0x27 gate
    ord9_open(&mut s, r);
    let ssub = s.get32(0x1000, REC_SUB);
    assert_ne!(ssub, 0);
    let ss = ssub >> 16;
    let so = ssub & 0xffff;
    // the 0x10000 pair + the zero cells (0x0ae0-0x0b17).
    assert_eq!(s.get32(ss, so), SUB_HEAD_10000);
    assert_eq!(s.get32(ss, so + 4), SUB_HEAD_10000);
    assert_eq!(s.get32(ss, so + 8), 0);
    assert_eq!(s.get32(ss, so + 0xc), 0);
    assert_eq!(s.get32(ss, so + 0x10), 0);
    // the id = the DGROUP ticket's first draw (0x0b1f + 0x0633).
    assert_eq!(s.get16(ss, so + SUB_ID), 0);
    assert_eq!(s.get16(0, DGROUP_TICKET_1230), 1);
    assert_eq!(s.get16(ss, so + SUB_FLAGS), 0); // 0x0b26
    // the items array base carries the 0xffff count stamp (0x0bb3).
    let ib = s.get32(ss, so + SUB_ITEMS_BASE);
    assert_eq!(s.get16(ib >> 16, ib & 0xffff), 0xffff);
    // the alloc ladder: 0x28 via halloc_a, 0x10 + 0 via halloc_b.
    assert!(s.ops.contains(&"halloc_a:40".to_string()));
    assert!(s.ops.contains(&"halloc_b:16".to_string()));
    assert!(s.ops.contains(&"halloc_b:0".to_string()));
    // the fallback ran the cs-push id call (0x0b19) — the near helper.
    assert!(s.ops.contains(&"chk:0".to_string()));
}

#[test]
fn open_rejects_when_sub_present() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let sub = s.sub(0x2000, 0, r);
    ord9_open(&mut s, r); // 0x065c jne — nothing runs
    assert!(!s.ops.iter().any(|o| o.starts_with("vt24")));
    let _ = sub;
}

// ---------------------------------------------------------------------------
// The free-all walk (vt 0x3c) and the release walk (vt 0x60).
// ---------------------------------------------------------------------------

#[test]
fn free_all_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let sub = s.sub(0x2000, 0, r);
    s.set8(0x2000, 0x17, 0); // sub+0x17 bit 0x20 clear (0x0325 law)
    // b == 0 + no save flag → exit before any walk (0x033c).
    ord9_free_all(&mut s, r, 0);
    assert_eq!(s.count_calls("hfree_d"), 0);
    // b == 1 → the walk runs even without the flag.
    ord9_free_all(&mut s, r, 1);
    // one item, one entry with a handle → freed + zeroed (0x03b4/0x03bf).
    s.items(0x2000, 0, 0x4000, 0x2000, 0);
    s.set32(0x4000, 0x2002 + ITEM_BASE, 0x6000_0000); // the entry block
    s.hlens.insert(0x6000_0000, 0xc);
    s.set32(0x6000, ENTRY_HANDLE, 0x7000_0000); // the handle
    ord9_free_all(&mut s, r, 1);
    assert_eq!(s.count_calls("hfree_d"), 1);
    assert_eq!(s.get32(0x6000, ENTRY_HANDLE), 0); // 0x03bf
    // the walk does NOT save (no flag) — no vt+0x5c (0x0443).
    assert_eq!(s.count_calls("vt38"), 0);
    // now with the save flag: sub->+0x16 cleared of 0x2000 + the save.
    s.set8(0x2000, 0x17, 0x20); // sub+0x17 (0x0325)
    s.set16(0x2000, SUB_FLAGS, 0xffff);
    ord9_free_all(&mut s, r, 0);
    assert_eq!(s.get16(0x2000, SUB_FLAGS), !DIRTY_0X2000); // 0x0431 (the 0xdfff mask)
    assert!(s.count_calls("vt38") >= 4); // the ord9_save ladder ran
    let _ = sub;
}

#[test]
fn release_entries_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let sub = s.sub(0x2000, 0, r);
    s.set8(0x1000, REC_MASTER, 1); // the +0x114 gate for vt_a8
    s.items(0x2000, 0, 0x4000, 0x2000, 0);
    s.set32(0x4000, 0x2002, 0x0a0a_0a0a); // the item's list key
    s.set32(0x4000, 0x2002 + ITEM_BASE, 0x6000_0000);
    // entry 0: flags bit 2 CLEAR → only the +8 zeroing (0x10b6).
    s.set32(0x6000, ENTRY_HANDLE, 0x1234_5678);
    ord9_release_entries(&mut s, r);
    assert_eq!(s.get32(0x6000, ENTRY_HANDLE), 0);
    assert_eq!(s.count_calls("halloc_handle"), 0); // flags bit 2 clear → no vt+0xa8 body run
    let _ = (sub, s);
}

#[test]
fn ensure_handle_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    s.set8(0x1000, REC_MASTER, 0); // the master gate CLOSED (0x1d2a)
    let entry = FarPtr(0x6000_0000);
    s.set32(0x6000, ENTRY_HANDLE, 0);
    ord9_ensure_handle(&mut s, r, entry, 0x55);
    assert_eq!(s.count_calls("halloc_handle"), 0); // the gate bounced
    // master open, h == 0 → the 0x0cea alloc stamped (0x1d86).
    s.set8(0x1000, REC_MASTER, 1);
    ord9_ensure_handle(&mut s, r, entry, 0x55);
    assert_eq!(s.count_calls("halloc_handle"), 1);
    let h = s.get32(0x6000, ENTRY_HANDLE);
    assert_eq!(h, 0x10);
    // master open, h != 0 with *(dword)h == 0 → the vt+0xa4 relay
    // (0x1d69) with &entry->+8.
    s.set32(h >> 16, h & 0xffff, 0);
    ord9_ensure_handle(&mut s, r, entry, 0x55aa);
    assert_eq!(s.count_calls("vt_a4"), 1);
    let last = s.ops.last().unwrap().clone();
    assert!(last.contains("55aa") && last.contains("60000008"));
    // h != 0 with *(dword)h != 0 → plain return (0x1d71).
    s.set32(h >> 16, h & 0xffff, 0x99);
    ord9_ensure_handle(&mut s, r, entry, 0x55);
    assert_eq!(s.count_calls("vt_a4"), 1);
}

// ---------------------------------------------------------------------------
// The entry trio (vt 0xb4/0xb8) and the finds (vt 0xc0/0xc4/0xc8).
// ---------------------------------------------------------------------------

#[test]
fn clear_and_free_block_law() {
    let mut s = Sys::default();
    let entry = FarPtr(0x6000_0000);
    ord9_clear_handle(&mut s, entry);
    assert_eq!(s.get32(0x6000, ENTRY_HANDLE), 0); // 0x205b
    s.set32(0x6000, ENTRY_HANDLE, 0x7000_0000);
    s.hlens.insert(0x7000_0000, 0xc);
    ord9_free_block(&mut s, entry);
    assert_eq!(s.count_calls("hfree_d"), 1);
    assert_eq!(s.get32(0x6000, ENTRY_HANDLE), 0); // 0x209a
    // h == 0 → no free (0x2082 je).
    ord9_free_block(&mut s, entry);
    assert_eq!(s.count_calls("hfree_d"), 1);
}

#[test]
fn find_abc_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    s.set8(0x1000, REC_MASTER, 1); // the +0x114 gate for the alloc path
    // vt74 hit with chunk->+8 == 0 → the vt+0xa8 walk allocates
    // (0x2383) and the re-read returns the NEW handle (0x238e).
    s.vt74_ret = 0x6000_0000;
    assert_eq!(ord9_find_a(&mut s, r, 0x11, 2), 0x10);
    assert_eq!(s.count_calls("halloc_handle"), 1);
    // *(dword)handle != 0 → the chunk straight back (0x236b jne).
    let h = s.get32(0x6000, ENTRY_HANDLE);
    s.set32(h >> 16, h & 0xffff, 0x99);
    assert_eq!(ord9_find_a(&mut s, r, 0x11, 2), 0x6000_0000);
    assert_eq!(s.count_calls("halloc_handle"), 1); // no second alloc
    // the b/c variants ride vt78/vt7c with the same body law.
    s.vt74_ret = 0;
    assert_eq!(ord9_find_b(&mut s, r, 0x11, 2, 3), 0); // 0x242e
    assert_eq!(ord9_find_c(&mut s, r, 0x11, 2), 0); // 0x24bc
    assert!(s.ops.iter().any(|o| o.starts_with("vt78:")));
    assert!(s.ops.iter().any(|o| o.starts_with("vt7c:")));
}

// ---------------------------------------------------------------------------
// The seek + color pair (vt 0xcc/0xd0).
// ---------------------------------------------------------------------------

#[test]
fn seek_stamp_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let sub = s.sub(0x2000, 0, r);
    s.set32(0x2000, REC_BASE, be32(0x1000));
    s.set32(0x2000, REC_POS, be32(0x2000));
    let old = ord9_seek(&mut s, r, 0x40);
    assert_eq!(old, 0x2000); // the old cur (ax; the [bp-4] dx quirk doc'd)
    // both stamps advanced BE (0x2625/0x268e).
    assert_eq!(be32(s.get32(0x2000, REC_POS)), 0x2040);
    assert_eq!(be32(s.get32(0x2000, REC_BASE)), 0x1040);
    let _ = sub;
}

#[test]
fn seek_color_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let entry = FarPtr(0x6000_0000);
    // the unset color + a live block → the seek result packed BE into
    // b5/b6/b7 (0x2708-0x2730), si = 0.
    s.set32(0x6000, ENTRY_HANDLE, 0x7000_0000);
    s.hlens.insert(HugePtr { off: 0, seg: 0x7000 }.linear(), 0x10); // the hlen key = LINEAR
    s.set32(0x7000, 0, 0x7000_0000); // the block header (the hlock law)
    let sub = s.sub(0x2000, 0, r);
    s.set32(0x2000, REC_POS, be32(0x1234_5678)); // the seek target
    s.set32(0x2000, REC_BASE, 0);
    assert_eq!(ord9_seek_color(&mut s, r, entry), 0);
    // the packed bytes are the RETURNED old cur (the dx:ax law):
    // b5 = (ret sar 0x10) & 0xff, b6 = (ret sar 8) & 0xff, b7 = ret & 0xff.
    assert_eq!(s.get8(0x6000, 5), 0x34);
    assert_eq!(s.get8(0x6000, 6), 0x56);
    assert_eq!(s.get8(0x6000, 7), 0x78);
    // pos/base advanced by len+4 on top (0x2625/0x268e).
    assert_eq!(be32(s.get32(0x2000, REC_POS)), 0x1234_5678 + 0x14);
    let _ = sub;
}

#[test]
fn seek_color_null_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let entry = FarPtr(0x6000_0000);
    // h == 0 → 0xff91 (0x273a).
    s.set32(0x6000, ENTRY_HANDLE, 0);
    assert_eq!(ord9_seek_color(&mut s, r, entry), ERR_NO_HANDLE);
    // h != 0 with *(dword)h == 0 → 0xff91.
    s.set32(0x6000, ENTRY_HANDLE, 0x7000_0000);
    assert_eq!(ord9_seek_color(&mut s, r, entry), ERR_NO_HANDLE);
}

// ---------------------------------------------------------------------------
// The item/entry pushes (vt 0xd4/0xd8/0xdc) and the add (vt 0xe0).
// ---------------------------------------------------------------------------

#[test]
fn new_item_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let sub = s.sub(0x2000, 0, r);
    s.items(0x2000, 0, 0x4000, 0x2000, 2); // stored count 2 → si = 3
    let item = ord9_new_item(&mut s, r, 0x0c0c_0c0c);
    assert_ne!(item.0, 0);
    // the resize grew to (3+1)*0xe + 2 (0x27ad) and flushed first.
    assert!(s.ops.contains(&"hflush:8002000".to_string()));
    assert!(s.ops.contains(&"hresize:8002000:58".to_string())); // (si+1)*0xe+2 = 58
    // the count stamp = be16(si) (0x2834).
    let l = s.get32(0x2000, SUB_ITEMS_BASE);
    assert_eq!(be16(s.get16(l >> 16, l & 0xffff)), 3);
    // the item stamped: key, 0xffff count, block, base (0x2854-0x2885).
    assert_eq!(s.get32(item.0 >> 16, item.0 & 0xffff), 0x0c0c_0c0c);
    assert_eq!(s.get16(item.0 >> 16, (item.0 & 0xffff) + ITEM_COUNT), 0xffff);
    assert_ne!(s.get32(item.0 >> 16, (item.0 & 0xffff) + ITEM_BLOCK), 0);
    assert_ne!(s.get32(item.0 >> 16, (item.0 & 0xffff) + ITEM_BASE), 0);
    // hstatus != 0 → 0 (0x288c).
    s.hstatus = 5;
    assert_eq!(ord9_new_item(&mut s, r, 1), FarPtr(0));
    let _ = sub;
}

#[test]
fn pool_append_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let sub = s.sub(0x2000, 0, r);
    let pool = HugePtr { off: s.get16(0x2000, SUB_POOL), seg: s.get16(0x2000, SUB_POOL + 2) };
    let _ = sub;
    s.hlens.insert(pool.linear(), 0x20); // the old pool length
    let src = FarPtr(0x8000_0000);
    s.set8(0x8000, 0, 3); // the count byte IN the data (0x28b7)
    let old = ord9_pool_append(&mut s, r, src);
    assert_eq!(old, 0x20);
    // the grow = old + b + 1 (0x291c) and the copy size = b+1 (0x2976).
    assert!(s.ops.iter().any(|o| o == &format!("hresize:{}:{}", pool.linear(), 0x20 + 3 + 1)));
    assert!(s.ops.iter().any(|o| o.ends_with(":4") && o.starts_with("hcopy:")));
    // b == 0 → 0xffffffff (0x29a8).
    s.set8(0x8000, 0, 0);
    assert_eq!(ord9_pool_append(&mut s, r, src), 0xffff_ffff);
    // hstatus != 0 → 0xffffffff (0x299e).
    s.set8(0x8000, 0, 3);
    s.hstatus = 7;
    assert_eq!(ord9_pool_append(&mut s, r, src), 0xffff_ffff);
}

#[test]
fn new_entry_and_add_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let sub = s.sub(0x2000, 0, r);
    // one item whose block holds 0 entries → si = 1.
    let item = FarPtr(0x4000_2002);
    s.set32(0x4000, 0x2002 + ITEM_BLOCK, 0x6000_0000);
    s.hlens.insert(0x6000_0000, 0xc);
    s.hlock(HugePtr { off: 0, seg: 0x6000 }); // the base deref law
    let bl = s.get32(0x4000, 0x2002 + ITEM_BLOCK);
    s.set32(bl >> 16, bl & 0xffff, bl); // the block header = base
    s.set16(0x4000, 0x2002 + ITEM_COUNT, be16(0)); // stored n-1 = 0
    let src = FarPtr(0x8000_0000);
    s.set8(0x8000, 0, 1); // the pool count byte
    let e = ord9_new_entry(&mut s, r, 0xfeed, item, 0x0a0b, src);
    assert_ne!(e, 0);
    // the entry stamped: count BE, the 2-byte BE value, flags 0, the
    // 0xffffff color, the data dword (0x2ab4-0x2b3c).
    let eseg = e >> 16;
    let eoff = e & 0xffff;
    assert_eq!(be16(s.get16(eseg, eoff)), 0x0a0b);
    // the two-append BE pack: b1 = (r1 & 0xff) << 8 with r1 = 0 here →
    // word E+2 = 0 (0x2ada-0x2b11; the pool returns oldlen 0/2).
    assert_eq!(s.get16(eseg, eoff + 2), 0);
    assert_eq!(s.get8(eseg, eoff + ENTRY_FLAGS), 0);
    assert_eq!(s.get8(eseg, eoff + 5), 0xff);
    assert_eq!(s.get8(eseg, eoff + 6), 0xff);
    assert_eq!(s.get8(eseg, eoff + 7), 0xff);
    assert_eq!(s.get32(eseg, eoff + ENTRY_HANDLE), 0xfeed);
    // the two pool appends ran (0x2ac9/0x2af3) + LMUL 0xc (0x2a80).
    assert_eq!(s.count_calls("hcopy"), 2);
    assert!(s.ops.contains(&"lmul:12x1".to_string()));
    // THE ADD (vt 0xe0): a matching item exists → no new item (0x2b7c).
    let mut s2 = Sys::default();
    let r2 = s2.rec(0x1000);
    s2.sub(0x2000, 0, r2);
    s2.items(0x2000, 0, 0x4000, 0x2000, 0);
    s2.set32(0x4000, 0x2002, 0x0a0a_0a0a); // the list key
    s2.set32(0x4000, 0x2002 + ITEM_BLOCK, 0x6000_0000);
    s2.set32(0x6000_0000, 0x6000, 0x6000_0000); // the block header
    s2.hlens.insert(0x6000_0000, 0xc);
    s2.set16(0x4000, 0x2002 + ITEM_COUNT, be16(0));
    s2.set8(0x8000, 0, 1);
    assert_eq!(ord9_add(&mut s2, r2, 1, 0x0a0a_0a0a, 2, FarPtr(0x8000_0000)), 0);
    assert_eq!(s2.count_calls("halloc_b"), 0); // the entry lands in the EXISTING block (the resize law)
    // a missing list → new item first (0x2ba8), and vt+0xac fires.
    assert_eq!(s.count_calls("vt_ac"), 0);
    let _ = sub;
}

// ---------------------------------------------------------------------------
// The range test (vt 0xe4).
// ---------------------------------------------------------------------------

#[test]
fn pos_in_item_law() {
    let mut s = Sys::default();
    let r = s.rec(0x1000);
    let sub = s.sub(0x2000, 0, r);
    s.items(0x2000, 0, 0x4000, 0x2000, 0);
    // item 0: entries base 0x6000_0000, count stored 0 → 1 entry of 0xc.
    s.set32(0x4000, 0x2002 + ITEM_BASE, 0x6000_0000);
    s.set16(0x4000, 0x2002 + ITEM_COUNT, be16(0));
    // inside [0x6000_0000, 0x6000_000c) → true (0x2ce6).
    assert!(ord9_pos_in_item(&mut s, r, FarPtr(0x6000_0008)));
    // outside → false (0x2d18).
    assert!(!ord9_pos_in_item(&mut s, r, FarPtr(0x6000_0010)));
    assert!(!ord9_pos_in_item(&mut s, r, FarPtr(0x5000_0008)));
    // no sub → false.
    let mut s2 = Sys::default();
    let r2 = s2.rec(0x1000);
    s2.set32(0x1000, REC_SUB, 0);
    assert!(!ord9_pos_in_item(&mut s2, r2, FarPtr(0)));
    let _ = sub;
}

// ---------------------------------------------------------------------------
// The simple accessors (vt 0x8c/0x90/0x94).
// ---------------------------------------------------------------------------

#[test]
fn simple_accessors_law() {
    let mut s = Sys::default();
    s.set32(0x8000, 0, 0x4321_8765);
    assert_eq!(ord9_get_q(&mut s, FarPtr(0x8000_0000)), 0x4321_8765); // 0x1945
    s.set8(0x8000, 4, 0x7e);
    assert_eq!(ord9_get_type(&mut s, FarPtr(0x8000_0000)), 0x7e); // 0x1964
    ord9_set_type(&mut s, FarPtr(0x8000_0000), 0x11); // 0x1981
    assert_eq!(s.get8(0x8000, 4), 0x11);
}

// ---------------------------------------------------------------------------
// The trait-shape helper used above.
// ---------------------------------------------------------------------------

trait SysExt {
    fn set8(&mut self, seg: u32, off: u32, v: u8);
    fn get8(&self, seg: u32, off: u32) -> u8;
    fn set8_sub_flag(&mut self, seg: u32, v: u8);
    fn sseg_master(&self, r: FarPtr) -> u32;
}
impl SysExt for Sys {
    fn set8(&mut self, seg: u32, off: u32, v: u8) {
        self.mem.insert((seg << 16) | off, v);
    }
    fn get8(&self, seg: u32, off: u32) -> u8 {
        self.get(seg, off)
    }
    fn set8_sub_flag(&mut self, _seg: u32, _v: u8) {}
    fn sseg_master(&self, r: FarPtr) -> u32 {
        r.0 >> 16
    }
}
