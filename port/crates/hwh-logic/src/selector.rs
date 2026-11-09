//! law: the src2 SELECTOR bands (MAIN16 gids 0x1150 ord 43, 0x1168
//! ord 46, 0x1170 ord 47) — the scene-selection machinery and the
//! handler dispatch it routes through, ported function-for-function
//! from `src2/app/*.CPP` across sixteen modules:
//!
//! * band 0x1150 (ord 43, setter/handler): `NE0280` (the handler
//!   dispatch core, fns 3-8: the adopt/pick dispatcher, the 98-B
//!   reload, the 151-B opener, the 146-B literal QUAD trio) and
//!   `NF0611` (fns 9-14: the two-slot setter, the chain, the tag
//!   dispatcher, the adopt, the index reset, the 310-B EH-block ctor);
//! * band 0x1168 (ord 46, the picker/pair classes): `OQ025C` (the
//!   0x56-class ctor/dtor/assign), `OR04DC` (the DGROUP-literal picker
//!   + string builder), `OS070B` (the self-id stub + vt relay + ctor2
//!   + THE 0x894-CLASS VTABLE run), `OT0948` (the second trio),
//!     `OU0B5C` (the 0x1e-class pair + setter + lookup twins);
//! * band 0x1170 (ord 47, THE SCENE OBJECT): `OV025C` (the 0xea-class
//!   ctor), `OW061A` (dtor + mute/resume), `OX0A60` (re-route +
//!   world-pair + scene-assign), `OY0D16` (stop pair + move/flag
//!   stubs + measure), `OZ0FF6` (the ord50 setter farm + api2c),
//!   `PB114C` (the THIRTEEN 41-B setter siblings + the SIX 39-B
//!   forwarder siblings + the scroll engine), `PC13B5` (the select
//!   engine + the walker + the 494-B node builder), `PD1838` (hit-test
//!   + world gate + hit-walk + state + toggle), `PE1BD5` (grow pair +
//!     rect test + channel walker + sfx builder + find).
//!
//! The band-name law: the group is ONE machinery — the 0x1170 selector
//! (hit/select/grow/scroll/walker/build over the 0xea scene's channel
//! tables) routes every user pick through the 0x1150 handler dispatch
//! (the C's own extern table: `Ord43Route`=ord43:0x0611 = fn9,
//! `Ord43Go`=0x071a = fn10, `Ord43Go2`=0x07bc = fn11,
//! `Ord43Ping2`=0x08ce = fn12, `Ord43Ping`=0x0994 = fn14 — the Sys
//! carries the ord47-band render names with the in-band identities
//! cited), and the 0x1168 picker classes are the selection records it
//! diffuses. THE SINGLETON: the [0x2c8c] DGROUP cell — the 0xea scene
//! pointer OV025C's ctor stores and PC13B5/PD1838/PE1BD5 walk, and
//! the same cell NF0611's adopt writes (one object, three bands).
//!
//! Cross-band reconciliation (the roll-60 one-source-two-views law):
//! ord43:0x0362 = fn4 [`ord43_reload`] is the same site world.rs
//! imports as `WorldSys::f43_0362`; ord48:0x1d29/0x1d4a/0x1cd0/0x1c38/
//! 0x1d80 are world.rs's `op48_*`; ord40:0x0c72/0x0cad/0x0cff are
//! `fetch40_*`; ord34:0x0e42/0x0fa8/0x0f3c/0x10a6 are
//! `text_list_init34`/`entry_init10_ctor`/`entry_release34`/`xfer34`;
//! ord24:0x0ec1/0x07a5/0x0727 are `fetch24`/`ord24_ins`/`ord24_find`;
//! ord7:0x0ca8/0x0d36 are `ord7_add`/`ord7_rel`; str_lit1/err_fill54/
//! throw55/ord12:0x1c58/ord12:0x1d01 ride the same sites. This module
//! carries the C's OWN per-TU extern names (the C declares separate
//! externs per module); no foreign band's Sys is touched.
//!
//! Porting law (PLAN.md: port the C, don't redesign):
//! * same decomposition and names (snake_cased from the C renders),
//!   same field offsets — the 0xea scene, the 0x56 0x894-class, the
//!   0x1e 0xd1b-class and the ord43 handler object are byte-grained
//!   stores (the C mixes BYTE/WORD/LONG writes over the same
//!   addresses); u16/u32 wrap is behavior;
//! * the EH release law is the roster/world one: `EhRelease55`
//!   (ord55:0x030b) returns ax, the caller adds its movzx to the
//!   shared `textlist::Tally` (ss:[0x10] gInstCount), then the
//!   es:[bx] slot-0 call with 3 ([`SelectorSys::vt0`]) — the renders'
//!   differing movzx literals (NE0280's `w = 1`, OW061A's 0) are
//!   render keeps, the extern comment pins `+= ax`;
//! * the RP0667 literal-sibling law: the 146-B QUAD (fn6-8), the
//!   seven 41-B setters and the six 39-B forwarders (PB114C) are one
//!   shape × N with ONE call-slot variance per copy — one port each
//!   with the per-arm constants cited, NO cross-branch factoring
//!   beyond the sibling wrappers;
//! * the Z-trio twins (fns 0-2 of every band) ride constants only —
//!   the BYTE-IDENTITY placement is documented; the 0x1168 trio-2
//!   (OT0948 fns 11-13) bodies ARE rendered and ported fn-for-fn;
//! * the frame-trio buffers (the [bp-0x12] class) ride `&mut [u8]`
//!   slices; foreign string destinations ride [`FarPtr`] forms of the
//!   same ord34 sites (`*_ptr` methods); frame addresses passed as
//!   far pointers (the load7 `&big`, the err cells, fn9's
//!   `[bp-0x38]/[bp-0x3c]` extent slots) ride [`fp_frame`] tags;
//! * foreign bands (ord1/2/5/7/12/13/14/18/21/24/34/35/37/38/40/42/
//!   44/45/48/50/51/54/55 + the [0x4f0c] APIVTBL slots + the scroll
//!   engine's far callbacks) are the [`SelectorSys`] trait — one
//!   method per rendered call, every doc citing its seg:fn + the
//!   call-site `add sp,N`; contracts are exactly what the call sites
//!   pin — every former `[VERIFY]` site in this module is
//!   byte-resolved or carries its byte cite (round 83, the MAIN16
//!   0x1150/0x1168/0x1170 NE decode + the DGROUP image).
#![allow(dead_code)]

use crate::actor::{Far, FarPtr, Heap, Obj};
use crate::textlist::Tally;
use crate::world::FieldAddr;

// ---------------------------------------------------------------------------
// Constants (stamps, DGROUP cells, EH cells, geometry — each with its
// src2 cite).
// ---------------------------------------------------------------------------

/// The 0x894-class stamps (OQ025C header OBJECT LAW: `[obj+0x00] =
/// 0x894` (class id), `[obj+0x02] = ord46:0x088c` (the vtable; the
/// 188-B run [0x088c,0x0948) 30 fx); the embedded pair `[obj+0x18] =
/// 0x8f0` / `[obj+0x1a] = 0x088c`).
pub const CLASS_894: u16 = 0x894;
pub const VT_088C: u16 = 0x088c;
pub const PAIR_8F0: u16 = 0x8f0;

/// The 0x1e-class stamps (OU0B5C fn13: `[p+2] = ord46:0x0d13` (the
/// 24-B SMALL VTABLE run [0x0d13,0x0d2b) 5 fx), `[p] = 0xd1b`).
pub const CLASS_D1B: u16 = 0xd1b;
pub const VT_0D13: u16 = 0x0d13;

/// The 0xea scene-object stamps (OV025C fn3: `[p+2] = ord47:0x215a`
/// (THE VTABLE RUN [0x213e,0x21fa) 188 B 22 fx), `[p] = 0x2162`).
pub const SCENE_VT_215A: u16 = 0x215a;
pub const SCENE_TAG_2162: u16 = 0x2162;

/// The DGROUP image bytes at 0x2cac (round 83): `0xffffffff` ×6 + 0 —
/// the load-time initializer the node-builder table ([`SelectorDgroup::
/// lit_2cac`]) starts from.
pub const LIT_2CAC_DGROUP: [u32; 7] =
    [0xffff_ffff, 0xffff_ffff, 0xffff_ffff, 0xffff_ffff, 0xffff_ffff, 0xffff_ffff, 0x0];

/// Object sizes (the C `New` arguments).
pub const SZ_43REC: u16 = 0x68; // the class ctor's own New: seg35:0x280 FarAlloc(0x68) (0x2a4)
pub const SZ_894: u16 = 0x56;
pub const SZ_1E: u16 = 0x1e;
pub const SZ_SCENE47: u16 = 0xea;
/// NF0611 fn14's EH block (`FarAlloc(0x68)` 0x0a13) and the builders'
/// 0x15 nodes (`New(0x15)` PC13B5 fn43 0x175a / PE1BD5 fn57 0x1f26).
pub const SZ_EH_68: u16 = 0x68;
pub const SZ_NODE_15: u16 = 0x15;

/// The 0x1168 picker's two form cells (OR04DC fn6 0x050f/0x0516 dx:ax
/// literal select), the load7 literal (fn7 0x2c71) and the ctor2
/// named-object cell (fn10 0x2c7f).
pub const DG_2C66: u16 = 0x2c66;
pub const DG_2C6B: u16 = 0x2c6b;
pub const DG_2C71: u16 = 0x2c71;
pub const DG_2C7F: u16 = 0x2c7f;
/// The EH cells: 0x2c66 (the 0x1168 trio-1 TU), 0x2c88 (the trio-2 TU
/// — also fn15's NULL-assert arg), 0x2c8c (the 0x1150/0x1170 TU cell
/// AND the scene singleton cell), 0x2c8e (the singleton hi word
/// PB114C pushes).
pub const EH_CELL_2C66: u16 = 0x2c66;
pub const EH_CELL_2C88: u16 = 0x2c88;
pub const DG_SINGLETON_2C8C: u16 = 0x2c8c;
pub const DG_SINGLETON_2C8E: u16 = 0x2c8e;
/// THE BUILD-TAG CELL [0x2106] (NF0611 fn14 reads it; OX0A60 fn9
/// passes it; `== 0x2c` is the actor band's law).
pub const DG_BUILD_TAG_2106: u16 = 0x2106;
/// The world-handle dword [0x4f50]/[0x4f52], the script-window pair
/// [0x4f4c], the DGROUP list head [0x4f44]/[0x4f46] and the APIVTBL
/// [0x4f0c].
pub const DG_WORLD_4F50: u16 = 0x4f50;
pub const DG_WORLD_4F52: u16 = 0x4f52;
pub const DG_SCRIPTWIN_4F4C: u16 = 0x4f4c;
pub const DG_LIST_4F44: u16 = 0x4f44;
pub const DG_LIST_4F46: u16 = 0x4f46;
pub const DG_APIVTBL_4F0C: u16 = 0x4f0c;
/// The ord12 0xffff/0xffff cell (OZ0FF6 fn18 0x103d).
pub const DG_CELL_1DAB: u16 = 0x1dab;

/// The Xfer34 DGROUP literal targets (OV025C ctor 0x2cc4, resume
/// 0x2cc5, reset18 0x2cc6 — the scene-string cells).
pub const DG_2CC4: u16 = 0x2cc4;
pub const DG_2CC5: u16 = 0x2cc5;
pub const DG_2CC6: u16 = 0x2cc6;

/// The throw-path literals (OR04DC fn7 0x1bbf / OS070B fn10 0x19d1,
/// the ord8 cells).
pub const LIT_1BBF: i32 = 0x1bbf;
pub const LIT_19D1: i32 = 0x19d1;

/// The APIVTBL +0x34 call's constant first word (OV025C ctor / OY0D16
/// fn10 push 0x3b9; fn11 pushes 1).
pub const API34_TAG_3B9: u16 = 0x3b9;

/// The OV025C GEOMETRY TABLE (fn3 0x040a-0x050d): (offset, word1,
/// word2) rows — six 0x11c rows at +0xd2..+0xe6 and seven 0x15f rows
/// at +0xb6..+0xce, each pair's second word stepping 0x61 / 0x53.
pub const GEOM_ROWS_11C: [(u16, u16, u16); 6] = [
    (0xd2, 0x11c, 0xf),
    (0xd6, 0x11c, 0x70),
    (0xda, 0x11c, 0xd1),
    (0xde, 0x11c, 0x132),
    (0xe2, 0x11c, 0x193),
    (0xe6, 0x11c, 0x1f4),
];
pub const GEOM_ROWS_15F: [(u16, u16, u16); 7] = [
    (0xb6, 0x15f, 0xe),
    (0xba, 0x15f, 0x61),
    (0xbe, 0x15f, 0xb4),
    (0xc2, 0x15f, 0x107),
    (0xc6, 0x15f, 0x15a),
    (0xca, 0x15f, 0x1ad),
    (0xce, 0x15f, 0x200),
];
/// The two `+= 0x32` bumps (fn3 0x050e-0x0540; the render bumps ALL
/// rows: loop1 si<6 over +0xd2, loop2 si<7 over +0xb6 — the header
/// census's `0..5`/`0..6` summary disagrees, the render wins).
pub const GEOM_BUMP: u16 = 0x32;

/// The Ord12Cell rows (OV025C fn3 @0x031a-0x03b3: p+0x5a ids
/// 0x14d/0x16c/0x190/0x1af with vt args 0x1469/0x14ca/0x1bd5/0x1c36).
/// Round 83 (the seg12:0x1834 call wires): rows 3/4 carry the SAME
/// cell words as rows 1/2 — row 3 pushes 0x3df/0x3e0/0x3e1 (0x036e-
/// 0x0374), row 4 pushes 0x3e2/0x3e3/0x3e4 (0x0395-0x039b); every row
/// also pushes the -1/-1 pair and the literal 0x25c callback word.
/// The "3rd/4th call's cell words unrendered [VERIFY]" row closes.
pub const ORD12CELL_ROWS: [(u16, i32, i32, [u16; 3]); 4] = [
    (0x5a, 0x14d, 0x1469, [0x3df, 0x3e0, 0x3e1]),
    (0x64, 0x16c, 0x14ca, [0x3e2, 0x3e3, 0x3e4]),
    (0x6e, 0x190, 0x1bd5, [0x3df, 0x3e0, 0x3e1]),
    (0x78, 0x1af, 0x1c36, [0x3e2, 0x3e3, 0x3e4]),
];

/// The far-callback cells (the scroll engine's fn-pointer arguments):
/// PB114C fn39/41 pass (walker15 = ord47:0x154f, top = ord47:0x1876);
/// PE1BD5 fn52/54 pass (walker82 = ord47:0x1d5a, top2101 =
/// ord47:0x2101). Far pointers in seg 0x1170.
pub const CB_WALKER15: FarPtr = FarPtr(0x1170_154f);
pub const CB_TOP: FarPtr = FarPtr(0x1170_1876);
pub const CB_WALKER82: FarPtr = FarPtr(0x1170_1d5a);
pub const CB_TOP2101: FarPtr = FarPtr(0x1170_2101);

/// A frame-address tag for the far pointers the C forms over ss
/// locals (the load7 `&big` [bp-0xb4], the err cells [bp-0x34],
/// fn9's extent slots [bp-0x38]/[bp-0x3c]) — 0xfffe:tag, never
/// dereferenced by the port (the mock records the tag).
pub fn fp_frame(tag: u16) -> FarPtr {
    FarPtr(0xfffe_0000 | tag as u32)
}

/// A sub-object far pointer (`(char far *)obj + off` — the port's
/// linear handle + offset form).
fn at(obj: Far, off: u16) -> FarPtr {
    FarPtr(obj.wrapping_add(off as u32))
}

// ---------------------------------------------------------------------------
// Byte-grained stores (the world.rs byte_store law).
// ---------------------------------------------------------------------------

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
            /// The `*(void far * far *)` far-slot read (the packed
            /// value; channel slots carry the port's heap handles).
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

/// The ord43 handler object (band 0x1150 `this`): field map pinned by
/// the NE0280/NF0611 renders — +0x08 the far list slot, +0x0c the
/// LONG item count (fn9's loop bound), +0x2c the LONG EH block (the
/// fn3 pick release / fn14 ctor swap), +0x64 the WORD index (fn3 dec
/// / fn13 reset), +0x66 the WORD pick mode (fn3's Find key). The ctor
/// is out-of-band seg35:0x280 (KM0280 fn3 `SceneNew`, the 0x68
/// selection-scene class): the null arm news EXACTLY 0x68
/// (`FarAlloc(0x68)` seg1:0x402a at 0x2a4; the KO0850 0x868 /
/// KX1B5B 0x1b81 twins) — cb 0x68 pinned; the ctor zero-fills 0x12
/// words, stamps {0x21fa,sel} + {0x225a,sel} at +0/+2/+0x18/+0x1a,
/// ListNews +0x44/+0x54, and SceneFree (seg35:0x4b7) releases +0x64
/// — the +0x64/+0x66 tail words land inside the 0x68 cb.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Rec43(pub [u8; SZ_43REC as usize]);
byte_store!(Rec43, SZ_43REC as usize);

/// The 0x56 0x894-class (OQ025C fn3 `New86(0x56)`): +0x00/+0x02 the
/// stamp pair, +0x18/+0x1a the embedded pair, +0x44 the payload word,
/// +0x46 the embedded string buffer (the trio assign target).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Class894(pub [u8; SZ_894 as usize]);
byte_store!(Class894, SZ_894 as usize);

/// The 0x1e 0xd1b-class (OU0B5C fn13 `New30(0x1e)`): +0x00/+0x02 the
/// stamp pair; fn15's setter writes +0x08 (the arg) and +0x0e (the
/// Xfer34 target).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Class1e(pub [u8; SZ_1E as usize]);
byte_store!(Class1e, SZ_1E as usize);

/// The 0xea scene object (OV025C fn3 `New(0xea)`), field map pinned
/// by the band renders:
///
/// | offset | field |
/// |---|---|
/// | +0x00/+0x02 | the stamp pair (0x2162 / vt 0x215a) |
/// | +0x04/+0x06 | the handle dword (fn17 set50's `this` handle) |
/// | +0x08/+0x0a | the key dword (the ord43 route key; find203d's list) |
/// | +0x10/+0x12 | the position words (fn12 move adds dx/dy) |
/// | +0x14 | the gate word (fn6 resume / fn14 rel-gate / fn47 world) |
/// | +0x18/+0x1a | the two channel counts (fn61/fn46 getters; +0x18 is grow52's scroll target, +0x1a scroll39's) |
/// | +0x1c | the Xfer34 string slot (0x2cc4/0x2cc5/0x2cc6) |
/// | +0x2c/+0x2f | the mute word / the state byte (fn8/fn9/fn49; ctor stores 4 at +0x2c) |
/// | +0x34/+0x38 | the extent dwords (fn8/fn9's Ord42 fills) |
/// | +0x30 | the Ord48Ctor sub-object |
/// | +0x3c/+0x4b | the two Ord12Pair cells (+0x4b is the APIVTBL cell pair `q`) |
/// | +0x5a/+0x64/+0x6e/+0x78 | the four Ord12Cell rows |
/// | +0x82..+0x9e | the SEVEN 0x82-channel far slots (si*4) |
/// | +0x9e..+0xb6 | the SIX 0x9e-channel far slots |
/// | +0xb6..+0xd2 | the 0x15f geometry rows |
/// | +0xd2..+0xea | the 0x11c geometry rows |
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Scene47(pub [u8; SZ_SCENE47 as usize]);
byte_store!(Scene47, SZ_SCENE47 as usize);

/// The DGROUP cells the three bands own (the WorldDgroup field law).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SelectorDgroup {
    /// THE SINGLETON [0x2c8c] (a far pointer cell): OV025C fn3 stores
    /// the scene, OW061A fn4 clears it, PC13B5/PD1838/PE1BD5 walk it,
    /// NF0611 fn12 writes its +0x2c word.
    pub cell_2c8c: FarPtr,
    /// The singleton hi word [0x2c8e] (PB114C's dword pushes).
    pub cell_2c8e: u16,
    /// THE BUILD-TAG CELL [0x2106] (NF0611 fn14 reads; OX0A60 fn9
    /// passes; the actor band's `== 0x2c` law).
    pub build_tag_2106: u16,
    /// The script-window pair [0x4f4c] (NF0611 fn11; PD1838 fn47's
    /// null gate; its +0x1c is the Ord37Get handle).
    pub scriptwin_4f4c: FarPtr,
    /// The world-handle dword [0x4f50]/[0x4f52].
    pub world_4f50: u16,
    pub world_4f52: u16,
    /// The DGROUP dword list head [0x4f44]/[0x4f46].
    pub list_4f44: u16,
    pub list_4f46: u16,
    /// The APIVTBL [0x4f0c].
    pub apivtbl_4f0c: FarPtr,
    /// The node-builder literal table at DGROUP 0x2cac (PC13B5 fn43
    /// 0x1697: `[di*4+0x2cac]`, di 0..7). Round 83 (the MAIN16 DGROUP
    /// image, data seg 57): the seven dwords are `0xffffffff` ×6 then
    /// `0x00000000` — the "bytes unpinned [VERIFY]" row closes (see
    /// [`LIT_2CAC_DGROUP`]; the runtime writes land through fn43).
    pub lit_2cac: [u32; 7],
    /// The sfx-builder literal table at DGROUP 0x2c90 (PE1BD5 fn57
    /// 0x1ea2: `[di*4+0x2c90]`) — same law.
    pub lit_2c90: [u32; 7],
}

impl Default for SelectorDgroup {
    fn default() -> Self {
        SelectorDgroup {
            cell_2c8c: FarPtr::NULL,
            cell_2c8e: 0,
            build_tag_2106: 0,
            scriptwin_4f4c: FarPtr::NULL,
            world_4f50: 0,
            world_4f52: 0,
            list_4f44: 0,
            list_4f46: 0,
            apivtbl_4f0c: FarPtr::NULL,
            lit_2cac: [0; 7],
            lit_2c90: [0; 7],
        }
    }
}

impl SelectorDgroup {
    /// The packed world pair `((LONG)[0x4f52] << 16) | [0x4f50]` (the
    /// `actor::WORLD_PAIR` datum).
    pub fn world_pair(&self) -> FarPtr {
        FarPtr(((self.world_4f52 as u32) << 16) | self.world_4f50 as u32)
    }
    /// The singleton's scene handle (the value the walkers deref; the
    /// C would fault on the 0 cell — the port's callers seed it).
    pub fn singleton(&self) -> Far {
        self.cell_2c8c.0 as Far
    }
}

// ---------------------------------------------------------------------------
// The SelectorSys trait — the C's own per-TU extern table (the three
// bands' foreign surfaces). Every method cites the seg:fn the C calls
// + the call-site `add sp,N`; contracts are exactly what the call
// sites pin.
// ---------------------------------------------------------------------------
#[allow(clippy::too_many_arguments)]
pub trait SelectorSys {
    // -- seg1: the far heap (New/New86/New30/FarAlloc = 0x402a;
    //    Delete1 = 0x3f8a) + the CRT CHK.
    /// `FarAlloc(cb)` (ord1:0x402a add sp,2) — `None` models the 0:0
    /// return; every C null arm rides.
    fn far_alloc(&mut self, heap: &mut Heap, cb: u16) -> Option<Far>;
    /// `Delete1(p)` (ord1:0x3f8a add sp,4).
    fn delete1(&mut self, p: Far);
    /// `Chkstk1(cb)` (ord1:0x4106 — the CRT stack probe; inert).
    fn chkstk1(&mut self, cb: u16);

    // -- seg55/54: the EH faces -------------------------------------------
    /// `TrioReg55()` (ord55:0x0000 — the Z-trio/EH registration).
    fn trio_reg55(&mut self);
    /// `EhRelease55(old)` (ord55:0x030b add sp,6) — returns ax; the
    /// caller adds the movzx to gInstCount (the sub-TU release law).
    fn eh_release55(&mut self, old: FarPtr) -> u16;
    /// `ErrFill54(err, a..f)` (ord54:0x0f2e add sp,4 — OR04DC fn7).
    fn err_fill54(&mut self, err: FarPtr, a: i32, b: i32, c: i32, d: u16, e: i32, f: i32);
    /// `ErrFill54(err, a..f)` (ord54:0x0eeb add sp,4 — OS070B fn10's
    /// second site, the render's `ErrFill54b`).
    fn err_fill54_eeb(&mut self, err: FarPtr, a: i32, b: i32, c: i32, d: u16, e: i32, f: i32);
    /// `Throw55(err, id)` (ord55:0x18c9 add sp,0x1a).
    fn throw55(&mut self, err: FarPtr, id: i32);
    /// the NULL-assert arg row (OU0B5C fn15 0x0c51: `push ds; push
    /// 0x2c88` — the EH cell as the assert argument; the assert call
    /// itself is unrendered).
    fn null_assert_arg(&mut self, cell: u16);

    // -- foreign far-field access (the deref-through-arg law) -------------
    /// `*(WORD far *)` — build43's `[p64+4]`, fn47's `[w2+0x14]`.
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16;
    /// `*(LONG far *)` — find203d's `[q+4]` bound, the +8/+0xa pair
    /// reads.
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32;
    /// `*(void far * far *)` — build43's `[r+0x64]`, fn9's pair slots.
    fn read_ptr_field(&mut self, p: FarPtr, off: u16) -> FarPtr;
    /// `*(WORD far *) =` — NF0611 fn9's pair/r2 stores, fn12's
    /// `[2c8c]+0x2c` store.
    fn write_word_field(&mut self, p: FarPtr, off: u16, v: u16);
    /// `*(void far * far *) =` — fn9's +6 slot fills.
    fn write_ptr_field(&mut self, p: FarPtr, off: u16, v: FarPtr);

    // -- the vt families ---------------------------------------------------
    /// the es:[bx] slot-0 release call with 3 (the `vt[0] call 3`
    /// walks: NE0280 fn3, OW061A fn4, PC13B5 fn42, PE1BD5 fn56).
    fn vt0(&mut self, obj: FarPtr, three: u16);
    /// the `vt new->[+0x34]()` calls (NF0611 fn14 0x0a74/0x0aa6,
    /// add sp,4).
    fn vt_slot34(&mut self, obj: FarPtr);
    /// the two-slot vt dispatch (NE0280 fn3: the r->[+4] fetch then
    /// the r->[+0x10] call -> q).
    fn vt_slot(&mut self, obj: FarPtr, slot: u16) -> FarPtr;
    /// the APIVTBL +0x34 slot ([0x4f0c]; OV025C ctor 0x055f, OY0D16
    /// fn10 0x0d4a / fn11 0x0e34 — callee pops 6).
    fn apivtbl34(&mut self, a: u16, b: u16, w: u16);
    /// the APIVTBL +0x2c slot ([0x4f0c]; OZ0FF6 fn18 0x1051 — callee
    /// pops 0xa; args (a, b) = [this+0x44]/[this+0x46], cell = the
    /// ord12:0x1dab cell, w = the n arg).
    fn apivtbl2c(&mut self, a: u16, b: u16, cell: u16, w: u16);
    /// the scroll engine's far callback (`lcall [bp+0x12]` / `[bp+
    /// 0x16]`, PB114C fn36 0x137e/0x138e/0x13ad) — returns ax.
    fn far_callback(&mut self, cb: FarPtr) -> u16;

    // -- seg2/seg21/seg42/seg40: the find/handle fetchers ------------------
    /// `Find43(lst, prev, zero, key, mode)` (ord2:0x119e add sp,0x10 —
    /// the 6-word Find form; NE0280 fn3 pushes -1L, 0L, 7, [this+0x66]).
    fn find43(&mut self, lst: FarPtr, prev: i32, zero: i32, key: i32, mode: u16) -> FarPtr;
    /// `OrdFind42(a, b)` (ord42:0x1db5, plain `retf` — caller cleans
    /// 8). a = the searched list: the callee runs Extents(0x3be5) /
    /// Move3(0x3c46) over it and reads [a+0x84] flag / [a+0x2c]
    /// fallback UNCONDITIONALLY (0x1de7/0x1e2a), so a is never null.
    /// b = an OPTIONAL OUT pair: read as the dword at [bp+0xa] and,
    /// when non-zero, *(b) = the found start (0x1e3e cmp, 0x1e48
    /// store). ALL 15 sites push exactly (realptr, 0L) 8 bytes and
    /// clean `add sp,8` — the 0x1150 sites (this, 0L) (seg43 0x3fa/
    /// 0x490/0x522/0x5b4/0x632/0x746/0x85e, seg40 0xc8e, seg45 0x82c),
    /// the 0x1170 sites (worldpair/[this+8], 0L) (seg47 0xaaf/0xbd4/
    /// 0x10ba/0x16cf/0x1ad1/0x1cd3) — no frame word ever rides.
    fn ord_find42(&mut self, a: FarPtr, b: FarPtr) -> FarPtr;
    /// `Ord40Get(h)` (ord40:0x0c72 add sp,4 -> dx:ax — NF0611 fn9).
    fn ord40_get(&mut self, h: FarPtr) -> FarPtr;
    /// `Ord40Get(h)` (ord40:0x0cad add sp,4 — OX0A60 fn8's form).
    fn ord40_get_cad(&mut self, h: FarPtr) -> FarPtr;
    /// `Ord40Get2(h)` (ord40:0x0cff add sp,4 — OX0A60/PD1838/PE1BD5).
    fn ord40_get2(&mut self, h: FarPtr) -> FarPtr;
    /// `Find21(lst, key, mode)` (ord21:0x1884 add sp,0xa).
    fn find21(&mut self, lst: FarPtr, key: i32, mode: u16) -> FarPtr;
    /// `Rel21(lst, key)` (ord21:0x18fa add sp,6).
    fn rel21(&mut self, lst: FarPtr, key: u32);
    /// `Add21(lst, item)` (ord21:0x1962 add sp,8).
    fn add21(&mut self, lst: FarPtr, item: FarPtr);

    // -- seg44/seg45: the ord44/45 farm ------------------------------------
    /// `OrdTouch44(this)` (ord44:0x0b6a add sp,4).
    fn ord_touch44(&mut self, p: FarPtr);
    /// `Ord44Get(h)` (ord44:0x2a1c add sp,4 — OY0D16 fn16).
    fn ord44_get(&mut self, h: FarPtr) -> u16;
    /// `VtRelay44(h, item, flag)` (ord44:0x2c56 add sp,0xa — OS070B
    /// fn9's relay into the world-handle segment).
    fn vt_relay44(&mut self, h: FarPtr, item: FarPtr, flag: i32);
    /// `OrdReload45(this, idx)` (ord45:0x0961 add sp,8).
    fn ord_reload45(&mut self, p: FarPtr, idx: FarPtr);
    /// `OrdGate45(this, gate)` (ord45:0x047c add sp,8).
    fn ord_gate45(&mut self, p: FarPtr, gate: u16);
    /// `OrdSync45(this, idx)` (ord45:0x0536 add sp,8).
    fn ord_sync45(&mut self, p: FarPtr, idx: FarPtr);
    /// `OrdOpen45(this, a, b, c)` (ord45:0x09ce add sp,0xc).
    fn ord_open45(&mut self, p: FarPtr, a: u16, b: u16, c: u16);
    /// `OrdAdd45(this, a, b, c, d)` (ord45:0x0982 add sp,0xa).
    fn ord_add45(&mut self, p: FarPtr, a: u16, b: u16, c: u16, d: u16);
    /// `OrdAdd45(this, a, b, c, d)` (ord45:0x09a8 add sp,0xa — QUAD-2's
    /// slot).
    fn ord_add45_a8(&mut self, p: FarPtr, a: u16, b: u16, c: u16, d: u16);
    /// `OrdAdd45(this, a, b, c, d)` (ord45:0x09f7 add sp,0xa — QUAD-3's
    /// slot).
    fn ord_add45_f7(&mut self, p: FarPtr, a: u16, b: u16, c: u16, d: u16);

    // -- seg48: the ord48 family -------------------------------------------
    /// `Ord48Fill(slot, zero)` (ord48:0x105f add sp,4 -> dx:ax).
    fn ord48_fill(&mut self, slot: FarPtr, zero: u32) -> FarPtr;
    /// `S13Rel(idx, n)` (ord48:0x105f add sp,4 — PD1838 fn43's render
    /// name for the same site).
    fn s13_rel(&mut self, idx: u16, n: u16) -> FarPtr;
    /// `Ord48Base(p, a, b, c)` (ord48:0x1c38 add sp,0x10 — 8 words).
    fn ord48_base(&mut self, p: FarPtr, a: i32, b: i32, c: i32);
    /// `Ord48Ctor(p)` (ord48:0x09d2 add sp,4).
    fn ord48_ctor(&mut self, p: FarPtr);
    /// `Ord48Dtor(p, n)` (ord48:0x0a42 add sp,6).
    fn ord48_dtor(&mut self, p: FarPtr, n: u16);
    /// `Ord48Rel(p, n)` (ord48:0x1cd0 add sp,6).
    fn ord48_rel(&mut self, p: FarPtr, n: u32);
    /// `Ord48Pair(p, a, m)` (ord48:0x1d29 add sp,8).
    fn ord48_pair(&mut self, p: FarPtr, a: FarPtr, m: FarPtr);
    /// `Ord48Pair2(p, n)` (ord48:0x1d4a add sp,4).
    fn ord48_pair2(&mut self, p: FarPtr, n: FarPtr);
    /// `Ord48Put(p, sel, n)` (ord48:0x1d80 add sp,6).
    fn ord48_put(&mut self, p: FarPtr, sel: FarPtr, n: FarPtr);
    /// `Ord48Count()` (ord48:0x108d — fn45 top's count).
    fn ord48_count(&mut self) -> u16;

    // -- seg12: the ord12 op family ----------------------------------------
    /// `Ord12Gate(idx, v)` (ord12:0x1236 add sp,6).
    fn ord12_gate(&mut self, idx: FarPtr, v: u16);
    /// `Ord12Tag(idx)` (ord12:0x11fb add sp,4 -> ax).
    fn ord12_tag(&mut self, idx: FarPtr) -> u16;
    /// `Ord12Put(d, idx)` (ord12:0x0b27 add sp,8).
    fn ord12_put(&mut self, d: FarPtr, idx: FarPtr);
    /// `Ord12Fetch0641(zero)` (ord12:0x0641 add sp,2 — the stale-slot
    /// passthrough: one word cleaned, the second zero word left
    /// resident below sp, the GA01D9 law).
    fn ord12_fetch0641(&mut self, zero: u32) -> u32;
    /// `Ord12Pair(cell, a, b)` (ord12:0x1c58 add sp,0xc).
    fn ord12_pair(&mut self, cell: FieldAddr, a: u32, b: u32);
    /// `Ord12Cell(cell, id, vt, c1, c2, c3)` (ord12:0x1834 add sp,0x12
    /// — 9 words; the OV025C ctor's four rows).
    fn ord12_cell(&mut self, cell: FieldAddr, id: i32, vt: i32, c1: u16, c2: u16, c3: u16);
    /// `Ord12Rel(cell, n)` (ord12:0x1916 add sp,6).
    fn ord12_rel(&mut self, cell: FieldAddr, n: u16);
    /// `Ord12Rel2(cell, n)` (ord12:0x1d01 add sp,6).
    fn ord12_rel2(&mut self, cell: FieldAddr, n: u16);
    /// `Ord12X(cell, n)` (ord12:0x1a8e add sp,6).
    fn ord12_x(&mut self, cell: FieldAddr, n: u16);
    /// `Ord12Y(cell)` (ord12:0x1bb9 add sp,4).
    fn ord12_y(&mut self, cell: FieldAddr);
    /// `Ord12Z(cell, n)` (ord12:0x1a58 add sp,6 — fn10's stop arm).
    fn ord12_z(&mut self, cell: FieldAddr, n: u16);
    /// `Ord12Y2(cell)` (ord12:0x1b29 add sp,4 — fn11's stop arm).
    fn ord12_y2(&mut self, cell: FieldAddr);
    /// `Ord12Cell2(lo, hi)` (ord12:0x1dab — OZ0FF6 fn18 reads the
    /// 0xffff/0xffff cell; the push renders it as the two words).
    fn ord12_cell2(&mut self, lo: u16, hi: u16);

    // -- seg35: the ord35 family -------------------------------------------
    /// `Put35(node, a, b, c)` (ord35:0x0932 add sp,0xc).
    fn put35(&mut self, node: FarPtr, a: u16, b: u16, c: u16);
    /// `Put35(node, a, b, c)` (ord35:0x0b3e add sp,0xa — QUAD-1's slot).
    fn put35_b3(&mut self, node: FarPtr, a: u16, b: u16, c: u16);
    /// `Put35(node, a, b, c)` (ord35:0x0a91 add sp,0xa — QUAD-2's slot).
    fn put35_a91(&mut self, node: FarPtr, a: u16, b: u16, c: u16);
    /// `Put35(node, a, b, c)` (ord35:0x09e4 add sp,0xa — QUAD-3's slot).
    fn put35_e4(&mut self, node: FarPtr, a: u16, b: u16, c: u16);
    /// `Ord35Chain(pair, idx)` (ord35:0x0d1b add sp,8).
    fn ord35_chain(&mut self, pair: FarPtr, idx: FarPtr);
    /// `Ord35Put(pair, idx)` (ord35:0x0beb add sp,8).
    fn ord35_put(&mut self, pair: FarPtr, idx: FarPtr);
    /// `Ord35Bind(obj, tag, fresh)` (ord35:0x0280 add sp,0xa — the
    /// BUILD-TAG bind; obj is the ss-frame object).
    fn ord35_bind(&mut self, obj: &mut [u8; 0x12], tag: u16, fresh: FarPtr);

    // -- seg34: the string family (the frame-trio forms take &mut [u8];
    //    the *_ptr forms carry foreign/field destinations) --------------
    /// `Concat34(buf, src)` (ord34:0x0e42 add sp,8 — the frame form).
    fn concat34(&mut self, buf: &mut [u8], src: FarPtr);
    /// `Concat34(dst, src)` (ord34:0x0e42 — the field/foreign form:
    /// OV025C ctor's `p+0x1c`, OQ025C ctor's `p+0x46`).
    fn concat34_ptr(&mut self, dst: FieldAddr, src: FarPtr);
    /// `Cmp34(buf, mode)` (ord34:0x0f3c add sp,6 — the frame form).
    fn cmp34(&mut self, buf: &[u8], mode: u16);
    /// `Cmp34(dst, mode)` (ord34:0x0f3c — the field/foreign form:
    /// fn4's `p+0x46`, fn4-ord47's `p+0x1c`, load7's dst).
    fn cmp34_ptr(&mut self, dst: FieldAddr, mode: u16);
    /// `Assign34(buf, src)` (ord34:0x0fa8 add sp,8 — the frame form).
    fn assign34(&mut self, buf: &mut [u8], src: FarPtr);
    /// `Assign34(dst, src)` (ord34:0x0fa8 — the foreign form: load7's
    /// dst, the trio-2 bodies' `b`/`c` args).
    fn assign34_ptr(&mut self, dst: FarPtr, src: FarPtr);
    /// `Assign34(buf, src)` (ord34:0x1486 add sp,8 — OT0948's
    /// `Assign34b`).
    fn assign34_b(&mut self, buf: &mut [u8], src: FarPtr);
    /// `Xfer34(dst, src)` (ord34:0x10a6 add sp,8).
    fn xfer34(&mut self, dst: FieldAddr, src: FarPtr);
    /// `EntryAdopt34(list, entry)` (ord34:0x10a6 add sp,8 — NF0611
    /// fn12's render name for the same site).
    fn entry_adopt34(&mut self, list: FarPtr, entry: FarPtr);

    // -- seg18/seg51: the ord18 frame-object family ------------------------
    /// `Ord18Ctor(obj)` (ord18:0x0315 add sp,4 — NF0611 fn14's ctor;
    /// OX0A60 fn9 renders the same site as `Init18`).
    fn ord18_ctor(&mut self, obj: &mut [u8; 0x12]);
    /// `Ord18Dtor(obj, flag)` (ord18:0x0039 add sp,6).
    fn ord18_dtor(&mut self, obj: &mut [u8; 0x12], flag: u16);
    /// `Cmp18(buf, mode)` (ord18:0x0039 add sp,6 — OX0A60 fn9's render
    /// name for the same site).
    fn cmp18(&mut self, buf: &[u8], mode: u16);
    /// `Ord51Init(p, v)` (ord51:0x1be4 add sp,8).
    fn ord51_init(&mut self, p: FarPtr, v: i32);

    // -- seg7/seg50: the ord7/ord50 registry family ------------------------
    /// `Ord7Add(p)` (ord7:0x0ca8 add sp,4).
    fn ord7_add(&mut self, p: Far);
    /// `Ord7Rel(p, key)` (ord7:0x0d36 add sp,6).
    fn ord7_rel(&mut self, p: Far, key: u32);
    /// `Ord50Set(h, item, n)` (ord50:0x1388 add sp,6 — the world-handle
    /// segment setter).
    fn ord50_set(&mut self, h: u16, item: FarPtr, n: u16);

    // -- seg24: the array family -------------------------------------------
    /// `Ord24Get(arr, i)` (ord24:0x0ec1 add sp,8 -> dx:ax).
    fn ord24_get(&mut self, arr: FarPtr, i: i32) -> FarPtr;
    /// `Ord24Node(q, idx)` (ord24:0x0ec1 add sp,8 — PE1BD5 fn59's
    /// render name for the same site).
    fn ord24_node(&mut self, arr: FarPtr, idx: i32) -> FarPtr;
    /// `Ins24(0xc, key, item, list)` (ord24:0x07a5 add sp,0xa —
    /// OU0B5C fn18; the pushes ride (0 imm32, 0xc, key, [0x4f46],
    /// [0x4f44]) — the list dword and the trailing zero word the
    /// render's `&key` spelling papered over).
    fn ins24(&mut self, a: u16, b: u16, item: FarPtr, list: FarPtr) -> FarPtr;
    /// `Find24(a, b)` (ord24:0x0727 add sp,0xa — OU0B5C fn19).
    fn find24(&mut self, a: u16, b: u16) -> u16;

    // -- seg37/seg38/seg5/seg14: the small rollers -------------------------
    /// `Ord37Get14(h, d)` (ord37:0x1472 — the script-window handle
    /// pair cell +0x1c; dword slot).
    fn ord37_get14(&mut self, h: FarPtr, d: u32) -> FarPtr;
    /// `Ord37Get15(h, d)` (ord37:0x152a).
    fn ord37_get15(&mut self, h: FarPtr, d: u32) -> FarPtr;
    /// `Lookup38(w, n)` (ord38:0x0968 add sp,6 — OU0B5C fn15; w is the
    /// [0x4f50] deref with its +0x6a/+0x6c dword).
    fn lookup38(&mut self, w: FarPtr, n: u16) -> FarPtr;
    /// `Ord5Test(rect, q)` (ord5:0x0b5b -> dx:ax — the rect test).
    fn ord5_test(&mut self, rect: FieldAddr, q: FarPtr) -> u16;
    /// `S13Rel2(idx)` (ord14:0x0dfc add sp,2 — PE1BD5 fn57).
    fn s13_rel2(&mut self, idx: u16) -> FarPtr;
    /// `Ord14Count()` (ord14:0x0e28 — fn60 top2101's count).
    fn ord14_count(&mut self) -> u16;

    // -- seg13: the s13 sound family ---------------------------------------
    /// `S13Build(nd, key, d2, d3, d1, geom, lit, f)` (ord13:0x0186 add
    /// sp,0x16 — the node build; key is the [this+4]/+6 dword).
    #[allow(clippy::too_many_arguments)]
    fn s13_build(
        &mut self,
        nd: FarPtr,
        key: FarPtr,
        d2: i32,
        d3: i32,
        d1: i32,
        geom: i32,
        lit: i32,
        f: u16,
    );
    /// `S13Busy(h)` (ord13:0x05f0 add sp,4 — returns al).
    fn s13_busy(&mut self, h: FarPtr) -> bool;
    /// `S13Stop56(h, n)` (ord13:0x0563 add sp,6).
    fn s13_stop56(&mut self, h: FarPtr, n: u16);
    /// `S13Stop34b(h, n)` (ord13:0x034b add sp,6 — OW061A fn5's mute
    /// arm).
    fn s13_stop34_b(&mut self, h: FarPtr, n: u16);
    /// `S13Stop15b(h, n)` (ord13:0x0315 add sp,6).
    fn s13_stop15_b(&mut self, h: FarPtr, n: u16);
    /// `S13Stop34c(h, n)` (ord13:0x04f1 add sp,4 — fn6's resume arm).
    fn s13_stop34_c(&mut self, h: FarPtr, n: u16);
    /// `S13Stop15c(h, n)` (ord13:0x040f add sp,4).
    fn s13_stop15_c(&mut self, h: FarPtr, n: u16);
    /// `S13Stop34d(h, n)` (ord13:0x034b add sp,6 — PE1BD5's render
    /// name for the same 0x034b site).
    fn s13_stop34_d(&mut self, h: FarPtr, n: u16);

    // -- seg42: the world-op family ----------------------------------------
    /// `Ord42Relay(h, c, dst, w)` (ord42:0x2023 add sp,0xe — SEVEN
    /// words).
    fn ord42_relay(&mut self, h: FarPtr, c: u16, dst: FieldAddr, w: FarPtr);
    /// `Ord42Extents(h, a, b)` (ord42:0x3b9d add sp,0xc — by-value
    /// args: fn8's 0x0b5d reads, fn9's 0x0cc9 nulls, 0x0cd2's e1).
    fn ord42_extents(&mut self, h: FarPtr, a: FarPtr, b: FarPtr);
    /// `Ord42Extents(h, &a, &b)` (ord42:0x3be5 add sp,0xc — the
    /// by-reference form; returns the two dwords the callee fills
    /// into the args: fn9's 0x0c80 scene fields, 0x0c9a's frame
    /// [bp-0x38]/[bp-0x3c] slots — frame args ride [`fp_frame`] tags).
    fn ord42_extents_ref(&mut self, h: FarPtr, a: FarPtr, b: FarPtr) -> (u32, u32);
    /// `Ord42Move3(h, a, n, b)` (ord42:0x3c46 add sp,0x10).
    fn ord42_move3(&mut self, h: FarPtr, a: u32, n: u16, b: FarPtr);
    /// `Ord42Set(h, tag, buf)` (ord42:0x1e81 add sp,0xa — the
    /// BUILD-TAG cell pass).
    fn ord42_set(&mut self, h: FarPtr, tag: u16, buf: &[u8]);

    // -- the ord43 aliases (the 0x1170 bands' imports of the 0x1150
    //    dispatch — this module ports those bodies; the Sys carries
    //    the ord47 render names, the in-band identity cited) --------------
    /// `Ord43Route(key, idx)` (ord43:0x0611 add sp,6 — THIS band's fn9
    /// `ord43_set_two`).
    fn ord43_route(&mut self, key: FarPtr, idx: FarPtr);
    /// `Ord43Go(key, r)` (ord43:0x071a add sp,8 — fn10 `ord43_chain`).
    fn ord43_go(&mut self, key: FarPtr, r: FarPtr);
    /// `Ord43Go2(key, r)` (ord43:0x07bc add sp,8 — fn11
    /// `ord43_tag_put`).
    fn ord43_go2(&mut self, key: FarPtr, r: FarPtr);
    /// `Ord43Ping(h)` (ord43:0x0994 add sp,4 — fn14 `ord43_new`).
    fn ord43_ping(&mut self, h: FarPtr);
    /// `Ord43Ping2(key, dst, c)` (ord43:0x08ce add sp,0xa — fn12
    /// `ord43_adopt`).
    fn ord43_ping2(&mut self, key: FarPtr, dst: FieldAddr, c: u16);

    // -- the 0x1168 Z-trio twins (ord46:0x0048/0x01d9 — the
    //    BYTE-IDENTITY renders by reference to the PROVEN GA0048
    //    trio; core.rs carries the proven body, this band far-calls
    //    its placement) ---------------------------------------------------
    /// `Ord46Trio0(a, b)` (ord46:0x0048 — the twin Z1 body).
    fn ord46_trio0(&mut self, a: &mut [u8; 0x12], b: &mut [u8; 0x12]);
    /// `Ord46Trio2(a, m, b)` (ord46:0x01d9 — the twin Z3 body; a is
    /// the +0x2c field address).
    fn ord46_trio2(&mut self, a: FieldAddr, m: u16, b: &mut [u8; 0x12]);
    /// `StrLit1(dst, n, lit)` (ord1:0x2bdf add sp,0xc — the literal
    /// ctor; the mock writes the result header into dst).
    fn str_lit1(&mut self, dst: &mut [u8], n: i32, lit: FarPtr);
    /// `StrCtor(dst, out, cell, n)` (ord1:0x2c65 add sp,0x10 — the
    /// named-object string ctor; dst is the p+0x44 field, out the
    /// &q frame slot; returns ax).
    fn str_ctor(&mut self, dst: FieldAddr, out: FarPtr, cell: FarPtr, n: i32) -> u16;
}

// ---------------------------------------------------------------------------
// Band 0x1150 (ord 43) — the handler dispatch (NE0280 fns 3-8 +
// NF0611 fns 9-14).
// ---------------------------------------------------------------------------

/// NE0280 fn3 `OrdPick43` @ 0x0280 (226 B) — the adopt/pick
/// dispatcher: TrioReg55, the 6-word Find (key 7, mode [this+0x66]),
/// the two-slot vt dispatch -> q, `[this+0x64] = q - 1` (u16 wrap),
/// then the +0x2c EH release ladder (the roster law: release, the
/// movzx tally rider, the vt[0] call 3) and the unconditional zero
/// store.
pub fn ord43_pick(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    this: Far,
    idx: FarPtr,
) {
    let _ = idx; // the render's arg; the body reads only [this+0x66]
    sys.trio_reg55(); //                                   0x0299
    let mode = heap.rec43(this).expect("the ord43 rec").word(0x66);
    let r = sys.find43(
        FarPtr(this), //                              0x02b1 add sp,0x10
        -1,
        0,
        7,
        mode,
    );
    let mut q = FarPtr::NULL; //                       0x02f2 slot result
    if r != FarPtr::NULL {
        // 0x02c5-0x02ef: the r->[+4] vt fetch then the r->[+0x10] vt
        // call -> q (the two es:[bx] dispatch slots).
        sys.vt_slot(r, 4);
        q = sys.vt_slot(r, 0x10);
    }
    {
        let o = heap.rec43_mut(this).expect("the ord43 rec");
        o.set_word(0x64, (q.0 as u16).wrapping_sub(1)); // 0x02fe dec ax
    }
    let keep = heap.rec43(this).expect("the ord43 rec").dword(0x2c); // 0x0303
    if keep != 0 {
        //                                0x030b FLAG
        let ax = sys.eh_release55(FarPtr(keep)); //    0x031a add sp,6
        tally.0 += ax as i32; //                       0x0326 movzx add
        sys.vt0(FarPtr(keep), 3); //                   0x032f-0x0345 (the render's
        // second EhRelease55 line is the es:[bx] slot)
    }
    heap.rec43_mut(this)
        .expect("the ord43 rec")
        .set_dword(0x2c, 0); //                        0x034c (unconditional)
}

/// NE0280 fn4 `OrdReload43` @ 0x0362 (98 B) — the zero-frame reload:
/// OrdReload45, OrdGate45(7), OrdSync45, then the touch gated on the
/// byte arg. THE PUSH-CS TARGET: ord43:0x0362 is the site world.rs
/// imports as `f43_0362` and fns 10/11 near-call.
pub fn ord43_reload(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, idx: FarPtr, touch: u8) {
    let _ = heap;
    sys.ord_reload45(FarPtr(this), idx); //               0x0380 add sp,8
    sys.ord_gate45(FarPtr(this), 7); //                   0x0391 add sp,8
    sys.ord_sync45(FarPtr(this), idx); //                 0x03a5 add sp,8
    if touch != 0 {
        //                                        0x03ac cmp byte,0
        sys.ord_touch44(FarPtr(this)); //                 0x03b9 add sp,4
    }
}

/// NE0280 fn5 `OrdOpen43` @ 0x03c4 (151 B) — the opener: OrdOpen45,
/// the find, Put35 into the pair, gate 3, sync, touch.
pub fn ord43_open(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, a: u16, b: u16, c: u16) {
    let _ = heap;
    sys.ord_open45(FarPtr(this), a, b, c); //             0x03e9 add sp,0xc
    let pair = sys.ord_find42(FarPtr(this), FarPtr::NULL); // 0x03fa
    sys.put35(pair, a, b, c); //                          0x041a add sp,0xc
    sys.ord_gate45(FarPtr(this), 3); //                   0x042b add sp,8
    sys.ord_sync45(FarPtr(this), pair); //                0x043f add sp,8
    sys.ord_touch44(FarPtr(this)); //                     0x0451 add sp,4
}

/// NE0280 fn6 `OrdQuad1` @ 0x045b (146 B) — QUAD-1: the ord45:0x0982
/// add slot, the ord35:0x0b3e put slot, gate 2 (the RP0667 law: the
/// 146-B QUAD differs only in its three call slots, NO cross-branch
/// factoring).
pub fn ord43_quad1(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, a: u16, b: u16, c: u16) {
    let _ = heap;
    let si = c; //                                        0x046e mov si,[bp+0xe]
    sys.ord_add45(FarPtr(this), a, b, si, si); //         0x047f add sp,0xa
    let pair = sys.ord_find42(FarPtr(this), FarPtr::NULL); // 0x0490
    sys.put35_b3(pair, a, b, si); //                      0x04ab add sp,0xa
    sys.ord_gate45(FarPtr(this), 2); //                   0x04bc add sp,8
    sys.ord_sync45(FarPtr(this), pair); //                0x04d0 add sp,8
    sys.ord_touch44(FarPtr(this)); //                     0x04dd add sp,4
}

/// NE0280 fn7 `OrdQuad2` @ 0x04ed (146 B) — QUAD-2: the ord45:0x09a8
/// add slot, the ord35:0x0a91 put slot, gate 4.
pub fn ord43_quad2(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, a: u16, b: u16, c: u16) {
    let _ = heap;
    let si = c; //                                        0x0500
    sys.ord_add45_a8(FarPtr(this), a, b, si, si); //      0x0511 add sp,0xa
    let pair = sys.ord_find42(FarPtr(this), FarPtr::NULL); // 0x0522
    sys.put35_a91(pair, a, b, si); //                     0x053d add sp,0xa
    sys.ord_gate45(FarPtr(this), 4); //                   0x054d add sp,8
    sys.ord_sync45(FarPtr(this), pair); //                0x0562 add sp,8
    sys.ord_touch44(FarPtr(this)); //                     0x0570 add sp,4
}

/// NE0280 fn8 `OrdQuad3` @ 0x057f (146 B) — QUAD-3: the ord45:0x09f7
/// add slot, the ord35:0x09e4 put slot, gate 0x13.
pub fn ord43_quad3(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, a: u16, b: u16, c: u16) {
    let _ = heap;
    let si = c; //                                        0x0592
    sys.ord_add45_f7(FarPtr(this), a, b, si, si); //      0x05a3 add sp,0xa
    let pair = sys.ord_find42(FarPtr(this), FarPtr::NULL); // 0x05b4
    sys.put35_e4(pair, a, b, si); //                      0x05cf add sp,0xa
    sys.ord_gate45(FarPtr(this), 0x13); //                0x05df add sp,8
    sys.ord_sync45(FarPtr(this), pair); //                0x05f4 add sp,8
    sys.ord_touch44(FarPtr(this)); //                     0x0602 add sp,4
}

/// NF0611 fn9 `OrdSetTwo43` @ 0x0611 (265 B) — the two-slot setter:
/// the find pair and the Ord40Get record both get di at +4 and the
/// Ord48Fill pair at +6, gate 0x12, then the [this+0x0c] sync loop.
/// THE ORD43:0x0611 ALIAS: the 0x1170 band imports this as
/// `Ord43Route`.
pub fn ord43_set_two(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, val: u16) {
    let di = val; //                                      0x0625
    let pair = sys.ord_find42(FarPtr(this), FarPtr::NULL); // 0x0632
    sys.write_word_field(pair, 4, di); //                 0x0654
    let slot4 = sys.read_ptr_field(pair, 4);
    let filled = sys.ord48_fill(slot4, 0); //             0x0662
    sys.write_ptr_field(pair, 6, filled); //              +6..+8
    let r2 = sys.ord40_get(FarPtr(this)); //              0x067e add sp,4
    sys.write_word_field(r2, 4, di); //                   0x0691
    let slot4b = sys.read_ptr_field(r2, 4);
    let filled2 = sys.ord48_fill(slot4b, 0); //           0x069f
    sys.write_ptr_field(r2, 6, filled2); //               +6..+8
    sys.ord_gate45(FarPtr(this), 0x12); //                0x06bb add sp,8
    let count = heap.rec43(this).expect("the ord43 rec").dword(0xc);
    let mut si: u16 = 0; //                               0x06c2
    while (si as i16 as i32) < count as i32 {
        //                                0x06f5 movsx/jb
        let item = sys.ord24_get(
            heap.rec43(this).expect("the ord43 rec").far_slot(8),
            si as i16 as i32,
        ); //                                               0x06dd add sp,8
        sys.ord_sync45(FarPtr(this), item); //            0x06ed add sp,8
        si = si.wrapping_add(1);
    }
    sys.ord_touch44(FarPtr(this)); //                     0x070a add sp,4
}

/// NF0611 fn10 `OrdChain43` @ 0x071a (162 B) — the chain: gate(idx,0),
/// the find, Ord35Chain, the stale-slot fetch (ONE word cleaned, the
/// second zero word left resident — the GA01D9 law), then fn4 as the
/// push-cs NEAR call with the parked dx:ax pair as idx. THE
/// ORD43:0x071A ALIAS: imported as `Ord43Go`.
pub fn ord43_chain(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, idx: FarPtr) {
    sys.ord12_gate(idx, 0); //                            0x0735 add sp,6
    let pair = sys.ord_find42(FarPtr(this), FarPtr::NULL); // 0x0746
    sys.ord35_chain(pair, idx); //                        0x0760 add sp,8
    let keep = sys.ord12_fetch0641(0); //                 0x076c add sp,2
    ord43_reload(heap, sys, this, FarPtr(keep), 0); //    0x077c NEAR e8 e3 fb
    // (five words cleaned: keep pair + this pair + the stale zero)
    sys.ord_gate45(FarPtr(this), 3); //                   0x078b add sp,8
    sys.ord_sync45(FarPtr(this), idx); //                 0x07a0 add sp,8
    sys.ord_touch44(FarPtr(this)); //                     0x07ae add sp,4
}

/// NF0611 fn11 `OrdTagPut43` @ 0x07bc (274 B) — the tag dispatcher:
/// t = Ord12Tag(idx); t == 2 -> Ord37Get14 else Ord37Get15 on the
/// script-window +0x1c handle; the 66-form dword pack -> r;
/// Ord12Put(&r, idx); gate(idx, 1); the find; Ord35Put; fn4; gate 3;
/// sync; touch. THE ORD43:0x07BC ALIAS: imported as `Ord43Go2`.
pub fn ord43_tag_put(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    dg: &mut SelectorDgroup,
    this: Far,
    idx: FarPtr,
) {
    let t = sys.ord12_tag(idx); //                        0x07d5 add sp,4
    let d = idx.0; //                                     0x07e1 the [bp+0xa] dword
    let r: u32 = if t == 2 {
        //                                0x07dc cmp ax,2
        sys.ord37_get14(at(dg.scriptwin_4f4c.0 as Far, 0x1c), d).0 // 0x07fb
    } else {
        sys.ord37_get15(at(dg.scriptwin_4f4c.0 as Far, 0x1c), d).0 // 0x081d
    };
    sys.ord12_put(FarPtr(r), idx); //                     0x083d add sp,8
    sys.ord12_gate(idx, 1); //                            0x084d add sp,6
    let pair = sys.ord_find42(FarPtr(this), FarPtr::NULL); // 0x085e
    sys.ord35_put(pair, idx); //                          0x0877 add sp,8
    ord43_reload(heap, sys, this, idx, 0); //             0x088e NEAR e8 d1 fa
    sys.ord_gate45(FarPtr(this), 3); //                   0x089d add sp,8
    sys.ord_sync45(FarPtr(this), idx); //                 0x08b1 add sp,8
    sys.ord_touch44(FarPtr(this)); //                     0x08c0 add sp,4
}

/// NF0611 fn12 `OrdAdopt43` @ 0x08ce (80 B) — the adopt: the
/// DGROUP literal-address row (`ax = [0x2c8c] + 0x1c`), then
/// `[0x2c8c]->[+0x2c] = tag`. THE ORD43:0x08CE ALIAS: imported as
/// `Ord43Ping2`.
pub fn ord43_adopt(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    dg: &mut SelectorDgroup,
    this: Far,
    tag: u16,
) {
    let list = heap.rec43(this).expect("the ord43 rec").far_slot(8);
    sys.entry_adopt34(list, at(dg.cell_2c8c.0 as Far, 0x1c)); // 0x08ff add sp,8
    sys.write_word_field(dg.cell_2c8c, 0x2c, tag); //     0x0913
}

/// NF0611 fn13 `OrdReset43` @ 0x091e (30 B) — the index reset:
/// `[this+0x64] = 0` (zero-frame; NON-EH beyond the CHK).
pub fn ord43_reset(heap: &mut Heap, this: Far) {
    heap.rec43_mut(this)
        .expect("the ord43 rec")
        .set_word(0x64, 0); //                                0x0932
}

/// NF0611 fn14 `OrdNew43` @ 0x0994 (310 B) — the EH-block ctor: the
/// frame obj, the old +0x2c release ladder, `FarAlloc(0x68)`, the
/// BUILD-TAG bind ([0x2106]) with the −0x19 refund, the swap, the two
/// vt +0x34 calls, Ord51Init(-1), the obj dtor. THE ORD43:0x0994
/// ALIAS: imported as `Ord43Ping`. (The EH state-cell ladder
/// 6->0xe->0x16->0xe->0x26->0x1e->0xe rides the comments.)
pub fn ord43_new(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    dg: &mut SelectorDgroup,
    this: Far,
) -> FarPtr {
    let mut obj = [0u8; 0x12];
    sys.ord18_ctor(&mut obj); //                          0x09bc add sp,4
    let old = heap.rec43(this).expect("the ord43 rec").dword(0x2c); // 0x09c6
    if old != 0 {
        //                                0x09cf FLAG
        let ax = sys.eh_release55(FarPtr(old)); //        0x09df add sp,6
        tally.0 += ax as i32; //                          0x09ea movzx
        sys.vt0(FarPtr(old), 3); //                       0x09fd (state 0x16/0xe)
    }
    let fresh = sys.far_alloc(heap, SZ_EH_68); //         0x0a13 add sp,2
    if let Some(f) = fresh {
        //                                0x0a20 or ax,dx
        sys.ord35_bind(&mut obj, dg.build_tag_2106, FarPtr(f)); // 0x0a39
        tally.0 -= 0x19; //                               0x0a40 66-form sub
    }
    let fresh_ptr = FarPtr(fresh.unwrap_or(0));
    heap.rec43_mut(this)
        .expect("the ord43 rec")
        .set_dword(0x2c, fresh_ptr.0); //                 0x0a57
    sys.vt_slot34(fresh_ptr); //                          0x0a74 add sp,4
    sys.ord51_init(fresh_ptr, -1); //                     0x0a8a add sp,8
    sys.vt_slot34(fresh_ptr); //                          0x0aa6 add sp,4
    sys.ord18_dtor(&mut obj, 2); //                       0x0ab5 add sp,6
    fresh_ptr //                                          0x0a4e dx:ax
}

// ---------------------------------------------------------------------------
// Band 0x1168 (ord 46) — the picker/pair classes (OQ025C + OR04DC +
// OS070B + OT0948 + OU0B5C).
// ---------------------------------------------------------------------------

/// OQ025C fn3 `Ord46Ctor` @ 0x025c (216 B) — the 0x894-class ctor:
/// the null->New86(0x56) arm, Find21(p, 5, self-id), the stamp pair +
/// embedded pair, Concat34(p+0x46, 0), the payload store, the lookup
/// -> q+0xe -> Xfer34([q+8]), the +1.
pub fn ord46_ctor(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    dg: &SelectorDgroup,
    p_in: Far,
    dtor_arg: u16,
) -> Far {
    let mut p = p_in;
    if p == 0 {
        //                                0x026e 66-form cmp
        match sys.far_alloc(heap, SZ_894) {
            //                          0x0277
            Some(a) => {
                p = a;
                heap.put(p, Obj::Class894(Box::default()));
            }
            None => return 0, //                          0x0287 0f 84
        }
    }
    let id = ord46_self_id(); //                          0x028c call fn8
    sys.find21(FarPtr(p), 5, id); //                      0x029c add sp,0xa
    {
        let o = heap.class894_mut(p).expect("the 0x894 object");
        o.set_word(2, VT_088C); //                        0x02a7
        o.set_word(0, CLASS_894); //                      0x02ab
        o.set_word(0x1a, VT_088C); //                     0x02b5
        o.set_word(0x18, PAIR_8F0); //                    0x02b9
    }
    sys.concat34_ptr(FieldAddr::of(p).add(0x46), FarPtr::NULL); // 0x02ce
    heap.class894_mut(p)
        .expect("the 0x894 object")
        .set_word(0x44, dtor_arg); //                     0x02dc
    {
        let key = heap.class894(p).expect("the 0x894 object").word(0x44);
        let mut q = ord46_lookup(sys, dg, key); //        0x02e8 call fn18
        q = at(q.0 as Far, 0xe); //                       0x02fb add dx,0xe
        let src = sys.read_dword_field(q, 8);
        sys.xfer34(FieldAddr::of(p).add(0x46), FarPtr(src)); // 0x031a
    }
    tally.0 += 1; //                                      0x0321 66-form inc
    p //                                                  0x0327 mov dx:ax
}

/// OQ025C fn4 `Ord46Dtor` @ 0x0334 (124 B) — the dtor: the −1 FIRST,
/// the null arm, the vt reset, Cmp34(p+0x46, 2), Rel21(p, 0), the
/// flag&1 delete.
pub fn ord46_dtor(heap: &mut Heap, sys: &mut impl SelectorSys, tally: &mut Tally, p: Far, flags: u16) {
    let si = flags; //                                    0x0346
    tally.0 -= 1; //                                      0x0349 66-form dec
    if p == 0 {
        //                                0x034f
        return; //                                        0x0354 je
    }
    {
        let o = heap.class894_mut(p).expect("the 0x894 object");
        o.set_word(2, VT_088C); //                        0x0359
        o.set_word(0, CLASS_894); //                      0x035d
        o.set_word(0x1a, VT_088C); //                     0x0369
        o.set_word(0x18, PAIR_8F0); //                    0x036d
    }
    sys.cmp34_ptr(FieldAddr::of(p).add(0x46), 2); //      0x037f add sp,6
    sys.rel21(FarPtr(p), 0); //                           0x0390 add sp,6
    if si & 1 != 0 {
        //                                0x0397 test si,1
        sys.delete1(p); //                                0x03a4 add sp,4
    }
}

/// OQ025C fn5 `Ord46Assign` @ 0x03d4 (172 B) — the assign: src == 0
/// -> New86 + ctor with [dst+0x44] + the −0x11 refund; else r = src;
/// Add21(dst, r); `[r+0x44] = [dst+0x44]`.
pub fn ord46_assign(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    dg: &SelectorDgroup,
    dst: Far,
    src: FarPtr,
) -> Far {
    sys.trio_reg55(); //                                  0x03ec
    let r: Far = if src == FarPtr::NULL {
        //                     0x03f1
        match sys.far_alloc(heap, SZ_894) {
            //                          0x03fa
            Some(a) => {
                heap.put(a, Obj::Class894(Box::default()));
                let arg = heap.class894(dst).expect("the 0x894 dst").word(0x44);
                ord46_ctor(heap, sys, tally, dg, a, arg); // 0x041f call 0x25c
                tally.0 -= 0x11; //                       0x0425 66-form sub
                a
            }
            None => 0,
        }
    } else {
        src.0 as Far //                                0x0441 66-form mov
    };
    sys.add21(FarPtr(dst), FarPtr(r)); //                 0x0456 add sp,8
    let v = heap.class894(dst).expect("the 0x894 dst").word(0x44);
    if src == FarPtr::NULL {
        // the NULL arm's r is the port's own heap object
        if r != 0 {
            heap.class894_mut(r)
                .expect("the 0x894 r")
                .set_word(0x44, v); //                    0x045d-0x046a
        }
    } else {
        // the r = src arm's store goes through the foreign far pointer
        sys.write_word_field(FarPtr(r), 0x44, v); //      0x045d-0x046a
    }
    r //                                                  0x046b mov dx:ax
}

/// OR04DC fn6 `Ord46Pick4` @ 0x04dc (TRUE 267 B) — the DGROUP-literal
/// picker: the range test `[arg+0x44]` 1000..=0x44b selects the form
/// cell (0x2c66 : 0x2c6b), then the FOUR ss-relative builds + the two
/// Cmp34 pairs (the dead [bp-0x36] += 4 trio tail rides the
/// comments).
pub fn ord46_pick4(heap: &mut Heap, sys: &mut impl SelectorSys, arg: Far, mode: u16) -> u32 {
    sys.trio_reg55(); //                                  0x04f5
    let n = heap.class894(arg).expect("the 0x894 arg").word(0x44);
    let pair: u16 = if (1000..=0x44b).contains(&n) {
        DG_2C66 //                                    0x050f
    } else {
        DG_2C6B //                                    0x0516
    };
    let mut b1 = [0u8; 0x12];
    let mut b2 = [0u8; 0x12];
    let mut b3 = [0u8; 0x12];
    sys.ord46_trio2(FieldAddr::of(arg).add(0x2c), mode, &mut b1); // 0x0552 call 0x1d9
    sys.ord46_trio0(&mut b1, &mut b2); //                 0x0562 call 0x48
    sys.ord46_trio0(&mut b2, &mut b3); //                 0x0572 call 0x48
    sys.cmp34(&b2, 2); //                                 0x0580 add sp,6
    sys.cmp34(&b1, 2); //                                 0x058f add sp,6
    sys.assign34(&mut b3, FarPtr::NULL); //               0x05a7 add sp,8
    sys.cmp34(&b3, 2); //                                 0x05c3 add sp,6
    pair as u32 //                                        0x05d7-0x05e6
}

/// OR04DC fn7 `Ord46Load7` @ 0x062f (220 B) — the string builder:
/// StrLit1([src+0x44], 0x2c71); the length word −1 -> ErrFill54 +
/// Throw55(0x1bbf); else Concat34(&b1, &big) + Assign34(dst, this) +
/// Cmp34(dst, 2).
pub fn ord46_load7(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, dst: FarPtr, src: Far) {
    let mut big = [0u8; 0x80]; //                         [bp-0xb4]
    let n = heap.class894(src).expect("the 0x894 src").word(0x44) as i32;
    sys.str_lit1(&mut big, n, FarPtr(DG_2C71 as u32)); // 0x0660 add sp,0xc
    let h = u16::from_le_bytes([big[0], big[1]]); //      0x0667 (ax)
    if h == 0xffff {
        //                                0x066a cmp -1
        sys.err_fill54(fp_frame(0x34), 0, 0, 0, 5, -1, 0); // 0x0688 add sp,4
        sys.throw55(fp_frame(0x34), LIT_1BBF); //         0x069b add sp,0x1a
        return;
    }
    let mut b1 = [0u8; 0x12];
    sys.concat34(&mut b1, fp_frame(0xb4)); //             0x06b3 add sp,8 (&big)
    sys.assign34_ptr(dst, FarPtr(this)); //               0x06cb add sp,8
    sys.cmp34_ptr(FieldAddr::far_ptr(dst), 2); //         0x06e7 add sp,6
}

/// OS070B fn8 `Ord46SelfId` @ 0x070b (24 B) — the self-id stub
/// (TWIN =ord26@0x19c1): return 1.
pub fn ord46_self_id() -> u16 {
    1 //                                                  0x071c mov ax,1
}

/// OS070B fn9 `Ord46Relay9` @ 0x0723 (52 B) — the vt relay (TWIN
/// =ord28@0x0bb3): the self-id, then VtRelay44(worldpair, [arg+0x44],
/// 1).
pub fn ord46_relay9(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &SelectorDgroup, arg: Far) {
    let _ = ord46_self_id(); //                           0x0735 call 0x70b
    let item = heap.class894(arg).expect("the 0x894 arg").word(0x44);
    sys.vt_relay44(dg.world_pair(), FarPtr(item as u32), 1); // 0x074c add sp,0xa
}

/// OS070B fn10 `Ord46Ctor2` @ 0x0757 (309 B) — ctor2: the null->New86
/// arm, Find21(p, 5, 1), the stamps, Concat34(p+0x46, 0), the
/// named-object StrCtor on [src+8]; h != 2 -> ErrFill54(ord54:0x0eeb)
/// + Throw55(0x19d1); then the lookup -> q2+0xe -> Xfer34([q2+8]), +1.
pub fn ord46_ctor2(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    dg: &SelectorDgroup,
    p_in: Far,
    src: FarPtr,
    n: u16,
) -> Far {
    let _ = n; // the render's arg; the body reads [src+8]
    let mut p = p_in;
    if p == 0 {
        //                                0x0769
        match sys.far_alloc(heap, SZ_894) {
            //                          0x0772
            Some(a) => {
                p = a;
                heap.put(p, Obj::Class894(Box::default()));
            }
            None => return 0, //                          0x0782
        }
    }
    sys.find21(FarPtr(p), 5, 1); //                       0x0797 add sp,0xa
    {
        let o = heap.class894_mut(p).expect("the 0x894 object");
        o.set_word(2, VT_088C); //                        0x07a1
        o.set_word(0, CLASS_894); //                      0x07a5
        o.set_word(0x1a, VT_088C); //                     0x07b3
        o.set_word(0x18, PAIR_8F0); //                    0x07b5
    }
    sys.concat34_ptr(FieldAddr::of(p).add(0x46), FarPtr::NULL); // 0x07c9
    let q = sys.read_ptr_field(src, 8); //                0x07d3 66-form
    let h = sys.str_ctor(
        FieldAddr::of(p).add(0x44),
        fp_frame(0x0a), //                                0x07f6 add sp,0x10 (&q)
        FarPtr(DG_2C7F as u32),
        q.0 as i32,
    );
    if h != 2 {
        //                                0x0800 cmp 2
        sys.err_fill54_eeb(fp_frame(0x0c), 0, 0, 0, 5, -1, 0); // 0x081e
        sys.throw55(fp_frame(0x0c), LIT_19D1); //         0x0831 add sp,0x1a
        return p;
    }
    {
        let key = heap.class894(p).expect("the 0x894 object").word(0x44);
        let mut r = ord46_lookup(sys, dg, key); //        0x0840 call fn18
        r = at(r.0 as Far, 0xe); //                       0x0853 add dx,0xe
        let v = sys.read_dword_field(r, 8);
        sys.xfer34(FieldAddr::of(p).add(0x46), FarPtr(v)); // 0x0872
    }
    tally.0 += 1; //                                      0x0879 66-form inc
    p //                                                  0x087f mov dx:ax
}

/// OT0948 fn11 `Ord46Trio2Head` @ 0x0948 (150 B) — the trio-2 head:
/// Chkstk, TrioReg55, Assign34/Assign34b/Assign34 zeros, Cmp34(t, 2)
/// (the dead += 4 tail rides the comments).
pub fn ord46_trio2_head(sys: &mut impl SelectorSys, a: FarPtr, m: u16, b: FarPtr) {
    let _ = (a, m); // the render's args; the head reads none
    sys.chkstk1(0x2e); //                                 0x0955
    sys.trio_reg55(); //                                  0x0961
    let mut t = [0u8; 0x12];
    sys.assign34(&mut t, FarPtr::NULL); //                0x0976 add sp,8
    sys.assign34_b(&mut t, FarPtr::NULL); //              0x098e add sp,8
    sys.assign34_ptr(b, FarPtr::NULL); //                 0x099e add sp,8
    sys.cmp34(&t, 2); //                                  0x09ba add sp,6
}

/// OT0948 fn12 `Ord46Trio2Body1` @ 0x0a1a (131 B) — Concat34(t, c),
/// Assign34(b, a), Cmp34(t, 2).
pub fn ord46_trio2_body1(sys: &mut impl SelectorSys, a: FarPtr, b: FarPtr, c: FarPtr, d: FarPtr) {
    let _ = d;
    sys.chkstk1(0x2e); //                                 0x0a27
    sys.trio_reg55(); //                                  0x0a33
    let mut t = [0u8; 0x12];
    sys.concat34(&mut t, c); //                           0x0a4e add sp,8
    sys.assign34_ptr(b, a); //                            0x0a5d call 0x0948
    sys.cmp34(&t, 2); //                                  0x0a79 add sp,6
}

/// OT0948 fn13 `Ord46Trio2Body2` @ 0x0ad9 (131 B) — Concat34(t, b),
/// Assign34(c, a), Cmp34(t, 2).
pub fn ord46_trio2_body2(sys: &mut impl SelectorSys, a: FarPtr, b: FarPtr, c: FarPtr, d: FarPtr) {
    let _ = d;
    sys.chkstk1(0x2e); //                                 0x0ae6
    sys.trio_reg55(); //                                  0x0af2
    let mut t = [0u8; 0x12];
    sys.concat34(&mut t, b); //                           0x0b07 add sp,8
    sys.assign34_ptr(c, a); //                            0x0b1d call 0x0948
    sys.cmp34(&t, 2); //                                  0x0b38 add sp,6
}

/// OU0B5C fn13 `Ord46Ctor13` @ 0x0b5c (88 B) — the 0x1e-class ctor:
/// the null->New(0x1e) arm, Ord7Add, the 0xd13/0xd1b stamps, +1.
pub fn ord46_ctor13(heap: &mut Heap, sys: &mut impl SelectorSys, tally: &mut Tally, p_in: Far) -> Far {
    let mut p = p_in;
    if p == 0 {
        //                                0x0b6d
        match sys.far_alloc(heap, SZ_1E) {
            //                          0x0b76
            Some(a) => {
                p = a;
                heap.put(p, Obj::Class1e(Box::default()));
                sys.ord7_add(p); //                       0x0b8f add sp,4
                {
                    let o = heap.class1e_mut(p).expect("the 0x1e object");
                    o.set_word(2, VT_0D13); //            0x0b96
                    o.set_word(0, CLASS_D1B); //          0x0b9e
                }
                tally.0 += 1; //                          0x0ba4 66-form inc
            }
            None => return 0, //                          0x0b86 je
        }
    }
    p //                                                  0x0baa mov dx:ax
}

/// OU0B5C fn14 `Ord46Dtor14` @ 0x0bb4 (89 B, TWIN =ord24@0x0cba) —
/// the −1 first, the null arm, the vt reset, Ord7Rel, the flag&1
/// delete.
pub fn ord46_dtor14(heap: &mut Heap, sys: &mut impl SelectorSys, tally: &mut Tally, p: Far, flags: u16) {
    let si = flags; //                                    0x0bc6
    tally.0 -= 1; //                                      0x0bc9
    if p == 0 {
        return; //                                        0x0bd4
    }
    {
        let o = heap.class1e_mut(p).expect("the 0x1e object");
        o.set_word(2, VT_0D13); //                        0x0bd6
        o.set_word(0, CLASS_D1B); //                      0x0bde
    }
    sys.ord7_rel(p, 0); //                                0x0bed add sp,6
    if si & 1 != 0 {
        sys.delete1(p); //                                0x0c00 add sp,4
    }
}

/// OU0B5C fn15 `Ord46Set15` @ 0x0c0d (118 B) — the setter: [this+8] =
/// arg; the [0x4f50] deref + its +0x6a/+0x6c dword; Lookup38; miss ->
/// the EH-cell NULL assert arg (0x2c88); hit -> Xfer34(this+0xe,
/// [r+8]).
pub fn ord46_set15(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &SelectorDgroup, this: Far, arg: u16) {
    heap.class1e_mut(this)
        .expect("the 0x1e object")
        .set_word(8, arg); //                             0x0c25
    let w = dg.world_4f50; //                             0x0c30 les bx,[0x4f50]
    let r = sys.lookup38(FarPtr(w as u32), arg); //       0x0c3d add sp,6
    if r == FarPtr::NULL {
        //                          0x0c4a
        sys.null_assert_arg(EH_CELL_2C88); //             0x0c51 push ds; push 0x2c88
        return;
    }
    let v = sys.read_dword_field(r, 8); //                0x0c62 (+8/+0xa)
    sys.xfer34(FieldAddr::of(this).add(0xe), FarPtr(v)); // 0x0c75 add sp,8
}

/// OU0B5C fn16 `Ord46Chk16` @ 0x0c83 (21 B) — the CHK stub
/// (36-placement family).
pub fn ord46_chk16(sys: &mut impl SelectorSys) {
    sys.chkstk1(0); //                                    0x0c8f xor ax,ax
}

/// OU0B5C fn17 `Ord46Neg17` @ 0x0c98 (27 B, TWIN =ord27@0x1221) — the
/// −1L getter.
pub fn ord46_neg17(sys: &mut impl SelectorSys) -> u32 {
    sys.chkstk1(0); //                                    0x0ca4
    0xffff_ffff //                                        0x0ca9-0x0cac dx:ax
}

/// OU0B5C fn18 `Ord46Lookup` @ 0x0cb3 (44 B, decomp FUN_1168_0cb3) —
/// the list lookup: Ins24 over the DGROUP dword list head. NON-EH.
pub fn ord46_lookup(sys: &mut impl SelectorSys, dg: &SelectorDgroup, key: u16) -> FarPtr {
    let list = FarPtr(((dg.list_4f46 as u32) << 16) | dg.list_4f44 as u32);
    sys.ins24(0xc, key, fp_frame(0x06), list) //          0x0cd4 lcall add sp,0xa
    // (the render's `&key` frame address rides the fp_frame tag; the
    // trailing 0 imm32 push is the call's fifth word)
}

/// OU0B5C fn19 `Ord46Find19` @ 0x0cdf (52 B) — the list find
/// (frame 2): Find24([0x4f46], [0x4f44]) -> ax. NON-EH.
pub fn ord46_find19(sys: &mut impl SelectorSys, dg: &SelectorDgroup) -> u16 {
    sys.find24(dg.list_4f46, dg.list_4f44) //             0x0cff add sp,0xa
}

// ---------------------------------------------------------------------------
// Band 0x1170 (ord 47) — THE SCENE OBJECT (OV025C..PE1BD5).
// ---------------------------------------------------------------------------

/// OV025C fn3 `Ord47Ctor3` @ 0x025c (TRUE 892 B) — the 0xea-class
/// ctor: the null->New(0xea) arm, Ord48Base, the stamp pair, the
/// string ctor row, Ord48Ctor(+0x30), the two Ord12Pair cells, the
/// FOUR Ord12Cell rows, THE SEGMENT SINGLETON store, the field sweep,
/// the Xfer34(0x2cc4), the geometry table + the two += 0x32 bumps,
/// the APIVTBL +0x34 call, [q+0xe] = 0, the two zero loops, fn11
/// (stop11), +1.
#[allow(clippy::too_many_arguments)]
pub fn ord47_ctor(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    dg: &mut SelectorDgroup,
    p_in: Far,
    n: FarPtr,
    a: i32,
    b: i32,
    c: i32,
) -> Far {
    let mut p = p_in;
    if p == 0 {
        //                                0x026f
        match sys.far_alloc(heap, SZ_SCENE47) {
            //                          0x0279
            Some(x) => {
                p = x;
                heap.put(p, Obj::Scene47(Box::default()));
            }
            None => return 0, //                          0x0289 0f 84
        }
    }
    sys.ord48_base(FarPtr(p), a, b, c); //                0x02a6 add sp,0x10
    {
        let o = heap.scene47_mut(p).expect("the 0xea scene");
        o.set_word(2, SCENE_VT_215A); //                  0x02b0
        o.set_word(0, SCENE_TAG_2162); //                 0x02b6
    }
    sys.concat34_ptr(FieldAddr::of(p).add(0x1c), FarPtr::NULL); // 0x02c9
    sys.ord48_ctor(at(p, 0x30)); //                       0x02db add sp,4
    sys.ord12_pair(FieldAddr::of(p).add(0x3c), 0, 0); //  0x02f7 add sp,0xc
    sys.ord12_pair(FieldAddr::of(p).add(0x4b), 0, 0); //  0x0313 add sp,0xc
    for (off, id, vt, cells) in ORD12CELL_ROWS {
        //                     0x033a/0x0361/0x0388/0x03af
        sys.ord12_cell(
            FieldAddr::of(p).add(off),
            id,
            vt,
            cells[0],
            cells[1],
            cells[2],
        ); // add sp,0x12
    }
    dg.cell_2c8c = FarPtr(p); //                          0x03b6 THE SINGLETON
    {
        let o = heap.scene47_mut(p).expect("the 0xea scene");
        o.set_word(0x18, 0); //                           0x03c1
        o.set_word(0x1a, 0); //                           0x03ca
    }
    sys.xfer34(FieldAddr::of(p).add(0x1c), FarPtr(DG_2CC4 as u32)); // 0x03df
    {
        let o = heap.scene47_mut(p).expect("the 0xea scene");
        o.set_word(0x2c, 4); //                           0x03e9
        o.set_byte(0x2f, 0); //                           0x03f2
        o.set_dword(0x34, 0); //                          0x03fa
        o.set_dword(0x38, 0); //                          0x0402
        // the geometry table (0x040a-0x050d)
        for (off, w1, w2) in GEOM_ROWS_11C {
            o.set_word(off, w1);
            o.set_word(off + 2, w2);
        }
        for (off, w1, w2) in GEOM_ROWS_15F {
            o.set_word(off, w1);
            o.set_word(off + 2, w2);
        }
        // loop1 (0x050e-0x0526) + loop2 (0x0528-0x0540): += 0x32 on
        // every row's first word
        for i in 0..6usize {
            let off = 0xd2 + (i as u16) * 4;
            o.set_word(off, o.word(off).wrapping_add(GEOM_BUMP));
        }
        for i in 0..7usize {
            let off = 0xb6 + (i as u16) * 4;
            o.set_word(off, o.word(off).wrapping_add(GEOM_BUMP));
        }
    }
    let qoff = 0x4bu16; //                                0x0542 q = p+0x4b
    let (qw8, qw10) = {
        let o = heap.scene47(p).expect("the 0xea scene");
        (o.word(qoff + 8), o.word(qoff + 0xa))
    };
    sys.apivtbl34(qw8, qw10, API34_TAG_3B9); //           0x055f add sp,6
    heap.scene47_mut(p)
        .expect("the 0xea scene")
        .set_byte(qoff + 0xe, 0); //                      0x056d
    {
        let o = heap.scene47_mut(p).expect("the 0xea scene");
        // loop3 (0x0572-0x0592): the seven +0x82 slots zero
        for i in 0..7usize {
            o.set_dword(0x82 + (i as u16) * 4, 0);
        }
        // loop4 (0x0594-0x05b4): the six +0x9e slots zero
        for i in 0..6usize {
            o.set_dword(0x9e + (i as u16) * 4, 0);
        }
    }
    ord47_stop11(heap, sys, p, n); //                     0x05bd call fn11
    tally.0 += 1; //                                      0x05c4 66-form inc
    p //                                                  0x05ca mov dx:ax
}

/// OW061A fn4 `Ord47Dtor4` @ 0x061a (530 B) — the dtor: the −1 first,
/// the vt reset, the two channel release walks (eh release + the
/// movzx tally rider + the vt[0] call 3), THE SINGLETON CLEAR, the
/// four Ord12Rel + two Ord12Rel2 releases, Ord48Dtor(+0x30), Cmp34,
/// Ord48Rel, the flag&1 delete.
pub fn ord47_dtor(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    dg: &mut SelectorDgroup,
    p: Far,
    flags: u16,
) {
    let si = flags; //                                    0x062e
    sys.trio_reg55(); //                                  0x0638
    tally.0 -= 1; //                                      0x063c
    if p == 0 {
        return; //                                        0x0647
    }
    {
        let o = heap.scene47_mut(p).expect("the 0xea scene");
        o.set_word(2, SCENE_VT_215A); //                  0x064e
        o.set_word(0, SCENE_TAG_2162); //                 0x0654
    }
    // channel loop A (0x0659-0x06d2, di<7): the +0x82 slots
    for di in 0..7u16 {
        let h = heap.scene47(p).expect("the 0xea scene").dword(0x82 + di * 4);
        if h != 0 {
            let ax = sys.eh_release55(FarPtr(h)); //      0x069d add sp,6
            tally.0 += ax as i32; //                      0x06a4 movzx add
            sys.vt0(FarPtr(h), 3); //                     0x06c1 add sp,6
        }
    }
    // channel loop B (0x06d4-0x074d, di<6): the +0x9e slots
    for di in 0..6u16 {
        let h = heap.scene47(p).expect("the 0xea scene").dword(0x9e + di * 4);
        if h != 0 {
            let ax = sys.eh_release55(FarPtr(h)); //      0x0717 add sp,6
            tally.0 += ax as i32;
            sys.vt0(FarPtr(h), 3); //                     0x0733 add sp,6
        }
    }
    dg.cell_2c8c = FarPtr::NULL; //                       0x074f THE CLEAR
    sys.ord12_rel(FieldAddr::of(p).add(0x78), 2); //      0x0765 add sp,6
    sys.ord12_rel(FieldAddr::of(p).add(0x6e), 2); //      0x0779
    sys.ord12_rel(FieldAddr::of(p).add(0x64), 2); //      0x078d
    sys.ord12_rel(FieldAddr::of(p).add(0x5a), 2); //      0x07a1
    sys.ord12_rel2(FieldAddr::of(p).add(0x4b), 2); //     0x07b5 add sp,6
    sys.ord12_rel2(FieldAddr::of(p).add(0x3c), 2); //     0x07c9
    sys.ord48_dtor(at(p, 0x30), 2); //                    0x07dd add sp,6
    sys.cmp34_ptr(FieldAddr::of(p).add(0x1c), 2); //      0x07f1 add sp,6
    sys.ord48_rel(FarPtr(p), 0); //                       0x0801 add sp,6
    if si & 1 != 0 {
        //                                0x0808
        sys.delete1(p); //                                0x0815 add sp,4
    }
}

/// OW061A fn5 `Ord47Mute5` @ 0x082c (277 B) — the mute: Ord48Pair,
/// fn20 (Sel11b), the four Ord12X cells, then the two stop loops
/// (S13Stop34b + S13Stop15b on every channel slot).
pub fn ord47_mute(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    dg: &mut SelectorDgroup,
    p: Far,
    a: FarPtr,
    m: FarPtr,
) {
    sys.ord48_pair(FarPtr(p), a, m); //                   0x084b add sp,8
    ord47_reset18(heap, sys, tally, dg, p, a); //         0x085a call 0x1087
    sys.ord12_x(FieldAddr::of(p).add(0x5a), 1); //        0x086d add sp,6
    sys.ord12_x(FieldAddr::of(p).add(0x64), 1); //        0x0881
    sys.ord12_x(FieldAddr::of(p).add(0x6e), 1); //        0x0895
    sys.ord12_x(FieldAddr::of(p).add(0x78), 1); //        0x08a9
    for si in 0..6u16 {
        //                                0x08b0-0x08f4
        let h = heap.scene47(p).expect("the 0xea scene").far_slot(0x9e + si * 4);
        sys.s13_stop34_b(h, 1); //                        0x08cb add sp,6
        sys.s13_stop15_b(h, 1); //                        0x08e9 add sp,6
    }
    for si in 0..7u16 {
        //                                0x08f6-0x093a
        let h = heap.scene47(p).expect("the 0xea scene").far_slot(0x82 + si * 4);
        sys.s13_stop34_b(h, 1); //                        0x0911 add sp,6
        sys.s13_stop15_b(h, 1); //                        0x092f add sp,6
    }
}

/// OW061A fn6 `Ord47Resume6` @ 0x0941 (287 B) — the resume: the
/// [p+0x14]==1 gate -> fn22 (Sel11c), Xfer34(0x2cc5), the four
/// Ord12Y cells, the two resume loops (S13Stop34c + S13Stop15c),
/// Ord48Pair2.
pub fn ord47_resume(heap: &mut Heap, sys: &mut impl SelectorSys, p: Far, n: FarPtr) {
    if heap.scene47(p).expect("the 0xea scene").word(0x14) == 1 {
        ord47_ping43(heap, sys, p, n); //                 0x0965 call 0x1113
    }
    sys.xfer34(FieldAddr::of(p).add(0x1c), FarPtr(DG_2CC5 as u32)); // 0x097a
    sys.ord12_y(FieldAddr::of(p).add(0x5a)); //           0x098c add sp,4
    sys.ord12_y(FieldAddr::of(p).add(0x64)); //           0x099e
    sys.ord12_y(FieldAddr::of(p).add(0x6e)); //           0x09b0
    sys.ord12_y(FieldAddr::of(p).add(0x78)); //           0x09c2
    for si in 0..6u16 {
        //                                0x09c9-0x0a09
        let h = heap.scene47(p).expect("the 0xea scene").far_slot(0x9e + si * 4);
        sys.s13_stop34_c(h, 0); //                        0x09e2 add sp,4
        sys.s13_stop15_c(h, 0); //                        0x09fe add sp,4
    }
    for si in 0..7u16 {
        //                                0x0a0b-0x0a4b
        let h = heap.scene47(p).expect("the 0xea scene").far_slot(0x82 + si * 4);
        sys.s13_stop34_c(h, 0); //                        0x0a24 add sp,4
        sys.s13_stop15_c(h, 0); //                        0x0a40 add sp,4
    }
    sys.ord48_pair2(FarPtr(p), n); //                     0x0a54 add sp,4
}

/// OX0A60 fn7 `Ord47Reroute7` @ 0x0a60 (49 B) — the re-route: mode ==
/// 1 returns; else fn11 (Sel11).
pub fn ord47_reroute(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, n: FarPtr, mode: u16) {
    if mode != 1 {
        //                             0x0a74 cmp ax,1
        ord47_stop11(heap, sys, this, n); //              0x0a85 call 0xe01
    }
}

/// OX0A60 fn8 `Ord47WorldPair8` @ 0x0a91 (219 B) — the world pair: the
/// find + the Ord40Get(cad) pair (r2 parked in [bp-0xa], unreferenced
/// by the render), fn22 (Sel11c), the get2==r1 ping, then the two
/// relay arms on [this+0x2f].
pub fn ord47_world_pair(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup, this: Far, n: FarPtr) {
    let h = dg.world_pair();
    let r1 = sys.ord_find42(h, FarPtr::NULL); //          0x0aaf (a=pair 0xaa7/0xaaa, b=0L 0xaa3)
    let r2 = sys.ord40_get_cad(h); //                     0x0ac5 add sp,4
    ord47_ping43(heap, sys, this, n); //                  0x0ada call 0x1113
    if sys.ord40_get2(h) == r1 {
        //                    0x0ae9/0x0af0
        sys.ord43_ping(h); //                             0x0b03 add sp,4
    }
    let flag = heap.scene47(this).expect("the 0xea scene").byte(0x2f);
    if flag == 0 {
        //                                0x0b0d
        let c = heap.scene47(this).expect("the 0xea scene").word(0x2c);
        sys.ord42_relay(h, c, FieldAddr::of(this).add(0x1c), h); // 0x0b34 add sp,0xe
    }
    if heap.scene47(this).expect("the 0xea scene").byte(0x2f) != 0 {
        //                  0x0b3e
        let (a, b) = {
            let o = heap.scene47(this).expect("the 0xea scene");
            (o.far_slot(0x34), o.far_slot(0x38))
        };
        sys.ord42_extents(h, a, b); //                    0x0b5d add sp,0xc
    }
    let _ = r2; // the parked [bp-0xa] pair
}

/// OX0A60 fn9 `Ord47SceneAssign9` @ 0x0b88 (398 B) — the scene
/// assign: the frame obj, Ord48Put, the find (keep), the +0x14 gate,
/// the keep==r +0x2f clear, the BUILD-TAG Ord42Set, the extents/
/// move3/+1/sync chain, fn20 + fn10 inside the gate, Cmp18 last.
pub fn ord47_scene_assign(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    dg: &mut SelectorDgroup,
    this: Far,
    sel: FarPtr,
    n: FarPtr,
) {
    let h = dg.world_pair();
    let mut b1 = [0u8; 0x12];
    sys.ord18_ctor(&mut b1); //                           0x0bb0 add sp,4 (Init18)
    sys.ord48_put(FarPtr(this), sel, n); //               0x0bc1 add sp,6
    let keep = sys.ord_find42(h, FarPtr::NULL); //        0x0bd4 (a=pair 0xbcb/0xbcf, b=0L 0xbc8)
    if heap.scene47(this).expect("the 0xea scene").word(0x14) == 1 {
        let r = sys.ord40_get2(h); //                     0x0bf9 add sp,4
        if r == keep {
            heap.scene47_mut(this)
                .expect("the 0xea scene")
                .set_byte(0x2f, 0); //                    0x0c0d
        }
        if heap.scene47(this).expect("the 0xea scene").byte(0x2f) == 0 {
            sys.ord42_set(h, dg.build_tag_2106, &b1); //  0x0c2d add sp,0xa
        }
        if heap.scene47(this).expect("the 0xea scene").byte(0x2f) != 0 {
            let r2 = sys.ord40_get2(h); //                0x0c4a add sp,4
            if r2 == keep {
                sys.ord42_extents(h, FarPtr::NULL, FarPtr::NULL); // 0x0cc9 (the null pair)
            } else {
                let (a, b) = sys.ord42_extents_ref(
                    h,
                    at(this, 0x34),
                    at(this, 0x38),
                ); // 0x0c80 (the &scene-fields form; the fills land
                // through the mock's fields law)
                let s = heap.scene47_mut(this).expect("the 0xea scene");
                s.set_dword(0x34, a);
                s.set_dword(0x38, b);
            }
            // 0x0c9a: the &frame pair ([bp-0x38]/[bp-0x3c] tags)
            let (e2, e1) = sys.ord42_extents_ref(h, fp_frame(0x38), fp_frame(0x3c));
            sys.ord42_move3(h, e2, 0x12, fp_frame(0x3c)); // 0x0cb6 add sp,0x10
            let e1 = e1.wrapping_add(1); //               0x0cbd 66-form inc
            sys.ord42_extents(h, FarPtr(e1), FarPtr(e1)); // 0x0cd2 (the Sync form)
        }
        ord47_reset18(heap, sys, tally, dg, this, n); //  0x0ce1 call 0x1087
        ord47_stop13(heap, sys, this, n); //              0x0cef call 0x0d16
    }
    sys.cmp18(&b1, 2); //                                 0x0d00 add sp,6
}

/// OY0D16 fn10 `Ord47Stop13` @ 0x0d16 (235 B) — the stop pair's 13
/// arm: the APIVTBL +0x34 call (0x3b9), [q+0xe] = 0, the four Ord12Z
/// cells, the two unconditional S13Stop15b loops.
pub fn ord47_stop13(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, n: FarPtr) {
    let _ = n;
    let qoff = 0x4bu16; //                                0x0d2f add dx,0x4b
    let (qw8, qw10) = {
        let o = heap.scene47(this).expect("the 0xea scene");
        (o.word(qoff + 8), o.word(qoff + 0xa))
    };
    sys.apivtbl34(qw8, qw10, API34_TAG_3B9); //           0x0d4a add sp,6
    heap.scene47_mut(this)
        .expect("the 0xea scene")
        .set_byte(qoff + 0xe, 0); //                      0x0d54
    sys.ord12_z(FieldAddr::of(this).add(0x5a), 1); //     0x0d66 add sp,6
    sys.ord12_z(FieldAddr::of(this).add(0x64), 1); //     0x0d7a
    sys.ord12_z(FieldAddr::of(this).add(0x6e), 1); //     0x0d8e
    sys.ord12_z(FieldAddr::of(this).add(0x78), 1); //     0x0da2
    for si in 0..6u16 {
        //                                0x0da9-0x0dcf
        let h = heap.scene47(this).expect("the 0xea scene").far_slot(0x9e + si * 4);
        sys.s13_stop15_b(h, 1); //                        0x0dbd add sp,6
    }
    for si in 0..7u16 {
        //                                0x0dd1-0x0df7
        let h = heap.scene47(this).expect("the 0xea scene").far_slot(0x82 + si * 4);
        sys.s13_stop15_b(h, 1); //                        0x0de5 add sp,6
    }
}

/// OY0D16 fn11 `Ord47Stop11` @ 0x0e01 (266 B) — the 11 arm: the
/// APIVTBL +0x34 call (1), [q+0xe] = 0, the four Ord12Y2 cells, the
/// two !=0-gated S13Stop15c loops.
pub fn ord47_stop11(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, n: FarPtr) {
    let _ = n;
    let qoff = 0x4bu16;
    let (qw8, qw10) = {
        let o = heap.scene47(this).expect("the 0xea scene");
        (o.word(qoff + 8), o.word(qoff + 0xa))
    };
    sys.apivtbl34(qw8, qw10, 1); //                       0x0e34 add sp,6 (push 1)
    heap.scene47_mut(this)
        .expect("the 0xea scene")
        .set_byte(qoff + 0xe, 0); //                      0x0e3e
    sys.ord12_y2(FieldAddr::of(this).add(0x5a)); //       0x0e4e add sp,4
    sys.ord12_y2(FieldAddr::of(this).add(0x64)); //       0x0e60
    sys.ord12_y2(FieldAddr::of(this).add(0x6e)); //       0x0e72
    sys.ord12_y2(FieldAddr::of(this).add(0x78)); //       0x0e84
    for si in 0..6u16 {
        //                                0x0e8b-0x0ec5
        let h = heap.scene47(this).expect("the 0xea scene").far_slot(0x9e + si * 4);
        if h != FarPtr::NULL {
            //                        0x0e99
            sys.s13_stop15_c(h, 0); //                    0x0eba add sp,4
        }
    }
    for si in 0..7u16 {
        //                                0x0ec7-0x0f01
        let h = heap.scene47(this).expect("the 0xea scene").far_slot(0x82 + si * 4);
        if h != FarPtr::NULL {
            sys.s13_stop15_c(h, 0); //                    0x0ef6 add sp,4
        }
    }
}

/// OY0D16 fn12 `Ord47Move12` @ 0x0f0b (41 B) — the move: +0x10 += dx,
/// +0x12 += dy (u16 wrap). NON-EH.
pub fn ord47_move(heap: &mut Heap, this: Far, dx: u16, dy: u16) {
    let o = heap.scene47_mut(this).expect("the 0xea scene");
    o.set_word(0x10, o.word(0x10).wrapping_add(dx)); //   0x0f22
    o.set_word(0x12, o.word(0x12).wrapping_add(dy)); //   0x0f2c
}

/// OY0D16 fn13 `Ord47False13` @ 0x0f34 (23 B, TWIN =ord28@0x1304) —
/// the return-false stub.
pub fn ord47_false13() -> u8 {
    0 //                                                  0x0f45 mov al,0
}

/// OY0D16 fn14 `Ord47RelGate14` @ 0x0f4b (45 B) — the rel gate: the
/// [this+0x14]==1 gate on Ord21Rel.
pub fn ord47_rel_gate(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, a: FarPtr, b: FarPtr) {
    if heap.scene47(this).expect("the 0xea scene").word(0x14) == 1 {
        sys.rel21(a, b.0); //                             0x0f6d add sp,4
    }
}

/// OY0D16 fn15 `Ord47False15` @ 0x0f78 (23 B, same family) — the
/// return-false stub.
pub fn ord47_false15() -> u8 {
    0 //                                                  0x0f89 mov al,0
}

/// OY0D16 fn16 `Ord47Measure16` @ 0x0f8f (TRUE 103 B) — the measure:
/// Ord44Get([this+8]), then fit + fit2 + fit2 (the artifact tail
/// `e8 ca 08` swallowed the walk terminator; linear-decoded clean).
pub fn ord47_measure(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    dg: &mut SelectorDgroup,
    this: Far,
    n: FarPtr,
    di: u16,
) -> u16 {
    let key = heap.scene47(this).expect("the 0xea scene").dword(8);
    let w = sys.ord44_get(FarPtr(key)); //                0x0fb4 add sp,4
    let mut si = ord47_fit(heap, sys, this, n, w); //     0x0fc4 call 0x105f
    si = si.wrapping_add(ord47_fit2(heap, sys, tally, dg, this, n, di)); // 0x0fd5
    si = si.wrapping_add(ord47_fit2(heap, sys, tally, dg, this, n, di)); // 0x0fe6
    si //                                                 0x0fe9-0x0ff5
}

/// OY0D16 fn16's `Ord47Fit2` relay — ord47:0x18b3 = PD1838's fn47
/// `Ord47World47` (the measure calls the world GATE twice; its 0/1
/// return is the addend). One site, two render names.
pub fn ord47_fit2(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    dg: &mut SelectorDgroup,
    this: Far,
    n: FarPtr,
    w: u16,
) -> u16 {
    ord47_world(heap, sys, tally, dg, this, n, w) //      0x18b3
}

/// OZ0FF6 fn17 `Ord47Set50` @ 0x0ff6 (43 B) — the ord50 setter: the
/// [this+4]/[this+6] handle dword into Ord50Set. NON-EH.
pub fn ord47_set50(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, n: FarPtr) {
    let o = heap.scene47(this).expect("the 0xea scene");
    sys.ord50_set(o.word(4), n, o.word(6)); //            0x1016 add sp,6
}

/// OZ0FF6 fn18 `Ord47Api2c18` @ 0x1021 (62 B) — the api2c: the
/// 0xffff/0xffff cell read, then the APIVTBL +0x2c call with
/// ([this+0x44], [this+0x46], cell, n). NON-EH.
pub fn ord47_api2c(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, n: u16) {
    sys.ord12_cell2(0xffff, 0xffff); //                   0x103d ord12:0x1dab
    let o = heap.scene47(this).expect("the 0xea scene");
    sys.apivtbl2c(o.word(0x44), o.word(0x46), DG_CELL_1DAB, n); // 0x1051
}

/// OZ0FF6 fn19 `Ord47Fit` @ 0x105f (40 B) — fit: fn18 then return 1.
pub fn ord47_fit(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, n: FarPtr, w: u16) -> u16 {
    let _ = n; // the render's arg; the body reads only the w slot
    ord47_api2c(heap, sys, this, w); //                   0x107a call 0x1021
    1 //                                                  0x1080 mov ax,1
}

/// OZ0FF6 fn20 `Ord47Reset18` @ 0x1087 (103 B, decomp FUN_1170_1087) —
/// reset18: the two count-word clears, the find on [this+8],
/// Xfer34(0x2cc6), then fn56 (Sel13b) + fn42 (Sel15).
pub fn ord47_reset18(heap: &mut Heap, sys: &mut impl SelectorSys, tally: &mut Tally, dg: &mut SelectorDgroup, this: Far, n: FarPtr) {
    let _ = n;
    {
        let o = heap.scene47_mut(this).expect("the 0xea scene");
        o.set_word(0x18, 0); //                           0x109c
        o.set_word(0x1a, 0); //                           0x10a5
    }
    let key = heap.scene47(this).expect("the 0xea scene").dword(8);
    let r = sys.ord_find42(FarPtr(key), FarPtr::NULL); // 0x10ba
    sys.xfer34(FieldAddr::of(this).add(0x1c), FarPtr(DG_2CC6 as u32)); // 0x10d6
    ord47_walker82(heap, sys, tally, dg); //              0x10df call 0x1d5a
    ord47_walker15(heap, sys, tally, dg); //              0x10e4 call 0x154f
    let _ = r; // the parked [bp-6] find
}

/// OZ0FF6 fn21 `Ord47Forward21` @ 0x10ee (37 B) — the forwarder:
/// fn17. NON-EH.
pub fn ord47_forward21(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, n: FarPtr, w: u16) {
    let _ = w; // the render's arg; fn17 takes none
    ord47_set50(heap, sys, this, n); //                   0x1109 call 0x0ff6
}

/// OZ0FF6 fn22 `Ord47Ping43` @ 0x1113 (57 B) — the ping: Ord43Ping2
/// ([this+8] dword, this+0x1c, [this+0x2c]). NON-EH. (Sel11c's target.)
pub fn ord47_ping43(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, n: FarPtr) {
    let _ = n;
    let o = heap.scene47(this).expect("the 0xea scene");
    sys.ord43_ping2(
        FarPtr(o.dword(8)),
        FieldAddr::of(this).add(0x1c),
        o.word(0x2c),
    ); //                                                 0x1141 add sp,0xa
}

/// PB114C fns 23-29 @ 0x114c..0x126b (41 B ×7) — the LITERAL SIBLING
/// FAMILY (the RP0667 law: one-slot variance per copy): each pushes
/// flag=1, its gate id (0..6), the singleton dword, and calls fn50.
/// (The render's `(p, 1, 0)` arg spellings read the push order
/// backwards — the header law wins: fn50(singleton, gate, flag=1).)
pub fn ord47_sel23(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_toggle(heap, sys, dg.singleton(), 0, 1); //     0x115d-0x116e
}
pub fn ord47_sel24(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_toggle(heap, sys, dg.singleton(), 1, 1); //     0x1186
}
pub fn ord47_sel25(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_toggle(heap, sys, dg.singleton(), 2, 1); //     0x11af
}
pub fn ord47_sel26(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_toggle(heap, sys, dg.singleton(), 3, 1); //     0x11d8
}
pub fn ord47_sel27(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_toggle(heap, sys, dg.singleton(), 4, 1); //     0x1201
}
pub fn ord47_sel28(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_toggle(heap, sys, dg.singleton(), 5, 1); //     0x122a
}
pub fn ord47_sel29(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_toggle(heap, sys, dg.singleton(), 6, 1); //     0x1253
}

/// PB114C fns 30-35 @ 0x126b..0x1355 (39 B ×6) — the SECOND sibling
/// family: each pushes its flag (0..5) + the singleton and calls fn37.
pub fn ord47_sel30(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_select(heap, sys, dg.singleton(), 0); //        0x127c-0x128b
}
pub fn ord47_sel31(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_select(heap, sys, dg.singleton(), 1); //        0x12a3
}
pub fn ord47_sel32(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_select(heap, sys, dg.singleton(), 2); //        0x12ca
}
pub fn ord47_sel33(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_select(heap, sys, dg.singleton(), 3); //        0x12f1
}
pub fn ord47_sel34(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_select(heap, sys, dg.singleton(), 4); //        0x1318
}
pub fn ord47_sel35(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_select(heap, sys, dg.singleton(), 5); //        0x133f
}

/// PB114C fn36 `Ord47Scroll36` @ 0x1355 (96 B, decomp FUN_1170_1355) —
/// the scroll engine: [arg] ± step; cb1; the idiv/imul snap
/// (quotient*step, the low word); if the snap < [arg]: cb1 again +
/// re-snap + store; the < 0 clamp; cb2 (the repaint).
pub fn ord47_scroll(heap: &mut Heap, sys: &mut impl SelectorSys, arg: FieldAddr, add: u8, step: u16, cb1: FarPtr, cb2: FarPtr) {
    let cur = heap.scene47(arg.obj).expect("the scroll target").word(arg.off);
    let v = if add != 0 {
        //                        0x136a cmp byte,0
        cur.wrapping_add(step) //                         0x1373
    } else {
        cur.wrapping_sub(step) //                         0x137b
    };
    heap.scene47_mut(arg.obj)
        .expect("the scroll target")
        .set_word(arg.off, v);
    let ax1 = sys.far_callback(cb1); //                   0x137e lcall [bp+0x12]
    let mut snap = snap_low(ax1, step);
    if (snap as i16)
        < (heap.scene47(arg.obj).expect("the scroll target").word(arg.off) as i16)
    {
        let ax2 = sys.far_callback(cb1); //               0x138e lcall
        snap = snap_low(ax2, step);
        heap.scene47_mut(arg.obj)
            .expect("the scroll target")
            .set_word(arg.off, snap); //                  0x1399
    }
    if (heap.scene47(arg.obj).expect("the scroll target").word(arg.off) as i16) < 0 {
        heap.scene47_mut(arg.obj)
            .expect("the scroll target")
            .set_word(arg.off, 0); //                     0x13a8
    }
    sys.far_callback(cb2); //                             0x13ad lcall [bp+0x16]
}

/// `cdq; idiv si; imul si` — the signed word quotient times the step,
/// truncated to the low word (the 0x1381-0x1384 snap).
fn snap_low(ax: u16, step: u16) -> u16 {
    let q = (ax as i16 as i32).wrapping_div(step as i16 as i32);
    (q.wrapping_mul(step as i16 as i32)) as i16 as u16
}

/// PC13B5 fn37 `Ord47Select37` @ 0x13b5 (180 B) — the select engine:
/// idx = fn44 (hit38); −1 -> out; the busy walk (S13Stop56(h, 0) on
/// every busy +0x9e channel), S13Stop56([p+flag*4+0x9e], 1), then the
/// ord43 route.
pub fn ord47_select(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, flag: u16) {
    let idx = ord47_hit38(heap, sys, this, flag); //      0x13d5 call 0x1838
    if idx == 0xffff {
        return; //                                        0x13e2 je
    }
    for si in 0..6u16 {
        //                                0x13e4-0x142a
        let h = heap.scene47(this).expect("the 0xea scene").far_slot(0x9e + si * 4);
        if sys.s13_busy(h) {
            //                        0x13fd
            sys.s13_stop56(h, 0); //                      0x141f add sp,6
        }
    }
    let h = heap.scene47(this)
        .expect("the 0xea scene")
        .far_slot(0x9e + flag * 4);
    sys.s13_stop56(h, 1); //                              0x1443 add sp,6
    let key = heap.scene47(this).expect("the 0xea scene").far_slot(8);
    sys.ord43_route(key, FarPtr(idx as u32)); //          0x1459 add sp,6
}

/// PC13B5 fn38 `Ord47Wrap38` @ 0x1469 (37 B) — the wrapper: fn39 (the
/// singleton rides the pushed dword).
pub fn ord47_wrap38(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_scroll39(heap, sys, dg.singleton()); //         0x1484 call 0x148e
}

/// PC13B5 fn39 `Ord47Scroll39` @ 0x148e (60 B) — scroll39: fn36 on
/// [this+0x1a], add 0, step 6, callbacks (walker15, top).
pub fn ord47_scroll39(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far) {
    ord47_scroll(
        heap,
        sys,
        FieldAddr::of(this).add(0x1a),
        0,
        6,
        CB_WALKER15,
        CB_TOP,
    ); //                                                 0x14c0 call 0x1355
}

/// PC13B5 fn40 `Ord47Wrap40` @ 0x14ca (37 B) — the wrapper: fn41.
pub fn ord47_wrap40(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_scroll41(heap, sys, dg.singleton()); //         0x14e5 call 0x14ef
}

/// PC13B5 fn41 `Ord47Scroll41` @ 0x14ef (60 B) — scroll41: fn36 on
/// [this+0x1a], add 1, step 6.
pub fn ord47_scroll41(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far) {
    ord47_scroll(
        heap,
        sys,
        FieldAddr::of(this).add(0x1a),
        1,
        6,
        CB_WALKER15,
        CB_TOP,
    ); //                                                 0x1521 call 0x1355
}

/// PC13B5 fn42 `Ord47Walker15` @ 0x154f (215 B, decomp FUN_1170_154f)
/// — the 0x9e-channel walker: per si<6, h = [[0x2c8c]+si*4+0x9e];
/// nonzero -> the release ladder + the zero store (inside the if);
/// then fn43 (build) on EVERY si.
pub fn ord47_walker15(heap: &mut Heap, sys: &mut impl SelectorSys, tally: &mut Tally, dg: &mut SelectorDgroup) {
    sys.trio_reg55(); //                                  0x1569
    let s = dg.singleton();
    for si in 0..6u16 {
        //                                0x156d-0x1613
        let h = heap.scene47(s).expect("the singleton scene").far_slot(0x9e + si * 4);
        if h != FarPtr::NULL {
            let ax = sys.eh_release55(h); //              0x15b4 add sp,6
            tally.0 += ax as i32; //                      0x15bb movzx add
            sys.vt0(h, 3); //                             0x15d8 add sp,6
            heap.scene47_mut(s)
                .expect("the singleton scene")
                .set_far_slot(0x9e + si * 4, FarPtr::NULL); // 0x15f0
        }
        ord47_build43(heap, sys, tally, dg, s, si); //    0x1609 call 0x164a
    }
}

/// PC13B5 fn43 `Ord47Build43` @ 0x164a (494 B, decomp FUN_1170_164a)
/// — THE NODE BUILDER: idx = fn44; geom = [+0xd2+di*4]; lit =
/// [di*4+0x2cac]; idx != -1 -> S13Rel + the find + the match read +
/// the ×0xa+3/+2/+3 deltas; else flags 0 + 5/5/6; New(0x15);
/// S13Build(11 words); the −3 refund; the slot store; the stop chain.
pub fn ord47_build43(heap: &mut Heap, sys: &mut impl SelectorSys, tally: &mut Tally, dg: &SelectorDgroup, this: Far, flag: u16) {
    let di = flag; //                                     0x165e
    sys.trio_reg55(); //                                  0x1668
    let idx = ord47_hit38(heap, sys, this, di); //        0x1675 call 0x1838
    let geom = heap.scene47(this).expect("the 0xea scene").dword(0xd2 + di * 4); // 0x1688
    let lit = dg.lit_2cac[di as usize]; //                0x1697 [di*4+0x2cac]
    let f1: u8;
    let f2: u8;
    let d1: i32;
    let d2: i32;
    let d3: i32;
    if idx != 0xffff {
        //                        0x16a9
        let nd = sys.s13_rel(idx, 0); //                  0x16b3 add sp,4
        let key = heap.scene47(this).expect("the 0xea scene").dword(8);
        let r = sys.ord_find42(FarPtr(key), FarPtr::NULL); // 0x16cf
        f1 = 1; //                                        0x16dc
        let p64 = sys.read_ptr_field(r, 0x64);
        f2 = (sys.read_word_field(p64, 4) == idx) as u8; // 0x16e3-0x16f7
        let w = sys.read_word_field(nd, 8);
        d1 = (w as i16 as i32).wrapping_mul(0xa).wrapping_add(3); // 0x1701
        d2 = (w as i16 as i32).wrapping_mul(0xa).wrapping_add(2); // 0x1714
        d3 = d1; //                                       0x1720
    } else {
        f1 = 0; //                                        0x1737
        f2 = 0;
        d1 = 5; //                                        0x173f
        d2 = 5;
        d3 = 6;
    }
    let nd = match sys.far_alloc(heap, SZ_NODE_15) {
        //                       0x175a add sp,2
        Some(a) => FarPtr(a),
        None => FarPtr::NULL,
    };
    if nd != FarPtr::NULL {
        //                     0x1767
        let key = heap.scene47(this).expect("the 0xea scene").far_slot(4);
        sys.s13_build(nd, key, d2, d3, d1, geom as i32, lit as i32, lit as u16); // 0x1795
        tally.0 -= 3; //                                  0x179c 66-form sub
    }
    heap.scene47_mut(this)
        .expect("the 0xea scene")
        .set_far_slot(0x9e + di * 4, nd); //              0x17ba
    if f1 != 0 {
        sys.s13_stop56(nd, f2 as u16); //                        0x17e3 add sp,6
    }
    sys.s13_stop34_d(nd, f1 as u16); //                          0x1803 add sp,6
    sys.s13_stop15_b(nd, 1); //                           0x1821 add sp,6
}

/// PD1838 fn44 `Ord47Hit38` @ 0x1838 (62 B, decomp FUN_1170_1838) —
/// the hit test: si = fn46 + x + 0xb; t = fn45 + 0xb; t <= si -> -1.
pub fn ord47_hit38(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, x: u16) -> u16 {
    let mut si = ord47_cnt(heap, this); //                0x1852 call 0x1897
    si = si.wrapping_add(x).wrapping_add(0xb); //         0x1858/0x185b
    let t = ord47_top(sys).wrapping_add(0xb); //          0x1862/0x1865
    if t <= si {
        //                                0x1868 jg skips
        si = 0xffff; //                                   0x186c
    }
    si
}

/// PD1838 fn45 `Ord47Top` @ 0x1876 (33 B, decomp FUN_1170_1876) — top:
/// Ord48Count() - 1. (PB114C's scroll cb2 cell.)
pub fn ord47_top(sys: &mut impl SelectorSys) -> u16 {
    sys.ord48_count().wrapping_sub(1) //                  0x1889; dec si
}

/// PD1838 fn46 `Ord47Cnt46` @ 0x1897 (28 B) — the count getter:
/// [this+0x1a]. NON-EH.
pub fn ord47_cnt(heap: &mut Heap, this: Far) -> u16 {
    heap.scene47(this).expect("the 0xea scene").word(0x1a) // 0x18ab
}

/// PD1838 fn47 `Ord47World47` @ 0x18b3 (TRUE 70 B) — the world gate:
/// [0x4f4c] == 0 -> 0 (the exit block); [w2+0x14] != 1 -> 0; else
/// fn56 (Sel13b) + fn18 (Set50b) + 1.
pub fn ord47_world(
    heap: &mut Heap,
    sys: &mut impl SelectorSys,
    tally: &mut Tally,
    dg: &mut SelectorDgroup,
    this: Far,
    n: FarPtr,
    w: u16,
) -> u16 {
    if dg.scriptwin_4f4c == FarPtr::NULL {
        //                 0x18c4 cmp 0
        return 0; //                                      0x18f3 exit block
    }
    if sys.read_word_field(dg.scriptwin_4f4c, 0x14) != 1 {
        //                   0x18d0
        return 0; //                                      0x18f3
    }
    ord47_walker82(heap, sys, tally, dg); //              0x18d9 call 0x1d5a
    ord47_api2c(heap, sys, this, n.0 as u16); //          0x18e6 call 0x1021 (Set50b(this_, n))
    let _ = w; // the [bp+0xe] word the body never reads
    1 //                                                  0x18ec mov ax,1
}

/// PD1838 fn48 `Ord47Hitwalk48` @ 0x18f9 (TRUE 526 B, decomp
/// FUN_1170_18f9) — the hit walk: the want/f/di scan (hit2010 == want
/// while di<7), the [r+0x17]==0 reset, the grow loop while
/// [this+0x18] > 0, then the find loop (find203d, the dword compare)
/// — the [0x19cb..] continuation is the f/want resolution + return
/// path (the fn is void; the render ends the body there).
pub fn ord47_hitwalk(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, r: FarPtr) {
    let mut want = sys.read_word_field(r, 0x17); //       0x1910
    let mut di: u16 = 0xffff; //                          0x1917
    let mut f = false; //                                 0x191a
    while di < 7 && !f {
        //                       0x1926-0x1952
        di = di.wrapping_add(1);
        if ord47_hit2010(heap, this, di) == want {
            f = true; //                                  0x1944
        }
    }
    if sys.read_word_field(r, 0x17) == 0 {
        //                 0x1957
        f = true; //                                      0x1969
        want = 0; //                                      0x196d
    }
    if !f {
        //                                0x1972
        while heap.scene47(this).expect("the 0xea scene").word(0x18) > 0 {
            ord47_grow52(heap, sys, this); //             0x1982 call 0x1bfa
        }
    }
    for di in 0..7u16 {
        //                                0x1992-0x19ac
        let r2 = ord47_find203d(heap, sys, this, di); //  0x19b5 call 0x203d
        if r2.0 == want as u32 {
            //                    0x19c5 66-form cmp
            break;
        }
    }
}

/// PD1838 fn49 `Ord47State49` @ 0x1aa7 (92 B) — the state setter:
/// [this+0x2f] = st; the find on [this+8]; the world get2 == find ->
/// the clear.
pub fn ord47_state49(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &SelectorDgroup, this: Far, st: u8) {
    heap.scene47_mut(this)
        .expect("the 0xea scene")
        .set_byte(0x2f, st); //                           0x1abe
    let key = heap.scene47(this).expect("the 0xea scene").dword(8);
    let r = sys.ord_find42(FarPtr(key), FarPtr::NULL); // 0x1ad1
    if sys.ord40_get2(dg.world_pair()) == r {
        heap.scene47_mut(this)
            .expect("the 0xea scene")
            .set_byte(0x2f, 0); //                        0x1afa
    }
}

/// PD1838 fn50 `Ord47Toggle50` @ 0x1b03 (210 B, decomp
/// FUN_1170_1b03) — the toggle: r = fn59(gate); miss -> out; the busy
/// gate on [+0x82+gate*4]: busy + flag -> S13Stop56(0) + Ord43Go;
/// quiet -> S13Stop56(1) + Ord43Go2. (The PB114C sibling family's
/// fn50.)
pub fn ord47_toggle(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, gate: u16, flag: u8) {
    let si = gate; //                                     0x1b16
    let r = ord47_find203d(heap, sys, this, si); //       0x1b22 call 0x203d
    if r == FarPtr::NULL {
        return; //                                        0x1b33
    }
    let h = heap.scene47(this).expect("the 0xea scene").far_slot(0x82 + si * 4);
    if sys.s13_busy(h) {
        //                            0x1b4c
        if flag != 0 {
            //                        0x1b57
            sys.s13_stop56(h, 0); //                      0x1b74 add sp,6
            let key = heap.scene47(this).expect("the 0xea scene").far_slot(8);
            sys.ord43_go(key, r); //                      0x1b8d add sp,8
        }
    } else {
        sys.s13_stop56(h, 1); //                          0x1bad add sp,6
        let key = heap.scene47(this).expect("the 0xea scene").far_slot(8);
        sys.ord43_go2(key, r); //                         0x1bc6 add sp,8
    }
}

/// PE1BD5 fn51 `Ord47Wrap51` @ 0x1bd5 (37 B) — the wrapper: fn52.
pub fn ord47_wrap51(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_grow52(heap, sys, dg.singleton()); //           0x1bf0 call 0x1bfa
}

/// PE1BD5 fn52 `Ord47Grow52` @ 0x1bfa (60 B, decomp FUN_1170_1bfa) —
/// grow52: fn36 on [this+0x18], add 0, step 7, callbacks (walker82,
/// top2101). (Byte-verified: fn48's grow site 0x197a pushes exactly
/// the far `this` and cleans `add sp,4` (0x1985) — no extra n word
/// exists; fn52 reads only [bp+6]/[bp+8] (0x1c1b/0x1c21/0x1c25/
/// 0x1c28) and its plain `retf` (0x1c35) pops nothing; the fn51
/// wrapper 0x1be6 agrees: push singleton, call, `add sp,4`.)
pub fn ord47_grow52(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far) {
    ord47_scroll(
        heap,
        sys,
        FieldAddr::of(this).add(0x18),
        0,
        7,
        CB_WALKER82,
        CB_TOP2101,
    ); //                                                 0x1c2c call 0x1355
}

/// PE1BD5 fn53 `Ord47Wrap53` @ 0x1c36 (37 B) — the wrapper: fn54.
pub fn ord47_wrap53(heap: &mut Heap, sys: &mut impl SelectorSys, dg: &mut SelectorDgroup) {
    ord47_grow54(heap, sys, dg.singleton()); //           0x1c51 call 0x1c5b
}

/// PE1BD5 fn54 `Ord47Grow54` @ 0x1c5b (60 B, decomp FUN_1170_1c5b) —
/// grow54: fn36 on [this+0x18], add 1, step 7.
pub fn ord47_grow54(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far) {
    ord47_scroll(
        heap,
        sys,
        FieldAddr::of(this).add(0x18),
        1,
        7,
        CB_WALKER82,
        CB_TOP2101,
    ); //                                                 0x1c8d call 0x1355
}

/// PE1BD5 fn55 `Ord47Rect55` @ 0x1c97 (159 B, decomp FUN_1170_1c97) —
/// the rect test: rr = fn59(r); miss -> 0; else Ord5Test([w+0x54],
/// rr) != -1.
pub fn ord47_rect(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, r: u16) -> u8 {
    let rr = ord47_find203d(heap, sys, this, r); //       0x1cb8 call 0x203d
    if rr != FarPtr::NULL {
        //                            0x1ce0
        let key = heap.scene47(this).expect("the 0xea scene").dword(8);
        let w = sys.ord_find42(FarPtr(key), FarPtr::NULL); // 0x1cd3
        let hit = sys.ord5_test(FieldAddr::of(w.0 as Far).add(0x54), rr); // 0x1d00
        return (hit != 0xffff) as u8; //                  0x1d10-0x1d1d
    }
    0 //                                                  0x1ca9/0x1d2c (f = 0)
}

/// PE1BD5 fn56 `Ord47Walker82` @ 0x1d5a (215 B, decomp FUN_1170_1d5a)
/// — the 0x82-channel walker: per si<7, h = [[0x2c8c]+si*4+0x82];
/// nonzero -> the release ladder + the zero store (inside the if);
/// then fn57 (build) on EVERY si. (Sel13b's target.)
pub fn ord47_walker82(heap: &mut Heap, sys: &mut impl SelectorSys, tally: &mut Tally, dg: &mut SelectorDgroup) {
    sys.trio_reg55(); //                                  0x1d74
    let s = dg.singleton();
    for si in 0..7u16 {
        //                                0x1d7a-0x1e1e
        let h = heap.scene47(s).expect("the singleton scene").far_slot(0x82 + si * 4);
        if h != FarPtr::NULL {
            let ax = sys.eh_release55(h); //              0x1dbf add sp,6
            tally.0 += ax as i32; //                      0x1dc6 movzx add
            sys.vt0(h, 3); //                             0x1de3 add sp,6
            heap.scene47_mut(s)
                .expect("the singleton scene")
                .set_far_slot(0x82 + si * 4, FarPtr::NULL); // 0x1dfb
        }
        ord47_build57(heap, sys, tally, dg, s, si); //    0x1e14 call 0x1e55
    }
}

/// PE1BD5 fn57 `Ord47Build57` @ 0x1e55 (443 B, decomp FUN_1170_1e55)
/// — THE SFX BUILDER: idx = fn58; geom = [+0xb6+di*4]; lit =
/// [di*4+0x2c90]; lim = fn60; idx >= lim -> S13Rel2 + the ×0x3e8+1/0/
/// +1 deltas; else flags 0 + 8/7/8; New(0x15); S13Build; the −3
/// refund; the slot store; the gated stop56(nd, fn55) + stop34d +
/// stop15b.
pub fn ord47_build57(heap: &mut Heap, sys: &mut impl SelectorSys, tally: &mut Tally, dg: &SelectorDgroup, this: Far, flag: u16) {
    let di = flag; //                                     0x1e69
    sys.trio_reg55(); //                                  0x1e73
    let idx = ord47_hit2010(heap, this, di); //           0x1e80 call 0x2010
    let geom = heap.scene47(this).expect("the 0xea scene").dword(0xb6 + di * 4); // 0x1e93
    let lit = dg.lit_2c90[di as usize]; //                0x1ea2 [di*4+0x2c90]
    let lim = ord47_top2101(sys); //                      0x1eb2 call 0x2101
    let f1: u8;
    let d1: i32;
    let d2: i32;
    let d3: i32;
    if idx >= lim {
        //                            0x1eb5 jl skips
        let node = sys.s13_rel2(idx); //                  0x1ebe add sp,2
        f1 = 1; //                                        0x1ecb
        let w = sys.read_word_field(node, 8);
        d1 = (w as i16 as i32).wrapping_mul(0x3e8).wrapping_add(1); // 0x1ed6
        d2 = (w as i16 as i32).wrapping_mul(0x3e8); //    0x1ee2
        d3 = d1; //                                       0x1eee
    } else {
        f1 = 0; //                                        0x1f08
        d1 = 8; //                                        0x1f0c
        d2 = 7;
        d3 = 8;
    }
    let nd = match sys.far_alloc(heap, SZ_NODE_15) {
        //                       0x1f26 add sp,2
        Some(a) => FarPtr(a),
        None => FarPtr::NULL,
    };
    if nd != FarPtr::NULL {
        let key = heap.scene47(this).expect("the 0xea scene").far_slot(4);
        sys.s13_build(nd, key, d2, d3, d1, geom as i32, lit as i32, lit as u16); // 0x1f61
        tally.0 -= 3; //                                  0x1f69 66-form sub
    }
    heap.scene47_mut(this)
        .expect("the 0xea scene")
        .set_far_slot(0x82 + di * 4, nd); //              0x1f87
    if f1 != 0 {
        let hit = ord47_rect(heap, sys, this, di); //     0x1f9f call 0x1c97
        sys.s13_stop56(nd, hit as u16); //                       0x1fbb add sp,6
    }
    sys.s13_stop34_d(nd, f1 as u16); //                          0x1fdb add sp,6
    sys.s13_stop15_b(nd, 1); //                           0x1ff9 add sp,6
}

/// PE1BD5 fn58 `Ord47Hit2010` @ 0x2010 (45 B, decomp FUN_1170_2010) —
/// the sfx hit: fn61 + x + 1.
pub fn ord47_hit2010(heap: &mut Heap, this: Far, x: u16) -> u16 {
    let mut si = ord47_cnt2122(heap, this); //            0x202a call 0x2122
    si = si.wrapping_add(x); //                           0x2030
    si.wrapping_add(1) //                                 0x2035 inc si
}

/// PE1BD5 fn59 `Ord47Find203d` @ 0x203d (TRUE 196 B, decomp
/// FUN_1170_203d) — the find: q = [this+8] + 8 (the `add dx,8`
/// byte-offset form); want = fn58(r); the scan (Ord24Node(q, si),
/// [n+0x17] == want, bounded by [q+4]); miss -> 0; else the found
/// node.
pub fn ord47_find203d(heap: &mut Heap, sys: &mut impl SelectorSys, this: Far, r: u16) -> FarPtr {
    let base = heap.scene47(this).expect("the 0xea scene").dword(8);
    let q = FarPtr(base.wrapping_add(8)); //              0x205c add dx,8
    let want = ord47_hit2010(heap, this, r); //           0x206f call 0x2010
    let bound = sys.read_dword_field(q, 4); //            0x20b9 (the [q+4] bound)
    let mut si: u16 = 0;
    let mut di: u16 = 0;
    let mut f = false;
    while !f {
        //                            0x2082-0x20c7
        let n = sys.ord24_node(q, si as i16 as i32); //   0x2095 add sp,8
        if sys.read_word_field(n, 0x17) == want {
            f = true; //                                  0x20ae
            di = si; //                                   0x20b2
        }
        if (si as i32) >= bound as i32 {
            break; //                                     0x20b9 66-form jae
        }
        si = si.wrapping_add(1);
    }
    if !f {
        return FarPtr::NULL; //                           0x20f2 xor dx/xor ax
    }
    sys.ord24_node(q, di as i16 as i32) //                0x20e2 add sp,8
}

/// PE1BD5 fn60 `Ord47Top2101` @ 0x2101 (33 B, decomp FUN_1170_2101) —
/// top2101: Ord14Count() - 1.
pub fn ord47_top2101(sys: &mut impl SelectorSys) -> u16 {
    sys.ord14_count().wrapping_sub(1) //                  0x2114; dec si
}

/// PE1BD5 fn61 `Ord47Cnt2122` @ 0x2122 (28 B, decomp FUN_1170_2122) —
/// the count getter: [this+0x18]. NON-EH.
pub fn ord47_cnt2122(heap: &mut Heap, this: Far) -> u16 {
    heap.scene47(this).expect("the 0xea scene").word(0x18) // 0x2136
}
