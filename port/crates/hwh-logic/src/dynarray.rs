// law: THE DYNARRAY FAMILY + THE EVENT BAND — src2 bands 0x1118 (MAIN16.DLL
// ord 36: the list core `KZ0000` fns 0-7, the object module `LB0279` fns
// 8-18, the CHK farm `LC04C2` fns 19-20 + three 37-B EH runs, the resource
// module `LD0536` fns 21-26), 0x1140 (ord 41: the FOUR DynArray
// instantiations A-D `LX0000`/`LY0591`/`LZ0AB5`/`MA104B` — the roll-6
// named result, 63 intra + 12 cross twins of 89 spans — plus HH16.EXE
// seg 41's six DGROUP slot-exchange shims `GSP4DEE`), and 0x1148 (ord 42,
// the event band: the scanner `MB02F8`, the dispatch register `MC0F0F`,
// the event field `MD133E`, the event tail `NZ1796`, and the MenuEntryInit
// Z-trio `ZZ0048`). One 0x10 header shape `{tag WORD +0, vt WORD +2,
// count LONG +4, items far* +8, cap LONG +0xc}` runs the whole family
// (the list core's FreeAll/ListAssign field law IS the instantiation
// heads' ArrNew field law); the module name is the C's own census
// vocabulary (LX0000 "DynArray family instantiation A-D", KZ0000 fn6's
// "DynArrayAddB" twin cite).
//
// All functions ported from the src2 C renders verbatim (P1 roll 6 byte
// evidence cited per function; GSP4DEE per the phase-3 draft capstone
// decode of /tmp/hh16_1140.bin). Same field offsets, same integer
// arithmetic (the (WORD) truncations, the LONG signed compares, the u16
// wraps are behavior). Foreign far calls are modeled by the [`DynSys`]
// trait — every method cites its seg:fn — the ported functions pin the
// call ORDER and argument shapes. The DGROUP instance tally rides
// `textlist::Tally` (ss:[0x10] gInstCount, one cell across MAIN16).
// Memory-model divergences (FarAlloc failure paths, the render's
// documented stub bodies for header-only spans) are documented at each
// site; the field/semantics surface is unchanged. Band 0x1148 NZ1796's
// twelve 63-B setter siblings render by reference (the RP0667
// no-factoring law) and MB02F8 fn7's phase bodies are the render's own
// `Phase` stub — both cited in the coverage table, not expanded.

use crate::actor::{Far, FarPtr, Heap, Obj};
use crate::textlist::Tally;

// ---------------------------------------------------------------------------
// Band identity + DGROUP cells
// ---------------------------------------------------------------------------

/// gid 0x1118 — MAIN16.DLL ord 36 (the list core / object / resource
/// band), NE base 0x11180000 (KZ0000 header).
pub const GID_1118: u16 = 0x1118;
/// gid 0x1140 — MAIN16.DLL ord 41 (the four DynArray instantiations),
/// NE base 0x11400000 (LX0000 header).
pub const GID_1140: u16 = 0x1140;
/// gid 0x1148 — MAIN16.DLL ord 42 (the event band), NE base 0x11480000
/// (ZZ0048 header).
pub const GID_1148: u16 = 0x1148;

/// The 0x1118 list-core object stamp (LB0279 `ObjNew` 0x02bc raw tag).
pub const LIST_TAG_21EA: u16 = 0x21ea;
/// The list vt offset (LB0279 0x02b6 — FX ord35:0x21e2, the efbecc9e
/// 12-B vt cell's ord-35 placement).
pub const LIST_VT_21E2: u16 = 0x21e2;
/// `ObjNew`/`ObjNewCopy`'s `FarAlloc(0x10)` (LB0279 0x0294/0x02ec).
pub const SZ_LIST_10: u16 = 0x10;

/// The LD0536 resource stamp (0x057f raw tag).
pub const RSRC_TAG_7CC: u16 = 0x7cc;
/// The LD0536 vt offset (0x057d — FX ord36:0x07c4, the efbecc9e cell's
/// fourteenth placement).
pub const RSRC_VT_7C4: u16 = 0x07c4;
/// `RsrcCtor`'s `FarAlloc(0x12)` (LD0536 0x0551).
pub const SZ_RSRC_12: u16 = 0x12;

/// The 0x1118 band's EH base — DGROUP cell 0x23f8, the ord-35 TU's cell
/// (KZ0000 fn0/LB0279 fn18 CHK stubs ride it).
pub const EH_CELL_23F8: u16 = 0x23f8;
/// LC04C2 fn19's foreign-TU cell (the ORD-40 TU's EH base 0x2958).
pub const EH_CELL_2958: u16 = 0x2958;
/// LC04C2 fn20's foreign-TU cell (a third TU's EH base 0x2c8c).
pub const EH_CELL_2C8C: u16 = 0x2c8c;
/// LX0000 fn21's CHK cell — the ORD-42 TU's EH base (the inst-B module's
/// ctor check, linker-placed ahead of LY0591).
pub const EH_CELL_2A6E: u16 = 0x2a6e;
/// The inst-C module's CHK cell — the ORD-43 TU's base (LZ0AB5 census).
pub const EH_CELL_2C14: u16 = 0x2c14;
/// MA104B CHK farm cell (LX0000 header census).
pub const EH_CELL_2C3A: u16 = 0x2c3a;
/// MA104B CHK farm cell (LX0000 header census).
pub const EH_CELL_2CFA: u16 = 0x2cfa;
/// MA104B CHK farm cell (LX0000 header census).
pub const EH_CELL_3820: u16 = 0x3820;

/// THE CHK FARM [0x1542,0x15db) (MA104B): seven bare CHK stub twins
/// back to back with 1-B 0x00 filler cells — each a foreign TU's ctor
/// check, in span order (LX0000 header).
pub const CHK_FARM_1140: [u16; 7] = [
    EH_CELL_2A6E, EH_CELL_2C14, EH_CELL_2958, EH_CELL_2C3A, EH_CELL_2C8C, EH_CELL_2CFA,
    EH_CELL_3820,
];

/// LC04C2's three NEW 37-B EH data-block RUNS (the -Vf law: the +60
/// delta is EH data blocks only; md5s from the LC04C2 header).
pub const LC04C2_RUN_MD5: [&str; 3] = ["1ecbf5fc", "dc0c8e19", "69b34087"];

/// The six consecutive DGROUP slots the GSP4DEE shims exchange
/// (0x4dee..0x4df8 — GSP4DEE header; one 6-word near-cast block).
pub const XCHG_SLOTS_1140: [u16; 6] = [0x4dee, 0x4df0, 0x4df2, 0x4df4, 0x4df6, 0x4df8];

/// The event TU's second EH cell (NZ1796/ZZ0048 headers — DGROUP 0x2a6e,
/// the same cell LX0000's farm carries for the ord-42 TU).
pub const EH_CELL_1148: u16 = 0x2a6e;

/// NZ1796's thirteen 63-B setter siblings — [start, end) TRUE spans
/// (fn20 + fns 22-33, ONE slot variance per copy; the RP0667
/// no-factoring law keeps them by-reference renders; the 0x2a4a span is
/// the roll-6 walk artifact's TRUE 63-B end).
pub const SETTER_SPANS_1148: [(u16, u16); 13] = [
    (0x1e81, 0x1ec0),
    (0x22ee, 0x232d),
    (0x24cb, 0x250a),
    (0x2675, 0x26b4),
    (0x27d6, 0x2815),
    (0x2944, 0x2983),
    (0x2a4a, 0x2a89),
    (0x2b64, 0x2ba3),
    (0x2dee, 0x2e2f),
    (0x2f70, 0x2faf),
    (0x3051, 0x3090),
    (0x312b, 0x316a),
    (0x3205, 0x3244),
];

// ---------------------------------------------------------------------------
// The 0x10 list header / the 0x12 resource record (the family's grids)
// ---------------------------------------------------------------------------

/// The 0x10 DynArray/list header the whole family shares: +0 tag WORD,
/// +2 vt WORD, +4 count LONG, +8 items far*, +0xc cap LONG. The port
/// owns the object in the modeled heap ([`Obj::List10`]); every accessor
/// is a byte-offset read like the C's far derefs.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct ListObj(pub [u16; 8]);

impl ListObj {
    /// The C's word read at a byte offset.
    pub fn word(&self, off: u16) -> u16 {
        self.0[((off >> 1) & 0x07) as usize]
    }

    pub fn set_word(&mut self, off: u16, v: u16) {
        self.0[((off >> 1) & 0x07) as usize] = v;
    }

    /// The C's LONG read (two packed words, little-endian).
    pub fn dword(&self, off: u16) -> u32 {
        (self.word(off) as u32) | ((self.word(off.wrapping_add(2)) as u32) << 16)
    }

    pub fn set_dword(&mut self, off: u16, v: u32) {
        self.set_word(off, v as u16);
        self.set_word(off.wrapping_add(2), (v >> 16) as u16);
    }

    /// +4 — the count (LONG; the FreeAll walk's bound, the ListLast
    /// fetch index).
    pub fn count(&self) -> i32 {
        self.dword(4) as i32
    }

    pub fn set_count(&mut self, v: i32) {
        self.set_dword(4, v as u32);
    }

    /// +8 — the items block (a far VALUE; the C's `*(void far * far *)`.
    /// The block's contents are foreign memory riding the [`DynSys`]
    /// field seams.
    pub fn items(&self) -> FarPtr {
        FarPtr(self.dword(8))
    }

    pub fn set_items(&mut self, p: FarPtr) {
        self.set_dword(8, p.0);
    }

    /// +0xc — the capacity (LONG; ListAssign's grow gate).
    pub fn cap(&self) -> i32 {
        self.dword(0xc) as i32
    }

    pub fn set_cap(&mut self, v: i32) {
        self.set_dword(0xc, v as u32);
    }
}

/// The 0x12 LD0536 resource record: +0 tag, +2 vt, +4 res word,
/// +8 handle dword, +0xc/+0xe args, +0x10 state word (LD0536 header
/// field map). +0xa reads the handle's high word — the reload's
/// apiSetB0 arg rides it verbatim.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct RsrcObj(pub [u16; 9]);

impl RsrcObj {
    /// The C's word read at a byte offset (offsets past the 0x12 block
    /// wrap the 9-word neighbourhood — environment, not logic).
    pub fn word(&self, off: u16) -> u16 {
        self.0[(off >> 1) as usize % 9]
    }

    pub fn set_word(&mut self, off: u16, v: u16) {
        self.0[(off >> 1) as usize % 9] = v;
    }

    /// The C's LONG read (two packed words, little-endian).
    pub fn dword(&self, off: u16) -> u32 {
        (self.word(off) as u32) | ((self.word(off.wrapping_add(2)) as u32) << 16)
    }

    pub fn set_dword(&mut self, off: u16, v: u32) {
        self.set_word(off, v as u16);
        self.set_word(off.wrapping_add(2), (v >> 16) as u16);
    }

    /// +8 — the resource handle (a far VALUE from the [0x4f0c] APIVTBL
    /// apiSetB0 slot).
    pub fn handle(&self) -> FarPtr {
        FarPtr(self.dword(8))
    }

    pub fn set_handle(&mut self, p: FarPtr) {
        self.set_dword(8, p.0);
    }
}

// ---------------------------------------------------------------------------
// The seam — one trait for the whole group (the C's far-call imports)
// ---------------------------------------------------------------------------

/// The 0x1118/0x1140/0x1148 bands' extern table. Every method cites its
/// seg:fn; the ported functions pin call ORDER and argument shapes (the
/// wave-1 seam convention).
pub trait DynSys {
    // -- seg1: the far heap --------------------------------------------------
    /// `FarAlloc(cb)` / `New(cb)` (seg1:0x402a add sp,2) — `None` models
    /// the 0:0 return; every C null arm rides.
    fn far_alloc(&mut self, heap: &mut Heap, cb: u16) -> Option<Far>;
    /// `FarFree(p)` (seg1:0x3f8a add sp,4) — the far-VALUE form (the
    /// FreeAll walk frees the items the array stores). Recording only —
    /// the modeled release is the caller's `heap.free`.
    fn far_free(&mut self, p: FarPtr);
    /// `FarRealloc(cb)` (seg1:0x4080, the 2-word form) — ListAssign's
    /// grow arm; 0:0 models exhaustion.
    fn far_realloc(&mut self, cb: u16) -> FarPtr;

    // -- seg5/seg24: the list-op family (the family Find/fetch/add) ----------
    /// `Find5(lst, key)` (seg5:0x0b5b add sp,8) — the family Find.
    fn find5(&mut self, lst: FarPtr, key: i32) -> i32;
    /// `ListOp7e8(a, lst)` (seg5:0x07e8 — the dtor's (0, this) call,
    /// add sp,6).
    fn list_op7e8(&mut self, a: FarPtr, lst: FarPtr);
    /// `ListOp9c9(lst, a, b, c)` (seg5:0x09c9 add sp,0xc — the 5-word
    /// form).
    fn list_op9c9(&mut self, lst: FarPtr, a: i32, b: i32, c: i32);
    /// `ListAddRaw24(lst, item)` (seg24:0x0f0e RG0F0E add sp,8 — the
    /// ord-24 band's add slot; KZ0000 fn6's twin cite "DynArrayAddB").
    fn list_add_raw24(&mut self, lst: FarPtr, item: u32);
    /// `ListInit5(lst)` (seg5:0x06cc add sp,4 — ObjNew's init).
    fn list_init5(&mut self, lst: FarPtr);
    /// `ListCopy5(lst, src)` (seg5:0x075a add sp,8 — ObjNewCopy's copy).
    fn list_copy5(&mut self, lst: FarPtr, src: FarPtr);
    /// `ListFetch5(lst, idx)` (seg5:0x0aa1 add sp,8 — the indexed fetch).
    fn list_fetch5(&mut self, lst: FarPtr, idx: i32) -> i32;
    /// `ListOp841(lst, a)` (seg5:0x0841 — LB0279 fn10's forward).
    fn list_op841(&mut self, lst: FarPtr, a: i32);
    /// `ListOp90e(lst, a)` (seg5:0x090e — LB0279 fn11's forward; the
    /// intra-twin of fn10's shape).
    fn list_op90e(&mut self, lst: FarPtr, a: i32);
    /// `ListOpC72(lst, a)` (seg5:0x0c72 — LB0279 fn14's forward).
    fn list_op_c72(&mut self, lst: FarPtr, a: i32);
    /// `ListOpCd2(lst, a, b)` (seg5:0x0cd2 add sp,0xc — the 5-word form).
    fn list_op_cd2(&mut self, lst: FarPtr, a: i32, b: i32);
    /// `ListOpD30(lst, a)` (seg5:0x0d30 — LB0279 fn16's forward).
    fn list_op_d30(&mut self, lst: FarPtr, a: i32);

    // -- seg22: the rsrc-op family -------------------------------------------
    /// `RsrcOpA1c(r, w1, w2)` (seg22:0x0a1c add sp,8 — RsrcCtor's init).
    fn rsrc_op_a1c(&mut self, r: FarPtr, w1: u16, w2: u16);
    /// `RsrcOpA80(a, r)` (seg22:0x0a80 — the dtor's (0, this) call,
    /// add sp,6).
    fn rsrc_op_a80(&mut self, a: FarPtr, r: FarPtr);

    // -- the [0x4f0c] APIVTBL slots (the RR0727 law; les bx,[0x4f0c]
    //    then lcall es:[bx+slot]) -------------------------------------------
    /// `apiQryAc(handle)` (es:[bx+0xac] slot, add sp,4).
    fn api_qry_ac(&mut self, handle: FarPtr) -> u16;
    /// `apiSetB0(key, arg)` (es:[bx+0xb0] slot, add sp,6 — dx:ax).
    fn api_set_b0(&mut self, key: u32, arg: u16) -> FarPtr;
    /// `apiClrB4(handle)` (es:[bx+0xb4] slot, add sp,4).
    fn api_clr_b4(&mut self, handle: FarPtr);

    // -- foreign far-field reads/writes (the deref-through-arg law) ----------
    /// `*(WORD far *)p` — ListAssign's WORD-pair copy source, MD133E's
    /// field rows.
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16;
    /// `*(BYTE far *)p` — EvHint18's +8 byte.
    fn read_byte_field(&mut self, p: FarPtr, off: u16) -> u8;
    /// `*(LONG far *)p` — FreeAll's walk bound, ListAssign's cap gate.
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32;
    /// `*(void far * far *)p` — FreeAll's items[i] fetch.
    fn read_ptr_field(&mut self, p: FarPtr, off: u16) -> FarPtr;
    /// `*(WORD far *)p = v` — ListAssign's copy-target store (row
    /// 0x01f2 `*to = *from`).
    fn write_word_field(&mut self, p: FarPtr, off: u16, v: u16);

    // -- the event band's segs -----------------------------------------------
    /// `EhInit55()` (seg55:0x0000 register-arg EH law — MB02F8 0x0311/
    /// 0x0da8, MC0F0F 0x0f28/0x1088/0x11fa).
    fn eh_init55(&mut self);
    /// `EhTally55(obj, a)` (seg55:0x030b add sp,6 — the scanner's refund
    /// law).
    fn eh_tally55(&mut self, obj: FarPtr, a: u16);
    /// `Op2_119e(sel)` (seg2:0x119e add sp,4).
    fn op2_119e(&mut self, sel: FarPtr);
    /// `Op2_1165(a)` (seg2:0x1165 add sp,4 — EvLoad12's tail).
    fn op2_1165(&mut self, a: FarPtr);
    /// `Op2_0bde(a)` (seg2:0x0bde add sp,4 — EvFind17's body).
    fn op2_0bde(&mut self, a: FarPtr);
    /// `F51_1888(a)` (seg51:0x1888 add sp,4 — the scanner phase's third
    /// call).
    fn f51_1888(&mut self, a: FarPtr);
    /// `F51_194e(a)` (seg51:0x194e add sp,4 — the scanner phase's fourth
    /// call).
    fn f51_194e(&mut self, a: FarPtr);
    /// `F44_2a1c(a)` (seg44:0x2a1c add sp,4 — EvLoad12's head).
    fn f44_2a1c(&mut self, a: FarPtr);
    /// `Fetch24(arr, idx)` (seg24:0x0ec1 add sp,8 — the indexed fetch).
    fn fetch24(&mut self, arr: FarPtr, idx: i32) -> FarPtr;
    /// `ErrAssert29b(cell)` (seg29:0x1963 — the register band's assert).
    fn err_assert29b(&mut self, cell: FarPtr);
    /// `Query133e(this, key)` — the TU-local near call at 0x17b8
    /// (e8 83 fb → 0x133e, the MD133E module head; the render keeps the
    /// WORD result the guard tests).
    fn query_133e(&mut self, this_: FarPtr, key: FarPtr) -> u16;
    /// `TrioReg55()` (seg55:0x0000 — the setter family's EH
    /// registration; each fn lcalls with ax = ord42:0x0000, bx = the
    /// fn's own EH block).
    fn trio_reg55(&mut self);

    // -- seg34: the menu-entry family (the ZZ0048 trio's imports) ------------
    /// `EntryInit10(fresh, entry)` (seg34:0x0fa8).
    fn entry_init10(&mut self, fresh: FarPtr, entry: FarPtr);
    /// `EntryQuery(obj, key)` (seg34:0x1486 — dx:ax).
    fn entry_query(&mut self, obj: FarPtr, key: FarPtr) -> FarPtr;
    /// `EntryRelease(obj, flag)` (seg34:0x0f3c — the trio's (node, 2)).
    fn entry_release(&mut self, obj: FarPtr, flag: u16);
    /// `TextListInit(buf, src)` (seg34:0x0e42 — dx:ax `this`).
    fn text_list_init(&mut self, buf: FarPtr, src: FarPtr) -> FarPtr;
}

// ---------------------------------------------------------------------------
// band 0x1118 — KZ0000: the list core (fns 0-7)
// ---------------------------------------------------------------------------

/// fn0 [0x0000,0x0015) — the bare CHK stub twin (DGROUP cell
/// [`EH_CELL_23F8`]), -w-par law.
pub fn list_stub0() {}

/// fn1 [0x0015,0x006e) 89 B — `ListDtor(lst, flag)` (KZ0000): the −1
/// FIRST, the stamp pair (vt 0x003a THEN tag 0x0040 — the byte order),
/// the null-gated `ListOp7e8(0, this)` 0x004e, the flag&1 `FarFree`
/// 0x0062 (OUTSIDE the null gate — the C frees 0:0 too). NON-EH bytes.
pub fn list_dtor36(heap: &mut Heap, sys: &mut impl DynSys, tally: &mut Tally, lst: Far, flag: u16) {
    let keep = flag; // si
    tally.0 -= 1; //                        0x002a dec ss:[0x10]
    if lst != 0 {
        //                  0x0030
        {
            let o = heap.list10_mut(lst).expect("the 0x1118 list slot");
            o.set_word(2, LIST_VT_21E2); //   0x003a FX ord35:0x21e2
            o.set_word(0, LIST_TAG_21EA); //  0x0040 tag
        }
        sys.list_op7e8(FarPtr::NULL, FarPtr(lst)); // 0x004e add sp,6
    }
    if keep & 1 != 0 {
        //                    0x0055 test si,1
        sys.far_free(FarPtr(lst)); //      0x0062 add sp,4 (the C frees 0:0 too)
        if lst != 0 {
            heap.free(lst); // the modeled release — real slots only
        }
    }
}

/// fn2 [0x006e,0x00b9) 75 B — `ListHas(lst, key)` (twin
/// ord28@0x92/ord33@0x92/ord38@0x39/ord38@0xac5): `Find5 != -1` → 1/0
/// (the 66 shl/shrd pack 0x0099).
pub fn list_has36(sys: &mut impl DynSys, lst: FarPtr, key: i32) -> u16 {
    if sys.find5(lst, key) != -1 {
        //      0x0095
        return 1; //                        0x00ab
    }
    0 //                                    0x00b0
}

/// fn3 [0x00b9,0x00e2) 41 B — the bare `Find5` forward (twin
/// ord28@0xdd family — the 41-B accessor law); the result is dropped.
pub fn list_fwd3(sys: &mut impl DynSys, lst: FarPtr, key: i32) {
    sys.find5(lst, key); //                0x00d7 add sp,8
}

/// fn4 [0x00e2,0x0141) 95 B — `FreeAll(lst)` (twin ord24@0xe62): the
/// count-gated walk freeing each `items[i]` (the (WORD)(i*4) stride,
/// the shl ax,2 law), then count = 0. The bound field is RE-READ each
/// iteration (the C's `-Z-` re-les law).
pub fn free_all36(heap: &mut Heap, sys: &mut impl DynSys, lst: Far) {
    let mut i: i32 = 0; //                 [bp-6]
    while {
        let o = heap.list10(lst).expect("the 0x1118 list slot");
        o.count()
    } > i {
        //                                 0x0120
        let items = heap.list10(lst).expect("the 0x1118 list slot").items();
        let item = sys.read_ptr_field(items, (i as u32).wrapping_mul(4) as u16); // 0x00fe-0x0111
        sys.far_free(item); //             0x0115 add sp,4
        i += 1; //                         0x011c
    }
    heap.list10_mut(lst)
        .expect("the 0x1118 list slot")
        .set_count(0); //                      0x0131
}

/// fn5 [0x0141,0x0219) 216 B — `ListAssign(dst, src)` (twin
/// ord28@0x1b6/ord33@0x1b6/ord38@0x15d/ord38@0xbe9): the SAME-CELL skip
/// (0x015c FLAG row), the LONG cap gate growing dst (free old block +
/// `FarRealloc((WORD)(cap-word) * 4)` — the WORD half × 4), the count
/// copy, the WORD-pair copy loop ((WORD)(i*2) stride — this twin's
/// element law), returns dst.
pub fn list_assign36(heap: &mut Heap, sys: &mut impl DynSys, dst: Far, src: Far) -> Far {
    if src == dst {
        //                          0x015c the 0f84ab00 je FLAG row
        return src; //                     0x020b (dx:ax = src)
    }
    let (src_cap, dst_cap) = {
        let d = heap.list10(dst).expect("the 0x1118 list slot");
        let s = heap.list10(src).expect("the 0x1118 list slot");
        (s.cap(), d.cap())
    };
    if src_cap > dst_cap {
        //                    0x0170 the jbe inverse
        let src_cap = heap.list10(src).expect("the 0x1118 list slot").cap();
        let old_items = {
            let d = heap.list10_mut(dst).expect("the 0x1118 list slot");
            d.set_cap(src_cap); //         0x017d
            d.items()
        };
        sys.far_free(old_items); //        0x018e add sp,4
        let grown = sys.far_realloc((src_cap as u32 as u16).wrapping_mul(4)); // 0x01a1 add sp,2
        heap.list10_mut(dst)
            .expect("the 0x1118 list slot")
            .set_items(grown);
    }
    let src_count = heap.list10(src).expect("the 0x1118 list slot").count();
    heap.list10_mut(dst)
        .expect("the 0x1118 list slot")
        .set_count(src_count); //          0x01be
    let (src_items, dst_items) = {
        let s = heap.list10(src).expect("the 0x1118 list slot");
        let d = heap.list10(dst).expect("the 0x1118 list slot");
        (s.items(), d.items())
    };
    let mut i: i32 = 0;
    while src_count > i {
        //                       0x01fd
        let off = (i as u32).wrapping_mul(2) as u16; // the (WORD)(i*2) law
        let from = sys.read_word_field(src_items, off); // 0x01e4
        sys.write_word_field(dst_items, off, from); //     0x01f2 *to = *from
        i += 1;
    }
    dst //                                 0x020b dx:ax
}

/// fn6 [0x0219,0x024c) 51 B — `ListAddRaw(lst, item)` (twin
/// ord28@0x505/ord38@0xd41 = DynArrayAddB): the seg24 add-slot forward.
pub fn list_add_raw36(sys: &mut impl DynSys, lst: FarPtr, item: u32) {
    sys.list_add_raw24(lst, item); //      0x023e add sp,8
}

/// fn7 [0x024c,0x0279) 45 B — the `ListOp9c9` forward (twin
/// ord28@0x2b5 family — the 5-word form).
pub fn list_op9c9w(sys: &mut impl DynSys, lst: FarPtr, a: i32, b: i32, c: i32) {
    sys.list_op9c9(lst, a, b, c); //       0x026e add sp,0xc
}

// ---------------------------------------------------------------------------
// band 0x1118 — LB0279: the object module (fns 8-18)
// ---------------------------------------------------------------------------

/// fn8 [0x0279,0x032d) 88 B — `ObjNew(obj in/out)` (decomp
/// FUN_1118_0279, NEW body): null → `FarAlloc(0x10)` (0:0 arm returns),
/// `ListInit5` on BOTH paths 0x02ac, the stamp pair (vt 0x02b6 THEN tag
/// 0x02bc — the byte order), the +1 tally 0x02c1, returns this (dx:ax).
pub fn obj_new36(heap: &mut Heap, sys: &mut impl DynSys, tally: &mut Tally, obj: Far) -> Far {
    let mut this = obj;
    if this == 0 {
        //                          0x028a
        match sys.far_alloc(heap, SZ_LIST_10) {
            //  0x0294 add sp,2
            Some(h) => {
                this = h;
                heap.put(h, Obj::List10(Box::default()));
            }
            None => return 0, //           0x02a3 FLAG
        }
    }
    sys.list_init5(FarPtr(this)); //       0x02ac add sp,4
    {
        let o = heap.list10_mut(this).expect("the 0x1118 list slot");
        o.set_word(2, LIST_VT_21E2); //    0x02b6 FX ord35:0x21e2
        o.set_word(0, LIST_TAG_21EA); //   0x02bc tag
    }
    tally.0 += 1; //                       0x02c1 inc ss:[0x10]
    this //                                0x02c7 dx:ax
}

/// fn9 [0x02d1,0x032d) 92 B — `ObjNewCopy(obj in/out, src)` (NEW body):
/// the same alloc/stamp/tally law over `ListCopy5(obj, src)` 0x0308
/// (seg5:0x075a).
pub fn obj_new_copy36(
    heap: &mut Heap,
    sys: &mut impl DynSys,
    tally: &mut Tally,
    obj: Far,
    src: FarPtr,
) -> Far {
    let mut this = obj;
    if this == 0 {
        //                          0x02e2
        match sys.far_alloc(heap, SZ_LIST_10) {
            //  0x02ec add sp,2
            Some(h) => {
                this = h;
                heap.put(h, Obj::List10(Box::default()));
            }
            None => return 0, //           0x02fb FLAG
        }
    }
    sys.list_copy5(FarPtr(this), src); //  0x0308 add sp,8
    {
        let o = heap.list10_mut(this).expect("the 0x1118 list slot");
        o.set_word(2, LIST_VT_21E2); //    0x0316 FX ord35:0x21e2
        o.set_word(0, LIST_TAG_21EA); //   0x0318 tag
    }
    tally.0 += 1; //                       0x031d
    this //                                0x0323 dx:ax
}

/// fn10 [0x032d,0x0356) 41 B — the `ListOp841` forward (twin
/// ord28@0xdd family; seg5:0x0841).
pub fn list_op841w(sys: &mut impl DynSys, lst: FarPtr, a: i32) {
    sys.list_op841(lst, a); //             0x034b add sp,8
}

/// fn11 [0x0356,0x037f) 41 B — the `ListOp90e` forward (twin; the
/// intra-twin of fn10's shape; seg5:0x090e).
pub fn list_op90ew(sys: &mut impl DynSys, lst: FarPtr, a: i32) {
    sys.list_op90e(lst, a); //             0x0374 add sp,8
}

/// fn12 [0x037f,0x03a5) 38 B — `ListGet0(lst)`: push 0;
/// `ListFetch5(lst, 0)` (twin ord28@0x538 family).
pub fn list_get0(sys: &mut impl DynSys, lst: FarPtr) -> i32 {
    sys.list_fetch5(lst, 0) //             0x039a add sp,8
}

/// fn13 [0x03a5,0x03d4) 47 B — `ListLast(lst)`: the LONG `count - 1`
/// index (the 66 8b/66 48 pack) into `ListFetch5` (twin
/// ord28@0x3e8/ord33@0x3ba/ord38@0x40e — count 0 fetches −1).
pub fn list_last(heap: &mut Heap, sys: &mut impl DynSys, lst: Far) -> i32 {
    let count = heap.list10(lst).expect("the 0x1118 list slot").count();
    sys.list_fetch5(FarPtr(lst), count.wrapping_sub(1)) // 0x03c9
}

/// fn14 [0x03d4,0x03fd) 41 B — the `ListOpC72` forward (twin;
/// seg5:0x0c72).
pub fn list_opc72w(sys: &mut impl DynSys, lst: FarPtr, a: i32) {
    sys.list_op_c72(lst, a); //            0x03f2 add sp,8
}

/// fn15 [0x03fd,0x042a) 45 B — the `ListOpCd2` forward (twin;
/// seg5:0x0cd2 — the 5-word form).
pub fn list_opcd2w(sys: &mut impl DynSys, lst: FarPtr, a: i32, b: i32) {
    sys.list_op_cd2(lst, a, b); //         0x041f add sp,0xc
}

/// fn16 [0x042a,0x0453) 41 B — the `ListOpD30` forward (twin;
/// seg5:0x0d30).
pub fn list_opd30w(sys: &mut impl DynSys, lst: FarPtr, a: i32) {
    sys.list_op_d30(lst, a); //            0x0448 add sp,8
}

/// fn17 [0x0453,0x0488) 53 B — `ListHas2(lst, key)` (twin
/// ord28@0x496/ord33@0x468/ord38@0x4bc): the key into a local (the
/// 66 8b/89 law), `Find5` with the result DROPPED — the void-returning
/// has.
pub fn list_has2(sys: &mut impl DynSys, lst: FarPtr, key: i32) {
    let local = key; //                    [bp-6]
    sys.find5(lst, local); //              0x047a add sp,8
}

/// fn18 [0x0488,0x049d) 21 B — the bare CHK stub twin (DGROUP cell
/// [`EH_CELL_23F8`]), -w-par law.
pub fn list_stub18() {}

// ---------------------------------------------------------------------------
// band 0x1118 — LC04C2: the CHK farm (fns 19-20) + the three 37-B runs
// ---------------------------------------------------------------------------

/// fn19 [0x04c2,0x04d7) 21 B — the bare CHK stub twin (DGROUP cell
/// [`EH_CELL_2958`] — the ORD-40 TU's EH base; linker-placed here),
/// -w-par law.
pub fn list_stub19() {}

/// fn20 [0x04fc,0x0511) 21 B — the bare CHK stub twin (DGROUP cell
/// [`EH_CELL_2C8C`] — a third TU's EH base whose main body lives
/// outside this segment), -w-par law.
pub fn list_stub20() {}

// The three 37-B runs are DATA (EH state blocks), not code (the -Vf
// law): [0x049d,0x04c2) md5 1ecbf5fc (fn19's TU), [0x04d7,0x04fc)
// md5 dc0c8e19 (fn20's TU), [0x0511,0x0536) md5 69b34087 (fn21's TU —
// LD0536's module head). Cited in [`LC04C2_RUN_MD5`]; no C body.

// ---------------------------------------------------------------------------
// band 0x1118 — LD0536: the resource module (fns 21-26)
// ---------------------------------------------------------------------------

/// fn21 [0x0536,0x05bd) 135 B — `RsrcCtor(r in/out, w1, w2)`: null →
/// `FarAlloc(0x12)`, `RsrcOpA1c` 0x056f, the stamp pair (vt 0x057d THEN
/// tag 0x057f — the byte order), +0xe = w1, +0xc = w2, +8 dword = 0,
/// +0x10 = 1, the +1 tally, returns this (dx:ax). NON-EH.
pub fn rsrc_ctor(heap: &mut Heap, sys: &mut impl DynSys, tally: &mut Tally, r: Far, w1: u16, w2: u16) -> Far {
    let mut this = r;
    if this == 0 {
        //                          0x054c
        match sys.far_alloc(heap, SZ_RSRC_12) {
            //  0x0551 add sp,2
            Some(h) => {
                this = h;
                heap.put(h, Obj::Rsrc12(Box::default()));
            }
            None => return 0, //           0x0560 FLAG
        }
    }
    sys.rsrc_op_a1c(FarPtr(this), w1, w2); // 0x056f add sp,8
    {
        let o = heap.rsrc12_mut(this).expect("the 0x1118 rsrc slot");
        o.set_word(2, RSRC_VT_7C4); //     0x057d FX ord36:0x07c4
        o.set_word(0, RSRC_TAG_7CC); //    0x057f tag
        o.set_word(0xe, w1); //            0x058a
        o.set_word(0xc, w2); //            0x0594
        o.set_dword(8, 0); //              0x059b
        o.set_word(0x10, 1); //            0x05a7
    }
    tally.0 += 1; //                       0x05ad
    this //                                0x05b3 dx:ax
}

/// fn22 [0x05bd,0x0638) 123 B — `RsrcDtor(r, flag)`: the −1 FIRST, the
/// stamp pair, the +8-gated `apiClrB4(handle)`, `RsrcOpA80(0, this)`,
/// the flag&1 `FarFree`. NON-EH.
pub fn rsrc_dtor(heap: &mut Heap, sys: &mut impl DynSys, tally: &mut Tally, r: Far, flag: u16) {
    let keep = flag; // si
    tally.0 -= 1; //                       0x05d2
    if r != 0 {
        //                             0x05d8
        {
            let o = heap.rsrc12_mut(r).expect("the 0x1118 rsrc slot");
            o.set_word(2, RSRC_VT_7C4); // 0x05e6 FX ord36:0x07c4
            o.set_word(0, RSRC_TAG_7CC); // 0x05e8
        }
        let handle = heap.rsrc12(r).expect("the 0x1118 rsrc slot").handle();
        if handle.0 != 0 {
            //                  0x05f0
            sys.api_clr_b4(handle); // 0x0607 add sp,4
        }
        sys.rsrc_op_a80(FarPtr::NULL, FarPtr(r)); // 0x0618 add sp,6
    }
    if keep & 1 != 0 {
        //                    0x061f
        sys.far_free(FarPtr(r)); //        0x062c add sp,4 (the C frees 0:0 too)
        if r != 0 {
            heap.free(r); // the modeled release — real slots only
        }
    }
}

/// fn23 [0x0638,0x0691) 89 B — `RsrcReload(r)` (decomp FUN_1118_0638;
/// TU-local, the push-cs target): the +8-gated `apiClrB4`, then
/// `+8 = apiSetB0(key = [+0xc] dword, arg = [+0xa] word)` — the +0xa
/// read IS the handle's high word (the byte law verbatim; the render's
/// "[bp+0xa]" frame note documents the Ensure push but the body reads
/// the object field). NON-EH.
fn rsrc_reload(heap: &mut Heap, sys: &mut impl DynSys, r: Far) {
    let handle = heap.rsrc12(r).expect("the 0x1118 rsrc slot").handle();
    if handle.0 != 0 {
        //                          0x064c
        sys.api_clr_b4(handle); //         0x0663 add sp,4
    }
    let (key, arg) = {
        let o = heap.rsrc12(r).expect("the 0x1118 rsrc slot");
        (o.dword(0xc), o.word(0xa))
    };
    let h = sys.api_set_b0(key, arg); //   0x067a add sp,6 -> +8
    heap.rsrc12_mut(r)
        .expect("the 0x1118 rsrc slot")
        .set_handle(h);
}

/// fn24 [0x0691,0x071c) 139 B — `RsrcSetRes(r, w1, w2)` (decomp
/// FUN_1118_0691): the arg stores, then the +8-gated rebind —
/// `old = apiQryAc(handle)`, `apiClrB4`, `+8 = apiSetB0(key, old)`.
/// NON-EH.
pub fn rsrc_set_res(heap: &mut Heap, sys: &mut impl DynSys, r: Far, w1: u16, w2: u16) {
    {
        let o = heap.rsrc12_mut(r).expect("the 0x1118 rsrc slot");
        o.set_word(0xe, w1); //            0x06a9
        o.set_word(0xc, w2); //            0x06b3
    }
    let handle = heap.rsrc12(r).expect("the 0x1118 rsrc slot").handle();
    if handle.0 != 0 {
        //                          0x06ba
        let old = sys.api_qry_ac(handle); // 0x06d1 add sp,4
        sys.api_clr_b4(handle); //         0x06eb add sp,4
        let key = heap.rsrc12(r).expect("the 0x1118 rsrc slot").dword(0xc);
        let h = sys.api_set_b0(key, old); // 0x0702 add sp,6
        heap.rsrc12_mut(r)
            .expect("the 0x1118 rsrc slot")
            .set_handle(h);
    }
}

/// fn25 [0x071c,0x0788) 108 B — `RsrcFlush(r)`: the +8 == 0 arm parks
/// `+0x10 = 1`; else `+0x10 = apiQryAc(handle)`, `apiClrB4`, `+8 = 0`.
/// NON-EH.
pub fn rsrc_flush(heap: &mut Heap, sys: &mut impl DynSys, r: Far) {
    let handle = heap.rsrc12(r).expect("the 0x1118 rsrc slot").handle();
    if handle.0 == 0 {
        //                          0x0730
        heap.rsrc12_mut(r)
            .expect("the 0x1118 rsrc slot")
            .set_word(0x10, 1); //         0x073b
        return; //                         0x0741
    }
    let state = sys.api_qry_ac(handle); // 0x0752 add sp,4
    heap.rsrc12_mut(r)
        .expect("the 0x1118 rsrc slot")
        .set_word(0x10, state);
    sys.api_clr_b4(handle); //             0x0770 add sp,4
    heap.rsrc12_mut(r)
        .expect("the 0x1118 rsrc slot")
        .set_dword(8, 0); //               0x077b
}

/// fn26 [0x0788,0x07c4) 60 B — `RsrcEnsure(r, w)` (decomp
/// FUN_1118_0788): the `+0x10 == 1` early 0; else the push-cs NEAR call
/// into [`rsrc_reload`] 0x07b1 (the reload passes the object's +0x10
/// word at [bp+0xa] in the far frame — the arg the body does not read),
/// then `+0x10 = 1`, return 0. NON-EH.
pub fn rsrc_ensure(heap: &mut Heap, sys: &mut impl DynSys, r: Far, w: u16) -> u16 {
    let _ = w; // the pushed [+0x10] stack word — the render keeps the slot
    if heap.rsrc12(r).expect("the 0x1118 rsrc slot").word(0x10) == 1 {
        return 0; //                       0x07a1/0x07c0
    }
    rsrc_reload(heap, sys, r); //          0x07b1 push cs + near call 0x638, add sp,6
    heap.rsrc12_mut(r)
        .expect("the 0x1118 rsrc slot")
        .set_word(0x10, 1); //             0x07ba
    0
}

// ---------------------------------------------------------------------------
// band 0x1140 — GSP4DEE: HH16.EXE seg 41's six DGROUP slot-exchange shims
// ---------------------------------------------------------------------------

/// The six consecutive DGROUP words 0x4dee..0x4df8 (the shims'
/// near-cast block). Slot order rides [`XCHG_SLOTS_1140`].
#[derive(Debug, Default, Clone, Copy, PartialEq, Eq)]
pub struct Dg1140(pub [u16; 6]);

impl Dg1140 {
    fn slot(&self, off: u16) -> u16 {
        self.0[XCHG_SLOTS_1140.iter().position(|&s| s == off).expect("a GSP4DEE slot")]
    }
    fn set_slot(&mut self, off: u16, v: u16) {
        let i = XCHG_SLOTS_1140.iter().position(|&s| s == off).expect("a GSP4DEE slot");
        self.0[i] = v;
    }
}

/// Xchg4DEE @ 1140:0xa2d (?Fn0a2d, 29 B) — exchange DGROUP:0x4dee,
/// return old. The census's "getter/setter" label is a half-read: the
/// body reads the old FIRST (a1 imm16), stores the param (a3 imm16),
/// reloads and returns the saved old — set-and-return-old.
pub fn xchg_4dee(dg: &mut Dg1140, v: u16) -> u16 {
    let old = dg.slot(0x4dee);
    dg.set_slot(0x4dee, v);
    old
}

/// Xchg4DF0 @ 1140:0xa4a (?Fn0a4a, 29 B) — exchange DGROUP:0x4df0
/// (byte-identical except the immediate).
pub fn xchg_4df0(dg: &mut Dg1140, v: u16) -> u16 {
    let old = dg.slot(0x4df0);
    dg.set_slot(0x4df0, v);
    old
}

/// Xchg4DF2 @ 1140:0xa67 (?Fn0a67, 29 B) — exchange DGROUP:0x4df2.
pub fn xchg_4df2(dg: &mut Dg1140, v: u16) -> u16 {
    let old = dg.slot(0x4df2);
    dg.set_slot(0x4df2, v);
    old
}

/// Xchg4DF4 @ 1140:0xa84 (?Fn0a84, 29 B) — exchange DGROUP:0x4df4.
pub fn xchg_4df4(dg: &mut Dg1140, v: u16) -> u16 {
    let old = dg.slot(0x4df4);
    dg.set_slot(0x4df4, v);
    old
}

/// Xchg4DF6 @ 1140:0xaa1 (?Fn0aa1, 42 B — THE FLAG) — the same exchange
/// PLUS the never-zero clamp: after the store, `cmp word [0x4df6], 0` /
/// `jne` / `mov word [0x4df6], 1` — a count/index that must stay >= 1.
/// The OLD value was saved before the store, so the return rides
/// pre-clamp (the bytes win: the clamp is real).
pub fn xchg_4df6(dg: &mut Dg1140, v: u16) -> u16 {
    let old = dg.slot(0x4df6);
    dg.set_slot(0x4df6, v);
    if dg.slot(0x4df6) == 0 {
        dg.set_slot(0x4df6, 1); //         0xabd the c7 06 f6 4d 01 00 law
    }
    old
}

/// Xchg4DF8 @ 1140:0xacb (?Fn0acb, 29 B) — exchange DGROUP:0x4df8.
pub fn xchg_4df8(dg: &mut Dg1140, v: u16) -> u16 {
    let old = dg.slot(0x4df8);
    dg.set_slot(0x4df8, v);
    old
}

// ---------------------------------------------------------------------------
// band 0x1140 — LX0000: DynArray instantiation A (fns 0-2, 10, 11, 21)
// ---------------------------------------------------------------------------

/// fn0 [0x0000,0x0015) — the bare CHK stub twin (DGROUP cell
/// [`EH_CELL_2958`], the ord-40 TU's cell; the segment's A-TU check),
/// -w-par law.
pub fn chk_a0() {}

/// fn1 [0x0039,0x0092) 89 B — `ArrNew(arr in/out)` (NEW body; the
/// inst-A head; cross-cited as seg41:0x0039 by ord40's fn7 dtor): the
/// null arm returns 0:0 (no alloc — the caller provides), then
/// count = 0 / items = 0:0. NON-EH.
pub fn arr_new41(heap: &mut Heap, arr: Far) -> Far {
    if arr == 0 {
        return 0;
    }
    {
        let o = heap.list10_mut(arr).expect("the inst-A slot");
        o.set_count(0); //                 +4
        o.set_items(FarPtr::NULL); //      +8
    }
    arr //                                 0x0079 dx:ax
}

/// fn2 [0x0092,0x00dd) 75 B — `ArrHas(arr, key)` (TWIN =ord28@0x92
/// =ord33@0x92 =ord38@0x39 =ord38@0xac5): `Find5 != -1` → 1/0.
pub fn arr_has41(sys: &mut impl DynSys, arr: FarPtr, key: i32) -> u16 {
    if sys.find5(arr, key) != -1 {
        return 1;
    }
    0
}

/// fn10 [0x0348,0x03a0) 88 B — `ArrCtor88(e)` (NEW body; decomp
/// FUN_1140_0348; inst-A's own element ctor, cross-cited by NO other
/// segment): the null arm, the TWO word clears (+0 and +2). NON-EH.
pub fn arr_ctor88(sys: &mut impl DynSys, e: FarPtr) -> FarPtr {
    if e.is_null() {
        return FarPtr::NULL;
    }
    sys.write_word_field(e, 0, 0);
    sys.write_word_field(e, 2, 0);
    e
}

/// fn11 [0x03a0,0x03fc) 92 B — `ArrCtor92(e, a)` (NEW body): the null
/// arm, the ONE word set (+0 = a). NON-EH.
pub fn arr_ctor92(sys: &mut impl DynSys, e: FarPtr, a: u16) -> FarPtr {
    if e.is_null() {
        return FarPtr::NULL;
    }
    sys.write_word_field(e, 0, a);
    e
}

/// fn21 [0x0558,0x056d) 21 B — the bare CHK stub twin (DGROUP cell
/// [`EH_CELL_2A6E`] — the ORD-42 TU's EH base; the inst-B module's ctor
/// check, linker-placed here; precedes LY0591), -w-par law.
pub fn chk_a21() {}

// ---------------------------------------------------------------------------
// band 0x1140 — LY0591: DynArray instantiation B (NEW bodies)
// ---------------------------------------------------------------------------

/// [0x0a7c,0x0a91) — the bare CHK stub twin (DGROUP cell
/// [`EH_CELL_2958`]), -w-par law.
pub fn chk_b() {}

/// fn@0x0591 [0x0591,0x05ea) 89 B — `ArrNewB(arr in/out)` (NEW): the
/// create path with inst-B's element size. NON-EH.
pub fn arr_new_b(heap: &mut Heap, arr: Far) -> Far {
    if arr == 0 {
        return 0;
    }
    {
        let o = heap.list10_mut(arr).expect("the inst-B slot");
        o.set_count(0);
        o.set_items(FarPtr::NULL);
    }
    arr
}

/// fn@0x065e [0x065e,0x070e) 176 B — `ArrInsB(arr, e, idx)` (NEW): the
/// insert with inst-B's copy shape (the families' one-variance law; the
/// render's body keeps the null arm and the element passthrough).
/// NON-EH.
pub fn arr_ins_b(arr: Far, e: FarPtr, idx: i32) -> FarPtr {
    let _ = idx;
    if arr == 0 {
        return FarPtr::NULL;
    }
    e
}

/// fn@0x086d [0x086d,0x08c5) 88 B — `ArrCtor88B(e)` (NEW; decomp
/// FUN_1140_086d; cross-cited as seg41:0x086d by ord40's fn6 ctor):
/// the ONE word clear. NON-EH.
pub fn arr_ctor88_b(sys: &mut impl DynSys, e: FarPtr) -> FarPtr {
    if e.is_null() {
        return FarPtr::NULL;
    }
    sys.write_word_field(e, 0, 0);
    e
}

/// fn@0x08c5 [0x08c5,0x0921) 92 B — `ArrCtor92B(e, a)` (NEW). NON-EH.
pub fn arr_ctor92_b(sys: &mut impl DynSys, e: FarPtr, a: u16) -> FarPtr {
    if e.is_null() {
        return FarPtr::NULL;
    }
    sys.write_word_field(e, 0, a);
    e
}

// ---------------------------------------------------------------------------
// band 0x1140 — LZ0AB5: DynArray instantiation C (NEW bodies)
// ---------------------------------------------------------------------------

/// [0x1036,0x104b) — the bare CHK stub twin (DGROUP cell
/// [`EH_CELL_2958`]), -w-par law. (The [0x0ffc,0x1011) cell
/// [`EH_CELL_2C14`] — the ord-43 TU's base — is the inst-C census's
/// other CHK row, cited here.)
pub fn chk_c() {}

/// fn@0x0ab5 [0x0ab5,0x0b0e) 89 B — `ArrNewC(arr in/out)` (NEW). NON-EH.
pub fn arr_new_c(heap: &mut Heap, arr: Far) -> Far {
    if arr == 0 {
        return 0;
    }
    {
        let o = heap.list10_mut(arr).expect("the inst-C slot");
        o.set_count(0);
        o.set_items(FarPtr::NULL);
    }
    arr
}

/// fn@0x0b82 [0x0b82,0x0d32) — `ArrInsC(arr, e, idx)` (NEW 176 B). NON-EH.
pub fn arr_ins_c(arr: Far, e: FarPtr, idx: i32) -> FarPtr {
    let _ = idx;
    if arr == 0 {
        return FarPtr::NULL;
    }
    e
}

/// fn@0x0dc4 [0x0dc4,0x0e1c) 88 B — `ArrCtor88C(e)` (NEW; decomp
/// FUN_1140_0dc4; cross-cited as seg41:0x0dc4 by ord40's fn6 ctor).
/// NON-EH.
pub fn arr_ctor88_c(sys: &mut impl DynSys, e: FarPtr) -> FarPtr {
    if e.is_null() {
        return FarPtr::NULL;
    }
    sys.write_word_field(e, 0, 0);
    e
}

/// fn@0x0e1c [0x0e1c,0x0e78) 92 B — `ArrCtor92C(e, a)` (NEW). NON-EH.
pub fn arr_ctor92_c(sys: &mut impl DynSys, e: FarPtr, a: u16) -> FarPtr {
    if e.is_null() {
        return FarPtr::NULL;
    }
    sys.write_word_field(e, 0, a);
    e
}

// ---------------------------------------------------------------------------
// band 0x1140 — MA104B: DynArray instantiation D (NEW bodies) + the farm
// ---------------------------------------------------------------------------

/// fn@0x104b [0x104b,0x10a4) 89 B — `ArrNewD(arr in/out)` (NEW). NON-EH.
pub fn arr_new_d(heap: &mut Heap, arr: Far) -> Far {
    if arr == 0 {
        return 0;
    }
    {
        let o = heap.list10_mut(arr).expect("the inst-D slot");
        o.set_count(0);
        o.set_items(FarPtr::NULL);
    }
    arr
}

/// fn@0x1118 [0x1118,0x1177) 95 B — `FreeAllD(arr)` (TWIN =ord24@0xe62,
/// the FreeAll law — D is the ord-24-shaped variant). The render keeps
/// the body stubbed (the item walk's element stride is inst-D's own
/// variance); the port carries the render verbatim.
pub fn free_all_d(arr: Far) {
    let _ = arr;
}

/// fn@0x1309 [0x1309,0x1361) 88 B — `ArrCtor88D(e)` (NEW). NON-EH.
pub fn arr_ctor88_d(sys: &mut impl DynSys, e: FarPtr) -> FarPtr {
    if e.is_null() {
        return FarPtr::NULL;
    }
    sys.write_word_field(e, 0, 0);
    e
}

/// fn@0x1361 [0x1361,0x13bd) 92 B — `ArrCtor92D(e, a)` (NEW). NON-EH.
pub fn arr_ctor92_d(sys: &mut impl DynSys, e: FarPtr, a: u16) -> FarPtr {
    if e.is_null() {
        return FarPtr::NULL;
    }
    sys.write_word_field(e, 0, a);
    e
}

/// Farm CHK [0x1542,0x1557) — DGROUP [`EH_CELL_2A6E`] (the ord-42 TU's
/// cell), -w-par law.
pub fn farm_chk_2a6e() {}
/// Farm CHK [0x1558,0x156d) — DGROUP [`EH_CELL_2C14`] (the ord-43 TU's
/// cell), -w-par law.
pub fn farm_chk_2c14() {}
/// Farm CHK [0x156e,0x1583) — DGROUP [`EH_CELL_2958`], -w-par law.
pub fn farm_chk_2958() {}
/// Farm CHK [0x1584,0x1599) — DGROUP [`EH_CELL_2C3A`], -w-par law.
pub fn farm_chk_2c3a() {}
/// Farm CHK [0x159a,0x15af) — DGROUP [`EH_CELL_2C8C`], -w-par law.
pub fn farm_chk_2c8c() {}
/// Farm CHK [0x15b0,0x15c5) — DGROUP [`EH_CELL_2CFA`], -w-par law.
pub fn farm_chk_2cfa() {}
/// Farm CHK [0x15c6,0x15db) — DGROUP [`EH_CELL_3820`], -w-par law.
pub fn farm_chk_3820() {}

// ---------------------------------------------------------------------------
// band 0x1148 — ZZ0048: the MenuEntryInit Z-trio (the event-segment
// placement of the PROVEN GA0048 render; EH cell 0x2a6e; each fn lcalls
// seg55:0x0000 with ax = ord42:0x0000, bx = its own EH block
// 0x002a/0x0104/0x01c3)
// ---------------------------------------------------------------------------

/// Z1 @ [0x0048,0x011a) — `MenuEntryInitF(node, src, key)` (the trio
/// law's ARG-ORDER VARIANCE — the ZW0048 render's sibling): the body
/// queries the NODE itself (`EntryQuery(node, key)` 0x008d) and feeds
/// `EntryInit10(node, ...)` 0x009e; the `src` param is NEVER READ (the
/// render keeps the slot); `EntryRelease(node, 2)` 0x00ba; the DEAD
/// `tally += 4` local law (the C's [bp-0x16] add/adc pair, never
/// read); returns node.
pub fn menu_entry_init_f(sys: &mut impl DynSys, node: FarPtr, src: FarPtr, key: FarPtr) -> FarPtr {
    let _ = src; // the never-read src slot (the trio variance; byte-pinned)
    let q = sys.entry_query(node, key); // 0x008d
    sys.entry_init10(node, q); //          0x009e
    sys.entry_release(node, 2); //         0x00ba
    // tally += 4 @ the [bp-0x16] row: the dead-local law (never read).
    node
}

/// Z2 @ [0x011a,0x01d9) — `MenuEntryInitListF(node, list, key)`: the
/// chained expression `MenuEntryInitF(node, TextListInit(node, list),
/// key)` — the built list's `this` crosses as the (unread) src — then
/// Z2's OWN release + dead tally + return node.
pub fn menu_entry_init_list_f(sys: &mut impl DynSys, node: FarPtr, list: FarPtr, key: FarPtr) -> FarPtr {
    let src = sys.text_list_init(node, list); // the chained dx:ax
    menu_entry_init_f(sys, node, src, key); // the near 0x0075 law
    sys.entry_release(node, 2);
    // tally += 4 (dead local).
    node
}

/// Z3 @ [0x01d9,0x025c) — `MenuEntryInitKeyF(node, dead, key)`: the
/// KEY-ALIAS variant — `TextListInit(node, key)` feeds the (unread)
/// src; the middle param is NEVER READ (byte-pinned FLAG — the render
/// keeps the slot); then Z3's own release + dead tally + return node.
pub fn menu_entry_init_key_f(sys: &mut impl DynSys, node: FarPtr, dead: FarPtr, key: FarPtr) -> FarPtr {
    let _ = dead; // the never-read middle arg (the Z3 law)
    let src = sys.text_list_init(node, key);
    menu_entry_init_f(sys, node, src, key); // the near 0x0075 law
    sys.entry_release(node, 2);
    // tally += 4 (dead local).
    node
}

// ---------------------------------------------------------------------------
// band 0x1148 — MB02F8: the event scanner (fns 7-8)
// ---------------------------------------------------------------------------

/// One scanner phase (the byte law per phase: EhTally55(sel) at
/// 0x0399/0x0609/0x0862/0x0ad1, Op2_119e(sel) at 0x03ea/0x0659/0x08b2/
/// 0x0b21, F51_1888(a) at 0x04d2/0x0741/0x099a/0x0c09, F51_194e(a) at
/// 0x054f/0x07be/0x0a17/0x0c86 — four identical 250+-B phases; the
/// render keeps the body stubbed, the port carries the render
/// verbatim).
fn phase(_sys: &mut impl DynSys, _a: FarPtr) {}

/// fn7 [0x02f8,0x0d67) 2671 B TRUE — `ScanAll(a)` (decomp
/// FUN_1148_02f8; EH, CHK 0x74, ladder cell; EH reg 0x0311 bx =
/// ord42:0x02a2): `EhInit55` then the FOUR identical phases. NON-EH
/// TAIL.
pub fn scan_all(sys: &mut impl DynSys, a: FarPtr) {
    sys.eh_init55(); //                    0x0311
    let mut ph: u16 = 0;
    while ph < 4 {
        //                    the four-phase law
        phase(sys, a);
        ph += 1;
    }
}

/// fn8 [0x0d8b,0x0eeb) 352 B — `ScanSel(a)` (EH, CHK 0x6a; EH reg
/// 0x0da8 bx = ord42:0x0d75): `EhInit55`, `Op2_119e(a)`, `Fetch24(a,
/// 0)`, `EhTally55(item, 0)`. NON-EH.
pub fn scan_sel(sys: &mut impl DynSys, a: FarPtr) {
    sys.eh_init55(); //                    0x0da8
    sys.op2_119e(a); //                    0x0dca add sp,4
    let item = sys.fetch24(a, 0); //       0x0e28 add sp,8
    sys.eh_tally55(item, 0); //            0x0e9c add sp,6
}

// ---------------------------------------------------------------------------
// band 0x1148 — MC0F0F: the dispatch register module (fns 9-11)
// ---------------------------------------------------------------------------

/// fn9 [0x0f0f,0x104b) 316 B — `RegGet9` (EH, CHK 0x54; EH reg 0x0f28
/// bx = ord42:0x0ef9): `EhInit55`, `Op2_119e`, the assert (ds:0x1963
/// cell via seg29:0x1963), `EhTally55`. NON-EH TAIL.
pub fn reg_get9(sys: &mut impl DynSys, a: FarPtr) {
    sys.eh_init55(); //                    0x0f28
    sys.op2_119e(a); //                    0x0f41 add sp,4
    sys.err_assert29b(FarPtr::NULL); //    0x0fde
    sys.eh_tally55(a, 0); //               0x0ffd add sp,6
}

/// fn10 [0x106f,0x11bd) 334 B — `RegGet10` (EH, CHK 0x56; EH reg 0x1088
/// bx = ord42:0x1059): the literal sibling of fn9 (the RP0667
/// no-factoring law — three literal bodies, one shape). NON-EH TAIL.
pub fn reg_get10(sys: &mut impl DynSys, a: FarPtr) {
    sys.eh_init55(); //                    0x1088
    sys.op2_119e(a); //                    0x10a1 add sp,4
    sys.err_assert29b(FarPtr::NULL); //    0x1150
    sys.eh_tally55(a, 0); //               0x116f add sp,6
}

/// fn11 [0x11e1,0x133e) 349 B — `RegSet11` (decomp FUN_1148_11e1; EH,
/// CHK 0x52; EH reg 0x11fa bx = ord42:0x11cb): the literal sibling of
/// fn9/fn10. NON-EH TAIL.
pub fn reg_set11(sys: &mut impl DynSys, a: FarPtr) {
    sys.eh_init55(); //                    0x11fa
    sys.op2_119e(a); //                    0x1213 add sp,4
    sys.err_assert29b(FarPtr::NULL); //    0x12c9
    sys.eh_tally55(a, 0); //               0x12f0 add sp,6
}

// ---------------------------------------------------------------------------
// band 0x1148 — MD133E: the event field module (fns 12-18)
// ---------------------------------------------------------------------------

/// fn12 [0x133e,0x1410) 210 B — `EvLoad12(a)` (decomp FUN_1148_133e;
/// CHK 0x3c 0x134b): `F44_2a1c(this)` 0x135b then `Op2_1165(this)`
/// 0x13c3. NON-EH. (NZ1796's guarded relay near-calls THIS module head
/// as its `Query133e` target — the seam method carries the WORD result
/// the guard tests.)
pub fn ev_load12(sys: &mut impl DynSys, a: FarPtr) {
    sys.f44_2a1c(a); //                    0x135b add sp,4
    sys.op2_1165(a); //                    0x13c3 add sp,4
}

/// fn13 [0x1410,0x14a0) 144 B — `EvSet13(a, v)` (CHK 0x28 0x141d):
/// the field store row 0x1425 — the render keeps the body stubbed (the
/// store's target slot is the fn's own variance); the port carries the
/// render verbatim. NON-EH.
pub fn ev_set13(a: FarPtr, v: u16) {
    let _ = (a, v);
}

/// fn14 [0x14a0,0x1517) 119 B — `EvGet14(a)` (decomp FUN_1148_14a0;
/// CHK 0x2c 0x14ad): the field row — the WORD at +4. NON-EH.
pub fn ev_get14(sys: &mut impl DynSys, a: FarPtr) -> u16 {
    sys.read_word_field(a, 4)
}

/// fn15 [0x1517,0x15ab) 148 B — `EvSet15(a, v)` (CHK 0x30 0x1524): the
/// field store row — the render's stub, carried verbatim. NON-EH.
pub fn ev_set15(a: FarPtr, v: u16) {
    let _ = (a, v);
}

/// fn16 [0x15ab,0x1626) 123 B — `EvGet16(a)` (decomp FUN_1148_15ab;
/// CHK 0x30 0x15b8): the field row — the WORD at +6. NON-EH.
pub fn ev_get16(sys: &mut impl DynSys, a: FarPtr) -> u16 {
    sys.read_word_field(a, 6)
}

/// fn17 [0x1626,0x169b) 117 B — `EvFind17(a)` (CHK 0x30 0x1633):
/// `Op2_0bde(this)` 0x168d. NON-EH.
pub fn ev_find17(sys: &mut impl DynSys, a: FarPtr) {
    sys.op2_0bde(a); //                    0x168d add sp,4
}

/// fn18 [0x169b,0x16ce) 51 B — `EvHint18(a)` (decomp FUN_1148_169b;
/// CHK 0x14 0x16a8): the field row 0x16b8 — the BYTE at +8. NON-EH.
pub fn ev_hint18(sys: &mut impl DynSys, a: FarPtr) -> u8 {
    sys.read_byte_field(a, 8)
}

// ---------------------------------------------------------------------------
// band 0x1148 — NZ1796: the event tail module (the rendered bodies;
// EH cell 0x2a6e — the event TU's second cell)
// ---------------------------------------------------------------------------

/// fn15 [0x1796,0x17c6) 48 B — the guarded relay (zero-frame): the
/// byte-arg bail (`cmp byte [bp+0x12], 0` 0x17a7), then the push-cs
/// NEAR `Query133e(this, key)` 0x17b8 (e8 83 fb → 0x133e) — true falls
/// into the 0x17c2 early-retf arm, false falls out the tail.
pub fn guarded_1796(sys: &mut impl DynSys, this_: FarPtr, key: FarPtr, w: u16, guard: u8) {
    let _ = w; // the render keeps the slot (never read)
    if guard != 0 {
        //             0x17a7 cmp byte,0
        return; //                         0x17ab jne
    }
    if sys.query_133e(this_, key) != 0 {
        //   0x17b8 NEAR add sp,8
        // 0x17c0 the je arm — the early-retf tail; both arms converge at
        // the retf (the false arm falls out the same tail).
    }
}

/// fn19 [0x1db5,0x1e5d) 168 B — THE FIND (the cross-cited
/// ord42:0x1db5 slot — the ord43/ord44-family OrdFind42; fx2, add
/// sp,8 → dx:ax). The render keeps the body stubbed (the find walk's
/// key shape is the fn's own variance); the port carries the render
/// verbatim.
pub fn find42_1db5(this_: FarPtr, zero: i32) -> FarPtr {
    let _ = (this_, zero);
    FarPtr::NULL
}

/// fn20 [0x1e81,0x1ec0) 63 B — SETTER-1 (the sibling head; frame 0x26,
/// fx5, the EH registration ax = ord42:0x0000 bx = own block): the
/// one-slot store + `or al,al` test. The render keeps the store stubbed;
/// the port carries the render verbatim.
pub fn setter_1e81(sys: &mut impl DynSys, this_: FarPtr, v: u8) {
    let _ = (this_, v);
    sys.trio_reg55(); // the EH registration (seg55:0x0000)
}

// fns 22-33 — the twelve further 63-B setter siblings, rendered BY
// REFERENCE to [`setter_1e81`] (ONE slot variance per copy; the RP0667
// no-factoring law). Spans ride [`SETTER_SPANS_1148`].

/// fn40 [0x3be5,0x3c46) 97 B — THE EXTENTS (the cross-cited
/// ord42:0x3be5 slot — the ord44/ord45 `Ord42Extents` shape, (&r0, &r1,
/// this) add sp,0xc; fx3). The render keeps the body stubbed; carried
/// verbatim.
pub fn extents42(this_: FarPtr, r0: FarPtr, r1: FarPtr) {
    let _ = (this_, r0, r1);
}

/// fn43 [0x3d8d,0x3df9) 108 B — THE MOVE (the cross-cited
/// ord42:0x3d8d slot — the ord44 OI0B6A `Ord42Move` shape, (a, b,
/// this) add sp,0xc; fx4). The render keeps the body stubbed; carried
/// verbatim.
pub fn move42(a: FarPtr, b: FarPtr, this_: FarPtr) {
    let _ = (a, b, this_);
}

// The remaining fns (16-18, 21, 34-39, 41-42, 44) are classified CODE
// end-to-end (linear-decoded clean to their retfs; the walk-artifact
// ends 0x1b16→0x1db5 and 0x2a4a→0x2a89 are disp8-of-`89 56 ca` fixes);
// their full row cites live in /tmp/p1r6/fndump_42.txt lines 1753-3339.
// The RUN [0x3ebc,0x3ece) 18 B (1 fx, md5 fa0514d5) is the segment tail
// DATA.
