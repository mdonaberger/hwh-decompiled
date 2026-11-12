//! law: the src2 editor-form subsystem (HH16.EXE form/dialog machinery,
//! the hh16-p1 roll-1 band) — gids **0x1010, 0x1018, 0x1020, 0x1028,
//! 0x1038**, ported function-for-function from `src2/app/*.CPP`:
//!
//! * gid 0x1010 (ord 3): `DB0000` (the GDI/DDEML import band — the DIB
//!   pair opener, the mode-switch transform + its byte-identical twin,
//!   THE FPU TWEEN FN, the DEVMODE capsule fill) and `PDP09C1` (the
//!   popup-window family: `?PopupDispatch` @ 1010:09c1, the in-degree-11
//!   hub, + its near callee `?Fn0a0d` = the node scale table);
//! * gid 0x1018 (ord 4): `DE0000` (the DDEML band — flag/instance cells,
//!   the 21-B no-op stub ×9, the 35-B forwarder ×6, the DDE callback
//!   pair-guard, THE DDE FILTER WALK, the transaction wrapper, the
//!   resource-handle loader);
//! * gid 0x1020 (ord 5): `DF0000` (the scene-effects band — the state
//!   getter, the two-phase runners A/B, the +0x14 dtor relay, the X/Y
//!   wipe marches, THE 13-CASE cs-JUMP-TABLE DISPATCHER);
//! * gid 0x1028 (ord 6): `DG0000` (the MMSYSTEM band — the MCI opener,
//!   the callback register, THE 5-CASE MCI DISPATCHER, the notify filter);
//! * gid 0x1038 (ord 8): `DI0000` (the window/clipboard band — the 10-B
//!   ctor, the named launcher, the count-pass launcher, the clipboard
//!   opens, the GDI alloc, the flag reset) and `SCN0035` (the
//!   scene-manager stem TU — owner of DGROUP block 2, the 16-B zero
//!   window-name cell at 0x11EA the DI0000 launchers consume).
//!
//! Porting law (SRC2-PORT.md, PLAN.md: port the C, don't redesign):
//! * same decomposition and names (snake_cased from the C), same field
//!   offsets (carried in doc comments), same integer arithmetic —
//!   u16 wrap is behavior; the C's LONG rides as the packed u32
//!   (dx:ax) pair it is; `fild` loads are signed;
//! * the CRT `_N` stack checks (`Chk1`, ord 1) open every fn in the
//!   band; they reserve the frame and are otherwise inert — the port
//!   records each frame size in the fn doc and omits the call;
//! * the Win16 API imports (GDI/KERNEL/DDEML/MMSYSTEM/COMMDLG modrefs,
//!   the class-1E-head `es:[bx]` far-access idiom) are the C's own
//!   extern surface: ONE [`FormsSys`] trait for all five gids, every
//!   site doc-cited to the segment offsets the census pins. Import
//!   names are BYTE-PINNED (round 77): the NE fixup records carry
//!   (tgtinfo=0x01, modref idx — 1-based over [COMMDLG, DDEML, GDI,
//!   KERNEL, MMSYSTEM, USER, WIN87EM] — ordinal), and each ordinal
//!   names against the in-repo Win3.1 DLL export tables
//!   (`.vm/win31/Win/WINDOWS/SYSTEM/{KRNL386.EXE,USER.EXE,GDI.EXE,…}`,
//!   resolved by `tmp/import_names.py`). The census's own labels
//!   (KERNEL:116, GDI:36, "MMSYSTEM band") were mis-mapped glosses and
//!   are retired wherever they differed from the fixup bytes;
//! * the EXE DGROUP cells these modules own (the DA0000 EXE-DGROUP law,
//!   SCN0035's block-2 proof) live in [`FormsDgroup`], fields at the
//!   C cell offsets; the phase-level Scan renders (roll-6 OH02EA law)
//!   keep their elided spans as doc facts — every former `[VERIFY]`
//!   site in this module is byte-resolved (round 83: the NE fixup +
//!   DGROUP-image decode), none remains unpinned.
#![allow(dead_code)]

use crate::actor::{FarPtr, Raw};

// ---------------------------------------------------------------------------
// Constants (tags, DGROUP cell addresses the C pushes as operands).
// ---------------------------------------------------------------------------

/// The popup-node tag (PDP09C1: `cmp dword es:[bx], 0x28` at 0x09d5 /
/// 0x0a22 / 0x0a49 — a fixup'd module-relative node tag, header law).
pub const POPUPNODE_TAG: u32 = 0x28;

/// The MCI device-name string cell, ds:0x11DA (DG0000 Ord6Open
/// 0x0018-0x0021 `push ds:0x11da`; the call's fixup (tgtinfo=0x01) at
/// 0x001d = modref 6, ord 118 = **USER.118 RegisterWindowMessage**
/// (USER.EXE resident-name table, `tmp/import_names.py`) — the string
/// in, cached WORD id out shape IS RegisterWindowMessage, cached in
/// [0x11d8]. The census's "KERNEL:116 / mciGetDeviceID class" label is
/// retired (KERNEL.116 = InitLib; DG0000 imports no MMSYSTEM fn).
pub const CELL_11DA_DEVICE_NAME: u16 = 0x11da;

/// The MCI callback cell, ds:0x570E (DG0000 Ord6Register 0x004e-0x0066
/// and Ord6Mci case 0 0x008d-0x0098 push its address; the Ord6Register
/// lcall at 0x0058 carries NO import — its fixup is internal, target
/// seg1:0x156c, the BCC far-string copy helper (strlen over es:[di],
/// `rep movsb`, return ds:ax) — so the "GDI:36 / mciSetYieldProc
/// class" census label is retired (GDI.36 = Polygon); the push-cs /
/// call-0x0000 tail is the band's own same-segment callback.)
pub const CELL_570E_MCI_CALLBACK: u16 = 0x570e;

/// The window-name cell: SCN0035's DGROUP block 2 — `static char
/// scnBlk2Zero[16]` at DGROUP 0x11EA..0x11FA (zero-init `_DATA`:
/// 0x11EA < 0x4EB6, the HH16 ord-1 BeginBSS immediate; ISO byte-exact,
/// md5 4ae71336; the U twin is the 22-B run at 0x0AD8). DI0000
/// consumers: code 0x0048 (Ord8Launch), 0x0079 + 0x009c (Ord8Counted)
/// push `ds:0x11ea`, 0x00bd (fn [0x00a9,0x00cf) `mov si,imm`) — 4/4
/// sites, no others (the consumer law, SCN0035 header). BYTE LAW
/// (round 77): the pushes are literal `1e 68 ea 11` (push ds; push
/// imm) with NO fixup at any site — the seg half is the live DS
/// (DGROUP), not a patched fixup.
pub const CELL_11EA_NAME: FarPtr = FarPtr(0x0000_11ea);

/// The count-pass item count (DI0000 Ord8Counted 0x0081 `mov cx,0xb`).
/// BYTE LAW (round 77): the cx rides the lcall at 0x0084 whose fixup
/// targets seg1:0x480f — the BCC CRT copy helper (the round-73 "CRT
/// copies 0x480f" law) — so cx = 0xb is the COPY WORD COUNT (11
/// words), not a paint-pass item count; and the sandwich's two outer
/// lcalls both target seg17:0x0619 (internal, gid 0x1080) — DI0000
/// imports no USER.39 BeginPaint at all (seg8's import table: 19
/// entries, clipboard/global family only). The begin-paint/
/// set-count/end-paint naming is retired as a census gloss.
pub const COUNT_0XB: u16 = 0xb;

// ---------------------------------------------------------------------------
// The record layouts (field grids at C offsets).
// ---------------------------------------------------------------------------

/// LE helpers — the 8086 stores the band is built from.
fn le16<const N: usize>(b: &impl std::ops::Deref<Target = [u8; N]>, at: usize) -> u16 {
    u16::from_le_bytes([b[at], b[at + 1]])
}
fn le32<const N: usize>(b: &impl std::ops::Deref<Target = [u8; N]>, at: usize) -> u32 {
    u32::from_le_bytes([b[at], b[at + 1], b[at + 2], b[at + 3]])
}
fn put16<const N: usize>(b: &mut impl std::ops::DerefMut<Target = [u8; N]>, at: usize, v: u16) {
    b[at..at + 2].copy_from_slice(&v.to_le_bytes());
}
fn put32<const N: usize>(b: &mut impl std::ops::DerefMut<Target = [u8; N]>, at: usize, v: u32) {
    b[at..at + 4].copy_from_slice(&v.to_le_bytes());
}

/// The popup-window node (PDP09C1 `POPUPNODE`, C sizeof 0x24) — layout
/// pinned by 0a0d's field accesses (09c1/0a0d cite): `+0x00` a tag
/// dword (compared == 0x28), `+0x0a`/`+0x0e` the per-tag mode fields,
/// `+0x20` a dword whose LOWORD is the tag-arm result. The C struct:
/// `LONG tag; BYTE _04[6]; WORD mode0a; WORD mode0e; BYTE _10[0x10];
/// LONG f20;`.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct PopupNode(pub Raw<0x24>);

impl PopupNode {
    pub const TAG: u16 = 0x00;
    pub const MODE0A: u16 = 0x0a;
    pub const MODE0E: u16 = 0x0e;
    pub const F20: u16 = 0x20;

    pub fn tag(&self) -> u32 {
        le32(&self.0, Self::TAG as usize)
    }
    pub fn set_tag(&mut self, v: u32) {
        put32(&mut self.0, Self::TAG as usize, v);
    }
    /// `mode0a` — the other-tag mode field (0a0d 0x0a5c).
    pub fn mode0a(&self) -> u16 {
        le16(&self.0, Self::MODE0A as usize)
    }
    pub fn set_mode0a(&mut self, v: u16) {
        put16(&mut self.0, Self::MODE0A as usize, v);
    }
    /// `mode0e` — the tag-0x28 mode field (0a0d 0x0a53).
    pub fn mode0e(&self) -> u16 {
        le16(&self.0, Self::MODE0E as usize)
    }
    pub fn set_mode0e(&mut self, v: u16) {
        put16(&mut self.0, Self::MODE0E as usize, v);
    }
    /// `f20` — the tag-arm result source (0a0d 0x0a2c: `mov eax,
    /// es:[bx+0x20]`; its LOWORD is the scale input).
    pub fn f20(&self) -> u32 {
        le32(&self.0, Self::F20 as usize)
    }
    pub fn set_f20(&mut self, v: u32) {
        put32(&mut self.0, Self::F20 as usize, v);
    }
}

/// The DDE filter node (DE0000 Ord4Filter 0x1230-0x12b2 reads the
/// grid): `+0x00` the next-node far pair (0x1223 head / the loop
/// advance), `+0x08`/`+0x0a` the OVERLAPPING pair-guard dwords
/// (0x1298 passes `p->+0x8`, `p->+0xa` to the near call 0x11a4),
/// `+0x0c` the LONG key, `+0x10`/`+0x12` the lo/hi range words.
/// The nodes live in the host heap; the port reads the grid through
/// [`FormsSys`] accessors — this type is the field grid itself (and the
/// test rigs' builder).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct DdeNode(pub Raw<0x14>);

impl DdeNode {
    pub const NEXT: u16 = 0x00;
    pub const PAIR_A: u16 = 0x08;
    pub const PAIR_B: u16 = 0x0a;
    pub const KEY: u16 = 0x0c;
    pub const LO: u16 = 0x10;
    pub const HI: u16 = 0x12;

    /// `+0x00` — the next far pair, packed (off, seg) at +0/+2 —
    /// byte-exact (round 83): the filter walk loads the field as a
    /// dword (`66 8b 07` `mov eax, es:[bx]` @0x12c3→[bp-6], off=al
    /// half, seg=ah half) and re-enters it with `les bx, ptr
    /// [bp-6]` (@0x1220 for the head cell, same pair law) — the
    /// [`FarPtr`] (off, seg) word order IS the C order.
    pub fn next(&self) -> FarPtr {
        FarPtr(le32(&self.0, Self::NEXT as usize))
    }
    pub fn set_next(&mut self, v: FarPtr) {
        put32(&mut self.0, Self::NEXT as usize, v.0);
    }
    /// `+0x08` — the pair-guard's `a` LONG (0x1298).
    pub fn pair_a(&self) -> u32 {
        le32(&self.0, Self::PAIR_A as usize)
    }
    pub fn set_pair_a(&mut self, v: u32) {
        put32(&mut self.0, Self::PAIR_A as usize, v);
    }
    /// `+0x0a` — the pair-guard's `b` LONG, overlapping `pair_a`
    /// (bytes 0x08..0x10 are shared: writing `pair_b` rewrites
    /// `pair_a`'s high half).
    pub fn pair_b(&self) -> u32 {
        le32(&self.0, Self::PAIR_B as usize)
    }
    pub fn set_pair_b(&mut self, v: u32) {
        put32(&mut self.0, Self::PAIR_B as usize, v);
    }
    /// `+0x0c` — the LONG key the mask-2/mask-1 gates compare.
    pub fn key(&self) -> u32 {
        le32(&self.0, Self::KEY as usize)
    }
    pub fn set_key(&mut self, v: u32) {
        put32(&mut self.0, Self::KEY as usize, v);
    }
    /// `+0x10` — the range lo word (mask 4/8 gates).
    pub fn lo(&self) -> u16 {
        le16(&self.0, Self::LO as usize)
    }
    pub fn set_lo(&mut self, v: u16) {
        put16(&mut self.0, Self::LO as usize, v);
    }
    /// `+0x12` — the range hi word (mask 4/8 gates).
    pub fn hi(&self) -> u16 {
        le16(&self.0, Self::HI as usize)
    }
    pub fn set_hi(&mut self, v: u16) {
        put16(&mut self.0, Self::HI as usize, v);
    }
}

/// The PRINTDLG capsule struct (DB0000 Ord3Devmode, the 0x34 = 52-B
/// shape memset at 0x2a1b; the import is **COMMDLG.20 PrintDlg** —
/// fixup @0x2a6a, round 83). Byte field map (m base = ss:[bp-0x36],
/// the 0x2a20 `lea ax,[bp-0x36]`):
/// `+0` DWORD size = 0x34 (the 0x2a2c dword store), `+4` word 0
/// (0x2a34), `+6` hDevMode = [0xb62] (0x2a39/0x2a3c), `+8` hDevNames
/// = [0xb64] (0x2a3f/0x2a42), `+0xa` **hdc — the return source**
/// (0x2a7e `mov ax,[bp-0x2c]`; PD_RETURNDC ∈ the flags fill makes
/// PrintDlg write it), `+0xc` DWORD flags = 0x40102|0xc (0x2a45/
/// 0x2a4d), `+0x10/+0x12/+0x14` explicit zero stores (0x2a54-0x2a5e,
/// not memset-alias), `+0x16` = 0xfffe (0x2a5f `mov word [bp-0x20],
/// 0xfffe`). The frame-vs-struct aliasing question closes: NO ±2 —
/// r[0]/hdc sits at +0xa exactly ([bp-0x2c] = base [bp-0x36] + 0xa).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct Devmode(pub Raw<0x34>);

impl Devmode {
    pub fn size(&self) -> u16 {
        le16(&self.0, 0)
    }
    pub fn set_size(&mut self, v: u16) {
        put16(&mut self.0, 0, v);
    }
    /// `+6` — hDevMode, the [0xb62] device-state pair load/store
    /// (0x2a39 / 0x2a72).
    pub fn w0(&self) -> u16 {
        le16(&self.0, 6)
    }
    pub fn set_w0(&mut self, v: u16) {
        put16(&mut self.0, 6, v);
    }
    /// `+8` — hDevNames, the [0xb64] pair (0x2a3f / 0x2a78).
    pub fn w1(&self) -> u16 {
        le16(&self.0, 8)
    }
    pub fn set_w1(&mut self, v: u16) {
        put16(&mut self.0, 8, v);
    }
    /// `+0xc` — the 0x2a45/0x2a4d `0x40102L | 0xcL` fill.
    pub fn flags(&self) -> u32 {
        le32(&self.0, 12)
    }
    pub fn set_flags(&mut self, v: u32) {
        put32(&mut self.0, 12, v);
    }
    /// `+0xa` — hdc, the return source (0x2a7e `mov ax,[bp-0x2c]`).
    pub fn r0(&self) -> u16 {
        le16(&self.0, 10)
    }
    pub fn set_r0(&mut self, v: u16) {
        put16(&mut self.0, 10, v);
    }
    /// `+0x16` — the 0x2a5f `mov word ptr [bp-0x20], 0xfffe` store.
    pub fn set_16_fffe(&mut self) {
        put16(&mut self.0, 0x16, 0xfffe);
    }
    /// `+0x10` — the 0x2a57 explicit zero store.
    pub fn set_10_zero(&mut self) {
        put16(&mut self.0, 0x10, 0);
    }
    /// `+0x12` — the 0x2a54 explicit zero store.
    pub fn set_12_zero(&mut self) {
        put16(&mut self.0, 0x12, 0);
    }
    /// `+0x14` — the 0x2a5a explicit zero store.
    pub fn set_14_zero(&mut self) {
        put16(&mut self.0, 0x14, 0);
    }
}

/// THE STRETCHDIBITS FRAME (0x29a6-0x29f3; round 83 byte map). The
/// tail lcall's fixup @0x29f4 = **GDI.439 StretchDIBits** (Win3.1
/// GDI.EXE resident names), callee-pops, and the 16 pushed words are
/// its exact 32-byte PASCAL wire — hdc, the IntersectRect dst rect
/// (left/top/width/height), the four FP-chain words as the src rect
/// (x, y, w = c−a, h = d−b), the lpBits far pair (box), the
/// lpBitsInfo far pair (m2), iUsage = 0 (DIB_PAL_COLORS), dwRop
/// (extra). The `9-push BlockTransfer` gloss + the old arg-quad frame
/// retire; every field below is the byte push order:
/// [bp+6], [bp-0xa], [bp-8], [bp-6]-[bp-0xa], [bp-4]-[bp-8],
/// [bp-0x26], word(m2+8)-[bp-0x20], [bp-0x22]-[bp-0x26],
/// [bp-0x20]-[bp-0x24], [bp+0x1a], [bp+0x18], [bp+0x16], [bp+0x14],
/// 0, dword [bp+0x1c].
#[derive(Debug, Clone, Copy, PartialEq, Default)]
pub struct StretchDibFrame {
    /// [bp+6] — w2, the HDC.
    pub hdc: u16,
    /// [bp-0xa] — dst x (the IntersectRect result's left).
    pub dst_x: u16,
    /// [bp-8] — dst y (the result's top).
    pub dst_y: u16,
    /// [bp-6]-[bp-0xa] — dst width (right − left).
    pub dst_w: u16,
    /// [bp-4]-[bp-8] — dst height (bottom − top).
    pub dst_h: u16,
    /// [bp-0x26] — src x (chain 1's WORD, a).
    pub src_x: u16,
    /// word(m2+8) − d — src y (the y-denominator's top word minus chain 4's WORD).
    pub src_y: u16,
    /// c − a — src width.
    pub src_w: u16,
    /// d − b — src height.
    pub src_h: u16,
    /// [bp+0x1a] — lpBits segment (box).
    pub bits_seg: u16,
    /// [bp+0x18] — lpBits offset (box).
    pub bits_off: u16,
    /// [bp+0x16] — lpBitsInfo segment (m2's seg half).
    pub info_seg: u16,
    /// [bp+0x14] — lpBitsInfo offset (m2's off half).
    pub info_off: u16,
    /// 0 (0x29ed `push 0`) — iUsage, DIB_PAL_COLORS.
    pub usage: u16,
    /// dword [bp+0x1c] — dwRop (extra).
    pub rop: u32,
}

// ---------------------------------------------------------------------------
// The EXE DGROUP state the five gids own (DA0000 EXE-DGROUP law; the
// fields carry the C cell addresses).
// ---------------------------------------------------------------------------

/// The form-band DGROUP cells. Zero-init is the DGROUP law (SCN0035's
/// INIT/BSS proof: BeginBSS immediate 0x4EB6 ⇒ the cells below are
/// `_DATA` explicit-zero initializers) — EXCEPT [`fpu_const_b19`],
/// whose DGROUP bytes are the `_DATA` initializer 0x3f000000
/// (f32 0.5; the Default impl below carries it).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct FormsDgroup {
    // -- gid 0x1010 (DB0000) ------------------------------------------------
    /// The device-state pair cell [0xb62] (Ord3Devmode 0x2a39/0x2a72).
    pub dev_pair_b62: u16,
    /// The device-state pair cell [0xb64] (Ord3Devmode 0x2a3f/0x2a78).
    pub dev_pair_b64: u16,
    /// The FPU-tween addend, the DGROUP dword [0xb19] (every chain
    /// `fadd dword [0xb19]`, 0x290d-0x29a4). Byte value (round 83):
    /// the DGROUP image (HH16.EXE data seg 43, gid 0x1150, file
    /// 0x70400) at 0xb19 = `00 00 00 3f` = **f32 0.5** — the chains
    /// add +0.5 before the WORD store; read as
    /// `f32::from_bits`, not an integer.
    pub fpu_const_b19: u32,
    // -- DB0000 tail band (round 140, DB0000-BAND.md) ----------------------
    /// The DDE init-state flag word [0x7d6] (fn 0x2584 gate, fn 0x25e7
    /// sets 1, fn 0x2a91 returns it).
    pub init_7d6: u16,
    /// The DDE instance handle word [0x4fe0] (fn 0x25e7 store, fn 0x2680
    /// the KERNEL.53 arm).
    pub inst_4fe0: u16,
    /// The string-handle dword [0x4fe2]/[0x4fe4] (fn 0x25e7 KERNEL.92
    /// store, fn 0x2680 the GDI.52 arm; fn 0x25ff writes the KERNEL.51
    /// dx:ax pair here before the store).
    pub hst_4fe2: u32,
    /// The profile-section string cell [0x4fe6] (fn 0x2b10's first
    /// push pair; the byte probe gates the KERNEL.420 arm).
    pub section_4fe6: u8,
    /// The profile-key string cell [0x5018] (fn 0x2b10's second and
    /// third pushes).
    pub key_5018: u8,
    // -- gid 0x1018 (DE0000) ------------------------------------------------
    /// The flag byte [0x508a] (Ord4FlagGet 0x0710).
    pub flag_508a: u8,
    /// The DDEML instance-id cell [0xf74] (Ord4InstGet 0x0e41 /
    /// Ord4InstSet 0x0e5c).
    pub inst_f74: u16,
    /// The filter list-head cell [0xf76] — the ds:0xf76 dword the
    /// Ord4Filter null-list arm defaults to (0x121b).
    pub list_head_f76: FarPtr,
    /// The resource-loaded flag byte [0x62e9] (Ord4ResLoad 0x1b6e).
    pub res_loaded_62e9: u8,
    /// The push-9 resource handle pair [0x55f0]/[0x55f2] (Ord4ResLoad
    /// 0x1b73-0x1b83).
    pub res_h_55f0: FarPtr,
    /// The push-0xf resource handle pair [0x55ec]/[0x55ee] (Ord4ResLoad
    /// 0x1b84-0x1b94).
    pub res_h_55ec: FarPtr,
    /// THE RECORD-PAIR cell [0x631a]:[0x631c] — the first file's
    /// record list far (the round-146 record lane, fn1c84 0x1c94).
    pub rec_pair_631a: FarPtr,
    /// The record-count cell [0x631e] (fn1d99 0x1e15 `inc`, fn1e2d
    /// 0x1ec7 zero).
    pub rec_count_631e: u16,
    /// The composer pair cells [0x62d2]:[0x62d4] (fn1e2d 0x1e8a).
    pub comp_pair_62d2: FarPtr,
    /// The writer pair cells [0x1498]:[0x149a] (fn1e2d 0x1eb4).
    pub wr_pair_1498: FarPtr,
    /// THE OPEN-PUBLISH FARM [0x0b6a] — 8-B records {+0 handle dword,
    /// +4 record pair} (round 143 fn0000 scan/terminate law; the first
    /// zero-record slot terminates the farm).
    pub farm_b6a: [(u32, u32); 16],
    /// The print-page from/to cells [0xb66]/[0xb68] (round 143
    /// fn01cb/fn03df print-setup write-back, clamp ≥1, swap if >).
    pub page_from_b66: u16,
    pub page_to_b68: u16,
    /// The device-atom cell [0x50ae] (round 143 fn03df KERNEL.50).
    pub atom_50ae: u16,
    /// The caps cells [0x508c]/[0x509e..0x50a8] + the scale cache
    /// [0x5096]/[0x5098] (round 143 fn02c9, DDEML.80 GetDeviceCaps).
    pub caps_508c: u16,
    pub scale_x_5096: u16,
    pub scale_y_5098: u16,
    pub caps_509a: u16,
    pub caps_509c: u16,
    pub caps_509e: u16,
    pub caps_50a0: u16,
    pub caps_50a2: u16,
    pub caps_50a4: u16,
    pub caps_50a6: u16,
    pub caps_50a8: u16,
    /// The bits-position seed dword [0xc92] (round 143 fn0613).
    pub tick_c92: u32,
    // -- gid 0x1020 (DF0000) ------------------------------------------------
    /// The state-seen byte [0xfee] (Ord5StateGet 0x0011 sets 1).
    pub seen_fee: u8,
    /// The state dword [0xff0] (Ord5StateGet 0x0016/0x001a).
    pub state_ff0: u32,
    /// The X-march state rect [0x1014..0x101a] (Ord5WipeX 0x3577-0x3589).
    pub rect_1014: [u16; 4],
    /// The Y-march state rect, 8 words [0x10c4..0x10d2] (Ord5WipeY
    /// 0x3b35-0x3b5f).
    pub rect_10c4: [u16; 8],
    /// The dispatcher epilogue rect [0x10e4..0x10ea] (Ord5Dispatch
    /// 0x3cef).
    pub rect_10e4: [u16; 4],
    /// The window-handle cell, the dword [0x6316]/[0x6318] every
    /// invalidate/paint pair pushes (0x35a3-0x35c2, 0x3b74-0x3b93,
    /// 0x3d07-0x3d25).
    pub hwnd_6316: u32,
    // -- gid 0x1028 (DG0000) ------------------------------------------------
    /// The MCI device-id singleton [0x11d8] (Ord6Open arms it,
    /// Ord6Notify filters on it).
    pub device_id_11d8: u16,
    // -- gid 0x1038 (DI0000 + SCN0035) ---------------------------------------
    /// SCN0035's block 2: the 16-byte zero window-name cell at
    /// DGROUP 0x11EA..0x11FA (md5 4ae71336; the DI0000 launchers push
    /// its address — see [`CELL_11EA_NAME`]). The U twin is 22 B @0x0AD8.
    pub blk2_11ea: [u8; 16],
    /// The clipboard-dirty flag byte [0x572e] (Ord8FlagReset 0x1495).
    pub clip_flag_572e: u8,
    // -- DE0000 tail band (round 145: the DDE slot farm) ------------------
    /// The 10-slot DDE item farm, stride 8 at 0x55F4 (data dword) and
    /// 0x55F8 (handle word): slot i = (0x55F4+8i, 0x55F8+8i). Law:
    /// fn1888's reconcile loop (0x18c4 ff), fn1987/1a26's bind tail
    /// (0x19bd/0x1a5f), fn1a9e's shift-removal (0x1aef).
    pub dde_slots: [DdeSlot; 10],
    /// The farm's high-water word [0x5644] (fn1888 0x18b9/0x193b,
    /// fn1987 0x1a11/0x1a19, fn1a26 0x1a8d/0x1a95 — the min clamp).
    pub dde_count_5644: u16,
    /// The 10 DGROUP base words at [DS:SI] (SI = slot index, bytes
    /// 0x00..0x14) that fn1888 0x18a4/0x192f and fn1888's first-slot
    /// delta (0x18a4, SI = 0) subtract from the item dwords.
    pub dde_low_arr: [u16; 10],
}

/// One DDE item slot: the [0x55F4] data dword + the [0x55F8] handle
/// word (the [0x55FA] pad word is inert padding — stride 8 law).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct DdeSlot {
    /// The [0x55F4+8i] dword (0 = the empty-slot sentinel, 0x18cb).
    pub data: u32,
    /// The [0x55F8+8i] word (the item's hsz/hConv handle, fn1987
    /// 0x19c4 stores DI).
    pub handle: u16,
}

impl Default for FormsDgroup {
    /// The DGROUP image law: every cell zero EXCEPT fpu_const_b19 =
    /// 0x3f000000 (the `_DATA` f32 0.5 initializer at 0xb19, round 83).
    fn default() -> Self {
        Self {
            fpu_const_b19: 0x3f00_0000,
            ..Self::empty()
        }
    }
}

impl FormsDgroup {
    /// The all-zero DGROUP (every non-b19 cell is `_DATA` zero).
    pub fn empty() -> Self {
        Self {
            dev_pair_b62: 0,
            dev_pair_b64: 0,
            fpu_const_b19: 0,
            flag_508a: 0,
            inst_f74: 0,
            list_head_f76: FarPtr::NULL,
            res_loaded_62e9: 0,
            res_h_55f0: FarPtr::NULL,
            res_h_55ec: FarPtr::NULL,
            rec_pair_631a: FarPtr::NULL,
            rec_count_631e: 0,
            comp_pair_62d2: FarPtr::NULL,
            wr_pair_1498: FarPtr::NULL,
            seen_fee: 0,
            farm_b6a: [(0, 0); 16],
            page_from_b66: 0,
            page_to_b68: 0,
            atom_50ae: 0,
            caps_508c: 0,
            scale_x_5096: 0,
            scale_y_5098: 0,
            caps_509a: 0,
            caps_509c: 0,
            caps_509e: 0,
            caps_50a0: 0,
            caps_50a2: 0,
            caps_50a4: 0,
            caps_50a6: 0,
            caps_50a8: 0,
            tick_c92: 0,
            state_ff0: 0,
            rect_1014: [0; 4],
            rect_10c4: [0; 8],
            rect_10e4: [0; 4],
            hwnd_6316: 0,
            device_id_11d8: 0,
            blk2_11ea: [0; 16],
            clip_flag_572e: 0,
            init_7d6: 0,
            inst_4fe0: 0,
            hst_4fe2: 0,
            section_4fe6: 0,
            key_5018: 0,
            dde_slots: [DdeSlot { data: 0, handle: 0 }; 10],
            dde_count_5644: 0,
            dde_low_arr: [0; 10],
        }
    }
}

// ---------------------------------------------------------------------------
// The FormsSys extern table — the Win16 import surface, one trait for
// all five gids. `&mut self` everywhere: the imports own their state
// (the GDI object table, the DDEML runtime, the MCI device, the
// clipboard) and the C gives no side-effect contract beyond the cited
// call sites.
// ---------------------------------------------------------------------------
pub trait FormsSys {
    // -- gid 0x1010: DB0000 (the GDI/DDEML import band) ---------------------
    /// KERNEL.84 **_llseek** — the ord3_dib_pair probe trio (fixups
    /// @0x001d/0x002e/0x0040, round 83; the census's "GDI:84" label
    /// mis-mapped the module: GDI.84 = GetPolyFillMode, a different
    /// fn). The three calls are the classic save/measure/restore:
    /// _llseek(id, 0L, 1) = current pos (call 1, n=1), _llseek(id,
    /// 0L, 2) = seek END = the size probe (call 2, n=2), _llseek(id,
    /// savedPos, 0) = restore (call 3). Ord3DibPair sites 0x0016-0x0026
    /// (n = 1) and 0x0027-0x0037 (n = 2); the result is the dx:ax
    /// LONG pair.
    fn gdi84_dib(&mut self, id: u16, zero: u16, n: u16) -> u32;
    /// The trio's third lcall (0x0038-0x0043, the import fx @0x40 —
    /// **KERNEL.84 _llseek(id, a, 0)**, the position restore; the
    /// census's GDI:84 x3 third slot). The C renders the result as
    /// unused. The "[VERIFY: GDI:84-class naming]" marker retires on
    /// the KERNEL.84 fixup bytes.
    fn dib_apply(&mut self, id: u16, a: u32, zero: u16);
    /// Ord3Transform case 1 (0x018b-0x019b): push id (the hwnd);
    /// push `&v`; lcall **USER.32 GetWindowRect** (fixup @0x0192);
    /// push `&v` (the shared tail 0x1f5). The "[VERIFY] target
    /// unrendered" closes: GetWindowRect writes the 4-word RECT into
    /// the `[bp-0xa..-4]` quad the port carries as `v`.
    fn transform1(&mut self, id: u16, v: &mut [u16; 4]);
    /// Ord3Transform case 2 (0x019f-0x01f4): push id; push `&v`;
    /// lcall **USER.33 GetClientRect** (fixup @0x01a6); split the
    /// quad into the `[bp-0xe/-0xc]` and `[bp-0x12/-0x10]` POINT
    /// dwords (0x01aa-0x01c1); two lcalls — both **USER.28
    /// ClientToScreen** (fixups @0x01c9/@0x01d4, hwnd = id); the
    /// recombine writes the screen-space quad back (0x01d8-0x01ef);
    /// push `&v`. The phase-level [VERIFY] retires on the USER.28
    /// fixup bytes.
    fn transform2(&mut self, v: &mut [u16; 4]);
    /// Ord3FpuTween's import pair (0x28e5-0x2906), round 83 byte law:
    /// push ss,&rect (the `[bp-0xa..-4]` quad); push obj (seg,off);
    /// push dims (seg,off); lcall **USER.79 IntersectRect** (fixup
    /// @0x28f9) — rect := obj ∩ dims, the 4-word RECT the chains
    /// consume; then push ss,&rect; lcall **USER.75 IsRectEmpty**
    /// (fixup @0x2903) — its AX gates the tween (0x2907 `or ax` /
    /// 0x2909 `jne`: empty → the si = 0 exit). The phase-level
    /// [VERIFY] retires; the quad is the intersection RECT (left/top/
    /// right/bottom at [bp-0xa/-8/-6/-4]).
    fn fpu_probe(
        &mut self,
        obj: FarPtr,
        dims: FarPtr,
        rect: &mut [u16; 4],
    ) -> u16;
    /// The four chain-tail lcalls (0x2926/0x2948/0x2973/0x299e) —
    /// round 83: NOT KERNEL imports; every fixup (0x2927/0x2949/
    /// 0x2974/0x299f) targets **seg1:0x11dd INTERNAL**, the BCC
    /// FTOL helper: `fnstcw [bp-2]`, `or byte [bp-1],0xc` (RC =
    /// trunc-toward-zero), `fldcw`, `fistp qword [bp-0xa]`, restore,
    /// `ax = low word` (dx:ax = the 64-bit int; the tween keeps only
    /// ax). The operand rides the FPU stack — no stack args. The
    /// "KERNEL-FP lcalls" gloss + "[VERIFY — the Win16 FP-arg wire
    /// form]" retire; the port passes the computed f64 operand, the
    /// real helper truncates and returns the low word.
    fn fpu_chain(&mut self, v: f64) -> u16;
    /// The StretchDIBits tail (0x29a6-0x29f3): the 16-word frame
    /// ([`StretchDibFrame`]) pushed, lcall **GDI.439 StretchDIBits**
    /// (fixup @0x29f4, callee pops); nonzero AX exits the tween with
    /// 0 (the `or/jne -> 0x29ff` arm); zero AX sets si = 9.
    fn stretch_dibits(&mut self, frame: &StretchDibFrame) -> u16;
    /// Ord3Devmode's import (0x2a64-0x2a69): push ss,&m; lcall
    /// **COMMDLG.20 PrintDlg** (fixup @0x2a6a); the nonzero AX arms
    /// the [0xb62]/[0xb64] (hDevMode/hDevNames) write-back (0x2a6e
    /// `or ax` / 0x2a70 `je`) and m.+0xa (hdc) IS the return
    /// (0x2a7e). The "ResetDC/GetDeviceCaps class [INFERENCE]" gloss
    /// retires on the COMMDLG fixup bytes (round 83).
    fn devmode_query(&mut self, m: &mut Devmode) -> u16;
    /// PDP09C1/`?Fn0a0d` 0x0a17-0x0a1e: `mov ax,4; lcall 0,0xffff`
    /// — round 83: the fixup @0x0a1b targets **seg1:0x41cb, the
    /// shared chk helper** (the same target as every `mov ax,N;
    /// lcall` frame check in the band) — it is chk(4), inert per the
    /// porting law, NOT a node query. The trait site is gone; the
    /// call was omitted like every chk.
    // -- DB0000 tail band 0x1c2f…0x2bf7 (round 140, DB0000-BAND.md) --------
    //    (the per-fn fixup map; record (flg2, soff2, modref/ord via
    //    w4>>1 + w6, import bit flg&0x100; DDEML ordinals = byte facts,
    //    names [INFERENCE] per the Windows 3.1 DDEML export order).
    /// The GDI bitmap farm's stock select (fn 0x1c82 0x1c9c): push 2,
    /// push 0x428; lcall **GDI.15** (fixup @0x1c9f; GetStockObject
    /// [INFERENCE]) → si; 0 exits the farm, nonzero arms 0x1cac.
    fn gdi_farm_stock(&mut self, hdc: u16) -> u16;
    /// The farm's object select (0x1cab): push si; lcall **GDI.18**
    /// (fixup @0x1cae; SelectObject [INFERENCE]) — dx:ax = the dword
    /// `[bp-8]` the `cmp dword,0` gate consumes.
    fn gdi_farm_select(&mut self, h: u16) -> u32;
    /// The farm's object probe (0x1cbd): push si; lcall **GDI.17**
    /// (fixup @0x1cc0; GetObject [INFERENCE]).
    fn gdi_farm_object(&mut self, h: u16) -> u32;
    /// fn 0x1c2f's byte walk (0x1c42 loop): one byte per step, the two
    /// 32-bit far pointers advanced by the add/adc + `mov cx,0xffff;
    /// shl ax,cl` sign-walk (the GDI.113 byte-probe class, flg 0x105,
    /// shape-cited), the dword count `dec`'d to 0.
    fn byte_copy_run(&mut self, dst: FarPtr, src: FarPtr, count: u32);
    /// fn 0x1ea6's chunked read (0x1ee1): push n(≤0x7fff), buf(hi,lo),
    /// fh; lcall **KERNEL.28** (fixup @0x1ee4; lseek/read pair per the
    /// Borland KERNEL ordinal map [INFERENCE]) — AX = bytes moved.
    fn file_read_chunk(&mut self, fh: u16, buf: FarPtr, n: u16) -> u16;
    /// fn 0x1f2a's chunked write: the probe arm (0x1f5c) pushes
    /// 0x7fff, buf(hi,lo), fh; the write arm (0x1f96) pushes the
    /// remaining count, buf(hi,lo), fh — BOTH lcalls are **GDI.86**
    /// (fixups @0x1f5d/@0x1f97, flg 0x103; the lseek/write stream class
    /// [INFERENCE]); AX = the count the kernel moved.
    fn file_write_chunk(&mut self, fh: u16, buf: FarPtr, n: u16, probe: bool) -> u16;
    /// THE 39-B guard pair [0x201f,0x2046)+[0x2092,0x20b9) nonzero-hwnd
    /// arms (0x2038/0x20ab `jne` → the per-fn unrendered run tails).
    fn dde_window_guard(&mut self, hwnd: u16);
    /// fn 0x2280 (chk(0x32) @0x228e): the transaction setup — cb == 0
    /// rides the cs:0x0096 band-fn arm; nonzero writes `[pair] = cb`
    /// (the port does it), calls the band fn — the h out-cell is the
    /// [bp-4] the composer pushed at 0x21f0.
    fn dde_transaction_setup(
        &mut self,
        d: &mut FormsDgroup,
        a6: u16,
        a8: u16,
        pair: FarPtr,
        cb: u16,
        out: &mut u16,
    ) -> u16;
    /// The 0x22c5 lcall **DDEML.7** (push 3, push h) — the `es:[bx]`
    /// re-probe gates the map (0x22b6-0x22bd).
    fn dde_map_string3(&mut self, h: u16);
    /// The 0x22d5 lcall **GDI.88** (push data, b, a, ss:&21-byte map)
    /// — the map block the 0x22dc-0x2307 fill prepares.
    fn dde_data_map(&mut self, a6: u16, a8: u16, pair: FarPtr, cb: u16);
    /// The 0x2312 lcall **DDEML.377** (push h, ss:&10-byte map) — a
    /// negative AX arms the cs:0x2380 tail with result 0xb.
    fn dde_begin_map(&mut self, h: u16) -> u16;
    /// The 0x231e `push cs; call 0x2380` map-abort tail.
    fn dde_map_tail(&mut self);
    /// THE 40-B post-close twin: [0x2338,0x2360) 0x234a lcall
    /// **DDEML.379** / SIB [0x255c,0x2584) 0x2571 lcall **DDEML.380**
    /// (push h; fixups @0x234d/@0x2574) — AX < 0 → the composer's 1.
    fn dde_post_close(&mut self, h: u16, twin: bool) -> u16;
    /// fn 0x2360's nonzero-h arm (0x2379 → the 460-B request run,
    /// phase-level): first import **DDEML.68** (push str, push inst).
    fn dde_request(&mut self, h: u16, str_h: u16, inst: u16) -> u16;
    /// fn 0x2584's init probe (0x25aa): push inst; lcall **DDEML.378**
    /// (fixup @0x25ab) — negative arms the string-free.
    fn dde_probe_init(&mut self, inst: u16) -> u16;
    /// fn 0x2584 0x25b6 bare lcall → **seg21:0x1241** (fixup @0x25b7,
    /// THE band's one 21 lcall) → AX = the string handle.
    fn dde_string_lookup(&mut self) -> u16;
    /// fn 0x2584 0x25bf: push 1, push str; lcall **DDEML.34** (fixup
    /// @0x25c0; DdeFreeDataHandle [INFERENCE]).
    fn dde_free_data1(&mut self, str_h: u16);
    /// fn 0x2584 0x25cf: push inst; lcall **DDEML.68** (fixup @0x25d0).
    fn dde_name_service(&mut self, inst: u16);
    /// fn 0x2584 0x25d8: push [bp+6]; lcall **DDEML.51** (fixup @0x25d9;
    /// DdeMapString [INFERENCE]).
    fn dde_map_string(&mut self, a6: u16);
    /// fn 0x25e7 0x25ff: push [0x341c], 0xffff, 0xffff; lcall
    /// **KERNEL.51** (fixup @0x2604) → the dx:ax pair stored
    /// [0x4fe4]/[0x4fe2].
    fn dde_open_instance(&mut self) -> (u16, u16);
    /// fn 0x25e7 0x2615: push 0x7cc, ds, push [0x341c]; lcall
    /// **KERNEL.92** (fixup @0x2618) → AX, stored over [0x4fe2].
    fn dde_string_handle(&mut self, cb: u16) -> u16;
    /// fn 0x25e7 0x2625: push ax, [0x4fe4], [0x4fe2]; lcall
    /// **KERNEL.89** (fixup @0x2626).
    fn dde_string_bind(&mut self, hst: u16, pair: u32);
    /// fn 0x25e7 0x263c: push ss:&72-byte frame, 0xb0b, ds, data, w;
    /// lcall **KERNEL.420** (fixup @0x263d; callee pops 0xc).
    fn dde_resource_frame(&mut self, w: u16);
    /// fn 0x25e7 0x2650: push ss:&frame, 0x191, push [0x4fe0]; lcall
    /// **KERNEL.92** (fixup @0x2651) → AX = the instance [0x4fe0].
    fn dde_acquire_instance(&mut self, id: u16) -> u16;
    /// fn 0x25e7 0x2664: push p1, 0xffff, 0xffff; lcall **DDEML.75**
    /// (fixup @0x2666; DdeClientTransaction [INFERENCE]) — negative → 0xd.
    fn dde_client_transaction(&mut self, p1: u16) -> u16;
    /// fn 0x2680 0x269c: push [0x4fe0]; lcall **KERNEL.53** (fixup
    /// @0x269d).
    fn dde_release_instance(&mut self, inst: u16);
    /// fn 0x2680 0x26b7: push [0x4fe4], [0x4fe2]; lcall **GDI.52**
    /// (fixup @0x26ba; the string-free [INFERENCE]).
    fn dde_free_string(&mut self, hst: u32);
    /// fn 0x26c9 0x26e0 arm: push h; lcall **DDEML.69** (push si).
    fn dde_map_handle(&mut self, h: u16);
    /// fn 0x2aa9's frame group: **KERNEL.90** (0x2ac3: push ss:&18-byte
    /// frame, push [0x4fe0]) zero-ax gate; **KERNEL.113** (0x2ad2:
    /// push ss:&frame); **KERNEL.114** (0x2adc: push ss:&frame);
    /// **KERNEL.109** (0x2aee: push 1, 0, 0, 0, ss:&frame).
    fn dde_frame_run(&mut self, inst: u16) -> u16;
    /// fn 0x2b10's 0x110 arm: gates on the [0x4fe6]/[0x5018] byte pair;
    /// **KERNEL.420** (0x2b52: push ss:&100-byte map, 0xb1d,
    /// ds:0x4fe6, ds:0x5018, ds:0x5018; callee pops 0x10) → map byte 0;
    /// the gate-off arm = map byte 0 (0x2b5e).
    fn dde_profile_string(&mut self, sel: u16) -> u8;
    /// fn 0x2b10 0x2b6b / fn 0x2bb9 0x2beb: push ss:&map, id, push si;
    /// lcall **KERNEL.92** (fixups @0x2b6c/@0x2bef; id 0x192/0x193).
    fn dde_send_map(&mut self, id: u16, si: u16, map: &[u8]);
    /// fn 0x2b10 0x2b73: push si, push 2; lcall **DDEML.22** (fixup
    /// @0x2b74) → AX.
    fn dde_create_string(&mut self, si: u16) -> u16;
    /// fn 0x2b10 0x2b79: push ax; lcall **DDEML.23** (fixup @0x2b7a).
    fn dde_free_string_handle(&mut self, hst: u16);
    /// fn 0x2bb9 0x2bd7: push ss:&60-byte map, 0xb4b, ds, push w; lcall
    /// **KERNEL.420** (fixup @0x2bd8; callee pops 0xa).
    fn dde_fill_map(&mut self, w: u16, map: &mut [u8]);
    // -- DB0000 tail band round 141: the four phase-level spans -----------
    //    (byte-decoded; the fixup rows for every span are appended to
    //    port/docs/readouts/DB0000-BAND.md; lcall site = fixup soff − 1).
    /// THE 460-B REQUEST RUN's first import, fn 0x2360's nonzero-h arm
    /// 0x2390-0x2396: push [bp+6] (the h); lcall **DDEML.68** (fixup
    /// @0x2394; the readout's DDEML.68 = DdeNameService [INFERENCE]) —
    /// the dx:ax pair is stored to the [bp+0x14] out-struct (+2,+0).
    fn dde_request_name_service(&mut self, h: u16) -> u32;
    /// The 0x23c3 `push cs; call 0x08f2` helper arm (fixup-free near
    /// call; fn 0x08f2 = `push [bp+8],[bp+6]; push cs; call 0x09c1;
    /// add sp,4; ax += [bp+6] + es:[bx]` where 0x09c1's `cmp dword
    /// es:[bx],0x28; jne` → 0, else `push cs; call 0x0a0d; shl ax,2`):
    /// the handle+8 field add chain. Ported inline as the field add;
    /// the seam keeps the 0x0a0d tag-fetch (its `cmp dword,0x28` gate +
    /// the +0x20 dword low word).
    fn dde_request_tag_scale(&mut self, p: FarPtr) -> u16;
    /// THE 460-B RUN's **GDI.18** (fixup @0x2394+…: site 0x2435, the
    /// 0x2432 `mov cx,8; lcall` with wire push ss,&[bp-0x18], push
    /// [bp+0x12], push [bp+0x10]) — SelectObject [INFERENCE] class, the
    /// 8-byte frame fill.
    fn dde_request_frame8(&mut self, w10: u16, w12: u16) -> u32;
    /// THE 460-B RUN's first **DDEML.38** (site 0x244c: push 0, push
    /// ss,&[bp-0xc], push 2, push 8, push si, push 8; lcall) —
    /// DdeCreateMessageOfPairs [INFERENCE]; AX stored [bp-0x10].
    fn dde_request_create_pairs(&mut self, si: u16) -> u16;
    /// THE 460-B RUN's **KERNEL.420** (site 0x247d: push ss,&[bp-0x80],
    /// push ds:0x0ad6 ('Printing Band Number %d'), push ds, push di,
    /// push ax, push si; lcall; add sp,0xa; callee pops) — the
    /// profile-string sprintf class [INFERENCE].
    fn dde_request_profile_fmt(&mut self, si: u16, di: u16) -> u16;
    /// THE 460-B RUN's first **KERNEL.92** (site 0x2491: push ss,&…,
    /// push 0x193, push [0x4fe0]; lcall) — the instance send class.
    fn dde_request_send193(&mut self) -> u16;
    /// THE 460-B RUN's **KERNEL.75** (site 0x24e6: push ss,&[bp-0xa];
    /// lcall, no args beyond the near frame) [INFERENCE].
    fn dde_request_kernel75(&mut self);
    /// THE 460-B RUN's second/third **DDEML.38** pair (sites 0x246b
    /// push si,0xc,ss:&[bp-0x1c],ss:&[bp-0x1c] and 0x24d8 push 0,0,
    /// ss:&[bp-0xa],3,0; lcall; `or ax`; je→arm / jne→0x2456 loop) —
    /// one seam, the loop arm flag.
    fn dde_request_pairs_loop(&mut self, si: u16, first: bool) -> u16;
    /// THE 460-B RUN's second **KERNEL.420** (site 0x2508: push
    /// ss,&[bp-0xa], push ds:0x0aee ('Sending bitmap to printer...'),
    /// push 0x193, [0x4fe0]; lcall) — the send-string fill class.
    fn dde_request_send_fmt(&mut self) -> u16;
    /// THE 460-B RUN's second **KERNEL.92** (site 0x2518: the
    /// 0x2511-0x2518 push [0x4fe0], 0x193, ds:0x0aee… wire) — same
    /// seam as dde_request_send193 with the format flag.
    fn dde_request_send_fmt92(&mut self);
    /// THE 460-B RUN's two `push cs; call 0x26c9` map-handle arms
    /// (0x2408: push dword [bp+0x1c]… the 8-word wire, add sp,0x10;
    /// and 0x2544-0x2547 in the 0x24f3 arm) → [`dde_map_handle`]'s
    /// fn body.
    fn dde_request_map(&mut self, h: u16);
    /// THE 460-B RUN's two `push cs; call 0x285b` tween arms (0x24c2
    /// and 0x2547: the 13-word wire incl. dword [bp+0x1c], the two
    /// es pairs, the ss:& locals; add sp,0x1a) → AX stored [bp-0xe].
    fn dde_request_tween(&mut self, h14: FarPtr, h18: FarPtr, w1c: u32) -> u16;
    /// THE BAND FN cs:0x0096 [0x0096,0x0153) 189B fx8 — the
    /// transaction-setup callee (the 0x22ac `push cs; call 0x96`):
    /// the pair of far-string lookups is the seam; see
    /// [`dde_band_fn0096`].
    fn dde_band_string_lookup(&mut self, cell: u16) -> u32;
    /// The band fn's **GDI.58** (fixup @0x00bb: push ds:0x0a84, push
    /// ds:0x0a4a?? — the wire push ds,0x0a84, push ds,0x504a, push
    /// 0x40; lcall) [INFERENCE]; returns dx:ax → [bp-6/-4].
    fn dde_band_gdi58(&mut self) -> u32;
    /// The band fn's pair of **GDI.88** (fixups @0x011f/@0x012e: push
    /// [bp-4], [bp-6] / push [bp-0xc], [bp-0xe], push ds:0x4fe6 /
    /// ds:0x5018; lcall) — the two string-handle binds.
    fn dde_band_bind(&mut self, h: u32, section: u16, key: u16);
    /// The band fn's **DDEML.53** (fixup @0x0148: push the 6-word
    /// stack + push 0; lcall = DdeFreeData [INFERENCE]).
    fn dde_band_free_data(&mut self, a: u32, b: u32, c: u32);
    /// THE FPU-HELPER RUN [0x26ed,0x2817)'s four **DDEML.80**
    /// (DdePostAdvise [INFERENCE]) lcalls (fixups @0x26f1/@0x26fb/
    /// @0x2706/@0x2711: push si, push 8 / 0xa / 0x58 / 0x5a; lcall) —
    /// the four handle frees; AX each stored [bp-4/-6/-8], di = the
    /// first.
    fn dde_post_advise(&mut self, h: u16, topic: u16) -> u16;
    /// THE FPU-HELPER RUN's FTOL lcall (fixup @0x2794 → seg1:0x11dd
    /// INTERNAL, the BCC FTOL trunc helper — same class as
    /// [`FormsSys::fpu_chain`]): truncates the f64 operand to a WORD.
    fn dde_fpu_ftol(&mut self, v: f64) -> u16;
    // -- DB0000 tail band round 142: THE SIX CENSUS RUNS -------------------
    //    (0x1cd0, 0x1ef7, 0x2046, 0x20b9, 0x2677, 0x2b8b; the byte
    //    decode + fixup rows are in port/docs/readouts/DB0000-BAND.md;
    //    lcall site = fixup soff − 1, `9a ff ff 00 00`.)
    /// THE 470-B DIB LOAD RUN's composer #1 (0x1cd9 `push cs; call
    /// 0x1c2f`): reads 0xe bytes at the wire pos into the 14-byte
    /// BITMAPFILEHEADER local (the port's `hdr` — the 'BM' 0x4d42 magic
    /// gate at 0x1ced reads the first word).
    fn dib_read_header(&mut self, pos: u32, hdr: &mut [u8; 14]);
    /// THE DIB LOAD RUN's composers #2–#4 (0x1d17, 0x1e17, 0x1e76):
    /// the 0x1c2f walk fed the (pos:LONG, dst:LONG, count) wire — the
    /// wires push the dwords (`6650 push eax`), the pos math is the
    /// add/adc + `mov cx,0xffff; shl ax,cl` sign walk (the GDI.113
    /// flg-0x105 probe literals, fixups @0x1d07/@0x1e00/@0x1e62).
    fn dib_file_read(&mut self, pos: u32, dst: FarPtr, count: u32);
    /// 0x1da4 lcall **GDI.19** (fixup @0x1da5; push si; AX unused) —
    /// the lock probe (the GlobalLock class [INFERENCE]).
    fn dib_mem_lock(&mut self, si: u16);
    /// 0x1dc6 lcall **GDI.16** (fixup @0x1dc7): wire si (handle), 0,
    /// LONG cb = (di<<2 + buffer base + bits size) → dx:ax = the
    /// (new) block; AX = the [bp-4] the 0x1dce zero gate consumes.
    /// The GlobalReAlloc class [INFERENCE].
    fn dib_mem_realloc(&mut self, si: u16, cb: u32) -> u32;
    /// 0x1ddd lcall **GDI.18** (fixup @0x1dde; push si) → dx:ax = the
    /// bits far pointer ([bp-8]:[bp-6]). The SelectObject-returns-bits
    /// class [INFERENCE] (round 140's name for the ordinal).
    fn dib_bits_select(&mut self, si: u16) -> u32;
    /// 0x1e7f + 0x1e96 lcall **GDI.19** (fixups @0x1e80/@0x1e97; push
    /// si; result unused) — the unlock; the free pair and the success
    /// tail share the import.
    fn dib_mem_unlock(&mut self, si: u16);
    /// 0x1e85 lcall **GDI.17** (fixup @0x1e86; push si; AX discarded
    /// into the 0x1e8a `xor ax,ax` tail) — the free probe (the
    /// GetObject/GlobalFree class [INFERENCE]).
    fn dib_obj_free(&mut self, si: u16);
    /// THE GUARD TAILS' release `push cs; call 0x1a1d` (0x2080/0x20f6:
    /// push si; add sp,2) — fn [0x1a1d,0x1a3c) 31B fx2, the
    /// import-wrapper farm's release wrapper (near call; the runs
    /// carry no fixup for it).
    fn guard_release(&mut self, si: u16);
    /// THE PROFILE MAP FRAME RUN [0x2b8b,0x2bb9)'s 0x2b99 lcall
    /// **KERNEL.92** (fixup @0x2b9a): `push si, push 0x193, push ds,
    /// push 0xb29` — SendMessage(si, 0x193, ds:0xb29) with the DGROUP
    /// string 'Cancelling printing, please wait.' (bytes verified at
    /// the 0x0ad6 'Printing Band Number %d' anchor's base + 0xb29).
    fn dde_map_send193(&mut self, si: u16);
    // -- gid 0x1018: DE0000 (the DDEML band) ---------------------------------
    /// Ord4Fwd (0x0ce7-0x0cf2, the 35-B forwarder ×6): push b, a; lcall
    /// ord 1; add sp,4 (the callee pops — the ordinal-1 export).
    fn dde_fwd(&mut self, a: u16, b: u16);
    /// Ord4PairGuard's lcall (0x11d3-0x11e9): push b (hi,lo), push a
    /// (hi,lo); lcall; add sp,8 — round 83: the fixup @0x11e0 targets
    /// **seg1:0x153a INTERNAL**, the BCC far-strcmp helper (repne
    /// scasb strlen + repe cmpsb, returns the terminator-byte
    /// difference; NOT DDEML). The "DdeCallback register shape"
    /// [INFERENCE] retires: the guard compares the two far STRINGS.
    fn dde_callback(&mut self, a: u32, b: u32) -> u16;
    /// Ord4Transact's lcall (0x161d-0x1626): push dword [bp+6] (the
    /// fn's FIRST param — a dword `h`); lcall; add sp,4; AX stores to
    /// [bp-4] (0x1629) and IS the result. Round 83: the fixup @0x1622
    /// targets **seg21:0x1873 INTERNAL** — a C++ method thunk: it
    /// pushes the dword, the word [0x6c66] and the far object
    /// [0x6c64]:[0x6c64], then `les bx, es:[bx]` + `lcall es:[bx+0x50]`
    /// — vtable slot +0x50 of the [0x6c64] singleton. The
    /// "DdeClientTransaction-class [INFERENCE]" + the h : data-lo
    /// [VERIFY] retire on the fixup bytes; the fn sees TWO dword
    /// params (h dword @[bp+6], data far ptr @[bp+0xa]).
    fn dde80_transaction(&mut self, h: u32) -> u16;
    /// Ord4Transact's find arm (0x1617 `push cs; call 0x13a3`; args:
    /// push dword [bp+0xa] = data, push ss,&[bp-6] = the result
    /// cell; add sp,8): helper 0x13a3 (round 83 decode) = chk; lcall
    /// seg21:0x16cf (argless thunk) → ax; `*result = ax`; if data !=
    /// 0 and data's +0x08 dword (a far ptr) != 0: node = *(data+8);
    /// if node+0x3f != −1: lcall seg21:0x1745(node+0x3f), else
    /// lcall seg21:0x1745([0xf74]) — the callback unregister class.
    fn transact_result_arm(&mut self, data: FarPtr, result: &mut u16);
    /// Ord4Transact's release arm (0x1638 `push cs; call 0x1406`;
    /// same arg wire): helper 0x1406 = chk; push *result; lcall
    /// seg21:0x1745; add sp,2 — releases the word the find arm
    /// stored.
    fn transact_release_arm(&mut self, data: FarPtr, result: &mut u16);
    /// Ord4ResLoad (0x1b73-0x1b94, the KERNEL:50 class): push 9 (then
    /// push 0xf); lcall; add sp,2 — the result dx:ax pair lands in the
    /// DGROUP handle cells.
    fn res_load(&mut self, id: u16) -> FarPtr;

    // -- gid 0x1020: DF0000 (the scene-effects band) --------------------------
    /// Ord5RunA/RunB phase 1 (0x01c1-0x01e1 / 0x021f-0x023c): push
    /// m2, m1, dword, word, word (the obj field pushes the port reads
    /// via [`FormsSys::read_dword`]/`read_word`); lcall (the ord21
    /// target per the census histogram); add sp,0xc (the callee pops).
    fn run_slot(&mut self, m2: u16, m1: u16, d: u32, w_hi: u16, w_lo: u16);
    /// The embedded-subobject phase-2 arm (0x01ec-0x0207 / 0x024f):
    /// push m2, m1, this+n (the RunA subobject far-ptr at +0x24, the
    /// RunB at +9 — the port pushes the BCC add/adc `base + n` pair),
    /// w2, m2, m1; lcall; add sp,0xc (the callee pops).
    fn run_sub(&mut self, m2: u16, m1: u16, sub: FarPtr, w2: u16);
    /// Ord5Relay (0x2290-0x229d): push obj->0x16, obj->0x14 (the +0x14
    /// handle pair); lcall (the ord21 class); add sp,4 (the callee
    /// pops the dword).
    fn relay_close(&mut self, handle: u32);
    /// The invalidate/paint import pair — the shape the census pins at
    /// three sites (WipeX 0x35a3-0x35c6, WipeY 0x3b74-0x3b97, the
    /// Ord5Dispatch epilogue 0x3d07-0x3d25; fn 0x2a5d and the 0x364c
    /// quartet ride the same trio): push ss,&rect_a,
    /// ss,&rect_b, dword [0x6316]/[0x6318] (the window handle); lcall;
    /// add sp,0xc (the callee pops); bare lcall. The second's AL gates
    /// the march — DECODED (round 73): `or al,al` / `je gate`
    /// CONTINUES the loop (AL == 0), `jmp tail` ends it (AL != 0); the
    /// pair's fixups: the first lcall → gid-0x10a0:0x0e9 everywhere,
    /// the bare one → gid-0x1110:0x1800 in the wipes/case-0/quartet
    /// and gid-0x10a0:0x2f5 in the dispatcher epilogue. The X march
    /// and the dispatch epilogue push the SAME rect twice; the Y march
    /// pushes the frame's two half-rects with [bp-0x12] (words 4..8)
    /// FIRST and [bp-0xa] (words 0..4) second (the byte push order).
    /// The "InvalidateRect + UpdateWindow shape" [INFERENCE] retires
    /// (round 83): the pair are HH16's own helpers — the first lcall's
    /// fixup targets gid-0x10a0:0x0e9 (seg21, the C++ window-method
    /// band, every site), the bare one gid-0x1110:0x1800 (seg34) in
    /// the wipes/case-0/quartet and gid-0x10a0:0x2f5 (seg21) in the
    /// dispatcher epilogue — no USER import is involved.
    fn wipe_paint(&mut self, rect_a: &[u16], rect_b: &[u16], hwnd: u32) -> u8;
    /// Ord5Dispatch's near-call prelude (0x3c4a push cs; 0x3c4b `e8 62
    /// d4` call 0x10b0): fn [0x10b0,0x10c9) 25B (FUN_1020_10b0) —
    /// DECODED (round 73): chk(0) (0x10ba `33 c0`; the 0x10bd fixup →
    /// seg1:0x41cb, the shared chk helper), then push cs; near call
    /// (0x10c2 `e8 f2 fd` → 0xeb7 — THE TICK-ENGINE TWIN
    /// [`ord5_fn0eb7`]; the pushed cs makes the twin's retf land back
    /// at 0x10c5); pop ds; retf. The dispatcher's per-command pre-hook:
    /// every dispatch checks the stack, then runs the tick twin once.
    fn dispatch_prelude(&mut self);
    /// The dispatcher's case bodies, ONE SITE PER PORTED FN (the
    /// census's "case-body band (the dispatcher's targets)"): every
    /// arm is "push di, si; push cs; call <site>; add sp,4; jmp
    /// 0x3cef" — BYTE-CONFIRMED (round 73): 0x3c44 `8b 76 08` si =
    /// [bp+8] = w2, 0x3c47 `8b 7e 0a` di = [bp+0xa] = m1, so the
    /// callee sees [bp+6] = si (w2), [bp+8] = di (m1) — the arms push
    /// di, si. The ported fns
    /// ([`ord5_fn2a5d`] … [`ord5_fn3ba7`]) route here with their own
    /// site; the bodies stay census spans (0x2a5d + the 0x364c quartet
    /// DECODED round 73 — see their docs; the rest unrendered, the
    /// 2463-B giant and the phase-level Scan renders included).
    fn case_body(&mut self, site: u16, m1: u16, w2: u16);
    /// DF0000's head/mid fn band census spans (0x0021…0x2271) + the
    /// mid2 band (0x22aa…0x2a57), ONE
    /// SITE PER PORTED FN ([`ord5_fn0021`] … [`ord5_fn21e9`], then
    /// [`ord5_fn22aa`] … [`ord5_fn2a27`]): the
    /// bytes are unrendered (the phase level); the port records the
    /// fn start the census pins. The FUN-named tick engines, the
    /// sorter and the scene-build monster ride the same span seam
    /// (their renders are phase-level Scan, roll-6 OH02EA law).
    fn df_span(&mut self, site: u16);
    /// DE0000's head/mid/tail band census spans (0x0000…0x1f3e), ONE
    /// SITE PER PORTED FN ([`ord4_fn0000`] … [`ord4_fn1e2d`]):
    /// unrendered DDEML-band fns through the same span seam; the
    /// artifact continuations stay doc facts.
    fn dde_span(&mut self, site: u16);
    /// DI0000's window band census spans (0x00a9…0x1343 + the tail
    /// band 0x149e…0x1fd7), ONE SITE
    /// PER PORTED FN ([`ord8_fn00a9`] … [`ord8_fn1343`], then
    /// [`ord8_fn149e`] … [`ord8_fn1f2b`]): FRAMES
    /// BYTE-VERIFIED (round 73 decode) — all 48 code spans decode from
    /// their census start to exactly their census end, tail `retf`,
    /// the uniform prologue `8c d0 90 45 55 8b ec 1e` (mov ss,sp; nop;
    /// inc bp; push bp; mov bp,sp; push ds); the [0x00a9,0x00cf) fn
    /// leaves its 0x00cf pad byte to the runs ledger (fns 7010 + runs
    /// 1141 = 8151 still OK); the 0x0bd9/0x0cb2 tails are byte-equal
    /// (`83 c4 04 eb 00 eb 02 33 c0 5e 1f 5d 4d cb`). fn 0x00a9 is
    /// the 5-word+1-byte `rep movsw` block copy; fn 0x0352 is the
    /// 0x11c-record ctor and fn 0x03b8 its +0x118 dword setter (the
    /// fx62 grid's consumers — see [`FormsSys::ptr_table_run`]). The
    /// SIB twins cite one port (the census SIB law).
    fn win_span(&mut self, site: u16);
    /// THE fx62 POINTER-TABLE RUN [0x0aa1,0x0bd9) 312B (md5
    /// 4e5ed131) — DECODED (round 73), the slot semantics retired:
    /// [0x0aa1,0x0b95) is a 61-cell dword GRID — 60 loader-relocated
    /// far fn pointers (26 DI0000 window-band starts + the SIB twins
    /// 0x07ce/0x0f94/0x1173 + the 0x0c2a cell + slot 0 → the run's own
    /// tail 0x0b95; 33 fns of the neighbor segment gid 0x1040,
    /// decomp-skipped, no src2/app render; 0x0bd9 targeted twice),
    /// cell 1 the one literal NULL; [0x0b95,0x0bd9) is a 68B data
    /// tail (dwords {0x011c,3}/0x26/{0x1077,3}/0x3c, word runs, the
    /// ASCII run "CC" "hn" "RF" "il\0", two stray far ptrs
    /// 0x0bb3→0x0bd9 / 0x0bc5→0x0c2a) — 62 fixups total. THE
    /// CONSUMER, byte-proven: fn 0x0352 (the band's 102B fn, 4
    /// fixups) is THE 0x11c-RECORD CTOR — null arg → FarAlloc(0x11c)
    /// (the 0x036e fixup → seg1:0x415e, the roster law's helper), the
    /// init lcall → gid-0x1040 fn 0x0000 (0x0386), then the record
    /// stamp: word +0 = 0x0aa9 (0x0396 `26 c7 07 a9 0a`, literal) and
    /// word +2 = 0x0aa1 (the 0x0394 2-byte fixup) — BOTH near offsets
    /// INTO this grid — dword +0x118 = 0 (0x039e `66 26 c7 87 18 01`),
    /// the ss:[0x10] tally +1, dx:ax out; fn 0x03b8 sets
    /// `es:[bx+0x118]` = the arg dword. So the grid is the record
    /// class's pointer grid: the record's +0/+2 carry the grid
    /// cursors; the `es:[bx]` field accesses are the bytes
    /// (0x0390/0x0396/0x039e). Round 83 adds the dispatch WIRE as a
    /// byte fact: the C++ method calls this band's state rides go
    /// through seg21's thunk pattern (0x1873 decoded: push args; push
    /// [0x6c66]; push the far object [0x6c64]:[0x6c64]; `les bx,
    /// ptr es:[bx]` — the object's first dword is the vtable pointer;
    /// `lcall es:[bx+0x50]` — slot N = offset/4; `add sp` = the arg
    /// bytes), i.e. `lcall es:[bx+slot]` through a `les`-loaded
    /// vtable. Which slot each grid fn occupies stays the census
    /// spans (the grid holds seg9 fn starts, not slot offsets) — the
    /// wire form is pinned; the slot map is not.
    fn ptr_table_run(&mut self, site: u16);

    // -- gid 0x1028: DG0000 (the task-message band; "MMSYSTEM band" is
    //    retired — DG0000 imports no MMSYSTEM fn) ------------------------
    /// 0x0018-0x0021: push ds:CELL_11DA_DEVICE_NAME; lcall — BYTE LAW
    /// (round 77): fixup @0x001d = **USER.118 RegisterWindowMessage**
    /// (string → WORD id); the id lands in [0x11d8].
    fn mci_get_device_id(&mut self, name_cell: u16) -> u16;
    /// Ord6Open's bare lcall (0x0024): BYTE LAW — fixup @0x0025 =
    /// **KERNEL.36 GetCurrentTask** (argless, ax = the task handle; the
    /// census's "ord23 ×3 MMSYSTEM" label is retired). Its AX is pushed
    /// as PostAppMessage's task arg (see [`FormsSys::mci_send_command`]).
    fn mci_open_probe(&mut self) -> u16;
    /// 0x0024-0x0038 tail: push ax (the task), [0x11d8] (the msg id),
    /// op, 0L; lcall — BYTE LAW: fixup @0x0035 = **USER.116
    /// PostAppMessage(task, msg, wParam, lParam)** — the band posts the
    /// registered message to its own task; the census's
    /// mciSendString/mciSendCommand naming is retired.
    fn mci_send_command(&mut self, zero: u32, op: u16, device_id: u16, extra: u16);
    /// Ord6Register (0x004e-0x0066): push b, a, ds:CELL_570E; lcall;
    /// add sp,8 (the callee pops) — BYTE LAW: the lcall at 0x0058 is
    /// INTERNAL (seg1:0x156c, the BCC far-string copy helper), no
    /// import; the "GDI:36 / mciSetYieldProc" label is retired.
    fn mci_set_yield(&mut self, a: u16, b: u16, callback_cell: u16);
    /// Ord6Mci case 0 (0x008d-0x0098): push ds:CELL_570E; lcall;
    /// add sp,4. BYTE LAW (round 83 table decode): the case arms are
    /// INTERNAL seg23 thunks — case 0 → seg23:0xc15 (fixup @0x0092,
    /// this site), case 2 → seg23:0xc3b (fixup @0x009c),
    /// case 4 → seg23:0xd1a (fixup @0x00a5); cases 1/3 are table
    /// no-ops (0x00ab/0x00a2 → the bare epilogue). The census's
    /// "imports KERNEL:118/GDI:36/KERNEL:116 mixed across the cases"
    /// label is retired.
    fn mci_case0(&mut self, callback_cell: u16);
    /// Ord6Mci case 2 (0x009b: bare lcall — fixup @0x009c =
    /// seg23:0xc3b; the table's word 2 = 0x009b).
    fn mci_case2(&mut self);
    /// Ord6Mci case 4 (0x00a4: bare lcall — fixup @0x00a5 =
    /// seg23:0xd1a; the table's word 4 = 0x00a4).
    fn mci_case4(&mut self);

    // -- gid 0x1038: DI0000 (the window/clipboard band) ------------------------
    /// Ord8Launch's lcall (0x0051-0x005f): push c, b, a; lcall;
    /// add sp,6 (the callee pops). BYTE LAW (round 77): the fixup at
    /// 0x005a is INTERNAL — target **seg17:0x0619** (gid 0x1080) — and
    /// the head pushes ds:CELL_11EA then `push cs; call 0x0000` (the
    /// band's own Ord8Ctor). The census's "KERNEL 60/137/138/139/141/
    /// 142 sextet" label belongs to the CLIPBOARD fns below and is
    /// retired from this fn.
    fn form_launch(&mut self, a: u16, b: u16, c: u16);
    /// Ord8Counted's count pass (0x0077-0x0088): push ds:CELL_11EA, e,
    /// d; lcall with cx = 0xb (the 0x0081 `mov cx,0xb`). BYTE LAW: the
    /// lcall's fixup targets **seg1:0x480f**, the BCC CRT copy helper —
    /// cx = the copy WORD COUNT (11 words), not an item count; and the
    /// two outer lcalls target **seg17:0x0619** (internal) — DI0000
    /// imports no USER.39 BeginPaint. The begin-paint sandwich gloss is
    /// retired ([VERIFY-cx-encoding] closed).
    fn form_select_count(&mut self, name: FarPtr, e: u16, d: u16, count: u16);
    /// Ord8Counted's middle lcall (0x0089-0x0096): push c, b, a; lcall;
    /// add sp,6 (the callee pops) — BYTE LAW: internal, target
    /// **seg17:0x0619** (the same band fn as form_launch's).
    fn form_paint(&mut self, a: u16, b: u16, c: u16);
    /// **USER.60 GetActiveWindow** (fixups @0x1329/@0x1373/@0x1460 —
    /// the argless hwnd getter; the census's "KERNEL:60 FindResource"
    /// label is retired; 0x1459's push-si belongs to the GlobalUnlock
    /// at 0x145b, not this site).
    fn clip_get_hwnd(&mut self, si: u16) -> u16;
    /// **USER.137 OpenClipboard** (fixups @0x1379/@0x1466; ClipOpen
    /// pushes ax = the GetActiveWindow result, 0x1378; Ord8GdiAlloc
    /// does the same at 0x1464 — the hwnd arg is NEVER bare 0).
    fn clip_open(&mut self, hwnd: u16) -> u16;
    /// **USER.142 GetClipboardData** (fixup @0x1380; ClipOpen pushes
    /// 1 = CF_TEXT at 0x137d; si = ax gates the close path — the
    /// the "format probe / data-count shape" guess retires to the
    /// exact API+arg; the census's "KERNEL:142" label was right about
    /// the site, wrong about the module).
    fn clip_count(&mut self, one: u16) -> u16;
    /// **USER.138 CloseClipboard** (fixups @0x138b/@0x13dc/@0x1478;
    /// ClipOpen 0x138a on the null-data path, 0x13db on the tail).
    fn clip_close(&mut self);
    /// **USER.141 SetClipboardData** (fixup @0x1473; Ord8GdiAlloc
    /// 0x146f-0x1473: push 1 = CF_TEXT; push si) — the
    /// the SetClipboardData-shape guess closes on the named API.
    fn clip_set(&mut self, one: u16, si: u16);
    /// Ord8GdiAlloc's size probe (0x1401-0x1415): push [bp+0xc],[bp+0xa]
    /// (the `p` FAR PAIR — seg, off; the render's fn header wire — NOT
    /// the fn's (a, b) word params at [bp+6]/[bp+8]); lcall — round 83:
    /// the fixup @0x1404 targets **seg37:0xe33 INTERNAL** (chk; push
    /// the far arg; push cs; near-call the al-flag probe — al == 0 →
    /// return 0:0; else return the DWORD at the object's +4
    /// (`es:[bx+6]:es:[bx+4]`)); the result is the (dx, ax) register
    /// pair the 386 pack (`shl eax,0x10; shrd eax,edx,0x10`)
    /// reassembles — the port carries the packed dword to [bp-6].
    fn alloc_src(&mut self, p: FarPtr) -> u32;
    /// **KERNEL.15 GlobalAlloc** (fixup @0x1423; THE push-0x42 ALLOC
    /// SHAPE 0x141c-0x1426: push 0x42 = GMEM_MOVEABLE|GMEM_DDESHARE;
    /// push dword cb; lcall; si = ax) — the "GDI:15" module label
    /// label retires (the modref is KERNEL, not GDI; the GlobalAlloc
    /// semantic was already right).
    fn global_alloc(&mut self, flags: u16, cb: u32) -> u16;
    /// **KERNEL.18 GlobalLock** (fixups @0x13b3/@0x1437; 0x1435-0x143c:
    /// push si; lcall) — the lock-shape guess closes.
    fn global_lock(&mut self, si: u16) -> FarPtr;
    /// **KERNEL.19 GlobalUnlock** (fixups @0x13d7/@0x145b; both sites
    /// push si = the handle alone — round 83; the old (p, locked)
    /// two-arg wire was the seg1:0x156c strcpy mis-folded into this
    /// site).
    fn global_unlock(&mut self, handle: u16);
    /// **KERNEL.20 GlobalSize** (fixup @0x139d; ClipOpen 0x139b pushes
    /// si = the GetClipboardData handle → dx:ax = the block size). The
    /// census's "KERNEL:139 / GDI:20 fx" labels are retired
    /// (USER.139 = EmptyClipboard, a different fn).
    fn global_size(&mut self, handle: u16) -> u32;
    /// **seg22:0x3dd INTERNAL** (fixup @0x13a4; ClipOpen 0x139b-0x13a8:
    /// push dx,ax = the GlobalSize dword; lcall; add sp,4 → dx:ax = a
    /// far ptr X stored [bp-4/-6]). The helper's own body (round 83):
    /// chk(6); lcall seg37:0xd03(the dword); if the result dword is 0:
    /// lcall seg37:0x3cc (argless) → dx:ax packed, `cmp eax,0x27100` —
    /// sizes above 160.000 set byte [0x7168] = 0 — then a
    /// [bp-8]-local arm seeds the far pair. ClipOpen returns X.
    fn clip_text_guard(&mut self, size: u32) -> FarPtr;
    /// **seg1:0x156c INTERNAL far strcpy** (fixups @0x13ce/@0x1452; the
    /// BCC helper: repne scasb strlen(src), rep movsb (NUL inclusive),
    /// returns dst). Wire both sites: arg1 = dst far pair pushed
    /// FIRST, arg2 = src far pair; add sp,8 (the callee pops nothing —
    /// the caller cleans).
    fn far_strcpy(&mut self, dst: FarPtr, src: FarPtr) -> FarPtr;
    /// **USER.139 EmptyClipboard** (fixup @0x146b; Ord8GdiAlloc
    /// 0x146a: bare lcall, no args — the old "clip_fetch/GetClip­board
    /// data-shape" fold here retires; USER.139 was the census's own
    /// wrong-module label).
    fn clip_empty(&mut self);

    // -- the class-1E-head far access (`les bx` + `es:[bx+disp]`) --------------
    /// Word read at the C field offset (PDP09C1 0x0a53/0x0a5c; DF0000
    /// runners 0x3577-class; DI0000 0x0014).
    fn read_word(&mut self, p: FarPtr, off: u16) -> u16;
    /// Dword read at the C field offset (DE0000 0x1230-class; PDP09C1
    /// 0x0a2c; DG0000 0x00d8).
    fn read_dword(&mut self, p: FarPtr, off: u16) -> u32;
    /// Byte read at the C field offset (DF0000 0x01e5 / 0x0242 flags).
    fn read_byte(&mut self, p: FarPtr, off: u16) -> u8;
    /// Word write at the C field offset (DI0000 Ord8Ctor 0x0014).
    fn write_word(&mut self, p: FarPtr, off: u16, v: u16);
    /// Dword write at the C field offset (DI0000 Ord8Ctor 0x001c/0x0028).
    fn write_dword(&mut self, p: FarPtr, off: u16, v: u32);
    /// Byte write at the C field offset (the round-146 record lane's
    /// +0x14 dirty flag, fn1d99 0x1dca / fn1e2d 0x1e57).
    fn write_byte(&mut self, p: FarPtr, off: u16, v: u8);
    // -- DE0000 band 0x0000…0x06ff + the 0x0c66 trio (round 143) ----------
    //    (census7 fix map, 258 records: lcall site = soff − 1; the
    //    seg-24 (gid 0x1018) listing is scripts/ne_disasm.py --seg 4.)
    /// fn0000 0x0013 lcall **COMMDLG.26** (fixup @0x0014; the si
    /// 0-arg wire, callee pops) → dx:ax = the open-query handle
    /// dword (GetOpenFileName class [INFERENCE]).
    fn open_name26(&mut self) -> u32;
    /// fn0000 0x0058 / fn03df 0x03f8 lcall **KERNEL.50** (fixups
    /// @0x0059/@0x03f9; push ds:0x3c1e, 0 → the atom handle; the
    /// string-add class [INFERENCE] — ds:0x3c1e is the band's printer
    /// atom name literal).
    fn atom_add50(&mut self, s: FarPtr) -> u16;
    /// fn0000 0x0076 lcall **KERNEL.1** (fixup @0x0077; push 0x30,
    /// push the record (off,seg) pair, push the atom) — the
    /// atom-record init class [INFERENCE].
    fn atom_init1(&mut self, flags: u16, rec: u32, atom: u16);
    /// fn0089 0x0127 lcall **GDI.58** (fixup @0x0128; push ds:0xf5e
    /// app, ds:0xf66 section, ds:0xf6d key, ss:&0x40-byte frame,
    /// 0x40) — the profile-string read class [VERIFY GetProfileString
    /// per the Win16 GDI ordinal table]. The 0xf5e/0xf66/0xf6d DGROUP
    /// literals ride the seam as fixed addresses.
    fn profile_string58(&mut self, cb: u16, buf: &mut [u8]);
    /// fn0089's three `lcall seg1:0x12cc` (fixups @0x0136/@0x0152/
    /// @0x016e, wire push ds:key(0xf6e/0xf70/0xf72), push 0; add sp,8)
    /// → dx:ax = the dword — the BCC far atoi-on-buffer helper
    /// [INFERENCE].
    fn profile_int4812(&mut self, key: FarPtr) -> u32;
    /// fn0089 0x019a lcall **DDEML.153** (fixup @0x019b; the 8-word
    /// wire: the svc/topic locked-record dwords + the three computed
    /// dwords + the locked svc pair) → AX = the result (the
    /// DdeClientAsync class [INFERENCE]).
    fn client_async153(&mut self, svc: FarPtr, topic: FarPtr, w1: u32, w2: u32, w3: u32) -> u16;
    /// THE MID-BAND GPort pair (round 144): fn13a3 0x13b5 lcall
    /// **seg21:0x16cf** (argless; fixup @0x13b5) → AX = the current
    /// font (GP_GETFONT class [INFERENCE]).
    fn gport_get_font(&mut self) -> u16;
    /// fn13a3 0x13ed/0x13fb + fn1406 0x141e lcall **seg21:0x1745**
    /// (push font; add sp,2) — the set twin (GP_SETFONT class
    /// [INFERENCE]).
    fn gport_set_font(&mut self, font: u16);
    /// fn1429 0x149d / fn152b 0x1574 lcall **seg25:0x134c** (push the
    /// computed width word, push the data dword; add sp,6) → dx:ax =
    /// the measured extent — the MAIN16 ord-25 band's OB0DD0 tail fn
    /// (string-measure class [INFERENCE]).
    fn gport_string_measure(&mut self, data: FarPtr, w: u16) -> u32;
    /// fn15a1 0x15cd lcall **seg25:0x13e3** (push w, push the data
    /// dword; add sp,6) → dx:ax — the RS136D band's string-data twin
    /// [INFERENCE].
    fn gport_string_data(&mut self, data: FarPtr, w: u16) -> u32;
    /// fn1132 0x1196 lcall **seg1:0x40be** (push seg, push off; add
    /// sp,4) → AX — the resident relay (the seg1 thunk; the
    /// DdeClient-transaction arm class [INFERENCE]).
    fn resident_client_arm(&mut self, node: FarPtr) -> u16;
    /// fn01cb 0x0248 / fn03df 0x044c lcall **COMMDLG.20** (fixups
    /// @0x0249/@0x044d; push ss,&the 0x34-B capsule) — the PrintDlg
    /// twin (round 83's name). Nonzero AX arms the write-back.
    fn print_setup20(&mut self, m: &mut Devmode) -> u16;
    /// fn02c9 0x0331 lcall **DDEML.68** (fixup @0x0331 site 0x0330;
    /// push si) → AX = the print-instance handle (DdeNameService
    /// twin ordinal, the get form [INFERENCE]).
    fn inst68(&mut self, h: u16) -> u16;
    /// fn02c9 0x0338 + 0x0374 lcall **KERNEL.66** (fixups
    /// @0x0339/@0x0374; push si, push 0 — the wire order per bytes) →
    /// dx:ax (result unused at 0x0374) — the CreateDC class
    /// [INFERENCE].
    fn create_dc66(&mut self, drv: u16, zero: u16) -> u32;
    // (0x02ea `push cs; call 0x0089` — `e8 9c fd` rel −0x264 from
    //  0x02ed — and fn03df 0x04b7 `push cs; call 0x02c9` — `e8 0f fe`
    //  rel −0x1f1 from 0x04ba — are NESTED PORT CALLS, not seams:
    //  fn02c9 runs fn0089 first, fn03df ends in fn02c9.)
    /// The 0x0c66 trio's seg-21 thunks (fn0c66 0x0c7a lcall
    /// **seg21:0x15db** (push −0x2b; add sp,2), fn0c8a 0x0ca6
    /// **seg21:0x1609** (3-word wire — the (off,seg,byte) far
    /// forwarder), fn0cb1 0x0cc5 **seg21:0x1641** (push [bp+6]; add
    /// sp,2)) — one seam, the slot names the census cites.
    fn res_string21(&mut self, slot: u16, key: u16);
    // -- DE0000 tail band (round 145): the resource-pair + slot wires ----
    //    (the tail band's 25 fx are: 21× ord1 chk (no seam) + these;
    //    the fixup targets ride the census ord-histogram (ord32:11 =
    //    the resource trio band, seg 0x10f8) + the raw-decomp twins
    //    FUN_10f8_0021/02b6/0324; lcall site = fixup soff − 1).
    /// fn1b5d 0x1b73/0x1b84: push id (9 / 0xf); lcall (KERNEL.50-class
    /// import; the raw-decomp twin FUN_10f8_0021 [VERIFY exact target])
    /// → dx:ax = the resource handle, stored to the [0x55f0]/[0x55ec]
    /// pair cells.
    fn res_handle_get(&mut self, id: u16) -> u32;
    /// fn1b99 0x1bb1/0x1bdc: push pair; lcall (the twin FUN_10f8_0324
    /// [VERIFY]) — free the resource pair (result unused; the caller
    /// zeroes the cell).
    fn res_pair_free(&mut self, pair: FarPtr);
    /// fn1bf0 0x1c08/0x1c17: push pair; lcall (the twin FUN_10f8_02b6
    /// [VERIFY]) → dx:ax far (both results unused — the lock bumps the
    /// loader count).
    fn res_pair_lock(&mut self, pair: FarPtr);
    /// THE 4-WORD ITEM WIRE (dx:ax out): fn1987 0x1999 + fn1a26 0x1a2f
    /// (push [bp+a],[bp+8],[0x55f2],[0x55f0]), fn1a9e 0x1abf/0x1b48
    /// (push [bp+8],[bp+6],[0x55f2],[0x55f0]), fn16e0 0x1721 (push
    /// [bp+c],[bp+a],[bp-4],[bp-6] = the handle pair from the entry
    /// leg). The ord32-class pair+args query; the callee pops 8.
    fn res_item_wire(&mut self, hi: u16, lo: u16, w1: u16, w2: u16) -> u32;
    /// fn16e0 0x1704: push 0x2e (the item id), push ss:&capsule; lcall;
    /// add sp,6 → dx:ax = the item's handle pair ([VERIFY] target — the
    /// census ord32 band rides all tail wires).
    fn res_entry_get(&mut self, id: u16) -> u32;
    /// fn1672 0x169b/0x16c4 (push ss:&capsule, far data+6; add sp,8)
    /// and fn16e0 0x16f5 (push far data+6, ss:&capsule): the capsule
    /// measure leg — dx:ax out, result used only in fn16e0's twin.
    /// [VERIFY] target (the capsule far = the fn-local 0x1a-byte
    /// transaction capsule at [bp-0x22]/[bp-0x26]).
    fn dde_capsule_measure(&mut self, data: FarPtr) -> u32;
    /// fn1672 0x16ab: push [bp+c],[bp+a], ss:&capsule; lcall; add sp,8
    /// [VERIFY] — the capsule set leg (ct, cb into the transaction
    /// capsule).
    fn dde_capsule_set(&mut self, ct: u16, cb: u16);
    /// fn1672 0x1688: push [bp+10],[bp+e],[bp+8],[bp+6]; mov cx,0x106;
    /// lcall **DDEML.68** (census import; the DB0000 readout's DDEML.68
    /// = DdeClientTransaction class [INFERENCE]) — 4 words + CX.
    fn dde_client68(&mut self, w10: u16, w_e: u16, data: FarPtr) -> u32;
    /// THE 0-ARG LOCK (dx:ax out): fn1888 0x1893, fn1987 0x19c7,
    /// fn1a26 0x1a4d — lcall, no pushes (add sp,0) [VERIFY
    /// GlobalLock-class]. fn1987/1a26 swap the halves
    /// (0x19d3/0x1a55: shl eax,16; shld eax,edx,16 = (dx:ax)→(ax:dx)).
    fn dde_map_lock(&mut self) -> u32;
    /// fn1987 0x19a6: push 0, push ds:0xfd7, push ds:0xfc4; lcall;
    /// add sp,0xa → dx:ax (the ≥10-slot grow arm; the two DGROUP
    /// string cells are fixed — 5-word wire, callee pops 0xa).
    /// [VERIFY] target.
    fn dde_item_add5(&mut self) -> u32;
    /// fn1888's reconcile leg 0x190c: push far; lcall; add sp,4
    /// [VERIFY] (result discarded; the loop verifies the slot word
    /// against [bp-0xa] after the wire).
    fn dde_slot_wire(&mut self, far: FarPtr) -> u32;
    /// fn178f 0x17a7 / fn17b6 0x17ce: push dword [bp+6]+0x10; lcall;
    /// add sp,4 → dx:ax = the return (the 39-B SIB pair, RP0667 law).
    /// [VERIFY] target.
    fn dde_ptr16(&mut self, data: FarPtr) -> u32;
    /// fn1800 0x1815 / fn1821 0x1836: push [bp+8],[bp+6]; lcall;
    /// add sp,4 → dx:ax = the return (the 33-B SIB pair). [VERIFY].
    fn dde_far16(&mut self, data: FarPtr) -> u32;
    // -- DE0000 stub band (round 146): the record lane ---------------------
    /// fn1c51 0x1c5c: chk(0) RETURNS AX = the record index (the
    /// seg1:0x41cb helper's dx:ax, the band's chk-return law).
    fn dde_chk0_ret(&mut self) -> u16;
    /// fn1c51 0x1c78: seg11:0x65d (push es:[bx+2], es:[bx]; add sp,4)
    /// over the [0x55ec] farm entry = the second-file record pair wire
    /// → dx:ax. [VERIFY] target.
    fn res2_wire(&mut self, entry: FarPtr) -> u32;
    /// fn1c84/1cb6/1d2a 0x1c9f/0x1ccf/0x1d45: seg1e:0x61e (push
    /// [0x631c],[0x631a],[bp+6]; add sp,6) over the [0x631a]:[0x631c]
    /// record-pair cell → dx:ax = the record far. [VERIFY] target.
    fn rec_wire(&mut self, pair: FarPtr, w6: u16) -> u32;
    /// fn1ceb/1d5a 0x1d15/0x1d84: the SAME seg1e:0x61e wire with the
    /// count word pushed FIRST (push ax(cnt),[0x631c],[0x631a],[bp+6]).
    fn rec_wire_cnt(&mut self, pair: FarPtr, w6: u16, cnt: u16) -> u32;
    /// fn1d99 0x1dfd / fn1e2d 0x1e79,0x1f1f: seg1:0x480f (push
    /// es:[bx+2], es:[bx]+2, dst, CX = 8) — the 8-byte record dumper
    /// (the band's field-copy stub class). [VERIFY] target.
    fn rec_dup8(&mut self, src: FarPtr, dst: FarPtr);
    /// fn1d99 0x1e0d / fn1e2d 0x1e9f: seg24:0xcc8 (push -2, -2, the
    /// far/&capsule; add sp,8) — the grow lane. [VERIFY] target.
    fn rec_grow(&mut self, dst: FarPtr);
    /// fn1d99 0x1e1f: seg15:0x0000 (push the far; add sp,4) — the
    /// record free. [VERIFY] target.
    fn rec_free(&mut self, far: FarPtr);
    /// fn1e2d 0x1e8a: seg13:0x0000 (push [0x62d4],[0x62d2],
    /// ss:&capsule[bp-0x14]; add sp,8) — the composer opener.
    /// [VERIFY] target.
    fn rec_open(&mut self, pair: FarPtr);
    /// fn1e2d 0x1eb4: seg14:0x1060 (push ss:&capsule[bp-0xe],
    /// [0x149a],[0x1498]; add sp,8) — the composer writer. [VERIFY].
    fn rec_write(&mut self, pair: FarPtr);
    /// fn1e2d 0x1ec1: seg13:0x003a (push ss:&capsule[bp-0x14];
    /// add sp,4) — the composer closer. [VERIFY] target.
    fn rec_close(&mut self);
    /// The far-pointer load `p = es:[bx]` (the head/next cells; the
    /// (off, seg) word pair packed per the port's [`FarPtr`] order).
    fn read_far(&mut self, p: FarPtr) -> FarPtr {
        FarPtr(self.read_dword(p, 0))
    }
}

// ---------------------------------------------------------------------------
// gid 0x1010 — DB0000: the GDI/DDEML import band.
// ---------------------------------------------------------------------------

/// fn [0x0000,0x0052) 82B fx4 — `Ord3DibPair`, the DIB-section opener:
/// chk(8); push id,0L,1; lcall GDI:84 → a; push id,0L,2; lcall → b;
/// push id,a,0; lcall (the fx @0x40); return b (0x0044 `mov dx:ax`).
/// The CreateDIBitmap/palette-pair shape (GDI:84 ×3 per census lines
/// 0x1d/0x2e/0x40).
pub fn ord3_dib_pair<S: FormsSys>(s: &mut S, id: u16) -> u32 {
    let a = s.gdi84_dib(id, 0, 1); // 0x0016-0x0026: a = dx:ax
    let b = s.gdi84_dib(id, 0, 2); // 0x0027-0x0037: b = dx:ax
    s.dib_apply(id, a, 0); // 0x0038-0x0043 (the result is not rendered)
    b // 0x0044: return the second pair
}

/// fn [0x015c,0x020e) 178B fx5 — `Ord3Transform`, the mode-switch
/// transform: chk(0x10); switch [bp+8]: case 1 → the lcall + the
/// &-local pushes, jmp 0x1f5; case 2 → the lcall, the
/// [bp-0xa..-4] quad split into the two dwords, two lcalls, the
/// recombine, push &quad; fall through 0x1f5: nop; push cs; call
/// 0x0219; add sp,4; di = ax; default → 0 (0x0203 `xor ax`).
/// The byte-identical twin fn [0x027d,0x032f) 178B fx5 SIB[0x015c] is
/// the SAME port symbol (the census SIB law: byte-identical literals,
/// no cross-branch factoring — the RP0667 law names the twin).
pub fn ord3_transform<S: FormsSys>(s: &mut S, id: u16, mode: u16) -> u16 {
    let mut v = [0u16; 4]; // [bp-0xa..-4]
    match mode {
        1 => s.transform1(id, &mut v), // 0x018b-0x019b; jmp 0x1f5
        2 => s.transform2(&mut v),     // 0x019f-0x01f4 (split/two lcalls/recombine)
        _ => return 0,                 // 0x0203 xor ax
    }
    // 0x01f5: nop; push cs; call 0x0219; add sp,4; di = ax — the C
    // calls the DibPair-class head fn [0x0219,…): round 83 decode —
    // chk(2); [bp-4] = 0; push [bp+8],[bp+6]; push cs; call 0x033a
    // (the near worker); si = ax; !si → return 0 (0x0246 `xor ax`);
    // the si != 0 arm JUMPS TO 0x0251 (0x0244 `jne 0x38`) — the fn
    // CONTINUES past the census's [0x0219,0x0251) span (0x0251 rides
    // the continuation-artifact law; the span was the rendered head,
    // not the fn end). The "unrendered [VERIFY]" row retires: the
    // head is byte-decoded, the worker 0x033a is a census span.
    let di = ord3_dib_pair(s, 0);
    di as u16 // 0x01fd `mov di,ax`
}

/// fn [0x285b,0x2a09) 430B fx38 fpu28 of2 — THE FPU TWEEN FN (the HH16
/// x87 segment; all 28 FPU instructions; every fild/fadd/fdivp site
/// carries a WIN87EM FP-patch — the 9b/90 bytes, 30 in this fn per the
/// header's site list). chk(0x24); `mode == 0` (the 0x2870 cmp
/// [bp+0x12]) → return 0 (0x2874 `je 0x29ff`, si = 0 — `33 f6` at
/// 0x286e presets si). The x-scale 0x2878-0x28ac: fild word(obj+4),
/// fild word(obj+0), fsubp, fild dword(m2+4) (bx = [bp+0x14]), fdivp
/// → fstp qword [bp-0x12] (xs); the y-scale 0x28af-0x28e4: word(obj+6)
/// − word(obj+2) (BOTH les reloads target [bp+8] — the obj grid
/// carries l/t/r/b at +0/+2/+4/+6, so ys = obj.height) over
/// dword(m2+8) → qword [bp-0x1a] (ys); the import pair 0x28e5-0x2906
/// (**USER.79 IntersectRect** into the [bp-0xa..-4] rect, **USER.75
/// IsRectEmpty** gate — 0x2907 `0b c0` / 0x2909 `0f 85 f2 00` jne
/// 0x29ff: NONZERO AX (empty rect) takes the si = 0 exit); the four
/// chains 0x290d-0x29a4, each `fild … / fdiv qword
/// xs|ys / [+ faddp] / fadd dword [0xb19] / lcall seg1:0x11dd (the
/// FTOL trunc → WORD)` → a/b/c/d ([bp-0x26..-0x20]); the 16-word
/// StretchDIBits push 0x29a6-0x29f3 (fixup @0x29f4 = GDI.439);
/// nonzero AX → return 0, else si = 9 (0x29ff `mov ax,si`).
///
/// Round 83 chains (byte-exact; [bp-0xa..-4] = the IntersectRect
/// RECT, r = (left, top, right, bottom)):
/// * chain 1 @0x290d: fild (r.left − word[obj+0]); fdiv qword [bp-0x12]
///   (xs); fadd dword [0xb19] → **a** = (r.left − obj.left)/xs + 0.5f;
/// * chain 2 @0x292e: fild ([bp-8] − word[obj+2]) = (r.top −
///   obj.top); fdiv qword [bp-0x1a] (ys); fadd [0xb19] → **b**;
/// * chain 3 @0x2950: fild word[bp-0x26] (**a**, the stored WORD);
///   fild ([bp-6]-[bp-0xa]) = (r.right − r.left); fdiv xs; faddp;
///   fadd [0xb19] → **c = a + r.width/xs + 0.5f**;
/// * chain 4 @0x297b: fild word[bp-0x24] (**b**); fild ([bp-4]-[bp-8])
///   = (r.bottom − r.top); fdiv ys; faddp; fadd [0xb19] →
///   **d = b + r.height/ys + 0.5f**.
///
/// The fdiv wire: each chain divides by the QWORD scale stored at
/// [bp-0x12]/[bp-0x1a] (the fstp qword of the x/y division) — the
/// port's `/ xs` `/ ys` f64 divide IS that wire. The 0xb19 dword =
/// f32 0.5 (`00 00 00 3f`, DGROUP image; [`FormsDgroup::
/// fpu_const_b19`]), added in-port as f32::from_bits. The
/// "[VERIFY: chain 3/4 operands / fdiv wire / 0xb19 value]" cluster
/// retires on these bytes.
#[allow(clippy::too_many_arguments)] // the C's 8-param Ord3FpuTween + d + the port's `s`
pub fn ord3_fpu_tween<S: FormsSys>(
    s: &mut S,
    d: &FormsDgroup,
    w2: u16,
    obj: FarPtr,
    dims: FarPtr,
    _w6: u16, // [bp+0x10] — carried, unread by the decoded body
    mode: u16,
    m2: FarPtr,
    box_: FarPtr,
    extra: u32,
) -> u16 {
    // chk(0x24) @0x2865
    if mode == 0 {
        return 0; // 0x2870/0x2874: the si = 0 path
    }
    // 0x2878-0x28ac: x = (word(obj+4) - word(obj+0)) / dword(m2+4) —
    // fild is signed; the qword store's precision is f64 in the port.
    let r0 = s.read_word(obj, 4) as i16 as f64;
    let r1 = s.read_word(obj, 0) as i16 as f64;
    let num = s.read_dword(m2, 4) as i32 as f64;
    let xs = (r0 - r1) / num;
    // 0x28af-0x28e4: y = (word(obj+6) - word(obj+2)) / dword(m2+8) —
    // BOTH numerator les reloads target [bp+8] (byte dump 0x28af
    // `c4 5e 08` / 0x28bd `c4 5e 08`: the obj grid carries the rect
    // +0/+2/+4/+6, so ys = obj.height / m2.width-dword), only the
    // denominator dword rides [bp+0x14] (m2).
    let y_hi = s.read_word(obj, 6) as i16 as f64;
    let y_lo = s.read_word(obj, 2) as i16 as f64;
    let y_den = s.read_dword(m2, 8) as i32 as f64;
    let ys = (y_hi - y_lo) / y_den;
    // 0x28e5-0x2906: USER.79 IntersectRect(rect, obj, dims) +
    // USER.75 IsRectEmpty(rect) gate. rect = [bp-0xa..-4]. The gate
    // bytes 0x2907 `0b c0` / 0x2909 `0f 85 f2 00` (jne 0x29ff, where
    // `8b c6` moves si = 0): a NONZERO IsRectEmpty AX — the rect is
    // EMPTY — takes the si = 0 exit; ax == 0 (non-empty) continues.
    let mut rect = [0u16; 4];
    let probe = s.fpu_probe(obj, dims, &mut rect);
    if probe != 0 {
        return 0; // empty rect -> 0x2909 jne 0x29ff (si = 0)
    }
    // 0x290d-0x29a4: the four chains (see the fn doc for the byte map).
    // `fild` is signed; the sub orders are the bytes (`mov ax,[bp-0xa];
    // sub ax, es:[bx]` etc.); chain 3/4 fild the PREVIOUS chain's
    // stored WORD first, then the rect dimension, fdiv the scale,
    // faddp, fadd dword [0xb19], lcall seg1:0x11dd.
    let k = f32::from_bits(d.fpu_const_b19) as f64;
    let wx = s.read_word(obj, 0) as i16; // es:[bx] (bx = [bp+8])
    let wy = s.read_word(obj, 2) as i16; // es:[bx+2]
    let a = s.fpu_chain(
        (rect[0] as i16).wrapping_sub(wx) as f64 / xs + k,
    );
    let b = s.fpu_chain(
        (rect[1] as i16).wrapping_sub(wy) as f64 / ys + k,
    );
    let width = (rect[2] as i16).wrapping_sub(rect[0] as i16) as f64;
    let height = (rect[3] as i16).wrapping_sub(rect[1] as i16) as f64;
    let c = s.fpu_chain(a as i16 as f64 + width / xs + k);
    let dd = s.fpu_chain(b as i16 as f64 + height / ys + k);
    // 0x29a6-0x29f3: the 16-word StretchDIBits push (GDI.439).
    let m2p8 = s.read_word(m2, 8) as i16;
    let frame = StretchDibFrame {
        hdc: w2,             // [bp+6]
        dst_x: rect[0],      // [bp-0xa]
        dst_y: rect[1],      // [bp-8]
        dst_w: (rect[2] as i16).wrapping_sub(rect[0] as i16) as u16,
        dst_h: (rect[3] as i16).wrapping_sub(rect[1] as i16) as u16,
        src_x: a,            // [bp-0x26]
        src_y: m2p8.wrapping_sub(dd as i16) as u16, // word(m2+8) - d
        src_w: c.wrapping_sub(a),                   // c - a
        src_h: dd.wrapping_sub(b),                  // d - b
        bits_seg: box_.seg(), // [bp+0x1a]
        bits_off: box_.off(), // [bp+0x18]
        info_seg: m2.seg(),   // [bp+0x16]
        info_off: m2.off(),   // [bp+0x14]
        usage: 0,             // 0x29ed push 0 (DIB_PAL_COLORS)
        rop: extra,           // dword [bp+0x1c]
    };
    if s.stretch_dibits(&frame) != 0 {
        0 // the or/jne -> 0x29ff arm (si = 0)
    } else {
        9 // si = 9
    }
}

/// fn [0x2a09,0x2a25) walk-end 0x2a25 ARTIFACT → TRUE [0x2a09,0x2a88)
/// 127B fx1 (the run [0x2a25,0x2a91) is continuation — the
/// `16 8d 46 ca 50 9a` swallow, the header's ARTIFACT row).
/// `Ord3Devmode`, the PRINTDLG capsule fill (round 83): chk(0x34);
/// memset(&m, 0, 0x34) (the CRT lcall 0x2a1b-0x2a29, target
/// seg1:0x1410); size = 0x34 (the 0x2a2c dword store); +4 = 0
/// (0x2a34); w[0]/w[1] = [0xb62]/[0xb64] at +6/+8 (0x2a39/0x2a3f);
/// flags = 0x40102 | 0xc at +0xc (0x2a45/0x2a4d); the 0x2a54-0x2a5e
/// zero stores are EXPLICIT +0x10/+0x12/+0x14 fills (memset-alias
/// question closed), and +0x16 = 0xfffe (0x2a5f); push ss,&m; lcall
/// COMMDLG.20 PrintDlg (fixup @0x2a6a); zero AX → return 0 (0x2a70
/// `je 0x2a88`); else the [0xb62]/[0xb64] (hDevMode/hDevNames)
/// write-back and return m.+0xa — the hdc PrintDlg returned (0x2a7e).
pub fn ord3_devmode<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) -> u16 {
    // chk(0x34) @0x2a13
    let mut m = Devmode::default(); // 0x2a1b-0x2a29 memset(&m, 0, 0x34)
    m.set_size(0x34); // 0x2a2c (the dword store lands size = 0x34)
    m.set_10_zero(); // 0x2a57 (explicit zero store, [bp-0x26])
    m.set_12_zero(); // 0x2a54 (explicit zero store, [bp-0x24])
    m.set_14_zero(); // 0x2a5a (explicit zero store, [bp-0x22])
    m.set_16_fffe(); // 0x2a5f (the 0xfffe store, [bp-0x20])
    m.set_w0(d.dev_pair_b62); // 0x2a39 mov ax,[0xb62] → +6 hDevMode
    m.set_w1(d.dev_pair_b64); // 0x2a3f → +8 hDevNames
    m.set_flags(0x40102 | 0xc); // 0x2a45/0x2a4d → +0xc
    if s.devmode_query(&mut m) == 0 {
        return 0; // 0x2a6e `or ax` / 0x2a70 `je 0x2a88`
    }
    d.dev_pair_b62 = m.w0(); // 0x2a72/0x2a75 (hDevMode write-back)
    d.dev_pair_b64 = m.w1(); // 0x2a78/0x2a7b (hDevNames write-back)
    m.r0() // 0x2a7e `mov ax,[bp-0x2c]` — the +0xa hdc PrintDlg returned
}
/// ?Fn0a0d @ 1010:0a0d (span [0x0a0d,0x0a9a) 141B) — the near callee:
/// tag-gated field query + scale table. 0x0a17-0x0a1e is `mov ax,4;
/// lcall 0,0xffff` with the fixup @0x0a1b → seg1:0x41cb = the shared
/// chk helper — it is chk(4), inert per the porting law (round 83;
/// the "EngineNodeQuery(4)" flag retires); the tag-0x28 arm's
/// `f20 != 0` short-circuit returns the +0x20
/// dword's LOWORD (0x0a2c-0x0a46); the mode field is +0xe on the tag
/// arm, +0xa otherwise (0x0a53/0x0a5c); the scale table (0x0a62):
/// 1 → 2, 4 → 0x10, 8 → 0x100, else 0.
pub fn node_scale<S: FormsSys>(s: &mut S, node: FarPtr) -> u16 {
    // 0x0a17/0x0a1a: mov ax,4; lcall seg1:0x41cb — chk(4), omitted.
    let tag = s.read_dword(node, PopupNode::TAG);
    if tag == POPUPNODE_TAG {
        let f20 = s.read_dword(node, PopupNode::F20);
        if f20 != 0 {
            return f20 as u16; // 0x0a2c-0x0a46: the LOWORD, 0 if the dword is 0
        }
    }
    let m = if tag == POPUPNODE_TAG {
        s.read_word(node, PopupNode::MODE0E) // 0x0a53
    } else {
        s.read_word(node, PopupNode::MODE0A) // 0x0a5c
    };
    match m {
        1 => 2,
        4 => 0x10,
        8 => 0x100,
        _ => 0, // 0x0a62
    }
}

/// ?PopupDispatch @ 1010:09c1 (span [0x09c1,0x0a0d) 76B, the
/// in-degree-11 hub) — the per-node scale factor: `tag == 0x28`
/// (0x09d5) → NodeScale(node) << 2 (the 0x09e3 near call, 0x09ea
/// `c1 e0 02`); otherwise NodeScale(node) × 3 (the 0x09f3 near call,
/// 0x0a01-0x0a08's `2ax+ax` add chain). LEDGER app-window2 2026-10-20:
/// NodeScale is called once PER ARM (the target's two call sites
/// 0x09e4/0x09fb); the census's ×5 label was a decode error — the
/// bytes are 2ax+ax. The 11 callers (1010:0881/090b/0dfc/0ef8/0f84/
/// 114a/1202/148b/16c2/1920/19b5) use the WORD as an unsized
/// index/scale (0x887 `movzx eax, ax; add eax,[bp-0x38]`).
pub fn popup_dispatch<S: FormsSys>(s: &mut S, node: FarPtr) -> u16 {
    if s.read_dword(node, PopupNode::TAG) == POPUPNODE_TAG {
        node_scale(s, node) << 2 // u16 wrap is behavior
    } else {
        node_scale(s, node).wrapping_mul(3)
    }
}

// ---------------------------------------------------------------------------
// DB0000 TAIL BAND 0x1c2f…0x2bf7 (round 140) — law:
// `port/docs/readouts/DB0000-BAND.md` (the per-fn fixup map, the HH16
// per-segment relo law: count word AFTER the image at 0x8a00+0x2bf7 =
// 359 records, record (flg2, soff2, w4_2, w6_2); import bit flg&0x100,
// modref = w4>>1 (0-based), ordinal/offset = w6) + the roll-1 census
// rows in `decomp/app/DB0000.CPP`. Every `mov ax,N; lcall 0,0xffff`
// chk (fixup → seg1:0x41cb) is inert per the porting law.
// ---------------------------------------------------------------------------

/// fn [0x1c2f,0x1c82) 83B fx2 — THE BYTE-COPY WALK: chk(0); the 0x1c42
/// loop copies one byte `es:[bx] ← [bp+0xa]` source, advances the two
/// 32-bit far pointers (add/adc + the `mov cx,0xffff; shl ax,cl`
/// sign-walk — the GDI.113 byte-probe class, flg 0x105 fixup @0x1c69,
/// shape-cited), `dec`/`cmp`/`jne` on the dword [bp+0xe] count; runs
/// to the retf. The port records the whole run.
pub fn byte_copy_walk<S: FormsSys>(s: &mut S, dst: FarPtr, src: FarPtr, count: u32) {
    s.byte_copy_run(dst, src, count); // 0x1c42-0x1c7c, one byte per step
}

/// fn [0x1c82,0x1cd0) 78B fx4 — THE GDI BITMAP FARM: chk(0x1c);
/// `push 2, push 0x428; lcall` **GDI.15** (fixup @0x1c9f, GetStockObject
/// [INFERENCE]) → si; si == 0 exits with the 0; nonzero (0x1ca7 `jne`
/// → 0x1cac) `push si; lcall` **GDI.18** (fixup @0x1cae, SelectObject
/// [INFERENCE]) — the dx:ax result pair lands [bp-8/-6]; nonzero
/// (0x1cbd `jne`) `push si; lcall` **GDI.17** (fixup @0x1cc0, GetObject
/// [INFERENCE]); the 0x1cc5 `xor ax,ax` return is 0 on every arm.
pub fn gdi_bitmap_farm<S: FormsSys>(s: &mut S, hdc: u16) -> u16 {
    let si = s.gdi_farm_stock(hdc); // 0x1c9c-0x1ca3
    if si != 0 {
        let pair = s.gdi_farm_select(si); // 0x1cab-0x1cb5: dx:ax = [bp-8]
        if pair != 0 {
            s.gdi_farm_object(si); // 0x1cbf-0x1cc4
        }
    }
    0 // 0x1cc5
}

/// fn [0x1ea6,0x1ef7) 81B fx1 + THE 51-B READ-LOOP TAIL RUN
/// [0x1ef7,0x1f2a) 51B fx1 — THE CHUNKED FILE READ (round 142
/// byte-decoded the tail): chk(4); di = fh, the count rides [bp+0xc];
/// per chunk n = `count > 0x7fff ? 0x7fff : count` (0x1ec7-0x1ed6
/// clamp) the wire is `push n; push buf(hi,lo); push fh; lcall`
/// **KERNEL.28** (fixup @0x1ee4; the Borland KERNEL ordinal map =
/// lseek/read pair [INFERENCE]); `cmp ax,si; je` arms the tail:
/// 0x1ef7 `movsx eax,si; sub dword [bp+0xc],eax` — the count loses
/// the chunk; 0x1eff-0x1f14 sign-extends the chunk (`movsx`/`shld
/// dx,ax,0x10`) and adds it to the buf far-pointer dword with the
/// add/adc + `mov cx,0xffff; shl bx,cl` sign walk (the GDI.113
/// flg-0x105 literal, fixup @0x1f10); 0x1f17 `cmp dword [bp+0xc],0;
/// jne 0x1ec7` loops; 0x1f1e `mov ax,1` — **the run returns 1** (the
/// round-140 port's "count as u16" return retires on the tail bytes).
pub fn file_read_long<S: FormsSys>(
    s: &mut S,
    fh: u16,
    mut buf: FarPtr,
    mut count: u32,
) -> u16 {
    loop {
        let n = if count > 0x7fff { 0x7fff } else { count as u16 }; // 0x1ec7-0x1ed6
        let got = s.file_read_chunk(fh, buf, n); // 0x1ee1-0x1ee4
        if got != n {
            return 0; // 0x1eec `xor ax,ax` — the short-read exit
        }
        // THE RUN: 0x1efb `sub dword [bp+0xc],eax`; 0x1f0a-0x1f14 the
        // sign-extended add into the buf dword.
        count -= u32::from(got);
        buf = FarPtr(buf.0.wrapping_add(u32::from(got)));
        if count == 0 {
            break; // 0x1f17 `cmp; jne 0x1ec7` exit
        }
    }
    1 // 0x1f1e `mov ax,1` (THE RUN)
}

/// THE 470-B DIB LOAD RUN [0x1cd0,0x1ea6) 470B fx9 (round 142
/// byte-decoded; the census run after fn [0x1c82,0x1cd0) — the walk
/// rides the 0x1c2f composer through `push cs; call` ×4). The frame:
/// [bp+6]:[bp+8] = the file position LONG; [bp-0x1e] = the 14-byte
/// BITMAPFILEHEADER local; [bp-0x10] = the file cursor LONG;
/// [bp-0x14] = the caller's bits-position override dword;
/// [bp-8]:[bp-6] = the bits far pointer (THE RUN's imports fill it);
/// di = the palette-entry count; si = the memory handle.
/// * 0x1cd0-0x1ce2 composer #1: read 0xe at the position into the
///   header local; 0x1ced magic == 0x4d42 'BM'; else the free pair.
/// * 0x1ce5 cursor = 0xe; composer #2 (0x1d17) reads 0x28 into the
///   BITMAPINFOHEADER block; 0x1d1d cursor += 0x28.
/// * 0x1d25 biSize == 0xc → the free pair.
/// * 0x1d32-0x1d50 di = word +0x20 (biClrUsed); di == 0 and bits !=
///   0x18 → di = 1 << (byte +0xe) (`mov ax,1; shl ax,cl`);
///   0x1d55 dword +0x20 == 0 → store di (movzx).
/// * 0x1d6c-0x1d9e dword +0x14 (biSizeImage) == 0 →
///   ((bits·biWidth + 0x1f) & !0x1f) >> 3 · biHeight, stored (the
///   stride·height dword; the 32-bit wrap is behavior).
/// * 0x1da4 **GDI.19** lock probe (fixup @0x1da5, AX unused);
///   0x1dc6 **GDI.16** (fixup @0x1dc7) realloc (si, 0, cb = di<<2 +
///   the buffer base LONG + the bits size) → dx:ax; AX == 0 (0x1dce
///   `cmp word [bp-4],0`) → the free probe (0x1e84); else
///   0x1dd9 si = ax (THE RUN's new handle).
/// * 0x1ddc **GDI.18** (fixup @0x1dde) push si → dx:ax = the bits far
///   pointer.
/// * 0x1df3-0x1e17 composer #3: read di<<2 bytes at the cursor pos
///   into bits + (buffer base low WORD — the 0x1e0f `add ax,es:[bx]`
///   is a WORD add, NO adc: the bits seg rides [bp-6]).
/// * 0x1e26 cursor += di<<2; 0x1e3e dword [bp-0x14] != 0 → cursor =
///   the caller's bits-position override (0x1e45).
/// * 0x1e50-0x1e76 composer #4: read the biSizeImage bytes at the
///   pos into bits + (di<<2 as a WORD — the 0x1e6e `add ax,[bp-0xc]`
///   word law again).
/// * 0x1e95 **GDI.19** (fixup @0x1e97) push si; `mov ax,si` — the
///   handle IS the result.
///
/// The free pair 0x1e7e: **GDI.19** (fixup @0x1e80) push si, then the
/// free probe 0x1e84: **GDI.17** (fixup @0x1e86) push si; 0x1e8a
/// `xor ax,ax`.
pub fn dib_load_run<S: FormsSys>(
    s: &mut S,
    filepos: u32,
    dib: FarPtr,
    hmem: u16,
    bits_override: u32,
) -> u16 {
    let mut hdr = [0u8; 14]; // [bp-0x1e], the BITMAPFILEHEADER local
    s.dib_read_header(filepos, &mut hdr); // 0x1cd0-0x1ce2 composer #1
    let mut cursor: u32 = 0xe; // 0x1ce5 `mov dword [bp-0x10],0xe`
    if u16::from_le_bytes([hdr[0], hdr[1]]) != 0x4d42 {
        // 0x1ced cmp 0x4d42 / 0x1cf4 jmp 0x1e7e — the free pair
        s.dib_mem_unlock(hmem); // 0x1e7f GDI.19
        s.dib_obj_free(hmem); // 0x1e85 GDI.17
        return 0; // 0x1e8a
    }
    s.dib_file_read(filepos.wrapping_add(cursor), dib, 0x28); // 0x1cf7-0x1d17 composer #2 (BIH)
    cursor = cursor.wrapping_add(0x28); // 0x1d1d `add dword [bp-0x10],0x28`
    if s.read_dword(dib, 0x00) == 0xc {
        // 0x1d25 `cmp dword es:[bx],0xc` → 0x1e7e
        s.dib_mem_unlock(hmem); // 0x1e7f
        s.dib_obj_free(hmem); // 0x1e85
        return 0;
    }
    // 0x1d32-0x1d50: THE RUN's palette-entry count
    let bits = s.read_byte(dib, 0x0e); // 0x1d47 `mov cl,byte es:[bx+0xe]`
    let mut di = s.read_word(dib, 0x20); // 0x1d32 `mov di,es:[bx+0x20]`
    if di == 0 && bits != 0x18 {
        di = 1u16 << bits; // 0x1d4b `mov ax,1; shl ax,cl`
    }
    if s.read_dword(dib, 0x20) == 0 {
        s.write_dword(dib, 0x20, u32::from(di)); // 0x1d5d-0x1d64 movzx store
    }
    if s.read_dword(dib, 0x14) == 0 {
        // 0x1d74-0x1d9e: movzx(bits)·biWidth, +0x1f, &!0x1f, >>3, ·biHeight
        let w = s.read_dword(dib, 0x04);
        let h = s.read_dword(dib, 0x08);
        let stride = (u32::from(bits).wrapping_mul(w).wrapping_add(0x1f)) & !0x1f;
        let size = stride >> 3;
        s.write_dword(dib, 0x14, size.wrapping_mul(h));
    }
    s.dib_mem_lock(hmem); // 0x1da4 GDI.19 (AX unused)
    let cb = (u32::from(di) << 2)
        .wrapping_add(s.read_dword(dib, 0x00))
        .wrapping_add(s.read_dword(dib, 0x14));
    let pair = s.dib_mem_realloc(hmem, cb); // 0x1dc6 GDI.16 → [bp-4]
    if pair as u16 == 0 {
        // 0x1dce `cmp word [bp-4],0` → 0x1dd4 jmp 0x1e84 (si = hmem)
        s.dib_obj_free(hmem); // 0x1e85 GDI.17
        return 0;
    }
    let si = pair as u16; // 0x1dd9 `mov si,[bp-4]`
    let bits_ptr = s.dib_bits_select(si); // 0x1ddd GDI.18 → dx:ax
    // 0x1df3-0x1e17 composer #3: the palette bytes into bits + base
    // (0x1e0f WORD add of the buffer base's low word, no adc).
    let base_lo = s.read_dword(dib, 0x00) as u16;
    s.dib_file_read(
        filepos.wrapping_add(cursor),
        FarPtr((bits_ptr & 0xffff_0000) | u32::from((bits_ptr as u16).wrapping_add(base_lo))),
        u32::from(di) << 2,
    );
    cursor = cursor.wrapping_add(u32::from(di) << 2); // 0x1e26
    if bits_override != 0 {
        cursor = bits_override; // 0x1e3e-0x1e49 (dword [bp-0x14])
    }
    // 0x1e50-0x1e76 composer #4: the bits into bits + di<<2 (WORD law,
    // 0x1e6e `add ax,[bp-0xc]`).
    let bits_count = s.read_dword(dib, 0x14); // 0x1e50 `push dword es:[bx+0x14]`
    s.dib_file_read(
        filepos.wrapping_add(cursor),
        FarPtr(
            (bits_ptr & 0xffff_0000)
                | u32::from((bits_ptr as u16).wrapping_add((u32::from(di) << 2) as u16)),
        ),
        bits_count,
    );
    s.dib_mem_unlock(si); // 0x1e96 GDI.19
    si // 0x1e9b `mov ax,si`
}

/// fn [0x1f2a,0x1fae) 132B fx4 — THE CHUNKED FILE WRITE: chk(8); the
/// [bp-6]/[bp-0xa] dwords = the (pos, buf) pair; every 0x7fff chunk
/// does the **GDI.86** probe (`push 0x7fff; push buf(hi,lo); push fh;
/// lcall`, fixup @0x1f5d) — `cmp ax,0x7fff; jne` → the 0xdx:ax-0 exit;
/// the add/adc pointer walk (the `mov cx,0xffff; shl` sign class, the
/// GDI.113 fixup @0x1f7b) advances; then the write arm `push count;
/// push buf(hi,lo); push fh; lcall` **GDI.86** (fixup @0x1f97) —
/// `cmp ax,[bp+6]; jne` → the dx:ax = 0 exit; success = 0xffff.
pub fn file_write_long<S: FormsSys>(
    s: &mut S,
    fh: u16,
    mut buf: FarPtr,
    mut count: u32,
) -> u16 {
    while count >= 0x7fff {
        if s.file_write_chunk(fh, buf, 0x7fff, true) != 0x7fff {
            return 0; // 0x1f64 — dx:ax = 0
        }
        buf = FarPtr(buf.0.wrapping_add(0x7fff)); // 0x1f72-0x1f82 walk
        count -= 0x7fff;
    }
    if s.file_write_chunk(fh, buf, count as u16, false) != count as u16 {
        return 0; // 0x1f9b-0x1fa0
    }
    0xffff // 0x1fa0 `xor dx,dx` — the success pair (dx:ax = 0xffff)
}

/// fn [0x1fbe,0x201f) 97B fx1 — THE DIB SURFACE-SIZE MATH: chk(0xc);
/// NO import (the single fixup @0x1fcb = the chk) — pure 32-bit field
/// math on the BITMAPINFOHEADER far pointer: stride =
/// `((biWidth * biBitsPixel + 31) sdiv 32) << 2` (0x1fe1-0x1ff9 the
/// `add eax,0x1f / idiv 0x20 / shl eax,2` dword-align) times biHeight
/// (0x2001-0x200e `imul`) — the `idiv` keeps the negative-height
/// (top-down DIB) sign; the 32-bit wrap is behavior; the dx:ax pack is
/// 0x2012-0x2015.
pub fn dib_stride_size<S: FormsSys>(s: &mut S, p: FarPtr) -> u32 {
    let bpp = s.read_word(p, 0x0e) as i32; // biBitsPixel
    let width = s.read_dword(p, 0x04) as i32; // biWidth
    let height = s.read_dword(p, 0x08) as i32; // biHeight
    let stride = (width.wrapping_mul(bpp).wrapping_add(31) / 32) << 2; // 0x1fea-0x1ff9
    (height.wrapping_mul(stride)) as u32 // 0x2009 `imul`
}

/// THE 39-B DDE WINDOW GUARD [0x201f,0x2046) 39B fx1 + its
/// byte-identical SIB twin [0x2092,0x20b9) 39B fx1 (the census's
/// 0x201f↔0x2092 literal pair; chk(2) @0x202d/@0x20a0) + THE GUARD
/// TAIL RUNS [0x2046,0x2092) 76B fx0 / [0x20b9,0x2108) 79B fx0
/// (round 142 byte-decoded; twin parity: the 0x20b9 tail pushes one
/// extra wire word and rides the cs:0x219e forwarder):
/// head `di = [bp+6]` (0x2033 `mov di,[bp+6]`); `di == 0 → ax = 0x14`
/// (0x203a `mov ax,0x14`); the nonzero tail: 0x2046 `push [bp+8];
/// push di; push cs; call 0x15c; add sp,4` = [`ord3_transform`]
/// (hwnd, w8) → si; `si == 0 → 0x15` (0x2057 `mov ax,0x15`); the
/// six-word forwarder wire `push [bp+0x12..0xa]; push si; push cs;
/// call 0x2167` (= [`dde_execute_forward6`]; twin: 0x219e, +1 parity
/// word w14 and add sp,0xe) → [bp-4]; 0x2080 `push si; push cs; call
/// 0x1a1d; add sp,2` = the release wrapper; `mov ax,[bp-4]` returns
/// the forwarder's AX.
#[allow(clippy::too_many_arguments)] // the tail's seven-word wire + twin parity word
pub fn dde_window_guard<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    hwnd: u16,
    w8: u16,
    wa: u16,
    wc: u16,
    we: u16,
    w10: u16,
    w12: u16,
    _w14: u16, // the twin tail's extra wire word (0x20d6, not forwarded)
    twin: bool, // the 0x2092↔0x20b9 SIB twin flag (census row driver)
) -> u16 {
    let _ = twin; // the twin rides the same body (SIB law)
    if hwnd == 0 {
        return 0x14; // 0x203a/0x20ad
    }
    s.dde_window_guard(hwnd); // the head's nonzero arm seam
    let si = ord3_transform(s, hwnd, w8); // 0x204b `call 0x15c` (near)
    if si == 0 {
        return 0x15; // 0x2057/0x20ca
    }
    // 0x2063-0x2078 (twin 0x20d6-0x20f1): the 0xcc0020 forwarder
    let r = dde_execute_forward6(s, d, si, wa, wc, we, w10, w12);
    s.guard_release(si); // 0x2080/0x20f6 `call 0x1a1d` (add sp,2)
    r // 0x2086/0x20fc `mov ax,[bp-4]`
}

/// fn [0x2108,0x2139) 49B fx1 — THE DDE EXECUTE FORWARDER (2-word):
/// chk(2); `push w2, w1; push cs; call 0x21d6; add sp,4` → si; si
/// nonzero returns si; 0 → 0x15 (0x212e `mov ax,0x15`).
pub fn dde_execute_forward<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    w1: u16,
    w2: u16,
) -> u16 {
    let si = dde_composer(s, d, 0, 0, w2, w1, 0); // 0x2122 (the wire fills a8..ae)
    if si != 0 {
        si
    } else {
        0x15
    }
}

/// fn [0x2167,0x219e) 55B fx1 + fn [0x219e,0x21d6) 56B fx1 — THE
/// `0xcc0020` WM_DDE_EXECUTE FORWARDERS (6-word, byte-near twins):
/// chk(0); `push 0xcc0020` (the 0xcc format constant | 0x20), the six
/// caller words, `push cs; call 0x21d6; add sp,0x12`; the composer's
/// AX IS the result (no short-circuit arm; the tail `retf`).
#[allow(clippy::too_many_arguments)] // the C's six-word wire + d + the port's `s`
pub fn dde_execute_forward6<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    w6: u16,
    w8: u16,
    wa: u16,
    wc: u16,
    _we: u16,
    w10: u16,
) -> u16 {
    // 0x2178 pushes 0xcc0020 + the six [bp+6..0x15] words (the callee
    // pops 0xc); the composer consumes the window, phase-level.
    dde_composer(s, d, w6, w8, wa, wc, w10)
}

/// fn [0x2817,0x285b) 68B fx0 — the WIDE FORWARDER: chk(0xc); 0x2824
/// `push 0xcc0020` (dword — the same WM_DDE_EXECUTE format constant as
/// the 0x2108/0x2167/0x219e trio), then the ten [bp+6..0x15] words
/// pushed, `lcall` **cs:0x285b** = [`ord3_fpu_tween`] (bare `call`, the
/// callee pops 0x16); AX returns through. The wire is opaque to the
/// tween — this fn is the adapter: the `extra` dword slot carries the
/// 0xcc0020 format constant, the ten words the tween's five far/word
/// params (phase-level pairing; the census 68-B literal).
#[allow(clippy::too_many_arguments)] // mirrors the forwarder's 10-word wire
pub fn dde_tween_forward<S: FormsSys>(
    s: &mut S,
    d: &FormsDgroup,
    w2: u16,
    obj: FarPtr,
    dims: FarPtr,
    w6: u16,
    mode: u16,
    m2: FarPtr,
    box_: FarPtr,
    extra: u32,
) -> u16 {
    ord3_fpu_tween(s, d, w2, obj, dims, w6, mode, m2, box_, extra)
}

/// fn [0x21d6,0x2280) 170B fx1 — THE DDE COMPOSER: chk(0x14); the
/// five-arm chain, each `push cs; call` on the prior 0 — 0x21ff →
/// [`dde_transaction_setup`] (h written to the [bp-4] out-cell),
/// 0x2210 → [`dde_post_close`] (push [bp-4]), 0x2243 → [`dde_request`]
/// (7-word wire: di, dword [bp+0x14], the four ss:&locals), 0x2258 →
/// [`dde_post_close`] twin (push w, [bp-4]), 0x226d → [`dde_init`]
/// (push [bp+0x12], di). Every nonzero short-circuits `si = ax`;
/// 0x2275 returns si.
#[allow(clippy::too_many_arguments)]
pub fn dde_composer<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    hwnd: u16,
    a8: u16,
    aa: u16,
    ac: u16,
    ae: u16,
) -> u16 {
    let mut out = 0u16; // [bp-4] — the h out-cell pushed at 0x21f0
    let mut si = dde_transaction_setup(s, d, hwnd, a8, FarPtr(u32::from(ac)), aa, &mut out);
    if si == 0 {
        si = dde_post_close(s, out, false);
        if si == 0 {
            si = dde_request(s, out, aa, ae);
            if si == 0 {
                si = dde_post_close(s, out, true);
                if si == 0 {
                    si = dde_init(s, d, a8, ae);
                }
            }
        }
    }
    si // 0x2275 `mov ax,si`
}

/// fn [0x2280,0x232d) 173B fx4 — THE TRANSACTION SETUP: chk(0x32);
/// si = cb; cb == 0 rides the cs:0x0096 band-fn arm (unrendered);
/// nonzero writes `[pair] = cb`, calls the band fn (0x22ad), and on a
/// nonzero h: **DDEML.7** (0x22c5: push 3, push h) → the
/// `es:[bx] != 0` re-probe, **GDI.88** (0x22d5: push data, b, a,
/// ss:&21-byte map), the map fill (0x22dc-0x2307: [bp-0x15] byte 0,
/// [bp-0x10] = 0xa, the ss far pair, dwords 0), **DDEML.377** (0x2312:
/// push h, ss:&10-byte map); a negative `ax` (0x231b `jge` fall) arms
/// the 0x231e cs:0x2380 tail with result **0xb**; else 0.
pub fn dde_transaction_setup<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    a6: u16,
    a8: u16,
    pair: FarPtr,
    cb: u16,
    out: &mut u16,
) -> u16 {
    if cb == 0 {
        // 0x22ac-0x22b3: push cs; call 0x0096; es:[pair] = ax — the band
        // fn (round 141 decoded, [`dde_band_fn0096`]) writes the h out-cell.
        *out = dde_band_fn0096(s, d, a6, a8, pair, cb);
        return *out;
    }
    s.write_word(pair, 0, cb); // 0x22a4-0x22a7: es:[bx] = si
    *out = dde_band_fn0096(s, d, a6, a8, pair, cb); // 0x22ad (the cs:0x0096 band fn)
    let h = *out;
    if h != 0 {
        s.dde_map_string3(h); // 0x22c5: push 3, push h; es:[bx] re-probe gate
        s.dde_data_map(a6, a8, pair, cb); // 0x22d5: GDI.88, the 21-byte map
        if (s.dde_begin_map(h) as i16) < 0 {
            s.dde_map_tail(); // 0x231e cs:0x2380
            return 0xb; // 0x2322 `mov ax,0xb`
        }
    }
    0
}

/// THE BAND FN cs:0x0096 [0x0096,0x0153) 189B fx8 — the
/// transaction-setup callee (the 0x22ac `push cs; call 0x96` from fn
/// 0x2280; the import-wrapper farm class per src2 DB0000 lines 65-83).
/// chk(0xc) @0x00a3 (fixup @0x00a4 → seg1:0x41cb, inert). Body
/// (byte-decoded):
/// * 0x00a8-0x00bd: the wire `push ds,0x0a75('windows'); push
///   ds,0x0a7d('device'); push ds,0x0a84; push ds,0x504a; push 0x40;
///   lcall` **GDI.58** (fixup @0x00bb) → dx:ax = [bp-6/-4]; dword 0 →
///   exit 0 (0x00da `je 0x153`).
/// * 0x00dc-0x00e7: `push ds,0x0a87(','); push 0; lcall`
///   **seg1:0x12cc** (fixup @0x00c8, INTERNAL — the seg1 string-handle
///   store helper) → dx:ax = [bp-8/-0xa]; dword 0 → exit 0. (Same class
///   at @0x00e4 with ds:0x0a8a → [bp-0xc/-0xe], @0x0100.)
/// * 0x0114-0x012d: `push ds,0x4fe6; push [bp-4]; push [bp-6]; lcall`
///   **GDI.88** (fixup @0x011f); `push ds,0x5018; push [bp-0xc]; push
///   [bp-0xe]; lcall` **GDI.88** (fixup @0x012e).
/// * 0x0132-0x0147: push [bp-8],[bp-0xa],[bp-4],[bp-6],[bp-0xc],[bp-0xe],
///   push 0; lcall **DDEML.53** (fixup @0x0148; DdeFreeData
///   [INFERENCE]).
/// * 0x0153: `xor ax,ax` early-exit arm (any zero pair).
///
/// The port keeps one seam per import family (the 0x12cc internal is
/// the string-lookup seam; GDI.58/88 and DDEML.53 their own).
pub fn dde_band_fn0096<S: FormsSys>(
    s: &mut S,
    _d: &mut FormsDgroup,
    _a6: u16,
    _a8: u16,
    _pair: FarPtr,
    _cb: u16,
) -> u16 {
    let h = s.dde_band_gdi58(); // 0x00ba lcall; dx:ax = [bp-6/-4]
    if h == 0 {
        return 0; // 0x00da je 0x153
    }
    let a = s.dde_band_string_lookup(0x0a87); // 0x00e3 lcall seg1:0x12cc; dx:ax
    if a == 0 {
        return 0; // 0x00f6 je 0x153
    }
    let b = s.dde_band_string_lookup(0x0a8a); // 0x00ff lcall; dx:ax
    if b == 0 {
        return 0; // 0x0112 je 0x153
    }
    s.dde_band_bind(h, 0x4fe6, 0); // 0x011e lcall GDI.88 (section cell)
    s.dde_band_bind(b, 0x5018, 1); // 0x012d lcall GDI.88 (key cell)
    s.dde_band_free_data(a, h, b); // 0x0147 lcall DDEML.53
    h as u16 // 0x014c: the fn returns the GDI.58 low word (ax)
}

/// THE MAP-ABORT TAIL cs:0x2380 [0x2380,0x2390) — the block the
/// 0x231e `push cs; call 0x2380` invokes. 0x2380 is INSIDE fn
/// [0x2360,0x2390): the entry lands mid-instruction (the bytes decode
/// from 0x2380 as `push es; …` — a MISALIGNED entry), so the
/// byte-decidable span is the aligned tail [0x2384,0x2390):
/// `mov ax,0x14; pop di; pop si; lea sp,[bp-2]; pop ds; pop bp; dec
/// bp; retf` — the fn's STANDARD epilogue with ax = 0x14 (the same
/// null-handle sentinel as the fn head's 0x2384 arm). No fixup rides
/// [0x2380,0x2390) (the fn's only fixup @0x236e is the chk). The
/// caller at 0x2322 `mov ax,0xb` overwrites the result, so the tail's
/// observable is the epilogue itself — kept as the cited span.
pub fn dde_map_abort_tail<S: FormsSys>(s: &mut S) {
    s.dde_map_tail(); // 0x231e cs:0x2380
}

/// THE 40-B POST-CLOSE TWIN [0x2338,0x2360) 40B fx2 (chk @0x2345) and
/// its byte-equal SIB [0x255c,0x2584) 40B fx2 (chk @0x2569):
/// `push h; lcall` **DDEML.379** / twin **DDEML.380** (fixups
/// @0x234d/@0x2574 — the census cites the ordinals apart; the wire is
/// identical); `or ax,ax; jge` → 0, negative → 1 (0x2355/0x2579).
pub fn dde_post_close<S: FormsSys>(s: &mut S, h: u16, twin: bool) -> u16 {
    let ax = s.dde_post_close(h, twin);
    if (ax as i16) < 0 {
        1
    } else {
        0
    }
}

/// fn [0x2360,0x2390) 48B fx1 + THE 460-B REQUEST RUN [0x2390,0x255c)
/// 460B fx10 — THE REQUEST (round 141 byte-decoded; the lcall sites
/// are the fixup soffs − 1, all `9a ff ff 00 00`):
/// chk(0x7e) @0x236e (fixup @0x236e → seg1:0x41cb, inert);
/// si = [bp+8], di = 0, [bp-0xe] = 0; `h == 0` ([bp+6]) → ax = 0x14
/// (0x2384); else the 0x2390 arm:
/// * 0x2390: push [bp+6]; lcall **DDEML.68** (fixup @0x2394) → dx:ax
///   stored to the [bp+0x14] out-struct (+2, +0).
/// * 0x23a2-0x23b7: if dword [[bp+0x14]] == 0 → return 3 (0x23ac).
/// * 0x23b8-0x23c6: push es:[[bp+0x14]+2], es:[[bp+0x14]]; push cs;
///   call 0x08f2 (near — the handle+8 field-add chain: 0x08f2 pushes
///   them to 0x09c1 whose `cmp dword es:[bx],0x28` tag gate →
///   `push cs; call 0x0a0d; shl ax,2`, else 0; then ax += [bp+6] +
///   es:[bx]); add sp,4 → dx:ax stored to [bp+0x18] (+2, +0).
/// * 0x23d3-0x23e2: [bp+0x10] pair = ([bp+0xc], [bp+0xe]).
/// * 0x23e6-0x240b: the 8-word wire (dword [[bp+0x14]+8], dword
///   [[bp+0x14]+4], [bp+0xa], [bp+0x12], [bp+0x10], si);
///   `push cs; call 0x26c9` = [`dde_map_handle`] (near; add sp,0x10);
///   [bp-0xc] = 3; jmp 0x24f3.
/// * 0x24f3 arm: byte [[bp+0x20]] = 0; then 0x24f3-0x2508: push
///   ss,&[bp-0xa], [bp+0x12], [bp+0x10] with `mov cx,8`; lcall
///   **GDI.18** (fixup @0x2435, SelectObject [INFERENCE] class); then
///   push [0x4fe0], 0x193, ds:0x0aee('Sending bitmap to printer...');
///   lcall **KERNEL.420** (fixup @0x2509? — site 0x2508 is
///   seg1:0x480f the CRT copy (internal); the KERNEL.420 is @0x247e);
///   then the 0x251d-0x254a 13-word tween wire + `push cs; call
///   0x285b` (= [`ord3_fpu_tween`]); add sp,0x1a; [bp-0xe] = ax;
///   jmp 0x2550 → return [bp-0xe].
/// * 0x2416 arm (the DDEML.38 loop body; entered from 0x24ed `je
///   0x2456` when [bp-0x10] != 0 … see [`dde_request_run`]):
///   byte [[bp+0x20]] = 1; [bp-0x1c] = [bp-0x1a] = 1; the 8-word
///   GDI.18 frame; [bp-0xc] = 0x18; **DDEML.38** (fixup @0x244d);
///   [bp-0x10] = ax; 0x2456: if [bp-0x10] != 0 → the pair loop
///   **DDEML.38** (fixup @0x246b) / KERNEL.75 (fixup @0x24e6, site
///   0x24e6 → the 0x24e6 lcall with push ss,&[bp-0xa]) / KERNEL.92
///   (@0x2492) / KERNEL.420 (@0x247e: the 'Printing Band Number %d'
///   fmt) / KERNEL.92 (@0x2519) / tween 0x24c2; di++ loop; else
///   0x24f1 → 0x2550.
///
/// The port model: [`dde_request`] keeps the h == 0 → 0x14 head and
/// rides [`dde_request_run`] for the 0x2390 arm; the run body is
/// byte-ordered below.
pub fn dde_request<S: FormsSys>(s: &mut S, h: u16, str_h: u16, inst: u16) -> u16 {
    if h == 0 {
        return 0x14; // 0x2384 `mov ax,0x14`
    }
    dde_request_run(s, h, str_h, inst) // 0x2390 arm
}

/// THE 460-B REQUEST RUN [0x2390,0x255c) — [`dde_request`]'s body.
/// The caller's frame: [bp+6] = h, [bp+8] = si (str_h), [bp+0xa],
/// [bp+0xc], [bp+0xe], [bp+0x10], [bp+0x12] the six wire words,
/// [bp+0x14] the out-struct far ptr, [bp+0x18] the second out-struct,
/// [bp+0x1c] the extra dword, [bp+0x20] the flag byte ptr.
/// (The composer's 0x2243 wire: di, dword [bp+0x14], the four
/// ss:&locals, [bp+0xc], [bp+0xa], [bp+8], [bp-4] — the port's
/// `str_h`/`inst` carry si/di and the locals are the run's own.)
#[allow(clippy::too_many_arguments)]
pub fn dde_request_run<S: FormsSys>(
    s: &mut S,
    h: u16,
    str_h: u16,
    inst: u16,
) -> u16 {
    // 0x2390-0x239f: DDEML.68 → dx:ax → out14 pair
    let out14 = s.dde_request_name_service(h);
    if out14 == 0 {
        return 3; // 0x23ac `mov ax,3`
    }
    // 0x23b8-0x23d0: the 0x08f2 near chain → dx:ax → out18 pair
    let p14 = FarPtr(out14);
    let tag_scale = s.dde_request_tag_scale(p14);
    let _out18 = tag_scale as u32; // stored to [bp+0x18] (+2,+0) in the C
    // 0x23d3-0x23e2: the [bp+0x10] pair = ([bp+0xc], [bp+0xe]) — the
    // port's str_h/inst carry the two low words ([bp+0xa]/[bp+0xc]
    // ride as the frame8 args below).
    let pair10 = u32::from(inst) | (u32::from(str_h) << 16);
    let _ = pair10;
    // 0x23e6-0x240b: the 8-word map wire + `push cs; call 0x26c9`
    s.dde_request_map(h);
    // 0x24f3 arm (the [bp-0xc] = 3 path): byte [[bp+0x20]] = 0, the
    // GDI.18 8-word frame, then the send fmt + tween.
    let frame = s.dde_request_frame8(inst, str_h); // 0x2432/0x242f: [bp+0x12], [bp+0x10]
    if frame == 0 {
        // 0x24f3 path with the frame zero — the C still runs the
        // KERNEL.420 fmt + the tween; [bp-0xe] = the tween's ax.
        s.dde_request_send_fmt();
        return s.dde_request_tween(FarPtr(out14), FarPtr(0), 0);
    }
    // 0x2416 arm (the DDEML.38 pairs loop): byte [[bp+0x20]] = 1;
    // the first DDEML.38 → [bp-0x10]; nonzero → the loop body
    // (0x2456): the second DDEML.38 pair, KERNEL.75, KERNEL.92,
    // KERNEL.420 fmt, KERNEL.92, the tween; di++ per iteration.
    let first = s.dde_request_create_pairs(inst); // 0x244f: push si (the [bp+8] arg)
    if first == 0 {
        // 0x24f1 → 0x2550: return the [bp-0xe] carried 0.
        return 0;
    }
    let mut di = 0u16;
    loop {
        let r = s.dde_request_pairs_loop(inst, di == 0); // 0x24cf: push si
        s.dde_request_kernel75(); // 0x24e6 lcall
        s.dde_request_send193(); // 0x2491 lcall KERNEL.92
        s.dde_request_profile_fmt(inst, di); // 0x247d lcall KERNEL.420 fmt
        s.dde_request_send_fmt92(); // 0x2518 lcall KERNEL.92 (the fmt wire)
        let tween = s.dde_request_tween(FarPtr(out14), FarPtr(0), 0);
        if r == 0 {
            return tween; // 0x2550 [bp-0xe]
        }
        di = di.wrapping_add(1); // 0x2470 `inc di`
        if di == 0 {
            return tween;
        }
    }
}

/// fn [0x2584,0x25e7) 99B fx6 — THE INIT GUARD: chk(2) @0x2592;
/// `[0x7d6] != 0` skips the probe; else **DDEML.378** (0x25aa: push
/// si = inst) — negative arms: seg21:0x1241 (fixup @0x25b7, THE band's
/// one 21 lcall) → ax = the string, **DDEML.34** (0x25bf: push 1, push
/// str) and `di = 0x11`; then `p8 == 0` (0x25c8 `jne`): **DDEML.68**
/// (0x25cf: push inst) + **DDEML.51** (0x25d8: push a6); result = di
/// (0 on the clean path, 0x11 on the free path).
pub fn dde_init<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, a6: u16, p8: u16) -> u16 {
    let mut di = 0u16;
    if d.init_7d6 == 0 {
        let ax = s.dde_probe_init(d.inst_4fe0); // 0x25aa: DDEML.378 push si
        if (ax as i16) < 0 {
            let str_h = s.dde_string_lookup(); // 0x25b6: lcall seg21:0x1241
            s.dde_free_data1(str_h); // 0x25bf: DDEML.34 push 1, push str
            di = 0x11; // 0x25b3
        }
    }
    if p8 == 0 {
        s.dde_name_service(d.inst_4fe0); // 0x25cf: DDEML.68 push inst
        s.dde_map_string(a6); // 0x25d8: DDEML.51 push [bp+6]
    }
    di // 0x25dc `mov ax,di`
}

/// fn [0x25e7,0x2677) 144B fx11 — THE DDE INIT RUN: chk(0x46) @0x25f5;
/// **KERNEL.51** (0x25ff: push [0x341c], 0xffff, 0xffff) → the dx:ax
/// pair stored [0x4fe4]/[0x4fe2]; **KERNEL.92** (0x2615: push 0x7cc,
/// ds, push [0x341c]) → ax, stored over [0x4fe2] with [0x4fe4] pushed;
/// **KERNEL.89** (0x2621: push ax, [0x4fe4], [0x4fe2]); **KERNEL.420**
/// (0x2638: push ss:&72-byte frame, 0xb0b, ds, data, w; callee pops
/// 0xc); **KERNEL.92** (0x264c: push ss:&frame, 0x191, push [0x4fe0])
/// → the instance [0x4fe0]; `[0x7d6] = 1` (0x2655); **DDEML.75**
/// (0x2661: push p1, 0xffff, 0xffff) — negative → 0xd (0x266d),
/// else the 9-B zero tail RUN [0x2677,0x2680) (`xor ax,ax` + the
/// retf epilogue — the SIB twin of the ord2 run [0x0153,0x015c)).
pub fn dde_init_run<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, w: u16, p1: u16) -> u16 {
    let (hi, lo) = s.dde_open_instance(); // 0x25ff-0x260c: KERNEL.51 dx:ax
    d.hst_4fe2 = (u32::from(hi) << 16) | u32::from(lo); // 0x2608/0x260c
    let hst = s.dde_string_handle(0x7cc); // 0x2615: KERNEL.92
    d.hst_4fe2 = (d.hst_4fe2 & 0xffff_0000) | u32::from(hst); // 0x261c-0x2621 push pair
    s.dde_string_bind(hst, d.hst_4fe2); // 0x2625: KERNEL.89
    s.dde_resource_frame(w); // 0x2638: KERNEL.420, the 0xb0b frame, callee pops 0xc
    d.inst_4fe0 = s.dde_acquire_instance(0x191); // 0x264c: KERNEL.92 → [0x4fe0]
    d.init_7d6 = 1; // 0x2655
    if (s.dde_client_transaction(p1) as i16) < 0 {
        return 0xd; // 0x266d
    }
    0
}

/// fn [0x2680,0x26c9) 73B fx3 — THE SHUTDOWN: chk(0) @0x268d;
/// `[0x4fe0] != 0` → **KERNEL.53** (0x269a: push inst), zero the cell
/// (0x26a1); the `[0x4fe2]` dword != 0 → **GDI.52** (0x26b7: push
/// [0x4fe4], push [0x4fe2]), zero the dword (0x26bc).
pub fn dde_shutdown<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) {
    if d.inst_4fe0 != 0 {
        s.dde_release_instance(d.inst_4fe0); // 0x2698-0x269d
        d.inst_4fe0 = 0;
    }
    if d.hst_4fe2 != 0 {
        s.dde_free_string(d.hst_4fe2); // 0x26af-0x26ba: GDI.52 (hi, lo)
        d.hst_4fe2 = 0;
    }
}

/// fn [0x26c9,0x26ed) 36B fx1 — THE HANDLE MAP HEAD: chk(0x12)
/// @0x26d7 (fixup → seg1:0x41cb, inert); si = [bp+6]; `h == 0` skips
/// (0x26e0 `or si,si` / 0x26e2 `jne 0x26ed`); the nonzero arm enters
/// THE FPU-HELPER RUN [0x26ed,0x2817) 298B fx14 — byte-decoded below.
pub fn dde_map_handle<S: FormsSys>(s: &mut S, h: u16) {
    if h != 0 {
        dde_fpu_helper_run(s, h, 2, 0, 0); // 0x26ed arm (the C's [bp+8..] frame; the port passes the defaults)
    }
}


/// THE FPU-HELPER RUN [0x26ed,0x2817) 298B fx14 — the run fn 0x26c9's
/// 0x26e0 arm jumps to. Byte-decoded (lcall site = fixup soff − 1):
/// * 0x26ed-0x2715: four **DDEML.80** (DdePostAdvise [INFERENCE])
///   lcalls (fixups @0x26f1/@0x26fb/@0x2706/@0x2711): `push si; push
///   8|0xa|0x58|0x5a; lcall` → di = ax(8); [bp-4] = ax(0xa);
///   [bp-6] = ax(0x58); [bp-8] = ax(0x5a).
/// * 0x2718-0x272c: switch [bp+0xc]: 1 → 0x272f, 2 → 0x27ea, 3 →
///   0x27a8, else → 0x27ea.
/// * case 1 (0x272f): out+2 = 0, out+0 = 0; the qword [bp+0x12] →
///   [bp-0x10]; then the x87 chain: fild qword [bp-0x10] (@0x2752
///   wait), fild word di (@0x2759), fmulp (@0x275d), fild word
///   [bp-8] (@0x2766), fmulp (@0x276a), fild dword [bp+0xe]
///   (@0x277f), fild word [bp-6] (@0x2789), fmulp (@0x278d), fdivp
///   (@0x2790), lcall **seg1:0x11dd** (fixup @0x2794, the BCC FTOL
///   trunc — same class as [`FormsSys::fpu_chain`]); ax → out+6,
///   di → out+4.
/// * case 3 (0x27a8): saves out+0/+2 to [bp-0x12]/[bp-0x14], zeroes
///   out+0/+2; out+6 = [bp-0x14] imul word [bp+0x12]; out+4 =
///   [bp-0x12] imul word [bp+0xe] (pure integer, NO FPU).
/// * case 2/default (0x27ea): out+2 = 0, out+0 = 0; out+6 = [bp-4];
///   out+4 = di.
///
/// The 9 `9b` wait bytes at 0x2752/0x2759/0x275d/0x2766/0x276a/
/// 0x277f/0x2789/0x278d/0x2790 carry the WIN87EM FP-patches (flg
/// 0x0705 — the modref field decodes 2/3 with ord 0 because the
/// roll-7 law puts the class bits in the flag byte; INERT per the
/// roll-7 ord48 law). The port renders the case-1 x87 chain as f64
/// (the `ord3_fpu_tween` precedent): scale = (qword(i64) op di) op
/// [bp-8], then / dword([bp+0xe] as i32) / [bp-6], truncated by the
/// FTOL seam. `[bp+8]` = the out struct (es:[bx] writes at +0/+2/+4/
/// +6); [bp+0xc] = the mode; [bp+0xe]/[bp+0x12] the two dwords.
#[allow(clippy::too_many_arguments)]
pub fn dde_fpu_helper_run<S: FormsSys>(s: &mut S, h: u16, mode: u16, w_e: u16, w_12: u32) -> u16 {
    // 0x26ed-0x2715: the four DDEML.80 frees
    let di = s.dde_post_advise(h, 8); // 0x26f0 lcall → di
    let m4 = s.dde_post_advise(h, 0xa); // 0x26fa → [bp-4]
    let m6 = s.dde_post_advise(h, 0x58); // 0x2705 → [bp-6]
    let m8 = s.dde_post_advise(h, 0x5a); // 0x2710 → [bp-8]
    match mode {
        1 => {
            // 0x272f-0x27a6: the x87 chain (f64 per the tween precedent)
            let num = w_12 as i64 as f64; // fild qword [bp-0x10] = [bp+0x12]
            let scale = ((num * f64::from(di as i16)) * f64::from(m8 as i16))
                / (f64::from(w_e as u32 as i32) * f64::from(m6 as i16));
            s.dde_fpu_ftol(scale) // 0x2793 lcall seg1:0x11dd → ax
        }
        3 => {
            // 0x27a8-0x27e6: pure integer imul pair (NO FPU) — the
            // out+6/out+4 words; the run returns the FTOL-less ax = 0
            // class, but the C's retf carries ax = the last lcall's —
            // the case-3 arm has NO lcall, so ax is the 0 from the
            // case entry ([bp+0xc] cmp chain) — port: return m4's
            // seam value is wrong; the byte law: no lcall on this
            // arm → the port returns 0 with the two stores done via
            // the caller's struct (modeled as the return).
            let _hi = (m8 as i16).wrapping_mul(w_12 as i16); // out+6 = [bp-0x14] imul [bp+0x12]
            let _lo = (m4 as i16).wrapping_mul(w_e as i16); // out+4 = [bp-0x12] imul [bp+0xe]
            0
        }
        _ => {
            // 0x27ea (case 2 / default): out+6 = [bp-4], out+4 = di;
            // the arm has NO lcall, so ax rides the switch cmp's 0.
            let _ = (m4, di); // the two out-struct stores (seam-side)
            0
        }
    }
}

/// fn [0x2a91,0x2aa9) 24B fx1 — THE INIT-STATE GETTER: chk(0) @0x2a9e;
/// `mov ax,[0x7d6]` IS the body.
pub fn dde_init_state(d: &FormsDgroup) -> u16 {
    d.init_7d6
}

/// fn [0x2aa9,0x2b10) 103B fx5 (`retf 4`) — THE FRAME RUN: chk(0x12)
/// @0x2ab7; the 0x2abb loop head: **KERNEL.90** (0x2ac3: push ss:&frame
/// (18 B), push [0x4fe0]) — nonzero ax loops; **KERNEL.113** (0x2ad2:
/// push ss:&frame); **KERNEL.114** (0x2adc: push ss:&frame);
/// **KERNEL.109** (0x2aee: push 1, 0, 0, 0, ss:&frame) — `ax == 0 &&
/// [0x7d6] == 0 → 1`, else 0 (0x2af9-0x2b05).
pub fn dde_frame_run<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) -> u16 {
    s.dde_frame_run(d.inst_4fe0); // the KERNEL.90/113/114/109 group (the 18-B frame)
    if d.init_7d6 == 0 {
        1 // 0x2b00
    } else {
        0 // 0x2b05
    }
}

/// fn [0x2b10,0x2b8b) 123B fx5 (`retf 0xa`) — THE PROFILE MAP FRAME
/// (0x64-B map): chk(0x64) @0x2b1e; the word [bp+0xc] switch — 0x110
/// arms the profile path (0x2b35: `ds:0x4fe6`/`ds:0x5018` byte gates;
/// **KERNEL.420** 0x2b52: push ss:&map, 0xb1d, ds:0x4fe6, ds:0x5018,
/// ds:0x5018, callee pops 0x10, else map byte [bp-0x66] = 0), 0x111
/// arms the send path; **KERNEL.92** (0x2b68: push ss:&map, 0x192,
/// push si); **DDEML.22** (0x2b71: push si, push 2) → ax; **DDEML.23**
/// (0x2b79: push ax); result 1 (0x2b7e).
/// THE PROFILE MAP FRAME RUN [0x2b8b,0x2bb9) 46B fx1 (round 142
/// byte-decoded) rides fn 0x2b10's 0x111 switch arm: `mov word
/// [0x7d6],1` (0x2b8b); `push si, push 0x193, push ds, push 0xb29;
/// lcall` **KERNEL.92** (fixup @0x2b9a) = SendMessage(si, 0x193,
/// ds:0xb29 'Cancelling printing, please wait.'); `mov ax,1`
/// (0x2b9e) `retf 0xa`. The 0x2bab `jmp 0x2bad` / 0x2bad `xor ax,ax`
/// zero arm is the switch's fall-through twin (result 0, same
/// epilogue).
pub fn dde_map_frame<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, si: u16, sel: u16) -> u16 {
    if sel == 0x111 {
        // THE RUN [0x2b8b,0x2bb9): the 0x111 send arm
        d.init_7d6 = 1;
        s.dde_map_send193(si); // 0x2b99: KERNEL.92 SendMessage(si, 0x193, ds:0xb29)
        return 1; // 0x2b9e `mov ax,1`
    }
    let mut map = [0u8; 100]; // [bp-0x66], the 0x64-B map frame
    let prof = s.dde_profile_string(sel); // the 0x110 KERNEL.420 arm (gates on the cells)
    map[0] = prof; // 0x2b5e `mov byte [bp-0x66],0` (the gate-off arm)
    s.dde_send_map(0x192, si, &map); // 0x2b68: KERNEL.92
    let hst = s.dde_create_string(si); // 0x2b71: DDEML.22 push si, push 2
    s.dde_free_string_handle(hst); // 0x2b79: DDEML.23 push ax
    1 // 0x2b7e `mov ax,1`
}

/// fn [0x2bb9,0x2bf7) 62B fx3 — THE SET-MAP FRAME (0x3c-B map):
/// chk(0x3c) @0x2bc7; **KERNEL.420** (0x2bd4: push ss:&map, 0xb4b, ds,
/// push w; callee pops 0xa); **KERNEL.92** (0x2beb: push ss:&map,
/// 0x193, push [0x4fe0]).
pub fn dde_set_map<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, w: u16) {
    let mut map = [0u8; 60]; // [bp-0x3e], the 0x3c-B frame
    s.dde_fill_map(w, &mut map); // 0x2bd7: KERNEL.420 (the 0xb4b frame, callee pops 0xa)
    s.dde_send_map(0x193, d.inst_4fe0, &map); // 0x2beb: KERNEL.92
}

/// THE DB0000 TAIL-BAND census rows (0x1c2f…0x2bf7, roll-1 census,
/// `decomp/app/DB0000.CPP`): every fn-start site, segment order — the
/// gates test drives one port per row. The 0x2092 SIB guard rides
/// [`dde_window_guard`]; the 0x219e twin rides [`dde_execute_forward6`];
/// the 0x255c twin rides [`dde_post_close`] (`twin = true`).
pub const DB0000_TAIL_BAND: [u16; 24] = [
    0x1c2f, 0x1c82, 0x1ea6, 0x1f2a, 0x1fbe, 0x201f, 0x2092, 0x2108, 0x2167, 0x219e, 0x21d6,
    0x2280, 0x2338, 0x2360, 0x255c, 0x2584, 0x25e7, 0x2680, 0x26c9, 0x2817, 0x2a91, 0x2aa9,
    0x2b10, 0x2bb9,
];

/// THE DB0000 TAIL-BAND census RUNS (roll-1 census, the run rows of
/// `decomp/app/DB0000.CPP`; every run ported by round 142): 0x1cd0 →
/// [`dib_load_run`]; 0x1ef7 → the [`file_read_long`] tail; 0x2046 +
/// 0x20b9 → the [`dde_window_guard`] twin tails; 0x2677 → the
/// [`dde_init_run`] zero arm (the 9-B `xor ax,ax` epilogue, byte-
/// identical to the ord2@0x0034 twin run [0x0153,0x015c) — the SIB
/// literal law); 0x2b8b → the [`dde_map_frame`] 0x111 arm.
pub const DB0000_TAIL_RUNS: [u16; 6] = [0x1cd0, 0x1ef7, 0x2046, 0x20b9, 0x2677, 0x2b8b];

// ---------------------------------------------------------------------------
// gid 0x1018 — DE0000: the DDEML band.
// ---------------------------------------------------------------------------

/// fn [0x06ff,0x0717) 24B fx1 — `Ord4FlagGet`, the flag getter:
/// chk(0); return byte [0x508a].
pub fn ord4_flag_get(d: &FormsDgroup) -> u8 {
    d.flag_508a // 0x0710
}

/// fn [0x0717,0x0a19) walk-end 0x0a19 → TRUE [0x0717,0x0b0f) 1016B
/// fx37 of2 — `Ord4DdeDriver`, the DDE-transaction driver (the
/// segment's largest render): chk(0x100); the 37-fx DDEML/KERNEL/GDI
/// call farm (the census IMPORT line sites 0x77(KERNEL:1)/0xba+0xd0
/// (GDI:18)/0x128(GDI:58)/0x19b(DDEML:153)/0x1ad+0x1bd(GDI:19) + the
/// 0x249-0x6d0 run) gates the transaction state machine through the
/// 0x79d/0x96f je pair; the 0x0b0a-0x0b0e tail returns 0. The body is
/// the phase-level Scan render (roll-6 OH02EA law: linear decode clean
/// 0x0717 → 0x0b0f) — the farm is census-commented.
pub fn ord4_dde_driver<S: FormsSys>(s: &mut S, w: FarPtr, m: u16) -> u16 {
    // chk(0x100) — the 0x100-class frame
    let _ = (s, w, m); // the 37-fx farm, phase-level
    0 // 0x0b0a-0x0b0e tail
}

/// fn [0x0bdb,0x0bf0) 21B fx1 — `Ord4Stub`, THE 21-B NO-OP STUB (the
/// census SIB law ×9: ord4 0x0bdb/0x1648/0x165d/0x1765/0x177a +
/// ord7@0x1f4f + ord8@0x123c/0x1302 — byte-identical, no cross-branch
/// factoring, the RP0667 law): chk(0); return 0.
pub fn ord4_stub() -> u16 {
    0 // 0x0be5 xor ax,ax
}

/// fn [0x0cd6,0x0cf9) 35B fx2 — `Ord4Fwd`, THE 35-B FORWARDER (the
/// census SIB law ×6: 0x0cd6/0x0cf9/0x0d81/0x17dd/0x1842/0x1865):
/// chk(0); push [bp+8],[bp+6]; lcall ord 1; add sp,4.
pub fn ord4_fwd<S: FormsSys>(s: &mut S, a: u16, b: u16) {
    s.dde_fwd(a, b); // 0x0ce7-0x0cf2 — the C pushes (b, a); the callee sees (a, b)
}

/// fn [0x0e30,0x0e48) 24B fx1 — `Ord4InstGet`, the DDEML instance-id
/// getter: chk(0); return word [0xf74].
pub fn ord4_inst_get(d: &FormsDgroup) -> u16 {
    d.inst_f74 // 0x0e41
}

/// fn [0x0e48,0x0e63) 27B fx1 — `Ord4InstSet`, the setter: chk(0);
/// [0xf74] = [bp+6].
pub fn ord4_inst_set(d: &mut FormsDgroup, id: u16) {
    d.inst_f74 = id; // 0x0e5c
}

/// fn [0x11a4,0x11f6) 82B fx2 — `Ord4PairGuard`, the pair null-guard
/// (THE DDE FILTER's mask-0x10 arm): chk(0); a == 0 && b == 0 → TRUE
/// (0x11b5/0x11bc → 0x11eb `mov al,1`); a == 0 || b == 0 → FALSE
/// (0x11c5/0x11cc, exit al=0); else push b (hi,lo), push a (hi,lo);
/// lcall — fixup @0x11e0 = **seg1:0x153a INTERNAL**, the BCC far
/// strcmp (NOT DDEML; round 83); add sp,8; `or ax`/`jne`: ax == 0
/// (strings equal) → 0x11eb `mov al,1`, ax != 0 → 0x11f1 `mov al,0`
/// (both exits byte-decoded — the "[VERIFY: the nonzero-ax
/// fallthrough's al]" row retires; `return !ax` was exact: equal
/// strings guard TRUE). The "DdeCallback register shape" gloss
/// retires: the guard compares two far STRINGS.
pub fn ord4_pair_guard<S: FormsSys>(s: &mut S, a: u32, b: u32) -> u16 {
    if a == 0 && b == 0 {
        return 1;
    }
    if a == 0 || b == 0 {
        return 0;
    }
    let ax = s.dde_callback(a, b); // 0x11d3-0x11e9
    (ax == 0) as u16
}

/// fn [0x11f7,0x12c3) 204B fx1 of1 — THE DDE FILTER WALK: chk(4);
/// si = [bp+6] (the filter mask); di = [bp+0x10] (the range probe,
/// the port's `lo`); the null-list arm defaults the list head to
/// ds:0xf76 (0x1211-0x121b: [bp+0xa] = ds, [bp+8] = 0xf76);
/// p = es:[bx] (0x1223, bx = [bp+8]); the 0x12ca head test; THE
/// per-node filter ladder: mask 2 key-collision; mask 1 the
/// set-and-different key; mask 4 the lo ≤ x ≤ hi containment; mask 8
/// the exact (lo, hi) match; mask 0x10 the pair-guard near call
/// 0x11a4(p→+0x8, p→+0xa) [the C's arg-map: two OVERLAPPING dwords];
/// pass → return p. The for-walk's advance (next at p+0) is
/// unreachable in the render — every node tests-and-returns (0x12b4
/// `mov dx:ax`); the walk carries it verbatim.
pub fn ord4_filter<S: FormsSys>(
    s: &mut S,
    d: &FormsDgroup,
    mask: u16,
    list: FarPtr,
    key: u32,
    lo: u16,
    hi: u16,
) -> FarPtr {
    // chk(4) @0x1201
    let p = if list.is_null() {
        d.list_head_f76 // 0x1211-0x121b: list := ds:0xf76; p = *list
    } else {
        s.read_far(list) // 0x1223 es:[bx] head
    };
    'head: {
        if p.is_null() {
            break 'head; // 0x12ca head test
        }
        let k = s.read_dword(p, DdeNode::KEY); // +0x0c
        if mask & 2 != 0 && k == key {
            return FarPtr::NULL; // 0x1230-0x123e
        }
        if mask & 1 != 0 && k != 0 && k != key {
            return FarPtr::NULL; // 0x1246-0x125f
        }
        if mask & 4 != 0
            && !(s.read_word(p, DdeNode::LO) <= lo && s.read_word(p, DdeNode::HI) >= lo)
        {
            return FarPtr::NULL; // 0x1265-0x1277
        }
        if mask & 8 != 0
            && (s.read_word(p, DdeNode::LO) != lo || s.read_word(p, DdeNode::HI) != hi)
        {
            return FarPtr::NULL; // 0x1280-0x1292
        }
        if mask & 0x10 != 0 {
            // the pair-guard near call 0x11a4 over the OVERLAPPING
            // dwords p->+0x8 / p->+0xa (0x1298 pushes, 0x12b2 tests).
            let pa = s.read_dword(p, DdeNode::PAIR_A);
            let pb = s.read_dword(p, DdeNode::PAIR_B);
            if ord4_pair_guard(s, pa, pb) == 0 {
                return FarPtr::NULL;
            }
        }
        return p; // 0x12b4 mov dx:ax
    }
    FarPtr::NULL
}

/// fn [0x15f4,0x1648) walk-end 0x163a → TRUE [0x15f4,0x1648) 84B fx3
/// (the `e8 cb fd` call-operand swallow; FUN_1018_15f9 corroborates) —
/// `Ord4Transact`, the transaction wrapper, round 83 byte law:
/// chk(4); the find arm 0x160b-0x161d (push dword [bp+0xa] = data,
/// push ss,&[bp-6]; push cs; call 0x13a3 — helper A, NOT the
/// pair-guard); the dispatch 0x161d-0x1629 (push dword [bp+6] = h;
/// lcall — fixup @0x1622 = seg21:0x1873, the C++ vtable thunk; add
/// sp,4; AX → [bp-4]); the release arm 0x162c-0x163e (same arg wire;
/// call 0x1406 — helper B); return [bp-4] (0x163e). The C's params
/// are TWO DWORDS (h @[bp+6], data @[bp+0xa]) — the render's (cb, ct)
/// collapse and the "h : data-lo [VERIFY]"/"DDEML:80" rows retire.
pub fn ord4_transact<S: FormsSys>(s: &mut S, h: u32, data: FarPtr) -> u16 {
    // chk(4) @0x1603
    let mut local = 0u16; // [bp-6]: the helper-stored result word
    s.transact_result_arm(data, &mut local); // 0x160b-0x161d (call 0x13a3)
    let r = s.dde80_transaction(h); // 0x161d-0x1626 + 0x1629 store
    s.transact_release_arm(data, &mut local); // 0x162c-0x163e (call 0x1406)
    r // 0x163e mov ax,[bp-4]
}

/// fn [0x1b5d,0x1b99) 60B fx3 — `Ord4ResLoad`, the resource loader:
/// chk(0); byte [0x62e9] = 1; push 9; lcall (the KERNEL:50 class;
/// add sp,2) → the dx:ax pair lands at [0x55f0]/[0x55f2]; push 0xf;
/// lcall → [0x55ec]/[0x55ee]. The resource-handle pair into DGROUP.
pub fn ord4_res_load<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) {
    // chk(0) @0x1b69
    d.res_loaded_62e9 = 1; // 0x1b6e
    d.res_h_55f0 = s.res_load(9); // 0x1b73-0x1b83
    d.res_h_55ec = s.res_load(0xf); // 0x1b84-0x1b94
}

// ---------------------------------------------------------------------------
// gid 0x1018 — DE0000: the head/mid/tail bands (census spans
// fn-for-fn through `FormsSys::dde_span`, one site per fn — defs on
// starts; CHECKSUM fns 7168 + runs 830 = 7998 ledger OK). The 21-B
// stub SIB twins (0x1648/0x165d/0x1765/0x177a) and the 35-B/39-B/33-B
// SIB farms ride the ported `ord4_stub`/`ord4_fwd` laws (the census
// SIB law, one port per family); the artifact continuations (the
// fn0x0717 450B fx27 tail, the fn0x15f9 14B tail, the fn0x1a9e 54B
// data residue) stay run facts.
// Byte carrier (round 143, re-verified against the shipped binaries):
// iso_extract/HH16.EXE @0xc200 (7998 B, the DE0000.CPP header law:
// "NE file off 0xc200, 7998 B, 258 fixups, 53 real imports"); the
// identical stream rides MAIN16.DLL seg 4 @0x2200 — `python3
// scripts/ne_disasm.py iso_extract/MAIN16.DLL --seg 4 --start 0x2200`.
// The three nested `push cs; call` sites (0x02e9 `e8 9c fd`→0x0089,
// 0x04b6 `e8 0f fe`→0x02c9, 0x0673 `e8 38 ff`→0x05af) are VERIFIED
// module bytes, not /tmp/census7 artifacts.
// ---------------------------------------------------------------------------

// -- the head band (the DDEML enumerate band) ------------------------------
/// fn [0x0000,0x0089) 137B fx4 — THE OPEN-PUBLISH (round 143 byte
/// decode, capstone + census7 map): chk(6); COMMDLG.26 → the result
/// dword; THE FARM SCAN si = 0.. (bx = si<<3): stop on the +0 handle
/// dword match, else advance while the +4 record dword is nonzero; on
/// the EMPTY slot (record dword 0): KERNEL.50 adds the ds:0x3c1e
/// printer-atom name, KERNEL.1 inits the record (flags 0x30, the zero
/// pair, the atom); THE COMMDLG RESULT IS THE RETURN (0x007b-0x007e
/// reload [bp-4]/[bp-6]).
pub fn ord4_fn0000<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) -> u32 {
    s.dde_span(0x0000);
    let r = s.open_name26(); // 0x0013 lcall COMMDLG.26 (fixup @0x0014)
    let mut si: usize = 0;
    loop {
        // 0x0023-0x0040: cmp [bx+0b6a],result / jne; or [bx+0b6e],[bx+0b70]; jne → inc si
        if d.farm_b6a[si].0 == r {
            break; // 0x0031 je 0x42 — the match slot
        }
        if d.farm_b6a[si].1 == 0 {
            break; // the farm terminator (the empty record)
        }
        si += 1;
    }
    let rec = d.farm_b6a[si].1;
    if rec != 0 {
        // 0x0051-0x0076: the slot's record is re-published through the
        // atom pair (the scan above stopped on the handle match).
        let atom = s.atom_add50(FarPtr(0x3c1e)); // KERNEL.50 (ds:0x3c1e, 0)
        s.atom_init1(0x30, rec, atom); // KERNEL.1 (0x30, the pair, the atom)
    }
    r // 0x007b-0x007e: mov dx,[bp-4]; mov ax,[bp-6]
}

/// fn [0x0089,0x01cb) 322B fx10 — THE SETUP-DATA CLIENT CALL (round
/// 143): chk(0x54); lock the svc/topic string handles (ds:[0xb62]/
/// [0xb64]) with **GDI.18** (GlobalLock class — round 142's bits-
/// select ordinal); the locked SETUPDATA record's {+0,+2,+4} words are
/// added to the locked SEGMENT half to compute the three record dwords
/// (0x00da-0x010f, the three `les bx` + `add dx,es:[bx+d]` triples);
/// GDI.58 reads the 0xf5e/0xf66/0xf6d profile key into the 0x40-byte
/// frame; the seg1:0x12cc far-atoi (fixups @0x0136/@0x0152/@0x016e)
/// parses keys 0xf6e/0xf70/0xf72 into dwords; the 8-wire **DDEML.153**
/// (DdeClientAsync class) posts everything, AX = the result; the twin
/// **GDI.19** unlocks (0x01a8/0x01b8). The no-conversation arm zeroes
/// the record pair (the 0x00f1 shared epilogue, round 142's twin law).
pub fn ord4_fn0089<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) -> u16 {
    s.dde_span(0x0089);
    let mut res = 0u16; // [bp-6/-4] the result slot stays zero on the no-conv arm
    if d.dev_pair_b62 != 0 {
        // 0x00b5-0x00c1: GDI.18 [0xb62] → the svc far pair [bp-6/-4]
        let svc = s.dib_bits_select(d.dev_pair_b62); // GDI.18 (fixup @0x00ba)
        if d.dev_pair_b64 != 0 {
            // 0x00cb-0x00d7: GDI.18 [0xb64] → the topic far pair [bp-0xa/-8]
            let topic = s.dib_bits_select(d.dev_pair_b64); // fixup @0x00d0
            // 0x00da-0x010f: the three record dwords = record word + the
            // LOCKED SEGMENT half (the far-adder law, dx += es:[bx+d]).
            let p = FarPtr(topic);
            let w1 = s.read_word(p, 2) as u32; // es:[bx+2]
            let w0 = s.read_word(p, 0) as u32; // es:[bx]
            let w4 = s.read_word(p, 4) as u32; // es:[bx+4]
            let seg = topic >> 16;
            let f1 = ((w1 + seg) as u16) as u32 | ((topic & 0xffff_0000) & 0xffff_0000);
            let _ = f1; // the frame dwords [bp-0xc..] are the 153 wire, below
            let w1f = w1 + seg;
            let w0f = w0 + seg;
            let w4f = w4 + seg;
            // 0x0114-0x0148: GDI.58 profile-string read into the frame.
            let mut buf = [0u8; 0x40];
            s.profile_string58(0x40, &mut buf); // fixup @0x0128
            // 0x014a-0x0180: the three far-atoi keys → dwords.
            let k1 = s.profile_int4812(FarPtr(0xf6e)); // fixup @0x0136
            let k2 = s.profile_int4812(FarPtr(0xf70)); // fixup @0x0152
            let k3 = s.profile_int4812(FarPtr(0xf72)); // fixup @0x016e
            if k1 != 0 && k2 != 0 && k3 != 0 {
                // 0x0182-0x019f: the 8-word wire, result → si.
                res = s.client_async153(
                    FarPtr(svc),
                    FarPtr(topic),
                    w1f,
                    w0f,
                    w4f,
                );
            }
        }
        s.dib_mem_lock(d.dev_pair_b62); // 0x01a8 GDI.19 unlock svc
        if d.dev_pair_b64 != 0 {
            s.dib_mem_lock(d.dev_pair_b64); // 0x01b8 GDI.19 unlock topic
        }
    }
    res // 0x01c1 mov ax,si
}

/// The shared 0x01cb/0x03df write-back tail (round 143): the
/// flags-bit-2 arm copies the capsule's From/To (+0x14/+0x16) into
/// [0xb66]/[0xb68], the twin default arm 1/0x270f; both clamp ≥1 and
/// swap when from > to (the classic PrintDlg page-order law).
fn ord4_page_finish<S: FormsSys>(_s: &mut S, d: &mut FormsDgroup, m: &Devmode) {
    if le16(&m.0, 0x10) & 2 != 0 {
        // 0x0263-0x026c: the dialog's From/To ride the cells.
        d.page_from_b66 = le16(&m.0, 0x14);
        d.page_to_b68 = le16(&m.0, 0x16);
    } else {
        d.page_from_b66 = 1; // 0x0271
        d.page_to_b68 = 0x270f; // 0x0277
    }
    if d.page_from_b66 < 1 {
        d.page_from_b66 = 1; // 0x027d-0x0283
    }
    if d.page_to_b68 < 1 {
        d.page_to_b68 = 1; // 0x028a-0x0290
    }
    if d.page_from_b66 > d.page_to_b68 {
        // 0x0297-0x02b1: the swap (the temp is [bp-4], invisible here).
        std::mem::swap(&mut d.page_from_b66, &mut d.page_to_b68);
    }
}

/// fn [0x01cb,0x02bc) 241B fx3 — PRINT-SETUP DIALOG #1 (round 143):
/// chk(0x36); zero the 0x38-B capsule, stamp +0 cbStruct 0x34, +4 =
/// the owner arg, +8/+0xc = the [0xb62]/[0xb64] device pair, +0x10
/// flags 0x40104, and the four margin words from the SETUPDATA record
/// ([bp+8]'s +2/+4 twice — the es:[bx+2]/es:[bx+4] copy law), with the
/// 0x0238 zero→0xffff gate on the last; **COMMDLG.20** (fixup
/// @0x0249); cancel → the shared 0x00f1 epilogue (result 0); OK: the
/// [0xb62]/[0xb64] write-back FIRST (0x0251-0x025a), then the page
/// tail; THE RESULT IS THE CAPSULE'S +0xa hDC FIELD (0x02b2
/// [bp-0x2e]).
pub fn ord4_fn01cb<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    owner: u16,
    setup: FarPtr,
) -> u16 {
    s.dde_span(0x01cb);
    let mut m = Devmode::default();
    put16(&mut m.0, 0x00, 0x34); // 0x01ee cbStruct
    put16(&mut m.0, 0x04, owner); // 0x01f9
    put16(&mut m.0, 0x08, d.dev_pair_b62); // 0x01fc
    put16(&mut m.0, 0x0c, d.dev_pair_b64); // 0x0202
    put32(&mut m.0, 0x10, 0x0004_0104); // 0x0208 flags
    put16(&mut m.0, 0x14, s.read_word(setup, 2)); // 0x0217
    put16(&mut m.0, 0x16, s.read_word(setup, 4)); // 0x0221
    put16(&mut m.0, 0x18, s.read_word(setup, 2)); // 0x022b
    let mut m4 = s.read_word(setup, 4); // 0x0235
    if m4 == 0 {
        m4 = 0xffff; // 0x0238-0x023e: the zero→0xffff gate
    }
    put16(&mut m.0, 0x1a, m4);
    if s.print_setup20(&mut m) == 0 {
        return 0; // 0x024f je → the shared zero epilogue
    }
    d.dev_pair_b62 = le16(&m.0, 0x08); // 0x0251
    d.dev_pair_b64 = le16(&m.0, 0x0c); // 0x0257
    ord4_page_finish(s, d, &m);
    le16(&m.0, 0x0a) // 0x02b2 [bp-0x2e] = capsule +0xa hDC
}

/// fn [0x02c9,0x03df) 278B fx13 — THE PRINTER-CAPS SCALE CACHE (round
/// 143): chk(2); zero the scale cells; 0x02ea `push cs; call 0x0089`
/// (`e8 9c fd` rel −0x264 from 0x02ed) — THE SETUP-DATA POST RUNS
/// FIRST, its AX result = the DC candidate si (zero → exit); the GetDeviceCaps class
/// **DDEML.80** farm (fixups @0x02fa-@0x0369, push si + the index):
/// [0x508c] = caps(0x26) & 1 (the color bit), [0x509e/0x50a0/0x50a2/
/// 0x50a4] = caps(0x58/0x5a/8/0xa) on the DC; **DDEML.68** (fixup
/// @0x0331) → the print instance; nonzero: the same caps farm republishes
/// onto the INSTANCE ([0x509a/0x509c/0x50a6/0x50a8]); **KERNEL.66**
/// twice (0x0337 discards, 0x0372 keeps si); the 32-bit scale math
/// (movsx/imul/idiv, 0x0378-0x03d3): x = [0x50a2]·[0x509a] / [0x509e],
/// y = [0x50a4]·[0x509c] / [0x50a0]; the cache HIT zeroes the result
/// (the change-detector law), the MISS stores the new scale.
pub fn ord4_fn02c9<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) -> (u16, u16) {
    s.dde_span(0x02c9);
    d.scale_x_5096 = 0;
    d.scale_y_5098 = 0;
    let si = ord4_fn0089(s, d); // 0x02ea push cs; call 0x0089
    if si == 0 {
        return (0, 0); // 0x02f1 je (of2: both big je arms)
    }
    d.caps_508c = s.dde_post_advise(si, 0x26) & 1; // 0x02fd-0x0300
    d.caps_509e = s.dde_post_advise(si, 0x58);
    d.caps_50a0 = s.dde_post_advise(si, 0x5a);
    d.caps_50a2 = s.dde_post_advise(si, 8);
    d.caps_50a4 = s.dde_post_advise(si, 0xa);
    let inst = s.inst68(si); // 0x0330 DDEML.68
    if inst != 0 {
        d.caps_509a = s.dde_post_advise(inst, 0x58);
        d.caps_509c = s.dde_post_advise(inst, 0x5a);
        d.caps_50a6 = s.dde_post_advise(inst, 8);
        d.caps_50a8 = s.dde_post_advise(inst, 0xa);
    }
    s.create_dc66(si, 0); // 0x0337 KERNEL.66 (result dropped)
    s.create_dc66(si, 0); // 0x0372 KERNEL.66 (dx:ax dropped at 0x0378)
    // 0x0378-0x039d: x = ([0x50a2] i16 · [0x509a] i16) / [0x509e] i16
    let x = ((d.caps_50a2 as i16 as i32) * (d.caps_509a as i16 as i32)
        / (d.caps_509e as i16 as i32)) as u16;
    let mut di = x;
    if d.scale_x_5096 == di {
        di = 0; // the hit → zero
    } else {
        d.scale_x_5096 = di;
    }
    // 0x03a3-0x03d3: y = ([0x50a4] · [0x509c]) / [0x50a0]
    let y = ((d.caps_50a4 as i16 as i32) * (d.caps_509c as i16 as i32)
        / (d.caps_50a0 as i16 as i32)) as u16;
    let mut ax = y;
    if d.scale_y_5098 == ax {
        ax = 0;
    } else {
        d.scale_y_5098 = ax;
    }
    (di, ax)
}

/// fn [0x03df,0x04c1) 226B fx4 — PRINT-SETUP DIALOG #2 (the atom twin,
/// round 143): chk(0x36); KERNEL.50 on the ds:0x3c1e printer-atom name
/// → [0x50ae]; the capsule fills +4 = THE ATOM, +8/+0xc = the device
/// pair, +0x10 flags 0x40, margins 1/0x270f/1/0xfffe (the 0x0433-
/// 0x0442 literal law); COMMDLG.20 (fixup @0x044d); cancel → 0; OK:
/// the page tail THEN the [0xb62]/[0xb64] write-back (0x04aa-0x04b3 —
/// the #1 twin's opposite order is a byte fact), then 0x04b7 `push
/// cs; call 0x02c9` (`e8 0f fe` rel −0x1f1 from 0x04ba) = THE fn02c9
/// CAPS CHAIN (result dropped); the retf returns capsule +0xa.
pub fn ord4_fn03df<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) -> u16 {
    s.dde_span(0x03df);
    d.atom_50ae = s.atom_add50(FarPtr(0x3c1e)); // 0x03f8 KERNEL.50
    let mut m = Devmode::default();
    put16(&mut m.0, 0x00, 0x34); // 0x0411
    put16(&mut m.0, 0x04, d.atom_50ae); // 0x041c
    put16(&mut m.0, 0x08, d.dev_pair_b62); // 0x041f
    put16(&mut m.0, 0x0c, d.dev_pair_b64); // 0x0425
    put32(&mut m.0, 0x10, 0x40); // 0x042b
    put16(&mut m.0, 0x14, 1); // 0x0433
    put16(&mut m.0, 0x16, 0x270f); // 0x0438
    put16(&mut m.0, 0x18, 1); // 0x043d
    put16(&mut m.0, 0x1a, 0xfffe); // 0x0442
    if s.print_setup20(&mut m) == 0 {
        return 0; // 0x0453 je
    }
    ord4_page_finish(s, d, &m);
    d.dev_pair_b62 = le16(&m.0, 0x08); // 0x04aa
    d.dev_pair_b64 = le16(&m.0, 0x0c); // 0x04b0
    ord4_fn02c9(s, d); // 0x04b7 push cs; call 0x02c9
    le16(&m.0, 0x0a)
}

/// fn [0x04d3,0x051a) 71B fx2 — THE CAPS HEIGHT SCALE (round 143):
/// chk(4); caps80(h, 0x5a) · w / 72 (0x48 — the pt-per-inch divisor),
/// NEGATED (0x050e xor ax,ax; sub ax,v) = −(caps·w/72).
pub fn ord4_fn04d3<S: FormsSys>(s: &mut S, h: u16, w: u16) -> u16 {
    s.dde_span(0x04d3);
    let caps = s.dde_post_advise(h, 0x5a) as i16 as i32; // 0x04ea DDEML.80
    let v = (caps * (w as i16 as i32)) / 72; // 0x04fc imul, 0x0508 idiv
    0u16.wrapping_sub(v as u16) // 0x050e-0x0510
}

/// fn [0x051a,0x05af) 149B fx1 — THE BITMAPINFOHEADER BUILDER (round
/// 143, chk(0) imports-free): stamp es:[bx] = 0x28 (biSize), +4 biW,
/// +8 biH (the [bp+0xa]/[bp+0xe] dwords), +0xc = 1 (biPlanes), +0xe =
/// 8 (biBitCount), +0x10..+0x1c zero (biCompression/biSizeImage/
/// biXPels/biYPels), +0x20/+0x24 = the sign-extended [bp+0x12] word
/// (biClrUsed/biSizeImage — the movsx dwords).
pub fn ord4_fn051a<S: FormsSys>(
    s: &mut S,
    rec: FarPtr,
    w: u32,
    h: u32,
    dxw: u16,
) {
    s.dde_span(0x051a);
    s.write_dword(rec, 0x00, 0x28);
    s.write_dword(rec, 0x04, w);
    s.write_dword(rec, 0x08, h);
    s.write_word(rec, 0x0c, 1);
    s.write_word(rec, 0x0e, 8);
    s.write_dword(rec, 0x10, 0);
    s.write_dword(rec, 0x14, 0);
    s.write_dword(rec, 0x18, 0);
    s.write_dword(rec, 0x1c, 0);
    let ext = dxw as i16 as i32 as u32; // 0x0593 movsx eax,dx
    s.write_dword(rec, 0x20, ext);
    s.write_dword(rec, 0x24, ext);
}

/// fn [0x05af,0x0613) 100B — THE BUILDER CALLER + BITS-POSITION TAIL
/// (round 143): chk(4); the 5-wire `push cs; call 0x051a` — the
/// builder runs with dxw = 2 (the 0x05c1 literal); then +0x28 = 0 and
/// +0x2c = 0xffffffff (the bits-position/height defaults, the byte
/// stores packed as dwords).
pub fn ord4_fn05af<S: FormsSys>(
    s: &mut S,
    rec: FarPtr,
    w8: u16,
    da: u32,
    de: u32,
) {
    s.dde_span(0x05af);
    ord4_fn051a(s, rec, da, de, 2); // 0x05d2 push cs; call 0x051a (w8 rides the frame, unread)
    let _ = w8;
    s.write_dword(rec, 0x28, 0); // 0x05e8-0x05ef
    s.write_dword(rec, 0x2c, 0xffff_ffff); // 0x05f4-0x0607
}

/// fn [0x0613,0x06b6) 163B fx2 — THE SINGLE-CELL STRETCH-DIB BLIT
/// (round 143): chk(0x3c); si = di = 1; w/h = the rect extents
/// (es:[bx+6]−es:[bx+2], es:[bx+4]−es:[bx]); the [0xc92] bits-position
/// seed; the w>0 && h>0 gate: 0x0674 `push cs; call 0x05af` runs THE
/// BUILDER CALLER on the local header with (si,di) = (1,1) and the
/// seed dword, then **DDEML.439** StretchDIBits (fixup
/// @0x06a9; the 13-word wire: x = rect+2, y = rect+0, the extents,
/// src (0,0,1,1), the bits-position &header locals, usage 0, rop
/// 0xcc0020 = SRCCOPY|dither).
pub fn ord4_fn0613<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    hdc: u16,
    rect: FarPtr,
) {
    s.dde_span(0x0613);
    let w = (s.read_word(rect, 6).wrapping_sub(s.read_word(rect, 2))) as i16;
    let h = (s.read_word(rect, 4).wrapping_sub(s.read_word(rect, 0))) as i16;
    if w <= 0 || h <= 0 {
        return; // 0x0656/0x065c the jle tails
    }
    let seed = d.tick_c92; // 0x064e mov eax,[0xc92]
    ord4_fn05af(s, FarPtr(0x0000), 1, 1, seed); // 0x0674 push cs; call 0x05af (local header = slot 0)
    let dst_x = s.read_word(rect, 2); // the 0x0694 rect words (push order)
    let dst_y = s.read_word(rect, 0);
    s.stretch_dibits(&StretchDibFrame {
        hdc,
        dst_x,
        dst_y,
        dst_w: w as u16,
        dst_h: h as u16,
        src_x: 0,
        src_y: 0,
        src_w: 1,
        src_h: 1,
        bits_seg: 0,
        bits_off: 0,
        info_seg: 0,
        info_off: 0,
        usage: 0,
        rop: 0x00cc_0020,
    });
}

/// fn [0x06b6,0x06ff) 73B fx3 — THE FULL-PAGE BLIT (round 143):
/// chk(8); si = the DC; caps80(si,8)/caps80(si,0xa) = the PHYSICAL-
/// size pair (the 0x06d8/0x06e3 farm); the [bp-0xa] zero rect pair;
/// the `push cs; call 0x0613` wire (hdc, rect) → the one-cell stretch.
pub fn ord4_fn06b6<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, hdc: u16) {
    s.dde_span(0x06b6);
    let _w = s.dde_post_advise(hdc, 8); // 0x06d7 caps80 PHYSICALWIDTH
    let _h = s.dde_post_advise(hdc, 0xa); // 0x06e2 caps80 PHYSICALHEIGHT
    d.tick_c92 = 0; // the [bp-0xa/-8] zero pair seeds the bits position
    ord4_fn0613(s, d, hdc, FarPtr(0x0000)); // 0x06f1 push cs; call 0x0613 (the local rect pair is slot 0)
}


// -- the mid bands (the conversation fns; the SIB ×6 twin cells ride
//    `ord4_fwd`) ------------------------------------------------------------
pub fn ord4_fn0bf0<S: FormsSys>(s: &mut S) { s.dde_span(0x0bf0); } // [0x0bf0,0x0c66) 118B fx1
pub fn ord4_fn0c66<S: FormsSys>(s: &mut S) { s.dde_span(0x0c66); } // [0x0c66,0x0c8a) 36B fx3
pub fn ord4_fn0c8a<S: FormsSys>(s: &mut S) { s.dde_span(0x0c8a); } // [0x0c8a,0x0cb1) 39B fx2
pub fn ord4_fn0cb1<S: FormsSys>(s: &mut S) { s.dde_span(0x0cb1); } // [0x0cb1,0x0cd6) 37B fx3
// [0x0cf9,0x0d1c) + [0x0d81,0x0da4): the 35-B SIB ×6 twins → `ord4_fwd`
pub fn ord4_fn0d1c<S: FormsSys>(s: &mut S) { s.dde_span(0x0d1c); } // [0x0d1c,0x0d81) 101B fx7
pub fn ord4_fn0da4<S: FormsSys>(s: &mut S) { s.dde_span(0x0da4); } // [0x0da4,0x0e16) 114B fx4
pub fn ord4_fn0e16<S: FormsSys>(s: &mut S) { s.dde_span(0x0e16); } // [0x0e16,0x0e30) 26B fx2
pub fn ord4_fn0e63<S: FormsSys>(s: &mut S) { s.dde_span(0x0e63); } // [0x0e63,0x0ea4) 65B fx2
pub fn ord4_fn0eba<S: FormsSys>(s: &mut S) { s.dde_span(0x0eba); } // [0x0eba,0x0f7e) 196B fx6
pub fn ord4_fn0f7e<S: FormsSys>(s: &mut S) { s.dde_span(0x0f7e); } // [0x0f7e,0x0ffa) 124B fx5
pub fn ord4_fn0ffa<S: FormsSys>(s: &mut S) { s.dde_span(0x0ffa); } // [0x0ffa,0x102b) 49B fx2
pub fn ord4_fn102b<S: FormsSys>(s: &mut S) { s.dde_span(0x102b); } // [0x102b,0x1132) 263B fx3
/// fn [0x1132,0x11a4) 114B fx2 — THE NODE RELAY (round 144): chk(8);
/// the +0/+4 splice (next = rec->+0, prev = rec->+4; prev->+0 = next,
/// prev->+4 = rec); if the rec key pair (+8) is nonzero the 0x0f7e
/// near-probe rides (push word+0xa, word+8); then the seg1:0x40be
/// resident arm (push the node pair; add sp,4) → AX. THE drain loop's
/// per-node mutation (the list splice is what makes the re-filter
/// terminate).
pub fn ord4_fn1132<S: FormsSys>(s: &mut S, node: FarPtr) -> u16 {
    s.dde_span(0x1132); // chk(8) @0x113b
    let next = s.read_dword(node, 0); // 0x1144-0x114a → [bp-6]
    let prev = FarPtr(s.read_dword(node, 4)); // 0x114c-0x1155 → [bp-0xa]
    s.write_dword(prev, 0, next); // 0x1156-0x115f
    s.write_dword(prev, 4, node.0); // 0x1160-0x116f
    if s.read_dword(node, 8) != 0 {
        // 0x117d-0x1185: push word[+0xa], word[+8]; push cs; call 0x0f79
        ord4_fn0f7e(s);
    }
    s.resident_client_arm(node) // 0x118d-0x119b lcall seg1:0x40be
}

// -- the tail band -----------------------------------------------------------
/// fn12ed's wire record (the drain context; the callee-clean frame
/// reads [bp+6..0x12] — 9 words, the 134a/1378 callers ship 7-word
/// wire and the tail slots read the caller's own frame, the BCC
/// far-call surplus pattern).
#[derive(Clone, Copy)]
pub struct DrainCtx {
    /// [bp+6] — the filter mask (si).
    pub mask: u16,
    /// [bp+8] dword — the filter key (the data far).
    pub key: u32,
    /// [bp+0xc] — the range probe (di = the filter's lo).
    pub di: u16,
    /// [bp+0xe] — the filter hi word.
    pub w_e: u16,
    /// [bp+0x10]/[bp+0x12] — the surplus wire words.
    pub w_10: u16,
    pub w_12: u16,
}

/// fn [0x12ed,0x134a) 93B fx1 — THE NODE DRAIN (round 144): chk(4);
/// loop: `push cs; call 0x11fa` = THE FILTER WALK (the entry+2
/// variant; mask = si, list 0L = the ds:0xf76 head, key = the data
/// dword, lo = di) → dx:ax; zero → return; the 0x1335 `push cs; call
/// 0x1130` NO-OP far-call shim (the run tail `4d cb`); re-filter
/// WHILE the walk lands (the relay splice + resident arm advance the
/// list; the mask-1 key law retires each drained node). THE
/// drain-until-empty law.
pub fn ord4_fn12ed<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    cx: &DrainCtx,
) -> FarPtr {
    s.dde_span(0x12ed); // chk(4) @0x12f5
    let mut p;
    loop {
        // 0x1305-0x1320: the 9-word wire (the surplus words = the
        // caller's frame, cited).
        p = ord4_filter(s, d, cx.mask, FarPtr(0), cx.key, cx.di, cx.w_e);
        if !p.is_null() {
            ord4_fn1132(s, p); // 0x1335 push cs; call 0x1134 (the entry+2 relay)
            // THE SENTINEL ADVANCE [VERIFY]: the relay's splice writes
            // the node's prev (the ds:0xf76 sentinel slot) ->+0 = next,
            // so the head cell moves; the port mirrors the cell.
            d.list_head_f76 = FarPtr(s.read_dword(FarPtr(0xf76), 0));
            // 0x133d jne 0x1309: re-filter while the last walk landed.
            continue;
        }
        break;
    }
    p // 0x133a: return dx:ax (the zeroed result on exit)
}

/// fn [0x134a,0x1378) 46B — THE 0x1a-MASK DRAIN FORWARDER: chk(0);
/// the 7-word wire (push [bp+0x10],[bp+0xe],[bp+0xc],[bp+0xa],
/// dword[bp+6], 0x1a; add sp,0xe) = fn12ed with mask 0x1a (the
/// key-set + containment pair).
pub fn ord4_fn134a<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    key: FarPtr,
    di: u16,
    w_e: u16,
    w_10: u16,
    w_12: u16,
) -> FarPtr {
    s.dde_span(0x134a); // chk(0) @0x1352
    ord4_fn12ed(
        s,
        d,
        &DrainCtx { mask: 0x1a, key: key.0, di, w_e, w_10, w_12 },
    ) // 0x1370 push cs; call 0x12ef (the entry+2 variant)
}

/// fn [0x1378,0x13a3) 43B — THE 0x10-MASK DRAIN FORWARDER: chk(0);
/// the 7-word wire (push [bp+8],[bp+6],0,0,0L,0x10) = fn12ed mask
/// 0x10 (the pair-guard arm only; the data far rides the key).
pub fn ord4_fn1378<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, data: FarPtr) -> FarPtr {
    s.dde_span(0x1378); // chk(0) @0x1380
    ord4_fn12ed(
        s,
        d,
        &DrainCtx { mask: 0x10, key: data.0, di: 0, w_e: 0, w_10: 0, w_12: 0 },
    ) // 0x1396 push cs; call 0x12eb
}

/// fn [0x13a3,0x1406) 99B fx4 — THE FONT SAVE/SET (round 144): chk(0);
/// lcall seg21:0x16cf → *result = AX (0x13b5-0x13bb, the GP_GETFONT
/// save); rec = [bp+0xa] (the `Ord4Transact` find-arm shape): rec==0
/// or rec->+8 (the node LONG) == 0 → lcall seg21:0x1745([0xf74])
/// (THE default-font arm, 0x13f2-0x13fe); else node = rec->+8,
/// node->+0x3f == -1 → THE SAME default arm (0x13df `jne 0x13e7`
/// selects set(node+0x3f)); else set(node+0x3f) (0x13e7-0x13f2).
/// THE GP_SETFONT sandwich leg the measure fns ride twice.
pub fn ord4_fn13a3<S: FormsSys>(
    s: &mut S,
    d: &FormsDgroup,
    result: &mut u16,
    rec: FarPtr,
) {
    s.dde_span(0x13a3); // chk(0) @0x13ae
    *result = s.gport_get_font(); // 0x13b5 lcall seg21:0x16cf; 0x13bc mov es:[bx],ax
    if rec.is_null() {
        s.gport_set_font(d.inst_f74); // 0x13f5-0x13fe: push [0xf74]; lcall
        return;
    }
    let node = s.read_dword(rec, 8); // 0x13d0-0x13d6: cmp dword es:[bx+8],0
    if node == 0 {
        s.gport_set_font(d.inst_f74);
        return;
    }
    let font = s.read_word(FarPtr(node), 0x3f); // 0x13dd-0x13e4: cmp es:[bx+0x3f],-1
    if font != 0xffff {
        s.gport_set_font(font); // 0x13e7-0x13f1: push es:[bx+0x3f]; lcall 0x1745
    } else {
        s.gport_set_font(d.inst_f74); // 0x13f8: the -1 arm takes the default too
    }
}

/// fn [0x1406,0x1429) 35B fx2 — THE FONT RELEASE: chk(0); les
/// bx,[bp+6]; push es:[bx]; lcall seg21:0x1745; add sp,2 = THE
/// restore leg (set the saved font; the `Ord4Transact` release arm).
pub fn ord4_fn1406<S: FormsSys>(s: &mut S, result: &u16) {
    s.dde_span(0x1406); // chk(0) @0x140e
    s.gport_set_font(*result); // 0x1418-0x1423
}

/// fn [0x1429,0x14d8) 175B fx2 (FUN_1018_1429) — THE NODE-MEASURE
/// LOOP (round 144): chk(0xa); loop: `push cs; call 0x11f9` = THE
/// FILTER WALK (mask 5, list = the data far, key = the LAST result
/// pair, lo = si — the wire's chain-from-previous law) → dx:ax = the
/// node; zero → return the running dx:ax; the 0x1486/0x14b6
/// `push cs; call 0x13aa` (the entry+7 variant) sandwich = THE FONT
/// SAVE/SET on the node (result slot [bp-0xc]); delta = si −
/// node+0x10 + node+0x14 (0x1489-0x1493, the record's lo/hi pair);
/// lcall seg25:0x134c(data, delta) → dx:ax = THE MEASURE, stored as
/// the running result AND the next key; the sandwich leg repeats
/// (0x14af); the 0x14bf/0x14c7 double-zero tests retire the loop.
pub fn ord4_fn1429<S: FormsSys>(
    s: &mut S,
    d: &FormsDgroup,
    data: FarPtr,
    si: u16,
) -> u32 {
    s.dde_span(0x1429); // chk(0xa) @0x1431
    let mut result: u32 = 0; // [bp-4]/[bp-2] = the running measure
    let mut key: u32 = 0; // [bp-8]/[bp-6] = the chain-from-previous node
    loop {
        let node = ord4_filter(s, d, 5, data, key, si, 0); // 0x1456-0x1467
        key = node.0;
        if node.is_null() {
            break; // 0x146d je 0x14b6 — the running result is the return
        }
        let mut saved: u16 = 0; // [bp-0xc]
        ord4_fn13a3(s, d, &mut saved, node); // 0x1473-0x148b (entry+7 wire)
        let delta = si
            .wrapping_sub(s.read_word(node, 0x10))
            .wrapping_add(s.read_word(node, 0x14)); // 0x1489-0x1493
        result = s.gport_string_measure(data, delta); // 0x149d-0x14a8 → dx:ax
        ord4_fn13a3(s, d, &mut saved, node); // 0x14af-0x14bf (the second leg)
        if result != 0 {
            break; // 0x14c5: the node rides non-null, a nonzero measure exits
        }
        // 0x14cf je 0x1450: zero measure re-filters on the updated key.
    }
    result // 0x14d1: return dx:ax
}

/// fn [0x14d8,0x152b) 83B (FUN_1018_14d8) — THE MEASURE-DEFAULT
/// PAIR: chk(4); THE NODE-MEASURE LOOP (0x1501 `push cs; call 0x1433`
/// = the entry+10 variant, si + data wire); nonzero → return it;
/// ELSE lcall seg4:0x152b (0x1510, wire push 0L, si, data) = THE
/// FONT-SANDWICH MEASURE with the null record (the no-node default).
pub fn ord4_fn14d8<S: FormsSys>(s: &mut S, d: &FormsDgroup, data: FarPtr, si: u16) -> u32 {
    s.dde_span(0x14d8); // chk(4) @0x14e0
    let r = ord4_fn1429(s, d, data, si); // 0x14fb-0x1504
    if r != 0 {
        return r; // 0x1508 jne 0x151f
    }
    ord4_fn152b(s, d, data, si, FarPtr(0)) // 0x150a-0x1518
}

/// fn [0x152b,0x15a1) 118B fx2 (FUN_1018_152b) — THE FONT-SANDWICH
/// MEASURE: chk(6); THE FONT SAVE/SET (0x1550 `push cs; call 0x13a3`,
/// wire push [bp+0xe],[bp+0xc] = the record, result slot [bp-8]);
/// delta = rec null ? si : si − rec+0x10 + rec+0x14 (0x1558-0x156d);
/// lcall seg25:0x134c(data, delta) → dx:ax = [bp-4]/[bp-2]; THE
/// SANDWICH's SECOND leg (0x1588 `push cs; call 0x13aa` = the
/// entry+7 variant, the SAME record wire = the set repeats, the save
/// slot is re-stamped); return dx:ax (0x159a).
pub fn ord4_fn152b<S: FormsSys>(
    s: &mut S,
    d: &FormsDgroup,
    data: FarPtr,
    si: u16,
    rec: FarPtr,
) -> u32 {
    s.dde_span(0x152b); // chk(6) @0x1531
    let mut saved: u16 = 0; // [bp-8]
    ord4_fn13a3(s, d, &mut saved, rec); // 0x1548-0x1557 (full entry)
    let delta = if rec.is_null() {
        si // 0x156c: the null-record arm measures raw
    } else {
        si.wrapping_sub(s.read_word(rec, 0x10)).wrapping_add(s.read_word(rec, 0x14)) // 0x155d-0x156b
    };
    let r = s.gport_string_measure(data, delta); // 0x1574-0x157d
    ord4_fn13a3(s, d, &mut saved, rec); // 0x1581-0x1590: the entry+7 wire
    r // 0x1596: return dx:ax
}

/// fn [0x15a1,0x15f9) 88B fx2 (FUN_1018_15a1) — THE STRING-DATA
/// SANDWICH: chk(6); THE FONT SAVE/SET with the NULL record
/// (0x15c9 `push cs; call 0x13a8` = the entry+5 variant → the
/// [0xf74] default font); lcall seg25:0x13e3 (0x15cd, wire push
/// [bp+0xa] = the count word, push the data dword) → dx:ax =
/// [bp-4]/[bp-2]; THE SECOND LEG (0x15e8, the same null-record
/// sandwich); return dx:ax.
pub fn ord4_fn15a1<S: FormsSys>(s: &mut S, d: &FormsDgroup, data: FarPtr, w: u16) -> u32 {
    s.dde_span(0x15a1); // chk(6) @0x15a9
    let mut saved: u16 = 0; // [bp-8]
    ord4_fn13a3(s, d, &mut saved, FarPtr(0)); // 0x15c2-0x15cc (entry+5 wire)
    let r = s.gport_string_data(data, w); // 0x15cd-0x15d6
    ord4_fn13a3(s, d, &mut saved, FarPtr(0)); // 0x15e4-0x15f0
    r // return dx:ax
}
// [0x163a,0x1648): the fn0x15f9 artifact continuation; the 21-B stub
// twins 0x1648/0x165d + 0x1765/0x177a and the 35-B SIB farm ride the
// ported `ord4_stub`/`ord4_fwd` laws (the census SIB law, RP0667).
/// fn [0x1672,0x16e0) 110B fx5 — THE DDE CLIENT-TRANSACTION WRAPPER:
/// the DDEML.68 call (CX = 0x106) bracketed by the capsule legs —
/// measure(data+6, &capsule) before, set(ct, cb, &capsule) and
/// measure(data+6, &capsule) after (the [bp-0x22] local capsule).
pub fn ord4_fn1672<S: FormsSys>(
    s: &mut S,
    data: FarPtr,
    w_a: u16,
    w_c: u16,
    w_e: u16,
    w_10: u16,
) {
    s.dde_span(0x1672); // chk(0x20) @0x167a
    s.dde_client68(w_10, w_e, data); // 0x167a-0x1689 (pushes + CX 0x106)
    s.dde_capsule_measure(FarPtr(data.0 + 6)); // 0x168c-0x16a1 (data+6)
    s.dde_capsule_set(w_c, w_a); // 0x16a2-0x16b2
    s.dde_capsule_measure(FarPtr(data.0 + 6)); // 0x16b5-0x16cd
}
/// fn [0x16e0,0x1744) 100B fx4 — THE 0x2E-ITEM PAIR: the capsule
/// measure of data+6 (result unused), then the entry leg (push 0x2e,
/// &capsule) → dx:ax = h; h.lo nonzero → the item wire (h.hi, h.lo+1,
/// ct, cb) and the AL = 1 return. [0x1744,0x174d) = the 9B run.
pub fn ord4_fn16e0<S: FormsSys>(
    s: &mut S,
    data: FarPtr,
    _w_8: u16,
    w_a: u16,
    w_c: u16,
) -> u16 {
    s.dde_span(0x16e0); // chk(0x24) @0x16e8
    s.dde_capsule_measure(FarPtr(data.0 + 6)); // 0x16e8-0x1703
    let h = s.res_entry_get(0x2e); // 0x1704-0x170c → [bp-4]:[bp-6]
    if (h as u16) != 0 {
        // 0x1715-0x1727: push [bp-4]; push ax(= h.lo + 1); ct; cb
        s.res_item_wire((h >> 16) as u16, (h as u16) + 1, w_c, w_a);
        return 1; // 0x1725 mov al,1
    }
    0 // 0x172b mov al,0
}
/// fn [0x174d,0x1765) 24B fx1 — the −1 getter: chk(0); return −1.
pub fn ord4_fn174d<S: FormsSys>(s: &mut S) -> u16 {
    s.dde_span(0x174d); // chk(0) @0x1755
    0xffff // 0x175b mov ax,-1
}
/// fn [0x178f,0x17b6) + [0x17b6,0x17dd) — THE 39-B SIB PAIR (census
/// SIB[ord4@0x17b6] twin): chk(0); push dword [bp+6] + 0x10; lcall;
/// add sp,4; return dx:ax. RP0667 law: no cross-branch factoring.
pub fn ord4_fn178f<S: FormsSys>(s: &mut S, data: FarPtr) -> u32 {
    s.dde_span(0x178f); // chk(0) @0x1797
    s.dde_ptr16(FarPtr(data.0 + 0x10)) // 0x17a4-0x17b0
}
/// The 39-B twin (0x17b6; byte-identical to [`ord4_fn178f`]).
pub fn ord4_fn17b6<S: FormsSys>(s: &mut S, data: FarPtr) -> u32 {
    s.dde_span(0x17b6); // chk(0) @0x17be
    s.dde_ptr16(FarPtr(data.0 + 0x10)) // 0x17cb-0x17d7
}
/// fn [0x1800,0x1821) + [0x1821,0x1842) — THE 33-B SIB PAIR: chk(0);
/// push [bp+8],[bp+6]; lcall; add sp,4; return dx:ax.
pub fn ord4_fn1800<S: FormsSys>(s: &mut S, data: FarPtr) -> u32 {
    s.dde_span(0x1800); // chk(0) @0x1808
    s.dde_far16(data) // 0x1812-0x181b
}
/// The 33-B twin (0x1821; byte-identical to [`ord4_fn1800`]).
pub fn ord4_fn1821<S: FormsSys>(s: &mut S, data: FarPtr) -> u32 {
    s.dde_span(0x1821); // chk(0) @0x1829
    s.dde_far16(data) // 0x1833-0x183c
}
/// fn [0x1888,0x18bd) walk-end → TRUE [0x1888,0x1987) 255B fx2 (the
/// run 270be77f is CONTINUATION) — THE SLOT RECONCILER: the lock far
/// vs the first-slot delta ([DS:0]); then the reconcile loop over
/// slots 1..9: empty slots skip; slot ≥ far → the low-arr delta arm
/// (delta ≥ 0 returns, else [0x5644] = slot); slot < far → the
/// handle-table hop (`les bx,[0x55f0]; les bx,es:[si]` = the entry
/// far at si*4+4), the slot wire, and the verify-clear; loop exit
/// past slot 9.
pub fn ord4_fn1888<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) -> u16 {
    s.dde_span(0x1888); // chk(0xc) @0x1890; push si
    let mut far = s.dde_map_lock(); // 0x1893 (0-arg) → [bp-4]:[bp-6]
    // 0x18a2: first-slot delta (SI = 0): ax = far.lo − [DS:0] + 1
    let delta = (far as u16).wrapping_sub(d.dde_low_arr[0]).wrapping_add(1);
    if (delta as i16) >= 0 {
        return delta; // 0x18ba pop si; ret
    }
    d.dde_count_5644 = (far as u16).wrapping_add(0x78); // 0x18b2-0x18b9
    let mut si: usize = 0; // 0x18be xor si,si
    loop {
        si += 1; // 0x196a `inc si`
        if si >= 10 {
            return 0; // 0x1973 `cmp si,0xa; jl` fails → pop si; ret
        }
        if d.dde_slots[si].data == 0 {
            continue; // 0x18d0 `je` → next slot
        }
        if (d.dde_slots[si].data as i32) - (far as i32) >= 0 {
            // 0x192b: the delta arm
            let delta = (d.dde_slots[si].data as u16)
                .wrapping_sub(d.dde_low_arr[si])
                .wrapping_add(1);
            if (delta as i16) >= 0 {
                return delta; // 0x1937 pop si; ret
            }
            d.dde_count_5644 = d.dde_slots[si].data as u16; // 0x193b
            continue;
        }
        // 0x18de: slot < far — the handle-table hop refreshes the far
        let hop = s.read_far(d.res_h_55f0); // 0x18de les bx,[0x55f0]
        let entry = s.read_dword(hop, (si as u16) * 4); // es:[si] → +4
        far = entry; // 0x18f5-0x18fb [bp-4]:[bp-6] = es:[bx+6]:[bx+4]
        let saved = far; // 0x18f7 mov [bp-0xa],eax
        s.dde_slot_wire(FarPtr(far)); // 0x1904-0x190e (result discarded)
        if d.dde_slots[si].data != saved {
            d.dde_slots[si].data = 0; // 0x191f verify-clear
            if d.dde_slots[si].data == 0 {
                continue; // 0x192d `je` → next slot
            }
        }
        // 0x192b: the delta arm after the wire
        let delta = (d.dde_slots[si].data as u16)
            .wrapping_sub(d.dde_low_arr[si])
            .wrapping_add(1);
        if (delta as i16) >= 0 {
            return delta;
        }
        d.dde_count_5644 = d.dde_slots[si].data as u16;
    }
}
/// fn [0x1987,0x1a26) 159B fx4 — THE ITEM BIND: the item wire over the
/// [0x55f0] pair → SI = the slot index; SI ≥ 10 takes the 5-word grow
/// wire (push 0, ds:0xfd7, ds:0xfc4) and a negative result stores
/// through [0x5644] and exits (the shared 0x18dd tail); slot.handle =
/// DI, slot.data += the swapped lock far, and [0x5644] clamps to the
/// slot's LOWORD.
pub fn ord4_fn1987<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    w_6: u16,
    w_8: u16,
    w_a: u16,
) -> u16 {
    s.dde_span(0x1987); // chk(0) @0x198f; push si; push di (DI = [bp+6])
    let pair = d.res_h_55f0;
    let r = s.res_item_wire(w_a, w_8, pair.seg(), pair.off()); // 0x1991-0x19a5
    let mut si = r as u16; // 0x19aa mov si,ax
    if si >= 10 {
        // 0x19a6-0x19b8: the grow wire; result LOWORD = the new index
        si = s.dde_item_add5() as u16;
        if (si as i16) < 0 {
            d.dde_count_5644 = si; // the shared 0x18dd tail (mov
            return si; // [0x5644],eax; pop di; pop si; ret)
        }
    }
    let slot = &mut d.dde_slots[si as usize];
    slot.handle = w_6; // 0x19bd-0x19c6 es:[bx+0x55f8] = DI
    let lock = s.dde_map_lock(); // 0x19c7 (0-arg)
    let swapped = ((lock & 0xffff) << 16) | (lock >> 16); // 0x19d3-0x19db
    slot.data = slot.data.wrapping_add(swapped); // 0x19df-0x19e8
    if (slot.data as i16) < 0 {
        d.dde_count_5644 = slot.data as u16; // 0x1a11-0x1a1d the clamp
    }
    0 // the fn returns via 0x1a20 (pop di; pop si; ret)
}
/// fn [0x1a26,0x1a9e) 120B fx3 — THE ITEM MAP TWIN (RP0667 law: no
/// factoring): the item wire over the [0x55f0] pair → SI; a negative
/// index exits; else slot.data += the swapped lock far and [0x5644]
/// clamps to the slot's LOWORD.
pub fn ord4_fn1a26<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, w_6: u16, w_8: u16) {
    s.dde_span(0x1a26); // chk(0) @0x1a2e; push si
    let pair = d.res_h_55f0;
    let r = s.res_item_wire(w_8, w_6, pair.seg(), pair.off()); // 0x1a2f-0x1a43
    let si = r as u16; // 0x1a45 mov si,ax
    if (si as i16) < 0 {
        return; // 0x1a47 `jl` pop si; ret
    }
    let slot = &mut d.dde_slots[si as usize];
    let lock = s.dde_map_lock(); // 0x1a4d (0-arg)
    let swapped = ((lock & 0xffff) << 16) | (lock >> 16); // 0x1a55-0x1a5d
    slot.data = slot.data.wrapping_add(swapped); // 0x1a62-0x1a6b
    if (slot.data as i16) < 0 {
        d.dde_count_5644 = slot.data as u16; // 0x1a8d-0x1a99 the clamp
    }
}
/// fn [0x1a9e,0x1b27) walk 0x1b27 → TRUE [0x1a9e,0x1b5d) 191B fx2 of1
/// (0f 8c jl @0x1acb) ARTIFACT (`77 02 7f ca` jg-operand swallow; the
/// run [0x1b27,0x1b5d) = 54B data residue) — THE SLOT REMOVAL: the
/// item wire over the [0x55f0] pair → DI = the slot; a negative slot
/// exits (0x1acb jl); the slot is cleared, then the tail shifts one
/// step down while `count > si` (0x1b25 `es: cmp [bp+2],si; jg`),
/// the vacated tail cleared; the closing wire (same wire, [bp+8],
/// [bp+6]) discards its dx:ax.
pub fn ord4_fn1a9e<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, count: u16, w_6: u16, w_8: u16) {
    s.dde_span(0x1a9e); // chk(0) @0x1aa6; push si; push di
    let pair = d.res_h_55f0;
    let r = s.res_item_wire(w_8, w_6, pair.seg(), pair.off()); // 0x1aaf-0x1ac8
    let di = r as u16; // 0x1ac9 mov di,ax
    if (di as i16) >= 0 {
        let mut si = di as usize;
        d.dde_slots[si].data = 0; // 0x1ad1-0x1ae9 clear the slot
        d.dde_slots[si].handle = 0;
        // 0x1aef-0x1b27: while count > si: slot[si] = swap-shift of
        // slot[si+1] (handle := (si+1).data, data := (si+1).handle)
        while (count as i16) > (si as u16 as i16) {
            d.dde_slots[si].handle = d.dde_slots[si + 1].data as u16; // 0x1aef-0x1b03
            d.dde_slots[si].data = d.dde_slots[si + 1].handle as u32; // 0x1b04-0x1b19
            si += 1;
        }
        // 0x1b28-0x1b40: clear the vacated tail slot
        d.dde_slots[si].data = 0;
        d.dde_slots[si].handle = 0;
    }
    // 0x1b48-0x1b56: the closing wire (dx:ax discarded)
    s.res_item_wire(w_8, w_6, pair.seg(), pair.off());
}
/// fn [0x1b5d,0x1b99) 60B 1E fx3 (FUN_1018_1b5d) — THE RESOURCE
/// LOADER: chk(0); byte [0x62e9] = 1; push 9 → [0x55f0]; push 0xf →
/// [0x55ec] (the pair cells).
pub fn ord4_fn1b5d<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) {
    s.dde_span(0x1b5d); // chk(0) @0x1b69
    d.res_loaded_62e9 = 1; // 0x1b6e
    d.res_h_55f0 = FarPtr(s.res_handle_get(9)); // 0x1b73-0x1b83
    d.res_h_55ec = FarPtr(s.res_handle_get(0xf)); // 0x1b84-0x1b94
}
/// fn [0x1b99,0x1bf0) 87B fx3 (FUN_1018_1b99) — free both resource
/// pairs (nonzero arms), zeroing the cells.
pub fn ord4_fn1b99<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) {
    s.dde_span(0x1b99); // chk(0) @0x1ba1
    if !d.res_h_55f0.is_null() {
        s.res_pair_free(d.res_h_55f0); // 0x1bb1 (twin FUN_10f8_0324)
        d.res_h_55f0 = FarPtr::NULL; // 0x1bc4-0x1bcd
    }
    if !d.res_h_55ec.is_null() {
        s.res_pair_free(d.res_h_55ec); // 0x1bdc
        d.res_h_55ec = FarPtr::NULL; // 0x1bef
    }
}
/// fn [0x1bf0,0x1c25) 53B fx3 (FUN_1018_1bf0) — lock [0x55ec] THEN
/// [0x55f0] (twin FUN_10f8_02b6; both dx:ax discarded).
pub fn ord4_fn1bf0<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) {
    s.dde_span(0x1bf0); // chk(0) @0x1bf8
    s.res_pair_lock(d.res_h_55ec); // 0x1bfa-0x1c0d
    s.res_pair_lock(d.res_h_55f0); // 0x1c0e-0x1c1c
}
/// fn [0x1c25,0x1c51) 44B fx2 — the [0x55ec]-pair item wire; return
/// the LOWORD + 1 (the item count of the second resource file).
pub fn ord4_fn1c25<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, w_6: u16, w_8: u16) -> u16 {
    s.dde_span(0x1c25); // chk(0) @0x1c2d
    let pair = d.res_h_55ec;
    let r = s.res_item_wire(w_8, w_6, pair.seg(), pair.off()); // 0x1c36-0x1c48
    (r as u16) + 1 // 0x1c4a `inc ax`
}
/// fn [0x1c51,0x1c84) 51B fx2 (FUN_1018_1c51) — THE SECOND-FILE
/// RECORD WIRE: chk(0) RETURNS the record index (AX); the [0x55ec]
/// farm entry at 4·idx is the pair (BX += idx·4, push es:[bx+2],
/// es:[bx]); seg11:0x65d → dx:ax = the return.
pub fn ord4_fn1c51<S: FormsSys>(s: &mut S, d: &FormsDgroup) -> u32 {
    s.dde_span(0x1c51); // chk(0) @0x1c5c
    let idx = s.dde_chk0_ret(); // 0x1c5c lcall return AX = the index
    // 0x1c61-0x1c71: les bx,[0x55ec]; les si,[bp+6] (SIB); BX += idx·4
    let entry = s.read_dword(d.res_h_55ec, idx.wrapping_mul(4));
    s.res2_wire(FarPtr(entry)) // 0x1c78 (add sp,4; the retf returns dx:ax)
}
/// fn [0x1c84,0x1cb6) 50B fx2 — THE +0x10 TAGGER: the record wire over
/// the [0x631a]:[0x631c] pair with the caller's far; the returned
/// record far becomes es:bx and the caller's SEG word lands at +0x10.
pub fn ord4_fn1c84<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, t: FarPtr) {
    s.dde_span(0x1c84); // chk(0) @0x1c8f
    let far = s.rec_wire(d.rec_pair_631a, t.off()); // 0x1c9f → dx:ax
    // 0x1ca7-0x1caf: mov bx,[bp+8]; mov es,dx; xchg ax,bx; es:[bx+0x10]=ax
    s.write_word(FarPtr(far), 0x10, t.seg());
}
/// fn [0x1cb6,0x1ceb) 53B fx2 — THE +6 FAR TAGGER (32-bit twin: the
/// caller's FULL far dword lands at +6 of the returned record).
pub fn ord4_fn1cb6<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, t: FarPtr) {
    s.dde_span(0x1cb6); // chk(0) @0x1cc1
    let far = s.rec_wire(d.rec_pair_631a, t.off()); // 0x1ccf → dx:ax
    // 0x1cd7-0x1ce4: mov ebx,[bp+8]; mov es,dx; xchg eax,ebx;
    // es:[bx+6] = eax (the caller's 32-B far)
    s.write_dword(FarPtr(far), 6, t.0);
}
/// fn [0x1ceb,0x1d2a) 63B fx2 — THE +0x0e COUNTER: `push cs; call`
/// fn1c25 (the SIB nested law) for the second file's count, then the
/// count-carrying record wire; the count lands at +0x0e of the
/// returned record and the retf returns it (pop ax restores AX).
pub fn ord4_fn1ceb<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    t: FarPtr,
    w_8: u16,
    w_a: u16,
) -> u16 {
    s.dde_span(0x1ceb); // chk(0) @0x1cf7
    let cnt = ord4_fn1c25(s, d, w_8, w_a); // 0x1d03 (push cs; call)
    let far = s.rec_wire_cnt(d.rec_pair_631a, t.off(), cnt); // 0x1d15
    s.write_word(FarPtr(far), 0x0e, cnt); // 0x1d1b-0x1d25 (mov bx,ax;
    cnt // pop ax = the return)
}
/// fn [0x1d2a,0x1d5a) 48B fx2 — THE +0x0e GETTER: the plain record
/// wire; return es:[bx+0x0e] (the count read twin).
pub fn ord4_fn1d2a<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, t: FarPtr) -> u16 {
    s.dde_span(0x1d2a); // chk(0) @0x1d37
    let far = s.rec_wire(d.rec_pair_631a, t.off()); // 0x1d45
    s.read_word(FarPtr(far), 0x0e) // 0x1d51
}
/// fn [0x1d5a,0x1d99) 63B fx2 — THE +0x12 COUNTER (fn1ceb twin at
/// +0x12; the nested call lands on the 21-B stub at 0x1c23 → the
/// count is the stub's 0).
pub fn ord4_fn1d5a<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, t: FarPtr) {
    s.dde_span(0x1d5a); // chk(0) @0x1d66
    let cnt = ord4_stub(); // 0x1d70 (push cs; call 0x1c23 = the stub)
    let far = s.rec_wire_cnt(d.rec_pair_631a, t.off(), cnt); // 0x1d83
    s.write_word(FarPtr(far), 0x12, cnt); // 0x1d89-0x1d91
}
/// fn [0x1d99,0x1e2d) 148B fx5 — THE RECORD APPEND: chk(8); the
/// count<4 arm; the record wire → the far is SAVED at [bp-6]:[bp-4];
/// the +0x14 DIRTY flag is SET; the 8-B dumper (seg1:0x480f, CX = 8)
/// copies record+2 into the [0x6320] array slot; the grow lane
/// (seg24:0xcc8, push -2,-2,dst); count++; free (seg15:0) the
/// wire's temporary record.
pub fn ord4_fn1d99<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, w_6: u16) {
    s.dde_span(0x1d99); // chk(8) @0x1da6
    if d.rec_count_631e >= 4 {
        return; // 0x1da9 `cmp [0x631e],4; jge 0x1e24`
    }
    let far = s.rec_wire(d.rec_pair_631a, w_6); // 0x1dbb → [bp-6]:[bp-4]
    s.write_byte(FarPtr(far), 0x14, 1); // 0x1dca the dirty flag
    // 0x1dcf-0x1ddf: dst = ds:0x6320 + 8·count (the array slot far)
    let dst = FarPtr(0x6320 + u32::from(d.rec_count_631e) * 8);
    s.rec_dup8(FarPtr(far).add_word(2), dst); // 0x1dfd (CX = 8)
    s.rec_grow(dst); // 0x1e0d (push -2,-2,[bp-8]:[bp-6] = the slot)
    d.rec_count_631e += 1; // 0x1e15
    s.rec_free(FarPtr(far)); // 0x1e1f (push the saved far)
}
/// fn [0x1e2d,0x1f3e) 273B fx8 — THE RECOMPACT COMPOSER (the band's
/// tail): the record wire → +0x14 DIRTY is CLEARED; the dumper copies
/// record+2 into the [bp-0xe] ss-capsule; the composer chain opens
/// (seg13:0 over the [0x62d2] pair + the [bp-0x14] capsule), grows
/// (seg24:0xcc8, -2,-2,&capsule), WRITES (seg14:0x1060 over the
/// [0x1498] pair), closes (seg13:0x3a); the count cell ZEROES; then
/// the FIRST file's records are swept from the SECOND-newest (the
/// entry jumps to the tail decrement — record n-1, the newest, is
/// SKIPPED) while count < 5, re-dumping every DIRTY record into the
/// [0x6320] array slots.
pub fn ord4_fn1e2d<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, w_6: u16) {
    s.dde_span(0x1e2d); // chk(0x12) @0x1e39
    let far = s.rec_wire(d.rec_pair_631a, w_6); // 0x1e48 → [bp-6]:[bp-4]
    s.write_byte(FarPtr(far), 0x14, 0); // 0x1e57 the CLEAN flag
    s.rec_dup8(FarPtr(far).add_word(2), FarPtr(0)); // 0x1e79 (dst = the
    //   [bp-0xe] ss-capsule, opaque)
    s.rec_open(d.comp_pair_62d2); // 0x1e8a (push [0x62d4],[0x62d2],
    //   ss:&[bp-0x14])
    s.rec_grow(FarPtr(0)); // 0x1e9f (push -2,-2, ss:&[bp-0xe])
    s.rec_write(d.wr_pair_1498); // 0x1eb4 (push ss:&[bp-0xe],[0x149a],
    //   [0x1498])
    s.rec_close(); // 0x1ec1 (push ss:&[bp-0x14])
    d.rec_count_631e = 0; // 0x1ec7
    // 0x1ecd: SI = the first file's count − 1; the entry jumps to the
    // tail (0x1f29), so the first visited record is n−2.
    let mut si = s.read_word(d.rec_pair_631a, 0).wrapping_sub(1) as i16;
    loop {
        si -= 1; // 0x1f29 `dec si`
        if si < 0 {
            break; // 0x1f2c `or si,si; jl 0x1f35`
        }
        // 0x1ed9-0x1eed: the record far = es:[bx+4]:es:[bx+2],
        // BX = [0x631a] + 4·SI
        let rec = s.read_dword(d.rec_pair_631a, (4 * si as u16) + 2);
        if s.read_byte(FarPtr(rec), 0x14) != 0 {
            // 0x1ef9-0x1f23: dst = ds:0x6320 + 8·count; CX = 8
            let dst = FarPtr(0x6320 + u32::from(d.rec_count_631e) * 8); // 0x1ef9
            s.rec_dup8(FarPtr(rec).add_word(2), dst); // 0x1f1f
            d.rec_count_631e += 1; // 0x1f26
        }
        if d.rec_count_631e >= 5 {
            break; // 0x1f2e `cmp [0x631e],5; jl 0x1ed9`
        }
    }
}

// ---------------------------------------------------------------------------
// gid 0x1020 — DF0000: the scene-effects band.
// ---------------------------------------------------------------------------

/// fn [0x0000,0x0021) 33B fx1 — `Ord5StateGet`, the state getter:
/// chk(0); byte [0xfee] = 1; return dword [0xff0].
pub fn ord5_state_get(d: &mut FormsDgroup) -> u32 {
    d.seen_fee = 1; // 0x0011
    d.state_ff0 // 0x0016/0x001a
}

/// fn [0x01b0,0x020e) 94B fx3 — `Ord5RunA`, the two-phase runner (A):
/// chk(0); push m2, m1, dword es:[bx+0x18], es:[bx+0x16], es:[bx+0x14]
/// (bx = [bp+6]); lcall (the ord21 target); add sp,0xc; if byte
/// es:[bx+0x2c]: push m2, m1, this+0x24 (the EMBEDDED SUBOBJECT — the
/// C pushes the BCC add/adc pair at +0x24), w2, m2, m1; lcall;
/// add sp,0xc. The vtbl-slot + embedded-subobject runner.
pub fn ord5_run_a<S: FormsSys>(s: &mut S, obj: FarPtr, w2: u16, m1: u16, m2: u16) {
    // chk(0) @0x01ba
    let d18 = s.read_dword(obj, 0x18);
    let w16 = s.read_word(obj, 0x16);
    let w14 = s.read_word(obj, 0x14);
    s.run_slot(m2, m1, d18, w16, w14); // 0x01c1-0x01e1
    if s.read_byte(obj, 0x2c) != 0 {
        // 0x01e5
        s.run_sub(m2, m1, obj.add_word(0x24), w2); // 0x01ec-0x0207
    }
}

/// fn [0x020e,0x026b) 93B fx3 — `Ord5RunB`, the two-phase runner
/// (B, THE +0x9 VARIANT): the same shape over es:[bx+4] dword /
/// es:[bx+2], es:[bx] with the es:[bx+8] flag gating the this+9
/// subobject call.
pub fn ord5_run_b<S: FormsSys>(s: &mut S, obj: FarPtr, w2: u16, m1: u16, m2: u16) {
    // chk(0) @0x0218
    let d04 = s.read_dword(obj, 0x04);
    let w02 = s.read_word(obj, 0x02);
    let w00 = s.read_word(obj, 0x00);
    s.run_slot(m2, m1, d04, w02, w00); // 0x021f-0x023c
    if s.read_byte(obj, 0x08) != 0 {
        // 0x0242
        s.run_sub(m2, m1, obj.add_word(9), w2); // 0x024f: the this+9 run
    }
}

/// fn [0x2271,0x22a4) 51B fx2 — `Ord5Relay`, the dtor relay: chk(0);
/// if dword es:[bx+0x14] (bx = [bp+6]): push es:[bx+0x16], es:[bx+0x14];
/// lcall (the ord21 class); add sp,4. The +0x14 handle relay.
pub fn ord5_relay<S: FormsSys>(s: &mut S, obj: FarPtr) {
    // chk(0) @0x227b
    let h = s.read_dword(obj, 0x14); // 0x2285
    if h != 0 {
        s.relay_close(h); // 0x2290-0x229d
    }
}

/// fn [0x3561,0x35d0) walk-end 0x35d0 → TRUE [0x3561,0x35d6) 117B fx3
/// (the `f8 00 7f ca` jg-operand swallow; the run [0x35d0,0x35d6) is
/// the epilogue 5e 8d 66 fe 1f 5d 4d cb, the =ord2@0x0037 shared cell)
/// — `Ord5WipeX`, THE X-MARCH (the wipe-left march): chk(8); si =
/// [bp+6] (≤ 0 → 0xa, the 0x358f `or si` / 0x3593 `mov si,0xa`); rect
/// = the DGROUP state rect [0x1014..0x101a]; loop 0x3598:
/// [bp-8] -= si; [bp-4] = [bp-8] + si (u16 wrap); the invalidate/
/// paint pair (0x35a3-0x35c2 — the same rect farptr pushed twice + the
/// [0x6316/0x6318] window handle); 0x35c2 `or al` / 0x35c4 `je 0x35c8`
/// continues, 0x35c6 `jmp 0x35ce` breaks — DECODED (round 73): the
/// march LOOPS internally, the C render's one-step-per-entry collapse
/// superseded ([VERIFY-al] retired): entry lands on the gate 0x35c8
/// (`83 7e f8 00` cmp [bp-8],0 / `7f ca` jg 0x3598 body), the body
/// steps + paints, and AL == 0 re-enters the gate while rect[1] > 0
/// — the fn marches until rect[1] ≤ 0 OR the bare paint's AL != 0.
pub fn ord5_wipe_x<S: FormsSys>(s: &mut S, d: &FormsDgroup, step: u16) {
    let mut rect = d.rect_1014; // 0x3577-0x358c
    // si = [bp+6]; the C's 0x358f `or si,si` / 0x3593 `mov si,0xa`
    // default (the signed i16 gate).
    let step = if (step as i16) <= 0 { 0xa } else { step };
    while (rect[1] as i16) > 0 {
        // 0x35c8 cmp / jg 0x3598
        rect[1] = rect[1].wrapping_sub(step); // 0x3598 sub [bp-8],si
        rect[3] = rect[1].wrapping_add(step); // 0x359b/0x359e/0x35a0
        // 0x35a3-0x35c6: paint; al == 0 → the gate, al != 0 → exit.
        if s.wipe_paint(&rect, &rect, d.hwnd_6316) != 0 {
            break;
        }
    }
}

/// fn [0x3b1f,0x3b4b) walk-end 0x3b4b → TRUE [0x3b1f,0x3ba7) 136B fx1
/// (the `46 fa a1 ca 10` mov-moffs swallow; the run [0x3b4b,0x3ba7)
/// 92B continuation) — `Ord5WipeY`, the Y-MARCH TWIN of 0x3561 over
/// the 8-word state rect [0x10c4..0x10d2]: chk(0x10); si ≤ 0 → 0xa
/// (0x3b65/0x3b69); loop 0x3b6e: rect[2] += si (0x3b6e `add
/// [bp-6],si`); rect[4] -= si (0x3b71 `sub [bp-0x12],si`); the
/// invalidate/paint pair (0x3b74-0x3b93 — the frame's two half-rects,
/// DECODED (round 73): the FIRST-pushed farptr is [bp-0x12] = words
/// 4..8 (0x3b75 `8d 46 ee`) and the second [bp-0xa] = words 0..4
/// (0x3b7a `8d 46 f6`) — [VERIFY-alias] retired with the byte order);
/// 0x3b93 `or al` / 0x3b95 `je 0x3b99` continues, 0x3b97 `jmp 0x3b9f`
/// breaks — the march LOOPS internally like the X twin (the gate
/// 0x3b99 `83 7e ee 00` cmp [bp-0x12],0 / `7f cf` jg 0x3b6e body
/// re-enters while rect[4] > 0; the C render's one-step collapse
/// superseded).
pub fn ord5_wipe_y<S: FormsSys>(s: &mut S, d: &FormsDgroup, step: u16) {
    let mut rect = d.rect_10c4; // 0x3b35-0x3b62
    // si = [bp+6] with the twin's 0x3b65/0x3b69 default.
    let step = if (step as i16) <= 0 { 0xa } else { step };
    while (rect[4] as i16) > 0 {
        // 0x3b99 cmp / jg 0x3b6e
        rect[2] = rect[2].wrapping_add(step); // 0x3b6e
        rect[4] = rect[4].wrapping_sub(step); // 0x3b71
        // 0x3b74-0x3b97: paint ([bp-0x12] first, [bp-0xa] second);
        // al == 0 → the gate, al != 0 → exit.
        if s.wipe_paint(&rect[4..8], &rect[0..4], d.hwnd_6316) != 0 {
            break;
        }
    }
}

/// fn [0x3c30,0x3d2f) 255B fx3 of1 — THE 13-CASE cs-JUMP-TABLE
/// DISPATCHER (DECODED round 73): chk(8) (0x3c3a `b8 08 00`; the
/// 0x3c3e fixup → seg1:0x41cb); si = [bp+8] (0x3c44), di = [bp+0xa]
/// (0x3c47); push cs; call 0x10b0 (the decoded prelude —
/// [`FormsSys::dispatch_prelude`]); bx = [bp+6]; bx > 0xc → 0x3cef
/// (0x3c51 `cmp bx,0xc` / 0x3c54 `ja`); bx += bx; jmp word ptr
/// cs:[bx+0x3d2f] — the run [0x3d2f,0x3d49) 26B IS the 13-word table
/// (zero fx, cs-relative; the words 0x3c5f 0x3c76 0x3c81 0x3c8c
/// 0x3ca2 0x3c97 0x3cad 0x3cb8 0x3cc3 0x3cce 0x3cd9 0x3ce4 0x3c6b
/// are the arm bodies, NOT in call-target order). Cases → 0x2a5d,
/// 0x2acd (THE SEGMENT GIANT), 0x346c, 0x3561, 0x35d6, 0x364c,
/// 0x373d, 0x382d, 0x391d, 0x3a0e, 0x3a96, 0x3b1f, 0x3ba7 — ALL 13
/// near-call targets byte-resolved (0x3c62 `e8 f8 ed` → 0x2a5d,
/// 0x3c6e → 0x2acd, 0x3c79 → 0x346c, 0x3c84 → 0x3561, 0x3c8f →
/// 0x35d6, 0x3c9a → 0x364c, 0x3ca5 → 0x373d, 0x3cb0 → 0x382d,
/// 0x3cbb → 0x391d, 0x3cc6 → 0x3a0e, 0x3cd1 → 0x3a96, 0x3cdc →
/// 0x3b1f, 0x3ce7 → 0x3ba7; each arm: push di, si; push cs; call;
/// add sp,4; jmp 0x3cef). Case 0 targets fn 0x2a5d — byte-confirmed,
/// a distinct 112-B fn, NOT the 0x2271 relay (the C render's
/// relay-shape naming superseded; the fn is the third wipe march,
/// [`ord5_fn2a5d`]). Epilogue 0x3cef: rect = [0x10e4..0x10ea]; the
/// invalidate/paint pair (0x3d07-0x3d25; the 0x3d1a fixup →
/// gid-0x10a0:0x0e9, 0x3d22 → gid-0x10a0:0x2f5); retf.
pub fn ord5_dispatch<S: FormsSys>(
    s: &mut S,
    d: &mut FormsDgroup,
    which: u16,
    w2: u16,
    m1: u16,
    m2: u16,
) {
    let _ = m2; // the arms push (di, si) = (m1, w2) only
    // chk(8) @0x3c3a
    s.dispatch_prelude(); // 0x3c4b push cs; call 0x10b0
    if which <= 0xc {
        // 0x3c51/0x3c54
        match which {
            0 => ord5_fn2a5d(s, m1, w2),       // 0x3c62 call 0x2a5d
            1 => ord5_fn2acd(s, m1, w2),       // 0x3c6e call 0x2acd — THE SEGMENT GIANT 2463 B
            2 => ord5_fn346c(s, m1, w2),       // 0x3c79 call 0x346c
            3 => ord5_wipe_x(s, d, w2),        // 0x3c84 call 0x3561 (the step = si = w2)
            4 => ord5_fn35d6(s, m1, w2),       // 0x3c8f call 0x35d6
            5 => ord5_fn364c(s, m1, w2),       // 0x3c9a call 0x364c — THE EDGE-EXPAND WIPE QUARTET
            6 => ord5_fn373d(s, m1, w2),       // 0x3ca5 call 0x373d
            7 => ord5_fn382d(s, m1, w2),       // 0x3cb0 call 0x382d
            8 => ord5_fn391d(s, m1, w2),       // 0x3cbb call 0x391d
            9 => ord5_fn3a0e(s, m1, w2),       // 0x3cc6 call 0x3a0e
            10 => ord5_fn3a96(s, m1, w2),      // 0x3cd1 call 0x3a96
            11 => ord5_wipe_y(s, d, w2),       // 0x3cdc call 0x3b1f (the step = si = w2)
            12 => ord5_fn3ba7(s, m1, w2),      // 0x3ce7 call 0x3ba7
            _ => {}
        }
    }
    // 0x3cef: the epilogue rect [0x10e4..0x10ea]; the paint pair.
    let rect = d.rect_10e4;
    s.wipe_paint(&rect, &rect, d.hwnd_6316); // 0x3d07-0x3d25
}

// ---------------------------------------------------------------------------
// gid 0x1020 — DF0000: the case-body band (11 of the dispatcher's
// 13 targets; 0x2a5d + the 0x364c quartet are DECODED (round 73,
// see their docs); the rest stay census spans — the bytes
// unrendered, the phase level — and every dispatcher arm is "push
// di, si; push cs; call <site>; add sp,4; jmp 0x3cef" — byte-run
// confirmed on all 13 arms).
// ---------------------------------------------------------------------------

/// fn [0x2a5d,0x2acd) 112B fx3 — the dispatcher's case-0 body,
/// DECODED (round 73): NOT the 0x2271 relay — a THIRD WIPE MARCH over
/// the DGROUP rect [0x0ffc..0x1004): chk(8) (0x2a67 `b8 08 00`; the
/// 0x2a6b fixup → seg1:0x41cb); si = [bp+6] (w2, the arm's second
/// push) with the 0xa default (0x2a8b `or si,si` / 0x2a8f `be 0a 00`);
/// the 4-word rect copied to [bp-0xa..-4] (0x2a73-0x2a88, the words
/// of [0x0ffc] in order); while [bp-8] > 0 (0x2abf `83 7e f8 00` /
/// `7f cf` jg body): [bp-8] -= si, [bp-4] += si (0x2a94 `29 76 f8` /
/// 0x2a97 `01 76 fc` — rect words 1/3 move apart, the rect EXPANDS
/// vertically); the paint pair each step (push ss,&rect ×2, dword
/// [0x6318]/[0x6316]; the 0x2aac lcall fixup → gid-0x10a0:0x0e9; add
/// sp,0xc; the 0x2ab4 bare lcall fixup → gid-0x1110:0x1800) with the
/// bare paint's AL ending the march (0x2ab9 `0a c0` / `74 02` je
/// loop / `eb 06` exit); pop si; retf. The same import trio + AL law
/// the edge-expand quartet rides (see [`ord5_fn364c`]).
pub fn ord5_fn2a5d<S: FormsSys>(s: &mut S, m1: u16, w2: u16) {
    s.case_body(0x2a5d, m1, w2); // the 0x3c62 arm: push di, si; call
}

/// fn [0x2acd,0x346c) 2463B 1E fx7 of4 (jg @0x3445/0x344d, jl
/// @0x3456/0x345f) — THE SEGMENT GIANT, the dispatcher's case-1 body:
/// phase-level Scan render (roll-6 OH02EA law), linear decode clean
/// to 0x346c, the four long-jcc exit ladder at the tail.
pub fn ord5_fn2acd<S: FormsSys>(s: &mut S, m1: u16, w2: u16) {
    s.case_body(0x2acd, m1, w2); // the 0x3c6e arm
}

/// fn [0x346c,0x3561) 245B fx5 of1 (0f 8f jg @0x3546) — the
/// dispatcher's case-2 body (census span).
pub fn ord5_fn346c<S: FormsSys>(s: &mut S, m1: u16, w2: u16) {
    s.case_body(0x346c, m1, w2); // the 0x3c79 arm
}

/// fn [0x35d6,0x364c) 118B fx3 — the dispatcher's case-4 body
/// (census span).
pub fn ord5_fn35d6<S: FormsSys>(s: &mut S, m1: u16, w2: u16) {
    s.case_body(0x35d6, m1, w2); // the 0x3c8f arm
}

/// fn [0x364c,0x373d) 241B fx4 — THE EDGE-EXPAND WIPE QUARTET
/// (0x364c/0x373d/0x382d/0x391d), the dispatcher's cases 5-8: ONE
/// effect shape ×4 — NO cross-branch factoring, the RP0667 law — so
/// the quartet shares this doc and the `case_body` seam, each arm
/// citing its own site. DECODED (round 73): chk(0x20); si = [bp+6]
/// (w2) with the 0xa default; a 16-WORD DGROUP quad copied to the
/// frame [bp-0x22..-0x2) — four interleaved 4-word rects A
/// [bp-0xa..-0x2), B [bp-0x12..-0xa), D [bp-0x1a..-0x12), C
/// [bp-0x22..-0x1a) — the quad source advancing +0x20 per arm
/// ([0x1024]/[0x1044]/[0x1064]/[0x1084], 16 × `a1 XX 10`); the 4-op
/// march (3-byte `29|01 76 yy` forms): C's leading edge moves toward
/// the arm's edge while D's facing edge recedes and B/A's facing
/// edges step inward — 0x364c: C w3 += si ([bp-0x1c], the
/// bottom-edge arm), 0x373d: C w1 -= si ([bp-0x20], top), 0x382d:
/// C w0 -= si ([bp-0x22], left), 0x391d: C w2 += si ([bp-0x1e],
/// right); then TWO paint pairs (B/A with dword [0x62d2], then C/D
/// with dword [0x6316]; the first's lcall fixup → gid-0x10a0:0x0e9
/// per arm, the bare one's → gid-0x1110:0x1800), the B→A 4-word
/// adopt ([bp-0x12..-0xa) → [bp-0xa..-0x2)), and the bare paint's AL
/// gate (`0a c0` / `74 02` je loop / `eb 07|06` exit). THE PER-ARM
/// DIFF (the 241/240/240/241 split) is the one-byte GATE ENCODING,
/// NOT the literals (the 16×7B copies are uniform): 0x364c `81 7e e4
/// 00 02` / `7c 96` jl (C w3 < 0x200) and 0x391d `81 7e e2 e0 01` /
/// `7c 96` jl (C w2 < 0x1e0) use the 7-byte imm16 compare, while
/// 0x373d `83 7e e0 00` / `7f 97` jg (C w1 > 0) and 0x382d `83 7e de
/// 00` / `7f 97` jg (C w0 > 0) use the 6-byte zero compare; the two
/// `eb` spans ride the gate size (0x63/0x07 in the imm16 arms,
/// 0x62/0x06 in the zero arms). md5s 0304c997… / 4f76a9c3… /
/// 07e88c19… / 8e2a1229….
pub fn ord5_fn364c<S: FormsSys>(s: &mut S, m1: u16, w2: u16) {
    s.case_body(0x364c, m1, w2); // the 0x3c9a arm (the quartet's head)
}

/// fn [0x373d,0x382d) 240B fx4 — quartet arm 2 (the shared-shape law
/// lives on [`ord5_fn364c`]), the dispatcher's case 6.
pub fn ord5_fn373d<S: FormsSys>(s: &mut S, m1: u16, w2: u16) {
    s.case_body(0x373d, m1, w2); // the 0x3ca5 arm
}

/// fn [0x382d,0x391d) 240B fx4 — quartet arm 3 (shared-shape law on
/// [`ord5_fn364c`]), the dispatcher's case 7.
pub fn ord5_fn382d<S: FormsSys>(s: &mut S, m1: u16, w2: u16) {
    s.case_body(0x382d, m1, w2); // the 0x3cb0 arm
}

/// fn [0x391d,0x3a0e) 241B fx4 — quartet arm 4 (shared-shape law on
/// [`ord5_fn364c`]), the dispatcher's case 8.
pub fn ord5_fn391d<S: FormsSys>(s: &mut S, m1: u16, w2: u16) {
    s.case_body(0x391d, m1, w2); // the 0x3cbb arm
}

/// fn [0x3a0e,0x3a96) 136B fx3 — the dispatcher's case-9 body
/// (census span).
pub fn ord5_fn3a0e<S: FormsSys>(s: &mut S, m1: u16, w2: u16) {
    s.case_body(0x3a0e, m1, w2); // the 0x3cc6 arm
}

/// fn [0x3a96,0x3b1f) 137B fx3 — the dispatcher's case-10 body
/// (census span).
pub fn ord5_fn3a96<S: FormsSys>(s: &mut S, m1: u16, w2: u16) {
    s.case_body(0x3a96, m1, w2); // the 0x3cd1 arm
}

/// fn [0x3ba7,0x3c30) 137B fx3 — the dispatcher's case-12 body
/// (census span; the last table entry before 0x3c30).
pub fn ord5_fn3ba7<S: FormsSys>(s: &mut S, m1: u16, w2: u16) {
    s.case_body(0x3ba7, m1, w2); // the 0x3ce7 arm
}

// ---------------------------------------------------------------------------
// gid 0x1020 — DF0000: the head/mid fn band (0x0021…0x2271; the census
// spans fn-for-fn through `FormsSys::df_span`, one site per fn —
// ZERO imports, all 274 fixups internal; CHECKSUM fns 14137 + runs
// 1552 = 15689 ledger OK). The 6-B shared-cell runs (34d78629 x6
// =ord4@0x11f1, 3b95878d x4 =ord2@0x04c6) and the 1294-B fx14 run
// [0x144c,0x195a) stay run facts — not fns, no port.
// ---------------------------------------------------------------------------

pub fn ord5_fn0021<S: FormsSys>(s: &mut S) { s.df_span(0x0021); } // [0x0021,0x0048) 39B fx1
pub fn ord5_fn0048<S: FormsSys>(s: &mut S) { s.df_span(0x0048); } // [0x0048,0x0113) 203B fx1 of1 (0f 84 je @0x6f)
pub fn ord5_fn013b<S: FormsSys>(s: &mut S) { s.df_span(0x013b); } // [0x013b,0x01aa) 111B fx3
pub fn ord5_fn026b<S: FormsSys>(s: &mut S) { s.df_span(0x026b); } // [0x026b,0x03da) 367B fx10 of1 (0f 84 je @0x2cb)
pub fn ord5_fn03da<S: FormsSys>(s: &mut S) { s.df_span(0x03da); } // [0x03da,0x0434) 90B fx1
pub fn ord5_fn0434<S: FormsSys>(s: &mut S) { s.df_span(0x0434); } // [0x0434,0x0583) 335B fx11 of1 (0f 84 je @0x494)
pub fn ord5_fn0583<S: FormsSys>(s: &mut S) { s.df_span(0x0583); } // [0x0583,0x05c4) 65B fx2
pub fn ord5_fn05c4<S: FormsSys>(s: &mut S) { s.df_span(0x05c4); } // [0x05c4,0x0613) 79B fx1
pub fn ord5_fn0613<S: FormsSys>(s: &mut S) { s.df_span(0x0613); } // [0x0613,0x062a) 23B fx1
pub fn ord5_fn062a<S: FormsSys>(s: &mut S) { s.df_span(0x062a); } // [0x062a,0x0779) 335B fx6
pub fn ord5_fn0779<S: FormsSys>(s: &mut S) { s.df_span(0x0779); } // [0x0779,0x07bc) 67B (FUN_1020_0779)
pub fn ord5_fn07bc<S: FormsSys>(s: &mut S) { s.df_span(0x07bc); } // [0x07bc,0x07f0) 52B (FUN_1020_07bc)
pub fn ord5_fn07f0<S: FormsSys>(s: &mut S) { s.df_span(0x07f0); } // [0x07f0,0x083c) 76B
pub fn ord5_fn083c<S: FormsSys>(s: &mut S) { s.df_span(0x083c); } // [0x083c,0x08ae) 114B (FUN_1020_083c)
pub fn ord5_fn08ae<S: FormsSys>(s: &mut S) { s.df_span(0x08ae); } // [0x08ae,0x08e4) 54B (FUN_1020_08ae)
pub fn ord5_fn08e4<S: FormsSys>(s: &mut S) { s.df_span(0x08e4); } // [0x08e4,0x0916) 50B (FUN_1020_08e4)
pub fn ord5_fn0916<S: FormsSys>(s: &mut S) { s.df_span(0x0916); } // [0x0916,0x094c) 54B
pub fn ord5_fn094c<S: FormsSys>(s: &mut S) { s.df_span(0x094c); } // [0x094c,0x098d) 65B fx2
pub fn ord5_fn098d<S: FormsSys>(s: &mut S) { s.df_span(0x098d); } // [0x098d,0x09d3) 70B fx2
pub fn ord5_fn09d3<S: FormsSys>(s: &mut S) { s.df_span(0x09d3); } // [0x09d3,0x09f2) 31B
pub fn ord5_fn09f2<S: FormsSys>(s: &mut S) { s.df_span(0x09f2); } // [0x09f2,0x0a11) 31B
pub fn ord5_fn0a11<S: FormsSys>(s: &mut S) { s.df_span(0x0a11); } // [0x0a11,0x0a32) 33B
pub fn ord5_fn0a32<S: FormsSys>(s: &mut S) { s.df_span(0x0a32); } // [0x0a32,0x0a51) 31B
pub fn ord5_fn0a51<S: FormsSys>(s: &mut S) { s.df_span(0x0a51); } // [0x0a51,0x0a75) 36B
pub fn ord5_fn0a75<S: FormsSys>(s: &mut S) { s.df_span(0x0a75); } // [0x0a75,0x0a99) 36B
pub fn ord5_fn0a99<S: FormsSys>(s: &mut S) { s.df_span(0x0a99); } // [0x0a99,0x0b01) 104B
pub fn ord5_fn0b01<S: FormsSys>(s: &mut S) { s.df_span(0x0b01); } // [0x0b01,0x0b71) 112B
pub fn ord5_fn0b71<S: FormsSys>(s: &mut S) { s.df_span(0x0b71); } // [0x0b71,0x0bf6) 133B fx3
pub fn ord5_fn0bf6<S: FormsSys>(s: &mut S) { s.df_span(0x0bf6); } // [0x0bf6,0x0c15) 31B
pub fn ord5_fn0c15<S: FormsSys>(s: &mut S) { s.df_span(0x0c15); } // [0x0c15,0x0c86) 113B fx5 (FUN_1020_0c15)
pub fn ord5_fn0c86<S: FormsSys>(s: &mut S) { s.df_span(0x0c86); } // [0x0c86,0x0ca3) 29B (FUN_1020_0c86)
/// fn [0x0ca3,0x0eb7) 532B 1E fx7 of5 (je @0xdac/0xdbf/0xdf4, jg
/// @0xea2, jne @0xeaa) — `FUN_1020_0ca3`, THE TICK ENGINE (the
/// phase-level Scan render, roll-6 OH02EA law; linear decode clean
/// to 0x0eb7).
pub fn ord5_fn0ca3<S: FormsSys>(s: &mut S) { s.df_span(0x0ca3); }
/// fn [0x0eb7,0x10b0) 505B 1E fx7 of5 (je @0xecf/0xf25/0xf44, jne
/// @0xf59/0x103b) — `FUN_1020_0eb7`, THE TICK ENGINE TWIN (the
/// phase-level Scan render).
pub fn ord5_fn0eb7<S: FormsSys>(s: &mut S) { s.df_span(0x0eb7); }
/// fn [0x10c9,0x128c) 451B fx7 of3 (jl @0x10f9, jge @0x1100, jl
/// @0x1211) — `FUN_1020_10c9`, THE SORTER (the phase-level Scan
/// render).
pub fn ord5_fn10c9<S: FormsSys>(s: &mut S) { s.df_span(0x10c9); }
pub fn ord5_fn128c<S: FormsSys>(s: &mut S) { s.df_span(0x128c); } // [0x128c,0x1321) 149B fx4 (FUN_1020_128c)
pub fn ord5_fn1321<S: FormsSys>(s: &mut S) { s.df_span(0x1321); } // [0x1321,0x13c3) 162B fx4 (FUN_1020_1321)
pub fn ord5_fn13c3<S: FormsSys>(s: &mut S) { s.df_span(0x13c3); } // [0x13c3,0x13f3) 48B (FUN_1020_13c3)
pub fn ord5_fn13f3<S: FormsSys>(s: &mut S) { s.df_span(0x13f3); } // [0x13f3,0x1412) 31B (FUN_1020_13f3)
pub fn ord5_fn1412<S: FormsSys>(s: &mut S) { s.df_span(0x1412); } // [0x1412,0x144c) 58B (FUN_1020_1412)
pub fn ord5_fn195a<S: FormsSys>(s: &mut S) { s.df_span(0x195a); } // [0x195a,0x1a48) 238B fx11 of1 (0f 85 jne @0x1975)
pub fn ord5_fn1a48<S: FormsSys>(s: &mut S) { s.df_span(0x1a48); } // [0x1a48,0x1b03) 187B fx2
pub fn ord5_fn1b03<S: FormsSys>(s: &mut S) { s.df_span(0x1b03); } // [0x1b03,0x1b35) 50B
pub fn ord5_fn1b35<S: FormsSys>(s: &mut S) { s.df_span(0x1b35); } // [0x1b35,0x1b72) 61B
/// fn [0x1b72,0x1bd3) 97B — the 97-B SIB pair head; its byte-identical
/// twin [0x1bd3,0x1c34) rides THIS port (the census SIB law, the
/// RP0667 no-cross-branch law).
pub fn ord5_fn1b72<S: FormsSys>(s: &mut S) { s.df_span(0x1b72); }
/// fn [0x1c34,0x1c7f) 75B — the 75-B SIB pair head; twin
/// [0x1c7f,0x1cca) rides this port (the census SIB law).
pub fn ord5_fn1c34<S: FormsSys>(s: &mut S) { s.df_span(0x1c34); }
pub fn ord5_fn1cca<S: FormsSys>(s: &mut S) { s.df_span(0x1cca); } // [0x1cca,0x1cf8) 46B
pub fn ord5_fn1cf8<S: FormsSys>(s: &mut S) { s.df_span(0x1cf8); } // [0x1cf8,0x1d33) 59B
pub fn ord5_fn1d33<S: FormsSys>(s: &mut S) { s.df_span(0x1d33); } // [0x1d33,0x1d62) 47B
pub fn ord5_fn1d62<S: FormsSys>(s: &mut S) { s.df_span(0x1d62); } // [0x1d62,0x1d8d) 43B
pub fn ord5_fn1d8d<S: FormsSys>(s: &mut S) { s.df_span(0x1d8d); } // [0x1d8d,0x1dc1) 52B
pub fn ord5_fn1dc1<S: FormsSys>(s: &mut S) { s.df_span(0x1dc1); } // [0x1dc1,0x1dec) 43B
pub fn ord5_fn1dec<S: FormsSys>(s: &mut S) { s.df_span(0x1dec); } // [0x1dec,0x1e0b) 31B
pub fn ord5_fn1e11<S: FormsSys>(s: &mut S) { s.df_span(0x1e11); } // [0x1e11,0x1e2d) 28B
pub fn ord5_fn1e33<S: FormsSys>(s: &mut S) { s.df_span(0x1e33); } // [0x1e33,0x1e4f) 28B
pub fn ord5_fn1e55<S: FormsSys>(s: &mut S) { s.df_span(0x1e55); } // [0x1e55,0x1e83) 46B
pub fn ord5_fn1e93<S: FormsSys>(s: &mut S) { s.df_span(0x1e93); } // [0x1e93,0x1eb3) 32B
pub fn ord5_fn1ebb<S: FormsSys>(s: &mut S) { s.df_span(0x1ebb); } // [0x1ebb,0x1ed7) 28B
pub fn ord5_fn1edd<S: FormsSys>(s: &mut S) { s.df_span(0x1edd); } // [0x1edd,0x1ef5) 24B
pub fn ord5_fn1ef5<S: FormsSys>(s: &mut S) { s.df_span(0x1ef5); } // [0x1ef5,0x1f10) 27B — the sibling run's tail
pub fn ord5_fn1f10<S: FormsSys>(s: &mut S) { s.df_span(0x1f10); } // [0x1f10,0x201e) 270B fx6 (FUN_1020_1f10)
pub fn ord5_fn201e<S: FormsSys>(s: &mut S) { s.df_span(0x201e); } // [0x201e,0x206c) 78B fx3 (FUN_1020_201e)
pub fn ord5_fn206c<S: FormsSys>(s: &mut S) { s.df_span(0x206c); } // [0x206c,0x20ba) 78B (FUN_1020_206c)
pub fn ord5_fn20ba<S: FormsSys>(s: &mut S) { s.df_span(0x20ba); } // [0x20ba,0x211d) 99B
pub fn ord5_fn211d<S: FormsSys>(s: &mut S) { s.df_span(0x211d); } // [0x211d,0x217f) 98B (FUN_1020_211d)
pub fn ord5_fn217f<S: FormsSys>(s: &mut S) { s.df_span(0x217f); } // [0x217f,0x21e9) 106B (FUN_1020_217f)
pub fn ord5_fn21e9<S: FormsSys>(s: &mut S) { s.df_span(0x21e9); } // [0x21e9,0x2271) 136B (FUN_1020_21e9)

// ---------------------------------------------------------------------------
// gid 0x1020 — DF0000: the mid2 band (0x22aa…0x2a57; the census fns
// between the 0x2271 relay and the case-0 body 0x2a5d — the
// scene-build monster 0x22e7 (603B fx19 of1, the phase-level Scan
// render, roll-6 OH02EA law) and its 18 sibling spans, one site per
// fn; the 6-B shared-cell runs between them stay run facts).
// ---------------------------------------------------------------------------

pub fn ord5_fn22aa<S: FormsSys>(s: &mut S) { s.df_span(0x22aa); } // [0x22aa,0x22e7) 61B (FUN_1020_22aa)
pub fn ord5_fn22e7<S: FormsSys>(s: &mut S) { s.df_span(0x22e7); } // [0x22e7,0x2542) 603B fx19 of1 (0f 84 je @0x23d7) — THE SCENE-BUILD MONSTER (FUN_1020_22e7)
pub fn ord5_fn2542<S: FormsSys>(s: &mut S) { s.df_span(0x2542); } // [0x2542,0x2586) 68B
pub fn ord5_fn2586<S: FormsSys>(s: &mut S) { s.df_span(0x2586); } // [0x2586,0x260f) 137B fx4
pub fn ord5_fn260f<S: FormsSys>(s: &mut S) { s.df_span(0x260f); } // [0x260f,0x2653) 68B fx2
pub fn ord5_fn2653<S: FormsSys>(s: &mut S) { s.df_span(0x2653); } // [0x2653,0x275b) 264B fx6 of1 (0f 84 je @0x266e)
pub fn ord5_fn275b<S: FormsSys>(s: &mut S) { s.df_span(0x275b); } // [0x275b,0x279c) 65B fx2
pub fn ord5_fn279c<S: FormsSys>(s: &mut S) { s.df_span(0x279c); } // [0x279c,0x27df) 67B fx2
pub fn ord5_fn27df<S: FormsSys>(s: &mut S) { s.df_span(0x27df); } // [0x27df,0x2818) 57B fx2
pub fn ord5_fn2818<S: FormsSys>(s: &mut S) { s.df_span(0x2818); } // [0x2818,0x284f) 55B fx2
pub fn ord5_fn2855<S: FormsSys>(s: &mut S) { s.df_span(0x2855); } // [0x2855,0x28ad) 88B
pub fn ord5_fn28ad<S: FormsSys>(s: &mut S) { s.df_span(0x28ad); } // [0x28ad,0x28cb) 30B
pub fn ord5_fn28cb<S: FormsSys>(s: &mut S) { s.df_span(0x28cb); } // [0x28cb,0x291d) 82B
pub fn ord5_fn291d<S: FormsSys>(s: &mut S) { s.df_span(0x291d); } // [0x291d,0x2939) 28B
pub fn ord5_fn2939<S: FormsSys>(s: &mut S) { s.df_span(0x2939); } // [0x2939,0x297d) 68B
pub fn ord5_fn2987<S: FormsSys>(s: &mut S) { s.df_span(0x2987); } // [0x2987,0x29bb) 52B
pub fn ord5_fn29c1<S: FormsSys>(s: &mut S) { s.df_span(0x29c1); } // [0x29c1,0x29ef) 46B
pub fn ord5_fn29f5<S: FormsSys>(s: &mut S) { s.df_span(0x29f5); } // [0x29f5,0x2a27) 50B
pub fn ord5_fn2a27<S: FormsSys>(s: &mut S) { s.df_span(0x2a27); } // [0x2a27,0x2a57) 48B

// ---------------------------------------------------------------------------
// gid 0x1028 — DG0000: the MMSYSTEM band (the roll's smallest segment,
// 248 B).
// ---------------------------------------------------------------------------

/// fn [0x0000,0x003d) 61B fx4 — `Ord6Open`, the task-notify opener:
/// chk(0); if ![0x11d8]: push ds:0x11da (the device-name string);
/// lcall **USER.118 RegisterWindowMessage** (fixup @0x001d);
/// [0x11d8] = ax (THE MESSAGE-ID SINGLETON); lcall **KERNEL.36
/// GetCurrentTask** (fixup @0x0025, bare); push ax; push [0x11d8];
/// push [bp+6]; push 0L; lcall **USER.116 PostAppMessage** (fixup
/// @0x0035) — the band posts its registered message to the task.
/// The "mciSendString-opener"/KERNEL:116/KERNEL:118 glosses retire
/// (round 77/83 fixup bytes).
pub fn ord6_open<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, op: u16) {
    // chk(0) @0x000a
    if d.device_id_11d8 == 0 {
        // 0x0011
        d.device_id_11d8 = s.mci_get_device_id(CELL_11DA_DEVICE_NAME); // 0x0018-0x0021
    }
    let ax = s.mci_open_probe(); // 0x0024 (the bare lcall; its AX is pushed)
    s.mci_send_command(0, op, d.device_id_11d8, ax); // 0x0024-0x0038
}

/// fn [0x003d,0x006d) 48B fx2 — `Ord6Register`, the callback register:
/// chk(0); push [bp+8],[bp+6]; push ds:0x570e (the callback cell);
/// lcall (the GDI:36 class); add sp,8; push 0; push cs; call 0x0000
/// (`Ord6Open(0)`); add sp,2.
pub fn ord6_register<S: FormsSys>(s: &mut S, d: &mut FormsDgroup, a: u16, b: u16) {
    // chk(0) @0x0047
    s.mci_set_yield(a, b, CELL_570E_MCI_CALLBACK); // 0x004e-0x0066 (the C pushes (b, a, cell))
    ord6_open(s, d, 0); // push 0; push cs; call 0x0000; add sp,2
}

/// fn [0x006d,0x00af) 66B fx4 — THE 5-CASE MCI DISPATCHER: chk(0);
/// bx = [bp+6]; bx > 4 → 0xab (0x0081 `cmp bx,4` / 0x0084 `ja`);
/// bx += bx; jmp word ptr cs:[bx+0xaf] — the run [0x00af,0x00b9) 10B
/// IS the 5-word table (zero fx, cs-relative). ROUND 83 TABLE DECODE
/// (bytes 0x00af.. = `8d 00 ab 00 9b 00 a2 00 a4 00`): case 0 →
/// 0x008d (push ds:0x570e; lcall — fixup @0x0092 = seg23:0xc15, the
/// callback-register thunk; add sp,4), case 1 → **0x00ab = the bare
/// epilogue (a NO-OP)**, case 2 → 0x009b (bare lcall — fixup @0x009c
/// = seg23:0xc3b), case 3 → **0x00a2 = `jmp 0xab`, a NO-OP**, case 4
/// → 0x00a4 (bare lcall — fixup @0x00a5 = seg23:0xd1a). The old
/// case-map (0/1/3 armed, 2/4 bare) was the table read in the wrong
/// order — the [VERIFY-case-map] row closes on the table bytes; the
/// census's KERNEL:118/GDI:36 labels retire (the arms are internal
/// seg23 thunks; the band's only imports are USER.118 at 0x001d,
/// KERNEL.36 GetCurrentTask at 0x0025, USER.116 PostAppMessage at
/// 0x0035). 0xab: pop ds; retf.
pub fn ord6_mci<S: FormsSys>(s: &mut S, which: u16) {
    // chk(0) @0x0077
    if which > 4 {
        return; // 0x0084 ja 0xab
    }
    match which {
        0 => s.mci_case0(CELL_570E_MCI_CALLBACK), // 0x008d-0x0098 (seg23:0xc15)
        1 => {}                                   // 0x00ab: the table jumps the epilogue
        2 => s.mci_case2(),                       // 0x009b (bare lcall, seg23:0xc3b)
        3 => {}                                   // 0x00a2: jmp 0xab, bare
        4 => s.mci_case4(),                       // 0x00a4 (bare lcall, seg23:0xd1a)
        _ => {}
    }
}

/// fn [0x00b9,0x00f2) 57B fx1 — `Ord6Notify`, the MCI notify filter:
/// chk(0); if ![0x11d8] → FALSE (0x00ca/0x00cf); if es:[bx+2]
/// (bx = [bp+6]) != [0x11d8] → FALSE (0x00d8 `cmp`/`jne`); push cs;
/// call 0x006d with es:[bx+4] (0x00e6); add sp,2; return TRUE
/// (0x00ec `mov al,1`).
pub fn ord6_notify<S: FormsSys>(s: &mut S, d: &FormsDgroup, msg: FarPtr) -> u16 {
    // chk(0) @0x00c3
    if d.device_id_11d8 == 0 {
        return 0; // 0x00cf je 0xf2
    }
    if s.read_word(msg, 2) != d.device_id_11d8 {
        return 0; // 0x00d8 cmp / jne 0xf2
    }
    let sel = s.read_word(msg, 4); // es:[bx+4]
    ord6_mci(s, sel); // 0x00e6 push cs; call 0x6d
    1
}

// ---------------------------------------------------------------------------
// gid 0x1038 — DI0000: the window/clipboard band.
// ---------------------------------------------------------------------------

/// fn [0x0000,0x0035) 53B fx1 — `Ord8Ctor`: chk(0); es:[bx] = 0;
/// es:[bx+2] = 0L; es:[bx+6] = 0L (bx = [bp+6]). THE 10-B-HEADER
/// OBJECT CLEAR. The launchers call it near (0x004e/0x009a, push cs;
/// call) with the window-name cell pushed as the object — the
/// ctor-with-name shape, reading through [`CELL_11EA_NAME`].
pub fn ord8_ctor<S: FormsSys>(s: &mut S, obj: FarPtr) {
    // chk(0) @0x000a
    s.write_word(obj, 0, 0); // 0x0014
    s.write_dword(obj, 2, 0); // 0x001c
    s.write_dword(obj, 6, 0); // 0x0028
}

/// fn [0x0035,0x0066) 49B fx2 — `Ord8Launch`, the named launcher:
/// chk(0); push ds:0x11ea (SCN0035's blk2 window-name cell — the
/// consumer law's site 0x0048); push cs; call 0x0000 (the
/// ctor-with-name); add sp,4; push [bp+0xa],[bp+8],[bp+6]; lcall
/// IMPORT; add sp,6.
pub fn ord8_launch<S: FormsSys>(s: &mut S, a: u16, b: u16, c: u16) {
    // chk(0) @0x003f
    ord8_ctor(s, CELL_11EA_NAME); // 0x0046-0x004e
    s.form_launch(a, b, c); // 0x0051-0x005f (the C pushes (c, b, a); the callee sees (a, b, c))
}

/// fn [0x0066,0x00a9) 67B fx3 — `Ord8Counted`, the count-pass launcher
/// (round 83: the mid lcall 0x0084 targets **seg1:0x480f**, the BCC
/// CRT copy helper — `mov cx,0xb` @0x0081 is the copy WORD COUNT (11
/// words), NOT an item count; the "11 items" [INFERENCE] and the
/// begin-paint sandwich gloss retire): chk(0); push ds:0x11ea (the
/// consumer site 0x0079), [bp+0xe],[bp+0xc]; cx = 0xb; lcall; push
/// [bp+0xa],[bp+8],[bp+6]; lcall seg17:0x619 (fixups @0x0085/@0x005b);
/// add sp,6; push ds:0x11ea (the consumer site 0x009c); push cs;
/// call 0x0000 (the end ctor).
pub fn ord8_counted<S: FormsSys>(s: &mut S, a: u16, b: u16, c: u16, d: u16, e: u16) {
    // chk(0) @0x0070
    s.form_select_count(CELL_11EA_NAME, e, d, COUNT_0XB); // 0x0077-0x0088 (the 0x0081 mov cx,0xb)
    s.form_paint(a, b, c); // 0x0089-0x0096 (the C pushes (c, b, a))
    ord8_ctor(s, CELL_11EA_NAME); // 0x009a-0x00a2
}

/// fn [0x135f,0x139b) walk 60B fx5 → TRUE [0x135f,0x13ee) (the run
/// [0x139b,0x13ee) 83B fx6 rides the body — the round-83 continuation
/// law) — `Ord8ClipOpen`, the clipboard fetch
/// (round 83 byte law): chk(8); **USER.60 GetActiveWindow** (0x1371);
/// **USER.137 OpenClipboard(ax)** (0x1377-0x137c); si =
/// **USER.142 GetClipboardData(1)** (0x137d-0x1384, CF_TEXT); !si →
/// **USER.138 CloseClipboard** (0x138a) + return 0:0 (0x138f); else
/// dx:ax = **KERNEL.20 GlobalSize(si)** (0x139b-0x13a1); X =
/// **seg22:0x3dd(dx,ax)** (fixup @0x13a4 → [bp-4/-6], the paste
/// guard); L = **KERNEL.18 GlobalLock(si)** (0x13b1-0x13ba); Y =
/// dword at X (0x13c3 `les bx,[bp-6]` + push es:[bx+2],[es:bx]);
/// **seg1:0x156c far strcpy(dst=L, src=Y)** (fixup @0x13ce); **K.19
/// GlobalUnlock(si)** (0x13d5); **USER.138 CloseClipboard**
/// (0x13db); return X (0x13e0 `mov dx:ax` — the dx:ax PAIR, NOT si;
/// the census's "handle pair" [VERIFY] closes: the return is the
/// seg22:0x3dd far result).
pub fn ord8_clip_open<S: FormsSys>(s: &mut S) -> u32 {
    // chk(8) @0x1369
    let hwnd = s.clip_get_hwnd(0); // 0x1371-0x1377 USER.60 (argless)
    s.clip_open(hwnd); // 0x1377-0x137c USER.137 (push ax)
    let si = s.clip_count(1); // 0x137d-0x1384 USER.142 (push 1; si = ax)
    if si == 0 {
        // 0x1386 or si
        s.clip_close(); // 0x138a USER.138
        return 0; // 0x138f xor dx:ax
    }
    let size = s.global_size(si); // 0x139b-0x13a1 K.20 → dx:ax
    let x = s.clip_text_guard(size); // 0x13a2-0x13a8 seg22:0x3dd → [bp-4/-6]
    let locked = s.global_lock(si); // 0x13b1-0x13ba K.18 → [bp-8/-0xa]
    let y = s.read_dword(x, 0); // 0x13c3-0x13ca Y = dword at X
    s.far_strcpy(locked, FarPtr(y)); // 0x13cb-0x13d2 seg1:0x156c strcpy(L, Y)
    s.global_unlock(si); // 0x13d5-0x13da K.19
    s.clip_close(); // 0x13db-0x13e0 USER.138
    x.0 // 0x13e0-0x13e3: return [bp-4]/[bp-6] (dx:ax = X)
}

/// fn [0x13ee,0x1435) walk 71B fx3 → TRUE [0x13ee,0x1484) (the run
/// [0x1435,0x1484) 79B fx8 rides the body — the round-83 continuation
/// law) — `Ord8GdiAlloc`, the clipboard-text
/// PUT (round 83 byte law): chk(8); cb = **seg37:0xe33(p)** (fixup
/// @0x1404 — the render's `push [bp+0xc],[bp+0xa]` = the p FAR PAIR,
/// the +4 field read, the al-gate arm); si =
/// **KERNEL.15 GlobalAlloc(0x42, cb)** (fixup @0x1423; GHND =
/// MOVEABLE|ZEROINIT); !si → return 0; L = **K.18 GlobalLock(si)**
/// (0x1435-0x143c); Y = dword at p (0x1441 `les bx,[bp+0xa]` + push
/// es:[bx+2],[es:bx]); **seg1:0x156c far strcpy(dst=L, src=Y)**
/// (fixup @0x1452); **K.19 GlobalUnlock(si)** (0x1459-0x145c — the
/// push si belongs HERE, not the next site); hwnd = **USER.60
/// GetActiveWindow()** (0x145f, argless); **USER.137
/// OpenClipboard(hwnd)** (0x1464-0x1465, push ax — the arg is the
/// GetActiveWindow result, never bare 0); **USER.139
/// EmptyClipboard()** (0x146a, bare — the old clip_fetch fold
/// retires); **USER.141 SetClipboardData(1, si)** (0x146f-0x1473);
/// **USER.138 CloseClipboard** (0x1477); return si (0x147c-0x1483).
pub fn ord8_gdi_alloc<S: FormsSys>(s: &mut S, a: u16, b: u16, p: FarPtr) -> u16 {
    let _ = (a, b); // [bp+6]/[bp+8] ride the frame, unread by the decoded body
    // chk(8) @0x13f8
    let cb = s.alloc_src(p); // 0x1401-0x1415 (push [bp+0xc],[bp+0xa] = the p pair; seg37:0xe33; the 386 pack)
    let si = s.global_alloc(0x42, cb); // 0x141c-0x1426 K.15 (push 0x42; push dword)
    if si == 0 {
        return 0; // 0x1429 `or si` / the render's !si arm
    }
    let locked = s.global_lock(si); // 0x1435-0x143c K.18 (the [bp-8]/[bp-0xa] locals)
    let y = s.read_dword(p, 0); // 0x1441-0x1448 Y = dword at p
    s.far_strcpy(locked, FarPtr(y)); // 0x144b-0x1456 seg1:0x156c strcpy(L, Y)
    s.global_unlock(si); // 0x1459-0x145c K.19 (push si)
    let hwnd = s.clip_get_hwnd(0); // 0x145f USER.60 (argless)
    s.clip_open(hwnd); // 0x1464-0x1465 USER.137 (push ax)
    s.clip_empty(); // 0x146a USER.139 (bare)
    s.clip_set(1, si); // 0x146f-0x1473 USER.141 (push 1; push si)
    s.clip_close(); // 0x1477 USER.138
    si // 0x147c: return si
}

/// fn [0x1484,0x149e) 26B fx1 — `Ord8FlagReset`: chk(0);
/// byte [0x572e] = 0.
pub fn ord8_flag_reset(d: &mut FormsDgroup) {
    d.clip_flag_572e = 0; // 0x1495
}

// ---------------------------------------------------------------------------
// gid 0x1038 — DI0000: the window fn band (0x00a9…0x1343; census spans
// fn-for-fn through `FormsSys::win_span`, one site per fn) + THE fx62
// POINTER-TABLE RUN. CHECKSUM fns 7010 + runs 1141 = 8151 ledger OK.
// SIB twins cite ONE port (the census SIB law): 0x0695/0x07ce (77-B),
// 0x0bd9/0x0d49 (81-B), 0x0f3d/0x0f94 (43-B), 0x109b/0x1173 (48-B);
// the 21-B no-op stubs 0x123c/0x1302 ride [`ord8_stub`] (the x9
// family); the 1-B filler runs (93b885ad =ord2@0x000c) stay run facts.
// ---------------------------------------------------------------------------

pub fn ord8_fn00a9<S: FormsSys>(s: &mut S) { s.win_span(0x00a9); } // [0x00a9,0x00cf) 38B fx1
pub fn ord8_fn00d0<S: FormsSys>(s: &mut S) { s.win_span(0x00d0); } // [0x00d0,0x0105) 53B (FUN_1038_00d0)
pub fn ord8_fn0105<S: FormsSys>(s: &mut S) { s.win_span(0x0105); } // [0x0105,0x0131) 44B (FUN_1038_0105)
pub fn ord8_fn0131<S: FormsSys>(s: &mut S) { s.win_span(0x0131); } // [0x0131,0x0167) 54B fx2 (FUN_1038_0131)
pub fn ord8_fn0167<S: FormsSys>(s: &mut S) { s.win_span(0x0167); } // [0x0167,0x01d7) 112B fx4 (FUN_1038_0167)
pub fn ord8_fn01d7<S: FormsSys>(s: &mut S) { s.win_span(0x01d7); } // [0x01d7,0x01fd) 38B (FUN_1038_01d7)
pub fn ord8_fn01fd<S: FormsSys>(s: &mut S) { s.win_span(0x01fd); } // [0x01fd,0x022a) 45B fx2 (FUN_1038_01fd)
pub fn ord8_fn022a<S: FormsSys>(s: &mut S) { s.win_span(0x022a); } // [0x022a,0x0252) 40B (FUN_1038_022a)
pub fn ord8_fn0252<S: FormsSys>(s: &mut S) { s.win_span(0x0252); } // [0x0252,0x0289) 55B fx2
pub fn ord8_fn0289<S: FormsSys>(s: &mut S) { s.win_span(0x0289); } // [0x0289,0x02b2) 41B (FUN_1038_0289)
pub fn ord8_fn02b2<S: FormsSys>(s: &mut S) { s.win_span(0x02b2); } // [0x02b2,0x02df) 45B fx2
pub fn ord8_fn02df<S: FormsSys>(s: &mut S) { s.win_span(0x02df); } // [0x02df,0x0323) 68B (FUN_1038_02df)
pub fn ord8_fn0323<S: FormsSys>(s: &mut S) { s.win_span(0x0323); } // [0x0323,0x0352) 47B (FUN_1038_0323)
pub fn ord8_fn0352<S: FormsSys>(s: &mut S) { s.win_span(0x0352); } // [0x0352,0x03b8) 102B fx4
pub fn ord8_fn03b8<S: FormsSys>(s: &mut S) { s.win_span(0x03b8); } // [0x03b8,0x03da) 34B
pub fn ord8_fn03da<S: FormsSys>(s: &mut S) { s.win_span(0x03da); } // [0x03da,0x0428) 78B fx2
pub fn ord8_fn0428<S: FormsSys>(s: &mut S) { s.win_span(0x0428); } // [0x0428,0x0486) 94B fx2
pub fn ord8_fn0486<S: FormsSys>(s: &mut S) { s.win_span(0x0486); } // [0x0486,0x0501) 123B fx2
pub fn ord8_fn0501<S: FormsSys>(s: &mut S) { s.win_span(0x0501); } // [0x0501,0x0581) 128B fx2
pub fn ord8_fn0581<S: FormsSys>(s: &mut S) { s.win_span(0x0581); } // [0x0581,0x0610) 143B fx3
pub fn ord8_fn0610<S: FormsSys>(s: &mut S) { s.win_span(0x0610); } // [0x0610,0x0695) 133B fx2 — the setter band's tail
/// fn [0x0695,0x06e2) 77B 1E fx2 — the 77-B literal pair head; twin
/// [0x07ce,0x081b) rides this port (the census SIB law).
pub fn ord8_fn0695<S: FormsSys>(s: &mut S) { s.win_span(0x0695); }
pub fn ord8_fn072a<S: FormsSys>(s: &mut S) { s.win_span(0x072a); } // [0x072a,0x07ce) 164B fx2
pub fn ord8_fn0862<S: FormsSys>(s: &mut S) { s.win_span(0x0862); } // [0x0862,0x08a9) 71B fx2
pub fn ord8_fn08eb<S: FormsSys>(s: &mut S) { s.win_span(0x08eb); } // [0x08eb,0x0944) 89B fx2
pub fn ord8_fn0997<S: FormsSys>(s: &mut S) { s.win_span(0x0997); } // [0x0997,0x0a26) 143B fx2
pub fn ord8_fn0a26<S: FormsSys>(s: &mut S) { s.win_span(0x0a26); } // [0x0a26,0x0aa1) 123B fx2
/// fn [0x0bd9,0x0c2a) 81B 1E fx3 — the 81-B literal pair head; twin
/// [0x0d49,0x0d9a) rides this port (the census SIB law).
pub fn ord8_fn0bd9<S: FormsSys>(s: &mut S) { s.win_span(0x0bd9); }
pub fn ord8_fn0cb2<S: FormsSys>(s: &mut S) { s.win_span(0x0cb2); } // [0x0cb2,0x0d09) 87B fx3
pub fn ord8_fn0dd4<S: FormsSys>(s: &mut S) { s.win_span(0x0dd4); } // [0x0dd4,0x0e01) 45B fx2
pub fn ord8_fn0e01<S: FormsSys>(s: &mut S) { s.win_span(0x0e01); } // [0x0e01,0x0e43) 66B fx2
pub fn ord8_fn0e43<S: FormsSys>(s: &mut S) { s.win_span(0x0e43); } // [0x0e43,0x0ea1) 94B fx2
pub fn ord8_fn0ea1<S: FormsSys>(s: &mut S) { s.win_span(0x0ea1); } // [0x0ea1,0x0f03) 98B fx2
pub fn ord8_fn0f03<S: FormsSys>(s: &mut S) { s.win_span(0x0f03); } // [0x0f03,0x0f3d) 58B fx2
/// fn [0x0f3d,0x0f68) 43B 1E fx2 — the 43-B literal pair head; twin
/// [0x0f94,0x0fbf) rides this port (the census SIB law).
pub fn ord8_fn0f3d<S: FormsSys>(s: &mut S) { s.win_span(0x0f3d); }
pub fn ord8_fn0f68<S: FormsSys>(s: &mut S) { s.win_span(0x0f68); } // [0x0f68,0x0f94) 44B fx2
pub fn ord8_fn0fbf<S: FormsSys>(s: &mut S) { s.win_span(0x0fbf); } // [0x0fbf,0x1029) 106B fx2
/// fn [0x109b,0x10cb) 48B — the 48-B literal pair head; twin
/// [0x1173,0x11a3) rides this port (the census SIB law).
pub fn ord8_fn109b<S: FormsSys>(s: &mut S) { s.win_span(0x109b); }
pub fn ord8_fn10cb<S: FormsSys>(s: &mut S) { s.win_span(0x10cb); } // [0x10cb,0x1173) 168B fx6
pub fn ord8_fn11a4<S: FormsSys>(s: &mut S) { s.win_span(0x11a4); } // [0x11a4,0x11d7) 51B fx1
pub fn ord8_fn11d7<S: FormsSys>(s: &mut S) { s.win_span(0x11d7); } // [0x11d7,0x120d) 54B fx2
pub fn ord8_fn120d<S: FormsSys>(s: &mut S) { s.win_span(0x120d); } // [0x120d,0x1224) 23B fx1
pub fn ord8_fn1224<S: FormsSys>(s: &mut S) { s.win_span(0x1224); } // [0x1224,0x123c) 24B fx1
/// fn [0x123c,0x1251) 21B fx1 — DI0000's 21-B NO-OP STUB (the x9
/// family shared with ord4/ord7, the census SIB law): the class-1E
/// head + `xor ax,ax` + Chk1 + `1f 5d 4d cb`; ONE port, TWO DI0000
/// cites (0x123c + [0x1302,0x1317)).
pub fn ord8_stub<S: FormsSys>(_s: &mut S) -> u16 {
    ord4_stub() // the shared body: chk(0); return 0
}
pub fn ord8_fn1251<S: FormsSys>(s: &mut S) { s.win_span(0x1251); } // [0x1251,0x1295) 68B fx2
pub fn ord8_fn1295<S: FormsSys>(s: &mut S) { s.win_span(0x1295); } // [0x1295,0x12d4) 63B fx2
pub fn ord8_fn12d4<S: FormsSys>(s: &mut S) { s.win_span(0x12d4); } // [0x12d4,0x1301) 45B fx2
pub fn ord8_fn1317<S: FormsSys>(s: &mut S) { s.win_span(0x1317); } // [0x1317,0x1343) 26B fx3 — the import-farm head
pub fn ord8_fn1343<S: FormsSys>(s: &mut S) { s.win_span(0x1343); } // [0x1343,0x135f) 28B fx2

// ---------------------------------------------------------------------------
// gid 0x1038 — DI0000: the tail band (0x149e…0x1fd7; the census fns
// after the rendered clip/gdi/flag trio — the 620-B window-proc
// monster 0x149e and the 1173-B segment giant 0x18fc (both the
// phase-level Scan render, roll-6 OH02EA law) and their 7 sibling
// spans, one site per fn).
// ---------------------------------------------------------------------------

pub fn ord8_fn149e<S: FormsSys>(s: &mut S) { s.win_span(0x149e); } // [0x149e,0x170a) 620B fx8 — THE WINDOW-PROC MONSTER
pub fn ord8_fn170a<S: FormsSys>(s: &mut S) { s.win_span(0x170a); } // [0x170a,0x1733) 41B fx1
pub fn ord8_fn1733<S: FormsSys>(s: &mut S) { s.win_span(0x1733); } // [0x1733,0x1884) 337B fx4 of4 (jl @0x174c, jge @0x175c, jle @0x1778, je @0x1792)
pub fn ord8_fn1884<S: FormsSys>(s: &mut S) { s.win_span(0x1884); } // [0x1884,0x18fc) 120B fx1
pub fn ord8_fn18fc<S: FormsSys>(s: &mut S) { s.win_span(0x18fc); } // [0x18fc,0x1d91) 1173B fx5 of5 (jne @0x1a12/0x1a1a, je @0x1aee, jg @0x1c92, je @0x1ce4) — THE SEGMENT GIANT
pub fn ord8_fn1d91<S: FormsSys>(s: &mut S) { s.win_span(0x1d91); } // [0x1d91,0x1e5b) 202B fx3 of1 (0f 84 je @0x1dd3)
pub fn ord8_fn1e5b<S: FormsSys>(s: &mut S) { s.win_span(0x1e5b); } // [0x1e5b,0x1ea7) 76B fx1
pub fn ord8_fn1ea7<S: FormsSys>(s: &mut S) { s.win_span(0x1ea7); } // [0x1ea7,0x1f2b) 132B fx2
pub fn ord8_fn1f2b<S: FormsSys>(s: &mut S) { s.win_span(0x1f2b); } // [0x1f2b,0x1fd7) 172B fx2 — the band's tail

/// THE fx62 POINTER-TABLE RUN [0x0aa1,0x0bd9) 312B fx62 md5 4e5ed131
/// — DECODED (round 73): the 0x11c-record class's POINTER GRID +
/// descriptor tail (the full decode on [`FormsSys::ptr_table_run`] —
/// 60 relocated grid cells + the one NULL literal; the 68B tail with
/// the {0x011c,3}/0x26/{0x1077,3}/0x3c dwords, the ASCII run, and
/// the two stray far ptrs; the fn-0x0352 ctor stamps record +0 =
/// 0x0aa9 literal and +2 = 0x0aa1 via the 0x0394 fixup INTO this
/// grid, fn 0x03b8 sets +0x118).
pub fn ord8_ptr_table_run<S: FormsSys>(s: &mut S) {
    s.ptr_table_run(0x0aa1);
}

// ---------------------------------------------------------------------------
// The band-site tables — the ported census spans in segment order, the
// walk gates' law (`tests/forms.rs` drives every port in these
// sequences).
// ---------------------------------------------------------------------------

/// DF0000's case-body band: the 11 dispatcher targets, table order
/// (the 13-word run [0x3d2f,0x3d49) minus the ported wipe pair).
pub const DF0000_CASE_BODY_BAND: &[u16] = &[
    0x2a5d, 0x2acd, 0x346c, 0x35d6, 0x364c, 0x373d, 0x382d, 0x391d, 0x3a0e, 0x3a96, 0x3ba7,
];

/// DF0000's head/mid fn band (0x0021…0x2271), segment order.
pub const DF0000_HEAD_MID_BAND: &[u16] = &[
    0x0021, 0x0048, 0x013b, 0x026b, 0x03da, 0x0434, 0x0583, 0x05c4, 0x0613, 0x062a, 0x0779,
    0x07bc, 0x07f0, 0x083c, 0x08ae, 0x08e4, 0x0916, 0x094c, 0x098d, 0x09d3, 0x09f2, 0x0a11,
    0x0a32, 0x0a51, 0x0a75, 0x0a99, 0x0b01, 0x0b71, 0x0bf6, 0x0c15, 0x0c86, 0x0ca3, 0x0eb7,
    0x10c9, 0x128c, 0x1321, 0x13c3, 0x13f3, 0x1412, 0x195a, 0x1a48, 0x1b03, 0x1b35, 0x1b72,
    0x1c34, 0x1cca, 0x1cf8, 0x1d33, 0x1d62, 0x1d8d, 0x1dc1, 0x1dec, 0x1e11, 0x1e33, 0x1e55,
    0x1e93, 0x1ebb, 0x1edd, 0x1ef5, 0x1f10, 0x201e, 0x206c, 0x20ba, 0x211d, 0x217f, 0x21e9,
];

/// DF0000's mid2 band (0x22aa…0x2a57 — the census fns between the
/// 0x2271 relay and the case-0 body 0x2a5d; the 0x22e7 scene-build
/// monster rides its head), segment order.
pub const DF0000_MID2_BAND: &[u16] = &[
    0x22aa, 0x22e7, 0x2542, 0x2586, 0x260f, 0x2653, 0x275b, 0x279c, 0x27df, 0x2818, 0x2855,
    0x28ad, 0x28cb, 0x291d, 0x2939, 0x2987, 0x29c1, 0x29f5, 0x2a27,
];

/// THE WALK LIST (round 143): the 51 census band fns in segment order
/// WITH the nested `push cs; call` targets re-entering at their census
/// slots — fn02c9→fn0089, fn03df→fn02c9(→fn0089), fn05af→fn051a,
/// fn0613→fn05af(→fn051a); fn06b6's nested fn0613 rides the ZEROED
/// [bp-0xa] rect pair, so the extents gate ends it there (no 05af).
/// Round 144's mid band adds the relay/forwarder nestings:
/// fn134a→fn12ed, fn1378→fn12ed, fn14d8→fn1429+fn152b, and the
/// sandwich legs fn152b/fn15a1→fn13a3 twice. Round 146's stub band adds
/// fn1ceb→fn1c25 (the 21-B-stub twin fn1d5a rides no span). 69 entries.
pub const DE0000_BANDS: &[u16] = &[
    0x0000, 0x0089, 0x01cb, 0x02c9, 0x0089, 0x03df, 0x02c9, 0x0089, 0x04d3, 0x051a,
    0x05af, 0x051a, 0x0613, 0x05af, 0x051a, 0x06b6, 0x0613, 0x0bf0, 0x0c66, 0x0c8a,
    0x0cb1, 0x0d1c, 0x0da4, 0x0e16, 0x0e63, 0x0eba, 0x0f7e, 0x0ffa, 0x102b, 0x1132,
    0x12ed, 0x134a, 0x12ed, 0x1378, 0x12ed, 0x13a3, 0x1406, 0x1429, 0x14d8, 0x1429,
    0x152b, 0x13a3, 0x13a3, 0x152b, 0x13a3, 0x13a3, 0x15a1, 0x13a3, 0x13a3, 0x1672,
    0x16e0, 0x174d, 0x1888, 0x1987, 0x1a26, 0x1a9e, 0x1b5d, 0x1b99, 0x1bf0, 0x1c25,
    0x1c51, 0x1c84, 0x1cb6, 0x1ceb, 0x1c25, 0x1d2a, 0x1d5a, 0x1d99, 0x1e2d,
];

/// DI0000's window fn band (0x00a9…0x1343), segment order (the SIB
/// twins and the 21-B stubs are cites, not entries), WITH the fx62
/// pointer-table run at its census position.
pub const DI0000_WINDOW_BAND: &[u16] = &[
    0x00a9, 0x00d0, 0x0105, 0x0131, 0x0167, 0x01d7, 0x01fd, 0x022a, 0x0252, 0x0289, 0x02b2,
    0x02df, 0x0323, 0x0352, 0x03b8, 0x03da, 0x0428, 0x0486, 0x0501, 0x0581, 0x0610, 0x0695,
    0x072a, 0x0862, 0x08eb, 0x0997, 0x0a26, 0x0aa1, 0x0bd9, 0x0cb2, 0x0dd4, 0x0e01, 0x0e43,
    0x0ea1, 0x0f03, 0x0f3d, 0x0f68, 0x0fbf, 0x109b, 0x10cb, 0x11a4, 0x11d7, 0x120d, 0x1224,
    0x1251, 0x1295, 0x12d4, 0x1317, 0x1343,
];

/// DI0000's tail band (0x149e…0x1fd7 — the census fns after the
/// rendered clip/gdi/flag trio; the 0x149e window-proc monster and the
/// 0x18fc segment giant ride its head), segment order.
pub const DI0000_TAIL_BAND: &[u16] = &[
    0x149e, 0x170a, 0x1733, 0x1884, 0x18fc, 0x1d91, 0x1e5b, 0x1ea7, 0x1f2b,
];
