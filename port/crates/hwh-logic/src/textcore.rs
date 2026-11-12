// law: THE TEXT-CORE FAMILY — src2 band MAIN16.DLL gid 0x1100 ord 33
// (NE base 0x11000000, P1 roll 5 byte evidence /tmp/p1r5/main16_ord33.bin):
// IA0039 (fns 1-5, the DynArray core ops), IB028E (fns 6-7, the ctor
// pair), IC0342 (fns 8-15, the op forwarders), ID049E (fns 16-17, the
// text-cache ctor/dtor), IE055D (fn18, the text-state reset 221 B),
// IF08EE (fns 22-24, the sound/wave trio), IG0AC5 (fns 25-28, the
// stub/null-getter/token pair), IH0B98 (fns 29-32, the +0x0e/+0x1e/+0x2e
// getter trio + the label search), IK0EBC (fns 36-38, the position
// record trio), IL12A8 (fn42, the range-set clip 195 B), IM136B (fns
// 43-44, the clip dtor + in-range query), IN1424 (fns 45-46, the text
// query + scroll seek), IO1515 (fns 47-49), IP15BF (fns 50-52), IQ16AF
// (fns 53-55), IR1736 (fns 56-61, the six field comparators), IS19F4
// (fns 62-63), IT1A6D (fns 64-66), IU1B5D (fns 67-70). All bodies
// ported verbatim from the src2 C; same field offsets, same integer
// arithmetic ((WORD) truncations, LONG signed/unsigned compare laws,
// u16 wraps are behavior — [VERIFY] where the render and the header
// disagree on the compare form).
//
// The ord33 band is textlist.rs's known EXTERNAL: textlist.rs:92-94
// pins the ord33 line object's only two read fields (+0x10 − +0xc, the
// clip-range length, `TextOf`/KD14FA 0x1542). This module owns the rest
// of that object (the range-set clip IL12A8/IM136B/IU1B5D fns 42-44,
// 62-70 — the scroll state: +4 len, +8 list, +0xc top, +0x10 pos).
//
// The 0x10 DynArray header shape is REUSED, not duplicated:
// dynarray.rs:128-184's `ListObj` ({+0 tag/vt, +2, +4 count LONG, +8
// items far*, +0xc cap LONG} — the family's documented header law,
// dynarray.rs:10-15) is the ord33 DA object's type here. The ord33
// twins of the ord36 core (fn2=ord36 fn2, fn3=ord36 fn3, fn4=ord36 fn4
// shape, fn5=ord36 fn5) carry the SAME field arithmetic; the
// element-copy law varies per twin (fn5 copies DWORDS at (WORD)(i<<2)
// where ord36's fn5 copies WORD pairs at (WORD)(i*2) — each twin's own
// render, both pinned).
//
// The Z-trio MenuEntryInit placements fns 19-21 (ZR06DA), 33-35
// (ZS0CA8), 39-41 (ZT1094) are BYTE-IDENTICAL copies (per-fn blocks md5
// 341d1577, EH DGROUP cell 0x22bc) of the PROVEN GA0048/ZZ0048 render —
// rendered BY REFERENCE to dynarray.rs's `menu_entry_init_f`/
// `menu_entry_init_list_f`/`menu_entry_init_key_f` (the RP0667
// no-factoring law), cited here, not re-expanded. fn25 [0x0ac5,0x0ada)
// is the bare CHK stub twin — `chk_stub25`.
//
// Foreign far calls (seg1 heap/string lib, seg5 DA ops, seg7 wave ops,
// seg24 token/list, seg29 init/drop/assert, seg34 entry, seg48 fetch,
// seg51 clip, the [0x4f0c] APIVTBL +0x560 slot) are modeled by the
// [`TextCoreSys`] trait — every method cites its seg:fn; the ported
// functions pin call ORDER and argument shapes. The DGROUP instance
// tally rides `textlist::Tally` (ss:[0x10] gInstCount, one cell across
// MAIN16).
#![allow(dead_code)]

use crate::actor::FarPtr;
use crate::dynarray::ListObj;
use crate::textlist::{len1, Tally};

// ---------------------------------------------------------------------------
// Band identity + DGROUP cells + vt stamps
// ---------------------------------------------------------------------------

/// gid 0x1100 — MAIN16.DLL ord 33, NE base 0x11000000 (IA0039 header).
pub const GID_1100: u16 = 0x1100;

/// DA_VT — the ord33 DynArray vt pair `{0x1968, sel(seg32:0x1960)}`
/// (IA0039 header; packed as seg 0x21 self-fixup per the ZR06DA
/// convention — the literal offset word is the pinned half).
pub const DA_VT: u32 = 0x0021_1968;
/// TEXT_VT — seg33:0x0642 SELF pair (SEG fixup 0x21:0x63a + literal
/// 0x642, ID049E header).
pub const TEXT_VT: u32 = 0x0021_0642;
/// WAVE_VT — seg33:0x0c50 SELF pair (fixup 0x21:0xc48 + literal 0xc50,
/// IF08EE header).
pub const WAVE_VT: u32 = 0x0021_0c50;
/// POS_VT — seg33:0x1008 SELF pair (fixup 0x21:0x1000 + literal 0x1008,
/// IK0EBC header).
pub const POS_VT: u32 = 0x0021_1008;
/// CLIP_VT — seg33:0x1d40 SELF pair (fixup 0x21:0x1d38 + literal
/// 0x1d40, IL12A8 header).
pub const CLIP_VT: u32 = 0x0021_1d40;

/// Object sizes (the FarAlloc args — byte evidence per module header).
pub const SZ_DA_10: u16 = 0x10; // IB028E fn06/fn07 FarAlloc(0x10)
pub const SZ_TEXT_36: u16 = 0x36; // ID049E fn16 FarAlloc(0x36)
pub const SZ_WAVE_42: u16 = 0x42; // IF08EE fn22 FarAlloc(0x42)
pub const SZ_POS_A: u16 = 0xa; // IK0EBC fn36/fn38 FarAlloc(0xa)
pub const SZ_CLIP_14: u16 = 0x14; // IL12A8 fn42 / IU1B5D fn70 FarAlloc(0x14)

/// ds:0x4f44/0x4f46 — the token-world handle pair (IG0AC5 header:
/// `#define TokenWorld (*(void far * near *)0x4f44)`; HG1C24's
/// TokenWorld). The near cell address is the port's far value.
pub const TOKEN_WORLD: FarPtr = FarPtr(0x4f44);
/// ds:0x507c/0x507e — the wave-list handle pair (IG0AC5 header, NEW
/// DGROUP cell pair this segment).
pub const WAVE_LIST: FarPtr = FarPtr(0x507c);

/// The APIVTBL text-fetch slot +0x560 (IN1424 fn45; the [0x4f0c] table,
/// the +0x54c family's NEW row).
pub const TEXTQ_SLOT: u16 = 0x560;

/// ds:0x2331 (IN1424 fn46 scroll arms), ds:0x235d (IU1B5D fn67 SetPos).
pub const DG_22BC: u16 = 0x22bc;
pub const DG_22E1: u16 = 0x22e1;
pub const DG_2305: u16 = 0x2305;
pub const DG_2331: u16 = 0x2331;
pub const DG_235D: u16 = 0x235d;

// ---------------------------------------------------------------------------
// The ord33 objects (raw word blocks with the C's byte-offset accessors)
// ---------------------------------------------------------------------------

/// A raw object block: N u16 words, accessed at the C's BYTE offsets
/// exactly like dynarray.rs's `ListObj` word/dword law (little-endian
/// packed pairs; a BYTE at an odd offset rides the high lane of its
/// word). Offsets past the alloc wrap the block — environment, not
/// behavior (same law as `RsrcObj`).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Block<const N: usize>(pub [u16; N]);

impl<const N: usize> Default for Block<N> {
    fn default() -> Self {
        Block([0; N])
    }
}

impl<const N: usize> Block<N> {
    pub fn word(&self, off: u16) -> u16 {
        self.0[((off >> 1) as usize) % N]
    }
    pub fn set_word(&mut self, off: u16, v: u16) {
        self.0[((off >> 1) as usize) % N] = v;
    }
    pub fn byte(&self, off: u16) -> u8 {
        let w = self.word(off & !1);
        (w >> ((off & 1) * 8)) as u8
    }
    pub fn set_byte(&mut self, off: u16, v: u8) {
        let wi = ((off & !1) >> 1) as usize % N;
        let shift = (off & 1) * 8;
        self.0[wi] = (self.0[wi] & !(0xff << shift)) | ((v as u16) << shift);
    }
    /// The C's LONG read (two packed words, little-endian).
    pub fn dword(&self, off: u16) -> u32 {
        (self.word(off) as u32) | ((self.word(off.wrapping_add(2)) as u32) << 16)
    }
    pub fn set_dword(&mut self, off: u16, v: u32) {
        self.set_word(off, v as u16);
        self.set_word(off.wrapping_add(2), (v >> 16) as u16);
    }
}

/// The 0x36 text-cache object (ID049E fn16; fields per IE055D fn18's
/// 20-store ladder: three 0x12-stride groups at +0x04..+0x35).
pub type TextObj = Block<27>;
/// The 0x42 wave object (IF08EE fn22): +8 the `a` word, +0xe/+0x1e/+0x2e
/// the three adopted entry pairs, +0x3e/+0x40 the count words.
pub type WaveObj = Block<33>;
/// The 0xa position record (IK0EBC fn36/fn38): +4 the x word (ctor
/// seeds 0xffff), +6 the fetched dword.
pub type PosObj = Block<5>;
/// The 0x14 clip/range record (IL12A8 fn42): +4 len (hi−lo), +8 the r
/// far value, +0xc lo, +0x10 hi — the ord33 line object textlist.rs:92
/// reads as `LineRange` (+0x10 − +0xc).
pub type ClipObj = Block<10>;

// ---------------------------------------------------------------------------
// The seam — the band's extern table (every method cites its seg:fn)
// ---------------------------------------------------------------------------

/// The 0x1100 ord33 band's extern table. Every method cites its seg:fn;
/// the ported functions pin call ORDER and argument shapes (the
/// wave-1 seam convention).
#[allow(clippy::too_many_arguments)]
pub trait TextCoreSys {
    // -- seg1: the far heap + the string lib --------------------------------
    /// `FarAlloc(cb)` (seg1:0x402a add sp,2) — `false` models the 0:0
    /// return; every C null arm rides.
    fn far_alloc(&mut self, cb: u16) -> bool;
    /// `FarFree(p)` (seg1:0x3f8a add sp,4).
    fn far_free(&mut self, p: FarPtr);
    /// `HAlloc1(cb)` (seg1:0x4080 add sp,2 — the WORD-block alloc,
    /// DAAssign fn5 / TextDupN fn69) — 0:0 models exhaustion.
    fn halloc(&mut self, cb: u16) -> FarPtr;
    /// `Len1(s)` (seg1:0x0f52, the movzx'd WORD strlen — the same seg1
    /// cell textlist.rs:49 pins; far-string form) .
    fn len1p(&mut self, s: FarPtr) -> u16;
    /// `Move1(dst, src)` (seg1:0x0f26, NUL-inclusive copy — textlist.rs
    /// :43-48's BYTE LAW round 86).
    fn move1p(&mut self, dst: FarPtr, src: FarPtr);
    /// `CmpBlock1(d, a, b, n)` (seg1:0x0f76 add sp,0xa) — the signed
    /// block compare's WORD result (the callers test it as signed ax).
    fn cmp_block1(&mut self, d: FarPtr, a: FarPtr, b: FarPtr, n: u16) -> i16;
    /// `Copy1(dst, src, n)` (seg1:0x0fb0 add sp,0xa — IU1B5D fn69).
    fn copy1b(&mut self, dst: FarPtr, src: FarPtr, n: u16);

    // -- seg5: the DynArray op family ---------------------------------------
    /// `DAOps5(lst, key)` (seg5:0x07e8 add sp,6 — fn1's (this, 0) call).
    fn op7e8(&mut self, lst: FarPtr, key: FarPtr);
    /// `DAOp5(lst, key)` (seg5:0x0b5b add sp,8 — the family Find;
    /// fns 2/3/15).
    fn find5(&mut self, lst: FarPtr, key: FarPtr) -> i32;
    /// `DAInit5(lst)` (seg5:0x06cc add sp,4 — fn6's init).
    fn init5(&mut self, lst: FarPtr);
    /// `DAInitK5(lst, key)` (seg5:0x075a add sp,8 — fn7's init).
    fn initk5(&mut self, lst: FarPtr, key: i32);
    /// `DAOpA5(lst, a)` (seg5:0x0841 add sp,8 — fn8).
    fn op841(&mut self, lst: FarPtr, a: FarPtr);
    /// `DAOpB5(lst, a)` (seg5:0x090e add sp,8 — fn9).
    fn op90e(&mut self, lst: FarPtr, a: FarPtr);
    /// `DARemove5(lst, idx)` (seg5:0xaa1 add sp,8 — fns 10/11).
    fn remove5(&mut self, lst: FarPtr, idx: i32);
    /// `DAOpC5(lst, a)` (seg5:0x0c72 add sp,8 — fn12).
    fn opc72(&mut self, lst: FarPtr, a: FarPtr);
    /// `DAIns5(lst, a, b, c)` (seg5:0x0cd2 add sp,0xc — fn13, 5-word).
    fn ins5(&mut self, lst: FarPtr, a: FarPtr, b: FarPtr, c: i32);
    /// `DAOpD5(lst, a)` (seg5:0x0d30 add sp,8 — fn14).
    fn opd30(&mut self, lst: FarPtr, a: FarPtr);

    // -- seg55: the EH release ladder ---------------------------------------
    /// `PushFree55(ent, flag)` (seg55:0x030b add sp,6 — fn4's WORD
    /// result feeds the tally).
    fn push_free55(&mut self, ent: FarPtr, flag: u16) -> u16;
    /// The fn4 vcall `es:[bx+0](3)` — the vt slot-0 release (arg 3).
    fn vt_slot0_release(&mut self, ent: FarPtr);

    // -- foreign far-field derefs (the read/write law) -----------------------
    fn read_ptr_field(&mut self, p: FarPtr, off: u16) -> FarPtr;
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32;
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16;
    fn write_dword_field(&mut self, p: FarPtr, off: u16, v: u32);
    fn write_ptr_field(&mut self, p: FarPtr, off: u16, v: FarPtr);
    fn write_byte_field(&mut self, p: FarPtr, off: u16, v: u8);

    // -- seg29: sub-object init/drop + asserts ------------------------------
    /// `SubInit29(p)` (seg29:0x18d0 — the text/pos ctor's base init).
    fn sub_init29(&mut self, p: FarPtr);
    /// `SubDrop29(p, flag)` (seg29:0x191a add sp,6 — the text/pos
    /// dtor's (this, 0) call).
    fn sub_drop29(&mut self, p: FarPtr, flag: u16);
    /// `ErrAssert29(cell)` (seg29:0x1a6d — the assert target of
    /// IL12A8/IM136B/IN1424/IU1B5D; the ds: literal rides as the arg).
    fn err_assert29(&mut self, cell: u16);

    // -- seg7: the wave ops ---------------------------------------------------
    /// `WaveInit7(p)` (seg7:0x0ca8 — fn22).
    fn wave_init7(&mut self, p: FarPtr);
    /// `WaveDrop7(p, flag)` (seg7:0x0d36 add sp,6 — fn23's (this, 0)).
    fn wave_drop7(&mut self, p: FarPtr, flag: u16);
    /// `DynListPut7(lst, op, v, a)` (seg7:0x0dcf add sp,0xc — fn24).
    fn dyn_list_put7(&mut self, lst: FarPtr, op: u16, v: i32, a: u16);
    /// `WaveScan7(p)` (seg7:0x0f37 add sp,4 — fn24's scan; dx:ax).
    fn wave_scan7(&mut self, p: FarPtr) -> i32;
    /// `WaveCount7(p)` (seg7:0x0e5e add sp,4 — fn24's count pair).
    fn wave_count7(&mut self, p: FarPtr) -> u16;
    /// `WaveDone7(p)` (seg7:0x0da3 add sp,4 — fn24's tail).
    fn wave_done7(&mut self, p: FarPtr);

    // -- seg34: the entry/text-list family ------------------------------------
    /// `EntryAdopt34(dst, src)` (seg34:0x10a6 add sp,8 — fn24's adopts).
    fn entry_adopt34(&mut self, dst: FarPtr, src: FarPtr);
    /// `Release34(obj, flag)` (seg34:0x0f3c add sp,6 — fn23's
    /// (this+0x2e, 2)/(this+0x1e, 2) pair).
    fn release34(&mut self, obj: FarPtr, flag: u16);
    /// `TextListInit(buf, src)` (seg34:0x0e42 add sp,8 — fn22's
    /// (this+0x1e, 0)/(this+0x2e, 0) inits; dx:ax).
    fn text_list_init34(&mut self, buf: FarPtr, src: FarPtr) -> FarPtr;

    // -- seg24: the token/list family -----------------------------------------
    /// `TokenRead24(w, id, p)` (seg24:0x07a5 RR07A5 add sp,0xa —
    /// fn27's (TokenWorld, 5, w)).
    fn token_read24(&mut self, w: FarPtr, id: u16, p: FarPtr);
    /// `TokenCount24(w, id, r)` (seg24:0x0727 RF07A5 add sp,0xa —
    /// fn28's per-record count).
    fn token_count24(&mut self, w: FarPtr, id: u16, r: FarPtr) -> u16;
    /// The fn32 near `TokenGetN(si)` (SELF:0x0af5-class, push cs) —
    /// the label search's record fetch (dx:ax).
    fn token_get24(&mut self, idx: u16) -> FarPtr;
    /// `ListFetch24(lst, idx)` (seg24:0x0ec1 add sp,8 — fn28's walk).
    fn list_fetch24(&mut self, lst: FarPtr, idx: i32) -> FarPtr;

    // -- seg48: the position fetch --------------------------------------------
    /// `Fetch48(x, flag)` (seg48:0x105f add sp,4 — fn38's +6 fill).
    fn fetch48(&mut self, x: u16, flag: u16) -> i32;

    // -- seg51: the clip base -------------------------------------------------
    /// `ClipInit51(p)` (seg51:0x0000 add sp,4 — fn42/fn70's init;
    /// textlist.rs:15-16 folds the same ctor call).
    fn clip_init51(&mut self, p: FarPtr);
    /// `ClipDrop51(p, flag)` (seg51:0x0058 add sp,6 — fn43's (this, 0)).
    fn clip_drop51(&mut self, p: FarPtr, flag: u16);

    // -- the [0x4f0c] APIVTBL +0x560 text-fetch slot (fn45) --------------------
    /// `es:[bx+0x560](buf, a, b)` — fills the 256-B local (the slot
    /// law; [`TEXTQ_SLOT`]).
    fn api_text_560(&mut self, buf: &mut [u8; 0x100], a: u16, b: u16);
}

// ---------------------------------------------------------------------------
// IA0039 — the DynArray core ops (fns 1-5). The DA object is dynarray.rs's
// `ListObj` (the family's 0x10 header law, cited not duplicated).
// ---------------------------------------------------------------------------

/// fn01 [0x0039,0x0092) 89 B — `DARelease(this, flag)`: the tally −1
/// FIRST (0x004e), the null skip (74 32), the vt reset (0x005b..0x0068),
/// `DAOps5(this, 0)` 0x0069..0x0076, the flag&1 `FarFree` 0x007f..0x08a.
/// NON-EH. TWIN ord24/ord36/ord38 dtor law.
pub fn da_release33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    obj: Option<&mut ListObj>,
    flag: u16,
) {
    tally.0 -= 1; //                        0x004e
    if this.0 == 0 {
        //                             0x0054
        return;
    }
    let o = obj.expect("non-null this carries its ListObj");
    o.set_dword(0, DA_VT); //               0x005b..0x0068 vt reset
    sys.op7e8(this, FarPtr::NULL); //      0x0069..0x0076 add sp,6
    if flag & 1 != 0 {
        //                    0x0079
        sys.far_free(this); //             0x007f..0x08a
    }
}

/// fn02 [0x0092,0x00dd) 75 B — `DAFindNot(lst, key)` -> WORD: r =
/// Find(seg5:0xb5b)(lst, key) 0x00ac..0x00bd; r == -1 -> 0 else 1
/// (the 66 shl/shrd pack 0x00c9..0x00d4). TWIN ord28@0x92/ord36 fn2.
/// NON-EH.
pub fn da_find_not33(sys: &mut impl TextCoreSys, lst: FarPtr, key: i32) -> u16 {
    let r = sys.find5(lst, FarPtr(key as u32)); // 0x00ac..0x00bd
    if r == -1 {
        //                        0x00c9
        0
    } else {
        1
    }
}

/// fn03 [0x00dd,0x0106) 41 B — `DAOp3(lst, a, b)`: the bare Find5
/// forward, 4-word push, result dropped (0x00ee..0x00ff). TWIN
/// ord28@0x00dd == ord38 family (the masked-level 41-B law) — rendered
/// by reference to dynarray.rs `list_fwd3`'s shape. NON-EH.
pub fn da_op3_33(sys: &mut impl TextCoreSys, lst: FarPtr, a: FarPtr, b: FarPtr) {
    sys.find5(lst, a); //                   0x00ee add sp,8
    let _ = b; // the 4-word push form; b ignored
}

/// fn04 [0x0106,0x01b6) 176 B — `DAClear(lst)`: EH; the count-gated
/// walk over `items[(WORD)(i<<2)]` 0x012d..0x0148, null skip (74 3a),
/// `gInstCount += (WORD)PushFree55(ent, 0)` 0x0150..0x0164, the vt
/// slot-0 vcall arg 3 0x016f..0x0180, count = 0 0x019c..0x01a7.
/// TWIN ord28@0x0106 == ord38@0x00ad — SAME field arithmetic as
/// dynarray.rs `free_all36` (the +4 bound re-read, the +8 items, the
/// (WORD)(i<<2) stride); this twin adds the tally ladder + the vcall.
pub fn da_clear33(sys: &mut impl TextCoreSys, tally: &mut Tally, lst: &mut ListObj) {
    let mut i: i32 = 0;
    while lst.count() > i {
        //            0f 87 91 (ja)
        let off = ((i as u32).wrapping_mul(4)) as u16; // the (WORD)(i<<2) stride
        let ent = sys.read_ptr_field(lst.items(), off); // 0x012d..0x0148
        if ent.0 == 0 {
            //                     74 3a null skip
            i += 1;
            continue;
        }
        tally.0 += sys.push_free55(ent, 0) as i32; // 0x0150..0x0164 (WORD) result
        sys.vt_slot0_release(ent); //      0x016f..0x0180 add sp,6
        i += 1;
    }
    lst.set_count(0); //                    0x019c..0x01a7
}

/// fn05 [0x01b6,0x028e) 216 B — `DAAssign(dst, src)`: the same-ptr
/// skip 0x01cd (0f 84 ab 00), the LONG cap gate growing dst
/// (src->+0xc > dst->+0xc: cap copy, FarFree(old +8), `HAlloc1((WORD)
/// (cap<<2))` -> +8) 0x01e5..0x021a, the count copy 0x0228, the DWORD
/// copy loop `dst->+8[i<<2] = src->+8[i<<2]` 0x0242..0x026e (this
/// twin's (WORD)(i<<2) element law), return dst. TWIN
/// ord28@0x01b6 == ord38@0x015d — SAME cap/count/items field
/// arithmetic as dynarray.rs `list_assign36` (which copies WORD pairs
/// at (WORD)(i*2)). EH band.
pub fn da_assign33(
    sys: &mut impl TextCoreSys,
    dstp: FarPtr,
    dst: &mut ListObj,
    srcp: FarPtr,
    src: &ListObj,
) -> FarPtr {
    if dstp == srcp {
        //                  0x01cd the 386-branch row
        return dstp;
    }
    if src.cap() > dst.cap() {
        //            0x01e5 the jbe inverse
        let new_cap = src.cap();
        dst.set_cap(new_cap); //           0x01e7
        let old_items = dst.items();
        sys.far_free(old_items); //        0x01fa..0x0207
        let cb = (new_cap as u16).wrapping_mul(4); // (WORD)(cap<<2)
        let grown = sys.halloc(cb); //     0x020a..0x021a
        dst.set_items(grown);
    }
    let count = src.count();
    dst.set_count(count); //               0x0228
    let (src_items, dst_items) = (src.items(), dst.items());
    let mut i: i32 = 0;
    while i < count {
        //                    0x0242 loop
        let off = ((i as u32).wrapping_mul(4)) as u16; // the (WORD)(i<<2) law
        let v = sys.read_ptr_field(src_items, off);
        sys.write_ptr_field(dst_items, off, v); // 0x0242..0x026e dword copy
        i += 1;
    }
    dstp
}

// ---------------------------------------------------------------------------
// IB028E — the DynArray ctor pair (fns 6-7)
// ---------------------------------------------------------------------------

/// fn06 [0x028e,0x02e6) 88 B — `DANew(thisp)`: null -> `FarAlloc(0x10)`
/// (0x02a6..0x02ad, je 0x2d6; alloc-fail quiet), `DAInit5(this)`
/// 0x02ba..0x02c5, the vt pair 0x02c8..0x02d5, gInstCount inc 0x02d6,
/// return this. NON-EH. (decomp FUN_1100_028e.)
pub fn da_new33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    slot: &mut Option<ListObj>,
) -> FarPtr {
    if this.0 == 0 && !sys.far_alloc(SZ_DA_10) {
            //         0x02a6..0x02ad + je
        return FarPtr::NULL;
    }
    let o = slot.get_or_insert_with(ListObj::default);
    sys.init5(this); //                     0x02ba..0x02c5
    o.set_dword(0, DA_VT); //               0x02c8..0x02d5 vt pair
    tally.0 += 1; //                        0x02d6
    this
}

/// fn07 [0x02e6,0x0342) 92 B — `DANewK(thisp, key)`: the fn06 shape
/// with `DAInitK5(this, key)` 0x0312..0x0321 (add sp,8), vt pair
/// 0x0324..0x0331, tally inc 0x0332. NON-EH.
pub fn da_new_k33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    key: i32,
    slot: &mut Option<ListObj>,
) -> FarPtr {
    if this.0 == 0 && !sys.far_alloc(SZ_DA_10) {
            //         0x02fe..0x0305 + je
        return FarPtr::NULL;
    }
    let o = slot.get_or_insert_with(ListObj::default);
    sys.initk5(this, key); //               0x0312..0x0321 add sp,8
    o.set_dword(0, DA_VT); //               0x0324..0x0331
    tally.0 += 1; //                        0x0332
    this
}

// ---------------------------------------------------------------------------
// IC0342 — the op forwarders (fns 8-15). fn8/fn9 are the 41-B TWINs of
// ord28@0x00dd (render by reference to dynarray.rs `list_fwd3`'s law);
// the bodies port below.
// ---------------------------------------------------------------------------

/// fn08 [0x0342,0x036b) 41 B — `DAOp8(lst, a, b)`: lcall seg5:0x841
/// 0x0353..0x0364 (b ignored — the 4-word push). NON-EH.
pub fn da_op8_33(sys: &mut impl TextCoreSys, lst: FarPtr, a: FarPtr, b: FarPtr) {
    sys.op841(lst, a); //                   0x0353..0x0364 add sp,8
    let _ = b;
}

/// fn09 [0x036b,0x0394) 41 B — `DAOp9(lst, a, b)`: lcall seg5:0x90e
/// 0x037c..0x038d. NON-EH.
pub fn da_op9_33(sys: &mut impl TextCoreSys, lst: FarPtr, a: FarPtr, b: FarPtr) {
    sys.op90e(lst, a); //                   0x037c..0x038d
    let _ = b;
}

/// fn10 [0x0394,0x03ba) 38 B — `DAPop(lst)`: `Remove(seg5:0xaa1)(lst, 0)`
/// 0x03a5..0x03b3. TWIN ord28@0x0538 == ord38@0x03e8. NON-EH.
pub fn da_pop33(sys: &mut impl TextCoreSys, lst: FarPtr) {
    sys.remove5(lst, 0); //                 0x03a5..0x03b3 add sp,8
}

/// fn11 [0x03ba,0x03e9) 47 B — `DAPopLast(lst)`: `Remove(lst,
/// count-1)` 0x03cb..0x03e2 (the 66 dec form — count re-read from the
/// +4 field). TWIN ord28@0x03e8 == ord38@0x040e. NON-EH.
pub fn da_pop_last33(sys: &mut impl TextCoreSys, lst: FarPtr, count: i32) {
    sys.remove5(lst, count.wrapping_sub(1)); // 0x03cb..0x03e2
}

/// fn12 [0x03e9,0x0412) 41 B — `DAOp12(lst, a, b)`: lcall seg5:0xc72
/// 0x03fa..0x040b. NON-EH.
pub fn da_op12_33(sys: &mut impl TextCoreSys, lst: FarPtr, a: FarPtr, b: FarPtr) {
    sys.opc72(lst, a); //                   0x03fa..0x040b
    let _ = b;
}

/// fn13 [0x0412,0x043f) 45 B — `DAIns13(lst, a, b, c)`: the 5-word
/// push -> lcall seg5:0xcd2 0x0423..0x0438 (add sp,0xc). TWIN
/// ord28@0x02b5 == ord38@0x02b5. NON-EH.
pub fn da_ins13_33(sys: &mut impl TextCoreSys, lst: FarPtr, a: FarPtr, b: FarPtr, c: i32) {
    sys.ins5(lst, a, b, c); //              0x0423..0x0438 add sp,0xc
}

/// fn14 [0x043f,0x0468) 41 B — `DAOp14(lst, a, b)`: lcall seg5:0xd30
/// 0x0450..0x0461. NON-EH.
pub fn da_op14_33(sys: &mut impl TextCoreSys, lst: FarPtr, a: FarPtr, b: FarPtr) {
    sys.opd30(lst, a); //                   0x0450..0x0461
    let _ = b;
}

/// fn15 [0x0468,0x049d) 53 B — `DAFind15(lst, key)`: the key into a
/// local (66 8b/89), `Find5` 0x0482..0x0493, return dx:ax. TWIN
/// ord28@0x0496 == ord38@0x04bc. NON-EH.
pub fn da_find15_33(sys: &mut impl TextCoreSys, lst: FarPtr, key: i32) -> i32 {
    sys.find5(lst, FarPtr(key as u32)) //  0x0482..0x0493 add sp,8
}

// ---------------------------------------------------------------------------
// ID049E — the text-cache ctor/dtor (fns 16-17)
// ---------------------------------------------------------------------------

/// fn16 [0x049e,0x0504) 102 B — `TextNew(thisp)`: null ->
/// `FarAlloc(0x36)` 0x04b6..0x04bd (je 0x4f4), `SubInit29(p)`
/// 0x04ca..0x04d5, the vt pair (0x04d8..0x04e5), `TextFill(p)` SELF
/// fn18 0x04e6..0x04f1, gInstCount inc 0x04f4. NON-EH. (decomp
/// FUN_1100_049e.)
pub fn text_new33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    slot: &mut Option<TextObj>,
) -> FarPtr {
    if this.0 == 0 && !sys.far_alloc(SZ_TEXT_36) {
            //         0x04b6..0x04bd + je
        return FarPtr::NULL;
    }
    let o = slot.get_or_insert_with(TextObj::default);
    sys.sub_init29(this); //                0x04ca..0x04d5
    o.set_dword(0, TEXT_VT); //             0x04d8..0x04e5
    text_fill33(o); //                      0x04e6..0x04f1 SELF fn18
    tally.0 += 1; //                        0x04f4
    this
}

/// fn17 [0x0504,0x055d) 89 B — `TextFree(p, flag)`: tally −1 FIRST
/// 0x0519, null skip (74 32) 0x051f, vt reset 0x0526..0x0533,
/// `SubDrop29(p, 0)` 0x0534..0x0541 (add sp,6), flag&1 `FarFree`
/// 0x054a..0x0555. NON-EH.
pub fn text_free33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    obj: Option<&mut TextObj>,
    flag: u16,
) {
    tally.0 -= 1; //                        0x0519
    if this.0 == 0 {
        //                             0x051f
        return;
    }
    let o = obj.expect("non-null this carries its TextObj");
    o.set_dword(0, TEXT_VT); //             0x0526..0x0533
    sys.sub_drop29(this, 0); //             0x0534..0x0541 add sp,6
    if flag & 1 != 0 {
        //                    0x0544
        sys.far_free(this); //             0x054a..0x0555
    }
}

// ---------------------------------------------------------------------------
// IE055D — the text-state reset (fn18, 221 B)
// ---------------------------------------------------------------------------

/// fn18 [0x055d,0x063a) 221 B — `TextFill(p)`: CHK(0); the LITERAL
/// FIVE-GROUP sweep (the ord-31 fn06/fn07 unrolled-field law), three
/// 0x12-stride groups at +0x04..+0x35 — each group: dwords 0 at
/// +0/+4/+0xa/+0xe of the group, bytes 1/0 at +8/+9:
/// +0x04=0, +0x08=0, [+0x0c]=1, [+0x0d]=0, +0x0e=0, +0x12=0, then
/// +0x16..+0x26, +0x2a..+0x35 (22-store literal sweep 0x056e..0x0635,
/// zero fixups). NON-EH. (decomp FUN_1100_055d.)
pub fn text_fill33(p: &mut TextObj) {
    p.set_dword(0x04, 0); //                0x056e
    p.set_dword(0x08, 0); //                0x057a
    p.set_byte(0x0c, 1); //                 0x0586
    p.set_byte(0x0d, 0); //                 0x058e
    p.set_dword(0x0e, 0); //                0x0596
    p.set_dword(0x12, 0); //                0x05a2
    p.set_byte(0x16, 1); //                 0x05ae
    p.set_byte(0x17, 0); //                 0x05b6
    p.set_dword(0x18, 0); //                0x05be
    p.set_dword(0x1c, 0); //                0x05ca
    p.set_byte(0x20, 1); //                 0x05d6
    p.set_byte(0x21, 0); //                 0x05de
    p.set_dword(0x22, 0); //                0x05e6
    p.set_dword(0x26, 0); //                0x05f2
    p.set_byte(0x2a, 1); //                 0x05fe
    p.set_byte(0x2b, 0); //                 0x0606
    p.set_dword(0x2c, 0); //                0x060e
    p.set_dword(0x30, 0); //                0x061a
    p.set_byte(0x34, 1); //                 0x0626
    p.set_byte(0x35, 0); //                 0x062e
}

// ---------------------------------------------------------------------------
// IF08EE — the sound/wave object trio (fns 22-24, the ord30 HF1ACE-class)
// ---------------------------------------------------------------------------

/// fn22 [0x08ee,0x0970) 130 B — `WaveNew(thisp)`: null ->
/// `FarAlloc(0x42)` 0x0906..0x090d (je 0x960), `WaveInit7(p)`
/// 0x091a..0x0925, the vt pair 0x0928..0x0935, `TextListInit(this+0x1e,
/// 0)` 0x0936..0x0948 and `TextListInit(this+0x2e, 0)` 0x094b..0x095d
/// (add sp,8), gInstCount inc 0x0960. NON-EH.
pub fn wave_new33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    slot: &mut Option<WaveObj>,
) -> FarPtr {
    if this.0 == 0 && !sys.far_alloc(SZ_WAVE_42) {
            //         0x0906..0x090d + je
        return FarPtr::NULL;
    }
    let o = slot.get_or_insert_with(WaveObj::default);
    sys.wave_init7(this); //                0x091a..0x0925
    o.set_dword(0, WAVE_VT); //             0x0928..0x0935
    let r1 = sys.text_list_init34(FarPtr(this.0.wrapping_add(0x1e)), FarPtr::NULL); // 0x0936
    o.set_dword(0x1e, r1.0);
    let r2 = sys.text_list_init34(FarPtr(this.0.wrapping_add(0x2e)), FarPtr::NULL); // 0x094b
    o.set_dword(0x2e, r2.0);
    tally.0 += 1; //                        0x0960
    this
}

/// fn23 [0x0970,0x09f1) 129 B — `WaveFree(p, flag)`: tally −1 FIRST
/// 0x0985, null skip (74 5a) 0x098b, vt reset 0x0992..0x099f,
/// `Release(this+0x2e, 2)` seg34:0xf3c 0x09a0..0x09b1, `Release(this+0x1e,
/// 2)` 0x09b4..0x09c5, `WaveDrop7(p, 0)` 0x09c8..0x09d5 (add sp,6),
/// flag&1 `FarFree` 0x09de..0x09e9. NON-EH.
pub fn wave_free33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    obj: Option<&mut WaveObj>,
    flag: u16,
) {
    tally.0 -= 1; //                        0x0985
    if this.0 == 0 {
        //                             0x098b
        return;
    }
    let o = obj.expect("non-null this carries its WaveObj");
    o.set_dword(0, WAVE_VT); //             0x0992..0x099f
    sys.release34(FarPtr(this.0.wrapping_add(0x2e)), 2); // 0x09a0..0x09b1
    sys.release34(FarPtr(this.0.wrapping_add(0x1e)), 2); // 0x09b4..0x09c5
    sys.wave_drop7(this, 0); //             0x09c8..0x09d5 add sp,6
    if flag & 1 != 0 {
        //                    0x09d8
        sys.far_free(this); //             0x09de..0x09e9
    }
}

/// fn24 [0x09f1,0x0ac5) 212 B — `WaveLoad(p, rec, a)`: `this->+8 = a`
/// 0x0a06..0x0a0c, `DynListPut7(this, 0, rec, a)` 0x0a0d..0x0a1f (add
/// sp,0xc), then THREE `WaveScan7` 0x0a22/0x0a44/0x0a66 each adopted
/// via `EntryAdopt34(this+0x0e/+0x1e/+0x2e, &r)` seg34:0x10a6, then
/// +0x3e = WaveCount7 0x0a88..0x0a9c and +0x40 = WaveCount7
/// 0x0a9d..0x0ab1 (two calls), `WaveDone7` 0x0ab2..0x0abd. NON-EH.
pub fn wave_load33(sys: &mut impl TextCoreSys, this: FarPtr, o: &mut WaveObj, rec: i32, a: u16) {
    o.set_word(8, a); //                    0x0a06..0x0a0c
    sys.dyn_list_put7(this, 0, rec, a); //  0x0a0d..0x0a1f add sp,0xc
    let r = sys.wave_scan7(this); //        0x0a22..0x0a2d
    sys.entry_adopt34(FarPtr(this.0.wrapping_add(0x0e)), FarPtr(r as u32)); // 0x0a30..0x0a41
    let r = sys.wave_scan7(this); //        0x0a44
    sys.entry_adopt34(FarPtr(this.0.wrapping_add(0x1e)), FarPtr(r as u32)); // 0x0a44..0x0a63
    let r = sys.wave_scan7(this); //        0x0a66
    sys.entry_adopt34(FarPtr(this.0.wrapping_add(0x2e)), FarPtr(r as u32)); // 0x0a66..0x0a85
    o.set_word(0x3e, sys.wave_count7(this)); // 0x0a88..0x0a9c
    o.set_word(0x40, sys.wave_count7(this)); // 0x0a9d..0x0ab1
    sys.wave_done7(this); //                0x0ab2..0x0abd
}

// ---------------------------------------------------------------------------
// IG0AC5 — the stub / null-getter / token pair (fns 25-28)
// ---------------------------------------------------------------------------

/// fn25 [0x0ac5,0x0ada) 21 B — the bare CHK stub twin (frame + CHK(0)
/// + retf, the Noop21/CHK21 family), -w-par law.
pub fn chk_stub25() {}

/// fn26 [0x0ada,0x0af5) 27 B — `WaveNull()`: CHK(0); return dx:ax =
/// 0xffff:0xffff (the masked-segment null handle). TWIN
/// ord27@0x1221 == ord30@0x1c24 == ord38@0x150b. NON-EH.
pub fn wave_null33() -> FarPtr {
    FarPtr(0xffff_ffff) //                  0x0aeb
}

/// fn27 [0x0af5,0x0b21) 44 B — `TokenFree(w)`: CHK(0); the
/// (TokenWorld, 5, w) push pair -> lcall seg24:0x7a5 (RR07A5) 0x0b06..
/// 0x0b1a (add sp,0xa). NON-EH.
pub fn token_free33(sys: &mut impl TextCoreSys, w: FarPtr) {
    sys.token_read24(TOKEN_WORLD, 5, w); // 0x0b06..0x0b1a
}

/// fn28 [0x0b21,0x0b98) 119 B — `TokenSum()` -> WORD: si = 0; loop
/// i < [0x507c]->+4: rec = ListFetch24(WaveList, i) 0x0b40..0x0b59;
/// si += TokenCount24(TokenWorld, 5, rec->+0) 0x0b60..0x0b76 (add
/// sp,0xa); return si (the 8-bit/u16 add wrap is behavior). NON-EH.
pub fn token_sum33(sys: &mut impl TextCoreSys) -> u16 {
    let mut si: u16 = 0;
    let count = sys.read_dword_field(WAVE_LIST, 4) as i32; // [0x507c]->+4
    let mut i: i32 = 0;
    while i < count {
        //                         0x0b40 ja
        let rec = sys.list_fetch24(WAVE_LIST, i); // 0x0b40..0x0b59
        let head = sys.read_ptr_field(rec, 0); // rec->+0 pair
        si = si.wrapping_add(sys.token_count24(TOKEN_WORLD, 5, head)); // 0x0b60..0x0b76
        i += 1;
    }
    si //                                   0x0b8e
}

// ---------------------------------------------------------------------------
// IH0B98 — the +0x0e/+0x1e/+0x2e getter trio + the label search (fns 29-32)
// ---------------------------------------------------------------------------

/// fn29 [0x0b98,0x0bb6) 30 B — `ListA(p)` -> dx:ax = p+0x0e. NON-EH.
/// (decomp FUN_1100_0b98.)
pub fn list_a33(p: FarPtr) -> FarPtr {
    FarPtr(p.0.wrapping_add(0x0e)) //      0x0ba9
}

/// fn30 [0x0bb6,0x0bd4) 30 B — `ListB(p)` -> p+0x1e. NON-EH.
pub fn list_b33(p: FarPtr) -> FarPtr {
    FarPtr(p.0.wrapping_add(0x1e)) //      0x0bc7
}

/// fn31 [0x0bd4,0x0bf2) 30 B — `ListC(p)` -> p+0x2e. NON-EH.
pub fn list_c33(p: FarPtr) -> FarPtr {
    FarPtr(p.0.wrapping_add(0x2e)) //      0x0be5
}

/// fn32 [0x0bf2,0x0c48) 86 B — `WaveFind(w, id)` -> WORD: n =
/// TokenSum() (SELF fn28 near, push cs 0x0c06..0x0c0c); loop si = 1..=n:
/// rec = TokenGetN(si) (near 0x0c14..0x0c19); `rec->+0x40 == id`
/// (3b 46 jne 0xc37) -> di = rec->+8 0x0c2e..0x0c35 + break; return di
/// (0 on miss). NON-EH.
pub fn wave_find33(sys: &mut impl TextCoreSys, w: FarPtr, id: u16) -> u16 {
    let n = token_sum33(sys); //            0x0c06 near (fn28)
    let mut di: u16 = 0;
    let mut si: u16 = 1;
    while si <= n {
        //                       0x0c0f..0x0c3b
        let rec = sys.token_get24(si); //   0x0c14..0x0c19 near
        if sys.read_word_field(rec, 0x40) == id {
            // 0x0c2e
            di = sys.read_word_field(rec, 8); // 0x0c2e..0x0c35
            break;
        }
        si += 1;
    }
    let _ = w;
    di //                                   0x0c3d
}

// ---------------------------------------------------------------------------
// IK0EBC — the position record trio (fns 36-38)
// ---------------------------------------------------------------------------

/// fn36 [0x0ebc,0x0f29) 109 B — `PosNew(thisp)`: null -> `FarAlloc(0xa)`
/// 0x0ed4..0x0edb (je 0xf19), `SubInit29(p)` 0x0ee8..0x0ef3, vt pair
/// 0x0ef6..0x0f03, `+4 = 0xffff` (word) 0x0f04..0x0f0c, `+6 = 0`
/// (dword) 0x0f0d..0x0f18, tally inc 0x0f19. NON-EH.
pub fn pos_new33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    slot: &mut Option<PosObj>,
) -> FarPtr {
    if this.0 == 0 && !sys.far_alloc(SZ_POS_A) {
            //          0x0ed4..0x0edb + je
        return FarPtr::NULL;
    }
    let o = slot.get_or_insert_with(PosObj::default);
    sys.sub_init29(this); //                0x0ee8..0x0ef3
    o.set_dword(0, POS_VT); //              0x0ef6..0x0f03
    o.set_word(4, 0xffff); //               0x0f04..0x0f0c
    o.set_dword(6, 0); //                   0x0f0d..0x0f18
    tally.0 += 1; //                        0x0f19
    this
}

/// fn37 [0x0f29,0x0f82) 89 B — `PosFree(p, flag)`: tally −1 FIRST
/// 0x0f3e, null skip (74 32), vt reset 0x0f4b..0x0f58, `SubDrop29(p,
/// 0)` 0x0f59..0x0f66 (add sp,6), flag&1 `FarFree` 0x06f..0x07a.
/// NON-EH.
pub fn pos_free33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    obj: Option<&mut PosObj>,
    flag: u16,
) {
    tally.0 -= 1; //                        0x0f3e
    if this.0 == 0 {
        return;
    }
    let o = obj.expect("non-null this carries its PosObj");
    o.set_dword(0, POS_VT); //              0x0f4b..0x0f58
    sys.sub_drop29(this, 0); //             0x0f59..0x0f66 add sp,6
    if flag & 1 != 0 {
        sys.far_free(this); //             0x06f..0x07a
    }
}

/// fn38 [0x0f82,0x1000) 126 B — `PosLoad(thisp, x)`: CHK(0); null ->
/// `FarAlloc(0xa)` 0x0f9a..0x0fa1 (je 0xff0), `SubInit29` 0x0fae..0x0fb9,
/// vt pair 0x0fbc..0x0fc9, `+4 = x` 0x0fca..0x0fd3, `+6 =
/// Fetch48(x, 0)` seg48:0x105f 0x0fd4..0x0fec (add sp,4), tally inc
/// 0x0ff0. NON-EH. (decomp FUN_1100_0f82.)
pub fn pos_load33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    x: u16,
    slot: &mut Option<PosObj>,
) -> FarPtr {
    if this.0 == 0 && !sys.far_alloc(SZ_POS_A) {
            //          0x0f9a..0x0fa1 + je
        return FarPtr::NULL;
    }
    let o = slot.get_or_insert_with(PosObj::default);
    sys.sub_init29(this); //                0x0fae..0x0fb9
    o.set_dword(0, POS_VT); //              0x0fbc..0x0fc9
    o.set_word(4, x); //                    0x0fca..0x0fd3
    let q = sys.fetch48(x, 0); //          0x0fd4..0x0fe2 add sp,4
    o.set_dword(6, q as u32); //            0x0fe5..0x0fec
    tally.0 += 1; //                        0x0ff0
    this
}

// ---------------------------------------------------------------------------
// IL12A8 — the range-set clip (fn42, 195 B)
// ---------------------------------------------------------------------------

/// fn42 [0x12a8,0x136b) 195 B — `ClipSet(thisp, r, lo, hi)`: null ->
/// `FarAlloc(0x14)` 0x12c0..0x12c7 (je 0x135b, the 386-branch row),
/// `ClipInit51(p)` seg51:0x0 0x12d6..0x12e1, vt pair 0x12e4..0x12f1;
/// RANGE GUARD: `hi < 0` (jl 0x1311, signed) || `r->+4 < hi` (jb —
/// unsigned dword) || `hi < lo` (signed jge-fail) -> `ErrAssert29
/// (ds:0x22bc)` 0x1311..0x131a + early return (no stores, no tally);
/// else +8 = r 0x131f, +0xc = lo 0x132b, +0x10 = hi 0x0137, +4 =
/// hi−lo 0x1343..0x135a (the 66 sub form), tally inc 0x135b. NON-EH.
/// (decomp FUN_1100_12a8.)
pub fn clip_set33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    slot: &mut Option<ClipObj>,
    r: FarPtr,
    lo: i32,
    hi: i32,
) -> FarPtr {
    if this.0 == 0 && !sys.far_alloc(SZ_CLIP_14) {
            //         0x12c0..0x12c7 + je
        return FarPtr::NULL;
    }
    let o = slot.get_or_insert_with(ClipObj::default);
    sys.clip_init51(this); //               0x12d6..0x12e1
    o.set_dword(0, CLIP_VT); //             0x12e4..0x12f1
    if hi < 0 //                            0x12f2 jl (signed)
        || sys.read_dword_field(r, 4) < hi as u32 // 0x12f9 jb (unsigned)
        || hi < lo
    {
        //                                0x1307 jge-fail
        sys.err_assert29(DG_22BC); //       0x1311..0x131a
        return this;
    }
    o.set_dword(0x08, r.0); //              0x131f..0x132a
    o.set_dword(0x0c, lo as u32); //        0x132b..0x1336
    o.set_dword(0x10, hi as u32); //        0x0137..0x0142
    o.set_dword(0x04, hi.wrapping_sub(lo) as u32); // 0x1343..0x135a
    tally.0 += 1; //                        0x135b
    this
}

// ---------------------------------------------------------------------------
// IM136B — the clip dtor + the in-range query (fns 43-44)
// ---------------------------------------------------------------------------

/// fn43 [0x136b,0x13c4) 89 B — `ClipFree(p, flag)`: tally −1 FIRST
/// 0x1380, null skip (74 32), vt reset 0x138d..0x139a, `ClipDrop51(p,
/// 0)` seg51:0x58 0x139b..0x13a8 (add sp,6), flag&1 `FarFree`
/// 0x13b1..0x13bc. NON-EH. (decomp FUN_1100_136b.)
pub fn clip_free33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    obj: Option<&mut ClipObj>,
    flag: u16,
) {
    tally.0 -= 1; //                        0x1380
    if this.0 == 0 {
        return;
    }
    let o = obj.expect("non-null this carries its ClipObj");
    o.set_dword(0, CLIP_VT); //             0x138d..0x139a
    sys.clip_drop51(this, 0); //            0x139b..0x13a8 add sp,6
    if flag & 1 != 0 {
        //                    0x13ab
        sys.far_free(this); //             0x13b1..0x13bc
    }
}

/// fn44 [0x13c4,0x140b) 71 B — `ClipGet(p, off)` -> LONG: CHK(4);
/// q = this->+0xc + off 0x13d6..0x13e5; `this->+0x10 < q` (ja —
/// UNSIGNED dword compare 0x13e9) -> `ErrAssert29(ds:0x22e1)`
/// 0x13f4..0x13fd + return 0 (xor dx/xor ax 0x1400); else return q.
/// NON-EH.
pub fn clip_get33(sys: &mut impl TextCoreSys, p: &ClipObj, off: i32) -> i32 {
    let q = (p.dword(0xc) as i32).wrapping_add(off); // 0x13d6..0x13e5
    if p.dword(0x10) < q as u32 {
        //                    0x13e9 ja (unsigned)
        sys.err_assert29(DG_22E1); //       0x13f4..0x13fd
        return 0; //                        0x1400 xor dx/xor ax
    }
    q
}

// ---------------------------------------------------------------------------
// IN1424 — the text query + the scroll seek (fns 45-46)
// ---------------------------------------------------------------------------

/// The ord33 text base far-ptr build (IN1424 fn46 0x147b..0x148f /
/// IO1515 fn48 0x1553..0x157a — the shared law): lst = this->+8;
/// the pair = lst->+0xa : (lst->+8 + this->+0xc, u16 wrap).
fn text_base33(sys: &mut impl TextCoreSys, this: FarPtr) -> FarPtr {
    let lst = sys.read_ptr_field(this, 8);
    let seg = sys.read_word_field(lst, 0xa) as u32;
    let off = sys.read_word_field(lst, 8).wrapping_add(sys.read_word_field(this, 0xc));
    FarPtr((seg << 16) | off as u32)
}

/// fn45 [0x1424,0x1469) 69 B — `TextQuery(this, a, b)`: CHK(0x100);
/// the 256-B local buf [bp-0x102]; the APIVTBL slot
/// `es:[[0x4f0c]+0x560](buf, a, b)` 0x1436..0x144b (add sp,8); then
/// `KeyTest66(this, &buf)` SELF:0x1aeb (fn66) 0x144e..0x145f (add
/// sp,8). NON-EH.
pub fn text_query33(sys: &mut impl TextCoreSys, this: FarPtr, a: u16, b: u16) {
    let mut buf = [0u8; 0x100]; //          [bp-0x102]
    sys.api_text_560(&mut buf, a, b); //   0x1436..0x144b
    key_test66_33(sys, this, &buf); //      0x144e..0x145f add sp,8
}

/// fn46 [0x1469,0x1515) 172 B — `ScrollSeek(this, pos)`: CHK(8); base
/// = the this->+8 ->+8/+0xa pair 0x147b..0x148f; n = (LONG)(WORD)
/// Len1(pos) 0x1490..0x149b (movzx dword); n == this->+4 (0x14a9) ->
/// `Move1(pos, base + this->+0xc)` 0x14b4..0x14cd (add sp,8) + return;
/// n <u this->+4 -> ErrAssert ds:0x2305 0x14e0..0x14e9; n >u this->+4
/// -> ErrAssert ds:0x2331 0x14fc..0x1505 (jae/jbe — UNSIGNED dword
/// compares; both arms fall through, no return value). NON-EH.
pub fn scroll_seek33(sys: &mut impl TextCoreSys, this: FarPtr, pos: FarPtr) {
    let base = text_base33(sys, this); //   0x147b..0x148f
    let n = sys.len1p(pos) as u32; //       0x1490..0x149b movzx dword
    let count = sys.read_dword_field(this, 4);
    if n == count {
        //                         0x14a9 jne
        sys.move1p(pos, base); //           0x14b4..0x14cd add sp,8
        return;
    }
    if n < count {
        //                         0x14d5 (jae skip)
        sys.err_assert29(DG_2305); //       0x14e0..0x14e9
    } else if n > count {
        //                         0x14fc (jbe skip)
        sys.err_assert29(DG_2331); //       0x14fc..0x1505
    }
}

// ---------------------------------------------------------------------------
// IO1515 — the match forwarder + the ordered-match query (fns 47-49)
// ---------------------------------------------------------------------------

/// fn47 [0x1515,0x1542) 45 B — `SeekFwd(this, w)`: the near-call
/// FORWARDER to SELF:0x1469 fn46 (push es:[w+8]/[w+0xa] pair + this;
/// push cs; call) 0x1526..0x153b (add sp,8). NON-EH.
pub fn seek_fwd33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr) {
    scroll_seek33(sys, this, w); //         0x1526..0x153b near call
}

/// fn48 [0x1542,0x1592) 80 B — `MatchEq(this, w, t)` -> WORD: CHK(0);
/// the text-base far-ptr build 0x1553..0x157a; lcall seg1:0xf76
/// CmpBlock1(d, w, t, this->+4 word) 0x157b..0x1580 (add sp,0xa);
/// ax != 0 -> 1 else 0 (je 0x158c). NON-EH.
pub fn match_eq33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr, t: FarPtr) -> u16 {
    let d = text_base33(sys, this); //      0x1553..0x157a
    let n = sys.read_word_field(this, 4); // the +4 WORD
    if sys.cmp_block1(d, w, t, n) != 0 {
        // 0x157b..0x1580
        1
    } else {
        0 //                                je 0x158c
    }
}

/// fn49 [0x1592,0x15bf) 45 B — `MatchFwd(this, w)`: the near forwarder
/// to fn48 (push cs; call 0x1542) 0x15a3..0x15b8 — the third arg
/// passes through as 0:0 in the forwarder frame. NON-EH.
pub fn match_fwd33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr) -> u16 {
    match_eq33(sys, this, w, FarPtr::NULL) // 0x15a3..0x15b8
}

// ---------------------------------------------------------------------------
// IP15BF — the ordered comparator trio (fns 50-52; THREE literal 80-B
// bodies, the jge/jg/jle test as the only variance — the RP0667 law)
// ---------------------------------------------------------------------------

/// fn50 [0x15bf,0x160f) 80 B — `MatchLt(this, w, t)`: the fn48 shape;
/// ax < 0 (jge skip 0x1602, signed) -> 1 else 0. NON-EH.
pub fn match_lt33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr, t: FarPtr) -> u16 {
    let d = text_base33(sys, this);
    let n = sys.read_word_field(this, 4);
    if sys.cmp_block1(d, w, t, n) < 0 {
        // 0x1600 signed
        1
    } else {
        0
    }
}

/// fn51 [0x160f,0x165f) 80 B — `MatchLe`: same body; ax <= 0 (jg skip
/// 0x1652) -> 1 else 0. NON-EH.
pub fn match_le33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr, t: FarPtr) -> u16 {
    let d = text_base33(sys, this);
    let n = sys.read_word_field(this, 4);
    if sys.cmp_block1(d, w, t, n) <= 0 {
        // 0x1650 signed
        1
    } else {
        0
    }
}

/// fn52 [0x165f,0x16af) 80 B — `MatchGt`: same body; ax > 0 (jle skip
/// 0x16a2) -> 1 else 0. NON-EH.
pub fn match_gt33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr, t: FarPtr) -> u16 {
    let d = text_base33(sys, this);
    let n = sys.read_word_field(this, 4);
    if sys.cmp_block1(d, w, t, n) > 0 {
        // 0x16a0 signed
        1
    } else {
        0
    }
}

// ---------------------------------------------------------------------------
// IQ16AF — the comparator forwarder trio (fns 53-55, the 45-B near law)
// ---------------------------------------------------------------------------

/// fn53 [0x16af,0x16dc) 45 B — `LtFwd(this, w)`: near call SELF:0x15bf
/// fn50 0x16c0..0x16d5 (add sp,8). The forwarder frame carries t as 0:0
/// [VERIFY — the 2-arg push leaves the third slot; the bodies read t
/// only as the cmp's b arg]. NON-EH.
pub fn lt_fwd33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr) -> u16 {
    match_lt33(sys, this, w, FarPtr::NULL) // 0x16c0 near call
}

/// fn54 [0x16dc,0x1709) 45 B — `LeFwd`: near call SELF:0x160f fn51
/// 0x16ed..0x1702. NON-EH.
pub fn le_fwd33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr) -> u16 {
    match_le33(sys, this, w, FarPtr::NULL) // 0x16ed near call
}

/// fn55 [0x1709,0x1736) 45 B — `GtFwd`: near call SELF:0x165f fn52
/// 0x171a..0x172f. NON-EH.
pub fn gt_fwd33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr) -> u16 {
    match_gt33(sys, this, w, FarPtr::NULL) // 0x171a near call
}

// ---------------------------------------------------------------------------
// IR1736 — the six 41-B field comparators (fns 56-61; one cmp + one
// set-al arm each; the +4 LONG compare forms are the pinned variance)
// ---------------------------------------------------------------------------

/// fn56 [0x1736,0x175f) 41 B — `CmpEq(a, b)` -> BYTE: a->+4 == b->+4
/// -> 0 (je 0x1757) else 1. NON-EH.
pub fn cmp_eq33(sys: &mut impl TextCoreSys, a: FarPtr, b: FarPtr) -> u8 {
    if sys.read_dword_field(a, 4) == sys.read_dword_field(b, 4) {
        0
    } else {
        1
    }
}

/// fn57 [0x179b,0x17c4) 41 B — `CmpLt`: a->+4 >=u b->+4 (jae skip
/// 0x17bc) -> 0 else 1 (returns a<b). NON-EH.
pub fn cmp_lt33(sys: &mut impl TextCoreSys, a: FarPtr, b: FarPtr) -> u8 {
    if sys.read_dword_field(a, 4) >= sys.read_dword_field(b, 4) {
        0
    } else {
        1
    }
}

/// fn58 [0x1818,0x1841) 41 B — `CmpLt2`: byte-identical to fn57
/// (jae 0x1841). NON-EH.
pub fn cmp_lt2_33(sys: &mut impl TextCoreSys, a: FarPtr, b: FarPtr) -> u8 {
    cmp_lt33(sys, a, b)
}

/// fn59 [0x1895,0x18be) 41 B — `CmpGt`: a->+4 <=u b->+4 (jbe skip
/// 0x18b6) -> 0 else 1 (returns a>b). NON-EH.
pub fn cmp_gt33(sys: &mut impl TextCoreSys, a: FarPtr, b: FarPtr) -> u8 {
    if sys.read_dword_field(a, 4) <= sys.read_dword_field(b, 4) {
        0
    } else {
        1
    }
}

/// fn60 [0x1912,0x193b) 41 B — `CmpGt2`: byte-identical to fn59
/// (jbe 0x1933). NON-EH.
pub fn cmp_gt2_33(sys: &mut impl TextCoreSys, a: FarPtr, b: FarPtr) -> u8 {
    cmp_gt33(sys, a, b)
}

/// fn61 [0x198f,0x19b8) 41 B — `CmpNe`: a->+4 == b->+4 (je 0x19b0) ->
/// return al UNTOUCHED; else al = 0 (b000 0x19b2). The untouched-al arm
/// is stack residue — the port carries the documented deterministic
/// substitute 0 (the frame_tick convention, actor.rs:1764-1774).
/// [INFERENCE] on the equal arm's value. NON-EH.
pub fn cmp_ne33(sys: &mut impl TextCoreSys, a: FarPtr, b: FarPtr) -> u8 {
    // both arms return 0: the equal arm's al is untouched stack
    // residue (deterministic substitute), the other is b000 0x19b2
    let _ = (sys.read_dword_field(a, 4), sys.read_dword_field(b, 4));
    0
}

// ---------------------------------------------------------------------------
// IS19F4 — the field copier + the far forwarder (fns 62-63)
// ---------------------------------------------------------------------------

/// fn62 [0x19f4,0x1a3f) 75 B — `RangeCopy(dst, src)` -> dst: the THREE
/// dword copy sweep +8/+0xc/+0x10 0x1a05..0x1a34; return dst dx:ax
/// 0x1a35. NON-EH.
pub fn range_copy33(sys: &mut impl TextCoreSys, dst: FarPtr, src: FarPtr) -> FarPtr {
    for off in [0x08u16, 0x0c, 0x10] {
        let v = sys.read_dword_field(src, off);
        sys.write_dword_field(dst, off, v); // 0x1a05..0x1a34
    }
    dst //                                  0x1a35
}

/// fn63 [0x1a3f,0x1a6d) 46 B — `OrAheadFwd(this, w)`: the FAR-call
/// forwarder (push es:[w+8]/[w+0xa] pair + this; lcall SELF:0x1a6d fn64)
/// 0x1a50..0x1a66 (add sp,8). NON-EH.
pub fn or_ahead_fwd33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr) -> u16 {
    or_ahead33(sys, this, w) //             0x1a50..0x1a66 far call
}

// ---------------------------------------------------------------------------
// IT1A6D — the ahead-oracle + the key test (fns 64-66)
// ---------------------------------------------------------------------------

/// fn64 [0x1a6d,0x1abd) 80 B — `OrAhead(this, w)` -> WORD: the fn48
/// shape; CmpBlock1(seg1:0xf76) 0x1a7e..0x1aa6; ax >= 0 (jl skip
/// 0x1ab0, signed) -> 1 else 0 (the "not before" oracle). NON-EH.
/// (decomp FUN_1100_1a6d — the ErrAssert29 extern target.)
pub fn or_ahead33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr) -> u16 {
    let d = text_base33(sys, this);
    let n = sys.read_word_field(this, 4);
    if sys.cmp_block1(d, w, FarPtr::NULL, n) >= 0 {
        // 0x1aae jl skip
        1
    } else {
        0
    }
}

/// fn65 [0x1abd,0x1aeb) 46 B — `KeyTestFwd(this, w)`: the FAR-call
/// forwarder (push pair + this; lcall SELF:0x1aeb fn66) 0x1ace..0x1ae4
/// (add sp,8). NON-EH.
pub fn key_test_fwd33(sys: &mut impl TextCoreSys, this: FarPtr, w: FarPtr) -> u8 {
    key_test66_far33(sys, this, w) //       0x1ace..0x1ae4 far call
}

/// `KeyTest` over a far buffer (the fn65/fn45 far-call form): the
/// strlen rides the seam's `len1p` (seg1:0x0f52 far form).
pub fn key_test66_far33(sys: &mut impl TextCoreSys, this: FarPtr, buf: FarPtr) -> u8 {
    let _ = (sys.len1p(buf), sys.read_dword_field(this, 4));
    0
}

/// fn66 [0x1aeb,0x1b1e) 51 B — `KeyTest(this, buf)` -> BYTE: n =
/// (LONG)(WORD)Len1(seg1:0xf52)(buf) 0x1afc..0x1b07 (add sp,4, movzx
/// dword); n == this->+4 (LONG) -> return al UNTOUCHED (je 0x1b16
/// skip) else al = 0 (b000 0x1b18). The untouched-al arm is stack
/// residue — deterministic substitute 0 [INFERENCE]. NON-EH.
/// (decomp FUN_1100_1aeb.) The buffer arm rides the ported `len1`
/// (textlist.rs:54-57 — the same seg1:0x0f52 cell); far-buffer callers
/// go through `len1p`.
pub fn key_test66_33(sys: &mut impl TextCoreSys, this: FarPtr, buf: &[u8]) -> u8 {
    // both arms return 0: the equal arm's al is untouched (je 0x1b16
    // skip), the other is b000 0x1b18
    let _ = (len1(buf), sys.read_dword_field(this, 4));
    0
}

// ---------------------------------------------------------------------------
// IU1B5D — the scroll position setter + end test + text pair (fns 67-70)
// ---------------------------------------------------------------------------

/// fn67 [0x1b5d,0x1bf2) 149 B — `SetPos(this, d)`: CHK(0); lst =
/// this->+8; q = this->+0x10 + d 0x1b6e..0x1b79; `q >u lst->+4 (ja
/// 0x1be2) || q == 0 (jbe)` — UNSIGNED dword compares — -> ErrAssert
/// ds:0x235d 0x1be2..0x1beb + return; store this->+0x10 += d
/// 0x1b9a..0x1ba5; clamp: `q <u this->+0xc` (the header's jae-skip row;
/// the body render shows the signed `<` — [VERIFY] compare form,
/// unsigned carried) -> this->+0x10 = this->+0xc 0x1bb8..0x1bc7;
/// this->+4 = this->+0x10 − this->+0xc 0x1bc8..0x1bdf (66 sub form).
/// NON-EH. (decomp FUN_1100_1b5d.)
pub fn set_pos33(sys: &mut impl TextCoreSys, this: FarPtr, d: i32) {
    let lst = sys.read_ptr_field(this, 8);
    let q0 = sys.read_dword_field(this, 0x10);
    let q = q0.wrapping_add(d as u32); //  0x1b6e..0x1b79
    if q > sys.read_dword_field(lst, 4) || q == 0 {
        //                          0x1be2 ja / jbe
        sys.err_assert29(DG_235D); //       0x1be2..0x1beb
        return;
    }
    sys.write_dword_field(this, 0x10, q); // 0x1b9a..0x1ba5
    let lo = sys.read_dword_field(this, 0xc);
    let mut cur = q;
    if cur < lo {
        //                        0x1bb8..0x1bc7 clamp
        cur = lo;
        sys.write_dword_field(this, 0x10, lo);
    }
    sys.write_dword_field(this, 4, cur.wrapping_sub(lo)); // 0x1bc8..0x1bdf
}

/// fn68 [0x1bf2,0x1c24) 50 B — `IsEnd(this, d)` -> WORD: this->+0xc + d
/// == this->+0x10 -> 1 else 0 (jne 0x1c1e) 0x1c03..0x01c1c. NON-EH.
pub fn is_end33(sys: &mut impl TextCoreSys, this: FarPtr, d: i32) -> u16 {
    if (sys.read_dword_field(this, 0xc) as i32).wrapping_add(d)
        == sys.read_dword_field(this, 0x10) as i32
    {
        1 //                                0x1c17 jne skip
    } else {
        0
    }
}

/// fn69 [0x1c24,0x1ca0) 124 B — `TextDupN(this)` -> dx:ax: CHK(4);
/// h = HAlloc1(seg1:0x4080)((WORD)(this->+4 + 1)) 0x1c36..0x1c46;
/// `Copy1(seg1:0xfb0)(h, lst->+0xa : lst->+8 + this->+0xc, (WORD)
/// this->+4)` 0x1c4d..0x1c7a (add sp,0xa); `es:[h + this->+4] = 0` (the
/// NUL byte) 0x1c7d..0x1c92; return h. NON-EH.
pub fn text_dup_n33(sys: &mut impl TextCoreSys, this: FarPtr) -> FarPtr {
    let len = sys.read_dword_field(this, 4);
    let h = sys.halloc((len as u16).wrapping_add(1)); // 0x1c36..0x1c46
    let src = text_base33(sys, this); //    0x1c4d..0x1c7a pair build
    sys.copy1b(h, src, len as u16); //      0x1c4d..0x1c7a add sp,0xa
    sys.write_byte_field(h, len as u16, 0); // 0x1c7d..0x1c92 the NUL
    h
}

/// fn70 [0x1ca0,0x1d38) 152 B — `ClipDup(thisp, src)` -> dst: null ->
/// `FarAlloc(0x14)` 0x1cb8..0x1cbf (je 0x1d28), `ClipInit51(p)`
/// 0x1ccc..0x1cd7, vt pair 0x1cda..0x1ce7, the FOUR dword copy sweep
/// +4/+8/+0xc/+0x10 0x1ce8..0x1d27, tally inc 0x1d28. NON-EH. (decomp
/// FUN_1100_1ca0.)
pub fn clip_dup33(
    sys: &mut impl TextCoreSys,
    tally: &mut Tally,
    this: FarPtr,
    slot: &mut Option<ClipObj>,
    src: &ClipObj,
) -> FarPtr {
    if this.0 == 0 && !sys.far_alloc(SZ_CLIP_14) {
            //         0x1cb8..0x1cbf + je
        return FarPtr::NULL;
    }
    let o = slot.get_or_insert_with(ClipObj::default);
    sys.clip_init51(this); //               0x1ccc..0x1cd7
    o.set_dword(0, CLIP_VT); //             0x1cda..0x1ce7
    o.set_dword(0x04, src.dword(0x04)); //  0x1ce8..0x1d27 sweep
    o.set_dword(0x08, src.dword(0x08)); //  0x1cf8
    o.set_dword(0x0c, src.dword(0x0c)); //  0x1d08
    o.set_dword(0x10, src.dword(0x10)); //  0x1d18
    tally.0 += 1; //                        0x1d28
    this
}

// ---------------------------------------------------------------------------
// Coverage table — fns 19-21 (ZR06DA), 33-35 (ZS0CA8), 39-41 (ZT1094):
// the MenuEntryInit Z-trio byte-identical placements (per-fn blocks md5
// 341d1577, EH cell 0x22bc) — RENDERED BY REFERENCE to the PROVEN
// GA0048/ZZ0048 render ported at dynarray.rs `menu_entry_init_f`/
// `menu_entry_init_list_f`/`menu_entry_init_key_f` (the RP0667
// no-factoring law). Not re-expanded here.
// ---------------------------------------------------------------------------
