//! law: the src2 WORLD/THING bands (src2 wave 3, the last wave-3
//! group) — the C's world object model the command band's 0x100
//! [`World`] composes sub-objects of, ported function-for-function
//! from `src2/app/*.CPP` across three segments:
//!
//! * band MAIN16 0x1120 (ord 37, THE WORLD SEGMENT): `LE0280` (the
//!   world ctor/dtor fns 6-7), `LF06C5` (the sum/palette-band/triple
//!   measure fns 8-10), `LG0A16` (the reset/show fns 11-15),
//!   `LH0C34` (the world move fn16), `LJ0D84` (the thing access fns
//!   17-24), `LK1120` (the accessor swarm fns 25-35), `LL1472` (the
//!   screen mapping fns 36-41), `LM1814` (the finder fns 42-47),
//!   `LN1996` (the record apply + thing show fns 48-49), `LO1ACE`
//!   (the walk module fns 50-56), `LP1E0F` (the aggregate fns 57-59),
//!   `ZX0048` (MenuEntryInit unit 1, the Z-trio placement in the
//!   world segment);
//! * band 0x10f0 (ord 31, world + stage-prop): `SC025C` (the
//!   thing-tag dispatch and its run42 switch tables), `SD03B7` (the
//!   6-tag default-thing invoker), `SI04C1` (the 2-tag invoker),
//!   `WD05F9` (the 7-global vtable construct), `WS0995` (the world
//!   catalog builder), `ZC0048` (MenuEntryInit unit 1, the Z-trio's
//!   0x10f0 placement, BYTE-IDENTITY-verified twin of `ZX0048`);
//! * band 0x1180 (ord 49, world-info): `PM0280` (the world-info class,
//!   the two cell-pair families, the 465-B builder and the 1311-B
//!   loader, fns 3-16) and `PN1094` (the trio-3, the 0x48-class
//!   scene-node family, the throw wrapper, the ord44/45 relays and
//!   the 269-B loader, fns 18-32).
//!
//! This module also ABSORBED the command band's [`World`] type (the
//! 0x100 flat word store, `FieldAddr`, the WORD-halves `lo`/`hi`
//! splits and the dispatched-slot accessors) from `command.rs` — the
//! cross-band law: the 0x1188 `World` is the C's composite whose
//! ctor's ord16/37/4/17/29/47/54 sub-objects are these bands'
//! classes (round 83 byte-resolved the `[VERIFY]` slots in
//! `command::dtor4`: the seven +0x18..+0x30 arms are the seg55:0x30b
//! tally-free + vtable slot-0 delete pair, checked against this
//! module's field maps).
//!
//! Porting law (PLAN.md: port the C, don't redesign):
//! * same decomposition and names (snake_cased from the C renders),
//!   same field offsets — the 0xa6 world and the 0xb2 world-info are
//!   byte-grained stores ([`World37`]/[`WorldInfo`]) because the C
//!   mixes BYTE/WORD/LONG writes over the same addresses (the +0x95
//!   flag byte, the +0x48 rsrc byte, the movsx WORD→LONG loads);
//!   u16/u32 wrap is behavior, LONG compares are the C's signed
//!   LONGs;
//! * foreign bands (seg1/2/5/11/12/21/24/29/34/36/38/40/43/48/50/55 +
//!   the [0x4f0c] APIVTBL slot family + the ord9/ord24/ord34/ord44/
//!   ord45/ord49/ord2/ord7/ord12/ord54/ord55 rollers) are the C's own
//!   extern table: one [`WorldSys`] trait carrying their names and
//!   contracts as the call sites pin them (`add sp,N` in every doc).
//!   No foreign semantics invented here — every former `[VERIFY]`
//!   site in this module carries its byte cite (round 83, the MAIN16
//!   0x10f0 NE decode + the DGROUP image);
//! * the DGROUP cells the bands own ride [`WorldDgroup`] (the
//!   `FormsDgroup` field law): the seven thing globals
//!   [0x5068..0x5080], the gWorld cell [0x5084], the gizmo cells
//!   [0x26f0]/[0x26f4], and the catalog cell [0x2106] — which is the
//!   actor band's BUILD_TAG cell (the KS1019/KX1B5B `== 0x2c` law
//!   reads what [`build_world_catalog`]'s version gate writes);
//! * the gInstCount cell (ss:[0x10]) is the shared
//!   `textlist::Tally` (the command-band dtor4 rider law);
//! * the C's pointer-valued fields whose referents this band must
//!   deref (the ord49 +0x1e freshobj slot) carry port-heap handles;
//!   fields only passed through carry raw [`FarPtr`] values (the
//!   command.rs `tbl` law). Foreign LIST args (the `lst` of
//!   `sum_sel_list`) ride as [`FieldAddr::far_ptr`] — a packed far
//!   value the port never slots.
#![allow(dead_code)]

use crate::actor::{Far, FarPtr, Heap, Obj};
use crate::core::MenuEntry;
use crate::textlist::Tally;

// ---------------------------------------------------------------------------
// Constants (segment stamps, DGROUP cells, tag literals — each with its
// src2 cite).
// ---------------------------------------------------------------------------

/// The world object stamp pair (LE0280 fn6 0x02e3/0x02e5 and fn7
/// 0x0619/0x061b: `+2 = 0x2081` (FX ord37:0x2081) then `+0 = 0x2089`
/// — the METHOD word lands first).
pub const WORLD37_FX_2081: u16 = 0x2081;
pub const WORLD37_TAG_2089: u16 = 0x2089;

/// The ord49 world-info vtable pair (PM0280 fn8 0x07c6/0x07cc and fn9
/// 0x097e/0x0984: `+2 = 0` (fx ord49:0x1034) then `+0 = 0x103c`).
pub const ORD49_VT_103C: u16 = 0x103c;

/// The 0x1120 world object size (LE0280 fn6 `FarAlloc(0xa6)` 0x02a9;
/// the 23 clones alloc the same 0xa6).
pub const SZ_WORLD37: u16 = 0xa6;

/// Object sizes of the 0x1180 band (PM0280/PN1094 New arguments):
/// the ctor's 0x14 record (0x0293), the 0xb2 world-info (0x07a1), the
/// 0x2e freshobj (0x0db5), the 0x18 scene node (0x12bc), the 0x49
/// loader node (0x1927).
pub const SZ_ORD49_REC: u16 = 0x14;
pub const SZ_ORD49_B2: u16 = 0xb2;
pub const SZ_FRESH_2E: u16 = 0x2e;
pub const SZ_NODE_18: u16 = 0x18;
pub const SZ_NODE49: u16 = 0x49;

/// The 0x10f0 dispatch result cell (SC025C `FarAlloc(4)` 0x0266) and
/// the WS0995 catalog object (`FarAlloc(0x10)` per create arm).
pub const SZ_CELL4: u16 = 4;
pub const SZ_CATALOG_10: u16 = 0x10;

/// Assert cells (seg29, the ord-37 rows — LK1120 header: "the assert
/// cells climb the ds:0x27xx band").
pub const DG_270D: u16 = 0x270d;
pub const DG_273F: u16 = 0x273f;
pub const DG_2769: u16 = 0x2769;
pub const DG_279A: u16 = 0x279a;
pub const DG_27C4: u16 = 0x27c4;
pub const DG_27F2: u16 = 0x27f2;
pub const DG_2820: u16 = 0x2820;
pub const DG_284E: u16 = 0x284e;
pub const DG_2879: u16 = 0x2879;
pub const DG_28A4: u16 = 0x28a4;
pub const DG_28D0: u16 = 0x28d0;

/// The show-all string cells (LO1ACE fn52: `Pair3443fS(this+0x6f,
/// ds:0x28ce)` / `(this+0x49, ds:0x28cf)`).
pub const DG_28CE: u16 = 0x28ce;
pub const DG_28CF: u16 = 0x28cf;

/// The staged-record string cell (LE0280 fn6 0x0432:
/// `apiSlot138((void far *)0x26f8L, rec)`) and the DrawTag string
/// (LM1814 fn45 0x193f: `apiSlot2c(a, DG_1dab, …)` — the ord12
/// string, the SA0781 far-DGROUP class).
pub const DG_CELL_26F8: u16 = 0x26f8;
pub const DG_1DAB: u16 = 0x1dab;

/// The gizmo cells (LL1472 fn38/fn39: `[0x26f0]`/`[0x26f4]` dwords;
/// the 0x26f0 cell doubles as the world TU's EH cell per the ZX0048
/// header — the port keeps them separate: data vs EH registration).
pub const DG_GIZMO_26F0: u16 = 0x26f0;
pub const DG_GIZMO_26F4: u16 = 0x26f4;

/// The null-alloc reporter cell (SC025C 0x0295: `farReport4(MK_FP(0,
/// 0x210a))`).
pub const DG_REPORT_210A: u16 = 0x210a;

/// The throw-path literal cells (PN1094 fn26 `ord8:0x1bbf` / fn29
/// `ord8:0x19d1`/`0x1a05` — the seg8 error literals the throws ride).
pub const LIT_1BBF: u16 = 0x1bbf;
pub const LIT_19D1: u16 = 0x19d1;
pub const LIT_1A05: u16 = 0x1a05;

/// The ord49 throw-wrapper string cell (PN1094 fn26 0x1775:
/// `StrLit1(0, 5L, (void far *)0x2e6e)` — the DGROUP 0x2e6e cell).
pub const DG_2E6E: u16 = 0x2e6e;

/// The EH trio cells: the 0x1120 band's EH cell is DGROUP 0x26f0
/// (ZX0048 header; registration args ax = ord37:0x0000, bx =
/// ord37:0x01c3), the 0x1180 band's trio-1/trio-2 cells are 0x2e24 /
/// 0x2e48 (PM0280/PN1094 headers).
pub const EH_CELL_ORD37: u16 = 0x26f0;
pub const EH_CELL_ORD49_A: u16 = 0x2e24;
pub const EH_CELL_ORD49_B: u16 = 0x2e48;

/// The thing-tag literals (SC025C's run42 compare-loop order
/// 'ROLE','SCNE','POSE','ACTN','EXPR','ACTR','HBBY' at 0x038d + the
/// arm words at 0x03a9; the WS0995 catalog adds 'snd ' 0x20646e73 and
/// 'sndF' 0x46646e73). NOTE the src2 render's own tag spellings are
/// carried verbatim — including SC025C's `0x59524248` switch case vs
/// WS0995's `0x59424248` dispatch literal for 'HBBY' (the render's
/// variance; each site keeps its own literal).
pub const TAG_ROLE: i32 = 0x454c_4f52;
pub const TAG_SCNE: i32 = 0x454e_4353;
pub const TAG_POSE: i32 = 0x4553_4f50;
pub const TAG_ACTN: i32 = 0x4e54_4341;
pub const TAG_EXPR: i32 = 0x5250_5845;
pub const TAG_ACTR: i32 = 0x5254_4341;
pub const TAG_HBBY_SWITCH: i32 = 0x5952_4248; // SC025C's case row
pub const TAG_HBBY: i32 = 0x5942_4248; // WS0995's dispatch literal
pub const TAG_SND: i32 = 0x2064_6e73;
pub const TAG_SNDF: i32 = 0x4664_6e73;
pub const TAG_IM08: i32 = 0x3830_6d49;
pub const TAG_STR: i32 = 0x2352_5453;

/// The run42 data run (SC025C: DATA [0x038d,0x03b7) 42 B — 7 tag
/// dwords at 0x038d + 7 arm words at 0x03a9 = fa/f0/e6/d2/dc/c8/0304,
/// all inside the fn). The port carries the address + the arm order
/// (the C's switch renders the same mapping).
pub const RUN42_AT: u16 = 0x038d;

/// The CS-GID literal (LF06C5 fn10: `#define CS_GID ((WORD)0x1120)` —
/// the push-cs VALUE the two SetBand calls ride).
pub const CS_GID: u16 = 0x1120;

/// The version gate (WS0995 0x0d2f-0x0d4c: `w = versionWordQuery(0x27e)`;
/// `w != 0xd776` → branch A ([0x2106] = 0x2c), else branch B (0x3f)).
pub const VERSION_QUERY_OFS: u16 = 0x27e;
pub const VERSION_GATE: u16 = 0xd776;
pub const CATALOG_OFS_A: u32 = 0x2c;
pub const CATALOG_OFS_B: u32 = 0x3f;

/// The world-info 0x103c vtable RUN (PN1094 header: "[0x1034,0x1094)
/// 96 B d6395b0e = ord33@0x0c48 vtable").
pub const ORD49_VT_RUN_AT: u16 = 0x1034;

// ---------------------------------------------------------------------------
// The ABSORBED 0x100-byte world object (moved verbatim from
// command.rs — PP0334 fn3 `New(0x100)` 0x034a; round 58's flat store).
// ---------------------------------------------------------------------------

/// The C's `(char far *)this_ + off` — a BYTE address inside the world
/// object. The far-call cells carry it verbatim (the Ord48 field family
/// swaps/clears AT the address; the sub-object slots carry the
/// dereferenced value — the two renderings, PO1D87 address form vs
/// PQ0E6E `TBL()` form, are both ported).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct FieldAddr {
    pub obj: Far,
    pub off: u16,
}

impl FieldAddr {
    /// The C's bare `this_` (the object base).
    pub fn of(obj: Far) -> FieldAddr {
        FieldAddr { obj, off: 0 }
    }

    /// A FOREIGN pointer value ridden as an address (the C's
    /// `(char far *)lst + 0` form — the port never slots it; see the
    /// module law's pointer-fields note).
    pub fn far_ptr(p: FarPtr) -> FieldAddr {
        FieldAddr { obj: p.0, off: 0 }
    }

    /// `(char far *)this_ + off` — the BCC add form (u16 off wrap). The
    /// name carries the C's address-arithmetic verb.
    #[allow(clippy::should_implement_trait)]
    pub fn add(self, off: u16) -> FieldAddr {
        FieldAddr { obj: self.obj, off: self.off.wrapping_add(off) }
    }
}

/// THE WORLD OBJECT: the 0x100-byte store PP0334 fn3 news. A flat word
/// array so every C address expression lands verbatim:
///
/// | offset | field (C evidence) |
/// |---|---|
/// | +0x00 | the vt word (ctor 0x2378, dtor reset 0x2380) |
/// | +0x08 | the LONG document handle `h` (fn7 `[this+8]`; fn8+ `TBL(this,8)`) |
/// | +0x14 | the register-sweep source word (fn8: rides all 12 ladder slots) |
/// | +0x16 | the sync flag (fn8: `== 1` → `Ord42Sync2` 0x0fe2) |
/// | +0x18/0x1c/0x20/0x24/0x28/0x2c/0x30 | the sub-object far slots (ord16/37/4/17/29/47/54; the fn8 ladder + fn34 reset walk) |
/// | +0x34 | the farm cells `this->[si*2+0x34]` (the fn34 reset clears 0x40) |
/// | +0x10..0xfe | the ctor's sub-object chain — round 83 (the ctor3
///   0x0334-0x06c6 decode): the chain is the New+ctor ladder, the
///   sub-ctors seg29:0x25c / seg47:0x25c / seg54:0x25c (@0x05ae/
///   0x0605/0x065d) with New sizes 0xea/0xaf (0x05d8/0x062f) — the
///   +0x25c ctor family per band; the render's ord-name list retires |
///
/// Round 83: the C object is the ctor3 `New(0xb4)` block (0x0358) —
/// the farm's 0x40 words at +0x34 end exactly at +0xb4; reads past
/// +0xb4 are outside the C object (the port's wider backing is
/// address-space padding, not C cells — the "[VERIFY] heap
/// neighbourhood" row closes).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct World(pub [u16; 0x80]);

impl Default for World {
    fn default() -> Self {
        World([0; 0x80])
    }
}

impl World {
    /// The C's word read at a byte offset (the -Z- form re-les `this`
    /// per access — every accessor below is an independent read).
    pub fn word(&self, off: u16) -> u16 {
        self.0[(off.wrapping_div(2) & 0x7f) as usize]
    }

    pub fn set_word(&mut self, off: u16, v: u16) {
        self.0[(off.wrapping_div(2) & 0x7f) as usize] = v;
    }

    /// The C's LONG read (two packed words, little-endian).
    pub fn dword(&self, off: u16) -> u32 {
        (self.word(off) as u32) | ((self.word(off.wrapping_add(2)) as u32) << 16)
    }

    /// The C's `TBL(this_, off)` — the far-ptr slot read (the modeled
    /// value is the port-heap handle of the sub-object the C's seg:off
    /// pointed at).
    pub fn tbl(&self, off: u16) -> Far {
        self.dword(off)
    }

    pub fn set_tbl(&mut self, off: u16, p: Far) {
        self.set_word(off, p as u16);
        self.set_word(off.wrapping_add(2), (p >> 16) as u16);
    }

    /// +0x00 — the vt word (ctor 0x2378 / dtor reset 0x2380).
    pub fn vt(&self) -> u16 {
        self.word(0)
    }

    /// +0x08 — the document handle, carried as the packed LONG the C
    /// reads (fn7 `*(LONG far *)((char far *)this_ + 8)`).
    pub fn h(&self) -> FarPtr {
        FarPtr(self.dword(8))
    }

    /// +0x14 — the register-sweep source word (fn8).
    pub fn w14(&self) -> u16 {
        self.word(0x14)
    }

    /// +0x16 — the sync flag (fn8 `== 1` arm).
    pub fn sync(&self) -> u16 {
        self.word(0x16)
    }

    /// The farm cell `this->[si*2+0x34]` (the `FARMCELL` macro; the
    /// address arithmetic wraps u16 exactly as the C's `mul`/`add`).
    pub fn cell(&self, si: u16) -> u16 {
        self.word(si.wrapping_mul(2).wrapping_add(CELL_BASE))
    }

    pub fn set_cell(&mut self, si: u16, v: u16) {
        let off = si.wrapping_mul(2).wrapping_add(CELL_BASE);
        self.set_word(off, v);
    }

    /// The farm law "every call result rides += ax" (u16 wrap).
    pub fn add_cell(&mut self, si: u16, ax: u16) {
        let off = si.wrapping_mul(2).wrapping_add(CELL_BASE);
        let v = self.word(off).wrapping_add(ax);
        self.set_word(off, v);
    }
}

/// The 0x100-byte world object's own vtable stamps (moved with the
/// type — PP0334 fn3 0x034a/0x0372 law).
pub const WORLD_VT: u16 = 0x2378;

/// The world vtable RESET word (PP0334 fn4: "vt reset (0x2380)").
pub const WORLD_VT_RESET: u16 = 0x2380;

/// PP0334's world size: `New(0x100)` 0x034a — "~20 sub-objects at
/// +0x10..0xfe" in the header's ctor law.
pub const WORLD_SIZE: u16 = 0x100;

/// The farm-cell base: `FARMCELL(this_, si)` =
/// `*(WORD far *)((char far *)this_ + si*2 + 0x34)` (PQ0E6E macro).
pub const CELL_BASE: u16 = 0x34;

/// The C's LONG/WORD-halves split at the far-call cell: the C's
/// `*(WORD far *)&a` (low half) — the owner-shapes class-4 law (fn18).
pub fn lo(a: u32) -> u16 {
    a as u16
}

/// The C's `((WORD far *)&a)[1]` (high half).
pub fn hi(a: u32) -> u16 {
    (a >> 16) as u16
}

/// The dispatched world slot, mutable (the C's -Z- form re-les `this`
/// per access — every accessor call is an independent re-read). A
/// missing slot is a port bug: every handler runs on the object it was
/// dispatched with.
pub fn world(heap: &mut Heap, this: Far) -> &mut World {
    heap.world_mut(this).expect("the dispatched world slot")
}

/// The read arm of the same law.
pub fn world_ref(heap: &Heap, this: Far) -> &World {
    heap.world(this).expect("the dispatched world slot")
}

// ---------------------------------------------------------------------------
// The band's own objects: the 0xa6 ord37 world (byte-grained — the C
// mixes BYTE/WORD/LONG writes: the +0x95 flag byte, the rsrc +0xe
// byte at 0x48), the 0xb2 world-info and its 0x2e freshobj.
// ---------------------------------------------------------------------------

/// The ord37 world object (LE0280 fn6 `FarAlloc(0xa6)`). BYTE store so
/// the C's mixed-width writes land verbatim:
///
/// | offset | field (LE0280 header evidence) |
/// |---|---|
/// | +0x00/+0x02 | the stamp pair (0x2089 tag / 0x2081 FX) |
/// | +0x04 | the LONG the Fwd50 relay rides (`Op50_1388([+4], a)`) |
/// | +0x08 | the far HANDLE slot (Measure3/Rebuild/HitTest/SumSel* ride it) |
/// | +0x0c/+0x0e/+0x10/+0x12 | the dims/pos words (the ctor rects, the move += arms, the corner rec) |
/// | +0x14 | the mode word (the ==1/==2/==3 dispatch gates) |
/// | +0x16 | the ==3 gate word (DoMode's ArmTl arm) |
/// | +0x18 | the thing DynArray (ArrCtor38; Fetch24/OrdPut5 ride its ADDRESS) |
/// | +0x1c | the count dword (every walk's bound) |
/// | +0x28 | the Rsrc36 sub-object (RsrcCtor36/RsrcDtor36; its +0xc/+0xe = 0x34/0x36) |
/// | +0x3a | the rsrc sub-object (Op12_1c58; its +8 = 0x42, its +0xe = 0x48) |
/// | +0x42/+0x44 | the vt-handle pair (apiSlot50/68/78/40/24/2c/2bc/70 ride +0x42) |
/// | +0x49/+0x6f/+0x51/+0x77 | the sub-object slots (Op21_049a/04f4, Pair34B3f/Pair3443f) |
/// | +0x95 | the sel flag BYTE (Sel95Clr/Set, Op11_1127/0f68's flag arg) |
/// | +0x96 | the selected-thing LONG (ThingSetPos's pair compare/store) |
/// | +0x98 | the Op11_1127/0f68 `w` word |
/// | +0x9a | the palette-band word (SetBand/WalkAll's `!= 1` gate) |
/// | +0x9c/+0x9d | the tl shown/armed BYTES (ShowTl/HideTl/ArmTl) |
/// | +0x9e..0xa4 | the four corner words (the ctor's +0x12/+0x10-derived pair, Op11_025c's src) |
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct World37(pub [u8; SZ_WORLD37 as usize]);

/// BYTE-store addressing (shared by [`World37`]/[`WorldInfo`]/
/// [`FreshRec`]): offsets wrap modulo the object size (the absorbed
/// [`World`] wrap law, byte-grained).
fn bs_idx(n: usize, off: u16) -> usize {
    (off as usize) % n
}

fn bs_byte(s: &[u8], off: u16) -> u8 {
    s[bs_idx(s.len(), off)]
}

fn bs_set_byte(s: &mut [u8], off: u16, v: u8) {
    let i = bs_idx(s.len(), off);
    s[i] = v;
}

fn bs_word(s: &[u8], off: u16) -> u16 {
    u16::from_le_bytes([bs_byte(s, off), bs_byte(s, off.wrapping_add(1))])
}

fn bs_set_word(s: &mut [u8], off: u16, v: u16) {
    let b = v.to_le_bytes();
    bs_set_byte(s, off, b[0]);
    bs_set_byte(s, off.wrapping_add(1), b[1]);
}

fn bs_dword(s: &[u8], off: u16) -> u32 {
    (bs_word(s, off) as u32) | ((bs_word(s, off.wrapping_add(2)) as u32) << 16)
}

fn bs_set_dword(s: &mut [u8], off: u16, v: u32) {
    bs_set_word(s, off, v as u16);
    bs_set_word(s, off.wrapping_add(2), (v >> 16) as u16);
}

macro_rules! byte_store {
    ($t:ident, $len:expr) => {
        impl $t {
            pub fn byte(&self, off: u16) -> u8 {
                bs_byte(&self.0, off)
            }
            pub fn set_byte(&mut self, off: u16, v: u8) {
                bs_set_byte(&mut self.0, off, v);
            }
            pub fn word(&self, off: u16) -> u16 {
                bs_word(&self.0, off)
            }
            pub fn set_word(&mut self, off: u16, v: u16) {
                bs_set_word(&mut self.0, off, v);
            }
            pub fn dword(&self, off: u16) -> u32 {
                bs_dword(&self.0, off)
            }
            pub fn set_dword(&mut self, off: u16, v: u32) {
                bs_set_dword(&mut self.0, off, v);
            }
            /// The `*(void far * far *)` far-slot read (the packed value;
            /// fields the port must DEREF carry heap handles — see the
            /// module law).
            pub fn far_slot(&self, off: u16) -> FarPtr {
                FarPtr(self.dword(off))
            }
            pub fn set_far_slot(&mut self, off: u16, p: FarPtr) {
                self.set_dword(off, p.0);
            }
        }
        impl Default for $t {
            fn default() -> Self {
                $t([0; $len])
            }
        }
    };
}

byte_store!(World37, SZ_WORLD37 as usize);
byte_store!(WorldInfo, SZ_ORD49_B2 as usize);
byte_store!(FreshRec, SZ_FRESH_2E as usize);

/// The ord49 world-info object (PM0280 fn8 `New(0xb2)`) — field map
/// pinned by the builder/loader/dtor renders:
///
/// | offset | field |
/// |---|---|
/// | +0x00/+0x02 | the vt pair (0x103c / 0 fx ord49:0x1034) |
/// | +0x08 | the Ord7Load key word (fn10 0x0a66; the freshobj +0x24 copy) |
/// | +0x0e | Xfer34 target 1 |
/// | +0x12/+0x16 | the name dword + its string slot (AllocCopy row 1) |
/// | +0x22 | TextListInit34 target 1 (its +0x26/+0x2a = AllocCopy row 2's len/src) |
/// | +0x32..0x44 | the ten Ord7Get words (the builder clears; the loader fills 0x32..0x3c then 0x3e..0x44) |
/// | +0x46/+0x6a/+0x8e | TextListInit34 targets 2-4 |
/// | +0x56/+0x5a | the Ord7Pair2 pairs (-1L seeds) |
/// | +0x5e/+0x62/+0x66 | the Ord7Pair2 LONGs |
/// | +0x7a/+0x7e | pairs (-1L seeds); +0x82/+0x86/+0x8a LONGs |
/// | +0x9e/+0xa2 | pairs (-1L seeds); +0xa6/+0xaa/+0xae LONGs |
/// | +0x1e | the freshobj slot (the port carries the heap HANDLE) |
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct WorldInfo(pub [u8; SZ_ORD49_B2 as usize]);

/// The ord49 freshobj (PM0280 fn10 `New(0x2e)`): the two AllocCopy
/// far-slot rows (+0/+4), the clears (+8/+0xc/+0x18) and the field
/// copy block (+0x10..+0x2c) — the loader render's law.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct FreshRec(pub [u8; SZ_FRESH_2E as usize]);

/// The DGROUP cells the three bands own (the FormsDgroup field law).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct WorldDgroup {
    /// The seven thing globals 0x5068/0x506c/0x5070/0x5074/0x5078/
    /// 0x507c/0x5080 (SC025C's arm mapping: 0x5068 'ACTR', 0x506c
    /// 'ACTN', 0x5070 'EXPR', 0x5074 'POSE', 0x5078 'SCNE', 0x507c
    /// 'ROLE', 0x5080 'HBBY' — the names are offsets, not tags).
    pub thing_globals: [FarPtr; 7],
    /// The gWorld cell [0x5084] (LE0280 fn6 0x03cc / fn56 0x1e04).
    pub g_world: FarPtr,
    /// The gizmo dwords [0x26f0]/[0x26f4] (LL1472 fn38/fn39).
    pub gizmo_26f0: u32,
    pub gizmo_26f4: u32,
    /// The catalog cell [0x2106] — the ACTOR BAND'S BUILD_TAG CELL
    /// (actor.rs `Machine::build_tag` reads its low word; KS1019
    /// 0x1075 / KX1B5B 0x1c55 test `== 0x2c`, which is exactly the
    /// branch-A value [`build_world_catalog`] stores).
    pub catalog_ofs: u32,
}

impl WorldDgroup {
    /// `G0`..`G6` by index (the WD05F9/WS0995 arm loops are rendered
    /// as seven literal arms over these).
    pub fn g(&self, i: usize) -> FarPtr {
        self.thing_globals[i]
    }
}

// ---------------------------------------------------------------------------
// The WorldSys trait — the C's extern table (the three bands' foreign
// surfaces + the APIVTBL slot family). Every method cites the seg:fn
// the C calls; contracts are exactly what the call sites pin.
// ---------------------------------------------------------------------------
#[allow(clippy::too_many_arguments)]
pub trait WorldSys {
    // -- seg1: the far heap (New/FarAlloc = 0x402a, Delete1/FarFree =
    //    0x3f8a — the 0x1180 band's `New`/`Delete1` are the same pair).
    /// `FarAlloc(cb)` / `New(cb)` (seg1:0x402a add sp,2) — `None` models
    /// the 0:0 return; every C null arm rides.
    fn far_alloc(&mut self, heap: &mut Heap, cb: u16) -> Option<Far>;
    /// `FarFree(p)` / `Delete1(p)` (seg1:0x3f8a add sp,4). Recording
    /// only — the modeled release is the caller's `heap.free` for slots
    /// the port owns.
    fn far_free(&mut self, p: Far);

    // -- seg29/seg55: the assert + EH faces --------------------------------
    /// `ErrAssert29(cell)` (seg29:0x1a6d add sp,4).
    fn err_assert29(&mut self, cell: u16);
    /// `EhInit55()` (seg55:0x0000, LE0280 fn6 0x0299 — register args
    /// ax = ord37:0x0000, bx = ord37:0x026a).
    fn eh_init55(&mut self);
    /// `TrioReg55()` (seg55:0x0000 — PM0280 fn3 0x0283 cell 0x2e24;
    /// PN1094 fn26 0x175d cell 0x2e48).
    fn trio_reg55(&mut self);
    /// `VtArr4(arr)` (LE0280 fn7 0x0631 — the es:[bx+0x18]->+4
    /// vt-in-object call; the arg is the far-slot VALUE at w+0x18).
    fn vt_arr4(&mut self, arr: FarPtr);

    // -- foreign far-field reads (the deref-through-arg law) ---------------
    /// `*(WORD far *)p` — SetBand's `e->[6]->[0x2a]/[0x2c]`, SPCore's
    /// `pair->[0]`, LP1E0F's `[lst+4]`.
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16;
    /// `*(LONG far *)p` — SumRanges' assert, FindBy95's `[item+0x95]`,
    /// ShowThing's `e+4`, PN1094 fn29's `[rec+8]`.
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32;
    /// `*(void far * far *)p` — SetBand's `e+6` slot, ShowThing's
    /// `e+8`, the fn17 pair reads.
    fn read_ptr_field(&mut self, p: FarPtr, off: u16) -> FarPtr;

    // -- seg24/seg40/seg5: the array + handle fetchers ---------------------
    /// `Fetch24(arr, idx)` (seg24:0x0ec1 add sp,8) — the indexed fetch.
    fn fetch24(&mut self, arr: FieldAddr, idx: i32) -> FarPtr;
    /// `Fetch24x(arr, idx)` (seg24:0x0f0e RG0F0E add sp,8 — "the add
    /// slot reused as the indexed fetch in this render"; FindBy95 +
    /// SumSelList ride it).
    fn fetch24x(&mut self, arr: FieldAddr, idx: i32) -> FarPtr;
    /// `Fetch40C72(handle)` (seg40:0x0c72 add sp,4 — dx:ax).
    fn fetch40_c72(&mut self, handle: FarPtr) -> FarPtr;
    /// `Fetch40Cad(handle)` (seg40:0x0cad add sp,4 — dx:ax).
    fn fetch40_cad(&mut self, handle: FarPtr) -> FarPtr;
    /// `OrdPut5(lst, key)` (seg5:0x095b add sp,8) — the clone push.
    fn ord_put5(&mut self, lst: FieldAddr, key: Far);

    // -- seg48: the world base family --------------------------------------
    /// `Op48_1c38(w, x, y, wd, h, id, flag)` (seg48:0x1c38 add sp,0x10).
    fn op48_1c38(&mut self, w: Far, x: u16, y: u16, wd: u16, h: u16, id: u16, flag: u16);
    /// `Op48_1cd0(w, a)` (seg48:0x1cd0 add sp,6 — the w-release).
    fn op48_1cd0(&mut self, w: Far, a: u16);
    /// `Op48_1d29(w, a)` (seg48:0x1d29 add sp,8 — fwd12's target; the
    /// TWIN ord28@0xdd = ord33@0xdd = ord38@0x84 41-B accessor law).
    fn op48_1d29(&mut self, w: Far, a: u16);
    /// `Op48_1d4a(w)` (seg48:0x1d4a add sp,4 — the clear).
    fn op48_1d4a(&mut self, w: Far);
    /// `Op48_1d80(w, mode)` (seg48:0x1d80 add sp,6 — DoMode's head).
    fn op48_1d80(&mut self, w: Far, mode: u16);

    // -- seg38/seg36: the DynArray + resource sub-object families ----------
    /// `ArrCtor38(arr)` (seg38:0x02e2 add sp,4).
    fn arr_ctor38(&mut self, arr: FieldAddr);
    /// `ArrDtor38(arr, flag)` (seg38:0x0235 add sp,6).
    fn arr_dtor38(&mut self, arr: FieldAddr, flag: u16);
    /// `RsrcCtor36(zero, zero2, w, r)` (seg36:0x0536 LD0536 add sp,0xc).
    fn rsrc_ctor36(&mut self, zero: FarPtr, zero2: FarPtr, w: Far, r: FieldAddr);
    /// `RsrcDtor36(r, flag)` (seg36:0x05bd LD0536 add sp,6).
    fn rsrc_dtor36(&mut self, r: FieldAddr, flag: u16);
    /// `RsrcReload36(r, mode)` (seg36:0x0638 LD0536 add sp,6).
    fn rsrc_reload36(&mut self, r: FieldAddr, mode: u16);
    /// `RsrcSetRes36(r, x, y)` (seg36:0x0691 LD0536 add sp,8).
    fn rsrc_set_res36(&mut self, r: FieldAddr, x: u16, y: u16);

    // -- seg12: the rsrc-op family ------------------------------------------
    /// `Op12_1c58(zero, zero2, w, r)` (seg12:0x1c58 add sp,0xc).
    fn op12_1c58(&mut self, zero: FarPtr, zero2: FarPtr, w: Far, r: FieldAddr);
    /// `Op12_1d01(r, flag)` (seg12:0x1d01 add sp,6).
    fn op12_1d01(&mut self, r: FieldAddr, flag: u16);
    /// `Op12_1217(a, b, c)` (seg12:0x1217 add sp,6 — ThingSetName's head).
    fn op12_1217(&mut self, a: u16, b: u16, c: u16);
    /// `Op12_1e34(r)` (seg12:0x1e34 add sp,4 — ShowTl's tail).
    fn op12_1e34(&mut self, r: FieldAddr);
    /// `Op12_1ea6(r)` (seg12:0x1ea6 add sp,4 — HideTl's tail).
    fn op12_1ea6(&mut self, r: FieldAddr);

    // -- seg21: the sub-object op family ------------------------------------
    /// `Op21_025c(a, b, c, d, e, w, at)` (seg21:0x025c add sp,0x12 —
    /// the rect pair builder).
    fn op21_025c(
        &mut self,
        a: u16,
        b: u16,
        c: u16,
        d: u16,
        e: u16,
        w: Far,
        at: FieldAddr,
    );
    /// `Op21_02f7(sub, flag)` (seg21:0x02f7 add sp,6).
    fn op21_02f7(&mut self, sub: FieldAddr, flag: u16);
    /// `Op21_049a(sub)` (seg21:0x049a add sp,4 — the hide arm).
    fn op21_049a(&mut self, sub: FieldAddr);
    /// `Op21_04f4(sub)` (seg21:0x04f4 add sp,4 — the show arm).
    fn op21_04f4(&mut self, sub: FieldAddr);
    /// `Op21_060a()` (seg21:0x060a — the no-arg lcall).
    fn op21_060a(&mut self);

    // -- seg34: the pair/JF family ------------------------------------------
    /// `JF0964(fl, rec, sub)` (seg34:0x0964 add sp,0xa).
    fn jf0964(&mut self, fl: u16, rec: &[u16; 10], sub: FieldAddr);
    /// `Pair34B3f(sub, dx, dy)` (seg34:0x0b3f add sp,8).
    fn pair34_b3f(&mut self, sub: FieldAddr, dx: u16, dy: u16);
    /// `Pair3443f(sub, handle)` (seg34:0x043f add sp,8).
    fn pair3443f(&mut self, sub: FieldAddr, handle: FarPtr);
    /// `Pair3443fS(sub, str)` (seg34:0x043f add sp,8 — the string-arg
    /// form of the same fn).
    fn pair3443f_s(&mut self, sub: FieldAddr, str: FarPtr);

    // -- seg11: the thing-op swarm ------------------------------------------
    /// `Op11_025c(srcpair, w, clone)` (seg11:0x025c add sp,0xc — the
    /// clone copy; the src pair is w+0x9e's address).
    fn op11_025c(&mut self, srcpair: FieldAddr, w: Far, clone: Far);
    /// `Op11_098f(a, item, idx, w)` (seg11:0x098f add sp,0xa) — the far
    /// args ride: word casts as `FarPtr(v as u32)` (the BCC `(void far
    /// *)(unsigned)` = 0:v form), full pointers as their own value.
    fn op11_098f(&mut self, a: FarPtr, item: FarPtr, idx: i32, w: u16) -> u16;
    /// `Op11_1dad(item)` (seg11:0x1dad add sp,4 — ResetGizmo's walk).
    fn op11_1dad(&mut self, item: FarPtr);
    /// `Op11_1c91(item)` (seg11:0x1c91 add sp,4 — ShowTl's 23 loop).
    fn op11_1c91(&mut self, item: FarPtr);
    /// `Op11_1d14(item)` (seg11:0x1d14 add sp,4 — HideTl's 23 loop).
    fn op11_1d14(&mut self, item: FarPtr);
    /// `Op11_0aeb(item, dx, dy)` (seg11:0x0aeb add sp,8 — the move walk).
    fn op11_0aeb(&mut self, item: FarPtr, dx: u16, dy: u16);
    /// `Op11_2567(item, rec)` (seg11:0x2567 add sp,8 — the corner rec).
    fn op11_2567(&mut self, item: FarPtr, rec: &[u16; 4]);
    /// `Op11_1127(flag, dy, w, key)` (seg11:0x1127 add sp,8 — the
    /// deselect arm).
    fn op11_1127(&mut self, flag: u16, dy: u16, w: u16, key: u32);
    /// `Op11_0f68(flag, dy, key)` (seg11:0x0f68 add sp,8 — the select arm).
    fn op11_0f68(&mut self, flag: u16, dy: u16, key: u32);
    /// `Op11_0eb8(a, b, key)` (seg11:0x0eb8 add sp,0xa — ThingGet).
    fn op11_0eb8(&mut self, a: u16, b: u16, key: u32) -> u16;
    /// `Op11_0d78(key, a, b, c)` (seg11:0x0d78 add sp,0xa — ThingSetSel).
    fn op11_0d78(&mut self, key: u32, a: u16, b: u16, c: u16) -> u16;
    /// `Op11_2248(key)` (seg11:0x2248 add sp,4 — ThingSetName's tail).
    fn op11_2248(&mut self, key: u32);
    /// `Op11_161d(key, a)` (seg11:0x161d add sp,6 — ThingGetW1).
    fn op11_161d(&mut self, key: u32, a: u16) -> u16;
    /// `Op11_15c0(key, a)` (seg11:0x15c0 add sp,6 — ThingGetW2).
    fn op11_15c0(&mut self, key: u32, a: u16) -> u16;
    /// `Op11_121b(key, a, b)` (seg11:0x121b add sp,0xa — ThingGetW3).
    fn op11_121b(&mut self, key: u32, a: u16, b: u16) -> u16;
    /// `Op11_13db(key, a, b, c, d)` (seg11:0x13db add sp,0xe — the
    /// 7-word form, ThingGetW4).
    fn op11_13db(&mut self, key: u32, a: u16, b: u16, c: u16, d: u16) -> u16;
    /// `Op11_14f3(key, a, b)` (seg11:0x14f3 add sp,8 — ThingGetW5).
    fn op11_14f3(&mut self, key: u32, a: u16, b: u16) -> u16;
    /// `Op11_2882(key, rec)` (seg11:0x2882 add sp,8 — the screen-mapping
    /// record op; the rec arg is the C's `(void far *)0` null at every
    /// rendered site).
    fn op11_2882(&mut self, key: u32, rec: FarPtr);
    /// `Op11_2855(key)` (seg11:0x2855 add sp,4 — dx:ax).
    fn op11_2855(&mut self, key: u32) -> FarPtr;
    /// `Op11_2933(key)` (seg11:0x2933 add sp,4).
    fn op11_2933(&mut self, key: u32) -> u16;
    /// `Op11_0bca(key, a, b, c)` (seg11:0x0bca add sp,0xa — ThingCall).
    fn op11_0bca(&mut self, key: u32, a: u16, b: u16, c: u16) -> u16;
    /// `Op11_1ea4(item)` (seg11:0x1ea4 add sp,4 — ShowAll's walk).
    fn op11_1ea4(&mut self, item: FarPtr);
    /// `Op11_1fa7(item, mode)` (seg11:0x1fa7 add sp,6 — DoMode's walk).
    fn op11_1fa7(&mut self, item: FarPtr, mode: u16);

    // -- seg43/seg40/seg50: the handle-op relays ---------------------------
    /// `F43_0362(h, a, b, c)` (seg43:0x0362 add sp,0xa).
    fn f43_0362(&mut self, h: FarPtr, a: u16, b: u16, c: u16);
    /// `F43_071a(h, a, b)` (seg43:0x071a add sp,8).
    fn f43_071a(&mut self, h: FarPtr, a: u16, b: u16);
    /// `F43_03c4(h, a, b, c)` (seg43:0x03c4 add sp,0xc).
    fn f43_03c4(&mut self, h: FarPtr, a: u16, b: u16, c: u16);
    /// `Op40_1c09(h, a, b)` (seg40:0x1c09 add sp,8).
    fn op40_1c09(&mut self, h: FarPtr, a: u16, b: u16);
    /// `Op40_1bb0(h, a, b, c)` (seg40:0x1bb0 add sp,0xc).
    fn op40_1bb0(&mut self, h: FarPtr, a: u16, b: u16, c: u16);
    /// `Op40_1c34(h, a, b, c)` (seg40:0x1c34 add sp,0xc).
    fn op40_1c34(&mut self, h: FarPtr, a: u16, b: u16, c: u16);
    /// `Op50_1388(key, a)` (seg50:0x1388 add sp,6 — the +4 relay).
    fn op50_1388(&mut self, key: u32, a: u16);

    // -- the [0x4f0c] APIVTBL slots (the RR0727 law) ------------------------
    /// slot +0x50 (LE0280 fn6 0x03c1 add sp,6).
    fn api_slot50(&mut self, pair: FarPtr);
    /// slot +0x68 (LE0280 fn6 0x055e/0x0574/0x058a add sp,4).
    fn api_slot68(&mut self, pair: FarPtr);
    /// slot +0x70 (LO1ACE fn52/fn53 0x1c76 add sp,4).
    fn api_slot70(&mut self, pair: FarPtr);
    /// slot +0x138 (LE0280 fn6 0x0432 add sp,8 — the staged record).
    fn api_slot138(&mut self, str: FarPtr, rec: &[u16; 10]);
    /// slot +0x34 (LF06C5 fn9 0x081d/0x0972, LO1ACE fn51 0x1b81 —
    /// add sp,6; the arg is the rsrc's own +8 far slot).
    fn api_slot34(&mut self, handle: FarPtr, a: u16, b: u16);
    /// slot +0x78 (LF06C5 fn9 0x08d6/0x08fb add sp,4).
    fn api_slot78(&mut self, pair: FarPtr, a: u16);
    /// slot +0x40 (LH0C34 fn16 0x0ca5 add sp,8).
    fn api_slot40(&mut self, a: u16, b: u16, pair: FarPtr);
    /// slot +0x24 (LM1814 fn43 0x18c8 add sp,6).
    fn api_slot24(&mut self, idx: u16, pair: FarPtr);
    /// slot +0x2c (LM1814 fn45 0x193f add sp,0xa).
    fn api_slot2c(&mut self, a: u16, str: FarPtr, pair: FarPtr);
    /// slot +0x2bc (LM1814 fn46 0x1972 add sp,0xc — the 6-word push
    /// block; the self-segment fn-pointer args ride the literals).
    fn api_slot2bc(&mut self, a: u16, fnptr: FarPtr, tbl: FarPtr, b: u16, zero: u16, one: u16);
    /// slot +0x14 (LO1ACE fn56 0x1e04 add sp,0xa — the gWorld hop).
    fn api_slot14(&mut self, w: FarPtr, zero: u16, arg: Far);
    /// slot +0xf0 (LF06C5 fn9 0x092e add sp,2).
    fn api_slot_f0(&mut self, a: u16);
    /// slot +0xf4 (LF06C5 fn9 0x093b add sp,2).
    fn api_slot_f4(&mut self, a: u16);
    /// slot +0xfc (LF06C5 fn9 0x08e2/0x0921 add sp,4).
    fn api_slot_fc(&mut self, a: u16);
    /// slot +0x100 (LF06C5 fn9 0x0861/0x087a/0x0890/0x0907 add sp,4).
    fn api_slot100(&mut self, a: u16, b: u16);

    // -- the Z-trio's seg34 MenuEntry externs (ZX0048/ZC0048; the
    //    core.rs GA0048 twin law) ------------------------------------------
    /// `EntryInit10` as the MenuEntry CTOR (seg34:0x0fa8 — `MenuEntry
    /// obj(src)`).
    fn entry_init10_ctor(&mut self, obj: &mut MenuEntry, src: FarPtr);
    /// `EntryQuery(obj, key)` (seg34:0x1486 — the chained value feeds
    /// EntryInit10).
    fn entry_query(&mut self, obj: &MenuEntry, key: FarPtr) -> FarPtr;
    /// `EntryInit10(node, entry)` (seg34:0x0fa8 — the node fill).
    fn entry_init10(&mut self, node: FarPtr, entry: FarPtr);
    /// `EntryRelease(obj, flag)` (seg34:0x0f3c — the dtor, (this, 2)).
    fn entry_release(&mut self, obj: &mut MenuEntry, flag: u16);
    /// `TextListInit(buf, src)` (seg34:0x0e42 — the List twin's hoisted
    /// source).
    fn text_list_init(&mut self, obj: &mut MenuEntry, src: Option<FarPtr>) -> FarPtr;

    // -- band 0x10f0 (SC025C/SD03B7/SI04C1/WD05F9/WS0995) -------------------
    /// `farReport4(msg)` (SC025C 0x0295-0x029e — the (ds:0x210a) cell;
    /// add sp,4).
    fn far_report4(&mut self, cell: u16);
    /// `thingHelper8(a1, a2)` (SC025C 0x034b-0x035f → **seg5:0x95b**,
    /// fixup @0x035c; `add sp,8`; round 83): p1 = the cell dword
    /// (copied to [bp-0xe..-0xa] first), p2 = the ss:&[bp-6] result
    /// cell — the "exact p1/p2 split" [VERIFY] closes on the pushes
    /// ([bp-0xc],[bp-0xe] then [bp-4],[bp-6]).
    fn thing_helper8(&mut self, cell: Far, ret: FarPtr) -> u16;
    /// the [0x4f0c]+0x4a8 dispatch slot (SC025C 0x031f-0x0336 and the
    /// byte-real doubled dispatch 0x0369-0x0381; callee pops 0xe).
    fn api4a8(&mut self, a2: u16, a3: u16, a4: u16, a5: u16, a6: u16, tag: i32) -> u16;
    /// `ObjVt4(g)` (WD05F9 0x061e-0x0628 — the g->vt[+4] far call, the
    /// obj is its own single arg).
    fn obj_vt4(&mut self, g: FarPtr) -> FarPtr;
    /// `ObjVt0(obj, three)` (WD05F9 0x065c-0x066c — the g->vt[0] far
    /// call with the constant 3).
    fn obj_vt0(&mut self, g: FarPtr, three: u16);
    /// `tallyHelper2(obj, zero)` (WD05F9 0x063b-0x0648 add sp,6 — the
    /// movzx'd result the caller adds to gInstCount).
    fn tally_helper2(&mut self, obj: FarPtr, zero: u16) -> u16;
    /// `regObj(obj)` (WS0995 0x09cb-0x09d6 add sp,4 — the create-arm
    /// register call).
    fn reg_obj(&mut self, obj: Far);
    /// `versionWordQuery(ofs)` (WS0995 0x0d2f-0x0d4c — the 0x27e
    /// lcall, add sp,4; the render's WORD takes the packed ax).
    fn version_word_query(&mut self, ofs: u16) -> u16;

    // -- band 0x1180 (PM0280/PN1094): the ord1/ord2/ord7/ord9/ord24/ord34/
    //    ord44/ord45/ord12/ord54/ord55 rollers ------------------------------
    /// `AllocCopy4080(cb)` (ord1:0x4080 add sp,2 — dx:ax).
    fn alloc_copy4080(&mut self, cb: u16) -> FarPtr;
    /// `CopyMem1(dst, src)` (ord1:0x0f26 add sp,8).
    fn copy_mem1(&mut self, dst: FarPtr, src: FarPtr);
    /// `TextListInit34(dst, src)` (ord34:0x0e42 add sp,8).
    fn text_list_init34(&mut self, dst: FieldAddr, src: FarPtr);
    /// `EntryRelease34(obj, flag)` (ord34:0x0f3c add sp,6).
    fn entry_release34(&mut self, obj: FieldAddr, flag: u16);
    /// `Xfer34(dst, src)` (ord34:0x10a6 add sp,8).
    fn xfer34(&mut self, dst: FieldAddr, src: FarPtr);
    /// `Ord2Pair(p, n)` (ord2:0x03c3).
    fn ord2_pair(&mut self, p: Far, n: FarPtr);
    /// `Ord2Relay(p)` (ord2:0x0d71).
    fn ord2_relay(&mut self, p: Far);
    /// `Ord2Tail(p)` (ord2:0x0ef8).
    fn ord2_tail(&mut self, p: Far);
    /// `Ord7Add(p)` (ord7:0x0ca8 add sp,4).
    fn ord7_add(&mut self, p: Far);
    /// `Ord7Rel(p, n)` (ord7:0x0d36 add sp,6).
    fn ord7_rel(&mut self, p: Far, n: u32);
    /// `Ord7Load(p, a, rec, z)` (ord7:0x0dcf add sp,0xc — the staged 0
    /// word is the TokenMenu FLAG-b family).
    fn ord7_load(&mut self, p: Far, a: u16, rec: FarPtr, z: u16);
    /// `Ord7Get(p)` (ord7:0x0e5e add sp,4 — ax).
    fn ord7_get(&mut self, p: Far) -> u16;
    /// `Ord7Pair(p)` (ord7:0x0f37 add sp,4 — dx:ax).
    fn ord7_pair(&mut self, p: Far) -> FarPtr;
    /// `Ord7Pair2(p)` (ord7:0x0ea1 add sp,4 — dx:ax, the shl/shrd
    /// LONG-pack reads).
    fn ord7_pair2(&mut self, p: Far) -> FarPtr;
    /// `Ord7Tail(p)` (ord7:0x0da3 add sp,4).
    fn ord7_tail(&mut self, p: Far);
    /// `Ord24Ins(a, b, item)` (ord24:0x07a5 add sp,0xa).
    fn ord24_ins(&mut self, a: u16, b: u16, item: Far);
    /// `Ord24Find(a, b)` (ord24:0x0727 add sp,0xa).
    fn ord24_find(&mut self, a: u16, b: u16) -> u16;
    /// `Ord9Init(p)` (ord9:0x09ac).
    fn ord9_init(&mut self, p: Far);
    /// `Ord9Rel(p)` (ord9:0x0a50).
    fn ord9_rel(&mut self, p: Far);
    /// `Ord9Pair(p)` (ord9:0x0ab8).
    fn ord9_pair(&mut self, p: Far);
    /// `Ord49Relay(p)` (ord49:0x16f1 — the fn23 vt-stamp call; the same
    /// span is the census's fn25 CHK twin).
    fn ord49_relay16f1(&mut self, p: Far);
    /// `Ord49Relay2(p)` (ord49:0x1a26).
    fn ord49_relay1a26(&mut self, p: Far);
    /// `StrLit1(dst, n, lit)` (ord1:0x2bdf add sp,0xc).
    fn str_lit1(&mut self, dst: FarPtr, n: i32, lit: FarPtr);
    /// `ErrFill54(err, a, b, c, d, e, f)` (ord54:0x0f2e — the 7-arg
    /// message compose).
    fn err_fill54(&mut self, err: FarPtr, a: i32, b: i32, c: i32, d: u16, e: i32, f: i32);
    /// `Throw55(err, id)` (ord55:0x18c9 — the 13-word frame).
    fn throw55(&mut self, err: FarPtr, id: i32);
    /// `StrCtor(dst, out, cell, n)` (ord1:0x2c65 — the ax the render's
    /// `si` rides).
    fn str_ctor(&mut self, dst: FarPtr, out: FarPtr, cell: FarPtr, n: i32) -> u16;
    /// `Ord12Get(cell)` (ord12:0x0641).
    fn ord12_get(&mut self, cell: FarPtr) -> u16;
    /// `Ord45GetA(h)` (ord45:0x0a40).
    fn ord45_get_a(&mut self, h: FarPtr);
    /// `Ord45GetB(h)` (ord45:0x0a1d).
    fn ord45_get_b(&mut self, h: FarPtr);
    /// `Ord44Vt(h)` (ord44:0x2cb2).
    fn ord44_vt(&mut self, h: FarPtr);
    /// `Ord44Vt2(h)` (ord44:0x2c81).
    fn ord44_vt2(&mut self, h: FarPtr);
}

// ---------------------------------------------------------------------------
// Band 0x1120 — the world segment (fns 6-59 + the Z-trio placement).
// ---------------------------------------------------------------------------

/// LE0280 fn6 `WorldCreate` @ 0x0280 (TRUE 878 B after the roll-6
/// retf-scan artifact fix): the EH init, the null→`FarAlloc(0xa6)` arm,
/// the Op48 base, the stamp pair, the ArrCtor/RsrcCtor/Op12 ctor trio,
/// the two Op21 rect arms, apiSlot50, the gWorld store, the staged
/// record's apiSlot138/JF0964/Sel48 pass, the corner pair, the 23-clone
/// loop (the −0x19 BATCH law), the three apiSlot68s, the flag sweep,
/// ShowTl and the +1.
#[allow(clippy::too_many_arguments)]
pub fn world_create(
    heap: &mut Heap,
    sys: &mut impl WorldSys,
    tally: &mut Tally,
    dg: &mut WorldDgroup,
    w_in: Far,
    x: u16,
    y: u16,
    wd: u16,
    h: u16,
    id: u16,
    flag: u16,
) -> Far {
    sys.eh_init55(); //                                    0x0299 ax=37:0 bx=37:0x26a
    let mut w = w_in;
    if w == 0 {
        //  0x029e
        match sys.far_alloc(heap, SZ_WORLD37) {
            //  0x02a9
            Some(p) => {
                w = p;
                heap.put(w, Obj::World37(Box::default()));
            }
            None => return 0, //                          0x02b8 FLAG je
        }
    }
    sys.op48_1c38(w, x, y, wd, h, id, flag); //           0x02d5
    {
        let o = heap.world37_mut(w).expect("the ord37 world slot");
        o.set_word(2, WORLD37_FX_2081); //                 0x02e3 FX ord37:0x2081
        o.set_word(0, WORLD37_TAG_2089); //                0x02e5 tag
    }
    sys.arr_ctor38(FieldAddr::of(w).add(0x18)); //        0x02f5
    sys.rsrc_ctor36(FarPtr::NULL, FarPtr::NULL, w, FieldAddr::of(w).add(0x28)); // 0x0311
    sys.op12_1c58(FarPtr::NULL, FarPtr::NULL, w, FieldAddr::of(w).add(0x3a)); // 0x032d
    // 0x036b / 0x03a9: the two Op21_025c rect arms — each call re-reads
    // the object's own words (the -Z- re-les law).
    let (w12, w10, wc) = {
        let o = heap.world37(w).expect("the ord37 world slot");
        (o.word(0x12), o.word(0x10), o.word(0xc))
    };
    sys.op21_025c(
        1,
        w12.wrapping_add(0x40),
        w10.wrapping_add(0x24),
        0x87,
        wc.wrapping_sub(0x48),
        w,
        FieldAddr::of(w).add(0x49),
    ); //                                                 0x036b
    let (w12, w10, wc) = {
        let o = heap.world37(w).expect("the ord37 world slot");
        (o.word(0x12), o.word(0x10), o.word(0xc))
    };
    sys.op21_025c(
        1,
        w12.wrapping_add(0x3c),
        w10.wrapping_add(0x22),
        0x87,
        wc.wrapping_sub(0x48),
        w,
        FieldAddr::of(w).add(0x6f),
    ); //                                                 0x03a9
    sys.api_slot50(heap.world37(w).expect("the ord37 world slot").far_slot(0x42)); // 0x03c1
    dg.g_world = FarPtr(w); //                      0x03cc
    let mut rec: [u16; 10] = [0, 0, 0, 0xffff, 0xffff, 0xffff, 0, 9, 0, 0]; // 0x03d0-0x0402
    sys.api_slot138(FarPtr(DG_CELL_26F8 as u32), &rec); // 0x0432
    rec[7] = 0x24; //                                      0x043a
    rec[8] = 0x2d; //                                      0x043f
    rec[9] = 1; //                                         0x0444
    sys.jf0964(0xf3ff, &rec, FieldAddr::of(w).add(0x49)); // 0x0460
    // 0x0467-0x0476: the rec+4/6/8 BYTE-offset word writes = words 2/3/4.
    rec[2] = 0xd900;
    rec[3] = 0xe700;
    rec[4] = 0x4100;
    sel48(sys, &rec, w); //                                0x0483
    {
        let o = heap.world37_mut(w).expect("the ord37 world slot");
        o.set_word(0x9e, o.word(0x12)); //                 0x0493
        o.set_word(0xa2, o.word(0x12).wrapping_add(o.word(0xe))); // 0x04a9
        o.set_word(0xa0, o.word(0x10)); //                 0x04b8
        o.set_word(0xa4, o.word(0x10).wrapping_add(o.word(0xc))); // 0x04ce
    }
    let mut clone: Far;
    for _si in 0..0x17u16 {
        //  0x04d5-0x054d the 23 loop
        clone = sys.far_alloc(heap, SZ_WORLD37).unwrap_or(0); // 0x04db
        if clone != 0 {
            //  0x04ea
            sys.op11_025c(FieldAddr::of(w).add(0x9e), w, clone); // 0x0508
            tally.0 -= 0x19; //                            0x050f the BATCH law
        }
        sys.ord_put5(FieldAddr::of(w).add(0x18), clone); // 0x0542 (the null arm pushes 0:0)
    }
    {
        let o = heap.world37_mut(w).expect("the ord37 world slot");
        sys.api_slot68(o.far_slot(0x42)); //               0x055e
        sys.api_slot68(o.far_slot(0x51)); //               0x0574
        sys.api_slot68(o.far_slot(0x77)); //               0x058a
        o.set_dword(0x96, 0); //                           0x0594
        o.set_word(0x9a, 1); //                            0x05a1
        o.set_byte(0x95, 1); //                            0x05ab
        o.set_byte(0x9c, 0); //                            0x05b4
        o.set_byte(0x9d, 0); //                            0x05bd
    }
    show_tl(heap, sys, w, 1); //                           0x05cd
    tally.0 += 1; //                                       0x05d3
    w //                                                   0x05e0 dx:ax
}

/// LE0280 fn7 `WorldDestroy` @ 0x05ee (215 B): the −1 FIRST, the stamp
/// pair, the vt-in-object call, the release ladder (0x6f, 0x49, 0x3a,
/// 0x28, 0x18), the Op48 release, then the flag&1 free.
pub fn world_destroy(heap: &mut Heap, sys: &mut impl WorldSys, tally: &mut Tally, w: Far, flag: u16) {
    let _keep = flag; // si
    tally.0 -= 1; //                                       0x0603
    if w != 0 {
        //  0x0609 FLAG je
        {
            let o = heap.world37_mut(w).expect("the ord37 world slot");
            o.set_word(2, WORLD37_FX_2081); //             0x0619 FX ord37:0x2081
            o.set_word(0, WORLD37_TAG_2089); //            0x061b
            let arr = o.far_slot(0x18);
            sys.vt_arr4(arr); //                           0x0631 the es:[bx+0x18]->+4 vt law
        }
        sys.op21_02f7(FieldAddr::of(w).add(0x6f), 2); //   0x0645
        sys.op21_02f7(FieldAddr::of(w).add(0x49), 2); //   0x0659
        sys.op12_1d01(FieldAddr::of(w).add(0x3a), 2); //   0x066d
        sys.rsrc_dtor36(FieldAddr::of(w).add(0x28), 2); // 0x0681
        sys.arr_dtor38(FieldAddr::of(w).add(0x18), 2); //  0x0695
        sys.op48_1cd0(w, 0); //                            0x06a5
        if flag & 1 != 0 {
            //  0x06ac
            sys.far_free(w); //                            0x06b9
            heap.free(w);
        }
    }
}

/// LF06C5 fn8 `SumRanges` @ 0x06c5 (250 B): the assert
/// (`lst->count > this->count` — SIGNED LONGs, ds:0x270d), then the two
/// si-loops (the second rides the w/h CROSSING verbatim).
pub fn sum_ranges(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, lst: FarPtr, w2: u16, h: u16) -> u16 {
    let mut di: u16 = 0; //                                0x06d9
    if (sys.read_dword_field(lst, 4) as i32) > heap.world37(w).expect("the ord37 world slot").dword(0x1c) as i32 {
        //  0x06e6
        sys.err_assert29(DG_270D); //                      0x06f1
    }
    let mut i: i32 = 0;
    while (sys.read_dword_field(lst, 4) as i32) > i {
        //  0x075b-0x0767 (the WORD count sign-extended)
        let item = sys.fetch24(FieldAddr::of(w).add(0x18), i); // 0x0714
        di = di.wrapping_add(sys.op11_098f(FarPtr(w2 as u32), item, i, h)); // 0x0751
        i += 1;
    }
    let mut i: i32 = 0;
    while (heap.world37(w).expect("the ord37 world slot").dword(0x1c) as i32) > i {
        //  0x07a6-0x07b2
        let item = sys.fetch24(FieldAddr::of(w).add(0x18), i); // 0x0782
        di = di.wrapping_add(sys.op11_098f(FarPtr(h as u32), item, 0, w2)); // 0x079c the w/h crossing
        i += 1;
    }
    di //                                                   0x07b4
}

/// LF06C5 fn9 `SetBand` @ 0x07bf (461 B) — the palette switch. The
/// e==0 default arm reloads the resource and clears the rsrc byte; the
/// palette arm re-reads `e->[6]->[0x2a]/[0x2c]` per access (the -Z-
/// re-les law) and stamps the apiSlot100/78/Fc/F0/F4 ladder.
pub fn set_band(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, e: FarPtr, cs: u16) -> u16 {
    let _ = cs; // [bp+0xe] the pushed-cs word
    let mut r: u16 = 0; //                                 [bp-4]
    if e.0 == 0 {
        //  0x07d7
        if heap.world37(w).expect("the ord37 world slot").word(0x9a) != 1 {
            //  0x07e1
            sys.rsrc_reload36(FieldAddr::of(w).add(0x28), 1); // 0x07f6
            // rsrc = this+0x3a (0x07fd-0x0809): its +8 = w+0x42, its
            // +0xe = w+0x48 (the C's sub-object address arithmetic).
            let handle = heap.world37(w).expect("the ord37 world slot").far_slot(0x3a + 8);
            sys.api_slot34(handle, 1, 0); //               0x081d
            heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x3a + 0xe, 0); // 0x0827
            heap.world37_mut(w).expect("the ord37 world slot").set_word(0x9a, 1); // 0x082f
        }
        return r; //                                       0x0836
    }
    let band = sys.read_ptr_field(e, 6);
    if heap.world37(w).expect("the ord37 world slot").word(0x9a) == sys.read_word_field(band, 0x2a) {
        return r; //                                       0x084c FLAG je
    }
    let band = sys.read_ptr_field(e, 6);
    let v2a = sys.read_word_field(band, 0x2a);
    sys.api_slot100(0, v2a); //                           0x0861
    let band = sys.read_ptr_field(e, 6);
    let v2c = sys.read_word_field(band, 0x2c);
    sys.api_slot100(0, v2c); //                           0x087a
    sys.api_slot100(2, heap.world37(w).expect("the ord37 world slot").word(0x9a)); // 0x0890
    let band = sys.read_ptr_field(e, 6);
    let new_band = sys.read_word_field(band, 0x2a);
    heap.world37_mut(w).expect("the ord37 world slot").set_word(0x9a, new_band); // 0x08a6
    sys.rsrc_reload36(FieldAddr::of(w).add(0x28), heap.world37(w).expect("the ord37 world slot").word(0x9a)); // 0x08be
    sys.api_slot78(heap.world37(w).expect("the ord37 world slot").far_slot(0x42), 2); // 0x08d6
    sys.api_slot_fc(0); //                                 0x08e2
    sys.api_slot78(heap.world37(w).expect("the ord37 world slot").far_slot(0x42), 2); // 0x08fb
    sys.api_slot100(0, 0); //                              0x0907
    let band = sys.read_ptr_field(e, 6);
    let si = sys.read_word_field(band, 0x2c); //           0x0916
    sys.api_slot_fc(0); //                                 0x0921
    sys.api_slot_f0(si); //                                0x092e
    sys.api_slot_f4(si); //                                0x093b
    r = si; //                                             0x094e [bp-a]
    sys.api_slot34(
        heap.world37(w).expect("the ord37 world slot").far_slot(0x3a + 8),
        r,
        0,
    ); //                                                  0x0972
    heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x3a + 0xe, 0); // 0x097c
    r //                                                   0x0981
}

/// LF06C5 fn10 `Measure3` @ 0x098c (138 B): the C72/C72/Cad fetch
/// triple around the two SetBand calls (CS_GID rides both) and the
/// ThingSetPos tail (the definer is void; the census si+=ax rides its
/// ax residue — priced, no add in the render).
pub fn measure3(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, w2: u16, h: u16, flag: u16) -> u16 {
    let _ = flag;
    let mut si: u16 = 0; //                                0x09a2
    let pair = sys.fetch40_c72(heap.world37(w).expect("the ord37 world slot").far_slot(8)); // 0x09b1
    si = si.wrapping_add(set_band(heap, sys, w, pair, CS_GID)); // 0x09c1
    let pair = sys.fetch40_c72(heap.world37(w).expect("the ord37 world slot").far_slot(8)); // 0x09d9
    si = si.wrapping_add(set_band(heap, sys, w, pair, CS_GID)); // 0x09e0
    let pair = sys.fetch40_cad(heap.world37(w).expect("the ord37 world slot").far_slot(8)); // 0x09f5
    thing_set_pos(heap, sys, w, pair.0, w2, h); //         0x0a06
    si //                                                  0x0a0e
}

/// LG0A16 fn11 `ResetGizmo` @ 0x0a16 (137 B): the +0x96 dword clear,
/// the count walk, WalkAll, the Op48 clear.
pub fn reset_gizmo(heap: &mut Heap, sys: &mut impl WorldSys, w: Far) {
    heap.world37_mut(w).expect("the ord37 world slot").set_dword(0x96, 0); // 0x0a2c
    let mut i: i32 = 0;
    while (heap.world37(w).expect("the ord37 world slot").dword(0x1c) as i32) > i {
        //  0x0a6d-0x0a79
        let item = sys.fetch24(FieldAddr::of(w).add(0x18), i); // 0x0a51
        sys.op11_1dad(item); //                            0x0a65
        i += 1;
    }
    walk_all(heap, sys, w); //                             0x0a83
    sys.op48_1d4a(w); //                                   0x0a90
}

/// LG0A16 fn12 `Fwd12` @ 0x0a9f (41 B): the Op48_1d29 forward (the
/// TWIN ord28@0xdd = ord33@0xdd = ord38@0x84 41-B accessor law).
pub fn fwd12(sys: &mut impl WorldSys, w: Far, a: u16) {
    sys.op48_1d29(w, a); //                                0x0abd
}

/// LG0A16 fn13 `ShowTl` @ 0x0ac8 (177 B): the on/0x9d arm pair, the
/// 0x9c-gated 23 loop and the Op12 tail.
pub fn show_tl(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, on: u16) {
    if on != 0 && heap.world37(w).expect("the ord37 world slot").byte(0x9d) == 0 {
        //  0x0adb/0x0aea
        sys.op21_049a(FieldAddr::of(w).add(0x49)); //      0x0af7
        sys.op21_049a(FieldAddr::of(w).add(0x6f)); //      0x0b09
        heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x9d, 1); // 0x0b13
    }
    if heap.world37(w).expect("the ord37 world slot").byte(0x9c) == 0 {
        //  0x0b1c
        for i in 0..0x17u16 {
            //  0x0b26-0x0b54 the 23 loop
            let item = sys.fetch24(FieldAddr::of(w).add(0x18), i as i32); // 0x0b3f
            sys.op11_1c91(item); //                        0x0b49
        }
        sys.op12_1e34(FieldAddr::of(w).add(0x3a)); //      0x0b61
        heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x9c, 1); // 0x0b6b
    }
}

/// LG0A16 fn14 `HideTl` @ 0x0b79 (115 B): the 0x9c-gated 23 loop +
/// Op12 tail. (DoMode's push-cs form passes an arm word — LO1ACE's
/// extern decl — which this def drops; the call cites ride `do_mode`.)
pub fn hide_tl(heap: &mut Heap, sys: &mut impl WorldSys, w: Far) {
    if heap.world37(w).expect("the ord37 world slot").byte(0x9c) != 0 {
        //  0x0b8f
        for i in 0..0x17u16 {
            //  0x0b97-0x0bc7
            let item = sys.fetch24(FieldAddr::of(w).add(0x18), i as i32); // 0x0bb2
            sys.op11_1d14(item); //                        0x0bbc
        }
        sys.op12_1ea6(FieldAddr::of(w).add(0x3a)); //      0x0bd4
        heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x9c, 0); // 0x0bde
    }
}

/// LG0A16 fn15 `ArmTl` @ 0x0bec (72 B): the on-gated 0x49/0x6f pair +
/// the 0x9d set.
pub fn arm_tl(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, on: u16) {
    if on != 0 {
        //  0x0bfd
        sys.op21_049a(FieldAddr::of(w).add(0x49)); //      0x0c0e
        sys.op21_049a(FieldAddr::of(w).add(0x6f)); //      0x0c20
        heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x9d, 1); // 0x0c2a
    }
}

/// LH0C34 fn16 `WorldMove` @ 0x0c34 (336 B): the Rsrc36 +dx/dy, the
/// apiSlot40, the 0x6f/0x49 pair relay (in that order), the +0x10/+=dy
/// +0x12/+=dx words, the four-corner rec, the item walk.
pub fn world_move(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, dx: u16, dy: u16) {
    let di = dy; //                                        0x0c48
    let rsrc = FieldAddr::of(w).add(0x28); //              0x0c54-0x0c60
    {
        let o = heap.world37_mut(w).expect("the ord37 world slot");
        let rx = o.word(0x28 + 0xc).wrapping_add(dx);
        let ry = o.word(0x28 + 0xe).wrapping_add(di);
        sys.rsrc_set_res36(rsrc, rx, ry); //               0x0c80
    }
    sys.api_slot40(
        dx,
        di,
        heap.world37(w).expect("the ord37 world slot").far_slot(0x42),
    ); //                                                  0x0ca5
    sys.pair34_b3f(FieldAddr::of(w).add(0x6f), dx, di); // 0x0cbb
    sys.pair34_b3f(FieldAddr::of(w).add(0x49), dx, di); // 0x0cd1
    let rec = {
        let o = heap.world37_mut(w).expect("the ord37 world slot");
        o.set_word(0x10, o.word(0x10).wrapping_add(di)); // 0x0cdb
        o.set_word(0x12, o.word(0x12).wrapping_add(dx)); // 0x0ce5
        [
            o.word(0x12), //                               0x0cf0 [bp-0x16]
            o.word(0x12).wrapping_add(o.word(0xe)), //     0x0d01 [bp-0x12]
            o.word(0x10), //                               0x0d0b [bp-0x14]
            o.word(0x10).wrapping_add(o.word(0xc)), //     0x0d1c [bp-0x10]
        ]
    };
    {
        let mut i: i32 = 0;
        while (heap.world37(w).expect("the ord37 world slot").dword(0x1c) as i32) > i {
            //  0x0d6d-0x0d79
            let item = sys.fetch24(FieldAddr::of(w).add(0x18), i); // 0x0d3a
            sys.op11_0aeb(item, dx, di); //                0x0d52
            sys.op11_2567(item, &rec); //                  0x0d65
            i += 1;
        }
    }
}

/// LJ0D84 fn17 `ThingSetPos` @ 0x0d84 (190 B): the FindBy95 pair, the
/// +0x96 compare ladder (the deselect arm, the select arm, the store)
/// and the quiet Op48 arm with the si counter.
pub fn thing_set_pos(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32, dx: u16, dy: u16) {
    let mut si: u16 = 0; //                                0x0d9b
    let pair = find_by95(heap, sys, w, key); //            0x0daa
    let cur = heap.world37(w).expect("the ord37 world slot").dword(0x96);
    if cur != pair.0 {
        //  0x0dc4
        if cur != 0 {
            //  0x0dd0
            let o = heap.world37(w).expect("the ord37 world slot");
            sys.op11_1127(o.byte(0x95) as u16, dy, o.word(0x98), o.dword(0x96)); // 0x0dea
            si = si.wrapping_add(1); //                    0x0df1
        }
        if pair.0 != 0 {
            //  0x0df3
            let o = heap.world37(w).expect("the ord37 world slot");
            sys.op11_0f68(o.byte(0x95) as u16, dy, pair.0); // 0x0e0b
            si = si.wrapping_add(1); //                    0x0e12
        }
        heap.world37_mut(w).expect("the ord37 world slot").set_dword(0x96, pair.0); // 0x0e1b
    }
    if si == 0 {
        //  0x0e21
        sys.op48_1cd0(w, dy); //                           0x0e2d
        si = 1; //                                         0x0e34
    }
    let _ = (dx, si); // (void)dx; the si residue (the void def drops it)
}

/// LJ0D84 fn18 `ThingGet` @ 0x0e42 (99 B): the assert-then-Op11_0eb8.
pub fn thing_get(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32, a: u16, b: u16) -> u16 {
    let pair = find_by95(heap, sys, w, key); //            0x0e62
    if pair.0 == 0 {
        //  0x0e6e
        sys.err_assert29(DG_273F); //                      0x0e79
    }
    sys.op11_0eb8(b, a, pair.0) //                         0x0e91
}

/// LJ0D84 fn19 `ThingRebuild` @ 0x0ea5 (85 B): the +0x14==1 dispatch
/// (F43_0362's 4th arg is the literal 1).
pub fn thing_rebuild(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16, b: u16) {
    let h = heap.world37(w).expect("the ord37 world slot").far_slot(8);
    if heap.world37(w).expect("the ord37 world slot").word(0x14) == 1 {
        //  0x0eb9
        sys.f43_0362(h, a, b, 1); //                       0x0ed4
    } else {
        sys.op40_1c09(h, a, b); //                         0x0eef
    }
}

/// LJ0D84 fn20 `ThingUnk` @ 0x0efa (40 B): the Cad fetch, dropped.
pub fn thing_unk(heap: &mut Heap, sys: &mut impl WorldSys, w: Far) {
    let _ = sys.fetch40_cad(heap.world37(w).expect("the ord37 world slot").far_slot(8)); // 0x0f17
}

/// LJ0D84 fn21 `ThingDraw3` @ 0x0f22 (106 B): the mode-1 arm runs
/// ThingRebuild then HitTest (0x0f64, the header-pinned push-cs), the
/// else arm the Op40_1bb0.
pub fn thing_draw3(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16, b: u16, c: u16) {
    if heap.world37(w).expect("the ord37 world slot").word(0x14) == 1 {
        //  0x0f36
        thing_rebuild(heap, sys, w, a, b); //              0x0f4a
        hit_test(heap, sys, w, a, b, c); //                0x0f64 push cs, near call 0xf8c
    } else {
        sys.op40_1bb0(
            heap.world37(w).expect("the ord37 world slot").far_slot(8),
            a,
            b,
            c,
        ); //                                              0x0f80
    }
}

/// LJ0D84 fn22 `HitTest` @ 0x0f8c (204 B): the mode-1 arm — the render
/// carries `p1/p2 = 0` with the ScreenPos/ScreenPos2 call-site cites
/// (0x0fb8/0x0fd2; the calls' results are the render's shape stubs) —
/// then the c range test (0x0fe8 jge / 0x0ff4 jg) selects F43_071a vs
/// F43_03c4; the else arm the Op40_1c34.
pub fn hit_test(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16, b: u16, c: u16) {
    if heap.world37(w).expect("the ord37 world slot").word(0x14) == 1 {
        //  0x0fa1 FLAG
        let p1: u16 = 0; // ScreenPos 0x0fb8 (the render's value form)
        let p2: u16 = 0; // ScreenPos2 0x0fd2
        if c < p2 || c > p1 {
            //  0x0fe8 jge / 0x0ff4 jg
            sys.f43_071a(heap.world37(w).expect("the ord37 world slot").far_slot(8), a, b); // 0x1008
        } else {
            sys.f43_03c4(heap.world37(w).expect("the ord37 world slot").far_slot(8), a, b, c); // 0x1029
        }
    } else {
        sys.op40_1c34(heap.world37(w).expect("the ord37 world slot").far_slot(8), a, b, c); // 0x104a
    }
}

/// LJ0D84 fn23 `ThingSetName` @ 0x1058 (101 B): the Op12_1217 head,
/// the FindBy95 (the (LONG)a zero-extended key), the ds:0x2769 assert,
/// the Op11_2248 tail.
pub fn thing_set_name(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16, b: u16, c: u16) {
    sys.op12_1217(a, b, c); //                             0x1074
    let pair = find_by95(heap, sys, w, a as u32); //       0x1089
    if pair.0 == 0 {
        //  0x1095
        sys.err_assert29(DG_2769); //                      0x10a0
    }
    sys.op11_2248(pair.0); //                              0x10af
}

/// LJ0D84 fn24 `ThingSetSel` @ 0x10bd (99 B): the ds:0x279a assert +
/// the Op11_0d78 4-arg form.
pub fn thing_set_sel(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32, a: u16, b: u16, c: u16) -> u16 {
    let pair = find_by95(heap, sys, w, key); //            0x10dd
    if pair.0 == 0 {
        //  0x10e9
        sys.err_assert29(DG_279A); //                      0x10f4
    }
    sys.op11_0d78(pair.0, a, b, c) //                      0x110c
}

/// LK1120 fn25 `True1` @ 0x1120 (23 B): return 1 (the TWIN
/// =ord29@0x19e3 =ord29@0x19fa =ord29@0x1a11 type-name pair stubs).
pub fn true1() -> u16 {
    1 //                                                   0x1131 mov al,1
}

/// LK1120 fn26 `ThingGetW1` @ 0x1137 (93 B): the ds:0x27c4 assert +
/// Op11_161d.
pub fn thing_get_w1(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32, a: u16) -> u16 {
    let pair = find_by95(heap, sys, w, key); //            0x1157
    if pair.0 == 0 {
        //  0x1163
        sys.err_assert29(DG_27C4); //                      0x116e
    }
    sys.op11_161d(pair.0, a) //                            0x1180
}

/// LK1120 fn27 `ThingGetW2` @ 0x1194 (93 B): the ds:0x27f2 twin +
/// Op11_15c0.
pub fn thing_get_w2(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32, a: u16) -> u16 {
    let pair = find_by95(heap, sys, w, key); //            0x11b4
    if pair.0 == 0 {
        //  0x11c0
        sys.err_assert29(DG_27F2); //                      0x11cb
    }
    sys.op11_15c0(pair.0, a) //                            0x11dd
}

/// LK1120 fn28 `ThingGetW3` @ 0x11f1 (99 B): the ds:0x2820 assert +
/// Op11_121b.
pub fn thing_get_w3(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32, a: u16, b: u16) -> u16 {
    let pair = find_by95(heap, sys, w, key); //            0x1211
    if pair.0 == 0 {
        //  0x121d
        sys.err_assert29(DG_2820); //                      0x1228
    }
    sys.op11_121b(pair.0, a, b) //                         0x1240
}

/// LK1120 fn29 `ThingGetW4` @ 0x1254 (105 B): the ds:0x284e assert +
/// the 7-word Op11_13db form.
#[allow(clippy::too_many_arguments)]
pub fn thing_get_w4(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32, a: u16, b: u16, c: u16, d: u16) -> u16 {
    let pair = find_by95(heap, sys, w, key); //            0x1274
    if pair.0 == 0 {
        //  0x1280
        sys.err_assert29(DG_284E); //                      0x128b
    }
    sys.op11_13db(pair.0, a, b, c, d) //                   0x12a9
}

/// LK1120 fn30 `ThingGetW5` @ 0x12bd (96 B): the ds:0x2879 assert +
/// Op11_14f3.
pub fn thing_get_w5(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32, a: u16, b: u16) -> u16 {
    let pair = find_by95(heap, sys, w, key); //            0x12dd
    if pair.0 == 0 {
        //  0x12e9
        sys.err_assert29(DG_2879); //                      0x12f4
    }
    sys.op11_14f3(pair.0, a, b) //                         0x1309
}

/// LK1120 fn31 `Fwd50` @ 0x131d (43 B): the +4 LONG relay
/// (`Op50_1388([this+4], a)`; the TWIN =ord29@0x105e).
pub fn fwd50(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16) {
    sys.op50_1388(heap.world37(w).expect("the ord37 world slot").dword(4), a); // 0x133d
}

/// LK1120 fn32 `Sel95Clr` @ 0x1348 (89 B): the +0x95 flag clear, the
/// Op11_1127 deselect, the si counter and the dead `si == 0` arm (the
/// render keeps it — si just became 1).
pub fn sel95_clr(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32) -> u16 {
    let di = key as u16; //                                0x135b
    let mut si: u16 = 0;
    heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x95, 0); // 0x1363
    {
        let o = heap.world37(w).expect("the ord37 world slot");
        sys.op11_1127(1, di, o.word(0x98), o.dword(0x96)); // 0x137a
    }
    si = si.wrapping_add(1); //                            0x1381
    if si == 0 {
        //  0x1385 (dead — the render keeps the arm)
        sys.op48_1cd0(w, di); //                           0x1390
        si = 1; //                                         0x1396
    }
    si //                                                  0x1399
}

/// LK1120 fn33 `Sel95Set` @ 0x13a1 (89 B): the identical shape with the
/// +0x95 = 1 and the Op11_0f68 select (NO factoring — the literal
/// sibling law).
pub fn sel95_set(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32) -> u16 {
    let di = key as u16; //                                0x13b4
    let mut si: u16 = 0;
    heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x95, 1); // 0x13bc
    {
        let o = heap.world37(w).expect("the ord37 world slot");
        sys.op11_0f68(1, di, o.dword(0x96)); //            0x13d3
    }
    si = si.wrapping_add(1); //                            0x13da
    if si == 0 {
        //  0x13de (dead — the render keeps the arm)
        sys.op48_1cd0(w, di); //                           0x13e9
        si = 1; //                                         0x13ef
    }
    si //                                                  0x13f2
}

/// LK1120 fn34 `Dis95a` @ 0x13fa (60 B): the flag clear + the dead-gate
/// Op48 arm.
pub fn dis95a(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32) -> u16 {
    let mut si: u16 = 0;
    heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x95, 0); // 0x1411
    if si == 0 {
        //  0x1419
        sys.op48_1cd0(w, key as u16); //                   0x1426
        si = 1; //                                         0x142c
    }
    si //                                                  0x142f
}

/// LK1120 fn35 `Dis95b` @ 0x1436 (60 B): the literal sibling pair
/// (one-flag variance, NO factoring — the RP0667 law).
pub fn dis95b(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32) -> u16 {
    let mut si: u16 = 0;
    heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x95, 0); // 0x144d
    if si == 0 {
        //  0x1455
        sys.op48_1cd0(w, key as u16); //                   0x1462
        si = 1; //                                         0x1468
    }
    si //                                                  0x146b
}

/// LL1472's SPCore (fn36/fn37's shared static): the C72 fetch, the
/// thing->[+6]->off6 base read, the FindBy95 + 2882/2855/2933 triple,
/// the mode-0 word add, the WORD return (the shld pack 0x151e). The
/// fn37 one-subtractor variance (+0x40/+0x78/−0x78) rides the header —
/// the render collapses the mode-1 arm (NO factoring; the twins carry
/// their own cites via the callers).
fn sp_core(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, off6: u16, a: u16, b: u16, mode: u16) -> u16 {
    let _ = b;
    let thing = sys.fetch40_c72(heap.world37(w).expect("the ord37 world slot").far_slot(8)); // 0x1490
    let slot = sys.read_ptr_field(thing, 6);
    let mut base = sys.read_dword_field(slot, off6); //    0x14a4 / 0x155c
    let pair = find_by95(heap, sys, w, a as u32); //       0x14bb
    sys.op11_2882(pair.0, FarPtr::NULL); //                0x14d3
    let r1 = sys.op11_2855(pair.0).0 as u16; //            0x14e1 (the (WORD)(unsigned long) low word)
    let r2 = sys.op11_2933(pair.0); //                     0x14f5
    if mode == 0 {
        //  fn36 arm
        let delta = sys.read_word_field(pair, 0);
        base = base.wrapping_add(delta as u32); //         (LONG)(WORD − 0) zero-extended
    }
    let _ = (r1, r2);
    base as u16 //                                         0x151e shld pack
}

/// LL1472 fn36 `ScreenPos` @ 0x1472 (184 B): the 0x3e arm of SPCore.
pub fn screen_pos(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16, b: u16) {
    let _ = sp_core(heap, sys, w, 0x3e, a, b, 0); //       0x1472 (the WORD the void def drops)
}

/// LL1472 fn37 `ScreenPos2` @ 0x152a (178 B): the 0x42 arm (the
/// one-subtractor variance — NO factoring with fn36).
pub fn screen_pos2(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16, b: u16) {
    let _ = sp_core(heap, sys, w, 0x42, a, b, 1); //       0x152a
}

/// LL1472 fn38 `GizmoGet` @ 0x15dc (131 B): the [0x26f0] gizmo dword,
/// the FindBy95 + Op11_2882, the LONG return (the shld pack 0x1653).
pub fn gizmo_get(heap: &mut Heap, sys: &mut impl WorldSys, dg: &WorldDgroup, w: Far, a: u16, b: u16) -> u32 {
    let _ = b;
    let base = dg.gizmo_26f0; //                           0x15ee
    let pair = find_by95(heap, sys, w, a as u32); //       0x1604
    sys.op11_2882(pair.0, FarPtr::NULL); //                0x161c
    base //                                                0x1653
}

/// LL1472 fn39 `GizmoAdd` @ 0x165f (135 B): the [0x26f4] cell + the
/// +0xc word add, then the same find/2882 pair.
pub fn gizmo_add(heap: &mut Heap, sys: &mut impl WorldSys, dg: &mut WorldDgroup, w: Far, a: u16, b: u16) -> u32 {
    let _ = b;
    let mut base = dg.gizmo_26f4; //                       0x1671
    base = base.wrapping_add(heap.world37(w).expect("the ord37 world slot").word(0xc) as u32); // 0x1680
    let pair = find_by95(heap, sys, w, a as u32); //       0x1691
    sys.op11_2882(pair.0, FarPtr::NULL); //                0x16a9
    base //                                                0x16da
}

/// LL1472 fn40 `ThingPosGet` @ 0x16e6 (154 B): the e->[0] base, the
/// find + 2882/2855/2933 triple (the 2855/2933 results dropped), the
/// LONG return (the shld pack 0x1774).
pub fn thing_pos_get(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16, b: u16, e: FarPtr) -> u32 {
    let _ = b;
    let base = sys.read_dword_field(e, 0); //              0x16fb
    let pair = find_by95(heap, sys, w, a as u32); //       0x1711
    sys.op11_2882(pair.0, FarPtr::NULL); //                0x1729
    let _ = sys.op11_2855(pair.0); //                      0x1737
    let _ = sys.op11_2933(pair.0); //                      0x174b
    base //                                                0x1774
}

/// LL1472 fn41 `ThingPosAdd` @ 0x1780 (148 B): the identical shape with
/// the additive arm (the +0x78/+0x18 sub as add 0x17f5 — the sibling
/// pair; the render collapses to the same body).
pub fn thing_pos_add(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16, b: u16, e: FarPtr) -> u32 {
    let _ = b;
    let base = sys.read_dword_field(e, 0); //              0x1795
    let pair = find_by95(heap, sys, w, a as u32); //       0x17ab
    sys.op11_2882(pair.0, FarPtr::NULL); //                0x17c3
    let _ = sys.op11_2855(pair.0); //                      0x17d1
    let _ = sys.op11_2933(pair.0); //                      0x17e5
    base //                                                0x1808
}

/// LM1814 fn42 `FindBy95` @ 0x1814 (135 B) — THE push-cs hub every
/// accessor rides: the zero-key early out, the count walk over
/// Fetch24x, the +0x95 dword compare (the 66 cmp).
pub fn find_by95(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32) -> FarPtr {
    let mut r = FarPtr::NULL; //                           [bp-6]
    if key == 0 {
        //  0x182e
        return r; //                                       0x188e
    }
    let mut i: i32 = 0;
    loop {
        if (heap.world37(w).expect("the ord37 world slot").dword(0x1c) as i32) <= i {
            break; //                                      0x1880 the while test
        }
        let item = sys.fetch24x(FieldAddr::of(w).add(0x18), i); // 0x1856
        if sys.read_dword_field(item, 0x95) == key {
            //  0x186c the 66 cmp
            r = item; //                                   0x1876
            break; //                                      0x187a
        }
        i += 1; //                                         0x187c
    }
    r //                                                   0x188e dx:ax
}

/// LM1814 fn43 `PalSet` @ 0x189b (79 B): the `idx * (WORD)-0x3c` imul
/// law, apiSlot24, the Op48 release, return 1.
pub fn pal_set(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, idx: u16, a: u16) -> u16 {
    let off = idx.wrapping_mul(0xffc4); //                 0x18b0 the imul law
    sys.api_slot24(off, heap.world37(w).expect("the ord37 world slot").far_slot(0x42)); // 0x18c8
    sys.op48_1cd0(w, a); //                                0x18da
    1 //                                                   0x18e0
}

/// LM1814 fn44 `Fwd31` @ 0x18ea (37 B): the Fwd50 wrapper (drops w).
pub fn fwd31(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16, b: u16) {
    fwd50(heap, sys, w, a); //                             0x1905 push cs, near call 0x131d
    let _ = b;
}

/// LM1814 fn45 `DrawTag` @ 0x190f (62 B): the apiSlot2c with the far
/// DGROUP string arg (the SA0781 class).
pub fn draw_tag(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16) {
    sys.api_slot2c(
        a,
        FarPtr(DG_1DAB as u32),
        heap.world37(w).expect("the ord37 world slot").far_slot(0x42),
    ); //                                                  0x193f
}

/// LM1814 fn46 `SlotCall2bc` @ 0x194d (52 B): the 6-word apiSlot2bc
/// push block — the self-segment fn-pointer args ride the literals
/// ord37:0x1dde + ord37:0x0000 (fn56).
pub fn slot_call2bc(sys: &mut impl WorldSys, w: Far, a: u16, b: u16) {
    let _ = w;
    sys.api_slot2bc(a, FarPtr(0x1dde), FarPtr(0x0000), b, 0, 1); // 0x1972
}

/// LM1814 fn47 @ 0x1981 (21 B): the bare CHK stub twin (DGROUP 0x26f0;
/// the -w-par law; TWIN =ord24@0x8ea family x18).
pub fn chk_stub47() {}

/// LN1996 fn48 `Sel48` @ 0x1996 (48 B): the JF0964 relay on +0x6f (the
/// LE0280 ctor's staged call rides this).
pub fn sel48(sys: &mut impl WorldSys, rec: &[u16; 10], w: Far) {
    sys.jf0964(0xf3ff, rec, FieldAddr::of(w).add(0x6f)); // 0x19bb
}

/// LN1996 fn49 `ShowThing` @ 0x19c6 (264 B): the e->[+4] > 0 gate
/// (SIGNED LONG) selects the 04f4 show pair + Op21_060a vs the 049a
/// pair; the tail Op48 + return 1 ride both arms.
pub fn show_thing(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, e: FarPtr, a: u16) -> u16 {
    if (sys.read_dword_field(e, 4) as i32) > 0 {
        //  0x19e0 (each Pair3443f re-reads the e+8 far slot — the -Z- law)
        let h = sys.read_ptr_field(e, 8);
        sys.pair3443f(FieldAddr::of(w).add(0x6f), h); //   0x19f8
        let h = sys.read_ptr_field(e, 8);
        sys.pair3443f(FieldAddr::of(w).add(0x49), h); //   0x1a15
        sys.op21_04f4(FieldAddr::of(w).add(0x6f)); //      0x1a27
        sys.op21_04f4(FieldAddr::of(w).add(0x49)); //      0x1a39
        heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x9d, 0); // 0x1a43
        sys.op21_060a(); //                                0x1a4a
    } else {
        let h = sys.read_ptr_field(e, 8);
        sys.pair3443f(FieldAddr::of(w).add(0x6f), h); //   0x1a66
        let h = sys.read_ptr_field(e, 8);
        sys.pair3443f(FieldAddr::of(w).add(0x49), h); //   0x1a83
        sys.op21_049a(FieldAddr::of(w).add(0x6f)); //      0x1a95
        sys.op21_049a(FieldAddr::of(w).add(0x49)); //      0x1aa7
        heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x9d, 1); // 0x1ab1
    }
    sys.op48_1cd0(w, a); //                                0x1ac1
    1 //                                                   0x1ac7
}

/// LO1ACE fn50 `ThingCall` @ 0x1ace (98 B): the ds:0x28a4 assert +
/// Op11_0bca.
pub fn thing_call(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32, a: u16, b: u16, c: u16) -> u16 {
    let pair = find_by95(heap, sys, w, key); //            0x1aed
    if pair.0 == 0 {
        //  0x1af9
        sys.err_assert29(DG_28A4); //                      0x1b04
    }
    sys.op11_0bca(pair.0, a, b, c) //                      0x1b1c
}

/// LO1ACE fn51 `WalkAll` @ 0x1b30 (113 B): the +0x9a != 1 gate — the
/// reload, the rsrc+8 slot34, the rsrc+0xe byte clear (w+0x48), the
/// +0x9a = 1.
pub fn walk_all(heap: &mut Heap, sys: &mut impl WorldSys, w: Far) {
    if heap.world37(w).expect("the ord37 world slot").word(0x9a) != 1 {
        //  0x1b45
        sys.rsrc_reload36(FieldAddr::of(w).add(0x28), 1); // 0x1b5a
        // rsrc = this+0x3a (0x1b61-0x1b6d).
        let handle = heap.world37(w).expect("the ord37 world slot").far_slot(0x3a + 8);
        sys.api_slot34(handle, 1, 0); //                   0x1b81
        heap.world37_mut(w).expect("the ord37 world slot").set_byte(0x3a + 0xe, 0); // 0x1b8b
        heap.world37_mut(w).expect("the ord37 world slot").set_word(0x9a, 1); // 0x1b93
    }
}

/// LO1ACE fn52 `ShowAll` @ 0x1ba1 (181 B): the two Pair3443fS string
/// rows, ArmTl, the +0x95 != 0 walk, the Slot70 finisher.
pub fn show_all(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16) {
    sys.pair3443f_s(FieldAddr::of(w).add(0x6f), FarPtr(DG_28CE as u32)); // 0x1bc3
    sys.pair3443f_s(FieldAddr::of(w).add(0x49), FarPtr(DG_28CF as u32)); // 0x1bd9
    arm_tl(heap, sys, w, 1); //                            0x1be9
    let mut i: i32 = 0;
    while (heap.world37(w).expect("the ord37 world slot").dword(0x1c) as i32) > i {
        //  0x1c32-0x1c3e
        let item = sys.fetch24(FieldAddr::of(w).add(0x18), i); // 0x1c0a
        if sys.read_dword_field(item, 0x95) != 0 {
            //  0x1c21
            sys.op11_1ea4(item); //                        0x1c2a
        }
        i += 1;
    }
    slot70(heap, sys, w); //                               0x1c48 push cs, near call 0x1c56
    let _ = a;
}

/// LO1ACE fn53 `Slot70` @ 0x1c56 (43 B): the apiSlot70 on +0x42.
pub fn slot70(heap: &mut Heap, sys: &mut impl WorldSys, w: Far) {
    sys.api_slot70(heap.world37(w).expect("the ord37 world slot").far_slot(0x42)); // 0x1c76
}

/// LO1ACE fn54 `SetState` @ 0x1c81 (75 B): the {1,2,3} early return,
/// then ShowTl(si != 3).
pub fn set_state(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, s: u16) {
    let si = s; //                                         0x1c93
    if si == 1 || si == 2 || si == 3 {
        //  0x1c98/0x1c9d/0x1ca2
        return; //                                         0x1ca9
    }
    show_tl(heap, sys, w, (si != 3) as u16); //            0x1cbf
}

/// LO1ACE fn55 `DoMode` @ 0x1ccc (274 B): the Op48_1d80 head, the
/// count walk, then the +0x14 dispatch — the 1/2 arm (HideTl with the
/// pushed arm word + the +0x16==3 ArmTl/WorldMove(−0x3b, −0x10) pair)
/// and the 3 arm (HideTl, WorldMove(0x3b, 0x10), Op21_060a).
pub fn do_mode(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, s: u16) {
    let di = s; //                                         0x1ce0
    sys.op48_1d80(w, di); //                               0x1ceb
    let mut si: u16 = 0;
    while (heap.world37(w).expect("the ord37 world slot").dword(0x1c) as i32) > si as i32 {
        //  0x1d2a-0x1d36 (the (LONG)si signed test)
        let item = sys.fetch24(FieldAddr::of(w).add(0x18), si as i32); // 0x1d0d
        sys.op11_1fa7(item, di); //                        0x1d22
        si += 1;
    }
    let mode = heap.world37(w).expect("the ord37 world slot").word(0x14);
    if mode == 1 || mode == 2 {
        //  0x1d3f/0x1d44
        // 0x1d6a: the push-cs form passes the arm word (+0x14 != 3);
        // fn14's def (LG0A16) drops it — the callee-unread word rides.
        let arm = (heap.world37(w).expect("the ord37 world slot").word(0x14) != 3) as u16;
        let _ = arm;
        hide_tl(heap, sys, w); //                          0x1d6a
        if heap.world37(w).expect("the ord37 world slot").word(0x16) == 3 {
            //  0x1d78
            arm_tl(heap, sys, w, 1); //                    0x1d83
            world_move(heap, sys, w, (-0x3bi16) as u16, (-0x10i16) as u16); // 0x1d94
        }
    } else if mode == 3 {
        //  0x1d4c
        let arm = (heap.world37(w).expect("the ord37 world slot").word(0x14) != 3) as u16;
        let _ = arm;
        hide_tl(heap, sys, w); //                          0x1db5
        world_move(heap, sys, w, 0x3b, 0x10); //           0x1dc6
        sys.op21_060a(); //                                0x1dcc
    }
}

/// LO1ACE fn56 `PushWorld` @ 0x1dde (49 B): the apiSlot14 on the gWorld
/// cell (the les bx,[0x5084]; les bx,es:[bx] vt hop — the DGROUP
/// handle/cell law's reader).
pub fn push_world(sys: &mut impl WorldSys, dg: &WorldDgroup, w: Far) {
    sys.api_slot14(dg.g_world, 0, w); //                   0x1e04
}

/// LP1E0F fn57 `SumSelAll` @ 0x1e0f (173 B): the Cad fetch + the
/// ThingSetPos (the definer is void — priced), then the count walk
/// whose Op11_098f rides the item's OWN +0x95 key low-word cast.
pub fn sum_sel_all(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, a: u16, dy: u16) -> u16 {
    let mut si: u16 = 0; //                                0x1e26
    let pair = sys.fetch40_cad(heap.world37(w).expect("the ord37 world slot").far_slot(8)); // 0x1e35
    thing_set_pos(heap, sys, w, pair.0, dy, a); //         0x1e45 (the render's arg order — dy/a crossed)
    let mut i: i32 = 0;
    while (heap.world37(w).expect("the ord37 world slot").dword(0x1c) as i32) > i {
        //  0x1ea3-0x1eaf
        let item = sys.fetch24(FieldAddr::of(w).add(0x18), i); // 0x1e6d
        let key = sys.read_dword_field(item, 0x95); //     0x1e84 [bp-0x12]
        si = si.wrapping_add(sys.op11_098f(item, FarPtr(key & 0xffff), a as i32, dy)); // 0x1e95 (the (void far *)(unsigned) low-word cast)
        i += 1;
    }
    si //                                                  0x1eb1
}

/// LP1E0F fn58 `SumSelList` @ 0x1ebc (184 B): the Cad + ThingSetPos
/// head, then the foreign-list walk (Fetch24x on `lst`, the FindBy95
/// keyed by the item POINTER value, the found thing's own key cast).
pub fn sum_sel_list(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, lst: FarPtr, a: u16, dy: u16) -> u16 {
    let mut si: u16 = 0; //                                0x1ed3
    let pair = sys.fetch40_cad(heap.world37(w).expect("the ord37 world slot").far_slot(8)); // 0x1ee2
    thing_set_pos(heap, sys, w, pair.0, dy, a); //         0x1ef2 (the render's arg order)
    let mut i: i32 = 0;
    while (sys.read_dword_field(lst, 4) as i32) > i {
        //  0x1f5b-0x1f67
        let item = sys.fetch24x(FieldAddr::far_ptr(lst), i); // 0x1f17
        let pair2 = find_by95(heap, sys, w, item.0); //    0x1f27 (the (LONG)item pointer-value key)
        let key = sys.read_dword_field(pair2, 0x95); //    0x1f3c [bp-0x12]
        si = si.wrapping_add(sys.op11_098f(pair2, FarPtr(key & 0xffff), a as i32, dy)); // 0x1f4d
        i += 1; //                                         0x1f57
    }
    si //                                                  0x1f69
}

/// LP1E0F fn59 `SumKeyed` @ 0x1f74 (140 B): the assert-first find
/// (ds:0x28d0), the Cad + ThingSetPos, the pair's own-key Op11_098f.
pub fn sum_keyed(heap: &mut Heap, sys: &mut impl WorldSys, w: Far, key: u32, a: u16, dy: u16) -> u16 {
    let mut si: u16 = 0; //                                0x1f8b
    let pair = find_by95(heap, sys, w, key); //            0x1f9a
    if pair.0 == 0 {
        //  0x1fa6
        sys.err_assert29(DG_28D0); //                      0x1fb1
    }
    let cad = sys.fetch40_cad(heap.world37(w).expect("the ord37 world slot").far_slot(8)); // 0x1fc6
    thing_set_pos(heap, sys, w, cad.0, dy, a); //          0x1fd6 (the render's arg order)
    let pkey = sys.read_dword_field(pair, 0x95);
    si = si.wrapping_add(sys.op11_098f(pair, FarPtr(pkey & 0xffff), a as i32, dy)); // 0x1feb
    si //                                                  0x1ff5
}

// ---------------------------------------------------------------------------
// The Z-trio (ZX0048 / ZC0048 — MenuEntryInit unit 1, BYTE-IDENTITY
// verified; bodies = the PROVEN GA0048 render, the core.rs twin
// `menu_entry_init1` family; the EH cell rides DGROUP 0x26f0 for the
// world placement with ax = ord37:0x0000, bx = ord37:0x01c3).
// ---------------------------------------------------------------------------

/// ord37:0x0048 — the Z1 twin (`MenuEntryInitF`/`MenuEntryInit1`).
pub fn menu_entry_init_f(sys: &mut impl WorldSys, node: FarPtr, src: FarPtr, key: FarPtr) -> FarPtr {
    let mut obj = MenuEntry::default(); // MenuEntry obj(src) — [bp-0x12]
    sys.entry_init10_ctor(&mut obj, src); //  0x0075 (the GA0048 twin cite)
    let r0 = sys.entry_query(&obj, key); //   0x008d
    sys.entry_init10(node, r0); //            0x009d
    sys.entry_release(&mut obj, 2); //        0x00b9
    // tally += 4 @ 0x00c6: the DEAD [bp-0x16] local law (never read).
    node // r = node
}

/// ord37:0x011a — the Z2 twin (the hoisted-key chained expression).
pub fn menu_entry_init_list_f(sys: &mut impl WorldSys, node: FarPtr, list: FarPtr, key: FarPtr) -> FarPtr {
    let mut obj = MenuEntry::default();
    let r = sys.text_list_init(&mut obj, Some(list)); // 0x014d
    menu_entry_init_f(sys, node, r, key); //  near 0x015e
    sys.entry_release(&mut obj, 2); //        0x016f
    // tally += 4 @ 0x0185 (dead local).
    node
}

/// ord37:0x01d9 — the Z2 KEY-ALIAS variant (the dead middle arg holds
/// the frame slots; the GA01D9 FLAG row).
pub fn menu_entry_init_key_f(sys: &mut impl WorldSys, node: FarPtr, dead: FarPtr, key: FarPtr) -> FarPtr {
    let _ = dead;
    let mut obj = MenuEntry::default();
    let r = sys.text_list_init(&mut obj, Some(key)); // 0x0207
    menu_entry_init_f(sys, node, r, key); //  near 0x0218
    sys.entry_release(&mut obj, 2); //        0x023a
    // tally += 4 @ 0x0244 (dead local).
    node
}

// ---------------------------------------------------------------------------
// Band 0x10f0 — world + stage-prop (ord 31).
// ---------------------------------------------------------------------------

/// SC025C `ThingDispatch` @ 0x025c (305 B; decomp FUN_10f0_025c) — the
/// thing-tag dispatch: the 4-B result cell, the null-alloc report, the
/// 7-way tag scan (the run42 compare-loop law — see the FLAG note in
/// the module header: the target is a LINEAR COMPARE-LOOP, the C
/// switch renders the same tag->arm mapping), the shared es:[bx+0x4a8]
/// dispatch on BOTH arms (the byte-real doubled dispatch 0x031f-0x0336
/// / 0x0369-0x0381), the result-cell helper arm.
#[allow(clippy::too_many_arguments)]
pub fn thing_dispatch(
    heap: &mut Heap,
    sys: &mut impl WorldSys,
    dg: &WorldDgroup,
    tag: i32,
    a2: u16,
    a3: u16,
    a4: u16,
    a5: u16,
    a6: u16,
) -> u16 {
    let cell = sys.far_alloc(heap, SZ_CELL4).unwrap_or(0); // 0x0266-0x0285
    if cell == 0 {
        //  0x028e
        sys.far_report4(DG_REPORT_210A); //                0x0295-0x029e
    }
    let ret = match tag {
        //  0x02a9-0x02c7 (the run42 compare-loop's tag->arm mapping)
        TAG_ROLE => dg.g(5), //   0x507c 'ROLE' -> 0x02fa
        TAG_SCNE => dg.g(4), //   0x5078 'SCNE' -> 0x02f0
        TAG_POSE => dg.g(3), //   0x5074 'POSE' -> 0x02e6
        TAG_ACTN => dg.g(1), //   0x506c 'ACTN' -> 0x02d2
        TAG_EXPR => dg.g(2), //   0x5070 'EXPR' -> 0x02dc
        TAG_ACTR => dg.g(0), //   0x5068 'ACTR' -> 0x02c8
        TAG_HBBY_SWITCH => dg.g(6), // 0x5080 'HBBY' -> 0x0304
        _ => FarPtr::NULL, //     0x030e
    };
    if ret.0 != 0 {
        //  0x0318
        sys.api4a8(a2, a3, a4, a5, a6, tag); //            0x031f-0x0336
        // 0x033a-0x0341: *(void far * far *)cell = ret (the 4-B cell
        // store — the cell is the port's Raw slot, the store has no
        // further observable).
        if cell != 0 {
            //  0x0344
            return sys.thing_helper8(cell, ret); //        0x034b-0x035f
        }
    } else {
        sys.api4a8(a2, a3, a4, a5, a6, tag); //            0x0369-0x0381 the doubled dispatch
    }
    0 // the epilogue's ax rides the last call
}

/// SD03B7 `MakeDefaultThings` @ 0x03b7 (266 B) — the 6-tag
/// default-thing invoker: the ACTR pass-through plus the 0x100-scale
/// ('ACTN'/'EXPR'/'POSE'), 0x3e8-scale ('Im08') and 0x1388-base ('STR#')
/// per-tag scalings (the byte-real arithmetic; the STR# dword-0 push
/// takes the d/e slots — the marshal law). The ThingDispatch calls are
/// the C's same-segment push-cs near calls (add sp,0xe — the
/// callee-pops marshal).
#[allow(clippy::too_many_arguments)]
pub fn make_default_things(
    heap: &mut Heap,
    sys: &mut impl WorldSys,
    dg: &WorldDgroup,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
    e: u16,
) {
    let si = a; //  0x03ca
    let di = b; //  0x03cd
    thing_dispatch(heap, sys, dg, TAG_ACTR, di, c, d, e, si); // 'ACTR'
    thing_dispatch(
        heap,
        sys,
        dg,
        TAG_ACTN,
        di.wrapping_mul(100),
        c.wrapping_mul(100).wrapping_add(0x63),
        d,
        e,
        si.wrapping_mul(100),
    ); // 'ACTN'
    thing_dispatch(
        heap,
        sys,
        dg,
        TAG_EXPR,
        di.wrapping_mul(100),
        c.wrapping_mul(100).wrapping_add(0x63),
        d,
        e,
        si.wrapping_mul(100),
    ); // 'EXPR'
    thing_dispatch(
        heap,
        sys,
        dg,
        TAG_POSE,
        di.wrapping_mul(100),
        c.wrapping_mul(100).wrapping_add(0x63),
        d,
        e,
        si.wrapping_mul(100),
    ); // 'POSE'
    thing_dispatch(
        heap,
        sys,
        dg,
        TAG_IM08,
        di.wrapping_mul(1000),
        c.wrapping_mul(1000).wrapping_add(0x3e7),
        d,
        e,
        si.wrapping_mul(1000),
    ); // 'Im08'
    thing_dispatch(
        heap,
        sys,
        dg,
        TAG_STR,
        di.wrapping_mul(10).wrapping_add(0x1388),
        c.wrapping_mul(10).wrapping_add(0x1391),
        0, // the 66 6a 00 dword-0 push takes the d/e slots
        0,
        si.wrapping_mul(10).wrapping_add(0x1388),
    ); // 'STR#'
}

/// SI04C1 `MakeSceneThings` @ 0x04c1 (96 B; decomp FUN_10f0_04c1) — the
/// 2-tag invoker: the SCNE pass-through and the 0xa-scale 'Im08'.
#[allow(clippy::too_many_arguments)]
pub fn make_scene_things(
    heap: &mut Heap,
    sys: &mut impl WorldSys,
    dg: &WorldDgroup,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
    e: u16,
) {
    let si = a; //  0x04d4
    let di = b; //  0x04d7
    thing_dispatch(heap, sys, dg, TAG_SCNE, di, c, d, e, si); // 'SCNE'
    thing_dispatch(
        heap,
        sys,
        dg,
        TAG_IM08,
        di.wrapping_mul(10),
        c.wrapping_mul(10).wrapping_add(9),
        d,
        e,
        si.wrapping_mul(10),
    ); // 'Im08'
}

/// WD05F9 `ThingsVtConstruct` @ 0x05f9 (708 B; EH) — the 7-global
/// vtable construct: SEVEN identical arms (i = 0..6; states 0xe/6,
/// 0x1e/0x16, 0x2e/0x26, 0x3e/0x36, 0x4e/0x46, 0x5e/0x56, 0x6e/0x66):
/// `g = ObjVt4(G[i]); if (g) { gInstCount += tallyHelper2(g, 0); ARM;
/// ObjVt0(g, 3); DISARM; }`. The state cell writes ride (the EH park).
#[allow(unused_assignments)]
pub fn things_vt_construct(sys: &mut impl WorldSys, tally: &mut Tally, dg: &WorldDgroup) {
    let mut state: u16 = 0; // [bp-0x30] the EH state cell
    let o0 = sys.obj_vt4(dg.g(0)); //                       0x0616
    if o0.0 != 0 {
        //  0x0634
        tally.0 += sys.tally_helper2(o0, 0) as i32; //      0x063b
        state = 0xe; //                                     0x0655
        sys.obj_vt0(o0, 3); //                              0x065a
        state = 6; //                                       0x066e
    }
    let o1 = sys.obj_vt4(dg.g(1)); //                       0x0675
    if o1.0 != 0 {
        tally.0 += sys.tally_helper2(o1, 0) as i32; //      0x069a
        state = 0x1e; //                                    0x06b4
        sys.obj_vt0(o1, 3); //                              0x06b9
        state = 0x16; //                                    0x06cd
    }
    let o2 = sys.obj_vt4(dg.g(2)); //                       0x06d4
    if o2.0 != 0 {
        tally.0 += sys.tally_helper2(o2, 0) as i32; //      0x06f9
        state = 0x2e; //                                    0x0713
        sys.obj_vt0(o2, 3); //                              0x0718
        state = 0x26; //                                    0x072c
    }
    let o3 = sys.obj_vt4(dg.g(3)); //                       0x0733
    if o3.0 != 0 {
        tally.0 += sys.tally_helper2(o3, 0) as i32; //      0x0758
        state = 0x3e; //                                    0x0772
        sys.obj_vt0(o3, 3); //                              0x0777
        state = 0x36; //                                    0x078b
    }
    let o4 = sys.obj_vt4(dg.g(4)); //                       0x0792
    if o4.0 != 0 {
        tally.0 += sys.tally_helper2(o4, 0) as i32; //      0x07b7
        state = 0x4e; //                                    0x07d1
        sys.obj_vt0(o4, 3); //                              0x07d6
        state = 0x46; //                                    0x07ea
    }
    let o5 = sys.obj_vt4(dg.g(5)); //                       0x07f1
    if o5.0 != 0 {
        tally.0 += sys.tally_helper2(o5, 0) as i32; //      0x0816
        state = 0x5e; //                                    0x0830
        sys.obj_vt0(o5, 3); //                              0x0835
        state = 0x56; //                                    0x0849
    }
    let o6 = sys.obj_vt4(dg.g(6)); //                       0x0850
    if o6.0 != 0 {
        tally.0 += sys.tally_helper2(o6, 0) as i32; //      0x0875
        state = 0x6e; //                                    0x088f
        sys.obj_vt0(o6, 3); //                              0x0894
        state = 0x66; //                                    0x08a8
    }
    let _ = (state, o0, o1, o2, o3, o4, o5, o6); // the EH park + the (void) casts
}

/// The WS0995 catalog's far-string 4-word marshal (`SND4(a, b, name,
/// c)`): `ThingDispatch(0x20646e73L, a, b, FP_OFF(name), 0, c)` — the
/// pushes ride `c, name-off, name-seg, b` (byte-cited 0x0b80-0x0b91);
/// the DS base is the fixup-masked 0.
fn snd4(heap: &mut Heap, sys: &mut impl WorldSys, dg: &WorldDgroup, a: u16, b: u16, name_ofs: u16, c: u16) {
    thing_dispatch(heap, sys, dg, TAG_SND, a, b, name_ofs, 0, c);
}

/// WS0995 `BuildWorldCatalog` @ 0x0995 (1270 B; EH) — the world
/// catalog builder: PHASE 1 (the seven `FarAlloc(0x10)` + reg +
/// `gInstCount -= 6` create arms storing G0..G6) then THE CATALOG
/// (the 'snd '/'ACTR'/0x03b7/'SCNE'/0x04c1 call run) and THE VERSION
/// GATE (0x0d776 → the 0x2c branch A with the shared-tail FLAG row /
/// the 0x3f branch B).
#[allow(unused_assignments)]
pub fn build_world_catalog(heap: &mut Heap, sys: &mut impl WorldSys, tally: &mut Tally, dg: &mut WorldDgroup) {
    let mut state: u16 = 0; // [bp-0x30]
    // PHASE 1 — the seven create arms (0x09b2..0x0b73).
    let o0 = sys.far_alloc(heap, SZ_CATALOG_10).unwrap_or(0); // 0x09b2
    if o0 != 0 {
        state = 0xe;
        sys.reg_obj(o0); //                                 0x09cb
        tally.0 -= 6; //                                    0x09d9
        state = 6;
    }
    dg.thing_globals[0] = FarPtr(o0); //             0x09e7
    let o1 = sys.far_alloc(heap, SZ_CATALOG_10).unwrap_or(0); // 0x09f4
    if o1 != 0 {
        state = 0x1e;
        sys.reg_obj(o1); //                                 0x0a0d
        tally.0 -= 6;
        state = 0x16;
    }
    dg.thing_globals[1] = FarPtr(o1); //             0x0a29
    let o2 = sys.far_alloc(heap, SZ_CATALOG_10).unwrap_or(0); // 0x0a36
    if o2 != 0 {
        state = 0x2e;
        sys.reg_obj(o2); //                                 0x0a4f
        tally.0 -= 6;
        state = 0x26;
    }
    dg.thing_globals[2] = FarPtr(o2); //             0x0a6b
    let o3 = sys.far_alloc(heap, SZ_CATALOG_10).unwrap_or(0); // 0x0a78
    if o3 != 0 {
        state = 0x3e;
        sys.reg_obj(o3); //                                 0x0a8c
        tally.0 -= 6;
        state = 0x36;
    }
    dg.thing_globals[3] = FarPtr(o3); //             0x0aad
    let o4 = sys.far_alloc(heap, SZ_CATALOG_10).unwrap_or(0); // 0x0aba
    if o4 != 0 {
        state = 0x4e;
        sys.reg_obj(o4); //                                 0x0ace
        tally.0 -= 6;
        state = 0x46;
    }
    dg.thing_globals[4] = FarPtr(o4); //             0x0aef
    let o5 = sys.far_alloc(heap, SZ_CATALOG_10).unwrap_or(0); // 0x0afc
    if o5 != 0 {
        state = 0x5e;
        sys.reg_obj(o5); //                                 0x0b10
        tally.0 -= 6;
        state = 0x56;
    }
    dg.thing_globals[5] = FarPtr(o5); //             0x0b31
    let o6 = sys.far_alloc(heap, SZ_CATALOG_10).unwrap_or(0); // 0x0b3e
    if o6 != 0 {
        state = 0x6e;
        sys.reg_obj(o6); //                                 0x0b52
        tally.0 -= 6;
        state = 0x66;
    }
    dg.thing_globals[6] = FarPtr(o6); //             0x0b73
    let _ = (state, o0, o1, o2, o3, o4, o5, o6);

    // PHASE 2 — the catalog run (0x0b92..0x0d29).
    snd4(heap, sys, dg, 0x64, 0x257, 0x212d, 0x64); //                0x0b92
    snd4(heap, sys, dg, 0x259, 0x36b, 0x2134, 0x259); //              0x0bac
    snd4(heap, sys, dg, 0x385, 0x3f9, 0x213b, 0x385); //              0x0bc6
    snd4(heap, sys, dg, 0x3fa, 0x46a, 0x2142, 0x3fa); //              0x0be0
    snd4(heap, sys, dg, 0x46b, 0x5b9, 0x2149, 0x46b); //              0x0bfa
    thing_dispatch(heap, sys, dg, TAG_ACTR, 0, 0, 0, 0, 0); //  0x0c10 'ACTR' (the 66 6a 00 dword-0 takes p5/p4)
    make_default_things(heap, sys, dg, 1, 0xb, 5, 0x2150, 0); //      0x0c21 (the far-string (off,seg) marshal: d=0x2150, e=DSSEG 0)
    snd4(heap, sys, dg, 0x2af8, 0x3e7f, 0x2158, 0x2af8); //           0x0c3b
    make_default_things(heap, sys, dg, 0x10, 6, 8, 0x2160, 0); //     0x0c4c
    snd4(heap, sys, dg, 0x3e80, 0x4a37, 0x2168, 0x3e80); //           0x0c66
    make_default_things(heap, sys, dg, 0x13, 9, 0xc, 0x2170, 0); //   0x0c77
    snd4(heap, sys, dg, 0x4a38, 0x59d7, 0x2178, 0x4a38); //           0x0c91
    thing_dispatch(heap, sys, dg, TAG_SCNE, 9, 9, 0, 9, 9); //   0x0ca7 'SCNE' (the dword-0 takes p4/p5)
    make_scene_things(heap, sys, dg, 0x23, 0xb, 0x1c, 0x2180, 0); //  0x0cb8
    snd4(heap, sys, dg, 0x5ff, 0x610, 0x2188, 0x5ff); //              0x0cd2
    make_scene_things(heap, sys, dg, 0x35, 0x1d, 0x2a, 0x2190, 0); // 0x0ce3
    snd4(heap, sys, dg, 0x611, 0x61e, 0x2198, 0x611); //              0x0cfd
    thing_dispatch(heap, sys, dg, TAG_ROLE, 1, 0x1b, 0, 1, 1); // 0x0d13 'ROLE' (the dword-0 takes p4/p5)
    thing_dispatch(heap, sys, dg, TAG_HBBY, 1, 0x1d, 0, 1, 1); // 0x0d29 'HBBY' (the dword-0 takes p4/p5)

    // THE VERSION GATE (0x0d2f-0x0d4c).
    let ver = sys.version_word_query(VERSION_QUERY_OFS); // 0x0d35
    if ver != VERSION_GATE {
        // BRANCH A (0x0d4e..0x0d91) — the shared-tail FLAG row: 0x0d91
        // jmps INTO branch B's push-cs/call triple (the BCC
        // duplicate-sequence share; the render writes both calls in
        // full and eats the byte delta at 0x0e76).
        dg.catalog_ofs = CATALOG_OFS_A; //                  0x0d4e
        make_scene_things(heap, sys, dg, 0x1e, 0x2b, 0x2f, 0x21a0, 0); // 0x0d62
        snd4(heap, sys, dg, 0x5fa, 0x5fe, 0x21a8, 0x5fa); //          0x0d7c
        thing_dispatch(heap, sys, dg, TAG_SNDF, 0, 0xd, 0, 0, 0); // 0x0d91 'sndF' (the dword-0 at 0x0d84)
    } else {
        // BRANCH B (0x0d94..0x0e83).
        dg.catalog_ofs = CATALOG_OFS_B; //                  0x0d94
        make_default_things(heap, sys, dg, 1, 0xd, 0x16, 0x21b0, 0); // 0x0da8
        snd4(heap, sys, dg, 0x59d8, 0x5dbf, 0x21b8, 0x59d8); //       0x0dc2
        snd4(heap, sys, dg, 0x7d0, 0x2af7, 0x21c0, 0x7d0); //         0x0ddc
        make_scene_things(heap, sys, dg, 0xb, 0x2b, 0x3d, 0x21c8, 0); // 0x0ded
        snd4(heap, sys, dg, 0x5e7, 0x5f9, 0x21d0, 0x5e7); //          0x0e07
        make_scene_things(heap, sys, dg, 0x1e, 0x3e, 0x42, 0x21d8, 0); // 0x0e18
        snd4(heap, sys, dg, 0x5fa, 0x5fe, 0x21e0, 0x5fa); //          0x0e32
        thing_dispatch(heap, sys, dg, TAG_SNDF, 0, 0xd, 0x21e8, 0, 0); // 0x0e49
        thing_dispatch(heap, sys, dg, TAG_ROLE, 0x1c, 0x30, 0x21f0, 0, 0x1c); // 0x0e60
        thing_dispatch(heap, sys, dg, TAG_HBBY, 0x1e, 0x37, 0x21f8, 0, 0x1e); // 0x0e77
    }
}

// ---------------------------------------------------------------------------
// Band 0x1180 — world-info (ord 49).
// ---------------------------------------------------------------------------

/// PM0280 fn3 `Ord49Ctor3` @ 0x0280 (335 B; EH cell 0x2e24): the trio
/// registration, `New(0x14)`, the Ord2 chain (Pair/Relay/Relay/Tail).
pub fn ord49_ctor3(heap: &mut Heap, sys: &mut impl WorldSys, n: FarPtr) -> Far {
    sys.trio_reg55(); //                                    0x0283
    let p = sys.far_alloc(heap, SZ_ORD49_REC).unwrap_or(0); // 0x0293
    sys.ord2_pair(p, n); //                                 0x02b5
    sys.ord2_relay(p); //                                   0x02d1
    sys.ord2_relay(p); //                                   0x02e1
    sys.ord2_tail(p); //                                    0x02f5
    p
}

/// PM0280 fn8 `Ord49Build8` @ 0x0786 (465 B): the null→New(0xb2) arm,
/// Ord7Add, the vt set (0x103c / 0 fx ord49:0x1034), the FOUR
/// TextListInit34 inits, the ten word clears [0x32..0x44], the fifteen
/// LONG stores (the -1L seeds), the +0x1e clear and gInstCount++ (the
/// tail: on ALL paths — the alloc-fail arm returns 0 AFTER the +1).
pub fn ord49_build8(heap: &mut Heap, sys: &mut impl WorldSys, tally: &mut Tally, p_in: Far) -> Far {
    let mut p = p_in;
    if p == 0 {
        //  0x0797
        match sys.far_alloc(heap, SZ_ORD49_B2) {
            //  0x07a1
            Some(q) => {
                p = q;
                heap.put(p, Obj::WorldInfo(Box::default()));
            }
            None => {
                //  0x07b1 je 0x947 — the tail: +1, return p (= 0)
                tally.0 += 1; //                            0x0947
                return 0;
            }
        }
    }
    sys.ord7_add(p); //                                     0x07bb
    {
        let w = heap.world_info_mut(p).expect("the ord49 world-info slot");
        w.set_word(2, 0); //                                0x07c6 fx ord49:0x1034
        w.set_word(0, ORD49_VT_103C); //                    0x07cc the vt set
        sys.text_list_init34(FieldAddr::of(p).add(0x22), FarPtr::NULL); // 0x07de
        sys.text_list_init34(FieldAddr::of(p).add(0x46), FarPtr::NULL); // 0x07f4
        sys.text_list_init34(FieldAddr::of(p).add(0x6a), FarPtr::NULL); // 0x0809
        sys.text_list_init34(FieldAddr::of(p).add(0x8e), FarPtr::NULL); // 0x081e
        w.set_word(0x32, 0); //                             0x0828
        w.set_word(0x34, 0); //                             0x0831
        w.set_word(0x36, 0); //                             0x083a
        w.set_word(0x38, 0); //                             0x0843
        w.set_word(0x3a, 0); //                             0x084c
        w.set_word(0x3c, 0); //                             0x0855
        w.set_word(0x3e, 0); //                             0x085e
        w.set_word(0x40, 0); //                             0x0867
        w.set_word(0x42, 0); //                             0x0870
        w.set_word(0x44, 0); //                             0x0879
        w.set_dword(0x56, 0xffff_ffff); //                  0x0882 -1L
        w.set_dword(0x5a, 0xffff_ffff); //                  0x088e -1L
        w.set_dword(0x5e, 0); //                            0x089a
        w.set_dword(0x62, 0); //                            0x08a6
        w.set_dword(0x66, 0); //                            0x08b2
        w.set_dword(0x7a, 0xffff_ffff); //                  0x08be -1L
        w.set_dword(0x7e, 0xffff_ffff); //                  0x08ca -1L
        w.set_dword(0x82, 0); //                            0x08d6
        w.set_dword(0x86, 0); //                            0x08e0
        w.set_dword(0x8a, 0); //                            0x08ed
        w.set_dword(0x9e, 0xffff_ffff); //                  0x08fd -1L
        w.set_dword(0xa2, 0xffff_ffff); //                  0x090a -1L
        w.set_dword(0xa6, 0); //                            0x0917
        w.set_dword(0xaa, 0); //                            0x0924
        w.set_dword(0xae, 0); //                            0x0931
        w.set_dword(0x1e, 0); //                            0x093e
    }
    tally.0 += 1; //                                        0x0947 (the tail — all paths)
    p //                                                    0x094d dx:ax
}

/// PM0280 fn9 `Ord49Dtor9` @ 0x0957 (246 B): gInstCount−− FIRST, the
/// vt reset, the freshobj triple Delete1 ([0]→[4]→itself), the FOUR
/// EntryRelease34s in 0x8e→0x6a→0x46→0x22 order, Ord7Rel, the flag&1
/// Delete1.
pub fn ord49_dtor9(heap: &mut Heap, sys: &mut impl WorldSys, tally: &mut Tally, p: Far, flags: u16) {
    let si = flags;
    tally.0 -= 1; //                                        0x096c
    if p == 0 {
        return; //                                          0x0972 je 0xa48
    }
    {
        let w = heap.world_info_mut(p).expect("the ord49 world-info slot");
        w.set_word(2, 0); //                                0x097e fx ord49:0x1034
        w.set_word(0, ORD49_VT_103C); //                    0x0984 the vt reset
        let fo = w.dword(0x1e) as Far; //                   0x098c (the freshobj HANDLE slot)
        if fo != 0 {
            let fresh = heap.fresh_rec(fo).expect("the freshobj slot");
            sys.far_free(fresh.dword(0) as Far); //         0x09a2 Delete1(fo->[0]) — the raw AllocCopy value
            sys.far_free(fresh.dword(4) as Far); //         0x09b9 Delete1(fo->[4])
            sys.far_free(fo); //                            0x09cc Delete1(fo)
            heap.free(fo);
        }
    }
    sys.entry_release34(FieldAddr::of(p).add(0x8e), 2); //  0x09e0
    sys.entry_release34(FieldAddr::of(p).add(0x6a), 2); //  0x09f4
    sys.entry_release34(FieldAddr::of(p).add(0x46), 2); //  0x0a08
    sys.entry_release34(FieldAddr::of(p).add(0x22), 2); //  0x0a1c
    sys.ord7_rel(p, 0); //                                  0x0a2c
    if si & 1 != 0 {
        //  0x0a34
        sys.far_free(p); //                                 0x0a40
        heap.free(p);
    }
}

/// PM0280 fn10 `Ord49Load10` @ 0x0a4d (1311 B) — THE LOADER: the key
/// store, Ord7Load, the Xfer34 chain (0xe/0x22/0x46/0x6a/0x8e), the
/// Ord7Get word chain (0x32..0x3c then 0x3e..0x44), the Ord7Pair2
/// chain (the pairs/LONGs at 0x56..0xae), the freshobj New(0x2e), the
/// two AllocCopy rows, the freshobj clears + the field-copy block
/// (the movsx WORD→LONG laws at 0x14/0x10), Ord7Tail.
pub fn ord49_load10(heap: &mut Heap, sys: &mut impl WorldSys, p: Far, a: u16, rec: FarPtr) {
    let si = a; //                                          0x0a60
    heap.world_info_mut(p).expect("the ord49 world-info slot").set_word(8, si); // 0x0a66
    sys.ord7_load(p, si, rec, 0); //                        0x0a77
    let v = sys.ord7_pair(p);
    sys.xfer34(FieldAddr::of(p).add(0xe), v); //            0x0a99
    let v = sys.ord7_pair(p);
    sys.xfer34(FieldAddr::of(p).add(0x22), v); //           0x0abb
    {
        let w = heap.world_info_mut(p).expect("the ord49 world-info slot");
        w.set_word(0x32, sys.ord7_get(p)); //               0x0ac9
        w.set_word(0x34, sys.ord7_get(p)); //               0x0ade
        w.set_word(0x36, sys.ord7_get(p)); //               0x0af3
        w.set_word(0x38, sys.ord7_get(p)); //               0x0b08
        w.set_word(0x3a, sys.ord7_get(p)); //               0x0b1d
        w.set_word(0x3c, sys.ord7_get(p)); //               0x0b32
    }
    let v = sys.ord7_pair(p);
    sys.xfer34(FieldAddr::of(p).add(0x46), v); //           0x0b5b
    {
        let w = heap.world_info_mut(p).expect("the ord49 world-info slot");
        w.set_far_slot(0x56, sys.ord7_pair2(p)); //         0x0b69
        w.set_far_slot(0x5a, sys.ord7_pair2(p)); //         0x0b82
        w.set_dword(0x5e, sys.ord7_pair2(p).0); //          0x0b9b (the (LONG)(unsigned long) shl/shrd pack)
        w.set_dword(0x62, sys.ord7_pair2(p).0); //          0x0bbb
        w.set_dword(0x66, sys.ord7_pair2(p).0); //          0x0bda
    }
    let v = sys.ord7_pair(p);
    sys.xfer34(FieldAddr::of(p).add(0x6a), v); //           0x0c0c
    {
        let w = heap.world_info_mut(p).expect("the ord49 world-info slot");
        w.set_far_slot(0x7a, sys.ord7_pair2(p)); //         0x0c1a
        w.set_far_slot(0x7e, sys.ord7_pair2(p)); //         0x0c33
        w.set_dword(0x82, sys.ord7_pair2(p).0); //          0x0c4d
        w.set_dword(0x86, sys.ord7_pair2(p).0); //          0x0c6d
        w.set_dword(0x8a, sys.ord7_pair2(p).0); //          0x0c8d
    }
    let v = sys.ord7_pair(p);
    sys.xfer34(FieldAddr::of(p).add(0x8e), v); //           0x0cc1
    {
        let w = heap.world_info_mut(p).expect("the ord49 world-info slot");
        w.set_far_slot(0x9e, sys.ord7_pair2(p)); //         0x0ccf
        w.set_far_slot(0xa2, sys.ord7_pair2(p)); //         0x0cea
        w.set_dword(0xa6, sys.ord7_pair2(p).0); //          0x0d05
        w.set_dword(0xaa, sys.ord7_pair2(p).0); //          0x0d25
        w.set_dword(0xae, sys.ord7_pair2(p).0); //          0x0d45
        w.set_word(0x3e, sys.ord7_get(p)); //               0x0d65
        w.set_word(0x40, sys.ord7_get(p)); //               0x0d7a
        w.set_word(0x42, sys.ord7_get(p)); //               0x0d8f
        w.set_word(0x44, sys.ord7_get(p)); //               0x0da4
    }
    let fo = sys.far_alloc(heap, SZ_FRESH_2E).unwrap_or(0); // 0x0db5
    if fo != 0 {
        heap.put(fo, Obj::FreshRec(Box::default()));
    }
    heap.world_info_mut(p).expect("the ord49 world-info slot").set_dword(0x1e, fo); // 0x0db5-0x0dbf
    let tmp6 = heap.world_info(p).expect("the ord49 world-info slot").dword(0x12) as i32; // 0x0dcb
    let copy = sys.alloc_copy4080(tmp6.wrapping_add(1) as u16); // 0x0dd9
    if fo != 0 {
        heap.fresh_rec_mut(fo).expect("the freshobj slot").set_dword(0, copy.0); // 0x0de8/0x0dec
    }
    sys.copy_mem1(copy, heap.world_info(p).expect("the ord49 world-info slot").far_slot(0x16)); // 0x0e08
    let tmp6 = heap.world_info(p).expect("the ord49 world-info slot").dword(0x26) as i32; // 0x0e13
    let copy = sys.alloc_copy4080(tmp6.wrapping_add(1) as u16); // 0x0e21
    if fo != 0 {
        heap.fresh_rec_mut(fo).expect("the freshobj slot").set_dword(4, copy.0); // 0x0e30/0x0e34
    }
    sys.copy_mem1(copy, heap.world_info(p).expect("the ord49 world-info slot").far_slot(0x2a)); // 0x0e52
    if fo != 0 {
        // (the null arm is the port's allocation-failure seam — the C
        // would write through 0:0)
        let v14 = w_movsx(heap, p, 0x32); //                 0x0e9a the movsx
        let v10 = w_movsx(heap, p, 0x3a); //                 0x0ee5 the movsx
        let (w34, w36, w38, w3c, w8, w3e, w40, w42, w44) = {
            let w = heap.world_info(p).expect("the ord49 world-info slot");
            (
                w.word(0x34),
                w.word(0x36),
                w.word(0x38),
                w.word(0x3c),
                w.word(8),
                w.word(0x3e),
                w.word(0x40),
                w.word(0x42),
                w.word(0x44),
            )
        };
        let fresh = heap.fresh_rec_mut(fo).expect("the freshobj slot");
        fresh.set_dword(8, 0); //                           0x0e61
        fresh.set_dword(0xc, 0); //                         0x0e71
        fresh.set_dword(0x18, 0); //                        0x0e81
        fresh.set_dword(0x14, v14 as u32); //               0x0e9a the movsx
        fresh.set_word(0x1c, w34); //                       0x0ead
        fresh.set_word(0x1e, w36); //                       0x0ebf
        fresh.set_word(0x20, w38); //                       0x0ed1
        fresh.set_dword(0x10, v10 as u32); //               0x0ee5 the movsx
        fresh.set_word(0x22, w3c); //                       0x0ef8
        fresh.set_word(0x24, w8); //                        0x0f0a
        fresh.set_word(0x26, w3e); //                       0x0f1c
        fresh.set_word(0x28, w40); //                       0x0f2e
        fresh.set_word(0x2a, w42); //                       0x0f40
        fresh.set_word(0x2c, w44); //                       0x0f52
    }
    sys.ord7_tail(p); //                                    0x0f5c
}

/// The `(LONG)(int)*(WORD far *)(p + off)` movsx read (the loader's
/// two sign-extended field copies).
fn w_movsx(heap: &Heap, p: Far, off: u16) -> i32 {
    heap.world_info(p).expect("the ord49 world-info slot").word(off) as i16 as i32
}

/// PM0280 fn14 `Ord49Rel14` @ 0x0f9c: the Ord24Ins(0xc, 0, p).
pub fn ord49_rel14(sys: &mut impl WorldSys, p: Far) {
    sys.ord24_ins(0xc, 0, p); //                            0x0fb0
}

/// PM0280 fn15 `Ord49Find15` @ 0x0fdd: the Ord24Find(0xc, [WORD]p) —
/// the pointer's offset word.
pub fn ord49_find15(sys: &mut impl WorldSys, p: Far) -> u16 {
    sys.ord24_find(0xc, p as u16) //                        0x0fdd
}

// -- PN1094 ----------------------------------------------------------------

/// PN1094 fn23 `Ord49NodeCtor23` @ 0x12a8 (130 B): `New(0x18)`, the
/// Ord49Relay16f1 vt-stamp call, Ord9Init, the Relay1a26 pair.
pub fn ord49_node_ctor23(heap: &mut Heap, sys: &mut impl WorldSys) -> Far {
    let p = sys.far_alloc(heap, SZ_NODE_18).unwrap_or(0); // 0x12bc
    sys.ord49_relay16f1(p); //                              0x12c8
    sys.ord9_init(p); //                                    0x12d6
    sys.ord49_relay1a26(p); //                              0x12e2
    sys.ord49_relay1a26(p); //                              0x12ee
    p
}

/// PN1094 fn24 `Ord49NodeDtor24` @ 0x132a (104 B): the Relay1a26 pair,
/// Ord9Rel, Delete1.
pub fn ord49_node_dtor24(heap: &mut Heap, sys: &mut impl WorldSys, p: Far) {
    sys.ord49_relay1a26(p); //                              0x1338
    sys.ord49_relay1a26(p); //                              0x1344
    sys.ord9_rel(p); //                                     0x1352
    sys.far_free(p); //                                     0x1360
    heap.free(p);
}

/// PN1094 fn26 `Ord49Throw26` @ 0x1751 (234 B; EH cell 0x2e48) — THE
/// THROW WRAPPER: the trio registration, the StrLit on DGROUP 0x2e6e,
/// the h == -1 throw path (ErrFill54 ord54:0x0f2e + Throw55
/// ord55:0x18c9 with the ord8:0x1bbf cell) — the render's `h` is the
/// 0 shape stub, so the arm stays dead — then the 0x17c5-0x1838
/// Concat34/Assign34/Cmp34 chain on the trio bufs (unrendered).
pub fn ord49_throw26(sys: &mut impl WorldSys, this: Far, dst: FarPtr, src: FarPtr) {
    let _ = (this, dst, src);
    sys.trio_reg55(); //                                    0x175d cell 0x2e48
    sys.str_lit1(FarPtr::NULL, 5, FarPtr(DG_2E6E as u32)); // 0x1775
    let h: u16 = 0; // the shape (ax)
    if h == 0xffff {
        //  0x1779 cmp -1 (dead — the render's shape stub)
        sys.err_fill54(FarPtr::NULL, 0, 0, 0, 5, -1, 0); // 0x179c ord54:0x0f2e
        sys.throw55(FarPtr::NULL, LIT_1BBF as i16 as i32); // 0x17b1 ord55:0x18c9
    }
    // 0x17c5-0x1838: Concat34/Assign34/Cmp34 chain on the trio bufs.
}

/// PN1094 fn27 `Ord49Relay27` @ 0x183b (84 B): the Ord45GetA/GetB pair
/// on the world pair ([0x4f50]/[0x4f52] — the actor::WORLD_PAIR
/// datum); the 0x1872-0x188e [p+0x44]/[p+0x46]/[p+0x48] stores ride
/// the header (unrendered).
pub fn ord49_relay27(sys: &mut impl WorldSys, p: Far) {
    let _ = p;
    sys.ord45_get_a(crate::actor::WORLD_PAIR); //           0x1851
    sys.ord45_get_b(crate::actor::WORLD_PAIR); //           0x1869
}

/// PN1094 fn28 `Ord49Relay28` @ 0x188f (138 B): the double relay —
/// Ord45GetA + Ord44Vt (ord44:0x2cb2), Ord45GetB + Ord44Vt2
/// (ord44:0x2c81).
pub fn ord49_relay28(sys: &mut impl WorldSys, p: Far) {
    let _ = p;
    sys.ord45_get_a(crate::actor::WORLD_PAIR);
    sys.ord44_vt(crate::actor::WORLD_PAIR); //              0x189f ord44:0x2cb2
    sys.ord45_get_b(crate::actor::WORLD_PAIR);
    sys.ord44_vt2(crate::actor::WORLD_PAIR); //             0x18d5 ord44:0x2c81
}

/// PN1094 fn29 `Ord49Load29` @ 0x1919 (TRUE 269 B) — the loader: `New
/// (0x49)`, Ord9Pair, the Relay1a26 pair, the StrCtor on [rec+8] (the
/// ax the render's `si` rides) with the != 1 throw path (ErrFill54 +
/// Throw55, ord8:0x19d1), the Ord12Get tail.
pub fn ord49_load29(heap: &mut Heap, sys: &mut impl WorldSys, rec: FarPtr) -> Far {
    let p = sys.far_alloc(heap, SZ_NODE49).unwrap_or(0); // 0x1927
    sys.ord9_pair(p); //                                    0x1931
    sys.ord49_relay1a26(p); //                              0x193d
    sys.ord49_relay1a26(p); //                              0x1949
    let n = sys.read_dword_field(rec, 8);
    let si = sys.str_ctor(FarPtr::NULL, FarPtr::NULL, FarPtr::NULL, n as i32); // 0x1969
    if si != 1 {
        //  0x196d cmp si,1
        sys.err_fill54(FarPtr::NULL, 0, 0, 0, 5, -1, 0);
        sys.throw55(FarPtr::NULL, LIT_19D1 as i16 as i32);
    }
    sys.ord12_get(FarPtr::NULL); //                         0x19c3 ord12:0x0641
    p
}
