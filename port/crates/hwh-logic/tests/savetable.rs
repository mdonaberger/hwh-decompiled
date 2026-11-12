//! Save-table farm gates (round 141, ticket Ord32SaveTable): MAIN16.DLL
//! band 0x10f8 ord 32's dirty-cell engine — fns 07-29 of the save-table
//! band, driven against a recording `SaveSys` mock (the roster_models /
//! dynarray idiom: one `name(args)` log entry per extern, scripted FIFOs
//! for return values, the ops ladder IS the call-order assertion).
//!
//! The `CastList` object comes from `roster` (fns 3/4/27/28/29 already
//! ported there); the gates script its five cells + row list + entries
//! directly so each fn's field stores and call order are asserted
//! against the C's byte cites carried in the ported bodies.
#![allow(dead_code, clippy::type_complexity, clippy::too_many_arguments)]

use std::collections::{BTreeMap, VecDeque};

use hwh_logic::actor::{FarList, FarPtr};
use hwh_logic::roster::{CastList, RowRec, SubCell};
use hwh_logic::savetable::{
    self as st, SaveEntry, SaveSys, DG_CARVE_ERR, DG_FLUSH_A, DG_FLUSH_B, DG_IMPORT_A,
    DG_IMPORT_B, DG_IMPORT_C, ENT_OFF_DIRTY, SUBREC_VT, CELL_LIT_1897,
    STR_1CE5,
};
use hwh_logic::textlist::Tally;

// ------------------------------------------------------------------ mock

fn next<T: Default>(q: &mut VecDeque<T>) -> T {
    q.pop_front().unwrap_or_default()
}

fn fp(p: FarPtr) -> String {
    format!("{:#010x}", p.0)
}

/// The recording `SaveSys` mock. Every method pushes one canonical
/// `name(args)` record; the `ret_*` FIFOs script the return values (a
/// gate's FIFO IS the resource file it replays); the `dirty`/`words`/
/// `dwords` maps model the far-field derefs (the C's `es:[bx+off]`).
#[derive(Default)]
struct MockSave {
    calls: Vec<String>,
    /// The far-field byte cells (the dirty bytes at payload+0x14).
    bytes: BTreeMap<(u32, u16), u8>,
    /// The far-field word cells (fn25's +1 key copy).
    words: BTreeMap<(u32, u16), u16>,
    /// The far-field dword cells (fn07's ent+0x14 index).
    dwords: BTreeMap<(u32, u16), i32>,
    ret_far_alloc: VecDeque<FarPtr>,
    ret_halloc1: VecDeque<FarPtr>,
    ret_fetch34: VecDeque<i32>,
    ret_entry_query34: VecDeque<FarPtr>,
    ret_entry_key19: VecDeque<FarPtr>,
    ret_list_fetch24: VecDeque<FarPtr>,
    ret_push_free55: VecDeque<u16>,
    ret_script_h: VecDeque<FarPtr>,
    alloc_seq: u32,
}

impl MockSave {
    fn new() -> Self {
        MockSave { alloc_seq: 0x5000, ..MockSave::default() }
    }
    fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }
    fn seq(&self) -> Vec<&str> {
        self.calls.iter().map(String::as_str).collect()
    }
    fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls.iter().map(String::as_str).filter(|c| c.starts_with(&head)).collect()
    }
    fn push(&mut self, s: String) {
        self.calls.push(s);
    }
}

impl SaveSys for MockSave {
    fn far_alloc(&mut self, cb: u16) -> FarPtr {
        let r = if let Some(x) = self.ret_far_alloc.pop_front() {
            x
        } else {
            self.alloc_seq += 0x10;
            FarPtr(self.alloc_seq)
        };
        self.push(format!("far_alloc({cb:#x}) -> {}", fp(r)));
        r
    }
    fn far_free(&mut self, p: FarPtr) {
        self.push(format!("far_free({})", fp(p)));
    }
    fn halloc1(&mut self, cb: u32) -> FarPtr {
        let r = next(&mut self.ret_halloc1);
        self.push(format!("halloc1({cb:#x}) -> {}", fp(r)));
        r
    }
    fn hinit1(&mut self, h: FarPtr, esize: u16, n: u16, tag: u16, lit: FarPtr) {
        self.push(format!("hinit1({}, {esize:#x}, {n}, {tag:#x}, {})", fp(h), fp(lit)));
    }
    fn hfree1(&mut self, h: FarPtr, a: u16, b: u16, c: u16, d: u16, lit: FarPtr) {
        self.push(format!(
            "hfree1({}, {a}, {b}, {c:#x}, {d:#x}, {})",
            fp(h),
            fp(lit)
        ));
    }
    fn fetch34(&mut self, rec: FarPtr, slot: u16, idx: i32) -> i32 {
        let r = next(&mut self.ret_fetch34);
        self.push(format!("fetch34({}, {slot:#x}, {idx}) -> {r}", fp(rec)));
        r
    }
    fn entry_adopt34(&mut self, dst: FarPtr, src: FarPtr) {
        self.push(format!("entry_adopt34({}, {})", fp(dst), fp(src)));
    }
    fn entry_query34(&mut self, obj: FarPtr, key: FarPtr) -> FarPtr {
        let r = next(&mut self.ret_entry_query34);
        self.push(format!("entry_query34({}, {}) -> {}", fp(obj), fp(key), fp(r)));
        r
    }
    fn entry_release34(&mut self, obj: FarPtr, flag: u16) {
        self.push(format!("entry_release34({}, {flag})", fp(obj)));
    }
    fn text_list_init34(&mut self, buf: FarPtr, src: FarPtr) {
        self.push(format!("text_list_init34({}, {})", fp(buf), fp(src)));
    }
    fn list_release33(&mut self, lst: FarPtr, flag: u16) {
        self.push(format!("list_release33({}, {flag})", fp(lst)));
    }
    fn list_init33(&mut self, p: FarPtr, n: i32) {
        self.push(format!("list_init33({}, {n})", fp(p)));
    }
    fn entry_key19(&mut self, lst: FarPtr) -> FarPtr {
        let r = next(&mut self.ret_entry_key19);
        self.push(format!("entry_key19({}) -> {}", fp(lst), fp(r)));
        r
    }
    fn name_get25(&mut self, ent: FarPtr, buf: FarPtr) {
        self.push(format!("name_get25({}, {})", fp(ent), fp(buf)));
    }
    fn sub_copy25(&mut self, dst: FarPtr, src: u16, a: FarPtr, b: FarPtr) {
        self.push(format!("sub_copy25({}, {src}, {}, {})", fp(dst), fp(a), fp(b)));
    }
    fn list_fetch24(&mut self, lst: FarPtr, idx: i32) -> FarPtr {
        let r = next(&mut self.ret_list_fetch24);
        self.push(format!("list_fetch24({}, {idx}) -> {}", fp(lst), fp(r)));
        r
    }
    fn ord_put5(&mut self, lst: FarPtr, key: FarPtr) {
        self.push(format!("ord_put5({}, {})", fp(lst), fp(key)));
    }
    fn remove5(&mut self, lst: FarPtr, idx: i32) {
        self.push(format!("remove5({}, {idx})", fp(lst), ));
    }
    fn insert5(&mut self, lst: FarPtr, idx: i32, key: FarPtr) {
        self.push(format!("insert5({}, {idx}, {})", fp(lst), fp(key)));
    }
    fn err_build29(&mut self, cell: FarPtr) {
        self.push(format!("err_build29({})", fp(cell)));
    }
    fn err_assert29(&mut self, cell: FarPtr) {
        self.push(format!("err_assert29({})", fp(cell)));
    }
    fn sub_init29(&mut self, p: FarPtr) {
        self.push(format!("sub_init29({})", fp(p)));
    }
    fn sub_drop29(&mut self, p: FarPtr, flag: u16) {
        self.push(format!("sub_drop29({}, {flag})", fp(p)));
    }
    fn release51(&mut self, p: FarPtr, flag: u16) {
        self.push(format!("release51({}, {flag})", fp(p)));
    }
    fn cell_msg54(&mut self, out: FarPtr, lit: FarPtr, z: i32, n: u16, p: FarPtr) {
        self.push(format!(
            "cell_msg54({}, {}, {z}, {n}, {})",
            fp(out),
            fp(lit),
            fp(p)
        ));
    }
    fn msg_build55(&mut self, buf: FarPtr, str: FarPtr) {
        self.push(format!("msg_build55({}, {})", fp(buf), fp(str)));
    }
    fn push_free55(&mut self, p: FarPtr, flag: u16) -> u16 {
        let r = next(&mut self.ret_push_free55);
        self.push(format!("push_free55({}, {flag}) -> {r}", fp(p)));
        r
    }
    fn script_rel6(&mut self, kind: u16, v: u16, h: FarPtr) {
        self.push(format!("script_rel6({kind}, {v:#x}, {})", fp(h)));
    }
    fn script_h(&mut self) -> FarPtr {
        let r = next(&mut self.ret_script_h);
        self.push(format!("script_h() -> {}", fp(r)));
        r
    }
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16 {
        self.words.get(&(p.0, off)).copied().unwrap_or(0)
    }
    fn write_word_field(&mut self, p: FarPtr, off: u16, v: u16) {
        self.push(format!("write_word({}, {off:#x}, {v:#x})", fp(p)));
        self.words.insert((p.0, off), v);
    }
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> i32 {
        self.dwords.get(&(p.0, off)).copied().unwrap_or(0)
    }
    fn read_byte_field(&mut self, p: FarPtr, off: u16) -> u8 {
        self.bytes.get(&(p.0, off)).copied().unwrap_or(0)
    }
    fn write_byte_field(&mut self, p: FarPtr, off: u16, v: u8) {
        self.push(format!("write_byte({}, {off:#x}, {v})", fp(p)));
        self.bytes.insert((p.0, off), v);
    }
    fn flush_hit(&mut self, si: u16, di: u16, lit: FarPtr) {
        self.push(format!("flush_hit({si}, {di}, {})", fp(lit)));
    }
    fn flush_end(&mut self, lit: FarPtr) {
        self.push(format!("flush_end({})", fp(lit)));
    }
    fn rows_v04(&mut self, l: FarPtr) {
        self.push(format!("rows_v04({})", fp(l)));
    }
    fn rec_v00(&mut self, p: FarPtr, flag: u16) {
        self.push(format!("rec_v00({}, {flag})", fp(p)));
    }
}

// ------------------------------------------------------------- helpers

/// A CastList with five scripted cells; cell `di` carries `n_ents`
/// entries whose fetch results come from the mock's FIFO.
fn cast_with_cells(cells_n: [u32; 5], rows_count: u32) -> CastList {
    CastList {
        cells: SubCell {
            vt: FarPtr(0x1978),
            count: 5,
            handle: FarPtr(0x9000),
            cells: cells_n
                .iter()
                .map(|&n| FarList { vt: 0, pad: 0, count: n, data: FarPtr(0x7000 + n), cap: n, cells: vec![] })
                .collect(),
        },
        rows: FarList { vt: 0, pad: 0, count: rows_count, data: FarPtr(0x8000), cap: rows_count, cells: vec![] },
        flags23: 0x80,
        ..CastList::default()
    }
}

fn entry(payload: u32, key12: u16, ext: i32, slot: i32, gate: i32) -> SaveEntry {
    SaveEntry {
        gate10: gate,
        key12,
        payload: FarPtr(payload),
        ext1a: ext,
        slot1e: slot,
    }
}

// =============================================================== the gates

/// fn07 HJ044D 0x044d: the merge arm — both token arms match → the
/// adopt→query→key→cellGet→ordPut→refetch→release ladder, then the
/// outer-else arm (`k1 = n1`) and the guard exit. The five-slot scan
/// is the `di < 5` cell table's callers; this gate pins the five
/// fetch34 ARMS: the merge arm, the inner else (k2+1 != n2), the
/// outer else (k1+1 != n1), the -1 refetch arm, and the guard exit.
#[test]
fn fn07_merge_scan_all_five_arms_and_the_ladder_order() {
    let mut m = MockSave::new();
    let mut cast = cast_with_cells([1; 5], 3);
    // cast+8 (head04 bytes 4..8) = guard count = 4
    cast.head04.0[4..8].copy_from_slice(&4i32.to_le_bytes());
    let mut entries = BTreeMap::new();
    // fetch34 FIFO (EVERY body pass fetches n1/k2/n2 = 3 values; k1/n1
    // ride slot 0x3c, k2/n2 ride 0x3e; the guard 0x0493 rides CAST+8 vs
    // CURSOR — only merge arms advance it):
    // pre k1 = 0; body1 OUTER-else n1 = 2 (k1+1 = 1 != 2 → k1 = n1 = 2);
    // body2 INNER-else n1 = 3 HIT, k2 = 5, n2 = 8 (k2+1 = 6 != 8 →
    // k1 = fetch(0x3c, k2+1 = 6) = 1);
    // body3 MERGE n1 = 2 HIT, k2 = 5, n2 = 6 HIT → the ladder;
    // cursor = n2+1 = 7 (0x05a1), refetch k1 = fetch(0x3c, 7) = -1 →
    // cursor = cast+8 + 1 = 5 (0x05c9) → the guard (4 > 5) exits.
    for v in [0, 2, 0, 0, 3, 5, 8, 1, 2, 5, 6, -1] {
        m.ret_fetch34.push_back(v);
    }
    m.ret_entry_query34.push_back(FarPtr(0x3001));
    m.ret_entry_key19.push_back(FarPtr(0x3002));
    m.dwords.insert((0x3002, 0x14), 2); // ent->+0x14 = cell index 2
    let h = FarPtr(0x1000);
    st::cast_merge(&mut m, &mut cast, h, &mut entries, FarPtr(0x4242));
    // The merge arm ran once: adopt → query → key → ord_put(cell2) →
    // release ×2, in the C's order (0x0531..0x05f9).
    let seq = m.seq();
    let adopt = seq.iter().position(|s| s.starts_with("entry_adopt34")).unwrap();
    let query = seq.iter().position(|s| s.starts_with("entry_query34")).unwrap();
    let key = seq.iter().position(|s| s.starts_with("entry_key19")).unwrap();
    let put = seq.iter().position(|s| s.starts_with("ord_put5")).unwrap();
    let rel = seq.iter().position(|s| s.starts_with("entry_release34")).unwrap();
    let lrel = seq.iter().position(|s| s.starts_with("list_release33")).unwrap();
    assert!(adopt < query && query < key && key < put && put < rel && rel < lrel,
        "the C's merge ladder order 0x0531→0x05f9: {}", seq.join(" | "));
    // CastCellGet(+0x17, 2) → the idx-2 cell's data handle (0x7000 + its
    // scripted count 1 — the cast_with_cells law):
    assert!(m.hits("ord_put5")[0].contains("0x00007001"), "CastCellGet(+0x17, ent->+0x14=2): {}", m.hits("ord_put5")[0]);
    // all five arms' fetches: 1 (pre) + 3 (body1) + 3 + 1 (body2) + 3 + 1
    // (body3 merge refetch) = 12.
    assert_eq!(m.hits("fetch34").len(), 12, "all five arms' fetches: {:?}", m.hits("fetch34"));
    assert_eq!(m.hits("entry_adopt34").len(), 1, "one merge arm");
    // the arms pinned by their fetch34 ARG rides:
    assert!(m.hits("fetch34").iter().any(|s| s.contains("0x3c, 3)")),
        "the outer-else arm set k1 = n1 = 2 (body2 fetches k1+1 = 3): {:?}", m.hits("fetch34"));
    assert!(m.hits("fetch34").iter().any(|s| s.contains("0x3c, 6)")),
        "the inner-else arm fetched at k2+1 = 6: {:?}", m.hits("fetch34"));
    assert!(m.hits("fetch34").iter().any(|s| s.contains("0x3c, 7)")),
        "the merge arm refetched at cursor = n2+1 = 7: {:?}", m.hits("fetch34"));
}

/// fn07's inner-else arm (k2+1 != n2 → k1 = fetch(0x3c, k2+1)) and
/// outer-else arm (k1+1 != n1 → k1 = n1) — no merge ladder runs.
#[test]
fn fn07_else_arms_skip_the_merge_ladder() {
    // OUTER-else: pass1 k1 = 0, n1 = 5 (k1+1 = 1 != 5 → k1 = n1 = 5, no
    // ladder); pass2 MERGES (n1 = 6 HIT, k2 = 2, n2 = 3 HIT) → cursor =
    // n2+1 = 4 ≥ cast+8 = 2, the refetch (k1 = 3 ≠ -1) exits at the guard.
    let mut m = MockSave::new();
    let mut cast = cast_with_cells([0; 5], 0);
    cast.head04.0[4..8].copy_from_slice(&2i32.to_le_bytes());
    let mut entries = BTreeMap::new();
    for v in [0, 5, 0, 0, 6, 2, 3, 3] {
        m.ret_fetch34.push_back(v);
    }
    m.ret_entry_query34.push_back(FarPtr(0x3001));
    m.ret_entry_key19.push_back(FarPtr(0x3002));
    st::cast_merge(&mut m, &mut cast, FarPtr(0x1000), &mut entries, FarPtr(0));
    assert_eq!(m.hits("entry_adopt34").len(), 1, "the outer-else pass runs no merge: {:?}", m.names());
    assert_eq!(m.hits("fetch34").len(), 8);
    assert!(m.hits("fetch34").iter().any(|s| s.contains("0x3c, 6)")),
        "the outer-else arm set k1 = n1 = 5 (pass2's n1 fetch rides 5+1): {:?}", m.hits("fetch34"));
    // INNER-else: pass1 k1 = 0, n1 = 1 HIT, k2 = 9, n2 = 3 (k2+1 = 10 != 3
    // → k1 = fetch(0x3c, 10) = 4); pass2 MERGES (n1 = 5 HIT, k2 = 8,
    // n2 = 9 HIT) → cursor = 10 ≥ cast+8 = 9 exits.
    let mut m2 = MockSave::new();
    let mut cast2 = cast_with_cells([0; 5], 0);
    cast2.head04.0[4..8].copy_from_slice(&9i32.to_le_bytes());
    let mut e2 = BTreeMap::new();
    for v in [0, 1, 9, 3, 4, 5, 8, 9, 0] {
        m2.ret_fetch34.push_back(v);
    }
    m2.ret_entry_query34.push_back(FarPtr(0x3001));
    m2.ret_entry_key19.push_back(FarPtr(0x3002));
    st::cast_merge(&mut m2, &mut cast2, FarPtr(0x1000), &mut e2, FarPtr(0));
    assert_eq!(m2.hits("entry_adopt34").len(), 1, "the inner-else pass skips the merge too");
    assert_eq!(m2.hits("fetch34").len(), 9);
    assert!(m2.hits("fetch34").iter().any(|s| s.contains("0x3c, 10)")),
        "the inner-else arm fetched at k2+1 = 10: {:?}", m2.hits("fetch34"));
}

/// fns 8/9 HK064A: the dirty clear writes 0 at payload+0x14 for every
/// non-null entry; any-dirty reads the same byte and exits early on
/// the first hit (fn09's 0x0765 early tail).
#[test]
fn fn08_clear_and_fn09_any_dirty_walk_the_five_cells() {
    let mut m = MockSave::new();
    // cell 0 has 2 entries (10, 11), cell 1 has 1 (12), rest empty.
    let mut cast = cast_with_cells([2, 1, 0, 0, 0], 0);
    let mut entries = BTreeMap::new();
    entries.insert(10, entry(0xA000, 0, 4, 0x10, 1));
    entries.insert(11, entry(0, 0, 4, 0x20, 1)); // null payload → skipped
    entries.insert(12, entry(0xB000, 0, 4, 0x30, 1));
    // list_fetch24 FIFO per cell walk: cell0: 10, 11; cell1: 12.
    for v in [10u32, 11, 12] {
        m.ret_list_fetch24.push_back(FarPtr(v));
    }
    st::cast_clear_dirty(&mut m, &mut cast, &entries);
    assert_eq!(
        m.seq(),
        vec![
            "err_assert29(0x00002294)",
            "list_fetch24(0x00007002, 0) -> 0x0000000a",
            "write_byte(0x0000a000, 0x14, 0)",
            "list_fetch24(0x00007002, 1) -> 0x0000000b",
            "err_assert29(0x00002294)",
            "list_fetch24(0x00007001, 0) -> 0x0000000c",
            "write_byte(0x0000b000, 0x14, 0)",
            "err_assert29(0x00002294)",
            "err_assert29(0x00002294)",
            "err_assert29(0x00002294)",
        ],
        "fn08 0x06b9 writes 0 at payload+0x14 only for the non-null arms"
    );
    // fn09: set one dirty byte first.
    m.bytes.insert((0xB000, ENT_OFF_DIRTY), 1);
    m.calls.clear();
    for v in [10u32, 11, 12] {
        m.ret_list_fetch24.push_back(FarPtr(v));
    }
    let found = st::cast_any_dirty(&mut m, &mut cast, &entries);
    assert_eq!(found, 1, "fn09 0x0765 found=1 on the first dirty byte");
    // early exit: the walk never reached past cell 1's entry.
    assert_eq!(m.hits("list_fetch24").len(), 3);
    // all-clean arm: found = 0 and the full walk runs.
    m.bytes.clear();
    m.calls.clear();
    for v in [10u32, 11, 12] {
        m.ret_list_fetch24.push_back(FarPtr(v));
    }
    assert_eq!(st::cast_any_dirty(&mut m, &mut cast, &entries), 0);
    assert_eq!(m.hits("list_fetch24").len(), 3);
}

/// fn10 HL078E 0x078e: ScriptRel6(4, cast->+0x15, [0x4f48]).
#[test]
fn fn10_id_release_calls_script_rel6_with_word15_and_scripth() {
    let mut m = MockSave::new();
    let mut cast = cast_with_cells([0; 5], 0);
    cast.word15 = 0x2a;
    m.ret_script_h.push_back(FarPtr(0x4f48));
    st::cast_id_release(&mut m, &cast);
    assert_eq!(m.seq(), vec!["script_h() -> 0x00004f48", "script_rel6(4, 0x2a, 0x00004f48)"]);
    st::cast_stub11(); // fn11 — the Noop21 twin carries no body
}

/// fn12 HM07D1 0x07d1: the match re-fetches the same index (the
/// double-fetch collapse 0x083c); the miss builds the fallback message
/// (seg54:0x0e5b with seg32:0x1897, then seg55:0x18c9 with seg20:0x1ce5).
#[test]
fn fn12_cell_scan_hit_refetches_and_miss_builds_the_fallback() {
    let mut m = MockSave::new();
    let mut cast = cast_with_cells([3, 0, 0, 0, 0], 0);
    let mut entries = BTreeMap::new();
    entries.insert(20, entry(0xA000, 7, 4, 0, 1));
    entries.insert(21, entry(0xA001, 9, 4, 0, 1)); // key 9 matches n
    m.ret_list_fetch24.push_back(FarPtr(20));
    m.ret_list_fetch24.push_back(FarPtr(21));
    m.ret_list_fetch24.push_back(FarPtr(21)); // the double fetch
    let r = st::cell_scan(&mut m, &mut cast, &entries, 0, 9);
    assert_eq!(r, FarPtr(21), "0x0856 r = the re-fetched entry");
    assert_eq!(m.hits("list_fetch24").len(), 3, "0x083c the compare-collapse double fetch");
    assert!(m.hits("cell_msg54").is_empty(), "the hit arm skips the fallback");
    // the miss arm:
    let mut m2 = MockSave::new();
    let mut cast2 = cast_with_cells([1, 0, 0, 0, 0], 0);
    let e2 = BTreeMap::new();
    m2.ret_list_fetch24.push_back(FarPtr(20));
    let r2 = st::cell_scan(&mut m2, &mut cast2, &e2, 0, 9);
    assert_eq!(r2, FarPtr(0), "0x08a7 returns r = 0 on the miss");
    assert_eq!(
        m2.seq(),
        vec![
            "err_assert29(0x00002294)",
            "list_fetch24(0x00007001, 0) -> 0x00000014",
            &format!("cell_msg54({}, {}, 0, 5, {})", fp(FarPtr(0)), fp(FarPtr(CELL_LIT_1897)), fp(FarPtr(0))),
            &format!("msg_build55({}, {})", fp(FarPtr(0)), fp(FarPtr(STR_1CE5))),
        ],
        "the miss fallback 0x088c → 0x0894"
    );
}

/// fn13 HN08B6 0x08b6: the dirty scan + flush — the HIT arm pushes
/// (si, di, ds:0x2200) into the flush slot; the tail pushes ds:0x221d.
/// ORDER: hits in di-then-si order, tail LAST.
#[test]
fn fn13_flush_dirty_emits_hits_in_order_then_the_tail() {
    let mut m = MockSave::new();
    let mut cast = cast_with_cells([2, 1, 0, 0, 0], 0);
    let mut entries = BTreeMap::new();
    entries.insert(10, entry(0xA000, 0, 4, 0, 1));
    entries.insert(11, entry(0xA001, 0, 4, 0, 1));
    entries.insert(12, entry(0xA002, 0, 4, 0, 1));
    m.bytes.insert((0xA001, ENT_OFF_DIRTY), 1); // only entry 11 dirty
    m.bytes.insert((0xA002, ENT_OFF_DIRTY), 1); // entry 12 dirty
    for v in [10u32, 11, 12] {
        m.ret_list_fetch24.push_back(FarPtr(v));
    }
    st::cast_flush_dirty(&mut m, &mut cast, &entries);
    assert_eq!(
        m.seq(),
        vec![
            "err_assert29(0x00002294)",
            "list_fetch24(0x00007002, 0) -> 0x0000000a",
            "list_fetch24(0x00007002, 1) -> 0x0000000b",
            &format!("flush_hit({}, {}, {})", 1u16, 0u16, fp(FarPtr(DG_FLUSH_A))),
            "err_assert29(0x00002294)",
            "list_fetch24(0x00007001, 0) -> 0x0000000c",
            &format!("flush_hit({}, {}, {})", 0u16, 1u16, fp(FarPtr(DG_FLUSH_A))),
            "err_assert29(0x00002294)",
            "err_assert29(0x00002294)",
            "err_assert29(0x00002294)",
            &format!("flush_end({})", fp(FarPtr(DG_FLUSH_B))),
        ],
        "fn13 0x0940 hit arms in di/si order, 0x0967 tail LAST"
    );
}

/// fn15 HP0A4D 0x0a4d: cell query (fn16 near) → FarAlloc(0x22) →
/// SubCopy25 → gInstCount −= 3 → OrdPut5 UNCONDITIONAL (0x0afb).
#[test]
fn fn15_cell_dup_alloc_ladder_and_unconditional_ordput() {
    let mut m = MockSave::new();
    let mut cast = cast_with_cells([4, 0, 0, 0, 0], 0);
    let mut t = Tally(10);
    m.ret_far_alloc.push_back(FarPtr(0x6001));
    let p = st::cell_dup(&mut m, &mut t, &mut cast, FarPtr(0), FarPtr(0x5555), 0);
    assert_eq!(p, FarPtr(0x6001));
    assert_eq!(
        m.seq(),
        vec![
            "err_assert29(0x00002294)",
            "err_assert29(0x00002294)",
            "far_alloc(0x22) -> 0x00006001",
            "sub_copy25(0x00006001, 4, 0x00005555, 0x00007004)",
            "ord_put5(0x00007004, 0x00006001)",
        ],
        "fn15 0x0a6f → 0x0a95(fn16) → 0x0a9e → 0x0ab7 → 0x0acd → 0x0afb"
    );
    assert_eq!(t.0, 7, "0x0acd gInstCount -= 3");
    // The null-alloc arm: SubCopy + the −3 skip, OrdPut still runs.
    let mut m2 = MockSave::new();
    let mut cast2 = cast_with_cells([4, 0, 0, 0, 0], 0);
    let mut t2 = Tally(10);
    m2.ret_far_alloc.push_back(FarPtr(0)); // 0:0 out-of-memory
    let p2 = st::cell_dup(&mut m2, &mut t2, &mut cast2, FarPtr(0), FarPtr(0), 0);
    assert_eq!(p2, FarPtr(0));
    assert!(m2.hits("sub_copy25").is_empty() && t2.0 == 10, "the null arm skips SubCopy25 and the −3");
    assert_eq!(m2.hits("ord_put5").len(), 1, "0x0afb OrdPut5 runs even on the null arm");
}

/// fns 16/17 HQ0B16: CellCount returns cell->+4; CellMove reads
/// ent->+0x1a, runs fn20 (CastGrow), stores the result at ent->+0x1e.
#[test]
fn fn16_count_and_fn17_move_through_castgrow() {
    let mut m = MockSave::new();
    let mut cast = cast_with_cells([7, 0, 0, 0, 0], 0);
    assert_eq!(st::cell_count(&mut m, &mut cast, 0), 7, "0x0b47 returns es:[bx+4]");
    // fn17: entry 30 has ext1a = 5; the rows list is empty → CastGrow's
    // END arm: +0x23 += 5, returns 0x85.
    let mut t = Tally::default();
    let mut entries = BTreeMap::new();
    entries.insert(30, entry(0, 0, 5, 0x40, 1));
    st::cell_move(&mut m, &mut t, &mut cast, &mut entries, 30);
    assert_eq!(cast.flags23, 0x85, "0x12f4 the END arm's +0x23 += v");
    assert_eq!(entries[&30].slot1e, 0x85, "0x0b8c ent->+0x1e = the fn20 result");
}

/// fn18 HR0BE7 0x0be7: the adopt (ds:0x2254) then per-entry the
/// MenuEntry TRIO (init/query/release ×3 with ds:0x225c, the name, ds:0x225f).
#[test]
fn fn18_import_runs_the_menuentry_trio_per_entry() {
    let mut m = MockSave::new();
    let mut cast = cast_with_cells([1, 1, 0, 0, 0], 0);
    m.ret_list_fetch24.push_back(FarPtr(0x1111));
    m.ret_list_fetch24.push_back(FarPtr(0x2222));
    st::cast_import(&mut m, &mut cast, FarPtr(0x1000), FarPtr(0));
    assert_eq!(
        m.seq(),
        vec![
            &format!("entry_adopt34({}, {})", fp(FarPtr(0x1004)), fp(FarPtr(DG_IMPORT_A))),
            "err_assert29(0x00002294)",
            &format!("text_list_init34({}, {})", fp(FarPtr(0x12)), fp(FarPtr(DG_IMPORT_B))),
            "entry_query34(0x00000012, 0x00001004) -> 0x00000000",
            "entry_release34(0x00000012, 2)",
            "list_fetch24(0x00007001, 0) -> 0x00001111",
            "name_get25(0x00001111, 0x00000022)",
            "entry_query34(0x00000022, 0x00001004) -> 0x00000000",
            "entry_release34(0x00000022, 2)",
            &format!("text_list_init34({}, {})", fp(FarPtr(0x32)), fp(FarPtr(DG_IMPORT_C))),
            "entry_query34(0x00000032, 0x00001004) -> 0x00000000",
            "entry_release34(0x00000032, 2)",
            "err_assert29(0x00002294)",
            &format!("text_list_init34({}, {})", fp(FarPtr(0x12)), fp(FarPtr(DG_IMPORT_B))),
            "entry_query34(0x00000012, 0x00001004) -> 0x00000000",
            "entry_release34(0x00000012, 2)",
            "list_fetch24(0x00007001, 0) -> 0x00002222",
            "name_get25(0x00002222, 0x00000022)",
            "entry_query34(0x00000022, 0x00001004) -> 0x00000000",
            "entry_release34(0x00000022, 2)",
            &format!("text_list_init34({}, {})", fp(FarPtr(0x32)), fp(FarPtr(DG_IMPORT_C))),
            "entry_query34(0x00000032, 0x00001004) -> 0x00000000",
            "entry_release34(0x00000032, 2)",
            "err_assert29(0x00002294)",
            "err_assert29(0x00002294)",
            "err_assert29(0x00002294)",
        ],
        "fn18 0x0c06 adopt, then per entry the TRIO 0x0c49→0x0d01"
    );
}

/// fn19 HS0D7B 0x0d7b: the carve — +0x23 = v, rows_v04, FarAlloc(0xc)
/// ladder (sub_new: init+vt+fields+tally), OrdPut, then the four arms.
/// This gate drives the HEAD arm (b): e1e == r8, eend < rend.
#[test]
fn fn19_carve_alloc_ladder_and_the_head_arm() {
    let mut m = MockSave::new();
    let mut t = Tally(20);
    let mut cast = cast_with_cells([1, 0, 0, 0, 0], 1); // one existing row rec
    // the existing row rec: start 0x100, len 0x40 (rend = 0x13f).
    cast.row_recs.insert(0x5001, RowRec { word0: SUBREC_VT as u16, len: 0x40, start: 0x100 });
    // the entry: gate 1, slot1e = 0x100 (== r8 → head), ext 0x10 (eend 0x10f < rend).
    let mut entries = BTreeMap::new();
    entries.insert(40, entry(0xA000, 0, 0x10, 0x100, 1));
    // fetch ORDER: the j-loop cell fetch FIRST, then the k-loop rows rec,
    // then the sort-insert pass (rows.count 1 → the final order pass 0x113d
    // runs zero iterations).
    m.ret_list_fetch24.push_back(FarPtr(40)); // the j-loop cell fetch
    m.ret_list_fetch24.push_back(FarPtr(0x5001)); // the k-loop rec
    m.ret_list_fetch24.push_back(FarPtr(0x5001)); // the sort-insert slot[0]
    st::cast_carve(&mut m, &mut t, &mut cast, &mut entries, 0x200);
    // The ladder: +0x23 = 0x200 FIRST.
    assert_eq!(cast.flags23, 0x200, "0x0d99 cast->+0x23 = v");
    let seq = m.seq();
    let first = seq[0];
    assert_eq!(first, format!("rows_v04({})", fp(cast.rows.data)), "0x0daf the +0x27 +4 release runs first");
    assert!(seq[1].starts_with("far_alloc(0xc)"), "0x0dbd the carve alloc: {}", seq[1]);
    // sub_fill → sub_new: sub_init29 + tally +1, then the −2 at 0x0df8.
    assert!(seq.iter().any(|s| s.starts_with("sub_init29")), "0x0dd6 SubFill23 → fn23 body");
    assert!(seq.iter().any(|s| s.starts_with("ord_put5")), "0x0e12 the initial row OrdPut");
    // the HEAD arm: rec len 0x40−0x10 = 0x30, start 0x100+0x10 = 0x110; remove; keep = rec.
    let rec = cast.row_recs.get(&0x5001).copied().unwrap();
    assert_eq!((rec.len, rec.start), (0x30, 0x110), "0x0f70/0x0f8b the head trim+advance");
    assert_eq!(t.0, 20 + 1 - 2, "fn23 +1 then 0x0df8 −2");
    // the sort-insert: keep->+8 = 0x110 vs slot fetch (0x5001 start 0x110, not >) → tail OrdPut5.
    assert!(!m.hits("remove5").is_empty(), "0x0f90 Remove5 in the head arm");
}

/// fn19's MIDDLE arm (d): rec->+4 = e1e − r8, the p2 alloc ladder,
/// keep = p2, sort-insert by +8.
#[test]
fn fn19_carve_middle_arm_allocs_p2_and_sorts_by_start() {
    let mut m = MockSave::new();
    let mut t = Tally(0);
    let mut cast = cast_with_cells([1, 0, 0, 0, 0], 1);
    cast.row_recs.insert(0x5001, RowRec { word0: SUBREC_VT as u16, len: 0x40, start: 0x100 }); // rend 0x13f
    // entry: slot 0x110 (inside), ext 0x10 → eend 0x11f < rend 0x13f, e1e 0x110 > r8 0x100 → middle.
    let mut entries = BTreeMap::new();
    entries.insert(40, entry(0xA000, 0, 0x10, 0x110, 1));
    // fetches: j-loop ent 40; k-loop rec 0x5001; sort-insert slot 0x5001;
    // final pass: k=0: slot[0], slot[1] (count 2 now — but mock count stays 1; the pass loop bound is rows.count).
    for v in [40u32, 0x5001, 0x5001] {
        m.ret_list_fetch24.push_back(FarPtr(v));
    }
    st::cast_carve(&mut m, &mut t, &mut cast, &mut entries, 0x200);
    let rec = cast.row_recs.get(&0x5001).copied().unwrap();
    assert_eq!(rec.len, 0x110 - 0x100, "0x0fd5..0x0fe4 rec->+4 = e1e − r8 = 0x10");
    // p2 = the second far_alloc's return (the mock auto-seqs 0x5010 then 0x5020);
    // its RowRec: len = rend−eend = 0x20, start = eend+1 = 0x120.
    let allocs: Vec<&str> = m.hits("far_alloc");
    assert_eq!(allocs.len(), 2, "0x0dbd + 0x0fe5 two allocs: {allocs:?}");
    let p2h = 0x5020; // second auto-alloc (0x5000 + 0x10 first, +0x10 second)
    let p2rec = cast.row_recs.get(&p2h).copied().expect("p2 row rec inserted");
    assert_eq!((p2rec.len, p2rec.start), (0x20, 0x120), "0x0ffe SubFill23(eend+1, rend−eend, p2)");
    assert_eq!(t.0, 1 - 2 + 1 - 2, "two fn23 +1s and two −2s");
    // sort-insert: slot[0] (0x5001, start now still 0x100 — middle arm doesn't move rec) +8 = 0x100
    // vs keep->+8 = 0x120: 0x100 > 0x120? NO → k reaches count → tail OrdPut5.
    assert!(m.hits("ord_put5").len() >= 2, "the initial 0x0e12 + the sort tail 0x1101");
    assert!(m.hits("insert5").is_empty());
}

/// fn19's !found arm: ErrBuild29(ds:0x2263) and the j-advance.
#[test]
fn fn19_carve_no_overlap_builds_the_error() {
    let mut m = MockSave::new();
    let mut t = Tally(0);
    let mut cast = cast_with_cells([1, 0, 0, 0, 0], 1);
    cast.row_recs.insert(0x5001, RowRec { word0: 0, len: 0x10, start: 0x100 }); // rend 0x10f
    let mut entries = BTreeMap::new();
    entries.insert(40, entry(0, 0, 0x10, 0x300, 1)); // e1e 0x300 > rend, eend 0x30f > rend → skip
    for v in [40u32, 0x5001] {
        m.ret_list_fetch24.push_back(FarPtr(v));
    }
    st::cast_carve(&mut m, &mut t, &mut cast, &mut entries, 0x400);
    assert_eq!(m.hits("err_build29"), vec![format!("err_build29({})", fp(FarPtr(DG_CARVE_ERR)))],
        "0x1058 ErrBuild29(ds:0x2263) on the no-block arm");
    assert!(m.hits("remove5").is_empty());
}

/// fn20 HT126D 0x126d: the three arms — END (grow +0x23), EXACT
/// (remove + refund + vcall), SPLIT (remove + adjust + re-sort insert).
#[test]
fn fn20_grow_end_exact_and_split_arms() {
    // END arm: empty rows → +0x23 += v, return it.
    let mut m = MockSave::new();
    let mut t = Tally(0);
    let mut cast = cast_with_cells([0; 5], 0);
    cast.flags23 = 0x80;
    let r = st::cast_grow(&mut m, &mut t, &mut cast, 0x10);
    assert_eq!((r, cast.flags23), (0x90, 0x90), "0x12e8..0x1300 the END arm");
    assert!(m.hits("list_fetch24").is_empty());

    // EXACT arm: one row len == v.
    let mut m2 = MockSave::new();
    let mut t2 = Tally(5);
    let mut cast2 = cast_with_cells([0; 5], 1);
    cast2.row_recs.insert(0x5001, RowRec { word0: 0, len: 0x20, start: 0x100 });
    m2.ret_list_fetch24.push_back(FarPtr(0x5001)); // the scan fetch
    m2.ret_push_free55.push_back(3); // the count refund
    let r2 = st::cast_grow(&mut m2, &mut t2, &mut cast2, 0x20);
    assert_eq!(r2, 0x100, "0x132f r8 = slot->+8");
    assert_eq!(
        m2.seq(),
        vec![
            "list_fetch24(0x00008000, 0) -> 0x00005001",
            "remove5(0x00008000, 0)",
            "push_free55(0x00005001, 0) -> 3",
            "rec_v00(0x00005001, 3)",
        ],
        "fn20 EXACT 0x1319 → 0x134a → 0x1369"
    );
    assert_eq!(t2.0, 5 + 3, "0x135a gInstCount += (WORD)PushFree55");

    // SPLIT arm: slot len 0x40 > v 0x10 → remove, start += 0x10, len −= 0x10,
    // re-sort finds slot[0] (len 0x30) > new len 0x30? no → tail OrdPut5.
    let mut m3 = MockSave::new();
    let mut t3 = Tally(0);
    let mut cast3 = cast_with_cells([0; 5], 1);
    cast3.row_recs.insert(0x5001, RowRec { word0: 0, len: 0x40, start: 0x100 });
    m3.ret_list_fetch24.push_back(FarPtr(0x5001)); // scan
    m3.ret_list_fetch24.push_back(FarPtr(0x5001)); // re-sort k2 fetch
    let r3 = st::cast_grow(&mut m3, &mut t3, &mut cast3, 0x10);
    assert_eq!(r3, 0x100);
    let rec = cast3.row_recs.get(&0x5001).unwrap();
    assert_eq!((rec.len, rec.start), (0x30, 0x110), "0x13c1/0x13cd the split adjust");
    assert_eq!(m3.names(), vec!["list_fetch24", "remove5", "list_fetch24", "ord_put5"],
        "0x139f → re-sort 0x13d9 → tail 0x1462");
}

/// fn20's split re-sort INSERT arm: an earlier slot with a bigger len
/// catches the insert at k2.
#[test]
fn fn20_split_resort_inserts_at_the_sorted_position() {
    let mut m = MockSave::new();
    let mut t = Tally(0);
    let mut cast = cast_with_cells([0; 5], 2);
    cast.row_recs.insert(0x5001, RowRec { word0: 0, len: 0x50, start: 0x10 });
    cast.row_recs.insert(0x5002, RowRec { word0: 0, len: 0x40, start: 0x100 }); // the scanned slot, len 0x40
    // scan k=0: slot 0x5001 len 0x50 >= v 0x10 → break immediately at k=0 with slot 0x5001? 
    // Careful: the scan breaks at the FIRST slot with len >= v → slot 0x5001 (0x50 >= 0x10), len 0x50 != 0x10, 0x50 > 0x10 → SPLIT on 0x5001.
    m.ret_list_fetch24.push_back(FarPtr(0x5001)); // scan k=0
    // split: remove k=0; start 0x10+0x10=0x20, len 0x50−0x10=0x40.
    // re-sort k2=0: slot 0x5002 len 0x40 > new len 0x40? NO (jle) → k2=1 >= count-1=1 → tail put.
    // To get an INSERT, give 0x5002 len 0x60:
    cast.row_recs.insert(0x5002, RowRec { word0: 0, len: 0x60, start: 0x100 });
    m.ret_list_fetch24.push_back(FarPtr(0x5002)); // re-sort k2=0
    let r = st::cast_grow(&mut m, &mut t, &mut cast, 0x10);
    assert_eq!(r, 0x10);
    assert_eq!(m.names(), vec!["list_fetch24", "remove5", "list_fetch24", "insert5"],
        "0x1424 the insert arm when slot[k2].+4 > slot.+4");
    assert!(m.hits("insert5")[0].contains("0x00005001"), "inserts the split slot itself");
}

/// fn21 HU14BB 0x14bb: the exact-block merge (rec adjust) vs the
/// !found arm (alloc ladder + unconditional OrdPut + the null
/// re-insert law + the ent->+0x1e = −1 tail).
#[test]
fn fn21_find_exact_block_adjusts_the_record() {
    let mut m = MockSave::new();
    let mut t = Tally(0);
    let mut cast = cast_with_cells([0; 5], 1);
    cast.row_recs.insert(0x5001, RowRec { word0: 0, len: 0x20, start: 0x108 }); // rend 0x127, r8 0x108
    let mut entries = BTreeMap::new();
    // ent: slot1e 0x127 (== rend), ext 0x20 → eend 0x146... we need r8 == eend:
    // eend = slot+ext−1 = 0x146; r8 = 0x108 ≠ eend. Set ext so eend == r8: ext = r8−slot+1 = 0x108−0x127+1 → negative; instead pick slot = 0x100, ext 9 → eend 0x108 == r8 0x108, rend must == e1e 0x100 → len = 1? rend = r8+len−1 = 0x108 → len 1. Set rec len 1.
    cast.row_recs.insert(0x5001, RowRec { word0: 0, len: 1, start: 0x108 }); // rend 0x108
    entries.insert(50, entry(0, 0, 9, 0x108, 1)); // e1e 0x108 == rend 0x108; eend = 0x108+9−1 = 0x110 ≠ r8
    // Hmm — need rend == e1e AND r8 == eend. e1e = 0x108 → rend must be 0x108 ✓ (len 1, start 0x108).
    // eend = e1e+ext−1 = 0x108+9−1 = 0x110; r8 = 0x108 → 0x110 ≠ 0x108. Pick ext = 1: eend = 0x108 == r8 ✓.
    entries.insert(50, entry(0, 0, 1, 0x108, 1));
    m.ret_list_fetch24.push_back(FarPtr(0x5001)); // the k-scan
    st::cast_find(&mut m, &mut t, &mut cast, &mut entries, 50);
    let rec = cast.row_recs.get(&0x5001).unwrap();
    assert_eq!((rec.start, rec.len), (0x107, 2), "0x156e/0x157e rec->+8 −= ext, rec->+4 += ext");
    assert_eq!(entries[&50].slot1e, -1, "0x171c the tail always marks −1");
    assert!(m.hits("far_alloc").is_empty(), "the found arm skips the alloc");
}

#[test]
fn fn21_find_miss_alloc_ladder_and_null_reinsert() {
    let mut m = MockSave::new();
    let mut t = Tally(4);
    let mut cast = cast_with_cells([0; 5], 1);
    cast.row_recs.insert(0x5001, RowRec { word0: 0, len: 5, start: 0x10 });
    let mut entries = BTreeMap::new();
    entries.insert(50, entry(0, 0, 3, 0x100, 1)); // no block matches
    // k-scan fetch, then the order pass: count 2 after the unconditional put? mock count stays 1 → no pass iterations needed beyond bound; the pass loop runs while k < count−1 = 0 → none. Script the scan + nothing else.
    m.ret_list_fetch24.push_back(FarPtr(0x5001));
    st::cast_find(&mut m, &mut t, &mut cast, &mut entries, 50);
    assert!(m.seq().iter().any(|s| s.starts_with("far_alloc(0xc)")), "0x15ae the miss alloc");
    assert!(m.seq().iter().any(|s| s.starts_with("sub_init29")), "0x15c7 SubFill23 → fn23");
    // the OrdPut5 is UNCONDITIONAL (0x1607) even on the null-alloc arm — drive that too:
    assert_eq!(t.0, 4 + 1 - 2, "fn23 +1, 0x15e5 −2");
    assert_eq!(entries[&50].slot1e, -1);
    // null-alloc arm: ret_far_alloc emptied → auto-alloc; to force null, script 0:
    let mut m2 = MockSave::new();
    let mut t2 = Tally(0);
    let mut cast2 = cast_with_cells([0; 5], 1);
    cast2.row_recs.insert(0x5001, RowRec { word0: 0, len: 5, start: 0x10 });
    let mut e2 = BTreeMap::new();
    e2.insert(50, entry(0, 0, 3, 0x100, 1));
    m2.ret_list_fetch24.push_back(FarPtr(0x5001));
    m2.ret_far_alloc.push_back(FarPtr(0)); // 0:0
    st::cast_find(&mut m2, &mut t2, &mut cast2, &mut e2, 50);
    assert!(m2.hits("sub_init29").is_empty() && t2.0 == 0, "the null arm skips SubFill and the −2");
    assert_eq!(m2.hits("ord_put5").len(), 1, "0x1607 OrdPut5 runs UNCONDITIONALLY (arg = 0:0)");
    assert!(m2.hits("ord_put5")[0].ends_with("0x00000000)"), "the null p is pushed verbatim: {}", m2.hits("ord_put5")[0]);
}

/// fn22 HV1736 0x1736: the SET mirror of fn08 — writes 1 at payload+0x14.
#[test]
fn fn22_set_dirty_writes_one() {
    let mut m = MockSave::new();
    let mut cast = cast_with_cells([1, 0, 0, 0, 0], 0);
    let mut entries = BTreeMap::new();
    entries.insert(10, entry(0xA000, 0, 4, 0, 1));
    m.ret_list_fetch24.push_back(FarPtr(10));
    st::cast_set_dirty(&mut m, &mut cast, &entries);
    assert_eq!(m.seq(), vec![
        "err_assert29(0x00002294)",
        "list_fetch24(0x00007001, 0) -> 0x0000000a",
        "write_byte(0x0000a000, 0x14, 1)",
        "err_assert29(0x00002294)",
        "err_assert29(0x00002294)",
        "err_assert29(0x00002294)",
        "err_assert29(0x00002294)",
    ], "0x17a5 sets the bit (fn08 wrote 0)");
    assert_eq!(m.bytes[&(0xA000, ENT_OFF_DIRTY)], 1);
}

/// fns 23-25 HW183E: SubNew's ladder (alloc → init → vt → +4/+8 → +1),
/// SubFree's (dec → null-skip → vt reset → drop → flag&1 free), KeyCopy's
/// +1 word move.
#[test]
fn fn23_fn24_fn25_sub_record_ctor_dtor_and_keycopy() {
    let mut m = MockSave::new();
    let mut t = Tally(0);
    m.ret_far_alloc.push_back(FarPtr(0x6001));
    let (p, rec) = st::sub_new(&mut m, &mut t, FarPtr(0), 0x40, 0x100);
    assert_eq!(p, FarPtr(0x6001));
    assert_eq!((rec.word0, rec.len, rec.start), (SUBREC_VT as u16, 0x40, 0x100),
        "0x1808 vt, 0x1816 +4 = a, 0x1822 +8 = b");
    assert_eq!(t.0, 1, "0x182e the +1");
    assert_eq!(m.seq(), vec![
        "far_alloc(0xc) -> 0x00006001",
        "sub_init29(0x00006001)",
    ]);
    // the null-alloc arm returns 0:0 with NO init:
    let mut m1b = MockSave::new();
    let mut t1b = Tally(0);
    m1b.ret_far_alloc.push_back(FarPtr(0));
    let (p1b, _) = st::sub_new(&mut m1b, &mut t1b, FarPtr(0), 0, 0);
    assert_eq!(p1b, FarPtr(0));
    assert!(m1b.hits("sub_init29").is_empty() && t1b.0 == 0, "0x17ed the je arm skips everything");

    // fn24: dec, vt reset, drop, flag&1 free.
    let _ = st::sub_free(&mut m, &mut t, FarPtr(0x6001), 1);
    assert_eq!(t.0, 0, "0x1853 the dec");
    assert_eq!(m.seq().last().unwrap(), &"far_free(0x00006001)", "0x1884 flag&1 → FarFree");
    assert!(m.hits("sub_drop29").len() == 1);
    // null arm: dec only.
    let mut m2 = MockSave::new();
    let mut t2 = Tally(3);
    st::sub_free(&mut m2, &mut t2, FarPtr(0), 0);
    assert_eq!(t2.0, 2);
    assert!(m2.calls.is_empty(), "0x1859 the null skip leaves no calls");

    // fn25: dst->+1 = src->+1.
    m2.words.insert((0x7002, 1), 0xBEEF);
    let d = st::key_copy(&mut m2, FarPtr(0x7001), FarPtr(0x7002));
    assert_eq!(d, FarPtr(0x7001));
    assert_eq!(m2.words[&(0x7001, 1)], 0xBEEF, "0x18a8 [bp+6]->+1 = ax");
    assert_eq!(m2.hits("write_word"), vec!["write_word(0x00007001, 0x1, 0xbeef)"]);
}

/// fns 26-27 HX19AC: the stub is empty; SubCellFree's ladder (dec →
/// vt reset → hfree1(6,0x10,0,0x1d, seg9:0x235) → release51 → flag&1 free).
#[test]
fn fn27_sub_cell_free_ladder() {
    st::sub_stub26(); // fn26 — no body
    let mut m = MockSave::new();
    let mut t = Tally(9);
    let mut sc = SubCell { vt: FarPtr(0), count: 5, handle: FarPtr(0x9001), cells: vec![] };
    st::sub_cell_free32(&mut m, &mut t, &mut sc, FarPtr(0x6001), 1);
    assert_eq!(t.0, 8, "0x1a2a the dec");
    assert_eq!(sc.vt, FarPtr(0x1978), "0x1a37 the vt reset");
    assert_eq!(
        m.seq(),
        vec![
            "hfree1(0x00009001, 6, 16, 0x0, 0x1d, 0x00000235)",
            "release51(0x00006001, 0)",
            "far_free(0x00006001)",
        ],
        "0x1a56 → 0x1a78 → 0x1a8e"
    );
    // the null-arm: dec only, no far_free even with flag 1.
    let mut m2 = MockSave::new();
    let mut t2 = Tally(9);
    let mut sc2 = SubCell::default();
    st::sub_cell_free32(&mut m2, &mut t2, &mut sc2, FarPtr(0), 1);
    assert_eq!(t2.0, 8);
    assert!(m2.calls.is_empty(), "0x1a30 the null goto done");
}

/// fn28 HY1AAB 0x1aab: the cell fetch — the assert fires on the
/// IN-RANGE polarity (byte-verbatim `ja`), the fetch is idx<<4.
#[test]
fn fn28_cell_fetch_assert_polarity_and_stride() {
    let mut m = MockSave::new();
    let mut sc = SubCell { vt: FarPtr(0x1978), count: 5, handle: FarPtr(0x9000), cells: (0..5).map(|i| FarList { data: FarPtr(0x7000 + i as u32), count: 1, ..Default::default() }).collect() };
    // idx 2 < count 5 → the `ja` fires ErrAssert29(ds:0x2294):
    let r = st::cell_fetch(&mut m, &mut sc, 2);
    assert_eq!(m.hits("err_assert29"), vec![format!("err_assert29({})", fp(FarPtr(0x2294)))]);
    assert_eq!(r.map(|c| c.data), Some(FarPtr(0x7002)), "the idx<<4 cell (stride 16)");
    // idx 7 >= count → no assert, the fetch still lands (get_mut → None).
    m.calls.clear();
    assert!(st::cell_fetch(&mut m, &mut sc, 7).is_none());
    assert!(m.calls.is_empty(), "the out-of-range idx skips the assert (ja not taken)");
}

/// fn29 HZ1AED 0x1aed: the sub-cell ctor — alloc → list_init33 → vt →
/// halloc1(n*16+4) → hinit1 → +8 = h → assert on null h → +1.
#[test]
fn fn29_sub_cell_new_ctor_ladder() {
    let mut m = MockSave::new();
    let mut t = Tally(0);
    m.ret_far_alloc.push_back(FarPtr(0x6001));
    m.ret_halloc1.push_back(FarPtr(0x9001));
    let (p, sc) = st::sub_cell_new32(&mut m, &mut t, FarPtr(0), 5);
    assert_eq!(p, FarPtr(0x6001));
    assert_eq!(sc.vt, FarPtr(0x1978));
    assert_eq!(sc.handle, FarPtr(0x9001));
    assert_eq!(sc.count, 5);
    assert_eq!(sc.cells.len(), 5, "the n*16+4 block's five 16-byte cells");
    assert_eq!(t.0, 1, "0x1bba the +1");
    assert_eq!(
        m.seq(),
        vec![
            "far_alloc(0xc) -> 0x00006001",
            "list_init33(0x00006001, 5)",
            "halloc1(0x54) -> 0x00009001",
            "hinit1(0x00009001, 0x10, 5, 0x215, 0x00000348)",
        ],
        "0x1b11 → 0x1b27 → 0x1b50 → 0x1b6b (cb = 5*16+4 = 0x54)"
    );
    // the null-h arm: the ds:0x2285 assert fires, +1 still priced.
    let mut m2 = MockSave::new();
    let mut t2 = Tally(0);
    m2.ret_far_alloc.push_back(FarPtr(0x6002));
    m2.ret_halloc1.push_back(FarPtr(0)); // HAlloc fails
    let (p2, sc2) = st::sub_cell_new32(&mut m2, &mut t2, FarPtr(0), 5);
    assert_eq!(p2, FarPtr(0x6002));
    assert_eq!(sc2.handle, FarPtr(0));
    assert_eq!(m2.hits("err_assert29"), vec![format!("err_assert29({})", fp(FarPtr(0x2285)))]);
    assert_eq!(t2.0, 1, "0x1bba prices the +1 on ALL paths");
    assert!(m2.hits("hinit1").is_empty(), "the null h skips HInit1 (0x1b6b guard)");
    // the null-FarAlloc arm: returns 0:0, no init.
    let mut m3 = MockSave::new();
    let mut t3 = Tally(0);
    m3.ret_far_alloc.push_back(FarPtr(0));
    let (p3, _) = st::sub_cell_new32(&mut m3, &mut t3, FarPtr(0), 5);
    assert_eq!(p3, FarPtr(0));
    assert!(m3.calls.len() == 1 && t3.0 == 0, "0x1b18 the je arm: only the alloc call");
}
