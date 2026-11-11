//! Wave-2 src2 model gates (ticket SRC2-GATES-2): the recording `RosterSys`
//! mock over `hwh_logic::roster` — the cast-MEMBER family (band MAIN16
//! 0x10c8: `EC1354` fns 13-16, `ED1814` fn17, `EG1CA2` fn25, `EB0B10` fn09)
//! and the cast-LIST roster (band 0x10f8: `HH025C` fns 03/04 + the fn27/28/29
//! cell trio, `HI03CC` fns 05/06, `HO0978` fn14).
//!
//! Every gate asserts the C's observable — the field value, the CALL ORDER,
//! the counter arithmetic — and cites the src2 module + the in-span offset
//! the ported body carries. The mock is emitted mechanically from the trait
//! signatures (generator: /tmp/gen_roster_mock.py); its FIFOs are the
//! resource file each gate replays, so the expectations are machine-checked
//! against the ported C, not asserted from prose.
//!
//! The Tally law (the round-52 caveat): the C's DGROUP 0x10 cell is a packed
//! LONG — the low word is the instance count, the +0x02 word carries the
//! refunds. `roster` threads that cell as `&mut Tally` (the textlist
//! convention, and `TextListInit` prices +1 on it per construction) while
//! the externs write the same cell through `RosterSys::add_tally`, so gates
//! assert BOTH views: the packed counter and the extern ladder.
#![allow(dead_code, clippy::type_complexity, clippy::too_many_arguments)]

use hwh_logic::actor::{Far, FarList, FarPtr};
use hwh_logic::roster::*;
use hwh_logic::textlist::{TextList, Tally};
use std::collections::VecDeque;

/// A NUL-terminated render of a byte buffer/slice (the C's far strings).
pub fn fmt_txt(b: &[u8]) -> String {
    let end = b.iter().position(|&c| c == 0).unwrap_or(b.len());
    String::from_utf8_lossy(&b[..end]).to_string()
}

/// Pop the next scripted value, else the type default.
pub fn next<T: Default>(q: &mut VecDeque<T>) -> T {
    q.pop_front().unwrap_or_default()
}

/// The recorded shape of a far pointer — the C's seg:off pair.
pub fn fmt_fp(p: u32) -> String {
    format!("{p:#010x}")
}

/// The recorded shape of the packed-LONG counter: the C's refunds are signed
/// (`-0x15` at 0x01628), its sizes unsigned (`0x64`).
pub fn fmt_tally(v: i32) -> String {
    if v < 0 {
        format!("-{:#x}", -v)
    } else {
        format!("{v:#x}")
    }
}

/// The recorded shape of the seg31 sub-cell reference — the C's {vt, sel}
/// pair WORD (the C passed it by pointer, so "which sub-cell" is the
/// identity that rides the log; the payload laws get asserted on the port's
/// own fields).
pub fn fmt_sc(s: &SubCell) -> String {
    format!("SubCell {{ vt: {:#x}…}}", s.vt.0)
}

/// The recorded shape of a struct reference — the C passes these by
/// pointer, so the record keeps the object's leading tag field and drops the
/// payload: `SubCell { vt: 0x1978…}`.
pub fn fmt_dbg<T: core::fmt::Debug>(x: T) -> String {
    let s = format!("{x:?}");
    match s.find(',').or_else(|| s.find('}')) {
        Some(i) => s[..i].to_string() + "…}",
        None => s,
    }
}

/// The recorded shape of a WORD block — the 17-word `Rec34` date record
/// (`EB0B10` 0x0c6a..0x0cca) rides the log as its word vector.
pub fn fmt_words(w: &[u16]) -> String {
    let joined = w
        .iter()
        .map(|v| format!("{v:#x}"))
        .collect::<Vec<_>>()
        .join(",");
    format!("<{joined}>")
}

/// The recorded shape of a list header — its dword cells plus the count
/// (the C's +0x04 cell count, which the append laws write).
pub fn fmt_lst(l: &FarList) -> String {
    let joined = l
        .cells
        .iter()
        .map(|c| format!("{c:#x}"))
        .collect::<Vec<_>>()
        .join(",");
    let count = l.count;
    format!("[{joined}]n={count:#x}")
}

/// The recorded shape of a BYTE block — the `EB0B10` 0x1e-byte record buffer
/// and the import scan's 14-byte rec, hex with the C's zero tail trimmed.
pub fn fmt_hex(b: &[u8]) -> String {
    let last = b.iter().rposition(|&x| x != 0).map_or(0, |i| i + 1);
    let mut s = String::new();
    for x in &b[..last] {
        s.push_str(&format!("{x:02x}"));
    }
    s
}

/// The recording mock of `RosterSys` (generator: /tmp/gen_roster_mock.py —
/// mechanical from the trait signatures, the SRC2-GATES recorder idiom of
/// `src2_models.rs`). Every method pushes one canonical `name(args)` record,
/// fills its staged far buffer (the `out_*` knobs = the C's environment) and
/// hands out its own scripted FIFO value, falling back to the type default
/// (0 / `FarPtr(0)`), so a gate's FIFO IS the resource file it replays.
/// The DGROUP 0x10 counter and the `gCache` cell live on the mock, ONE copy
/// each — the C's single-cell law.
#[derive(Default)]
pub struct MockRoster {
    /// The ordered call log — one `name(args)` entry per extern.
    pub calls: Vec<String>,
    /// The DGROUP 0x10 cell (`gInstCount` in the 0x10c8 band's renders,
    /// `gTally` in `EB0B10`'s — ONE cell, the packed LONG: the low word is
    /// the instance count, the +0x02 word the refund).
    pub g_tally: i32,
    /// The DGROUP `gCache` cell (`EB0B10`'s handle).
    pub g_cache: FarPtr,

    pub ret_far_alloc: VecDeque<FarPtr>,
    pub ret_halloc1: VecDeque<FarPtr>,
    pub ret_rec_fmt: VecDeque<(Vec<u8>, i16)>,
    /// `scan_fields`'s staged buffer (the C's far out-arg).
    pub out_scan_fields: [u8; 14],
    pub ret_scan_fields: VecDeque<u16>,
    pub ret_fmt_bytes: VecDeque<Vec<u8>>,
    pub ret_cast_count: VecDeque<i16>,
    pub ret_dyn_list_fetch: VecDeque<(FarPtr, Vec<u8>)>,
    pub ret_scene_rec_handle: VecDeque<FarPtr>,
    pub ret_rec_seek: VecDeque<(i32, i32)>,
    /// `rec_read`'s staged buffer (the C's far out-arg).
    pub out_rec_read: [u8; REC_CB],
    pub ret_rec_find: VecDeque<FarPtr>,
    pub ret_rec_type: VecDeque<u32>,
    pub ret_rec_size10: VecDeque<u16>,
    /// `rec_ctor`'s staged buffer (the C's far out-arg).
    pub out_rec_ctor: Vec<u8>,
    /// `rec_assign14`'s staged buffer (the C's far out-arg).
    pub out_rec_assign14: Vec<u8>,
    pub ret_rec_is_empty: VecDeque<u16>,
    pub ret_thing_ref_add: VecDeque<i16>,
    /// `thing_str_copy`'s staged buffer (the C's far out-arg).
    pub out_thing_str_copy: Vec<u8>,
    pub ret_thing_ref_new: VecDeque<FarPtr>,
    pub ret_scene_new: VecDeque<FarPtr>,
    pub ret_obj_drop: VecDeque<u16>,
    pub ret_list_fetch24b: VecDeque<FarPtr>,
    pub ret_script_get6: VecDeque<u16>,
    pub ret_script_h: VecDeque<FarPtr>,}

impl MockRoster {
    /// The ordered extern NAMES (args stripped) — the sequence laws.
    pub fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }

    /// The recorded call sequence, as the gates' expected vector.
    pub fn seq(&self) -> Vec<&str> {
        self.calls.iter().map(String::as_str).collect()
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

    /// The calls from `name` onwards (the tail-arms: the scope-end dtors).
    pub fn tail_from(&self, name: &str) -> Vec<&str> {
        let i = self.names().iter().position(|n| *n == name).unwrap();
        self.calls[i..].iter().map(String::as_str).collect()
    }

    /// Append one canonical record.
    fn push(&mut self, s: &str) {
        self.calls.push(s.to_string());
    }
}

#[allow(clippy::too_many_arguments, clippy::type_complexity)]
impl RosterSys for MockRoster {
fn far_alloc(&mut self, cb: u16) -> FarPtr {
    self.push(&format!("far_alloc({cb:#x})"));
    next(&mut self.ret_far_alloc)
}

fn far_free(&mut self, p: FarPtr) {
    self.push(&format!("far_free({})", fmt_fp(p.0)));
}

fn halloc1(&mut self, cb: u32) -> FarPtr {
    self.push(&format!("halloc1({cb:#x})"));
    next(&mut self.ret_halloc1)
}

fn hinit1(&mut self, h: FarPtr, esize: u16, n: u16, tag: u16, lit: FarPtr) {
    self.push(&format!("hinit1({}, {esize:#x}, {n:#x}, {tag:#x}, {:#x})", fmt_fp(h.0), lit.0));
}

fn hfree1(&mut self, h: FarPtr, a: u16, b: u16, c: u16, d: u16, lit: FarPtr) {
    self.push(&format!("hfree1({}, {a:#x}, {b:#x}, {c:#x}, {d:#x}, {:#x})", fmt_fp(h.0), lit.0));
}

fn rec_fmt(&mut self, fmt: u16, tag: u16, first: &[u8], second: &[u8]) -> (Vec<u8>, i16) {
    self.push(&format!("rec_fmt({fmt:#x}, {tag:#x}, {}, {})", fmt_txt(first), fmt_txt(second)));
    next(&mut self.ret_rec_fmt)
}

fn scan_fields(&mut self, key: i32, fmt: u16, out: &mut [u8; 14], r1: &mut Rec31, r2: &mut Rec31) -> u16 {
    self.push(&format!("scan_fields({key:#x}, {fmt:#x}, {}, {}, {})", fmt_hex(out), fmt_hex(&r1.0), fmt_hex(&r2.0)));
    let n = self.out_scan_fields.len().min(out.len());
        out[..n].copy_from_slice(&self.out_scan_fields[..n]);
    next(&mut self.ret_scan_fields)
}

fn err_pair(&mut self, lit: u16) {
    self.push(&format!("err_pair({lit:#x})"));
}

fn fmt_bytes(&mut self, cell: u32) -> Vec<u8> {
    self.push(&format!("fmt_bytes({cell:#x})"));
    next(&mut self.ret_fmt_bytes)
}

fn cast_init(&mut self, this: FarPtr, tag: u16, n: i16) {
    self.push(&format!("cast_init({}, {tag:#x}, {n:#x})", fmt_fp(this.0)));
}

fn cast_drop(&mut self, this: FarPtr, flag: u16) {
    self.push(&format!("cast_drop({}, {flag:#x})", fmt_fp(this.0)));
}

fn cast_bind(&mut self, res: FarPtr, src: FarPtr) {
    self.push(&format!("cast_bind({}, {})", fmt_fp(res.0), fmt_fp(src.0)));
}

fn cast_count(&mut self) -> i16 {
    self.push("cast_count()");
    next(&mut self.ret_cast_count)
}

fn entry_release(&mut self, l: &mut TextList, flag: u16) {
    self.push(&format!("entry_release({}, {flag:#x})", fmt_txt(&l.buf)));
}

fn dyn_list_fetch(&mut self, l: &TextList) -> (FarPtr, Vec<u8>) {
    self.push(&format!("dyn_list_fetch({})", fmt_txt(&l.buf)));
    next(&mut self.ret_dyn_list_fetch)
}

fn scene_rec_handle(&mut self) -> FarPtr {
    self.push("scene_rec_handle()");
    next(&mut self.ret_scene_rec_handle)
}

fn rec_seek(&mut self, handle: FarPtr) -> (i32, i32) {
    self.push(&format!("rec_seek({})", fmt_fp(handle.0)));
    next(&mut self.ret_rec_seek)
}

fn rec_read(&mut self, handle: FarPtr, pos: i32, hi: i32, rec: &mut [u8; REC_CB]) {
    self.push(&format!("rec_read({}, {pos:#x}, {hi:#x}, {})", fmt_fp(handle.0), fmt_hex(rec)));
    *rec = self.out_rec_read;
}

fn rec_find(&mut self, handle: FarPtr, pos: i32) -> FarPtr {
    self.push(&format!("rec_find({}, {pos:#x})", fmt_fp(handle.0)));
    next(&mut self.ret_rec_find)
}

fn rec_type(&mut self, found: FarPtr) -> u32 {
    self.push(&format!("rec_type({})", fmt_fp(found.0)));
    next(&mut self.ret_rec_type)
}

fn rec_size10(&mut self, found: FarPtr) -> u16 {
    self.push(&format!("rec_size10({})", fmt_fp(found.0)));
    next(&mut self.ret_rec_size10)
}

fn rec_ctor(&mut self, r34: &Rec34, buf: &mut Vec<u8>) {
    self.push(&format!("rec_ctor({}, {})", fmt_words(&r34.0), fmt_txt(buf)));
    buf.clear();
        buf.extend_from_slice(&self.out_rec_ctor);
}

fn rec_assign14(&mut self, found: FarPtr, buf: &mut Vec<u8>) {
    self.push(&format!("rec_assign14({}, {})", fmt_fp(found.0), fmt_txt(buf)));
    buf.extend_from_slice(&self.out_rec_assign14);
}

fn rec_delete(&mut self, found: FarPtr) {
    self.push(&format!("rec_delete({})", fmt_fp(found.0)));
}

fn rec_is_empty(&mut self, l: &TextList) -> u16 {
    self.push(&format!("rec_is_empty({})", fmt_txt(&l.buf)));
    next(&mut self.ret_rec_is_empty)
}

fn thing_ref_add(&mut self, found: FarPtr) -> i16 {
    self.push(&format!("thing_ref_add({})", fmt_fp(found.0)));
    next(&mut self.ret_thing_ref_add)
}

fn thing_str_copy(&mut self, found: FarPtr, buf: &mut Vec<u8>, n: i32) {
    self.push(&format!("thing_str_copy({}, {}, {n:#x})", fmt_fp(found.0), fmt_txt(buf)));
    buf.clear();
        buf.extend_from_slice(
            &self.out_thing_str_copy[..self.out_thing_str_copy.len().min(n.max(0) as usize)],
        );
}

fn thing_ref_new(&mut self, tag: u16, l1: &mut TextList, l2: &mut TextList, flags: i32) -> FarPtr {
    self.push(&format!("thing_ref_new({tag:#x}, {}, {}, {flags:#x})", fmt_txt(&l1.buf), fmt_txt(&l2.buf)));
    next(&mut self.ret_thing_ref_new)
}

fn scene_new(&mut self, tag: u16, flags: i32) -> FarPtr {
    self.push(&format!("scene_new({tag:#x}, {flags:#x})"));
    next(&mut self.ret_scene_new)
}

fn cache_put(&mut self, p: FarPtr) {
    self.push(&format!("cache_put({})", fmt_fp(p.0)));
}

fn obj_drop(&mut self, p: FarPtr, flag: u16) -> u16 {
    self.push(&format!("obj_drop({}, {flag:#x})", fmt_fp(p.0)));
    next(&mut self.ret_obj_drop)
}

fn msg_send29(&mut self, lit: u16) {
    self.push(&format!("msg_send29({lit:#x})"));
}

fn err_assert29(&mut self, lit: FarPtr) {
    self.push(&format!("err_assert29({})", fmt_fp(lit.0)));
}

fn cast_clear19(&mut self, l: &mut FarList) {
    self.push(&format!("cast_clear19({})", fmt_lst(l)));
}

fn cast_release19(&mut self, l: &mut FarList, flag: u16) {
    self.push(&format!("cast_release19({}, {flag:#x})", fmt_lst(l)));
}

fn list_new33(&mut self, l: &mut FarList, n: i32) {
    self.push(&format!("list_new33({}, {n:#x})", fmt_lst(l)));
}

fn list_release33(&mut self, l: &mut FarList, flag: u16) {
    self.push(&format!("list_release33({}, {flag:#x})", fmt_lst(l)));
}

fn list_init33(&mut self, s: &mut SubCell, n: i32) {
    self.push(&format!("list_init33({}, {n:#x})", fmt_sc(s)));
}

fn release51(&mut self, s: &mut SubCell, flag: u16) {
    self.push(&format!("release51({}, {flag:#x})", fmt_sc(s)));
}

fn cell_v00(&mut self, cell: FarPtr) {
    self.push(&format!("cell_v00({})", fmt_fp(cell.0)));
}

fn rows_v00(&mut self, l: FarPtr) {
    self.push(&format!("rows_v00({})", fmt_fp(l.0)));
}

fn list_fetch24b(&mut self, l: &FarList, r: i32) -> FarPtr {
    self.push(&format!("list_fetch24b({}, {r:#x})", fmt_lst(l)));
    next(&mut self.ret_list_fetch24b)
}

fn script_get6(&mut self, kind: u16, h: FarPtr) -> u16 {
    self.push(&format!("script_get6({kind:#x}, {})", fmt_fp(h.0)));
    next(&mut self.ret_script_get6)
}

fn script_put6(&mut self, kind: u16, v: u16, h: FarPtr) {
    self.push(&format!("script_put6({kind:#x}, {v:#x}, {})", fmt_fp(h.0)));
}

fn script_h(&mut self) -> FarPtr {
    self.push("script_h()");
    next(&mut self.ret_script_h)
}

fn flush_head(&mut self, lit: FarPtr) {
    self.push(&format!("flush_head({})", fmt_fp(lit.0)));
}

fn flush_tail(&mut self, lit: FarPtr) {
    self.push(&format!("flush_tail({})", fmt_fp(lit.0)));
}

fn flush_row(&mut self, len: i32, end: i32, start: i32, r: i32, lit: FarPtr) {
    self.push(&format!("flush_row({len:#x}, {end:#x}, {start:#x}, {r:#x}, {})", fmt_fp(lit.0)));
}

fn ord7_release(&mut self, node: Far, m: u16, lst: FarPtr, payload: u32) {
    self.push(&format!("ord7_release({node:#x}, {m:#x}, {}, {payload:#x})", fmt_fp(lst.0)));
}

fn tally(&mut self) -> i32 {
    self.push("tally()");
    self.g_tally
}

fn add_tally(&mut self, delta: i32) {
    self.push(&format!("add_tally({})", fmt_tally(delta)));
    self.g_tally += delta;
}

fn g_cache(&mut self) -> FarPtr {
    self.push("g_cache()");
    self.g_cache
}

fn set_g_cache(&mut self, p: FarPtr) {
    self.push(&format!("set_g_cache({})", fmt_fp(p.0)));
    self.g_cache = p;
}
}

// =============================================================== the gates
mod gates {
    use super::*;

    /// The C's NUL-terminated view (the assert view for the port's buffers).
    fn s(bytes: &[u8]) -> String {
        fmt_txt(bytes)
    }

    /// A fresh text object off the C's `TextListInit(&l, src)` arm; the
    /// construction prices +1 on its OWN tally so the gate's arithmetic stays
    /// scoped to the function under test.
    fn tl(src: &[u8]) -> TextList {
        TextList::init(None, Some(src), &mut Tally::default())
    }

    /// The ctor's environment: the ds:0x1e40 space fmt cell + one handle.
    fn ctor_env(m: &mut MockRoster, handle: u32, count: i16) {
        m.ret_far_alloc.push_back(FarPtr(handle));
        m.ret_cast_count.push_back(count);
        m.ret_fmt_bytes.push_back(b" ".to_vec());
    }

    // ------------------------------------------------ EC1354 fn13 CastNew

    /// `EC1354` fn13 @ 0x1354: `FarAlloc(0x64)` (0x1367) → `CastCount`
    /// (0x1388) → `CastInit(this, 0x11, n)` (0x139f) → the two
    /// `TextListInit`s (+0x44 0x13c4, +0x54 0x13d6) → the NAME ADOPT (0x13ec)
    /// → THE SPACE-SKIP (0x1413..0x1449: `TLBuf(ds:0x1e40)` +
    /// `EntryQuery(+0x44, &l1)` + `EntryRelease(&l1, 2)` @ 0x01471) → the LINE
    /// ADOPT (0x1491) → `gInstCount += 1` LAST (0x014ed). The packed-LONG
    /// view: `TextListInit` prices +1 per construction on the cell, so the
    /// ctor runs 3 (+1, +1) + 1 (the space fmt) + 1 (0x014ed) = 4.
    #[test]
    fn cast_new_adopts_both_lists_appends_the_fmt_space_and_prices_ginstcount_last() {
        let mut m = MockRoster::default();
        ctor_env(&mut m, 0x1001, 3);
        let mut t = Tally::default();
        let (handle, p) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Gary"), &tl(b"Hey there"));
        assert_eq!(handle, FarPtr(0x1001), "the ctor hands back its FarAlloc(0x64) slot");
        assert_eq!(
            m.seq(),
            vec![
                "far_alloc(0x64)",
                "cast_count()",
                "cast_init(0x00001001, 0x11, 0x3)",
                "fmt_bytes(0x1e40)",
                "entry_release( , 0x2)",
                "add_tally(0x1)",
            ],
            "the C's extern ladder, 0x1367 → 0x014ed"
        );
        // The two word-pair stores (0x13a7..0x13be, 0x13c3) + the ADOPT law.
        assert_eq!(p.base.vt, CAST_VT0 as u32, "+0 = 0x1f93 (the list base's vt)");
        assert_eq!(p.vt18, FarPtr(CAST_VT18 as u32), "+0x18 = 0x1fef");
        assert_eq!(p.name.len, 5, "the adopted 4 chars + the appended fmt byte (0x14e8 len law)");
        assert_eq!(s(&p.name.buf), "Gary", "the +0x44 list carries the NAME it adopted");
        assert_eq!(p.line.len, 9, "the +0x54 list adopted the LINE (0x1491)");
        assert_eq!(s(&p.line.buf), "Hey there");
        assert_eq!(p.dirty41, 0, "+0x41 = 0 (0x014e8, the ctor's last store)");
        assert_eq!(t.0, 4, "TextListInit +1 ×3 (0x13c4, 0x13d6, the fmt cell) + the ctor's +1");
        assert_eq!(m.g_tally, 1, "the extern view of the SAME cell sees only 0x014ed");
    }

    /// `EC1354` fn13 0x1413..0x142c: the byte at COUNT−1 (the slot-4 vcall)
    /// gates the append — the author's own trailing space skips it; the
    /// count-1 WRAP on an empty list reads 0, so the append runs.
    #[test]
    fn cast_new_skips_the_fmt_append_only_when_the_name_already_ends_in_a_space() {
        let mut m = MockRoster::default();
        ctor_env(&mut m, 0x1001, 0);
        let mut t = Tally::default();
        let (_, p) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Susan "), &tl(b"Hi"));
        assert_eq!(
            m.names(),
            vec!["far_alloc", "cast_count", "cast_init", "add_tally"],
            "the spaced name reads 0x20 at count−1 → no fmt cell, no EntryQuery"
        );
        assert_eq!(p.name.len, 6, "the name rides in unmodified");
        assert_eq!(t.0, 3, "two TextListInits + the ctor's +1 (no fmt cell priced)");
        // The empty-list arm: count-1 wraps, the read yields 0 → append runs.
        m.calls.clear();
        ctor_env(&mut m, 0x1002, 0);
        let (_, e) = cast_new(&mut m, &mut t, FarPtr(0), &TextList::default(), &tl(b"Hi"));
        assert!(m.calls.iter().any(|c| c == "fmt_bytes(0x1e40)"), "the wrap arm appends: {:?}", m.calls);
        assert_eq!(e.name.len, 1, "the empty adopt + the fmt byte (the C's len law)");
    }

    /// `EC1354` fn13 0x14a5..0x14d3: THE CLAMP — above `CAST_LINE_CLAMP`
    /// (0x1e) byte 30 becomes the terminator and `DynListPurge`
    /// (seg34:0x1668 = SyncLen) re-derives the length from the buffer.
    #[test]
    fn cast_new_clamps_the_line_at_30_entries_and_purges_the_length() {
        let mut m = MockRoster::default();
        ctor_env(&mut m, 0x1001, 0);
        let mut t = Tally::default();
        let long = TextList::init(None, Some(&[b'x'; 40]), &mut Tally::default());
        let (_, p) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Gary"), &long);
        assert_eq!(p.line.len, CAST_LINE_CLAMP, "the 0x1e clamp rewrote the count");
        assert_eq!(p.line.buf[30], 0, "byte 30 became the terminator");
        assert!(p.line.buf[..30].iter().all(|&b| b == b'x'), "the first 30 bytes ride over");
        // 30 entries exactly: the clamp is `>`, not `>=` — no purge runs.
        let exact = TextList::init(None, Some(&[b'y'; 30]), &mut Tally::default());
        ctor_env(&mut m, 0x1002, 0);
        let (_, q) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Gary"), &exact);
        assert_eq!(q.line.len, 30, "count == 0x1e is inside the window");
    }

    /// `EC1354` fn13 0x1367/0x014ed: the allocation-failure arm returns 0 and
    /// the tally inc is priced on ALL paths — the `je 0x14ed` (`0f 84 5f 01`
    /// at 0x138a) lands ON the `gInstCount += 1` at 0x014ed.
    #[test]
    fn cast_new_null_alloc_prices_the_tally_inc_and_calls_nothing_else() {
        let mut m = MockRoster::default();
        let mut t = Tally::default();
        let (handle, p) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Gary"), &tl(b"Hi"));
        assert_eq!(handle, FarPtr(0), "FarAlloc(0x64) → 0 is the C's out-of-memory arm");
        assert_eq!(m.seq(), vec!["far_alloc(0x64)", "add_tally(0x1)"], "0x1367 → 0x014ed (the je lands ON the inc)");
        assert_eq!(t.0, 1, "no TextListInit ran on the fail arm; the +1 rides the caller's view");
        assert_eq!(p.name.len, 0, "the default record rides back");
    }

    // ------------------------------------------------ EC1354 fn14 CastFree

    /// `EC1354` fn14 @ 0x14f1: `--gInstCount` FIRST (0x14f6, before the null
    /// test), then the vt pair (0x1502/0x1529 — pure stores), then
    /// `DynListDtor(+0x54, 2)` (0x1546) BEFORE `DynListDtor(+0x44, 2)`
    /// (0x155a) — the C's reverse completion order — then `CastDrop(p, 0)`
    /// (0x156e, the C passes 0, NOT `flag`) and flag bit 1 → `FarFree` (0x1584).
    #[test]
    fn cast_free_decrements_first_releases_line_then_name_then_drops_and_frees() {
        let mut m = MockRoster::default();
        ctor_env(&mut m, 0x1001, 0);
        let mut t = Tally::default();
        let (handle, mut p) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Susan"), &tl(b"Hi"));
        let before = t.0;
        m.calls.clear();
        cast_free(&mut m, &mut t, &mut p, handle, 3);
        assert_eq!(
            m.seq(),
            vec![
                "add_tally(-0x1)",
                "entry_release(Hi, 0x2)",
                "entry_release(Susan, 0x2)",
                "cast_drop(0x00001001, 0x0)",
                "far_free(0x00001001)",
            ],
            "the LINE (+0x54) releases before the NAME (+0x44), then the drop/fre pair"
        );
        assert_eq!(t.0, before - 1, "the packed LONG decrements by one");
        assert_eq!(m.g_tally, 0, "the ctor's +1 and the dtor's −1 net the cell");
        // flag bit 0 → the C leaves the object in place (0x1584 gated on bit 1).
        m.calls.clear();
        cast_free(&mut m, &mut t, &mut p, handle, 2);
        assert_eq!(m.names(), vec!["add_tally", "entry_release", "entry_release", "cast_drop"]);
        // The null arm: the decrement runs, the body is skipped (0x14fc).
        m.calls.clear();
        cast_free(&mut m, &mut t, &mut p, FarPtr(0), 1);
        assert_eq!(m.seq(), vec!["add_tally(-0x1)"], "the decrement precedes the null test");
    }

    // -------------------------------------------------- EC1354 fn15 CastDup

    /// `EC1354` fn15 @ 0x1519, the slot arm (0x01630): `src` non-null IS the
    /// result — no allocation, no ctor, no refund — and the tail runs
    /// `CastBind(res, p)` (0x01649) + the two ADOPTS (0x1651/0x167e).
    #[test]
    fn cast_dup_slot_arm_is_the_source_itself_and_binds_the_two_adopts() {
        let mut m = MockRoster::default();
        ctor_env(&mut m, 0x1001, 0);
        let mut t = Tally::default();
        let (this, p) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Susan"), &tl(b"Hi"));
        let before = t.0;
        m.calls.clear();
        let (res, copy) = cast_dup(&mut m, &mut t, &p, this, this);
        assert_eq!(res, this, "0x01630: the slot IS the record");
        assert_eq!(m.seq(), vec![format!("cast_bind({}, {})", fmt_fp(this.0), fmt_fp(this.0))]);
        assert_eq!(t.0, before, "the slot arm prices no ctor");
        assert_eq!(copy.name.len, p.name.len, "the adopt law (0x1651)");
        assert_eq!(copy.line.len, p.line.len, "the adopt law (0x167e)");
    }

    /// `EC1354` fn15, the new-expression arm (0x015df): `FarAlloc(0x64)` →
    /// the FULL ctor off `this`'s own two lists (0x01613 =
    /// `CastNew(dup, p+0x44, p+0x54)`, which prices +1 on the cell and the
    /// two list inits) → `gInstCount -= 0x15` (0x01628) for the ctor the dup
    /// path priced → then `CastBind` (0x01649). The refund lands AFTER the
    /// ctor's own inc — the log's order is the law.
    #[test]
    fn cast_dup_alloc_arm_runs_the_ctor_off_its_own_lists_then_refunds_0x15() {
        let mut m = MockRoster::default();
        ctor_env(&mut m, 0x1001, 0);
        let mut t = Tally::default();
        let (this, p) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Susan"), &tl(b"Hi"));
        m.calls.clear();
        m.ret_far_alloc.push_back(FarPtr(0x2001));
        m.ret_cast_count.push_back(1);
        m.ret_fmt_bytes.push_back(b" ".to_vec());
        let before = t.0;
        let (res, copy) = cast_dup(&mut m, &mut t, &p, this, FarPtr(0));
        assert_eq!(res, FarPtr(0x2001), "the dup arm allocates its own 0x64 record");
        assert_eq!(
            m.seq(),
            vec![
                "far_alloc(0x64)",
                "cast_count()",
                "cast_init(0x00002001, 0x11, 0x1)",
                "fmt_bytes(0x1e40)",
                "entry_release( , 0x2)",
                "add_tally(0x1)",
                "add_tally(-0x15)",
                format!("cast_bind({}, {})", fmt_fp(0x2001), fmt_fp(this.0)).as_str(),
            ],
            "the ctor (0x01613) prices its +1 BEFORE the −0x15 refund (0x01628)"
        );
        assert_eq!(t.0 - before, 4 - 0x15, "the ctor (+1, three list inits) minus the 0x15 refund");
        assert_eq!(m.g_tally, 1 + 1 - 0x15, "fn13's +1, the dup ctor's +1 (0x01613), the 0x15 refund (0x01628) — one cell, three writes");
        assert_eq!(copy.name.len, p.name.len, "the tail adopt (0x1651) is the last word");
    }

    // ---------------------------------------------- EC1354 fn16 CastFieldSet

    /// `EC1354` fn16 @ 0x156d: `EntryQuery(src+0x44, &l1)` (0x01728) appends
    /// the scratch cell into the SOURCE's name list FIRST, then
    /// `EntryQuery(p, &l1)` (0x01744) into `this`'s OWN list base — the record
    /// IS-A text list — then `EntryRelease(p, 2)` (0x0176b) and the
    /// local-cell price `add/adc` (0x01778, the C's 0 into the packed LONG).
    #[test]
    fn cast_field_set_appends_into_the_source_then_the_base_then_releases() {
        let mut m = MockRoster::default();
        ctor_env(&mut m, 0x1001, 0);
        let mut t = Tally::default();
        let (_, mut p) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Susan"), &tl(b"Hi"));
        m.ret_far_alloc.push_back(FarPtr(0x1002));
        m.ret_fmt_bytes.push_back(b" ".to_vec());
        let (_, mut src) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Susan"), &tl(b"Hi"));
        let src_len = src.name.len;
        let base_len = p.base.len;
        m.calls.clear();
        cast_field_set(&mut m, &mut t, &mut p, &mut src, &tl(b"X"));
        assert_eq!(src_len, 6, "the ctor's adopt (5) + the fmt-space append's len law (the cap = len + 1 encode law)");
        assert_eq!(
            src.name.len,
            src_len,
            "0x01728 appends into the SOURCE's +0x44: `+4 += src->+4` (0x14e8) then Grow34's `len = Len1(h)` (0x01467) re-derives the count from the NUL-terminated buffer — the phantom space byte is priced out"
        );
        assert_eq!(s(&src.name.buf), "SusanX", "the appended cell lands after the adopted name");
        assert_eq!(p.base.len, base_len + 1, "0x01744 appends into this record's OWN base");
        assert_eq!(
            m.seq(),
            vec!["entry_release(, 0x2)", "add_tally(0x0)"],
            "EntryRelease(p, 2) at 0x0176b, then the 0x01778 local-cell price"
        );
        assert_eq!(t.0, 4 + 4, "two full ctors (2 list inits + the fmt cell + the ctor inc each); the scratch cell `tl` prices its +1 on its OWN cell, the 0x01778 price adds 0");
    }

    // --------------------------------------------------- ED1814 fn17 CastTextLoad

    /// `ED1814` fn17 @ 0x1814: `DynListFetch(+0x44)` FIRST (0x0183b), then
    /// `DynListFetch(+0x54)` (0x01853); `RecFmt(ds:0x1e42, 0x11, s2, s1)`
    /// (0x01861) PUSHES THE LINE FIRST, THE NAME SECOND; each fetched string
    /// object is `ObjDrop`ped — the WORD return IS the tally delta (0x01896
    /// ladder, the C's `add [0x10]`) — then the ARMED DELETE; the formatted
    /// buffer is adopted (0x0195d) and `EntryQuery(self, &l1)` (0x01975)
    /// appends it into the record's OWN base, `EntryRelease(self, 2)`
    /// (0x0199c), and the 0x019a9 add/adc rides the LOCAL [bp-0x1e] packed
    /// LONG (the EC1354 fn16 twin "[bp-0x16] += 4" — modeled 0).
    #[test]
    fn cast_text_load_fetches_name_then_line_and_pushes_the_line_first_into_recfmt() {
        let mut m = MockRoster::default();
        ctor_env(&mut m, 0x1001, 0);
        let mut t = Tally::default();
        let (_, mut p) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Susan"), &tl(b"Hi"));
        m.ret_far_alloc.push_back(FarPtr(0x1002));
        m.ret_fmt_bytes.push_back(b" ".to_vec());
        let (_, src) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Susan"), &tl(b"Hi"));
        m.ret_dyn_list_fetch.extend([
            (FarPtr(0x4001), b"Susan".to_vec()),
            (FarPtr(0x4002), b"Hi".to_vec()),
        ]);
        m.ret_rec_fmt.push_back((b"Hi, Susan".to_vec(), 3));
        m.ret_obj_drop.extend([1, 1]);
        m.calls.clear();
        let before = t.0;
        let fh = cast_text_load(&mut m, &mut t, &mut p, &src);
        assert_eq!(fh, 3, "the C's return is RecFmt's fh (the park cell is EH-domain)");
        assert_eq!(
            m.seq(),
            vec![
                "dyn_list_fetch(Susan)",
                "dyn_list_fetch(Hi)",
                "rec_fmt(0x1e42, 0x11, Hi, Susan)",
                "obj_drop(0x00004001, 0x0)",
                "add_tally(0x1)",
                "rec_delete(0x00004001)",
                "obj_drop(0x00004002, 0x0)",
                "add_tally(0x1)",
                "rec_delete(0x00004002)",
                "entry_release(Hi, Susan, 0x2)",
                "add_tally(0x0)",
            ],
            "NAME fetched first, LINE pushed first (0x01861); the drop/delete pair per object; the release/local-price tail"
        );
        assert_eq!(s(&p.base.buf), "Hi, Susan", "the join lands in the record's OWN list base");
        assert_eq!(p.base.len, 9, "0x14e8 len += src.len");
        assert_eq!(t.0 - before, 1 + 1 + 1, "the ObjDrop ladder (+1 ×2) + the fmt init; the 0x019a9 add/adc is the LOCAL [bp-0x1e] cell (modeled 0)");
        assert_eq!(m.hits("obj_drop").len(), 2, "both fetched objects drop");
        assert_eq!(m.hits("rec_delete").len(), 2, "and both are deleted after their refund");
    }

    /// `ED1814` fn17 0x01920..0x01950: the format failure (fh == −1) reports
    /// the error pair — errFmt1's far lit 0xffff:0x1bf3 + the ds:0x1bbf
    /// RecFail10 cell (0x1a05 is EG1CA2's far lit) — the seam folds the
    /// `errFmt1` + `RecFail10` 13-word ABI into one extern.
    #[test]
    fn cast_text_load_reports_the_1bbf_error_pair_when_the_format_fails() {
        let mut m = MockRoster::default();
        ctor_env(&mut m, 0x1001, 0);
        let mut t = Tally::default();
        let (_, mut p) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Susan"), &tl(b"Hi"));
        ctor_env(&mut m, 0x1002, 0);
        let (_, src) = cast_new(&mut m, &mut t, FarPtr(0), &tl(b"Susan"), &tl(b"Hi"));
        m.ret_dyn_list_fetch.extend([
            (FarPtr(0x4001), b"Susan".to_vec()),
            (FarPtr(0x4002), b"Hi".to_vec()),
        ]);
        m.ret_rec_fmt.push_back((Vec::new(), -1));
        m.calls.clear();
        let before = t.0;
        let fh = cast_text_load(&mut m, &mut t, &mut p, &src);
        assert_eq!(fh, -1, "the fh rides back");
        assert_eq!(
            m.names(),
            vec![
                "dyn_list_fetch",
                "dyn_list_fetch",
                "rec_fmt",
                "obj_drop",
                "add_tally",
                "rec_delete",
                "obj_drop",
                "add_tally",
                "rec_delete",
                "err_pair",
                "entry_release",
                "add_tally",
            ],
            "0x01896..0x01913: BOTH fetched objects are dropped+deleted BEFORE the 0x01920 pair — the format-failure arm pays the release ladder too"
        );
        assert_eq!(m.hit("err_pair", 0), "err_pair(0x1bbf)", "the ds:0x1bbf RecFail10 cell of the pair (the far lit 0xffff:0x1bf3 rides errFmt1)");
        assert_eq!(
            m.tail_from("err_pair"),
            vec!["err_pair(0x1bbf)", "entry_release(, 0x2)", "add_tally(0x0)"],
            "the adopt/EntryRelease/local-price tail runs on the failure arm as well (0x0195d..0x019a9; the add/adc is the LOCAL [bp-0x1e] cell)"
        );
        assert_eq!(s(&p.base.buf), "", "the empty format buffer appends nothing: the record's own base is untouched");
        assert_eq!(t.0 - before, 1, "the fmt cell's TextListInit (+1); the 0x019a9 add/adc is local (no ObjDrop refund queued)");
    }

    // ---------------------------------------------------- EG1CA2 fn25 CastImport

    /// `EG1CA2` fn25 @ 0x1ca2: the ctor (0x01cc8 alloc, 0x01cee `CastInit`,
    /// 0x01d20/0x01d35 the two `TextListInit`s), then THE BLOCK MOVES —
    /// `fmt_bytes(ds:0x1e00)` then `fmt_bytes(ds:0x1e20)`, the two 31-byte
    /// DGROUP templates, in the C's A-then-B order (0x01d3d..0x01d5c) — then
    /// `ScanFields(key = rec+8, ds:0x1e52, &out, &r1, &r2)` (0x01d84), then
    /// one arm per template (0x01dd7 = A → +0x44, 0x01ea7 = B → +0x54).
    #[test]
    fn cast_import_block_moves_both_templates_in_order_then_scans_the_key() {
        let mut m = MockRoster::default();
        m.ret_far_alloc.push_back(FarPtr(0x1001));
        m.ret_cast_count.push_back(0);
        m.ret_fmt_bytes.extend([b"ActorName".to_vec(), b"LineText".to_vec()]);
        m.ret_scan_fields.push_back(3);
        m.ret_dyn_list_fetch.extend([
            (FarPtr(0x4001), b"George".to_vec()),
            (FarPtr(0x4002), b"Hi there".to_vec()),
        ]);
        let mut t = Tally::default();
        let (handle, p) = cast_import(&mut m, &mut t, FarPtr(0), &RecWord8 { w8: 0x1234 });
        assert_eq!(handle, FarPtr(0x1001), "0x01cc8: the importer allocates its record");
        assert_eq!(
            m.names(),
            vec![
                "far_alloc",
                "cast_count",
                "cast_init",
                "fmt_bytes",
                "fmt_bytes",
                "scan_fields",
                "entry_release",
                "dyn_list_fetch",
                "entry_release",
                "obj_drop",
                "add_tally",
                "rec_delete",
                "entry_release",
                "dyn_list_fetch",
                "entry_release",
                "obj_drop",
                "add_tally",
                "rec_delete",
                "add_tally",
            ],
            "the ctor, the two block moves, the scan, then arm A (+0x44) and arm B (+0x54)"
        );
        assert_eq!(m.hit("fmt_bytes", 0), "fmt_bytes(0x1e00)", "template A first");
        assert_eq!(m.hit("fmt_bytes", 1), "fmt_bytes(0x1e20)", "template B second");
        assert_eq!(
            m.hit("scan_fields", 0),
            "scan_fields(0x1234, 0x1e52, , 4163746f724e616d65, 4c696e6554657874)",
            "the scan key is the scene block's +8 dword, the grammar cell ds:0x1e52, and the record pair the scan fills"
        );
        // THE NORMALIZE-THEN-REFETCH LAW: the arm adopts the scanned template,
        // releases it, RE-FETCHES the list and re-adopts — the refetch wins.
        assert_eq!(s(&p.name.buf), "George", "arm A's refetch (0x01e30) replaced the template");
        assert_eq!(s(&p.line.buf), "Hi there", "arm B's refetch replaced template B");
        assert_eq!(p.dirty41, 0, "0x01f67: the import leaves the record clean");
        assert_eq!(t.0, 7, "two ctor inits + two per arm (4) + the tail +1 (0x01f6f)");
        assert_eq!(m.g_tally, 1, "only 0x01f6f writes the cell");
    }

    /// `EG1CA2` fn25 0x01dac..0x01dbf: `nf != 3` reports the (ds:0x19d1, 5,
    /// 0xffff, 0x1bbf) pair — and the C CONTINUES with the scanned rows.
    #[test]
    fn cast_import_reports_19d1_when_the_scan_finds_other_than_three_fields() {
        let mut m = MockRoster::default();
        m.ret_far_alloc.push_back(FarPtr(0x1001));
        m.ret_fmt_bytes.extend([b"A".to_vec(), b"B".to_vec()]);
        m.ret_scan_fields.push_back(2);
        m.ret_dyn_list_fetch.extend([
            (FarPtr(0x4001), b"A".to_vec()),
            (FarPtr(0x4002), b"B".to_vec()),
        ]);
        let mut t = Tally::default();
        let (_, p) = cast_import(&mut m, &mut t, FarPtr(0), &RecWord8 { w8: 0x99 });
        let names = m.names();
        assert_eq!(m.hit("err_pair", 0), "err_pair(0x19d1)");
        let at = names.iter().position(|n| *n == "err_pair").expect("the pair runs");
        assert_eq!(names[at - 1], "scan_fields", "the pair is the scan's immediate test");
        assert_eq!(names[at + 1], "entry_release", "and the arms continue past it (0x01dd7)");
        assert_eq!(p.dirty41, 0, "the record is armed clean on both arms");
    }

    // ------------------------------------------------------- EB0B10 fn09 CacheLoad

    /// The C's cache-loader environment: the FAR66 scene handle, a window
    /// that fits, a 0xfa tag at index 0, two plain bytes, the NUL terminator,
    /// one found record of type 0x11, its two strings, and the 1996 `gCache`
    /// cell primed with a live object.
    fn loader(m: &mut MockRoster, hi: i32, pos: i32) {
        m.ret_scene_rec_handle.push_back(FarPtr(0x4f50_4f52));
        m.ret_rec_seek.push_back((hi, pos));
        m.out_rec_read = {
            let mut r = [0u8; REC_CB];
            r[0] = 0xfa; // (WORD)(int)(signed char) → 0xfffa == REC_TAG
            r[1] = b'G';
            r[2] = b'a';
            r
        };
        m.ret_rec_find.push_back(FarPtr(0x2001));
        m.ret_rec_type.push_back(FOUND_TYPE11);
        m.ret_rec_size10.push_back(8);
        m.ret_far_alloc.extend([FarPtr(0x3001), FarPtr(0x3002)]);
        m.out_rec_ctor = b"rec".to_vec();
        m.out_rec_assign14 = b" 1996".to_vec();
        m.ret_thing_ref_add.push_back(4);
        m.out_thing_str_copy = b"line".to_vec();
        m.ret_rec_is_empty.push_back(1);
        m.ret_scene_new.push_back(FarPtr(0x8001));
        m.ret_obj_drop.push_back(2);
    }

    /// `EB0B10` fn09 @ 0x0b10: `RecSeek(&hi, &pos, …)` (0x0b77, the HI slot
    /// first); the window ladder (0x0ba0..0x0bac: `wrapped = 1`, flag 1,
    /// `hi = pos + 0x1d`); `RecRead(…, pos, hi, …)` (0x0bc4); the 0xfffa tag
    /// walk (`RecFind(handle, pos + i)` 0x0bff → `RecType` → `size10` →
    /// `FarAllocW(n+1)` → THE 17-WORD `Rec34` BUILD in the target's scrambled
    /// store order (0x0c6a..0x0cca, f12 written LAST) → `RecCtor` (0x0cd0) →
    /// slot-0x14 `assign14` on the STAGED buffer → the string into `l1` → the
    /// first buffer's free → `ThingRefAdd` (0x0d6c) → the line into `l2`
    /// (the C never frees that buffer — the law)); `RecIsEmpty` (0x0e91); the
    /// `flags != 0` arm = `new SceneObj(0xd2, flags)` with the in-arm −7
    /// (0x0ed2); the `gCache` dance (0x0f34..0x0fb4); the scope-end dtors
    /// `l2` THEN `l1` (0x0fa5/0x0fb4); the return is `gCache` (0x0fc3).
    #[test]
    fn cache_load_walks_the_tag_builds_the_17_word_record_scene_arm_and_dances_the_gcache() {
        let mut m = MockRoster::default();
        loader(&mut m, 0x1000, 0);
        let mut st = CacheLoad::default();
        let cell = cache_load(&mut m, &mut st, 0);
        assert_eq!(st.flags, FL_SIZE, "the window fits (1); pos != hi (no 2); typed (no 4); l2 has chars (no 8)");
        assert_eq!(st.wrapped, 1, "the [bp-0x6d] byte cell (0x0bae)");
        assert_eq!(st.hi, 0x1d, "hi = pos + 0x1d (0x0bac)");
        assert_eq!(st.pos, 0);
        assert_eq!(st.stop, 0, "the loop stopped on the NUL (0x0e80)");
        assert_eq!(
            m.seq(),
            vec![
                "scene_rec_handle()",
                "rec_seek(0x4f504f52)",
                "rec_read(0x4f504f52, 0x0, 0x1d, )",
                "rec_find(0x4f504f52, 0x0)",
                "rec_type(0x00002001)",
                "rec_size10(0x00002001)",
                "far_alloc(0x9)",
                "rec_ctor(<0x0,0x0,0x0,0xffff,0xffff,0xffff,0x0,0x9,0x0,0x0,0x0,0x0,0x0,0xffff,0xffff,0x1,0x1>, )",
                "rec_assign14(0x00002001, rec)",
                "tally()",
                "entry_release(rec 1996, 0x2)",
                "far_free(0x00003001)",
                "thing_ref_add(0x00002001)",
                "far_alloc(0x5)",
                "thing_str_copy(0x00002001, , 0x4)",
                "tally()",
                "entry_release(line, 0x2)",
                "rec_is_empty(lineGa)",
                "scene_new(0xd2, 0x1)",
                "add_tally(-0x7)",
                "set_g_cache(0x00008001)",
                "g_cache()",
                "cache_put(0x00008001)",
                "obj_drop(0x00008001, 0x0)",
                "add_tally(0x2)",
                "rec_delete(0x00008001)",
                "set_g_cache(0x00000000)",
                "entry_release(lineGa, 0x2)",
                "entry_release(rec 1996Ga, 0x2)",
                "g_cache()",
            ],
            "the whole loader, in the C's order (0x0b60 → 0x0fc3)"
        );
        // THE 17-WORD BUILD: the target's store order applied (f12 LAST).
        assert_eq!(
            st.r34,
            Rec34::template(),
            "the staged record is the 17-word template the C builds at 0x0c6a..0x0cca"
        );
        assert_eq!(REC34_ORDER[16], 12, "the scrambled order's LAST store writes field 12");
        assert_eq!(st.r34.0[7], 9, "the word the ladder leaves at 9 (the C's +0x0e cell)");
        assert_eq!(st.r34.0[12], 0, "field 12 is written last, with the 0");
        // The two accumulators: the ctor string into l1, the line into l2,
        // then the plain bytes into BOTH (0x0e37 l2, 0x0e41 l1).
        assert_eq!(s(&st.l1.buf), "rec 1996Ga");
        assert_eq!(s(&st.l2.buf), "lineGa");
        assert_eq!(st.l2.len, 6, "the line (4) + the two plain bytes");
        // The refund is IN THE ARM (0x0ed2), before the gCache dance.
        assert_eq!(m.g_tally, -7 + 2, "−7 (0x0ed2) + the ObjDrop ladder (+2) (0x0f6f)");
        assert_eq!(cell, FarPtr(0), "0x0fc3 returns gCache — and the C zeroes it at 0x0fb4");
    }

    /// `EB0B10` fn09 0x0eea: the `flags == 0` arm is the 0x36 `ThingRefObj`
    /// (tag 0xd1, BOTH lists adopted) with the in-arm −0xb (0x0f20); the
    /// `RecFind` miss arm sends `MsgSend29(ds:0x1dec)` (0x0e29); an untyped
    /// found record sets flag 4 and ends the walk (0x0e1d).
    #[test]
    fn cache_load_thingref_arm_needs_zero_flags_and_refunds_0xb_in_arm() {
        // pos = 0, hi = 5: the window does NOT fit → no FL_SIZE; typed
        // record, chars present → flags 0 → the ThingRefObj arm.
        let mut m = MockRoster::default();
        loader(&mut m, 5, 0);
        m.ret_thing_ref_new.push_back(FarPtr(0x9001));
        m.ret_obj_drop.push_back(0);
        let mut st = CacheLoad::default();
        let cell = cache_load(&mut m, &mut st, 0);
        assert_eq!(st.flags, 0, "no window flag, chars present, typed record");
        assert_eq!(
            m.tail_from("rec_is_empty"),
            vec![
                "rec_is_empty(lineGa)",
                "thing_ref_new(0xd1, rec 1996Ga, lineGa, 0x0)",
                "add_tally(-0xb)",
                "set_g_cache(0x00009001)",
                "g_cache()",
                "cache_put(0x00009001)",
                "obj_drop(0x00009001, 0x0)",
                "add_tally(0x2)",
                "rec_delete(0x00009001)",
                "set_g_cache(0x00000000)",
                "entry_release(lineGa, 0x2)",
                "entry_release(rec 1996Ga, 0x2)",
                "g_cache()",
            ],
            "the ThingRef arm adopts BOTH lists (l1 first) and refunds 0xb inside the arm (0x0f20)"
        );
        assert_eq!(m.g_tally, -0xb + 2, "the in-arm −0xb (0x0f20) + the gCache ObjDrop ladder's +2 (0x0f6f) — the same cell, both views");
        assert_eq!(cell, FarPtr(0));
        // The RecFind miss arm: MsgSend29(ds:0x1dec); pos == hi → flag 2.
        let mut m2 = MockRoster::default();
        m2.ret_scene_rec_handle.push_back(FarPtr(0x4f50_4f52));
        m2.ret_rec_seek.push_back((5, 5));
        m2.out_rec_read = {
            let mut r = [0u8; REC_CB];
            r[0] = 0xfa;
            r
        };
        m2.ret_rec_find.push_back(FarPtr(0));
        m2.ret_rec_is_empty.push_back(0);
        m2.ret_scene_new.push_back(FarPtr(0x8002));
        let mut st2 = CacheLoad::default();
        cache_load(&mut m2, &mut st2, 0);
        assert_eq!(m2.hit("msg_send29", 0), "msg_send29(0x1dec)", "the miss notice (0x0e29)");
        assert_eq!(st2.flags, FL_SEEK2 | FL_EMPTY, "pos == hi (2) + l2 empty (8)");
        assert_eq!(m2.hits("rec_find").len(), 1, "one tag byte, one find");
        // An untyped found record: flag 4, the walk stops (0x0e1d). The FIFOs
        // are the ENVIRONMENT, so the untyped arm re-scripts the found
        // record's TYPE cell (0x11 = typed is the loader's) and the
        // `RecIsEmpty` cell the loader primed with a non-empty list.
        let mut m3 = MockRoster::default();
        loader(&mut m3, 5, 0);
        m3.ret_rec_type = VecDeque::from([0x22u32]);
        m3.ret_rec_is_empty = VecDeque::from([0u16]);
        m3.ret_obj_drop.push_back(0);
        let mut st3 = CacheLoad::default();
        cache_load(&mut m3, &mut st3, 0);
        assert_eq!(st3.flags, FL_TYPE | FL_EMPTY, "the record is untyped (4), l2 empty (8)");
        assert!(st3.done, "the untyped arm ends the loop");
        assert_eq!(s(&st3.l1.buf), "", "the untyped arm appends no strings");
        assert_eq!(m3.names()[..6], ["scene_rec_handle", "rec_seek", "rec_read", "rec_find", "rec_type", "rec_is_empty"]);
    }

    /// `EB0B10` fn09 0x0bf3/0x0e80..0x0eaf: the tag compare is the SIGNED
    /// char widened to WORD (`0xfa` only), and the walk runs on 0x1e entries,
    /// NUL, CR (0xd) and LF (0xa) — a byte at index 0x1e is never read.
    #[test]
    fn cache_load_terminates_on_nul_cr_lf_and_the_0x1e_entry_window() {
        // A plain (non-tag) byte: both lists take it, exactly one pass.
        let mut m = MockRoster::default();
        m.ret_rec_seek.push_back((5, 0));
        m.out_rec_read = {
            let mut r = [0u8; REC_CB];
            r[0] = 0x06; // (WORD)(int)(signed char)0x06 = 6, not 0xfffa
            r
        };
        m.ret_rec_is_empty.push_back(1);
        m.ret_scene_new.push_back(FarPtr(0x8003));
        let mut st = CacheLoad::default();
        cache_load(&mut m, &mut st, 0);
        assert!(m.hits("rec_find").is_empty(), "a plain byte never enters the tag arm");
        assert_eq!(s(&st.l1.buf), "\x06");
        assert_eq!(s(&st.l2.buf), "\x06");
        // The CR terminator: two plain bytes, then 0xd ends the walk.
        let mut m2 = MockRoster::default();
        m2.ret_rec_seek.push_back((5, 0));
        m2.out_rec_read = {
            let mut r = [0u8; REC_CB];
            r[0] = b'a';
            r[1] = b'b';
            r[2] = REC_CR as u8;
            r
        };
        m2.ret_rec_is_empty.push_back(1);
        let mut st2 = CacheLoad::default();
        cache_load(&mut m2, &mut st2, 0);
        assert_eq!(s(&st2.l1.buf), "ab", "the CR itself is not appended (0x0eaf)");
        assert_eq!(st2.stop, REC_CR, "the C's ||-chain reads the terminator, stops on it");
        // The 0x1e window: 30 plain bytes, no terminator inside → the walk
        // covers 30 entries and the byte at index 0x1e is never read.
        let mut m3 = MockRoster::default();
        m3.ret_rec_seek.push_back((0x1e, 0));
        m3.out_rec_read = [b'x'; REC_CB];
        m3.ret_rec_is_empty.push_back(1);
        m3.ret_scene_new.push_back(FarPtr(0x8004));
        m3.ret_obj_drop.push_back(0);
        let mut st3 = CacheLoad::default();
        cache_load(&mut m3, &mut st3, 0);
        assert_eq!(st3.l1.len, REC_CB as u32, "the walk runs exactly 0x1e entries");
        assert_eq!(st3.l2.len, REC_CB as u32);
        assert_eq!(st3.stop, 0, "index 0x1e reads 0 (the port's stand-in for the C's byte past the record)");
    }

    // ------------------------------------------------- HH025C fns 27/28/29

    /// `HH025C` fn29 (SELF:0x1aed): `ListInit33(&sub, n)` (0x1a8a) BEFORE the
    /// vt store, `HAlloc1(n*16 + 4)` (0x1aa8 — the +4 block header),
    /// `HInit1(h, 0x10, n, 0x215, ds:0x348)` (0x1ac1), the handle store, and
    /// the tally +1 (0x1b1c); the null allocation trips `ds:0x2285` (0x1b0f)
    /// and the +1 still runs.
    #[test]
    fn cast_sub_new_inits_the_header_allocs_the_cell_block_then_prices_the_tally() {
        let mut m = MockRoster::default();
        m.ret_halloc1.push_back(FarPtr(0x3001));
        let p = cast_sub_new(&mut m, CAST_CELLS);
        assert_eq!(
            m.seq(),
            vec![
                "list_init33(SubCell { vt: 0x0…}, 0x5)",
                "halloc1(0x54)",
                "hinit1(0x00003001, 0x10, 0x5, 0x215, 0x348)",
                "add_tally(0x1)",
            ],
            "0x1a8a → 0x1aa8 → 0x1ac1 → 0x1b1c; the +4 block header, element 0x10, tag 0x215"
        );
        assert_eq!(p.vt, FarPtr(SUBCELL_VT as u32), "the {{0x1978, sel}} pair (0x1a90..0x1a9d)");
        assert_eq!(p.count, 5, "the cell count is the C's `5L`");
        assert_eq!(p.handle, FarPtr(0x3001), "+8 = the data-block handle");
        assert_eq!(p.cells.len(), 5, "the block's cells: `n*16 + 4` at stride 0x10");
        assert_eq!(m.g_tally, 1);
        // The failed allocation: the 0x2285 assert, no HInit1, the +1 runs.
        let mut m2 = MockRoster::default();
        let q = cast_sub_new(&mut m2, CAST_CELLS);
        assert_eq!(
            m2.seq(),
            vec![
                "list_init33(SubCell { vt: 0x0…}, 0x5)",
                "halloc1(0x54)",
                "err_assert29(0x00002285)",
                "add_tally(0x1)",
            ],
            "the null arm asserts (0x1b0f) and still prices the ctor (0x1b1c)"
        );
        assert!(q.cells.is_empty(), "no block, no cells (the `if (h)` gate)");
        assert_eq!(q.handle, FarPtr(0));
    }

    /// `HH025C` fn27 (SELF:0x1a09): `--tally` FIRST (0x1b39), then the vt
    /// reset, `HFree1(h, 6, 0x10, 0, 0x1d, ds:0x235)` (0x1b60), `Release51(p,
    /// flag)` (0x1b6c) — and flag bit 1 frees the 0xc header OUTSIDE the null
    /// test, so the null arm frees the null pointer (the C's `FarFree(0L)`).
    #[test]
    fn cast_sub_free_decrements_first_then_frees_the_block_then_releases_the_header() {
        let mut m = MockRoster::default();
        m.ret_halloc1.push_back(FarPtr(0x3001));
        let mut p = cast_sub_new(&mut m, CAST_CELLS);
        m.calls.clear();
        m.g_tally = 0;
        cast_sub_free(&mut m, &mut p, FarPtr(0x1001), 3);
        assert_eq!(
            m.seq(),
            vec![
                "add_tally(-0x1)",
                "hfree1(0x00003001, 0x6, 0x10, 0x0, 0x1d, 0x235)",
                "release51(SubCell { vt: 0x1978…}, 0x3)",
                "far_free(0x00001001)",
            ],
            "the decrement runs first; the HFree1 constant tail 6, 0x10, 0, 0x1d + ds:0x235"
        );
        assert_eq!(m.g_tally, -1, "the sub-cell's −1 nets its ctor's +1");
        // flag bit 0 → the 0xc header stays in place.
        m.calls.clear();
        cast_sub_free(&mut m, &mut p, FarPtr(0x1001), 2);
        assert_eq!(m.names(), ["add_tally", "hfree1", "release51"]);
        // The null handle: the block arm is skipped, the free still runs.
        m.calls.clear();
        cast_sub_free(&mut m, &mut p, FarPtr(0), 1);
        assert_eq!(m.seq(), vec!["add_tally(-0x1)", "far_free(0x00000000)"], "0x1b39/0x1b79");
    }

    /// `HH025C` fn28 (SELF:0x1aab): THE CELL STRIDE — `es:di = *(es:bx+8) +
    /// idx<<4` (16-byte cells) — and the 66-`ja` assert polarity
    /// (`cmp eax, [bp+0xa]` at 0x1ac4, `ja 0x1ad6` at 0x1ac8 — UNSIGNED
    /// above on the raw arg dword): `count > idx` fires, so the IN-RANGE
    /// indices are the ones that `ErrAssert29(ds:0x2294)` (0x1ac9), the
    /// over-range index reads no cell, and a negative (high-bit) idx dword
    /// never asserts.
    #[test]
    fn cast_cell_get_asserts_while_in_range_and_walks_the_16_byte_stride() {
        let mut m = MockRoster::default();
        m.ret_halloc1.push_back(FarPtr(0x3001));
        let mut p = cast_sub_new(&mut m, CAST_CELLS);
        // The C's data block: `*(es:bx+8)` + idx<<4 (the census's 16-byte cells).
        let base: u32 = 0x3000_1000;
        for (i, c) in p.cells.iter_mut().enumerate() {
            c.data = FarPtr(base + ((i as u32) << 4));
        }
        for idx in 0..CAST_CELLS {
            let want = FarPtr(base + ((idx as u32) << 4));
            assert_eq!(
                cast_cell_get(&mut m, &mut p, idx).map(|c| c.data),
                Some(want),
                "cell {idx} is the block base + {idx}<<4"
            );
        }
        assert_eq!(m.hits("err_assert29").len(), 5, "the ja form asserts on all five in-range indices");
        assert_eq!(m.hit("err_assert29", 0), "err_assert29(0x00002294)");
        assert_eq!(CELL_STRIDE, 16, "the stride the shift encodes");
        m.calls.clear();
        assert!(cast_cell_get(&mut m, &mut p, CAST_CELLS).is_none(), "count > idx gates the walk's 6th slot");
        assert!(m.calls.is_empty(), "the last walked index does NOT assert");
        // The `ja` is UNSIGNED above on the raw arg dword: a negative
        // (high-bit set) idx never asserts (count 5 vs 0xfffffffb).
        assert!(cast_cell_get(&mut m, &mut p, -1).is_none(), "the negative idx reads no cell");
        assert!(m.calls.is_empty(), "the negative idx arm does NOT assert (the byte-true ja)");
    }

    // ------------------------------------------------------ HH025C fns 03/04

    /// `HH025C` fn03 @ 0x025c: `FarAlloc(0x37)` (0x0274) → `CastClear19(+0x27)`
    /// (0x0288) → the {0x1990, sel} vt pair (0x0296) → THE FIVE WELLS
    /// `CastSubNew(+0x17, 5L)` (0x02a4, which runs its own list-init/halloc/
    /// hinit/+1 ladder) → `ListNew33(+0x27, 5L)` (0x02b9) → +0x23 = 0x80
    /// (0x02cb) → +0x15 = 0 (0x02d7) → tally +1 (0x02e0). The sub-cell's ctor
    /// runs BETWEEN the row-list's clear and its init — the C's in-struct order.
    #[test]
    fn cast_list_new_allocs_the_roster_and_builds_the_five_wells_between_the_row_list_steps() {
        let mut m = MockRoster::default();
        m.ret_far_alloc.push_back(FarPtr(0x1001));
        m.ret_halloc1.push_back(FarPtr(0x3001));
        let (handle, p) = cast_list_new(&mut m, FarPtr(0));
        assert_eq!(handle, FarPtr(0x1001), "FarAlloc(0x37) — the header + the wells + the row list");
        assert_eq!(
            m.seq(),
            vec![
                "far_alloc(0x37)",
                "cast_clear19([]n=0x0)",
                "list_init33(SubCell { vt: 0x0…}, 0x5)",
                "halloc1(0x54)",
                "hinit1(0x00003001, 0x10, 0x5, 0x215, 0x348)",
                "add_tally(0x1)",
                "list_new33([]n=0x0, 0x5)",
                "add_tally(0x1)",
            ],
            "0x0274 → 0x02e0: the wells' ctor is nested in the roster's own ladder"
        );
        assert_eq!(p.vt, FarPtr(CASTLIST_VT as u32), "the roster's vt cell (0x1990)");
        assert_eq!(p.cells.count, 5, "THE FIVE WELLS (the filmstrip's cell table)");
        assert_eq!(p.cells.cells.len(), 5, "the 16-byte cells the strip's wells are");
        assert_eq!(p.flags23, CASTLIST_FLAGS, "+0x23 = 0x80 (0x02cb)");
        assert_eq!(p.word15, CASTLIST_W15, "+0x15 = 0 (0x02d7)");
        assert_eq!(m.g_tally, 2, "the sub-cell's +1 (0x1b1c) + the roster's +1 (0x02e0)");
        // The allocation-failure arm: the `je 0x2e0` lands ON the 0x02e0
        // inc (HH025C fn03 — ALL paths price it), nothing else runs.
        let mut m2 = MockRoster::default();
        let (h0, q) = cast_list_new(&mut m2, FarPtr(0));
        assert_eq!(h0, FarPtr(0));
        assert_eq!(m2.seq(), vec!["far_alloc(0x37)", "add_tally(0x1)"]);
        assert_eq!(q.cells.cells.len(), 0);
    }

    /// `HH025C` fn04 @ 0x02f0: tally −1 (0x0307) → the null test (0x0312) →
    /// THE `di < 5` WALK (0x0328..0x0356: `CastCellGet(+0x17, di)` then the
    /// cell's slot-0 release, the stride address the C hands the vcall) → the
    /// +0x27 row list's slot-0 (0x035f) → `ListRelease33(+0x27, 2)` (0x0377)
    /// → `CastSubRelease(+0x17, 2)` (0x038b) → `CastRelease19(+0x27, 0)`
    /// (0x039f) → flag bit 1 → `FarFree(p)` (0x03b5).
    #[test]
    fn cast_list_free_walks_the_five_wells_by_stride_then_the_row_list_then_the_releases() {
        let mut m = MockRoster::default();
        m.ret_far_alloc.push_back(FarPtr(0x1001));
        m.ret_halloc1.push_back(FarPtr(0x3001));
        let (handle, mut p) = cast_list_new(&mut m, FarPtr(0));
        let base: u32 = 0x3000_1000;
        for (i, c) in p.cells.cells.iter_mut().enumerate() {
            c.data = FarPtr(base + ((i as u32) << 4));
        }
        p.rows.data = FarPtr(0x5000);
        m.calls.clear();
        m.g_tally = 0;
        cast_list_free(&mut m, &mut p, handle, 3);
        assert_eq!(
            m.seq(),
            vec![
                "add_tally(-0x1)",
                "err_assert29(0x00002294)",
                "cell_v00(0x30001000)",
                "err_assert29(0x00002294)",
                "cell_v00(0x30001010)",
                "err_assert29(0x00002294)",
                "cell_v00(0x30001020)",
                "err_assert29(0x00002294)",
                "cell_v00(0x30001030)",
                "err_assert29(0x00002294)",
                "cell_v00(0x30001040)",
                "rows_v00(0x00005000)",
                "list_release33([]n=0x0, 0x2)",
                "add_tally(-0x1)",
                "hfree1(0x00003001, 0x6, 0x10, 0x0, 0x1d, 0x235)",
                "release51(SubCell { vt: 0x1978…}, 0x2)",
                "cast_release19([]n=0x0, 0x0)",
                "far_free(0x00001001)",
            ],
            "the di<5 walk releases each WELL by its stride address (base + idx<<4), then the row list's slot-0, then the four releases, then the flag&1 free"
        );
        assert_eq!(m.g_tally, -2, "the roster's −1 (0x0307) + the sub-cell's −1 (0x1b39)");
        // The null arm: the walk is skipped entirely (0x0312).
        let mut m2 = MockRoster::default();
        cast_list_free(&mut m2, &mut CastList::default(), FarPtr(0), 1);
        assert_eq!(m2.seq(), vec!["add_tally(-0x1)"]);
    }

    // ------------------------------------------------------ HI03CC fns 05/06

    /// `HI03CC` fn05/fn06 @ 0x03cc/0x03e6: the script window's current-record
    /// handle is the KIND-4 slot of the `[0x4f48]` cell —
    /// `ScriptGet6(4, ScriptH)` / `ScriptPut6(4, w, ScriptH)`; the DGROUP
    /// handle is READ FIRST (the C loads the cell, then calls).
    #[test]
    fn script_id_get_and_put_key_kind_four_on_the_script_window_handle_read_first() {
        let mut m = MockRoster::default();
        m.ret_script_h.push_back(FarPtr(0x4f48_4f4a));
        m.ret_script_get6.push_back(0x1234);
        assert_eq!(script_id_get(&mut m), 0x1234, "the C returns the window's record id");
        assert_eq!(m.seq(), vec!["script_h()", "script_get6(0x4, 0x4f484f4a)"], "0x03e8: kind 4 on [0x4f48]");
        m.ret_script_h.push_back(FarPtr(0x4f48_4f4a));
        script_id_put(&mut m, 7);
        assert_eq!(
            m.seq(),
            vec![
                "script_h()",
                "script_get6(0x4, 0x4f484f4a)",
                "script_h()",
                "script_put6(0x4, 0x7, 0x4f484f4a)",
            ],
            "0x041b: the same kind-4 slot, the Put arm — the [0x4f48] handle cell is READ FIRST on both arms"
        );
        assert_eq!(SCRIPT_KIND, 4);
        assert_eq!(DG_SCRIPT_H, 0x4f48, "the APIV cell the seam reads");
    }

    // ---------------------------------------------------------- HO0978 fn14

    /// `HO0978` fn14 @ 0x0978 — THE ANIMATION-PICKER ROWS: the
    /// `[0x4f0c]+0x54c` flush slot gets the ds:0x2220 head (0x0992); the row
    /// list is walked `count > r`, each row record fetched
    /// (`ListFetch24b(cast+0x27, r)`, 0x09ba — a FRESH vtable read per row)
    /// and flushed as `(rec+4, rec+8 + rec+4 − 1, rec+8, r, ds:0x2229)` =
    /// (len, end, start, index) at 0x09f8; the ds:0x2252 tail closes the dump
    /// (0x0a1a).
    #[test]
    fn cast_dump_flushes_the_head_each_row_by_the_end_law_then_the_tail() {
        let mut m = MockRoster::default();
        let mut cast = CastList::default();
        cast.rows.count = 2;
        cast.rows.cells = vec![7, 9];
        cast.row_recs.insert(7, RowRec { word0: 0, len: 4, start: 10 });
        cast.row_recs.insert(9, RowRec { word0: 0, len: 1, start: 0 });
        m.ret_list_fetch24b.extend([FarPtr(7), FarPtr(9)]);
        let rows = cast_dump(&mut m, &cast);
        assert_eq!(
            m.seq(),
            vec![
                "flush_head(0x00002220)",
                "list_fetch24b([0x7,0x9]n=0x2, 0x0)",
                "flush_row(0x4, 0xd, 0xa, 0x0, 0x00002229)",
                "list_fetch24b([0x7,0x9]n=0x2, 0x1)",
                "flush_row(0x1, 0x0, 0x0, 0x1, 0x00002229)",
                "flush_tail(0x00002252)",
            ],
            "the head, one row flush per row (len, END = start + len − 1, start, index), the tail"
        );
        assert_eq!(
            rows,
            vec![
                PickerRow { index: 0, start: 10, len: 4, end: 13 },
                PickerRow { index: 1, start: 0, len: 1, end: 0 },
            ],
            "the rows the animation-selection screen draws"
        );
        assert_eq!(rows, picker_rows(&cast), "the same law, materialized without the flush");
        // The walk gate: `count > r` (the C's while).
        let mut m2 = MockRoster::default();
        let empty = CastList::default();
        assert!(cast_dump(&mut m2, &empty).is_empty(), "count 0 → no rows fetched");
        assert_eq!(m2.seq(), vec!["flush_head(0x00002220)", "flush_tail(0x00002252)"], "the head/tail pair always flushes");
        assert_eq!(FLUSH_SLOT, 0x54c, "the APIVTBL slot the C calls");
    }
}
