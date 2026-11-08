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
//!   names beyond the ordinal decode are the census [INFERENCE];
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
/// 0x0018-0x0021 `push ds:0x11da`; the census histogram labels the
/// target KERNEL:116 — the mciGetDeviceID class [INFERENCE]).
pub const CELL_11DA_DEVICE_NAME: u16 = 0x11da;

/// The MCI callback cell, ds:0x570E (DG0000 Ord6Register 0x004e-0x0066
/// and Ord6Mci case 0 0x008d-0x0098 push its address; the census labels
/// the target GDI:36 — the mciSetYieldProc class [INFERENCE]).
pub const CELL_570E_MCI_CALLBACK: u16 = 0x570e;

/// The window-name cell: SCN0035's DGROUP block 2 — `static char
/// scnBlk2Zero[16]` at DGROUP 0x11EA..0x11FA (zero-init `_DATA`:
/// 0x11EA < 0x4EB6, the HH16 ord-1 BeginBSS immediate; ISO byte-exact,
/// md5 4ae71336; the U twin is the 22-B run at 0x0AD8). DI0000
/// consumers: code 0x0048 (Ord8Launch), 0x0079 + 0x009c (Ord8Counted)
/// push `ds:0x11ea`, 0x00bd (fn [0x00a9,0x00cf) `mov si,imm`) — 4/4
/// sites, no others (the consumer law, SCN0035 header). The seg half
/// is the DGROUP fixup [VERIFY].
pub const CELL_11EA_NAME: FarPtr = FarPtr(0x0000_11ea);

/// The count-pass item count (DI0000 Ord8Counted 0x0081 `mov cx,0xb` —
/// "cx = 0xb = 11 items", the begin-paint/set-count/end-paint sandwich
/// [INFERENCE]).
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
    /// three sites (WipeX 0x35a3-0x35c2, WipeY 0x3b74-0x3b93, the
    /// Ord5Dispatch epilogue 0x3d07-0x3d25): push ss,&rect_a,
    /// ss,&rect_b, dword [0x6316]/[0x6318] (the window handle); lcall;
    /// add sp,0xc (the callee pops); bare lcall. The second's AL ends
    /// the march (0x35c2 `or al` / `je loop`). The X march and the
    /// dispatch epilogue push the SAME rect twice; the Y march pushes
    /// the frame's two half-rects (`[bp-0x12]` = words 0..4,
    /// `[bp-0xa]` = words 4..8 [VERIFY-alias]). InvalidateRect +
    /// UpdateWindow shape [INFERENCE].
    fn wipe_paint(&mut self, rect_a: &[u16], rect_b: &[u16], hwnd: u32) -> u8;
    /// Ord5Dispatch's near-call prelude (0x3c4b: push cs; call 0x10b0):
    /// fn [0x10b0,0x10c9) 25B fx1 (FUN_1020_10b0), unrendered [VERIFY].
    fn dispatch_prelude(&mut self);
    /// The dispatcher's unrendered case bodies — the census's
    /// "case-body band (the dispatcher's targets)": 0x2a5d, 0x2acd (THE
    /// SEGMENT GIANT, 2463 B), 0x346c, 0x35d6, the 241-B literal
    /// quartet 0x364c/0x373d/0x382d/0x391d, 0x3a0e, 0x3a96, 0x3ba7.
    /// Each arm is "push di, si; push cs; call; add sp,4; jmp 0x3cef"
    /// — di = [bp+0xa] (m1), si = [bp+8] (w2) per the header's
    /// register map [VERIFY-arg-map].
    fn dispatch_case(&mut self, which: u16, m1: u16, w2: u16);

    // -- gid 0x1028: DG0000 (the MMSYSTEM band) -------------------------------
    /// KERNEL:116-class (0x0018-0x0021): push ds:CELL_11DA_DEVICE_NAME;
    /// lcall — the device-id singleton lands in [0x11d8]
    /// (mciGetDeviceID class [INFERENCE]).
    fn mci_get_device_id(&mut self, name_cell: u16) -> u16;
    /// Ord6Open's bare lcall (0x0024, the census histogram's ord23 ×3
    /// class — MMSYSTEM): its AX is pushed as the command's last arg
    /// [VERIFY].
    fn mci_open_probe(&mut self) -> u16;
    /// KERNEL:118-class (0x0024-0x0038): push ax, [0x11d8], op, 0L;
    /// lcall — the mciSendString/mciSendCommand-opener shape (the
    /// census's naming).
    fn mci_send_command(&mut self, zero: u32, op: u16, device_id: u16, extra: u16);
    /// Ord6Register (0x004e-0x0066): push b, a, ds:CELL_570E; lcall
    /// (the GDI:36 class); add sp,8 (the callee pops) — the callback
    /// register shape (mciSetYieldProc class [INFERENCE]).
    fn mci_set_yield(&mut self, a: u16, b: u16, callback_cell: u16);
    /// Ord6Mci case 0 (0x008d-0x0098): push ds:CELL_570E; lcall;
    /// add sp,4. The import class per the census is KERNEL:118/GDI:36/
    /// KERNEL:116 mixed across the cases [VERIFY-case-map].
    fn mci_case0(&mut self, callback_cell: u16);
    /// Ord6Mci case 1 (0x009b: lcall).
    fn mci_case1(&mut self);
    /// Ord6Mci case 3 (0x00a4: lcall).
    fn mci_case3(&mut self);

    // -- gid 0x1038: DI0000 (the window/clipboard band) ------------------------
    /// Ord8Launch's IMPORT lcall (0x0051-0x005f): push c, b, a; lcall;
    /// add sp,6 (the callee pops). The roll-6 law reads the KERNEL
    /// 60/137/138/139/141/142 sextet as the
    /// argless-hwnd-getter/open/close/fetch/set shapes.
    fn form_launch(&mut self, a: u16, b: u16, c: u16);
    /// Ord8Counted's count pass (0x0077-0x0088): push ds:CELL_11EA, e,
    /// d; lcall with cx = 0xb (the 0x0081 `mov cx,0xb` rides as the
    /// count arg [VERIFY-cx-encoding]). The begin-paint arm of the
    /// begin-paint/set-count/end-paint sandwich [INFERENCE].
    fn form_select_count(&mut self, name: FarPtr, e: u16, d: u16, count: u16);
    /// Ord8Counted's middle lcall (0x0089-0x0096): push c, b, a; lcall;
    /// add sp,6 (the callee pops) — the set-count arm [INFERENCE].
    fn form_paint(&mut self, a: u16, b: u16, c: u16);
    /// KERNEL:60, the argless hwnd getter (the roll-6 ord45 sextet
    /// replay on KERNEL — "GetClipboardOwner-class names are
    /// [INFERENCE]"). ClipOpen 0x1372 calls it bare (the port passes
    /// 0); Ord8GdiAlloc 0x1459 pushes si first [VERIFY-arg].
    fn clip_get_hwnd(&mut self, si: u16) -> u16;
    /// KERNEL:137, the open (ClipOpen pushes ax = the hwnd, 0x1378;
    /// Ord8GdiAlloc calls it bare, 0x1466 [VERIFY-arg]; the returned
    /// ax is the fetch's push operand at 0x146b).
    fn clip_open(&mut self, hwnd: u16) -> u16;
    /// KERNEL:142 (0x137f-0x1384): push 1; lcall; si = ax gates the
    /// close path (the format probe / data-count shape [INFERENCE]).
    fn clip_count(&mut self, one: u16) -> u16;
    /// KERNEL:138, the close (ClipOpen 0x138a; Ord8GdiAlloc 0x1478).
    fn clip_close(&mut self);
    /// KERNEL:139, the fetch (ClipOpen 0x139b pushes si, the census
    /// cites the GDI:20 fx @0x139d; Ord8GdiAlloc 0x146b pushes the
    /// 137 result) — GetClipboardData shape [INFERENCE].
    fn clip_fetch(&mut self, handle: u16);
    /// KERNEL:141, the set (Ord8GdiAlloc 0x1470-0x1473: push 1; push
    /// si) — SetClipboardData shape [INFERENCE].
    fn clip_set(&mut self, one: u16, si: u16);
    /// Ord8GdiAlloc 0x1401-0x1415: push b, a; lcall (the fx @0x1407);
    /// the result is the (dx, ax) register pair the 386 pack
    /// (`shl eax,0x10; shrd eax,edx,0x10`) reassembles — the port
    /// carries the packed dword to [bp-6].
    fn alloc_src(&mut self, a: u16, b: u16) -> u32;
    /// GDI:15, THE push-0x42 ALLOC SHAPE (0x141c-0x1426): push 0x42;
    /// push dword cb; lcall; si = ax (GlobalAlloc(0x42, cb)-class
    /// [INFERENCE] — roll-6's ord45 KERNEL-15 shape with the GDI
    /// modref).
    fn global_alloc(&mut self, flags: u16, cb: u32) -> u16;
    /// GDI:18 (0x1435-0x143c): push si; lcall — the lock shape
    /// [INFERENCE]; the result lands in the [bp-8]/[bp-0xa] locals (the
    /// far pair the 19-call pushes).
    fn global_lock(&mut self, si: u16) -> FarPtr;
    /// GDI:19 (0x1443-0x145b): push p (the far pair at es:[bx+2],[bx],
    /// bx = [bp+0xa] — the C pushes the (p-seg, p-off) words, i.e. p
    /// itself as the farptr); push the locked pair ([bp-8],[bp-0xa]);
    /// lcall; add sp,8 (the callee pops). The unlock/copy shape
    /// [VERIFY].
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
/// [0x6316/0x6318] window handle); 0x35c2 `or al` / `je loop` gates
/// the continue, 0x35c6 `jmp 0x35ce` breaks — the C render collapses
/// the loop to ONE march step per entry [VERIFY-al: the byte law is
/// the AL-gated `je loop`]; the 0x35c8 `cmp`/`jg` re-enters while
/// rect[1] > 0.
pub fn ord5_wipe_x<S: FormsSys>(s: &mut S, d: &FormsDgroup, step: u16) {
    let mut rect = d.rect_1014; // 0x3577-0x3589
    // si = [bp+6]; the C's 0x358f `or si,si` / 0x3593 `mov si,0xa`
    // default (the signed i16 gate).
    let step = if (step as i16) <= 0 { 0xa } else { step };
    if (rect[1] as i16) > 0 {
        // 0x35c8 cmp / jg 0x3598
        rect[1] = rect[1].wrapping_sub(step); // 0x3598 sub [bp-8],si
        rect[3] = rect[1].wrapping_add(step); // 0x359b/0x359e/0x35a0
        s.wipe_paint(&rect, &rect, d.hwnd_6316); // 0x35a3-0x35c2
    }
}

/// fn [0x3b1f,0x3b4b) walk-end 0x3b4b → TRUE [0x3b1f,0x3ba7) 136B fx1
/// (the `46 fa a1 ca 10` mov-moffs swallow; the run [0x3b4b,0x3ba7)
/// 92B continuation) — `Ord5WipeY`, the Y-MARCH TWIN of 0x3561 over
/// the 8-word state rect [0x10c4..0x10d2]: chk(0x10); si ≤ 0 → 0xa
/// (0x3b65/0x3b69); loop 0x3b6e: rect[2] += si (0x3b6e `add
/// [bp-6],si`); rect[4] -= si (0x3b71 `sub [bp-0x12],si`); the
/// invalidate/paint pair (0x3b74-0x3b93 — the frame's two half-rects,
/// `[bp-0x12]` = words 0..4 and `[bp-0xa]` = words 4..8
/// [VERIFY-alias]); the 0x3b99 `cmp`/`jg` re-enters while rect[4] > 0.
pub fn ord5_wipe_y<S: FormsSys>(s: &mut S, d: &FormsDgroup, step: u16) {
    let mut rect = d.rect_10c4; // 0x3b35-0x3b5f
    // si = [bp+6] with the twin's 0x3b65/0x3b69 default.
    let step = if (step as i16) <= 0 { 0xa } else { step };
    if (rect[4] as i16) > 0 {
        // 0x3b99 cmp / jg 0x3b6e
        rect[2] = rect[2].wrapping_add(step); // 0x3b6e
        rect[4] = rect[4].wrapping_sub(step); // 0x3b71
        s.wipe_paint(&rect[0..4], &rect[4..8], d.hwnd_6316); // 0x3b74-0x3b93
    }
}

/// fn [0x3c30,0x3d2f) 255B fx3 of1 — THE 13-CASE cs-JUMP-TABLE
/// DISPATCHER: chk(8); si = [bp+8], di = [bp+0xa]; push cs; call
/// 0x10b0 (the unrendered prelude, FUN_1020_10b0); bx = [bp+6];
/// bx > 0xc → 0x3cef (0x3c51 `cmp bx,0xc` / 0x3c54 `ja`); bx += bx;
/// jmp word ptr cs:[bx+0x3d2f] — the run [0x3d2f,0x3d49) 26B IS the
/// 13-word table (zero fx, cs-relative). Cases → 0x2a5d, 0x2acd (THE
/// SEGMENT GIANT), 0x346c, 0x3561, 0x35d6, 0x364c, 0x373d, 0x382d,
/// 0x391d, 0x3a0e, 0x3a96, 0x3b1f, 0x3ba7 (each arm: push di, si;
/// push cs; call; add sp,4; jmp 0x3cef). The C render renders cases
/// 0/3/11 as the ported relay/wipe pair (the 0x2a5d target's
/// relay-shape naming [VERIFY]); the rest are the case-body band's
/// phase-level targets. Epilogue 0x3cef: rect = [0x10e4..0x10ea]; the
/// invalidate/paint pair (0x3d07-0x3d25); retf.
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
            0 => ord5_relay(s, FarPtr::NULL), // 0x3c62 call 0x2a5d (the C render's relay-shape [VERIFY])
            1 => s.dispatch_case(1, m1, w2),  // 0x3c6e call 0x2acd — THE SEGMENT GIANT 2463 B
            2 => s.dispatch_case(2, m1, w2),  // 0x3c79 call 0x346c
            3 => ord5_wipe_x(s, d, 0),        // 0x3c84 call 0x3561 (0 → the 0xa default)
            4 => s.dispatch_case(4, m1, w2),  // 0x3c8f call 0x35d6
            5 => s.dispatch_case(5, m1, w2),  // 0x3c9a call 0x364c — THE 241-B LITERAL QUARTET
            6 => s.dispatch_case(6, m1, w2),  // 0x3ca5 call 0x373d
            7 => s.dispatch_case(7, m1, w2),  // 0x3cb0 call 0x382d
            8 => s.dispatch_case(8, m1, w2),  // 0x3cbb call 0x391d
            9 => s.dispatch_case(9, m1, w2),  // 0x3cc6 call 0x3a0e
            10 => s.dispatch_case(10, m1, w2), // 0x3cd1 call 0x3a96
            11 => ord5_wipe_y(s, d, 0),       // 0x3cdc call 0x3b1f
            12 => s.dispatch_case(12, m1, w2), // 0x3ce7 call 0x3ba7
            _ => {}
        }
    }
    // 0x3cef: the epilogue rect [0x10e4..0x10ea]; the paint pair.
    let rect = d.rect_10e4;
    s.wipe_paint(&rect, &rect, d.hwnd_6316); // 0x3d07-0x3d25
}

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
