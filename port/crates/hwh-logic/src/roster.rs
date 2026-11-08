//! law: THE CAST ROSTER — the cast-member / cast-list object bands, the
//! animation band, and the pose-icon filmstrip / flip / animation-picker
//! derivations (src2 wave 2, lane D). Ported function-for-function:
//!
//! * **band MAIN16 0x10c8** (gid 0x10c8, ord 26 @ 0x0000, 3633 B, 26
//!   fixups, md5 42c8e2e5) — the cast-MEMBER family. The whole band shares
//!   the {0x1f8b, 0x1fff} APIV/vt table as its data block (25/22 fixups
//!   land in it; `EC1354`'s data block = `EG1CA2`'s: 116 B, md5 43de4d24,
//!   byte-equal ord 27 @ 0x0dd4):
//!   [`EC1354`] fns 13–16 — `CastNew` @0x1354 (435 B: the 0x64 cast
//!   RECORD, the vt pairs at +0/+0x18, the two embedded text lists at
//!   +0x44 (the member NAME) / +0x54 (the member LINE), the space-skip
//!   law, the 30-entry line clamp), `CastFree` @0x14f1, `CastDup` @0x1519
//!   (the copy ctor with the −0x15 tally refund), `CastFieldSet` @0x156d;
//!   [`ED1814`] fn17 `CastTextLoad` @0x1814 (269 B) — THE ROW'S DISPLAY
//!   TEXT: `RecFmt(ds:0x1e42, 0x11, line, name)` joins the two fetched
//!   lists and the result is appended into the record's OWN list base;
//!   [`EG1CA2`] fn25 `CastImport` @0x1ca2 (318 B) — THE SCENE IMPORTER:
//!   the two 31-byte DGROUP template records (ds:0x1e00/0x1e20) are copied
//!   onto the stack, `ScanFields(key = rec->+8, fmt ds:0x1e52)` fills
//!   them, `nf != 3` → the error pair, and each template is
//!   init→adopt→release→FETCH→re-adopt into the member's list;
//!   [`EB0B10`] fn09 `CacheLoad` @0x0b10 (1219 B — the segment's biggest
//!   fn) — THE RESOURCE CACHE LOADER: the 0x1e-byte record, the 0xfffa
//!   tag walk (the signed-char WORD compare), the 0x11 record-type gate,
//!   the 17-word scrambled `Rec34` date-record template, the flag ladder
//!   (1 = the 0x1e window fits, 2 = the seek landed at hi, 4 = no typed
//!   record, 8 = the line list non-empty), the `flags == 0` arm (the 0x36
//!   ThingRefObj 0xd1 with both lists, −0xb tally) vs the 0x26 SceneObj
//!   0xd2 (−7), and the gCache arithmetic;
//!   [`ZH0048`]/[`ZI1124`] — the MenuEntryInit trio in the twin product
//!   (ZH ≡ ZI byte-equal; census placements 4/5/6 of 12 in both) —
//!   RECONCILED to `crate::actor::menu_entry_init_05a6/_0c18/_197d`
//!   (round 44): no new code, the coverage table records the mapping.
//! * **band MAIN16 0x10f8** (gid 0x10f8, ord 32 @ 0x0000, 177 B, 6
//!   fixups) — the cast-LIST object (the roster itself):
//!   [`HH025C`] fn03 `CastNew` @0x025c (the 0x37 roster: `CastClear19`
//!   on +0x27, the {0x1990, sel} vt pair, `CastSubNew(+0x17, 5L)` — THE
//!   FIVE WELLS — `ListNew33(+0x27, 5L)`, +0x23 = 0x80, +0x15 = 0) and
//!   fn04 `CastFree` @0x02f0 (220 B: the `di < 5` cell-release walk, the
//!   row list's slot-0, then the four list/sub releases). The census
//!   pins fns 27/28/29 as the cell-table machinery (`CastSubRelease`
//!   @0x1a09, `CastCellGet` @0x1aab, `CastSubNew` @0x1aed — the same-TU
//!   externs fn03/fn04 call); fns 5–25 are the bare CHX0A1E stub twin,
//!   the band's 42 fn slots span MAIN16 gid 0x10f8's whole inventory:
//!   [`HI03CC`] fns 05/06 `ScriptIdGet` @0x03cc / `ScriptIdPut` @0x03e6 —
//!   the script window's current-record handle (kind 4 at the [0x4f48]
//!   cell): the animation/script-editing window's key;
//!   [`HO0978`] fn14 `CastDump` @0x0978 — THE ANIMATION-PICKER ROWS: the
//!   [0x4f0c]+0x54c flush slot gets the ds:0x2220 head, then per row
//!   `(rec->+4, rec->+8 + rec->+4 - 1, rec->+8, r, ds:0x2229)` = (len,
//!   end, start, index), then the ds:0x2252 tail;
//!   [`ZQ0048`] — census placement 12 of 12, RECONCILED to
//!   `crate::actor::menu_entry_init_197d`.
//! * **band HH16 0x1030** (HH16.EXE, gid 0x1030, ord 7 @ 0x0000, 8219 B,
//!   segment md5 de90fd56, 130 fixups, ZERO imports; the 16-bYTE-IDENTICAL
//!   set's ord 7 — authored once for both products) — the ANIMATION band
//!   the pose-icon / flip UI reads:
//!   fn [0x0000,0x007a) `Ord7ListDtor` — the linked-node release walk
//!   (next = +0x17, +0x1b = 0, +0x17 = 0, the release vcall slot 0x1c
//!   with (m, lst, node->+0x14));
//!   fn [0x0f3e,0x1305) `Ord7StateCmp` (967 B, 20 long-jccs) — THE
//!   POSE/ANIMATION STATE COMPARE: the bound record at +0x08 (null → 0),
//!   then the class-word gate at +0x10 and the word fields X = 0x1a, 0x1c,
//!   0x1e, 0x20, 0x22, 0x24, 0x26, 0x28, 0x2a, 0x2c, 0x2e, 0x30, 0x36,
//!   0x3a, 0x34, 0x38 compared `st->+X` vs `st->+8->+X` in that order —
//!   all seventeen equal → 1: the picker's "this row IS the staged
//!   animation" law;
//!   fn [0x1f4f,0x1f64) `Ord7Stub` — the 21-B no-op stub (SIB x9).
//!   The band's census spans (0x007a..0x0152, 0x0152..0x08c9,
//!   0x08f0..0x0c4a, 0x1341..0x16a3, 0x16e5..0x18f3, 0x1a56..0x1cf3,
//!   0x1d63..0x1e61) carry NO src2 C body — gap-noted in the coverage
//!   table with their census cites.
//! * [`FD07BA`] (gid 0x10d8, ord 28) fns 23–28 — `SpriteNew`/`SpriteFree`/
//!   `SpriteDup`/`SpriteFmt`/`SpriteJoin`/`SpriteClassId` — ALREADY ported
//!   in `crate::actor` (round 49: `sprite_new`/`sprite_free`/`sprite_dup`/
//!   `sprite_fmt`/`sprite_join`/`sprite_class_id`); reconciled, never
//!   duplicated here.
//!
//! THE FILMSTRIP LAW (the editor's per-character pose-icon strip — the
//! derivation the GUI consumes; every input is a ported law, not a guess):
//! the strip's FIVE wells are the cast-list object's five-slot cell table
//! (`cast_list_new` → `cast_sub_new(+0x17, 5)`, the `di < 5` walk); the
//! four POSE wells carry the design's authored POSE rows
//! (`hwh_assets::cast`: id = design*100 + pose, the row = (facing, x,
//! name) — four on every one of the 22 designs, census-verified); the icon
//! art is the mini figure at cel `design*1000 + x*50 + 56` with the +57
//! RED-BAND twin (`crate::cel_resolution::CelResolver::pose_thumb_sel`);
//! THE FLIP is the +50 mirror selector of the SAME cel: armed when the
//! staged facing differs from the design's authored facing0 (ACTR word 11
//! = DB+0x1e = the actor-token field35 the DB initializes —
//! `hwh_assets::cast`; `cel_resolution::VARIANT_OR50`, `+50 ⇔ field37 ≠
//! field35` @ MAIN16 1050:1fd7; the corpus: ACTORS1 10/10 authored as the
//! POSE-facing complement, POSE.facing + facing0 = 3).
//!
//! The C's externs are host seams ([`RosterSys`]) — the wave-1 convention.
//! The DGROUP 0x10 tally cell is `gInstCount` in the 0x10c8 band's renders
//! and `gTally` in `EB0B10`'s: ONE shared cell, ONE counter here.

use crate::actor::{Far, FarPtr, FarList, Raw};
use crate::textlist::{TextList, Tally};
use hwh_assets::cast::CastDb;
use std::collections::BTreeMap;

// ---------------------------------------------------------------- the C's constants

/// `EC1354` 0x1367 / `EG1CA2` 0x1cc8: `FarAlloc(0x64)` — THE CAST RECORD.
pub const CASTREC_CB: u16 = 0x64;
/// `EC1354` 0x139f / `EG1CA2` 0x1cee: the tag word `CastInit` enters with.
pub const CAST_TAG: u16 = 0x11;
/// The vt pair cells of the record's LIST BASE (+0 = the offset word, +2 =
/// the selector word the C stores 0 to): `EC1354` 0x13a7..0x13be.
pub const CAST_VT0: u16 = 0x1f93;
/// The record's SECOND vt cell (+0x18) — the C's second base class.
pub const CAST_VT18: u16 = 0x1fef;
/// The embedded list members (`EC1354` 0x13c4..0x13eb `TextListInit`).
pub const CAST_OFF_NAME: u16 = 0x44;
pub const CAST_OFF_LINE: u16 = 0x54;
/// `EC1354` 0x14e8: the ctor's last store — the DIRTY byte the editor's
/// apply-to-DB path consumes.
pub const CAST_OFF_DIRTY: u16 = 0x41;
/// `EC1354` 0x14a5: the +0x54 clamp (above 0x1e = 30 entries).
pub const CAST_LINE_CLAMP: u32 = 0x1e;
/// `EC1354` 0x1449: the space-skip fmt cell (ds:0x1e40).
pub const DG_FMT_SPACE: u16 = 0x1e40;
/// `ED1814` 0x1861: the display-text fmt cell (ds:0x1e42). [VERIFY] the
/// grammar string lives in DGROUP ord 8 (0x1040) — the literal is unpinned.
pub const DG_FMT_TEXT: u16 = 0x1e42;
/// `EG1CA2` 0x1d84: the import grammar cell (ds:0x1e52, the ScanFields
/// fmt arg); 0x1d3d..0x1d5c: the two 31-byte TEMPLATE records the scan
/// fills (ds:0x1e00 / ds:0x1e20, block-moved in with `rep movsw` + `movsb`
/// = 31 bytes).
pub const DG_FMT_IMPORT: u16 = 0x1e52;
pub const DG_TMPL_A: u32 = 0x1e00;
pub const DG_TMPL_B: u32 = 0x1e20;
/// The 31-byte template record (`struct Rec31` — the scan's fill target).
pub const REC31_CB: usize = 0x1f;
/// `EC1354` fn16 / `ED1814` 0x1950 / `EG1CA2` 0x1dbf: the error literals
/// of the errFmt1 + RecFail10 pair (the 13-word ABI, the 10-byte errrec,
/// the 5 / 0xffff / 0x1bbf literals).
pub const LIT_1BF3: u16 = 0x1bf3;
pub const LIT_1BBF: u16 = 0x1bbf;
pub const LIT_1A05: u16 = 0x1a05;
pub const LIT_19D1: u16 = 0x19d1;
/// `EB0B10` 0x0e29: the `MsgSend29` miss notice (ds:0x1dec).
pub const DG_MSGDEC: u16 = 0x1dec;
/// `ED1814` 0x1861: `RecFmt`'s tag push (`6a 11`) + the 0x440-byte format
/// buffer the fn stages on the stack.
pub const FMT_CB: usize = 0x440;

/// `EB0B10` 0x0b10: the record buffer (`chk(0x36)`; the 0x1e-byte record
/// the loader reads — every consumer reads +0/+2 as words).
pub const REC_CB: usize = 0x1e;
/// `EB0B10` 0x0bae..0x0bac: the 0x1e-window flag (the C also sets the
/// `wrapped` BYTE cell at [bp-0x6d]).
pub const FL_SIZE: i32 = 1;
/// `EB0B10` 0x0b90: the seek-landed-at-hi flag.
pub const FL_SEEK2: i32 = 2;
/// `EB0B10` 0x0e1d: the "no record of this type" flag.
pub const FL_TYPE: i32 = 4;
/// `EB0B10` 0x0e91: the flag set when `RecIsEmpty(&l2)` is FALSE — the
/// flag is named for the test (FL_EMPTY in the render), the value is the
/// line list's NON-EMPTY state.
pub const FL_EMPTY: i32 = 8;
/// `EB0B10` 0x0bf3: the tag byte (the (WORD)(int)(signed char) compare
/// against 0xfffa — the byte that satisfies it is 0xfa).
pub const REC_TAG: u16 = 0xfffa;
/// `EB0B10` 0x0e80: the loop's terminators (NUL, CR 0xd, LF 0xa).
pub const REC_CR: u16 = 0xd;
pub const REC_LF: u16 = 0xa;
/// `EB0B10` 0x0c30: the found record's TYPE gate (`*(LONG*)(found+4)`).
pub const FOUND_TYPE11: u32 = 0x11;
/// `EB0B10` 0x0eea / 0x0ea5: the two arms' tags + record sizes.
pub const TAG_THINGREF: u16 = 0xd1;
pub const TAG_SCENE: u16 = 0xd2;
pub const SZ_THINGREF: u16 = 0x36;
pub const SZ_SCENE: u16 = 0x26;
/// `EB0B10` 0x0f20 / 0x0ed2: the arms' in-arm tally refunds.
pub const TALLY_THINGREF: i32 = 0xb;
pub const TALLY_SCENE: i32 = 7;
/// `EB0B10` 0x0cd0: `RecCtor`'s staged size (the 34-byte date record,
/// `cx = 0x22`).
pub const REC34_CB: usize = 34;
/// `EB0B10` 0x0c6a..0x0cca: THE SCRAMBLED DATE-RECORD BUILD — the 17 word
/// stores in the target's STORE ORDER and the value each writes (the
/// store-order law: f12 is written LAST).
pub const REC34_ORDER: [usize; 17] = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 14, 16, 13, 15, 12];
pub const REC34_VALUES: [u16; 17] = [
    0, 0, 0, 0xffff, 0xffff, 0xffff, 0, 9, 0, 0, 0, 0, 0xffff, 1, 0xffff, 1, 0,
];

/// `HH025C` 0x0274: `FarAlloc(0x37)` — THE CAST-LIST (ROSTER) OBJECT: the
/// 0x17 header, the 0xc sub-cell header at +0x17, the +0x23 dword, the
/// 0x10 row-list header at +0x27 (0x27 + 0x10 = 0x37 — one allocation).
pub const CASTLIST_CB: u16 = 0x37;
/// `HH025C` 0x0296: the roster's vt cell (seg32-relative — the SEG fixup
/// 0x20:0x1988 + the literal inside the [0x18c0, 0x19ac) table).
pub const CASTLIST_VT: u16 = 0x1990;
/// `HH025C` 0x02a4 / 0x02b9: the FIVE-slot cell table (THE STRIP'S FIVE
/// WELLS) + the five-row list — the ctor's two `5L` pushes, the census's
/// "fixed five-slot array (the di<5 law shared with fns 8/9/13/18/19/22)".
pub const CAST_CELLS: i32 = 5;
/// `HH025C` 0x02cb / 0x02d7: the ctor's +0x23 dword and +0x15 word.
pub const CASTLIST_FLAGS: u32 = 0x80;
pub const CASTLIST_W15: u16 = 0;
/// `HH025C` fn28 0x1aad: the CELL STRIDE — `es:di = *(es:bx+8) + idx<<4`
/// (16 bytes = the list-header shape the cell's slot-0 vcall expects).
pub const CELL_STRIDE: u32 = 16;
/// `HH025C` fn29: the 0xc sub-cell header + the `HAlloc1(n*16 + 4)` data
/// block (the +4 block header), element size 0x10, tag 0x215.
pub const SUBCELL_CB: u16 = 0xc;
pub const SUBCELL_VT: u16 = 0x1978;
pub const HINIT_ESIZE: u16 = 0x10;
pub const HINIT_TAG: u16 = 0x215;
/// `HH025C` fn27/fn28/fn29: the `ErrAssert29` / `HInit1` / `HFree1`
/// literals (DGROUP cells; fn27's `HFree1` constant tail 6, 0x10, 0, 0x1d).
pub const DG_ASSERT_2294: u32 = 0x2294;
pub const DG_ASSERT_2285: u32 = 0x2285;
pub const LIT_9348: u32 = 0x348;
pub const LIT_9235: u32 = 0x235;
pub const HFREE_TAIL: [u16; 4] = [6, 0x10, 0, 0x1d];

/// `HI03CC` 0x03e8/0x041b: the script-window handle's kind (4) + the
/// handle cell ([0x4f48] — the same APIV cell `crate::actor`'s
/// `apiv_4f48` seam reads).
pub const SCRIPT_KIND: u16 = 4;
pub const DG_SCRIPT_H: u32 = 0x4f48;

/// `HO0978` 0x098e..0x0a1a: the flush slot ([0x4f0c] + 0x54c) + the
/// head/row/tail literals.
pub const FLUSH_SLOT: u16 = 0x54c;
pub const DG_DUMP_A: u32 = 0x2220;
pub const DG_DUMP_B: u32 = 0x2229;
pub const DG_DUMP_C: u32 = 0x2252;

/// The editor's POSE wells (the strip's four pose cells; the C's cell
/// table is five — the fifth is the star/flip well, `CAST_CELLS`).
pub const POSE_WELLS: usize = 4;
/// The mini-figure base (cel `design*1000 + x*50 + 56`; +57 = the RED
/// SELECTION band) — `crate::cel_resolution`'s thumb law.
pub const THUMB_BASE: u32 = 56;

// ---------------------------------------------------------------- the objects

/// `EC1354` fn13's 0x64 record — THE CAST MEMBER (one row of the cast
/// window, one kid of the shot). The record's +0 is its own LIST BASE (the
/// C calls `EntryQuery(p, …)` / `EntryRelease(p, 2)` on the record
/// directly — the record inherits the text-list class), +0x18 carries the
/// second vt pair (the C's second base), and +0x44/+0x54 are the two
/// embedded lists. Every C field is carried.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct CastRec {
    /// +0x00..0x0f — THE LIST BASE (the display-text list `CastTextLoad`
    /// writes; vt = `CAST_VT0` at +0, the selector word 0 at +2).
    pub base: TextList,
    /// +0x10..0x17 [VERIFY] (never touched by this band's fns).
    pub head10: Raw<8>,
    /// +0x18 — the second vt cell (`CAST_VT18`; +0x1a = 0).
    pub vt18: FarPtr,
    /// +0x1c..0x3f [VERIFY].
    pub head1c: Raw<0x24>,
    /// +0x40 [VERIFY].
    pub b40: u8,
    /// +0x41 — the DIRTY byte (0 after the ctor/import).
    pub dirty41: u8,
    /// +0x42..0x43.
    pub pad42: Raw<2>,
    /// +0x44 — the member NAME list.
    pub name: TextList,
    /// +0x54 — the member LINE (dialogue) list.
    pub line: TextList,
}

impl Default for CastRec {
    fn default() -> Self {
        Self {
            base: TextList::default(),
            head10: Raw::default(),
            vt18: FarPtr(0),
            head1c: Raw::default(),
            b40: 0,
            dirty41: 0,
            pad42: Raw::default(),
            name: TextList::default(),
            line: TextList::default(),
        }
    }
}

/// `EB0B10` fn09's 34-byte date record (`struct Rec34`, 17 words — the
/// scrambled build at 0x0c6a..0x0cca).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct Rec34(pub [u16; 17]);

impl Rec34 {
    /// The target's store order applied (the final field vector).
    pub fn template() -> Rec34 {
        let mut r = Rec34([0; 17]);
        for (slot, value) in REC34_ORDER.iter().zip(REC34_VALUES) {
            r.0[*slot] = value;
        }
        r
    }
}

/// `EG1CA2`'s 31-byte template record (`struct Rec31` — the scan's fill
/// target; the string the import arms adopt).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Rec31(pub [u8; REC31_CB]);

impl Default for Rec31 {
    fn default() -> Self {
        Self([0; REC31_CB])
    }
}

impl Rec31 {
    /// The template record's bytes as a text list (`TextListInit(&l, &r)`).
    pub fn as_bytes(&self) -> &[u8] {
        &self.0
    }
}

/// `HH025C` fn29's 0xc sub-cell header + the HAlloc'd cell block. The port
/// owns the block's cells (`cells.len() == n` after a successful
/// allocation, per the C's `if (h)` gate).
#[derive(Debug, Clone, Default)]
pub struct SubCell {
    /// +0x00 — the {`SUBCELL_VT`, sel} pair.
    pub vt: FarPtr,
    /// +0x04 — the cell count (the `CastCellGet` bound; `ListInit33`).
    pub count: u32,
    /// +0x08 — the data-block handle (`HAlloc1(n*16 + 4)`; 0 = the failed
    /// allocation that trips the 0x2285 assert).
    pub handle: FarPtr,
    /// The block's FIVE 16-byte cells (each a list header — the shape
    /// `HInit1(h, 0x10, …)` builds).
    pub cells: Vec<FarList>,
}

/// `HH025C` fn03's 0x37 object — THE CAST LIST (the roster the cast window
/// edits; its five-slot cell table IS the pose-icon filmstrip's wells and
/// its +0x27 row list IS the animation picker's row table).
#[derive(Debug, Clone, Default)]
pub struct CastList {
    /// +0x00 — the vt pair (`CASTLIST_VT`).
    pub vt: FarPtr,
    /// +0x04..0x14 [VERIFY].
    pub head04: Raw<0x11>,
    /// +0x15 — the ctor's word.
    pub word15: u16,
    /// +0x17 — the FIVE-slot cell table (the strip's wells).
    pub cells: SubCell,
    /// +0x23 — the ctor's dword (0x80).
    pub flags23: u32,
    /// +0x27 — the row list (the count at +0x2b = `rows.count`; the cells
    /// carry the row records' handles).
    pub rows: FarList,
    /// The row records the cells point at (the C's `ListFetch24b` targets:
    /// +0x00 word [VERIFY], +0x04 LENGTH, +0x08 START).
    pub row_recs: BTreeMap<u32, RowRec>,
}

/// `HO0978` fn14's row record (the C reads +4 (len) / +8 (start)).
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct RowRec {
    /// +0x00 [VERIFY].
    pub word0: u16,
    /// +0x04 — the row LENGTH.
    pub len: i32,
    /// +0x08 — the row START.
    pub start: i32,
}

/// `DH0000` fn [0x0000,0x007a)'s linked node (the release walk's operand;
/// the fields at the C's offsets).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Ord7Node {
    /// +0x14 — the payload dword handed to the release vcall.
    pub payload: u32,
    /// +0x17 — the NEXT node (0 = end; the walk zeroes it).
    pub next: Far,
    /// +0x1b — the dword the walk zeroes.
    pub w1b: u32,
}

/// `DH0000` fn [0x0000,0x007a)'s list head.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Ord7List {
    /// +0x04 — the head node (the walk steals it, then zeroes it).
    pub head: Far,
}

/// `DH0000` fn [0x0f3e,0x1305)'s animation/pose STATE record. The
/// seventeen compared fields carry their C offsets; the record's total
/// size is [VERIFY] (the frame's `chk(0x36)` puts it at ≥ 0x3c).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct AnimRec {
    /// +0x00..0x07 [VERIFY].
    pub head00: Raw<8>,
    /// +0x08 — THE BOUND RECORD (the compare's second operand; 0 → 0).
    pub bound: Far,
    /// +0x0c [VERIFY].
    pub w0c: u16,
    /// +0x10 — THE CLASS-WORD GATE (the `== 1` ladder at 0x0f69..0x1121
    /// is phase-level render [VERIFY]).
    pub class: u16,
    /// +0x12..0x19 [VERIFY].
    pub head12: Raw<8>,
    /// +0x1a .. +0x30 — the compare's word fields (the C's order).
    pub w1a: u16,
    pub w1c: u16,
    pub w1e: u16,
    pub w20: u16,
    pub w22: u16,
    pub w24: u16,
    pub w26: u16,
    pub w28: u16,
    pub w2a: u16,
    pub w2c: u16,
    pub w2e: u16,
    pub w30: u16,
    /// +0x32 — never compared.
    pub w32: u16,
    /// +0x34 — compared AFTER 0x3a in the C's order.
    pub w34: u16,
    /// +0x36.
    pub w36: u16,
    /// +0x38.
    pub w38: u16,
    /// +0x3a — compared BEFORE 0x34/0x38 in the C's order.
    pub w3a: u16,
}

/// `EB0B10` fn09's frame state (the two list cells, the flags, the seek
/// pair, the `wrapped` byte cell, the record buffer, the found record).
#[derive(Debug, Clone, Default)]
pub struct CacheLoad {
    /// [bp-0x22] — the tag-run accumulator (the C's `l1`; the ThingRef
    /// arm's NAME half).
    pub l1: TextList,
    /// [bp-0x12] — the tag-run accumulator (the C's `l2`; its NON-EMPTY
    /// state is the `FL_EMPTY` bit).
    pub l2: TextList,
    /// [bp-0x7e] — the record buffer (`FarAllocW(n+1)`).
    pub buf: Vec<u8>,
    /// [bp-0x32]/[bp-0x42] — the staged 34-byte date record.
    pub r34: Rec34,
    pub flags: i32,
    /// [bp-0x6d] — the `wrapped` byte cell (the window ladder sets 1).
    pub wrapped: u8,
    /// [bp-0x76]/[bp-0x7a].
    pub pos: i32,
    pub hi: i32,
    /// [bp-0x72] — the found record (0 = none).
    pub found: FarPtr,
    /// The loop's stop byte (the C's `rec[i]`, signed-widened).
    pub stop: u16,
    /// [bp-0x6e].
    pub done: bool,
}

// ---------------------------------------------------------------- the host seam

/// The bands' externs — one method per import site (the wave-1 seam law).
/// Each cite is the `seg:offset` the C's call lands on.
pub trait RosterSys {
    // ---- seg1: the allocator + the format family
    /// seg1:0x402a / seg1:0x4117 `FarAlloc(WORD cb)` / `FarAllocW` (0 =
    /// out of memory).
    fn far_alloc(&mut self, cb: u16) -> FarPtr;
    /// seg1:0x3f8a / seg1:0x4144 `FarFree(p)`.
    fn far_free(&mut self, p: FarPtr);
    /// seg1:0x4080 `HAlloc1(cb)` (the fn29 data block, `n*16 + 4`).
    fn halloc1(&mut self, cb: u32) -> FarPtr;
    /// seg1:0x3cc8 `HInit1(h, 0x10, n, 0x215, ds:0x348)` (the 10-byte
    /// five-arg cell; the tail is a far literal).
    fn hinit1(&mut self, h: FarPtr, esize: u16, n: u16, tag: u16, lit: FarPtr);
    /// seg1:0x3bea `HFree1(h, 6, 0x10, 0, 0x1d, ds:0x235)` (the 12-byte
    /// six-arg cell).
    fn hfree1(&mut self, h: FarPtr, a: u16, b: u16, c: u16, d: u16, lit: FarPtr);
    /// seg1:0x2bdf `RecFmt(buf, fmt, 0x11, s2, s1)` — the 18-byte varargs
    /// cell (the (s2+8, s1+8) deref pair). The port returns the formatted
    /// bytes and the fh (`-1` = failure).
    fn rec_fmt(&mut self, fmt: u16, tag: u16, first: &[u8], second: &[u8]) -> (Vec<u8>, i16);
    /// seg1:0x2221 `ScanFields(key, fmt, out, r1, r2)` — the 20-byte
    /// five-arg cell (`add sp,0x14`); returns nf and fills the templates.
    fn scan_fields(&mut self, key: i32, fmt: u16, out: &mut [u8; 14], r1: &mut Rec31, r2: &mut Rec31) -> u16;
    /// seg1:0x572d `errFmt1(&errrec)` + seg10:0x1744 `RecFail10(&errrec,
    /// …, lit, …, 0xffff, …, 5, …)` — the C's error block as one seam
    /// (the 13-word ABI: call #1 eats the staged pair, the last four
    /// words complete #2).
    fn err_pair(&mut self, lit: u16);
    /// The DGROUP fmt/template cell reader: `TLBuf(ds:0x1e40)`,
    /// `ED_FMTE42`, `EG_FMTE52` and the MK_FP(0, 0x1e00/0x1e20) fetches.
    fn fmt_bytes(&mut self, cell: u32) -> Vec<u8>;

    // ---- seg21: the cast-member ctor/dtor family
    /// seg21:0x1884 `CastInit(this, 0x11, CastCount())` (the 10-byte call).
    fn cast_init(&mut self, this: FarPtr, tag: u16, n: i16);
    /// seg21:0x18fa `CastDrop(this, flag)`.
    fn cast_drop(&mut self, this: FarPtr, flag: u16);
    /// seg21:0x1962 `CastBind(res, src)`.
    fn cast_bind(&mut self, res: FarPtr, src: FarPtr);
    /// `EC1354` fn18 `CastCount` — the same-TU cast count (the ctor's
    /// third arg).
    fn cast_count(&mut self) -> i16;

    // ---- seg34: the text family (EntryQuery = `TextList::entry_query`)
    /// seg34:0x0f3c `EntryRelease(obj, flag)` (the dtor: release the
    /// buffer + the object when flag bit 1).
    fn entry_release(&mut self, l: &mut TextList, flag: u16);
    /// seg34:0x1a28 / seg34:0x1c0f `DynListFetch(obj)` — the fetched
    /// string OBJECT (its +8 = the buffer the caller derefs). The port
    /// returns the bytes; the caller drops the object (ObjDrop + delete).
    fn dyn_list_fetch(&mut self, l: &TextList) -> (FarPtr, Vec<u8>);

    // ---- seg2: the resource-file reader family
    /// [0x4f50] → +0x66: THE SCENE'S RECORD HANDLE (the FAR66 law
    /// `crate::actor`'s `scene_record` rebuilds).
    fn scene_rec_handle(&mut self) -> FarPtr;
    /// seg2:0xec1 `RecSeek(&hi, &pos, FP_OFF(handle), FP_SEG(handle))` —
    /// the 12-byte cell, TWO OUT SLOTS (hi first).
    fn rec_seek(&mut self, handle: FarPtr) -> (i32, i32);
    /// seg2:0x1108 `RecRead(off, seg, &rec[0], pos, hi, 0, 0, 0)` — the
    /// 28-byte cell (the 0x1e-byte record fill).
    fn rec_read(&mut self, handle: FarPtr, pos: i32, hi: i32, rec: &mut [u8; REC_CB]);
    /// seg2:0x1023 `RecFind(off, seg, pos + i, -1L, 0L)` — the 16-byte
    /// cell (0 = not found).
    fn rec_find(&mut self, handle: FarPtr, pos: i32) -> FarPtr;
    /// `*(LONG*)(found + 4)` — the found record's TYPE (the 0x11 gate).
    fn rec_type(&mut self, found: FarPtr) -> u32;
    /// The found record's vcall slot 0x10 (`size10`, 0x0c46).
    fn rec_size10(&mut self, found: FarPtr) -> u16;
    /// seg2:0x1383 `RecCtor(&r34, 0, 0, 0, buf)` (the 20-byte cell; the
    /// 34-byte record rides dx:ax/cx = 0x22). The port stages the
    /// template into the buffer.
    fn rec_ctor(&mut self, r34: &Rec34, buf: &mut Vec<u8>);
    /// The found record's vcall slot 0x14 (`assign14`, 0x0cf9).
    fn rec_assign14(&mut self, found: FarPtr, buf: &mut Vec<u8>);
    /// The found record's vcall slot 0 (0x0f8f — the free/delete).
    fn rec_delete(&mut self, found: FarPtr);
    /// seg51:0x442 `RecIsEmpty(&cell)` (the 4-byte cell, the (BYTE)
    /// `or al,al` — non-zero = the list carries characters).
    fn rec_is_empty(&mut self, l: &TextList) -> u16;

    // ---- seg4: the ThingRef family
    /// seg4:0x0796 `ThingRefAdd(found)` — the string length (WORD).
    fn thing_ref_add(&mut self, found: FarPtr) -> i16;
    /// seg4:0x0818 `ThingStrCopy(found, buf, n)`.
    fn thing_str_copy(&mut self, found: FarPtr, buf: &mut Vec<u8>, n: i32);
    /// `new ThingRefObj(0xd1, &l1, &l2, flags)` (0x0eea): the 0x36
    /// allocation + the push-cs ctor (the lists are ADOPTED [VERIFY:
    /// adopt vs copy — the scope-end releases prove the locals are
    /// emptied]). 0 = the allocation failed (no tally refund).
    fn thing_ref_new(&mut self, tag: u16, l1: &mut TextList, l2: &mut TextList, flags: i32) -> FarPtr;
    /// `new SceneObj(0xd2, flags)` (0x0ea5): the 0x26 allocation + ctor.
    fn scene_new(&mut self, tag: u16, flags: i32) -> FarPtr;

    // ---- seg23 / seg29
    /// seg23:0x0a43 `CachePut(p)`.
    fn cache_put(&mut self, p: FarPtr);
    /// seg23:0x0d1e `ObjDrop(p, 0)` (the 6-byte (far, word) cell).
    fn obj_drop(&mut self, p: FarPtr, flag: u16) -> u16;
    /// seg29:0x1954 `MsgSend29(ds:0x1dec)` (the 4-byte cell).
    fn msg_send29(&mut self, lit: u16);
    /// seg29:0x1a6d `ErrAssert29(lit)` (the 4-byte cell).
    fn err_assert29(&mut self, lit: FarPtr);

    // ---- seg19 / seg33 / seg51 / seg24: the list family
    /// seg19:0x1518 `CastClear19(&list)`.
    fn cast_clear19(&mut self, l: &mut FarList);
    /// seg19:0x1596 `CastRelease19(&list, flag)`.
    fn cast_release19(&mut self, l: &mut FarList, flag: u16);
    /// seg33:0x028e `ListNew33(&list, 5L)` (the 8-byte (far, LONG) cell).
    fn list_new33(&mut self, l: &mut FarList, n: i32);
    /// seg33:0x0039 `ListRelease33(&list, flag)` (the 6-byte cell).
    fn list_release33(&mut self, l: &mut FarList, flag: u16);
    /// seg33:0x00be `ListInit33(&sub, n)` (fn29).
    fn list_init33(&mut self, s: &mut SubCell, n: i32);
    /// seg51:0x0122 `Release51(&sub, flag)` (fn27).
    fn release51(&mut self, s: &mut SubCell, flag: u16);
    /// The 16-byte cell's slot-0 release (fn04's `di < 5` walk) and the
    /// +0x27 row list's slot-0 (fn04 0x035f).
    fn cell_v00(&mut self, cell: FarPtr);
    fn rows_v00(&mut self, l: FarPtr);
    /// seg24:0x0f0e `ListFetch24b(&list, r)` — the LONG-keyed row fetch.
    fn list_fetch24b(&mut self, l: &FarList, r: i32) -> FarPtr;

    // ---- seg6: the script window
    /// seg6:0x0602 `ScriptGet6(4, ScriptH)`.
    fn script_get6(&mut self, kind: u16, h: FarPtr) -> u16;
    /// seg6:0x06c4 `ScriptPut6(4, w, ScriptH)`.
    fn script_put6(&mut self, kind: u16, v: u16, h: FarPtr);
    /// The [0x4f48] cell (`ScriptH` — the script window's handle).
    fn script_h(&mut self) -> FarPtr;

    // ---- the [0x4f0c] APIVTBL flush window (HO0978, slot +0x54c)
    /// The head/tail arms: one far literal.
    fn flush_head(&mut self, lit: FarPtr);
    fn flush_tail(&mut self, lit: FarPtr);
    /// The row arm: (rec+4, rec+8+rec+4-1, rec+8, r, ds:0x2229).
    fn flush_row(&mut self, len: i32, end: i32, start: i32, r: i32, lit: FarPtr);

    // ---- HH16 0x1030 (gid 0x1030 ord 7)
    /// The node's vcall slot 0x1c (THE RELEASE SLOT): (m, lst, node+0x14).
    fn ord7_release(&mut self, node: Far, m: u16, lst: FarPtr, payload: u32);

    // ---- the shared DGROUP 0x10 counter (gInstCount == gTally)
    fn tally(&mut self) -> i32;
    fn add_tally(&mut self, delta: i32);
    /// The `gCache` cell (EB0B10's DGROUP handle).
    fn g_cache(&mut self) -> FarPtr;
    fn set_g_cache(&mut self, p: FarPtr);
}

/// The C's DGROUP 0x10 counter is ONE cell (`gInstCount` in the 0x10c8
/// band's renders, `gTally` in `EB0B10`'s). The `&mut Tally` arguments are
/// the textlist.rs convention; this writes both views of the cell.
fn tally_add(sys: &mut dyn RosterSys, t: &mut Tally, delta: i32) {
    sys.add_tally(delta);
    t.0 += delta;
}

// ---------------------------------------------------------------- the seg34 glue

/// seg34 `EntryAdopt(dst, src)` (0x13ec/0x1491/0x1de5/0x1e34/0x1eb5/
/// 0x1f04) — the adopt law: dst takes over the source's +8 BUFFER HANDLE
/// (the C shares the buffer between the two lists; the port clones the
/// bytes — the documented divergence, the C's later writes to one list are
/// visible in the other). The length (+4) and capacity (+0xc) ride over.
pub fn entry_adopt(dst: &mut TextList, src: &TextList) {
    dst.buf.clone_from(&src.buf);
    dst.len = src.len;
    dst.cap = src.cap;
}

/// The embedded list's count cell (`*(LONG*)(member + 4)` = `TextList.len`).
pub fn list_count(l: &TextList) -> u32 {
    l.len
}

/// The list object's vcall slot 4 at index n (the C's `l44.v04(n)` — the
/// n-th BYTE of the text buffer; the C reads/writes through the returned
/// pointer, so out-of-range reads yield 0 and writes are dropped).
pub fn list_byte(l: &TextList, n: u32) -> u8 {
    l.buf.get(n as usize).copied().unwrap_or(0)
}

/// The list object's vcall slot 4 STORE (`*(BYTE*)l54.v04(0x1e) = 0`).
pub fn list_set_byte(l: &mut TextList, n: u32, v: u8) {
    if let Some(s) = l.buf.get_mut(n as usize) {
        *s = v;
    }
}

/// seg34:0x11fd `EntryAddCh(&cell, ch)` — append one character:
/// Grow34(+4 + 1) then buf[(WORD)+4] = ch and +4 += 1 (the buffer's tail
/// keeps the NUL — Grow34 zeroes the new cap, so `buf[len]` is the
/// terminator).
pub fn entry_add_ch(l: &mut TextList, ch: u8) {
    l.grow(l.len as i32 + 1);
    let off = (l.len & 0xffff) as usize;
    if off < l.buf.len() {
        l.buf[off] = ch;
    }
    l.len = (l.len & 0xffff).wrapping_add(1);
}

// ---------------------------------------------------------------- EC1354 fns 13-16

/// `EC1354` fn13 `CastNew` (gid 0x10c8 ord 26 @ 0x1354, 435 B, 26 fixups)
/// — THE CAST-MEMBER CTOR. `this` = the C's slot pattern (0 = allocate);
/// the C's `a`/`b` args are SLOTS whose +8 deref is the source list — the
/// port takes the two lists directly (the deref is the documented C step).
///
/// The law, in the C's order: the 0x64 allocation (null → return 0, the
/// tally inc still runs — 0x014ed prices ALL paths); `CastInit(this, 0x11,
/// CastCount())`; the two word-pair stores (+0 = 0x1f93 after +2 = 0, and
/// +0x18 = 0x1fef after +0x1a = 0); `TextListInit` on +0x44 and +0x54;
/// the name list ADOPTS `*(a+8)`; then THE SPACE-SKIP LAW — read the byte
/// at count-1 through the list's slot-4 vcall, and when it is not 0x20
/// append the ds:0x1e40 format string (the display name's trailing space;
/// the author's own trailing space skips the append); the line list adopts
/// `*(b+8)`; THE CLAMP — above 30 entries byte 30 becomes the terminator
/// and `DynListPurge` (seg34:0x1668 = SyncLen) re-derives the length;
/// +0x41 = 0 (clean); tally += 1.
pub fn cast_new(
    sys: &mut dyn RosterSys,
    tally: &mut Tally,
    this: FarPtr,
    name_src: &TextList,
    line_src: &TextList,
) -> (FarPtr, CastRec) {
    let mut handle = this;
    if handle.0 == 0 {
        handle = sys.far_alloc(CASTREC_CB); // 0x1367
        if handle.0 == 0 {
            sys.add_tally(0); // 0x014ed: ALL paths price the inc
            return (FarPtr(0), CastRec::default());
        }
    }
    let n = sys.cast_count(); // 0x1388: CastCount (fn18, the same TU)
    sys.cast_init(handle, CAST_TAG, n); // 0x139f
    let mut p = CastRec {
        base: TextList::default(),
        ..CastRec::default()
    };
    p.base.vt = CAST_VT0 as u32; // 0x13a7..0x13be (+2 = the 0 selector word)
    p.vt18 = FarPtr(CAST_VT18 as u32); // 0x13c3 (+0x1a = 0)
    p.name = TextList::init(None, None, tally); // 0x13c4 TextListInit(+0x44)
    p.line = TextList::init(None, None, tally); // 0x13d6 TextListInit(+0x54)
    entry_adopt(&mut p.name, name_src); // 0x13ec EntryAdopt(+0x44, *(a+8))
    // 0x1413..0x1442: the space-skip law. The C reads the byte at
    // count-1; on an EMPTY list the C's count-1 wraps and the read lands
    // before the buffer [VERIFY] — the port yields 0 (not a space) there.
    let seed = list_byte(&p.name, list_count(&p.name).wrapping_sub(1));
    if (seed as i8) as u16 != 0x20 {
        // 0x1449 TLBuf(ds:0x1e40) + EntryQuery(+0x44, &l1); the l1 dtor
        // is EntryRelease(&l1, 2) at 0x01471.
        let bytes = sys.fmt_bytes(DG_FMT_SPACE as u32);
        let mut l1 = TextList::init(None, Some(&bytes), tally);
        p.name.entry_query(&l1);
        sys.entry_release(&mut l1, 2);
    }
    entry_adopt(&mut p.line, line_src); // 0x1491 EntryAdopt(+0x54, *(b+8))
    if list_count(&p.line) > CAST_LINE_CLAMP {
        // 0x14a5..0x14d3: byte 30 = 0, then DynListPurge = SyncLen.
        list_set_byte(&mut p.line, CAST_LINE_CLAMP, 0);
        p.line.sync_len();
    }
    p.dirty41 = 0; // 0x014e8
    tally_add(sys, tally, 1); // 0x014ed gInstCount += 1 (ALL paths)
    (handle, p)
}

/// `EC1354` fn14 `CastFree` (@ 0x14f1, 40 B) — the dtor: tally -= 1; the
/// null test; the vt pair stores (+0 = 0x1f93, +0x18 = 0x1fef);
/// `DynListDtor(+0x54, 2)` THEN `DynListDtor(+0x44, 2)` (the C's reverse
/// completion order); `CastDrop(p, 0)`; flag bit 1 → `FarFree(p)`.
pub fn cast_free(sys: &mut dyn RosterSys, tally: &mut Tally, p: &mut CastRec, handle: FarPtr, flag: u16) {
    tally_add(sys, tally, -1); // 0x14f6
    if handle.0 == 0 {
        return; // 0x14fc
    }
    p.base.vt = CAST_VT0 as u32; // 0x1502/0x1509 (the +2 word = 0)
    p.vt18 = FarPtr(CAST_VT18 as u32); // 0x1529/0x1537
    sys.entry_release(&mut p.line, 2); // 0x1546 DynListDtor(+0x54, 2)
    sys.entry_release(&mut p.name, 2); // 0x155a DynListDtor(+0x44, 2)
    sys.cast_drop(handle, 0); // 0x156e (the C passes 0, not `flag`)
    if flag & 1 != 0 {
        sys.far_free(handle); // 0x1584
    }
}

/// `EC1354` fn15 `CastDup` (@ 0x1519, 84 B) — the copy ctor. `src` given →
/// it IS the result; else `FarAlloc(0x64)` and the ctor runs off `this`'s
/// OWN two lists (the C's `(dup, p+0x44, p+0x54)` slot pattern — the ctor
/// derefs each slot at +8), and the arm REFUNDS 0x15 (21) from the tally
/// for the ctor the dup path priced. `CastBind(res, p)` then the two
/// ADOPTS at +0x44/+0x54 (the adopt law is the last word — the copy shares
/// the source's buffers in the C).
pub fn cast_dup(sys: &mut dyn RosterSys, tally: &mut Tally, p: &CastRec, this: FarPtr, src: FarPtr) -> (FarPtr, CastRec) {
    let handle;
    let mut res = CastRec::default();
    if src.0 == 0 {
        // 0x015df: the new-expression arm.
        handle = sys.far_alloc(CASTREC_CB);
        if handle.0 != 0 {
            let (_h, made) = cast_new(sys, tally, handle, &p.name, &p.line);
            res = made; // 0x01613: CastNew(dup, p+0x44, p+0x54)
            tally_add(sys, tally, -0x15); // 0x01628 gInstCount -= 0x15
        }
    } else {
        handle = src; // 0x01630: the slot IS the record
    }
    sys.cast_bind(handle, this); // 0x01649 CastBind(res, p)
    entry_adopt(&mut res.name, &p.name); // 0x1651 EntryAdopt(res+0x44, *(p+0x44+8))
    entry_adopt(&mut res.line, &p.line); // 0x167e EntryAdopt(res+0x54, *(p+0x54+8))
    (handle, res)
}

/// `EC1354` fn16 `CastFieldSet` (@ 0x156d, 126 B) — the field copier.
/// `EntryQuery(src+0x44, &l1)` appends the local cell into the SOURCE's
/// name list, `EntryQuery(p, &l1)` appends the same cell into `this`'s OWN
/// list base (the record IS-A text list), `EntryRelease(p, 2)` finishes
/// it, and the C's ladder prices `tally += 4` on the local cell.
pub fn cast_field_set(sys: &mut dyn RosterSys, tally: &mut Tally, p: &mut CastRec, src: &mut CastRec, l1: &TextList) {
    src.name.entry_query(l1); // 0x01728
    p.base.entry_query(l1); // 0x01744
    sys.entry_release(&mut p.base, 2); // 0x0176b
    tally_add(sys, tally, 0); // 0x01778: the add/adc rides the LOCAL cell
}

// ---------------------------------------------------------------- ED1814 fn17

/// `ED1814` fn17 `CastTextLoad` (gid 0x10c8 ord 26 @ 0x1814, 269 B, 17
/// fixups) — THE ROW'S DISPLAY TEXT. The law: `DynListFetch` the source's
/// +0x44 (NAME) then +0x54 (LINE) lists as fresh string objects;
/// `RecFmt(fmt[0x440], ds:0x1e42, 0x11, *(s2+8), *(s1+8))` — THE C PUSHES
/// THE LINE FIRST, THE NAME SECOND; each fetched object is `ObjDrop`ped +
/// deleted (the tally += the WORD result); `fh == -1` → the
/// (ds:0x1a05, 5, 0xffff, 0x1bbf) error pair; `TLBuf(fmt)` ADOPTS the
/// formatted buffer and `EntryQuery(self, &l1)` appends it into the
/// record's OWN list base; `EntryRelease(self, 2)`; `tally += 4`; the
/// return is 0 (the park cell is EH-domain).
pub fn cast_text_load(sys: &mut dyn RosterSys, tally: &mut Tally, p: &mut CastRec, src: &CastRec) -> i16 {
    let (s1, s1_bytes) = sys.dyn_list_fetch(&src.name); // 0x0183b
    let (s2, s2_bytes) = sys.dyn_list_fetch(&src.line); // 0x01853
    let (mut fmt, fh) = sys.rec_fmt(DG_FMT_TEXT, CAST_TAG, &s2_bytes, &s1_bytes); // 0x01861
    if s1.0 != 0 {
        // 0x01896..0x018bc: the release path (tally += ObjDrop, then the
        // ARMED DELETE).
        let d = sys.obj_drop(s1, 0) as i32;
        tally_add(sys, tally, d);
        sys.rec_delete(s1);
    }
    if s2.0 != 0 {
        let d = sys.obj_drop(s2, 0) as i32; // 0x018df..0x01913
        tally_add(sys, tally, d);
        sys.rec_delete(s2);
    }
    if fh == -1 {
        // 0x01920..0x01950: the ladder-1 error pair (errFmt1 + RecFail10
        // with the ds:0x1a05 literal, the 13-word ABI).
        sys.err_pair(LIT_1A05);
    }
    // 0x0195d TLBuf(fmt) adopts the 0x440-byte format buffer (the target
    // hands the buffer over — NO explicit release on this arm); 0x01975
    // EntryQuery(self, &l1) appends it into the record's LIST BASE;
    // 0x0199c EntryRelease(self, 2); 0x019a9 prices tally += 4; the C's
    // return is 0 (the park cell is EH-domain), the port returns fh.
    fmt.truncate(FMT_CB);
    let l1 = TextList::init(None, Some(&fmt), tally);
    p.base.entry_query(&l1);
    sys.entry_release(&mut p.base, 2);
    tally_add(sys, tally, 4);
    fh
}

// ---------------------------------------------------------------- EG1CA2 fn25

/// `EG1CA2` fn25 `CastImport` (gid 0x10c8 ord 26 @ 0x1ca2, 318 B, 22
/// fixups) — THE SCENE-CAST IMPORTER (the ctor + the scene block's scan).
/// The law: `p` null → `FarAlloc(0x64)`; the full ctor (`CastInit(p, 0x11,
/// CastCount())`, the vt pairs, `TextListInit` ×2); THE BLOCK MOVES — the
/// two 31-byte DGROUP template records at ds:0x1e00/ds:0x1e20 are copied
/// into the stack records `r1`/`r2` (`rep movsw` + `movsb` = 31 bytes);
/// `key = *(LONG*)(rec + 8)`; `ScanFields(key, ds:0x1e52, out, &r1, &r2)`
/// → `nf`; `nf != 3` → the (ds:0x19d1, 5, 0xffff, 0x1bbf) error pair; then
/// per arm: `TextListInit(&l*, &r*)` → `EntryAdopt(p+0x44|+0x54, *(q*+8))`
/// → `EntryRelease(&l*, 2)` → `DynListFetch(p+…)` → `EntryAdopt` of the
/// fetched object's +8 (the C's normalize-then-refetch law) → ObjDrop +
/// delete; `+0x41 = 0`; tally += 1 (ALL paths); return `p`.
pub fn cast_import(sys: &mut dyn RosterSys, tally: &mut Tally, this: FarPtr, rec: &RecWord8) -> (FarPtr, CastRec) {
    let mut handle = this;
    if handle.0 == 0 {
        handle = sys.far_alloc(CASTREC_CB); // 0x01cc8
    }
    if handle.0 == 0 {
        tally_add(sys, tally, 1); // 0x01f6f (ALL paths)
        return (FarPtr(0), CastRec::default());
    }
    let n = sys.cast_count();
    sys.cast_init(handle, CAST_TAG, n); // 0x01cee
    let mut p = CastRec::default();
    p.base.vt = CAST_VT0 as u32;
    p.vt18 = FarPtr(CAST_VT18 as u32);
    p.name = TextList::init(None, None, tally); // 0x01d20
    p.line = TextList::init(None, None, tally); // 0x01d35
    // 0x01d3d..0x01d5c: the two template block moves.
    let mut r1 = Rec31::default();
    let mut r2 = Rec31::default();
    copy_rec31(&mut r1, &sys.fmt_bytes(DG_TMPL_A));
    copy_rec31(&mut r2, &sys.fmt_bytes(DG_TMPL_B));
    let mut out = [0u8; 14];
    // 0x01d84: ScanFields(key, ds:0x1e52, &out, &r1, &r2).
    let nf = sys.scan_fields(rec.w8 as i32, DG_FMT_IMPORT, &mut out, &mut r1, &mut r2);
    if nf != 3 {
        sys.err_pair(LIT_19D1); // 0x01dac..0x01dbf
    }
    import_arm(sys, tally, &mut p, &r1, true); // 0x01dd7..0x01e8a (A → +0x44)
    import_arm(sys, tally, &mut p, &r2, false); // 0x01ea7..0x01f5a (B → +0x54)
    p.dirty41 = 0; // 0x01f67
    tally_add(sys, tally, 1); // 0x01f6f
    (handle, p)
}

/// One import arm (the two share the body): template → list → adopt →
/// release → fetch → re-adopt → ObjDrop/delete.
fn import_arm(sys: &mut dyn RosterSys, tally: &mut Tally, p: &mut CastRec, tmpl: &Rec31, name: bool) {
    let mut l = TextList::init(None, Some(tmpl.as_bytes()), tally); // TextListInit(&l*, &r*)
    {
        let dst = if name { &mut p.name } else { &mut p.line };
        entry_adopt(dst, &l); // EntryAdopt(p+…, *(q*+8))
    }
    sys.entry_release(&mut l, 2); // EntryRelease(&l*, 2)
    let (cell, bytes) = {
        let src = if name { &p.name } else { &p.line };
        sys.dyn_list_fetch(src) // DynListFetch(p+…)
    };
    {
        let dst = if name { &mut p.name } else { &mut p.line };
        let mut fetched = TextList::init(None, Some(&bytes), tally);
        entry_adopt(dst, &fetched); // EntryAdopt(p+…, *(cellA+8))
        sys.entry_release(&mut fetched, 2);
    }
    if cell.0 != 0 {
        let d = sys.obj_drop(cell, 0) as i32; // 0x1755 (the ladder)
        tally_add(sys, tally, d);
        sys.rec_delete(cell); // the ARMED DELETE
    }
}

/// The C's 31-byte block move (`rep movsw` + `movsb`).
fn copy_rec31(dst: &mut Rec31, src: &[u8]) {
    let n = src.len().min(REC31_CB);
    dst.0[..n].copy_from_slice(&src[..n]);
}

/// The C's scene block as the importer sees it (+8 = the scan key dword).
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct RecWord8 {
    /// +0x08 — the scan key (`es:[bx+8]`, pushed as a LONG).
    pub w8: u32,
}

// ---------------------------------------------------------------- EB0B10 fn09

/// `EB0B10` fn09 `CacheLoad` (gid 0x10c8 ord 26 @ 0x0b10, 1219 B, 25
/// fixups) — THE RESOURCE CACHE LOADER. Faithful to the byte ledger in
/// the module header; the law:
/// * the resource handle is the SCENE's record handle (`[0x4f50] + 0x66`,
///   the FAR66 law); the `name` key arg is the C's lookup slot (the render
///   never reads it — carried as the C's signature);
/// * `RecSeek(&hi, &pos, …)`; `pos == hi` → flag 2; `pos + 0x1e <= hi` →
///   `wrapped = 1`, flag 1, `hi = pos + 0x1d`;
/// * `RecRead(…, &rec[0], pos, hi, 0, 0, 0)` — the 0x1e-byte record;
/// * the tag loop: `(WORD)(int)(signed char)rec[i] == 0xfffa` → `RecFind`
///   at `pos + i` (0 → `MsgSend29(ds:0x1dec)`); a found record of type
///   0x11 → `size10` → `FarAllocW(n+1)` (the WORD `lea ax,[di+1]`) → the
///   17-word scrambled `Rec34` build → `RecCtor(…, buf)` → `assign14` →
///   `TextListInit(&tmp32, buf)` → `EntryQuery(&l1, q1)` →
///   `EntryRelease(&tmp32, 2)` → the FIRST buffer's free → `ThingRefAdd`
///   → `FarAllocW(n+1)` → `ThingStrCopy` → `TextListInit(&tmp42, buf)` →
///   `EntryQuery(&l2, q2)` → `EntryRelease(&tmp42, 2)` (THE C NEVER FREES
///   THE SECOND BUFFER — a real 1996 leak, carried as law); a found record
///   of any other type → flag 4 + `done`; a non-tag byte → `EntryAddCh`
///   into `l2` THEN `l1`;
/// * the loop ends on `done`, 0x1e entries, NUL, CR (0xd) or LF (0xa);
/// * `!RecIsEmpty(&l2)` → flag 8;
/// * `flags == 0` → `new ThingRefObj(0xd1, &l1, &l2, flags)` (0x36; the
///   in-arm −0xb refund), else `new SceneObj(0xd2, flags)` (0x26; −7);
/// * `gCache = cell; CachePut(gCache);` when `gCache` is non-null the C
///   drops it (`tally += ObjDrop`), deletes it and ZEROES gCache — so the
///   usual return is 0;
/// * the scope-end dtors release `l2` then `l1` (reverse completion).
pub fn cache_load(sys: &mut dyn RosterSys, st: &mut CacheLoad, _name: u32) -> FarPtr {
    let mut rec = [0u8; REC_CB];
    let handle = sys.scene_rec_handle(); // 0x0b60: SceneRec[+0x66]
    let (hi, pos) = sys.rec_seek(handle); // 0x0b77 (the hi slot first)
    st.hi = hi;
    st.pos = pos;
    if st.pos == st.hi {
        st.flags |= FL_SEEK2; // 0x0b90
    }
    if st.pos.wrapping_add(0x1e) <= st.hi {
        // 0x0ba0..0x0bac: the window fits.
        st.wrapped = 1;
        st.flags |= FL_SIZE;
        st.hi = st.pos.wrapping_add(0x1d);
    }
    sys.rec_read(handle, st.pos, st.hi, &mut rec); // 0x0bc4
    let mut i = 0usize;
    let mut buf;
    loop {
        let w = (rec.get(i).copied().unwrap_or(0) as i8) as u16;
        if w == REC_TAG {
            // 0x0bff: RecFind(handle, pos + i, -1L, 0L).
            let found = sys.rec_find(handle, st.pos.wrapping_add(i as i32));
            if found.0 == 0 {
                sys.msg_send29(DG_MSGDEC); // 0x0e29
            } else if sys.rec_type(found) == FOUND_TYPE11 {
                st.found = found;
                // 0x0c46: size10 → FarAllocW(n + 1) (the WORD lea).
                let n = sys.rec_size10(found);
                buf = sys.far_alloc(n.wrapping_add(1));
                if buf.0 != 0 {
                    // 0x0c6a..0x0cca: THE 17-WORD RECORD BUILD in the
                    // target's scrambled store order, then RecCtor + the
                    // slot-0x14 assign, then the string append.
                    st.r34 = Rec34::template();
                    st.buf.clear();
                    sys.rec_ctor(&st.r34, &mut st.buf);
                    sys.rec_assign14(found, &mut st.buf);
                    let mut tmp32 = TextList::init(None, Some(&st.buf), &mut sys_tally(sys));
                    st.l1.entry_query(&tmp32); // 0x0d2b EntryQuery(&l1, q1)
                    sys.entry_release(&mut tmp32, 2); // 0x0d40
                }
                if buf.0 != 0 {
                    // 0x0d56 FarFreeAW + the C's 0x0d5e local zeroing, which
                    // the 0x0d7c re-alloc immediately overwrites.
                    sys.far_free(buf); // the FIRST buffer's free
                }
                // 0x0d6c: ThingRefAdd → the line string (no free — the law).
                let n = sys.thing_ref_add(found);
                buf = sys.far_alloc((n as u16).wrapping_add(1)); // 0x0d7c
                if buf.0 != 0 {
                    st.buf.clear();
                    sys.thing_str_copy(found, &mut st.buf, n as i32);
                    let mut tmp42 = TextList::init(None, Some(&st.buf), &mut sys_tally(sys));
                    st.l2.entry_query(&tmp42); // 0x0dda EntryQuery(&l2, q2)
                    sys.entry_release(&mut tmp42, 2); // 0x0def
                }
            } else {
                st.flags |= FL_TYPE; // 0x0e1d
                st.done = true;
            }
        } else {
            entry_add_ch(&mut st.l2, rec.get(i).copied().unwrap_or(0)); // 0x0e37
            entry_add_ch(&mut st.l1, rec.get(i).copied().unwrap_or(0)); // 0x0e41
        }
        i += 1;
        // 0x0e80..0x0eaf: the terminators (the C's ||-short-circuit — a
        // byte at index 0x1e is never read).
        st.stop = (rec.get(i).copied().unwrap_or(0) as i8) as u16;
        if st.done || i >= REC_CB || st.stop == 0 || st.stop == REC_CR || st.stop == REC_LF {
            break;
        }
    }
    if sys.rec_is_empty(&st.l2) == 0 {
        st.flags |= FL_EMPTY; // 0x0e91: the C sets bit 8 when NOT empty
    }
    let cell = if st.flags == 0 {
        // 0x0eea: the 0x36 ThingRefObj arm (both lists adopted).
        let t = sys.thing_ref_new(TAG_THINGREF, &mut st.l1, &mut st.l2, st.flags);
        if t.0 != 0 {
            sys.add_tally(-TALLY_THINGREF); // 0x0f20, inside the arm
        }
        t
    } else {
        // 0x0ea5: the 0x26 SceneObj arm.
        let sc = sys.scene_new(TAG_SCENE, st.flags);
        if sc.0 != 0 {
            sys.add_tally(-TALLY_SCENE); // 0x0ed2, inside the arm
        }
        sc
    };
    // 0x0f34..0x0fb4: the gCache arithmetic.
    sys.set_g_cache(cell);
    let g = sys.g_cache();
    sys.cache_put(g);
    if g.0 != 0 {
        let d = sys.obj_drop(g, 0) as i32; // 0x0f62
        sys.add_tally(d); // 0x0f6f (the ladder)
        sys.rec_delete(g); // 0x0f81: the ARMED DELETE
        sys.set_g_cache(FarPtr(0));
    }
    sys.entry_release(&mut st.l2, 2); // 0x0fa5 (the dtors, l2 first)
    sys.entry_release(&mut st.l1, 2); // 0x0fb4
    sys.g_cache() // 0x0fc3: the C returns gCache (usually 0)
}

/// The C's shared DGROUP 0x10 counter, borrowed out of the host for the
/// `TextList` ctors (the same cell `gInstCount` prices).
fn sys_tally(sys: &mut dyn RosterSys) -> Tally {
    Tally(sys.tally())
}

// ---------------------------------------------------------------- HH025C fns 27-29

/// `HH025C` fn29 `CastSubNew` (SELF:0x1aed; fn03's extern at 0x02a4) —
/// the sub-cell table: `FarAlloc(0xc)`; `ListInit33(p, n)`; the
/// {0x1978, sel} vt pair; `HAlloc1(n*16 + 4)` (the +4 block header);
/// `HInit1(h, 0x10, n, 0x215, ds:0x348)`; +8 = h; the null h → the
/// ds:0x2285 assert; tally += 1.
pub fn cast_sub_new(sys: &mut dyn RosterSys, n: i32) -> SubCell {
    let mut p = SubCell::default(); // 0x1a7d FarAlloc(0xc)
    sys.list_init33(&mut p, n); // 0x1a8a ListInit33(p, n)
    p.vt = FarPtr(SUBCELL_VT as u32); // 0x1a90..0x1a9d (the seg32 pair)
    let h = sys.halloc1((n as u32) * CELL_STRIDE + 4); // 0x1aa8
    if h.0 != 0 {
        sys.hinit1(h, HINIT_ESIZE, n as u16, HINIT_TAG, FarPtr(LIT_9348)); // 0x1ac1
        p.handle = h;
        p.count = n as u32;
        p.cells = (0..n).map(|_| FarList::default()).collect();
    } else {
        sys.err_assert29(FarPtr(DG_ASSERT_2285)); // 0x1b0f
    }
    sys.add_tally(1); // 0x1b1c
    p
}

/// `HH025C` fn27 `CastSubRelease` (SELF:0x1a09; fn04's extern at 0x038b) —
/// tally -= 1; the null test skips the block; the vt pair reset;
/// `HFree1(h, 6, 0x10, 0, 0x1d, ds:0x235)`; `Release51(p, flag)`; flag
/// bit 1 → free the 0xc header.
pub fn cast_sub_free(sys: &mut dyn RosterSys, p: &mut SubCell, handle: FarPtr, flag: u16) {
    sys.add_tally(-1); // 0x1b39
    if handle.0 != 0 {
        p.vt = FarPtr(SUBCELL_VT as u32); // 0x1b43..0x1b4e
        let h = p.handle;
        if h.0 != 0 {
            sys.hfree1(h, HFREE_TAIL[0], HFREE_TAIL[1], HFREE_TAIL[2], HFREE_TAIL[3], FarPtr(LIT_9235)); // 0x1b60
        }
        sys.release51(p, flag); // 0x1b6c
    }
    if flag & 1 != 0 {
        sys.far_free(handle);
    }
}

/// `HH025C` fn28 `CastCellGet` (SELF:0x1aab; fn04's extern at 0x0328) —
/// THE CELL-STRIDE LAW. The C: `es:[bx+4] > idx` (the 66 `ja` form) →
/// `ErrAssert29(ds:0x2294)`, then `*(es:bx+8) + idx<<4`. The assert
/// therefore fires on the IN-RANGE indices [VERIFY: the polarity is the
/// C's — the census records the `ja` form verbatim]; the port keeps it and
/// returns the cell.
pub fn cast_cell_get<'a>(
    sys: &mut dyn RosterSys,
    p: &'a mut SubCell,
    idx: i32,
) -> Option<&'a mut FarList> {
    if (p.count as i32) > idx {
        sys.err_assert29(FarPtr(DG_ASSERT_2294)); // 0x1ac9
    }
    // 0x1ad2..0x1adb: `*(es:bx+8) + idx<<4` — the 16-byte cell stride.
    p.cells.get_mut(idx as usize)
}

// ---------------------------------------------------------------- HH025C fns 03-04

/// `HH025C` fn03 `CastNew` (gid 0x10f8 ord 32 @ 0x025c, 148 B, 4 fixups) —
/// THE CAST-LIST (ROSTER) CTOR. `thisp` = the C's slot (0 = allocate). The
/// law: `FarAlloc(0x37)` (null → return 0); `CastClear19(+0x27)`; the
/// {0x1990, sel} vt pair; `CastSubNew(+0x17, 5L)` — THE FIVE WELLS;
/// `ListNew33(+0x27, 5L)` — the five-row list; `+0x23 = 0x80`; `+0x15 = 0`;
/// tally += 1. NON-EH (no ladder).
pub fn cast_list_new(sys: &mut dyn RosterSys, thisp: FarPtr) -> (FarPtr, CastList) {
    let mut handle = thisp;
    if handle.0 == 0 {
        handle = sys.far_alloc(CASTLIST_CB); // 0x0274
        if handle.0 == 0 {
            return (FarPtr(0), CastList::default()); // 0x027b
        }
    }
    let mut p = CastList::default();
    sys.cast_clear19(&mut p.rows); // 0x0288
    p.vt = FarPtr(CASTLIST_VT as u32); // 0x0296 (the seg32 self-pair)
    p.cells = cast_sub_new(sys, CAST_CELLS); // 0x02a4 CastSubNew(+0x17, 5L)
    sys.list_new33(&mut p.rows, CAST_CELLS); // 0x02b9 ListNew33(+0x27, 5L)
    p.flags23 = CASTLIST_FLAGS; // 0x02cb
    p.word15 = CASTLIST_W15; // 0x02d7
    sys.add_tally(1); // 0x02e0
    (handle, p)
}

/// `HH025C` fn04 `CastFree` (@ 0x02f0, 220 B, 1 fixup) — the dtor: tally
/// -= 1; the null test (the 0f-84 far branch); the vt pair reset; THE
/// `di < 5` WALK (each cell's slot-0 vcall releases the WELL — the census's
/// fixed five-slot array); the +0x27 row list's slot-0; `ListRelease33
/// (+0x27, 2)`; `CastSubRelease(+0x17, 2)`; `CastRelease19(+0x27, 0)`;
/// flag bit 1 → `FarFree(p)`.
pub fn cast_list_free(sys: &mut dyn RosterSys, p: &mut CastList, handle: FarPtr, flag: u16) {
    sys.add_tally(-1); // 0x0307
    if handle.0 == 0 {
        return; // 0x0312
    }
    p.vt = FarPtr(CASTLIST_VT as u32); // 0x0316
    for di in 0..CAST_CELLS {
        // 0x0328..0x0356: CastCellGet(+0x17, di) → the cell's slot-0.
        if let Some(cell) = cast_cell_get(sys, &mut p.cells, di) {
            sys.cell_v00(cell.data);
        }
    }
    sys.rows_v00(p.rows.data); // 0x035f..0x0374
    sys.list_release33(&mut p.rows, 2); // 0x0377
    cast_sub_free(sys, &mut p.cells, handle, 2); // 0x038b CastSubRelease(+0x17, 2)
    sys.cast_release19(&mut p.rows, 0); // 0x039f
    if flag & 1 != 0 {
        sys.far_free(handle); // 0x03b5
    }
}

// ---------------------------------------------------------------- HI03CC fns 05-06

/// `HI03CC` fn05 `ScriptIdGet` (gid 0x10f8 ord 32 @ 0x03cc, 26 B, 2
/// fixups) — the script window's CURRENT-RECORD handle: `ScriptGet6(4,
/// ScriptH)` at the [0x4f48] cell. The animation/script window's key.
pub fn script_id_get(sys: &mut dyn RosterSys) -> u16 {
    let h = sys.script_h(); // the DGROUP 0x110c cell
    sys.script_get6(SCRIPT_KIND, h) // 0x03e8
}

/// `HI03CC` fn06 `ScriptIdPut` (@ 0x03e6, 42 B, 4 fixups) — the put arm:
/// `ScriptPut6(4, w, ScriptH)`.
pub fn script_id_put(sys: &mut dyn RosterSys, w: u16) {
    let h = sys.script_h(); // the DGROUP 0x110c cell
    sys.script_put6(SCRIPT_KIND, w, h); // 0x041b
}

// ---------------------------------------------------------------- HO0978 fn14

/// One ANIMATION-PICKER row (the flush window's five-arg row form):
/// (start, len, end, index) with `end = start + len - 1`.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct PickerRow {
    pub index: i32,
    pub start: i32,
    pub len: i32,
    pub end: i32,
}

/// `HO0978` fn14 `CastDump` (gid 0x10f8 ord 32 @ 0x0978, 177 B, 1 fixup) —
/// THE ANIMATION-PICKER ROWS. The law: the [0x4f0c]+0x54c flush slot gets
/// the ds:0x2220 head; `while cast->+0x2b > r` fetch the row record
/// (`ListFetch24b(cast+0x27, r)`) and flush `(rec->+4, rec->+8 + rec->+4 − 1,
/// rec->+8, r, ds:0x2229)` = (len, end, start, index); the ds:0x2252 tail
/// closes the dump. The port flushes (the C's side effect) AND returns the
/// rows — this is the table the animation-selection screen draws.
pub fn cast_dump(sys: &mut dyn RosterSys, cast: &CastList) -> Vec<PickerRow> {
    sys.flush_head(FarPtr(DG_DUMP_A)); // 0x0992
    let mut out = Vec::new();
    let mut r = 0i32;
    while (cast.rows.count as i32) > r {
        // 0x09ba: the row record; 0x09f4: a FRESH ApiVtbl fetch per row.
        let rec = sys.list_fetch24b(&cast.rows, r);
        let (len, start) = cast
            .row_recs
            .get(&rec.0)
            .map(|x| (x.len, x.start))
            .unwrap_or((0, 0));
        let end = start.wrapping_add(len).wrapping_sub(1); // 0x0a01
        sys.flush_row(len, end, start, r, FarPtr(DG_DUMP_B)); // 0x09f8
        out.push(PickerRow { index: r, start, len, end });
        r += 1; // 0x0a00
    }
    sys.flush_tail(FarPtr(DG_DUMP_C)); // 0x0a1a
    out
}

// ---------------------------------------------------------------- DH0000 (HH16 0x1030)

/// `DH0000` fn [0x0000,0x007a) (gid 0x1030 ord 7, 122 B, 1 fixup) — THE
/// LIST DTOR WALK: `p = lst->+4; lst->+4 = 0;` then per node: `next =
/// p->+0x17`, `p->+0x1b = 0`, `p->+0x17 = 0`, the release vcall slot 0x1c
/// with `(m, lst, p->+0x14)`, `p = next`, while `p != 0`. The nodes live
/// in `nodes` (the port's far-heap stand-in; `Far` is 1-based, 0 = null —
/// `crate::actor::Heap`'s law). THE MAIN16 list-dtor twin.
pub fn ord7_list_dtor(sys: &mut dyn RosterSys, lst: &mut Ord7List, nodes: &mut BTreeMap<Far, Ord7Node>, m: u16, list_cell: FarPtr) {
    let mut p = lst.head; // 0x0012
    lst.head = 0; // 0x001e
    while p != 0 {
        // 0x002c..0x0043: the node's field stores, then the vcall.
        let next = match nodes.get_mut(&p) {
            Some(n) => {
                let next = n.next;
                n.w1b = 0;
                n.next = 0;
                next
            }
            None => break,
        };
        let payload = nodes.get(&p).map(|n| n.payload).unwrap_or(0);
        sys.ord7_release(p, m, list_cell, payload); // 0x004b..0x0061
        p = next; // 0x0064
    }
}

/// `DH0000` fn [0x0f3e,0x1305) (967 B, 9 fixups, 20 long-jccs) — THE
/// POSE/ANIMATION STATE COMPARE: the "same animation is staged" test. The
/// bound record at +0x08 is the second operand (the C reads `st->+8->+X`);
/// a null bound → 0. The compares run in the C's order — the CLASS GATE at
/// +0x10, then 0x1a, 0x1c, 0x1e, 0x20, 0x22, 0x24, 0x26, 0x28, 0x2a, 0x2c,
/// 0x2e, 0x30, 0x36, 0x3a, 0x34, 0x38 (note 0x34/0x38 AFTER 0x3a — the C's
/// order; the semantic is all-seventeen-equal) → 1, any difference → 0.
pub fn ord7_state_cmp(st: &AnimRec, bound: &AnimRec) -> u16 {
    if st.bound == 0 {
        return 0; // 0x0f66: the null-bound gate
    }
    let same = st.class == bound.class // 0x10 — the class-word gate
        && st.w1a == bound.w1a
        && st.w1c == bound.w1c
        && st.w1e == bound.w1e
        && st.w20 == bound.w20
        && st.w22 == bound.w22
        && st.w24 == bound.w24
        && st.w26 == bound.w26
        && st.w28 == bound.w28
        && st.w2a == bound.w2a
        && st.w2c == bound.w2c
        && st.w2e == bound.w2e
        && st.w30 == bound.w30
        && st.w36 == bound.w36
        && st.w3a == bound.w3a
        && st.w34 == bound.w34
        && st.w38 == bound.w38;
    u16::from(same)
}

/// `DH0000` fn [0x1f4f,0x1f64) (21 B, the SIB x9 no-op stub member,
/// byte-identical to ord4's five) — `chk(0)` then return 0.
pub fn ord7_stub() -> u16 {
    0 // 0x1f59 xor ax,ax
}

// ---------------------------------------------------------------- the derived laws

/// One POSE WELL of the editor's filmstrip: the design's authored POSE row
/// resolved to its icon cel. `x` is the row's variant digit (the corpus
/// law x = pose + 1); `cel` the mini figure; `selected_cel` the +57
/// RED-BAND twin; `flipped` the mirror arm.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PoseIcon {
    pub design: u32,
    pub pose: i16,
    pub name: String,
    /// The POSE row's authored facing (0 front, 1 left, 2 right, 3 back).
    pub facing: u16,
    /// The variant digit (the icon arm's x).
    pub x: u32,
    pub cel: u32,
    pub selected_cel: u32,
    /// THE FLIP: the icon is the MIRRORED art (the +50 selector).
    pub flipped: bool,
}

/// The design's authored facing0 (ACTR word 11 = DB+0x1e — the actor-token
/// field35 the DB initializes; `hwh_assets::cast`).
pub fn facing0(db: &CastDb, design: u32) -> Option<u16> {
    Some(db.actrs.get(&design)?.facing0())
}

/// The design's authored POSE ids, ascending — the filmstrip's wells (the
/// corpus census: four on every one of the 22 designs).
pub fn pose_ids(db: &CastDb, design: u32) -> Vec<i16> {
    let mut v: Vec<i16> = db
        .poses
        .keys()
        .filter(|(d, _)| *d == design)
        .map(|(_, p)| *p as i16)
        .collect();
    v.sort_unstable();
    v
}

/// The POSE/EXPR resource id's design (`id / 100` — `hwh_assets::cast`'s
/// `design_of_id` law, ids below 100 = the design-0 default run).
pub fn design_of(id: u32) -> u32 {
    (id as u16 as u32) / 100
}

/// The icon cel of a pose's mini figure: `design*1000 + x*50 + 56` (+57 =
/// the RED SELECTION band) — `crate::cel_resolution`'s thumb law.
pub fn icon_cel(design: u32, x: u32, selected: bool) -> u32 {
    design * 1000 + x * 50 + THUMB_BASE + u32::from(selected)
}

/// THE FLIP LAW: the icon is the MIRRORED art (+50 band) when the staged
/// facing differs from the design's authored facing0 — the plain-vs-mirror
/// band selector (`cel_resolution::VARIANT_OR50`, `+50 ⇔ field37 ≠ field35`
/// @ MAIN16 1050:1fd7; ACTR word 11 = field35's DB initializer).
pub fn flipped(facing: i16, facing0: u16) -> bool {
    (facing as u16) != facing0
}

/// One pose icon resolved. `facing` = the member's staged facing (the
/// mirror selector); pass the design's facing0 for the strip's at-rest
/// look. `None` when the design has no ACTR row (no facing0) or the pose
/// row is missing.
pub fn pose_icon(db: &CastDb, design: u32, pose: i16, facing: i16) -> Option<PoseIcon> {
    let row = db.poses.get(&(design, pose as u16))?;
    let f0 = facing0(db, design)?;
    Some(PoseIcon {
        design,
        pose,
        name: row.name.clone(),
        facing: row.facing,
        x: row.x as u32,
        cel: icon_cel(design, row.x as u32, false),
        selected_cel: icon_cel(design, row.x as u32, true),
        flipped: flipped(facing, f0),
    })
}

/// The pose id of a POSE resource id (`id % 100` — the row's pose token).
pub fn design_pose(id: u32) -> i16 {
    ((id as u16 as u32) % 100) as i16
}

/// THE FILMSTRIP: the design's pose icons in pose order — the editor's
/// four POSE wells (the fifth cell of the C's five-slot table is the
/// star/flip well, `CAST_CELLS`).
pub fn filmstrip(db: &CastDb, design: u32, facing: i16) -> Vec<PoseIcon> {
    pose_ids(db, design)
        .into_iter()
        .filter_map(|p| pose_icon(db, design, p, facing))
        .collect()
}

/// THE FLIP BUTTON's law: the strip's icons toggle the mirror arm IN
/// PLACE — the SAME cels, drawn mirrored (`cel_resolution::pose_thumb_sel`:
/// "the FLIP is the MIRRORED IMAGE of the same cel").
pub fn flip(strip: &mut [PoseIcon], facing: i16, facing0: u16) {
    for icon in strip.iter_mut() {
        icon.flipped = flipped(facing, facing0);
    }
}

/// The animation-selection screen's rows for a roster (the `cast_dump`
/// law without the flush side effect).
pub fn picker_rows(cast: &CastList) -> Vec<PickerRow> {
    let mut out = Vec::new();
    for (r, h) in cast.rows.cells.iter().enumerate().take(cast.rows.count as usize) {
        if let Some(rec) = cast.row_recs.get(h) {
            out.push(PickerRow {
                index: r as i32,
                start: rec.start,
                len: rec.len,
                end: rec.start.wrapping_add(rec.len).wrapping_sub(1),
            });
        }
    }
    out
}

/// The picker's "this row IS the staged animation" law — `ord7_state_cmp`
/// == 1 over the two records (the animation band's compare).
pub fn animation_selected(st: &AnimRec, cand: &AnimRec) -> bool {
    ord7_state_cmp(st, cand) == 1
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_icon_cel_law_is_the_thumb_family() {
        // design 16, x 3 -> 16000 + 150 + 56 = 16206; the +57 red twin.
        assert_eq!(icon_cel(16, 3, false), 16206);
        assert_eq!(icon_cel(16, 3, true), 16207);
    }

    #[test]
    fn the_flip_law_is_the_facing0_selector() {
        assert!(flipped(1, 2)); // ACTORS1: facing 1 staged, facing0 2
        assert!(!flipped(2, 2));
        assert!(flipped(0, 1));
    }

    #[test]
    fn the_picker_row_law_is_start_len_end() {
        let mut cast = CastList::default();
        cast.rows.count = 1;
        cast.rows.cells.push(7);
        cast.row_recs.insert(7, RowRec { word0: 0, len: 4, start: 10 });
        assert_eq!(
            picker_rows(&cast),
            vec![PickerRow { index: 0, start: 10, len: 4, end: 13 }]
        );
    }

    #[test]
    fn the_state_compare_walks_all_seventeen_fields() {
        let a = AnimRec {
            bound: 1,
            class: 1,
            w1a: 2,
            w34: 4,
            w38: 9,
            w3a: 5,
            ..Default::default()
        };
        assert_eq!(ord7_state_cmp(&a, &a), 1);
        assert_eq!(ord7_state_cmp(&AnimRec::default(), &a), 0);
        assert_eq!(ord7_state_cmp(&a, &AnimRec { w3a: 6, ..a.clone() }), 0);
        assert_eq!(ord7_state_cmp(&a, &AnimRec { class: 2, ..a.clone() }), 0);
    }

    #[test]
    fn the_addch_law_appends_one_char() {
        let mut l = TextList::init(None, Some(b"ab"), &mut Tally::default());
        entry_add_ch(&mut l, b'c');
        assert_eq!(l.len, 3);
        assert_eq!(list_byte(&l, 2), b'c');
        assert_eq!(list_count(&l), 3);
        // Grow34(len+1) keeps the NUL terminator one past the new length.
        assert_eq!(list_byte(&l, 3), 0);
    }

    #[test]
    fn the_rec34_build_is_the_scrambled_store_order() {
        // 0x0c6a..0x0cca: f12 is written LAST (the target's order).
        let r = Rec34::template();
        assert_eq!(
            r.0,
            [0, 0, 0, 0xffff, 0xffff, 0xffff, 0, 9, 0, 0, 0, 0, 0, 0xffff, 0xffff, 1, 1]
        );
        assert_eq!(REC34_ORDER[16], 12);
    }

    #[test]
    fn the_c_shapes_match_the_c_allocations() {
        // FarAlloc(0x64) / FarAlloc(0x37) / FarAlloc(0xc) / the 16-B cell.
        assert_eq!(CASTREC_CB, 0x64);
        assert_eq!(CASTLIST_CB, 0x37);
        assert_eq!(SUBCELL_CB, 0xc);
        assert_eq!(CELL_STRIDE, 16);
        assert_eq!(REC_CB, 0x1e);
        assert_eq!(REC31_CB, 0x1f);
        assert_eq!(REC34_CB, 34);
    }

    #[test]
    fn the_pose_id_split_is_the_db_law() {
        // id 1603 -> design 16, pose 3 (cast.rs: id = design*100 + pose).
        assert_eq!(design_of(1603), 16);
        assert_eq!(design_pose(1603), 3);
        assert_eq!(design_of(4), 0);
    }
}
