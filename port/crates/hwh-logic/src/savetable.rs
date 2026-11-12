//! law: THE SAVE-TABLE FARM — src2 band MAIN16.DLL **gid 0x10f8 ord 32**
//! (7124 B, NE file off 0x4ce00, md5 82698bdc39420a84cf068d6ae0824ade,
//! 270 fixups, base 0x10f80000 — ZQ0048 header): the .hhi save path's
//! dirty-cell engine behind the editor's Save. Ported function-for-
//! function from the `src2/app/H*.CPP` P1-roll-5 renders (byte evidence
//! /tmp/p1r5/main16_ord32.bin), same field offsets, same integer
//! arithmetic, same call ORDER.
//!
//! Coverage table (census fn slots of ord 32):
//! * fns 0-2 [0x0048,0x025c) — the MenuEntryInit Z-trio, TWELFTH
//!   placement: RENDERED BY REFERENCE to the PROVEN GA0048 trio (ZQ0048
//!   header); reconciled to `crate::actor::menu_entry_init_05a6/_0c18/
//!   _197d` — cited, not re-expanded.
//! * fns 3-4 `HH025C` (CastNew @0x025c / CastFree @0x02f0) and fns 5-6
//!   `HI03CC` (ScriptIdGet/ScriptIdPut), fn14 `HO0978` (CastDump), and
//!   fns 27-29 (CastSubRelease @0x1a09 / CastCellGet @0x1aab /
//!   CastSubNew @0x1aed) — ALREADY PORTED in `crate::roster`
//!   (`cast_list_new`/`cast_list_free`/`script_id_get`/`script_id_put`/
//!   `cast_dump`/`cast_sub_free`/`cast_cell_get`/`cast_sub_new`, round
//!   84-86) on the `RosterSys` seam; this module CITES them (below, the
//!   `cell_fetch`/`sub_cell_new`/`sub_cell_free` twins re-port the same
//!   spans on [`SaveSys`] because every fn in this band calls them
//!   in-band — the same-span two-seam law as the Z-trio placements).
//! * PORTED HERE: fn07 `HJ044D` (CastMerge), fns 8-9 `HK064A` (dirty
//!   clear/any), fns 10-11 `HL078E` (id release + CHK stub), fn12
//!   `HM07D1` (CellScan + fallback message), fn13 `HN08B6`
//!   (CastFlushDirty), fn15 `HP0A4D` (CellDup), fns 16-17 `HQ0B16`
//!   (CellCount/CellMove), fn18 `HR0BE7` (CastImport), fn19 `HS0D7B`
//!   (CastCarve — the segment's largest), fn20 `HT126D` (CastGrow),
//!   fn21 `HU14BB` (CastFind), fn22 `HV1736` (CastSetDirty), fns 23-25
//!   `HW183E` (SubNew/SubFree/KeyCopy), fns 26-27 `HX19AC` (stub +
//!   SubCellFree), fn28 `HY1AAB` (CellFetch), fn29 `HZ1AED`
//!   (SubCellNew).
//!
//! Cross-band far calls (seg1 allocator, seg5 ord-list ops, seg6 script
//! window, seg19/24/25/29/33/34/51/54/55, the [0x4f0c]+0x54c flush slot,
//! the [0x4f48] script handle) are the [`SaveSys`] seam — every method
//! cites its seg:offset. The DGROUP 0x10 instance counter
//! (`gInstCount`) rides `textlist::Tally` (the shared-cell law).
#![allow(dead_code)]

use std::collections::BTreeMap;

use crate::actor::{Far, FarList, FarPtr};
use crate::roster::{
    CastList, RowRec, SubCell, CAST_CELLS, DG_ASSERT_2285, DG_ASSERT_2294, HINIT_ESIZE,
    HINIT_TAG, HFREE_TAIL, LIT_9235, LIT_9348, SUBCELL_VT,
};
use crate::textlist::Tally;

// ---------------------------------------------------------------------------
// DGROUP cells + stamps (each with its src2 cite)
// ---------------------------------------------------------------------------

/// gid 0x10f8 ord 32 — the band itself (ZQ0048 header: 7124 B, md5
/// 82698bdc…, 270 fixups).
pub const GID_10F8: u16 = 0x10f8;

/// `HN08B6` fn13 0x0940: the flush-hit literal (ds:0x2200).
pub const DG_FLUSH_A: u32 = 0x2200;
/// `HN08B6` fn13 0x0967: the flush-tail literal (ds:0x221d).
pub const DG_FLUSH_B: u32 = 0x221d;
/// `HS0D7B` fn19 0x1058: the no-block-found error cell (ds:0x2263,
/// ErrBuild29 seg29:0x1963).
pub const DG_CARVE_ERR: u32 = 0x2263;
/// `HR0BE7` fn18 0x0c06: the adopt source (ds:0x2254).
pub const DG_IMPORT_A: u32 = 0x2254;
/// `HR0BE7` fn18 0x0c49 / 0x0cd9: the MenuEntry trio's text-list cells
/// (ds:0x225c / ds:0x225f).
pub const DG_IMPORT_B: u32 = 0x225c;
pub const DG_IMPORT_C: u32 = 0x225f;
/// `HM07D1` fn12 0x088c: the fallback's far literal (seg32:0x1897 =
/// SELF fn25 KeyCopy — the cell the CellMsg54 call names).
pub const CELL_LIT_1897: u32 = 0x1897;
/// `HM07D1` fn12 0x0894: the fallback message string (seg20:0x1ce5).
pub const STR_1CE5: u32 = 0x1ce5;
/// `HW183E` fn23 0x1808: the sub-record's vt (`SUB_VT` = seg32:0x1984,
/// SELF; SEG fixup 0x20:0x197c + literal 0x1984).
pub const SUBREC_VT: u32 = 0x1984;
/// `HW183E` fn23 0x17e6 / `HS0D7B` 0x0dbd / `HU14BB` 0x15ae: the
/// 0xc sub-record allocation (`FarAlloc(0xc)`).
pub const SUBREC_CB: u16 = 0xc;
/// `HP0A4D` fn15 0x0a9e: the instance-dup allocation `FarAlloc(0x22)`.
pub const DUPREC_CB: u16 = 0x22;
/// The ord-24 entry layout the dirty laws ride (`HK064A`/`HN08B6`/
/// `HV1736` headers): +0x10 LONG gate (fn19), +0x12 WORD scan key
/// (fn12), +0x16 LONG payload pointer (the dirty byte lives at
/// payload+0x14), +0x1a LONG extent, +0x1e LONG slot/start.
pub const ENT_OFF_GATE: u16 = 0x10;
pub const ENT_OFF_KEY: u16 = 0x12;
pub const ENT_OFF_PAYLOAD: u16 = 0x16;
pub const ENT_OFF_DIRTY: u16 = 0x14; // on the PAYLOAD object
pub const ENT_OFF_EXT: u16 = 0x1a;
pub const ENT_OFF_SLOT: u16 = 0x1e;
/// `HL078E` fn10 0x07b0 / `HI03CC` 0x03e8: the script-window kind (4).
pub const SCRIPT_KIND: u16 = 4;
/// `HL078E`/`HI03CC`: the [0x4f48] script-handle cell.
pub const DG_SCRIPT_H: u32 = 0x4f48;

// ---------------------------------------------------------------------------
// the objects
// ---------------------------------------------------------------------------

/// The ord-24 ENTRY record (the cell-table rows): the fields the band
/// reads/writes, at the C's offsets. The dirty byte itself lives on the
/// PAYLOAD object ([`ENT_OFF_PAYLOAD`]→+0x14 — the deref-through law).
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct SaveEntry {
    /// +0x10 — the fn19 gate (`== 0` → the entry is marked −1).
    pub gate10: i32,
    /// +0x12 — the fn12 scan key.
    pub key12: u16,
    /// +0x16 — the payload far pointer (0 = the null arm).
    pub payload: FarPtr,
    /// +0x1a — the extent (eend = slot + ext − 1).
    pub ext1a: i32,
    /// +0x1e — the slot/start (−1 = carved/closed).
    pub slot1e: i32,
}

/// The object's +4 base-list count (the fn07 guard reads `cast+8`).
/// `CastList.head04` is the +4..+0x14 raw span; +8 is bytes 4..8.
fn head_dword(cast: &CastList, off: u16) -> i32 {
    debug_assert!((4..0x15).contains(&off) && off.is_multiple_of(2));
    let b = &cast.head04.0[(off - 4) as usize..(off - 4) as usize + 4];
    i32::from_le_bytes([b[0], b[1], b[2], b[3]])
}

fn set_head_dword(cast: &mut CastList, off: u16, v: i32) {
    debug_assert!((4..0x15).contains(&off) && off.is_multiple_of(2));
    let o = (off - 4) as usize;
    cast.head04.0[o..o + 4].copy_from_slice(&v.to_le_bytes());
}

/// The +4 base handle the port passes to the seg34 seam (the C passes
/// `cast+4`).
fn base4(h: FarPtr) -> FarPtr {
    FarPtr(h.0.wrapping_add(4))
}

// ---------------------------------------------------------------------------
// the seam
// ---------------------------------------------------------------------------

/// The band's extern table — one method per far-call site, each citing
/// its `seg:offset` (the wave-1 seam law; cross-band cites reuse the
/// textlist/command/selector naming: Ord24Get = seg24:0x0ec1,
/// TextRelease33 = seg33:0x136b, Ord42Query lives elsewhere — none
/// needed here).
pub trait SaveSys {
    // ---- seg1: the allocator + the handle heap ---------------------------
    /// seg1:0x402a `FarAlloc(WORD cb)` (0:0 = out of memory).
    fn far_alloc(&mut self, cb: u16) -> FarPtr;
    /// seg1:0x3f8a `FarFree(p)`.
    fn far_free(&mut self, p: FarPtr);
    /// seg1:0x4080 `HAlloc1(cb)` (fn29's data block, `n*16 + 4`).
    fn halloc1(&mut self, cb: u32) -> FarPtr;
    /// seg1:0x3cc8 `HInit1(h, esize, n, tag, lit)` (fn29).
    fn hinit1(&mut self, h: FarPtr, esize: u16, n: u16, tag: u16, lit: FarPtr);
    /// seg1:0x3bea `HFree1(h, a, b, c, d, lit)` (fn27).
    fn hfree1(&mut self, h: FarPtr, a: u16, b: u16, c: u16, d: u16, lit: FarPtr);

    // ---- seg34/seg33: the entry + text family ----------------------------
    /// seg34:0x15e2 `Fetch34(rec, slot, idx)` (fn07's token fetch).
    fn fetch34(&mut self, rec: FarPtr, slot: u16, idx: i32) -> i32;
    /// seg34:0x1d6a / seg34:0x10a6 `EntryAdopt34(dst, src)`.
    fn entry_adopt34(&mut self, dst: FarPtr, src: FarPtr);
    /// seg34:0x14fa / seg34:0x1486 `EntryQuery34(obj, key)`.
    fn entry_query34(&mut self, obj: FarPtr, key: FarPtr) -> FarPtr;
    /// seg34:0x0f3c `EntryRelease34(obj, flag)`.
    fn entry_release34(&mut self, obj: FarPtr, flag: u16);
    /// seg34:0x0e42 `TextListInit(buf, src)` (fn18's MenuEntry trio).
    fn text_list_init34(&mut self, buf: FarPtr, src: FarPtr);
    /// seg33:0x136b `ListRelease33(lst, flag)` (ord33 fn44).
    fn list_release33(&mut self, lst: FarPtr, flag: u16);
    /// seg33:0x00be `ListInit33(p, n)` (fn29).
    fn list_init33(&mut self, p: FarPtr, n: i32);

    // ---- seg19 / seg25 ----------------------------------------------------
    /// seg19:0x163a `EntryKey19(lst)` (fn07).
    fn entry_key19(&mut self, lst: FarPtr) -> FarPtr;
    /// seg25:0x1510 `NameGet25(ent, buf)` (fn18).
    fn name_get25(&mut self, ent: FarPtr, buf: FarPtr);
    /// seg25:0x0dd0 `SubCopy25(dst, src, a, b)` (fn15; add sp,0xc).
    fn sub_copy25(&mut self, dst: FarPtr, src: u16, a: FarPtr, b: FarPtr);

    // ---- seg24: the indexed fetch ----------------------------------------
    /// seg24:0x0ec1 `ListFetch24(lst, idx)` (Ord24Get).
    fn list_fetch24(&mut self, lst: FarPtr, idx: i32) -> FarPtr;

    // ---- seg5: the ord-list ops -------------------------------------------
    /// seg5:0x95b `OrdPut5(lst, key)` (append).
    fn ord_put5(&mut self, lst: FarPtr, key: FarPtr);
    /// seg5:0xaa1 `Remove5(lst, idx)`.
    fn remove5(&mut self, lst: FarPtr, idx: i32);
    /// seg5:0x9c9 `Insert5(lst, idx, key)` (add sp,0xc).
    fn insert5(&mut self, lst: FarPtr, idx: i32, key: FarPtr);

    // ---- seg29 / seg51: error + sub init ---------------------------------
    /// seg29:0x1963 `ErrBuild29(cell)` (fn19's no-block error).
    fn err_build29(&mut self, cell: FarPtr);
    /// seg29:0x1a6d `ErrAssert29(cell)` (fn28/fn29 asserts).
    fn err_assert29(&mut self, cell: FarPtr);
    /// seg29:0x18d0 `SubInit29(p)` (fn23).
    fn sub_init29(&mut self, p: FarPtr);
    /// seg29:0x191a `SubDrop29(p, flag)` (fn24).
    fn sub_drop29(&mut self, p: FarPtr, flag: u16);
    /// seg51:0x0122 `Release51(p, flag)` (fn27).
    fn release51(&mut self, p: FarPtr, flag: u16);

    // ---- seg54 / seg55: the message pair + the refund --------------------
    /// seg54:0x0e5b `CellMsg54(out, lit, z, n, p)` (fn12; add sp,6).
    fn cell_msg54(&mut self, out: FarPtr, lit: FarPtr, z: i32, n: u16, p: FarPtr);
    /// seg55:0x18c9 `MsgBuild55(buf, str)` (fn12; add sp,0x1a).
    fn msg_build55(&mut self, buf: FarPtr, str: FarPtr);
    /// seg55:0x30b `PushFree55(p, flag) -> WORD` (fn20's count refund).
    fn push_free55(&mut self, p: FarPtr, flag: u16) -> u16;

    // ---- seg6: the script window ------------------------------------------
    /// seg6:0x0e3e `ScriptRel6(kind, v, h)` (fn10).
    fn script_rel6(&mut self, kind: u16, v: u16, h: FarPtr);
    /// the [0x4f48] cell (`ScriptH`).
    fn script_h(&mut self) -> FarPtr;

    // ---- foreign far-field reads/writes (the deref-through-arg law) ------
    /// `*(WORD far *)(p + off)`.
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16;
    /// `*(WORD far *)(p + off) = v`.
    fn write_word_field(&mut self, p: FarPtr, off: u16, v: u16);
    /// `*(LONG far *)(p + off)` (fn07's `ent+0x14` cell index).
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> i32;
    /// `*(BYTE far *)(p + off)` — the dirty byte at payload+0x14.
    fn read_byte_field(&mut self, p: FarPtr, off: u16) -> u8;
    /// `*(BYTE far *)(p + off) = v` — the dirty set/clear.
    fn write_byte_field(&mut self, p: FarPtr, off: u16, v: u8);

    // ---- the [0x4f0c]+0x54c flush slot (fn13's arms) ----------------------
    /// The hit arm: vcall slot +0x54c `(si, di, ds:0x2200)`.
    fn flush_hit(&mut self, si: u16, di: u16, lit: FarPtr);
    /// The tail arm: vcall slot +0x54c `(ds:0x221d)`.
    fn flush_end(&mut self, lit: FarPtr);

    // ---- the vcall slot seams ----------------------------------------------
    /// fn19 0x0daf: the +0x27 row object's +4 release slot.
    fn rows_v04(&mut self, l: FarPtr);
    /// fn20 0x1369: the removed slot record's slot-0 vcall, arg 3.
    fn rec_v00(&mut self, p: FarPtr, flag: u16);
}

// ---------------------------------------------------------------------------
// fn28 HY1AAB — CellFetch (SELF:0x1aab; the band's most-called cell)
// ---------------------------------------------------------------------------

/// `HY1AAB` fn28 [0x1aab,0x1aed) 66 B — THE CELL FETCH. BYTE LAW (the
/// polarity quirk, byte-verbatim, re-verified round 84): `mov eax,
/// es:[bx+4]` / `cmp eax, [bp+0xa]` / `ja 0x1ad6` → ErrAssert29
/// ds:0x2294 fires on the IN-RANGE indices; the fetch is
/// `*(es:bx+8) + idx<<4` (the 16-byte [`CELL_STRIDE`]). The
/// `roster::cast_cell_get` twin carries the same law on `RosterSys`.
pub fn cell_fetch<'a>(sys: &mut dyn SaveSys, tbl: &'a mut SubCell, idx: i32) -> Option<&'a mut FarList> {
    // 0x1ac4/0x1ac8: UNSIGNED above on the raw arg dword.
    if tbl.count > idx as u32 {
        sys.err_assert29(FarPtr(DG_ASSERT_2294)); // 0x1aca
    }
    // 0x1ad6: `*(es:bx+8) + idx<<4` — the para-scaled byte fetch.
    tbl.cells.get_mut(idx as usize)
}

// ---------------------------------------------------------------------------
// fn07 HJ044D — CastMerge (the five-slot token merge scan)
// ---------------------------------------------------------------------------

/// `HJ044D` fn07 [0x044d,0x064a) 509 B — `CastMerge(cast, key)`: the
/// ordered token-pair walk over the +4 base list (slots 0x3c/0x3e).
/// cursor [bp-0x48]; guard `cast->+8 > cursor` (0x0493 `ja`, the 0f 87
/// row 0x0638); per step n1/k2/n2 fetches; BOTH arms (`k1+1 == n1` AND
/// `k2+1 == n2`) run the merge: EntryAdopt → EntryQuery → EntryKey19
/// → `CastCellGet(this+0x17, ent->+0x14)` → OrdPut5(cell, ent) →
/// cursor = n2+1, refetch, `k1 == -1` → cursor = cast->+8 + 1
/// (0x05c9) → Release34(ent, 2) + ListRelease33(ent, 2). The two else
/// arms: `k1 = fetch(0x3c, k2+1)` (inner) / `k1 = n1` (outer).
#[allow(clippy::too_many_arguments)]
pub fn cast_merge(
    sys: &mut dyn SaveSys,
    cast: &mut CastList,
    h: FarPtr,
    entries: &mut BTreeMap<Far, SaveEntry>,
    _key: FarPtr,
) {
    let mut cursor: i32 = 0; // 0x046a
    let mut k1 = sys.fetch34(base4(h), 0x3c, cursor); // 0x0472
    let _ = entries;
    loop {
        // guard 0x0493/0x0638: `ja` — signed above on the dwords.
        if !(head_dword(cast, 8) > cursor) {
            break;
        }
        let n1 = sys.fetch34(base4(h), 0x3c, k1 + 1); // 0x04b0-ish body
        let k2 = sys.fetch34(base4(h), 0x3e, k1 + 1);
        let n2 = sys.fetch34(base4(h), 0x3e, k2 + 1);
        if k1 + 1 == n1 {
            // 0x04f9/0x0503
            if k2 + 1 == n2 {
                // 0x0507/0x0511 — the merge arm.
                sys.entry_adopt34(base4(h), FarPtr(0x16)); // 0x0531 (&tally local)
                let ent = sys.entry_query34(base4(h), FarPtr(0x16)); // 0x0542
                let ent = sys.entry_key19(ent); // 0x054f seg19:0x163a
                let idx = sys.read_dword_field(ent, 0x14); // 0x056d es:[bx+0x14]
                let cell_data = cell_fetch(sys, &mut cast.cells, idx)
                    .map(|c| c.data)
                    .unwrap_or(FarPtr(0));
                sys.ord_put5(cell_data, ent); // 0x0593 seg5:0x95b
                cursor = n2 + 1; // 0x05a1
                k1 = sys.fetch34(base4(h), 0x3c, cursor); // 0x05ab
                if k1 == -1 {
                    // 0x05c9 (the 66 cmp -1 dword form)
                    cursor = head_dword(cast, 8) + 1;
                }
                sys.entry_release34(ent, 2); // 0x05de seg34:0x0f3c
                sys.list_release33(ent, 2); // 0x05ed seg33:0x136b
            } else {
                // 0x0600 — the inner else arm.
                k1 = sys.fetch34(base4(h), 0x3c, k2 + 1);
            }
        } else {
            // 0x0624 — the outer else arm.
            k1 = n1;
        }
    }
}

// ---------------------------------------------------------------------------
// fns 8-9 HK064A — the dirty clear / any-dirty pair
// ---------------------------------------------------------------------------

/// `HK064A` fn08 [0x064a,0x06e2) 152 B — `CastClearDirty(cast)`: the
/// `di < 5` × `si < count` walk; null entry skip (0x06a4); null
/// payload (+0x16) skip (0x06b4); else `*(BYTE*)(payload + 0x14) = 0`
/// (0x06b9). NON-EH.
pub fn cast_clear_dirty(
    sys: &mut dyn SaveSys,
    cast: &mut CastList,
    entries: &BTreeMap<Far, SaveEntry>,
) {
    for di in 0..CAST_CELLS {
        // 0x065e..0x06d7
        let (cnt, data) = match cell_fetch(sys, &mut cast.cells, di) {
            Some(c) => (c.count, c.data),
            None => (0, FarPtr(0)),
        };
        let mut si: i32 = 0;
        while si < cnt as i32 {
            let ent = sys.list_fetch24(data, si); // 0x0684 seg24:0x0ec1
            if ent.0 == 0 {
                si += 1;
                continue; // 0x06a4
            }
            let payload = entries.get(&ent.0).map(|e| e.payload).unwrap_or(FarPtr(0));
            if payload.0 == 0 {
                si += 1;
                continue; // 0x06b4
            }
            sys.write_byte_field(payload, ENT_OFF_DIRTY, 0); // 0x06b9
            si += 1;
        }
    }
}

/// `HK064A` fn09 [0x06e2,0x078e) 172 B — `CastAnyDirty(cast) -> BYTE`:
/// the same walk reading the dirty byte (al = 0 on the null-payload
/// arm 0x075f); a non-zero byte sets found = 1 (0x0765) and exits
/// EARLY (the 0f 8c row 0x077e). NON-EH.
pub fn cast_any_dirty(
    sys: &mut dyn SaveSys,
    cast: &mut CastList,
    entries: &BTreeMap<Far, SaveEntry>,
) -> u8 {
    let mut found: u8 = 0; // 0x06f6
    'outer: for di in 0..CAST_CELLS {
        // 0x06fa..0x077e (0f 8c)
        let (cnt, data) = match cell_fetch(sys, &mut cast.cells, di) {
            Some(c) => (c.count, c.data),
            None => (0, FarPtr(0)),
        };
        let mut si: i32 = 0;
        while si < cnt as i32 {
            let ent = sys.list_fetch24(data, si); // 0x0720
            if ent.0 == 0 {
                si += 1;
                continue; // 0x0740
            }
            let payload = entries.get(&ent.0).map(|e| e.payload).unwrap_or(FarPtr(0));
            if payload.0 == 0 {
                si += 1;
                continue; // 0x075f
            }
            if sys.read_byte_field(payload, ENT_OFF_DIRTY) != 0 {
                // 0x0761..0x0765
                found = 1;
                break 'outer; // 0x0765 -> the early tail
            }
            si += 1;
        }
    }
    found // 0x0782
}

// ---------------------------------------------------------------------------
// fns 10-11 HL078E — the handle release + the CHK stub
// ---------------------------------------------------------------------------

/// `HL078E` fn10 [0x078e,0x07bc) 46 B — `CastIdRelease(p)`:
/// `ScriptRel6(4, p->+0x15, ScriptH)` (0x07b0). NON-EH.
pub fn cast_id_release(sys: &mut dyn SaveSys, cast: &CastList) {
    let h = sys.script_h(); // [0x4f48]
    sys.script_rel6(SCRIPT_KIND, cast.word15, h); // 0x07b0 seg6:0x0e3e
}

/// `HL078E` fn11 [0x07bc,0x07d1) 21 B — the bare CHK stub twin (frame +
/// CHK(0) + retf; the Noop21 family). -w-par law: no body.
pub fn cast_stub11() {}

// ---------------------------------------------------------------------------
// fn12 HM07D1 — CellScan + the fallback message build
// ---------------------------------------------------------------------------

/// `HM07D1` fn12 [0x07d1,0x08b6) 229 B — `CellScan(cast, key, n) ->
/// void far *`: the `si < count` (`jb` 0x0813 — UNSIGNED) walk over
/// `CastCellGet(this+0x17, key)`; the match on `ent->+0x12 == n`
/// (0x0833) re-fetches the SAME index (the double-fetch
/// compare-collapse row 0x083c) into r and breaks (0x085c). Miss →
/// the fallback: `CellMsg54(&out, seg32:0x1897, 0, 5, 0)` (seg54:0x0e5b)
/// then `MsgBuild55(&out, seg20:0x1ce5)` (seg55:0x18c9). NON-EH.
pub fn cell_scan(
    sys: &mut dyn SaveSys,
    cast: &mut CastList,
    entries: &BTreeMap<Far, SaveEntry>,
    key: u16,
    n: u16,
) -> FarPtr {
    let mut r = FarPtr(0); // 0x07e8
    let (cnt, data) = match cell_fetch(sys, &mut cast.cells, key as i32) {
        // 0x07f0
        Some(c) => (c.count, c.data),
        None => (0, FarPtr(0)),
    };
    let mut si: u32 = 0;
    while si < cnt {
        // 0x0813 jb — unsigned below
        let ent = sys.list_fetch24(data, si as i32); // 0x0813
        let hit = entries
            .get(&ent.0)
            .map(|e| e.key12 == n)
            .unwrap_or(false); // 0x0833..0x083a es:[bx+0x12] == di
        if hit {
            let ent = sys.list_fetch24(data, si as i32); // 0x083c the double fetch
            r = ent; // 0x0856
            break; // 0x085c
        }
        si += 1;
    }
    if r.0 == 0 {
        // 0x086d
        sys.cell_msg54(FarPtr(0), FarPtr(CELL_LIT_1897), 0, 5, FarPtr(0)); // 0x088c
        sys.msg_build55(FarPtr(0), FarPtr(STR_1CE5)); // 0x0894
    }
    r // 0x08a7
}

// ---------------------------------------------------------------------------
// fn13 HN08B6 — CastFlushDirty (the dirty scan + flush)
// ---------------------------------------------------------------------------

/// `HN08B6` fn13 [0x08b6,0x0978) 194 B — `CastFlushDirty(cast)`: the
/// fn09 walk (loop tail `jl` 0x08cf — signed); a dirty byte HIT pushes
/// `(si, di, ds:0x2200)` into the [0x4f0c]+0x54c slot (0x0936..0x0945);
/// the tail pushes ds:0x221d into the same slot (0x095f..0x096c).
/// NON-EH.
pub fn cast_flush_dirty(
    sys: &mut dyn SaveSys,
    cast: &mut CastList,
    entries: &BTreeMap<Far, SaveEntry>,
) {
    for di in 0..CAST_CELLS {
        // 0x08ca..0x095b (0f 8c)
        let (cnt, data) = match cell_fetch(sys, &mut cast.cells, di) {
            Some(c) => (c.count, c.data),
            None => (0, FarPtr(0)),
        };
        let mut si: i32 = 0;
        while si < cnt as i32 {
            // jl 0x08cf — signed
            let ent = sys.list_fetch24(data, si); // 0x08f1
            if ent.0 == 0 {
                si += 1;
                continue; // 0x0911
            }
            let payload = entries.get(&ent.0).map(|e| e.payload).unwrap_or(FarPtr(0));
            if payload.0 == 0 {
                si += 1;
                continue; // 0x0930
            }
            if sys.read_byte_field(payload, ENT_OFF_DIRTY) == 0 {
                si += 1;
                continue; // 0x0932..0x0935
            }
            sys.flush_hit(si as u16, di as u16, FarPtr(DG_FLUSH_A)); // 0x0940
            si += 1;
        }
    }
    sys.flush_end(FarPtr(DG_FLUSH_B)); // 0x0967
}

// ---------------------------------------------------------------------------
// fn15 HP0A4D — CellDup (the cell query + instance dup)
// ---------------------------------------------------------------------------

/// `HP0A4D` fn15 [0x0a4d,0x0b16) 201 B — `CellDup(cast, key, src, a)
/// -> void far *`: `si = a`; cell = CastCellGet(this+0x17, si)
/// (0x0a6f); `di = CallDup16(cast, key, si)` — the SELF:0x0b16 near
/// call = fn16 CellCount, whose WORD arg is `key` (0x0a94, so di =
/// cell[key]'s count); `p = FarAlloc(0x22)` (0x0a9e); non-null →
/// `SubCopy25(p, di, src, cell)` (seg25:0x0dd0, 0x0ab7) + `gInstCount
/// -= 3` (0x0acd); `OrdPut5(cell, p)` UNCONDITIONALLY (0x0afb); return
/// p.
pub fn cell_dup(
    sys: &mut dyn SaveSys,
    t: &mut Tally,
    cast: &mut CastList,
    key: FarPtr,
    src: FarPtr,
    a: u16,
) -> FarPtr {
    let (cell_data, _) = match cell_fetch(sys, &mut cast.cells, a as i32) {
        // 0x0a6f
        Some(c) => (c.data, ()),
        None => (FarPtr(0), ()),
    };
    let di = cell_count(sys, cast, (key.0 & 0xffff) as u16); // 0x0a95 near fn16
    let p = sys.far_alloc(DUPREC_CB); // 0x0a9e seg1:0x402a
    if p.0 != 0 {
        sys.sub_copy25(p, di as u16, src, cell_data); // 0x0ab7 seg25:0x0dd0
        t.0 -= 3; // 0x0acd
    }
    sys.ord_put5(cell_data, p); // 0x0afb seg5:0x95b
    p
}

// ---------------------------------------------------------------------------
// fns 16-17 HQ0B16 — CellCount + CellMove
// ---------------------------------------------------------------------------

/// `HQ0B16` fn16 [0x0b16,0x0b56) 64 B — `CellCount(cast, key) ->
/// LONG`: cell = CastCellGet(this+0x17, key) (0x0b28); return
/// `cell->+4` (0x0b47). NON-EH. (fn15's near-call target.)
pub fn cell_count(sys: &mut dyn SaveSys, cast: &mut CastList, key: u16) -> i32 {
    match cell_fetch(sys, &mut cast.cells, key as i32) {
        Some(c) => c.count as i32, // 0x0b47
        None => 0,
    }
}

/// `HQ0B16` fn17 [0x0b56,0x0b9f) 73 B — `CellMove(cast, ent)`: `src =
/// ent->+0x1a` (0x0b68); `src = CallGrow20(cast, src)` — the SELF:0x126d
/// near call = fn20 CastGrow (0x0b76); `ent->+0x1e = src` (0x0b8c).
/// NON-EH.
pub fn cell_move(
    sys: &mut dyn SaveSys,
    t: &mut Tally,
    cast: &mut CastList,
    entries: &mut BTreeMap<Far, SaveEntry>,
    ent: Far,
) {
    let src = entries.get(&ent).map(|e| e.ext1a).unwrap_or(0); // 0x0b68
    let r = cast_grow(sys, t, cast, src); // 0x0b76 near fn20
    if let Some(e) = entries.get_mut(&ent) {
        e.slot1e = r; // 0x0b8c
    }
}

// ---------------------------------------------------------------------------
// fn18 HR0BE7 — CastImport (the entry importer)
// ---------------------------------------------------------------------------

/// `HR0BE7` fn18 [0x0be7,0x0d39) 338 B — `CastImport(cast, cast2)`:
/// `EntryAdopt34(cast+4, ds:0x2254)` (0x0c06, seg34:0x10a6 — the OTHER
/// adopt site); the `di < 5` × `si < count` walk (inner `jb` 0x0c44
/// unsigned, outer `jl` 0x0d25 signed); per entry the MenuEntry TRIO:
/// TextListInit(m1, ds:0x225c) → EntryQuery34(m1, cast+4) →
/// Release34(m1, 2), then ent = ListFetch24(cell, si) →
/// NameGet25(ent, m2) → EntryQuery34 → Release34, then the third
/// TextListInit(m3, ds:0x225f) → EntryQuery34 → Release34. EH band
/// (the trio's ladder states — the port pins the order only).
pub fn cast_import(
    sys: &mut dyn SaveSys,
    cast: &mut CastList,
    h: FarPtr,
    _cast2: FarPtr,
) {
    sys.entry_adopt34(base4(h), FarPtr(DG_IMPORT_A)); // 0x0c06
    for di in 0..CAST_CELLS {
        // 0x0c1c..0x0d25
        let (cnt, data) = match cell_fetch(sys, &mut cast.cells, di) {
            Some(c) => (c.count, c.data),
            None => (0, FarPtr(0)),
        };
        let mut si: u32 = 0;
        while si < cnt {
            // jb 0x0c44 — unsigned
            sys.text_list_init34(FarPtr(0x12), FarPtr(DG_IMPORT_B)); // 0x0c49 [bp-0x12]
            sys.entry_query34(FarPtr(0x12), base4(h)); // 0x0c5a
            sys.entry_release34(FarPtr(0x12), 2); // 0x0c71
            let ent = sys.list_fetch24(data, si as i32); // 0x0c86
            sys.name_get25(ent, FarPtr(0x22)); // 0x0ca0 [bp-0x22]
            sys.entry_query34(FarPtr(0x22), base4(h)); // 0x0caf
            sys.entry_release34(FarPtr(0x22), 2); // 0x0cc5
            sys.text_list_init34(FarPtr(0x32), FarPtr(DG_IMPORT_C)); // 0x0cd9 [bp-0x32]
            sys.entry_query34(FarPtr(0x32), base4(h)); // 0x0ce9
            sys.entry_release34(FarPtr(0x32), 2); // 0x0d01
            si += 1;
        }
    }
}

// ---------------------------------------------------------------------------
// fn19 HS0D7B — CastCarve (the block carve importer, 1230 B)
// ---------------------------------------------------------------------------

/// `HS0D7B` fn19 [0x0d7b,0x1249) 1230 B — `CastCarve(cast, v)`: THE
/// BLOCK CARVE. `cast->+0x23 = v` (0x0d99); the +0x27 row object's +4
/// release vcall (0x0daf); `p = FarAlloc(0xc)`; non-null →
/// SubFill23(v−0x80, 0x80, p) (the near fn23 — the +4 = len 0x80,
/// +8 = start v−0x80 mapping, pinned by the middle arm 0x0ffe below)
/// + `gInstCount -= 2`; `OrdPut5(cast+0x27, p)` (0x0e12). The outer
///
/// `si < 5` × inner `j < count` (0f 87 `ja` — unsigned) walk: null
///   skip; `ent->+0x10 == 0` → `ent->+0x1e = -1`; else the k-loop over
///   `cast->+0x2b` (the rows count): the FOUR literal arms (RP0667) —
///   exact (remove + continue), head (trim len, advance start, remove,
///   keep = rec), tail (trim len), middle (`rec->+4 = e1e − r8`, the
///   p2 alloc + SubFill23(eend+1, rend−eend, p2), keep = p2); found
///   flag; `!found` → ErrBuild29(ds:0x2263); keep ≠ 0 → the sorted
///   insert (`slot->+8 > keep->+8`, `jle` signed) else the tail
///   OrdPut5. The FINAL ORDER PASS [0x113d,0x1238): the bubble on
///   `slot[j].+4 > slot[j+1].+4` (`jle` signed) with remove + re-insert
///   of `keep` — which the C has already zeroed at 0x1119, so the
///   re-insert pushes 0:1 VERBATIM (the same null-reinsert law as
///   fn21's 0x16b6/0x16ea).
#[allow(clippy::too_many_arguments)]
pub fn cast_carve(
    sys: &mut dyn SaveSys,
    t: &mut Tally,
    cast: &mut CastList,
    entries: &mut BTreeMap<Far, SaveEntry>,
    v: i32,
) {
    cast.flags23 = v as u32; // 0x0d99 (+0x23 dword)
    sys.rows_v04(cast.rows.data); // 0x0daf the +0x27 object's +4 slot
    let p = sys.far_alloc(SUBREC_CB); // 0x0dbd
    if p.0 != 0 {
        // 0x0dd6 near fn23: SubFill23(v−0x80, 0x80, p) → +4 = 0x80, +8 = v−0x80.
        sub_fill(sys, t, v - 0x80, 0x80, p);
        cast.row_recs.insert(p.0, sub_rec_row(0x80, v - 0x80));
        t.0 -= 2; // 0x0df8
    }
    sys.ord_put5(cast.rows.data, p); // 0x0e12
    for si in 0..CAST_CELLS {
        // 0x0e2a..0x1139
        let (cnt, data) = match cell_fetch(sys, &mut cast.cells, si) {
            Some(c) => (c.count, c.data),
            None => (0, FarPtr(0)),
        };
        let mut j: u32 = 0;
        while j < cnt {
            // 0f 87 23 fd `ja` — unsigned
            let ent = sys.list_fetch24(data, j as i32); // 0x0e58
            if ent.0 == 0 {
                j += 1;
                continue; // 0x0e78 (0f 84)
            }
            let e = entries.get(&ent.0).copied().unwrap_or_default();
            if e.gate10 == 0 {
                if let Some(x) = entries.get_mut(&ent.0) {
                    x.slot1e = -1; // 0x0e81..0x0ea2
                }
                j += 1;
                continue;
            }
            let mut keep = FarPtr(0); // 0x0ea5
            let mut found = false; // 0x0ead
            let mut k: u32 = 0;
            while k < cast.rows.count {
                // 0x0eb1..0x104e (0f 87 6a fe)
                let rec = sys.list_fetch24(cast.rows.data, k as i32); // 0x0ebc
                let r = cast.row_recs.get(&rec.0).copied().unwrap_or_default();
                let r8 = r.start; // rec->+8
                let e1e = e.slot1e;
                let rend = r8.wrapping_add(r.len).wrapping_sub(1); // [bp-0x72]
                let eend = e1e.wrapping_add(e.ext1a).wrapping_sub(1); // [bp-0x76]
                if e1e < r8 || eend > rend {
                    k += 1;
                    continue; // 0x0f24/0x0f30
                }
                if e1e == r8 {
                    // 0x0f3c — the head side
                    if eend == rend {
                        // 0x0f46 — arm (a) EXACT
                        sys.remove5(cast.rows.data, k as i32); // 0x0f50
                        k += 1;
                        continue; // 0x0f6e
                    }
                    // arm (b) HEAD
                    if let Some(x) = cast.row_recs.get_mut(&rec.0) {
                        x.len -= e.ext1a; // 0x0f70 rec->+4 -= ent->+0x1a
                        x.start += e.ext1a; // 0x0f8b rec->+8 += ent->+0x1a
                    }
                    sys.remove5(cast.rows.data, k as i32); // 0x0f90
                    keep = rec; // 0x0fae
                } else if eend == rend {
                    // 0x0fb9 — arm (c) TAIL
                    if let Some(x) = cast.row_recs.get_mut(&rec.0) {
                        x.len -= e.ext1a; // 0x0fb9..0x0fd3
                    }
                } else {
                    // 0x0fd5 — arm (d) MIDDLE
                    if let Some(x) = cast.row_recs.get_mut(&rec.0) {
                        x.len = e1e - r8; // 0x0fd5..0x0fe4
                    }
                    let p2 = sys.far_alloc(SUBREC_CB); // 0x0fe5
                    if p2.0 != 0 {
                        // 0x0ffe near fn23: SubFill23(eend+1, rend−eend, p2)
                        // → +4 = rend−eend (len), +8 = eend+1 (start).
                        sub_fill(sys, t, eend + 1, rend - eend, p2);
                        cast.row_recs
                            .insert(p2.0, sub_rec_row(rend - eend, eend + 1));
                        t.0 -= 2; // 0x101e
                    }
                    keep = p2; // 0x102c
                }
                found = true; // 0x1038
                k += 1;
            }
            if !found {
                sys.err_build29(FarPtr(DG_CARVE_ERR)); // 0x1058
                j += 1;
                continue;
            }
            if keep.0 != 0 {
                // 0x1067 — the sort-insert
                let mut k: u32 = 0;
                while k < cast.rows.count {
                    // 0x1070..0x10e9
                    let rec = sys.list_fetch24(cast.rows.data, k as i32);
                    let rs = cast.row_recs.get(&rec.0).map(|r| r.start).unwrap_or(0);
                    let ks = cast.row_recs.get(&keep.0).map(|r| r.start).unwrap_or(0);
                    if rs > ks {
                        // 0f 8e `jle` 0x10d9 — signed on the +8 dwords
                        sys.insert5(cast.rows.data, k as i32, keep); // 0x10bb
                        break;
                    }
                    k += 1;
                }
                if k >= cast.rows.count {
                    sys.ord_put5(cast.rows.data, keep); // 0x1101
                }
                // 0x1119 — the C zeroes its keep cell here; the final
                // order pass re-inserts that 0 VERBATIM (the null-reinsert law).
                #[allow(unused_assignments)]
                {
                    keep = FarPtr(0);
                }
            }
            j += 1;
        }
    }
    // the final order pass 0x113d..0x1236 — `keep` is 0 here by the C's
    // own 0x1119 store; the re-insert arms push it VERBATIM.
    let mut k: i32 = 0;
    while k < cast.rows.count as i32 - 1 {
        let a = sys.list_fetch24(cast.rows.data, k);
        let b = sys.list_fetch24(cast.rows.data, k + 1);
        let la = cast.row_recs.get(&a.0).map(|r| r.len).unwrap_or(0);
        let lb = cast.row_recs.get(&b.0).map(|r| r.len).unwrap_or(0);
        if la > lb {
            // 0f 8e 84 00 `jle` 0x1224 — signed on the +4 dwords
            sys.remove5(cast.rows.data, k); // 0x11a8
            if k + 1 >= cast.rows.count as i32 {
                sys.ord_put5(cast.rows.data, FarPtr(0)); // 0x11dc — the C's keep cell was zeroed at 0x1119; the re-insert pushes it VERBATIM
            } else {
                sys.insert5(cast.rows.data, k + 1, FarPtr(0)); // 0x1208 — the same zeroed keep cell VERBATIM
            }
        }
        k += 1;
    }
}

/// fn23's record content as a [`RowRec`] (+4 = len, +8 = start; the
/// vt word [`SUBREC_VT`] is stamped by the ctor).
fn sub_rec_row(len: i32, start: i32) -> RowRec {
    RowRec { word0: SUBREC_VT as u16, len, start }
}

// ---------------------------------------------------------------------------
// fn20 HT126D — CastGrow (the ordered grow/insert)
// ---------------------------------------------------------------------------

/// `HT126D` fn20 [0x126d,0x1497) 554 B — `CastGrow(cast, v) -> LONG`:
/// the scan `k < cast->+0x2b` (`jl` signed) breaking at
/// `slot->+4 >= v`; END arm (k >= count): `cast->+0x23 += v`, return
/// +0x23 (0x12e8..0x1300); EXACT arm (`slot->+4 == v`, the 0f 8e row
/// 0x1393): Remove5(k), r8 = slot->+8, slot ≠ 0 → `gInstCount +=
/// (WORD)PushFree55(slot, 0)` + the slot-0 vcall arg 3; SPLIT arm:
/// Remove5(k), r8 = slot->+8, `slot->+8 += v`, `slot->+4 -= v`, the
/// re-sort `k2` loop (`jle 0x1442` signed on +4) with Insert5 or the
/// tail OrdPut5; return r8. (The `slot->+4 <= v → return r8` arm at
/// 0x138f is dead behind the == gate — carried verbatim.)
pub fn cast_grow(sys: &mut dyn SaveSys, t: &mut Tally, cast: &mut CastList, v: i32) -> i32 {
    let mut k: i32 = 0;
    let mut slot = FarPtr(0);
    while k < cast.rows.count as i32 {
        slot = sys.list_fetch24(cast.rows.data, k); // 0x1294
        let len = cast.row_recs.get(&slot.0).map(|r| r.len).unwrap_or(0);
        if len >= v {
            break; // 0x12bb..0x12c6
        }
        k += 1;
    }
    if k >= cast.rows.count as i32 {
        // 0x12da — the END/grow arm
        cast.flags23 = cast.flags23.wrapping_add(v as u32); // 0x12f4 (66 add form)
        return cast.flags23 as i32; // 0x12e8..0x1300
    }
    let mut r8: i32 = 0; // [bp-0x28]
    let len = cast.row_recs.get(&slot.0).map(|r| r.len).unwrap_or(0);
    if len == v {
        // 0x1303 — the EXACT arm
        sys.remove5(cast.rows.data, k); // 0x1319
        r8 = cast.row_recs.get(&slot.0).map(|r| r.start).unwrap_or(0); // 0x132f
        if slot.0 != 0 {
            // 0x1343 (74 3a)
            let c = sys.push_free55(slot, 0); // 0x134a seg55:0x30b
            t.0 += c as i32; // 0x135a..0x135e — (LONG)(WORD)ax
            sys.rec_v00(slot, 3); // 0x1369 vcall slot 0, arg 3
        }
    } else {
        // 0x1387 — the SPLIT arm
        if len <= v {
            return r8; // 0x138f (0f 8e) — dead behind the == gate; [VERIFY] r8
        }
        sys.remove5(cast.rows.data, k); // 0x139f
        r8 = cast.row_recs.get(&slot.0).map(|r| r.start).unwrap_or(0); // 0x13b5
        if let Some(x) = cast.row_recs.get_mut(&slot.0) {
            x.start += v; // 0x13c1 slot->+8 += v
            x.len -= v; // 0x13cd slot->+4 -= v
        }
        let new_len = cast.row_recs.get(&slot.0).map(|r| r.len).unwrap_or(0);
        let mut k2: i32 = 0;
        while k2 < cast.rows.count as i32 {
            // 0x13d9..0x1452
            let rec = sys.list_fetch24(cast.rows.data, k2);
            let rl = cast.row_recs.get(&rec.0).map(|r| r.len).unwrap_or(0);
            if rl > new_len {
                // jle 0x1442 — signed on +4
                sys.insert5(cast.rows.data, k2, slot); // 0x1424
                break;
            }
            k2 += 1;
        }
        if k2 >= cast.rows.count as i32 {
            sys.ord_put5(cast.rows.data, slot); // 0x1462
        }
    }
    r8 // 0x1482
}

// ---------------------------------------------------------------------------
// fn21 HU14BB — CastFind (the token lookup + carve; truncated-span note)
// ---------------------------------------------------------------------------

/// `HU14BB` fn21 [0x14bb,0x1736) 635 B (the walk's src2 span is
/// TRUNCATED by the 0xCA-operand artifact at 0x1518; the TRUE span's
/// tail is the census run [0x151a,0x1736)) — `CastFind(cast, ent)`:
/// `ent->+0x1e == -1` → return (0f 84 0x1728 tail); the k-scan
/// (0f 87 `ja` unsigned) over `cast->+0x2b`: the EXACT-BLOCK match
/// (`rend == e1e && r8 == eend`, jne 0x1564/0x1594) does
/// `rec->+8 -= ent->+0x1a`, `rec->+4 += ent->+0x1a`, found = 1;
/// `!found` → `p = FarAlloc(0xc)`, SubFill23(ent->+0x1e, ent->+0x1a, p)
/// (+4 = ext, +8 = slot), gInstCount −= 2, OrdPut5(cast+0x27, p)
/// UNCONDITIONAL (0x1607), then the order pass (jle signed on +4)
/// whose re-insert arms pass `(void far *)0L` VERBATIM
/// (0x16b6/0x16ea); tail: `ent->+0x1e = -1` (0x171c).
pub fn cast_find(
    sys: &mut dyn SaveSys,
    t: &mut Tally,
    cast: &mut CastList,
    entries: &mut BTreeMap<Far, SaveEntry>,
    ent: Far,
) {
    let e = entries.get(&ent).copied().unwrap_or_default();
    if e.slot1e == -1 {
        return; // 0x14db (0f 84)
    }
    let mut found = false; // [bp-0x29]
    let mut k: u32 = 0;
    while k < cast.rows.count {
        // 0f 87 4c ff `ja` — unsigned
        let rec = sys.list_fetch24(cast.rows.data, k as i32); // 0x14f4
        let r = cast.row_recs.get(&rec.0).copied().unwrap_or_default();
        let r8 = r.start; // 0x14f4+ rec->+8
        let e1e = e.slot1e;
        let rend = r8.wrapping_add(r.len).wrapping_sub(1); // [bp-0x46]
        let eend = e1e.wrapping_add(e.ext1a).wrapping_sub(1); // [bp-0x4a]
        if rend == e1e && r8 == eend {
            // 0x155c/0x1564/0x1594
            if let Some(x) = cast.row_recs.get_mut(&rec.0) {
                x.start -= e.ext1a; // 0x156e rec->+8 -= ent->+0x1a
                x.len += e.ext1a; // 0x157e rec->+4 += ent->+0x1a
            }
            found = true; // 0x158e
            break; // 0x1592
        }
        k += 1;
    }
    if !found {
        // 0x15a8
        let p = sys.far_alloc(SUBREC_CB); // 0x15ae
        if p.0 != 0 {
            // 0x15c7 near fn23: SubFill23(e1e, ext, p) → +4 = ext, +8 = e1e
            sub_fill(sys, t, e.slot1e, e.ext1a, p);
            cast.row_recs.insert(p.0, sub_rec_row(e.ext1a, e.slot1e));
            t.0 -= 2; // 0x15e5
        }
        sys.ord_put5(cast.rows.data, p); // 0x1607 — unconditional
        let mut k: i32 = 0;
        while k < cast.rows.count as i32 - 1 {
            let a = sys.list_fetch24(cast.rows.data, k);
            let b = sys.list_fetch24(cast.rows.data, k + 1);
            let la = cast.row_recs.get(&a.0).map(|r| r.len).unwrap_or(0);
            let lb = cast.row_recs.get(&b.0).map(|r| r.len).unwrap_or(0);
            if la > lb {
                // 0f 8e 84 00 `jle` 0x1706 — signed on +4
                sys.remove5(cast.rows.data, k); // 0x168a
                if k + 1 >= cast.rows.count as i32 {
                    sys.ord_put5(cast.rows.data, FarPtr(0)); // 0x16b6 — null VERBATIM
                } else {
                    sys.insert5(cast.rows.data, k + 1, FarPtr(0)); // 0x16ea
                }
            }
            k += 1;
        }
    }
    if let Some(x) = entries.get_mut(&ent) {
        x.slot1e = -1; // 0x171c
    }
}

// ---------------------------------------------------------------------------
// fn22 HV1736 — CastSetDirty (the dirty-set walk)
// ---------------------------------------------------------------------------

/// `HV1736` fn22 [0x1736,0x17ce) 152 B — `CastSetDirty(cast)`: the
/// fn08 mirror that SETS the bit: `*(BYTE*)(payload + 0x14) = 1`
/// (0x17a2..0x17ac). NON-EH.
pub fn cast_set_dirty(
    sys: &mut dyn SaveSys,
    cast: &mut CastList,
    entries: &BTreeMap<Far, SaveEntry>,
) {
    for di in 0..CAST_CELLS {
        // 0x174a..0x17c3
        let (cnt, data) = match cell_fetch(sys, &mut cast.cells, di) {
            Some(c) => (c.count, c.data),
            None => (0, FarPtr(0)),
        };
        let mut si: i32 = 0;
        while si < cnt as i32 {
            let ent = sys.list_fetch24(data, si); // 0x1770
            if ent.0 == 0 {
                si += 1;
                continue; // 0x1790
            }
            let payload = entries.get(&ent.0).map(|e| e.payload).unwrap_or(FarPtr(0));
            if payload.0 == 0 {
                si += 1;
                continue; // 0x17a0
            }
            sys.write_byte_field(payload, ENT_OFF_DIRTY, 1); // 0x17a5
            si += 1;
        }
    }
}

// ---------------------------------------------------------------------------
// fns 23-25 HW183E — SubNew / SubFree / KeyCopy
// ---------------------------------------------------------------------------

/// `HW183E` fn23 [0x17ce,0x183e) 112 B — `SubNew(thisp, a, b)`: null
/// thisp → `FarAlloc(0xc)` (0x17e6, seg1:0x402a; null → return 0);
/// `SubInit29(p)` (seg29:0x18d0, 0x17fa); vt pair {0x1984, sel}
/// (0x1808); `+4 = a` (0x1816); `+8 = b` (0x1822); `gInstCount += 1`
/// (0x182e). NON-EH. (The fn19/fn21 SubFill near-call target —
/// `sub_fill` below is the (start, len, p) form of this ctor.)
pub fn sub_new(
    sys: &mut dyn SaveSys,
    t: &mut Tally,
    thisp: FarPtr,
    a: i32,
    b: i32,
) -> (FarPtr, RowRec) {
    let mut p = thisp;
    if p.0 == 0 {
        p = sys.far_alloc(SUBREC_CB); // 0x17e6
        if p.0 == 0 {
            return (p, RowRec::default()); // 0x17ed je
        }
    }
    sys.sub_init29(p); // 0x17fa
    let rec = RowRec { word0: SUBREC_VT as u16, len: a, start: b }; // 0x1808 vt + 0x1816/0x1822
    t.0 += 1; // 0x182e
    (p, rec)
}

/// The SubFill23 near-call form: `SubFill23(start, len, p)` builds
/// the sub-record with +4 = len, +8 = start (the (start, len) arg
/// order pinned by HS0D7B's middle arm 0x0ffe, whose p2 must carry
/// len = rend−eend at +4 and start = eend+1 at +8; the initial carve
/// 0x0dd6 likewise reads +4 = 0x80 = len, +8 = v−0x80 = start).
fn sub_fill(sys: &mut dyn SaveSys, t: &mut Tally, start: i32, len: i32, p: FarPtr) {
    let (_, _) = sub_new(sys, t, p, len, start); // +4 = len, +8 = start
}

/// `HW183E` fn24 [0x183e,0x1897) 89 B — `SubFree(p, flag)`:
/// `gInstCount -= 1` (0x1853); null → return; vt reset {0x1984, sel}
/// (0x1860); `SubDrop29(p, 0)` (seg29:0x191a, 0x186e); `flag & 1` →
/// `FarFree(p)` (seg1:0x3f8a, 0x1884). NON-EH.
pub fn sub_free(sys: &mut dyn SaveSys, t: &mut Tally, p: FarPtr, flag: u16) -> u16 {
    t.0 -= 1; // 0x1853
    if p.0 == 0 {
        return SUBREC_VT as u16; // 0x1859 (74 32) — the vt stamp rides the early exit
    }
    sys.sub_drop29(p, 0); // 0x186e
    if flag & 1 != 0 {
        sys.far_free(p); // 0x1884
    }
    SUBREC_VT as u16 // the vt reset 0x1860..0x186d
}

/// `HW183E` fn25 [0x1897,0x18c0) 41 B — `KeyCopy(dst, src)`: `dst->+1
/// = src->+1` (the WORD at +1, 0x18a8..0x18b5); return dst
/// (dx:ax). NON-EH. (HM07D1's CELL_LIT far-arg target seg32:0x1897.)
pub fn key_copy(sys: &mut dyn SaveSys, dst: FarPtr, src: FarPtr) -> FarPtr {
    let w = sys.read_word_field(src, 1); // es:[bx+1]
    sys.write_word_field(dst, 1, w); // 0x18a8 [bp+6]->+1 = ax
    dst // 0x18b6
}

// ---------------------------------------------------------------------------
// fns 26-27 HX19AC — the CHK stub + SubCellFree
// ---------------------------------------------------------------------------

/// `HX19AC` fn26 [0x19ac,0x19c1) 21 B — the bare CHK stub twin
/// (Noop21 family). -w-par law: no body.
pub fn sub_stub26() {}

/// `HX19AC` fn27 [0x1a09,0x1aab) 162 B — `SubCellFree(p, flag)`:
/// `gInstCount -= 1` (0x1a2a); null → done (74 65); vt reset
/// {0x1978, sel} (0x1a37); `h = p->+8` (0x1a45);
/// `HFree1(h, 6, 0x10, 0, 0x1d, seg9:0x235)` (seg1:0x3bea, 0x1a56);
/// `Release51(p, 0)` (seg51:0x0122, 0x1a78); `flag & 1` → FarFree
/// (0x1a8e). EH band. (The `roster::cast_sub_free` twin on RosterSys.)
pub fn sub_cell_free32(sys: &mut dyn SaveSys, t: &mut Tally, p: &mut SubCell, h: FarPtr, flag: u16) {
    t.0 -= 1; // 0x1a2a
    if h.0 != 0 {
        p.vt = FarPtr(SUBCELL_VT as u32); // 0x1a37..0x1a44
        let hh = p.handle; // 0x1a45..0x1a4d p->+8
        sys.hfree1(hh, HFREE_TAIL[0], HFREE_TAIL[1], HFREE_TAIL[2], HFREE_TAIL[3], FarPtr(LIT_9235)); // 0x1a56
        sys.release51(h, 0); // 0x1a78
        if flag & 1 != 0 {
            sys.far_free(h); // 0x1a8e — the null skip (74 65) jumps PAST this arm
        }
    }
}

// ---------------------------------------------------------------------------
// fn29 HZ1AED — SubCellNew (the sub-cell ctor; the segment's last fn)
// ---------------------------------------------------------------------------

/// `HZ1AED` fn29 [0x1aed,0x1bd4) 231 B — `SubCellNew(thisp, n)`:
/// null thisp → `FarAlloc(0xc)` (0x1b11); `ListInit33(p, n)`
/// (seg33:0x00be, 0x1b27); vt pair {0x1978, sel} (0x1b39);
/// `cb = n*16 + 4` (shl 4 + add 4, 0x1b47..0x1b50); `h =
/// HAlloc1(cb)` (seg1:0x4080); non-null → `HInit1(h, 0x10, n, 0x215,
/// seg9:0x348)` (seg1:0x3cc8, 0x1b6b); `p->+8 = h` (0x1b98); `h == 0`
/// → ErrAssert29(ds:0x2285) (0x1bae); `gInstCount += 1` (0x1bba).
/// EH band. (The `roster::cast_sub_new` twin on RosterSys.)
pub fn sub_cell_new32(sys: &mut dyn SaveSys, t: &mut Tally, thisp: FarPtr, n: u16) -> (FarPtr, SubCell) {
    let mut p = thisp;
    if p.0 == 0 {
        p = sys.far_alloc(SUBREC_CB); // 0x1b11
        if p.0 == 0 {
            return (p, SubCell::default()); // 0x1b18 je 0x1bba
        }
    }
    let mut sc = SubCell::default();
    sys.list_init33(p, n as i32); // 0x1b27
    sc.vt = FarPtr(SUBCELL_VT as u32); // 0x1b39 vt pair
    let cb = ((n as u32) << 4) + 4; // 0x1b47..0x1b50
    let h = sys.halloc1(cb); // 0x1b50 seg1:0x4080
    if h.0 != 0 {
        sys.hinit1(h, HINIT_ESIZE, n, HINIT_TAG, FarPtr(LIT_9348)); // 0x1b6b
    }
    sc.handle = h; // 0x1b98..0x1ba2 p->+8 = h
    sc.count = n as u32;
    sc.cells = (0..n).map(|_| FarList::default()).collect();
    if h.0 == 0 {
        sys.err_assert29(FarPtr(DG_ASSERT_2285)); // 0x1bae
    }
    t.0 += 1; // 0x1bba
    (p, sc)
}
