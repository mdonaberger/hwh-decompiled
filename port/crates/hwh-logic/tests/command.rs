//! Command-band gates (src2 wave 3 lane CmdBand): the world object and
//! THE COMMAND FARM — MAIN16 gid 0x1188 export ord 50 (`PP0334` the
//! ctor/dtor/setters + the farm prototype `cmd7`, `PQ0E6E` the 31
//! literal handlers fn8..fn39, `PO1D87` the segment tail fn40..fn44),
//! driven against a mock `CommandSys` (the wave-1 seam convention) so
//! every gate asserts the C's observable: the field value, the CALL
//! ORDER, the cell/counter arithmetic.
//!
//! The law anchors: the dispatch table (the 82-B [0x2356] residue = 41
//! ordinals 4..44 — offsets as law), the farm idiom (every cell access
//! `this->[si*2+0x34]`, every call result rides `+= ax`), the LONG-arg
//! WORD-halves ride, the APIV slots 0x324/0x328/0x338, the gInstCount
//! tally ladder, and the two render-pair twin laws (reset34/reset40,
//! rel35a/relay41, rel35b/relay42).
#![allow(dead_code, clippy::field_reassign_with_default)]

use hwh_logic::actor::{Far, FarPtr, Heap, Obj};
use hwh_logic::command::*;
// The 0x100 world object + its accessors ABSORBED into `world.rs`
// (round 66) — the gates ride the imported view.
use hwh_logic::world::{world, world_ref, FieldAddr, CELL_BASE, WORLD_SIZE, WORLD_VT, WORLD_VT_RESET};
use hwh_logic::textlist::Tally;
use std::collections::BTreeMap;

// ------------------------------------------------------------------ mock

/// The foreign-band extern table: records every call as canonical
/// `name(args)` (hex; the world-field addresses as `f<slot>+<off>`),
/// hands out scripted FIFO returns per extern name, and owns the
/// DGROUP-side stores the C's callees write (stamps, field swaps,
/// the APIV values, the far-field host objects fn9/fn20 read).
struct MockSys {
    calls: Vec<String>,
    word_fifo: BTreeMap<&'static str, Vec<u16>>,
    far_fifo: BTreeMap<&'static str, Vec<FarPtr>>,
    /// `Ord29Stamp` writes (cell -> value) — the observable stamp.
    stamps: BTreeMap<u16, u16>,
    /// the ord48 field store (the swap writes the pair, low word first).
    fields: BTreeMap<(Far, u16), u32>,
    /// the far-field host objects (fn9 `r+0x15`, fn20 `obj+4/+8/+0x15`).
    host_words: BTreeMap<(u32, u16), u16>,
    host_dwords: BTreeMap<(u32, u16), u32>,
}

impl MockSys {
    fn new() -> Self {
        MockSys {
            calls: Vec::new(),
            word_fifo: BTreeMap::new(),
            far_fifo: BTreeMap::new(),
            stamps: BTreeMap::new(),
            fields: BTreeMap::new(),
            host_words: BTreeMap::new(),
            host_dwords: BTreeMap::new(),
        }
    }
    fn log(&mut self, s: impl Into<String>) {
        self.calls.push(s.into());
    }
    fn fa(&self, a: FieldAddr) -> String {
        format!("f{:#x}+{:#x}", a.obj, a.off)
    }
    fn ret(&mut self, name: &'static str, v: u16) {
        self.word_fifo.entry(name).or_default().push(v);
    }
    fn ret_ptr(&mut self, name: &'static str, v: FarPtr) {
        self.far_fifo.entry(name).or_default().push(v);
    }
    fn fifo(&mut self, name: &'static str) -> u16 {
        self.word_fifo.get_mut(name).and_then(|v| {
            if v.is_empty() {
                None
            } else {
                Some(v.remove(0))
            }
        }).unwrap_or(0)
    }
    fn fifo_ptr(&mut self, name: &'static str) -> FarPtr {
        self.far_fifo.get_mut(name).and_then(|v| {
            if v.is_empty() {
                None
            } else {
                Some(v.remove(0))
            }
        }).unwrap_or(FarPtr::NULL)
    }
}

impl CommandSys for MockSys {
fn trio_reg55(&mut self) { self.log("trio_reg55()"); }
fn new_obj(&mut self, heap: &mut Heap, cb: u16) -> Far { self.log(format!("new({cb:#x})")); heap.alloc(cb).expect("heap slot") }
fn eh_release55(&mut self, old: Far) -> u16 { let v = self.fifo("eh_release55"); self.log(format!("eh_release55({:#x})", old)); v }
fn o48_swap(&mut self, p: Far) { self.log(format!("o48_swap({:#x})", p)); }
fn o48_swap_at(&mut self, addr: FieldAddr) { self.log(format!("o48_swap_at({})", self.fa(addr))); }
    fn o48_swap_w(&mut self, addr: FieldAddr, a: u16, b: u16) {
        self.log(format!("o48_swap_w({},{:#x},{:#x})", self.fa(addr), a, b));
        self.fields.insert((addr.obj, addr.off), (a as u32) | ((b as u32) << 16));
    }
fn o48_clear(&mut self, addr: FieldAddr) {
        self.log(format!("o48_clear({})", self.fa(addr)));
        self.fields.insert((addr.obj, addr.off), 0);
    }
fn o48_base(&mut self, p: Far) { self.log(format!("o48_base({:#x})", p)); }
fn o48_rel(&mut self, p: Far) { self.log(format!("o48_rel({:#x})", p)); }
fn o48_set_base(&mut self, v: u32, this: Far) {
    self.log(format!("o48_set_base({:#x},{:#x})", v, this));
}
fn subobj_set_long(&mut self, obj: Far, v: u32) {
    self.log(format!("subobj_set_long({:#x},{:#x})", obj, v));
}
fn tally_free55(&mut self, obj: Far) -> u16 {
    let v = self.fifo("tally_free55");
    self.log(format!("tally_free55({:#x})", obj));
    v
}
fn vtable_delete(&mut self, obj: Far, flag: u16) {
    self.log(format!("vtable_delete({:#x},{:#x})", obj, flag));
}
fn o37_init(&mut self, p: Far) { self.log(format!("o37_init({:#x})", p)); }
fn o4_init(&mut self, p: Far) { self.log(format!("o4_init({:#x})", p)); }
fn o16_init(&mut self, p: Far) { self.log(format!("o16_init({:#x})", p)); }
fn o29_strdtor(&mut self, cell: u16) { self.log(format!("o29_strdtor({:#x})", cell)); }
fn o29_strctor(&mut self, cell: u16) { self.log(format!("o29_strctor({:#x})", cell)); }
fn o29_str(&mut self, cell: u16) { self.log(format!("o29_str({:#x})", cell)); }
fn o29_stamp(&mut self, cell: u16, v: u16) {
        self.log(format!("o29_stamp({:#x},{:#x})", cell, v));
        self.stamps.insert(cell, v);
    }
fn o29_guard(&mut self, cell: u16) { self.log(format!("o29_guard({:#x})", cell)); }
fn o40_get(&mut self, h: FarPtr) -> FarPtr { let v = self.fifo_ptr("o40_get"); self.log(format!("o40_get({:#x})", h.0)); v }
fn o40_get2(&mut self, h: Far) -> FarPtr { let v = self.fifo_ptr("o40_get2"); self.log(format!("o40_get2({:#x})", h)); v }
fn o40_rel(&mut self, h: Far, i: u32) { self.log(format!("o40_rel({:#x},{:#x})", h,i)); }
fn o40_tail(&mut self, h: Far) { self.log(format!("o40_tail({:#x})", h)); }
fn o42_sync2(&mut self, h: Far) { self.log(format!("o42_sync2({:#x})", h)); }
fn o12_q(&mut self, p: FarPtr) -> FarPtr { let v = self.fifo_ptr("o12_q"); self.log(format!("o12_q({:#x})", p.0)); v }
fn o49_q(&mut self, p: FarPtr) -> FarPtr { let v = self.fifo_ptr("o49_q"); self.log(format!("o49_q({:#x})", p.0)); v }
fn o51_03fc(&mut self) { self.log("o51_03fc()"); }
fn o51_041f(&mut self) { self.log("o51_041f()"); }
fn o10_12cd(&mut self, a: u16, b: u16) { self.log(format!("o10_12cd({:#x},{:#x})", a,b)); }
fn apiv_s324(&mut self, h: u32, q: FarPtr, v: u16) -> u16 { self.log(format!("apiv_s324({:#x},{:#x},{:#x})", h,q.0,v)); self.fifo("apiv_s324") }
fn apiv_s328(&mut self, v: u16, q: FarPtr) -> u16 { self.log(format!("apiv_s328({:#x},{:#x})", v,q.0)); self.fifo("apiv_s328") }
fn apiv_s338(&mut self, v: u16, q: FarPtr) -> u16 { self.log(format!("apiv_s338({:#x},{:#x})", v,q.0)); self.fifo("apiv_s338") }
fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16 {
        self.log(format!("read_word_field({:#x},{:#x})", p.0, off));
        self.host_words.get(&(p.0, off)).copied().unwrap_or(0)
    }
fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32 {
        self.log(format!("read_dword_field({:#x},{:#x})", p.0, off));
        self.host_dwords.get(&(p.0, off)).copied().unwrap_or(0)
    }
fn o16_08b1(&mut self, t: Far, w: u16) { self.log(format!("o16_08b1({:#x},{:#x})", t,w)); }
fn o37_1c81(&mut self, t: Far, w: u16) { self.log(format!("o37_1c81({:#x},{:#x})", t,w)); }
fn o4_2790(&mut self, t: Far, w: u16) { self.log(format!("o4_2790({:#x},{:#x})", t,w)); }
fn o29_0951(&mut self, t: Far, w: u16) { self.log(format!("o29_0951({:#x},{:#x})", t,w)); }
fn o47_0a60(&mut self, t: Far, w: u16) { self.log(format!("o47_0a60({:#x},{:#x})", t,w)); }
fn o54_0c38(&mut self, t: Far, w: u16) { self.log(format!("o54_0c38({:#x},{:#x})", t,w)); }
fn o16_08e1(&mut self, t: Far, w: u16) { self.log(format!("o16_08e1({:#x},{:#x})", t,w)); }
fn o37_1ccc(&mut self, t: Far, w: u16) { self.log(format!("o37_1ccc({:#x},{:#x})", t,w)); }
fn o4_27c0(&mut self, t: Far, w: u16) { self.log(format!("o4_27c0({:#x},{:#x})", t,w)); }
fn o29_0a51(&mut self, t: Far, w: u16) { self.log(format!("o29_0a51({:#x},{:#x})", t,w)); }
fn o47_0b88(&mut self, t: Far, w: u16) { self.log(format!("o47_0b88({:#x},{:#x})", t,w)); }
fn o54_0c60(&mut self, t: Far, w: u16) { self.log(format!("o54_0c60({:#x},{:#x})", t,w)); }
fn o17_0785(&mut self, t: Far, a: u16, b: u16) -> u16 { let v = self.fifo("o17_0785"); self.log(format!("o17_0785({:#x},{:#x},{:#x})", t,a,b)); v }
fn o17_08af(&mut self, t: Far, a: u16, b: u16) -> u16 { let v = self.fifo("o17_08af"); self.log(format!("o17_08af({:#x},{:#x},{:#x})", t,a,b)); v }
fn o17_09d3(&mut self, t: Far, a: u16, b: u16) -> u16 { let v = self.fifo("o17_09d3"); self.log(format!("o17_09d3({:#x},{:#x},{:#x})", t,a,b)); v }
fn o37_cmd7(&mut self, p: FieldAddr, si: u16, a: u16, b: u16, i: u16, mode: u16, w1e: u16, w1c: u16) -> u16 { let v = self.fifo("o37_cmd7"); self.log(format!("o37_cmd7({},{:#x},{:#x},{:#x},{:#x},{:#x},{:#x},{:#x})", self.fa(p),si,a,b,i,mode,w1e,w1c)); v }
fn o4_cmd7(&mut self, p: FieldAddr) -> u16 { let v = self.fifo("o4_cmd7"); self.log(format!("o4_cmd7({})", self.fa(p))); v }
fn o37_10bd(&mut self, t: Far, a: u16, b: u16, c: u16, d: u16) -> u16 { let v = self.fifo("o37_10bd"); self.log(format!("o37_10bd({:#x},{:#x},{:#x},{:#x},{:#x})", t,a,b,c,d)); v }
fn o4_130d(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o4_130d"); self.log(format!("o4_130d({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o37_1348(&mut self, t: Far, w: u16) -> u16 { let v = self.fifo("o37_1348"); self.log(format!("o37_1348({:#x},{:#x})", t,w)); v }
fn o37_13a1(&mut self, t: Far, w: u16) -> u16 { let v = self.fifo("o37_13a1"); self.log(format!("o37_13a1({:#x},{:#x})", t,w)); v }
fn o37_13fa(&mut self, t: Far, w: u16) -> u16 { let v = self.fifo("o37_13fa"); self.log(format!("o37_13fa({:#x},{:#x})", t,w)); v }
fn o37_1436(&mut self, t: Far, w: u16) -> u16 { let v = self.fifo("o37_1436"); self.log(format!("o37_1436({:#x},{:#x})", t,w)); v }
fn o37_098c(&mut self, t: Far, w: u16) -> u16 { let v = self.fifo("o37_098c"); self.log(format!("o37_098c({:#x},{:#x})", t,w)); v }
fn o4_0daa(&mut self, t: Far, w: u16) -> u16 { let v = self.fifo("o4_0daa"); self.log(format!("o4_0daa({:#x},{:#x})", t,w)); v }
fn o37_0d84(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o37_0d84"); self.log(format!("o37_0d84({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o4_0f2b(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o4_0f2b"); self.log(format!("o4_0f2b({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o4_1274(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o4_1274"); self.log(format!("o4_1274({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o29_10ec(&mut self, t: Far, b: u16, c: u16) -> u16 { let v = self.fifo("o29_10ec"); self.log(format!("o29_10ec({:#x},{:#x},{:#x})", t,b,c)); v }
fn o54_0ab9(&mut self, t: Far, b: u16, c: u16) -> u16 { let v = self.fifo("o54_0ab9"); self.log(format!("o54_0ab9({:#x},{:#x},{:#x})", t,b,c)); v }
fn o4_196a(&mut self, t: Far, b: u16, c: u16) -> u16 { let v = self.fifo("o4_196a"); self.log(format!("o4_196a({:#x},{:#x},{:#x})", t,b,c)); v }
fn o37_189b(&mut self, t: Far, a: u16, b: u16) -> u16 { let v = self.fifo("o37_189b"); self.log(format!("o37_189b({:#x},{:#x},{:#x})", t,a,b)); v }
fn o37_194d(&mut self, t: Far, a: u16, b: u16) -> u16 { let v = self.fifo("o37_194d"); self.log(format!("o37_194d({:#x},{:#x},{:#x})", t,a,b)); v }
fn o54_0a20(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o54_0a20"); self.log(format!("o54_0a20({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o37_19c6(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o37_19c6"); self.log(format!("o37_19c6({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o16_063d(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o16_063d"); self.log(format!("o16_063d({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o37_1254(&mut self, t: Far, a: u16, b: u16, c: u16, d: u16, e: u16) -> u16 { let v = self.fifo("o37_1254"); self.log(format!("o37_1254({:#x},{:#x},{:#x},{:#x},{:#x},{:#x})", t,a,b,c,d,e)); v }
fn o37_1058(&mut self, t: Far, a: u16, b: u16, c: u16) { self.log(format!("o37_1058({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); }
fn o37_12bd(&mut self, t: Far, a: u16, b: u16, c: u16, d: u16) -> u16 { let v = self.fifo("o37_12bd"); self.log(format!("o37_12bd({:#x},{:#x},{:#x},{:#x},{:#x})", t,a,b,c,d)); v }
fn o4_166e(&mut self, t: Far, a: u16, b: u16) -> u16 { let v = self.fifo("o4_166e"); self.log(format!("o4_166e({:#x},{:#x},{:#x})", t,a,b)); v }
fn o37_11f1(&mut self, t: Far, a: u16, b: u16, c: u16, d: u16) -> u16 { let v = self.fifo("o37_11f1"); self.log(format!("o37_11f1({:#x},{:#x},{:#x},{:#x},{:#x})", t,a,b,c,d)); v }
fn o37_1194(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o37_1194"); self.log(format!("o37_1194({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o37_1137(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o37_1137"); self.log(format!("o37_1137({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o37_1ace(&mut self, t: Far, a: u16, b: u16, c: u16, d: u16) -> u16 { let v = self.fifo("o37_1ace"); self.log(format!("o37_1ace({:#x},{:#x},{:#x},{:#x},{:#x})", t,a,b,c,d)); v }
fn o4_17bc(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o4_17bc"); self.log(format!("o4_17bc({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o4_16b2(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o4_16b2"); self.log(format!("o4_16b2({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o37_1ebc(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o37_1ebc"); self.log(format!("o37_1ebc({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o47_0f8f(&mut self, t: Far, w: u16) -> u16 { let v = self.fifo("o47_0f8f"); self.log(format!("o47_0f8f({:#x},{:#x})", t,w)); v }
fn o4_187e(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o4_187e"); self.log(format!("o4_187e({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o37_1f74(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o37_1f74"); self.log(format!("o37_1f74({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o4_190b(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16 { let v = self.fifo("o4_190b"); self.log(format!("o4_190b({:#x},{:#x},{:#x},{:#x})", t,a,b,c)); v }
fn o48_1dad(&mut self, t: Far) { self.log(format!("o48_1dad({:#x})", t)); }
fn o37_1ba1(&mut self, t: Far) { self.log(format!("o37_1ba1({:#x})", t)); }
fn o54_0c0d(&mut self, t: Far) { self.log(format!("o54_0c0d({:#x})", t)); }
fn o37_swap(&mut self, p: FieldAddr) { self.log(format!("o37_swap({})", self.fa(p))); }
fn o54_warn(&mut self, p: FieldAddr) { self.log(format!("o54_warn({})", self.fa(p))); }
fn o37_1996(&mut self, t: Far, a: u16, b: u16) -> u16 { let v = self.fifo("o37_1996"); self.log(format!("o37_1996({:#x},{:#x},{:#x})", t,a,b)); v }
fn o54_0c9d(&mut self, t: Far, a: u16, b: u16) -> u16 { let v = self.fifo("o54_0c9d"); self.log(format!("o54_0c9d({:#x},{:#x},{:#x})", t,a,b)); v }
fn o37_get(&mut self, p: FieldAddr) -> u16 { let v = self.fifo("o37_get"); self.log(format!("o37_get({})", self.fa(p))); v }
fn o54_get(&mut self, p: FieldAddr) -> u16 { let v = self.fifo("o54_get"); self.log(format!("o54_get({})", self.fa(p))); v }
fn o37_cmd_mega(&mut self, p: FieldAddr) { self.log(format!("o37_cmd_mega({})", self.fa(p))); }
fn o4_cmd_mega(&mut self, p: FieldAddr) { self.log(format!("o4_cmd_mega({})", self.fa(p))); }
fn o37_cmd2(&mut self, p: FieldAddr) { self.log(format!("o37_cmd2({})", self.fa(p))); }
fn o4_cmd2(&mut self, p: FieldAddr) { self.log(format!("o4_cmd2({})", self.fa(p))); }
fn o16_vt(&mut self, p: FieldAddr) { self.log(format!("o16_vt({})", self.fa(p))); }
fn o17_vt(&mut self, p: FieldAddr) { self.log(format!("o17_vt({})", self.fa(p))); }
fn o47_big(&mut self, p: FieldAddr) { self.log(format!("o47_big({})", self.fa(p))); }
fn ord50_self(&mut self, p: FieldAddr) { self.log(format!("ord50_self({})", self.fa(p))); }
fn o54_init(&mut self, p: FieldAddr) { self.log(format!("o54_init({})", self.fa(p))); }
}

// ---------------------------------------------------------------- fixture

/// A fresh 0x100 world on the modeled heap (the C's `New(0x100)` + the
/// ctor's stamping, via [ctor3] where a gate wants the full ladder).
fn fixture() -> (Heap, MockSys, Far) {
    let mut heap = Heap::default();
    let sys = MockSys::new();
    let this = heap.alloc(WORLD_SIZE).expect("heap slot");
    heap.put(this, Obj::World(Box::default()));
    (heap, sys, this)
}

// ------------------------------------------------------------------ gates

#[test]
fn the_export_table_is_the_forty_one_ordinal_farm() {
    // PO1D87: the RUN [0x2356,0x23a8) 82 B is the dispatch residue —
    // 41 entry WORDS = ordinals 4..44, exactly this module's fn
    // inventory (4 PP0334 + 32 PQ0E6E + 5 PO1D87 = 41).
    assert_eq!(DISPATCH.len(), 41);
    assert_eq!(DISPATCH_RUN + DISPATCH_RUN_SIZE, 0x23a8);
    assert_eq!((DISPATCH_RUN..DISPATCH_RUN + DISPATCH_RUN_SIZE).count(), 82);
    assert_eq!(
        DISPATCH.iter().map(|h| h.ord).collect::<Vec<_>>(),
        (4u16..45).collect::<Vec<_>>(),
        "the export ordinals are contiguous 4..44"
    );
    // offsets as law: strictly increasing INSIDE each census block (the
    // PQ 8..38 / PO1D87 40..44 renders; ord 39's offset is unrendered).
    let block = |lo: u16, hi: u16| -> Vec<u16> {
        DISPATCH
            .iter()
            .filter(|h| h.ord >= lo && h.ord <= hi && h.offset != 0)
            .map(|h| h.offset)
            .collect()
    };
    for w in block(4, 38).windows(2) {
        assert!(w[0] < w[1], "offsets ascend: {:#x} then {:#x}", w[0], w[1]);
    }
    for w in block(40, 44).windows(2) {
        assert!(w[0] < w[1], "the PO1D87 tail ascends: {:#x} then {:#x}", w[0], w[1]);
    }
    // spot rows the headers pin (module @ offset):
    let row = |ord: u16| DISPATCH.iter().find(|h| h.ord == ord).unwrap();
    assert_eq!((row(4).offset, row(4).port), (0x079e, "dtor4"));
    assert_eq!((row(7).offset, row(7).port), (0x0c38, "cmd7"));
    assert_eq!((row(8).offset, row(8).port), (0x0e6e, "register8"));
    assert_eq!((row(17).offset, row(17).port), (0x1388, "drop17"));
    assert_eq!((row(20).offset, row(20).port), (0x1550, "qry20"));
    assert_eq!((row(29).offset, row(29).port), (0x1a8e, "cmd29"));
    assert_eq!((row(40).offset, row(40).port), (0x1d87, "reset34 (twin render: reset40)"));
    assert_eq!((row(43).offset, row(43).port), (0x1e96, "fwd35 (header relay43: 0x10 cell read)"));
    assert_eq!((row(44).offset, row(44).port), (0x21d4, "mega44"));
    assert_eq!(row(44).offset, 0x21d4);
    assert!(row(44).offset < DISPATCH_RUN, "the fn44 body precedes the table RUN");
    // the registration prologue (PP0334 BYTE-IDENTITY): the trio twins
    // + the ctor fn3 ride ahead of the export table.
    assert_eq!(TRIO_OFFSETS, [0x0000, 0x002a, 0x0104]);
    assert_eq!(CTOR_OFFSET, 0x0334);
    // every rendered port name is unique (the 31-distinct-bodies law)
    let mut ports: Vec<&str> = DISPATCH.iter().map(|h| h.port).collect();
    ports.sort_unstable();
    let n = ports.len();
    ports.dedup();
    assert_eq!(ports.len(), n, "one fn per handler, no shared bodies");
}

#[test]
fn the_ctor_ladder_is_the_c_call_order_and_stamps_the_vt() {
    let (mut heap, mut sys) = (Heap::default(), MockSys::new());
    let p = ctor3(&mut heap, &mut sys);
    assert_eq!(p, 1, "the C's New(0x100) rides the modeled heap");
    assert_eq!(
        sys.calls,
        vec![
            "trio_reg55()",
            "new(0xb4)",
            "o48_base(0x1)",
            "o37_init(0x1)",
            "o4_init(0x1)",
            "o16_init(0x1)",
        ],
        "PP0334 fn3: trio 0x0348, New 0x034a, ord48Base 0x035c, the vt
         stamp (this+0 = 0x2380, this+2 = 0x2378; the field stores
         below), ord37Init 0x0372, ord4Init 0x0388, ord16Init 0x039e"
    );
    // Round 83: BOTH the ctor and the dtor stamp {+0: 0x2380 (literal),
    // +2: 0x2378 (the seg50-relative fixup)}.
    let w = world_ref(&heap, p);
    assert_eq!(w.word(0), 0x2380, "[this+0] = 0x2380 (literal)");
    assert_eq!(w.word(2), 0x2378, "[this+2] = 0x2378 (the seg50 fixup)");
}

#[test]
fn the_dtor_refunds_the_instcount_seven_times_then_releases() {
    // PP0334 fn4 (round 83 byte law): trio, `dec dword ss:[0x10]`
    // FIRST, the vt stamp {+0: 0x2380, +2: 0x2378}, then SEVEN arms
    // over the +0x18..0x30 slots — null-guard; seg55:0x30b tally-free
    // (movzx += gInstCount); vtable slot-0 delete with flag 3 — then
    // ord48Rel 0x0ce2-class.
    let (mut heap, mut sys, this) = fixture();
    {
        let w = world(&mut heap, this);
        for (i, slot) in [0x18u16, 0x1c, 0x20, 0x24, 0x28, 0x2c, 0x30].iter().enumerate() {
            w.set_tbl(*slot, 0xa0 + i as Far);
        }
        w.set_word(0, WORLD_VT_RESET);
        w.set_word(2, WORLD_VT);
    }
    for r in 1..=7u16 {
        sys.ret("tally_free55", r);
    }
    let mut tally = Tally(100);
    dtor4(&mut heap, &mut sys, this, &mut tally);
    assert_eq!(tally.0, 127, "dec first (99), then movzx refunds 1..=7 ride ss:[0x10]");
    let mut want = vec!["trio_reg55()".to_string()];
    for i in 0..7 {
        want.push(format!("tally_free55({:#x})", 0xa0 + i));
        want.push(format!("vtable_delete({:#x},{:#x})", 0xa0 + i, 3));
    }
    want.push(format!("o48_rel({:#x})", this));
    assert_eq!(sys.calls, want);
    let w = world_ref(&heap, this);
    assert_eq!(w.word(0), 0x2380, "[this+0] = 0x2380");
    assert_eq!(w.word(2), 0x2378, "[this+2] = 0x2378 (the seg50 fixup)");
}

#[test]
fn set10_broadcasts_to_the_seven_subobjects_and_clear10_keeps_the_add_form() {
    // fn5 (round 83 byte law): seg48:0x1d29(v, this); SEVEN vtable
    // slot-8 arms over the +0x18..0x30 sub-object dwords; the tail
    // cmd7(this, 0). fn6 keeps the ord48:0x1d4a clear add-form.
    let (mut heap, mut sys, this) = fixture();
    {
        let w = world(&mut heap, this);
        for (i, slot) in [0x18u16, 0x1c, 0x20, 0x24, 0x28, 0x2c, 0x30].iter().enumerate() {
            w.set_tbl(*slot, 0xb0 + i as Far);
        }
    }
    set10(&mut heap, &mut sys, this, 0xabcd);
    clear10(&mut sys, this, 5);
    let mut want = vec![format!("o48_set_base({:#x},{:#x})", 0xabcd, this)];
    for i in 0..7 {
        want.push(format!("subobj_set_long({:#x},{:#x})", 0xb0 + i, 0xabcd));
    }
    // the cmd7(this, 0) tail: the port's cmd7 opens with the o37 call
    // on the zeroed arg wire (the farm gate — the C's fn7 sees mode 0).
    want.push(format!(
        "o37_cmd7(f{:#x}+0x0,0x0,0x0,0x0,0x0,0x0,0x0,0xb1)",
        this
    ));
    assert_eq!(sys.calls[..9], want[..], "the broadcast ladder + the cmd7 tail open");
    assert_eq!(sys.fields[&(this, 0xa)], 0);
}

#[test]
fn cmd7_is_the_farm_prototype_both_arms() {
    // PP0334 fn7: FARMCHK(0x2f08) -> Ord37Cmd(+= ax) -> Ord40Get([this+8])
    // -> (pair cmp; the rendering's null arm) -> Ord4Cmd(+= ax) -> tail
    // dtor 0x2e53. Frame: si = mode; the [this+0x1c/0x1e] push pair IS
    // the +0x1c far slot's (seg, off) words.
    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_cmd7", 3);
    sys.ret("o4_cmd7", 2);
    {
        let w = world(&mut heap, this);
        w.set_cell(0, 7); // the head arm fires
        w.set_word(0x1c, 0xabcd);
        w.set_word(0x1e, 0x1234);
        w.set_tbl(8, 0x90); // [this+8]
    }
    cmd7(&mut heap, &mut sys, this, 0x11, 0x22, 0x33, 0);
    assert_eq!(
        sys.calls,
        vec![
            "o29_strdtor(0x2f08)".to_string(),
            format!("o37_cmd7(f{:#x}+0x0,0x0,0x11,0x22,0x33,0x0,0x1234,0xabcd)", this),
            format!("o40_get({:#x})", 0x90),
            format!("o4_cmd7(f{:#x}+0x0)", this),
            "o29_strdtor(0x2f08)".to_string(),
        ],
        "the prototype's five-call ladder, in order"
    );
    assert_eq!(world_ref(&heap, this).cell(0), 5, "7 -dtor-> 0 +3 +2 (+= ax rides)");

    // arm 2: cell == 0 (no head dtor), the handle requery NON-null (no
    // ord4 arm), the tail arm rides (cell == 0 after the += ax).
    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_cmd7", 0);
    sys.ret_ptr("o40_get", FarPtr(0x12345678));
    cmd7(&mut heap, &mut sys, this, 1, 2, 3, 4);
    assert_eq!(
        sys.calls,
        vec![
            format!("o37_cmd7(f{:#x}+0x0,0x4,0x1,0x2,0x3,0x4,0x0,0x0)", this),
            "o40_get(0x0)".to_string(),
            "o29_strdtor(0x2f08)".to_string(),
        ],
        "si = mode rides the call; the o37 words rode (0,0)"
    );
    assert_eq!(world_ref(&heap, this).cell(4), 0, "cell += 0 stays 0 -> the tail fires");
}

#[test]
fn register8_sweeps_thirteen_slots_then_the_sync_and_tail() {
    // fn8 @ 0x0e6e: Ord48SwapW(this+8, a, b) head, O51_03fc, the
    // o16/o37/o4/o29/o47/o54 ladder x2 (EVERY call rides [this+0x14]),
    // the [0x16]==1 sync arm, the o40:1f09 tail.
    let (mut heap, mut sys, this) = fixture();
    {
        let w = world(&mut heap, this);
        w.set_word(0x14, 0x2a);
        w.set_tbl(0x8, 0x80);
        w.set_tbl(0x18, 0x180);
        w.set_tbl(0x1c, 0x1c0);
        w.set_tbl(0x20, 0x200);
        w.set_tbl(0x28, 0x280);
        w.set_tbl(0x2c, 0x2c0);
        w.set_tbl(0x30, 0x300);
        w.set_word(0x16, 1); // the sync arm fires
    }
    register8(&mut heap, &mut sys, this, 0x1111, 0x2222);
    assert_eq!(
        sys.calls,
        vec![
            format!("o48_swap_w(f{:#x}+0x8,0x1111,0x2222)", this),
            "o51_03fc()".to_string(),
            "o16_08b1(0x180,0x2a)".to_string(),
            "o37_1c81(0x1c0,0x2a)".to_string(),
            "o4_2790(0x200,0x2a)".to_string(),
            "o29_0951(0x280,0x2a)".to_string(),
            "o47_0a60(0x2c0,0x2a)".to_string(),
            "o54_0c38(0x300,0x2a)".to_string(),
            "o16_08e1(0x180,0x2a)".to_string(),
            "o37_1ccc(0x1c0,0x2a)".to_string(),
            "o4_27c0(0x200,0x2a)".to_string(),
            "o29_0a51(0x280,0x2a)".to_string(),
            "o47_0b88(0x2c0,0x2a)".to_string(),
            "o54_0c60(0x300,0x2a)".to_string(),
            "o42_sync2(0x80)".to_string(),
            "o40_tail(0x80)".to_string(),
        ]
    );

    // the sync flag at 0 skips only the 0x0fe2 arm — the tail is
    // unconditional (0x0ff5).
    let (mut heap, mut sys, this) = fixture();
    world(&mut heap, this).set_word(0x16, 0);
    register8(&mut heap, &mut sys, this, 0, 0);
    assert!(!sys.calls.iter().any(|c| c.starts_with("o42_sync2")));
    assert_eq!(sys.calls.last().unwrap(), "o40_tail(0x0)");
}

#[test]
fn view10_selects_the_three_o17_arms_and_tails_o10() {
    // fn10 @ 0x108c: mode 0/1/2 -> o17:0785/08af/09d3; args ride (b, a);
    // the o10:12cd(b, a) tail is UNCONDITIONAL (also for mode 3).
    for (mode, arm) in [(0u16, "o17_0785"), (1, "o17_08af"), (2, "o17_09d3")] {
        let (mut heap, mut sys, this) = fixture();
        world(&mut heap, this).set_tbl(0x24, 0x240);
        view10(&mut heap, &mut sys, this, 0xaa, 0xbb, mode);
        assert_eq!(
            sys.calls,
            vec![format!("{arm}(0x240,0xbb,0xaa)"), "o10_12cd(0xbb,0xaa)".to_string()],
            "mode {mode}"
        );
    }
    let (mut heap, mut sys, this) = fixture();
    view10(&mut heap, &mut sys, this, 0xaa, 0xbb, 3);
    assert_eq!(sys.calls, vec!["o10_12cd(0xbb,0xaa)"]);
}

#[test]
fn drop17_is_the_signed_dec_counter_ladder() {
    // fn17 @ 0x1388: cell-- ; `> 0` early return (0x13b3 jg); `< 0` ->
    // the 0x2ffe dtor + cell = 0; then h != 0 -> Ord40Rel(h, (LONG)(int)si).
    // case A: 3 -> 2, early return, no release.
    let (mut heap, mut sys, this) = fixture();
    {
        let w = world(&mut heap, this);
        w.set_cell(2, 3);
        w.set_tbl(8, 0x80);
    }
    drop17(&mut heap, &mut sys, this, 2);
    assert!(sys.calls.is_empty(), "0x13b3 jg returns at 0x1414");
    assert_eq!(world_ref(&heap, this).cell(2), 2);

    // case B: 1 -> 0 (not < 0): no dtor, the release rides the sext.
    let (mut heap, mut sys, this) = fixture();
    {
        let w = world(&mut heap, this);
        w.set_cell(2, 1);
        w.set_tbl(8, 0x80);
    }
    drop17(&mut heap, &mut sys, this, 2);
    assert_eq!(sys.calls, vec!["o40_rel(0x80,0x2)"]);
    assert_eq!(world_ref(&heap, this).cell(2), 0);

    // case C: 0 -> 0xffff (i16 -1 < 0): the 0x2ffe dtor + cell = 0 +
    // the release with the (LONG)(int)si sext of 0xffff.
    let (mut heap, mut sys, this) = fixture();
    world(&mut heap, this).set_tbl(8, 0x80);
    drop17(&mut heap, &mut sys, this, 0xffff);
    assert_eq!(sys.calls, vec!["o29_strdtor(0x2ffe)", "o40_rel(0x80,0xffffffff)"]);
    assert_eq!(world_ref(&heap, this).cell(0xffff), 0);

    // case D: h == 0: the release arm is gated on TBL(8) != 0 (0x13f9).
    let (mut heap, mut sys, this) = fixture();
    world(&mut heap, this).set_cell(1, 1);
    drop17(&mut heap, &mut sys, this, 1);
    assert!(sys.calls.is_empty(), "TBL(8) == 0 skips Ord40Rel");
}

#[test]
fn farm_cells_address_si_mul_two_plus_0x34_and_wrap() {
    // the FARMCELL macro + the "every call result rides += ax" law.
    assert_eq!(0xffffu16.wrapping_mul(2).wrapping_add(CELL_BASE), 0x32);
    let (mut heap, _sys, this) = fixture();
    {
        let w = world(&mut heap, this);
        w.set_word(0x36, 0x1234); // si = 1 -> 0x34 + 2
        assert_eq!(w.cell(1), 0x1234);
        w.add_cell(1, 0xffff);
        assert_eq!(w.cell(1), 0x1233, "+= ax wraps u16");
        w.add_cell(1, 3);
        assert_eq!(w.cell(1), 0x1236);
        // si = 0xffff: address 0x1032 wraps the 0x100-byte block into
        // 0x32 (the heap neighbourhood beyond 0x100 is environment).
        w.set_word(0x32, 0xbeef);
        assert_eq!(w.cell(0xffff), 0xbeef);
        // the si < 0x40 field covers 0x34..0xb4 (the fn34 reset's span).
        w.set_cell(0x3f, 0x5a5a);
        assert_eq!(w.word(0x34 + 0x3f * 2), 0x5a5a);
    }
}

#[test]
fn the_farm_macros_expand_per_handler_head_and_tail() {
    // fn16 @ 0x12e5: FARMCHK(0x2fb4) -> o37:098c += -> o4:0daa += ->
    // FARMTAIL(0x2fe1). Head arm (cell != 0) dtors + zeroes; the tail
    // arm fires when the summed += ax rides leave the cell at 0.
    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_098c", 0x8000);
    sys.ret("o4_0daa", 0x8000);
    world(&mut heap, this).set_cell(9, 0x55aa);
    cmd16(&mut heap, &mut sys, this, 9);
    assert_eq!(
        sys.calls,
        vec![
            "o29_strdtor(0x2fb4)".to_string(),
            "o37_098c(0x0,0x9)".to_string(),
            "o4_0daa(0x0,0x9)".to_string(),
            "o29_strdtor(0x2fe1)".to_string(),
        ],
        "the head arm fires (cell != 0) and zeroes; the summed rides
         0 + 0x8000 + 0x8000 WRAP back to 0, so the tail arm fires"
    );
    assert_eq!(world_ref(&heap, this).cell(9), 0);

    // head quiet (cell 0), tail firing (sum lands 0: 0x7ed3 + 0x812d =
    // 0x10000 wraps to 0):
    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_098c", 0x7ed3);
    sys.ret("o4_0daa", 0x812d);
    cmd16(&mut heap, &mut sys, this, 1);
    assert_eq!(
        sys.calls,
        vec![
            "o37_098c(0x0,0x1)".to_string(),
            "o4_0daa(0x0,0x1)".to_string(),
            "o29_strdtor(0x2fe1)".to_string(),
        ]
    );
    assert_eq!(world_ref(&heap, this).cell(1), 0);
}

#[test]
fn pick14_and_15_guard_the_minus_one_slot() {
    // fn14/15 @ 0x125b/0x12a0: the o51 probe ALWAYS rides; the cell +=
    // only when si != -1.
    let (mut heap, mut sys, this) = fixture();
    pick14(&mut heap, &mut sys, this, 0xffff);
    assert_eq!(sys.calls, vec!["o51_03fc()"]);
    sys.calls.clear();
    pick15(&mut heap, &mut sys, this, 0xffff);
    assert_eq!(sys.calls, vec!["o51_041f()"]);

    sys.calls.clear();
    sys.ret("o37_13fa", 4);
    pick14(&mut heap, &mut sys, this, 2);
    assert_eq!(sys.calls, vec!["o51_03fc()", "o37_13fa(0x0,0x2)"]);
    assert_eq!(world_ref(&heap, this).cell(2), 4);
    sys.calls.clear();
    sys.ret("o37_1436", 1);
    pick15(&mut heap, &mut sys, this, 2);
    assert_eq!(world_ref(&heap, this).cell(2), 5);
}

#[test]
fn long_args_ride_as_word_halves_at_the_far_cell() {
    // the owner-shapes class-4 law (fn18 header): a LONG arg rides the
    // call cell as (lo, hi) — fn27's o37:1254 (add sp,0x12, TWO LONGs),
    // fn29's o37:12bd (the C rides the LOW HALF TWICE — 0x1ae5), and
    // fn11's o40-compare `r == b` arm.
    let (mut heap, mut sys, this) = fixture();
    world(&mut heap, this).set_tbl(0x1c, 0x1c0);
    sys.ret("o37_1254", 1);
    cmd27(&mut heap, &mut sys, this, 0x11223344, 0x55667788, 2);
    assert_eq!(sys.calls, vec![
        "o37_1254(0x1c0,0x3344,0x1122,0x7788,0x5566,0x2)".to_string()
    ]);
    assert_eq!(world_ref(&heap, this).cell(2), 1);

    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_12bd", 6);
    sys.ret_ptr("o40_get2", FarPtr(0x11223344)); // the r == a hit
    sys.ret("o4_166e", 1);
    cmd29(&mut heap, &mut sys, this, 0x11223344, 0xbb, 2);
    assert_eq!(
        sys.calls,
        vec![
            "o37_12bd(0x0,0x3344,0x3344,0xbb,0x2)".to_string(),
            "o40_get2(0x0)".to_string(),
            "o4_166e(0x0,0xbb,0x2)".to_string(),
        ],
        "0x1ae5 pushes *(WORD*)&a and *(WORD*)((char*)&a + 0) — the SAME
         low half twice; the 0x1b0d compare hits the ord4 arm"
    );
    assert_eq!(world_ref(&heap, this).cell(2), 7, "6 + 1 (+= ax rides)");

    // fn11: the `r == b` compare (0x1193/0x1198) selects the o4:130d arm;
    // the miss rides straight to the tail.
    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_10bd", 3);
    sys.ret_ptr("o40_get2", FarPtr(0x55667788));
    sys.ret("o4_130d", 4);
    cmd11(&mut heap, &mut sys, this, 0xdeadbeef, 0x55667788, 5);
    assert_eq!(sys.calls, vec![
        "o37_10bd(0x0,0xbeef,0xdead,0x7788,0x5)".to_string(),
        "o40_get2(0x0)".to_string(),
        "o4_130d(0x0,0x7788,0x5566,0x5)".to_string(),
    ]);
    assert_eq!(world_ref(&heap, this).cell(5), 7);
}

#[test]
fn bare_bodies_keep_the_cell_ride_without_maintenance() {
    // fn12/13 (0x0e59-form 59 B): NO FARMCHK / FARMTAIL — one lcall, the
    // cell += ax; fn28 (49 B): the bare lcall, NO cell at all.
    for (f, name) in [
        (bare12 as fn(&mut Heap, &mut MockSys, Far, u16), "o37_1348"),
        (bare13 as fn(&mut Heap, &mut MockSys, Far, u16), "o37_13a1"),
    ] {
        let (mut heap, mut sys, this) = fixture();
        world(&mut heap, this).set_cell(3, 0x100);
        f(&mut heap, &mut sys, this, 3);
        assert_eq!(sys.calls, vec![format!("{name}(0x0,0x3)")]);
        assert_eq!(world_ref(&heap, this).cell(3), 0x100);
    }
    let (mut heap, mut sys, this) = fixture();
    world(&mut heap, this).set_tbl(0x1c, 0x1c0);
    bare28(&mut heap, &mut sys, this, 0x11223344, 0xbb00);
    assert_eq!(sys.calls, vec!["o37_1058(0x1c0,0x3344,0x1122,0xbb00)"]);
    assert_eq!(world_ref(&heap, this).cell(0), 0, "no cell ride on the bare arm");
}

#[test]
fn qry20_guards_double_queries_apiv_and_stamps() {
    // fn20 @ 0x1550: obj+4 <= 0 -> Ord29Guard(0x30c1); r=Ord40Get2(TBL8),
    // h=obj+8, q=Ord12Q(r), w=Ord49Q(q), v=obj+0x15; s1=APIV324(h,w,v) ->
    // stamp 0x310a; s2=APIV328(v,w) -> stamp 0x312a; cell(di)=1; the
    // DEAD tail test (the cell was just set 1).
    let (mut heap, mut sys, this) = fixture();
    let obj = FarPtr(0x1234_5600);
    sys.host_dwords.insert((obj.0, 4), 0); // <= 0 -> guard
    sys.host_dwords.insert((obj.0, 8), 0x11223344);
    sys.host_words.insert((obj.0, 0x15), 0x55);
    sys.ret_ptr("o40_get2", FarPtr(0xaa00_0000));
    sys.ret_ptr("o12_q", FarPtr(0xbb00_0000));
    sys.ret_ptr("o49_q", FarPtr(0xcc00_0000));
    sys.ret("apiv_s324", 7);
    sys.ret("apiv_s328", 9);
    qry20(&mut heap, &mut sys, this, obj, 6);
    assert_eq!(
        sys.calls,
        vec![
            "read_dword_field(0x12345600,0x4)".to_string(),
            "o29_guard(0x30c1)".to_string(),
            format!("o40_get2({:#x})", 0),
            "read_dword_field(0x12345600,0x8)".to_string(),
            format!("o12_q({:#x})", 0xaa00_0000u32),
            format!("o49_q({:#x})", 0xbb00_0000u32),
            "read_word_field(0x12345600,0x15)".to_string(),
            format!("apiv_s324({:#x},{:#x},{:#x})", 0x11223344, 0xcc00_0000u32, 0x55),
            "o29_stamp(0x310a,0x7)".to_string(),
            format!("apiv_s328({:#x},{:#x})", 0x55, 0xcc00_0000u32),
            "o29_stamp(0x312a,0x9)".to_string(),
        ],
        "the double query, chain order: 0x156a, 0x1576, 0x1589, 0x159a,
         0x15a9, 0x15bd, 0x15ce, 0x15e8 (slot 0x324), 0x15f7, 0x160c
         (slot 0x328), 0x161b"
    );
    assert_eq!(sys.stamps[&0x310a], 7);
    assert_eq!(sys.stamps[&0x312a], 9);
    assert_eq!(world_ref(&heap, this).cell(6), 1, "0x162c cell = 1");
    assert!(!sys.calls.iter().any(|c| c.contains("0x313d")), "the dead test stays dead");

    // the guard's miss arm: obj+4 = 1 -> no Ord29Guard.
    let (mut heap, mut sys, this) = fixture();
    sys.host_dwords.insert((0x9, 4), 1);
    qry20(&mut heap, &mut sys, this, FarPtr(9), 0);
    assert!(!sys.calls.iter().any(|c| c.starts_with("o29_guard")));
}

#[test]
fn watch9_chains_the_queries_and_stamps_0x2f52() {
    // fn9 @ 0x1001: r=Ord40Get2(TBL8), q=Ord12Q(r), w=Ord49Q(q),
    // v=word(r+0x15), res=APIV338(v, w), Ord29Stamp(0x2f52, res).
    let (mut heap, mut sys, this) = fixture();
    world(&mut heap, this).set_tbl(8, 0x80);
    sys.ret_ptr("o40_get2", FarPtr(0xaa00_0000));
    sys.ret_ptr("o12_q", FarPtr(0xbb00_0000));
    sys.ret_ptr("o49_q", FarPtr(0xcc00_0000));
    sys.host_words.insert((0xaa00_0000, 0x15), 0x2a);
    sys.ret("apiv_s338", 0x1234);
    watch9(&mut heap, &mut sys, this);
    assert_eq!(
        sys.calls,
        vec![
            "o40_get2(0x80)".to_string(),
            "o12_q(0xaa000000)".to_string(),
            "o49_q(0xbb000000)".to_string(),
            "read_word_field(0xaa000000,0x15)".to_string(),
            "apiv_s338(0x2a,0xcc000000)".to_string(),
            "o29_stamp(0x2f52,0x1234)".to_string(),
        ],
        "0x101e, 0x1032, 0x1046, 0x1057, 0x106b (slot 0x338), 0x107d"
    );
    assert_eq!(sys.stamps[&0x2f52], 0x1234, "the 0x2f52 stamp law");
}

#[test]
fn reset34_walks_the_slots_then_clears_the_forty_cell_field() {
    // fn34 @ 0x1d87 (fn40 census): o48:1dad(0x18), o37:1ba1(0x1c),
    // o48:1dad(0x20/0x24/0x28/0x2c), o54:0c0d(0x30), the 0x1e2a
    // 0x40-cell clear loop.
    let (mut heap, mut sys, this) = fixture();
    {
        let w = world(&mut heap, this);
        w.set_tbl(0x18, 0x11);
        w.set_tbl(0x1c, 0x22);
        w.set_tbl(0x20, 0x33);
        w.set_tbl(0x24, 0x44);
        w.set_tbl(0x28, 0x55);
        w.set_tbl(0x2c, 0x66);
        w.set_tbl(0x30, 0x77);
        for si in [0u16, 1, 0x23, 0x3f] {
            w.set_cell(si, 0x4001);
        }
    }
    reset34(&mut heap, &mut sys, this);
    assert_eq!(
        sys.calls,
        vec![
            "o48_1dad(0x11)".to_string(),
            "o37_1ba1(0x22)".to_string(),
            "o48_1dad(0x33)".to_string(),
            "o48_1dad(0x44)".to_string(),
            "o48_1dad(0x55)".to_string(),
            "o48_1dad(0x66)".to_string(),
            "o54_0c0d(0x77)".to_string(),
        ],
        "the slot walk rides the slot VALUES (the PQ TBL rendering)"
    );
    let w = world_ref(&heap, this);
    for si in 0..0x40u16 {
        assert_eq!(w.cell(si), 0, "the 0x1e31 loop clears cell {si:#x}");
    }
    // the PO1D87 twin rendering: the ADDRESS form + Ord37Swap/Ord54Warn.
    sys.calls.clear();
    reset40(&mut heap, &mut sys, this);
    assert_eq!(
        sys.calls,
        vec![
            format!("o48_swap_at(f{:#x}+0x18)", this),
            format!("o48_swap_at(f{:#x}+0x1c)", this),
            format!("o48_swap_at(f{:#x}+0x20)", this),
            format!("o48_swap_at(f{:#x}+0x24)", this),
            format!("o48_swap_at(f{:#x}+0x28)", this),
            format!("o37_swap(f{:#x}+0x0)", this),
            format!("o54_warn(f{:#x}+0x0)", this),
        ],
        "the same 0x1d87 span, the PO1D87 render (slot addresses)"
    );
}

#[test]
fn the_relay_pair_reexports_o37_and_o54_both_renders() {
    // fn35a/b @ 0x1e3a/0x1e68: the (TBL, a, b) arms; PO1D87's relay41/42
    // is the SAME segment span, the (this) address render (0x1e4c/0x1e7e
    // call ord37:0x1996 / ord54:0x0c9d).
    let (mut heap, mut sys, this) = fixture();
    {
        let w = world(&mut heap, this);
        w.set_tbl(0x1c, 0x1c0);
        w.set_tbl(0x30, 0x300);
    }
    sys.ret("o37_1996", 0x7777);
    sys.ret("o54_0c9d", 0x8888);
    assert_eq!(rel35a(&mut heap, &mut sys, this, 0xaa, 0xbb), 0x7777);
    assert_eq!(rel35b(&mut heap, &mut sys, this, 0xaa, 0xbb), 0x8888);
    assert_eq!(
        sys.calls,
        vec!["o37_1996(0x1c0,0xaa,0xbb)", "o54_0c9d(0x300,0xaa,0xbb)"]
    );
    sys.calls.clear();
    sys.ret("o37_get", 0x1111);
    sys.ret("o54_get", 0x2222);
    assert_eq!(relay41(&mut sys, this), 0x1111);
    assert_eq!(relay42(&mut sys, this), 0x2222);
    assert_eq!(
        sys.calls,
        vec![
            format!("o37_get(f{:#x}+0x0)", this),
            format!("o54_get(f{:#x}+0x0)", this),
        ]
    );
}

#[test]
fn fwd35_cs_forwards_into_the_fn29_ladder() {
    // fn35c @ 0x1e96 (the header relay43's span; PQ renders the body as
    // the 0x1eba cs-forward): it IS cmd29 — head cell 0x3360, o37:12bd,
    // the o40 compare, o4:166e, tail cell 0x338d.
    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_12bd", 2);
    sys.ret_ptr("o40_get2", FarPtr(7));
    sys.ret("o4_166e", 5);
    fwd35(&mut heap, &mut sys, this, 7, 0xbb, 1);
    assert_eq!(
        sys.calls,
        vec![
            "o37_12bd(0x0,0x7,0x7,0xbb,0x1)".to_string(),
            "o40_get2(0x0)".to_string(),
            "o4_166e(0x0,0xbb,0x1)".to_string(),
        ]
    );
    assert_eq!(world_ref(&heap, this).cell(1), 7);
}

#[test]
fn sel41_selects_fn31_or_fn32_on_the_flag() {
    // fn41 (PQ census) @ 0x1ec4: flag != 0 -> fn32 (cs -> 0x1c71);
    // else fn31 (cs -> 0x1be9).
    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_1137", 0);
    sel41(&mut heap, &mut sys, this, 0x11223344, 1, 2);
    assert_eq!(
        sys.calls,
        vec!["o37_1137(0x0,0x3344,0x1122,0x2)", "o29_strdtor(0x346b)"],
        "the fn32 sibling's own tail cell 0x346b (the select rides the whole body)"
    );
    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_1194", 0);
    sel41(&mut heap, &mut sys, this, 0x11223344, 0, 2);
    assert_eq!(
        sys.calls,
        vec!["o37_1194(0x0,0x3344,0x1122,0x2)", "o29_strdtor(0x3421)"],
        "the fn31 sibling's tail cell 0x3421"
    );
}

#[test]
fn the_o37_one_lcall_family_rides_its_cells_and_halves() {
    // fn22..fn27 + fn30..fn33 + fn36..fn39: one family shape, distinct
    // cells and distinct callees per sibling (the census: the cells are
    // the sibling's head/tail pair — 0x31a4/0x31d1 ... 0x35b0/0x35dd).
    // fn30 (two LONGs, cell 0x33aa/0x33d7):
    let (mut heap, mut sys, this) = fixture();
    world(&mut heap, this).set_cell(2, 0x4444);
    sys.ret("o37_11f1", 0x111);
    cmd30(&mut heap, &mut sys, this, 0x11223344, 0x55667788, 2);
    assert_eq!(sys.calls, vec![
        format!("o29_strdtor({:#x})", 0x33aa),
        "o37_11f1(0x0,0x3344,0x1122,0x7788,0x2)".to_string(),
    ]);
    assert_eq!(world_ref(&heap, this).cell(2), 0x111, "the head zeroes, the ride lands");
    sys.calls.clear();
    world(&mut heap, this).set_cell(2, 0);
    cmd30(&mut heap, &mut sys, this, 0, 0, 2);
    assert_eq!(sys.calls.last().unwrap(), &format!("o29_strdtor({:#x})", 0x33d7));

    // fn36: the compare-only sibling (0x1f5e/0x1f63: `r == a`), head
    // 0x34d2 / tail 0x34ff.
    let (mut heap, mut sys, this) = fixture();
    sys.ret_ptr("o40_get2", FarPtr(0x11223344));
    sys.ret("o4_17bc", 1);
    cmd36(&mut heap, &mut sys, this, 0x11223344, 8);
    assert_eq!(sys.calls, vec![
        "o40_get2(0x0)".to_string(),
        "o4_17bc(0x0,0x3344,0x1122,0x8)".to_string(),
    ], "the hit arm: 0x1f5e/0x1f63 -> o4:17bc, cell 1 -> tail quiet");
    sys.calls.clear();
    cmd36(&mut heap, &mut sys, this, 0x999, 8);
    assert_eq!(sys.calls, vec![
        "o29_strdtor(0x34d2)".to_string(),
        "o40_get2(0x0)".to_string(),
        "o29_strdtor(0x34ff)".to_string(),
    ], "the miss arm (cell 1 from run 1: head fires, zeroes; tail sees 0)");

    // fn38 (the triple) + fn39 (the pair): the cell law per sibling.
    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_1ebc", 1);
    sys.ret("o47_0f8f", 2);
    sys.ret("o4_187e", 4);
    cmd38(&mut heap, &mut sys, this, 0x11223344, 3);
    assert_eq!(sys.calls, vec![
        "o37_1ebc(0x0,0x3344,0x1122,0x3)".to_string(),
        "o47_0f8f(0x0,0x3)".to_string(),
        "o4_187e(0x0,0x3344,0x1122,0x3)".to_string(),
    ]);
    assert_eq!(world_ref(&heap, this).cell(3), 7);
    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_1f74", 2);
    sys.ret("o4_190b", 2);
    cmd39(&mut heap, &mut sys, this, 0xabcd0000, 0);
    assert_eq!(sys.calls, vec![
        "o37_1f74(0x0,0x0,0xabcd,0x0)".to_string(),
        "o4_190b(0x0,0x0,0xabcd,0x0)".to_string(),
    ]);
    assert_eq!(world_ref(&heap, this).cell(0), 4);
}

#[test]
fn mega44_is_the_twelve_call_relay_on_the_2e8c_trio() {
    // PO1D87 fn44 @ 0x21d4 TRUE 386 B: every cite the call offset; the
    // string cell trio (ctor 0x21ec / dtor 0x2224 / str 0x2278) rides
    // DGROUP 0x2e8c; the 0x2294 arm re-enters the band (ord50:0x2300).
    let (mut heap, mut sys, this) = fixture();
    mega44(&mut heap, &mut sys, this);
    assert_eq!(
        sys.calls,
        vec![
            "o29_strctor(0x2e8c)".to_string(),
            format!("o37_cmd_mega(f{:#x}+0x0)", this),
            format!("o4_cmd_mega(f{:#x}+0x0)", this),
            "o29_strdtor(0x2e8c)".to_string(),
            format!("o37_cmd2(f{:#x}+0x0)", this),
            format!("o4_cmd2(f{:#x}+0x0)", this),
            format!("o16_vt(f{:#x}+0x0)", this),
            format!("o17_vt(f{:#x}+0x0)", this),
            "o29_str(0x2e8c)".to_string(),
            format!("o47_big(f{:#x}+0x0)", this),
            format!("ord50_self(f{:#x}+0x0)", this),
            format!("o54_init(f{:#x}+0x0)", this),
        ],
        "0x21ec, 0x21fc, 0x2210, 0x2224, 0x2234, 0x2248, 0x225c, 0x226a,
         0x2278, 0x2286, 0x2294, 0x22a2 — in order"
    );
    assert_eq!(sys.calls.len(), 12);
}

#[test]
fn the_byte_arg_rides_push_ax_in_cmd21() {
    // fn21 @ 0x1657: the BYTE arg rides push ax (a full word); the
    // o29:10ec / o54:0ab9 / o4:196a triple shares it, cells
    // 0x315a/0x3187.
    let (mut heap, mut sys, this) = fixture();
    world(&mut heap, this).set_tbl(0x28, 0x280);
    world(&mut heap, this).set_tbl(0x30, 0x300);
    world(&mut heap, this).set_tbl(0x20, 0x200);
    sys.ret("o29_10ec", 1);
    sys.ret("o54_0ab9", 1);
    sys.ret("o4_196a", 1);
    cmd21(&mut heap, &mut sys, this, (0x1ffu16 & 0xff) as u8, 7);
    assert_eq!(
        sys.calls,
        vec![
            "o29_10ec(0x280,0xff,0x7)".to_string(),
            "o54_0ab9(0x300,0xff,0x7)".to_string(),
            "o4_196a(0x200,0xff,0x7)".to_string(),
        ]
    );
    assert_eq!(world_ref(&heap, this).cell(7), 3, "three += ax rides");
}

#[test]
fn cmd18_and_19_share_the_prototype_shape() {
    // fn18 (0x302d/0x305a: o37:0d84 + o4:0f2b) and fn19 (0x3077/0x30a4:
    // o4:1274 only) — the LONG arg as halves, cells per sibling.
    let (mut heap, mut sys, this) = fixture();
    sys.ret("o37_0d84", 2);
    sys.ret("o4_0f2b", 3);
    cmd18(&mut heap, &mut sys, this, 0xcafe_babe, 9);
    assert_eq!(sys.calls, vec![
        "o37_0d84(0x0,0xbabe,0xcafe,0x9)".to_string(),
        "o4_0f2b(0x0,0xbabe,0xcafe,0x9)".to_string(),
    ]);
    assert_eq!(world_ref(&heap, this).cell(9), 5);
    // fn19 (0x3077/0x30a4: the o37 arm absent — the render's variance):
    // head fires (cell 0x1234), zeroes; the ride 0x8000 lands != 0 ->
    // tail quiet. Fresh run: cell 0, ride 0 -> tail fires.
    let (mut heap, mut sys, this) = fixture();
    world(&mut heap, this).set_cell(9, 0x1234);
    sys.ret("o4_1274", 0x8000);
    cmd19(&mut heap, &mut sys, this, 0xcafe_babe, 9);
    assert_eq!(sys.calls, vec![
        "o29_strdtor(0x3077)".to_string(),
        "o4_1274(0x0,0xbabe,0xcafe,0x9)".to_string(),
    ]);
    assert_eq!(world_ref(&heap, this).cell(9), 0x8000);
    let (mut heap, mut sys, this) = fixture();
    cmd19(&mut heap, &mut sys, this, 0, 9);
    assert_eq!(sys.calls, vec![
        "o4_1274(0x0,0x0,0x0,0x9)".to_string(),
        "o29_strdtor(0x30a4)".to_string(),
    ], "cell 0 + 0 -> the FARMTAIL(0x30a4) arm fires");
}
