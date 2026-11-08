//! law: the src2 MAIN16 0x10d0 band (wave 3, engine core) — the pose/verb
//! menu family the editor drives, ported function-for-function from
//! `src2/app/*.CPP` (33 modules, 5,128 lines). Module → role map (each
//! header states its own role + byte evidence; every fn below cites its
//! module + span offsets):
//!
//! * the MenuEntry node family (the 0x4a node, tag 0x0ddc/0x0e38):
//!   `G27B06D8` (the node ctor @ 0x06d8), `MNE075A` (FromItem @ 0x075a),
//!   `GB07E5` (Dtor @ 0x07e5), `GB0BE1` (Unlink @ 0x0be1), `GB0C18`
//!   (UnlinkHide @ 0x0c18), `MTC0C6A` (EntryMatches @ 0x0c6a),
//!   `MCI0CC2` (ColorIndex @ 0x0cc2), `GC0CDA` (Create @ 0x0cda),
//!   `GA0048`/`GA04C4`/`GD0E90` (the three byte-identical MenuEntryInit
//!   Z-triples at 0x0048/0x04c4/0x0e90 + Dup 0x0871/Build 0x0982/Format
//!   0x0afa), `MEI1380B`/`MEI1380` (the Z-run trio Init/List/Wrap @
//!   0x1380/0x1452/0x1511; `MEI1380A` = the GD10A4 seven's render twin +
//!   the MenuId re-render), `MID12DA` (MenuId @ 0x12da);
//! * the GA025C pose-class family (the 0x26 node, stamp seg27:0x0467):
//!   `GA025C` Create @ 0x025c / Destroy @ 0x036c / Reset1 @ 0x03d9 /
//!   Query99 @ 0x042f / Noop @ 0x044a + the `PoseClassMethods` table;
//! * the Z-unit pose-record family (the 0x20 node, stamp seg27:0x1327):
//!   `GD10A4` Create @ 0x10a4 … Drop8 @ 0x12ae + the `ZUnitMethods`
//!   table (home: the zone-A TU, MEI1380 merge — `MEI1380A` re-renders);
//! * the popup pose-node family (the 0x2b `PoseNode`, tag 0x1e37 =
//!   `&PoseMethods[2]` @ 0x1e2f): `PSC1594` PoseCtor @ 0x1594,
//!   `PSR1698` PoseReset @ 0x1698, `PSD1706` PoseDtor @ 0x1706,
//!   `GE160C` the G27E factory @ 0x160c, `MAA17C7` MenuAppendAll @
//!   0x17c7, `MA18B2` MenuAppend @ 0x18b2, `MCD1968` MenuCreateDrain @
//!   0x1968, `MTL1A18` SetLabels @ 0x1a18, `MM1A68` MenuMode @ 0x1a68,
//!   `POP1AE2` PopupCommit @ 0x1ae2, `MO1C36` MenuOpen @ 0x1c36,
//!   `FS1C99` FindSelect @ 0x1c99, `MF1CE0` MenuFind @ 0x1ce0,
//!   `SC1D7B` SetCallbacks @ 0x1d7b;
//! * the commit tail: `GF1DA8` CommitForward @ 0x1da8, `GF1DCB`
//!   CommitDispatch @ 0x1dcb (the APIVTBL +0x254 slot law).
//!
//! `FS1C99` #includes `MO1C36` (the target's `push cs; call near`
//! law), `GA04C4` includes `MNE075A`, `GC0CDA` includes `MCI0CC2` —
//! the Rust port mirrors the include as intra-module calls with the
//! near-call cite. `MEI1380A`/`MEI1380B` are the cutover split of the
//! `MEI1380` monolith (the census record) — same functions, cited once.
//!
//! Porting law (SRC2-PORT.md convention — port the C, don't redesign):
//! * same decomposition and names, same field offsets (carried in doc
//!   comments), same integer arithmetic — u16/u32 wrap is behavior, the
//!   C's LONG (i32) cells stay i32, the signed div (`cdq; idiv`) stays
//!   signed;
//! * the DGROUP 0x10 live-object count (the `inc/dec dword ss:[0x10]`
//!   cell, the ctor/dtor gInstCount shape) is [`Machine::inst_count`];
//!   the trio's `tally += 4` at [bp-0x16] is a DEAD local (the wave-1
//!   law, round-52 gate) — documented per fn, never a counter;
//! * the C's 16:16 far heap, far pointers and typed slots REUSE the
//!   `actor` model types (`Far`, `FarPtr`, `Heap`, `Obj` — the Obj
//!   variants added for this band are listed at the `Obj` extension
//!   block below);
//! * foreign bands are the C's own externs: one [`CoreSys`] trait
//!   carrying their names and contracts as the call sites pin them —
//!   every former `[VERIFY]` site in this module is byte-resolved
//!   (round 83, the MAIN16 seg27/HH16 seg5 NE decode); the APIVTBL
//!   (ds:[0x4f0c]) slots are the
//!   decoded w60-popup family (CREATE +0x230 … COMMIT-QUERY +0x254).
#![allow(dead_code)]

use crate::actor::{Far, FarPtr, Heap, Obj, Raw};

// ---------------------------------------------------------------------------
// Constants (stamps, tags, DGROUP cells — each with its src2 cite).
// ---------------------------------------------------------------------------

/// The MenuEntry node size (G27B06D8 `MENU_ENTRY_SIZE 0x4a`; the C
/// allocates it via FarAlloc(0x4a) at 0x06f3/0x076f/0x0895/0x0cf3).
pub const SZ_MENU_NODE: u16 = 0x4a;
/// The MenuEntry class size (MA18B2 `sizeof = 0x10` — the word pushed
/// ahead of the allocator call at 0x18cf/0x17ef `push 0x10`).
pub const SZ_MENU_ENTRY: u16 = 0x10;
/// The GA025C pose-class node size (GA025C `FarAlloc(0x26)` @ 0x0274).
pub const SZ_POSE26: u16 = 0x26;
/// The popup pose-node size (PSC1594 `POSE_NODE_SIZE 0x2b`; GE160C
/// FarAlloc(0x2b) @ 0x1626).
pub const SZ_POSE_NODE: u16 = 0x2b;
/// The Z-unit pose-record size (GD10A4 `FarAlloc(0x20)` @ 0x10bc).
pub const SZ_POSE_REC: u16 = 0x20;

/// The MenuEntry stamp pair (G27B06D8: `*(void far * far *)node =
/// &MenuEntryMethods[2]` — the target stores the METHOD word (+2, the
/// segment half, raw 0 + the OFF/selector fixup) FIRST, then the tag
/// (+0) = the far value seg27:0x0ddc at placement (4-B table entries:
/// base 0x0dd4 + 2·4). Dtor GB07E5 0x080a/0x0810 and Create GC0CDA
/// 0x0d24/0x0d2a re-stamp the same pair — the family's kill-stamp).
pub const MENU_TAG: u16 = 0x0ddc;
/// The MenuEntry popup-side stamp (the +0x18 pair, `&MenuEntryMethods
/// [25]` = base + 0x64 = seg27:0x0e38 at placement; GB07E5 0x0818,
/// GC0CDA 0x0d38, G27B06D8 0x0731-0x073f).
pub const MENU_TAG2: u16 = 0x0e38;
/// The MenuEntry methods table base (DT27's `_MenuEntryMethods`,
/// 10d0:0x0dd4; cells proven by this band: [2] = 0x0ddc → GB07E5
/// (0x07e5), [17] @ 0x0e18 → GB0C18 (0x0c18), [18] @ 0x0e1c → GB0BE1
/// (0x0be1); the full table is DT27 data outside the band's spans).
pub const MENU_METHODS: u16 = 0x0dd4;

/// The GA025C pose-class stamp (`mov es:[bx],0x467` @ 0x02aa/0x0397 +
/// the OFF fixup at +2): the far value seg27:0x0467 =
/// `&PoseClassMethods[2]` (base 0x045f + 2·4; the stamped view starts
/// at the Destroy slot).
pub const POSE26_TAG: u16 = 0x0467;
/// The GA025C pose-class methods table (fixups: [0] s26:0x1068, [1]
/// NULL, [2] 0x036c PoseDestroy, [3] 0x03d9 PoseReset1, [4] 0x042f
/// PoseQuery99, [5] s7:0x03ae, [6] 0x044a PoseNoop).
pub const POSE_CLASS_METHODS: [(u16, u16); 7] = [
    (26, 0x1068),
    (0, 0),
    (0x10d0, 0x036c),
    (0x10d0, 0x03d9),
    (0x10d0, 0x042f),
    (7, 0x03ae),
    (0x10d0, 0x044a),
];

/// The Z-unit stamp (`mov es:[bx],0x1327` @ 0x10e7/0x112e): the far
/// value seg27:0x1327 = `&ZUnitMethods[2]` (base 0x131f + 2·4).
pub const ZUNIT_TAG: u16 = 0x1327;
/// The Z-unit method table (ZUM27.OBJ defines it in-band at 0x131f;
/// fixups: [0] s14:0x11ff, [1] NULL, [2] 0x1105 PoseRecDestroy, [3]
/// 0x115e PoseRecSetup, [4] 0x120c PoseRecNoop, [5] 0x1221
/// PoseRecGetMinus1 — GD10A4/GD123C/GD12AE are NOT in the table).
pub const ZUNIT_METHODS: [(u16, u16); 6] = [
    (14, 0x11ff),
    (0, 0),
    (0x10d0, 0x1105),
    (0x10d0, 0x115e),
    (0x10d0, 0x120c),
    (0x10d0, 0x1221),
];

/// The popup pose-node stamp (PSC1594 `mov es:[bx],0x1e37` after
/// `mov es:[bx+2],0` @ 0x15ce-0x15da — METHOD-FIRST; PSD1706 0x172b
/// re-stamps the same pair; GE160C 0x164f stamps the same literal):
/// the far value seg27:0x1e37 = `&PoseMethods[2]` (base 0x1e2f + 2·4,
/// the 12-B tail table [0x1e2f,0x1e3b) = {s4:0x2b91, NULL,
/// s27:0x1706 PoseDtor}). The 0x1e47 method-cell spelling is the
/// stale band-placement value (PSC1594 header; fix_census t2).
pub const POSE_TAG: u16 = 0x1e37;
/// The pose methods table base (10d0:0x1e2f, `&[2]` = 0x1e37 =
/// POSE_TAG; [2] = PoseDtor 0x1706).
pub const POSE_METHODS: u16 = 0x1e2f;

// DGROUP string cells (ds-absolute near-abs idiom, zero fixups — the
// established render; actor.rs passes the offset word the same way).
/// The PoseCreate default-verb string (GA025C @ 0x02d7).
pub const STR_1E5C: u16 = 0x1e5c;
/// PoseCreate flag-bit-0 string (GA025C @ 0x02f3 — the ladder order
/// 1,4,2,8 is the C's: bit0, bit2, bit1, bit3).
pub const STR_1E7D: u16 = 0x1e7d;
/// PoseCreate flag-bit-2 string (GA025C @ 0x030f).
pub const STR_1EB5: u16 = 0x1eb5;
/// PoseCreate flag-bit-1 string (GA025C @ 0x032b).
pub const STR_1EFC: u16 = 0x1efc;
/// PoseCreate flag-bit-3 string (GA025C @ 0x0347).
pub const STR_1F52: u16 = 0x1f52;
/// MenuEntryBuild's chained-block literal (GA0982 `ds:0x1f74` @
/// 0x09da — rides the -O shared push block, the FLAG open cell).
pub const STR_1F74: u16 = 0x1f74;
/// MenuEntryFormat's format string (GB0AFA @ 0x0b2b).
pub const STR_1F76: u16 = 0x1f76;
/// MenuEntryCreate's lookup format (GC0CDA @ 0x0d5f).
pub const STR_1F88: u16 = 0x1f88;
/// PoseRecSetup's warning string (GD115E @ 0x01ee, Warn29's arg).
pub const STR_1F94: u16 = 0x1f94;
/// PopupCommit's help string (POP1AE2 `sHelp`, the DGROUP-layout cell
/// 0x1fb4 — the R4 note: the realized module lands 0x0000, a
/// DGROUP-layout parity cell, byte divs only).
pub const STR_1FB4: u16 = 0x1fb4;
/// PopupCommit's error string "Can't get popup from engine in
/// PopupMenu::set" (POP1AE2 `sErr`, DGROUP 0x1fb5; ReportError @
/// 0x1b7? pushes ds + this offset).
pub const STR_1FB5: u16 = 0x1fb5;
/// The create template (POP1AE2 `(char far *)_ZUMEND` — the NE reloc
/// pair at target 0x1b3a/0x1b3d resolves to seg27:0x1338, the module's
/// shared EH-context block address — the ROUND-4 TEMPLATE VERDICT).
pub const ZUMEND: FarPtr = FarPtr(0x10d0_1338);

/// seg8:0x1bf3 — the FormatLabel failure literal (GB0AFA 0x0b4f/0x0b52;
/// actor.rs's LIT_ERR_1BF3, the same DGROUP/seg8 cell family).
pub const FAR_8_1BF3: FarPtr = FarPtr(0x0008_1bf3);
/// seg8:0x1bbf (GB0AFA 0x0b6a/0x0b6d — ErrBox2's first arg).
pub const FAR_8_1BBF: FarPtr = FarPtr(0x0008_1bbf);
/// seg8:0x1a05 (GC0CDA 0x0d82/0x0d85 — ErrBox54's literal).
pub const FAR_8_1A05: FarPtr = FarPtr(0x0008_1a05);
/// seg8:0x19d1 (GC0CDA 0x0d9d/0x0da0 — ErrBox2's first arg).
pub const FAR_8_19D1: FarPtr = FarPtr(0x0008_19d1);

/// The band's live-object-count cell (DGROUP 0x10, `inc/dec dword
/// ss:[0x10]` — the ctor/dtor gInstCount shape; roster/textlist's
/// shared Tally cell, the same DGROUP 0x10).
pub const TALLY_CELL: u16 = 0x10;

// ---------------------------------------------------------------------------
// Far-pointer helpers (the port's far-value conventions).
// ---------------------------------------------------------------------------

/// The port's far value for a heap slot (the C's seg:off of a FarAlloc'd
/// block — the port's `Far` handle is its block identity; interior
/// pointers ride `far_ptr(p).add_word(off)` — the BCC add/adc form).
pub fn far_ptr(p: Far) -> FarPtr {
    FarPtr(p)
}

/// The C's frame-slot far value `ss:[bp-off]` (the trio/Build/Format
/// construct MenuEntry objects on the stack at [bp-0x12]…[bp-0x42]).
/// Round 83: the segment half is the SS REGISTER pushed (`16` push ss;
/// MAIN16 0x10d0:0x0070/0x0088/0x00b4 `push ss; lea ax,[bp-0x12]`) —
/// a runtime register, NOT a fixup; the port's offset-only far value
/// is the faithful static model and the "[VERIFY seg]" row closes.
pub fn bp_slot(off: u16) -> FarPtr {
    FarPtr(0u16.wrapping_sub(off) as u32)
}

/// Pack (off, seg) into a far value (the C's word-pair marshals: the
/// node +0x44/+0x46 pair, the +0x15 popupId dword, ent->f8/fa).
pub fn pack_fp(off: u16, seg: u16) -> FarPtr {
    FarPtr((seg as u32) << 16 | off as u32)
}

/// The 0x10-byte MenuEntry class block (GA0048 `class MenuEntry { …
/// BYTE _body[0x10]; }`, MA18B2: sizeof 0x10 = the new-expression's
/// pushed word). The trio's `obj`, Build's obj/obj2/obj3/obj4, Format's
/// obj, and the MA/MAA `new MenuEntry` heap objects are all this block;
/// EntryInit10/TextListInit/EntryRelease fill it (the host's domain).
/// Reconciled view: textlist::TextList is the same 0x10 header read as
/// vt/len/buf/cap; the C's MenuEntry view is the opaque class body.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct MenuEntry(pub [u8; 0x10]);

/// The 0xb4-byte format buffer (GB0AFA `BYTE buf[0xb4]` @ [bp-0xb4],
/// FormatLabel's target).
pub type LabelBuf = [u8; 0xb4];

fn rdw(r: &[u8], off: usize) -> u16 {
    u16::from_le_bytes([r[off], r[off + 1]])
}

// ---------------------------------------------------------------------------
// The heap objects (band 0x10d0).
// ---------------------------------------------------------------------------

/// The 0x4a MenuEntry node (G27B06D8's layout, pinned by the decoded
/// laws — seg10d0.rs, the pilot's ActorToken-family evidence; the
/// MTC0C6A ROUND-5 law: `thing` rides +0x44/+0x46 as a packed far).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct MenuEntryNode {
    /// +0x00 — the stamp tag (0x0ddc = `&MenuEntryMethods[2]`'s far
    /// value offset half; stored SECOND — the method-first law).
    pub tag: u16,
    /// +0x02 — the stamp's segment half (raw 0 + the OFF/selector
    /// fixup; the 0x0dd4 spelling is the table base, not the cell).
    pub method_off: u16,
    /// +0x04..+0x17 — the EntryBaseCtor's base-ctor business.
    pub base: Raw<0x14>,
    /// +0x18 — the popup-side stamp (0x0e38 = `&MenuEntryMethods[25]`).
    pub tag2: u16,
    /// +0x1a — the second stamp's segment half (raw 0 + fixup).
    pub method_off2: u16,
    /// +0x1c..+0x43 — the record's mid region (MenuId reads word@+0x1e).
    pub mid: Raw<0x28>,
    /// +0x44 — the thing far, offset half (EntryBaseCtor stores it;
    /// GC0CDA 0x0db9/0x0dbd: dx→+0x46 FIRST, then ax→+0x44).
    pub thing_off: u16,
    /// +0x46 — the thing far, segment half.
    pub thing_seg: u16,
    /// +0x48 — the extra word (the ctor's `extra`, FromItem's
    /// item->w48, Dup's copy 0x08f9-0x0906, Build's bounded-get index).
    pub w48: u16,
}

impl MenuEntryNode {
    /// word@+8 (the MTD12DA MenuId dividend cell / the PoseRec family's
    /// +8 law; the base region's interior — the C reads it raw).
    pub fn w8(&self) -> u16 {
        rdw(self.base.as_slice(), 8 - 4)
    }
    /// word@+0x1e (the MenuId/pose-record id cell).
    pub fn w1e(&self) -> u16 {
        rdw(self.mid.as_slice(), 0x1e - 0x1c)
    }
    /// The +0x44/+0x46 packed far value (the MTC0C6A ROUND-5 `LONG
    /// thing` member = off-low/seg-high).
    pub fn thing(&self) -> FarPtr {
        pack_fp(self.thing_off, self.thing_seg)
    }
    /// Store the packed far, THE C'S ORDER: seg word (+0x46) first,
    /// then off (+0x44) — GC0CDA 0x0db9/0x0dbd.
    pub fn set_thing(&mut self, p: FarPtr) {
        self.thing_seg = p.seg();
        self.thing_off = p.off();
    }
    /// Stamp pair 1 (method word first, tag second — G27B06D8 A1 law).
    pub fn stamp(&mut self) {
        self.method_off = 0;
        self.tag = MENU_TAG;
    }
    /// Stamp pair 2 (the +0x18 popup pair).
    pub fn stamp2(&mut self) {
        self.method_off2 = 0;
        self.tag2 = MENU_TAG2;
    }
}

/// The GA025C pose-class node (0x26 bytes — the verb-list pose: +0
/// stamp seg27:0x0467, +6 = 0xe, +8 = 0xd, +0x16 the embedded text
/// list the TextListInit/ListAppendStr/EntryRelease law fills).
/// Round 83 (the 0x25c-0x36b decode): the ctor stores ONLY +0/+2
/// (the stamp pair, +2 = the 0x45f seg27 fixup), +6, +8 and the
/// +0x16 list block (init + the flag-gated DGROUP label appends
/// 0x1e5c/0x1e7d/0x1eb5/0x1efc/0x1f52) — every other cell of the
/// 0x26 allocation is NEVER written by the band (no memset; the
/// "ctor's domain" [VERIFY] row closes: the gaps stay New-garbage).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Pose26 {
    /// +0x00 — the stamp (0x0467 = `&PoseClassMethods[2]`); create +
    /// destroy re-stamp the identical cells (the kill-marker law).
    pub tag: u16,
    /// +0x02 — the stamp's segment half (raw 0 + OFF fixup 0x02a8).
    pub method_off: u16,
    /// +0x04..+0x05 — the gap before the 0xe cell.
    pub gap4: Raw<2>,
    /// +0x06 — the ctor stores 0xe (0x02c4-0x02ca).
    pub w6: u16,
    /// +0x08 — the ctor stores 0xd (0x02cd-0x02d3).
    pub w8: u16,
    /// +0x0a..+0x15 — the gap before the list header.
    pub gapa: Raw<0xc>,
    /// +0x16..+0x25 — the embedded text-list block (the C's 0x10-byte
    /// header; the list band owns its contents).
    pub list: Raw<0x10>,
}

/// The popup pose-node (0x2b — PSC1594's layout, pinned by the decoded
/// laws; the ROUND-1 FIX: 8 bytes sit between count and popupId, the
/// +0x15/+0x21/+0x23/+0x27 stores are +8 over the draft layout).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct PoseNode {
    /// +0x00 — the stamp tag (0x1e37 = `&PoseMethods[2]`; stored
    /// METHOD-FIRST: 0x1e47-cell then 0x1e37, the bytes at
    /// 0x172b/0x1731 — the DISCREPANCY verdict).
    pub tag: u16,
    /// +0x02 — the method word (stored raw 0 + the NE additive fixup).
    pub method_off: u16,
    /// +0x04 — the show/hide latch byte (MenuMode).
    pub mode: u8,
    /// +0x05..+0x08 — the interior RefArrayBase header's data far
    /// (the ListCtor/ListOpen28 band fills it; the append list base).
    pub data: FarPtr,
    /// +0x09 — the interior RefArrayBase count (the C's LONG; MenuFind/
    /// PopupCommit/MenuOpen compare it as a DWORD — the port carries
    /// the u32 view).
    pub count: u32,
    /// +0x0d..+0x14 — the ROUND-1 8-byte gap.
    pub gap: Raw<8>,
    /// +0x15 — the committed engine-popup id (the C's LONG member = a
    /// packed far value; the seg-first word-pair marshal law).
    pub popup_id: FarPtr,
    /// +0x19..+0x1f — the four-word label block (SetLabels; the
    /// PopupCommit gate reads [2]/[3]; Create's items far = this block).
    pub labels: [u16; 4],
    /// +0x21 — the selection word (PoseReset/MenuOpen/CreateDrain/
    /// CommitDispatch all write it).
    pub selection: u16,
    /// +0x23 — the callback far (SetCallbacks; GF1DCB's cb dispatch).
    pub cb: FarPtr,
    /// +0x27 — the callback-argument far (GF1DCB's seg-first push).
    pub arg: FarPtr,
}

/// The Z-unit pose record (0x20 — the GD10A4 family; +0 stamp
/// seg27:0x1327, +8 the setup word, +0xe the embedded list, +0x1e the
/// id/expectation cell).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct PoseRec {
    /// +0x00 — the stamp tag (0x1327 = `&ZUnitMethods[2]`).
    pub tag: u16,
    /// +0x02 — the stamp's segment half (raw 0 + OFF fixup 0x10e5).
    pub method_off: u16,
    /// +0x04..+0x07 — the gap before the setup word.
    pub gap4: Raw<4>,
    /// +0x08 — PoseRecSetup's `w` (NODE_W8; the % 100 law reads it
    /// BACK after PoseSet7 returns).
    pub w8: u16,
    /// +0x0a..+0x0d — the gap before the list header.
    pub gapa: Raw<4>,
    /// +0x0e..+0x1d — the embedded list (ListAppendStr(node+0xe, pair)
    /// appends; the band owns the contents).
    pub list: Raw<0x10>,
    /// +0x1e — the id cell: create stamps 0xffff (0x10ec-0x10f2),
    /// Setup stores PoseGet7's second return (0x11ab), MenuId's
    /// word@+0x1e term reads it.
    pub w1e: u16,
    /// +0x1f — the record's tail byte pair (the size cell).
    pub tail: Raw<2>,
}

/// The Obj extensions for band 0x10d0 (additive; the integrator's diff
/// is exactly these five variants + the five Heap accessors below).
pub const OBJ_VARIANTS_ADDED: [&str; 5] = [
    "Obj::MenuNode(Box<MenuEntryNode>)",
    "Obj::MenuEntry16(MenuEntry)",
    "Obj::Pose26(Box<Pose26>)",
    "Obj::PoseNode(Box<PoseNode>)",
    "Obj::PoseRec(Box<PoseRec>)",
];

impl Heap {
    pub fn menunode(&self, p: Far) -> Option<&MenuEntryNode> {
        match self.get(p)? {
            Obj::MenuNode(n) => Some(n),
            _ => None,
        }
    }
    pub fn menunode_mut(&mut self, p: Far) -> Option<&mut MenuEntryNode> {
        match self.get_mut(p)? {
            Obj::MenuNode(n) => Some(n),
            _ => None,
        }
    }
    pub fn pose26_mut(&mut self, p: Far) -> Option<&mut Pose26> {
        match self.get_mut(p)? {
            Obj::Pose26(n) => Some(n),
            _ => None,
        }
    }
    pub fn posenode(&self, p: Far) -> Option<&PoseNode> {
        match self.get(p)? {
            Obj::PoseNode(n) => Some(n),
            _ => None,
        }
    }
    pub fn posenode_mut(&mut self, p: Far) -> Option<&mut PoseNode> {
        match self.get_mut(p)? {
            Obj::PoseNode(n) => Some(n),
            _ => None,
        }
    }
    pub fn poserec_mut(&mut self, p: Far) -> Option<&mut PoseRec> {
        match self.get_mut(p)? {
            Obj::PoseRec(n) => Some(n),
            _ => None,
        }
    }
}

// ---------------------------------------------------------------------------
// The CoreSys trait — the band's extern table. One method per external
// call-site shape; every cite is the seg:fn the fixup resolves + the
// in-span call offset. Contracts are exactly what the call sites pin.
// ---------------------------------------------------------------------------

/// The 10d0 band's foreign surface (the C's extern declarations across
/// segs 1/5/7/9/12/24/29/34/40/44/45/48/54/55 + the APIVTBL slots
/// through ds:[0x4f0c] + the node's own +0x23 callback slot).
#[allow(clippy::too_many_arguments)]
pub trait CoreSys {
    // -- seg34: the menu/text-list band ------------------------------------
    /// seg34:0x0fa8 EntryInit10 — the MenuEntry CONSTRUCTOR form
    /// (`MenuEntry obj(src)` = the ctor; GA0048 0x0075, GA04C4 0x04f1,
    /// GD0E90 0x0eb2, MEI1380 Z1 0x13ad, Z3 0x153e (ctor off `key`)).
    fn entry_init10_ctor(&mut self, obj: &mut MenuEntry, src: FarPtr);
    /// seg34:0x1486 EntryQuery — (this, key) → the far result dx:ax
    /// (GA0048 0x008d, GA04C4 0x0509, GD0E90 0x0ed5, Z1 0x13c5).
    fn entry_query(&mut self, obj: &MenuEntry, key: FarPtr) -> FarPtr;
    /// seg34:0x0fa8 EntryInit10 — the construct-at-node form
    /// (fresh = the far 0x4a node, entry = the query's dx:ax return;
    /// GA0048 0x009d, GA04C4 0x0525, GD0E90 0x0ee5, Z1 0x13d5).
    fn entry_init10(&mut self, node: FarPtr, entry: FarPtr);
    /// seg34:0x0fa8 EntryInit10 — the node ← local-object form
    /// (GB0982 0x0a71 (node, &obj4), GB0AFA 0x0ba0 (node, &obj)).
    fn entry_init10_local(&mut self, node: FarPtr, entry: &MenuEntry);
    /// seg34:0x0fa8 EntryInit10 — the new-expression ctor form
    /// (MA18B2 0x18e8 (fresh, entry), MAA17C7 0x182a (fresh, fetch)).
    fn entry_ctor_new(&mut self, fresh: FarPtr, entry: FarPtr);
    /// seg34:0x0f3c EntryRelease — (this, flag=2) TWO args (ROUND-5:
    /// add sp,6 = 3 words; the node is NOT a parameter — the dx:ax pair
    /// the old render pushed was the register-far return preserved
    /// across the call). The local-object form (every Z fn's epilogue).
    fn entry_release(&mut self, obj: &mut MenuEntry, flag: u16);
    /// seg34:0x0f3c EntryRelease — the far form (GA036C 0x03a8:
    /// EntryRelease(node+0x16, 2)).
    fn entry_release_far(&mut self, obj: FarPtr, flag: u16);
    /// seg34:0x0e42 TextListInit — the 0x1de-tag family factory:
    /// null-tests *this, FarAlloc(0x10) when null, builds from src,
    /// `inc dword ss:[0x10]`, returns this (the dx:ax the Z2/Z3 chained
    /// expression feeds forward as MenuEntryInit's `src`).
    /// GA011A 0x014d (hoisted-key block), GA01D9 0x0206, GA0596/0655,
    /// GD0F62 0x0f96/GD1021 0x104f, Z2 0x1485.
    fn text_list_init(&mut self, obj: &mut MenuEntry, src: Option<FarPtr>) -> FarPtr;
    /// seg34:0x0e42 TextListInit — the far-buffer form (GA025C 0x02bc:
    /// TextListInit(node+0x16, 0L)).
    fn text_list_init_far(&mut self, buf: FarPtr, src: Option<FarPtr>) -> FarPtr;
    /// seg34:0x10a6 ListAppendStr — (list, the ds string cell) 2-word
    /// args (GA025C 0x02e4/0x0300/0x031c/0x0338/0x0354).
    fn list_append_str(&mut self, list: FarPtr, str_cell: u16);
    /// seg34:0x10a6 ListAppendStr — the LONG-value form (GD115E 0x11cc:
    /// ListAppendStr(node+0xe, the PosePair7 dword)).
    fn list_append_str_long(&mut self, list: FarPtr, v: i32);

    // -- seg40: the entry base ctor -----------------------------------------
    /// seg40:0x09ac EntryBaseCtor(nodeOff, nodeSeg, thingOff, thingSeg,
    /// what=4, LONG colorIdx) — stores the thing far at +0x44 (the
    /// GC0CDA law); G27B06D8 0x071?, MNE075A 0x077? (the byte-pinned
    /// blocks; the port ALSO applies the documented +0x44/+0x46 store,
    /// whose span the module law pins, when the node is its own).
    fn entry_base_ctor(&mut self, node: FarPtr, thing: FarPtr, what: u16, color_idx: i32);

    // -- seg58: the bounded get ----------------------------------------------
    /// seg58(FUN_1058):0x0bb1 EntryBoundedGet(LONG thing, WORD idx) →
    /// the LONG (dword) entry (MTC0C6A 0x0c7f-0x0c93, GB0982 0x09a2-
    /// 0x09b2). The ROUND-6 marshal: w48 is read FIRST (deepest push).
    fn entry_bounded_get(&mut self, thing: FarPtr, idx: u16) -> FarPtr;
    /// seg12:0x0641 ThingFetch12(the LookupFmt outA WORD) → the thing
    /// far the scanned (outA, outB) pair resolves to — the dx:ax far
    /// return (GC0CDA 0x0dae, add sp,2).
    fn fetch12(&mut self, out_a: u16) -> FarPtr;

    // -- seg9: the menu node band ---------------------------------------------
    /// seg9:0x0ab8 MenuInit9(node, 4, (LONG)ColorIndex()) (GC0CDA 0x0d18).
    fn menu_init9(&mut self, node: FarPtr, a: u16, color: i32);
    /// seg9:0x0a50 MenuCleanup9(node, 0) (GB07E5 0x082c).
    fn menu_cleanup9(&mut self, node: FarPtr, flag: u16);
    /// seg9:0x0b32 MenuAssign9(node, r) (GB0871 0x08f1).
    fn menu_assign9(&mut self, node: FarPtr, r: FarPtr);

    // -- seg45/44: the popup unlink band ---------------------------------------
    /// seg45:0x09a8 PopupRemove45(vtbl, thing, w48) — the vtbl rides
    /// the ds:[0x4f50/0x4f52] pair cell (NOT the APIVTBL — GB0BE1's
    /// APIV note); GB0BE1 0x0c0d, GB0C18 0x0c43.
    fn popup_remove45(&mut self, vtbl: FarPtr, thing: FarPtr, w48: u16);
    /// seg44:0x2b79 PopupHideThing44(vtbl, thing) — the thing pair, NO
    /// w48 (add sp,8; GB0C18 0x0c5e).
    fn popup_hide_thing44(&mut self, vtbl: FarPtr, thing: FarPtr);

    // -- seg1: runtime formatters/scanners/errors --------------------------------
    /// seg1:0x2c65 LookupFmt(str, LONG key, &outA, &outB, field) →
    /// the scanned count (3 = ok; GC0CDA 0x0d68, add sp,0x14).
    fn lookup_fmt(
        &mut self,
        str_cell: u16,
        key: FarPtr,
        out_a: &mut u16,
        out_b: &mut u16,
        field: FarPtr,
    ) -> u16;
    /// seg54:0x0eeb ErrBox54 — the 7-arg error-literal build the push
    /// block pins (&buf, lit, 0,0,0,5, 0L); the add sp,4 at 0x0d95
    /// cleans only the &buf pair, the rest feeds ErrBox2's shared
    /// 13-word block (GC0CDA 0x0d79-0x0d95).
    fn err_box54(&mut self, buf: &mut u16, lit: FarPtr, a: i32, b: i32, c: i32, n: u16, d: i32);
    /// seg55:0x18c9 ErrBox2(a, b) — the shared block's final call (add
    /// sp,0x1a = 13 words); GC0CDA 0x0da3, GB0AFA 0x0b70.
    fn err_box2(&mut self, a: FarPtr, b: &mut u16);
    /// seg1:0x2bdf FormatLabel(buf, str, 4, thing->[0x15], src->[0x48])
    /// → the format handle (-1 = the error arm; GB0AFA 0x0b35, add
    /// sp,0xe — the seven WORD args).
    fn format_label(&mut self, buf: &mut LabelBuf, str_cell: u16, a: u16, b: u16, c: u16) -> i16;
    /// seg54:0x0f2e ErrBox1 — the 7-arg build the push block pins
    /// (&err, FAR_8_1BF3, 0,0,0,5, 0L); the add sp,4 at 0x0b62 cleans
    /// only the &err pair (GB0AFA 0x0b46-0x0b62).
    fn err_box1(&mut self, out: &mut u16, lit: FarPtr, a: i32, b: i32, c: i32, n: u16, d: i32);
    /// seg1:0x4106 ReportError(msg) — the target pushes ds + the
    /// DGROUP-offset immediate (POP1AE2 step 4, 0x1b7?-class).
    fn report_error(&mut self, msg_cell: u16);
    /// seg1:0x0ef4 Fstrcmp(a, b) (MF1CE0 0x1d4b — the compared strings
    /// ride the far pointers STORED AT name+8 and entry+8, not the
    /// entry labels: the ROUND-1 REWRITE verdict).
    fn fstrcmp(&mut self, a: FarPtr, b: FarPtr) -> i16;

    // -- far-field access through foreign pointers --------------------------------
    /// Word read through a foreign pointer (GB0AFA src+0x48 0x0b1a,
    /// *(thing far)+0x15 0x0b25 the double-les deref; MAA17/GD123C's
    /// count reads ride `read_dword_field`).
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16;
    /// Dword read through a foreign pointer (GC0CDA p2+8 0x0d41;
    /// GD123C/MAA17 the RefArrayBase count at arr+4, re-read per loop
    /// test; MF1CE0 the string far stored at nm+8 / entry+8).
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32;

    // -- seg7: the pose band ---------------------------------------------------------
    /// seg7:0x025c PoseInit7(node, kind, 1, 2, -1) — 5 args, add sp,0xc
    /// (GA025C 0x0299).
    fn pose_init7(&mut self, node: FarPtr, kind: u16, a: u16, b: u16, c: i16) -> i32;
    /// seg7:0x0303 PoseCleanup7(node, 0) (GA036C 0x03b8).
    fn pose_cleanup7(&mut self, node: FarPtr, flag: u16);
    /// seg7:0x04db PoseField7(node, 0xa, node+0x16) add sp,0xa (GA03D9).
    fn pose_field7(&mut self, node: FarPtr, idx: u16, field: FarPtr);
    /// seg7:0x0584 PoseMode7(node, mode, 0) add sp,8 (GA03D9 0x040e,
    /// 0x0420 — modes 1 and 3).
    fn pose_mode7(&mut self, node: FarPtr, mode: u16, val: u16);
    /// seg7:0x0ca8 PoseInit7b(node) (GD10A4 0x10d7).
    fn pose_init7b(&mut self, node: FarPtr) -> i32;
    /// seg7:0x0d36 PoseCleanup7b(node, 0) (GD1105 0x113e).
    fn pose_cleanup7b(&mut self, node: FarPtr, flag: u16);
    /// seg7:0x0dcf PoseSet7(node, w, v, 0) add sp,0xc — v rides the
    /// 66-form dword push (GD115E 0x1187).
    fn pose_set7(&mut self, node: FarPtr, w: u16, v: i32, z: u16);
    /// seg7:0x0e5e PoseGet7(node) — called TWICE in Setup, the first
    /// return discarded (GD115E 0x1196, 0x11a3).
    fn pose_get7(&mut self, node: FarPtr) -> u16;
    /// seg7:0x0f37 PosePair7(node) → the dx:ax dword (GD115E 0x11b9).
    fn pose_pair7(&mut self, node: FarPtr) -> i32;
    /// seg7:0x0da3 PoseDone7(node) (GD115E 0x1200).
    fn pose_done7(&mut self, node: FarPtr);

    // -- seg29: the base/finalize + warn band ------------------------------------------
    /// seg29:0x1963 Warn29(str) (GD115E 0x11f2 — the % 100 mismatch warn).
    fn warn29(&mut self, str_cell: u16);
    /// seg29(FUN_10e0):0x18d0 BaseInit(node) (PSC1594 0x15c8, GE160C
    /// 0x1643 — the same seg29 function, gid 0x10e0 ord 29).
    fn base_init(&mut self, node: FarPtr);
    /// seg29(FUN_10e0):0x191a ListFinalize(node, 0) (PSD1706 0x177f).
    fn list_finalize(&mut self, node: FarPtr, extra: u16);

    // -- seg28: the interior list band ---------------------------------------------------
    /// seg28(FUN_10d8):0x02e2 ListCtor(node+5) — the interior
    /// RefArrayBase header ctor (PSC1594 0x15e5; GE160C spells the same
    /// function ListOpen28 @ 0x165e, add sp,4).
    fn list_ctor(&mut self, list: FarPtr);
    /// seg28(FUN_10d8):0x0039 ListDtor(node+5, 2) — the target's
    /// push-2-then-node+5 form (PSD1706 0x1766-0x1771, ROUND-3 far-
    /// pointer form CONFIRMED).
    fn list_dtor(&mut self, list: FarPtr, tag: u16);

    // -- seg24/seg5: the ref-array band ----------------------------------------------------
    /// seg24(FUN_10b8):0x0ec1 RefArrayFetch(arr, LONG idx) → the item
    /// far (GD123C 0x126c G_ARRAY; POP1AE2 0x1bf0 node+5; MF1CE0 0x1d1a
    /// node+5 — the ROUND-3 far-pointer form: the idx dword is pushed
    /// BEFORE the list off is computed).
    fn ref_array_fetch(&mut self, arr: FarPtr, idx: i32) -> FarPtr;
    /// seg24(FUN_10b8):0x0f0e RefArrayFetchAt(list, LONG idx) — the
    /// fetch SIBLING (the MAA17C7 law: a distinct entry point of the
    /// fetch family; 0x181a, add sp,8).
    fn ref_array_fetch_at(&mut self, list: FarPtr, idx: i32) -> FarPtr;
    /// seg5(FUN_1020):0x095b RefArrayAppend(listOff, listSeg,
    /// entryOff, entrySeg) — two far pointers (MAA17C7 0x1864, MA18B2
    /// 0x1930-class; the list is the node's interior +5 header).
    fn ref_array_append(&mut self, list: FarPtr, entry: FarPtr);
    /// seg5(FUN_1020):0x0aa1 RefArrayRemoveAt(node+5, 0L) → the removed
    /// entry (MCD1968 0x19a0). Round 83 (the HH16 1020:0aa1-0xb00
    /// decode): the fn is the ds:0x5648-headed list UNLINK — the
    /// flag-helper gate (push cs; call; `or al,al` → je skip), then
    /// the link swap: node+0 = head ([0x5648]), node+4 = head's +4,
    /// head's +4.far = node, head = node (`les [0x5648]` twice) — NO
    /// index param (the far arg only) and NO count store in the span
    /// (the +9 decrement lives at the caller's drain). The "cell
    /// semantics beyond count" [VERIFY] row closes on these bytes; the
    /// port keeps the node-reference + count-cell contract.
    fn ref_array_remove_at(&mut self, node: &mut PoseNode, idx: i32) -> FarPtr;
    /// seg48(FUN_11b0):0x030b TallyFree(entryOff, entrySeg, 0) — the
    /// 3-word form; the WORD return is zero-extended INTO the live
    /// count (`movzx; add dword ss:[0x10]` 0x19c1/0x19c5; MCD1968
    /// 0x19b1, add sp,6).
    fn tally_free(&mut self, entry: FarPtr, extra: u16) -> u16;
    /// The deleting dtor: `delete e2` — BCC 4.52's deleting-dtor form
    /// (push 3; les the vtable; lcall es:[bx] slot 0; MCD1968
    /// 0x19cb-0x19e4, the armed region 0xe/6).
    fn delete_entry(&mut self, e: FarPtr);
    /// seg24:0x0727 RefArrayCall727(vtbl, slot 8, item) → WORD (the
    /// vtbl rides ds:[0x4f44/0x4f46]; GD123C 0x1289, add sp,0xa — the
    /// item far arrives as the (off, seg) word pair).
    fn ref_array_call727(&mut self, vtbl: FarPtr, slot: u16, item: FarPtr) -> u16;
    /// seg24:0x07a5 RefArrayDrop7(vtbl, 0, 8, w) add sp,0xa (GD12AE
    /// 0x12ce). The extern is spelled in the target's PUSH order
    /// (vtbl, w=0, a=8, b=w) — the FLAG: the window verifies which
    /// spelling BCC keeps; the port carries the file's verbatim.
    fn ref_array_drop7(&mut self, vtbl: FarPtr, w: u16, a: u16, b: u16);

    // -- the APIVTBL slots (ds:[0x4f0c]; the w60-popup §3.3 decoded law) ----------------
    /// APIVTBL +0x230 Create(items, extra 0, help, template, node,
    /// style 4) → the popup id (dx:ax; POP1AE2 0x1b3f — the 22-byte
    /// packet, the template the NE pair = seg27:0x1338).
    fn apiv_create(
        &mut self,
        items: FarPtr,
        extra: u16,
        help: u16,
        tpl: FarPtr,
        node: FarPtr,
        style: i32,
    ) -> FarPtr;
    /// APIVTBL +0x234 Dispose(popupId) — the seg-first word pair
    /// (PSD1706 0x174?-class gated arm; POP1AE2 step 2).
    fn apiv_dispose(&mut self, popup_id: FarPtr);
    /// APIVTBL +0x238 Show(popupId) (MM1A68 — the latch's SHOW arm).
    fn apiv_show(&mut self, popup_id: FarPtr);
    /// APIVTBL +0x23c Hide(popupId) (MM1A68's HIDE arm; POP1AE2 step 5
    /// mode==0).
    fn apiv_hide(&mut self, popup_id: FarPtr);
    /// APIVTBL +0x244 AddItem(popupId, item) — the item the entry's
    /// (+0x08, +0x0a) word pair (POP1AE2 0x1bdb les, one-les law: both
    /// entry fields read through ONE base).
    fn apiv_add_item(&mut self, popup_id: FarPtr, item: FarPtr);
    /// APIVTBL +0x250 CountCommit(popupId, WORD count) (POP1AE2 step 7
    /// count = selection+1; MO1C36 0x1c3c-0x1c4f the same 3-word block).
    fn apiv_count_commit(&mut self, popup_id: FarPtr, count: u16);
    /// APIVTBL +0x254 CommitQuery(popupId) → the selection count (the
    /// word-halves marshal: seg +0x17 pushed FIRST, off +0x15 second —
    /// the GF1DCB R2 ABI law; 0x1de7-0x1df0).
    fn apiv_commit_query(&mut self, popup_id: FarPtr) -> u16;

    // -- the node's own callback slot -------------------------------------------------------
    /// The node's own method pointer at +0x23 (es:[bx+0x23] lcall) with
    /// the +0x27/+0x29 seg-first LONG arg pair — GF1DCB 0x1e06-0x1e18,
    /// the call goes THROUGH the node (no constructed local pointer).
    fn cb_invoke(&mut self, cb: FarPtr, arg: FarPtr);
}

// ---------------------------------------------------------------------------
// The band's Machine (the DGROUP cells the band reads through its own
// segments). The far heap / instance-count model reuses actor.rs.
// ---------------------------------------------------------------------------

/// The band's machine: the `ss:[0x10]` live-object count, the far heap,
/// and the DGROUP cell VALUES the band pushes directly. The cell
/// defaults are the cell-ADDRESS pair placeholders (the actor.rs
/// WORLD_PAIR precedent). Round 83: the MAIN16 DGROUP image (data
/// seg 57, 0x5196 B) has ss:[0x10] AND ds:[0x4f4c..0x4f54] ZERO at
/// load — the "[VERIFY] runtime values init outside the band" row
/// closes: load-time zero, the nonzero values are runtime-written
/// (the w60 popup family's CREATE path).
pub struct Machine<H: CoreSys> {
    pub sys: H,
    /// DGROUP 0x10 — the live-object count (the ctor/dtor gInstCount
    /// cell; i32 = the C's LONG).
    pub inst_count: i32,
    pub heap: Heap,
    /// ds:[0x4f50]/[0x4f52] — the popup-unlink vtable pair (GB0BE1's
    /// VTB2, the SECOND table pointer, not the APIVTBL).
    pub vtb2: FarPtr,
    /// ds:[0x5074]/[0x5076] — the global ref-array pointer (GD123C's
    /// G_ARRAY).
    pub g_array: FarPtr,
    /// ds:[0x4f44]/[0x4f46] — the ref-array vtable (GD123C/GD12AE's
    /// G_VTB1).
    pub g_vtb1: FarPtr,
}

impl<H: CoreSys> Machine<H> {
    pub fn new(sys: H) -> Machine<H> {
        Machine {
            sys,
            inst_count: 0,
            heap: Heap::default(),
            vtb2: FarPtr(0x4f52_4f50),
            g_array: FarPtr(0x5076_5074),
            g_vtb1: FarPtr(0x4f46_4f44),
        }
    }
}

// ---------------------------------------------------------------------------
// The MenuEntry create/lookup family (G27B06D8 / MNE075A / GB07E5 /
// GB0BE1 / GB0C18 / MTC0C6A / MCI0CC2 / GC0CDA).
// ---------------------------------------------------------------------------

/// MCI0CC2 ColorIndex @ 0x0cc2 — the bytes are `mov ax, 2; retf`: a
/// 16-bit return 2 (the census's "get character by index" label was
/// wrong; the callers 06d8/075a cwde-widen it to the LONG colorIdx).
/// FS1C99/GC0CDA reach it with `push cs; call near` (the intra-TU
/// form) — the port calls it directly, cite kept.
pub fn color_index() -> i16 {
    2
}

/// G27B06D8 MenuEntryCtor @ [0x06d8,0x075a) — the 0x4a node ctor.
/// null node → FarAlloc(0x4a), failed-alloc arm falls to `done`;
/// EntryBaseCtor(node, thing, 4, (LONG)ColorIndex()); the TWO stamp
/// pairs via the address-constant far*-store idiom (METHOD word first,
/// tag second — A1); node->w48 = extra; EVERY arm (the done label,
/// @0x074a) bumps the live-object count.
pub fn menu_entry_ctor<H: CoreSys>(
    m: &mut Machine<H>,
    node: Option<Far>,
    thing: FarPtr,
    extra: u16,
) -> Option<Far> {
    let slot = match node {
        Some(h) => Some(h),
        None => match m.heap.alloc(SZ_MENU_NODE) {
            None => None,
            Some(h) => {
                m.heap.put(h, Obj::MenuNode(Box::default()));
                Some(h)
            }
        },
    };
    if let Some(h) = slot {
        let np = far_ptr(h);
        m.sys.entry_base_ctor(np, thing, 4, color_index() as i32);
        if let Some(n) = m.heap.menunode_mut(h) {
            // The EntryBaseCtor law stores the thing far at +0x44 (the
            // GC0CDA header states it). Round 83 (0x06d8-0x0759): the
            // ctor's writes are +0/+2 (the 0xddc/0xdd4 stamp pair),
            // +0x18/+0x1a (the 0xe38/0xdd4 tag2 pair), +0x48 (w48) and
            // the seg9:0x9ac base call — the +0x04..+0x17 region is
            // NEVER stored by the band (the "ctor's domain" [VERIFY]
            // row closes: New-garbage, no memset).
            n.set_thing(thing);
            n.stamp(); // 0x0723-0x0730 (method first, [2] = 0x0ddc)
            n.stamp2(); // 0x0731-0x073f ([25] = 0x0e38)
            n.w48 = extra; // 0x0740-0x0749
        }
    }
    m.inst_count += 1; // 66 36 ff 06 10 00 @ 0x074a — every arm
    slot
}

/// MNE075A MenuEntryFromItem @ [0x075a,0x07e5) — the from-an-existing-
/// item ctor: the thing far rides item+0x44/+0x46 (the bytes push
/// es:[item+0x46] then es:[item+0x44]), w48 from item+0x48; the stamp
/// pairs are the same STAMP PAIRS law (0x07a9-0x07c6); `done:` bumps
/// the count on every arm (0x104-class). GA04C4 #includes this TU —
/// MenuEntryDup reaches it with `push cs; call near` 0x08bb.
pub fn menu_entry_from_item<H: CoreSys>(
    m: &mut Machine<H>,
    node: Option<Far>,
    item: Far,
) -> Option<Far> {
    let (thing, w48) = match m.heap.menunode(item) {
        Some(n) => (n.thing(), n.w48),
        None => (FarPtr::NULL, 0),
    };
    let slot = match node {
        Some(h) => Some(h),
        None => match m.heap.alloc(SZ_MENU_NODE) {
            None => None,
            Some(h) => {
                m.heap.put(h, Obj::MenuNode(Box::default()));
                Some(h)
            }
        },
    };
    if let Some(h) = slot {
        let np = far_ptr(h);
        m.sys.entry_base_ctor(np, thing, 4, color_index() as i32);
        if let Some(n) = m.heap.menunode_mut(h) {
            n.set_thing(thing);
            n.stamp();
            n.stamp2();
            n.w48 = w48;
        }
    }
    m.inst_count += 1;
    slot
}

/// GB07E5 MenuEntryDtor @ [0x07e5,0x084d) — the kill-stamp dtor (the
/// menu table's [2] cell points HERE): `dec dword ss:[0x10]` FIRST
/// (0x07fa, before the null test), null → out; the TWO stamp pairs
/// re-written (0xddc @ +0 / fixup, 0xe38 @ +0x18 — the kill-stamp);
/// MenuCleanup9(node, 0); si&1 → FarFree.
pub fn menu_entry_dtor<H: CoreSys>(m: &mut Machine<H>, node: Option<Far>, flags: u16) {
    m.inst_count -= 1; // 66 36 ff 0e 10 00 @ 0x07fa — tally FIRST
    if let Some(h) = node {
        if let Some(n) = m.heap.menunode_mut(h) {
            n.stamp(); // 0x0807-0x0810
            n.stamp2(); // 0x0815-0x081e
        }
        m.sys.menu_cleanup9(far_ptr(h), 0); // 0x082c, add sp,6
        if flags & 1 != 0 {
            m.heap.free(h); // 0x0834-0x0845 (test si,1)
        }
    }
}

/// GB0BE1 MenuEntryUnlink @ [0x0be1,0x0c18) — the single dispatch:
/// PopupRemove45(VTB2, node->thing, node->w48) — the five-push block
/// order w48, thing.seg, thing.off, vtbl.seg, vtbl.off (the [0x4f50/
/// 0x4f52] cells carry NO fixups — near-abs ds).
pub fn menu_entry_unlink<H: CoreSys>(m: &mut Machine<H>, node: Far) {
    let (thing, w48) = match m.heap.menunode(node) {
        Some(n) => (n.thing(), n.w48),
        None => (FarPtr::NULL, 0),
    };
    let v = m.vtb2;
    m.sys.popup_remove45(v, thing, w48); // 0x0c0d, add sp,0xa
}

/// GB0C18 MenuEntryUnlinkHide @ [0x0c18,0x0c6a) — the two-dispatch
/// sequence: the GB0BE1-identical first block, then the thing pair ONLY
/// (no w48) for PopupHideThing44 (add sp,8 @ 0x0c63).
pub fn menu_entry_unlink_hide<H: CoreSys>(m: &mut Machine<H>, node: Far) {
    let (thing, w48) = match m.heap.menunode(node) {
        Some(n) => (n.thing(), n.w48),
        None => (FarPtr::NULL, 0),
    };
    let v = m.vtb2;
    m.sys.popup_remove45(v, thing, w48); // 0x0c43
    m.sys.popup_hide_thing44(v, thing); // 0x0c5e, add sp,8
}

/// MTC0C6A EntryMatches @ [0x0c6a,0x0cc2) — fetch through the node's
/// thing far (the 0bb1 call takes the thing PAIR as ONE LONG
/// expression + node->w48 as the index) and compare BOTH the thing and
/// the fetched index as dwords (THE BYTES WIN: the 0bb1 call is a
/// 3-word call and the compares are dwords; `WORD far` return).
pub fn entry_matches<H: CoreSys>(m: &mut Machine<H>, node: Far, index: u32, thing: u32) -> u16 {
    let (t, w48) = match m.heap.menunode(node) {
        Some(n) => (n.thing(), n.w48),
        None => (FarPtr::NULL, 0),
    };
    let got = m.sys.entry_bounded_get(t, w48); // 0x0c74-0x0c93
    // 0x0c9f: the thing re-read (es:[bx+0x44] as a dword) vs param_3;
    // 0x0ca?: param_2 (index) vs the 0bb1 return, dword.
    let t2 = match m.heap.menunode(node) {
        Some(n) => n.thing(),
        None => FarPtr::NULL,
    };
    if t2 == FarPtr(thing) && FarPtr(index) == got {
        1
    } else {
        0
    }
}

/// GC0CDA MenuEntryCreate @ [0x0cda,0x0dd4) — the stamped creator:
/// alloc 0x4a (null → done, the fall-through); MenuInit9(node, 4,
/// (LONG)ColorIndex()) via the NEAR ColorIndex call 0x0d0a; the two
/// stamp pairs (0x0d21-0x0d3d — the dtor's pair); key = p2->[8] (the
/// 66 dword); LookupFmt(ds:0x1f88, key, &outA, &outB, &node->w48) →
/// != 3: the ErrBox54+ErrBox2 shared 13-word block (the GB0AFA shape,
/// add sp,0x1a @ 0x0da8); node->thing = ThingFetch12(outA) (dx→+0x46
/// FIRST, ax→+0x44 — the store order); `done:` tally++.
pub fn menu_entry_create<H: CoreSys>(
    m: &mut Machine<H>,
    node: Option<Far>,
    p2: FarPtr,
) -> Option<Far> {
    let slot = match node {
        Some(h) => Some(h),
        None => match m.heap.alloc(SZ_MENU_NODE) {
            None => None,
            Some(h) => {
                m.heap.put(h, Obj::MenuNode(Box::default()));
                Some(h)
            }
        },
    };
    if let Some(h) = slot {
        let np = far_ptr(h);
        m.sys.menu_init9(np, 4, color_index() as i32); // 0x0d0a near + 0x0d18, add sp,0xa
        if let Some(n) = m.heap.menunode_mut(h) {
            n.stamp(); // 0x0d21-0x0d2a
            n.stamp2(); // 0x0d2f-0x0d38
        }
        let key = FarPtr(m.sys.read_dword_field(p2, 8)); // 0x0d41 (66 26 8b 47 08)
        let mut out_a: u16 = 0; // [bp-8]
        let mut out_b: u16 = 0; // [bp-6]
        let r = m.sys.lookup_fmt(
            STR_1F88,
            key,
            &mut out_a,
            &mut out_b,
            np.add_word(0x48), // node+0x48 (the field arg) — 0x0d4a-0x0d53
        ); // 0x0d68, add sp,0x14
        if r != 3 {
            let mut err: u16 = 0; // [bp-0xe]
            m.sys.err_box54(&mut err, FAR_8_1A05, 0, 0, 0, 5, 0); // 0x0d79-0x0d95
            m.sys.err_box2(FAR_8_19D1, &mut err); // 0x0da3, add sp,0x1a
        }
        let t = m.sys.fetch12(out_a); // 0x0dae seg12:0x0641, add sp,2
        if let Some(n) = m.heap.menunode_mut(h) {
            n.set_thing(t); // dx→+0x46 THEN ax→+0x44 (0x0db9/0x0dbd)
        }
    }
    m.inst_count += 1; // 66 36 ff 06 @ 0x0dc1 (the NULL path falls through)
    slot
}

// ---------------------------------------------------------------------------
// The MenuEntryInit Z-triples (GA0048 unit 1 / GA04C4 unit 2 / GD0E90
// unit 3 / MEI1380B the Z-run). Byte-identical renders; the units chain
// List/Key → their own Z1 with `push cs; call near` (the intra-TU law).
// Z1: obj = MenuEntry(src); EntryInit10(node, EntryQuery(&obj, key));
// r = node; EntryRelease(&obj, 2); tally += 4 (the DEAD local law —
// the C's [bp-0x16] add/adc word pair, never read); return r.
// ---------------------------------------------------------------------------

/// GA0048 MenuEntryInit1 @ [0x0048,0x00de) (150 B, frame 0x2e) — the
/// unit-1 Z1. The ctor's push block 0x006a-0x0075 (add sp,8), the
/// query 0x0082-0x008d, the r pair pushed straight 0x0095/0x0096, the
/// node fill 0x0097-0x009d, r = node 0x00a5/0x00a8, the release 0x00b0-
/// 0x00b9 (add sp,6 cleans THREE of five words — the node pair stays
/// for the return), the dead [bp-0x16] += 4 at 0x00c6.
pub fn menu_entry_init1<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    src: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let mut obj = MenuEntry::default(); // MenuEntry obj(src) — [bp-0x12]
    m.sys.entry_init10_ctor(&mut obj, src); // 0x0075
    let r0 = m.sys.entry_query(&obj, key); // 0x008d
    m.sys.entry_init10(node, r0); // 0x009d
    m.sys.entry_release(&mut obj, 2); // 0x00b9
    // tally += 4 @ 0x00c6/0x00ca: the dead-local law (word add/adc pair).
    node // r = node (0x00a5/0x00a8; the pop-ax/pop-dx reclaim pair)
}

/// GA011A MenuEntryInitList1 @ [0x011a,0x019d) — the hoisted-key
/// chained expression: TextListInit(&obj, list) with the KEY PAIR
/// HOISTED into the push block (0x013c-0x014c; add sp,8 cleans only the
/// four real words, the key pair stays for the NEAR call 0x015e →
/// 0x0048, add sp,0xc @ 0x0161). The chained expression's dx:ax (the
/// built list's `this`) is what crosses as MenuEntryInit1's src.
pub fn menu_entry_init_list1<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    list: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let mut obj = MenuEntry::default();
    let r = m.sys.text_list_init(&mut obj, Some(list)); // 0x014d (returns this)
    menu_entry_init1(m, node, r, key); // near 0x015e
    m.sys.entry_release(&mut obj, 2); // 0x016f-0x017d
    // tally += 4 @ 0x0185 (dead local).
    node
}

/// GA01D9 MenuEntryInitKey1 @ [0x01d9,0x025c) — the KEY-ALIAS variant:
/// TextListInit(&obj, key) is a REAL two-arg call (add sp,8 cleans all
/// four; the key pair the near call reads is the CLEANED argument pair
/// still resident below sp — the stale-slot passthrough: values, not
/// slots, are what crosses). The `dead` middle param is NEVER READ
/// (byte-pinned FLAG — the render keeps the slot).
pub fn menu_entry_init_key1<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    dead: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let _ = dead; // the never-read middle arg (0x01d9-class law)
    let mut obj = MenuEntry::default();
    let r = m.sys.text_list_init(&mut obj, Some(key)); // 0x0206
    menu_entry_init1(m, node, r, key); // near 0x021d
    m.sys.entry_release(&mut obj, 2); // 0x022e-0x023c
    // tally += 4 @ 0x0244 (dead local).
    node
}

/// GA04C4 MenuEntryInit2 @ [0x04c4,0x055a) — the unit-2 Z1, byte-
/// identical to GA0048 (registration cells + DGROUP imms only).
pub fn menu_entry_init2<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    src: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let mut obj = MenuEntry::default();
    m.sys.entry_init10_ctor(&mut obj, src); // 0x04f1
    let r0 = m.sys.entry_query(&obj, key); // 0x0509
    m.sys.entry_init10(node, r0); // 0x0525
    m.sys.entry_release(&mut obj, 2); // 0x0545
    // tally += 4 (dead local, the 0x00c6-class).
    node
}

/// GA0596 MenuEntryInitList2 @ [0x0596,0x0619) — the unit-2 hoisted-key
/// twin (near 0x05e0 → 0x04c4).
pub fn menu_entry_init_list2<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    list: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let mut obj = MenuEntry::default();
    let r = m.sys.text_list_init(&mut obj, Some(list));
    menu_entry_init2(m, node, r, key); // near 0x05e0
    m.sys.entry_release(&mut obj, 2);
    // tally += 4 (dead local).
    node
}

/// GA0655 MenuEntryInitKey2 @ [0x0655,0x06d8) — the unit-2 key-alias
/// twin (near 0x06bf → 0x04c4; the dead middle param carries).
pub fn menu_entry_init_key2<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    dead: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let _ = dead;
    let mut obj = MenuEntry::default();
    let r = m.sys.text_list_init(&mut obj, Some(key));
    menu_entry_init2(m, node, r, key); // near 0x06bf
    m.sys.entry_release(&mut obj, 2);
    // tally += 4 (dead local).
    node
}

/// GD0E90 MenuEntryInit3 @ [0x0e90,0x0f26) — the unit-3 Z1 (the trio is
/// byte-identical to GA0048/GA04C4; registration cells s27:0x0e48).
pub fn menu_entry_init3<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    src: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let mut obj = MenuEntry::default();
    m.sys.entry_init10_ctor(&mut obj, src); // 0x0eb2
    let r0 = m.sys.entry_query(&obj, key); // 0x0ed5
    m.sys.entry_init10(node, r0); // 0x0ee5
    m.sys.entry_release(&mut obj, 2); // 0x0f01
    // tally += 4 @ 0x0f0e (dead local).
    node
}

/// GD0F62 MenuEntryInitList3 @ [0x0f62,0x0fe5) — the unit-3 hoisted-key
/// twin (near 0x0fa6 → 0x0e90).
pub fn menu_entry_init_list3<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    list: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let mut obj = MenuEntry::default();
    let r = m.sys.text_list_init(&mut obj, Some(list)); // 0x0f96
    menu_entry_init3(m, node, r, key); // near 0x0fa6
    m.sys.entry_release(&mut obj, 2); // 0x0fb7-0x0fc5
    // tally += 4 @ 0x0fcd (dead local).
    node
}

/// GD1021 MenuEntryInitKey3 @ [0x1021,0x10a4) — the unit-3 key-alias
/// twin (near 0x1065 → 0x0e90).
pub fn menu_entry_init_key3<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    dead: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let _ = dead;
    let mut obj = MenuEntry::default();
    let r = m.sys.text_list_init(&mut obj, Some(key)); // 0x104f
    menu_entry_init3(m, node, r, key); // near 0x1065
    m.sys.entry_release(&mut obj, 2);
    // tally += 4 (dead local).
    node
}

/// MEI1380B MenuEntryInit (Z1) @ [0x1380,0x1416) — the Z-run's first
/// member. The target's state ladder {6,0xe,0x16,0xe} at [bp-0x24] is
/// tracked-construction bookkeeping (the open cell the render cites);
/// the +4 tally IS rendered (dead local). MEI1380.CPP is the census
/// monolith, MEI1380A/B the cutover split — same law, one port.
pub fn menu_entry_init<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    src: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let mut obj = MenuEntry::default(); // obj = MenuEntry(src) @ 0x13ad
    m.sys.entry_init10_ctor(&mut obj, src);
    let r0 = m.sys.entry_query(&obj, key); // 0x13c5
    m.sys.entry_init10(node, r0); // 0x13d5
    m.sys.entry_release(&mut obj, 2); // 0x13e8-0x13f1 (r preserved)
    // tally += 4 @ 0x13fe-0x1405 (dead local).
    node // r = node (0x13dd-0x13e0 dx:ax)
}

/// MEI1380B MenuEntryInitList (Z2) @ [0x1452,0x14d5) — the LIST
/// wrapper, ONE chained expression (ROUND-5 law 4: right-to-left
/// evaluation pushes key FIRST, hoisted into TextListInit's push block
/// 0x1474-0x147d; add sp,8 cleans the 4 real words, the key pair stays
/// for the near call 0x1495 → Z1, add sp,0xc @ 0x1499).
pub fn menu_entry_init_list<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    list: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let mut obj = MenuEntry::default(); // the raw 0x10 block (empty-inline ctor)
    let r = m.sys.text_list_init(&mut obj, Some(list)); // 0x1485
    menu_entry_init(m, node, r, key); // near 0x1495
    m.sys.entry_release(&mut obj, 2); // 0x14a6-class
    // tally += 4 @ 0x14bd (dead local).
    node
}

/// MEI1380B MenuEntryInitWrap (Z3) @ [0x1511,0x1594) — the MEMBER
/// wrapper: obj = MenuEntry(key) (the ctor call 0x153e — the ctor runs
/// off KEY), MenuEntryInit(node, list, &obj) NEAR 0x1554 with &obj
/// COMMONED from the ctor's dx:ax return (0x1546-0x1547 — the port
/// carries the frame-slot far value [bp-0x12], ROUND-5 law 5), then the
/// release retires obj's obligation.
pub fn menu_entry_init_wrap<H: CoreSys>(
    m: &mut Machine<H>,
    node: FarPtr,
    list: FarPtr,
    key: FarPtr,
) -> FarPtr {
    let mut obj = MenuEntry::default();
    m.sys.entry_init10_ctor(&mut obj, key); // 0x153e — obj = MenuEntry(key)
    menu_entry_init(m, node, list, bp_slot(0x12)); // near 0x1554 — &obj (dx:ax)
    m.sys.entry_release(&mut obj, 2); // the wrap's own release
    // tally += 4 @ 0x157c (dead local).
    node
}

// ---------------------------------------------------------------------------
// The clone/build/format family (GB0871 / GB0982 / GB0AFA).
// ---------------------------------------------------------------------------

/// GB0871 MenuEntryDup @ [0x0871,0x091c) — the clone factory (the TU-
/// mate FromItem via the NEAR call 0x08bb). The null-src arm: alloc
/// 0x4a → FromItem(fresh, node) → the ONLY sub-constant tally in the
/// band `sub dword ss:[0x10],0xe` (0x08c1, −14; the FromItem ctor's
/// own +1 rides first — the net −13); the BRANCHLESS merge 0x08cf-
/// 0x08e1: the merge slot takes the alloc arm first, the 66-form src
/// load OVERWRITES it when src is non-null. MenuAssign9(node, r);
/// r->[0x48] = node->[0x48] (the w48 copy 0x08f9-0x0906).
pub fn menu_entry_dup<H: CoreSys>(
    m: &mut Machine<H>,
    node: Far,
    src: Option<Far>,
) -> Option<Far> {
    let mut fresh: Option<Far> = None;
    if src.is_none() {
        fresh = match m.heap.alloc(SZ_MENU_NODE) {
            None => None,
            Some(h) => {
                m.heap.put(h, Obj::MenuNode(Box::default()));
                Some(h)
            }
        };
        if fresh.is_some() {
            // state 0xe @ 0x08a9 (the EH ladder cell — bookkeeping);
            // the FromItem near call (its `done:` arm bumps +1):
            let _ = menu_entry_from_item(m, fresh, node); // near 0x08bb
            m.inst_count -= 14; // 66 36 83 2e 10 00 0e @ 0x08c1
                                // state 6 @ 0x08c8
        }
    }
    // The branchless merge (0x08cf-0x08e1): fresh parked first, the
    // 66-mov of src overwrites when src != NULL.
    let r: Option<Far> = if src.is_some() { src } else { fresh };
    m.sys.menu_assign9(far_ptr(node), r.map(far_ptr).unwrap_or(FarPtr::NULL)); // 0x08f1
    let w = match m.heap.menunode(node) {
        Some(n) => n.w48,
        None => 0,
    };
    match r {
        Some(h) => {
            if let Some(n) = m.heap.menunode_mut(h) {
                n.w48 = w;
            }
        }
        None => {
            // r == 0: UNREACHABLE in the C (round 83, 0x0871-0x090d):
            // the null arm exits at 0x08a7 (`je 0x5e` → the 0x08cf
            // return) BEFORE the 0x0903 `mov es:[bx+0x48], ax` store —
            // the 0x0000:0x0048 landing the render implied never
            // happens; the port keeps the no-op arm for the alloc-fail
            // path symmetry.
        }
    }
    r // return r (0x0907/0x090a; the park tail 0x090d is the EH cell)
}

/// GB0982 MenuEntryBuild @ [0x0982,0x0ab2) — the FOUR-construction
/// compose (frame 0x62; the newest-first release unwind is the C++
/// scope law). got = EntryBoundedGet(p2->thing, p2->w48) (the w48 read
/// FIRST @ 0x09a2 — the deepest push). The four chained constructions
/// ride ONE shared push block (the -O argument-block chaining — the
/// FLAG open cell; the staged render is the flattened equivalent, the
/// acceptance pins the near targets/add-sp cells, not the source
/// nesting): near 0x09fd → init2, 0x0a0e → key2, 0x0a1e/0x0a2e → init2
/// (all add sp,0xc, `0e e8`). Releases obj3/obj2/obj (0x0a34-0x0a5e),
/// EntryInit10(node, &obj4) @ 0x0a71, r = node, release obj4, tally +=
/// 4 (dead).
pub fn menu_entry_build<H: CoreSys>(
    m: &mut Machine<H>,
    node: Far,
    p2: FarPtr,
    w: u16,
) -> FarPtr {
    let _ = w; // rides the chained shared push block (the FLAG cell)
    let np = far_ptr(node);
    let w48 = m.sys.read_word_field(p2, 0x48); // 0x09a2 (first pushed = deepest)
    let thing = FarPtr(m.sys.read_dword_field(p2, 0x44)); // 0x09a9/0x09ad
    let _got = m.sys.entry_bounded_get(thing, w48); // 0x09b1 → [bp-0x64/-0x62]
    let mut obj = MenuEntry::default(); // [bp-0x12]
    let mut obj2 = MenuEntry::default(); // [bp-0x22]
    let mut obj3 = MenuEntry::default(); // [bp-0x32]
    let mut obj4 = MenuEntry::default(); // [bp-0x42]
    // The near calls ride the chained block; the staged src/key:
    menu_entry_init2(m, bp_slot(0x12), bp_slot(0x12), p2); // near 0x09fd (&obj, …, p2)
    menu_entry_init_key2(m, bp_slot(0x22), bp_slot(0x12), bp_slot(0x12)); // near 0x0a0e
    menu_entry_init2(m, bp_slot(0x32), bp_slot(0x22), bp_slot(0x22)); // near 0x0a1e
    menu_entry_init2(m, bp_slot(0x42), bp_slot(0x32), bp_slot(0x32)); // near 0x0a2e
    m.sys.entry_release(&mut obj3, 2); // 0x0a34-0x0a40
    m.sys.entry_release(&mut obj2, 2); // 0x0a43-0x0a4f
    m.sys.entry_release(&mut obj, 2); // 0x0a52-0x0a5e
    m.sys.entry_init10_local(np, &obj4); // 0x0a71 (node, &obj4)
    m.sys.entry_release(&mut obj4, 2); // 0x0a84-0x0a92
    // tally += 4 @ 0x0a9a/0x0a9e (dead local, the word add/adc pair).
    np // r = node (0x0a79/0x0a7c)
}

/// GB0AFA MenuEntryFormat @ [0x0afa,0x0be1) — the format-label init
/// (frame 0xb2). FormatLabel(&buf, ds:0x1f76, 4, **src→+0x44→+0x15 (the
/// DOUBLE-les deref 0x0b1e-0x0b25), src->[0x48]) @ 0x0b35 (add sp,0xe);
/// == −1: ErrBox1(&err, FAR_8_1BF3, 0,0,0,5, 0L) @ 0x0b5d (add sp,4 —
/// the rest feeds the shared block) THEN ErrBox2(FAR_8_1BBF, &err) @
/// 0x0b70 (add sp,0x1a — the 13-word shared block). TextListInit(&obj,
/// &buf) @ 0x0b8d, EntryInit10(node, &obj) @ 0x0ba0, release, tally +=
/// 4 (dead).
pub fn menu_entry_format<H: CoreSys>(m: &mut Machine<H>, node: Far, src: FarPtr) -> FarPtr {
    let np = far_ptr(node);
    let mut buf: LabelBuf = [0; 0xb4]; // [bp-0xb4]
    let w48 = m.sys.read_word_field(src, 0x48); // 0x0b1a
    let thing = FarPtr(m.sys.read_dword_field(src, 0x44)); // 0x0b1e-0x0b21 (double les)
    let w15 = m.sys.read_word_field(thing, 0x15); // 0x0b25
    let fh = m.sys.format_label(&mut buf, STR_1F76, 4, w15, w48); // 0x0b35
    if fh == -1 {
        let mut err: u16 = 0; // [bp-0x34]
        m.sys.err_box1(&mut err, FAR_8_1BF3, 0, 0, 0, 5, 0); // 0x0b5d, add sp,4
        m.sys.err_box2(FAR_8_1BBF, &mut err); // 0x0b70, add sp,0x1a
    }
    let mut obj = MenuEntry::default(); // [bp-0x12]
    m.sys.text_list_init(&mut obj, Some(bp_slot(0xb4))); // 0x0b8d (&buf)
    m.sys.entry_init10_local(np, &obj); // 0x0ba0 (node, &obj)
    m.sys.entry_release(&mut obj, 2); // 0x0bb3-0x0bc1
    // tally += 4 @ 0x0bc9/0x0bcd (dead local).
    np // r = node (0x0ba8/0x0bab)
}

// ---------------------------------------------------------------------------
// The GA025C pose-class family (the 0x26 node, stamp seg27:0x0467).
// ---------------------------------------------------------------------------

/// GA025C PoseCreate @ [0x025c,0x036c) — alloc 0x26 (null falls
/// THROUGH to the tally — 0f 84 d2 00 → 0x035c, no early return);
/// PoseInit7(node, kind, 1, 2, -1) 0x0299; the 0x0467 stamp (method-
/// word-first, 0x02a1-0x02ad); TextListInit(node+0x16, 0L) 0x02bc;
/// +6 = 0xe, +8 = 0xd; ListAppendStr(node+0x16, ds:0x1e5c); the flag
/// ladder bit0→1e7d, bit2→1eb5, bit1→1efc, bit3→1f52 (the bit order
/// 1,4,2,8 — as decoded); `done:` inc — incremented on the NULL path
/// TOO.
pub fn pose_create<H: CoreSys>(
    m: &mut Machine<H>,
    node: Option<Far>,
    kind: u16,
    flags: u16,
) -> Option<Far> {
    let slot = match node {
        Some(h) => Some(h),
        None => match m.heap.alloc(SZ_POSE26) {
            None => None,
            Some(h) => {
                m.heap.put(h, Obj::Pose26(Box::default()));
                Some(h)
            }
        },
    };
    if let Some(h) = slot {
        let np = far_ptr(h);
        m.sys.pose_init7(np, kind, 1, 2, -1); // 0x0299 (add sp,0xc)
        if let Some(p) = m.heap.pose26_mut(h) {
            p.method_off = 0; // 0x02a4 (+2, the OFF fixup 0x02a8)
            p.tag = POSE26_TAG; // 0x02aa (mov es:[bx],0x467)
            p.w6 = 0xe; // 0x02c4-0x02ca
            p.w8 = 0xd; // 0x02cd-0x02d3
        }
        m.sys.text_list_init_far(np.add_word(0x16), None); // 0x02bc (node+0x16, 0L)
        m.sys.list_append_str(np.add_word(0x16), STR_1E5C); // 0x02e4
        if flags & 1 != 0 {
            m.sys.list_append_str(np.add_word(0x16), STR_1E7D); // 0x0300
        }
        if flags & 4 != 0 {
            m.sys.list_append_str(np.add_word(0x16), STR_1EB5); // 0x031c
        }
        if flags & 2 != 0 {
            m.sys.list_append_str(np.add_word(0x16), STR_1EFC); // 0x0328
        }
        if flags & 8 != 0 {
            m.sys.list_append_str(np.add_word(0x16), STR_1F52); // 0x0344
        }
    }
    m.inst_count += 1; // 66 36 ff 06 @ 0x035c (the 386 dword form — the coexistence note)
    slot
}

/// GA036C PoseDestroy @ [0x036c,0x03d9) — the create's mirror:
/// `dec dword ss:[0x10]` FIRST (0x0381, before the null test); the SAME
/// stamp re-written (the kill-marker, byte-identical cells);
/// EntryRelease(node+0x16, 2) 0x03a8 (add sp,6); PoseCleanup7(node, 0)
/// 0x03b8; si&1 → FarFree. Returns node (the C render).
pub fn pose_destroy<H: CoreSys>(m: &mut Machine<H>, node: Option<Far>, flags: u16) -> Option<Far> {
    m.inst_count -= 1; // 66 36 ff 0e @ 0x0381
    if let Some(h) = node {
        let np = far_ptr(h);
        if let Some(p) = m.heap.pose26_mut(h) {
            p.method_off = 0; // 0x0394 (+2, fixup 0x0395)
            p.tag = POSE26_TAG; // 0x0397 (the re-stamp)
        }
        m.sys.entry_release_far(np.add_word(0x16), 2); // 0x039c-0x03ad
        m.sys.pose_cleanup7(np, 0); // 0x03b0-0x03bd
        if flags & 1 != 0 {
            m.heap.free(h); // 0x03c0-0x03d1
        }
    }
    node
}

/// GA03D9 PoseReset1 @ [0x03d9,0x042f) (the method table's [3]) —
/// PoseField7(node, 0xa, node+0x16) 0x0400 (add sp,0xa); PoseMode7
/// (node, 1, 0) 0x040e; PoseMode7(node, 3, 0) 0x0420; return 1.
pub fn pose_reset1<H: CoreSys>(m: &mut Machine<H>, node: FarPtr) -> u16 {
    m.sys.pose_field7(node, 0xa, node.add_word(0x16)); // 0x03ea-0x0401
    m.sys.pose_mode7(node, 1, 0); // 0x0404-0x0413
    m.sys.pose_mode7(node, 3, 0); // 0x0416-0x0425
    1 // mov ax,1 @ 0x0428
}

/// GA042F PoseQuery99 @ [0x042f,0x044a) (the table's [4]) — the dead
/// compare + `74 00` empty-if (0x0444: the branch target IS the next
/// instruction; BCC emits it only from a source-side empty statement —
/// do NOT invent a body).
pub fn pose_query99(_node: FarPtr, _a: u16, _b: u16, c: u16) {
    // cmp word, 0x63 @ 0x043f; je → 0x0444 == the next instruction:
    // the `74 00` empty-if. The compare is the only observable.
    let _ = c == 0x63;
}

/// GA044A PoseNoop @ [0x044a,0x045f) (the table's [6]) — the 21-B empty
/// function.
pub fn pose_noop() {}

// ---------------------------------------------------------------------------
// The Z-unit pose-record family (GD10A4; the MEI1380A split re-renders
// the seven verbatim — one port, both cites).
// ---------------------------------------------------------------------------

/// GD10A4 PoseRecCreate @ [0x10a4,0x1105) — alloc 0x20 (null → the
/// tally fall-through); PoseInit7b(node) 0x10d7; the 0x1327 stamp
/// (method-first, 0x10de-0x10e7); node->[0x1e] = 0xffff (0x10ec);
/// `done:` tally++ (every path).
pub fn pose_rec_create<H: CoreSys>(m: &mut Machine<H>, node: Option<Far>) -> Option<Far> {
    let slot = match node {
        Some(h) => Some(h),
        None => match m.heap.alloc(SZ_POSE_REC) {
            None => None,
            Some(h) => {
                m.heap.put(h, Obj::PoseRec(Box::default()));
                Some(h)
            }
        },
    };
    if let Some(h) = slot {
        m.sys.pose_init7b(far_ptr(h)); // 0x10d0-0x10db (add sp,4)
        if let Some(p) = m.heap.poserec_mut(h) {
            p.method_off = 0; // 0x10e1 (+2, the OFF fixup 0x10e5)
            p.tag = ZUNIT_TAG; // 0x10e7 (mov es:[bx],0x1327)
            p.w1e = 0xffff; // 0x10ec-0x10f2
        }
    }
    m.inst_count += 1; // 66 36 ff 06 @ 0x10f5
    slot
}

/// GD1105 PoseRecDestroy @ [0x1105,0x115e) — tally −1 FIRST (0x111a);
/// the 0x1327 re-stamp (0x1127-0x1133); PoseCleanup7b(node, 0) 0x113e;
/// si&1 → FarFree.
pub fn pose_rec_destroy<H: CoreSys>(m: &mut Machine<H>, node: Option<Far>, flags: u16) {
    m.inst_count -= 1; // 0x111a
    if let Some(h) = node {
        if let Some(p) = m.heap.poserec_mut(h) {
            p.method_off = 0;
            p.tag = ZUNIT_TAG; // the re-stamp 0x1127-0x1133
        }
        m.sys.pose_cleanup7b(far_ptr(h), 0); // 0x1135-0x1142
        if flags & 1 != 0 {
            m.heap.free(h); // 0x1145-0x1156
        }
    }
}

/// GD115E PoseRecSetup @ [0x115e,0x120c) (the table's [3]) — node->[8]
/// = w (0x1176, BEFORE the set); PoseSet7(node, w, v, 0) 0x1187 (the
/// 66-form dword push); PoseGet7 TWICE (the first discarded 0x1196,
/// the second stored to +0x1e 0x11ab); ListAppendStr(node+0xe,
/// PosePair7(node)) 0x11cc; the 100-check: rem = SIGNED node->[8] % 100
/// (`cdq; idiv 0x64` 0x11de), expect = node->[0x1e] − 1, mismatch →
/// Warn29(ds:0x1f94) and CONTINUE (the target falls into PoseDone7
/// either way — the FLAG semantic).
pub fn pose_rec_setup<H: CoreSys>(m: &mut Machine<H>, node: Far, w: u16, v: i32) {
    if let Some(p) = m.heap.poserec_mut(node) {
        p.w8 = w; // 0x1176 (mov es:[bx+8],si)
    }
    let np = far_ptr(node);
    m.sys.pose_set7(np, w, v, 0); // 0x1187 (add sp,0xc)
    m.sys.pose_get7(np); // 0x1196 — the DISCARDED first call
    let g = m.sys.pose_get7(np); // 0x11a3 — kept
    if let Some(p) = m.heap.poserec_mut(node) {
        p.w1e = g; // 0x11ab
    }
    let pair = m.sys.pose_pair7(np); // 0x11b9 (dx:ax)
    m.sys.list_append_str_long(np.add_word(0xe), pair); // 0x11cc (add sp,8)
    // The re-reads (the C loads node->[8] / node->[0x1e] AFTER the
    // externs — the host may have moved them).
    let (w8, w1e) = match m.heap.poserec_mut(node) {
        Some(p) => (p.w8, p.w1e),
        None => (0, 0),
    };
    let rem = ((w8 as i16 as i32) % 100) as u16; // cdq;idiv @ 0x11db — SIGNED
    let expect = w1e.wrapping_sub(1); // dec ax @ 0x11e8
    if rem != expect {
        m.sys.warn29(STR_1F94); // 0x01ed-0x01f6
    }
    m.sys.pose_done7(np); // 0x01f9-0x0204
}

/// GD120C PoseRecNoop @ [0x120c,0x1221) (the table's [4]) — the 21-B
/// empty twin of GA044A.
pub fn pose_rec_noop() {}

/// GD1221 PoseRecGetMinus1 @ [0x1221,0x123c) (the table's [5]) —
/// `mov dx,0xffff; mov ax,0xffff` (BOTH literals, no fixups): returns
/// −1L.
pub fn pose_rec_get_minus1() -> i32 {
    -1
}

/// GD123C PoseRecCount @ [0x123c,0x12ae) — the loop-bottom-test walk
/// (jmp 0x1294 first): for i = 0; (LONG)(int)i < G_ARRAY's dword count
/// at +4 (RE-READ per test — les ds-absolute 0x1298); each iteration:
/// item = RefArrayFetch(G_ARRAY, movsx(i)) 0x126c; last =
/// RefArrayCall727(G_VTB1, 8, item) 0x1289 (di = ax — the LAST result
/// wins, the FLAG idiom); i++ rides si (u16). Returns last.
pub fn pose_rec_count<H: CoreSys>(m: &mut Machine<H>) -> u16 {
    let mut last: u16 = 0; // di (the double zero-init 0x1250/0x1254)
    let mut i: u16 = 0; // si
    while (i as i16 as i32 as u32) < m.sys.read_dword_field(m.g_array, 4) {
        let item = m.sys.ref_array_fetch(m.g_array, i as i16 as i32); // movsx eax,si
        last = m.sys.ref_array_call727(m.g_vtb1, 8, item);
        i = i.wrapping_add(1); // inc si
    }
    last // mov ax,di @ 0x12a3
}

/// GD12AE PoseRecDrop8 @ [0x12ae,0x12da) — RefArrayDrop7(G_VTB1, 0, 8,
/// w) (the target pushes (0, 8, w, vtbl); the extern spells the
/// marshal — verbatim, the FLAG is byte-pinned at 0x12bf..0x12d3).
pub fn pose_rec_drop8<H: CoreSys>(m: &mut Machine<H>, w: u16) {
    let v = m.g_vtb1;
    m.sys.ref_array_drop7(v, 0, 8, w); // 0x12ce, add sp,0xa
}

/// MID12DA MenuId @ [0x12da,0x131f) — the menu-id formula:
/// (SIGNED-word@+8 / 100) * 1000 + (word@+0x1e) * 100 + 6 — the signed
/// div (`cdq; idiv`, the 16-bit loads PROVEN: the bytes win vs the
/// decomp's 32-bit render), the *1000 / *100 / +6 all 16-bit (imul
/// 0x3e8, imul 0x64, a word add); the return is a WORD. The spilled
/// quotient/result ride word locals ([bp-4]/[bp-6]) — the ROUND-1 FIX.
pub fn menu_id<H: CoreSys>(m: &mut Machine<H>, node: Far) -> u16 {
    let (w8, w1e) = match m.heap.menunode(node) {
        Some(n) => (n.w8(), n.w1e()),
        None => (0, 0),
    };
    let div = (w8 as i16).wrapping_div(100); // SHORT div (0x12ef-0x12f7)
    let _id = div; // [bp-4] spill
    (div as u16)
        .wrapping_mul(1000)
        .wrapping_add(w1e.wrapping_mul(100))
        .wrapping_add(6) // [bp-6] spill; WORD return
}

// ---------------------------------------------------------------------------
// The popup pose-node family (PSC1594 / PSR1698 / PSD1706 / GE160C).
// ---------------------------------------------------------------------------

/// PSC1594 PoseCtor @ [0x1594,0x160c) — the pose-node constructor
/// (0x2b): alloc-when-null with the param-store-back (the target
/// stores the fresh node into the param slots and tests dx:ax —
/// `or ax,dx; je done`), BaseInit, the 0x1e37 stamp (METHOD-FIRST:
/// 0x1e47-cell then 0x1e37, the bytes at 0x15d1/0x15d7 — the
/// DISCREPANCY verdict), ListCtor(node+5) (the compute-then-push
/// far-pointer form 0x15dc-0x15e5), PoseReset (the far call to
/// 0x1698 — intra-segment, NOT the near form: the GE160C TU evidence),
/// `done:` tally++.
pub fn pose_ctor<H: CoreSys>(m: &mut Machine<H>, node: Option<Far>) -> Option<Far> {
    let slot = match node {
        Some(h) => Some(h),
        None => match m.heap.alloc(SZ_POSE_NODE) {
            None => None,
            Some(h) => {
                m.heap.put(h, Obj::PoseNode(Box::default()));
                Some(h)
            }
        },
    };
    if let Some(h) = slot {
        let np = far_ptr(h);
        m.sys.base_init(np); // 0x15c8 (add sp,4)
        if let Some(p) = m.heap.posenode_mut(h) {
            p.method_off = 0; // 0x15d1 (stored raw 0, the NE additive fixup)
            p.tag = POSE_TAG; // 0x15d7 (mov es:[bx],0x1e37) — METHOD-FIRST
        }
        m.sys.list_ctor(np.add_word(5)); // 0x15e5 (node+5, one far arg)
        if let Some(p) = m.heap.posenode_mut(h) {
            pose_reset(p); // the far call 0x166c → PSR1698
        }
    }
    m.inst_count += 1; // inc dword ss:[0x10] (the F-class cell)
    slot
}

/// PSR1698 PoseReset @ [0x1698,0x1706) — clears the node for reuse.
/// STORE ORDER per the bytes: dword +0x15, byte +0x04, word +0x21,
/// dword +0x23, dword +0x27, then words +0x19/+0x1b/+0x1d/+0x1f.
pub fn pose_reset(node: &mut PoseNode) {
    node.popup_id = FarPtr::NULL; // dword +0x15 (popupId+popupSeg)
    node.mode = 1; // byte +0x04
    node.selection = 0; // word +0x21
    node.cb = FarPtr::NULL; // dword +0x23
    node.arg = FarPtr::NULL; // dword +0x27
    node.labels = [0, 0, 0, 0]; // words +0x19/+0x1b/+0x1d/+0x1f
}

/// PSD1706 PoseDtor @ [0x1706,0x17a3) — the destructor: tally −1 FIRST
/// (the mode rides si, assigned before the dec — the target's
/// register-local); the 0x1e37 stamp re-written (method-first);
/// MenuCreateDrain (the FUN_10d0_1968 far call — the call after the tag
/// stores, NOT PoseReset); the committed popup DISPOSED through the
/// API table GATED on popupId != 0:0; ListDtor(node+5, 2) (the
/// push-2-then-far-pointer form); ListFinalize(node, 0); m&1 →
/// FarFree.
pub fn pose_dtor<H: CoreSys>(m: &mut Machine<H>, node: Option<Far>, mode: u16) {
    let m0 = mode; // the si-cache (push si; mov si,[bp+0xa])
    m.inst_count -= 1; // dec dword ss:[0x10] — the direct near-cast
    if let Some(h) = node {
        let np = far_ptr(h);
        if let Some(p) = m.heap.posenode_mut(h) {
            p.method_off = 0; // 0x172b (+2, the NE additive fixup)
            p.tag = POSE_TAG; // 0x1731 — METHOD-FIRST re-stamp
        }
        menu_create_drain(m, h); // 0x173? → MenuCreateDrain (FUN_10d0_1968)
        let pop = match m.heap.posenode(h) {
            Some(p) => p.popup_id,
            None => FarPtr::NULL,
        };
        if !pop.is_null() {
            m.sys.apiv_dispose(pop); // the gated Dispose
        }
        m.sys.list_dtor(np.add_word(5), 2); // 0x1766-0x1771
        m.sys.list_finalize(np, 0); // 0x177a-0x177f
        if m0 & 1 != 0 {
            m.heap.free(h); // 0x1790-0x1793
        }
    }
}

/// GE160C PoseCreateE @ [0x160c,0x1698) — the G27E factory (the
/// drafted atlas's unnamed factory; BOTH sibling calls FAR — PoseReset
/// 0x166c, MenuAppendAll 0x1680, the explicit-segment fixups — the
/// positive same-TU evidence inverted, this file is its own TU):
/// alloc 0x2b (null → the tally fall-through 0x1636); BaseInit; the
/// 0x1e37 stamp (0x1649-0x164f, the imm + the OFF fixup); ListOpen28
/// (node+5) @ 0x165e (the same seg28:0x02e2 function ListCtor spells);
/// PoseReset 0x166c; MenuAppendAll(node, a, b) 0x1680 — the two WORD
/// args ARE the far-pointer src (the PSC1594 far-pointer law: the pair
/// packs off-then-seg); `done:` tally++.
pub fn pose_create_e<H: CoreSys>(
    m: &mut Machine<H>,
    node: Option<Far>,
    a: u16,
    b: u16,
) -> Option<Far> {
    let slot = match node {
        Some(h) => Some(h),
        None => match m.heap.alloc(SZ_POSE_NODE) {
            None => None,
            Some(h) => {
                m.heap.put(h, Obj::PoseNode(Box::default()));
                Some(h)
            }
        },
    };
    if let Some(h) = slot {
        let np = far_ptr(h);
        m.sys.base_init(np); // 0x1638-0x1643
        if let Some(p) = m.heap.posenode_mut(h) {
            p.method_off = 0; // 0x1649 (+2, the OFF fixup 0x164d)
            p.tag = POSE_TAG; // 0x164f (mov es:[bx],0x1e37)
        }
        m.sys.list_ctor(np.add_word(5)); // 0x165e (ListOpen28, add sp,4)
        if let Some(p) = m.heap.posenode_mut(h) {
            pose_reset(p); // 0x166c (far)
        }
        // The (a,b) word pair = the far-pointer src (off low — the
        // 4-word add sp,8 block pushes [bp+0xc] then [bp+0xa]).
        menu_append_all(m, h, pack_fp(a, b)); // 0x1680 (far, 4 words)
    }
    m.inst_count += 1; // 66 36 ff 06 @ 0x1688 (the null path falls through)
    slot
}

// ---------------------------------------------------------------------------
// The append/drain/latch/commit machinery (MAA17C7 / MA18B2 / MCD1968 /
// MTL1A18 / MM1A68 / POP1AE2 / MO1C36 / FS1C99 / MF1CE0 / SC1D7B /
// GF1DA8 / GF1DCB).
// ---------------------------------------------------------------------------

/// MAA17C7 MenuAppendAll @ [0x17c7,0x188e) (zone B, own TU) — append
/// EVERY entry of the source RefArrayBase (count read at src+4,
/// UNSIGNED `ja` test, re-read per iteration 0x1870-0x187c) as a freshly
/// constructed MenuEntry: the NEW expression's byte order is alloc-
/// first (push 0x10; lcall FarAlloc @ 0x17ef), the null test (or ax,dx;
/// je → the join — the null path SKIPS the ctor and the arm, the
/// append runs with a NULL entry), ARM 0xe, then the fetch
/// (`RefArrayFetchAt(src, ix = i)` — the copy rides the new's ARGUMENT
/// evaluation, ROUND-5 law (a)), the ctor EntryInit10(fresh, fetch)
/// @ 0x182a, the live count −4 INSIDE the armed region @ 0x1832 (the
/// MA18B2 §5 risk-1 position, CONFIRMED), DISARM 6; the append's entry
/// words ride the compiler's copy slots (the e1/e2 chain — values, the
/// port hands fresh directly, ROUND-5 law (b) decoded); RefArrayAppend
/// (node+5, fresh) @ 0x1864 (the compute-then-push seg-LAST order);
/// i++ (the LONG local).
pub fn menu_append_all<H: CoreSys>(m: &mut Machine<H>, node: Far, src: FarPtr) {
    let mut i: u32 = 0; // i = 0 (the LONG local [bp-0x28], the 0x17e4 store)
    loop {
        let n = m.sys.read_dword_field(src, 4); // 0x1870-0x187c (re-read, unsigned)
        if i >= n {
            break;
        }
        // fresh = new MenuEntry(RefArrayFetchAt(src, ix = i)):
        let fresh = match m.heap.alloc(SZ_MENU_ENTRY) {
            None => None,
            Some(h) => {
                m.heap.put(h, Obj::MenuEntry16(MenuEntry::default()));
                Some(h)
            }
        };
        if let Some(h) = fresh {
            let f = far_ptr(h);
            let fetched = m.sys.ref_array_fetch_at(src, i as i32); // 0x181a (ix = i)
            m.sys.entry_ctor_new(f, fetched); // 0x182a (add sp,8)
            m.inst_count -= 4; // 66 36 83 2e 10 00 04 @ 0x1832 (in-arm)
        }
        // RefArrayAppend(node+5, fresh) — the null fresh pushes 0:0:
        m.sys.ref_array_append(
            far_ptr(node).add_word(5),
            fresh.map(far_ptr).unwrap_or(FarPtr::NULL),
        ); // 0x1864 (add sp,8)
        i = i.wrapping_add(1); // inc dword [bp-0x28] @ 0x186c
    }
}

/// MA18B2 MenuAppend @ [0x18b2,0x1944) — the single append: the new
/// expression allocates 0x10 (push 0x10 @ 0x18cf), constructs when
/// non-null, the live count −4 (the target: inside the armed region
/// @ 0x18fc; the render pins it on the non-null arm — `if ((fresh =
/// new MenuEntry(entry)) != NULL) tally -= 4`), RefArrayAppend(node+5,
/// fresh) through the copy slots (the null fresh rides 0:0). The
/// [bp-0x24]→ss:[0x14] park is compiler-emitted (no source statement).
pub fn menu_append<H: CoreSys>(m: &mut Machine<H>, node: Far, entry: FarPtr) {
    let fresh = match m.heap.alloc(SZ_MENU_ENTRY) {
        None => None,
        Some(h) => {
            m.heap.put(h, Obj::MenuEntry16(MenuEntry::default()));
            Some(h)
        }
    };
    if let Some(h) = fresh {
        m.sys.entry_ctor_new(far_ptr(h), entry); // the ctor @ 0x18e8
        m.inst_count -= 4; // sub dword ss:[0x10],4 @ 0x18fc
    }
    m.sys.ref_array_append(
        far_ptr(node).add_word(5),
        fresh.map(far_ptr).unwrap_or(FarPtr::NULL),
    ); // 0x190a-0x1933
}

/// MCD1968 MenuCreateDrain @ [0x1968,0x1a18) — the drain: WHILE the
/// interior count at +9 is non-zero (re-read per test — the tail's
/// `c4 5e 06 / 66 26 83 7f 09 00` loop bottom test): e2 =
/// RefArrayRemoveAt(node+5, 0L) @ 0x19a0; when an entry comes back:
/// TallyFree(entry, 0) @ 0x19b1, its WORD return zero-extended INTO
/// the live count (0x19c1/0x19c5); `delete e2` — the deleting dtor
/// through vtable slot 0 (push 3, the armed 0xe/6 region 0x19cb/0x19e4).
/// Finally node->selection (+0x21) = 0.
pub fn menu_create_drain<H: CoreSys>(m: &mut Machine<H>, node: Far) {
    loop {
        let count = match m.heap.posenode(node) {
            Some(p) => p.count,
            None => 0,
        };
        if count == 0 {
            break;
        }
        let e = match m.heap.posenode_mut(node) {
            Some(p) => m.sys.ref_array_remove_at(p, 0), // 0x19a0
            None => FarPtr(0),
        };
        if !e.is_null() {
            let t = m.sys.tally_free(e, 0); // 0x19b1 (add sp,6)
            m.inst_count += t as i32; // movzx eax, ax; add ss:[0x10]
            m.sys.delete_entry(e); // 0x19cb-0x19e4 (slot 0, flag 3)
        }
    }
    if let Some(p) = m.heap.posenode_mut(node) {
        p.selection = 0; // 26 c7 47 21 00 00 @ the tail
    }
}

/// MTL1A18 SetLabels @ [0x1a18,0x1a68) — copy the four far words into
/// the label block +0x19/+0x1b/+0x1d/+0x1f, IN ORDER (the bytes copy
/// es:[si], es:[bx+2], es:[bx+4], es:[bx+6] — the pilot matches).
pub fn set_labels<H: CoreSys>(m: &mut Machine<H>, node: Far, labels: &[u16; 4]) {
    if let Some(p) = m.heap.posenode_mut(node) {
        p.labels[0] = labels[0];
        p.labels[1] = labels[1];
        p.labels[2] = labels[2];
        p.labels[3] = labels[3];
    }
}

/// MM1A68 MenuMode @ [0x1a68,0x1ae2) — THE LATCH: gate popupId != 0:0;
/// TWO SEPARATE ifs (not else-if — the target keeps the redundant
/// `mode != 0` re-test at 0x1ab7): SHOW (+0x238) when mode != 0 &&
/// node->mode == 0; HIDE (+0x23c) when mode == 0 && node->mode != 0;
/// the mode byte (+4) is written LAST, from the param directly (no
/// spill, 0x1ad7-0x1ada). The 0x238 = SHOW / 0x23c = HIDE slot law
/// (the PopupCommit step-5 cross-check).
pub fn menu_mode<H: CoreSys>(m: &mut Machine<H>, node: Far, mode: u8) {
    let (pop, cur) = match m.heap.posenode(node) {
        Some(p) => (p.popup_id, p.mode),
        None => (FarPtr::NULL, 0),
    };
    if !pop.is_null() {
        if mode != 0 && cur == 0 {
            // the C: two separate ifs, the 0x1ab7 redundant re-test —
            // the conjunction is the same observable.
            m.sys.apiv_show(pop); // lcall es:[bx+0x238]
        }
        if mode == 0 && cur != 0 {
            m.sys.apiv_hide(pop); // lcall es:[bx+0x23c]
        }
    }
    if let Some(p) = m.heap.posenode_mut(node) {
        p.mode = mode; // mov al,[bp+0xa]; mov es:[bx+4],al
    }
}

/// POP1AE2 PopupCommit @ [0x1ae2,0x1c36) — the seven-step commit:
/// the gate labels[2] != 0 && labels[3] != 0 WRAPS THE WHOLE BODY (the
/// target's second test is `jne` INTO the body 0x1b06); step 2 dispose
/// the old popup (gated); step 3 Create(items = the label block +0x19,
/// extra 0, help = ds:0x1fb4, template = _ZUMEND (the NE pair =
/// seg27:0x1338), node, style 4) — the LONG return stored STRAIGHT into
/// the +0x15 member (the NEW-4 dx:ax law, no spill); step 4 the id
/// STILL null → ReportError(ds:0x1fb5) + early return; step 5 mode ==
/// 0 → Hide; step 6 for i = 0; (DWORD)count > (DWORD)i: the entry
/// fetch (node+5) + AddItem(popupId, ent->f8, ent->fa — ONE les reads
/// both fields, the item the (+0x08,+0x0a) word pair); step 7
/// CountCommit(popupId, selection + 1).
pub fn popup_commit<H: CoreSys>(m: &mut Machine<H>, node: Far) {
    let (l2, l3) = match m.heap.posenode(node) {
        Some(p) => (p.labels[2], p.labels[3]),
        None => (0, 0),
    };
    if l2 == 0 || l3 == 0 {
        return;
    }
    let np = far_ptr(node);
    let old = match m.heap.posenode(node) {
        Some(p) => p.popup_id,
        None => FarPtr::NULL,
    };
    if !old.is_null() {
        m.sys.apiv_dispose(old); // step 2
    }
    let created = m.sys.apiv_create(
        np.add_word(0x19), // items = the label block
        0,                  // the extra word
        STR_1FB4,           // help (the ds-push form)
        ZUMEND,             // template (the NE pair = seg27:0x1338)
        np,                 // node
        4,                  // style
    ); // step 3 (the 22-byte packet)
    if let Some(p) = m.heap.posenode_mut(node) {
        p.popup_id = created; // the straight dx:ax store (NEW-4)
    }
    if created.is_null() {
        m.sys.report_error(STR_1FB5); // step 4
        return; // the inline epilogue (NEW-2)
    }
    let mode = match m.heap.posenode(node) {
        Some(p) => p.mode,
        None => 1,
    };
    if mode == 0 {
        m.sys.apiv_hide(created); // step 5
    }
    let mut i: u32 = 0; // i (the LONG local)
    loop {
        let count = match m.heap.posenode(node) {
            Some(p) => p.count,
            None => 0,
        };
        if count <= i {
            break; // (DWORD)count > (DWORD)i
        }
        let ent = m.sys.ref_array_fetch(np.add_word(5), i as i32); // step 6
        let f8 = m.sys.read_word_field(ent, 8); // the one-les pair 0x1bdb
        let fa = m.sys.read_word_field(ent, 0xa);
        m.sys.apiv_add_item(created, pack_fp(f8, fa));
        i = i.wrapping_add(1);
    }
    let sel = match m.heap.posenode(node) {
        Some(p) => p.selection,
        None => 0,
    };
    m.sys.apiv_count_commit(created, sel.wrapping_add(1)); // step 7
}

/// MO1C36 MenuOpen @ [0x1c36,0x1c99) — select/open: bounds (DWORD)count
/// <= (DWORD)idx → `mov al,0; return` (the ROUND-1 FIX: a plain
/// char-width return, not the AH<<8 garbage); store +0x21 = idx; if
/// committed, CountCommit(popupId, selection + 1) (the 3-word block
/// 0x1c3c-0x1c4f: count FIRST, the id pair with ONE les); return 1.
/// The engine-side twin is HH16 10c0:082f (bounds + store +
/// LB_DELETESTRING).
pub fn menu_open<H: CoreSys>(m: &mut Machine<H>, node: Far, idx: u16) -> u8 {
    let count = match m.heap.posenode(node) {
        Some(p) => p.count,
        None => 0,
    };
    if count <= idx as u32 {
        // (DWORD)count <= (DWORD)idx — the WORD param zero-extends.
        return 0; // mov al,0 (the inline epilogue 0x1c43-0x1c49)
    }
    if let Some(p) = m.heap.posenode_mut(node) {
        p.selection = idx; // store +0x21 (the WORD param, verbatim)
    }
    let (pop, sel) = match m.heap.posenode(node) {
        Some(p) => (p.popup_id, p.selection),
        None => (FarPtr::NULL, 0),
    };
    if !pop.is_null() {
        // the 3-word block 0x1c3c-0x1c4f: count FIRST, the id pair.
        m.sys.apiv_count_commit(pop, sel.wrapping_add(1)); // +0x250
    }
    1 // mov al,1 (the success-path inline epilogue 0x1c8c-0x1c98)
}

/// MF1CE0 MenuFind @ [0x1ce0,0x1d7b) — find-by-string (the ROUND-1
/// REWRITE from the target bytes): the loop rides si (a register int),
/// the test UNSIGNED (DWORD)(LONG)i < node->count (movsx + es:[bx+9],
/// re-read — the rotated while 0x1d62); each iteration: nm = name, ix =
/// i, e = RefArrayFetch(node+5, ix), lbl = the string far stored AT
/// nm+8, compare Fstrcmp(the string far stored AT e+8, lbl) == 0 (the
/// ROUND-6 `(... == 0) != 0` materializes 0/1 in AX and tests the copy
/// — no slot); hit → return i; miss → −1.
pub fn menu_find<H: CoreSys>(m: &mut Machine<H>, node: Far, name: FarPtr) -> u16 {
    let np5 = far_ptr(node).add_word(5); // the 0x1d12 lea (loop-invariant)
    let mut i: i16 = 0; // the register si
    loop {
        let count = match m.heap.posenode(node) {
            Some(p) => p.count,
            None => 0,
        };
        if !((i as i32 as u32) < count) {
            break; // movsx eax,si; cmp eax,es:[bx+9]; jb (rotated while)
        }
        let _nm = name; // the name copy (the [bp-6] dword)
        let ix = i as i32; // the [bp-0xa] copy
        let e = m.sys.ref_array_fetch(np5, ix); // 0x1d1a
        let lbl = FarPtr(m.sys.read_dword_field(name, 8)); // lbl = *(far*)(nm+8)
        let s = FarPtr(m.sys.read_dword_field(e, 8)); // *(far*)(e+8)
        // the ROUND-6 law: `(cmp(...) == 0)` materializes 0/1 in AX and
        // tests the copy — no slot; the observable is the == 0 test.
        if m.sys.fstrcmp(s, lbl) == 0 {
            return i as u16; // mov ax,si (the inline found epilogue)
        }
        i = i.wrapping_add(1); // inc si
    }
    0xffff // mov ax,0xffff (the inline miss epilogue 0x1d70-0x1d79)
}

/// FS1C99 FindSelect @ [0x1c99,0x1ce0) — find-by-string + select: the
/// miss arm is `mov al,0` (the ROUND-1 FIX — a plain char return, NOT
/// 0xff00); the success path returns MenuOpen's al. FS1C99 #includes
/// MO1C36 (the MenuOpen near call 0x1cd4's intra-TU law); the MenuFind
/// call (0x1cb7) is a full far lcall — the Rust port mirrors the
/// include as an intra-module call, cites kept.
pub fn find_select<H: CoreSys>(m: &mut Machine<H>, node: Far, name: FarPtr) -> u8 {
    let idx = menu_find(m, node, name); // the far call 0x1cb7
    if idx == 0xffff {
        return 0; // mov al,0 (the inlined miss epilogue 0x1cad-0x1cd3)
    }
    menu_open(m, node, idx) // the near call 0x1cd4 → MO1C36
}

/// SC1D7B SetCallbacks @ [0x1d7b,0x1e2f) — the two-field setter: the
/// callback/argument far pairs at +0x23/+0x27 (two dword stores — the
/// decomp and the pilot agree).
pub fn set_callbacks<H: CoreSys>(m: &mut Machine<H>, node: Far, callback: FarPtr, argument: FarPtr) {
    if let Some(p) = m.heap.posenode_mut(node) {
        p.cb = callback; // *(long far *)&node->cbOff = callback
        p.arg = argument; // *(long far *)&node->argOff = argument
    }
}

/// GF1DCB CommitDispatch @ [0x1dcb,0x1e1f) — the APIVTBL +0x254
/// commit/callback dispatcher: count = APIV->CommitQuery(node's popupId
/// — the word-halves marshal: seg +0x17 FIRST, off +0x15 second — the
/// R2 ABI law); node->selection = count − 1 (dec ax rides the return in
/// ax, the store re-les — ONE expression, no count local); when the
/// node's own method pointer (+0x23) is non-null: cb(+0x27's LONG arg,
/// seg-first, THROUGH the node — lcall es:[bx+0x23], no constructed
/// local pointer).
pub fn commit_dispatch<H: CoreSys>(m: &mut Machine<H>, node: Far) {
    let pop = match m.heap.posenode(node) {
        Some(p) => p.popup_id,
        None => FarPtr::NULL,
    };
    let count = m.sys.apiv_commit_query(pop); // 0x1de7-0x1df0
    if let Some(p) = m.heap.posenode_mut(node) {
        p.selection = count.wrapping_sub(1); // dec ax; mov es:[bx+0x21],ax
    }
    let (cb, arg) = match m.heap.posenode(node) {
        Some(p) => (p.cb, p.arg),
        None => (FarPtr::NULL, FarPtr::NULL),
    };
    if !cb.is_null() {
        // 66 26 83 7f 23 00: the dword test; the arg seg-first (the
        // +0x29/+0x27 pair), the call through the node.
        m.sys.cb_invoke(cb, arg); // 0x1e06-0x1e18
    }
}

/// GF1DA8 CommitForward @ [0x1da8,0x1dcb) — the two-word forwarder: it
/// passes ONLY its SECOND far parameter ([bp+0xa/0xc]) to
/// CommitDispatch and drops the first (the ?-semantic, byte-pinned:
/// the 4-word clean leaves nothing else — the wrapper's own first arg
/// is unused). The far call 0x1dbf (`9a`, the explicit-segment form —
/// the two TUs, NOT a near pair).
pub fn commit_forward<H: CoreSys>(m: &mut Machine<H>, _unused: FarPtr, arg: Far) {
    commit_dispatch(m, arg); // 0x1dbf (far); add sp,4 @ 0x1dc4
}
