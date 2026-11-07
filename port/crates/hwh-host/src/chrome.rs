//! THE MENU/CHROME SUBSYSTEM — the src2 byte-identical BCC reconstruction
//! ported function-for-function. Ground truth (every cite below = the
//! named src2 module, whose header carries gid/ord/offset evidence):
//!
//! • band 0x10c0 MAIN16.DLL ord 25 — the MenuItem class family +
//!   ResProxy/Proxy loaders + the Buf object manager
//!   (MI025C/MI02D8/MI0331/MD03EF/RP0667/PL0FF3/BU0C55/OB0DD0/RB0BC8/
//!   RS136D/BS0E7F/BU1422/BF0D11/AD1730/SF1510/SC163A/ZB0048).
//! • band 0x10e0 MAIN16.DLL ord 29 — the menu-base/stage band
//!   (FG025C/FH06E3/FI0928/FJ0A51/FK0D39/FL0F0A/FM10EC/FO13C4/FP15CC/
//!   FQ18D0/FR19E3/ZL0048).
//! • band 0x1158 MAIN16.DLL ord 44 — the menu relay, the big gate and
//!   the cell trio (OG0048/OH02EA/OI0B6A/OJ0F84/OK1417/OL1E01/OM22E2/
//!   ON2A1C/OO2F79/OP39BE).
//! • HH16.EXE seg 12 (gid 0x1058) — the editor core: the Module*
//!   dispatch head (M0.CPP, 18 owned fns) + the token family crosswalk
//!   (MC3A0.CPP, 19 fns, 0x03a0..0x1a24).
//!
//! Port law (port/docs/SRC2-PORT.md): same decomposition, same names,
//! same arithmetic. The 16-bit environment is modeled explicitly —
//! [`Heap`] is the far heap (NodeRef = the (seg,off) pair's stand-in),
//! [`Globals`] holds every named DGROUP cell the bands touch (the cell
//! address is in the field comment), and the [`Host`] trait is the
//! cross-band call surface: one method per src2 extern, cited to its
//! callee module/offset. Wrapping arithmetic is kept (`wrapping_add`
//! on the C's 16/32-bit words); EH ladders and `ss:[0x14]` park
//! stores are render artifacts of the BCC exception machinery and are
//! kept as the documented no-value stores the C render carries.
//! Functions the src2 render cites but does not body (fixup-masked
//! arms) port as the C render's own shape: the arm structure with the
//! arms empty, cited — never invented.
//!
//! GUI integration (next wave) consumes the laws, not the ABI: the
//! far-pointer plumbing exists so the C's exact call order, field
//! offsets and gate conditions survive verbatim.

#![allow(non_snake_case)]
#![allow(clippy::too_many_arguments)]
#![allow(clippy::type_complexity)]
#![allow(clippy::result_unit_err)]




// ---------------------------------------------------------------------------
// The 16-bit memory model.
// ---------------------------------------------------------------------------

/// A far-heap handle (the C's (off,seg) pair; 0 = the null pointer).
pub type NodeRef = u32;

/// A field reference — the C's `mb + offset` far pointer (FLD(base, off)).
pub type FieldRef = (NodeRef, u16);

/// The far heap: `FarAlloc` (ord1 FUN_1000_402a) hands out byte blocks;
/// node field accesses are little-endian with the C's exact widths.
#[derive(Default)]
pub struct Heap {
    slots: Vec<Option<Vec<u8>>>,
}

impl Heap {
    pub fn new() -> Self {
        Self::default()
    }

    /// FarAlloc(cb) — the house allocator (MI025C @ 0x0274; null on OOM,
    /// the 0x0284 `or ax,dx; je` tail).
    pub fn alloc(&mut self, cb: u16) -> Option<NodeRef> {
        let idx = self.slots.len() as u32 + 1;
        self.slots.push(Some(vec![0u8; cb as usize]));
        Some(idx)
    }

    /// FarFree (ord1 FUN_1000_3f8a).
    pub fn free(&mut self, n: NodeRef) {
        if n != 0 {
            let i = (n - 1) as usize;
            if i < self.slots.len() {
                self.slots[i] = None;
            }
        }
    }

    fn slot(&self, n: NodeRef) -> &Vec<u8> {
        self.slots[(n - 1) as usize].as_ref().expect("far node alive")
    }

    fn slot_mut(&mut self, n: NodeRef) -> &mut Vec<u8> {
        self.slots[(n - 1) as usize].as_mut().expect("far node alive")
    }

    pub fn is_live(&self, n: NodeRef) -> bool {
        n != 0 && ((n - 1) as usize) < self.slots.len() && self.slots[(n - 1) as usize].is_some()
    }

    pub fn size(&self, n: NodeRef) -> u16 {
        self.slot(n).len() as u16
    }

    pub fn u8_at(&self, n: NodeRef, off: u16) -> u8 {
        self.slot(n)[off as usize]
    }

    pub fn set_u8_at(&mut self, n: NodeRef, off: u16, v: u8) {
        self.slot_mut(n)[off as usize] = v;
    }

    pub fn u16_at(&self, n: NodeRef, off: u16) -> u16 {
        let b = &self.slot(n)[off as usize..off as usize + 2];
        u16::from_le_bytes([b[0], b[1]])
    }

    pub fn set_u16_at(&mut self, n: NodeRef, off: u16, v: u16) {
        self.slot_mut(n)[off as usize..off as usize + 2].copy_from_slice(&v.to_le_bytes());
    }

    pub fn i32_at(&self, n: NodeRef, off: u16) -> i32 {
        let b = &self.slot(n)[off as usize..off as usize + 4];
        i32::from_le_bytes([b[0], b[1], b[2], b[3]])
    }

    pub fn set_i32_at(&mut self, n: NodeRef, off: u16, v: i32) {
        self.slot_mut(n)[off as usize..off as usize + 4].copy_from_slice(&v.to_le_bytes());
    }

    /// The dword-at-offset holding another far pointer.
    pub fn far_at(&self, n: NodeRef, off: u16) -> Option<NodeRef> {
        let v = self.u16_at(n, off) as u32 | ((self.u16_at(n, off + 2) as u32) << 16);
        if v == 0 {
            None
        } else {
            Some(v)
        }
    }

    pub fn set_far_at(&mut self, n: NodeRef, off: u16, v: Option<NodeRef>) {
        let raw = v.unwrap_or(0);
        self.set_u16_at(n, off, raw as u16);
        self.set_u16_at(n, off + 2, (raw >> 16) as u16);
    }
}

/// The named DGROUP/ss cells the bands read and write (each field cites
/// its byte address; the near-absolute casts of the src2 render).
#[derive(Debug, Clone, Default)]
pub struct Globals {
    /// ss:[0x10] — gInstCount, the LONG instance counter every
    /// ctor/dtor bumps (MI025C @ 0x02c8 / MI02D8 @ 0x02ed).
    pub g_inst_count: i32,
    /// ss:[0x14] — the park cell (the EH render's `*(WORD near *)0x14 =
    /// parked` dead store; the parked value is a never-written frame
    /// slot, so the port stores the cell's own value back — the
    /// observable is that the store happens, not its data [VERIFY:
    /// compiler-owned slot]).
    pub park: u16,
    /// [0x2c8c] — StagePtr (FL0F0A/FJ0A51/FP15CC).
    pub stage_ptr: Option<NodeRef>,
    /// [0x4f4c] (its high word [0x4f4e]) — the script-window handle in
    /// 0x10e0 (FL0F0A/FM10EC) and the world-handle pair in ord 44
    /// (OI0B6A/ON2A1C); one DGROUP dword, two band names.
    pub h_4f4c: Option<NodeRef>,
    /// [0x4f50] (its high word [0x4f52]) — the menu handle pair
    /// (FM10EC MenuPing; FK0D39 SceneGet2).
    pub h_4f50: Option<NodeRef>,
    /// [0x4f58] (its high word [0x4f5a]) — gCache/gCache2/gCache3, the
    /// same cell under three C locals (FK0D39/FL0F0A/FO13C4).
    pub cache: Option<NodeRef>,
    /// [0x4f5c] — DemoFlag, the byte gate in MenuBaseApply (FJ0A51
    /// @ 0x0c2c).
    pub demo_flag: u8,
    /// [0x1312] — gFlagA (M0.CPP ModuleFlagA).
    pub g_flag_a: u8,
    /// [0x1313] — gFlagB (M0.CPP ModuleCheckDirty/ModuleTick).
    pub g_flag_b: u8,
    /// [0x1314] — gInvalid (M0.CPP ModuleCheckDirty).
    pub g_invalid: u8,
    /// [0x1316] — gTokenOff, the token offset cell AND the token-size
    /// bound (MC3A0 TokenSwap; TokenSpan/TokenMenu @ 0x0f09/0x166d).
    pub g_token_off: u16,
    /// [0x1318]/[0x131a] — the dword-read far pair (MC3A0 TokenEval
    /// @ 0x0461 `66 a1 18 13`).
    pub token1318: i32,
    /// [0x131c]/[0x131e] — the far-ptr pair (MC3A0 TokenFwd7 @ 0x0a9f).
    pub ptr131c: i32,
    /// [0x1320]/[0x1322] — the mode dword (MC3A0 TokenPopup @ 0x0ce2).
    pub mode1320: i32,
    /// [0x1324]/[0x1326] — the menu dword (MC3A0 TokenMenu @ 0x0f5d).
    pub menu1324: i32,
    /// [0x62ea]/[0x62ec] — the per-call view dword every flagged body
    /// opens with (MC3A0 Eval 0x0499 / Commit 0x06fa / Dispose 0x08a8 /
    /// Raise 0x0b56).
    pub view62ea: i32,
    /// [0x62d2]/[0x62d4] — the far table pair (MC3A0 TokenMenu
    /// @ 0x1067/0x12f1).
    pub pair62d2: (u16, u16),
    /// [0x6316]/[0x6318] — the far table pair (MC3A0 TokenMenu
    /// @ 0x10e1/0x1508).
    pub pair6316: (u16, u16),
    /// [0x631a]/[0x631c] — THE far table pair of the shared fetch
    /// (MC3A0 tokenTableFetch sites 0x050a..0x10e1).
    pub table631a: (u16, u16),
    /// [0x2b5e] — the branch word TokenEval tests (MC3A0 @ 0x05e8).
    pub flag_2b5e: u16,
    /// [0x6350]/[0x6352] — the module object's far ptr, the API1 base
    /// (M0.CPP API1OFF/API1SEG).
    pub api1: (u16, u16),
    /// [0x62d6]/[0x62d8] — the API2 table pair (M0.CPP ModuleTick).
    pub api2: (u16, u16),
}


/// DGROUP string/literal cells (the `push ds:0xNNNN` immediates; the
/// values ride as literal offset pushes, never dereferenced by the port).
pub mod dgroup {
    /// the ds:0x2046 menu-msg literal (FQ18D0 MenuMsgW @ 0x0196f).
    pub const MSG_2046: u16 = 0x2046;
    /// the ds:0x2053 literal (FQ18D0 MenuBaseNew1 @ 0x019c8).
    pub const MSG_2053: u16 = 0x2053;
    /// the ds:0x2073 help literal (FR19E3 HelpMsgW @ 0x01a79).
    pub const MSG_2073: u16 = 0x2073;
    /// the ds:0x2080 help format (FR19E3 HelpBuild @ 0x01ac3).
    pub const FMT_2080: u16 = 0x2080;
    /// the ds:0x1d6a assert message (RP0667 default arm @ 0x0a29).
    pub const LOADMSG_1D6A: u16 = 0x1d6a;
    /// the ds:0x1dab buffer message (AD1730 @ 0x01766).
    pub const BUFSTR_1DAB: u16 = 0x1dab;
    /// the ds:0x1d8b scan format (SF1510 @ 0x016b).
    pub const FMT_1D8B: u16 = 0x1d8b;
    /// the ds:0x1bbf error string (SF1510 staged arm @ 0x015ad).
    pub const ERR_1BBF: u16 = 0x1bbf;
    /// the ds:0x19d1 error string (PL0FF3/SC163A staged arms).
    pub const ERR_19D1: u16 = 0x19d1;
    /// the ds:0x1d9b scan format (SC163A @ 0x0166b).
    pub const SCANSTR_1D9B: u16 = 0x1d9b;
    /// the ds:0x2c22 storeback cell (OK1417 Scan2061 Xfer34 dst).
    pub const DG_2C22: u16 = 0x2c22;
    /// the ds:0x2c23 arm-init dst (OK1417 fresh3 block).
    pub const DG_2C23: u16 = 0x2c23;
    /// the ds:0x2c24 armed dst (OM22E2 Writer22e2's OTrk16 init).
    pub const DG_2C24: u16 = 0x2c24;
    /// the ds:0x2c2b armed dst (OP39BE Render3c10's armed list init).
    pub const DG_2C2B: u16 = 0x2c2b;
    /// the ds:0x2c39 storeback cell (OP39BE Xfer34 dst).
    pub const DG_2C39: u16 = 0x2c39;
    /// the method-table stamp of the MenuItemBase class (MI025C
    /// @ 0x029f — a DGROUP name cell in the EH type table region).
    pub const STAMP_MENU_ITEM_BASE: u16 = 0x1a36;
    /// the derived MenuItem stamp, 0x1a36 - 0xc (MI0331 @ 0x0373: the
    /// adjacent 12-B method-table cell of the ord-24 triple).
    pub const STAMP_MENU_ITEM: u16 = 0x1a2a;
    /// the Buf-family stamp (BU0C55 @ 0x0c97: the third adjacent cell).
    pub const STAMP_BUF: u16 = 0x1a1e;
    /// the menu-base root vtable literal (FQ18D0 @ 0x018fc: vt seg-self
    /// fixup + the 0x1ae8 offset literal).
    pub const VT_1AE8: i32 = 0x1ae8;
    /// the object sizes (the FarAlloc immediates, cited per ctor).
    pub const SIZE_MENU_ITEM_BASE: u16 = 0x14;
    pub const SIZE_MENU_ITEM: u16 = 0x1c;
    pub const SIZE_BUF: u16 = 0x22;
    /// the resource-proxy tag table (RP0667, the cs: table at 0x0b5c).
    pub const TAG_VOX: i32 = 0x2058_4f56; // 'VOX '
    pub const TAG_SND: i32 = 0x2064_6e73; // 'snd '
    pub const TAG_MOOD: i32 = 0x444f_4f4d; // 'MOOD'
    pub const TAG_ROLE: i32 = 0x454c_4f52; // 'ROLE'
    pub const TAG_SCNE: i32 = 0x454e_4353; // 'SCNE'
    pub const TAG_POSE: i32 = 0x4553_4f50; // 'POSE'
    pub const TAG_SNDF: i32 = 0x4664_6e73; // 'sndF'
    pub const TAG_ACTN: i32 = 0x4e54_4341; // 'ACTN'
    pub const TAG_EXPR: i32 = 0x5250_5845; // 'EXPR'
    pub const TAG_ACTR: i32 = 0x5254_4341; // 'ACTR'
    pub const TAG_AMBT: i32 = 0x5442_4d41; // 'AMBT'
    pub const TAG_HBBY: i32 = 0x5942_4248; // 'HBBY'
    /// the class tags the 0x10e0 openers hand their init cells
    /// (FK0D39 0xcd/0xcc, FL0F0A 0xc9, FO13C4 0xd0).
    pub const TAG_SCENE_THING: u16 = 0xcd;
    pub const TAG_PROP: u16 = 0xcc;
    pub const TAG_STAGE50: u16 = 0xc9;
    pub const TAG_STAGE53: u16 = 0xd0;
    /// the tagged-call literals (MC3A0 TokenRaise @ 0x0bb4 /
    /// TokenDispose @ 0x08c2: `push 0xfe20; push 0xfd80`).
    pub const TAGGED_FE20: u16 = 0xfe20;
    pub const TAGGED_FD80: u16 = 0xfd80;
}

// ---------------------------------------------------------------------------
// The cross-band call surface — one method per src2 extern, cited.
// ---------------------------------------------------------------------------

/// The cross-band surface of the chrome subsystem. Every method cites
/// the callee's src2 module/offset (the C `extern` above each ported
/// body). The GUI wave implements it against the ported subsystems; the
/// tests implement it as a recorder.
pub trait ChromeHost {
    // ---- ord1 allocator family (the MA18B2/GB07E5 cells) ----
    /// FUN_1000_402a — FarAlloc.
    fn far_alloc(&mut self, cb: u16) -> Option<NodeRef>;
    /// FUN_1000_3f8a — FarFree.
    fn far_free(&mut self, n: NodeRef);
    /// FUN_1000_4080 — AllocCopy4080 (OK1417 @ 0x1491).
    fn alloc_copy(&mut self, cb: u16) -> Option<NodeRef>;
    /// the MCD1968 3-word TallyFree (MD03EF @ 0x0453; word return feeds
    /// the gInstCount add).
    fn tally_free(&mut self, n: NodeRef, extra: u16) -> u16;
    /// the virtual deleting dtor (vtable slot 0, flag 3) the EH renders
    /// arm (`delete e2`; MD03EF @ 0x0478, RB0BC8 @ 0x0c2e, BF0D11
    /// @ 0x0da9, OH02EA @ 0x0a48-family).
    fn delete_obj(&mut self, n: NodeRef, flag: u16);
    /// arrayAssert (the RF0AD0 family; RP0667 default arm @ 0x0a29).
    fn array_assert(&mut self, msg: u16);

    // ---- seg-48 menu refresh/tick (the FUN_1178 cells) ----
    /// seg48:0x1d4a — MenuBaseRefresh (FH06E3 @ 0x07ba).
    fn menu_base_refresh(&mut self, mb: NodeRef);
    /// seg48:0x1d80 — MenuBaseTick (FJ0A51 @ 0x0a63).
    fn menu_base_tick(&mut self, mb: NodeRef, a: u16);

    // ---- the ord-24 field cells (FH06E3's unrolled sweeps) ----
    /// seg24:0x071c — MenuField2, ONE far arg.
    fn menu_field2(&mut self, fld: FieldRef);
    /// seg12:0x1bb9 — MenuField1, 1-arg.
    fn menu_field1(&mut self, fld: FieldRef);
    /// seg12:0x1b29 — MenuField1b, 1-arg (FI/FJ pass (fld, mb)).
    fn menu_field1b(&mut self, fld: FieldRef, mb: NodeRef);
    /// seg24:0x0788 — MenuField2b, 1-arg.
    fn menu_field2b(&mut self, fld: FieldRef, mb: NodeRef);
    /// seg12:0x1a58 — MenuSetCell, the 3-arg (fld, mb, en) FJ shape.
    fn menu_set_cell3(&mut self, fld: FieldRef, mb: NodeRef, en: u16);
    /// seg12:0x1a58 — MenuSetCell, the 2-arg (fld, en) FM shape (the
    /// mb pair is NOT in the target ABI, per the FM header).
    fn menu_set_cell(&mut self, fld: FieldRef, en: u16);
    /// seg12:0x1a8e — MenuSetCell2 (FM10EC's toggle cell).
    fn menu_set_cell2(&mut self, fld: FieldRef, en: u16);
    /// seg5-family 4-word forwarder (FG025C fn05's masked target).
    fn menu_fwd41(&mut self, a: NodeRef, b: i32);

    // ---- the ord-25 init/cleanup chain (MI/BS/MD) ----
    /// FUN_10e0_18d0 — menuBaseInit18d0 (MI025C @ 0x028e).
    fn menu_base_init18d0(&mut self, node: NodeRef);
    /// FUN_10e0_191a — menuBaseCleanup191a, the (far, word) ABI
    /// (MI02D8 @ 0x0310).
    fn menu_base_cleanup191a(&mut self, node: NodeRef, flag: u16);

    // ---- the 0x10e0 openers' externs (FK/FL/FO) ----
    /// seg40:0x0cad via the [0x4f50] pair — SceneGet2 (FK0D39 @ 0x0dea).
    fn scene_get2(&mut self, h: Option<NodeRef>) -> Option<NodeRef>;
    /// seg30:0x025c — SceneThingNew30 (FK0D39 @ 0x0e26).
    fn scene_thing_new30(&mut self, p: NodeRef, tag: u16);
    /// seg9:0x0e9a — PropNew9 (FK0D39 @ 0x0e66).
    fn prop_new9(&mut self, p: NodeRef, tag: u16);
    /// seg7:0x035c — CachePut (FK0D39 @ 0x0e92, FL0F0A @ 0x0fee,
    /// FO13C4 @ 0x01554).
    fn cache_put(&mut self, p: NodeRef);
    /// seg55:0x030b — ObjDrop, word return (FK0D39 @ 0x0eb9-class).
    fn obj_drop(&mut self, p: NodeRef, flag: u16) -> u16;
    /// seg50:0x0e6e — ScriptWinShow (FM10EC @ 0x136c mode 3; FP15CC
    /// @ 0x015f7 mode 1).
    fn script_win_show(&mut self, w: Option<NodeRef>, mode: u16);
    /// ObjFree (FK0D39 @ 0x0ee9-class).
    fn obj_free(&mut self, p: NodeRef);
    /// seg26:0x0b10 — CacheLoad, ord26 fn09 (FO13C4 @ 0x014a7).
    fn cache_load(&mut self, selfp: Option<NodeRef>, name: i32) -> Option<NodeRef>;
    /// seg47:0x0a91 — StageAbort (FL0F0A @ 0x0f2b).
    fn stage_abort(&mut self, st: NodeRef);
    /// seg50:0x0e6e — ScriptWinClose (FL0F0A @ 0x0f35; FM mode 3).
    fn script_win_close(&mut self, w: Option<NodeRef>, mode: u16);
    /// seg50:0x088a — StageInit50 (FL0F0A @ 0x0fc2).
    fn stage_init50(&mut self, p: NodeRef, tag: u16);
    /// seg53:0x1946 — StageInit53 (FO13C4 @ 0x01528).
    fn stage_init53(&mut self, p: NodeRef, tag: u16);
    /// seg47:0x1aa7 — StageLoop (FP15CC @ 0x015ef).
    fn stage_loop(&mut self, st: NodeRef, on: u16);
    /// seg50:0x1388 — ScriptGoto, target = the dword field at p+4
    /// (FL0F0A @ 0x107d).
    fn script_goto(&mut self, target: Option<NodeRef>, line: u16);
    /// the [0x4f0c]+0x2c APIVTBL script-send slot (FL0F0A @ 0x10da).
    fn script_send(&mut self, p: NodeRef, arg: u16);
    /// seg44:0x2046 — PlayPing (FM10EC @ 0x134f).
    fn play_ping(&mut self, h: Option<NodeRef>);
    /// seg44:0x0d01 — MenuPing44 (FP15CC @ 0x01667).
    fn menu_ping44(&mut self, h: Option<NodeRef>);
    /// the [0x4f0c]+0x54c APIVTBL msg cell, callee pops 8
    /// (FQ18D0 @ 0x0197e).
    fn api_msg(&mut self, lit: u16, a: i32);
    /// the [0x4f0c]+0x554 APIVTBL help cell (FR19E3 @ 0x01a88).
    fn api_help(&mut self, lit: u16, a: i32);
    /// seg1:0x2bdf — RecFmt (FR19E3 @ 0x01ac3; writes the buffer).
    fn rec_fmt(&mut self, buf: NodeRef, fmt: u16, hi: u16, lo: u16, s: u16) -> u16;

    // ---- the ord-34 entry/list family (the Z-trio + the scanners) ----
    /// seg34:0x0fa8 — EntryInit10 (ZB0048 @ 0x0075).
    fn entry_init10(&mut self, fresh: NodeRef, entry: Option<NodeRef>);
    /// seg34:0x1486 — EntryQuery (ZB0048 @ 0x008d).
    fn entry_query(&mut self, obj: NodeRef, key: NodeRef) -> Option<NodeRef>;
    /// seg34:0x0f3c — EntryRelease, (this, 2) (ZB0048 @ 0x00b9).
    fn entry_release(&mut self, obj: NodeRef, flag: u16);
    /// seg34:0x0e42 — TextListInit (ZB0048 @ 0x014d).
    fn text_list_init(&mut self, buf: NodeRef, src: Option<NodeRef>) -> Option<NodeRef>;
    /// ord34:0x1907 — InsertLine34 (OK1417 @ 0x18a6, OP39BE @ 0x3f31).
    fn insert_line34(&mut self, l: NodeRef, idx: i32, src: NodeRef);
    /// ord34:0x11fd — AppendChar34 (OK1417 @ 0x185c, OP39BE @ 0x3ed2).
    fn append_char34(&mut self, l: NodeRef, ch: u8);
    /// ord34:0x10a6 — Xfer34 (OK1417 @ 0x195e, OP39BE @ 0x3fd5).
    fn xfer34(&mut self, dst: u16, src: NodeRef);
    /// ord34:0x1668 — Ord34End1 (OO2F79 @ 0x34ff).
    fn ord34_end1(&mut self, buf: NodeRef);
    /// ord34:0x13e5 — Grow34 (OO2F79 @ 0x34bb).
    fn grow34(&mut self, buf: NodeRef, cb: i32);
    /// ord34:0x163c — Flush34 (OO2F79 @ 0x3719).
    fn flush34(&mut self, buf: NodeRef);
    /// ord34:0x12cc — SubInit12cc (OO2F79 @ 0x3406).
    fn sub_init12cc(&mut self, dst: NodeRef, idx: i32);
    /// ord26:0x1ab7 — Ord26Add1ab7 (OO2F79 @ 0x354c).
    fn ord26_add1ab7(&mut self, l: NodeRef, it: NodeRef);
    /// ord1:0x47eb — RecInit47eb, the reg-arg form (OO2F79 @ 0x3632;
    /// the C spelling is priced — the port keeps the cited call shape).
    fn rec_init47eb(&mut self, src: NodeRef, dst: NodeRef);

    // ---- the ord-2 selection family ----
    /// ord2:0x119e — Ord2Find119e (OH02EA @ 0x03f3, OO2F79 @ 0x33cb).
    fn ord2_find119e(&mut self, sel: NodeRef, step: i32, to: i32, from: i32) -> Option<NodeRef>;
    /// ord2:0x0bde — Ord2Ins66, the 14-word insert (OI0B6A's resync
    /// uses 0x3d8d Move; OK1417 @ 0x150e, OO2F79 @ 0x34f2).
    fn ord2_ins66(&mut self, sel: NodeRef, z1: i32, z2: i32, z3: i32, a: i32, b: i32, scratch: NodeRef);
    /// ord2:0x103c — Ord2Set (OI0B6A Resync201 @ 0x0d86).
    fn ord2_set(&mut self, sel: NodeRef, v: i32);
    /// ord2:0x0b88 — Ord2Get (OI0B6A Resync201 @ 0x0d5d).
    fn ord2_get(&mut self, sel: NodeRef) -> Option<NodeRef>;
    /// ord2:0x0ef8 — Ord2Tail2 (OM22E2 @ 0x25e2-class).
    fn ord2_tail2(&mut self, q1: NodeRef, q2: NodeRef, sel: NodeRef);

    // ---- the ord-42/45 relay machinery (OH02EA's externs) ----
    /// ord42:0x3be5 — Ord42Extents, writes the (r0, r1) pair.
    fn ord42_extents(&mut self, this: NodeRef, r0: &mut i32, r1: &mut i32);
    /// ord42:0x3be5 addressed form — the Resync201 twin-slot pair
    /// (&this->[0xb2], &this->[0xb6]) (OI0B6A @ 0x0d36).
    fn ord42_extents_at(&mut self, this: NodeRef, r0: FieldRef, r1: FieldRef);
    /// ord42:0x3b9d — Ord42Fill3 (OI0B6A @ 0x0d70).
    fn ord42_fill3(&mut self, r: Option<NodeRef>, zero: i32, this: NodeRef);
    /// ord42:0x3d8d — Ord42Move / Ord42SyncQ (OI0B6A @ 0x0db1;
    /// OM22E2 @ 0x25f8-class).
    fn ord42_move(&mut self, a: Option<NodeRef>, b: Option<NodeRef>, this: NodeRef);
    /// ord24:0x0ec1 — Ord24Get (the array fetch; OH02EA @ 0x0463-class).
    fn ord24_get(&mut self, arr: FieldRef, i: i32) -> Option<NodeRef>;
    /// ord45:0x0536 — Sync45 (OH02EA @ 0x06d8-class).
    fn sync45(&mut self, this: NodeRef, item: Option<NodeRef>);
    /// ord45:0x047c — Gate45 (OH02EA @ 0x06a4).
    fn gate45(&mut self, this: NodeRef, gate: u16);
    /// ord45:0x0324 — SetPair324, the 10-word arm (OH02EA @ 0x0506).
    fn set_pair324(&mut self, this: NodeRef, slot: FieldRef, item: NodeRef, z: i32, tag: i32);
    /// ord45:0x0389 — PairClear45 (OH02EA @ 0x0811).
    fn pair_clear45(&mut self, this: NodeRef, slot: FieldRef);
    /// ord45:0x03d1 — PairApply45, 6 words (OH02EA @ 0x0914).
    fn pair_apply45(&mut self, this: NodeRef, slot: FieldRef, gate: u16, siw: u16);
    /// ord40:0x0bf1 — Probe40 -> al.
    fn probe40(&mut self, this: NodeRef) -> bool;
    /// ord40:0x0c1b — Ord40Has (ON2A1C Has80 @ 0x2a3f).
    fn ord40_has(&mut self, this: NodeRef) -> bool;
    /// ord40:0x25e6 — Ord40Gate6 (OM22E2 Gate2401 @ 0x2430).
    fn ord40_gate6(&mut self, this: NodeRef);
    /// ord42:0x3c46 — Q346, the 16-word query; writes *out, returns the
    /// dx:ax pair (OH02EA @ 0x039f/0x0b21).
    fn q346(&mut self, this: NodeRef, r: i32, tag: i32, out: &mut i32) -> i32;
    /// ord42:0x02f8 — Sync2f8 (OH02EA @ 0x0a63).
    fn sync2f8(&mut self, this: NodeRef);
    /// ord5:0x0aa1 — Ord5Cut (OH02EA @ 0x0aae, OO2F79 drain).
    fn ord5_cut(&mut self, l: FieldRef, i: i32) -> Option<NodeRef>;
    /// ord5:0x095b — Add5 / Ord5Put (OI0B6A AddRemove94; OK1417
    /// @ 0x194d).
    fn add5(&mut self, l: NodeRef, key: i32);
    /// ord5:0x090e — Ord5Remove (OI0B6A AddRemove94).
    fn ord5_remove(&mut self, l: NodeRef, key: i32);
    /// ord55:0x030b — EhRelease55, word return movzx'd into the count
    /// (OH02EA @ 0x0a23-class).
    fn eh_release55(&mut self, obj: NodeRef, flag: u16) -> u16;
    /// ord44:0x10a0 cs-near — Relay10a0, the EIGHT-word ABI
    /// (OH02EA @ 0x0716/0x07a2).
    fn relay10a0(&mut self, this: NodeRef, pair: Option<NodeRef>, sel: i32, id: u16, minus1: u16);
    /// ord44:0x2daa cs-near — Notify2daa (OH02EA @ 0x0b3c).
    fn notify_2daa(&mut self, this: NodeRef);
    /// ord55:0x0000 — TrioReg55 (the OH/OJ/OK/OM/OO/O heads).
    fn trio_reg55(&mut self);

    // ---- the iter/item slot tables (the es:[bx+N] structs, OH02EA) ----
    /// the iter's slot 4 (first4) / slot 8 (next8); returns the item or
    /// the exhaustion null (OH02EA @ 0x040d/0x0675).
    fn iter_first4(&mut self, it: NodeRef) -> Option<NodeRef>;
    fn iter_next8(&mut self, it: NodeRef) -> Option<NodeRef>;
    /// the item table's slot 0x48 — the item/it match test
    /// (OH02EA @ 0x04b4).
    fn item_slot48(&mut self, item: NodeRef, it: NodeRef) -> bool;
    /// the f6e table's slot 4 (OH02EA @ 0x036e/0x0a9a; OM22E2 fire).
    fn fn4_slot(&mut self, obj: FieldRef);
    /// the tracked slot-0 release (`rel0(tmp, 3)`; OH02EA @ 0x0a48).
    fn rel0(&mut self, obj: NodeRef, flag: u16);
    /// the walk table's slot 0x10 / 0x14 / 0x38 (OO2F79 @ 0x3489/
    /// 0x3646/0x3789).
    fn wvt_at10(&mut self, it: NodeRef) -> i32;
    fn wvt_add14(&mut self, it: NodeRef);
    fn wvt_put38(&mut self, it: NodeRef, sel: i32);
    /// the slot-4 At() reader (OP39BE @ 0x3e21/0x3ed2; OK1417 Delta441).
    fn vt_at(&mut self, list: NodeRef, idx: i32) -> u8;
    /// the r0 slot-4 table of OP39BE/OK1417's ListHolder (`At`, slot 4).
    fn list_holder_at(&mut self, list: NodeRef, idx: i32) -> u8;

    // ---- the ord-5x makers (OJ0F84's externs) ----
    /// ord51:0x05a0 — Ord51Ctor (OJ0F84 @ 0x0fc4).
    fn ord51_ctor(&mut self, obj: NodeRef);
    /// ord53:0x074b — Ord53Build, TWELVE words (OJ0F84 @ 0x1004).
    fn ord53_build(&mut self, a: NodeRef, b: NodeRef, l1: i32, l2: i32, z: i32, fresh: NodeRef);
    /// ord52:0x15da — Ord52Build, EIGHT words (OJ0F84 @ 0x1140).
    fn ord52_build(&mut self, pair: NodeRef, item: NodeRef, fresh: NodeRef, v: i32);
    /// ord52:0x14e7 (relay) / 0x18f2 (dup) — Ord52Build2 (OJ0F84
    /// @ 0x1191/0x125b).
    fn ord52_build2(&mut self, a: NodeRef, b: NodeRef, l1: i32, l2: i32, fresh: NodeRef);
    /// ord51:0x1e3a — Ord51Test (OJ0F84 @ 0x121e).
    fn ord51_test(&mut self, a: NodeRef, b: NodeRef) -> bool;
    /// ord52:0x0f1c — Ord52Add, the 17-word call (OK1417 @ 0x1907,
    /// OP39BE @ 0x3f88).
    fn ord52_add(&mut self, fresh: NodeRef, z: i32, t: NodeRef, s1: i32, s2: i32, w: u16);
    /// ord51:0x0442 — Probe51 -> al (OK1417 @ 0x154d, OP39BE @ 0x39e2).
    fn probe51(&mut self, l: NodeRef) -> bool;
    /// ord51:0x1e1e — Probe51e1e -> al (OO2F79 @ 0x36c6).
    fn probe51e1e(&mut self, it: NodeRef) -> bool;
    /// ord41:0x0dc4 / 0x0ab5 — OL41Init/Done (OK1417).
    fn ol41_init(&mut self, obj: NodeRef);
    fn ol41_done(&mut self, obj: NodeRef, flag: u16);
    /// ord48:0x09d2 / 0x0a42 — OL48Init/Done (OH02EA, OK1417, OO2F79).
    fn ol48_init(&mut self, obj: NodeRef);
    fn ol48_done(&mut self, obj: NodeRef, flag: u16);
    /// ord50:0x1e68 — Ord50Rel35b (OM22E2 Writer22e2 @ 0x23db).
    fn ord50_rel35b(&mut self, h: Option<NodeRef>, local: NodeRef);

    // ---- the ord-44 TU-local near calls (OI/OL/OM call graph) ----
    /// fn 0x0eec — AddRemove94 (OJ0F84's NEAR target).
    fn add_remove94(&mut self, this: NodeRef, id: Option<NodeRef>, add: bool);
    /// fn 0x2004 — Rebuild2004 / Touch2004 (OI/OM's NEAR target).
    fn rebuild2004(&mut self, this: NodeRef);
    /// fn 0x2401 — Gate2401 (OG/OI's NEAR target).
    fn gate_2401(&mut self, this: NodeRef, v: u8);
    /// fn 0x1e01 — Gate1e01 (OI/OL/OM's NEAR target).
    fn gate_1e01(&mut self, this: NodeRef, mode: u16, v: u16);
    /// fn 0x1eba / 0x1f6f — the Split181 apply arms (OI0B6A).
    fn apply_1eba(&mut self, item: Option<NodeRef>, this: NodeRef);
    fn apply_1f6f(&mut self, item: Option<NodeRef>, this: NodeRef);
    /// fn 0x3365 — Scan3365 (OI0B6A Refresh59's NEAR target; the body
    /// lives in OO2F79 and is dispatched through here in the C).
    fn scan_3365(&mut self, this: NodeRef);
    /// fn 0x0eb6 — WriteEb6 (OI0B6A Resync201's NEAR target; the body
    /// is fn12 CellWrite28 in the C render).
    fn write_eb6(&mut self, this: NodeRef);
    /// fn 0x20d8 — Scan20d8 (OL1E01's NEAR target).
    fn scan_20d8(&mut self, this: NodeRef);
    /// fn 0xf84 — AnchorF84, the text-list node maker (OO2F79
    /// @ 0x36e7; the body is OJ0F84's MakerF84).
    fn anchor_f84(&mut self, this: NodeRef, sel: i32);
    /// fn 0x39be — Writer39be (OO2F79 @ 0x370e; the body is OP39BE's).
    fn writer39be(&mut self, this: NodeRef, r0: NodeRef, r1: NodeRef, a: i32, b: i32);

    // ---- the ord-50 world-handle forwarders (ON2A1C) ----
    /// ord50:0x12e5 (ON2A1C Sel12e5 @ 0x2a84).
    fn ord50_sel(&mut self, w: Option<NodeRef>, id: i32, v: u16);
    /// ord50:0x18b9 (ON2A1C Mode18b9 @ 0x2ab5).
    fn ord50_mode(&mut self, w: Option<NodeRef>, a: u16, b: u16, c: u16);
    /// ord10:0x0895 — Ord10Get (ON2A1C Pos1419 @ 0x2ad2).
    fn ord10_get(&mut self) -> u16;
    /// ord50:0x1419 (ON2A1C Pos1419 @ 0x2aeb).
    fn ord50_pos28(&mut self, w: Option<NodeRef>, pos28: Option<NodeRef>, n: u16);
    /// ord15:0x0c5e — Ord15Map (ON2A1C Wrap1b5b @ 0x2b10).
    fn ord15_map(&mut self, v: u8) -> u16;
    /// ord50:0x1b5b (ON2A1C Wrap1b5b @ 0x2b2d).
    fn ord50_wrap(&mut self, w: Option<NodeRef>, a: u16, b: u16, c: u16, d: u16, t: u16);

    // ---- the staged-error block (PL0FF3/SF1510/SC163A) ----
    /// lcall #1 of the staged block (PL0FF3 @ 0x116e; takes the buffer
    /// pair only).
    fn err_fmt1(&mut self, buf: NodeRef);
    /// lcall #2 — THE 13-WORD ABI (PL0FF3 @ 0x1181; SF1510/SC163A use
    /// the same twin with their own msg literals).
    fn err_fmt2(&mut self, msg: u16, zero: u16, buf: NodeRef);
    /// the SF1510 format entry, 10-word ABI (SF1510 @ 0x01575).
    fn fmt_label10(&mut self, src: FieldRef, a: i32, b: i32, msg: u16, w1: u16, w2: u16) -> u16;
    /// the SF1510 Tmp80 class cells (ctor @ 0x0153d, get @ 0x015bd,
    /// construct @ 0x015d5, release @ 0x015f1).
    fn tmp80_ctor(&mut self, obj: NodeRef, cb: i32);
    fn tmp80_get(&mut self, obj: NodeRef);
    fn tmp80_construct(&mut self, obj: NodeRef, a: NodeRef);
    fn tmp80_release(&mut self, a: NodeRef, flag: u16, obj: NodeRef);
    /// the SC163A sscanf-family entry, 12-word ABI (SC163A @ 0x0167a).
    fn scan5(&mut self, b1: &mut [u16; 2], b2: &mut [u16; 2], b3: &mut [u16; 2], b4: &mut [u16; 2], fmt: u16, src: NodeRef) -> u16;
    /// the [0x4f0c]+0x54c api dispatch (AD1730 @ 0x0176e; the six
    /// fields + the ds:0x1dab string).
    fn api_send54c(&mut self, d1: i32, d2: i32, kind: u16, id: u16, state: u16, msg: u16);

    // ---- the proxy vtables (RP0667/PL0FF3/RS136D/BF0D11) ----
    /// the 12 masked per-arm inits of RP0667 (`?proxyInitN(fresh)`,
    /// 2-word call @ 0x0a5c-class).
    fn proxy_init_n(&mut self, fresh: NodeRef);
    /// the ResProxy slot-4 load4(flag, ver, id) (RP0667 @ 0x0a82).
    fn res_proxy_load4(&mut self, fresh: NodeRef, flag: u8, ver: i32, id: u16);
    /// the ResProxy slot-8 store8(dword) (RP0667 @ 0x0b13).
    fn res_proxy_store8(&mut self, fresh: NodeRef, data: i32);
    /// the Proxy slot-4 load4(parent) (PL0FF3 @ 0x11b0).
    fn load_proxy_load4(&mut self, fresh: NodeRef, parent: NodeRef);
    /// the Proxy slot-0xc vt0c(parent) (PL0FF3 @ 0x1327).
    fn load_proxy_vt0c(&mut self, fresh: NodeRef, parent: NodeRef);
    /// the ResProxy slot-8 vt8(node) (RS136D @ 0x01388).
    fn res_release_vt8(&mut self, proxy: NodeRef, node: NodeRef);
    /// the ResProxy slot-0xc vt0c(node) (RS136D @ 0x013b6).
    fn res_release_vt0c(&mut self, proxy: NodeRef, node: NodeRef);
    /// the BufProxy slot-0x10 flush10(node) (BF0D11 @ 0x0d3c).
    fn buf_proxy_flush10(&mut self, proxy: NodeRef, node: NodeRef);

    // ---- HH16 M0.CPP: the module invalidate/clear drivers ----
    /// CheckDirty's in-if masked call (M0 @ 0x001d).
    fn module_invalidate_driver(&mut self);
    /// ClearDirty's in-if masked call (M0 @ 0x0043).
    fn module_clear_driver(&mut self);
    /// ModuleInvalidate's import (M0 @ 0x0073).
    fn invalidate_entry(&mut self, a: u16, b: u16, c: u16, d: u16);
    /// the DISPATCH table entries (M0.CPP `DISPATCH(T, base, slot)`).
    fn dispatch_f0(&mut self, base: (u16, u16), slot: u16) -> u8;
    fn dispatch_f1(&mut self, base: (u16, u16), slot: u16, p: i32) -> u8;
    fn dispatch_f2(&mut self, base: (u16, u16), slot: u16, p1: i32, p2: i32, a: u16, b: u16) -> u8;
    fn dispatch_f3(&mut self, base: (u16, u16), slot: u16, a: u16, b: u16, c: u16) -> u8;
    fn dispatch_f5(&mut self, base: (u16, u16), slot: u16, b: u16) -> u8;

    // ---- HH16 MC3A0.CPP: the token family externs ----
    /// the shared [0x631a] table fetch — R4 C-order (key, off, seg)
    /// (MC3A0 sites 0x050a/0x0567/0x0767/0x095e/0x0b85/0x0cee/0x0d01).
    fn token_table_fetch(&mut self, key: u16, off: u16, seg: u16) -> Option<NodeRef>;
    /// 0x0b5e/0x08b0 — tokenViewOk(the view dword BY VALUE) -> al.
    fn token_view_ok(&mut self, view_pair: i32) -> bool;
    /// 0x0bc0/0x08c2 — tokenTaggedCall(0xfe20, 0xfd80, seg, off).
    fn token_tagged_call(&mut self, tag_hi: u16, tag_lo: u16, seg: u16, off: u16);
    /// the cx=8 record-copy init (MC3A0 sites 0x053b..0x15c4; R4 law:
    /// tokenRec8Init(&rec, q[0]+2, q[1])).
    fn token_rec8_init(&mut self, dst: NodeRef, w0: u16, w1: u16);
    /// TokenEval's arm entries (MC3A0 @ 0x04dc/0x0502; the arm callees
    /// are fixup-masked, named by role).
    fn token_eval_arm15(&mut self, si: u16, view_pt: NodeRef, z1: i32, z2: i32, tok_pair: i32, r_off: u16, r_seg: u16, a4: u16, a5: u16, out_a: NodeRef);
    fn token_eval_arm10(&mut self, si: u16, di: u16, view_pt: NodeRef, r_off: u16, r_seg: u16, a4: u16, a5: u16, out_a: NodeRef);
    /// 0x04a9 — tokenEvalFind(&obj2c, a1) -> dx:ax.
    fn token_eval_find(&mut self, obj: NodeRef, a1: u16) -> Option<NodeRef>;
    /// 0x0480/0x0714/0x0909/0x101a — the obj open (callee pops; FLAG a).
    fn token_obj_open(&mut self, obj: NodeRef) -> u16;
    /// 0x048b/0x071f/0x0914/0x102b — the obj query -> al.
    fn token_obj_query(&mut self, obj: NodeRef, open: u16) -> bool;
    /// 0x0473/0x0707/0x08fc/0x0fce-class — the obj ctors.
    fn token_obj_ctor(&mut self, obj: NodeRef);
    /// 0x0659/0x0666/0x0673 — tokenObjTerm (the shared exit run).
    fn token_obj_term(&mut self, obj: NodeRef);
    /// 0x05f9 — tokenEvalResult2(r->[0], outA dword) -> far.
    fn token_eval_result2(&mut self, word0: u16, out_a: i32) -> Option<NodeRef>;
    /// 0x0615 — tokenEvalQuery3(outA dword, a1) -> dword.
    fn token_eval_query3(&mut self, out_a: i32, a1: u16) -> i32;
    /// 0x0651 — tokenEvalArm3(resLw[0], resLw[1], 1).
    fn token_eval_arm3(&mut self, res_lo: u16, res_hi: u16, one: u16);
    /// TokenCommit's entries (MC3A0 @ 0x0733..0x0838).
    fn token_commit_fetch28(&mut self, obj: NodeRef, si: u16) -> Option<NodeRef>;
    fn token_commit_entry8(&mut self, a2: u16, di: u16, view_pt: NodeRef, off28: u16, seg28: u16, a6: u16, a7: u16, out1c: NodeRef);
    fn token_commit_fetch_c(&mut self, a4: u16) -> Option<NodeRef>;
    fn token_commit_entry3(&mut self, off2: u16, seg2: u16, view_pair: i32) -> Option<NodeRef>;
    fn token_commit_select(&mut self, si: u16, word0: u16);
    fn token_commit_select2(&mut self, si: u16, res: u16);
    fn token_commit_select3(&mut self, si: u16, out1c: i32);
    fn token_commit_release(&mut self, off2: u16, seg2: u16);
    /// TokenDispose's entries (MC3A0 @ 0x092a..0x0a57).
    fn token_dispose_find2(&mut self, obj: NodeRef, w14: u16) -> Option<NodeRef>;
    fn token_dispose_arm10(&mut self, a4: u16, si: u16, view_pair: NodeRef, off28: u16, seg28: u16, w1a: u16, w18: u16, out_a: NodeRef);
    fn token_dispose_fetch_e(&mut self, a6: u16) -> Option<NodeRef>;
    fn token_dispose_move2(&mut self, out_pt: NodeRef, v: i32);
    fn token_dispose_entry3(&mut self, off3: u16, seg3: u16, view_pair: i32) -> Option<NodeRef>;
    fn token_dispose_do4(&mut self, off: u16, seg: u16, out_a1: u16, out_a0: u16);
    fn token_dispose_do4b(&mut self, off: u16, seg: u16, w1a: u16, w18: u16);
    fn token_dispose_release(&mut self, off3: u16, seg3: u16);
    /// 0x0c8e — tokenDropLookup(key) (MC3A0 TokenDrop).
    fn token_drop_lookup(&mut self, key: u16) -> Option<NodeRef>;
    /// 0x0d62 — tokenDiff8(&recA, &recB) -> dx:ax (MC3A0 TokenPopup).
    fn token_diff8(&mut self, a: NodeRef, b: NodeRef) -> Option<NodeRef>;
    /// 0x0da7 — tokenPopupEntry, the 19-word entry (MC3A0 TokenPopup).
    fn token_popup_entry(&mut self, res_off: u16, res_seg: u16, z1: i32, a: u16, c: u16, z2: i32, z3: i32, mode: i32, e: u16, ten: u16, twelve: u16, fourteen: u16, flag: u16, sixteen: u16, eighteen: u16) -> bool;
    /// 0x0db8 — tokenPairRelease (MC3A0 Popup/Menu).
    fn token_pair_release(&mut self, off: u16, seg: u16);
    /// TokenFwd14's entries (MC3A0 @ 0x0de4..0x0e7d).
    fn fwd14_open(&mut self) -> Option<NodeRef>;
    fn fwd14_attach(&mut self, res_off: u16, res_seg: u16, fp_off: u16, fp_seg: u16) -> Option<NodeRef>;
    fn fwd14_table(&mut self, a: u16, off: u16, seg: u16) -> Option<NodeRef>;
    fn fwd14_big(&mut self, res_off: u16, res_seg: u16, z_lo: u16, z_hi: u16, d: u16, e: u16, f: u16, g: u16, h: u16, i: u16, lg: i32, j: u16, k: u16, l: u16, m: u16, zero: u16, n: u16, o: u16) -> bool;
    fn fwd14_result(&mut self, off: u16, seg: u16);
    /// the token init entries (MC3A0 TokenInit2 @ 0x03ec/0x040e).
    fn token_entry_a(&mut self, off: u16, seg: u16) -> Option<NodeRef>;
    fn token_entry_b(&mut self, a1: u16, p2: u16, p3: u16, w14: u16, w16: u16);
    fn token_entry5(&mut self, a: u16, b: u16, c: u16, z1: u16, z2: u16);
    fn token_entry7(&mut self, a: u16, b: u16, c: u16, d: u16, e: u16, z1: u16, z2: u16);
    fn token_entry9(&mut self, a1: u16, a2: u16, z1: i32, z2: i32, v: i32, zlo: u16, zhi: u16, a3: u16, a4: u16);
    /// TokenRaise's entries (MC3A0 @ 0x0ba9..0x0c69).
    fn token_contains(&mut self, inner: Option<NodeRef>, view_pair: i32) -> bool;
    #[allow(clippy::type_complexity)]
    fn token_place(&mut self, a7: i32, a8: u16, cur_off: u16, cur_seg: u16, view_pt: NodeRef, res_off: u16, res_seg: u16, a4: u16, a5: u16, a6: i32, off14: u16, seg14: u16, w16: u16, w18: u16, out_pt: NodeRef) -> bool;
    fn token_move_tagged(&mut self, pt: i32, id: u16);
    fn token_nudge(&mut self, rec: NodeRef, dy: u16, dx: u16);
    /// TokenSpan's entries (MC3A0 @ 0x0ef2/0x0f2f).
    fn span_iterate(&mut self) -> bool;
    fn span_fetch(&mut self, pt: NodeRef);
    /// TokenMenu's entries (MC3A0 @ 0x1045..0x16c6).
    fn token_menu_place_p(&mut self, off_p: u16, seg_p: u16, obj: NodeRef);
    fn token_menu_place12(&mut self, off12: u16, seg12: u16, obj: NodeRef);
    fn token_menu_set70(&mut self, d2: u16, d4: u16, obj: NodeRef);
    fn token_menu_set_f6(&mut self, off: u16, seg: u16, obj: NodeRef);
    fn token_menu_set104(&mut self, obj: NodeRef);
    fn token_menu_start12(&mut self, off_p: u16, seg_p: u16, cur: i32, rect: NodeRef);
    fn token_menu_rect12(&mut self, off12: u16, seg12: u16, w1a: i32, rect: NodeRef);
    fn token_menu_fetch(&mut self, d2: u16, d4: u16) -> Option<NodeRef>;
    /// 0x10f1-0x1116 — tokenMenuPair2 (FLAG b: the twin-lcall fold).
    fn token_menu_pair2(&mut self, t16: Option<NodeRef>, d2: u16, d4: u16) -> Option<NodeRef>;
    /// 0x11bf/0x133e — tokenMenuMeasure(dword recE->[0], &r0) -> dx:ax.
    fn token_menu_measure(&mut self, h: NodeRef, rect: NodeRef) -> i32;
    fn token_menu_delta(&mut self, rect: NodeRef, d1: u16, d2: u16);
    fn token_menu_advance(&mut self, d2: u16, d4: u16, off_p: u16, seg_p: u16, rect: NodeRef, a_off: u16, a_seg: u16);
    fn token_menu_mode7(&mut self);
    fn token_menu_mode2(&mut self);
    fn token_menu_iterate(&mut self) -> bool;
    fn token_menu_probe(&mut self) -> bool;
    fn token_menu_step(&mut self, off_e: u16, seg_e: u16) -> Option<NodeRef>;
    fn token_menu_adjust(&mut self, w16: u16, w18: u16, h: NodeRef) -> bool;
    fn token_menu_rect3(&mut self, x: NodeRef, y: NodeRef, z: NodeRef) -> bool;
    fn token_menu_pair_op(&mut self, d2: u16, d4: u16, seg16: u16, off16: u16, b: NodeRef, a: NodeRef);
    fn token_menu_pair12a(&mut self, off16: u16, seg16: u16, off12: u16, seg12: u16, obj: NodeRef);
    fn token_menu_pair12b(&mut self, off16: u16, seg16: u16, a: NodeRef, b: NodeRef);
    fn token_menu_finish(&mut self, off16: u16, seg16: u16, off_p: u16, seg_p: u16, r: NodeRef, c4: NodeRef);
    fn token_menu_finish5(&mut self, off16: u16, seg16: u16, off_p: u16, seg_p: u16, r: NodeRef);
    fn token_menu_final(&mut self, rect: NodeRef);
    /// TokenQuery's entries (MC3A0 @ 0x1793..0x1854).
    fn query_state(&mut self, a: u16, b: u16) -> Option<NodeRef>;
    fn query_pair(&mut self, r_off: u16, r_seg: u16, a1: u16, a2: u16);
    fn query_verify(&mut self, r1o: u16, r1s: u16, r2o: u16, r2s: u16, r3o: u16, r3s: u16) -> bool;
    fn query_buf(&mut self, a1: u16, a2: u16, a3: u16, a4: u16, buf: NodeRef) -> bool;
    fn query_commit(&mut self, r_off: u16, r_seg: u16, buf: NodeRef);
    fn query_fin(&mut self, r_off: u16, r_seg: u16);
    /// the Sort2Far verify entry (MC3A0 @ 0x18a6/0x18ee; ss:&v far).
    fn sort_verify(&mut self, v: NodeRef);
    /// ord49:0x0ffc — Ord49Q (OP39BE extern; cited, unused in-span).
    fn ord49_q(&mut self, p: NodeRef) -> Option<NodeRef>;
    /// ord1:0x0f52 — CountOf52 (OP39BE Render3c10 @ 0x3c6d).
    fn count_of52(&mut self, w: u16) -> u16;
    /// ord10:0x0db0 / 0x0e98 — the word-char/separator tests (OK1417
    /// Delta441 @ 0x1d0c/0x1d40).
    fn is_word_ch10(&mut self, c: u8) -> bool;
    fn is_sep_ch10(&mut self, c: u8) -> bool;
    /// ord1:0x3fa4 / ord10:0x0f50 — the far frees (OK1417).
    fn far_free1(&mut self, p: NodeRef);
    fn far_free10(&mut self, p: NodeRef);
    /// ord1:0x3f8a — Delete1 (OO2F79 @ 0x36ad).
    fn delete1(&mut self, p: NodeRef);
    // SF1510's Obj80 getter already covered by tmp80_get.
}

/// The chrome machine: the far heap + the DGROUP cells + the host.
pub struct Machine<H: ChromeHost> {
    pub heap: Heap,
    pub g: Globals,
    pub host: H,
}

impl<H: ChromeHost> Machine<H> {
    pub fn new(host: H) -> Self {
        Self {
            heap: Heap::new(),
            g: Globals::default(),
            host,
        }
    }

    /// The EH render's park store (`*(WORD near *)0x14 = parked`) — a
    /// dead store of a never-written frame slot; the port stores the
    /// cell's own value back (the observable is the store, not the
    /// data [VERIFY: compiler-owned slot]).
    fn park_store(&mut self) {
        // the C's EH render: `*(WORD near *)0x14 = parked` — the frame
        // slot it never writes; the store itself is the observable.
        self.g.park = std::mem::take(&mut self.g.park);
    }
}

// ===========================================================================
// BAND 0x10c0 — MAIN16.DLL ord 25: the MenuItem family + the proxies.
// ===========================================================================

pub mod band_10c0 {
    use super::*;

    /// MI025C.CPP @ 0x025c — MenuItemBaseCtor: null -> FarAlloc(0x14);
    /// menuBaseInit18d0; stamp [2]=0, [0]=0x1a36; [0xc]=-1L; [8]=0L;
    /// [4]=0L; gInstCount += 1; return the node (the C's dx:ax writes
    /// the caller's arg slots).
    pub fn MenuItemBaseCtor<H: ChromeHost>(m: &mut Machine<H>, node: Option<NodeRef>) -> Option<NodeRef> {
        let mut node = node;
        if node.is_none() {
            node = m.host.far_alloc(dgroup::SIZE_MENU_ITEM_BASE);
            if node.is_none() {
                return node; // 0x0284 -> 0x02c8 tail
            }
        }
        let n = node.unwrap();
        m.host.menu_base_init18d0(n); // 0x0288
        m.heap.set_u16_at(n, 2, 0); // 0x0299
        m.heap.set_u16_at(n, 0, dgroup::STAMP_MENU_ITEM_BASE); // 0x029f
        m.heap.set_i32_at(n, 0xc, -1); // 0x02a7
        m.heap.set_i32_at(n, 8, 0); // 0x02b3
        m.heap.set_i32_at(n, 4, 0); // 0x02bf
        m.g.g_inst_count = m.g.g_inst_count.wrapping_add(1); // 0x02c8
        node
    }

    /// MI02D8.CPP @ 0x02d8 — MenuItemDtor: gInstCount -= 1; if node:
    /// restamp, menuBaseCleanup191a(node, 0); flags & 1 -> FarFree.
    pub fn MenuItemDtor<H: ChromeHost>(m: &mut Machine<H>, node: Option<NodeRef>, flags: u16) {
        let si = flags;
        m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(1); // 0x02ed
        if let Some(n) = node {
            m.heap.set_u16_at(n, 2, 0); // 0x02fd
            m.heap.set_u16_at(n, 0, dgroup::STAMP_MENU_ITEM_BASE); // 0x0303
            m.host.menu_base_cleanup191a(n, 0); // 0x0308
            if si & 1 != 0 {
                // 0x0318
                m.host.far_free(n);
            }
        }
    }

    /// MI0331.CPP @ 0x0331 — MenuItemCtor: null -> FarAlloc(0x1c);
    /// MenuItemBaseCtor (the push-cs near call); stamp 0x1a2a;
    /// [0x10]=1; [4]=0L; [8]=0L; [0x18]=0L (the owned sub-object cell
    /// MD03EF deletes); [0x12]=id; [0x14]=thing; counter += 1.
    pub fn MenuItemCtor<H: ChromeHost>(m: &mut Machine<H>, node: Option<NodeRef>, id: u16, thing: i32) -> Option<NodeRef> {
        let mut node = node;
        if node.is_none() {
            node = m.host.far_alloc(dgroup::SIZE_MENU_ITEM);
            if node.is_none() {
                return node; // 0x0359 -> 0x03bb tail
            }
        }
        let n = node.unwrap();
        MenuItemBaseCtor(m, node); // 0x035d
        m.heap.set_u16_at(n, 2, 0); // 0x036d
        m.heap.set_u16_at(n, 0, dgroup::STAMP_MENU_ITEM); // 0x0373
        m.heap.set_u16_at(n, 0x10, 1); // 0x037b
        m.heap.set_i32_at(n, 4, 0); // 0x0384
        m.heap.set_i32_at(n, 8, 0); // 0x0390
        m.heap.set_i32_at(n, 0x18, 0); // 0x039c
        m.heap.set_u16_at(n, 0x12, id); // 0x03a8
        m.heap.set_i32_at(n, 0x14, thing); // 0x03b2
        m.g.g_inst_count = m.g.g_inst_count.wrapping_add(1); // 0x03bb
        node
    }

    /// MD03EF.CPP @ 0x03ef — MenuItemDtorEx (the MCD1968 delete shape):
    /// counter -= 1; if node: restamp 0x1a2a; if the owned [0x18] is
    /// live: counter += (WORD)TallyFree(e2, 0), `delete e2` (the ARMED
    /// virtual deleting dtor, vtable slot 0); MenuItemDtor(node, 0);
    /// flags & 1 -> FarFree.
    pub fn MenuItemDtorEx<H: ChromeHost>(m: &mut Machine<H>, node: Option<NodeRef>, flags: u16) {
        let si = flags;
        m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(1); // 0x0410
        if let Some(n) = node {
            m.heap.set_u16_at(n, 2, 0); // 0x0422
            m.heap.set_u16_at(n, 0, dgroup::STAMP_MENU_ITEM); // 0x0428
            let e2 = m.heap.far_at(n, 0x18); // 0x042d
            if let Some(e2) = e2 {
                // 0x0444
                let t = m.host.tally_free(e2, 0);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_add(t as i16 as i32); // 0x045f
                m.host.delete_obj(e2, 3); // 0x046a: push 3; lcall es:[bx]
            }
            MenuItemDtor(m, node, 0); // 0x0485: the push-cs near call
            if si & 1 != 0 {
                // 0x0494
                m.host.far_free(n);
            }
        }
    }

    /// RP0667.CPP @ 0x0667 — ResProxyLoad: the 12-way version-tag
    /// dispatch (arms IN TARGET OFFSET ORDER, each a literal inline
    /// copy — the R2 unroll law; the arm table at 0x0b8c), then the
    /// op==1 slot-4 load4 / op==2 slot-8 store8, op word zeroed at the
    /// tail; returns node->[0x18].
    pub fn ResProxyLoad<H: ChromeHost>(m: &mut Machine<H>, node: NodeRef, flag: u8) -> Option<NodeRef> {
        if m.heap.u16_at(node, 0x10) == 0 {
            // 0x0689
            return m.heap.far_at(node, 0x18); // -> 0x0b40 tail
        }
        let ver = m.heap.i32_at(node, 0x14); // 0x0695
        let fresh: Option<NodeRef>;
        // the 12 arms, target offset order 0x06be..0x09e1 (the arm
        // table: 'ACTN' 'HBBY' 'MOOD' 'ROLE' 'SCNE' 'sndF' 'EXPR' 'VOX'
        // 'AMBT' 'snd ' 'POSE' — each arm's (alloc, counter) pair from
        // the C render).
        if ver == dgroup::TAG_VOX {
            // 0x06be
            fresh = m.host.far_alloc(0x60);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(0x19);
            }
        } else if ver == dgroup::TAG_SND {
            // 0x0707
            fresh = m.host.far_alloc(0x42);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(0xf);
            }
        } else if ver == dgroup::TAG_MOOD {
            // 0x0750
            fresh = m.host.far_alloc(0x42);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(0xf);
            }
        } else if ver == dgroup::TAG_ROLE {
            // 0x0799
            fresh = m.host.far_alloc(0x3f);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(0x10);
            }
        } else if ver == dgroup::TAG_SCNE {
            // 0x07e2
            fresh = m.host.far_alloc(0x20);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(7);
            }
        } else if ver == dgroup::TAG_POSE {
            // 0x082b
            fresh = m.host.far_alloc(0x22);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(7);
            }
        } else if ver == dgroup::TAG_SNDF {
            // 0x0874
            fresh = m.host.far_alloc(0x28);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(7);
            }
        } else if ver == dgroup::TAG_ACTN {
            // 0x08bd
            fresh = m.host.far_alloc(0xb2);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(0x17);
            }
        } else if ver == dgroup::TAG_EXPR {
            // 0x0907
            fresh = m.host.far_alloc(0x22);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(7);
            }
        } else if ver == dgroup::TAG_ACTR {
            // 0x0950
            fresh = m.host.far_alloc(0x46);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(0xb);
            }
        } else if ver == dgroup::TAG_AMBT {
            // 0x0999
            fresh = m.host.far_alloc(0x40);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(0x13);
            }
        } else if ver == dgroup::TAG_HBBY {
            // 0x09e1
            fresh = m.host.far_alloc(0x1e);
            if let Some(f) = fresh {
                m.host.proxy_init_n(f);
                m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(7);
            }
        } else {
            // 0x0a29 default: the assert + a null fresh
            m.host.array_assert(dgroup::LOADMSG_1D6A);
            m.heap.set_far_at(node, 0x18, None); // 0x0a38
            fresh = None;
        }
        if fresh.is_some() {
            m.heap.set_far_at(node, 0x18, fresh);
        }
        // join 0x0a43: read node->[0x18] back through the node
        let stored = m.heap.far_at(node, 0x18)?; // 0x0a46 → 0x0b40 tail
        match m.heap.u16_at(node, 0x10) {
            1 => m.host.res_proxy_load4(stored, flag, ver, m.heap.u16_at(node, 0x12)), // 0x0a5c
            2 => m.host.res_proxy_store8(stored, m.heap.i32_at(node, 0xc)), // 0x0b13
            _ => {}
        }
        m.heap.set_u16_at(node, 0x10, 0); // 0x0b3a
        m.heap.far_at(node, 0x18) // 0x0b40 tail
    }

    /// PL0FF3.CPP @ 0x0ff3 — ProxyLoad: the dense word switch on
    /// node->[0x14]-1 (4 cases + the twin-lcall staged default), then
    /// op==1 slot-4 / op==2 slot-0xc; the tail does NOT zero [0x10]
    /// (the byte-real difference vs RP0667); returns node->[0x16].
    pub fn ProxyLoad<H: ChromeHost>(m: &mut Machine<H>, node: NodeRef) -> Option<NodeRef> {
        if m.heap.u16_at(node, 0x10) == 0 {
            // 0x1015
            return m.heap.far_at(node, 0x16); // -> 0x1349 tail
        }
        let sel = m.heap.u16_at(node, 0x14).wrapping_sub(1); // 0x1021
        let fresh: Option<NodeRef>;
        match sel {
            0 => {
                // 0x1034
                fresh = m.host.far_alloc(0x59);
                if let Some(f) = fresh {
                    m.host.proxy_init_n(f);
                    m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(0xb);
                }
            }
            1 => {
                // 0x107d
                fresh = m.host.far_alloc(0x17);
                if let Some(f) = fresh {
                    m.host.proxy_init_n(f);
                    m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(7);
                }
            }
            2 => {
                // 0x10c6
                fresh = m.host.far_alloc(0x2d);
                if let Some(f) = fresh {
                    m.host.proxy_init_n(f);
                    m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(0xc);
                }
            }
            3 => {
                // 0x110f
                fresh = m.host.far_alloc(0x37);
                if let Some(f) = fresh {
                    m.host.proxy_init_n(f);
                    m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(0x12);
                }
            }
            _ => {
                // 0x1157 the twin-lcall staged block (FLAG a: the
                // target stages call #2's trailing 9 words across
                // call #1 — priced)
                let errbuf = m.heap.alloc(0x20).expect("errbuf"); // [bp-0x42]
                m.host.err_fmt1(errbuf);
                m.host.err_fmt2(dgroup::ERR_19D1, 0, errbuf);
                fresh = None;
            }
        }
        m.heap.set_far_at(node, 0x16, fresh);
        let stored = m.heap.far_at(node, 0x16)?; // 0x119a → 0x1349 tail
        match m.heap.u16_at(node, 0x10) {
            1 => m.host.load_proxy_load4(stored, node), // 0x11b0
            2 => m.host.load_proxy_vt0c(stored, node),  // 0x1327
            _ => {}
        }
        m.heap.far_at(node, 0x16) // 0x1349; [0x10] NOT zeroed
    }

    /// BU0C55.CPP @ 0x0c55 — BufInit: null -> FarAlloc(0x22);
    /// MenuItemBaseCtor; stamp 0x1a1e; [0x10]=1; [0x16]=0L; [0x1e]=-1L;
    /// [0x12]=id; [0x14]=kind; [0x1a]=0L; counter += 1.
    pub fn BufInit<H: ChromeHost>(m: &mut Machine<H>, node: Option<NodeRef>, id: u16, kind: u16) -> Option<NodeRef> {
        let mut node = node;
        if node.is_none() {
            node = m.host.far_alloc(dgroup::SIZE_BUF);
            if node.is_none() {
                return node; // 0x0c7d -> 0x0cdd tail
            }
        }
        let n = node.unwrap();
        MenuItemBaseCtor(m, node); // 0x0c81
        m.heap.set_u16_at(n, 2, 0); // 0x0c91
        m.heap.set_u16_at(n, 0, dgroup::STAMP_BUF); // 0x0c97
        m.heap.set_u16_at(n, 0x10, 1); // 0x0c9f
        m.heap.set_i32_at(n, 0x16, 0); // 0x0ca8
        m.heap.set_i32_at(n, 0x1e, -1); // 0x0cb4
        m.heap.set_u16_at(n, 0x12, id); // 0x0cc0
        m.heap.set_u16_at(n, 0x14, kind); // 0x0cca
        m.heap.set_i32_at(n, 0x1a, 0); // 0x0cd4
        m.g.g_inst_count = m.g.g_inst_count.wrapping_add(1); // 0x0cdd
        node
    }

    /// OB0DD0.CPP @ 0x0dd0 — ObjLoad: BufInit's shape with [0x10]=0 and
    /// [0x16]=thing (the RAW dword store); the id byte lands at
    /// proxy+0x15 (0x0e5a — the write goes through the stored proxy).
    pub fn ObjLoad<H: ChromeHost>(m: &mut Machine<H>, node: Option<NodeRef>, thing: i32, id: u16, kind: u16) -> Option<NodeRef> {
        let si = id;
        let mut node = node;
        if node.is_none() {
            node = m.host.far_alloc(dgroup::SIZE_BUF);
            if node.is_none() {
                return node; // 0x0dfd -> 0x0e6b tail
            }
        }
        let n = node.unwrap();
        MenuItemBaseCtor(m, node); // 0x0e01
        m.heap.set_u16_at(n, 2, 0); // 0x0e11
        m.heap.set_u16_at(n, 0, dgroup::STAMP_BUF); // 0x0e17
        m.heap.set_u16_at(n, 0x10, 0); // 0x0e1f (BufInit sets 1, ObjLoad 0)
        m.heap.set_i32_at(n, 0x16, thing); // 0x0e28 the raw dword
        m.heap.set_i32_at(n, 0x1e, -1); // 0x0e34
        m.heap.set_u16_at(n, 0x12, si); // 0x0e40
        m.heap.set_u16_at(n, 0x14, kind); // 0x0e47
        m.heap.set_i32_at(n, 0x1a, 0); // 0x0e51
        let proxy = m.heap.far_at(n, 0x16).expect("proxy far ptr"); // 0x0e5d
        m.heap.set_u8_at(proxy, 0x15, si as u8); // 0x0e64: the id byte at proxy+0x15
        m.g.g_inst_count = m.g.g_inst_count.wrapping_add(1); // 0x0e6b
        node
    }

    /// RB0BC8.CPP @ 0x0bc8 — ResProxyRelease: [0x10]=1; if [0x18]:
    /// counter += (WORD)TallyFree(fresh, 0); `delete fresh` (the armed
    /// slot-0); [0x18] = 0L.
    pub fn ResProxyRelease<H: ChromeHost>(m: &mut Machine<H>, node: NodeRef) {
        m.heap.set_u16_at(node, 0x10, 1); // 0x0be8
        let fresh = m.heap.far_at(node, 0x18); // 0x0bf1
        if let Some(f) = fresh {
            let t = m.host.tally_free(f, 0); // 0x0c09
            m.g.g_inst_count = m.g.g_inst_count.wrapping_add(t as i16 as i32); // 0x0c15
            m.host.delete_obj(f, 3); // 0x0c20
        }
        m.heap.set_far_at(node, 0x18, None); // 0x0c3e
    }

    /// RS136D.CPP @ 0x136d — ResRelease: op 0 -> slot-8 vt8(node);
    /// op 2 -> slot-0xc vt0c(node) THEN slot-8 vt8(node); op 1 -> no
    /// dispatch (the jne 0x013b4 -> tail).
    pub fn ResRelease<H: ChromeHost>(m: &mut Machine<H>, node: NodeRef) {
        let proxy = m.heap.far_at(node, 0x16);
        let Some(proxy) = proxy else { return };
        match m.heap.u16_at(node, 0x10) {
            0 => m.host.res_release_vt8(proxy, node), // 0x01388
            2 => {
                m.host.res_release_vt0c(proxy, node); // 0x013b6 slot 0xc FIRST
                m.host.res_release_vt8(proxy, node); // 0x013d8 then slot 8
            }
            _ => {}
        }
    }

    /// BS0E7F.CPP @ 0x0e7f — BufSave (the atlas maps "buf_save" but the
    /// body is the MI02D8 pattern chained to the 0x1a1e stamp — a
    /// Buf-family DTOR; the ?-hypothesis label is kept from the C):
    /// counter -= 1; if node: restamp 0x1a1e, MenuItemDtor(node, 0),
    /// flags & 1 -> FarFree.
    pub fn BufSave<H: ChromeHost>(m: &mut Machine<H>, node: Option<NodeRef>, flags: u16) {
        let si = flags;
        m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(1); // 0x0e94
        if let Some(n) = node {
            m.heap.set_u16_at(n, 2, 0); // 0x0ea4
            m.heap.set_u16_at(n, 0, dgroup::STAMP_BUF); // 0x0eaa
            MenuItemDtor(m, node, 0); // 0x0eaf
            if si & 1 != 0 {
                // 0x0ebe
                m.host.far_free(n);
            }
        }
    }

    /// BU1422.CPP @ 0x1422 — BufUnload: the BF0D11 twin WITHOUT the
    /// flush call (the unload arm skips slot-0x10 entirely): if the
    /// proxy's [0x14] dirty byte is set: [0x10]=1, TallyFree+delete,
    /// [0x16]=0L.
    pub fn BufUnload<H: ChromeHost>(m: &mut Machine<H>, node: NodeRef) {
        let proxy = m.heap.far_at(node, 0x16); // 0x01442
        if let Some(p) = proxy {
            if m.heap.u8_at(p, 0x14) != 0 {
                // 0x01451
                m.heap.set_u16_at(node, 0x10, 1); // 0x0145b
                let t = m.host.tally_free(p, 0); // 0x01474
                m.g.g_inst_count = m.g.g_inst_count.wrapping_add(t as i16 as i32);
                m.host.delete_obj(p, 3); // 0x01493
                m.heap.set_far_at(node, 0x16, None); // 0x014ae
            }
        }
    }

    /// BF0D11.CPP @ 0x0d11 — BufFlushRelease: if the proxy is live and
    /// its [0x14] dirty byte set -> slot-0x10 flush10(node); else
    /// [0x10]=1; then TallyFree + `delete proxy`; [0x16] = 0L.
    pub fn BufFlushRelease<H: ChromeHost>(m: &mut Machine<H>, node: NodeRef) {
        let proxy = m.heap.far_at(node, 0x16);
        if let Some(p) = proxy {
            if m.heap.u8_at(p, 0x14) != 0 {
                // 0x0d2e
                m.host.buf_proxy_flush10(p, node); // 0x0d3c slot 0x10
            } else {
                m.heap.set_u16_at(node, 0x10, 1); // 0x0d63
            }
        }
        let proxy = m.heap.far_at(node, 0x16); // 0x0d69 the re-fetch
        if let Some(p) = proxy {
            let t = m.host.tally_free(p, 0); // 0x0d7c
            m.g.g_inst_count = m.g.g_inst_count.wrapping_add(t as i16 as i32);
            m.host.delete_obj(p, 3); // 0x0d9b the ARMED delete
        }
        m.heap.set_far_at(node, 0x16, None); // 0x0db9
    }

    /// AD1730.CPP @ 0x1730 — ApiBufSend: the [0x4f0c]+0x54c dispatch —
    /// the field dump (id, kind, two dwords, the state word + the
    /// ds:0x1dab message cell), 9-word push block.
    pub fn ApiBufSend<H: ChromeHost>(m: &mut Machine<H>, node: NodeRef) {
        m.host.api_send54c(
            m.heap.i32_at(node, 0x1e), // 0x01744
            m.heap.i32_at(node, 0x1a), // 0x0174c
            m.heap.u16_at(node, 0x14), // 0x01754
            m.heap.u16_at(node, 0x12), // 0x0175b
            m.heap.u16_at(node, 0x10), // 0x01762
            dgroup::BUFSTR_1DAB,       // 0x01766
        );
    }

    /// SF1510.CPP @ 0x1510 — ScanFmt1510 (the GA0048 Z1-class with a
    /// FORMAT call): Tmp80 local(0x80); fmtLabel10 on B's fields; r==-1
    /// -> the twin-lcall staged error; tmp80 get/construct/release
    /// ((A, 2, &local)); tally += 4; return A.
    pub fn ScanFmt1510<H: ChromeHost>(m: &mut Machine<H>, a: NodeRef, b: NodeRef) -> NodeRef {
        let local = m.heap.alloc(0x10).expect("Tmp80"); // [bp-0x12]
        m.host.tmp80_ctor(local, 0x80); // 0x01532
        let fmt_r = m.host.fmt_label10(
            (b, 0x12),
            m.heap.i32_at(b, 0x1a), // 0x015e
            m.heap.i32_at(b, 0x1e), // 0x0166
            dgroup::FMT_1D8B,       // 0x016b
            0,
            0,
        );
        if fmt_r == u16::MAX {
            // 0x01580 the twin-lcall staged block (FLAG a)
            let errbuf = m.heap.alloc(0x10).expect("errbuf"); // [bp-0x38]
            m.host.err_fmt1(errbuf); // 0x01586
            m.host.err_fmt2(dgroup::ERR_1BBF, 0, errbuf); // 0x015b0
        }
        m.host.tmp80_get(local); // 0x015b8
        m.host.tmp80_construct(local, a); // 0x015ca ARM 0xe
        m.host.tmp80_release(a, 2, local); // 0x015e8 (A, 2, &local)
        m.g.g_inst_count = m.g.g_inst_count.wrapping_add(4); // 0x015fe
        m.park_store(); // 0x01606 the ss:[0x14] park
        a // 0x0160d: return A (dx:ax)
    }

    /// SC163A.CPP @ 0x163a — BufScanCreate: scan5's four output pairs;
    /// r != 4 -> the twin-lcall staged error (the 0x19d1 string);
    /// FarAlloc(0x22) + BufInit(fresh, b1 pair) + counter -= 3;
    /// fresh->[0x1e] = b4; fresh->[0x1a] = b3; return fresh.
    pub fn BufScanCreate<H: ChromeHost>(m: &mut Machine<H>, src: NodeRef) -> Option<NodeRef> {
        let mut b1 = [0u16; 2];
        let mut b2 = [0u16; 2];
        let mut b3 = [0u16; 2];
        let mut b4 = [0u16; 2];
        let scan_r = m.host.scan5(&mut b1, &mut b2, &mut b3, &mut b4, dgroup::SCANSTR_1D9B, src);
        if scan_r != 4 {
            // 0x01685 the twin-lcall staged block (FLAG a)
            let errbuf = m.heap.alloc(0x10).expect("errbuf"); // [bp-0x34]
            m.host.err_fmt1(errbuf); // 0x0168b
            m.host.err_fmt2(dgroup::ERR_19D1, 0, errbuf); // 0x016b5
        }
        let fresh = m.host.far_alloc(dgroup::SIZE_BUF); // 0x016bd
        if let Some(f) = fresh {
            BufInit(m, Some(f), b1[0], b1[1]); // 0x016d6 the push-cs near
            m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(3); // 0x016e9
        }
        let Some(f) = fresh else { return fresh };
        m.heap.set_i32_at(f, 0x1e, (b4[0] as i32) | ((b4[1] as i32) << 16)); // 0x01706
        m.heap.set_i32_at(f, 0x1a, (b3[0] as i32) | ((b3[1] as i32) << 16)); // 0x01712
        Some(f) // 0x0171b
    }

    /// ZB0048.CPP — MenuEntryInit unit 1 (the Z1/Z2/Z3 trio; the
    /// MEI1380 ROUND-6 Z-class; byte-identical to seg-27/ord-24's
    /// copies). Z1 @ 0x0048: EntryInit10(node, EntryQuery(&obj, key));
    /// release(&obj, 2); tally += 4.
    pub fn MenuEntryInit1<H: ChromeHost>(m: &mut Machine<H>, node: NodeRef, src: NodeRef, key: NodeRef) -> NodeRef {
        let obj = m.heap.alloc(0x10).expect("MenuEntry"); // the local
        let _ = m.host.text_list_init(obj, Some(src)); // the ctor arm (EntryInit10 = the MenuEntry(void far*) ctor)
        let entry = m.host.entry_query(obj, key); // 0x008d
        m.host.entry_init10(node, entry); // 0x0075
        m.host.entry_release(obj, 2); // 0x00b9
        m.g.g_inst_count = m.g.g_inst_count.wrapping_add(4); // 0x00c6 tally += 4
        node
    }

    /// ZB0048 Z2 @ 0x011a — MenuEntryInitList1: through
    /// TextListInit(&obj, list) then Z1.
    pub fn MenuEntryInitList1<H: ChromeHost>(m: &mut Machine<H>, node: NodeRef, list: NodeRef, key: NodeRef) -> NodeRef {
        let obj = m.heap.alloc(0x10).expect("MenuEntry");
        let tl = m.host.text_list_init(obj, Some(list)); // 0x014d
        MenuEntryInit1(m, node, tl.unwrap_or(node), key);
        m.host.entry_release(obj, 2); // 0x01ad
        node
    }

    /// ZB0048 Z3 @ 0x01d9 — MenuEntryInitKey1: the middle parameter is
    /// never read (the FLAG, byte-pinned); TextListInit(&obj, key).
    pub fn MenuEntryInitKey1<H: ChromeHost>(m: &mut Machine<H>, node: NodeRef, dead: Option<NodeRef>, key: NodeRef) -> NodeRef {
        let _ = dead;
        let obj = m.heap.alloc(0x10).expect("MenuEntry");
        let tl = m.host.text_list_init(obj, Some(key)); // 0x0206
        MenuEntryInit1(m, node, tl.unwrap_or(node), key);
        m.host.entry_release(obj, 2); // 0x0226
        node
    }
}

// ===========================================================================
// BAND 0x10e0 — MAIN16.DLL ord 29: the menu-base + stage band.
// ===========================================================================

pub mod band_10e0 {
    use super::*;

    /// FG025C.CPP fn03 @ 0x025c — MenuBaseOff: return null.
    pub fn MenuBaseOff() -> Option<NodeRef> {
        None
    }

    /// FG025C fn04 @ 0x0533 — MenuBaseSel: the [bp+6]->+0x14 word
    /// compare; `sel != 3` -> 0 else 1.
    pub fn MenuBaseSel<H: ChromeHost>(m: &mut Machine<H>, mb: NodeRef) -> u8 {
        let sel = m.heap.u16_at(mb, 0x14); // 0x0545
        if sel != 3 {
            0
        } else {
            1
        }
    }

    /// FG025C fn05 @ 0x06ba — MenuFwd41w: the 41-B forwarder twin.
    pub fn MenuFwd41w<H: ChromeHost>(m: &mut Machine<H>, a: NodeRef, b: i32) {
        m.host.menu_fwd41(a, b);
    }

    /// FH06E3.CPP fn06 @ 0x06e3 — MenuBaseArm: the ELEVEN MenuField1
    /// sites in the C's TRUE offset row (0x67, 0x5d, 0x71, 0x7b, 0x8f,
    /// 0x85, 0x99, 0xa3, 0xad, 0xb7, 0xc1 — NOT sorted), then
    /// MenuBaseRefresh.
    pub fn MenuBaseArm<H: ChromeHost>(m: &mut Machine<H>, mb: NodeRef, _a: i32) {
        for off in [0x67u16, 0x5d, 0x71, 0x7b, 0x8f, 0x85, 0x99, 0xa3, 0xad, 0xb7, 0xc1] {
            m.host.menu_field1((mb, off));
        }
        m.host.menu_base_refresh(mb); // 0x07ba
    }

    /// FH06E3 fn07 @ 0x07cc — MenuBaseArm2: three MenuField2 (0x27/
    /// 0x39/0x4b) then the eleven MenuField1b (0x67..0xc1) — FOURTEEN
    /// 1-arg sites.
    pub fn MenuBaseArm2<H: ChromeHost>(m: &mut Machine<H>, mb: NodeRef, _a: i32) {
        m.host.menu_field2((mb, 0x27)); // 0x07dd
        m.host.menu_field2((mb, 0x39));
        m.host.menu_field2((mb, 0x4b));
        for off in [0x67u16, 0x5d, 0x71, 0x7b, 0x8f, 0x85, 0x99, 0xa3, 0xad, 0xb7, 0xc1] {
            m.host.menu_field1b((mb, off), mb); // 0x0813..0x08c7
        }
    }

    /// FH06E3 fn08 @ 0x08dd — MenuBaseGray: three MenuField2b.
    pub fn MenuBaseGray<H: ChromeHost>(m: &mut Machine<H>, mb: NodeRef, _a: i32) {
        m.host.menu_field2b((mb, 0x27), mb); // 0x08ee
        m.host.menu_field2b((mb, 0x39), mb);
        m.host.menu_field2b((mb, 0x4b), mb);
    }

    /// FI0928.CPP fn09 @ 0x0928 — MenuBaseDelta: mb+0x10 += (WORD)dy;
    /// mb+0x12 += dx (the position-delta accumulator, wrapping).
    pub fn MenuBaseDelta<H: ChromeHost>(m: &mut Machine<H>, mb: NodeRef, dy: i32, dx: u16) {
        let v = m.heap.u16_at(mb, 0x10).wrapping_add(dy as u16); // 0x093f
        m.heap.set_u16_at(mb, 0x10, v);
        let w = m.heap.u16_at(mb, 0x12).wrapping_add(dx); // 0x0949
        m.heap.set_u16_at(mb, 0x12, w);
    }

    /// FI0928 fn10 @ 0x0951 — MenuBaseMode: mode==3 -> the NINE-field
    /// MenuField1b sweep; `m != 2` -> arm +0x5d; `m != 1` -> arm +0x67;
    /// the dup cmp [bx+0x14],3 tail (zero-disp jcc pair).
    pub fn MenuBaseMode<H: ChromeHost>(m: &mut Machine<H>, mb: NodeRef, mode: u16) {
        let mm = mode; // si 0x0963
        if mm == 3 {
            // 0x096e
            for off in [0x7bu16, 0x71, 0x8f, 0x99, 0xa3, 0xad, 0xb7, 0xc1, 0x85] {
                m.host.menu_field1b((mb, off), mb); // 0x0972..0x0a02
            }
        }
        if mm != 2 {
            // 0x0a17
            m.host.menu_field1b((mb, 0x5d), mb); // 0x0a19
        }
        if mm != 1 {
            // 0x0a2e
            m.host.menu_field1b((mb, 0x67), mb); // 0x0a30
        }
    }

    /// FJ0A51.CPP fn11 @ 0x0a51 — MenuBaseApply: the enable-compute
    /// sweep. MenuBaseTick; [0x14]==3 skips the Field2b/SetCell head;
    /// then the per-cell ENABLE computes with the [0x4f5c] DemoFlag
    /// gate and the StagePtr+0x2f gr gate; returns nothing.
    pub fn MenuBaseApply<H: ChromeHost>(m: &mut Machine<H>, mb: NodeRef, a: u16) {
        let mode = a;
        m.host.menu_base_tick(mb, a); // 0x0a63
        if m.heap.u16_at(mb, 0x14) == 3 {
            // 0x0a7c je 0xb56
            // (fields)
        } else {
            m.host.menu_field2b((mb, 0x27), mb); // 0x0a8a
            m.host.menu_field2b((mb, 0x39), mb);
            m.host.menu_field2b((mb, 0x4b), mb);
            m.host.menu_set_cell3((mb, 0x7b), mb, 1); // 0x0ab6
            m.host.menu_set_cell3((mb, 0x71), mb, 1);
            m.host.menu_set_cell3((mb, 0x8f), mb, 1);
            m.host.menu_set_cell3((mb, 0x99), mb, 1);
            m.host.menu_set_cell3((mb, 0xa3), mb, 1);
            m.host.menu_set_cell3((mb, 0xad), mb, 1);
            m.host.menu_set_cell3((mb, 0xb7), mb, 1);
            m.host.menu_set_cell3((mb, 0xc1), mb, 1); // 0x0b42
        }
        // fields:
        if mode == 2 {
            // 0x0b59
            m.host.menu_set_cell3((mb, 0x5d), mb, 1);
        }
        if mode == 1 {
            // 0x0b77
            m.host.menu_set_cell3((mb, 0x67), mb, 1);
        }
        m.host.menu_set_cell3((mb, 0x5d), mb, u16::from(mode == 2)); // 0x0b92
        m.host.menu_set_cell3((mb, 0x67), mb, u16::from(mode == 1));
        m.host.menu_set_cell3((mb, 0x7b), mb, u16::from(mode == 2));
        m.host.menu_set_cell3((mb, 0x71), mb, u16::from(mode != 3));
        m.host.menu_set_cell3(
            (mb, 0x8f),
            mb,
            u16::from(mode == 2 && m.g.demo_flag != 0), // 0x0c2c the DemoFlag gate
        );
        m.host.menu_set_cell3((mb, 0x99), mb, u16::from(mode == 2));
        m.host.menu_set_cell3((mb, 0xa3), mb, u16::from(mode == 2));
        m.host.menu_set_cell3((mb, 0xad), mb, u16::from(mode == 2));
        let mut gr = 0u16; // 0x0cb9
        if mode == 1 {
            // 0x0cbd
            if let Some(st) = m.g.stage_ptr {
                if m.heap.u8_at(st, 0x2f) == 0 {
                    gr = 1; // 0x0cda
                }
            }
        } else if mode == 2 {
            gr = 1; // 0x0cea
        }
        m.host.menu_set_cell3((mb, 0xb7), mb, gr); // 0x0cee
        m.host.menu_set_cell3((mb, 0xc1), mb, u16::from(mode == 2)); // 0x0d04
    }

    /// FK0D39.CPP fn12 @ 0x0d39 — MenuBaseNull: return null.
    pub fn MenuBaseNull() -> Option<NodeRef> {
        None
    }

    /// FK0D39 fn13 @ 0x0d50 — MenuStub13: the bare CHK stub (DGROUP
    /// 0x2046), the -w-par law.
    pub fn MenuStub13() {}

    /// FK0D39 fn14 @ 0x0dc5 — SceneCheck: scene->[0x17]==0 ->
    /// FarAlloc(0x1e)+SceneThingNew30(0xcd), tally -= 3; else
    /// FarAlloc(0x32)+PropNew9(0xcc), tally -= 7; gCache = cell;
    /// CachePut; live -> ObjDrop(tally +=) + ObjFree + gCache = 0;
    /// return gCache.
    pub fn SceneCheck<H: ChromeHost>(m: &mut Machine<H>) -> Option<NodeRef> {
        let sc = m.host.scene_get2(m.g.h_4f50); // 0x0dea
        let cell = match sc {
            Some(sc) if m.heap.u16_at(sc, 0x17) == 0 => {
                // 0x0dfb the scene-missing arm
                let c = m.host.far_alloc(0x1e); // 0x0e0d
                if let Some(c) = c {
                    m.host.scene_thing_new30(c, dgroup::TAG_SCENE_THING); // 0x0e26
                    m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(3);
                }
                c
            }
            _ => {
                let c = m.host.far_alloc(0x32); // 0x0e4d
                if let Some(c) = c {
                    m.host.prop_new9(c, dgroup::TAG_PROP); // 0x0e66
                    m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(7);
                }
                c
            }
        };
        m.g.cache = cell; // 0x0e8b
        if let Some(c) = m.g.cache {
            m.host.cache_put(c); // 0x0e92
        }
        if let Some(c) = m.g.cache {
            // 0x0ea2
            let d = m.host.obj_drop(c, 0);
            m.g.g_inst_count = m.g.g_inst_count.wrapping_add(d as i16 as i32);
            m.host.obj_free(c);
            m.g.cache = None; // 0x0ef3
        }
        m.g.cache
    }

    /// FL0F0A.CPP fn15 @ 0x0f0a — StageClose: StagePtr live ->
    /// StageAbort; ScriptWinClose([0x4f4c], 2).
    pub fn StageClose<H: ChromeHost>(m: &mut Machine<H>) {
        if let Some(st) = m.g.stage_ptr {
            m.host.stage_abort(st); // 0x0f2b
        }
        m.host.script_win_close(m.g.h_4f4c, 2); // 0x0f35
    }

    /// FL0F0A fn16 @ 0x0f8b — StageOpen: FarAlloc(0x7e9) ->
    /// StageInit50(0xc9), tally -= 3; gCache2 = cell; CachePut; live ->
    /// ObjDrop/ObjFree + null; return gCache2.
    pub fn StageOpen<H: ChromeHost>(m: &mut Machine<H>) -> Option<NodeRef> {
        let cell = m.host.far_alloc(0x7e9); // 0x0fa8
        if let Some(c) = cell {
            m.host.stage_init50(c, dgroup::TAG_STAGE50); // 0x0fc2
            m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(3);
        }
        m.g.cache = cell; // 0x0fe1
        if let Some(c) = m.g.cache {
            m.host.cache_put(c); // 0x0fee
        }
        if let Some(c) = m.g.cache {
            let d = m.host.obj_drop(c, 0);
            m.g.g_inst_count = m.g.g_inst_count.wrapping_add(d as i16 as i32);
            m.host.obj_free(c);
            m.g.cache = None; // 0x1047
        }
        m.g.cache
    }

    /// FL0F0A fn17 @ 0x105e — ScriptGotoW: ScriptGoto(*(far*)(p+4),
    /// line).
    pub fn ScriptGotoW<H: ChromeHost>(m: &mut Machine<H>, p: NodeRef, line: u16) {
        m.host.script_goto(m.heap.far_at(p, 4), line); // 0x107d
    }

    /// FL0F0A fn18 @ 0x1089 — ScriptGoto2: the dead middle word, the
    /// push-cs near twin of fn17.
    pub fn ScriptGoto2<H: ChromeHost>(m: &mut Machine<H>, p: NodeRef, dead: u16, line: u16) {
        let _ = dead;
        ScriptGotoW(m, p, line);
    }

    /// FL0F0A fn19 @ 0x10ae — ScriptSendW: the [0x4f0c]+0x2c vcall
    /// (arg spills through [bp-4]).
    pub fn ScriptSendW<H: ChromeHost>(m: &mut Machine<H>, p: NodeRef, arg: u16) {
        let a = arg; // [bp-4] 0x10c3
        m.host.script_send(p, a); // 0x10da
    }

    /// FM10EC.CPP fn20 @ 0x10ec — MenuBaseEnable: the THIRTEEN-cell
    /// enable sweep; polarity per arm from the jcc (jne = require
    /// on==0, je = require on!=0; the mode word is read INLINE per arm
    /// — no hoisted local, the R1-hoist law); then ScriptSend19(mb,
    /// dead) [fn19 same-TU]; return 1.
    pub fn MenuBaseEnable<H: ChromeHost>(m: &mut Machine<H>, mb: NodeRef, on: u8, dead: u16) -> u8 {
        let mode = m.heap.u16_at(mb, 0x14); // the per-arm inline MODE read
        let arm = |on_zero: bool, mode_eq: Option<u16>| -> u16 {
            let mode_ok = match mode_eq {
                Some(k) => mode == k,
                None => mode != 3,
            };
            u16::from((on == 0) == on_zero && mode_ok)
        };
        m.host.menu_set_cell((mb, 0x8f), arm(true, Some(2))); // 0x1103
        m.host.menu_set_cell((mb, 0x85), arm(false, Some(2)));
        m.host.menu_set_cell2((mb, 0x8f), arm(true, Some(2)));
        m.host.menu_set_cell2((mb, 0x85), arm(false, Some(2)));
        m.host.menu_set_cell2((mb, 0x5d), arm(true, Some(2)));
        m.host.menu_set_cell2((mb, 0x67), arm(true, Some(1)));
        m.host.menu_set_cell2((mb, 0x7b), arm(true, Some(2)));
        m.host.menu_set_cell2((mb, 0x71), arm(true, None)); // mode != 3
        m.host.menu_set_cell2((mb, 0x99), arm(true, Some(2)));
        m.host.menu_set_cell2((mb, 0xa3), arm(true, Some(2)));
        m.host.menu_set_cell2((mb, 0xad), arm(true, Some(2)));
        m.host.menu_set_cell2((mb, 0xb7), arm(true, Some(2)));
        m.host.menu_set_cell2((mb, 0xc1), arm(true, Some(2)));
        ScriptSendW(m, mb, dead); // 0x1328 the push-cs near (fn19)
        1 // 0x132f mov ax,1
    }

    /// FM10EC fn21 @ 0x1336 — MenuPing: PlayPing([0x4f50]).
    pub fn MenuPing<H: ChromeHost>(m: &mut Machine<H>) {
        m.host.play_ping(m.g.h_4f50); // 0x134f
    }

    /// FM10EC fn22 @ 0x135b — ScriptWinShowW: ScriptWinShow([0x4f4c], 3)
    /// through the seg50:0x0e6e cell (the mode-3 form of ScriptWinClose).
    pub fn ScriptWinShowW<H: ChromeHost>(m: &mut Machine<H>) {
        m.host.script_win_show(m.g.h_4f4c, 3); // 0x136c..0x137b
    }

    /// FO13C4.CPP fn23 @ 0x13c4 — StageAlloc: FarAlloc(0x1c).
    pub fn StageAlloc<H: ChromeHost>(m: &mut Machine<H>) -> Option<NodeRef> {
        m.host.far_alloc(0x1c) // 0x013e1
    }

    /// FO13C4 fn24 @ 0x1496 — CacheCheck: CacheLoad(0L, 0L) with the
    /// dx:ax result dropped.
    pub fn CacheCheck<H: ChromeHost>(m: &mut Machine<H>) {
        let _ = m.host.cache_load(None, 0); // 0x014a7
    }

    /// FO13C4 fn25 @ 0x14f2 — StageOpen53: FarAlloc(0x16) ->
    /// StageInit53(0xd0), tally -= 3; gCache3 = cell; CachePut; live ->
    /// ObjDrop/ObjFree + null; return gCache3.
    pub fn StageOpen53<H: ChromeHost>(m: &mut Machine<H>) -> Option<NodeRef> {
        let cell = m.host.far_alloc(0x16); // 0x0150f
        if let Some(c) = cell {
            m.host.stage_init53(c, dgroup::TAG_STAGE53); // 0x01528
            m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(3);
        }
        m.g.cache = cell; // 0x01547
        if let Some(c) = m.g.cache {
            m.host.cache_put(c); // 0x01554
        }
        if let Some(c) = m.g.cache {
            let d = m.host.obj_drop(c, 0);
            m.g.g_inst_count = m.g.g_inst_count.wrapping_add(d as i16 as i32);
            m.host.obj_free(c);
            m.g.cache = None; // 0x015b5
        }
        m.g.cache
    }

    /// FP15CC.CPP fn26 @ 0x15cc — LoopSet: StagePtr live ->
    /// StageLoop(1); ScriptWinShow([0x4f4c], 1).
    pub fn LoopSet<H: ChromeHost>(m: &mut Machine<H>, _on: u16) {
        if let Some(st) = m.g.stage_ptr {
            m.host.stage_loop(st, 1); // 0x015ef
        }
        m.host.script_win_show(m.g.h_4f4c, 1); // 0x015f7
    }

    /// FP15CC fn27 @ 0x160d — LoopReset: same shape, arg 0.
    pub fn LoopReset<H: ChromeHost>(m: &mut Machine<H>) {
        if let Some(st) = m.g.stage_ptr {
            m.host.stage_loop(st, 0); // 0x01630
        }
        m.host.script_win_show(m.g.h_4f4c, 1); // 0x01638
    }

    /// FP15CC fn28 @ 0x164e — MenuPing2: MenuPing44([0x4f50]).
    pub fn MenuPing2<H: ChromeHost>(m: &mut Machine<H>) {
        m.host.menu_ping44(m.g.h_4f50); // 0x01667
    }

    /// FQ18D0.CPP fn29 @ 0x18d0 — MenuBaseNew: null -> FarAlloc(4);
    /// vt pair = 0x1ae8 (the seg-self fixup + the literal); counter += 1.
    pub fn MenuBaseNew<H: ChromeHost>(m: &mut Machine<H>, thisp: Option<NodeRef>) -> Option<NodeRef> {
        let mut p = thisp;
        if p.is_none() {
            p = m.host.far_alloc(4); // 0x018e8
            if p.is_none() {
                return p;
            }
        }
        m.heap.set_i32_at(p.unwrap(), 0, dgroup::VT_1AE8); // 0x018fc
        m.g.g_inst_count = m.g.g_inst_count.wrapping_add(1); // 0x0190a
        p
    }

    /// FQ18D0 fn30 @ 0x191a — MenuBaseFree: counter -= 1; vt reset;
    /// flag & 1 -> FarFree.
    pub fn MenuBaseFree<H: ChromeHost>(m: &mut Machine<H>, p: Option<NodeRef>, flag: u16) {
        let f = flag;
        m.g.g_inst_count = m.g.g_inst_count.wrapping_sub(1);
        let Some(p) = p else { return }; // 0x0193a
        m.heap.set_i32_at(p, 0, dgroup::VT_1AE8); // 0x0193f
        if f & 1 != 0 {
            m.host.far_free(p); // 0x01950
        }
    }

    /// FQ18D0 fn31 @ 0x1963 — MenuMsgW: the [0x4f0c]+0x54c vcall with
    /// the ds:0x2046 literal.
    pub fn MenuMsgW<H: ChromeHost>(m: &mut Machine<H>, lit: i32) {
        m.host.api_msg(dgroup::MSG_2046, lit); // 0x0197e
    }

    /// FQ18D0 fn32 @ 0x198e — MenuBaseNew1: MenuBaseNew then
    /// MenuMsg(ds:0x2053); counter += 1; return this.
    pub fn MenuBaseNew1<H: ChromeHost>(m: &mut Machine<H>, thisp: Option<NodeRef>, _lit: i32) -> Option<NodeRef> {
        let mut p = thisp;
        if p.is_none() {
            p = m.host.far_alloc(4); // 0x019a6
            if p.is_none() {
                return p;
            }
        }
        m.heap.set_i32_at(p.unwrap(), 0, dgroup::VT_1AE8);
        MenuMsgW(m, (dgroup::MSG_2053) as i32); // 0x019c8 push cs; call
        m.g.g_inst_count = m.g.g_inst_count.wrapping_add(1); // 0x019d3
        p
    }

    /// FR19E3.CPP fns 33-38 — the six bool getters (Q1..Q3 return 1,
    /// Q4..Q6 return 0; the 23-B getter family).
    pub fn Q1() -> u8 {
        1
    }
    pub fn Q2() -> u8 {
        1
    }
    pub fn Q3() -> u8 {
        1
    }
    pub fn Q4() -> u8 {
        0
    }
    pub fn Q5() -> u8 {
        0
    }
    pub fn Q6() -> u8 {
        0
    }

    /// FR19E3 fn39 @ 0x1a6d — HelpMsgW: the [0x4f0c]+0x554 vcall with
    /// the ds:0x2073 literal.
    pub fn HelpMsgW<H: ChromeHost>(m: &mut Machine<H>, lit: i32) {
        m.host.api_help(dgroup::MSG_2073, lit); // 0x01a79
    }

    /// FR19E3 fn40 @ 0x1a98 — HelpBuild: si==0 skips; RecFmt(buf,
    /// ds:0x2080, dst.hi, dst.lo, si); MenuMsg(buf) [fn31 same-TU].
    pub fn HelpBuild<H: ChromeHost>(m: &mut Machine<H>, dst: i32, src: u16) {
        let buf = m.heap.alloc(0x80).expect("help buf"); // [bp-0x82]
        let s = src; // si 0x01aab
        if s == 0 {
            return; // 0x01aae
        }
        let _ = m.host.rec_fmt(buf, dgroup::FMT_2080, (dst >> 16) as u16, dst as u16, s); // 0x01ac3
        MenuMsgW(m, m.heap.i32_at(buf, 0)); // 0x01ad1 push cs; call
    }

    /// ZL0048.CPP — MenuEntryInit unit 1 (the Z-trio twin in ord 29;
    /// bodies = the PROVEN GA0048 render verbatim, as ZB0048).
    pub use super::band_10c0::{MenuEntryInit1, MenuEntryInitKey1, MenuEntryInitList1};
}


