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
//!   keep their elided spans as doc facts, unpinned semantics stay
//!   `[VERIFY]`.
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

    /// `+0x00` — the next far pair, packed (seg:off) per the port's
    /// [`FarPtr`] word order [VERIFY-encoding: the C words are
    /// (off, seg) at +0/+2].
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

/// The DEVMODE/capsule struct (DB0000 Ord3Devmode, the 0x34 = 52-B
/// shape memset at 0x2a1b). The C struct is
/// `{ WORD size; WORD pad; WORD w[3]; LONG flags; WORD r[6]; } m` —
/// size @0 (the 0x2a2c store is a DWORD: size+pad = 0x34), w[0] @4,
/// w[1] @6, w[2] @8, flags @10, r[0] @12 (the C's
/// `return m.r[0]; /* 0x2a7e mov ax,[bp-0x2c] */` frame-vs-struct
/// aliasing is [VERIFY] ±2; the render's field map is the law).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct Devmode(pub Raw<0x34>);

impl Devmode {
    pub fn size(&self) -> u16 {
        le16(&self.0, 0)
    }
    pub fn set_size(&mut self, v: u16) {
        put16(&mut self.0, 0, v);
    }
    /// `w[0]` — the [0xb62] device-state pair load/store (0x2a39 / 0x2a72).
    pub fn w0(&self) -> u16 {
        le16(&self.0, 4)
    }
    pub fn set_w0(&mut self, v: u16) {
        put16(&mut self.0, 4, v);
    }
    /// `w[1]` — the [0xb64] pair (0x2a3f / 0x2a78).
    pub fn w1(&self) -> u16 {
        le16(&self.0, 6)
    }
    pub fn set_w1(&mut self, v: u16) {
        put16(&mut self.0, 6, v);
    }
    /// `flags` — the 0x2a45/0x2a4d `0x40102L | 0xcL` fill.
    pub fn flags(&self) -> u32 {
        le32(&self.0, 10)
    }
    pub fn set_flags(&mut self, v: u32) {
        put32(&mut self.0, 10, v);
    }
    /// `r[0]` — the return source (0x2a7e).
    pub fn r0(&self) -> u16 {
        le16(&self.0, 12)
    }
    pub fn set_r0(&mut self, v: u16) {
        put16(&mut self.0, 12, v);
    }
}

/// The Ord3FpuTween 9-push BlockTransfer frame (0x29a6-0x29f7): "args
/// + the four word-diffs + [bp+0x1a/0x18/0x16/0x14] + 0 + dword
///   [bp+0x1c]". The arg quad is the `[bp+0xa/8/0xe/0xc]` set the probe
///   arm uses; the word-diffs are the four chain results a/b/c/d
///   ([bp-0x26..-0x20]); the tail words are extra-lo, box-seg, box-off,
///   m2, 0, extra-hi per the C's arg map (obj farptr [bp+6..9], w2
///   [bp+0xa], dims farptr [bp+0xc..0xf], w6 [bp+0x10], mode [bp+0x12],
///   m2 [bp+0x14], box farptr [bp+0x16..0x19], extra LONG
///   [bp+0x1a..0x1d]). The exact push encoding is phase-level [VERIFY].
#[derive(Debug, Clone, Copy, PartialEq, Default)]
pub struct TweenFrame {
    pub w2: u16,
    pub obj_seg: u16,
    pub dims_off: u16,
    pub dims_seg: u16,
    pub w6: u16,
    pub a: u16,
    pub b: u16,
    pub c: u16,
    pub d: u16,
    pub extra_lo: u16,
    pub box_seg: u16,
    pub box_off: u16,
    pub m2: u16,
    pub zero: u16,
    pub extra_hi: u16,
}

// ---------------------------------------------------------------------------
// The EXE DGROUP state the five gids own (DA0000 EXE-DGROUP law; the
// fields carry the C cell addresses).
// ---------------------------------------------------------------------------

/// The form-band DGROUP cells. Zero-init is the DGROUP law (SCN0035's
/// INIT/BSS proof: BeginBSS immediate 0x4EB6 ⇒ the cells below are
/// `_DATA` explicit-zero initializers).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct FormsDgroup {
    // -- gid 0x1010 (DB0000) ------------------------------------------------
    /// The device-state pair cell [0xb62] (Ord3Devmode 0x2a39/0x2a72).
    pub dev_pair_b62: u16,
    /// The device-state pair cell [0xb64] (Ord3Devmode 0x2a3f/0x2a78).
    pub dev_pair_b64: u16,
    /// The FPU-tween addend, the DGROUP dword [0xb19] (every chain
    /// `fadd dword [0xb19]`, 0x290d-0x29a4). Runtime value [VERIFY].
    pub fpu_const_b19: u32,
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
    /// GDI:84-class CreateDIBitmap/palette-pair probe (the census line
    /// 0x1d/0x2e/0x40 `GDI:84` ×2). Ord3DibPair sites 0x0016-0x0026
    /// (n = 1) and 0x0027-0x0037 (n = 2); the result is the dx:ax
    /// LONG pair.
    fn gdi84_dib(&mut self, id: u16, zero: u16, n: u16) -> u32;
    /// Ord3DibPair's third lcall (0x0038-0x0043, the import fx @0x3f —
    /// the census's GDI:84 x3 third slot): push id, a, 0. The C renders
    /// the result as unused. [VERIFY: GDI:84-class naming]
    fn dib_apply(&mut self, id: u16, a: u32, zero: u16);
    /// Ord3Transform case 1 (0x018b-0x019b): push id; push `&v`; lcall;
    /// push `&v`. The target is unrendered [VERIFY]; it fills/reads the
    /// `[bp-0xa..-4]` quad the port carries as `v`.
    fn transform1(&mut self, id: u16, v: &mut [u16; 4]);
    /// Ord3Transform case 2 (0x019f-0x01f4): lcall; split the quad
    /// into the `[bp-0xe]/[bp-0xc]` + `[bp-0x12]/[bp-0x10]` dwords;
    /// two lcalls; recombine into the quad; push `&v`. Phase-level
    /// [VERIFY].
    fn transform2(&mut self, v: &mut [u16; 4]);
    /// Ord3FpuTween's import pair (0x28e5-0x2906): push ss,&local +
    /// args (w2, obj-seg, dims-off, dims-seg); lcall IMPORT; push
    /// ss,&local; lcall. The first arm fills `local` ([bp-0xa], the
    /// probe value the chains subtract); the second's AX gates the
    /// tween (0x2907 `or ax` / 0x2909 `jne`). Phase-level [VERIFY].
    fn fpu_probe(
        &mut self,
        w2: u16,
        obj_seg: u16,
        dims_off: u16,
        dims_seg: u16,
        local: &mut u16,
    ) -> u16;
    /// The KERNEL-FP lcall class (0x2926/0x2948/0x2973/0x299e): each of
    /// the four chains ends fadd-dword-[0xb19]/lcall → WORD store to
    /// [bp-0x26..-0x20]. The port computes the f64 operand (the addend
    /// applied in-port); the import maps it to the WORD [VERIFY
    /// — the Win16 FP-arg wire form].
    fn fpu_chain(&mut self, v: f64) -> u16;
    /// The 9-push BlockTransfer tail (0x29a6-0x29f7): nonzero AX exits
    /// the tween with 0 (the `or/jne -> 0x29ff` arm); zero AX sets
    /// si = 9.
    fn block_transfer(&mut self, frame: &TweenFrame) -> u16;
    /// Ord3Devmode's IMPORT (0x2a64-0x2a6d): push ss,&m; lcall; the
    /// nonzero AX arms the [0xb62]/[0xb64] write-back (0x2a6e `or ax` /
    /// 0x2a70 `je`). The DEVMODE/capsule struct fill (ResetDC/
    /// GetDeviceCaps class [INFERENCE]).
    fn devmode_query(&mut self, m: &mut Devmode) -> u16;
    /// PDP09C1 0x0a17: `mov ax,4; lcall 0,0xffff` — the span-4
    /// NE-loader-fixup'd far call, WORD arg 4 in AX, result never used
    /// ("likely a same-family node query with a side effect" — the
    /// header's FLAG; semantics open).
    fn engine_node_query(&mut self, what: u16);

    // -- gid 0x1018: DE0000 (the DDEML band) ---------------------------------
    /// Ord4Fwd (0x0ce7-0x0cf2, the 35-B forwarder ×6): push b, a; lcall
    /// ord 1; add sp,4 (the callee pops — the ordinal-1 export).
    fn dde_fwd(&mut self, a: u16, b: u16);
    /// Ord4PairGuard (0x11d3-0x11e9): push a, b; lcall DDEML (the fx
    /// @0x11df); add sp,8 — "The DdeCallback register shape"
    /// [INFERENCE]. The AX feeds the `or ax` at 0x11e9.
    fn dde_callback(&mut self, a: u32, b: u32) -> u16;
    /// Ord4Transact's DDEML:80 lcall (0x161d-0x1626): push dword
    /// [bp+6] — the C pushes the LONG at h's slot, i.e. h : data-lo
    /// [VERIFY]; AX stores to [bp-4] (0x1629) and IS the result.
    /// DdeClientTransaction-class [INFERENCE].
    fn dde80_transaction(&mut self, data: u32, h: u16) -> u16;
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
    /// InvalidateRect + UpdateWindow shape [INFERENCE].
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
    /// DF0000's head/mid fn band census spans (0x0021…0x2271), ONE
    /// SITE PER PORTED FN ([`ord5_fn0021`] … [`ord5_fn21e9`]): the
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
    /// DI0000's window band census spans (0x00a9…0x1343), ONE SITE
    /// PER PORTED FN ([`ord8_fn00a9`] … [`ord8_fn1343`]): FRAMES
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
    /// (0x0390/0x0396/0x039e); the full vtable dispatch call path
    /// stays [INFERENCE].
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
    /// add sp,4. BYTE LAW: the case lcalls carry INTERNAL fixups —
    /// case 0/1/3 → seg23:0x0c15/0x0c3b/0x0d1a (gid 0x10b0 band); the
    /// census's "imports KERNEL:118/GDI:36/KERNEL:116 mixed across the
    /// cases" label is retired ([VERIFY-case-map] closed).
    fn mci_case0(&mut self, callback_cell: u16);
    /// Ord6Mci case 1 (0x009b: lcall).
    fn mci_case1(&mut self);
    /// Ord6Mci case 3 (0x00a4: lcall).
    fn mci_case3(&mut self);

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
    /// the argless hwnd getter; ClipOpen 0x1372 calls it bare and
    /// Ord8GdiAlloc's next lcall 0x145f is argless too — the port
    /// passing 0 or si is immaterial, the API takes nothing; the
    /// census's "KERNEL:60 FindResource" label is retired, as is the
    /// the "Ord8GdiAlloc 0x1459 pushes si first" arg claim — 0x1459's
    /// call is the GlobalUnlock at 0x145b).
    fn clip_get_hwnd(&mut self, si: u16) -> u16;
    /// **USER.137 OpenClipboard** (fixups @0x1379/@0x1466; ClipOpen
    /// pushes ax = the GetActiveWindow result, 0x1378).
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
    /// **KERNEL.20 GlobalSize** (fixup @0x139d; ClipOpen 0x139b pushes
    /// si = the GetClipboardData handle → dx:ax = the block size). The
    /// census's "KERNEL:139 / GDI:20 fx" labels are retired
    /// (USER.139 = EmptyClipboard, a different fn); "GetClipboardData
    /// GetClipboardData-shape guess closes.
    fn clip_fetch(&mut self, handle: u16);
    /// **USER.141 SetClipboardData** (fixup @0x1473; Ord8GdiAlloc
    /// 0x146f-0x1473: push 1 = CF_TEXT; push si) — the
    /// the SetClipboardData-shape guess closes on the named API.
    fn clip_set(&mut self, one: u16, si: u16);
    /// Ord8GdiAlloc 0x1401-0x1415: push b, a; lcall (the fx @0x1407);
    /// the result is the (dx, ax) register pair the 386 pack
    /// (`shl eax,0x10; shrd eax,edx,0x10`) reassembles — the port
    /// carries the packed dword to [bp-6].
    fn alloc_src(&mut self, a: u16, b: u16) -> u32;
    /// **KERNEL.15 GlobalAlloc** (fixup @0x1423; THE push-0x42 ALLOC
    /// SHAPE 0x141c-0x1426: push 0x42 = GMEM_MOVEABLE|GMEM_DDESHARE;
    /// push dword cb; lcall; si = ax) — the "GDI:15" module label
    /// label retires (the modref is KERNEL, not GDI; the GlobalAlloc
    /// semantic was already right).
    fn global_alloc(&mut self, flags: u16, cb: u32) -> u16;
    /// **KERNEL.18 GlobalLock** (fixups @0x13b3/@0x1437; 0x1435-0x143c:
    /// push si; lcall) — the lock-shape guess closes.
    fn global_lock(&mut self, si: u16) -> FarPtr;
    /// **KERNEL.19 GlobalUnlock** (fixups @0x13d7/@0x145b; 0x1443-0x145b:
    /// push p (the far pair at es:[bx+2],[bx], bx = [bp+0xa] — the C
    /// pushes the (p-seg, p-off) words, i.e. p itself as the farptr);
    /// push the locked pair ([bp-8],[bp-0xa]); lcall; add sp,8 (the
    /// callee pops) — the shape question closes on the named API).
    fn global_unlock(&mut self, p: FarPtr, locked: FarPtr);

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
/// push id,a,0; lcall (the fx @0x3f); return b (0x0044 `mov dx:ax`).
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
    // render calls the DibPair class (fn [0x0219,0x0251) 56B fx1 is
    // unrendered [VERIFY]).
    let di = ord3_dib_pair(s, 0);
    di as u16 // 0x01fd `mov di,ax`
}

/// fn [0x285b,0x2a09) 430B fx38 fpu28 of2 — THE FPU TWEEN FN (the HH16
/// x87 segment; all 28 FPU instructions; every fild/fadd/fdivp site
/// carries a WIN87EM FP-patch — the 9b/90 bytes, 30 in this fn per the
/// header's site list). chk(0x24); `mode == 0` (the 0x2870 cmp
/// [bp+0x12]) → return 0 (0x2874 `je 0x29ff`, si = 0). The x-scale
/// 0x2878-0x28ac: fild word(obj+4), fild word(obj+0), fsubp, fild
/// dword(m2+4) (bx = [bp+0x14]), fdivp → fstp qword [bp-0x12]; the
/// y-scale 0x28af-0x28e4: word(m2+6) - word(m2+2) over dword(m2+8) →
/// [bp-0x1a]; the import pair 0x28e5-0x2906 gates; the four
/// fild/fdiv/fadd-dword-[0xb19]/lcall chains (0x290d-0x29a4, the
/// KERNEL-FP lcalls 0x2926/0x2948/0x2973/0x299e) → a/b/c/d
/// ([bp-0x26..-0x20]); the 9-push BlockTransfer 0x29a6-0x29f7;
/// nonzero AX → return 0, else si = 9 (0x29ff `mov ax,si`).
///
/// [VERIFY: chain 3/4 operands — "the two fild/fdiv/fadd/faddp chains"
/// is the census's phase-level naming; the port passes the scale-chain
/// forms; [VERIFY: the fdiv qword-operand wire and the 0xb19 dword's
/// value (the DGROUP cell rides in `FormsDgroup::fpu_const_b19`)].
#[allow(clippy::too_many_arguments)] // the C's 8-param Ord3FpuTween + d + the port's `s`
pub fn ord3_fpu_tween<S: FormsSys>(
    s: &mut S,
    d: &FormsDgroup,
    obj: FarPtr,
    w2: u16,
    dims: FarPtr,
    w6: u16,
    mode: u16,
    m2: u16,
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
    let num = s.read_dword(FarPtr(m2 as u32), 4) as i32 as f64;
    let xs = (r0 - r1) / num;
    // 0x28af-0x28e4: y = (word(m2+6) - word(m2+2)) / dword(m2+8).
    let y_hi = s.read_word(FarPtr(m2 as u32), 6) as i16 as f64;
    let y_lo = s.read_word(FarPtr(m2 as u32), 2) as i16 as f64;
    let y_den = s.read_dword(FarPtr(m2 as u32), 8) as i32 as f64;
    let ys = (y_hi - y_lo) / y_den;
    // 0x28e5-0x2906: the import pair.
    let mut local: u16 = 0; // [bp-0xa]
    let probe = s.fpu_probe(w2, obj.seg(), dims.off(), dims.seg(), &mut local);
    if probe == 0 {
        return 0; // !ax -> 0x29ff (si = 0)
    }
    // 0x290d-0x29a4: dx = [bp-0xa] - es:[bx+{0,2}]; fild; fdiv scale;
    // fadd dword [0xb19]; lcall -> the four chain words.
    let k = d.fpu_const_b19 as f64;
    let wx = s.read_word(obj, 0) as i16; // es:[bx] (bx = [bp+8])
    let wy = s.read_word(obj, 2) as i16; // the "same y" operand — es:[bx+2] [VERIFY]
    let a = s.fpu_chain((local as i16).wrapping_sub(wx) as f64 / xs + k);
    let b = s.fpu_chain((local as i16).wrapping_sub(wy) as f64 / ys + k);
    let c = s.fpu_chain(local as i16 as f64 / xs + k); // the faddp chain [VERIFY]
    let dd = s.fpu_chain(local as i16 as f64 / ys + k); // the faddp chain [VERIFY]
    // 0x29a6-0x29f7: the 9-push BlockTransfer.
    let frame = TweenFrame {
        w2,
        obj_seg: obj.seg(),
        dims_off: dims.off(),
        dims_seg: dims.seg(),
        w6,
        a,
        b,
        c,
        d: dd,
        extra_lo: extra as u16,    // [bp+0x1a]
        box_seg: box_.seg(),       // [bp+0x18]
        box_off: box_.off(),       // [bp+0x16]
        m2,                        // [bp+0x14]
        zero: 0,
        extra_hi: (extra >> 16) as u16, // dword [bp+0x1c]
    };
    if s.block_transfer(&frame) != 0 {
        0 // the or/jne -> 0x29ff arm (si = 0)
    } else {
        9 // si = 9
    }
}

/// fn [0x2a09,0x2a25) walk-end 0x2a25 ARTIFACT → TRUE [0x2a09,0x2a88)
/// 127B fx1 (the run [0x2a25,0x2a91) is continuation — the
/// `16 8d 46 ca 50 9a` swallow, the header's ARTIFACT row).
/// `Ord3Devmode`, the DEVMODE/capsule fill: chk(0x34); memset(&m, 0,
/// 0x34) (the CRT lcall 0x2a1b-0x2a28 — the port zeroes the grid);
/// size = 0x34 (the 0x2a2c dword store: size+pad); w[0] = [0xb62];
/// w[1] = [0xb64]; flags = 0x40102 | 0xc (0x2a45/0x2a4d); the
/// 0x2a54-0x2a63 zero stores ride the memset [VERIFY-alias]; push
/// ss,&m; lcall IMPORT; zero AX → return 0 (0x2a70 `je 0x2a88`);
/// else the [0xb62]/[0xb64] write-back and return m.r[0] (0x2a7e).
pub fn ord3_devmode<S: FormsSys>(s: &mut S, d: &mut FormsDgroup) -> u16 {
    // chk(0x34) @0x2a13
    let mut m = Devmode::default(); // 0x2a1b-0x2a28 memset(&m, 0, 0x34)
    m.set_size(0x34); // 0x2a2c (the dword store lands size+pad)
    m.set_w0(d.dev_pair_b62); // 0x2a39 mov ax,[0xb62]
    m.set_w1(d.dev_pair_b64); // 0x2a3f
    m.set_flags(0x40102 | 0xc); // 0x2a45/0x2a4d
    if s.devmode_query(&mut m) == 0 {
        return 0; // 0x2a6e `or ax` / 0x2a70 `je 0x2a88`
    }
    d.dev_pair_b62 = m.w0(); // 0x2a72/0x2a75
    d.dev_pair_b64 = m.w1(); // 0x2a78/0x2a7b
    m.r0() // 0x2a7e `mov ax,[bp-0x2c]` — the render's r[0] field map
}
/// ?Fn0a0d @ 1010:0a0d (span [0x0a0d,0x0a9a) 141B) — the near callee:
/// tag-gated field query + scale table. `EngineNodeQuery(4)` at 0x0a17
/// (the span-4 fixup'd far call, result unused — the header's FLAG);
/// the tag-0x28 arm's `f20 != 0` short-circuit returns the +0x20
/// dword's LOWORD (0x0a2c-0x0a46); the mode field is +0xe on the tag
/// arm, +0xa otherwise (0x0a53/0x0a5c); the scale table (0x0a62):
/// 1 → 2, 4 → 0x10, 8 → 0x100, else 0.
pub fn node_scale<S: FormsSys>(s: &mut S, node: FarPtr) -> u16 {
    s.engine_node_query(4); // 0x0a17/0x0a1a: mov ax,4; lcall 0,0xffff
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

/// fn [0x11a4,0x11f1) 77B fx2 — `Ord4PairGuard`, the pair null-guard
/// (THE DDE FILTER's mask-0x10 arm; the C's "The DdeCallback register
/// shape"): chk(0); a == 0 && b == 0 → TRUE (0x11b5/0x11bc → 0x11eb
/// `mov al,1`); a == 0 || b == 0 → FALSE (0x11c5/0x11cc, exit al=0);
/// else push a,b; lcall DDEML (the fx @0x11df); add sp,8; the
/// header's law is `return !ax` — the C render collapses the 0x11e9
/// `or ax`/jne arm to 1 [VERIFY: the nonzero-ax fallthrough's al].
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

/// fn [0x15f9,0x163a) walk-end 0x163a → TRUE [0x15f9,0x1648) 79B fx2
/// (the `e8 cb fd` call-operand swallow; FUN_1018_15f9 corroborates) —
/// `Ord4Transact`, the transaction wrapper: chk(4); the find arm (the
/// C render maps the 0x1617 near call 0x13a3 [the pushes are
/// [bp+0xc],[bp+0xa] — the render collapses them to the pair-guard
/// (cb, ct) [VERIFY]) calls the ported pair-guard; push dword
/// [bp+6] (h : data-lo [VERIFY]); lcall DDEML:80 (the fx @0x1621);
/// add sp,4; the AX stores to [bp-4] (0x1629 `mov [bp-4],ax` — the
/// render's `r = 0` init rides the store); the release arm (the 0x1638
/// near call 0x1406) calls the pair-guard; return [bp-4] (0x163e).
pub fn ord4_transact<S: FormsSys>(s: &mut S, h: u16, data: u32, cb: u16, ct: u16) -> u16 {
    // chk(4) @0x1603
    ord4_pair_guard(s, cb as u32, ct as u32); // 0x1617 call 0x13a3 (find)
    let r = s.dde80_transaction(data, h); // 0x161d-0x1626 + 0x1629 store
    ord4_pair_guard(s, cb as u32, ct as u32); // 0x1638 call 0x1406 (release)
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
// ---------------------------------------------------------------------------

// -- the head band (the DDEML enumerate band) ------------------------------
pub fn ord4_fn0000<S: FormsSys>(s: &mut S) { s.dde_span(0x0000); } // [0x0000,0x0089) 137B fx4
pub fn ord4_fn0089<S: FormsSys>(s: &mut S) { s.dde_span(0x0089); } // [0x0089,0x01cb) 322B fx10
pub fn ord4_fn01cb<S: FormsSys>(s: &mut S) { s.dde_span(0x01cb); } // [0x01cb,0x02bc) 241B fx3
pub fn ord4_fn02c9<S: FormsSys>(s: &mut S) { s.dde_span(0x02c9); } // [0x02c9,0x03df) 278B fx13 of2 (0f 84 je @0x2f1/@0x340)
pub fn ord4_fn03df<S: FormsSys>(s: &mut S) { s.dde_span(0x03df); } // [0x03df,0x04c1) 226B fx4
pub fn ord4_fn04d3<S: FormsSys>(s: &mut S) { s.dde_span(0x04d3); } // [0x04d3,0x051a) 71B fx2
pub fn ord4_fn051a<S: FormsSys>(s: &mut S) { s.dde_span(0x051a); } // [0x051a,0x05af) 149B fx1
pub fn ord4_fn05af<S: FormsSys>(s: &mut S) { s.dde_span(0x05af); } // [0x05af,0x0613) 100B
pub fn ord4_fn0613<S: FormsSys>(s: &mut S) { s.dde_span(0x0613); } // [0x0613,0x06b6) 163B fx2
pub fn ord4_fn06b6<S: FormsSys>(s: &mut S) { s.dde_span(0x06b6); } // [0x06b6,0x06ff) 73B fx3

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
pub fn ord4_fn1132<S: FormsSys>(s: &mut S) { s.dde_span(0x1132); } // [0x1132,0x11a4) 114B fx2

// -- the tail band -----------------------------------------------------------
pub fn ord4_fn12ed<S: FormsSys>(s: &mut S) { s.dde_span(0x12ed); } // [0x12ed,0x134a) 93B fx1
pub fn ord4_fn134a<S: FormsSys>(s: &mut S) { s.dde_span(0x134a); } // [0x134a,0x1378) 46B
pub fn ord4_fn1378<S: FormsSys>(s: &mut S) { s.dde_span(0x1378); } // [0x1378,0x13a3) 43B
/// fn [0x13a3,0x1406) 99B fx4 — the find arm `Ord4Transact` near-calls
/// at 0x1617 (census span).
pub fn ord4_fn13a3<S: FormsSys>(s: &mut S) { s.dde_span(0x13a3); }
/// fn [0x1406,0x1429) 35B fx2 — the release arm `Ord4Transact`
/// near-calls at 0x1638 (census span).
pub fn ord4_fn1406<S: FormsSys>(s: &mut S) { s.dde_span(0x1406); }
pub fn ord4_fn1429<S: FormsSys>(s: &mut S) { s.dde_span(0x1429); } // [0x1429,0x14d8) 175B fx2 (FUN_1018_1429)
pub fn ord4_fn14d8<S: FormsSys>(s: &mut S) { s.dde_span(0x14d8); } // [0x14d8,0x152b) 83B (FUN_1018_14d8)
pub fn ord4_fn152b<S: FormsSys>(s: &mut S) { s.dde_span(0x152b); } // [0x152b,0x15a1) 118B fx2
pub fn ord4_fn15a1<S: FormsSys>(s: &mut S) { s.dde_span(0x15a1); } // [0x15a1,0x15f9) 88B fx2
// [0x163a,0x1648), the stub farms 0x1648-0x1888 and the 6-B/9-B runs
// between them: the SIB/shared-cell laws, no separate ports.
pub fn ord4_fn1888<S: FormsSys>(s: &mut S) { s.dde_span(0x1888); } // [0x1888,0x18bd) 53B fx2
/// run [0x18bd,0x1987) 202B fx1 md5 270be77f — the census run the
/// tail band carries; ported as a run cite (not a framed fn).
pub fn ord4_run_18bd<S: FormsSys>(s: &mut S) { s.dde_span(0x18bd); }
pub fn ord4_fn1987<S: FormsSys>(s: &mut S) { s.dde_span(0x1987); } // [0x1987,0x1a26) 159B fx4
pub fn ord4_fn1a26<S: FormsSys>(s: &mut S) { s.dde_span(0x1a26); } // [0x1a26,0x1a9e) 120B fx3
/// fn [0x1a9e,0x1b27) walk 0x1b27 → TRUE [0x1a9e,0x1b5d) 191B fx2 of1
/// (0f 8c jl @0x1acb) ARTIFACT (`77 02 7f ca` jg-operand swallow; the
/// run [0x1b27,0x1b5d) 54B is the data residue).
pub fn ord4_fn1a9e<S: FormsSys>(s: &mut S) { s.dde_span(0x1a9e); }
pub fn ord4_fn1b99<S: FormsSys>(s: &mut S) { s.dde_span(0x1b99); } // [0x1b99,0x1bf0) 87B fx3 (FUN_1018_1b99)
pub fn ord4_fn1bf0<S: FormsSys>(s: &mut S) { s.dde_span(0x1bf0); } // [0x1bf0,0x1c25) 53B fx3 (FUN_1018_1bf0)
pub fn ord4_fn1c25<S: FormsSys>(s: &mut S) { s.dde_span(0x1c25); } // [0x1c25,0x1c51) 44B fx2
pub fn ord4_fn1c51<S: FormsSys>(s: &mut S) { s.dde_span(0x1c51); } // [0x1c51,0x1c84) 51B (FUN_1018_1c51)
pub fn ord4_fn1c84<S: FormsSys>(s: &mut S) { s.dde_span(0x1c84); } // [0x1c84,0x1cb6) 50B fx2
pub fn ord4_fn1cb6<S: FormsSys>(s: &mut S) { s.dde_span(0x1cb6); } // [0x1cb6,0x1ceb) 53B fx2
pub fn ord4_fn1ceb<S: FormsSys>(s: &mut S) { s.dde_span(0x1ceb); } // [0x1ceb,0x1d2a) 63B fx2
pub fn ord4_fn1d2a<S: FormsSys>(s: &mut S) { s.dde_span(0x1d2a); } // [0x1d2a,0x1d5a) 48B fx2
pub fn ord4_fn1d5a<S: FormsSys>(s: &mut S) { s.dde_span(0x1d5a); } // [0x1d5a,0x1d99) 63B fx2
pub fn ord4_fn1d99<S: FormsSys>(s: &mut S) { s.dde_span(0x1d99); } // [0x1d99,0x1e2d) 148B fx5
pub fn ord4_fn1e2d<S: FormsSys>(s: &mut S) { s.dde_span(0x1e2d); } // [0x1e2d,0x1f3e) 273B fx8 — the band's tail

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
// gid 0x1028 — DG0000: the MMSYSTEM band (the roll's smallest segment,
// 248 B).
// ---------------------------------------------------------------------------

/// fn [0x0000,0x003d) 61B fx4 — `Ord6Open`, the MCI-opener: chk(0);
/// if ![0x11d8]: push ds:0x11da (the device-name string); lcall
/// (the KERNEL:116 class); [0x11d8] = ax (THE DEVICE-ID SINGLETON);
/// lcall; push ax; push [0x11d8]; push [bp+6]; push 0L; lcall (the
/// KERNEL:118 class). The mciSendString-opener shape.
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
/// IS the 5-word table (zero fx, cs-relative). Case 0: push ds:0x570e;
/// lcall; add sp,4. Cases 1/3: lcall. Cases 2/4: bare. The imports
/// (KERNEL:118/GDI:36/KERNEL:116 mixed per the census) sit behind the
/// arms [VERIFY-case-map]. 0xab: pop ds; retf.
pub fn ord6_mci<S: FormsSys>(s: &mut S, which: u16) {
    // chk(0) @0x0077
    if which > 4 {
        return; // 0x0084 ja 0xab
    }
    match which {
        0 => s.mci_case0(CELL_570E_MCI_CALLBACK), // 0x008d-0x0098
        1 => s.mci_case1(),                        // 0x009b
        2 => {}                                    // 0x00a2: bare
        3 => s.mci_case3(),                        // 0x00a4
        4 => {}                                    // 0x00a9: bare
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
/// (THE BEGIN-PAINT/SET-COUNT/END-PAINT SANDWICH, cx = 0xb = 11
/// items [INFERENCE]): chk(0); push ds:0x11ea (the consumer site
/// 0x0079), [bp+0xe],[bp+0xc]; cx = 0xb; lcall; push
/// [bp+0xa],[bp+8],[bp+6]; lcall; add sp,6; push ds:0x11ea (the
/// consumer site 0x009c); push cs; call 0x0000 (the end-paint ctor).
pub fn ord8_counted<S: FormsSys>(s: &mut S, a: u16, b: u16, c: u16, d: u16, e: u16) {
    // chk(0) @0x0070
    s.form_select_count(CELL_11EA_NAME, e, d, COUNT_0XB); // 0x0077-0x0088 (the 0x0081 mov cx,0xb)
    s.form_paint(a, b, c); // 0x0089-0x0096 (the C pushes (c, b, a))
    ord8_ctor(s, CELL_11EA_NAME); // 0x009a-0x00a2
}

/// fn [0x135f,0x139b) 60B fx5 — `Ord8ClipOpen`, the clipboard opens
/// (the roll-6 ord45 clipboard sextet replayed on KERNEL —
/// the argless-hwnd-getter/open/close/fetch/set shapes): chk(8);
/// lcall KERNEL:60 (0x1372); push ax; lcall KERNEL:137 (0x1378);
/// push 1; lcall KERNEL:142 (0x1380); si = ax; !si → the close path
/// (lcall KERNEL:138, 0x138b; return xor dx:ax); else push si; lcall
/// KERNEL:139 (the fetch — the census cites the GDI:20 fx @0x139d);
/// return the handle pair (the render: si).
pub fn ord8_clip_open<S: FormsSys>(s: &mut S) -> u16 {
    // chk(8) @0x1369
    let hwnd = s.clip_get_hwnd(0); // 0x1372 KERNEL:60 (argless)
    s.clip_open(hwnd); // 0x1378 (push ax; the result is not rendered)
    let si = s.clip_count(1); // [bp-8]; 0x137f-0x1384 (push 1; KERNEL:142; si = ax)
    if si == 0 {
        // 0x1386 or si
        s.clip_close(); // 0x138a KERNEL:138
        return 0; // 0x138f xor dx:ax
    }
    s.clip_fetch(si); // 0x139b (push si; KERNEL:139)
    si // return si (the render; [VERIFY: the census's "handle pair"])
}

/// fn [0x13ee,0x1435) 71B fx3 — `Ord8GdiAlloc`, the GDI alloc: chk(8);
/// push [bp+0xc],[bp+0xa]; lcall (the fx @0x1407); the 386 pack
/// (`shl eax,0x10; shrd eax,edx,0x10`) → the dword [bp-6]; push 0x42;
/// push dword; lcall GDI:15 (the fx @0x1423 — THE push-0x42 ALLOC
/// SHAPE); si = ax; !si → return; else 0x1435-0x1456: push si; lcall
/// GDI:18 (the fx @0x1437); push es:[bx+2],[bx] ([bp+0xa] — p itself
/// as the far pair); push [bp-8],[bp-0xa] (the lock result's locals
/// [VERIFY]); lcall GDI:19 (the fx @0x145b); add sp,8; then
/// 0x1459-0x147c: push si; lcall KERNEL:60 (0x1460); lcall
/// KERNEL:137 (0x1466); push ax; lcall KERNEL:139 (0x146b); push 1;
/// push si; lcall KERNEL:141 (0x1473); lcall KERNEL:138 (0x1478);
/// return si (the render).
pub fn ord8_gdi_alloc<S: FormsSys>(s: &mut S, a: u16, b: u16, p: FarPtr) -> u16 {
    // chk(8) @0x13f8
    let cb = s.alloc_src(a, b); // 0x1401-0x1415 (push b,a; the dx:ax 386 pack)
    let si = s.global_alloc(0x42, cb); // 0x141c-0x1426 (push 0x42; the GDI:15 alloc shape)
    if si == 0 {
        return 0; // 0x1429 `or si` / the render's !si arm
    }
    let locked = s.global_lock(si); // 0x1435-0x143c (push si; GDI:18; the [bp-8]/[bp-0xa] locals)
    s.global_unlock(p, locked); // 0x1443-0x145b (GDI:19; add sp,8)
    s.clip_get_hwnd(si); // 0x1459-0x1460 (push si; KERNEL:60 — the result is not rendered in this arm)
    let dc = s.clip_open(0); // 0x1466 (KERNEL:137, bare [VERIFY-arg])
    s.clip_fetch(dc); // 0x146b (push ax; KERNEL:139)
    s.clip_set(1, si); // 0x1470-0x1473 (push 1; push si; KERNEL:141)
    s.clip_close(); // 0x1478 (KERNEL:138)
    si // the render's return si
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

/// DE0000's head/mid/tail bands (0x0000…0x1f3e), segment order (the
/// SIB twins and the artifact continuations are cites, not entries).
pub const DE0000_BANDS: &[u16] = &[
    0x0000, 0x0089, 0x01cb, 0x02c9, 0x03df, 0x04d3, 0x051a, 0x05af, 0x0613, 0x06b6, 0x0bf0,
    0x0c66, 0x0c8a, 0x0cb1, 0x0d1c, 0x0da4, 0x0e16, 0x0e63, 0x0eba, 0x0f7e, 0x0ffa, 0x102b,
    0x1132, 0x12ed, 0x134a, 0x1378, 0x13a3, 0x1406, 0x1429, 0x14d8, 0x152b, 0x15a1, 0x1888,
    0x18bd, 0x1987, 0x1a26, 0x1a9e, 0x1b99, 0x1bf0, 0x1c25, 0x1c51, 0x1c84, 0x1cb6, 0x1ceb,
    0x1d2a, 0x1d5a, 0x1d99, 0x1e2d,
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
