//! World-band gates (src2 wave 3, the world/thing trio — MAIN16 gids
//! 0x1120 ord 37, 0x10f0 ord 31, 0x1180 ord 49): the world object
//! model the command band's 0x100 `World` composes sub-objects of,
//! driven against a mock `WorldSys` (the wave-1 seam convention) so
//! every gate asserts the C's observable: the field value, the CALL
//! ORDER, the counter arithmetic.
//!
//! The law anchors: the 23-clone ctor ladder with the −0x19 BATCH law,
//! the release ladders in reverse order, the −1-first dtor tallies,
//! the assert cells climbing the ds:0x27xx/0x28xx band, the palette
//! switch's -Z- re-read law, the version gate 0xd776 (catalog 0x2c vs
//! 0x3f — the actor band's BUILD_TAG `== 0x2c` datum), the run42 tag
//! map, the run42-sibling scalings (0x64/0x3e8/0x1388), the 0xb2
//! world-info's −1L seeds and movsx loads, and the round-trip of the
//! ABSORBED `World` type through `world::world`/`world_ref`.
#![allow(dead_code, clippy::too_many_arguments, unused_variables, unused_mut)]

use std::collections::{BTreeMap, VecDeque};

use hwh_logic::actor::{Far, FarPtr, Heap, Obj};
use hwh_logic::command;
use hwh_logic::textlist::Tally;
use hwh_logic::world::{self, FieldAddr, WorldDgroup, WorldSys, SZ_WORLD37};

// ------------------------------------------------------------------ mock

/// Pop the next scripted value, else the type default.
fn next<T: Default>(q: &mut VecDeque<T>) -> T {
    q.pop_front().unwrap_or_default()
}

/// The recorded shape of a far value (the C's seg:off pair, 8 hexes).
fn fp(p: FarPtr) -> String {
    format!("{:#010x}", p.0)
}

/// A far-field address (the C's `(char far *)obj + off`).
fn fa(a: FieldAddr) -> String {
    format!("f{:#x}+{:#x}", a.obj, a.off)
}

/// A staged `[u16; 10]` record (the LE0280 ctor's [bp-0x4e] frame).
fn rec10(r: &[u16; 10]) -> String {
    let parts: Vec<String> = r.iter().map(|v| format!("{v:#x}")).collect();
    format!("[{}]", parts.join(","))
}

/// The world-move corner record ([bp-0x16] frame, 4 words).
fn rec4(r: &[u16; 4]) -> String {
    let parts: Vec<String> = r.iter().map(|v| format!("{v:#x}")).collect();
    format!("[{}]", parts.join(","))
}

#[derive(Default)]
struct MockWorld {
    /// The ordered call log — one `name(args)` entry per extern.
    calls: Vec<String>,
    word_fifo: BTreeMap<&'static str, VecDeque<u16>>,
    ptr_fifo: BTreeMap<&'static str, VecDeque<FarPtr>>,
    /// The foreign far-field hosts (the `read_*_field` derefs).
    host_words: BTreeMap<(u32, u16), u16>,
    host_dwords: BTreeMap<(u32, u16), u32>,
    host_ptrs: BTreeMap<(u32, u16), u32>,
    /// The field stores the foreign band performs into OUR object (the
    /// Xfer34 copy targets — the command.rs mock's `fields` law).
    fields: BTreeMap<(u32, u16), u32>,
}

impl MockWorld {
    fn new() -> Self {
        MockWorld::default()
    }
    /// The ordered extern NAMES (args stripped) — the sequence laws.
    fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }
    fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls
            .iter()
            .map(String::as_str)
            .filter(|c| c.starts_with(&head))
            .collect()
    }
    fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
    fn ret(&mut self, name: &'static str, v: u16) {
        self.word_fifo.entry(name).or_default().push_back(v);
    }
    fn ret_ptr(&mut self, name: &'static str, v: FarPtr) {
        self.ptr_fifo.entry(name).or_default().push_back(v);
    }
    fn push(&mut self, s: String) {
        self.calls.push(s);
    }
}

impl WorldSys for MockWorld {
    fn far_alloc(&mut self, heap: &mut Heap, cb: u16) -> Option<Far> {
        let r = heap.alloc(cb);
        self.push(format!("far_alloc({cb:#x}) -> {}", r.unwrap_or(0)));
        r
    }
    fn far_free(&mut self, p: Far) {
        self.push(format!("far_free({p:#x})"));
    }
    fn err_assert29(&mut self, cell: u16) {
        self.push(format!("err_assert29({cell:#x})"));
    }
    fn eh_init55(&mut self) {
        self.push("eh_init55()".into());
    }
    fn trio_reg55(&mut self) {
        self.push("trio_reg55()".into());
    }
    fn vt_arr4(&mut self, arr: FarPtr) {
        self.push(format!("vt_arr4({})", fp(arr)));
    }
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16 {
        let v = self.host_words.get(&(p.0, off)).copied().unwrap_or(0);
        self.push(format!("read_word_field({}, {off:#x}) = {v:#x}", fp(p)));
        v
    }
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32 {
        let v = self.host_dwords.get(&(p.0, off)).copied().unwrap_or(0);
        self.push(format!("read_dword_field({}, {off:#x}) = {v:#x}", fp(p)));
        v
    }
    fn read_ptr_field(&mut self, p: FarPtr, off: u16) -> FarPtr {
        let v = FarPtr(self.host_ptrs.get(&(p.0, off)).copied().unwrap_or(0));
        self.push(format!("read_ptr_field({}, {off:#x}) = {}", fp(p), fp(v)));
        v
    }
    fn fetch24(&mut self, arr: FieldAddr, idx: i32) -> FarPtr {
        let v = next(self.ptr_fifo.entry("fetch24").or_default());
        self.push(format!("fetch24({}, {idx}) = {}", fa(arr), fp(v)));
        v
    }
    fn fetch24x(&mut self, arr: FieldAddr, idx: i32) -> FarPtr {
        let v = next(self.ptr_fifo.entry("fetch24x").or_default());
        self.push(format!("fetch24x({}, {idx}) = {}", fa(arr), fp(v)));
        v
    }
    fn fetch40_c72(&mut self, handle: FarPtr) -> FarPtr {
        let v = next(self.ptr_fifo.entry("fetch40_c72").or_default());
        self.push(format!("fetch40_c72({}) = {}", fp(handle), fp(v)));
        v
    }
    fn fetch40_cad(&mut self, handle: FarPtr) -> FarPtr {
        let v = next(self.ptr_fifo.entry("fetch40_cad").or_default());
        self.push(format!("fetch40_cad({}) = {}", fp(handle), fp(v)));
        v
    }
    fn ord_put5(&mut self, lst: FieldAddr, key: Far) {
        self.push(format!("ord_put5({}, {key:#x})", fa(lst)));
    }
    fn op48_1c38(&mut self, w: Far, x: u16, y: u16, wd: u16, h: u16, id: u16, flag: u16) {
        self.push(format!("op48_1c38({w:#x},{x},{y},{wd},{h},{id},{flag})"));
    }
    fn op48_1cd0(&mut self, w: Far, a: u16) {
        self.push(format!("op48_1cd0({w:#x}, {a})"));
    }
    fn op48_1d29(&mut self, w: Far, a: u16) {
        self.push(format!("op48_1d29({w:#x}, {a})"));
    }
    fn op48_1d4a(&mut self, w: Far) {
        self.push(format!("op48_1d4a({w:#x})"));
    }
    fn op48_1d80(&mut self, w: Far, mode: u16) {
        self.push(format!("op48_1d80({w:#x}, {mode})"));
    }
    fn arr_ctor38(&mut self, arr: FieldAddr) {
        self.push(format!("arr_ctor38({})", fa(arr)));
    }
    fn arr_dtor38(&mut self, arr: FieldAddr, flag: u16) {
        self.push(format!("arr_dtor38({}, {flag})", fa(arr)));
    }
    fn rsrc_ctor36(&mut self, zero: FarPtr, zero2: FarPtr, w: Far, r: FieldAddr) {
        self.push(format!("rsrc_ctor36({}, {}, {w:#x}, {})", fp(zero), fp(zero2), fa(r)));
    }
    fn rsrc_dtor36(&mut self, r: FieldAddr, flag: u16) {
        self.push(format!("rsrc_dtor36({}, {flag})", fa(r)));
    }
    fn rsrc_reload36(&mut self, r: FieldAddr, mode: u16) {
        self.push(format!("rsrc_reload36({}, {mode})", fa(r)));
    }
    fn rsrc_set_res36(&mut self, r: FieldAddr, x: u16, y: u16) {
        self.push(format!("rsrc_set_res36({}, {x}, {y})", fa(r)));
    }
    fn op12_1c58(&mut self, zero: FarPtr, zero2: FarPtr, w: Far, r: FieldAddr) {
        self.push(format!("op12_1c58({}, {}, {w:#x}, {})", fp(zero), fp(zero2), fa(r)));
    }
    fn op12_1d01(&mut self, r: FieldAddr, flag: u16) {
        self.push(format!("op12_1d01({}, {flag})", fa(r)));
    }
    fn op12_1217(&mut self, a: u16, b: u16, c: u16) {
        self.push(format!("op12_1217({a}, {b}, {c})"));
    }
    fn op12_1e34(&mut self, r: FieldAddr) {
        self.push(format!("op12_1e34({})", fa(r)));
    }
    fn op12_1ea6(&mut self, r: FieldAddr) {
        self.push(format!("op12_1ea6({})", fa(r)));
    }
    fn op21_025c(&mut self, a: u16, b: u16, c: u16, d: u16, e: u16, w: Far, at: FieldAddr) {
        self.push(format!("op21_025c({a},{b},{c},{d},{e},{w:#x},{})", fa(at)));
    }
    fn op21_02f7(&mut self, sub: FieldAddr, flag: u16) {
        self.push(format!("op21_02f7({}, {flag})", fa(sub)));
    }
    fn op21_049a(&mut self, sub: FieldAddr) {
        self.push(format!("op21_049a({})", fa(sub)));
    }
    fn op21_04f4(&mut self, sub: FieldAddr) {
        self.push(format!("op21_04f4({})", fa(sub)));
    }
    fn op21_060a(&mut self) {
        self.push("op21_060a()".into());
    }
    fn jf0964(&mut self, fl: u16, rec: &[u16; 10], sub: FieldAddr) {
        self.push(format!("jf0964({fl:#x}, {}, {})", rec10(rec), fa(sub)));
    }
    fn pair34_b3f(&mut self, sub: FieldAddr, dx: u16, dy: u16) {
        self.push(format!("pair34_b3f({}, {dx}, {dy})", fa(sub)));
    }
    fn pair3443f(&mut self, sub: FieldAddr, handle: FarPtr) {
        self.push(format!("pair3443f({}, {})", fa(sub), fp(handle)));
    }
    fn pair3443f_s(&mut self, sub: FieldAddr, str: FarPtr) {
        self.push(format!("pair3443f_s({}, {})", fa(sub), fp(str)));
    }
    fn op11_025c(&mut self, srcpair: FieldAddr, w: Far, clone: Far) {
        self.push(format!("op11_025c({}, {w:#x}, {clone:#x})", fa(srcpair)));
    }
    fn op11_098f(&mut self, a: FarPtr, item: FarPtr, idx: i32, w: u16) -> u16 {
        let v = next(self.word_fifo.entry("op11_098f").or_default());
        self.push(format!("op11_098f({}, {}, {idx}, {w}) = {v}", fp(a), fp(item)));
        v
    }
    fn op11_1dad(&mut self, item: FarPtr) {
        self.push(format!("op11_1dad({})", fp(item)));
    }
    fn op11_1c91(&mut self, item: FarPtr) {
        self.push(format!("op11_1c91({})", fp(item)));
    }
    fn op11_1d14(&mut self, item: FarPtr) {
        self.push(format!("op11_1d14({})", fp(item)));
    }
    fn op11_0aeb(&mut self, item: FarPtr, dx: u16, dy: u16) {
        self.push(format!("op11_0aeb({}, {dx}, {dy})", fp(item)));
    }
    fn op11_2567(&mut self, item: FarPtr, rec: &[u16; 4]) {
        self.push(format!("op11_2567({}, {})", fp(item), rec4(rec)));
    }
    fn op11_1127(&mut self, flag: u16, dy: u16, w: u16, key: u32) {
        self.push(format!("op11_1127({flag}, {dy}, {w}, {key:#x})"));
    }
    fn op11_0f68(&mut self, flag: u16, dy: u16, key: u32) {
        self.push(format!("op11_0f68({flag}, {dy}, {key:#x})"));
    }
    fn op11_0eb8(&mut self, a: u16, b: u16, key: u32) -> u16 {
        let v = next(self.word_fifo.entry("op11_0eb8").or_default());
        self.push(format!("op11_0eb8({a}, {b}, {key:#x}) = {v}"));
        v
    }
    fn op11_0d78(&mut self, key: u32, a: u16, b: u16, c: u16) -> u16 {
        let v = next(self.word_fifo.entry("op11_0d78").or_default());
        self.push(format!("op11_0d78({key:#x}, {a}, {b}, {c}) = {v}"));
        v
    }
    fn op11_2248(&mut self, key: u32) {
        self.push(format!("op11_2248({key:#x})"));
    }
    fn op11_161d(&mut self, key: u32, a: u16) -> u16 {
        let v = next(self.word_fifo.entry("op11_161d").or_default());
        self.push(format!("op11_161d({key:#x}, {a}) = {v}"));
        v
    }
    fn op11_15c0(&mut self, key: u32, a: u16) -> u16 {
        let v = next(self.word_fifo.entry("op11_15c0").or_default());
        self.push(format!("op11_15c0({key:#x}, {a}) = {v}"));
        v
    }
    fn op11_121b(&mut self, key: u32, a: u16, b: u16) -> u16 {
        let v = next(self.word_fifo.entry("op11_121b").or_default());
        self.push(format!("op11_121b({key:#x}, {a}, {b}) = {v}"));
        v
    }
    fn op11_13db(&mut self, key: u32, a: u16, b: u16, c: u16, d: u16) -> u16 {
        let v = next(self.word_fifo.entry("op11_13db").or_default());
        self.push(format!("op11_13db({key:#x}, {a}, {b}, {c}, {d}) = {v}"));
        v
    }
    fn op11_14f3(&mut self, key: u32, a: u16, b: u16) -> u16 {
        let v = next(self.word_fifo.entry("op11_14f3").or_default());
        self.push(format!("op11_14f3({key:#x}, {a}, {b}) = {v}"));
        v
    }
    fn op11_2882(&mut self, key: u32, rec: FarPtr) {
        self.push(format!("op11_2882({key:#x}, {})", fp(rec)));
    }
    fn op11_2855(&mut self, key: u32) -> FarPtr {
        let v = next(self.ptr_fifo.entry("op11_2855").or_default());
        self.push(format!("op11_2855({key:#x}) = {}", fp(v)));
        v
    }
    fn op11_2933(&mut self, key: u32) -> u16 {
        let v = next(self.word_fifo.entry("op11_2933").or_default());
        self.push(format!("op11_2933({key:#x}) = {v}"));
        v
    }
    fn op11_0bca(&mut self, key: u32, a: u16, b: u16, c: u16) -> u16 {
        let v = next(self.word_fifo.entry("op11_0bca").or_default());
        self.push(format!("op11_0bca({key:#x}, {a}, {b}, {c}) = {v}"));
        v
    }
    fn op11_1ea4(&mut self, item: FarPtr) {
        self.push(format!("op11_1ea4({})", fp(item)));
    }
    fn op11_1fa7(&mut self, item: FarPtr, mode: u16) {
        self.push(format!("op11_1fa7({}, {mode})", fp(item)));
    }
    fn f43_0362(&mut self, h: FarPtr, a: u16, b: u16, c: u16) {
        self.push(format!("f43_0362({}, {a}, {b}, {c})", fp(h)));
    }
    fn f43_071a(&mut self, h: FarPtr, a: u16, b: u16) {
        self.push(format!("f43_071a({}, {a}, {b})", fp(h)));
    }
    fn f43_03c4(&mut self, h: FarPtr, a: u16, b: u16, c: u16) {
        self.push(format!("f43_03c4({}, {a}, {b}, {c})", fp(h)));
    }
    fn op40_1c09(&mut self, h: FarPtr, a: u16, b: u16) {
        self.push(format!("op40_1c09({}, {a}, {b})", fp(h)));
    }
    fn op40_1bb0(&mut self, h: FarPtr, a: u16, b: u16, c: u16) {
        self.push(format!("op40_1bb0({}, {a}, {b}, {c})", fp(h)));
    }
    fn op40_1c34(&mut self, h: FarPtr, a: u16, b: u16, c: u16) {
        self.push(format!("op40_1c34({}, {a}, {b}, {c})", fp(h)));
    }
    fn op50_1388(&mut self, key: u32, a: u16) {
        self.push(format!("op50_1388({key:#x}, {a})"));
    }
    fn api_slot50(&mut self, pair: FarPtr) {
        self.push(format!("api_slot50({})", fp(pair)));
    }
    fn api_slot68(&mut self, pair: FarPtr) {
        self.push(format!("api_slot68({})", fp(pair)));
    }
    fn api_slot70(&mut self, pair: FarPtr) {
        self.push(format!("api_slot70({})", fp(pair)));
    }
    fn api_slot138(&mut self, str: FarPtr, rec: &[u16; 10]) {
        self.push(format!("api_slot138({}, {})", fp(str), rec10(rec)));
    }
    fn api_slot34(&mut self, handle: FarPtr, a: u16, b: u16) {
        self.push(format!("api_slot34({}, {a}, {b})", fp(handle)));
    }
    fn api_slot78(&mut self, pair: FarPtr, a: u16) {
        self.push(format!("api_slot78({}, {a})", fp(pair)));
    }
    fn api_slot40(&mut self, a: u16, b: u16, pair: FarPtr) {
        self.push(format!("api_slot40({a}, {b}, {})", fp(pair)));
    }
    fn api_slot24(&mut self, idx: u16, pair: FarPtr) {
        self.push(format!("api_slot24({idx:#x}, {})", fp(pair)));
    }
    fn api_slot2c(&mut self, a: u16, str: FarPtr, pair: FarPtr) {
        self.push(format!("api_slot2c({a}, {}, {})", fp(str), fp(pair)));
    }
    fn api_slot2bc(&mut self, a: u16, fnptr: FarPtr, tbl: FarPtr, b: u16, zero: u16, one: u16) {
        self.push(format!(
            "api_slot2bc({a}, {}, {}, {b}, {zero}, {one})",
            fp(fnptr),
            fp(tbl)
        ));
    }
    fn api_slot14(&mut self, w: FarPtr, zero: u16, arg: Far) {
        self.push(format!("api_slot14({}, {zero}, {arg:#x})", fp(w)));
    }
    fn api_slot_f0(&mut self, a: u16) {
        self.push(format!("api_slot_f0({a})"));
    }
    fn api_slot_f4(&mut self, a: u16) {
        self.push(format!("api_slot_f4({a})"));
    }
    fn api_slot_fc(&mut self, a: u16) {
        self.push(format!("api_slot_fc({a})"));
    }
    fn api_slot100(&mut self, a: u16, b: u16) {
        self.push(format!("api_slot100({a}, {b})"));
    }
    fn entry_init10_ctor(&mut self, obj: &mut hwh_logic::core::MenuEntry, src: FarPtr) {
        let _ = obj;
        self.push(format!("entry_init10_ctor(&obj, {})", fp(src)));
    }
    fn entry_query(&mut self, obj: &hwh_logic::core::MenuEntry, key: FarPtr) -> FarPtr {
        let _ = obj;
        let v = next(self.ptr_fifo.entry("entry_query").or_default());
        self.push(format!("entry_query(&obj, {}) = {}", fp(key), fp(v)));
        v
    }
    fn entry_init10(&mut self, node: FarPtr, entry: FarPtr) {
        self.push(format!("entry_init10({}, {})", fp(node), fp(entry)));
    }
    fn entry_release(&mut self, obj: &mut hwh_logic::core::MenuEntry, flag: u16) {
        let _ = obj;
        self.push(format!("entry_release(&obj, {flag})"));
    }
    fn text_list_init(&mut self, obj: &mut hwh_logic::core::MenuEntry, src: Option<FarPtr>) -> FarPtr {
        let _ = obj;
        let v = next(self.ptr_fifo.entry("text_list_init").or_default());
        self.push(format!(
            "text_list_init(&obj, {}) = {}",
            src.map(fp).unwrap_or_else(|| "0x00000000".into()),
            fp(v)
        ));
        v
    }
    fn far_report4(&mut self, cell: u16) {
        self.push(format!("far_report4({cell:#x})"));
    }
    fn thing_helper8(&mut self, cell: Far, ret: FarPtr) -> u16 {
        let v = next(self.word_fifo.entry("thing_helper8").or_default());
        self.push(format!("thing_helper8({cell:#x}, {}) = {v}", fp(ret)));
        v
    }
    fn api4a8(&mut self, a2: u16, a3: u16, a4: u16, a5: u16, a6: u16, tag: i32) -> u16 {
        let v = next(self.word_fifo.entry("api4a8").or_default());
        self.push(format!("api4a8({a2},{a3},{a4},{a5},{a6},{tag:#x}) = {v}"));
        v
    }
    fn obj_vt4(&mut self, g: FarPtr) -> FarPtr {
        let v = next(self.ptr_fifo.entry("obj_vt4").or_default());
        self.push(format!("obj_vt4({}) = {}", fp(g), fp(v)));
        v
    }
    fn obj_vt0(&mut self, g: FarPtr, three: u16) {
        self.push(format!("obj_vt0({}, {three})", fp(g)));
    }
    fn tally_helper2(&mut self, obj: FarPtr, zero: u16) -> u16 {
        let v = next(self.word_fifo.entry("tally_helper2").or_default());
        self.push(format!("tally_helper2({}, {zero}) = {v}", fp(obj)));
        v
    }
    fn reg_obj(&mut self, obj: Far) {
        self.push(format!("reg_obj({obj:#x})"));
    }
    fn version_word_query(&mut self, ofs: u16) -> u16 {
        let v = next(self.word_fifo.entry("version_word_query").or_default());
        self.push(format!("version_word_query({ofs:#x}) = {v:#x}"));
        v
    }
    fn alloc_copy4080(&mut self, cb: u16) -> FarPtr {
        let v = next(self.ptr_fifo.entry("alloc_copy4080").or_default());
        self.push(format!("alloc_copy4080({cb:#x}) = {}", fp(v)));
        v
    }
    fn copy_mem1(&mut self, dst: FarPtr, src: FarPtr) {
        self.push(format!("copy_mem1({}, {})", fp(dst), fp(src)));
    }
    fn text_list_init34(&mut self, dst: FieldAddr, src: FarPtr) {
        self.push(format!("text_list_init34({}, {})", fa(dst), fp(src)));
    }
    fn entry_release34(&mut self, obj: FieldAddr, flag: u16) {
        self.push(format!("entry_release34({}, {flag})", fa(obj)));
    }
    fn xfer34(&mut self, dst: FieldAddr, src: FarPtr) {
        self.fields.insert((dst.obj, dst.off), src.0);
        self.push(format!("xfer34({}, {})", fa(dst), fp(src)));
    }
    fn ord2_pair(&mut self, p: Far, n: FarPtr) {
        self.push(format!("ord2_pair({p:#x}, {})", fp(n)));
    }
    fn ord2_relay(&mut self, p: Far) {
        self.push(format!("ord2_relay({p:#x})"));
    }
    fn ord2_tail(&mut self, p: Far) {
        self.push(format!("ord2_tail({p:#x})"));
    }
    fn ord7_add(&mut self, p: Far) {
        self.push(format!("ord7_add({p:#x})"));
    }
    fn ord7_rel(&mut self, p: Far, n: u32) {
        self.push(format!("ord7_rel({p:#x}, {n})"));
    }
    fn ord7_load(&mut self, p: Far, a: u16, rec: FarPtr, z: u16) {
        self.push(format!("ord7_load({p:#x}, {a}, {}, {z})", fp(rec)));
    }
    fn ord7_get(&mut self, p: Far) -> u16 {
        let v = next(self.word_fifo.entry("ord7_get").or_default());
        self.push(format!("ord7_get({p:#x}) = {v:#x}"));
        v
    }
    fn ord7_pair(&mut self, p: Far) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ord7_pair").or_default());
        self.push(format!("ord7_pair({p:#x}) = {}", fp(v)));
        v
    }
    fn ord7_pair2(&mut self, p: Far) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ord7_pair2").or_default());
        self.push(format!("ord7_pair2({p:#x}) = {}", fp(v)));
        v
    }
    fn ord7_tail(&mut self, p: Far) {
        self.push(format!("ord7_tail({p:#x})"));
    }
    fn ord24_ins(&mut self, a: u16, b: u16, item: Far) {
        self.push(format!("ord24_ins({a}, {b}, {item:#x})"));
    }
    fn ord24_find(&mut self, a: u16, b: u16) -> u16 {
        let v = next(self.word_fifo.entry("ord24_find").or_default());
        self.push(format!("ord24_find({a}, {b:#x}) = {v}"));
        v
    }
    fn ord9_init(&mut self, p: Far) {
        self.push(format!("ord9_init({p:#x})"));
    }
    fn ord9_rel(&mut self, p: Far) {
        self.push(format!("ord9_rel({p:#x})"));
    }
    fn ord9_pair(&mut self, p: Far) {
        self.push(format!("ord9_pair({p:#x})"));
    }
    fn ord49_relay16f1(&mut self, p: Far) {
        self.push(format!("ord49_relay16f1({p:#x})"));
    }
    fn ord49_relay1a26(&mut self, p: Far) {
        self.push(format!("ord49_relay1a26({p:#x})"));
    }
    fn str_lit1(&mut self, dst: FarPtr, n: i32, lit: FarPtr) {
        self.push(format!("str_lit1({}, {n}, {})", fp(dst), fp(lit)));
    }
    fn err_fill54(&mut self, err: FarPtr, a: i32, b: i32, c: i32, d: u16, e: i32, f: i32) {
        self.push(format!("err_fill54({}, {a},{b},{c},{d},{e},{f})", fp(err)));
    }
    fn throw55(&mut self, err: FarPtr, id: i32) {
        self.push(format!("throw55({}, {id})", fp(err)));
    }
    fn str_ctor(&mut self, dst: FarPtr, out: FarPtr, cell: FarPtr, n: i32) -> u16 {
        let v = next(self.word_fifo.entry("str_ctor").or_default());
        self.push(format!(
            "str_ctor({}, {}, {}, {n}) = {v}",
            fp(dst),
            fp(out),
            fp(cell)
        ));
        v
    }
    fn ord12_get(&mut self, cell: FarPtr) -> u16 {
        let v = next(self.word_fifo.entry("ord12_get").or_default());
        self.push(format!("ord12_get({}) = {v}", fp(cell)));
        v
    }
    fn ord45_get_a(&mut self, h: FarPtr) {
        self.push(format!("ord45_get_a({})", fp(h)));
    }
    fn ord45_get_b(&mut self, h: FarPtr) {
        self.push(format!("ord45_get_b({})", fp(h)));
    }
    fn ord44_vt(&mut self, h: FarPtr) {
        self.push(format!("ord44_vt({})", fp(h)));
    }
    fn ord44_vt2(&mut self, h: FarPtr) {
        self.push(format!("ord44_vt2({})", fp(h)));
    }
}

// ---------------------------------------------------------------- fixture

/// A seeded ord37 world slot + the fresh mock/tally/dgroup.
fn fixture() -> (Heap, MockWorld, Tally, WorldDgroup, Far) {
    let mut heap = Heap::default();
    let sys = MockWorld::new();
    let w = heap.alloc(SZ_WORLD37).expect("heap slot");
    heap.put(w, Obj::World37(Box::default()));
    (heap, sys, Tally(0), WorldDgroup::default(), w)
}

const KEY: u32 = 0x1234_5678;

// ---------------------------------------------------------------- gates

#[test]
fn world_create_runs_the_ctor_ladder_and_stamps_the_object() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    {
        let o = heap.world37_mut(w).unwrap();
        o.set_word(0xc, 300);
        o.set_word(0x10, 100);
        o.set_word(0x12, 200);
        o.set_word(0xe, 6);
    }
    // The placement arm (the C's non-null this): no leading alloc.
    let r = world::world_create(&mut heap, &mut sys, &mut tally, &mut dg, w, 1, 2, 3, 4, 5, 6);
    assert_eq!(r, w);
    // The ladder order (head + the two rect arms + slot50 + the staged
    // record pass + slot68s + ShowTl's arms + the release-less tail).
    let names = sys.names();
    assert_eq!(names[0], "eh_init55");
    assert_eq!(names[1], "op48_1c38"); // (w,1,2,3,4,5,6)
    assert!(sys.hits("op48_1c38")[0].contains(",1,2,3,4,5,6)"));
    assert_eq!(names[2], "arr_ctor38"); // w+0x18
    assert_eq!(names[3], "rsrc_ctor36"); // (0,0,w,w+0x28)
    assert_eq!(names[4], "op12_1c58"); // (0,0,w,w+0x3a)
    assert_eq!(names[5], "op21_025c"); // the +0x49 rect arm
    assert_eq!(names[6], "op21_025c"); // the +0x6f rect arm
    let rects = sys.hits("op21_025c");
    // (1, w12+0x40, w10+0x24, 0x87, wc-0x48) = (1, 0xd0, 0x7c, 0x87, 0xde)
    assert!(rects[0].contains("op21_025c(1,264,136,135,228")); // (1, w12+0x40, w10+0x24, 0x87, wc-0x48)
    // (1, w12+0x3c, w10+0x22, 0x87, wc-0x48) = (1, 0xcc, 0x7a, 0x87, 0xde)
    assert!(rects[1].contains("op21_025c(1,260,134,135,228")); // (1, w12+0x3c, w10+0x22, 0x87, wc-0x48)
    assert_eq!(names[7], "api_slot50");
    assert_eq!(names[8], "api_slot138");
    assert_eq!(names[9], "jf0964");
    assert_eq!(names[10], "jf0964"); // sel48's relay (0x19bb)
    assert_eq!(names[11], "far_alloc"); // clone 1's alloc
    assert_eq!(names[12], "op11_025c"); // clone 1's copy
    // gWorld store + the field map.
    assert_eq!(dg.g_world, FarPtr(w));
    let o = heap.world37(w).unwrap();
    assert_eq!(o.word(0), 0x2089);
    assert_eq!(o.word(2), 0x2081);
    assert_eq!(o.word(0x9e), 200); // +0x12
    assert_eq!(o.word(0xa2), 206); // +0x12 + +0xe
    assert_eq!(o.word(0xa0), 100); // +0x10
    assert_eq!(o.word(0xa4), 400); // +0x10 + +0xc
    assert_eq!(o.dword(0x96), 0);
    assert_eq!(o.word(0x9a), 1);
    assert_eq!(o.byte(0x95), 1);
    // ShowTl(w, 1) ran inside the ctor: the tl SHOWN flag lands 1 (the
    // 0x9c gate fires the 23-loop and the Op12 tail) and the ARM flag
    // (the 0x9d arm fires after the ctor's clear).
    assert_eq!(o.byte(0x9c), 1);
    assert_eq!(o.byte(0x9d), 1);
    // The staged record pass: the FIRST api_slot138 sees the raw init,
    // the first jf0964 the re-init (0x24/0x2d/1), the sel48 relay the
    // 0xd900/0xe700/0x4100 words.
    assert!(sys.hit("api_slot138", 0).contains("[0x0,0x0,0x0,0xffff,0xffff,0xffff,0x0,0x9,0x0,0x0]"));
    assert!(sys.hit("jf0964", 0).contains("0x24,0x2d,0x1]"));
    assert!(sys.hit("jf0964", 1).contains("0xd900,0xe700,0x4100,"));
    assert!(sys.hit("jf0964", 0).ends_with(&format!("f{w:#x}+0x49)")));
    assert!(sys.hit("jf0964", 1).ends_with(&format!("f{w:#x}+0x6f)")));
}

#[test]
fn world_create_allocs_23_clones_and_prices_the_batch_law() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    world::world_create(&mut heap, &mut sys, &mut tally, &mut dg, w, 0, 0, 0, 0, 0, 0);
    // 23 clones, each 0xa6; each copy rides w+0x9e and the −0x19 BATCH
    // refund; every clone (even the null) still pushes OrdPut5.
    assert_eq!(sys.hits("far_alloc").len(), 23);
    assert_eq!(sys.hits("op11_025c").len(), 23);
    assert_eq!(sys.hits("ord_put5").len(), 23);
    let first = sys.hit("op11_025c", 0).to_string();
    assert!(first.contains(&format!("f{w:#x}+0x9e")));
    assert!(first.contains(&format!(", {:#x}, 0x2)", w)));
    assert!(sys.hit("ord_put5", 0).contains(&format!("f{w:#x}+0x18")));
    assert_eq!(tally.0, 1 - 23 * 0x19); // 1 − 437
    // The three apiSlot68s ride +0x42/+0x51/+0x77 in order.
    let s68: Vec<String> = sys.hits("api_slot68").iter().map(|s| s.to_string()).collect();
    assert_eq!(s68.len(), 3);
    // +1 LAST (after ShowTl's ladder).
    assert_eq!(sys.names().last().copied(), Some("op12_1e34")); // ShowTl's tail (the +1 is no extern)
}

#[test]
fn world_create_null_alloc_reports_nothing_and_quits() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    heap.alloc_fails = true;
    let r = world::world_create(&mut heap, &mut sys, &mut tally, &mut dg, 0, 0, 0, 0, 0, 0, 0);
    assert_eq!(r, 0);
    assert_eq!(sys.names(), vec!["eh_init55", "far_alloc"]);
    assert_eq!(tally.0, 0);
}

#[test]
fn world_destroy_tallies_first_and_releases_in_reverse() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    // The null arm: −1 and NOTHING else.
    world::world_destroy(&mut heap, &mut sys, &mut tally, 0, 1);
    assert_eq!(tally.0, -1);
    assert!(sys.calls.is_empty());
    // The live arm: stamps, the vt-in-object call, the release ladder
    // 0x6f→0x49→0x3a→0x28→0x18, Op48, the flag&1 free.
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    world::world_destroy(&mut heap, &mut sys, &mut tally, w, 0);
    assert_eq!(
        sys.names(),
        vec![
            "vt_arr4",
            "op21_02f7",
            "op21_02f7",
            "op12_1d01",
            "rsrc_dtor36",
            "arr_dtor38",
            "op48_1cd0",
        ]
    );
    assert!(sys.hit("op21_02f7", 0).contains("+0x6f"));
    assert!(sys.hit("op21_02f7", 1).contains("+0x49"));
    assert!(sys.hit("op12_1d01", 0).contains("+0x3a"));
    assert!(sys.hit("rsrc_dtor36", 0).contains("+0x28"));
    assert!(sys.hit("arr_dtor38", 0).contains("+0x18"));
    let o = heap.world37(w).unwrap();
    assert_eq!(o.word(0), 0x2089);
    assert_eq!(o.word(2), 0x2081);
    assert_eq!(tally.0, -1);
    // flag&1 → the FarFree tail.
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    world::world_destroy(&mut heap, &mut sys, &mut tally, w, 1);
    assert_eq!(sys.names().last().copied(), Some("far_free"));
    assert_eq!(sys.hit("far_free", 0), &format!("far_free({w:#x})"));
}

#[test]
fn sum_ranges_asserts_then_walks_both_loops_with_the_crossings() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_dword(0x1c, 3);
    let lst = FarPtr(0x00aa_0004);
    // lst->count (4) > this->count (3) → the ds:0x270d assert.
    sys.host_dwords.insert((lst.0, 4), 4);
    sys.host_dwords.insert((lst.0, 4), 4);
    sys.ret_ptr("fetch24", FarPtr(0x00bb_0001));
    sys.ret_ptr("fetch24", FarPtr(0x00bb_0002));
    sys.ret_ptr("fetch24", FarPtr(0x00bb_0003));
    sys.ret_ptr("fetch24", FarPtr(0x00bb_0004));
    sys.ret("op11_098f", 10);
    sys.ret("op11_098f", 20);
    sys.ret("op11_098f", 30);
    sys.ret("op11_098f", 40);
    let r = world::sum_ranges(&mut heap, &mut sys, w, lst, 0x64, 0xc8);
    assert_eq!(r, 100);
    assert_eq!(sys.hit("err_assert29", 0), "err_assert29(0x270d)");
    // Loop 1: (w2 as far, item, i, h); loop 2: (h as far, item, 0, w2)
    // — the w/h CROSSING verbatim.
    assert!(sys.hit("op11_098f", 0).contains("op11_098f(0x00000064, 0x00bb0001, 0, 200)"));
    assert!(sys.hit("op11_098f", 3).contains("op11_098f(0x00000064, 0x00bb0004, 3, 200)")); // loop 1's tail
    assert!(sys.hit("op11_098f", 4).contains("op11_098f(0x000000c8, 0x00000000, 0, 100)")); // loop 2 rides the exhausted fifo
    assert_eq!(sys.hits("fetch24").len(), 7); // loop 1's 4 + loop 2's 3
    let _ = (tally, dg);
}

#[test]
fn set_band_default_arm_reloads_and_clears_the_rsrc_byte() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    {
        let o = heap.world37_mut(w).unwrap();
        o.set_word(0x9a, 2);
        o.set_far_slot(0x42, FarPtr(0x00ee_0020)); // the rsrc+8 handle
    }
    let r = world::set_band(&mut heap, &mut sys, w, FarPtr::NULL, 0x1120);
    assert_eq!(r, 0);
    assert_eq!(
        sys.names(),
        vec!["rsrc_reload36", "api_slot34"]
    );
    assert!(sys.hit("rsrc_reload36", 0).contains(&format!("f{w:#x}+0x28")));
    assert!(sys.hit("api_slot34", 0).contains("api_slot34(0x00ee0020, 1, 0)")); // rsrc+8
    let o = heap.world37(w).unwrap();
    assert_eq!(o.word(0x9a), 1);
    assert_eq!(o.byte(0x48), 0); // rsrc+0xe
    // The already-band-1 quiet arm.
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_word(0x9a, 1);
    let r = world::set_band(&mut heap, &mut sys, w, FarPtr::NULL, 0x1120);
    assert_eq!(r, 0);
    assert!(sys.calls.is_empty());
}

#[test]
fn set_band_palette_arm_stamps_the_api_ladder_with_the_re_reads() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_word(0x9a, 2);
    let e = FarPtr(0x00cc_0008);
    let band = FarPtr(0x00dd_0010);
    sys.host_ptrs.insert((e.0, 6), band.0);
    sys.host_words.insert((band.0, 0x2a), 5);
    sys.host_words.insert((band.0, 0x2c), 7);
    let r = world::set_band(&mut heap, &mut sys, w, e, 0x1120);
    assert_eq!(r, 7);
    // The -Z- re-read law: e+6 read at 0x084c/0x0861/0x087a/0x08a6/0x0916.
    assert_eq!(sys.hits("read_ptr_field").len(), 5);
    assert_eq!(sys.hits("read_word_field").len(), 5); // 0x2a ×3 + 0x2c ×2
    assert_eq!(
        sys.names(),
        vec![
            "read_ptr_field", // 0x084c the compare
            "read_word_field",
            "read_ptr_field", // 0x0861
            "read_word_field",
            "api_slot100", // (0, 5)
            "read_ptr_field", // 0x087a
            "read_word_field",
            "api_slot100", // (0, 7)
            "api_slot100", // (2, 2)
            "read_ptr_field", // 0x08a6
            "read_word_field",
            "rsrc_reload36", // mode 5
            "api_slot78", // (handle, 2)
            "api_slot_fc", // (0)
            "api_slot78", // (handle, 2)
            "api_slot100", // (0, 0)
            "read_ptr_field", // 0x0916
            "read_word_field",
            "api_slot_fc", // (0)
            "api_slot_f0", // (7)
            "api_slot_f4", // (7)
            "api_slot34", // (handle, 7, 0)
        ]
    );
    let o = heap.world37(w).unwrap();
    assert_eq!(o.word(0x9a), 5);
    assert_eq!(o.byte(0x48), 0);
    assert!(sys.hit("api_slot_f0", 0).contains("(7)"));
}

#[test]
fn set_band_same_band_early_return_is_quiet() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_word(0x9a, 5);
    let e = FarPtr(0x00cc_0008);
    sys.host_ptrs.insert((e.0, 6), FarPtr(0x00dd_0010).0);
    sys.host_words.insert((0x00dd_0010, 0x2a), 5);
    let r = world::set_band(&mut heap, &mut sys, w, e, 0x1120);
    assert_eq!(r, 0);
    assert_eq!(sys.names(), vec!["read_ptr_field", "read_word_field"]);
}

#[test]
fn measure3_rides_the_fetch_triple_and_the_setpos_tail() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    let h = FarPtr(0x00ee_0020);
    heap.world37_mut(w).unwrap().set_far_slot(8, h);
    heap.world37_mut(w).unwrap().set_dword(0x1c, 1);
    sys.ret_ptr("fetch40_c72", FarPtr(0x1111_0001));
    sys.ret_ptr("fetch40_c72", FarPtr(0x1111_0002));
    sys.ret_ptr("fetch40_cad", FarPtr(0x2222_0003));
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0001));
    sys.host_dwords.insert((0x00aa_0001, 0x95), 0x2222_0003);
    let r = world::measure3(&mut heap, &mut sys, w, 0x33, 0x44, 0);
    assert_eq!(r, 0); // both SetBands quiet (0x9a == 1 default, e NULL)
    assert_eq!(sys.hits("fetch40_c72").len(), 2);
    assert_eq!(sys.hits("fetch40_cad").len(), 1);
    // ThingSetPos(w, cad, w2, h): +0x96 was 0, pair != 0 → the select
    // arm fires and the pair stores.
    assert!(sys.hit("op11_0f68", 0).contains("op11_0f68(0, 68, 0xaa0001)")); // (LONG)pair
    assert_eq!(heap.world37(w).unwrap().dword(0x96), 0x00aa_0001);
}

#[test]
fn reset_gizmo_clears_the_dword_walks_and_walks_all() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    {
        let o = heap.world37_mut(w).unwrap();
        o.set_dword(0x96, 0x999);
        o.set_dword(0x1c, 2);
    }
    sys.ret_ptr("fetch24", FarPtr(0x00aa_0001));
    sys.ret_ptr("fetch24", FarPtr(0x00aa_0002));
    world::reset_gizmo(&mut heap, &mut sys, w);
    assert_eq!(heap.world37(w).unwrap().dword(0x96), 0);
    assert_eq!(sys.names()[0], "fetch24");
    assert_eq!(sys.hits("op11_1dad").len(), 2);
    // WalkAll: the +0x9a != 1 arm (reload, slot34, byte, +0x9a = 1).
    assert!(sys.names().contains(&"rsrc_reload36"));
    assert!(sys.names().contains(&"api_slot34"));
    assert_eq!(heap.world37(w).unwrap().word(0x9a), 1);
    assert!(sys.names().last().copied() == Some("op48_1d4a"));
}

#[test]
fn fwd12_forwards_to_op48_1d29() {
    let (_heap, mut sys, _tally, _dg, w) = fixture();
    world::fwd12(&mut sys, w, 0x55);
    assert_eq!(sys.calls, vec![format!("op48_1d29({w:#x}, 85)")]);
}

#[test]
fn show_hide_arm_tl_carry_the_flag_laws() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    sys.ret_ptr("fetch24", FarPtr(0x00aa_0001)); // the 23-loop hand
    world::show_tl(&mut heap, &mut sys, w, 1);
    let o = heap.world37(w).unwrap();
    assert_eq!(o.byte(0x9d), 1);
    assert_eq!(o.byte(0x9c), 1);
    assert_eq!(sys.hits("op21_049a").len(), 2);
    assert!(sys.hit("op21_049a", 0).contains("+0x49")); // 0x49 FIRST
    assert!(sys.hit("op21_049a", 1).contains("+0x6f"));
    assert_eq!(sys.hits("op11_1c91").len(), 23);
    assert!(sys.names().contains(&"op12_1e34"));
    // Second show: both gates satisfied → quiet.
    let n = sys.calls.len();
    world::show_tl(&mut heap, &mut sys, w, 1);
    assert_eq!(sys.calls.len(), n);
    // Hide: the 0x9c-gated 23 loop.
    world::hide_tl(&mut heap, &mut sys, w);
    assert_eq!(sys.hits("op11_1d14").len(), 23);
    assert!(sys.names().contains(&"op12_1ea6"));
    assert_eq!(heap.world37(w).unwrap().byte(0x9c), 0);
    // Arm: the on-gated pair.
    let n = sys.calls.len();
    world::arm_tl(&mut heap, &mut sys, w, 0);
    assert_eq!(sys.calls.len(), n);
    world::arm_tl(&mut heap, &mut sys, w, 1);
    assert_eq!(sys.hits("op21_049a").len(), 4);
    assert_eq!(heap.world37(w).unwrap().byte(0x9d), 1);
}

#[test]
fn world_move_moves_the_world_and_builds_the_corner_rec() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    {
        let o = heap.world37_mut(w).unwrap();
        o.set_word(0x34, 10); // rsrc+0xc
        o.set_word(0x36, 20); // rsrc+0xe
        o.set_word(0x10, 1);
        o.set_word(0x12, 2);
        o.set_word(0xc, 5);
        o.set_word(0xe, 6);
        o.set_dword(0x1c, 1);
    }
    let h = FarPtr(0x00ee_0020);
    heap.world37_mut(w).unwrap().set_far_slot(8, h);
    sys.ret_ptr("fetch24", FarPtr(0x00aa_0001));
    world::world_move(&mut heap, &mut sys, w, 3, 4);
    assert!(sys.hit("rsrc_set_res36", 0).contains(", 13, 24)")); // 10+3, 20+4
    assert!(sys.hit("api_slot40", 0).contains("api_slot40(3, 4,"));
    assert!(sys.hit("pair34_b3f", 0).contains("+0x6f")); // 0x6f FIRST
    assert!(sys.hit("pair34_b3f", 1).contains("+0x49"));
    let o = heap.world37(w).unwrap();
    assert_eq!(o.word(0x10), 5); // 1 + dy
    assert_eq!(o.word(0x12), 5); // 2 + dx
    // rec = [w12', w12'+we, w10', w10'+wc] = [5, 11, 5, 10]
    assert!(sys
        .hit("op11_2567", 0)
        .contains("op11_2567(0x00aa0001, [0x5,0xb,0x5,0xa])"));
    assert!(sys.hit("op11_0aeb", 0).contains("op11_0aeb(0x00aa0001, 3, 4)"));
}

#[test]
fn thing_set_pos_runs_the_pair_ladder_and_the_quiet_arm() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    // Case 1: a live previous pair → deselect, select, store.
    {
        let o = heap.world37_mut(w).unwrap();
        o.set_dword(0x96, 0x999);
        o.set_word(0x98, 0x77);
        o.set_byte(0x95, 1);
        o.set_dword(0x1c, 1);
    }
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0001));
    sys.host_dwords.insert((0x00aa_0001, 0x95), KEY);
    world::thing_set_pos(&mut heap, &mut sys, w, KEY, 9, 8);
    // +0x98 is the +0x96 LONG's high half (the C's aliasing) — the
    // word write wins, the deselect key rides 0x7770999.
    assert!(sys.hit("op11_1127", 0).contains("op11_1127(1, 8, 119, 0x770999)"));
    assert!(sys.hit("op11_0f68", 0).contains("op11_0f68(1, 8, 0xaa0001)")); // (LONG)pair
    assert_eq!(heap.world37(w).unwrap().dword(0x96), 0x00aa_0001);
    // Case 2: the miss pair → deselect only, store 0.
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_dword(0x96, 0x999);
    world::thing_set_pos(&mut heap, &mut sys, w, 0x5, 9, 8); // key != 0, no items → miss
    assert_eq!(sys.hits("op11_1127").len(), 1);
    assert!(!sys.names().contains(&"op11_0f68"));
    assert_eq!(heap.world37(w).unwrap().dword(0x96), 0);
    // Case 3: pair == the current → the quiet Op48 arm.
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0001));
    sys.host_dwords.insert((0x00aa_0001, 0x95), KEY);
    {
        let o = heap.world37_mut(w).unwrap();
        o.set_dword(0x96, 0x00aa_0001); // already == the found pair (the item pointer)
        o.set_dword(0x1c, 1);
    }
    world::thing_set_pos(&mut heap, &mut sys, w, KEY, 9, 8);
    assert_eq!(sys.hits("op48_1cd0").len(), 1);
    assert!(!sys.names().contains(&"op11_1127"));
    assert!(!sys.names().contains(&"op11_0f68"));
}

#[test]
fn the_fetch_assert_family_climbs_the_ds_cells() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    // Miss → assert; hit → the op11 with the pair key.
    let r = world::thing_get(&mut heap, &mut sys, w, KEY, 1, 2);
    assert_eq!(r, 0);
    assert_eq!(sys.hit("err_assert29", 0), "err_assert29(0x273f)");
    heap.world37_mut(w).unwrap().set_dword(0x1c, 1);
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0001));
    sys.host_dwords.insert((0x00aa_0001, 0x95), KEY);
    sys.ret("op11_0eb8", 0xbeef);
    let r = world::thing_get(&mut heap, &mut sys, w, KEY, 1, 2);
    assert_eq!(r, 0xbeef);
    assert!(sys.hit("op11_0eb8", 1).contains("op11_0eb8(2, 1, 0xaa0001)")); // (b, a, (LONG)pair)
    // ThingSetName: the Op12 head, then the ds:0x2769 assert on miss.
    world::thing_set_name(&mut heap, &mut sys, w, 0x11, 0x22, 0x33);
    assert!(sys.names().contains(&"op12_1217"));
    assert!(sys.calls.iter().any(|c| c.contains("err_assert29(0x2769)")));
    // ThingSetSel: the ds:0x279a assert + the 4-arg form.
    let r = world::thing_set_sel(&mut heap, &mut sys, w, KEY, 1, 2, 3);
    assert_eq!(r, 0);
    assert!(sys.calls.iter().any(|c| c.contains("err_assert29(0x279a)")));
    // ThingCall: the ds:0x28a4 assert + Op11_0bca.
    let r = world::thing_call(&mut heap, &mut sys, w, KEY, 1, 2, 3);
    assert_eq!(r, 0);
    assert!(sys.calls.iter().any(|c| c.contains("err_assert29(0x28a4)")));
}

#[test]
fn rebuild_draw3_and_hit_test_dispatch_on_the_mode_word() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    let h = FarPtr(0x00ee_0020);
    heap.world37_mut(w).unwrap().set_far_slot(8, h);
    // mode 1: F43_0362 with the literal 1.
    heap.world37_mut(w).unwrap().set_word(0x14, 1);
    world::thing_rebuild(&mut heap, &mut sys, w, 0xa, 0xb);
    assert!(sys.hit("f43_0362", 0).contains("f43_0362(0x00ee0020, 10, 11, 1)"));
    // mode != 1: Op40_1c09.
    heap.world37_mut(w).unwrap().set_word(0x14, 2);
    world::thing_rebuild(&mut heap, &mut sys, w, 0xa, 0xb);
    assert!(sys.names().contains(&"op40_1c09"));
    // Draw3 mode 1: rebuild + hit_test (c == 0 → the F43_03c4 arm).
    heap.world37_mut(w).unwrap().set_word(0x14, 1);
    world::thing_draw3(&mut heap, &mut sys, w, 1, 2, 0);
    assert!(sys.names().contains(&"f43_0362"));
    assert!(sys.names().contains(&"f43_03c4"));
    // HitTest c != 0 → the F43_071a arm (the render's p1/p2 = 0 law).
    world::hit_test(&mut heap, &mut sys, w, 1, 2, 7);
    assert!(sys.names().last().copied() == Some("f43_071a"));
    // mode != 1: draw3 → Op40_1bb0, hit_test → Op40_1c34.
    heap.world37_mut(w).unwrap().set_word(0x14, 2);
    world::thing_draw3(&mut heap, &mut sys, w, 1, 2, 3);
    assert!(sys.names().last().copied() == Some("op40_1bb0"));
    world::hit_test(&mut heap, &mut sys, w, 1, 2, 7);
    assert!(sys.names().last().copied() == Some("op40_1c34"));
    // ThingUnk: the dropped Cad fetch.
    world::thing_unk(&mut heap, &mut sys, w);
    assert_eq!(sys.names().last().copied(), Some("fetch40_cad"));
}

#[test]
fn the_accessor_swarm_asserts_its_cells_and_relays() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_dword(4, 0x00ee_0020);
    assert_eq!(world::true1(), 1);
    // The five getters' assert cells + relays.
    let cells = ["0x27c4", "0x27f2", "0x2820", "0x284e", "0x2879"];
    for (i, cell) in cells.iter().enumerate() {
        let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
        let r = match i {
            0 => world::thing_get_w1(&mut heap, &mut sys, w, KEY, 1),
            1 => world::thing_get_w2(&mut heap, &mut sys, w, KEY, 1),
            2 => world::thing_get_w3(&mut heap, &mut sys, w, KEY, 1, 2),
            3 => world::thing_get_w4(&mut heap, &mut sys, w, KEY, 1, 2, 3, 4),
            _ => world::thing_get_w5(&mut heap, &mut sys, w, KEY, 1, 2),
        };
        assert_eq!(r, 0);
        assert!(
            sys.calls.iter().any(|c| c.contains(&format!("err_assert29({cell})"))),
            "cell {cell} missing"
        );
    }
    // The hit arm of W4 (the 7-word form).
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_dword(0x1c, 1);
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0001));
    sys.host_dwords.insert((0x00aa_0001, 0x95), KEY);
    sys.ret("op11_13db", 0x77);
    let r = world::thing_get_w4(&mut heap, &mut sys, w, KEY, 1, 2, 3, 4);
    assert_eq!(r, 0x77);
    assert!(sys.hit("op11_13db", 0).contains("op11_13db(0xaa0001, 1, 2, 3, 4)"));
    // Fwd50: the +4 LONG relay.
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_dword(4, 0x0044_0033);
    world::fwd50(&mut heap, &mut sys, w, 0x21);
    assert_eq!(sys.calls, vec!["op50_1388(0x440033, 33)"]);
}

#[test]
fn sel95_clr_set_and_dis95_carry_the_flag_and_the_dead_arms() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    {
        let o = heap.world37_mut(w).unwrap();
        // +0x98 is the +0x96 LONG's high half (the C's aliasing); the
        // word write wins → the key rides 0x7770999.
        o.set_dword(0x96, 0x999);
        o.set_word(0x98, 0x77);
    }
    let r = world::sel95_clr(&mut heap, &mut sys, w, 0x0005_0044);
    assert_eq!(r, 1);
    assert_eq!(heap.world37(w).unwrap().byte(0x95), 0);
    assert!(sys.hit("op11_1127", 0).contains("op11_1127(1, 68, 119, 0x770999)")); // di = key lo; w = the aliased high half
    let r = world::sel95_set(&mut heap, &mut sys, w, 0x0005_0044);
    assert_eq!(r, 1);
    assert_eq!(heap.world37(w).unwrap().byte(0x95), 1);
    assert!(sys.hit("op11_0f68", 0).contains("op11_0f68(1, 68, 0x770999)")); // the +0x96 LONG as left
    // Dis95a/b: the flag clear + the Op48 arm, return 1.
    let r = world::dis95a(&mut heap, &mut sys, w, 0x66);
    assert_eq!(r, 1);
    assert!(sys.hit("op48_1cd0", 0).contains(&format!("op48_1cd0({w:#x}, 102)")));
    let r = world::dis95b(&mut heap, &mut sys, w, 0x66);
    assert_eq!(r, 1);
    assert_eq!(heap.world37(w).unwrap().byte(0x95), 0);
}

#[test]
fn the_screen_pos_family_maps_the_cells_and_the_gizmos() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    let h = FarPtr(0x00ee_0020);
    let thing = FarPtr(0x00aa_0001);
    let slot6 = FarPtr(0x00bb_0002);
    heap.world37_mut(w).unwrap().set_far_slot(8, h);
    sys.ret_ptr("fetch40_c72", thing);
    sys.host_ptrs.insert((thing.0, 6), slot6.0);
    sys.host_dwords.insert((slot6.0, 0x3e), 0x1000);
    heap.world37_mut(w).unwrap().set_dword(0x1c, 1);
    sys.ret_ptr("fetch24x", FarPtr(0x00cc_0003));
    sys.host_dwords.insert((0x00cc_0003, 0x95), KEY as u16 as u32); // the find keys on (LONG)a
    sys.ret_ptr("op11_2855", FarPtr(0x1234_5678));
    sys.ret("op11_2933", 7);
    sys.host_words.insert((0x00cc_0003, 0), 0x10);
    world::screen_pos(&mut heap, &mut sys, w, KEY as u16, 0);
    // SPCore's order: C72 fetch, the thing->[+6] slot, the base read,
    // the find, 2882, 2855, 2933, then the word add.
    assert_eq!(
        sys.names(),
        vec![
            "fetch40_c72",
            "read_ptr_field",
            "read_dword_field", // the thing->[+6]->0x3e base
            "fetch24x", // the find's walk (the count is live)
            "read_dword_field", // the +0x95 key compare
            "op11_2882",
            "op11_2855",
            "op11_2933",
            "read_word_field", // the mode-0 word add
        ]
    );
    assert!(sys.hit("read_dword_field", 0).contains("0x3e)")); // fn36's offset
    assert!(sys.hit("op11_2882", 0).contains("op11_2882(0xcc0003, 0x00000000)")); // (LONG)pair
    // fn37: the 0x42 offset, mode 1 (no word add).
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_far_slot(8, h);
    sys.ret_ptr("fetch40_c72", thing);
    sys.host_ptrs.insert((thing.0, 6), slot6.0);
    sys.host_dwords.insert((slot6.0, 0x42), 0x2000);
    sys.ret_ptr("fetch24x", FarPtr(0x00cc_0003));
    sys.host_dwords.insert((0x00cc_0003, 0x95), KEY);
    world::screen_pos2(&mut heap, &mut sys, w, KEY as u16, 0);
    assert!(sys.hit("read_dword_field", 0).contains("0x42)"));
    assert_eq!(sys.hits("read_word_field").len(), 0); // the mode-1 arm rides no add
    // GizmoGet/Add ride the DGROUP cells.
    let (mut heap, mut sys, mut tally, mut mut_dg, w) = fixture();
    mut_dg.gizmo_26f0 = 0xdead;
    mut_dg.gizmo_26f4 = 0xbeef;
    heap.world37_mut(w).unwrap().set_word(0xc, 7);
    sys.ret_ptr("fetch24x", FarPtr(0x00cc_0003));
    sys.host_dwords.insert((0x00cc_0003, 0x95), KEY);
    assert_eq!(world::gizmo_get(&mut heap, &mut sys, &mut_dg, w, 1, 2), 0xdead);
    assert!(sys.names().contains(&"op11_2882"));
    sys.ret_ptr("fetch24x", FarPtr(0x00cc_0003));
    sys.host_dwords.insert((0x00cc_0003, 0x95), KEY);
    assert_eq!(world::gizmo_add(&mut heap, &mut sys, &mut mut_dg, w, 1, 2), 0xbef6); // 0xbeef + 7
    // ThingPosGet/Add read the e->[0] base.
    let e = FarPtr(0x00dd_0004);
    sys.host_dwords.insert((e.0, 0), 0x40);
    sys.ret_ptr("fetch24x", FarPtr(0x00cc_0003));
    sys.host_dwords.insert((0x00cc_0003, 0x95), KEY);
    sys.ret_ptr("op11_2855", FarPtr::NULL);
    assert_eq!(world::thing_pos_get(&mut heap, &mut sys, w, 1, 2, e), 0x40);
    sys.ret_ptr("fetch24x", FarPtr(0x00cc_0003));
    sys.host_dwords.insert((0x00cc_0003, 0x95), KEY);
    sys.ret_ptr("op11_2855", FarPtr::NULL);
    assert_eq!(world::thing_pos_add(&mut heap, &mut sys, w, 1, 2, e), 0x40);
    let _ = (tally, dg);
}

#[test]
fn find_by95_finds_by_key_misses_quietly_and_early_outs_on_zero() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_dword(0x1c, 3);
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0001));
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0002));
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0003));
    sys.host_dwords.insert((0x00aa_0001, 0x95), 0x111);
    sys.host_dwords.insert((0x00aa_0002, 0x95), KEY);
    sys.host_dwords.insert((0x00aa_0003, 0x95), 0x333);
    let r = world::find_by95(&mut heap, &mut sys, w, KEY);
    assert_eq!(r, FarPtr(0x00aa_0002));
    assert_eq!(sys.hits("fetch24x").len(), 2); // stops at the hit
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0001));
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0002));
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0003));
    let before = sys.hits("fetch24x").len();
    let r = world::find_by95(&mut heap, &mut sys, w, 0x999);
    assert_eq!(r, FarPtr::NULL);
    assert_eq!(sys.hits("fetch24x").len(), before + 3); // the full 3-item walk
    // The zero-key early out (0x182e): no walk.
    let n = sys.calls.len();
    let r = world::find_by95(&mut heap, &mut sys, w, 0);
    assert_eq!(r, FarPtr::NULL);
    assert_eq!(sys.calls.len(), n);
}

#[test]
fn pal_set_wraps_the_imul_and_the_tag_helpers_carry_the_literals() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    let handle = FarPtr(0x00ee_0020);
    heap.world37_mut(w).unwrap().set_far_slot(0x42, handle);
    // idx * (WORD)-0x3c: 44 * 0xffc4 = 0xf5b0 (u16 wrap).
    assert_eq!(world::pal_set(&mut heap, &mut sys, w, 0x2c, 9), 1);
    assert!(sys.hit("api_slot24", 0).contains("api_slot24(0xf5b0,"));
    assert!(sys.names().contains(&"op48_1cd0"));
    // Fwd31 drops w (the 43-B forwarder's wrapper law).
    heap.world37_mut(w).unwrap().set_dword(4, 0x0044_0033);
    world::fwd31(&mut heap, &mut sys, w, 0x21, 0xff);
    assert_eq!(sys.hits("op50_1388").len(), 1);
    assert!(sys.hit("op50_1388", 0).contains("op50_1388(0x440033, 33)"));
    // DrawTag: the far DGROUP string arg.
    world::draw_tag(&mut heap, &mut sys, w, 0xf);
    assert!(sys
        .hit("api_slot2c", 0)
        .contains("api_slot2c(15, 0x00001dab, 0x00ee0020)"));
    // SlotCall2bc: the self-segment fn-pointer literals.
    world::slot_call2bc(&mut sys, w, 0xf, 0x33);
    assert_eq!(
        sys.calls.last().unwrap().as_str(),
        "api_slot2bc(15, 0x00001dde, 0x00000000, 51, 0, 1)"
    );
    // The bare CHK stub.
    world::chk_stub47();
}

#[test]
fn sel48_and_show_thing_carry_both_arms() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    let rec: [u16; 10] = [1, 2, 0xd900, 0xe700, 0x4100, 5, 6, 0x24, 0x2d, 1];
    world::sel48(&mut sys, &rec, w);
    assert!(sys.hit("jf0964", 0).contains(&format!("f{w:#x}+0x6f")));
    // ShowThing: the +4 > 0 arm.
    let e = FarPtr(0x00cc_0008);
    sys.host_dwords.insert((e.0, 4), 5);
    sys.host_ptrs.insert((e.0, 8), 0x7777);
    let r = world::show_thing(&mut heap, &mut sys, w, e, 0x11);
    assert_eq!(r, 1);
    assert_eq!(sys.hits("pair3443f").len(), 2);
    assert_eq!(sys.hits("op21_04f4").len(), 2);
    assert!(sys.names().contains(&"op21_060a"));
    assert_eq!(heap.world37(w).unwrap().byte(0x9d), 0);
    assert!(sys.names().last().copied() == Some("op48_1cd0"));
    // The else arm: the 049a pair + +0x9d = 1.
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    sys.host_dwords.insert((e.0, 4), 0);
    sys.host_ptrs.insert((e.0, 8), 0x7777);
    let r = world::show_thing(&mut heap, &mut sys, w, e, 0x11);
    assert_eq!(r, 1);
    assert_eq!(sys.hits("op21_049a").len(), 2);
    assert_eq!(heap.world37(w).unwrap().byte(0x9d), 1);
    // Each Pair3443f re-reads the e+8 slot (the -Z- law).
    assert_eq!(sys.hits("read_ptr_field").len(), 2);
}

#[test]
fn walk_all_and_show_all_carry_the_strings_and_the_slot70_finisher() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_dword(0x1c, 2);
    sys.ret_ptr("fetch24", FarPtr(0x00aa_0001));
    sys.ret_ptr("fetch24", FarPtr(0x00aa_0002));
    sys.host_dwords.insert((0x00aa_0001, 0x95), 0); // quiet item
    sys.host_dwords.insert((0x00aa_0002, 0x95), 9); // shown item
    world::show_all(&mut heap, &mut sys, w, 0);
    assert!(sys.hit("pair3443f_s", 0).contains("pair3443f_s("));
    assert!(sys.hit("pair3443f_s", 0).contains("+0x6f"));
    assert!(sys.hit("pair3443f_s", 1).contains("+0x49"));
    assert_eq!(sys.hits("op11_1ea4").len(), 1); // only the 0x95 != 0 item
    assert!(sys.names().contains(&"api_slot70")); // the Slot70 finisher
    assert!(sys.names().contains(&"op21_049a")); // ArmTl's pair
    // Slot70 direct.
    world::slot70(&mut heap, &mut sys, w);
    assert_eq!(sys.hits("api_slot70").len(), 2);
    // WalkAll: the gate + the reload arm.
    world::walk_all(&mut heap, &mut sys, w);
    assert!(sys.names().contains(&"rsrc_reload36"));
    assert_eq!(heap.world37(w).unwrap().word(0x9a), 1);
    // ThingCall already covered by the assert-family gate.
}

#[test]
fn set_state_and_do_mode_dispatch_on_the_mode_words() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    // SetState: {1,2,3} quiet; else ShowTl(si != 3).
    for s in [1u16, 2, 3] {
        world::set_state(&mut heap, &mut sys, w, s);
    }
    assert!(sys.calls.is_empty());
    world::set_state(&mut heap, &mut sys, w, 4);
    assert_eq!(sys.hits("op21_049a").len(), 2); // ShowTl(1)'s arm pair
    assert_eq!(heap.world37(w).unwrap().byte(0x9d), 1);
    heap.world37_mut(w).unwrap().set_byte(0x9d, 0);
    // DoMode: the walk + the 1/2 arm (+0x16 == 3 → ArmTl + the
    // WorldMove(−0x3b, −0x10) pair).
    {
        let o = heap.world37_mut(w).unwrap();
        o.set_word(0x14, 1);
        o.set_word(0x16, 3);
        o.set_dword(0x1c, 1);
        o.set_byte(0x9c, 1); // the hide gate
    }
    sys.ret_ptr("fetch24", FarPtr(0x00aa_0001));
    let h = FarPtr(0x00ee_0020);
    heap.world37_mut(w).unwrap().set_far_slot(8, h);
    world::do_mode(&mut heap, &mut sys, w, 0x33);
    assert!(sys.hit("op48_1d80", 0).contains("op48_1d80("));
    assert_eq!(sys.hits("op11_1fa7").len(), 1);
    assert!(sys.names().contains(&"op12_1ea6")); // HideTl's tail
    assert!(sys.names().contains(&"op21_049a")); // ArmTl
    assert!(sys
        .hit("api_slot40", 0)
        .contains("api_slot40(65477, 65520,")); // (u16)(−0x3b), (u16)(−0x10)
    // DoMode mode 3: the hide + WorldMove(0x3b, 0x10) + Op21_060a.
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    {
        let o = heap.world37_mut(w).unwrap();
        o.set_word(0x14, 3);
        o.set_dword(0x1c, 0);
    }
    heap.world37_mut(w).unwrap().set_far_slot(8, h);
    world::do_mode(&mut heap, &mut sys, w, 0);
    assert!(sys.names().contains(&"op21_060a"));
    assert!(sys.hit("api_slot40", 0).contains("api_slot40(59, 16,"));
    assert!(!sys.names().contains(&"op21_049a")); // no ArmTl on arm 3
}

#[test]
fn push_world_rides_the_gworld_cell() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    dg.g_world = FarPtr(0x0050_5084);
    world::push_world(&mut sys, &dg, w);
    let want = format!("api_slot14(0x00505084, 0, {w:#x})");
    assert_eq!(sys.calls, vec![want]);
}

#[test]
fn the_sum_family_rides_the_low_word_key_casts() {
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    let h = FarPtr(0x00ee_0020);
    heap.world37_mut(w).unwrap().set_far_slot(8, h);
    heap.world37_mut(w).unwrap().set_dword(0x1c, 2);
    sys.ret_ptr("fetch40_cad", FarPtr(0x2222_0003));
    sys.ret_ptr("fetch24", FarPtr(0x00aa_0001));
    sys.ret_ptr("fetch24", FarPtr(0x00aa_0002));
    sys.host_dwords.insert((0x00aa_0001, 0x95), 0xAB00_1234);
    sys.host_dwords.insert((0x00aa_0002, 0x95), 0xCD00_5678);
    sys.ret("op11_098f", 1);
    sys.ret("op11_098f", 2);
    let r = world::sum_sel_all(&mut heap, &mut sys, w, 0x33, 0x44);
    assert_eq!(r, 3);
    assert!(sys.hit("op11_098f", 0).contains("op11_098f(0x00aa0001, 0x00001234, 51, 68)"));
    assert!(sys.hit("op11_098f", 1).contains("op11_098f(0x00aa0002, 0x00005678, 51, 68)"));
    assert!(sys.names().contains(&"op48_1cd0")); // the ThingSetPos quiet arm (the zero-count find)
    // SumSelList: the foreign-list walk keyed by the item POINTER.
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_far_slot(8, h);
    let lst = FarPtr(0x00aa_0004);
    sys.host_dwords.insert((lst.0, 4), 1);
    heap.world37_mut(w).unwrap().set_dword(0x1c, 1);
    let item = FarPtr(0x00aa_0001); // the pointer VALUE doubles as the key
    sys.ret_ptr("fetch40_cad", FarPtr(0x2222_0003));
    sys.ret_ptr("fetch24x", FarPtr(0x00bb_0000)); // the ThingSetPos find (a miss)
    sys.ret_ptr("fetch24x", item); // the lst walk
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0009)); // the loop find's walk hit
    sys.host_dwords.insert((0x00aa_0009, 0x95), item.0); // the +0x95 key == the pointer
    sys.ret("op11_098f", 5);
    let r = world::sum_sel_list(&mut heap, &mut sys, w, lst, 0x33, 0x44);
    assert_eq!(r, 5);
    assert!(sys.hit("fetch24x", 1).contains(&format!("f{:#x}+0x0", lst.0))); // the foreign list address form
    assert!(sys.hit("op11_098f", 0).contains("op11_098f(0x00aa0009, 0x00000001, 51, 68)"));
    // SumKeyed: the assert-first find + the pair's own key.
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_far_slot(8, h);
    heap.world37_mut(w).unwrap().set_dword(0x1c, 1);
    sys.ret_ptr("fetch24x", FarPtr(0x00aa_0001));
    sys.host_dwords.insert((0x00aa_0001, 0x95), KEY); // the find keys on KEY
    sys.ret_ptr("fetch40_cad", FarPtr(0x2222_0003));
    sys.ret("op11_098f", 9);
    let r = world::sum_keyed(&mut heap, &mut sys, w, KEY, 0x33, 0x44);
    assert_eq!(r, 9);
    assert!(sys.hit("op11_098f", 0).contains("op11_098f(0x00aa0001, 0x00005678, 51, 68)")); // (LONG)pair + the own-key low word
    // The miss arm asserts ds:0x28d0.
    let (mut heap, mut sys, mut tally, mut dg, w) = fixture();
    heap.world37_mut(w).unwrap().set_far_slot(8, h);
    world::sum_keyed(&mut heap, &mut sys, w, KEY, 0x33, 0x44);
    assert!(sys.calls.iter().any(|c| c.contains("err_assert29(0x28d0)")));
}

#[test]
fn the_menu_entry_trio_chains_the_z_laws() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    let node = FarPtr(0x00aa_0001);
    sys.ret_ptr("entry_query", FarPtr(0x00bb_0002));
    sys.ret_ptr("text_list_init", FarPtr(0x00bb_0003));
    let r = world::menu_entry_init_f(&mut sys, node, FarPtr(0x00cc_0004), FarPtr(0x00dd_0005));
    assert_eq!(r, node);
    assert_eq!(
        sys.names(),
        vec!["entry_init10_ctor", "entry_query", "entry_init10", "entry_release"]
    );
    assert!(sys.hit("entry_init10", 0).contains("entry_init10(0x00aa0001, 0x00bb0002)"));
    // The List twin: TextListInit's this feeds Z1 as src.
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    sys.ret_ptr("text_list_init", FarPtr(0x00bb_0003));
    let r = world::menu_entry_init_list_f(&mut sys, node, FarPtr(0x00cc_0004), FarPtr(0x00dd_0005));
    assert_eq!(r, node);
    assert_eq!(sys.names()[0], "text_list_init");
    assert_eq!(sys.names()[1], "entry_init10_ctor");
    assert!(sys.hit("entry_init10_ctor", 0).contains("0x00bb0003")); // the chained this
    // The Key-alias twin: the dead middle arg never read, key feeds both.
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    sys.ret_ptr("text_list_init", FarPtr(0x00bb_0003));
    let r = world::menu_entry_init_key_f(&mut sys, node, FarPtr(0x00ee_0006), FarPtr(0x00dd_0005));
    assert_eq!(r, node);
    assert!(sys.hit("text_list_init", 0).contains("0x00dd0005"));
    assert_eq!(sys.hits("entry_release").len(), 2); // init_f's obj + the twin's obj (both (this, 2))
}

#[test]
fn thing_dispatch_maps_the_run42_tags_and_doubles_the_miss_dispatch() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    for i in 0..7usize {
        dg.thing_globals[i] = FarPtr(0x0050_0000 + i as u32 * 4);
    }
    // Each tag → its run42 global (the arm map, not the scan order).
    let cases = [
        (world::TAG_ROLE, 5),
        (world::TAG_SCNE, 4),
        (world::TAG_POSE, 3),
        (world::TAG_ACTN, 1),
        (world::TAG_EXPR, 2),
        (world::TAG_ACTR, 0),
    ];
    for (tag, gi) in cases {
        let n = sys.calls.len();
        sys.ret("thing_helper8", 0x42);
        let r = world::thing_dispatch(&mut heap, &mut sys, &dg, tag, 1, 2, 3, 4, 5);
        assert_eq!(r, 0x42);
        let new: Vec<&str> = sys.names()[n..].to_vec();
        assert_eq!(new, vec!["far_alloc", "api4a8", "thing_helper8"]);
        assert!(sys.calls[n + 2].contains(&format!("{:#010x}", dg.g(gi).0))); // the global rides the helper ret
    }
    // The miss arm: ret 0 → the SAME dispatch again, helper skipped.
    let n = sys.calls.len();
    let r = world::thing_dispatch(&mut heap, &mut sys, &dg, 0x1234, 1, 2, 3, 4, 5);
    assert_eq!(r, 0);
    let new: Vec<&str> = sys.names()[n..].to_vec();
    assert_eq!(new, vec!["far_alloc", "api4a8"]);
    // The null-alloc arm: the reporter + the dispatch, no helper.
    heap.alloc_fails = true;
    let n = sys.calls.len();
    let r = world::thing_dispatch(&mut heap, &mut sys, &dg, world::TAG_ACTR, 1, 2, 3, 4, 5);
    assert_eq!(r, 0);
    let new: Vec<&str> = sys.names()[n..].to_vec();
    assert_eq!(new, vec!["far_alloc", "far_report4", "api4a8"]);
    assert!(sys.calls[n + 1].contains("far_report4(0x210a)"));
}

#[test]
fn make_default_things_carries_the_per_tag_scalings() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    world::make_default_things(&mut heap, &mut sys, &dg, 0x12, 0x34, 0x56, 0x78, 0x9a);
    let calls: Vec<String> = sys.hits("api4a8").iter().map(|s| s.to_string()).collect();
    assert_eq!(calls.len(), 6);
    let (a, b, c, d, e) = (0x12u16, 0x34u16, 0x56u16, 0x78u16, 0x9au16);
    let si = a;
    let di = b;
    // 'ACTR' passes through; the 0x100-scale family; 0x3e8; the STR#
    // marshal (the dword-0 push takes the d/e slots).
    let exp = [
        format!("api4a8({di},{c},{d},{e},{si},0x52544341) = 0"),
        format!(
            "api4a8({},{},{d},{e},{},0x4e544341) = 0",
            di.wrapping_mul(100),
            c.wrapping_mul(100).wrapping_add(0x63),
            si.wrapping_mul(100)
        ),
        format!(
            "api4a8({},{},{d},{e},{},0x52505845) = 0",
            di.wrapping_mul(100),
            c.wrapping_mul(100).wrapping_add(0x63),
            si.wrapping_mul(100)
        ),
        format!(
            "api4a8({},{},{d},{e},{},0x45534f50) = 0",
            di.wrapping_mul(100),
            c.wrapping_mul(100).wrapping_add(0x63),
            si.wrapping_mul(100)
        ),
        format!(
            "api4a8({},{},{d},{e},{},0x38306d49) = 0",
            di.wrapping_mul(1000),
            c.wrapping_mul(1000).wrapping_add(0x3e7),
            si.wrapping_mul(1000)
        ),
        format!(
            "api4a8({},{},0,0,{},0x23525453) = 0",
            di.wrapping_mul(10).wrapping_add(0x1388),
            c.wrapping_mul(10).wrapping_add(0x1391),
            si.wrapping_mul(10).wrapping_add(0x1388)
        ),
    ];
    for (i, want) in exp.iter().enumerate() {
        assert_eq!(&calls[i], want, "call {i}");
    }
}

#[test]
fn make_scene_things_carries_the_two_tag_scalings() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    world::make_scene_things(&mut heap, &mut sys, &dg, 0x23, 0xb, 0x1c, 0x2a, 0x35);
    let calls: Vec<String> = sys.hits("api4a8").iter().map(|s| s.to_string()).collect();
    assert_eq!(calls.len(), 2);
    assert_eq!(calls[0], "api4a8(11,28,42,53,35,0x454e4353) = 0");
    assert_eq!(
        calls[1],
        format!(
            "api4a8({},{},{},{},{},0x38306d49) = 0",
            0xbu16.wrapping_mul(10),
            0x1cu16.wrapping_mul(10).wrapping_add(9),
            0x2a,
            0x35,
            0x23u16.wrapping_mul(10)
        )
    );
}

#[test]
fn things_vt_construct_runs_seven_arms_and_skips_the_null_one() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    for i in 0..7usize {
        dg.thing_globals[i] = FarPtr(0x0050_0000 + i as u32 * 4);
    }
    for i in 0..7 {
        if i != 3 {
            sys.ret_ptr("obj_vt4", FarPtr(0x0060_0000 + i as u32 * 8));
            sys.ret("tally_helper2", 2);
        }
    }
    // (the fifo order: arms 0,1,2 get values; arm 3 falls to the NULL
    // default; arms 4,5,6 get values — matches the skip law)
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    for i in 0..7usize {
        dg.thing_globals[i] = FarPtr(0x0050_0000 + i as u32 * 4);
        if i != 3 {
            sys.ret_ptr("obj_vt4", FarPtr(0x0060_0000 + i as u32 * 8));
            sys.ret("tally_helper2", 2);
        }
    }
    world::things_vt_construct(&mut sys, &mut tally, &dg);
    assert_eq!(sys.hits("obj_vt4").len(), 7);
    assert_eq!(sys.hits("tally_helper2").len(), 6); // arm 3 skipped
    assert_eq!(sys.hits("obj_vt0").len(), 6);
    assert_eq!(tally.0, 12);
    // The per-arm order: vt4 → tally → vt0.
    let names = sys.names();
    assert_eq!(&names[0..3], &["obj_vt4", "tally_helper2", "obj_vt0"]);
    assert_eq!(&names[9..12], &["obj_vt4", "tally_helper2", "obj_vt0"]);
}

#[test]
fn build_world_catalog_phase1_then_gates_a_and_b() {
    // BRANCH B (the 0xd776 gate): catalog 0x3f.
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    sys.ret("version_word_query", 0xd776);
    world::build_world_catalog(&mut heap, &mut sys, &mut tally, &mut dg);
    assert_eq!(sys.hits("far_alloc").len(), 7 + 53); // 7 create arms + 53 dispatch cells
    assert_eq!(sys.hits("reg_obj").len(), 7);
    assert_eq!(tally.0, -42); // 7 × −6
    assert_eq!(dg.catalog_ofs, 0x3f);
    // The dispatch count: phase 2's 36 + branch B's 17.
    assert_eq!(sys.hits("api4a8").len(), 53);
    assert!(sys
        .calls
        .iter()
        .any(|c| c.contains("api4a8(1,27,0,1,1,0x454c4f52)"))); // 'ROLE' (1, 0x1b, 0L, 1, 1)
    assert!(sys
        .calls
        .iter()
        .any(|c| c.contains("api4a8(1,29,0,1,1,0x59424248)"))); // 'HBBY' (the 0x59424248 literal)
    // BRANCH A (any other word): catalog 0x2c + the shared-tail sndF.
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    sys.ret("version_word_query", 0x1234);
    world::build_world_catalog(&mut heap, &mut sys, &mut tally, &mut dg);
    assert_eq!(dg.catalog_ofs, 0x2c);
    let hits_a = sys.hits("api4a8");
    let last_names: Vec<&str> = hits_a[hits_a.len() - 3..]
        .iter()
        .map(|c| c.split('(').next().unwrap())
        .collect();
    assert_eq!(last_names, vec!["api4a8", "api4a8", "api4a8"]);
    assert!(sys.calls.last().unwrap().contains("api4a8(0,13,0,0,0,0x46646e73)")); // the branch-A 'sndF'
    // The branch-B tail triples ('sndF'/'ROLE'/'HBBY' with the string cells).
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    sys.ret("version_word_query", 0xd776);
    world::build_world_catalog(&mut heap, &mut sys, &mut tally, &mut dg);
    let tail: Vec<String> = sys.hits("api4a8")[50..]
        .iter()
        .map(|s| s.to_string())
        .collect();
    assert_eq!(tail.len(), 3);
    // Branch B's tail: 'sndF'/'ROLE'/'HBBY' with the string cells.
    assert!(tail[0].contains("api4a8(0,13,8680,0,0,0x46646e73)")); // 0x21e8
    assert!(tail[1].contains("api4a8(28,48,8688,0,28,0x454c4f52)")); // 0x21f0
    assert!(tail[2].contains("api4a8(30,55,8696,0,30,0x59424248)")); // 0x21f8
}

#[test]
fn ord49_ctor3_and_node_family_run_their_ladders() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    let p = world::ord49_ctor3(&mut heap, &mut sys, FarPtr(0x00aa_0001));
    assert_eq!(
        sys.names(),
        vec![
            "trio_reg55",
            "far_alloc",
            "ord2_pair",
            "ord2_relay",
            "ord2_relay",
            "ord2_tail",
        ]
    );
    assert!(sys.hit("far_alloc", 0).starts_with("far_alloc(0x14)"));
    assert!(sys.hit("ord2_pair", 0).contains(&format!("ord2_pair({p:#x}, 0x00aa0001)")));
    // The scene-node ctor/dtor pair.
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    let n = world::ord49_node_ctor23(&mut heap, &mut sys);
    assert_eq!(
        sys.names(),
        vec!["far_alloc", "ord49_relay16f1", "ord9_init", "ord49_relay1a26", "ord49_relay1a26"]
    );
    assert!(sys.hit("far_alloc", 0).starts_with("far_alloc(0x18)"));
    world::ord49_node_dtor24(&mut heap, &mut sys, n);
    assert_eq!(
        sys.names()[5..],
        vec!["ord49_relay1a26", "ord49_relay1a26", "ord9_rel", "far_free"]
    );
    let _ = (tally, dg);
}

#[test]
fn ord49_build8_lays_the_0xb2_object_and_prices_all_paths() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    let p = world::ord49_build8(&mut heap, &mut sys, &mut tally, 0);
    assert_ne!(p, 0);
    assert_eq!(sys.names()[0], "far_alloc");
    assert_eq!(sys.names()[1], "ord7_add");
    assert_eq!(sys.hits("text_list_init34").len(), 4);
    assert!(sys.hit("text_list_init34", 0).contains(&format!("f{p:#x}+0x22")));
    assert!(sys.hit("text_list_init34", 3).contains(&format!("f{p:#x}+0x8e")));
    let o = heap.world_info(p).unwrap();
    assert_eq!(o.word(0), 0x103c);
    assert_eq!(o.word(2), 0);
    assert_eq!(o.dword(0x56), 0xffff_ffff);
    assert_eq!(o.dword(0x7a), 0xffff_ffff);
    assert_eq!(o.dword(0x9e), 0xffff_ffff);
    assert_eq!(o.dword(0x5e), 0);
    assert_eq!(o.dword(0x1e), 0);
    assert_eq!(tally.0, 1);
    // The placement arm: no alloc, the same body.
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    let q = heap.alloc(0xb2).unwrap();
    heap.put(q, Obj::WorldInfo(Box::default()));
    let r = world::ord49_build8(&mut heap, &mut sys, &mut tally, q);
    assert_eq!(r, q);
    assert_eq!(sys.hits("far_alloc").len(), 0);
    assert_eq!(tally.0, 1);
    // The alloc-fail arm: the tail's +1 rides (0x0947), returns 0.
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    heap.alloc_fails = true;
    let r = world::ord49_build8(&mut heap, &mut sys, &mut tally, 0);
    assert_eq!(r, 0);
    assert_eq!(tally.0, 1);
    assert_eq!(sys.names(), vec!["far_alloc"]);
}

#[test]
fn ord49_dtor9_releases_the_freshobj_triple_then_the_ladder() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    let p = heap.alloc(0xb2).unwrap();
    heap.put(p, Obj::WorldInfo(Box::default()));
    let fo = heap.alloc(0x2e).unwrap();
    heap.put(fo, Obj::FreshRec(Box::default()));
    {
        let w = heap.world_info_mut(p).unwrap();
        w.set_dword(0x1e, fo);
    }
    heap.fresh_rec_mut(fo).unwrap().set_dword(0, 0x00cc_0001);
    heap.fresh_rec_mut(fo).unwrap().set_dword(4, 0x00cc_0002);
    world::ord49_dtor9(&mut heap, &mut sys, &mut tally, p, 1);
    assert_eq!(
        sys.names(),
        vec![
            "far_free", // fo->[0] (the raw AllocCopy value)
            "far_free", // fo->[4]
            "far_free", // fo itself
            "entry_release34",
            "entry_release34",
            "entry_release34",
            "entry_release34",
            "ord7_rel",
            "far_free", // p (flag&1)
        ]
    );
    assert!(sys.calls[0].contains("far_free(0xcc0001)"));
    assert!(sys.calls[1].contains("far_free(0xcc0002)"));
    assert!(sys.calls[2].contains(&format!("far_free({fo:#x})")));
    assert!(sys.hit("entry_release34", 0).contains("+0x8e")); // REVERSE order
    assert!(sys.hit("entry_release34", 3).contains("+0x22"));
    assert_eq!(tally.0, -1);
    // flag 0 → no p free; null p → tally −1 only.
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    let p = heap.alloc(0xb2).unwrap();
    heap.put(p, Obj::WorldInfo(Box::default()));
    world::ord49_dtor9(&mut heap, &mut sys, &mut tally, p, 0);
    assert!(!sys.calls.contains(&format!("far_free({p:#x})")));
    assert_eq!(tally.0, -1);
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    world::ord49_dtor9(&mut heap, &mut sys, &mut tally, 0, 1);
    assert!(sys.calls.is_empty());
    assert_eq!(tally.0, -1);
}

#[test]
fn ord49_load10_loads_the_chain_and_fills_the_freshobj() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    let p = heap.alloc(0xb2).unwrap();
    heap.put(p, Obj::WorldInfo(Box::default()));
    // The fifo hand: pair(pair) pair(get×6) pair(pair2×5) pair(pair2×5)
    // pair(pair2×5) get×4.
    sys.ret_ptr("ord7_pair", FarPtr(0x1111_0001)); // 0xe
    sys.ret_ptr("ord7_pair", FarPtr(0x1111_0002)); // 0x22
    for i in 0..6u16 {
        sys.ret("ord7_get", 0x10 + i); // 0x32..0x3c
    }
    sys.ret_ptr("ord7_pair", FarPtr(0x1111_0003)); // 0x46
    for i in 0..5u32 {
        sys.ret_ptr("ord7_pair2", FarPtr(0x2000_0000 + i)); // 0x56..0x66
    }
    sys.ret_ptr("ord7_pair", FarPtr(0x1111_0004)); // 0x6a
    for i in 0..5u32 {
        sys.ret_ptr("ord7_pair2", FarPtr(0x3000_0000 + i)); // 0x7a..0x8a
    }
    sys.ret_ptr("ord7_pair", FarPtr(0x1111_0005)); // 0x8e
    for i in 0..5u32 {
        sys.ret_ptr("ord7_pair2", FarPtr(0x4000_0000 + i)); // 0x9e..0xae
    }
    for i in 0..4u16 {
        sys.ret("ord7_get", 0x20 + i); // 0x3e..0x44
    }
    sys.ret_ptr("alloc_copy4080", FarPtr(0x00cc_0001));
    sys.ret_ptr("alloc_copy4080", FarPtr(0x00cc_0002));
    {
        let w = heap.world_info_mut(p).unwrap();
        w.set_dword(0x12, 0x21); // the name len (the AllocCopy size = +1)
        w.set_word(0x32, 0xfffe); // the movsx source
    }
    let rec = FarPtr(0x00aa_0009);
    world::ord49_load10(&mut heap, &mut sys, p, 0x77, rec);
    let o = heap.world_info(p).unwrap();
    assert_eq!(o.word(8), 0x77);
    // The Xfer34 targets are the FOREIGN band's stores (the mock's
    // fields law); the direct stores land on the slot.
    assert_eq!(sys.fields[&(p, 0xe)], 0x1111_0001);
    assert_eq!(sys.fields[&(p, 0x22)], 0x1111_0002);
    assert_eq!(sys.fields[&(p, 0x46)], 0x1111_0003);
    assert_eq!(sys.fields[&(p, 0x6a)], 0x1111_0004);
    assert_eq!(sys.fields[&(p, 0x8e)], 0x1111_0005);
    assert_eq!(o.word(0x32), 0x10);
    assert_eq!(o.word(0x3c), 0x15);
    assert_eq!(o.word(0x3e), 0x20);
    assert_eq!(o.word(0x44), 0x23);
    assert_eq!(o.far_slot(0x56), FarPtr(0x2000_0000));
    assert_eq!(o.dword(0x5e), 0x2000_0002);
    assert_eq!(o.far_slot(0x7a), FarPtr(0x3000_0000));
    assert_eq!(o.dword(0x8a), 0x3000_0004);
    assert_eq!(o.far_slot(0x9e), FarPtr(0x4000_0000));
    assert_eq!(o.dword(0xae), 0x4000_0004);
    let fo = o.dword(0x1e) as Far;
    assert_ne!(fo, 0);
    let fresh = heap.fresh_rec(fo).unwrap();
    assert_eq!(fresh.far_slot(0), FarPtr(0x00cc_0001));
    assert_eq!(fresh.far_slot(4), FarPtr(0x00cc_0002));
    assert_eq!(fresh.dword(0x14), 16); // the movsx of [p+0x32] = 0x10 (the loader fills it first)
    assert_eq!(fresh.word(0x24), 0x77); // the +0x24 = [p+8] copy
    assert!(sys.hit("alloc_copy4080", 0).starts_with("alloc_copy4080(0x22)")); // 0x21 + 1
    assert!(sys.hit("copy_mem1", 0).contains("copy_mem1(0x00cc0001,"));
    assert_eq!(sys.names().last().copied(), Some("ord7_tail"));
    // The Xfer34 cites ride 0xe/0x22/0x46/0x6a/0x8e.
    for (i, off) in ["0xe", "0x22", "0x46", "0x6a", "0x8e"].iter().enumerate() {
        assert!(
            sys.hit("xfer34", i).contains(&format!("+{off},")),
            "xfer34 {i} missing {off}"
        );
    }
}

#[test]
fn ord49_rel_find_throw_and_load29_carry_the_roller_laws() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    let p = heap.alloc(0x49).unwrap();
    world::ord49_rel14(&mut sys, p);
    assert!(sys.hit("ord24_ins", 0).contains(&format!("ord24_ins(12, 0, {p:#x})")));
    sys.ret("ord24_find", 4);
    assert_eq!(world::ord49_find15(&mut sys, p), 4);
    assert!(sys
        .hit("ord24_find", 0)
        .contains(&format!("ord24_find(12, {:#x})", p as u16)));
    // Throw26: the trio + the StrLit; the h==0 shape keeps the throw dead.
    let n = sys.calls.len();
    world::ord49_throw26(&mut sys, p, FarPtr::NULL, FarPtr::NULL);
    assert_eq!(sys.names()[n..], vec!["trio_reg55", "str_lit1"]);
    assert!(sys.hit("str_lit1", 0).contains("str_lit1(0x00000000, 5, 0x00002e6e)"));
    // Load29: the str_ctor == 1 arm (no throw).
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    let rec = FarPtr(0x00aa_0009);
    sys.host_dwords.insert((rec.0, 8), 0x42);
    sys.ret("str_ctor", 1);
    let r = world::ord49_load29(&mut heap, &mut sys, rec);
    assert_ne!(r, 0);
    assert_eq!(
        sys.names(),
        vec![
            "far_alloc",
            "ord9_pair",
            "ord49_relay1a26",
            "ord49_relay1a26",
            "read_dword_field", // the [rec+8] key
            "str_ctor",
            "ord12_get",
        ]
    );
    assert!(sys.hit("str_ctor", 0).contains("str_ctor(0x00000000, 0x00000000, 0x00000000, 66)"));
    // The != 1 arm: ErrFill54 + Throw55(ord8:0x19d1), no Ord12Get.
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    sys.host_dwords.insert((rec.0, 8), 0x42);
    sys.ret("str_ctor", 2);
    let r = world::ord49_load29(&mut heap, &mut sys, rec);
    assert_ne!(r, 0);
    assert!(sys.names().contains(&"err_fill54"));
    assert!(sys.hit("throw55", 0).contains("throw55(0x00000000, 6609)")); // 0x19d1
    assert!(sys.names().contains(&"ord12_get")); // the render's linear body continues past the throw call
}

#[test]
fn the_ord44_45_relays_ride_the_world_pair() {
    let (mut heap, mut sys, mut tally, mut dg, _w) = fixture();
    world::ord49_relay27(&mut sys, 0);
    assert_eq!(sys.names(), vec!["ord45_get_a", "ord45_get_b"]);
    assert!(sys.hit("ord45_get_a", 0).contains("0x4f524f50")); // the actor::WORLD_PAIR datum
    world::ord49_relay28(&mut sys, 0);
    assert_eq!(
        sys.names()[2..],
        vec!["ord45_get_a", "ord44_vt", "ord45_get_b", "ord44_vt2"]
    );
}

#[test]
fn the_absorbed_world_round_trips_through_the_moved_type() {
    // The moved 0x100 store: put, farm-cell write/read, tbl halves,
    // FieldAddr wrap, the lo/hi splits, and the command farm riding it.
    let mut heap = Heap::default();
    let w = heap.alloc(world::WORLD_SIZE).expect("heap slot");
    heap.put(w, Obj::World(Box::default()));
    {
        let wo = world::world(&mut heap, w);
        wo.set_cell(3, 0xbeef);
        wo.set_tbl(8, 0x240);
        wo.set_word(0x14, 1);
        wo.add_cell(3, 0x11); // the "rides += ax" law
    }
    let wo = world::world_ref(&heap, w);
    assert_eq!(wo.cell(3), 0xbeef + 0x11);
    assert_eq!(wo.tbl(8), 0x240);
    assert_eq!(wo.vt(), 0);
    assert_eq!(wo.h(), FarPtr(0x240));
    assert_eq!(wo.w14(), 1);
    assert_eq!(wo.sync(), 0);
    // The WORD-halves law.
    assert_eq!(world::lo(0x1234_5678), 0x5678);
    assert_eq!(world::hi(0x1234_5678), 0x1234);
    // The FieldAddr BCC add form wraps u16.
    let a = FieldAddr::of(w).add(0xffff);
    assert_eq!(a.off, 0xffff);
    assert_eq!(a.add(1).off, 0);
    // The vtable stamps moved with the type (the ctor/dtor law).
    assert_eq!(world::WORLD_VT, 0x2378);
    assert_eq!(world::WORLD_VT_RESET, 0x2380);
    assert_eq!(world::CELL_BASE, 0x34);
    // The farm dispatch law rides unchanged over the moved store.
    assert_eq!(command::DISPATCH.len(), 41);
    assert_eq!(command::DISPATCH[0].ord, 4);
    assert_eq!(command::DISPATCH[40].ord, 44);
}
