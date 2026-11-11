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
//!   law, the 30-entry line clamp), `CastFree` fn14 [0x1507,0x1597),
//!   `CastDup` fn15 [0x15bb,0x16be)
//!   (the copy ctor with the −0x15 tally refund), `CastFieldSet` fn16
//!   [0x1706,0x1790) (the older 0x14f1/0x1519/0x156d entry rows are
//!   superseded by the src2 P1-roll-4 spans);
//!   [`ED1814`] fn17 `CastTextLoad` [0x1814,0x19c1) 429 B — THE ROW'S DISPLAY
//!   TEXT: `RecFmt(ds:0x1e42, 0x11, line, name)` joins the two fetched
//!   lists and the result is appended into the record's OWN list base;
//!   [`EG1CA2`] fn25 `CastImport` [0x1ca2,0x1f8b) 745 B — THE SCENE IMPORTER:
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
//!   [`HI03CC`] fns 05/06 `ScriptIdGet` @0x03cc / `ScriptIdPut` @0x03fd —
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
//!   POSE/ANIMATION STATE COMPARE + CONSUME (fn-for-fn since round 64):
//!   the bound record at +0x08 (null → 0); the +0x40 gate (the ladder is
//!   skipped for a slice-0 record over a class-1 bound); the class-1
//!   exits; the word fields X = 0x1a, 0x1c, 0x1e, 0x20, 0x22, 0x24, 0x26,
//!   0x28, 0x2a, 0x2c, 0x2e, 0x30, 0x36, 0x3a, 0x34, 0x38, 0x32 compared
//!   `st->+X` vs `st->+8->+X` in that order (+0x32 the SEVENTEENTH, last
//!   at 0x110b) — then the CONSUME HALF (0x1121..0x1305): the anchor
//!   match clears +0x58 (and the arm's +0x3d at a zero offset), the arm
//!   stamping walk (seg14:0xbf7 next; the arm's +0x1d size, +0x2d
//!   marker, +0x3d run byte — the gid-0x1068 band's arm-object law), the
//!   zero-size tail, the ladder adoption (0x22 bytes when +0x40 == 0),
//!   `+0x40 += bound->+0x40`, the fn-08a7 unlink, the release block, al
//!   = 1. The picker's "this row IS the staged animation" law rides the
//!   COMPARE half ([`ord7_state_cmp`]); the full law is
//!   [`ord7_state_eval`], the fn-1378/18e8 re-eval seam;
//!   fn [0x1f4f,0x1f64) `Ord7Stub` — the 21-B no-op stub (SIB x9).
//!   FINISHED fn-for-fn (round 61): the band's 16 decomp FUN defs are all
//!   ported — the ctor/dup/copy/cell producers (`ord7_anim_new` 0x0260 /
//!   `ord7_anim_dup` 0x0557 / `ord7_anim_new_copy` 0x03cb /
//!   `ord7_anim_new_cell` 0x064d), the record free (`ord7_anim_free`
//!   0x07b7, the record vt's slot), the chain pair (`ord7_insert_after`
//!   0x084a / `ord7_chain_unlink` 0x08a7 over +8/+0xc), the frame band
//!   (`ord7_frame_band` 0x094a), the arm-chain builder (`ord7_arm_new`
//!   0x0a34, the 0x0a34 ARTIFACT), the split (`ord7_anim_split` 0x0be4,
//!   the 0x0be4 ARTIFACT), the position getter (`ord7_anim_pos_get`
//!   0x0ed2 + its [0x0ef6,0x0f3e) run tail), the splice giant
//!   (`ord7_splice` 0x1378, the 0x1378 ARTIFACT / SEGMENT GIANT), the
//!   track pair (`ord7_track_set` 0x1e95 / `ord7_track_free` 0x1ee7),
//!   and the node-list family behind them (`ord7_list_new` 0x007a /
//!   `ord7_list_free` 0x00d0 / `ord7_list_insert` 0x0126 /
//!   `ord7_list_unlink` 0x0177 / `ord7_list_move` 0x0225). The remaining
//!   census-split spans (`ord7_bounds_set` 0x081d, `ord7_range_delete`
//!   0x18e8, `ord7_range_extract` 0x1b58, `ord7_anchor_map` 0x1df3) ride
//!   alongside — the whole segment is classified, no gap rows left. The
//!   record is the BCC class **AttrListEl** (the RTTI string at 0x1f6b,
//!   size word 0x59 in the descriptor at 0x1f7b); the MAIN16/seg15/seg40
//!   arm seams ride [`RosterSys`] as the fixup-resolved externs.
//!
//!   THE IMPORTER CENSUS (round 69, ticket SRC2-ANIM-3 — the fixup-table
//!   method over all 43 HH16.EXE segments; closes the wave-2 GAP row's
//!   "ordinals 1-6, 8-13 (12 members)" guess). The NE ENTRY TABLE is NOT
//!   it: HH16.EXE exports exactly FOUR named ordinals —
//!   `WINNETSETUPDIALOGPROC` ord 1 → seg 2 @0x0289, `SDLOGWINPROC`
//!   ord 2 → seg 34 @0x0c02, and the two mangled C++ names (ord 3/4) →
//!   seg 35 @0x0c19/0x013f — entry-table bytes at NE+0x5bb (28 B:
//!   `04ff 01cd3f 0289-02 01cd3f 220c-02 01cd3f 2319-0c 01cd3f 233f-01
//!   0000`), resident-name table NE+0x26 walk); ordinals 5+ are the
//!   UNUSED bundle, and NONE of the four exports targets seg 7 — the
//!   band's "exports" in the census sense are its INBOUND far-fixup
//!   entry points. Measured: **152 inbound sites** — self (gid 0x1030,
//!   the intra-band calls) 51, **seg 13 (gid 0x1060, the scene/act
//!   band) 39, seg 14 (gid 0x1068, THE ARM-OBJECT band) 36, seg 15
//!   (gid 0x1070) 13, seg 19 (gid 0x1090) 10, seg 31 (gid 0x10f0, the
//!   world/stage-prop band) 3**; segments 1-6 and 8-12 (the GAP row's
//!   guessed importers) import ZERO — the only importer inside that
//!   range is seg 13. The EXTERNAL FN-ENTRY SURFACE is 23 offsets / 95
//!   sites: list_dtor 0x0000 ×1 (seg14), list_new 0x007a ×1 (seg14),
//!   list_free 0x00d0 ×1 (seg14), list_insert 0x0126 ×8 (seg14 ×4 +
//!   seg15 ×4), list_unlink 0x0177 ×4, list_move 0x0225 ×6, anim_new
//!   0x0260 ×1 (seg31), anim_new_copy 0x03cb ×3 (seg13 + seg19 ×2),
//!   anim_new_cell 0x064d ×1 (seg13), anim_free 0x07b7 ×3 (seg19 ×2 +
//!   seg31), bounds_set 0x081d ×12 (seg13 ×2 + seg14 ×10), frame_band
//!   0x094a ×6 (seg13 ×5 + seg14), arm_new 0x0a34 ×4, anim_split 0x0be4
//!   ×3 (seg13 ×2 + seg14), anim_pos_get 0x0ed2 ×21 (seg13 ×7 + seg14
//!   ×11 + seg15 ×3 — the BAND'S HEAVIEST EXPORT), state_eval 0x0f3e ×1
//!   (seg13 @0x208c), splice 0x1378 ×1 (seg14 @0x31d3), range_delete
//!   0x18e8 ×1 (seg14 @0x4e39), range_extract 0x1b58 ×4 (seg13),
//!   anchor_map 0x1df3 ×3 (seg13), track_set 0x1e95 ×2 (seg19),
//!   track_free 0x1ee7 ×1 (seg13), stub 0x1f4f ×7 (seg13 — the
//!   notification hook the scene band rides). Plus SIX DATA sites into
//!   the tail run: 0x1f64 ×2 (seg13), 0x1f7b ×3 (seg19 ×2 + seg31 — the
//!   AttrListEl RTTI descriptor as the class identity), 0x1fd9 ×1
//!   (seg13). INTERNAL-ONLY spans (never imported across segments):
//!   anim_dup 0x0557, insert_after 0x084a, chain_unlink 0x08a7 — and
//!   every continuation run. The census gate in `tests/roster.rs`
//!   (`the_ord7_importer_census_is_pinned`) pins the surface + the
//!   per-importer counts; no NEW FUN defs surfaced (the whole segment
//!   was already classified 26/26 — every def rides a coverage row).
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
/// `ED1814` 0x1861: the display-text fmt cell (ds:0x1e42). BYTE LAW
/// (round 84): the literal lives INLINE in MAIN16's DGROUP (seg 57) at
/// ds:0x1e42 — bytes `3c 3c 20 25 68 64 20 25 73 20 25 73 20 3e 3e 00` =
/// `"<< %hd %s %s >>"` (dumped 0x1e40..: ds:0x1e40 = `" \0"`, the space
/// fmt; ds:0x1e53 = `"%hd %s %s"`), consumed by the seg1:0x2bdf fmt call
/// at ED1814 0x1883 (args: the ss 0x440 buffer, ds:0x1e42, 0x11, then
/// the +0x44/+0x54 lists' [+8..+0xc] far fields; `add sp,0x12`) — the
/// old "DGROUP ord 8 (0x1040)" guess named the wrong band.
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
/// The errFmt1 + RecFail10 pair's literals (the 13-word ABI, the 10-byte
/// errrec, the 5 / 0xffff shape): `LIT_1BBF` = `ED1814` fn17's ds:0x1bbf
/// RecFail10 cell (its ErrBuild7 far lit is 0xffff:0x1bf3 = `LIT_1BF3`);
/// `LIT_19D1` = `EG1CA2` fn25's ds:0x19d1 RecFail10 cell (its ErrBuild7
/// far lit is 0xffff:0x1a05 = `LIT_1A05`).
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

/// `DH0000` fn [0x0260,0x03cb) 0x0278: `FarAlloc(0x59)` — THE ANIMREC
/// (the BCC class `AttrListEl`; the descriptor at gid 0x1030 0x1f7b
/// carries the same size word).
pub const ANIMREC_CB: u16 = 0x59;
/// `DH0000` fn [0x007a,0x00d0) 0x00af — the NODE-LIST object's vt (the
/// write-site fixup: the imm is patched to 0x1fcd; the file bytes carry
/// the pre-reloc 0x1fd5). Slot +8 = fn [0x00d0,0x0126) (the list free);
/// the fixup data at 0x1fcd points at the EnumerableClass descriptor
/// 0x1fd9, the twin of the record vt's 0x1f7b.
pub const ORD7_VT_LIST: u32 = 0x1fcd;
/// `DH0000` fn [0x0260,0x03cb) 0x029f — the ANIMREC's vt (fixup 0x1fc1;
/// file bytes 0x1fc9). BYTE LAW (round 84, the twin tables fully named):
/// the vt table at 0x1fc1 carries slot +0 = the class-descriptor far
/// pointer (span-4 fixup → seg7:0x1f7b, inside the RTTI descriptor run —
/// the `AttrListEl *` name bytes sit at 0x1f6c) and slot +8 = the
/// FUNCTION entry (span-4 fixup 0x1fc9 → seg7:0x7b7, the record free
/// [0x07b7,0x081d)) — the slot fn 094a/0f3e invoke. The LIST twin is
/// byte-identical in shape: table 0x1fcd, slot +0 → the descriptor
/// 0x1fd9 (name bytes at 0x1fa1), slot +8 → seg7:0xd0 (the list free,
/// fixup 0x1fd5). NOTHING is loader-unnamed: the descriptor word is
/// DATA (never a dispatch target), the function slot names 0x7b7 — the
/// port's direct dispatch of the release vcalls to the record free IS
/// the byte law, and the polymorphic-twin question closes on the
/// parallel REC/LIST table structure.
pub const ORD7_VT_REC: u32 = 0x1fc1;
/// `DH0000` fn [0x018e8,0x1af8) 0x1a90 — the RUN-flag word: `and
/// +0x32, 0xfeff` clears bit 8 when a whole arm is emptied in place.
pub const ORD7_FLAG_RUN: u16 = 0x0100;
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
    /// +0x10..0x17 — CLOSED (round 74): no static accessor touches these
    /// cells. The probe (`tmp/anim5_probe.py`: capstone disp scan over
    /// seg12 EC1354/ED1814/EG1CA2 + the seg21 CastInit/CastDrop/CastBind
    /// thunks) surfaced only stack-arg displacements; every Cast* entry
    /// point is a vt thunk through the ds:0x6c64 singleton (its one writer
    /// is seg21 0x1542, `mov [0x6c64], ax` — the loader/runtime binding),
    /// so only the bound class's bodies could reach these cells. Port
    /// keeps them zero-filled Raw.
    pub head10: Raw<8>,
    /// +0x18 — the second vt cell (`CAST_VT18`; +0x1a = 0).
    pub vt18: FarPtr,
    /// +0x1c..0x3f — CLOSED (round 74, same probe: no static accessor).
    pub head1c: Raw<0x24>,
    /// +0x40 — CLOSED (round 74, same probe: no static accessor).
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
    /// +0x04..0x14 — the base-class 0x17 sub-object's body (BYTE LAW
    /// round 84: CastNew far-calls the 0x17-class ctor seg19:0x1518 on p
    /// at 0x028e BEFORE stamping the derived vt pair; that ctor inits
    /// p+4 as ONE string member — `push 0; push p+4` → seg34:0x0e42,
    /// 0x156d — and stores +0x14 byte = 0 (0x157e) and +0x15 word =
    /// 0xffff (0x1578, overwritten by CastNew's +0x15 = 0 at 0x02da)).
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
    /// The row records the cells point at (the C's `ListFetch24b` =
    /// seg24:0x0f0e targets — CastDump's reads are BYTE-PINNED (round
    /// 84): +0x04 LENGTH and +0x08 START dwords pushed at 0x09cb/0x09d3
    /// with start+len−1 composed at 0x09db-0x09e0. BYTE LAW round 86: the
    /// +0x00 word IS WRITTEN — every record is born through the 0xc-class
    /// ctor fn [0x17ce,0x183e) which stamps it **0x1984** (see
    /// [`RowRec::word0`]); the builder fn [0x0d7b,0x126d) fills the list
    /// from the cell table + the +0x23 flags dword).
    pub row_recs: BTreeMap<u32, RowRec>,
}

/// `HO0978` fn14's row record (the C reads +4 (len) / +8 (start)).
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct RowRec {
    /// +0x00 — THE CLASS VT WORD **0x1984** (BYTE LAW round 86: THE WRITER
    /// BAND FOUND — the 0xc-record class ctor fn [0x17ce,0x183e) stores it
    /// @0x1811 (`26 c7 07 84 19`), the +2 twin is the loader patch to
    /// seg32:0x197c @fixup 0x180f — the word = twin+8; the ctor also
    /// self-allocs New(0xc) @0x17e6 on the null arm and stores [+4] =
    /// arg2 / [+8] = arg3 @0x181d/0x1829. EVERY row record is born
    /// through this ctor: the builder fn [0x0d7b,0x126d) near-calls it
    /// @0x0df2 (after its own New(0xc) @0x0dbd — args (rec, flags23 −
    /// 0x80, 0x80)) and @0x1018 (the split path, args (rec, end−x, x+1)),
    /// inserting via `Ord5Set(rec, p+0x27)` @0x0e22 and adjusting +4/+
    /// 8 in place on the cell-boundary walks @0x0f7b/0x0f8b/0x0fce/0xfe0.
    /// The +4/+8 LENGTH/START cites live on [`CastList::row_recs`].
    pub word0: u16,
    /// +0x04 — the row LENGTH.
    pub len: i32,
    /// +0x08 — the row START.
    pub start: i32,
}

/// `DH0000` fn [0x0000,0x007a)'s linked node (the release walk's operand;
/// the fields at the C's offsets; the nodes live in the band's flat far
/// heap — the SAME namespace the record chain's handles come from).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Ord7Node {
    /// +0x14 — the payload dword handed to the release vcall.
    pub payload: u32,
    /// +0x17 — the NEXT node (0 = end; the walk zeroes it).
    pub next: Far,
    /// +0x1b — the PREV node (fn [0x0126,0x0177) writes it, the walk and
    /// fn [0x0177,0x0225) zero it).
    pub prev: u32,
}

/// `DH0000` fn [0x0000,0x007a)'s list head.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Ord7List {
    /// +0x04 — the head node (the walk steals it, then zeroes it).
    pub head: Far,
}

/// `DH0000`'s animation/pose STATE record — the BCC class **AttrListEl**
/// (the RTTI name string at gid 0x1030 file offset 0x1f6b; class
/// descriptor 0x1f7b carries the size word 0x59). The FULL layout is
/// pinned by the producer fn [0x0260,0x03cb)'s `FarAlloc(0x59)` field
/// ladder, fn [0x084a,0x08a7)'s +8/+0xc chain, fn [0x1e95,0x1ee7)'s
/// +0x44/+0x4c tracks, and fn [0x0be4,0x0ed2)'s +0x50 nine-word tail:
/// 89 bytes, the vt `ORD7_VT_REC` (0x1fc1 — the write-site fixups; slot
/// +8 = fn [0x07b7,0x081d), the virtual free).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct AnimRec {
    /// +0x00 — the vt pair (the producers store `ORD7_VT_REC`, word +2 = 0).
    /// +0x04 — the embedded NODE LIST head (fn [0x0000,0x007a)'s walk).
    pub head00: Raw<8>,
    /// +0x08 — THE BOUND RECORD (the compare's second operand; 0 → 0),
    /// and the NEXT link of the +8/+0xc record chain (fn 084a/08a7).
    pub bound: Far,
    /// +0x0c — the chain's PREV link (fn 084a; dword).
    pub prev: u32,
    /// +0x10 — THE CLASS-WORD GATE: 1 = the cell/arm class (fn 064d).
    /// The decode's gate law (0x0f69..0x1121): the fn-0f3e ladder is
    /// SKIPPED for a (slice 0, class-1 bound) pair; under the ladder a
    /// class-1 `st` or a class-1 bound exits 0. (The picker's
    /// [`ord7_state_cmp`] rides the simpler `+0x10 == +0x10` gate.)
    pub class: u16,
    /// +0x12 — the ARM ANCHOR (the current arm's handle; fn 0ed2 reads it,
    /// fn 081d/0be4/1378 write it).
    pub arm_at: u32,
    /// +0x16 — the ARM OFFSET within the anchor (fn 081d/0be4/1378/1df3).
    pub arm_off: u32,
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
    /// +0x32 — the SEVENTEENTH compare word (0x110b..0x111d, the LAST
    /// `jne 0x1307` — the round-61 phase-level render missed it; fixed
    /// to the bytes this round); also fn 18e8's run-flag word (`&=
    /// 0xfeff` clears bit 8 when a whole arm empties in place).
    pub w32: u16,
    /// +0x34 — compared AFTER 0x3a in the C's order.
    pub w34: u16,
    /// +0x36.
    pub w36: u16,
    /// +0x38.
    pub w38: u16,
    /// +0x3a — compared BEFORE 0x34/0x38 in the C's order.
    pub w3a: u16,
    /// +0x3c — the CELL ID (the class-1 resource handle: fn 064d's arg,
    /// fn 094a/18e8 release it, fn 1b58 re-dups it via the ord15:0xb49 seam).
    pub cell_id: u32,
    /// +0x40 — THE SLICE WIDTH (the arm's frame count: fn 064d sets 1,
    /// fn 0be4/1378/18e8 split it, fn 0f3e accumulates it).
    pub slice: u32,
    /// +0x44 — the TRACKED resource id (fn 1e95 sets, fn 1ee7 releases).
    pub track_id: u32,
    /// +0x48 — the tracked length (fn 1e95's second arg).
    pub track_len: u32,
    /// +0x4c — the tracked CHAIN (a record handle fn 1ee7 hands to the
    /// frame band 0x094a).
    pub track_chain: u32,
    /// +0x50 .. +0x61 — the nine-word tail (fn 0be4's `memcpy(.., 9)`
    /// moves the old record's tail onto the split).
    pub tail50: Raw<18>,
    /// +0x58 — the DIRTY byte (producers store 0; fn 0be4/1378/18e8 clear).
    pub flag58: u8,
}

impl AnimRec {
    /// The ARM SIZE dword at +0x1d — the byte-packed field the arm walks
    /// read (`mov eax, es:[bx+0x1d]` at 0x0f3e/0x1378/0x18e8/0x1df3). It
    /// ALIASES the word fields (BCC -a byte packing): +0x1d..+0x20 =
    /// w1c.hi, w1e, w20.lo.
    pub fn arm_size(&self) -> u32 {
        u32::from(self.w1c >> 8)
            | u32::from(self.w1e) << 8
            | u32::from(self.w20 & 0xff) << 24
    }

    /// The +0x1d store (same aliasing, e.g. fn 0be4's anchors read it back).
    pub fn set_arm_size(&mut self, v: u32) {
        self.w1c = (self.w1c & 0xff) | ((v as u16) << 8);
        self.w1e = (v >> 8) as u16;
        self.w20 = (self.w20 & 0xff00) | ((v >> 24) as u16);
    }
}

/// `EB0B10` fn09's frame state (the two list cells, the flags, the seek
/// pair, the `wrapped` byte cell, the record buffer, the found record).
#[derive(Debug, Clone, Default)]
pub struct CacheLoad {
    /// [bp-0x12] — the tag-run accumulator (the C's `l1`, ctor'd FIRST at
    /// 0x0b34; takes the Rec34/NAME run; the ThingRef arm's NAME half).
    pub l1: TextList,
    /// [bp-0x22] — the tag-run accumulator (the C's `l2`, ctor'd at 0x0b44;
    /// takes the LINE run; its state drives the `FL_EMPTY` bit).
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
    /// allocation + the push-cs ctor — the lists are ADOPTED, BYTE LAW
    /// (round 84): the ctor (seg26:0x025c, reached by the 0x0f1a
    /// cs-near call with (handle, 0xd1, &l1, &l2, flags)) reads each
    /// source list's internal far pointer ([+8..+0xc]) and initializes
    /// its +0x16/+0x26 string members FROM those pointers via
    /// seg34:0x10a6 (0x02f7-0x030e for l1, 0x0319-0x0330 for l2) —
    /// pointer adoption, not a char copy; the scope-end releases then
    /// walk emptied locals. The −0xb tally refund sits at 0x0f20.
    /// 0 = the allocation failed (no tally refund).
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
    //
    // THE ARM-OBJECT LAW (gid 0x1068, the arm band — pinned round 64 by
    // linear decode: FUN_1068_0000 ctor 0x00bb/0x00d3, the walkers
    // 0x0b6d/0x0bad/0x0bf7+run, FUN_1068_0c92, FUN_1068_138a, FUN_1068_141c,
    // FUN_1068_14ba+run): +0x08 far link (the +8 chain seek/bad walk to
    // its tail); +0x10/+0x12 far link (the descent resolve/pos walk);
    // +0x14/+0x16 far link (the sibling advance; the cell's ring head);
    // +0x18 flag byte (the flagged-node skips); +0x1d SIZE dword (the
    // walk/sum law of 0x138a/0x14ba; the +0x21/+0x25 twins FUN_1068_141c
    // sums); +0x2d MARKER far ptr (ctor-zeroed; the consume stores `st`);
    // +0x3d RUN byte (ctor-zeroed; the re-anchor clears it).
    //
    /// MAIN16 seg14:0xb6d — the arm SEEK (fn 0be4 0x0d5d): the bytes'
    /// ABI is ONE far-ptr arg — `walk p->+8 to the tail, return it`
    /// (FUN_1068_0b6d) — and the RESOLVE seam consumes the tail with the
    /// pos/out/flag cell. The port's seam keeps the round-61 model
    /// `(anchor, pos) -> (handle, out)`: `handle` = the seeked tail, the
    /// out cell rides resolve's `*out = pos - acc` (FUN_1068_14ba).
    fn ord7_arm_seek(&mut self, _anchor: u32, _pos: u32) -> (u32, u32) {
        (0, 0) // the mock default — the band's gates script the view
    }
    /// MAIN16 seg14:0x14ba — the handle RESOLVE (fn 0be4 0x0d67): the
    /// bytes' ABI is `(cell far, pos dword, out far ptr, flag byte)` →
    /// the resolved arm (0 = the cell's +0x14 ring is empty, `*out` =
    /// pos): walk the +0x14 ring by +0x1d sums while `sum + size < pos`
    /// (signed jl), advance over an exact boundary (+0x10 or FUN_1068_0c92),
    /// `*out = pos - acc`, recurse on the arm. The port's seam keeps the
    /// round-61 handle view `(handle) -> arm`.
    fn ord7_arm_resolve(&mut self, _handle: u32) -> u32 {
        0
    }
    /// MAIN16 seg14:0xbf7 — the arm-chain walk (the fixup seam behind
    /// every `push arm; lcall` in fns 0f3e/0be4/1378/18e8/1b58/1df3):
    /// FUN_1068_0bf7's traversal — the +8 descent (counting the
    /// +0x18-flagged nodes), the +0x10 descent, the +0x14 sibling
    /// advance consuming the counter — returns the next arm, 0 = end.
    fn ord7_arm_next(&mut self, _arm: Far) -> Far {
        0
    }
    /// MAIN16 seg14:0x138a — the arm POSITION (fn 0ed2's run tail 0x0f03):
    /// FUN_1068_138a — recursive over the cell's +8 chain; per level it
    /// sums the +0x1d sizes over the +0x10 ring from the +0x14 head
    /// until back at the cell; returns the dword position.
    fn ord7_arm_pos(&mut self, _anchor: u32) -> u32 {
        0
    }
    /// The MAIN16 arm object's +0x1d size dword (read at 0x0e06/0x1523/
    /// 0x19e1's siblings/0x1e24 — the arms live in MAIN16's heap, the port
    /// reads them through the seam set).
    fn ord7_arm_size(&mut self, _arm: Far) -> u32 {
        0
    }
    /// The arm object's +0x2d marker store (0x0e3b/0x169a/0x17d2/0x182e,
    /// and the consume half's 0x11d7/0x1214): `arm->+0x2d = rec` (the
    /// marker the cycle walks compare to `rec`).
    fn ord7_arm_mark(&mut self, _arm: Far, _rec: Far) {}
    /// The arm object's +0x2d marker read (0x0ea2/0x17f5/0x1851).
    fn ord7_arm_marker(&mut self, _arm: Far) -> Far {
        0
    }
    /// The arm object's +0x3d byte clear (0x0ddb/0x1186 — the run-byte
    /// reset the re-anchored arm gets).
    fn ord7_arm_reset(&mut self, _arm: Far) {}
    /// seg40:0x30b — the release-count seam (fns 094a/0f3e/18e8 0x09c0/
    /// 0x12bc/0x1a4e): `(rec, 0)` → the node count the release prices;
    /// every caller adds the return to the tally. FUN_1140_030b's law
    /// (decoded round 64): rec == 0 → 0; `p = *(far*)(rec + flag)` (the
    /// second arg is a WORD OFFSET into the record), the count is
    /// `word[far_ptr_at(p-8) + 0x1a]` — the heap-block list object's
    /// count word.
    fn ord7_release_count(&mut self, _rec: Far, _flag: u16) -> u16 {
        0
    }
    /// seg15:0xa89 — the PAIR id release (fn 18e8 0x19f8): `(acc, id)`.
    fn ord7_id_free2(&mut self, _a: u32, _b: u32) {}
    /// seg15:0xb21 — the id release (fns 094a/18e8 0x09a1/0x1a0a).
    fn ord7_id_free(&mut self, _id: u32) {}
    /// seg15:0xb49 — the id DUP (fn 1b58 0x1d61): a new handle for the
    /// extracted arm's cell id; `dx:ax` → the new id.
    fn ord7_id_dup(&mut self, _id: u32) -> u32 {
        _id
    }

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
            // 0x01378/0x014ed: the `je 0x14ed` fail arm lands ON the inc —
            // ALL paths price the +1 (EC1354 fn13).
            tally_add(sys, tally, 1);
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
    // 0x1413..0x1442: the space-skip law. BYTE LAW (round 84): the C
    // loads the DWORD count and decrements it (`mov eax, es:[bx+0x48];
    // dec eax` 0x1416-0x141b — count−1 wraps to 0xffffffff on an EMPTY
    // list), pushes it with &p+0x44 through the list's vtable slot +4
    // (`les bx, es:[bx+0x44]; lcall es:[bx+4]` 0x142c-0x1430), reads the
    // one returned far byte (0x143b) and tests `cmp ax, 0x20` (0x143f) —
    // on empty the fetch lands BEFORE the buffer at index −1. The port
    // models the fetch and yields 0 (not a space) there.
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

/// `EC1354` fn14 `CastFree` ([0x1507,0x1597) 144 B — src2 EC1354; the
/// roster's older @0x14f1 entry row is superseded) — the dtor: tally -= 1; the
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

/// `EC1354` fn15 `CastDup` ([0x15bb,0x16be) 259 B — src2 EC1354; the
/// roster's older @0x1519 entry row is superseded) — the copy ctor. `src` given →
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

/// `EC1354` fn16 `CastFieldSet` ([0x1706,0x1790) 138 B — src2 EC1354; the
/// roster's older @0x156d entry row is superseded) — the field copier.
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

/// `ED1814` fn17 `CastTextLoad` (gid 0x10c8 ord 26, fn17 [0x1814,0x19c1)
/// 429 B) — THE ROW'S DISPLAY TEXT. The law: `DynListFetch` the source's
/// +0x44 (NAME) then +0x54 (LINE) lists as fresh string objects;
/// `RecFmt(fmt[0x440], ds:0x1e42, 0x11, *(s2+8), *(s1+8))` — THE C PUSHES
/// THE LINE FIRST, THE NAME SECOND; each fetched object is `ObjDrop`ped +
/// deleted (the tally += the WORD result — the C's `add [0x10]`);
/// `fh == -1` → the error pair (errFmt1's far lit 0xffff:0x1bf3 + the
/// ds:0x1bbf RecFail10 cell, the 13-word ABI); `TLBuf(fmt)` ADOPTS the
/// formatted buffer and `EntryQuery(self, &l1)` appends it into the
/// record's OWN list base; `EntryRelease(self, 2)`; the 0x019a9 add/adc
/// rides the LOCAL [bp-0x1e] cell (modeled 0); the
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
        // 0x01920..0x01950: the ladder-1 error pair — errFmt1 (the far lit
        // 0xffff:0x1bf3) + RecFail10 with the ds:0x1bbf DGROUP cell (the
        // 13-word ABI; 0x1a05 is EG1CA2's far lit, not this fn's).
        sys.err_pair(LIT_1BBF);
    }
    // 0x0195d TLBuf(fmt) adopts the 0x440-byte format buffer (the target
    // hands the buffer over — NO explicit release on this arm); 0x01975
    // EntryQuery(self, &l1) appends it into the record's LIST BASE;
    // 0x0199c EntryRelease(self, 2); 0x019a9's add/adc rides the LOCAL
    // [bp-0x1e] packed LONG (the EC1354 fn16 twin "[bp-0x16] += 4" — NOT
    // the DGROUP cell; modeled 0, the cast_field_set convention); the C's
    // return is 0 (the park cell is EH-domain), the port returns fh.
    fmt.truncate(FMT_CB);
    let l1 = TextList::init(None, Some(&fmt), tally);
    p.base.entry_query(&l1);
    sys.entry_release(&mut p.base, 2);
    tally_add(sys, tally, 0); // 0x019a9: the local-cell price
    fh
}

// ---------------------------------------------------------------- EG1CA2 fn25

/// `EG1CA2` fn25 `CastImport` (gid 0x10c8 ord 26, fn25 [0x1ca2,0x1f8b)
/// 745 B) — THE SCENE-CAST IMPORTER (the ctor + the scene block's scan).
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
        let d = sys.obj_drop(cell, 0) as i32; // 0x01e6d (the ladder)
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

/// `HH025C` fn28 `CastCellGet` (MAIN16 0x10f8 fn @0x1aab — BYTE-TRUE
/// start, round 84; fn04's extern at 0x0328) —
/// THE CELL-STRIDE LAW. The C: `mov eax, es:[bx+4]` (0x1abf — the count
/// dword), `cmp eax, [bp+0xa]` (0x1ac4), `ja 0x1ad6` (0x1ac8 `77 0c`) →
/// the ErrAssert29 far call (0x1acf → seg29:0x1a6d), then the
/// `*(es:bx+8) + idx<<4` fetch. The assert therefore fires on the
/// IN-RANGE indices — the polarity IS the C's, byte-verbatim (the `ja`
/// form re-verified round 84; the census recorded it verbatim); the port
/// keeps it and returns the cell.
pub fn cast_cell_get<'a>(
    sys: &mut dyn RosterSys,
    p: &'a mut SubCell,
    idx: i32,
) -> Option<&'a mut FarList> {
    // 0x1abf/0x1ac4/0x1ac8: `mov eax, es:[bx+4]` / `cmp eax, [bp+0xa]` /
    // `ja 0x1ad6` — UNSIGNED above on the raw arg dword.
    if p.count > idx as u32 {
        sys.err_assert29(FarPtr(DG_ASSERT_2294)); // 0x1ac9
    }
    // 0x1ad2..0x1adb: `*(es:bx+8) + idx<<4` — the 16-byte cell stride.
    p.cells.get_mut(idx as usize)
}

// ---------------------------------------------------------------- HH025C fns 03-04

/// `HH025C` fn03 `CastNew` (gid 0x10f8 ord 32 @ 0x025c, 148 B, 4 fixups) —
/// THE CAST-LIST (ROSTER) CTOR. `thisp` = the C's slot (0 = allocate). The
/// law: `FarAlloc(0x37)` (null → the `je 0x2e0` fail arm lands ON the inc —
/// return 0 with the +1 priced); `CastClear19(+0x27)`; the
/// {0x1990, sel} vt pair; `CastSubNew(+0x17, 5L)` — THE FIVE WELLS;
/// `ListNew33(+0x27, 5L)` — the five-row list; `+0x23 = 0x80`; `+0x15 = 0`;
/// tally += 1 (ALL paths). NON-EH (no ladder).
pub fn cast_list_new(sys: &mut dyn RosterSys, thisp: FarPtr) -> (FarPtr, CastList) {
    let mut handle = thisp;
    if handle.0 == 0 {
        handle = sys.far_alloc(CASTLIST_CB); // 0x0274
        if handle.0 == 0 {
            // 0x027b: the `je 0x2e0` fail arm lands ON the 0x02e0 inc —
            // ALL paths price the +1 (HH025C fn03).
            sys.add_tally(1);
            return (FarPtr(0), CastList::default());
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

/// `HI03CC` fn05 `ScriptIdGet` (gid 0x10f8 ord 32, fn05 [0x03cc,0x03fd)
/// 49 B) — the script window's CURRENT-RECORD handle: `ScriptGet6(4,
/// ScriptH)` at the [0x4f48] cell. The animation/script window's key.
pub fn script_id_get(sys: &mut dyn RosterSys) -> u16 {
    let h = sys.script_h(); // the DGROUP 0x110c cell
    sys.script_get6(SCRIPT_KIND, h) // 0x03e8
}

/// `HI03CC` fn06 `ScriptIdPut` (fn06 [0x03fd,0x0427) 42 B — src2 HI03CC;
/// the roster's older @0x03e6 cite named fn05's call site) — the put arm:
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
    // 0x09a4: the loop gate is the `ja` — UNSIGNED above (`count > r` on
    // the raw dwords, HO0978 fn14).
    while cast.rows.count > r as u32 {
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
                n.prev = 0;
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

/// The seventeen-word ladder in the C's compare order (0x0fab..0x111d —
/// each `mov ax,es:[bx+X] / les bx,[bp+6] / les bx,es:[bx+8] / cmp
/// ax,es:[bx+X] / jne 0x1307`): all equal → true, any difference →
/// false. The seventeen words: 0x1a, 0x1c, 0x1e, 0x20, 0x22, 0x24,
/// 0x26, 0x28, 0x2a, 0x2c, 0x2e, 0x30, 0x36, 0x3a, 0x34, 0x38, 0x32 —
/// 0x34/0x38 compare AFTER 0x3a and +0x32 is the SEVENTEENTH, the last
/// `jne` at 0x111d (the twenty long-jccs = 3 gate jccs + these 17).
fn ord7_seventeen_eq(st: &AnimRec, bound: &AnimRec) -> bool {
    st.w1a == bound.w1a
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
        && st.w38 == bound.w38
        && st.w32 == bound.w32
}

/// `DH0000` fn [0x0f3e,0x1305) (967 B, 9 fixups, 20 long-jccs) — the
/// COMPARE LAW the picker rides ([`animation_selected`]). The bound
/// record at +0x08 is the second operand (the C reads `st->+8->+X`); a
/// null bound → 0; the class gate (+0x10 equal) and the seventeen-word
/// ladder ([`ord7_seventeen_eq`]) must both hold → 1, else 0.
///
/// (This is the COMPARE half only — the picker's row-match law. The
/// full fn 0f3e, compare + consume, is [`ord7_state_eval`].)
pub fn ord7_state_cmp(st: &AnimRec, bound: &AnimRec) -> u16 {
    if st.bound == 0 {
        return 0; // 0x0f66: the null-bound gate
    }
    let same = st.class == bound.class && ord7_seventeen_eq(st, bound);
    u16::from(same)
}

/// `DH0000` fn [0x1f4f,0x1f64) (21 B, the SIB x9 no-op stub member,
/// byte-identical to ord4's five) — `chk(0)` then return 0.
pub fn ord7_stub() -> u16 {
    0 // 0x1f59 xor ax,ax
}

// ---------------------------------------------------------------- DH0000 — the remaining band members
//
// Ported fn-for-fn from the census walk (fndump7, 26 spans, 16 decomp FUN
// defs) + the fixup-target table (ord7:51 rows — every seam below is a
// resolved cross-segment target). The three members above (fn 0x0000 /
// 0x0f3e / 0x1f4f) plus the 13 members here complete the 16/16; the
// census-split spans between FUN starts (0x00d0, 0x0126, 0x0177, 0x0225,
// 0x064d, 0x07b7, 0x18e8, 0x1b58, 0x1df3) are ported alongside as the
// helpers their FUN callers invoke. The record/chain model: `recs` is the
// port's far-heap stand-in for the band's AttrListEl objects (Far handles,
// 0 = null), `nodes` the same for the embedded list's Ord7Node objects.

/// The record's +4 head, taken fn-0000 style: the read ZEROES the
/// record's own cell (the C's walk runs on the real memory — fn 0000's
/// `es:[bx+4] = 0` at 0x0021), so a later walk of the same record
/// (AnimFree's ListFree) finds the stolen head and stops.
fn rec_take_head(recs: &mut BTreeMap<Far, AnimRec>, rec: Far) -> Ord7List {
    let mut lst = Ord7List::default();
    if let Some(r) = recs.get_mut(&rec) {
        lst.head = u32::from_ne_bytes(r.head00[4..8].try_into().expect("the +4 head"));
        r.head00.0[4..8].copy_from_slice(&[0; 4]);
    }
    lst
}

/// `DH0000` fn [0x007a,0x00d0) (86 B, fx 3 — FUN_1030_007a) — THE NODE
/// LIST CTOR: null `lst` → `FarAlloc(8)` (ord1:0x415e; the `or ax,dx`
/// failure arm skips the init), the vt pair (`ORD7_VT_LIST`, +2 = 0),
/// +4 (the head dword) = 0, tally +1; returns `dx:ax` = the object.
/// `h` is the port's handle view of the allocation (0 = the failed arm).
pub fn ord7_list_new(sys: &mut dyn RosterSys, lst: &mut Ord7List, h: FarPtr) {
    if h.0 == 0 {
        return; // 0x00a4 je 0xc0 — the alloc-failure arm skips the init
    }
    lst.head = 0; // 0x00b7: es:[bx+4] = 0 (the vt pair lives in the port's
                  // caller-visible state; the C stores ORD7_VT_LIST there)
    tally_add(sys, &mut Tally::default(), 1); // 0x00c0 inc ss:[0x10]
}

/// `DH0000` fn [0x00d0,0x0126) (86 B, fx 3 — the census-split list FREE,
/// the list vt's slot +8): tally −1, the vt reset, the fn-0000 release
/// walk, `flag & 1` → `FarFree(lst)` (ord1:0x40be).
pub fn ord7_list_free(
    sys: &mut dyn RosterSys,
    lst: &mut Ord7List,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    h: FarPtr,
    flag: u16,
) {
    tally_add(sys, &mut Tally::default(), -1); // 0x00e5 dec ss:[0x10]
    if h.0 == 0 {
        return; // 0x00f0 je 0x121
    }
    ord7_list_dtor(sys, lst, nodes, 0, h); // 0x0107 call 0x0 — fn 0000
    if flag & 1 != 0 {
        sys.far_free(h); // 0x0119 lcall — FarFree(lst)
    }
}

/// `DH0000` fn [0x0126,0x0177) (81 B, fx 1 — the census-split INSERT at
/// the head): `node.next = lst.head`; if the old head is non-null its
/// +0x1b prev = node; `lst.head = node`.
pub fn ord7_list_insert(
    lst: &mut Ord7List,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    node: Far,
) {
    let old = lst.head; // 0x013a: eax = es:[bx+4]
    if let Some(n) = nodes.get_mut(&node) {
        n.next = old; // 0x0142: node->+0x17 = eax
    }
    if old != 0 {
        if let Some(h) = nodes.get_mut(&old) {
            h.prev = node; // 0x015f/0x0163: oldhead->+0x1b = node
        }
    }
    lst.head = node; // 0x016e
}

/// `DH0000` fn [0x0177,0x0225) (174 B, fx 1 — the census-split UNLINK):
/// `node.prev == 0` → the head arm (`lst.head = node.next`, `node.next =
/// 0`, the new head's prev = 0); else the mid arm (`node.prev->next =
/// node.next`, `node.next->prev = node.prev`), then `node.prev = 0`,
/// `node.next = 0`.
pub fn ord7_list_unlink(
    lst: &mut Ord7List,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    node: Far,
) {
    let (prev, next) = match nodes.get(&node) {
        Some(n) => (n.prev, n.next),
        None => return,
    };
    if prev == 0 {
        // 0x0193..0x01c7: the head arm.
        lst.head = next; // 0x019e
        if let Some(n) = nodes.get_mut(&node) {
            n.next = 0; // 0x01a6
        }
        if let Some(h) = nodes.get_mut(&lst.head) {
            h.prev = 0; // 0x01c1/0x01c7: the new head's prev = 0
        }
    } else {
        // 0x01cf..0x021c: the mid arm.
        if let Some(p) = nodes.get_mut(&prev) {
            p.next = next; // 0x01e1/0x01e5: prev->+0x17 = node.next
        }
        if next != 0 {
            if let Some(n) = nodes.get_mut(&next) {
                n.prev = prev; // 0x0206/0x020a: next->+0x1b = node.prev
            }
        }
        if let Some(n) = nodes.get_mut(&node) {
            n.prev = 0; // 0x0214
            n.next = 0; // 0x021c
        }
    }
}

/// `DH0000` fn [0x0225,0x0260) (59 B, fx 1 — the census-split MOVE):
/// `unlink(lst = src, node)` then `insert(lst = dst, node)` — the C's
/// call order is (0x177 with (src, node)) then (0x126 with (dst, node)).
pub fn ord7_list_move(
    lst_dst: &mut Ord7List,
    lst_src: &mut Ord7List,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    node: Far,
) {
    ord7_list_unlink(lst_src, nodes, node); // 0x0243 call 0x177
    ord7_list_insert(lst_dst, nodes, node); // 0x0256 call 0x126
}

/// `DH0000` fn [0x0260,0x03cb) (363 B, fx 3 — FUN_1030_0260) — THE ANIMREC
/// PRODUCER (`AnimNew`): null `this` → `FarAlloc(0x59)` (`ANIMREC_CB`,
/// ord1:0x415e; the `je 0x3bb` failure arm skips straight to the tally),
/// the fn-007a base-list ctor, the record vt `ORD7_VT_REC`, then the field
/// ladder — the seventeen word fields 0x1a..0x3a in the C's store order
/// (0, 0, 0, −1, −1, −1, 0, 9, 0, 0, 0, 0, 0xffff@0x36, 1@0x3a, 0xffff@0x34,
/// 1@0x38, 0@0x32), +0x3c/+0x40/+0x44/+0x48/+0x4c dwords = 0, +0xc/+8
/// dwords = 0, +0x12/+0x16 = 0, +0x10 = `class` (the ARG), +0x58 = 0;
/// tally +1; returns the record handle.
pub fn ord7_anim_new(sys: &mut dyn RosterSys, recs: &mut BTreeMap<Far, AnimRec>, class: u16) -> Far {
    let h = sys.far_alloc(ANIMREC_CB); // 0x0278 push 0x59
    let h = if h.0 == 0 { 0 } else { h.0 }; // 0x0288 or ax,dx / je 0x3bb
    if h != 0 {
        // 0x0294: the fn-007a base ctor, then the record vt overwrite.
        let mut r = AnimRec {
            class, // 0x0388: +0x10 = [bp+0xa]
            ..AnimRec::default()
        };
        anim_ladder_defaults(&mut r); // 0x02ac..0x0345: the word ladder
        recs.insert(h, r);
    }
    tally_add(sys, &mut Tally::default(), 1); // 0x03bb inc ss:[0x10]
    h
}

/// The seventeen-word ladder's defaults, in fn 0260's store order (the
/// ladder the copy ctors fall back to when the source is null).
fn anim_ladder_defaults(r: &mut AnimRec) {
    r.w1a = 0; // 0x02ac
    r.w1c = 0; // 0x02b2
    r.w1e = 0; // 0x02b8
    r.w20 = 0xffff; // 0x02be
    r.w22 = 0xffff; // 0x02c4
    r.w24 = 0xffff; // 0x02ca
    r.w26 = 0; // 0x02d0
    r.w28 = 9; // 0x02d6
    r.w2a = 0; // 0x02dc
    r.w2c = 0; // 0x02e2
    r.w2e = 0; // 0x02e8
    r.w30 = 0; // 0x02ee
    r.w36 = 0xffff; // 0x02f4
    r.w3a = 1; // 0x02fa
    r.w34 = 0xffff; // 0x0300
    r.w38 = 1; // 0x0306
    r.w32 = 0; // 0x030c
    r.slice = 0; // 0x0345: +0x40 = 0
    r.cell_id = 0; // 0x033c: +0x3c = 0
    r.prev = 0; // 0x035a: +0xc = 0
    r.bound = 0; // 0x0365: +8 = 0
    r.arm_at = 0; // 0x036d: +0x12 = 0
    r.arm_off = 0; // 0x0379: +0x16 = 0
    r.track_id = 0; // 0x0392: +0x44 = 0
    r.track_len = 0; // 0x039b: +0x48 = 0
    r.track_chain = 0; // 0x03a7: +0x4c = 0
    r.flag58 = 0; // 0x03b6: +0x58 = 0
}

/// The +0x1a ladder COPY (0x22 = 34 bytes = the seventeen words) — the C
/// issues it through the CRT memcpy seam (ord1:0x480f, `cx` = the count);
/// both sides are port-owned records, so the port moves the bytes
/// directly (the `entry_adopt` divergence precedent, documented).
fn anim_copy_ladder(dst: &mut AnimRec, src: &AnimRec) {
    let words = |r: &AnimRec| {
        [
            r.w1a, r.w1c, r.w1e, r.w20, r.w22, r.w24, r.w26, r.w28, r.w2a, r.w2c, r.w2e, r.w30,
            r.w32, r.w34, r.w36, r.w38, r.w3a,
        ]
    };
    let (d, s) = (words(dst), words(src));
    let mut out = [0u16; 17];
    out.copy_from_slice(&s);
    let _ = d;
    dst.w1a = out[0];
    dst.w1c = out[1];
    dst.w1e = out[2];
    dst.w20 = out[3];
    dst.w22 = out[4];
    dst.w24 = out[5];
    dst.w26 = out[6];
    dst.w28 = out[7];
    dst.w2a = out[8];
    dst.w2c = out[9];
    dst.w2e = out[10];
    dst.w30 = out[11];
    dst.w32 = out[12];
    dst.w34 = out[13];
    dst.w36 = out[14];
    dst.w38 = out[15];
    dst.w3a = out[16];
}

/// `DH0000` fn [0x03cb,0x0557) (396 B true, fx 4 — FUN_1030_03cb) — THE
/// COPY CTOR (`AnimNewCopy`): null `dst` → `FarAlloc(0x59)`, the fn-007a
/// base ctor, the record vt; `src != 0` → the +0x1a ladder memcpy
/// (0x22 bytes, ord1:0x480f) else the default ladder; then the common
/// tail (+0x3c/+0x40/+0xc/+8/+0x12/+0x16 = 0, +0x10 = 0, +0x44/+0x48/
/// +0x4c = 0, +0x58 = 0), tally +1.
pub fn ord7_anim_new_copy(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    dst: Far,
    src: Far,
) -> Far {
    let h = if dst == 0 {
        let a = sys.far_alloc(ANIMREC_CB); // 0x03e3 push 0x59
        if a.0 == 0 {
            0
        } else {
            a.0
        }
    } else {
        dst
    };
    if h != 0 {
        let mut r = AnimRec::default();
        if src != 0 {
            // 0x042b: the ladder memcpy — cx = 0x22.
            if let Some(s) = recs.get(&src) {
                anim_copy_ladder(&mut r, s);
            }
        } else {
            anim_ladder_defaults(&mut r); // 0x0436..0x04c9
        }
        recs.insert(h, r);
    }
    tally_add(sys, &mut Tally::default(), 1); // 0x0547
    h
}

/// `DH0000` fn [0x0557,0x064d) (246 B, fx 4 — FUN_1030_0557) — THE DUP
/// CTOR (`AnimDup`): null `dst` → alloc; the ladder memcpy ALWAYS (the
/// source's seventeen words); +0x3c = 0; **+0x40 = src->+0x40** (the
/// slice rides over); +0xc/+8/+0x12/+0x16 = 0; **+0x10 = src->+0x10**
/// (the class rides over); +0x44/+0x48/+0x4c = 0, +0x58 = 0; tally +1.
pub fn ord7_anim_dup(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    dst: Far,
    src: Far,
) -> Far {
    let h = if dst == 0 {
        let a = sys.far_alloc(ANIMREC_CB); // 0x056f push 0x59
        if a.0 == 0 {
            0
        } else {
            a.0
        }
    } else {
        dst
    };
    if h != 0 {
        let mut r = AnimRec::default();
        if let Some(s) = recs.get(&src) {
            anim_copy_ladder(&mut r, s); // 0x05b7: the ladder memcpy
            r.slice = s.slice; // 0x05c8: +0x40 = src->+0x40
            r.class = s.class; // 0x0603: +0x10 = src->+0x10
        }
        recs.insert(h, r);
    }
    tally_add(sys, &mut Tally::default(), 1); // 0x063d
    h
}

/// `DH0000` fn [0x064d,0x07b7) (362 B, fx 3 — the census-split CELL
/// CTOR): null `dst` → alloc, the fn-007a base ctor, the record vt;
/// **+0x3c = the `id` ARG**; the default ladder; **+0x40 = 1**,
/// **+0x10 = 1** (the cell class — the compare ladder's `== 1` gate);
/// +0xc/+8/+0x12/+0x16 = 0; +0x44/+0x48/+0x4c = 0, +0x58 = 0; tally +1.
pub fn ord7_anim_new_cell(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    dst: Far,
    id: u32,
) -> Far {
    let h = if dst == 0 {
        let a = sys.far_alloc(ANIMREC_CB); // 0x0665 push 0x59
        if a.0 == 0 {
            0
        } else {
            a.0
        }
    } else {
        dst
    };
    if h != 0 {
        let mut r = AnimRec {
            slice: 1, // 0x073b: +0x40 = 1
            class: 1, // 0x0772: +0x10 = 1
            ..AnimRec::default()
        };
        anim_ladder_defaults(&mut r); // 0x06a2..0x0735 (the word ladder)
        r.cell_id = id; // 0x0699: +0x3c = the ARG (set before the ladder,
                        // which never touches +0x3c in fn 064d)
        r.slice = 1;
        r.class = 1;
        recs.insert(h, r);
    }
    tally_add(sys, &mut Tally::default(), 1); // 0x07a7
    h
}

/// `DH0000` fn [0x07b7,0x081d) (102 B, fx 3 — the census-split RECORD
/// FREE, the record vt's slot +8): tally −1, the vt reset, fn 1ee7 (the
/// track release), fn 00d0 `ListFree(this, 0)` (the embedded list walk —
/// a second tally −1 inside), `flag & 1` → `FarFree(this)`.
pub fn ord7_anim_free(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    h: FarPtr,
    flag: u16,
) {
    tally_add(sys, &mut Tally::default(), -1); // 0x07cc dec ss:[0x10]
    if h.0 == 0 {
        return; // 0x07d7 je 0x818
    }
    ord7_track_free(sys, recs, nodes, h.0); // 0x07ef call 0x1ee7
    let mut lst = rec_take_head(recs, h.0);
    ord7_list_free(sys, &mut lst, nodes, h, 0); // 0x07fe call 0xd0 (flag 0)
    if flag & 1 != 0 {
        sys.far_free(h); // 0x0810 lcall — FarFree(this)
    }
}

/// `DH0000` fn [0x081d,0x084a) (45 B, fx 1 — FUN_1030_081d) — THE BOUNDS
/// SET: `rec.arm_at = lo`, `rec.arm_off = hi` (the +0x12/+0x16 pair the
/// position getter 0ed2 reads).
pub fn ord7_bounds_set(rec: &mut AnimRec, lo: u32, hi: u32) {
    rec.arm_at = lo; // 0x0835
    rec.arm_off = hi; // 0x0841
}

/// `DH0000` fn [0x084a,0x08a7) (93 B, fx 1 — FUN_1030_084a) — THE CHAIN
/// LINK (`insert_after`): `node.next = prev.next`; if that old next is
/// non-null `oldnext.prev = node`; `node.prev = prev`; `prev.next = node`
/// — the +8/+0xc record chain's mid insertion.
pub fn ord7_insert_after(recs: &mut BTreeMap<Far, AnimRec>, prev: Far, node: Far) {
    let old_next = recs.get(&prev).map(|r| r.bound).unwrap_or(0); // 0x085e
    if let Some(n) = recs.get_mut(&node) {
        n.bound = old_next; // 0x0866
    }
    if old_next != 0 {
        if let Some(o) = recs.get_mut(&old_next) {
            o.prev = node; // 0x0883/0x0887
        }
    }
    if let Some(n) = recs.get_mut(&node) {
        n.prev = prev; // 0x0892
    }
    if let Some(p) = recs.get_mut(&prev) {
        p.bound = node; // 0x089e
    }
}

/// `DH0000` fn [0x08a7,0x0926) (127 B, fx 1 — FUN_1030_08a7) — THE CHAIN
/// UNLINK: the fn-0000 node walk over the record's OWN embedded list
/// first, then `next.prev = this.prev` / `prev.next = this.next`, then
/// `this.next = 0`, `this.prev = 0`.
pub fn ord7_chain_unlink(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    this: Far,
) {
    // 0x08bf: call 0x0 — the embedded-list dtor walk (fn 0000).
    let mut lst = rec_take_head(recs, this);
    ord7_list_dtor(sys, &mut lst, nodes, 0, FarPtr(this));
    if let Some(r) = recs.get(&this) {
        let (next, prev) = (r.bound, r.prev);
        if next != 0 {
            if let Some(n) = recs.get_mut(&next) {
                n.prev = prev; // 0x08e2/0x08e6
            }
        }
        if prev != 0 {
            if let Some(p) = recs.get_mut(&prev) {
                p.bound = next; // 0x0907/0x090b
            }
        }
    }
    if let Some(r) = recs.get_mut(&this) {
        r.prev = 0; // 0x0915
        r.bound = 0; // 0x091d
    }
}

/// The shared RELEASE BLOCK (the bytes at 0x09b7..0x09ed, inlined again
/// at 0x12b3 and 0x1a45): `release_count(rec, 0)` (seg40:0x30b) → the
/// count joins the tally; EH state 0xe; `vtbl[0](rec, 3)` — the record
/// free with flag 3 (the port dispatches fn 07b7 directly — BYTE LAW
/// round 84: the vt table's function slot +8 carries seg7:0x7b7, fixup
/// 0x1fc9; see [`ORD7_VT_REC`]); EH state 6.
fn ord7_release_block(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    rec: Far,
) {
    let n = sys.ord7_release_count(rec, 0); // 0x09bf lcall
    tally_add(sys, &mut Tally::default(), i32::from(n)); // 0x09c7/0x09cb
    ord7_anim_free(sys, recs, nodes, FarPtr(rec), 3); // 0x09e4 vtbl[0](rec, 3)
}

/// `DH0000` fn [0x094a,0x0a10) (198 B, fx 6 — FUN_1030_094a) — THE FRAME
/// BAND: `chk(0x2a)`; the EH init pair; then the +8 chain walk — per
/// record: save next, the fn-0000 walk over its embedded list, the
/// class-1 gate (`+0x10 == 1` → the ord15:0xb21 id release of +0x3c),
/// the release block; the walk ends at 0; the EH frame store tails.
pub fn ord7_frame_band(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    head: Far,
) {
    let mut cur = head; // 0x0967: [bp-0x28] = [bp+6]
    while cur != 0 {
        // 0x0972: next = cur->+8 FIRST (the safe walk).
        let next = recs.get(&cur).map(|r| r.bound).unwrap_or(0);
        // 0x0985: call 0x0 — the embedded-list dtor walk (zeroes cur's +4).
        let mut lst = rec_take_head(recs, cur);
        ord7_list_dtor(sys, &mut lst, nodes, 0, FarPtr(cur));
        // 0x098e: the class-1 gate → the id release.
        if recs.get(&cur).map(|r| r.class) == Some(1) {
            if let Some(r) = recs.get(&cur) {
                sys.ord7_id_free(r.cell_id); // 0x09a0 lcall seg15:0xb21
            }
        }
        ord7_release_block(sys, recs, nodes, cur);
        cur = next; // 0x09f1
    }
}

/// The seventeen-word ladder row of fn 0a34's `table` (the C indexes
/// `table + cursor*0x22` — 34 bytes = the seventeen +0x1a words).
pub type ArmRow = [u16; 17];

/// The C's far-cell pair (the `[bp+0x12]` cursor and the `[bp+0x16]`
/// start cell fn 0a34 reads and writes through) — the caller owns them.
pub struct ArmCells {
    /// The table row the next arm dup's (the C's dword cell).
    pub cursor: u32,
    /// The consumed offset within the current row's delta.
    pub start: u32,
}

/// `DH0000` fn [0x0a34,0x0bc0) (396 B true, fx 5 — FUN_1030_0a34, THE
/// 0x0a34 ARTIFACT: the walk end 0x0baa was the `0f 8f cb fe` long-jcc
/// operand; linear decode clean to 0x0bc0) — THE ARM-CHAIN BUILDER
/// (`arm_new`): `chk(0x2e)`; the entry gates (`count <= 0` signed → out);
/// per pass: `FarAlloc(0x59)` + fn 03cb (`AnimNewCopy(new,
/// table[cursor])` — the row is 34 bytes at `table + cursor*0x22`), the
/// tally refunds the ctor pair (`sub ss:[0x10], 2`); then the slice law:
/// `delta = offsets[cursor] − *start`; if `delta > budget` the arm takes
/// the whole budget and `*start += budget` (unless `offsets[cursor] ==
/// −1`, then `*start = 0`, the cursor stays); else the arm takes delta,
/// `*cursor += 1`, `*start = 0`; `budget −= new->+0x40`; the chain link
/// (fn 084a) or the head capture; loop while `budget > 0` (the C's
/// `jg 0xa76`). Returns the chain head (0 = the entry gates failed).
pub fn ord7_arm_new(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    count: i32,
    table: &[ArmRow],
    offsets: &[u32],
    cells: &mut ArmCells,
    budget: i32,
) -> Far {
    let cursor = &mut cells.cursor;
    let start = &mut cells.start;
    if count <= 0 {
        return 0; // 0x0a6f jle 0xbab
    }
    let mut remain = budget; // [bp+0x1a] — the working budget
    let mut head: Far = 0; // [bp-0x28]
    let mut cur: Far = 0; // [bp-0x2c]
    while remain > 0 {
        // 0x0ba7: jg 0xa76 (check-at-loop-head via the 0xba2 cmp).
        // The port's table-end guard: the C reads past the offsets table
        // once the cursor runs off it (a negative row slices a negative
        // width and the budget GROWS — unreachable for real budgets, so
        // the port stops instead of spinning).
        if (*cursor as usize) >= offsets.len() {
            break;
        }
        let a = sys.far_alloc(ANIMREC_CB); // 0x0a76 push 0x59
        let new = if a.0 == 0 { 0 } else { a.0 };
        if new != 0 {
            // 0x0aa8: fn 03cb — AnimNewCopy(new, table + cursor*0x22):
            // the row's 34 bytes ARE the new record's +0x1a ladder; the
            // copy ctor's tail zeroes the rest.
            let idx = *cursor as usize;
            if let Some(row) = table.get(idx) {
                let r = AnimRec {
                    w1a: row[0],
                    w1c: row[1],
                    w1e: row[2],
                    w20: row[3],
                    w22: row[4],
                    w24: row[5],
                    w26: row[6],
                    w28: row[7],
                    w2a: row[8],
                    w2c: row[9],
                    w2e: row[10],
                    w30: row[11],
                    w32: row[12],
                    w34: row[13],
                    w36: row[14],
                    w38: row[15],
                    w3a: row[16],
                    ..AnimRec::default()
                };
                recs.insert(new, r);
            }
            tally_add(sys, &mut Tally::default(), -2); // 0x0aae sub ss:[0x10], 2
        }
        // 0x0ac8..0x0afa: delta = offsets[cursor] − *start.
        let off = offsets.get(*cursor as usize).copied().unwrap_or(0);
        let delta = (off as i32).wrapping_sub(*start as i32);
        if delta <= 0 {
            // The C slices the signed width whatever it is (a −1 row grows
            // the budget); the port stops at a non-positive row instead.
            break;
        }
        let slice = if delta > remain {
            // 0x0afc: the budget-limited pass — the cursor stays.
            if off == 0xffff_ffff {
                *start = 0; // 0x0b20
            } else {
                *start = (*start as i32).wrapping_add(remain) as u32; // 0x0b31
            }
            remain
        } else {
            // 0x0b37: the delta-sized pass — the cursor advances.
            *cursor = cursor.wrapping_add(1); // 0x0b5b inc dword es:[bx]
            *start = 0; // 0x0b62
            delta
        };
        if let Some(r) = recs.get_mut(&new) {
            r.slice = slice as u32; // 0x0b03/0x0b53: +0x40
        }
        remain -= slice; // 0x0b72: sub [bp+0x1a], eax
        if head == 0 {
            head = new; // 0x0b81: the head capture
        } else {
            ord7_insert_after(recs, cur, new); // 0x0b94 call 0x84a
        }
        cur = new; // 0x0b9e
    }
    head // 0x0bab: dx:ax = [bp-0x26]/[bp-0x28]
}

/// `DH0000` fn [0x0ed2,0x0ef6) + the run tail [0x0ef6,0x0f3e) (36 B + the
/// continuation, fx 1 — FUN_1030_0ed2) — THE POSITION GETTER: the +0x12
/// anchor 0 → 0; else `arm_pos(anchor) + arm_off` (the run tail's seek
/// seam seg14:0x138a + the `adc` add of +0x16).
pub fn ord7_anim_pos_get(sys: &mut dyn RosterSys, recs: &BTreeMap<Far, AnimRec>, rec: Far) -> u32 {
    let (anchor, off) = match recs.get(&rec) {
        Some(r) => (r.arm_at, r.arm_off),
        None => return 0,
    };
    if anchor == 0 {
        return 0; // 0x0eec jne 0xef8 → the run's je 0xf16 zero arm
    }
    sys.ord7_arm_pos(anchor).wrapping_add(off) // 0x0f03/0x0f0e/0x0f12
}

/// `DH0000` fn [0x0be4,0x0ed2) (750 B true, fx 9 — FUN_1030_0be4, THE
/// 0x0be4 ARTIFACT: the walk end 0x0d9a was the `04 89 56 ca` operand;
/// linear decode clean to 0x0ed2) — THE SPLIT (`AnimSplit(rec, pos)`):
/// `FarAlloc(0x59)` + fn 0557 (`AnimDup(new, rec)`), the tally refunds
/// the ctor pair (−2); the x9 SIB stub notification `(rec, −1)`
/// (0x0c51); `new->+0x10 = 0`; the chain link after `rec` (fn 084a's
/// law inline); `pos == 0` → the nine-word tail memcpy (`rec+0x50` →
/// `new+0x50`, ord1:0x480f) + `rec->+0x58 = 0`; else `rec->+0x40 != pos`
/// → `rec->+0x58 = 0`; the slice split (`new->+0x40 = rec->+0x40 − pos`,
/// `rec->+0x40 = pos`); the arm re-anchor — `target = fn0ed2(rec) + pos`
/// (−1 when positive), `seek(rec.arm_at, target)` (seg14:0xb6d, the out
/// cell = the arm offset) → `resolve` (seg14:0x14ba) → the gate
/// (`off + dir != arm->+0x1d` → `off += dir`, else the next arm and
/// `off = 0`) → `new->+0x12`/`+0x16`; `off > 0` → the arm's +0x3d byte
/// cleared; `off == 0` → the arm's +0x2d marker = new; the avail walk
/// (`avail = new->+0x40 − (arm->+0x1d − off)`) stamps `+0x2d = new` down
/// the arm chain; `avail == 0` → one more next + the marker-cycle walk
/// (stamps until the marker reads `rec` again); the stub again (0x0eb7);
/// returns `new`.
pub fn ord7_anim_split(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    _nodes: &mut BTreeMap<Far, Ord7Node>, // no fn-0000 walk in this span
    rec: Far,
    pos: u32,
) -> Far {
    let a = sys.far_alloc(ANIMREC_CB); // 0x0c01 push 0x59
    let new = if a.0 == 0 { 0 } else { a.0 };
    if new != 0 {
        ord7_anim_dup(sys, recs, new, rec); // 0x0c27 call 0x557
        tally_add(sys, &mut Tally::default(), -2); // 0x0c2d sub ss:[0x10], 2
    }
    let _ = ord7_stub(); // 0x0c51: the x9 SIB stub with (rec, −1)
    if new == 0 {
        return 0;
    }
    if let Some(r) = recs.get_mut(&new) {
        r.class = 0; // 0x0c5a: new->+0x10 = 0
    }
    ord7_insert_after(recs, rec, new); // 0x0c60..0x0ca3 (fn 084a's law)
    let old_slice = match recs.get(&rec) {
        Some(r) => r.slice,
        None => return new,
    };
    if pos == 0 {
        // 0x0caf..0x0cc3: the nine-word tail memcpy (dst = new+0x50).
        let tail = recs.get(&rec).map(|r| r.tail50);
        if let (Some(n), Some(t)) = (recs.get_mut(&new), tail) {
            n.tail50 = t;
        }
        if let Some(r) = recs.get_mut(&rec) {
            r.flag58 = 0; // 0x0cce
        }
    } else if old_slice != pos {
        if let Some(r) = recs.get_mut(&rec) {
            r.flag58 = 0; // 0x0ce6
        }
    }
    if let Some(n) = recs.get_mut(&new) {
        n.slice = old_slice.wrapping_sub(pos); // 0x0cfa
    }
    if let Some(r) = recs.get_mut(&rec) {
        r.slice = pos; // 0x0d06
    }
    // 0x0d16..0x0d47: target = fn0ed2(rec) + pos, then the −1 arm.
    let base = ord7_anim_pos_get(sys, recs, rec);
    let mut target = base.wrapping_add(pos);
    let dir: u32 = if target > 0 {
        target -= 1; // 0x0d31 dec [bp-0x2c]
        1 // 0x0d35: [bp-0x30] = 1
    } else {
        0 // 0x0d3f: [bp-0x30] = 0
    };
    let anchor = recs.get(&rec).map(|r| r.arm_at).unwrap_or(0);
    // 0x0d5d: seek(anchor, target) — the out cell is the C's [bp-0x34].
    let (handle, mut off) = sys.ord7_arm_seek(anchor, target);
    let mut cur = sys.ord7_arm_resolve(handle); // 0x0d67 lcall 14:0x14ba
    // 0x0d75..0x0daf: the gate — off + dir vs the arm's +0x1d.
    if off.wrapping_add(dir) != sys.ord7_arm_size(cur) {
        off = off.wrapping_add(dir); // 0x0db1
    } else {
        let nxt = sys.ord7_arm_next(cur); // 0x0d8d lcall 14:0xbf7
        if nxt != 0 {
            cur = nxt; // 0x0d9f
            off = 0; // 0x0da7
        }
    }
    if let Some(n) = recs.get_mut(&new) {
        n.arm_at = cur; // 0x0dc0
        n.arm_off = off; // 0x0dcc
    }
    if off > 0 {
        sys.ord7_arm_reset(cur); // 0x0ddb: cur->+0x3d = 0
    }
    if off == 0 {
        sys.ord7_arm_mark(cur, new); // 0x0df6: cur->+0x2d = new
    }
    // 0x0dfe..0x0e12: avail = new->+0x40 − (arm->+0x1d − off).
    let avail0 = recs.get(&new).map(|r| r.slice).unwrap_or(0);
    let mut avail = avail0
        .wrapping_sub(sys.ord7_arm_size(cur).wrapping_sub(off));
    // 0x0e4c: while avail > 0 — the stamping walk.
    while avail > 0 {
        let nxt = sys.ord7_arm_next(cur); // 0x0e1e
        if nxt == 0 {
            break; // the C walks into 0:0 here; the port stops at the chain end
        }
        cur = nxt; // 0x0e26/0x0e2c
        sys.ord7_arm_mark(cur, new); // 0x0e3b
        avail = avail.wrapping_sub(sys.ord7_arm_size(cur)); // 0x0e48
    }
    if avail == 0 {
        // 0x0e5a: one more next, then the marker cycle.
        let nxt = sys.ord7_arm_next(cur);
        cur = nxt;
        while cur != 0 && sys.ord7_arm_marker(cur) == rec {
            sys.ord7_arm_mark(cur, new); // 0x0e70
            cur = sys.ord7_arm_next(cur); // 0x0e84
        }
    }
    let _ = ord7_stub(); // 0x0eb7: the stub with (rec, −1) again
    new // 0x0ebd: dx:ax = [bp-0x26]/[bp-0x28]
}

/// `DH0000` fn [0x0f3e,0x1305) (967 B, fx 9, FUN_1030_0f3e) — THE FULL
/// STATE EVAL: the compare law AND the consume. fn 1378's re-eval walk
/// (the `call 0xf3e` at 0x1878) and fn 18e8's found re-eval (0x1ae4)
/// invoke it; the callers test the byte result (`or al,al / jne`).
///
/// Compare half (0x0f3e..0x1121, decode-cited): the null-bound gate
/// (`cmp dword es:[bx+8],0` → jmp 0x1307, al = 0); the +0x40 gate — the
/// seventeen-word ladder runs only when `st->+0x40 != 0` OR the bound
/// is not class 1 (0x0f7f `jne 0x1121` skips the ladder straight to the
/// consume; the 0x0f74 arm `st->+8 == 0 → L_0f8f` is dead behind the
/// 0x0f5b exit); under the ladder, `st->+0x10 == 1` (0x0f97) or
/// `bound->+0x10 == 1` (0x0fa7) exits 0, then the seventeen words
/// ([`ord7_seventeen_eq`], +0x32 compared LAST at 0x110b..0x111d).
///
/// Consume half (0x1121..0x1305 — pinned by the gid-0x1068 arm-band
/// evidence, see the [`RosterSys`] ord7 arm seams): `cur` =
/// `bound->+0x12/+0x14` (the ARM ANCHOR far ptr, an arm object), `avail`
/// = `bound->+0x40`; the anchor match clears `st->+0x58` (0x1157) and —
/// with `st->+0x16 == 0` — the arm's +0x3d run byte (0x1186, the
/// `arm_reset` seam); a nonzero `bound->+0x16` backs avail up over the
/// anchor (`avail -= cur->+0x1d - bound->+0x16`, 0x119a) and advances
/// `cur = arm_next(cur)` (0x11b8, seg14:0xbf7); the stamping walk marks
/// `cur->+0x2d = st` while `avail > 0` (mark-then-subtract — an
/// overshooting arm is still marked; the C walks into 0:0 at the chain
/// end, the port stops there, the fn-0be4 convention); at an exact
/// boundary the zero-size tail marks and skips the empty arms
/// (0x122d..0x122f); then `st->+0x40 == 0` adopts the bound's ladder
/// (the 0x22-byte memcpy, ord1:0x480f, 0x1279), `st->+0x40 +=
/// bound->+0x40` (0x128d), fn 08a7 unlinks the bound from the +8/+0xc
/// chain (0x129e, the cs-near call), and the release block (0x12b3 the
/// seg40:0x30b count joins ss:[0x10], 0x12e0 the slot-0 vcall
/// `(bound, 3)` = the record free) fires through the C's [bp-6] EH
/// slot. `mov al,1` at 0x12f4 → 1. (0x12ed's `cmp [bp-0x28],0 / je` is
/// the compiler's dead no-op arm — the branch body is empty.)
pub fn ord7_state_eval(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    rec: Far,
) -> u16 {
    // 0x0f5b: the null-bound gate.
    let bound_h = match recs.get(&rec) {
        Some(r) => r.bound,
        None => return 0,
    };
    if bound_h == 0 {
        return 0; // 0x0f66 jmp 0x1307
    }
    // The C derefs st->+8 unconditionally; the map view of a dangling
    // handle rides the null gate (the round-61 law).
    let bound = match recs.get(&bound_h) {
        Some(b) => b.clone(),
        None => return 0,
    };
    let st = recs.get(&rec).cloned().unwrap_or_default();
    // 0x0f69: the +0x40 gate — the ladder is skipped for the
    // (slice == 0, bound class 1) pair.
    if st.slice != 0 || bound.class != 1 {
        // L_0f8f: the class-1 exits, then the seventeen-word ladder.
        if st.class == 1 {
            return 0; // 0x0f97 je 0x1307
        }
        if bound.class == 1 {
            return 0; // 0x0fa7 je 0x1307 (only the slice != 0 route)
        }
        if !ord7_seventeen_eq(&st, &bound) {
            return 0; // each mismatch: jne 0x1307
        }
    }
    // ---- 0x1121: THE CONSUME HALF ----
    let mut cur = bound.arm_at; // 0x1121..0x1135: bound->+0x12/+0x14
    let mut avail = bound.slice; // 0x113d: bound->+0x40
    if st.arm_at == cur {
        if let Some(r) = recs.get_mut(&rec) {
            r.flag58 = 0; // 0x1157: st->+0x58 = 0
        }
    }
    if st.arm_at == cur && st.arm_off == 0 {
        sys.ord7_arm_reset(cur); // 0x1186: cur->+0x3d = 0
    }
    if bound.arm_off != 0 {
        // 0x119a: avail -= cur->+0x1d - bound->+0x16; 0x11b8: next.
        avail = avail.wrapping_sub(sys.ord7_arm_size(cur).wrapping_sub(bound.arm_off));
        cur = sys.ord7_arm_next(cur);
    }
    // 0x11fc: while avail > 0 (the signed jg) — mark, subtract, advance.
    while (avail as i32) > 0 {
        if cur == 0 {
            break; // the C walks into 0:0; the port stops at the chain end
        }
        sys.ord7_arm_mark(cur, rec); // 0x11d7: cur->+0x2d = st
        avail = avail.wrapping_sub(sys.ord7_arm_size(cur)); // 0x11df
        cur = sys.ord7_arm_next(cur); // 0x11ee lcall seg14:0xbf7
    }
    // 0x122d: the exact-boundary zero-size tail — mark + skip.
    while avail == 0 && cur != 0 && sys.ord7_arm_size(cur) == 0 {
        sys.ord7_arm_mark(cur, rec); // 0x1214
        cur = sys.ord7_arm_next(cur); // 0x121f lcall seg14:0xbf7
    }
    // 0x1246: [bp-0x38] = st->+8 (the release block's [bp-6] EH slot).
    // 0x1252: the ladder adoption — a zero-slice record copies the
    // bound's seventeen-word ladder (0x22 bytes, ord1:0x480f).
    if st.slice == 0 {
        let src = recs.get(&bound_h).cloned();
        if let (Some(d), Some(s)) = (recs.get_mut(&rec), src) {
            anim_copy_ladder(d, &s);
        }
    }
    // 0x1285: st->+0x40 += bound->+0x40 (the bound's slice, read before
    // any mutation — the C reads it fresh at 0x1285 and nothing wrote it).
    if let Some(r) = recs.get_mut(&rec) {
        r.slice = r.slice.wrapping_add(bound.slice);
    }
    // 0x129d: the cs-near call — fn 08a7 unlinks the bound.
    ord7_chain_unlink(sys, recs, nodes, bound_h);
    // 0x12b3..0x12e6: the release block (EH state 14 → 6).
    if bound_h != 0 {
        ord7_release_block(sys, recs, nodes, bound_h);
    }
    1 // 0x12f4: mov al,1 (0x12ed's dead check falls through either way)
}

/// `DH0000` fn [0x1378,0x18c4) (1356 B true, fx 15 — FUN_1030_1378, THE
/// 0x1378 ARTIFACT / SEGMENT GIANT: the walk end 0x1876 was the
/// `29 ff 76 ca` operand; linear decode clean to 0x18c4) — THE SPLICE:
/// walk `cur` down the +8 chain by slice until `cur->+0x40 >= pos`;
/// `pos == 0 && cur->+0xc != 0` → step back to the prev; `cur->+0x40 >
/// pos` → the split (`FarAlloc(0x59)` + fn 0557 from the ARG rec, the
/// −2 refund, the chain link, `cur->+0x40 −= pos`, `new->+0x40 = pos`,
/// `cur->+0x58 = 0`); else `right = rec->+8` — the bytes' word at 0x14b6
/// (`les bx,[bp+6]; mov eax,es:[bx+8]`): the ARG record's head, reached
/// whenever the walk exits at an exact boundary (advanced or not — the
/// never-advanced case reads the walked cur itself, benign) — carried:
/// the bytes are byte-verbatim (`les bx,[bp+6]; mov eax,es:[bx+8]` at
/// 0x14b6-0x14bd, re-verified round 84 against the seg7 dump `c4 5e 06
/// 66 26 8b 47 08`), the C's intent is not byte-decidable; then
/// the arm-anchor seek
/// (`arm = cur->+0x12`, `armend = cur->+0x16 + cur->+0x40`, `total =
/// cur->+0x40 + len`) with the `+0x1d` walk; the main splice loop
/// (`while len > 0`): the incoming chain's `−1`-sentinel slice takes the
/// whole rest, the `<= len` arm is consumed whole (its next rides over
/// the `chain` cell), the bigger arm is dup'd and trimmed; each piece
/// gets `+0x12 = arm`, `+0x16 = armend`, the arm stamp when the seam is
/// at a boundary, the armend advance with the stamping walk, and the
/// +8/+0xc chain link against `right`/`prevarm`; the tails re-anchor
/// `right` (`+0x12`/`+0x16`) and stamp the remaining cycle marks; the
/// incoming chain's head detaches (`+0xc = 0`); then the re-eval walk
/// (`while cur && cur->+0x40 < total: if fn0f3e(cur): break; total −=
/// cur->+0x40; cur = cur->+8` — fn 0f3e's full compare+consume, so a
/// truthy eval CONSUMES the walked record's bound before the break);
/// returns the remaining `chain`.
pub fn ord7_splice(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    nodes: &mut BTreeMap<Far, Ord7Node>, // the re-eval's fn-0000 walks
    rec: Far,
    pos: u32,
    chain: Far,
    len: u32,
) -> Far {
    // 0x1395: cur = [bp+6]; the slice walk (check-first).
    let mut cur = rec;
    let mut pos = pos;
    while cur != 0 && (recs.get(&cur).map(|r| r.slice as i32).unwrap_or(0)) < pos as i32 {
        pos -= recs.get(&cur).map(|r| r.slice).unwrap_or(0); // 0x13a2
        cur = recs.get(&cur).map(|r| r.bound).unwrap_or(0); // 0x13ae
    }
    let mut right: Far = 0; // [bp-0x3c]
    if pos == 0 {
        let prev = recs.get(&cur).map(|r| r.prev as Far).unwrap_or(0);
        if prev != 0 {
            right = cur; // 0x13d7: [bp-0x3c] = [bp-0x38]
            cur = prev; // 0x13e2: cur = cur->+0xc
        }
    } else if cur != 0
        && (recs.get(&cur).map(|r| r.slice as i32).unwrap_or(0)) > pos as i32
    {
        // 0x13fe: the split — alloc + fn 0557 from the ARG rec.
        let a = sys.far_alloc(ANIMREC_CB);
        let new = if a.0 == 0 { 0 } else { a.0 };
        if new != 0 {
            ord7_anim_dup(sys, recs, new, rec); // 0x1424 call 0x557
            tally_add(sys, &mut Tally::default(), -2); // 0x142a
            // 0x143e: right = the carrier — the pieces chain onto it.
            right = new;
        }
        // 0x1444..0x1487: the chain link after cur (fn 084a's law).
        if new != 0 {
            let old_next = recs.get(&cur).map(|r| r.bound).unwrap_or(0);
            if let Some(n) = recs.get_mut(&new) {
                n.bound = old_next;
            }
            if old_next != 0 {
                if let Some(o) = recs.get_mut(&old_next) {
                    o.prev = new;
                }
            }
            if let Some(n) = recs.get_mut(&new) {
                n.prev = cur;
            }
            if let Some(c) = recs.get_mut(&cur) {
                c.bound = new;
            }
            let cs = recs.get(&cur).map(|r| r.slice).unwrap_or(0);
            if let Some(c) = recs.get_mut(&cur) {
                c.slice = cs.wrapping_sub(pos); // 0x1494
                c.flag58 = 0; // 0x14af
            }
            if let Some(n) = recs.get_mut(&new) {
                n.slice = pos; // 0x149b
            }
        }
    } else {
        right = recs.get(&rec).map(|r| r.bound).unwrap_or(0); // 0x14b6: rec->+8
    }
    // 0x14c2: the arm-anchor seek.
    let mut arm = recs.get(&cur).map(|r| r.arm_at).unwrap_or(0);
    let mut armend = recs.get(&cur).map(|r| r.arm_off).unwrap_or(0);
    let total = recs.get(&cur).map(|r| r.slice).unwrap_or(0).wrapping_add(len);
    let mut prevarm = cur; // [bp-0x40]
    armend = armend.wrapping_add(recs.get(&prevarm).map(|r| r.slice).unwrap_or(0));
    // 0x1520: while arm->+0x1d < armend — advance; the == arm re-checks.
    loop {
        while arm != 0 && (sys.ord7_arm_size(arm) as i32) < armend as i32 {
            armend = armend.wrapping_sub(sys.ord7_arm_size(arm)); // 0x1503
            arm = sys.ord7_arm_next(arm); // 0x1512
        }
        let nxt = sys.ord7_arm_next(arm); // 0x1534 — always issued
        if nxt != 0 && arm != 0 && sys.ord7_arm_size(arm) == armend {
            armend = armend.wrapping_sub(sys.ord7_arm_size(arm)); // 0x1508
            arm = nxt;
        } else {
            break;
        }
    }
    let mut chain = chain; // [bp+0x0e] — rides over as arms are consumed
    let mut len = len;
    let mut last_piece: Far = 0; // [bp-0x44] — the loop's last take
    // 0x173c: while len > 0 — the main splice loop.
    while len > 0 {
        let chain_slice = recs.get(&chain).map(|r| r.slice).unwrap_or(0);
        let piece: Far;
        if chain == 0 {
            break; // the C derefs 0:0 here; the port stops at the chain end
        } else if chain_slice == 0xffff_ffff {
            // 0x1551: the sentinel — the whole rest in one dup'd arm.
            let a = sys.far_alloc(ANIMREC_CB);
            piece = if a.0 == 0 { 0 } else { a.0 };
            if piece != 0 {
                ord7_anim_dup(sys, recs, piece, chain); // 0x1582 call 0x557
                tally_add(sys, &mut Tally::default(), -2); // 0x1588
            }
            if let Some(p) = recs.get_mut(&piece) {
                p.slice = len; // 0x15a9
            }
            len = 0; // 0x1652
        } else if (chain_slice as i32) <= len as i32 {
            // 0x15bf: the whole arm is consumed.
            let take = chain;
            chain = recs.get(&chain).map(|r| r.bound).unwrap_or(0); // 0x15cf
            if let Some(t) = recs.get_mut(&take) {
                if chain == 0 {
                    t.slice = len; // 0x15dd
                }
            }
            let ts = recs.get(&take).map(|r| r.slice).unwrap_or(0);
            len = len.wrapping_sub(ts); // 0x15ee
            piece = take;
        } else {
            // 0x15f4: the bigger arm — dup, trim the source, len = 0.
            let a = sys.far_alloc(ANIMREC_CB);
            piece = if a.0 == 0 { 0 } else { a.0 };
            if piece != 0 {
                ord7_anim_dup(sys, recs, piece, chain); // 0x161a call 0x557
                tally_add(sys, &mut Tally::default(), -2); // 0x1620
            }
            if let Some(c) = recs.get_mut(&chain) {
                c.slice = c.slice.wrapping_sub(len); // 0x164d
            }
            if let Some(p) = recs.get_mut(&piece) {
                p.slice = len; // 0x1641
            }
            len = 0; // 0x1652
        }
        last_piece = piece;
        if let Some(p) = recs.get_mut(&piece) {
            p.arm_at = arm; // 0x1661
            p.arm_off = armend; // 0x166d
        }
        // 0x1672: the boundary stamp.
        if armend == 0 && (prevarm == 0 || recs.get(&prevarm).map(|r| r.slice) == Some(0)) {
            sys.ord7_arm_mark(arm, piece); // 0x169a
        }
        armend = armend.wrapping_add(recs.get(&piece).map(|r| r.slice).unwrap_or(0)); // 0x16a2
        // 0x16e1: the advance + stamp walk.
        while arm != 0 && (sys.ord7_arm_size(arm) as i32) < armend as i32 {
            armend = armend.wrapping_sub(sys.ord7_arm_size(arm)); // 0x16b5
            arm = sys.ord7_arm_next(arm); // 0x16bf
            sys.ord7_arm_mark(arm, piece); // 0x16dc
        }
        // 0x16f6: the +8/+0xc chain link of the piece.
        if let Some(p) = recs.get_mut(&piece) {
            p.bound = right; // 0x16fd
            p.prev = prevarm; // 0x1709
        }
        if prevarm != 0 {
            if let Some(p) = recs.get_mut(&prevarm) {
                p.bound = piece; // 0x171c
            }
        }
        prevarm = piece; // 0x1725
        if right != 0 {
            if let Some(r) = recs.get_mut(&right) {
                r.prev = piece as u32; // 0x1737
            }
        }
    }
    // 0x1745: the tails — re-anchor `right`, stamp the cycle.
    if right == 0 {
        // 0x1802
        if armend > 0 {
            arm = sys.ord7_arm_next(arm); // 0x180f
        }
        while arm != 0 && sys.ord7_arm_marker(arm) == rec {
            sys.ord7_arm_mark(arm, last_piece); // 0x182e
            arm = sys.ord7_arm_next(arm); // 0x1839
        }
    } else {
        // 0x174e: the re-anchor.
        let (ra, ro) = if arm != 0 && sys.ord7_arm_size(arm) == armend {
            let nxt = sys.ord7_arm_next(arm); // 0x1762
            if nxt != 0 {
                (nxt, 0) // 0x177b/0x1783
            } else {
                (arm, armend) // 0x178e
            }
        } else {
            (arm, armend) // 0x178e
        };
        if let Some(r) = recs.get_mut(&right) {
            r.arm_at = ra; // 0x1777
            r.arm_off = ro; // 0x179d
        }
        if armend > 0 {
            arm = sys.ord7_arm_next(arm); // 0x17b3
        }
        while arm != 0 && sys.ord7_arm_marker(arm) == rec {
            sys.ord7_arm_mark(arm, right); // 0x17d2
            arm = sys.ord7_arm_next(arm); // 0x17dd
        }
    }
    // 0x185c: the incoming chain's head detaches.
    if chain != 0 {
        if let Some(c) = recs.get_mut(&chain) {
            c.prev = 0; // 0x1866
        }
    }
    // 0x189a: the re-eval walk.
    let mut total = total;
    while cur != 0 && (recs.get(&cur).map(|r| r.slice as i32).unwrap_or(0)) < total as i32 {
        if ord7_state_eval(sys, recs, nodes, cur) != 0 {
            break; // 0x187e/0x1880: or al,al; jne 0x189a
        }
        total -= recs.get(&cur).map(|r| r.slice).unwrap_or(0); // 0x188a
        cur = recs.get(&cur).map(|r| r.bound).unwrap_or(0); // 0x1896
    }
    chain // 0x18af: dx:ax = [bp+0x0e]
}

/// `DH0000` fn [0x18e8,0x1af8) (528 B, fx 7 — the census-split DELETE
/// RANGE): `chk(0x30)`; walk `cur` by slice to `start`; `start == 0`
/// steps back to the prev; the partial first arm (`start + len <=
/// cur->+0x40` → trim, else the head takes `start` and `acc` + the
/// removed width, `len −= cur->+0x40 − start`), `+0x58 = 0`; then the
/// whole-arm loop (`while cur2 && cur2->+0x40 <= len`): `found = 1`,
/// `len −= cur2->+0x40`, the class-1 gate (`+0x10 == 1` → the
/// seg15:0xa89 pair release `(acc, +0x3c)` + the seg15:0xb21 release),
/// `acc += cur2->+0x40`, the mid-chain unlink + release block or the
/// in-place empty (`+0x40 = 0`, `+0x32 &= 0xfeff`); the remainder trims
/// `cur2->+0x40 -= len` + `+0x58 = 0`; `found` → the fn-0f3e re-eval of
/// the walked head. `acc` is the C's BY-VALUE accumulator: the callee
/// adds into its own `[bp+0xa]` ARG cell (`add dword ptr [bp+0xa], eax`
/// at 0x1975/0x1a1a — no deref), so the running total dies at the retf.
/// The sole caller (seg14 @0x4e38, fn [0x4703,0x4e4e)) pushes the seed
/// by value (`push dword ptr [bp-0x4c]`, the long the seg7 import at
/// 0x4750 returned), discards the dx:ax return (`add sp, 0x10` with no
/// store at 0x4e3d), and reads neither `[bp-0x4c]` nor `[bp-0x4a]`
/// again — there is no readback; the seed only feeds the class-1
/// `seg15:0xa89` pair release. Port passes the seed by value too.
pub fn ord7_range_delete(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    rec: Far,
    acc: u32,
    start: u32,
    len: u32,
) {
    let mut acc = acc; // the callee's own [bp+0xa] arg cell (by value)
    let mut found = false; // [bp-0x2d]
    let mut head = rec; // [bp-0x28]
    let mut start = start;
    while head != 0 && (recs.get(&head).map(|r| r.slice as i32).unwrap_or(0)) < start as i32 {
        start -= recs.get(&head).map(|r| r.slice).unwrap_or(0); // 0x1916
        head = recs.get(&head).map(|r| r.bound).unwrap_or(0); // 0x1922
    }
    let mut cur2 = head; // [bp-0x2c]
    if start == 0 {
        head = recs.get(&head).map(|r| r.prev as Far).unwrap_or(0); // 0x194b
    }
    let mut len = len;
    if start > 0 {
        // 0x1954: the partial first arm.
        let cs = recs.get(&cur2).map(|r| r.slice).unwrap_or(0);
        let len_after = if cur2 != 0 && start.wrapping_add(len) <= cs {
            if let Some(c) = recs.get_mut(&cur2) {
                c.slice = cs.wrapping_sub(len); // 0x19a6
            }
            0 // 0x19af: [bp+0x12] = 0 (dead past the branch in the C too)
        } else if cur2 != 0 {
            // 0x1975 adds into the [bp+0xa] arg cell, dead on this path
            // (the whole-arm loop that reads acc never runs when start>0).
            let _ = acc.wrapping_add(cs); // 0x1975
            let trimmed = len.wrapping_sub(cs.wrapping_sub(start)); // 0x1981
            if let Some(c) = recs.get_mut(&cur2) {
                c.slice = start; // 0x1990
            }
            trimmed
        } else {
            len
        };
        if let Some(c) = recs.get_mut(&cur2) {
            c.flag58 = 0; // 0x19ba
        }
        len = len_after;
        let _ = len; // dead past this branch (the C never reads [bp+0x12] again)
    } else {
        // 0x1a9e: the whole-arm loop.
        while cur2 != 0 && (recs.get(&cur2).map(|r| r.slice as i32).unwrap_or(0)) <= len as i32 {
            found = true; // 0x19c2
            let nxt = recs.get(&cur2).map(|r| r.bound).unwrap_or(0); // 0x19c9
            let cs = recs.get(&cur2).map(|r| r.slice).unwrap_or(0);
            len = len.wrapping_sub(cs); // 0x19da
            if recs.get(&cur2).map(|r| r.class) == Some(1) {
                let id = recs.get(&cur2).map(|r| r.cell_id).unwrap_or(0);
                sys.ord7_id_free2(acc, id); // 0x19f7 lcall seg15:0xa89
                sys.ord7_id_free(id); // 0x1a0a lcall seg15:0xb21
            }
            acc = acc.wrapping_add(cs); // 0x1a1a
            let prev = recs.get(&cur2).map(|r| r.prev).unwrap_or(0);
            if prev != 0 {
                ord7_chain_unlink(sys, recs, nodes, cur2); // 0x1a30 call 0x8a7
                ord7_release_block(sys, recs, nodes, cur2); // 0x1a45..0x1a72
            } else {
                if let Some(c) = recs.get_mut(&cur2) {
                    c.slice = 0; // 0x1a84
                    c.w32 &= !ORD7_FLAG_RUN; // 0x1a90: and +0x32, 0xfeff
                }
            }
            cur2 = nxt; // 0x1a96
        }
        if len > 0 {
            let cs = recs.get(&cur2).map(|r| r.slice).unwrap_or(0);
            if let Some(c) = recs.get_mut(&cur2) {
                c.slice = cs.wrapping_sub(len); // 0x1ac3
                c.flag58 = 0; // 0x1acb
            }
        }
    }
    if found && head != 0 {
        let _ = ord7_state_eval(sys, recs, nodes, head); // 0x1ae4 call 0xf3e
    }
}

/// `DH0000` fn [0x1b58,0x1df3) (667 B true, fx 7 — THE 0x1b58 ARTIFACT:
/// the walk end 0x1d15 was the `f2 89 56 ca` operand; linear decode
/// clean to 0x1df3) — THE RANGE EXTRACT: `span = end − start`; walk
/// `cur` while `cur->+0x40 <= start && cur->+8`; `span == 0` → the
/// position probe: walk back over the class-1 arms, one zero-slice dup
/// returns as the chain; else when `start == 0 && cur->+0x10 == 1` the
/// same walk-back + a zero-slice dup seeds the out chain; the main loop
/// (`while cur && (span > 0 || end == −1)`): per piece a dup of `cur`
/// (the −2 refund) with `slice = cur->+0x40 − start` (clamped to `span`
/// unless `end == −1`), the run-flag clear, the class-1 id re-dup'd
/// through seg15:0xb49, the +8/+0xc chain onto `out`, `span −= piece`,
/// `cur = cur->+8`, `start = 0`. Returns the extracted chain.
pub fn ord7_range_extract(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    _nodes: &mut BTreeMap<Far, Ord7Node>, // no fn-0000 walk in this span
    rec: Far,
    start: u32,
    end: u32,
) -> Far {
    let mut span = end.wrapping_sub(start); // 0x1b7d
    let mut out: Far = 0; // [bp-0x30]
    let mut last: Far = 0; // [bp-0x34]
    let mut cur = rec; // [bp-0x3c]
    let mut start = start;
    while cur != 0
        && (recs.get(&cur).map(|r| r.slice as i32).unwrap_or(0) <= start as i32)
        && recs.get(&cur).map(|r| r.bound).unwrap_or(0) != 0
    {
        start = start.wrapping_sub(recs.get(&cur).map(|r| r.slice).unwrap_or(0)); // 0x1b9e
        cur = recs.get(&cur).map(|r| r.bound).unwrap_or(0); // 0x1baa
    }
    let dup_zero = |sys: &mut dyn RosterSys, recs: &mut BTreeMap<Far, AnimRec>, src: Far| -> Far {
        let a = sys.far_alloc(ANIMREC_CB);
        let new = if a.0 == 0 { 0 } else { a.0 };
        if new != 0 {
            ord7_anim_dup(sys, recs, new, src);
            tally_add(sys, &mut Tally::default(), -2);
        }
        new
    };
    if span == 0 {
        // 0x1bcc: the position probe — back over the class-1 arms.
        while cur != 0 && recs.get(&cur).map(|r| r.class) == Some(1) {
            cur = recs.get(&cur).map(|r| r.prev as Far).unwrap_or(0); // 0x1bd8
        }
        let new = dup_zero(sys, recs, cur); // 0x1c11 call 0x557
        if let Some(n) = recs.get_mut(&new) {
            n.slice = 0; // 0x1c34
        }
        return new; // 0x1dde: dx:ax = [bp-0x2e]/[bp-0x30]
    }
    if start == 0 && recs.get(&cur).map(|r| r.class) == Some(1) {
        // 0x1c49..0x1cc9: the seed dup at a class-1 boundary.
        while cur != 0 && recs.get(&cur).map(|r| r.class) == Some(1) {
            cur = recs.get(&cur).map(|r| r.prev as Far).unwrap_or(0); // 0x1c60
        }
        let new = dup_zero(sys, recs, cur); // 0x1c99 call 0x557
        if let Some(n) = recs.get_mut(&new) {
            n.slice = 0; // 0x1cbc
        }
        out = new; // 0x1cc5→[bp-0x30]
        last = new; // 0x1cc9→[bp-0x34]
    }
    // 0x1dc5: the main loop — while cur && (span > 0 || end == −1).
    while cur != 0 && (span > 0 || end == 0xffff_ffff) {
        let a = sys.far_alloc(ANIMREC_CB); // 0x1cd0 push 0x59
        let piece = if a.0 == 0 { 0 } else { a.0 };
        if piece != 0 {
            ord7_anim_dup(sys, recs, piece, cur); // 0x1cf6 call 0x557
            tally_add(sys, &mut Tally::default(), -2); // 0x1cfc
        }
        let cs = recs.get(&cur).map(|r| r.slice).unwrap_or(0);
        if let Some(p) = recs.get_mut(&piece) {
            p.slice = cs.wrapping_sub(start); // 0x1d19
            if (p.slice as i32) > span as i32 && end != 0xffff_ffff {
                p.slice = span; // 0x1d3e
            }
            p.w32 &= !ORD7_FLAG_RUN; // 0x1d46
        }
        if recs.get(&cur).map(|r| r.class) == Some(1) {
            let id = recs.get(&cur).map(|r| r.cell_id).unwrap_or(0);
            let dup_id = sys.ord7_id_dup(id); // 0x1d61 lcall seg15:0xb49
            if let Some(p) = recs.get_mut(&piece) {
                p.cell_id = dup_id; // 0x1d6c/0x1d70
            }
        }
        if out == 0 {
            out = piece; // 0x1d7f
        } else {
            if let Some(l) = recs.get_mut(&last) {
                l.bound = piece; // 0x1d8c
            }
            if let Some(p) = recs.get_mut(&piece) {
                p.prev = last as u32; // 0x1d98
            }
        }
        span = span.wrapping_sub(recs.get(&piece).map(|r| r.slice).unwrap_or(0)); // 0x1da0
        last = piece; // 0x1dad
        cur = recs.get(&cur).map(|r| r.bound).unwrap_or(0); // 0x1db9
        start = 0; // 0x1dbd
    }
    out // 0x1dde
}

/// `DH0000` fn [0x1df3,0x1e95) (162 B, fx 2 — the census-split ANCHOR
/// MAP): `chk(0xc)`; `total = 0`, `walked = 0`; per chain record: the
/// inner walk (`while arm->+0x1d + walked <= total: walked += arm->+0x1d;
/// arm = next(arm)` — the arm cursor cell the C updates THROUGH the
/// caller's [bp+0xa] slot), then `rec->+0x12 = arm`,
/// `rec->+0x16 = total − walked`, `total += rec->+0x40`,
/// `cur = rec->+8`.
pub fn ord7_anchor_map(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    rec: Far,
    arm: &mut Far,
) {
    let mut total: u32 = 0; // [bp-6]
    let mut walked: u32 = 0; // [bp-0xa]
    let mut cur = rec; // [bp-0xe]
    while cur != 0 {
        // 0x1e41: while arm->+0x1d + walked <= total.
        while *arm != 0
            && (sys.ord7_arm_size(*arm).wrapping_add(walked) as i32) <= total as i32
        {
            walked = walked.wrapping_add(sys.ord7_arm_size(*arm)); // 0x1e24
            *arm = sys.ord7_arm_next(*arm); // 0x1e33 — the C's in-place arg cell
        }
        if let Some(r) = recs.get_mut(&cur) {
            r.arm_at = *arm; // 0x1e56
            r.arm_off = total.wrapping_sub(walked); // 0x1e6a
        }
        total = total.wrapping_add(recs.get(&cur).map(|r| r.slice).unwrap_or(0)); // 0x1e72
        cur = recs.get(&cur).map(|r| r.bound).unwrap_or(0); // 0x1e7e
    }
}

/// `DH0000` fn [0x1e95,0x1ee7) (82 B, fx 1 — FUN_1030_1e95) — THE TRACK
/// SET: a non-null +0x44 first runs fn 1ee7 (the release), then
/// `+0x44 = a`, `+0x48 = b`, `+0x4c = c`.
pub fn ord7_track_set(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    rec: Far,
    a: u32,
    b: u32,
    c: u32,
) {
    if recs.get(&rec).map(|r| r.track_id).unwrap_or(0) != 0 {
        ord7_track_free(sys, recs, nodes, rec); // 0x1eb9 call 0x1ee7
    }
    if let Some(r) = recs.get_mut(&rec) {
        r.track_id = a; // 0x1ec6
        r.track_len = b; // 0x1ed2
        r.track_chain = c; // 0x1ede
    }
}

/// `DH0000` fn [0x1ee7,0x1f4f) (104 B, fx 2 — FUN_1030_1ee7, the C's
/// "tail band") — THE TRACK RELEASE: +0x44 non-null → the ord15:0xb21
/// id release; +0x4c non-null → **fn 094a (the frame band) over the
/// stored chain**; then `+0x44 = 0`, `+0x4c = 0`.
pub fn ord7_track_free(
    sys: &mut dyn RosterSys,
    recs: &mut BTreeMap<Far, AnimRec>,
    nodes: &mut BTreeMap<Far, Ord7Node>,
    rec: Far,
) {
    let (tid, tchain) = match recs.get(&rec) {
        Some(r) => (r.track_id, r.track_chain),
        None => return,
    };
    if tid != 0 {
        sys.ord7_id_free(tid); // 0x1f0e lcall seg15:0xb21
    }
    if tchain != 0 {
        ord7_frame_band(sys, recs, nodes, tchain); // 0x1f2d call 0x94a
    }
    if let Some(r) = recs.get_mut(&rec) {
        r.track_id = 0; // 0x1f36
        r.track_chain = 0; // 0x1f42
    }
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
        // word0 = 0x1984 — the 0xc-record class's vt word (round 86: the
        // ctor fn [0x17ce,0x183e) @0x1811 stamps it on EVERY row record;
        // +2 twin = seg32:0x197c, the word = twin+8 law).
        cast.row_recs.insert(7, RowRec { word0: 0x1984, len: 4, start: 10 });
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
