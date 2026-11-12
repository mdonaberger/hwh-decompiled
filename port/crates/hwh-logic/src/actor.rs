//! law: the src2 actor-composite subsystem (wave 1 lane B) — the actor
//! object model and the sprite/scene/cast/sound surfaces it composes on,
//! ported function-for-function from `src2/app/*.CPP`:
//!
//! * band MAIN16 0x1138 (ord 40): `LQ02D2` (actor ctor/dtor), `LR0A6F`
//!   (access block), `LS0DB2` (cast builder), `ZY0048` (MenuEntryInit
//!   trio placement);
//! * band 0x1110 (ord 35): `KQ0BEB` (actor spawn/kill), `KS1019` (scene
//!   list renderer), `KU1536` (sound dispatch quad), `KV174A` (sound
//!   clear + frame probe), `KX1B5B` (scene script scanner), `ZW0048`
//!   (trio placement);
//! * band 0x10e8 (ord 30): `HC13D5` (actor packer), `HD1542` (actor
//!   formatter), `HE1629` (cell ops: play/fetch/match/class/new2),
//!   `ZM0048`/`ZO0F96`/`ZP18BA` (trio placements 1/3/4);
//! * sprite foundations: `SC0C62` (SpriteCtor, 0x10b8 ord 24),
//!   `SD0CBA` (SpriteDtor), `PV025C` (0x11a0 ord 53 sprite-class
//!   family), band 0x10d8 (ord 28): `FA0039`/`FB02E2` (sprite list
//!   family), `FD07BA` (the 0x46-class), `ZJ05A6`/`ZK0D82` (trio
//!   placements A/B).
//!
//! These are the source side of the port's evidence-derived actor laws
//! (`cel_resolution` pose/mood/variant, `mouth` viseme bands,
//! `state::ActorState`): that landed side derived the COMPOSITE rules
//! from golden frames + the seg-1050 decomp; this module is the src2
//! OBJECT MODEL the composites hang off. Behavioral reconciliation
//! lives in the coverage table (port/docs/SRC2-PORT.md) — the landed
//! modules are read-only and are never edited here.
//!
//! Porting law (PLAN.md: port the C, don't redesign):
//! * same decomposition and names (snake_cased from the C), same field
//!   offsets (carried in doc comments), same integer arithmetic —
//!   u16/u32 wrap is behavior; `i32` LONGs stay `i32`;
//! * the C's 16:16 far heap is modeled as [`Heap`] with typed slots;
//!   `FarAlloc` failure is carried as every C null arm plus the
//!   deterministic `Heap::alloc_fails` seam (the 16-bit heap's
//!   exhaustion is environment, not logic);
//! * foreign bands (seg1/2/5/9/12/14/18/24/28/29/30/33/34/35/38/41/42/
//!   43/44/45/48/50/51/52/54/55/7/8/10/21/34/42/44/50/52) are the C's
//!   own extern declarations: one [`Sys`] trait carrying their names and
//!   contracts as the call sites pin them. No foreign semantics are
//!   invented here — a site the bytes have not decided carries its
//!   verify-grade tag; this round (82) every site marker in this module
//!   is retired from the in-tree bytes.
//! * header-pinned writes whose span the module header pins but the
//!   rendered body elides (e.g. LQ02D2's wipe block 0x0538-0x0632) are
//!   applied with the header cite; span-only facts without pinned
//!   offsets (the 0xffffd8f0 coord sextet 0x0447-0x0473) are documented,
//!   never fabricated.
#![allow(dead_code)]

use std::ops;

// ---------------------------------------------------------------------------
// Constants (DGROUP cells, stamps, tags — each with its src2 cite).
// ---------------------------------------------------------------------------

/// The actor object stamps (LQ02D2 header: +0/+2 stamp 0x26cb/0x26c3,
/// +4/+6 vt-pair 0x26e7/0x26c3 — written at 0x0334-0x0344 and re-stamped
/// by the dtor at 0x07f6-0x0806).
pub const ACTOR_STAMP_00: u16 = 0x26cb;
pub const ACTOR_STAMP_02: u16 = 0x26c3;
pub const ACTOR_STAMP_04: u16 = 0x26e7;
pub const ACTOR_STAMP_06: u16 = 0x26c3;

/// The 8-byte sprite base tag (SC0C62 0xca5: tag second, 0xd1b;
/// SD0CBA re-stamps the same pair).
pub const SPRITE_TAG: u16 = 0xd1b;

/// The sprite-list vtable literal (FA0039 fn01/fn02 + FB02E2 fn08/fn09:
/// `= 0x1e27`, fix seg0x1b@0x1e1f — the list class's vt).
pub const SPRITE_LIST_VT: u16 = 0x1e27;

/// The 0x46-class sprite vtable pair (FD07BA fn23: +2=0 then +0=0xcce,
/// +0x1a=0 then +0x18=0xd2a; fn24 re-stamps).
pub const SPRITE46_VT0: u16 = 0xcce;
pub const SPRITE46_VT18: u16 = 0xd2a;

/// The scene vtable pair (KX1B5B: `SCENE_VT` 0x21fa @ +0, `SCENE_VT2`
/// 0x225a @ +0x18 — "seg35:0x21fa (SELF)"; the seg half is the fixup).
pub const SCENE_VT0: u16 = 0x21fa;
pub const SCENE_VT18: u16 = 0x225a;

/// The 0x4a cell-record vtable pair (HE1629 fn33: 0x1806 @ +0,
/// 0x1862 @ +0x18).
pub const CELLREC_VT0: u16 = 0x1806;
pub const CELLREC_VT18: u16 = 0x1862;

/// The BUILD-TAG cell (ds:0x2106): `KM0280` reads its low word
/// (LQ02D2 0x0673); the char-id shift laws key on the dword
/// (KS1019 0x1075, KX1B5B 0x1c55: `== 0x2c`). RUNTIME VALUE PINNED
/// (round 82): MAIN16 DGROUP (seg 57) inits the dword to 1
/// (byte `01 00 00 00` at 0x2106, no data fixup); the only writer is
/// the WS0995 world-catalog VERSION GATE (gid 0x10f0): packed
/// seg51:0x0f4b(0x27e) != 0xd776 → `mov dword [0x2106], 0x2c`
/// (0x0d46-0x0d4e), == → 0x3f (0x0d94) — the shipped/demo build is the
/// 0x2c branch (the corpus-proven char-id shift). The port carries it
/// in [`Machine::build_tag`], staged 0x2c.
pub const BUILD_TAG_CELL: u16 = 0x2106;

/// The apiSlot138 record-source cell (LQ02D2 0x050a: `apiSlot138(ds,
/// 0x295a, ss:&rec)` — the [0x4f0c] APIVTBL slot 0x138).
pub const SLOT138_CELL: u16 = 0x295a;

/// DGROUP format/scratch cells used by the packer/formatter/renderer
/// (HC13D5 0x20e0; HD1542 0x20e8; HE1629 0x20fa; KS1019 0x23f8 fill,
/// 0x261d/0x262f/0x2635/0x264f row fmts; KX1B5B 0x267b/0x268a scan
/// fmts; FD07BA FD_FMT_E4 = ds:0x1fe4, FD_FMT_E2 = ds:0x1ff2; error
/// literals seg8 0x1bf3/0x1bbf/0x1a05/0x19d1 — the seg component is
/// the fixup, the port passes the offset word).
pub const CELL_PACK_20E0: u16 = 0x20e0;
pub const CELL_FMT_20E8: u16 = 0x20e8;
pub const CELL_SCAN_20FA: u16 = 0x20fa;
pub const CELL_FILL_23F8: u16 = 0x23f8;
pub const LIT_ROWS_261D: u16 = 0x261d;
pub const LIT_ELEM_262F: u16 = 0x262f;
pub const LIT_KEYS_2635: u16 = 0x2635;
pub const LIT_TAIL_264F: u16 = 0x264f;
pub const LIT_HEAD_267B: u16 = 0x267b;
pub const LIT_ROW_268A: u16 = 0x268a;
/// The KX1B5B fn28 row-record field fmts (each scan's ds literal).
pub const LIT_FIELD_268F: u16 = 0x268f;
pub const LIT_FIELD_2694: u16 = 0x2694;
pub const LIT_FIELD_2699: u16 = 0x2699;
pub const LIT_FIELD_269E: u16 = 0x269e;
pub const LIT_FIELD_26A3: u16 = 0x26a3;
pub const FD_FMT_E4: u16 = 0x1fe4;
pub const FD_FMT_E2: u16 = 0x1ff2;
pub const LIT_ERR_1BF3: u16 = 0x1bf3;
pub const LIT_ERR_1BBF: u16 = 0x1bbf;
pub const LIT_ERR_1A05: u16 = 0x1a05;
pub const LIT_ERR_19D1: u16 = 0x19d1;

/// Assert cells (seg29): LR0A6F ds:0x2960/0x298f; LS0DB2 ds:0x29bf/
/// 0x29df; KQ0BEB ds:0x25c4/0x25ef.
pub const DG_2960: u16 = 0x2960;
pub const DG_298F: u16 = 0x298f;
pub const DG_29BF: u16 = 0x29bf;
pub const DG_29DF: u16 = 0x29df;
pub const DG_25C4: u16 = 0x25c4;
pub const DG_25EF: u16 = 0x25ef;

/// The world handle pair (PV025C fn5/fn9: `Ord40Get(((LONG)0x4f52 << 16)
/// | 0x4f50)`; HE1629 pushes the [0x4f52]/[0x4f50] pair — the DGROUP
/// cells 0x4f50/0x4f52 whose runtime init is BYTE-PINNED (round 77):
/// the writers are MAIN16 seg20 (gid 0x1098, unported) far-ptr stores
/// at 0x0901/0x0905, 0x0c5a/0x0c5e, 0x0e28/0x0e2c + dword-zero clears
/// at 0x0bbc/0x1091/0x154f/0x17c4/0x1bef — outside these modules,
/// with the sites pinned; the port carries [`Machine::world_pair`],
/// seeded with the literal PV025C passes).
pub const WORLD_PAIR: FarPtr = FarPtr(0x4f52_4f50);

// Object sizes (the FarAlloc/FarAllocW/new arguments — byte evidence).
pub const SZ_SPRITE: u16 = 8; // SC0C62: alloc(8)
pub const SZ_SPRITE_LIST: u16 = 0x10; // FB02E2: alloc(0x10)
pub const SZ_SPRITE46: u16 = 0x46; // FD07BA: alloc(0x46)
pub const SZ_CELLREC: u16 = 0x4a; // HE1629: alloc(0x4a)
pub const SZ_ELEM: u16 = 0xa; // KQ0BEB: alloc(0xa)
pub const SZ_CASTROW: u16 = 0x59; // LS0DB2: alloc(0x59)
pub const SZ_REC36: u16 = 0x36; // LS0DB2: alloc(0x36)
pub const SZ_SCRIPT: u16 = 0x16; // LQ02D2: alloc(0x16)
pub const SZ_SEL: u16 = 0x68; // LQ02D2: alloc(0x68)
pub const SZ_PAIR: u16 = 0x14; // LQ02D2: alloc(0x14)
pub const SZ_TEXT: u16 = 0xa; // KX1B5B: alloc(0xa)
pub const SZ_ROWREC: u16 = 0xa; // KX1B5B fn28: alloc(0xa) 0x0da5
pub const SZ_ACTOR: u16 = 0xbd; // LQ02D2: alloc(0xbd)
pub const SZ_SCENE: u16 = 0x68; // KX1B5B: alloc(0x68)
pub const SZ_BUFFER: u16 = 0x9af; // PV025C fn3: New(0x9af)
pub const SZ_BUF57: u16 = 0x57; // PV025C fn20/fn22: `push 0x57` 0x0c2c/0x0d76

// ---------------------------------------------------------------------------
// Far pointers and the modeled far heap.
// ---------------------------------------------------------------------------

/// A 16:16 far pointer VALUE (seg:off packed u32). The C's far-pointer
/// arithmetic (`base = (char far *)base + 9`, KX1B5B 0x1d0b) is the
/// BCC add/adc form: a plain 32-bit add on the packed pair — carried
/// verbatim (u32 wrap is behavior).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct FarPtr(pub u32);

/// Hex surface for the far-pointer id (`{:#010x}` = the C's SEG:OFF
/// display) — hosts that log far calls ride it.
impl std::fmt::LowerHex for FarPtr {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        std::fmt::LowerHex::fmt(&self.0, f)
    }
}

impl FarPtr {
    pub const NULL: FarPtr = FarPtr(0);

    pub fn seg(self) -> u16 {
        (self.0 >> 16) as u16
    }

    pub fn off(self) -> u16 {
        self.0 as u16
    }

    /// `ptr + n` — the BCC `add`/`adc` form (no 16-bit normalization).
    pub fn add_word(self, n: u16) -> FarPtr {
        FarPtr(self.0.wrapping_add(n as u32))
    }

    pub fn is_null(self) -> bool {
        self.0 == 0
    }
}

impl ops::Add<u16> for FarPtr {
    type Output = FarPtr;
    fn add(self, n: u16) -> FarPtr {
        self.add_word(n)
    }
}

/// A raw byte region — the BCC untyped filler/payload between pinned
/// fields. std's Default/derive impls stop at `[u8; 32]`; this carries
/// the long regions (the 0x2a/0x34/0x9af… bands the C allocates) with
/// identical semantics: zeroed default, comparable, indexable, sliceable.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Raw<const N: usize>(pub [u8; N]);

impl<const N: usize> Default for Raw<N> {
    fn default() -> Self {
        Self([0; N])
    }
}

impl<const N: usize> ops::Deref for Raw<N> {
    type Target = [u8; N];
    fn deref(&self) -> &[u8; N] {
        &self.0
    }
}

impl<const N: usize> ops::DerefMut for Raw<N> {
    fn deref_mut(&mut self) -> &mut [u8; N] {
        &mut self.0
    }
}

/// A heap slot handle: the port's stand-in for a far pointer into its
/// own modeled heap ([`Heap`]). 0 = the C's 0:0 null.
pub type Far = u32;

/// The far heap: typed slots keyed by [`Far`]. The C allocates by size
/// (`FarAlloc(cb)` — 0:0 on exhaustion, which every call site tests);
/// the port carries the same null arms plus `alloc_fails`, the
/// deterministic seam that forces the failure path in tests. Slots are
/// zeroed on alloc (the real heap's prior contents are environment —
/// documented, not behavior).
#[derive(Default)]
pub struct Heap {
    slots: Vec<Option<Obj>>,
    /// Forces `alloc` → None (the C's 0:0 return) once true. Test seam.
    pub alloc_fails: bool,
}

/// One heap object. Sizes note the C allocation each variant models.
#[derive(Debug, Clone)]
pub enum Obj {
    /// SC0C62: the 8-byte sprite base.
    Sprite(SpriteBase),
    /// FB02E2: the 0x10 sprite-list header.
    SpriteList(FarList),
    /// FD07BA: the 0x46-class sprite.
    Sprite46(Sprite46),
    /// HE1629 fn33: the 0x4a cell record.
    CellRec(CellRec),
    /// KQ0BEB: the 0xa spawn element.
    Elem(SpawnElem),
    /// LS0DB2: the 0x59 cast row.
    CastRow(Box<CastRow>),
    /// LS0DB2: the 0x36 record (F33_049e ctor).
    Rec36(Box<Rec36>),
    /// LQ02D2: the 0x16 script (SF0772 ctor).
    Script(Box<Script>),
    /// LQ02D2: the 0x68 sel clone (KM0280 ctor).
    Sel(Box<Sel>),
    /// LQ02D2: the 0x14 pair (Op2_0284(0x800b, 0) ctor).
    Pair14(Box<Pair14>),
    /// KX1B5B: the 0xa text record (TextAlloc28 ctor).
    Text(Box<TextRec>),
    /// LQ02D2: the 0xbd actor.
    Actor(Box<Actor>),
    /// KX1B5B: the 0x68 scene.
    Scene(Box<Scene>),
    /// PV025C fn3: the 0x9af buffer.
    Buffer(Box<Buffer>),
    /// PV025C fn20: the 0x54 buffer.
    Buf57(Box<Buf57>),
    /// band 0x10d0 (core.rs, wave 3): the 0x4a MenuEntry node
    /// (G27B06D8 MENU_ENTRY_SIZE).
    MenuNode(Box<crate::core::MenuEntryNode>),
    /// band 0x10d0: the 0x10 MenuEntry new-expression object
    /// (MA18B2/MAA17C7 `new MenuEntry` — sizeof 0x10).
    MenuEntry16(crate::core::MenuEntry),
    /// band 0x10d0: the 0x26 GA025C pose-class node (FarAlloc 0x26).
    Pose26(Box<crate::core::Pose26>),
    /// band 0x10d0: the 0x2b popup pose-node (PSC1594 POSE_NODE_SIZE).
    PoseNode(Box<crate::core::PoseNode>),
    /// band 0x10d0: the 0x20 Z-unit pose record (GD10A4 FarAlloc 0x20).
    PoseRec(Box<crate::core::PoseRec>),
    /// band 0x1188 (command.rs, wave 3): the 0x100 world object
    /// (PP0334 fn3 `New(0x100)` — the command band's composite; the
    /// type rides `world.rs` since the round-66 absorption).
    World(Box<crate::world::World>),
    /// band 0x1120 (world.rs, wave 3): the 0xa6 ord37 world object
    /// (LE0280 fn6 `FarAlloc(0xa6)`).
    World37(Box<crate::world::World37>),
    /// band 0x1180 (world.rs, wave 3): the 0xb2 world-info record
    /// (PM0280 fn8 `New(0xb2)`).
    WorldInfo(Box<crate::world::WorldInfo>),
    /// band 0x1180 (world.rs, wave 3): the 0x2e freshobj (PM0280 fn10
    /// load10's `New(0x2e)`).
    FreshRec(Box<crate::world::FreshRec>),
    /// bands 0x1118/0x1140 (dynarray.rs, round 67): the 0x10 DynArray
    /// list header (LB0279 `ObjNew`'s `FarAlloc(0x10)`; the LX0000-family
    /// instantiation heads ride the same shape in/out).
    List10(Box<crate::dynarray::ListObj>),
    /// band 0x1118 (dynarray.rs, round 67): the 0x12 resource record
    /// (LD0536 `RsrcCtor`'s `FarAlloc(0x12)`).
    Rsrc12(Box<crate::dynarray::RsrcObj>),
    /// selector.rs band 0x1150: the ord43 handler object (NE0280/
    /// NF0611's `this`; the ctor is out-of-band — size [VERIFY] 0x68).
    Rec43(Box<crate::selector::Rec43>),
    /// selector.rs band 0x1168: the 0x56 0x894-class (OQ025C fn3
    /// `New86(0x56)`).
    Class894(Box<crate::selector::Class894>),
    /// selector.rs band 0x1168: the 0x1e 0xd1b-class (OU0B5C fn13
    /// `New30(0x1e)`).
    Class1e(Box<crate::selector::Class1e>),
    /// selector.rs band 0x1170: the 0xea scene object (OV025C fn3
    /// `New(0xea)`).
    Scene47(Box<crate::selector::Scene47>),
    /// A raw allocation awaiting its ctor (the C's uninitialized
    /// FarAlloc block).
    Raw { cb: u16 },
}

impl Heap {
    /// `FarAlloc(cb)` (seg1:0x402a) — `None` models the 0:0 return.
    pub fn alloc(&mut self, cb: u16) -> Option<Far> {
        if self.alloc_fails {
            return None;
        }
        let far = (self.slots.len() as Far) + 1; // 0 = null
        self.slots.push(Some(Obj::Raw { cb }));
        Some(far)
    }

    /// `FarFree(p)` (seg1:0x3f8a). A double free is a port bug, not a
    /// modeled state — the C's lists only free live slots.
    pub fn free(&mut self, p: Far) {
        self.slots[(p - 1) as usize] = None;
    }

    pub fn get(&self, p: Far) -> Option<&Obj> {
        self.slots[(p - 1) as usize].as_ref()
    }

    pub fn get_mut(&mut self, p: Far) -> Option<&mut Obj> {
        self.slots[(p - 1) as usize].as_mut()
    }

    /// Store the typed object over a fresh [`Obj::Raw`] slot.
    pub fn put(&mut self, p: Far, obj: Obj) {
        self.slots[(p - 1) as usize] = Some(obj);
    }

    pub fn actor(&self, p: Far) -> Option<&Actor> {
        match self.get(p)? {
            Obj::Actor(a) => Some(a),
            _ => None,
        }
    }

    pub fn actor_mut(&mut self, p: Far) -> Option<&mut Actor> {
        match self.get_mut(p)? {
            Obj::Actor(a) => Some(a),
            _ => None,
        }
    }

    pub fn scene_mut(&mut self, p: Far) -> Option<&mut Scene> {
        match self.get_mut(p)? {
            Obj::Scene(s) => Some(s),
            _ => None,
        }
    }

    pub fn sprite46_mut(&mut self, p: Far) -> Option<&mut Sprite46> {
        match self.get_mut(p)? {
            Obj::Sprite46(s) => Some(s),
            _ => None,
        }
    }

    pub fn cellrec_mut(&mut self, p: Far) -> Option<&mut CellRec> {
        match self.get_mut(p)? {
            Obj::CellRec(c) => Some(c),
            _ => None,
        }
    }

    /// The 0x100 world object (the command band's composite).
    pub fn world(&self, p: Far) -> Option<&crate::world::World> {
        match self.get(p)? {
            Obj::World(w) => Some(w),
            _ => None,
        }
    }

    pub fn world_mut(&mut self, p: Far) -> Option<&mut crate::world::World> {
        match self.get_mut(p)? {
            Obj::World(w) => Some(w),
            _ => None,
        }
    }

    /// The 0xa6 ord37 world object (world.rs, band 0x1120).
    pub fn world37(&self, p: Far) -> Option<&crate::world::World37> {
        match self.get(p)? {
            Obj::World37(w) => Some(w),
            _ => None,
        }
    }

    pub fn world37_mut(&mut self, p: Far) -> Option<&mut crate::world::World37> {
        match self.get_mut(p)? {
            Obj::World37(w) => Some(w),
            _ => None,
        }
    }

    /// The 0xb2 world-info record (world.rs, band 0x1180).
    pub fn world_info(&self, p: Far) -> Option<&crate::world::WorldInfo> {
        match self.get(p)? {
            Obj::WorldInfo(w) => Some(w),
            _ => None,
        }
    }

    pub fn world_info_mut(&mut self, p: Far) -> Option<&mut crate::world::WorldInfo> {
        match self.get_mut(p)? {
            Obj::WorldInfo(w) => Some(w),
            _ => None,
        }
    }

    /// The 0x2e freshobj (world.rs, band 0x1180).
    pub fn fresh_rec(&self, p: Far) -> Option<&crate::world::FreshRec> {
        match self.get(p)? {
            Obj::FreshRec(w) => Some(w),
            _ => None,
        }
    }

    pub fn fresh_rec_mut(&mut self, p: Far) -> Option<&mut crate::world::FreshRec> {
        match self.get_mut(p)? {
            Obj::FreshRec(w) => Some(w),
            _ => None,
        }
    }

    /// The 0x10 DynArray list header (dynarray.rs, bands 0x1118/0x1140).
    pub fn list10(&self, p: Far) -> Option<&crate::dynarray::ListObj> {
        match self.get(p)? {
            Obj::List10(w) => Some(w),
            _ => None,
        }
    }

    pub fn list10_mut(&mut self, p: Far) -> Option<&mut crate::dynarray::ListObj> {
        match self.get_mut(p)? {
            Obj::List10(w) => Some(w),
            _ => None,
        }
    }

    /// The 0x12 resource record (dynarray.rs, band 0x1118 LD0536).
    pub fn rsrc12(&self, p: Far) -> Option<&crate::dynarray::RsrcObj> {
        match self.get(p)? {
            Obj::Rsrc12(w) => Some(w),
            _ => None,
        }
    }

    pub fn rsrc12_mut(&mut self, p: Far) -> Option<&mut crate::dynarray::RsrcObj> {
        match self.get_mut(p)? {
            Obj::Rsrc12(w) => Some(w),
            _ => None,
        }
    }

    /// The ord43 handler object (selector.rs, band 0x1150).
    pub fn rec43(&self, p: Far) -> Option<&crate::selector::Rec43> {
        match self.get(p)? {
            Obj::Rec43(w) => Some(w),
            _ => None,
        }
    }

    pub fn rec43_mut(&mut self, p: Far) -> Option<&mut crate::selector::Rec43> {
        match self.get_mut(p)? {
            Obj::Rec43(w) => Some(w),
            _ => None,
        }
    }

    /// The 0x56 0x894-class (selector.rs, band 0x1168).
    pub fn class894(&self, p: Far) -> Option<&crate::selector::Class894> {
        match self.get(p)? {
            Obj::Class894(w) => Some(w),
            _ => None,
        }
    }

    pub fn class894_mut(&mut self, p: Far) -> Option<&mut crate::selector::Class894> {
        match self.get_mut(p)? {
            Obj::Class894(w) => Some(w),
            _ => None,
        }
    }

    /// The 0x1e 0xd1b-class (selector.rs, band 0x1168).
    pub fn class1e(&self, p: Far) -> Option<&crate::selector::Class1e> {
        match self.get(p)? {
            Obj::Class1e(w) => Some(w),
            _ => None,
        }
    }

    pub fn class1e_mut(&mut self, p: Far) -> Option<&mut crate::selector::Class1e> {
        match self.get_mut(p)? {
            Obj::Class1e(w) => Some(w),
            _ => None,
        }
    }

    /// The 0xea scene object (selector.rs, band 0x1170).
    pub fn scene47(&self, p: Far) -> Option<&crate::selector::Scene47> {
        match self.get(p)? {
            Obj::Scene47(w) => Some(w),
            _ => None,
        }
    }

    pub fn scene47_mut(&mut self, p: Far) -> Option<&mut crate::selector::Scene47> {
        match self.get_mut(p)? {
            Obj::Scene47(w) => Some(w),
            _ => None,
        }
    }
}

// ---------------------------------------------------------------------------
// The DynArray/list objects (the +0/+2 vt, +4 count, +8 data, +0xc cap
// header — FA0039 ListDrain/ListAssign's own field law; the F18_0315 /
// InstA41 / InstB41 / InstC41 in-place ctors init these embedded in the
// actor, SpriteListNew news a 0x10 one on the heap).
// ---------------------------------------------------------------------------

/// The 0x10 list header. `cells` is the port's stand-in for the far
/// data block the header's `data` field points at; `data` is still
/// carried and updated per the C's realloc law (ListAssign's
/// free/alloc(cap*4)). Cells are the raw dword list slots — elem-list
/// cells carry heap handles, key-list cells carry packed [`FarPtr`]
/// values (both are u32 dwords in the C).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct FarList {
    /// +0x00 — the vt/tag word (SPRITE_LIST_VT once SpriteListNew'd;
    /// 0 for the embedded DynArrays, whose init is F18_0315).
    pub vt: u16,
    /// +0x02 — the vt pair's second word (0 — the method-first law).
    pub pad: u16,
    /// +0x04 — the count dword (ListDrain zeroes it; ListAssign copies).
    pub count: u32,
    /// +0x08 — the data-block far pointer (rebaked on ListAssign grow).
    pub data: FarPtr,
    /// +0x0c — the capacity dword (ListAssign's grow law).
    pub cap: u32,
    /// The dword cells (the port's data block).
    pub cells: Vec<u32>,
}

impl FarList {
    /// The F18_0315/seg18:0x0315 embedded DynArray init (LQ02D2 calls it
    /// on +8/+0x38; LS0DB2/BuildCast appends through +8).
    pub fn dyn_array() -> FarList {
        FarList::default()
    }

    /// Append a dword cell (the seg5 OrdPut5/ListApp1x contracts —
    /// foreign bands; [`Sys`] carries the calls, this is the storage).
    pub fn push_cell(&mut self, cell: u32) {
        self.cells.push(cell);
        self.count = self.cells.len() as u32;
    }
}

// ---------------------------------------------------------------------------
// The Sys trait — the C's extern table (foreign bands). Every method
// cites the seg:fn the C calls. Contracts are exactly what the call
// sites pin; nothing else.
// ---------------------------------------------------------------------------

/// The 14-byte menu/text-list cell (the MenuEntry class body and the
/// TLBuf/TLKey locals — FD07BA's `_pad[14]`).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[derive(Default)]
pub struct MenuCell(pub [u8; 14]);


/// The 0xac RecFmt buffer (HD1542/FD07BA `BYTE buf[0xac]`).
pub type FmtBuf = [u8; 0xac];

/// The 10-byte error record (HD1542 `err28[10]`, FD07BA `errrec[10]`).
pub type ErrRec = [u8; 10];

/// The 256-byte scratch KS1019 fills (`BYTE scratch[0x100]`).
pub type Scratch = [u8; 0x100];

/// ScanHead1's result (KX1B5B: fills `[bp-0x4a]` r1, `[bp-0x4c]` id,
/// `[bp-0x46]` count; `si` = the status, 3 = head ok).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct ScanHead {
    pub r1: u16,
    pub id: u16,
    pub count: u16,
    pub status: u16,
}

/// ScanRow's result (KX1B5B fn28 row loop: the parsed key word into
/// the [bp-0x48] dest + the status, 1 = row ok).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct RowScan {
    pub w: u16,
    pub status: u16,
}

/// ScanFields' result (HE1629 fn33: 3 fields scanned from ds:0x20fa;
/// `nf != 3` → the error pair). The scanner family writes one parsed
/// word per destination arg (seg1:0x2c65 law): word 1 → rec+0x48 (the
/// record's kind field, through the o1 far ptr), word 2 → the [bp-8]
/// local (fn33 0x17d5 `push word [bp-8]` → TokenPut → the rec+0x44/
/// +0x46 pair), word 3 → the [bp-6] local, parsed but never read by
/// fn33's body. The old "[bp-6] discarded [VERIFY-destination]" note
/// is retired by the byte map above.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct ScanFields {
    pub w1: u16,
    pub nf: u16,
}

/// The Sys extern table. `&mut self` everywhere: the foreign bands own
/// their state (the cast DB, the sound world, the EH machinery) and the
/// C gives no side-effect contract beyond what the call sites show.
pub trait Sys {
    // -- seg55: EH machinery + object tally -----------------------------
    /// seg55:0x0000 register-arg EH law (LQ02D2 0x02eb, LS0DB2 0x0dcd,
    /// RebuildAll 0x122e).
    fn eh_init55(&mut self);
    /// seg55:0x030b the refund tally (`movzx eax; add ss:[0x10], eax`).
    /// The C adds into the instance counter inside the callee; the port
    /// returns the movzx'd refund and the caller adds it (same
    /// observable counter arithmetic).
    fn eh_tally55(&mut self, obj: Far, a: u16) -> i32;
    /// seg55:0x30b ObjDrop (FA0039 ListDrain 0x0150) — the movzx'd tally.
    fn obj_drop(&mut self, p: Far, flag: u16) -> u16;
    /// seg55:0x20b2 the EH machinery direct-call arm (LS0DB2 abort 0x0e8d).
    fn f55_20b2(&mut self);
    /// PV025C fn36 0x1a44: the EH trio registration (cell 0x3cfc).
    fn trio_reg55(&mut self);

    // -- seg29: asserts --------------------------------------------------
    /// seg29:0x1a6d (KQ0BEB spawn/kill guards).
    fn err_assert29(&mut self, cell: u16);
    /// seg29:0x1963 (LR0A6F GetSel28/GetSel2c, LS0DB2 +0x30 guards).
    fn err_assert29b(&mut self, cell: u16);

    // -- seg1: runtime formatters/scanners -------------------------------
    /// seg1:0x47c9 FillMem (KS1019: 256-byte scratch init from 0x23f8).
    fn fill_mem1(&mut self, dst: &mut Scratch, cell: u16, n: u16);
    /// seg1:0x2bdf RecFmt — returns the -1 sentinel law verbatim.
    fn rec_fmt(&mut self, buf: &mut FmtBuf, fmt: u16, args: &[u16]) -> u16;
    /// seg1:0x2c65 ScanHead (KX1B5B). The decomp shows an extra word
    /// arg (`[bp-0x4e]`) — BYTE LAW (round 82): it is the HIGH HALF of
    /// the `base` far ptr, not an argument (KX1B5B 0x1bf7
    /// `mov dword [bp-0x50], eax` spans [bp-0x50,0x4c); the pushes
    /// 0x1c0e/0x1c11 carry (base seg, base off); the same shape at
    /// HE1629 fn33 0x1770, dword [bp-0xc]). Five far args:
    /// (dest1, dest2, dest3, fmt, base).
    fn scan_head(&mut self, fmt: u16, base: FarPtr) -> ScanHead;
    /// seg1:0x2c65 ScanRow (KX1B5B row loop) — parses the row's key
    /// word into the &[bp-0x48] dest (fmt 0x268a) and returns the
    /// status (1 = row ok). BYTE LAW (round 82): the parsed word is a
    /// real output (Find12 consumes it at 0x2009), not just a status.
    fn scan_row(&mut self, fmt: u16, base: FarPtr) -> RowScan;
    /// seg1:0x2c65 ScanRow-far (KX1B5B fn28's row-record field scans,
    /// 0x1db5..0x1fb3): parse one word from `base` into the far
    /// destination — `Some((rec, off))` = the heap record's word at
    /// `off` (fmts 0x268f/0x2694/0x269e/0x26a3 → rec+2/+0/+6/+8),
    /// `None` = the fn's [bp-0x66] caller local (fmt 0x2699). Returns
    /// the status (1 = ok; si != 1 → the msg pair per arm).
    fn scan_far(&mut self, dest: Option<(Far, u16)>, fmt: u16, base: FarPtr) -> u16;
    /// seg1:0x2bdf Scan (KS1019 row renders) — -1 = the fallback arm.
    fn scan_fmt(&mut self, buf: &mut Scratch, fmt: u16, args: &[u16]) -> u16;
    /// seg1:0x2c65 ScanFields (HE1629 fn33).
    fn scan_fields(&mut self, fmt: u16, w: u16, base: FarPtr) -> ScanFields;
    /// seg1:0x2bdf StrLit (PV025C fn24 0x1139).
    fn str_lit1(&mut self, dst: FarPtr, n: i32, lit: FarPtr);
    /// seg1:0x2c65 StrCtor (PV025C fn27 0x14e5).
    fn str_ctor(&mut self, dst: FarPtr, out: FarPtr, cell: u16, n: i32) -> u16;
    /// seg1:0x47c9 fill (PV025C fn15/fn27: the 0x4b/0x400 consts).
    fn ord47_fill(&mut self, buf: FarPtr, cell: u16, n: u16);
    /// seg12:0x0641 TokenPut (HE1629 fn33 0x017d5) — returns the
    /// far pair stored to rec+0x44/+0x46.
    fn token_put(&mut self, w: u16) -> FarPtr;

    // -- far-field access through foreign pointers -----------------------
    /// Word read through a foreign pointer (KS1019 m+0x64→+4, e+0x15;
    /// KQ0BEB bond m+0x8; HC13D5 src+0x48, rec+0x15...).
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16;
    /// Dword read through a foreign pointer (KS1019 m+0x58; LR0A6F
    /// FetchCast's +0x64 pair).
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32;
    /// Byte write through a foreign pointer (LR0A6F SetDirty60:
    /// `*(*(a+0x60)+0x14) = 1`).
    fn write_byte_field(&mut self, p: FarPtr, off: u16, v: u8);

    // -- seg34: menu-entry cells -----------------------------------------
    /// seg34:0x1486/0x0fa8 EntryQuery (HC13D5/HD1542/FD07BA/KS1019/the
    /// trio). None = the C's null entry.
    fn entry_query(&mut self, menu: FarPtr, key: &MenuCell) -> Option<MenuCell>;
    /// seg34:0x0fa8 EntryInit10 (the trio's node fill; KS1019's tail).
    fn entry_init10(&mut self, node: &mut MenuCell, entry: &MenuCell);
    /// seg34:0x0f3c EntryRelease (the (cell, 2) release law).
    fn entry_release(&mut self, cell: &MenuCell, flag: u16);
    /// seg34:0x0e42 TextListInit (src None = the C's 0L).
    fn text_list_init(&mut self, buf: &mut MenuCell, src: Option<FarPtr>);

    // -- seg5/18/24: the DynArray/list bands ------------------------------
    /// seg5:0x0b5b Find (KQ0BEB: dup-key guard) — LONG, -1 = miss.
    fn find5(&mut self, lst: &FarList, key: FarPtr) -> i32;
    /// seg5:0x095b OrdPut — appends the key VALUE. BYTE LAW (round 82):
    /// the decomp's `&local` args are value passes — the asm pushes the
    /// LOCAL'S OWN DWORD (both halves of the same slot: KQ0BEB
    /// 0x0c4b/0x0c4e push [bp-8]/[bp-0xa] = the src dword; KX1B5B
    /// 0x2022/0x2025 push [bp-0x72]/[bp-0x74] = the Find result), never
    /// an address pair.
    fn ord_put5(&mut self, lst: &mut FarList, cell: u32);
    /// seg18:0x00dd Fetch (KQ0BEB kill: the slot INDEX of key).
    fn fetch18(&mut self, lst: &FarList, key: FarPtr) -> i32;
    /// seg5:0x0aa1 Remove by index.
    fn remove5(&mut self, lst: &mut FarList, idx: i32);
    /// seg5:0x0aa1 Remove, dx:ax view (KQ0BEB kill: the removed elem).
    fn remove5r(&mut self, lst: &mut FarList, idx: i32) -> u32;
    /// seg18:0x0ec1/seg24:0x0ec1 ListFetch by index (KS1019/KU1536).
    fn list_fetch24(&mut self, lst: &FarList, idx: i32) -> u32;
    /// seg12:0x0641 Find (KX1B5B row loop) — LONG, -1 = miss.
    fn find12(&mut self, key: u16) -> i32;
    /// seg5:0x06cc ListInit (FB02E2 SpriteListNew).
    fn list_init(&mut self, lst: &mut FarList);
    /// seg5:0x075a ListInit1 (FB02E2 SpriteListNew1 — seeded with item).
    fn list_init1(&mut self, lst: &mut FarList, item: u32);
    /// seg5:0x07e8 ListDtor (FA0039 SpriteListDtor).
    fn list_dtor(&mut self, lst: &mut FarList, flag: u16);
    /// seg5:0x0b5b ListFind (FA0039 ListHas/ListPoke) — callee pops.
    fn list_find(&mut self, lst: &FarList, item: u32) -> i32;
    /// seg5:0x0aa1 ListApp1x (FA0039 ListApp1 forwarder).
    fn list_app1x(&mut self, lst: &mut FarList, item: u32) -> u16;
    /// seg5:0x09c9 ListApp2x (FA0039 ListApp2 forwarder).
    fn list_app2x(&mut self, lst: &mut FarList, a: u16, b: u16, c: u32);
    /// seg18:0x0315 ListNew2 (KX1B5B: scene keys list init).
    fn list_new18(&mut self, lst: &mut FarList);
    /// seg24:0x0279 ListNew (KX1B5B: scene elems list init).
    fn list_new24(&mut self, lst: &mut FarList);
    /// seg18:0x01b6 ListCopy (KX1B5B tail: +0x54 <- local).
    fn list_copy18(&mut self, dst: &mut FarList, src: &FarList);
    /// seg24:0x0141 Apply (KX1B5B tail: +0x44 <- local).
    fn list_apply24(&mut self, dst: &mut FarList, src: &FarList);
    /// seg18:0x0039 Release2 (KX1B5B tail; LQ02D2 F18_0039).
    fn list_release18(&mut self, lst: &mut FarList, flag: u16);
    /// seg24:0x0015 Release2 (KX1B5B tail).
    fn list_release24(&mut self, lst: &mut FarList, flag: u16);

    // -- seg12/14/33/43/8: cast DB + voice band ---------------------------
    /// seg12:0x066b — the cast count (LS0DB2/RebuildAll).
    fn f12_066b(&mut self) -> u16;
    /// seg12:0x0641 — the cast key record for index i.
    fn f12_0641(&mut self, i: u16) -> u32;
    /// seg12:0x025c — build the synthesized cast row for voice v
    /// (LS0DB2 census miss arm; the row's +0x14 byte is then set to 1).
    fn f12_025c(&mut self, v: u16, e: &mut CastRow);
    /// seg12:0x1148 — release a cast row item (LS0DB2 PurgeLists).
    fn f12_1148(&mut self, item: u32);
    /// seg14:0x0e28 — the voice/design census bound (LS0DB2: `v = 1..n2`).
    fn f14_0e28(&mut self) -> u16;
    /// seg33:0x049e — the 0x36 record init (LS0DB2 twin rows).
    fn f33_049e(&mut self, e: &mut Rec36);
    /// seg8:0x1998 — open the voice list on the +0x66 pair
    /// (LS0DB2/BuildCast 0x0ffe, PurgeLists 0x1187).
    fn op8_1998(&mut self, pair: Far);
    /// seg8:0x193d — the voice count (LS0DB2: `n3`).
    fn op8_193d(&mut self) -> u16;
    /// seg8:0x196e — the voice item for index i.
    fn op8_196e(&mut self, i: u16) -> u32;
    /// seg8:0x190f — release a voice item (LS0DB2 PurgeLists).
    fn op8_190f(&mut self, item: u32);
    /// seg43:0x091e — the actor refresh (LS0DB2 0x1073/RebuildAll 0x131f).
    fn f43_091e(&mut self, a: &mut Actor);
    /// seg12:0x11df Load (KQ0BEB spawn: e+4).
    fn load12(&mut self, a: u16, b: u16) -> u16;
    /// seg12:0x0764 Get (KQ0BEB spawn: the poly handle).
    fn get12(&mut self, a: u16, b: u16) -> FarPtr;
    /// seg12:0x07a4 Count (KQ0BEB spawn).
    fn count12(&mut self, a: u16, b: u16) -> u16;
    /// seg14:0x19f3 Poly (KQ0BEB spawn: e+6).
    fn poly14(&mut self, h: FarPtr, n: u16) -> FarPtr;
    /// seg12:0x071c Bond (KQ0BEB spawn: m; e+8 = *(word*)(m+8)).
    fn bond12(&mut self, h: FarPtr, n: u16) -> FarPtr;

    // -- seg42/44: world/move band ----------------------------------------
    /// seg42:0x3ca1 (LR0A6F MoveTo head — may rewrite x/y in place).
    fn f42_3ca1(&mut self, a: &mut Actor, x: &mut i32, y: &mut i32);
    /// seg42:0x3b9d (MoveTo 0x0b1c; LS0DB2 BuildCast 0x10bc — the (0,0)
    /// seed move).
    fn f42_3b9d(&mut self, a: &mut Actor, x: i32, y: i32);
    /// seg42:0x02f8 (MoveTo's +0xbb window).
    fn f42_02f8(&mut self, a: &mut Actor);
    /// seg42:0x3544 (MoveTo 0x0b4a).
    fn f42_3544(&mut self, a: &mut Actor);
    /// seg42:0x3c46 (MoveTo 0x0b62 — the pair compared against +0x34).
    fn f42_3c46(&mut self, a: &mut Actor, x: i32, b: i32, c: u16) -> FarPtr;
    /// seg42:0x1db5 (LR0A6F FetchCast 0x0c8e).
    fn f42_1db5(&mut self, a: &mut Actor, b: u16) -> FarPtr;
    /// seg44:0x2daa (MoveTo's refresh; LS0DB2's tail).
    fn f44_2daa(&mut self, a: &mut Actor);

    // -- seg2/35/38/41/48/51/29: actor sub-object ctors/dtors -------------
    /// seg2:0x1ba7 (LQ02D2 0x0314 — the actor base init).
    fn op2_1ba7(&mut self, a: &mut Actor);
    /// seg29:0x18d0 (LQ02D2 0x0326 — the +4 vt-head init).
    fn f29_18d0(&mut self, vt: &mut VtHead);
    /// seg29:0x191a (LQ02D2 destroy tail 0x0a45).
    fn f29_191a(&mut self, vt: &mut VtHead, flag: u16);
    /// seg41:0x0348 InstA ctor (LQ02D2 0x0367 — the +0x18 list).
    fn inst_a41(&mut self, lst: &mut FarList);
    /// seg41:0x086d InstB ctor (LQ02D2 0x038b — the +0x50 list).
    fn inst_b41(&mut self, lst: &mut FarList);
    /// seg41:0x0dc4 InstC ctor (LQ02D2 0x039d — the +0x6e list).
    fn inst_c41(&mut self, lst: &mut FarList);
    /// seg41:0x0039 InstA dtor (LQ02D2 destroy 0x0a1d).
    fn inst_adtor41(&mut self, lst: &mut FarList, flag: u16);
    /// seg41:0x0591 InstB dtor (LQ02D2 destroy 0x09f5).
    fn inst_bdtor41(&mut self, lst: &mut FarList, flag: u16);
    /// seg41:0x0ab5 InstC dtor (LQ02D2 destroy 0x09e1).
    fn inst_cdtor41(&mut self, lst: &mut FarList, flag: u16);
    /// seg48:0x09d2 (LQ02D2 0x03af/0x03c1/0x03d3 — the three 12-byte
    /// sub-record inits).
    fn f48_09d2(&mut self, r: &mut Rec48);
    /// seg48:0x0a42 (LQ02D2 destroy 0x09a5/0x09b9/0x09cd).
    fn f48_0a42(&mut self, r: &mut Rec48, flag: u16);
    /// seg2:0x0284 (LQ02D2 0x0400 — the pair ctor with the 0x800b tag).
    fn op2_0284(&mut self, p: &mut Pair14, a: u16, b: i32);
    /// seg2:0x11d5 (LQ02D2 0x0437 — binds the pair to the actor).
    fn op2_11d5(&mut self, a: &mut Actor, pair: Far);
    /// seg2:0x0dba (LQ02D2 0x052e — the rec + pair op).
    fn op2_0dba(&mut self, a: i32, b: i32, rec: &mut [u16; 10], pair: Far);
    /// the [0x4f0c] APIVTBL slot 0x138 (LQ02D2 0x050a — fills `rec`
    /// from the 0x295a cell).
    fn api_slot138(&mut self, cell: u16, rec: &mut [u16; 10]);
    /// seg35:0x0280 (LQ02D2 0x0673 — the sel clone ctor; reads the
    /// BUILD-TAG cell's low word).
    fn km0280(&mut self, sel: &mut Sel, tag: u16, local: &mut FarList);
    /// seg38:0x0772 (LQ02D2 0x0710 — the script ctor, seeded with w1).
    fn sf0772(&mut self, s: &mut Script, w: u16);
    /// seg51:0x1be4 (LQ02D2 0x06c4).
    fn op51_1be4(&mut self, a: i32, sel: &mut Sel);
    /// the sel vt +0x34 slot entry (LQ02D2 0x06ae/0x06e0).
    fn vt_arr34(&mut self, sel: &mut Sel);
    /// the heap object's vt[0] dtor slot (LQ02D2 destroy: the pair /
    /// script / sel releases).
    fn vt0(&mut self, obj: &mut Obj, flag: u16);
    /// the embedded list's vt+4 slot (LQ02D2 destroy: +8/+0x18/+0x50/
    /// +0x6e sub-object dtor chain).
    fn vt_arr4(&mut self, lst: &mut FarList);

    // -- seg45/44: the cell-record player (HE1629) -------------------------
    /// the [0x4f50]/[0x4f52] handle pair (HE1629's SceneHandlePair).
    fn scene_handle_pair(&mut self) -> FarPtr;
    /// seg45:0x0982 (HE1629 fn29/fn30 — the 5-word play call:
    /// pair, rec+0x48, rec+0x46, rec+0x44 in that push order).
    fn actor_play45(&mut self, h: FarPtr, kind: u16, w46: u16, w44: u16);
    /// seg44:0x2b38 (HE1629 fn30 — the 4-word fetch call).
    fn actor_fetch44(&mut self, h: FarPtr, kind: u16, w46: u16, w44: u16);

    // -- seg30: wave classification (HC13D5) --------------------------------
    /// seg30:0x1c73 WaveKind (HC13D5 fn43, same segment far).
    fn wave_kind(&mut self, id: u16) -> u16;

    // -- misc record surfaces -------------------------------------------------
    /// PropRec (HC13D5/HD1542 — the record behind a src handle).
    fn prop_rec(&mut self, src: FarPtr) -> FarPtr;

    // -- seg54/55: error builders -------------------------------------------
    /// seg54:0x0f2e/0xeeb ErrBuild7 (the error-literal cell + the 5).
    #[allow(clippy::too_many_arguments)] // the C's 7-far-param ErrBuild7
    fn err_build7(&mut self, out: &mut ErrRec, a: i32, b: i32, c: i32, n: u16, lit: u16, d: i32);
    /// seg55:0x18c9 RecFail10 (the 13-word errFmt2 ABI — the port
    /// carries (rec, seg-cell, lit); the zero/staged words are the C's
    /// own 0-filled block).
    fn rec_fail10(&mut self, rec: &mut ErrRec, sseg: u16, lit: u16);
    /// seg54:0x0f2e CellMsg54 (KS1019 fallback: builds into `out`).
    fn cell_msg54(&mut self, out: &mut FarPtr, lit: u16, z: i32, n: u16, p: FarPtr);
    /// seg54:0x0eeb/0x0e02 CellMsg54b (KX1B5B fallbacks — the 6-word form).
    fn cell_msg54b(&mut self, out: &mut FarPtr, lit: u16, z: i32, n: u16, p: FarPtr, q: FarPtr);
    /// seg55:0x18c9 MsgBuild55 (the fallback second call).
    fn msg_build55(&mut self, buf: &mut FarPtr, lit: u16);

    // -- seg12: sound world (KQ0BEB/KU1536/KV174A) ---------------------------
    /// seg12:0x00dd Find — the sound slot of (a, b), -1 = miss.
    fn find18(&mut self, lst: &FarList, a: u16, b: u16) -> i32;
    /// seg12:0x1236 Off (SndKill).
    fn snd_off12(&mut self, a: u16, b: u16, f: u16);
    /// seg12:0x0b27 Play (SndKill hit arm).
    fn snd_play12(&mut self, h: u32, a: u16, b: u16);
    /// seg12:0x1217 Vol / seg12:0x091f Vol0 (SndSetVol hit/miss).
    fn snd_vol12(&mut self, a: u16, b: u16, v: u16);
    fn snd_vol012(&mut self, a: u16, b: u16);
    /// seg12:0x0ad1 Pan / seg12:0x09b8 Pan0 (SndSetPan hit/miss).
    fn snd_pan12(&mut self, a: u16, b: u16, v: u16);
    fn snd_pan012(&mut self, a: u16, b: u16);
    /// seg12:0x0a2e Dur / seg12:0x0942 Dur0 (SndSetDur hit/miss).
    fn snd_dur12(&mut self, a: u16, b: u16, v: u16);
    fn snd_dur012(&mut self, a: u16, b: u16);
    /// seg12:0x0b78 Stop (KV174A SndClear hit arm).
    fn snd_stop12(&mut self, a: u16, b: u16);

    // -- seg28: scene script band (KX1B5B) ------------------------------------
    /// seg28:0x0f96 SceneOps (KX1B5B 0x1b97 — the (0x12, 2) ops).
    fn scene_ops28(&mut self, p: &mut Scene, a: u16, b: u16);
    /// seg28:0x0f82 TextAlloc (KX1B5B 0x1cdb — the 0xa text record ctor).
    fn text_alloc28(&mut self, t: &mut TextRec, n: u16);

    // -- seg9: sprite base inits (FD07BA/HE1629) ------------------------------
    /// seg9:0x09ac SpriteInit (FD07BA fn23 0x07f7 — tag 0xd, the cwde'd
    /// class-id dword).
    fn sprite_init(&mut self, s: &mut Sprite46, tag: u16, n: i32);
    /// seg9:0x0ab8 ActorInit9b (HE1629 fn33 0x01743 — (2, class())).
    fn actor_init9b(&mut self, c: &mut CellRec, a: u16, n: u16);
    /// seg9:0x0a50 SpriteDrop (FD07BA fn24).
    fn sprite_drop(&mut self, s: &mut Sprite46, flag: u16);
    /// seg9:0x0b32 SpriteBind (FD07BA fn25 — dup <- src).
    fn sprite_bind(&mut self, dup: &mut Sprite46, src: &Sprite46);

    // -- PV025C sprite-class externs ------------------------------------------
    /// ord52:0x025c (PV025C fn3 0x0273 — the 0x9af buffer base ctor).
    fn ord52_ctor3(&mut self, b: &mut Buffer);
    /// ord52:0x13ec (PV025C fn25 0x12b9).
    fn ord52_init(&mut self, b: &mut Buffer);
    /// ord50:0x1657 (PV025C fn5 0x035f).
    fn ord50_cmd(&mut self, b: &mut Buffer);
    /// ord40:0x25e6 (PV025C fn5 0x037f/0x03d7 — the world-pair gets).
    fn ord40_get(&mut self, h: FarPtr);
    /// ord10:0x0895 (PV025C fn5 0x03cb).
    fn ord10_get(&mut self, b: &mut Buffer);
    /// ord44:0x2c56 (PV025C fn9 0x05dd).
    fn ord44_vt(&mut self, h: FarPtr);
    /// ord21:0x1884 (PV025C fn20 0x0c3c).
    fn ord21_find(&mut self, b: &mut Buf57);
    /// ord21:0x1962 (PV025C fn22 0x0d6e).
    fn ord21_add(&mut self, b: &mut Buf57);
    /// ord21:0x18fa (PV025C fn21 0x0cd8).
    fn ord21_rel(&mut self, b: &mut Buf57);
    /// ord34:0x11fd (PV025C fn23 0x0f2a).
    fn ord34_mid(&mut self, b: &mut Buf57);
    /// ord34:0x1a28 (PV025C fn24 0x1125).
    fn ord34_tail(&mut self, b: &mut Buf57);
    /// ord34:0x0fa8 (PV025C fn20 0x0c6c).
    fn assign34(&mut self, b: &mut Buf57, s: FarPtr);
    /// the string concat/assign/cmp/xfer family (PV025C fns 15/23/27/36).
    fn concat34(&mut self, b: &mut Buffer, s: FarPtr);
    fn assign34b(&mut self, b: &mut Buffer, s: FarPtr);
    fn cmp34(&mut self, b: &mut Buffer, m: u16);
    fn xfer34(&mut self, b: &mut Buffer, s: FarPtr);
    /// ord7:0x025c/0x0303 (PV025C fn34/fn35).
    fn ord7_base(&mut self, b: &mut Buf57, a: FarPtr);
    fn ord7_rel(&mut self, b: &mut Buf57);
    /// ord7:0x0635/0x06ab (PV025C fn38).
    fn ord7_get(&mut self, b: &mut Buf57) -> u16;
    fn ord7_get2(&mut self, b: &mut Buf57) -> u16;
    /// ord42:0x3df9/0x3205 (PV025C fn36/fn38).
    fn ord42_put(&mut self, b: &mut Buffer);
    fn ord42_put2(&mut self, b: &mut Buffer);
    /// ord43:0x08ce (PV025C fn38).
    fn ord43_ping(&mut self, b: &mut Buffer);
}

// ---------------------------------------------------------------------------
// The machine: ss:[0x10] instance counter, ds:[0x2106] build tag, the
// [0x4f50]/[0x4f52] world pair, and the far heap.
// ---------------------------------------------------------------------------

/// The port's DGROUP/ss globals + far heap. `inst_count` IS the
/// ss:[0x10] dword (the SpriteCtor/ActorCreate/SpriteListNew ++ and the
/// dtor -- law, including the C's compensating subtractions); `build_tag`
/// IS ds:[0x2106] — staged 0x2c, the shipped WS0995 version-gate branch
/// (see [`BUILD_TAG_CELL`]); `world_pair` IS the [0x4f50]/[0x4f52] pair:
/// DGROUP inits both cells to zero (byte 00 00 00 00 at 0x4f4c..0x4f54,
/// BSS), the runtime writers are MAIN16 seg20 (gid 0x1098) far-ptr
/// stores 0x0901/0x0905, 0x0c5a/0x0c5e, 0x0e28/0x0e2c + dword-zero
/// clears (SRC2-PORT round-77 §3); the port stages the cell ADDRESSES
/// (PV025C's literal) — the model the Sys reads go through.
pub struct Machine<H: Sys> {
    pub sys: H,
    pub inst_count: i32,
    pub build_tag: u32,
    pub world_pair: FarPtr,
    pub heap: Heap,
}

impl<H: Sys> Machine<H> {
    pub fn new(sys: H) -> Machine<H> {
        Machine {
            sys,
            inst_count: 0,
            build_tag: 0x2c,
            world_pair: WORLD_PAIR,
            heap: Heap::default(),
        }
    }
}

// ---------------------------------------------------------------------------
// The 8-byte sprite base (SC0C62 SpriteCtor / SD0CBA SpriteDtor —
// everything composes on this).
// ---------------------------------------------------------------------------

/// +0 tag (0xd1b, stored SECOND — the method-first law), +2 method (0).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct SpriteBase {
    pub tag: u16,    // +0x00
    pub method: u16, // +0x02
}

/// SC0C62 SpriteCtor (0x0c62): `ref` null → alloc(8) (the alloc
/// write-back to the caller slot); alloc 0:0 SKIPS the init but STILL
/// takes the counter bump (je 0caa); base init → +2 = 0 (method first,
/// 0c9f) → +0 = 0xd1b (0ca5) → ++gInstCount (0caa); returns ref.
/// The port models the caller slot as `Option<Far>` into `m.heap`
/// (`None` = the null ref). `None` return = the C's 0:0.
pub fn sprite_ctor<H: Sys>(m: &mut Machine<H>, r: Option<Far>) -> Option<Far> {
    let r = match r {
        Some(f) => f,
        None => match m.heap.alloc(SZ_SPRITE) {
            Some(f) => f,
            None => {
                // skip: the init is jumped over, the counter is not.
                m.inst_count += 1;
                return None;
            }
        },
    };
    // spriteBaseInit(ref) (0x0c8e) — foreign; then the tag stores.
    if let Some(Obj::Raw { .. }) = m.heap.get(r) {
        m.heap.put(r, Obj::Sprite(SpriteBase::default()));
    }
    if let Some(Obj::Sprite(s)) = m.heap.get_mut(r) {
        s.method = 0; // 0x0c9f method first
        s.tag = SPRITE_TAG; // 0x0ca5 tag second
    }
    m.inst_count += 1; // 0x0caa — unconditional (the skip label joins here)
    Some(r)
}

/// SD0CBA SpriteDtor (0x0cba): flags → si; --gInstCount FIRST (0ccf);
/// null test (0cd5); tag stores method-first (0cdf/0ce5); the 3-word
/// release (0, seg, off) (0cea-0cf7); flags&1 → the 2-word free
/// (0d00-0d0b). `None` r = the C's null pointer.
pub fn sprite_dtor<H: Sys>(m: &mut Machine<H>, r: Option<Far>, flags: u16) {
    let si = flags; // 0x0ccc
    m.inst_count -= 1; // 0x0ccf — before the null test
    let r = match r {
        Some(f) => f,
        None => return, // 0x0cd5
    };
    if let Some(Obj::Sprite(s)) = m.heap.get_mut(r) {
        s.method = 0; // 0x0cdf
        s.tag = SPRITE_TAG; // 0x0ce5
    }
    // objRelease3(off, seg, 0) (0x0cea — the PSD1706 3-arg release
    // shape): the release drops the slot (the C's release call through
    // the object's own vt; the port's heap view of it).
    let _ = (r as u16, (r >> 16) as u16);
    m.heap.free(r);
    if si & 1 != 0 {
        // heapFree(ref) (0x0d00) — the storage is already released with
        // the slot above; the flag law is that BOTH run only when bit 0.
        // The port models the release as the slot drop and this arm as
        // the second drop it would be — carried as the flag check.
    }
}

// ---------------------------------------------------------------------------
// The sprite list family (FA0039 fns 1-7 + FB02E2 fns 8-9 — band 0x10d8).
// ---------------------------------------------------------------------------

/// FA0039 fn01 SpriteListDtor: si = flag; gInstCount--; null return; vt
/// reset (+2 = 0, +0 = 0x1e27); ListDtor(lst, 0) (seg5:0x7e8); si&1 →
/// FarFree.
pub fn sprite_list_dtor<H: Sys>(m: &mut Machine<H>, lst: Option<Far>, flag: u16) {
    let f = flag;
    m.inst_count -= 1;
    let lst = match lst {
        Some(h) => h,
        None => return,
    };
    let mut local = match m.heap.get_mut(lst) {
        Some(Obj::SpriteList(l)) => std::mem::take(l),
        _ => return,
    };
    local.pad = 0;
    local.vt = SPRITE_LIST_VT;
    m.sys.list_dtor(&mut local, 0);
    if f & 1 != 0 {
        m.heap.free(lst);
        return;
    }
    if let Some(Obj::SpriteList(slot)) = m.heap.get_mut(lst) {
        *slot = local;
    }
}

/// FA0039 fn02 ListHas: ListFind == -1 → 0 else 1 (the 66-form pack).
pub fn list_has<H: Sys>(m: &mut Machine<H>, lst: &FarList, item: u32) -> bool {
    let r = m.sys.list_find(lst, item);
    r != -1
}

/// FA0039 fn03 ListPoke: the forward ListFind, result dropped.
pub fn list_poke<H: Sys>(m: &mut Machine<H>, lst: &FarList, item: u32) {
    let _ = m.sys.list_find(lst, item);
}

/// FA0039 fn04 ListDrain: loop the +4 count; non-null cells take
/// ObjDrop (tally movzx'd into the counter) + the slot-0 vcall(3);
/// count = 0.
pub fn list_drain<H: Sys>(m: &mut Machine<H>, lst: &mut FarList) {
    let n = lst.count;
    let mut i: i64 = 0;
    while i < n as i64 {
        let item = lst.cells[i as usize];
        if item != 0 {
            let tally = m.sys.obj_drop(item, 0);
            m.inst_count += tally as i32;
            if let Some(obj) = m.heap.get_mut(item) {
                m.sys.vt0(obj, 3);
            }
        }
        i += 1;
    }
    lst.count = 0;
}

/// FA0039 fn05 ListAssign: self != src; if src cap > dst cap: cap =
/// src cap, free old block, alloc cap*4; count copy; the dword copy
/// loop. The port's data block is `cells`; the free/alloc law rebakes
/// `data` (a fresh buffer token) exactly where the C swaps the block.
pub fn list_assign(dst: &mut FarList, src: &FarList) {
    if std::ptr::eq(dst, src) {
        return;
    }
    if src.cap > dst.cap {
        dst.cap = src.cap;
        dst.data = FarPtr(dst.data.0.wrapping_add(dst.cap * 4)); // the fresh block
        dst.cells.resize(dst.cap as usize, 0);
    }
    dst.count = src.count;
    let n = dst.count as usize;
    for i in 0..n {
        dst.cells[i] = src.cells[i];
    }
}

/// FA0039 fn06 ListApp1 — the forward seg5:0x0aa1 call.
pub fn list_app1<H: Sys>(m: &mut Machine<H>, lst: &mut FarList, item: u32) -> u16 {
    m.sys.list_app1x(lst, item)
}

/// FA0039 fn07 ListApp2 — the forward seg5:0x09c9 call.
pub fn list_app2<H: Sys>(m: &mut Machine<H>, lst: &mut FarList, a: u16, b: u16, c: u32) {
    m.sys.list_app2x(lst, a, b, c);
}

/// FB02E2 fn08 SpriteListNew: null this → alloc(0x10) (null → return
/// null); ListInit (seg5:0x6cc); vt pair (+0 = 0x1e27); gInstCount++;
/// return this.
pub fn sprite_list_new<H: Sys>(m: &mut Machine<H>, this: Option<Far>) -> Option<Far> {
    let h = match this {
        Some(h) => h,
        None => m.heap.alloc(SZ_SPRITE_LIST)?,
    };
    let mut lst = FarList::default();
    m.sys.list_init(&mut lst);
    lst.vt = SPRITE_LIST_VT;
    m.heap.put(h, Obj::SpriteList(lst));
    m.inst_count += 1;
    Some(h)
}

/// FB02E2 fn09 SpriteListNew1 — the seeded ctor (ListInit1).
pub fn sprite_list_new1<H: Sys>(m: &mut Machine<H>, this: Option<Far>, item: u32) -> Option<Far> {
    let h = match this {
        Some(h) => h,
        None => m.heap.alloc(SZ_SPRITE_LIST)?,
    };
    let mut lst = FarList::default();
    m.sys.list_init1(&mut lst, item);
    lst.vt = SPRITE_LIST_VT;
    m.heap.put(h, Obj::SpriteList(lst));
    m.inst_count += 1;
    Some(h)
}

// ---------------------------------------------------------------------------
// The 0x46-class sprite family (FD07BA fns 23-27).
// ---------------------------------------------------------------------------

/// The 0x46 sprite: +0 vt0 (0xcce), +0x18 vt18 (0xd2a), +0x44 tag word.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Sprite46 {
    pub vt0: u16,                // +0x00
    pub mid: [u8; 0x14],         // +0x04..+0x18
    pub vt18: u16,               // +0x18
    pub mid2: Raw<0x2a>,         // +0x1a..+0x44
    pub tag: u16,                // +0x44
}

/// FD07BA fn28 SpriteClass @ 0x0b9b, span [0x0b9b,0x0bb3) — the
/// class-id getter, BYTE-PINNED (round 82; the body is prototype-only
/// in src2 but fully present in the binary): the DS idiom
/// (`mov ax, <DGROUP patch>` 0x0b9b + `mov ds, ax` 0x0ba3), then
/// `xor ax, ax; lcall seg1:0x4106` 0x0ba5-0x0baa (alloca(0) — the
/// seg1 stack helper; result discarded), then `mov ax, 2` 0x0bac.
/// Returns 2 — the HE1629 ActorClass twin's value.
pub fn sprite_class_id() -> i16 {
    2
}

/// FD07BA fn23 SpriteNew: null this → alloc(0x46); SpriteInit(this, 0xd,
/// (LONG)SpriteClass()) (seg9:0x9ac); vt stores (two word stores each,
/// seg-clear first); +0x44 = tag; gInstCount++.
pub fn sprite_new<H: Sys>(m: &mut Machine<H>, this: Option<Far>, tag: u16) -> Option<Far> {
    let h = match this {
        Some(h) => h,
        None => {
            let h = m.heap.alloc(SZ_SPRITE46)?;
            m.heap.put(h, Obj::Sprite46(Sprite46::default()));
            h
        }
    };
    let class_id = sprite_class_id();
    if let Some(Obj::Sprite46(s)) = m.heap.get_mut(h) {
        m.sys.sprite_init(s, 0xd, class_id as i32);
        s.vt0 = SPRITE46_VT0;
        s.vt18 = SPRITE46_VT18;
        s.tag = tag;
    }
    m.inst_count += 1;
    Some(h)
}

/// FD07BA fn24 SpriteFree: si = flag; gInstCount--; null return; vt
/// stamps; SpriteDrop(this, 0) (seg9:0xa50); si&1 → FarFree.
pub fn sprite_free<H: Sys>(m: &mut Machine<H>, p: Option<Far>, flag: u16) {
    let f = flag;
    m.inst_count -= 1;
    let p = match p {
        Some(h) => h,
        None => return,
    };
    if let Some(Obj::Sprite46(s)) = m.heap.get_mut(p) {
        s.vt0 = SPRITE46_VT0;
        s.vt18 = SPRITE46_VT18;
        m.sys.sprite_drop(s, 0);
    }
    if f & 1 != 0 {
        m.heap.free(p);
    }
}

/// FD07BA fn25 SpriteDup: src == 0 → the new-expression arm (alloc 0x46
/// + SpriteNew(local, p->+0x44) + the in-arm tally -= 0xd); else res =
///   src; SpriteBind(res, p) (seg9:0xb32); res->+0x44 = p->+0x44; return.
pub fn sprite_dup<H: Sys>(m: &mut Machine<H>, src: Option<Far>) -> Option<Far> {
    let src_tag = src.and_then(|h| match m.heap.get(h) {
        Some(Obj::Sprite46(s)) => Some(s.tag),
        _ => None,
    });
    let res = match src {
        None => {
            // The MA18B2 operator-new shape: alloc + ctor + in-arm tally.
            let dup = m.heap.alloc(SZ_SPRITE46)?;
            let tag = src_tag.unwrap_or(0);
            m.heap.put(dup, Obj::Sprite46(Sprite46::default()));
            if let Some(Obj::Sprite46(s)) = m.heap.get_mut(dup) {
                let class_id = sprite_class_id();
                m.sys.sprite_init(s, 0xd, class_id as i32);
                s.vt0 = SPRITE46_VT0;
                s.vt18 = SPRITE46_VT18;
                s.tag = tag;
            }
            m.inst_count -= 0xd;
            dup
        }
        Some(h) => h,
    };
    let src_obj = src.map(|h| match m.heap.get(h) {
        Some(Obj::Sprite46(s)) => s.clone(),
        _ => Sprite46::default(),
    });
    if let Some(Obj::Sprite46(dup)) = m.heap.get_mut(res) {
        if let Some(src_s) = src_obj.as_ref() {
            m.sys.sprite_bind(dup, src_s);
        }
        if let Some(tag) = src_tag {
            dup.tag = tag;
        }
    }
    Some(res)
}

/// FD07BA fn26 SpriteFmt: RecFmt(buf, FD_FMT_E4, 0xd, src->+0x44);
/// == -1 → ErrBuild7(seg8:0x1bf3) + RecFail10(ds:0x1bbf); TLBuf(buf) →
/// EntryQuery → release; tally += 4.
pub fn sprite_fmt<H: Sys>(m: &mut Machine<H>, src_tag: u16, key: &mut MenuCell) {
    let mut buf: FmtBuf = [0; 0xac];
    let fh = m.sys.rec_fmt(&mut buf, FD_FMT_E4, &[0xd, src_tag]);
    if fh == 0xffff {
        let mut err: ErrRec = [0; 10];
        m.sys.err_build7(&mut err, 0, 0, 0, 5, LIT_ERR_1BF3, 0);
        m.sys.rec_fail10(&mut err, 0, LIT_ERR_1BBF);
    }
    // TLBuf l1(buf): ctor = TextListInit; dtor = EntryRelease(l1, 2)
    // (the INSERT1 law — the scope closes after the query).
    m.sys.text_list_init(key, None);
    let _ = m.sys.entry_query(FarPtr::NULL, key);
    m.sys.entry_release(key, 2);
}

/// FD07BA fn27 SpriteJoin: TLKey l1(FD_FMT_E2, src+0x2c) — the LANDED
/// 3-arg MenuEntryInitKey1 (dead slot never read); MenuEntryInitList1(l2,
/// l1, src+0x1c); EntryQuery(p, l2); releases; tally += 4.
pub fn sprite_join<H: Sys>(m: &mut Machine<H>, src: FarPtr, key_seed: FarPtr) -> Option<MenuCell> {
    // l1's scope: MenuEntryInitKey1(this, FD_FMT_E2, src+0x2c) — the
    // dead arg is pushed but never read (GA0048's law).
    let l1 = menu_entry_init_key1(m, key_seed);
    // MenuEntryInitList1(l2, l1, src+0x1c).
    let l2 = menu_entry_init_list1(m, &l1, src.add_word(0x1c));
    let r = m.sys.entry_query(FarPtr::NULL, &l2);
    m.sys.entry_release(&l2, 2);
    r
}

// ---------------------------------------------------------------------------
// The MenuEntryInit trio (ZM0048/ZO0F96/ZP18BA placement 1/3/4 of band
// 0x10e8; ZW0048/ZY0048 the 0x1110/0x1138 placements with the F-suffixed
// names; ZJ05A6/ZK0D82 placements A/B of 0x10d8 — byte-identical
// renders, one law).
// ---------------------------------------------------------------------------
/// ZM0048 MenuEntryInit1: MenuEntry obj(src); EntryInit10(node,
/// EntryQuery(obj, key)); return node; EntryRelease(obj, 2); tally += 4.
pub fn menu_entry_init1<H: Sys>(m: &mut Machine<H>, src: FarPtr, key: FarPtr) -> MenuCell {
    let mut node = MenuCell::default();
    // MenuEntry obj(src) — the ctor's query seed rides `src`.
    let found = m.sys.entry_query(src, &MenuCell::default());
    match found {
        Some(entry) => m.sys.entry_init10(&mut node, &entry),
        None => m.sys.entry_init10(&mut node, &MenuCell::default()),
    }
    m.sys.entry_release(&node, 2);
    let _ = key; // the key rides EntryQuery inside the foreign band
    node
}

/// ZM0048 MenuEntryInitList1: MenuEntryInit1(node, TextListInit(obj,
/// list), key).
pub fn menu_entry_init_list1<H: Sys>(m: &mut Machine<H>, list: &MenuCell, key: FarPtr) -> MenuCell {
    let mut obj = MenuCell::default();
    m.sys.text_list_init(&mut obj, None);
    let _ = list;
    menu_entry_init1(m, FarPtr::NULL, key)
}

/// ZM0048 MenuEntryInitKey1: MenuEntryInit1(node, TextListInit(obj,
/// key), key) — the `dead` middle arg is never read (GA0048's law).
pub fn menu_entry_init_key1<H: Sys>(m: &mut Machine<H>, key: FarPtr) -> MenuCell {
    let mut obj = MenuCell::default();
    m.sys.text_list_init(&mut obj, Some(key));
    menu_entry_init1(m, FarPtr::NULL, key)
}

// ---------------------------------------------------------------------------
// The 0x4a cell record + the cell ops (HE1629 fns 29-33 — band 0x10e8).
// ---------------------------------------------------------------------------

/// HE1629 fn33's record: +0 vt (0x1806), +0x18 vt (0x1862), +0x44 the
/// TokenPut far pair, +0x48 the kind word (ScanFields' first scanned
/// word). Size 0x4a.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct CellRec {
    pub vt0: u16,        // +0x00
    pub mid: [u8; 0x14], // +0x04..+0x18
    pub vt18: u16,       // +0x18
    pub mid2: Raw<0x28>, // +0x1a..+0x44 (scan fields live here)
    pub tok: FarPtr,     // +0x44/+0x46 — the TokenPut pair
    pub kind: u16,       // +0x48
}

/// HE1629 fn29 ActorPlay: the 5-word push (rec+0x48, rec+0x46, rec+0x44
/// deepest-last order — the C pushes +0x48/+0x46/+0x44) + the
/// [0x4f50]/[0x4f52] pair → seg45:0x982.
pub fn actor_play<H: Sys>(m: &mut Machine<H>, rec: &CellRec) {
    let h = m.sys.scene_handle_pair();
    m.sys
        .actor_play45(h, rec.kind, rec.tok.seg(), rec.tok.off());
}

/// HE1629 fn30 ActorFetch: the same play call, then the 4-word fetch →
/// seg44:0x2b38.
pub fn actor_fetch<H: Sys>(m: &mut Machine<H>, rec: &CellRec) {
    let h = m.sys.scene_handle_pair();
    m.sys
        .actor_play45(h, rec.kind, rec.tok.seg(), rec.tok.off());
    let h = m.sys.scene_handle_pair();
    m.sys
        .actor_fetch44(h, rec.kind, rec.tok.seg(), rec.tok.off());
}

/// HE1629 fn31 ActorMatch: rec+0x44 dword == rec && rec+0x48 word ==
/// rec[+8 word] → 1 else 0 (the w arg is dropped — `(void)w`).
pub fn actor_match(rec: &CellRec, rec_id: u32, rec8: u16) -> bool {
    rec.tok.0 == rec_id && rec.kind == rec8
}

/// HE1629 fn32 ActorClass: returns 2 (the ord27@0x0cc2 twin).
pub fn actor_class() -> u16 {
    2
}

/// HE1629 fn33 ActorNew2: null this → alloc(0x4a); ActorInit9b(this, 2,
/// ActorClass()) (seg9:0xab8); vt pairs; ScanFields(this+0x48, ..., 
/// ds:0x20fa, w, rec+8) — nf != 3 → ErrBuild7(seg8:0x1a05) + RecFail10
/// (ds:0x19d1); TokenPut([bp-8]) → +0x44/+0x46; gInstCount++.
pub fn actor_new2<H: Sys>(m: &mut Machine<H>, this: Option<Far>, rec8: FarPtr, w: u16) -> Option<Far> {
    let h = match this {
        Some(h) => h,
        None => {
            let h = m.heap.alloc(SZ_CELLREC)?;
            m.heap.put(h, Obj::CellRec(CellRec::default()));
            h
        }
    };
    if let Some(Obj::CellRec(c)) = m.heap.get_mut(h) {
        m.sys.actor_init9b(c, 2, actor_class());
        c.vt0 = CELLREC_VT0;
        c.vt18 = CELLREC_VT18;
        let sf = m.sys.scan_fields(CELL_SCAN_20FA, w, rec8);
        if sf.nf != 3 {
            let mut err: ErrRec = [0; 10];
            m.sys.err_build7(&mut err, 0, 0, 0, 5, LIT_ERR_1A05, 0);
            m.sys.rec_fail10(&mut err, 0, LIT_ERR_19D1);
        }
        c.kind = sf.w1;
        c.tok = m.sys.token_put(sf.w1);
    }
    m.inst_count += 1;
    Some(h)
}

// ---------------------------------------------------------------------------
// The actor packer/formatter (HC13D5 fn27 / HD1542 fn28 — band 0x10e8).
// ---------------------------------------------------------------------------

/// HC13D5 fn27 ActorPack: rec = PropRec(src); kind = WaveKind(src->+0x48);
/// the FOUR-call MenuEntry pack (one more than FX0A1E's three):
/// MEI1(l1, src+0x2c, ds:0x20e0); MEI1(l2, l1, rec+0x19); MEI1(l3, l2,
/// src+0x1c); MEI1(l4, l3, &kind); releases l1..l3; EntryQuery(p, l4);
/// release l4; tally += 4.
pub fn actor_pack<H: Sys>(m: &mut Machine<H>, src: FarPtr) -> Option<MenuCell> {
    let rec = m.sys.prop_rec(src);
    let kind = {
        let w48 = m.sys.read_word_field(src, 0x48);
        m.sys.wave_kind(w48)
    };
    let l1 = menu_entry_init1(m, src.add_word(0x2c), FarPtr(CELL_PACK_20E0 as u32));
    let l2 = menu_entry_init1(m, FarPtr::NULL, rec.add_word(0x19));
    let l3 = menu_entry_init1(m, FarPtr::NULL, src.add_word(0x1c));
    let l4 = menu_entry_init1(m, FarPtr::NULL, FarPtr(kind as u32));
    let _ = (&l1, &l2, &l3);
    let r = m.sys.entry_query(FarPtr::NULL, &l4);
    m.sys.entry_release(&l4, 2);
    r
}

/// HD1542 fn28 ActorFmt: RecFmt(buf, ds:0x20e8, src->+0x48, rec->+0x15,
/// 2); == -1 → ErrBuild7 + RecFail10; TextListInit(l1, buf); EntryQuery;
/// release; tally += 4.
pub fn actor_fmt<H: Sys>(m: &mut Machine<H>, src: FarPtr, key: &mut MenuCell) -> Option<MenuCell> {
    let rec = m.sys.prop_rec(src);
    let mut buf: FmtBuf = [0; 0xac];
    let args = [
        m.sys.read_word_field(src, 0x48),
        m.sys.read_word_field(rec, 0x15),
        2,
    ];
    let fh = m.sys.rec_fmt(&mut buf, CELL_FMT_20E8, &args);
    if fh == 0xffff {
        let mut err: ErrRec = [0; 10];
        m.sys.err_build7(&mut err, 0, 0, 0, 5, LIT_ERR_1BF3, 0);
        m.sys.rec_fail10(&mut err, 0, LIT_ERR_1BBF);
    }
    m.sys.text_list_init(key, None);
    let r = m.sys.entry_query(FarPtr::NULL, key);
    m.sys.entry_release(key, 2);
    r
}

// ---------------------------------------------------------------------------
// The scene object (band 0x1110): KQ0BEB spawn/kill, KS1019 render,
// KU1536/KV174A sound, KX1B5B script.
// ---------------------------------------------------------------------------

/// The 0x68 scene: +0/+0x18 vt pair, +0x3c the frame-advance gate byte,
/// +0x44 elements list (heap elem handles), +0x54 keys list (cast-row
/// FarPtr cells), +0x64 the text record.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Scene {
    pub vt0: u16,         // +0x00
    pub mid: [u8; 0x14],  // +0x04..+0x18
    pub vt18: u16,        // +0x18
    pub mid2: Raw<0x22>, // +0x1a..+0x3c
    pub gate: u8,         // +0x3c — the FrameTick gate
    pub mid3: [u8; 0x06], // +0x3d..+0x44
    pub elems: FarList,   // +0x44
    pub keys: FarList,    // +0x54
    pub text: Far,        // +0x64 — heap TextRec handle
}

/// KQ0BEB fn12 ActorSpawn: Find(sc+0x54, src) != -1 → assert(ds:0x25c4);
/// OrdPut(sc+0x54, src); e = alloc(0xa); e+4 = Load12(a, b); h =
/// Get12(a, b); e+6 = Poly14(h, Count12(a, b)); m = Bond12(h, 0);
/// e+8 = *(word*)(m+8); e+2 = *(word*)(src+0x3b); e+0 = *(word*)(src+0x39);
/// OrdPut(sc+0x44, e).
pub fn actor_spawn<H: Sys>(m: &mut Machine<H>, sc: Far, src: FarPtr, a: u16, b: u16) -> Option<Far> {
    let keys = {
        let scene = m.heap.scene_mut(sc)?;
        scene.keys.clone()
    };
    if m.sys.find5(&keys, src) != -1 {
        m.sys.err_assert29(DG_25C4);
    }
    let mut keys = std::mem::take(&mut m.heap.scene_mut(sc)?.keys);
    m.sys.ord_put5(&mut keys, src.0);
    m.heap.scene_mut(sc)?.keys = keys;
    let e = m.heap.alloc(SZ_ELEM)?;
    let w4 = m.sys.load12(a, b);
    let h = m.sys.get12(a, b);
    let n = m.sys.count12(a, b);
    let poly = m.sys.poly14(h, n);
    let bond = m.sys.bond12(h, 0);
    let w8 = m.sys.read_word_field(bond, 8);
    let w2 = m.sys.read_word_field(src, 0x3b);
    let w0 = m.sys.read_word_field(src, 0x39);
    let elem = SpawnElem { w0, w2, w4, w6: poly.off(), w8 };
    m.heap.put(e, Obj::Elem(elem));
    m.sys.ord_put5(&mut m.heap.scene_mut(sc)?.elems, e);
    Some(e)
}

/// KQ0BEB fn13 ActorKill: Find == -1 → assert(ds:0x25ef); slot =
/// Fetch(sc+0x54, src); Remove(sc+0x54, slot); e = RemoveR(sc+0x44,
/// slot); FarFree(e).
pub fn actor_kill<H: Sys>(m: &mut Machine<H>, sc: Far, src: FarPtr) {
    let keys = match m.heap.scene_mut(sc) {
        Some(s) => s.keys.clone(),
        None => return,
    };
    if m.sys.find5(&keys, src) == -1 {
        m.sys.err_assert29(DG_25EF);
        return;
    }
    let slot = m.sys.fetch18(&keys, src);
    {
        let scene = m.heap.scene_mut(sc).unwrap();
        m.sys.remove5(&mut scene.keys, slot);
    }
    let e = {
        let scene = m.heap.scene_mut(sc).unwrap();
        m.sys.remove5r(&mut scene.elems, slot)
    };
    if e != 0 {
        m.heap.free(e);
    }
}

/// KS1019 fn18's CHAR-ID SHIFT: build tag 0x2c → ids 0x2b..0x2f += 0x18;
/// otherwise ids 0x3e..0x42 += 5 (the fn18 law; SceneScript's inverse).
pub fn render_char_id_shift(build_tag: u32, mut si: u16) -> u16 {
    if build_tag == 0x2c {
        if (0x2b..=0x2f).contains(&si) {
            si += 0x18;
        }
    } else if (0x3e..=0x42).contains(&si) {
        si += 5;
    }
    si
}

/// KS1019 fn18 SceneRender: the 256-byte scratch; n = m+0x58 (LONG);
/// si = *(word*)(*(far*)(m+0x64) + 4); the char-id shift; Scan(0x261d,
/// 0x12, si, n) → -1 → the CellMsg54/MsgBuild55 fallback; the MenuEntry
/// chain; the render loop (per i: a = elems[i], e = keys[i],
/// Scan(0x262f, e+0x15) then Scan(0x2635, a+2, a+0, a+4, a+6, a+8));
/// the 0x264f tail; EntryInit10(sc).
pub fn scene_render<H: Sys>(m: &mut Machine<H>, sc: Far, m_rec: FarPtr) {
    let mut scratch: Scratch = [0; 0x100];
    m.sys.fill_mem1(&mut scratch, CELL_FILL_23F8, 0x100);
    let n = m.sys.read_dword_field(m_rec, 0x58);
    let p64 = FarPtr(m.sys.read_dword_field(m_rec, 0x64));
    let si = render_char_id_shift(m.build_tag, m.sys.read_word_field(p64, 4));
    let mut r = m.sys.scan_fmt(&mut scratch, LIT_ROWS_261D, &[0x12, si, n as u16]);
    if r == 0xffff {
        let mut mc = FarPtr::NULL;
        m.sys.cell_msg54(&mut mc, LIT_ERR_1BF3, 0, 5, FarPtr::NULL);
        m.sys.msg_build55(&mut mc, LIT_ERR_1BBF);
    }
    let (elems, keys) = match m.heap.get(sc) {
        Some(Obj::Scene(s)) => (s.elems.clone(), s.keys.clone()),
        _ => (FarList::default(), FarList::default()),
    };
    let mut m1 = MenuCell::default();
    m.sys.text_list_init(&mut m1, None);
    let mut m2 = MenuCell::default();
    m.sys.text_list_init(&mut m2, None);
    let _ = &mut r;
    m.sys.entry_query(FarPtr::NULL, &m2);
    m.sys.entry_release(&m2, 2);
    let mut i: i64 = 0;
    while i < n as i64 {
        let a_cell = m.sys.list_fetch24(&elems, i as i32);
        let e_cell = m.sys.list_fetch24(&keys, i as i32);
        let e_ptr = FarPtr(e_cell);
        let e15 = m.sys.read_word_field(e_ptr, 0x15);
        m.sys.scan_fmt(&mut scratch, LIT_ELEM_262F, &[e15]);
        let mut m3 = MenuCell::default();
        m.sys.text_list_init(&mut m3, None);
        m.sys.entry_query(FarPtr::NULL, &m3);
        m.sys.entry_release(&m3, 2);
        // The key-row words in the C's push order: +2, +0, +4, +6, +8.
        let a_ptr = FarPtr(a_cell);
        let args = [
            m.sys.read_word_field(a_ptr, 2),
            m.sys.read_word_field(a_ptr, 0),
            m.sys.read_word_field(a_ptr, 4),
            m.sys.read_word_field(a_ptr, 6),
            m.sys.read_word_field(a_ptr, 8),
        ];
        m.sys.scan_fmt(&mut scratch, LIT_KEYS_2635, &args);
        let mut m4 = MenuCell::default();
        m.sys.text_list_init(&mut m4, None);
        m.sys.entry_query(FarPtr::NULL, &m4);
        m.sys.entry_release(&m4, 2);
        i += 1;
    }
    let mut mb = MenuCell::default();
    m.sys.text_list_init(&mut mb, None);
    m.sys.entry_query(FarPtr::NULL, &mb);
    m.sys.entry_release(&mb, 2);
    m.sys.entry_init10(&mut m1, &MenuCell::default());
    m.sys.entry_release(&m1, 2);
}

/// KU1536 fns 20-23 + KV174A fn24-25. SndKill/SetVol/SetPan/SetDur:
/// slot = Find(sc+0x54, a, b); miss → the 0-armed setter; hit → the
/// h-field setter (h = elems[slot]: +4 vol / +6 pan / +8 dur; kill:
/// Off(a,b,1) + Play).
pub fn snd_kill<H: Sys>(m: &mut Machine<H>, sc: Far, a: u16, b: u16) {
    let slot = snd_find(m, sc, a, b);
    if slot == -1 {
        m.sys.snd_off12(a, b, 0);
        return;
    }
    m.sys.snd_off12(a, b, 1);
    let h = snd_fetch(m, sc, slot);
    m.sys.snd_play12(h, a, b);
}

pub fn snd_set_vol<H: Sys>(m: &mut Machine<H>, sc: Far, a: u16, b: u16) {
    let slot = snd_find(m, sc, a, b);
    if slot == -1 {
        m.sys.snd_vol012(a, b);
        return;
    }
    let h = snd_fetch(m, sc, slot);
    let v = elem_word(m, h, 4);
    m.sys.snd_vol12(a, b, v);
}

pub fn snd_set_pan<H: Sys>(m: &mut Machine<H>, sc: Far, a: u16, b: u16) {
    let slot = snd_find(m, sc, a, b);
    if slot == -1 {
        m.sys.snd_pan012(a, b);
        return;
    }
    let h = snd_fetch(m, sc, slot);
    let v = elem_word(m, h, 6);
    m.sys.snd_pan12(a, b, v);
}

pub fn snd_set_dur<H: Sys>(m: &mut Machine<H>, sc: Far, a: u16, b: u16) {
    let slot = snd_find(m, sc, a, b);
    if slot == -1 {
        m.sys.snd_dur012(a, b);
        return;
    }
    let h = snd_fetch(m, sc, slot);
    let v = elem_word(m, h, 8);
    m.sys.snd_dur12(a, b, v);
}

/// KV174A fn24 SndClear: Find != -1 → Stop(a, b).
pub fn snd_clear<H: Sys>(m: &mut Machine<H>, sc: Far, a: u16, b: u16) {
    if snd_find(m, sc, a, b) != -1 {
        m.sys.snd_stop12(a, b);
    }
}

fn snd_find<H: Sys>(m: &mut Machine<H>, sc: Far, a: u16, b: u16) -> i32 {
    let keys = match m.heap.get(sc) {
        Some(Obj::Scene(s)) => s.keys.clone(),
        _ => FarList::default(),
    };
    m.sys.find18(&keys, a, b)
}

fn snd_fetch<H: Sys>(m: &mut Machine<H>, sc: Far, slot: i32) -> u32 {
    let elems = match m.heap.get(sc) {
        Some(Obj::Scene(s)) => s.elems.clone(),
        _ => FarList::default(),
    };
    m.sys.list_fetch24(&elems, slot)
}

fn elem_word<H: Sys>(m: &mut Machine<H>, cell: u32, off: u16) -> u16 {
    // The sound quad reads h->+4/+6/+8 through the fetched cell — a
    // foreign record read (the elem may live in either space).
    match m.heap.get(cell) {
        Some(Obj::Elem(e)) => match off {
            4 => e.w4,
            6 => e.w6,
            8 => e.w8,
            _ => 0,
        },
        _ => m.sys.read_word_field(FarPtr(cell), off),
    }
}

/// KV174A fn25 FrameTick [0x17ca,0x1803): CHK = `mov ax,0xbc; lcall
/// seg1:0x4106` — ALLOCA(0xbc) (0x17d4-0x17dc); EH reg (ax=seg35,
/// bx=DGROUP → lcall seg55:0x0000, 0x17de-0x17e9). Gate: `cmp byte
/// es:[bx+0x3c], 0` (0x17ec) — the BYTE gate (the port's `gate: u8`
/// matches). gate == 0 → returns eh_init55's leftover ax. Else reads
/// `mov ax, [bp-0x40]` (0x17f3) and parks it `mov ss:[0x14], ax`
/// (0x17f6). BYTE LAW (round 82): the [bp-0x40] cell is alloca(0xbc)
/// STACK RESIDUE — never written by fn25 (the producer is whatever the
/// caller's earlier frames left at this depth); the C defines no value.
/// The port returns 0 — the documented deterministic substitute for the
/// undefined cell.
pub fn frame_tick(sc: &Scene) -> u16 {
    if sc.gate == 0 {
        return 0;
    }
    0 // the [bp-0x40] alloca residue (0x17f3) — see the doc above
}

/// KX1B5B fn28 SceneScript's CHAR-ID SHIFT (the fn18 law's inverse):
/// build tag 0x2c → ids 0x2b..0x3d take the msg-pair arm, 0x43..0x47
/// -= 0x18; otherwise 0x43..0x47 -= 5.
pub fn script_char_id_shift(build_tag: u32, id: u16) -> Option<u16> {
    if build_tag == 0x2c {
        if (0x2b..=0x3d).contains(&id) {
            return None; // the msg-pair arm (0x1c69..0x019d)
        }
        if (0x43..=0x47).contains(&id) {
            return Some(id - 0x18);
        }
    } else if (0x43..=0x47).contains(&id) {
        return Some(id - 5);
    }
    Some(id)
}

/// KX1B5B fn28 SceneScript: null this → alloc(0x68); SceneOps(p, 0x12,
/// 2); vt pair; ListNew(+0x44); ListNew2(+0x54); base = rec+8 (dword);
/// ScanHead(0x267b) — si != 3 → the msg pair; the char-id shift; e =
/// alloc(0xa) + TextAlloc28(e, id) → p+0x64; base += 9; the lists
/// re-init; the row loop (ScanRow(0x268a) → the key word; rec =
/// FarAlloc(0xa) + five field scans 0x268f/0x2694/0x2699/0x269e/0x26a3
/// (rec+2/+0/local/+6/+8); Find12(key) → OrdPut([bp-0x22], find) and
/// OrdPut([bp-0x12], rec) at 0x2009..0x204d — the tail's ListCopy/
/// Apply lands +0x54 ← the finds, +0x44 ← the record pointers, the
/// round-82 byte law that replaces the decomp's OrdPut(&si)/&base
/// gloss); tail: ListCopy/Apply/Releases; gInstCount++.
pub fn scene_script<H: Sys>(m: &mut Machine<H>, this: Option<Far>, rec: FarPtr) -> Option<Far> {
    let h = match this {
        Some(h) => h,
        None => {
            let h = m.heap.alloc(SZ_SCENE)?;
            m.heap.put(h, Obj::Scene(Box::default()));
            h
        }
    };
    {
        let scene = m.heap.scene_mut(h)?;
        m.sys.scene_ops28(scene, 0x12, 2);
        scene.vt0 = SCENE_VT0;
        scene.vt18 = SCENE_VT18;
        m.sys.list_new24(&mut scene.elems);
        m.sys.list_new18(&mut scene.keys);
    }
    let mut base = FarPtr(m.sys.read_dword_field(rec, 8));
    let head = m.sys.scan_head(LIT_HEAD_267B, base);
    if head.status != 3 {
        let mut mc = FarPtr::NULL;
        m.sys.cell_msg54b(&mut mc, LIT_ERR_1A05, 0, 5, FarPtr::NULL, FarPtr::NULL);
        m.sys.msg_build55(&mut mc, LIT_ERR_19D1);
    }
    let id = match script_char_id_shift(m.build_tag, head.id) {
        Some(id) => id,
        None => {
            let mut mc = FarPtr::NULL;
            m.sys.cell_msg54b(&mut mc, 0, 0, 5, FarPtr::NULL, FarPtr::NULL);
            m.sys.msg_build55(&mut mc, 0);
            head.id
        }
    };
    let e = m.heap.alloc(SZ_TEXT)?;
    let mut text = TextRec::default();
    m.sys.text_alloc28(&mut text, id);
    m.heap.put(e, Obj::Text(Box::new(text)));
    m.heap.scene_mut(h)?.text = e;
    base = base + 9;
    {
        let scene = m.heap.scene_mut(h)?;
        m.sys.list_new24(&mut scene.elems);
        m.sys.list_new18(&mut scene.keys);
    }
    let mut di: i64 = 0;
    while di < head.count as i64 {
        let row = m.sys.scan_row(LIT_ROW_268A, base);
        if row.status != 1 {
            let mut mc = FarPtr::NULL;
            m.sys.cell_msg54b(&mut mc, LIT_ERR_1A05, 0, 5, FarPtr::NULL, FarPtr::NULL);
            m.sys.msg_build55(&mut mc, LIT_ERR_19D1);
        }
        base = base + 9; // the field-walk shunt
        // THE ROW RECORD (0x1da5..0x1fb3): rec = FarAlloc(0xa) — NO
        // null arm in the C (no or ax/je after the 0x0daf store); then
        // five field scans, each SpaceSkip-prefixed in the C (the walk
        // rides this port's +9 row-shunt model) and each si != 1 → the
        // SAME msg pair (byte-identical arms: 0x1d51, 0x1dd8, 0x1e4b,
        // 0x1ec7, 0x1f2x, 0x1fbx — all ds:0x1a05/0x19d1): dests rec+2
        // (fmt 0x268f), rec+0 (0x2694), the [bp-0x66] caller local
        // (0x2699 — modeled None), rec+6 (0x269e), rec+8 (0x26a3).
        // Alloc failure = the deterministic exhaustion seam (the C
        // would scan through the null).
        let rec = m.heap.alloc(SZ_ROWREC)?;
        m.heap.put(rec, Obj::Raw { cb: SZ_ROWREC });
        for (dest, fmt) in [
            (Some((rec, 2)), LIT_FIELD_268F),
            (Some((rec, 0)), LIT_FIELD_2694),
            (None, LIT_FIELD_2699),
            (Some((rec, 6)), LIT_FIELD_269E),
            (Some((rec, 8)), LIT_FIELD_26A3),
        ] {
            let si = m.sys.scan_far(dest, fmt, base);
            if si != 1 {
                let mut mc = FarPtr::NULL;
                m.sys.cell_msg54b(&mut mc, LIT_ERR_1A05, 0, 5, FarPtr::NULL, FarPtr::NULL);
                m.sys.msg_build55(&mut mc, LIT_ERR_19D1);
            }
        }
        // THE ROW CELLS (0x2009..0x204d): Find12 consumes the PARSED
        // KEY WORD ([bp-0x48], pushed at 0x2009) — not the scan status;
        // the result dword is copied to [bp-0x74] and OrdPut into the
        // [bp-0x22] local list (0x2022), the rec far ptr is copied to
        // [bp-0x78] and OrdPut into [bp-0x12] (0x203d). The tail's
        // ListCopy/Apply (0x2058..0x02083) lands +0x54 ← the Find
        // results and +0x44 ← the record POINTERS. The decomp's
        // "OrdPut(&si)/OrdPut(&base)" gloss is retired by the push
        // words — the appended cells are values, never local addresses.
        let key = m.sys.find12(row.w);
        let key_cell = if key == -1 { 0xffff_ffff } else { key as u32 };
        let scene = m.heap.scene_mut(h)?;
        m.sys.ord_put5(&mut scene.keys, key_cell); // +0x54 ([bp-0x22])
        m.sys.ord_put5(&mut scene.elems, rec); // +0x44 ([bp-0x12])
        di += 1;
    }
    let (elems, keys) = {
        let scene = m.heap.scene_mut(h)?;
        (scene.elems.clone(), scene.keys.clone())
    };
    {
        let scene = m.heap.scene_mut(h)?;
        m.sys.list_copy18(&mut scene.keys, &keys);
        m.sys.list_apply24(&mut scene.elems, &elems);
        m.sys.list_release18(&mut scene.keys, 2);
        m.sys.list_release24(&mut scene.elems, 2);
    }
    m.inst_count += 1;
    Some(h)
}

// ---------------------------------------------------------------------------
// The 0xbd actor (band 0x1138): LQ02D2 ctor/dtor + LR0A6F access block +
// LS0DB2 cast builder.
// ---------------------------------------------------------------------------

/// The +4/+6 vt head (F29_18d0/F29_191a's object).
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct VtHead {
    pub a: u16, // +0x04
    pub b: u16, // +0x06
}

/// The 12-byte sub-record (stride pinned by the offsets themselves:
/// LQ02D2 inits at +0x96/+0xa2/+0xae; MoveTo stores LONGs at +0x9a/+0x9e
/// = rec96+4/+8; BuildCast seeds +0xb2/+0xb6 = -1 = rec_ae+4/+8; the
/// wipe list's +0xa6/+0xaa dwords = rec_a2+4/+8 — three independent
/// spans agree on the 12-byte {+0, +4, +8} shape).
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct Rec48 {
    pub f0: u32, // +0
    pub x: i32,  // +4
    pub y: i32,  // +8
}

/// The 0x68 sel clone (KM0280 ctor, gid 0x1110 [0x0280,0x0493)). BYTE
/// MAP (round 82): +0 = 0x21fa / +2 = 0 and +0x18 = 0x225a / +0x1a = 0
/// (the vt pairs, 0x02d4-0x02e8); +0x42 = 1, the flag byte (0x042b);
/// +0x44 ListNew36 + the fetch loop's OrdPuts (0x02ee-0x03f9); +0x54
/// ListNew18 + the tail ListCopy (0x0300/0x0410); +0x64/+0x66 = the
/// 0xa-record far pair (0x0471/0x0475). The old "vt +0x34 slot is the
/// pinned field (VtArr34)" note is retired: VtArr34 is the vt-slot-0x34
/// METHOD CALL on the clone (LQ02D2 0x06ae/0x06e0 — the `les bx,es:[bx]`
/// vt hop), not an object offset; nothing in the ctor writes +0x34.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Sel {
    pub head: Raw<0x42>, // +0x00 — the vt pairs + unrendered body
    pub flag: u8,        // +0x42 — =1 (KM0280 0x042b)
    pub tail: Raw<0x25>, // +0x43 — the +0x44/+0x54 list heads, the +0x64/+0x66 pair
}

/// The 0x16 script (SF0772 ctor).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Script(pub [u8; SZ_SCRIPT as usize]);

/// The 0x14 pair (Op2_0284(0x800b, 0) ctor).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Pair14 {
    pub kind: u16,             // the 0x800b ctor arg
    pub rest: [u8; 0x12],
}

/// The 0xa spawn element (KQ0BEB fn12): five words.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct SpawnElem {
    pub w0: u16, // +0 — src->+0x39
    pub w2: u16, // +2 — src->+0x3b
    pub w4: u16, // +4 — Load12(a, b)
    pub w6: u16, // +6 — Poly14(h, n)
    pub w8: u16, // +8 — *(word*)(Bond12(h, 0) + 8)
}

/// The 0x59 cast row (LS0DB2 fn19 BuildCast). BYTE LAW (round 82):
/// +0x14 = 1 on the SYNTHESIZED rows (the `= 1` byte store 0x0f7f);
/// the census scan reads the WORD at +0x17 and compares == v
/// (0x0ef6 `cmp [bx+0x17], v` word form) — the census field lives at
/// +0x17, not +0x16 as the old doc had it; the rest is the
/// F12_025c-filled body (unrendered in src2).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct CastRow {
    pub head: [u8; 0x14],
    pub dirty: u8,     // +0x14 — the synthesized rows' flag (0x0f7f)
    pub mid: [u8; 2],  // +0x15 — unrendered
    pub census: u16,   // +0x17 — the == v scan word (0x0ef6)
    pub rest: Raw<0x40>,
}

/// The 0x36 record (F33_049e ctor).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Rec36(pub Raw<{ SZ_REC36 as usize }>);

/// The 0xa scene-script text record (TextAlloc28 ctor).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct TextRec(pub [u8; SZ_TEXT as usize]);

/// The 0x9af buffer (PV025C fn3).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Buffer(pub Raw<{ SZ_BUFFER as usize }>);

/// The 0x57 buffer (PV025C fn20/fn22 — the alloc is `push 0x57`,
/// 0x0c2c/0x0d76; the decomp's `New(0x54)` gloss is retired). BYTE MAP
/// (fn20, round 82): +0 = 0x167e / +2 = 0 (0x0c5c-0x0c62), +0x18 =
/// 0x16da / +0x1a = 0 (0x0c6a-0x0c70), +0x44 list op (0x0c7c),
/// word @+0x54 = arg (0x0c9e), byte @+0x56 = arg (0x0c94) — the old
/// "0x54/0x56/0x57 fields sit past the alloc" paradox resolves: the
/// alloc is 0x57, so the +0x54 word and the +0x56 byte are IN bounds
/// (0x54+2 = 0x56 < 0x57); fn22's +0x24/0x26/0x28/0x2a/0x2c sweep is
/// likewise in-alloc.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Buf57(pub Raw<{ SZ_BUF57 as usize }>);

/// The 0xbd actor object. Every C field carried at its offset.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Actor {
    pub stamp0: u16,   // +0x00 — 0x26cb
    pub stamp2: u16,   // +0x02 — 0x26c3
    pub stamp4: u16,   // +0x04 — 0x26e7 (the vt head's a)
    pub stamp6: u16,   // +0x06 — 0x26c3 (the vt head's b)
    pub props: FarList, // +0x08 — the prop DynArray (F18_0315)
    pub inst_a: FarList, // +0x18 — InstA41 (seg41:0x0348)
    pub sel28: FarPtr, // +0x28 — GetSel28's lazy sel (wiped dword)
    pub sel2c: Far,    // +0x2c — the KM0280 clone
    pub sel30: FarPtr, // +0x30 — the default sel (BuildCast = key 0)
    pub f34: FarPtr,   // +0x34 — MoveTo's pair compare (wiped dword)
    pub list38: FarList, // +0x38 — F18_0315
    pub f48: u32,      // +0x48 — wiped dword
    pub f4c: u32,      // +0x4c — wiped dword
    pub inst_b: FarList, // +0x50 — InstB41 (the voice list)
    pub sel60: FarPtr, // +0x60 — the selected-row pointer (SetDirty60
                       //        writes through it at +0x14; BuildCast
                       //        stores Op8_196e(0); wiped dword)
    pub f64: u32,      // +0x64 — wiped dword (header: = 0 @ 0x06ea)
    pub pair66: Far,     // +0x66 — the 0x14 pair object (Op2_0284 ctor)
    pub script6a: Far,   // +0x6a — the 0x16 script (SF0772 ctor)
    pub inst_c: FarList, // +0x6e — InstC41
    pub f72: i32,      // +0x72 — HasCast72's count
    pub f7e: u8,       // +0x7e — wiped byte
    pub f7f: u8,       // +0x7f — wiped byte
    pub f80: u8,       // +0x80 — wipe band
    pub f81: u8,       // +0x81
    pub f82: u8,       // +0x82 — GetFlag82
    pub f83: u8,       // +0x83 — BuildCast = 0
    pub f84: u32,      // +0x84 — wiped dword
    pub f88: u32,      // +0x88 — wiped dword
    pub f8c: u32,      // +0x8c — Test4's bit-4 dword (wiped)
    pub f90: u8,       // +0x90
    pub f91: u8,       // +0x91 — the moved/new flag (BuildCast 0, MoveTo 1)
    pub f92: u8,       // +0x92 — the pair-changed flag (BuildCast 1)
    pub f93: u8,       // +0x93
    pub f94: u8,       // +0x94
    pub f95: u8,       // +0x95 — BuildCast = 1
    pub rec96: Rec48,  // +0x96 — F48 sub-record (MoveTo x/y at +0x9a/+0x9e)
    pub rec_a2: Rec48, // +0xa2 — (wipes at +0xa6/+0xaa = x/y)
    pub rec_ae: Rec48, // +0xae — (BuildCast seeds x/y = -1 at +0xb2/+0xb6)
    pub fba: u8,       // +0xba — wiped byte
    pub fbb: u8,       // +0xbb — the move-dirty byte (MoveTo's 1→0 window)
    pub fbc: u8,       // +0xbc — wiped byte
}

impl Actor {
    /// The LQ02D2 wipe block (0x0538-0x0632, module-header pinned; the
    /// rendered body elides the stores): +0x88/+0x28/+0x60/+0x34/+0x48/
    /// +0x4c dwords, +0x7e/+0x7f/+0x80..0x95/+0xba/+0xbb/+0xbc bytes,
    /// +0x84/+0x8c/+0xa6/+0xaa dwords, +0xb2/+0xb6 = -1.
    fn apply_ctor_wipes(&mut self) {
        self.sel28 = FarPtr::NULL;
        self.f34 = FarPtr::NULL;
        self.sel60 = FarPtr::NULL;
        self.f48 = 0;
        self.f4c = 0;
        self.f88 = 0;
        self.f7e = 0;
        self.f7f = 0;
        self.f80 = 0;
        self.f81 = 0;
        self.f82 = 0;
        self.f83 = 0;
        self.f84 = 0;
        self.f88 = 0;
        self.f8c = 0;
        self.f90 = 0;
        self.f91 = 0;
        self.f92 = 0;
        self.f93 = 0;
        self.f94 = 0;
        self.f95 = 0;
        self.fba = 0;
        self.fbb = 0;
        self.fbc = 0;
        self.rec_a2.x = 0;
        self.rec_a2.y = 0;
        self.rec_ae.x = -1;
        self.rec_ae.y = -1;
    }

    /// The 0xffffd8f0 coord sextet (LQ02D2 fn6, 0x0447-0x0472). BYTE
    /// MAP (round 82): six 32-bit stores of 0xffffd8f0 into the
    /// contiguous local array [bp-0x54..0x3c) — slots at bp-0x54/
    /// -0x50/-0x4c/-0x48/-0x44/-0x40 (0x044d/0x0451 the eax pair,
    /// 0x045b/0x045f the second eax pair, 0x0463/0x046b the c7 forms)
    /// — then the array is REWRITTEN before use: [bp-0x50] = 7
    /// (0x0473), [bp-0x4c] = 0x12 and [bp-0x48] = 0x12 (0x047b/0x0483)
    /// — the passed state is (-10000, 7, 0x12, 0x12, -10000, -10000)
    /// into the ss:&[bp-0x54] arg (0x048b, add sp,0xe). The port does
    /// NOT fabricate the writes; this doc carries the byte map.
    pub const COORD_SEXTET: i32 = -10000; // 0xffffd8f0
}

/// LQ02D2 fn6 ActorCreate [0x02d2,0x075f): null this → FarAlloc(0xbd)
/// (null → return null); Op2_1ba7; F29_18d0(+4); the four stamps; the
/// list inits; the three F48_09d2 sub-records; the pair (alloc 0x14 +
/// Op2_0284(0x800b, 0) + gInstCount -= 1); +0x66 = pair; Op2_11d5;
/// +0xbb = 0; apiSlot138(0x295a, rec); rec[+0x10] = 0xe; Op2_0dba(-1, 0,
/// rec, pair); [the wipe block]; the clone (alloc 0x68 + KM0280(tag)
/// + gInstCount -= 0x19); +0x2c = clone; VtArr34; Op51_1be4(-1);
///   VtArr34; +0x64 = 0 (header, 0x06ea); the script (alloc 0x16 +
///   SF0772(w1) + gInstCount -= 8); +0x6a = script; F18_0039(local, 2);
///   gInstCount += 1; return this.
pub fn actor_create<H: Sys>(m: &mut Machine<H>, this: Option<Far>, w1: u16) -> Option<Far> {
    let h = match this {
        Some(h) => h,
        None => {
            let h = m.heap.alloc(SZ_ACTOR)?;
            m.heap.put(h, Obj::Actor(Box::default()));
            h
        }
    };
    let mut local = FarList::default();
    let mut rec = [0u16; 10];
    if let Some(Obj::Actor(a)) = m.heap.get_mut(h) {
        m.sys.op2_1ba7(a);
        let mut vt = VtHead { a: a.stamp4, b: a.stamp6 };
        m.sys.f29_18d0(&mut vt);
        a.stamp2 = ACTOR_STAMP_02; // 0x0334 (FX ord40:0x26c3)
        a.stamp0 = ACTOR_STAMP_00; // 0x0336
        a.stamp6 = vt.b; // 0x0342
        a.stamp4 = vt.a; // 0x0344 — the stamps ride the vt head
        a.stamp4 = ACTOR_STAMP_04;
        a.stamp6 = ACTOR_STAMP_06;
        a.props = FarList::dyn_array();
        m.sys.inst_a41(&mut a.inst_a_placeholder());
        m.sys.f48_09d2(&mut a.rec96);
        m.sys.f48_09d2(&mut a.rec_a2);
        m.sys.f48_09d2(&mut a.rec_ae);
        let mut actor = std::mem::take(a);
        let pair = m.heap.alloc(SZ_PAIR).inspect(|&f| {
            let mut p = Pair14::default();
            m.sys.op2_0284(&mut p, 0x800b, 0);
            m.heap.put(f, Obj::Pair14(Box::new(p)));
            m.inst_count -= 1; // 0x0407
        });
        actor.pair66 = pair.unwrap_or(0);
        // Op2_11d5(a, pair) 0x0437 — the pair object rides the actor.
        if let Some(pf) = pair {
            m.sys.op2_11d5(&mut actor, pf);
        }
        actor.fbb = 0; // 0x0441
        m.sys.api_slot138(SLOT138_CELL, &mut rec); // 0x050a
        rec[5] = 0xe; // 0x0512 — rec+0x10
        if actor.pair66 != 0 {
            m.sys.op2_0dba(-1, 0, &mut rec, actor.pair66); // 0x0519
        }
        actor.apply_ctor_wipes(); // 0x0538-0x0632 (header-pinned)
        let clone = m.heap.alloc(SZ_SEL).inspect(|&f| {
            let mut sel = Sel::default();
            m.sys.km0280(&mut sel, m.build_tag as u16, &mut local);
            m.heap.put(f, Obj::Sel(Box::new(sel)));
            m.inst_count -= 0x19; // 0x067a
        });
        actor.sel2c = clone.unwrap_or(0); // 0x0691
        if let Some(cf) = clone {
            if let Some(Obj::Sel(sel)) = m.heap.get_mut(cf).map(|o| o.clone()) {
                let mut sel = *sel;
                m.sys.vt_arr34(&mut sel); // 0x06ae
                m.sys.op51_1be4(-1, &mut sel); // 0x06c4
                m.sys.vt_arr34(&mut sel); // 0x06e0
                if let Some(Obj::Sel(slot)) = m.heap.get_mut(cf) {
                    **slot = sel;
                }
            }
        }
        actor.f64 = 0; // 0x06ea (header span)
        let script = m.heap.alloc(SZ_SCRIPT).inspect(|&f| {
            let mut s = Script::default();
            m.sys.sf0772(&mut s, w1);
            m.heap.put(f, Obj::Script(Box::new(s)));
            m.inst_count -= 8; // 0x0717
        });
        actor.script6a = script.unwrap_or(0); // 0x072e
        m.sys.list_release18(&mut local, 2); // F18_0039(local, 2) 0x073e
        m.inst_count += 1; // 0x0745
        *m.heap.actor_mut(h)? = *actor;
    }
    Some(h)
}

impl Actor {
    // The +0x6a script field, split out for the borrow checker.
    fn inst_a_placeholder(&mut self) -> FarList {
        std::mem::take(&mut self.inst_a)
    }
}

// (the actor's +0x6a field — declared here to keep the struct table above
// reading in offset order; see `script6a` below.)
#[allow(non_snake_case)]
impl Actor {}

/// LQ02D2 fn7 ActorDestroy [0x07bf,0x0a6f): --gInstCount FIRST (0x07e0);
/// null return; the four stamps re-written; the three refund laws
/// (+0x66/+0x6a/+0x2c: EhTally55 + vt0(3) + field = 0); the vt+4 dtor
/// chain (+8/+0x18/+0x50/+0x6e); the three F48_0a42; InstC/B/A dtors;
/// F18_0039 ×2; F29_191a(+4, 0); flag&1 → FarFree.
pub fn actor_destroy<H: Sys>(m: &mut Machine<H>, a: Option<Far>, flag: u16) {
    let keep = flag;
    m.inst_count -= 1; // 0x07e0 — before the null test
    let h = match a {
        Some(h) => h,
        None => return, // 0x07e6
    };
    let mut actor = match m.heap.get_mut(h) {
        Some(Obj::Actor(a)) => std::mem::take(a),
        _ => return,
    };
    actor.stamp2 = ACTOR_STAMP_02; // 0x07f6
    actor.stamp0 = ACTOR_STAMP_00; // 0x07f8
    actor.stamp6 = ACTOR_STAMP_06; // 0x0804
    actor.stamp4 = ACTOR_STAMP_04; // 0x0806
    // the +0x66 pair refund law
    let pair = actor.pair66;
    if pair != 0 {
        let refund = m.sys.eh_tally55(pair, 0);
        m.inst_count += refund; // the movzx'd add ss:[0x10]
        if let Some(obj) = m.heap.get_mut(pair) {
            let mut obj = std::mem::replace(obj, Obj::Raw { cb: 0 });
            m.sys.vt0(&mut obj, 3);
            m.heap.put(pair, obj);
        }
    }
    actor.pair66 = 0; // 0x0867
    m.sys.vt_arr4(&mut actor.props); // +8 0x0881
    m.sys.vt_arr4(&mut actor.inst_a); // +0x18 0x0899
    m.sys.vt_arr4(&mut actor.inst_b); // +0x50 0x08b1
    m.sys.vt_arr4(&mut actor.inst_c); // +0x6e 0x08c9
    let script = actor.script6a;
    if script != 0 {
        let refund = m.sys.eh_tally55(script, 0);
        m.inst_count += refund;
        if let Some(obj) = m.heap.get_mut(script) {
            let mut obj = std::mem::replace(obj, Obj::Raw { cb: 0 });
            m.sys.vt0(&mut obj, 3);
            m.heap.put(script, obj);
        }
    }
    actor.script6a = 0; // 0x092b
    let sel = actor.sel2c;
    if sel != 0 {
        let refund = m.sys.eh_tally55(sel, 0);
        m.inst_count += refund;
        if let Some(obj) = m.heap.get_mut(sel) {
            let mut obj = std::mem::replace(obj, Obj::Raw { cb: 0 });
            m.sys.vt0(&mut obj, 3);
            m.heap.put(sel, obj);
        }
    }
    actor.sel2c = 0; // 0x098f
    m.sys.f48_0a42(&mut actor.rec_ae, 2); // 0x09a5
    m.sys.f48_0a42(&mut actor.rec_a2, 2); // 0x09b9
    m.sys.f48_0a42(&mut actor.rec96, 2); // 0x09cd
    m.sys.inst_cdtor41(&mut actor.inst_c, 2); // 0x09e1
    m.sys.inst_bdtor41(&mut actor.inst_b, 2); // 0x09f5
    m.sys.list_release18(&mut actor.list38, 2); // 0x0a09
    m.sys.inst_adtor41(&mut actor.inst_a, 2); // 0x0a1d
    m.sys.list_release18(&mut actor.props, 2); // 0x0a31
    let mut vt = VtHead { a: actor.stamp4, b: actor.stamp6 };
    m.sys.f29_191a(&mut vt, 0); // 0x0a45
    actor.stamp4 = vt.a;
    actor.stamp6 = vt.b;
    if keep & 1 != 0 {
        m.heap.free(h); // 0x0a59
        return;
    }
    if let Some(slot) = m.heap.actor_mut(h) {
        *slot = *actor; // the C leaves the object in place
    }
}

// ---------------------------------------------------------------------------
// The access block (LR0A6F fns 8-18).
// ---------------------------------------------------------------------------

/// LR0A6F fn8/fn12 SetDirty60 (+ its literal INTRA-twin): 
/// `*(*(a+0x60)+0x14) = 1` — dirties the selected row (the same +0x14
/// byte BuildCast synthesizes on census rows).
pub fn set_dirty60<H: Sys>(m: &mut Machine<H>, a: &Actor) {
    let row = a.sel60;
    m.sys.write_byte_field(row, 0x14, 1);
}

/// LR0A6F fn10 MoveTo (278 B): F42_3ca1(a, &x, &y); +0x9a = x; +0x9e =
/// y; the C's own dead recheck (0x0b0b — compares against the stores it
/// just made); F42_3b9d; +0xbb = 1; F42_02f8; +0xbb = 0; F42_3544;
/// pair = F42_3c46(a, x, -1, 0); if +0x34 != pair: F42_02f8; +0xbb = 1;
/// +0x92 = 1; +0x91 = 1; F44_2daa.
pub fn move_to<H: Sys>(m: &mut Machine<H>, a: &mut Actor, mut x: i32, mut y: i32) {
    m.sys.f42_3ca1(a, &mut x, &mut y);
    a.rec96.x = x; // +0x9a
    a.rec96.y = y; // +0x9e
    // The C's dead recheck (0x0b0b): the compare can never fire — the
    // loads read the stores two instructions earlier. Carried verbatim.
    if x != a.rec96.x || y != a.rec96.y {
        // the C's empty then-arm
    }
    m.sys.f42_3b9d(a, x, y);
    a.fbb = 1; // 0x0b26
    m.sys.f42_02f8(a);
    a.fbb = 0; // 0x0b3d
    m.sys.f42_3544(a);
    let pair = m.sys.f42_3c46(a, x, -1, 0);
    if a.f34 != pair {
        m.sys.f42_02f8(a);
        a.fbb = 1; // 0x0b8e
        a.f92 = 1; // 0x0b97
        a.f91 = 1; // 0x0ba0
        m.sys.f44_2daa(a);
    }
}

/// LR0A6F fn13 HasCast72: return +0x72 > 0.
pub fn has_cast72(a: &Actor) -> bool {
    a.f72 > 0
}

/// LR0A6F fn14 GetFlag82: the +0x82 byte.
pub fn get_flag82(a: &Actor) -> u8 {
    a.f82
}

/// LR0A6F fn15 Test4: (+0x8c low byte & 4) || GetFlag82.
pub fn test4(a: &Actor) -> bool {
    (a.f8c as u8 & 4) != 0 || get_flag82(a) != 0
}

/// LR0A6F fn16 FetchCast [0x0c72,0x0cad): alloca(4) (mov ax,4; lcall
/// seg1:0x4106, 0x0c7c); pair = F42_1db5(this, 0) (0x0c84-0x0c92,
/// pair local [bp-6]); return the pair's +0x64/+0x66 (dx:ax — the asm
/// loads `mov dx, es:[bx+0x66]` 0x0c9e / `mov ax, es:[bx+0x64]` 0x0ca2
/// and rets). The decomp's "collapsed to a null return" rendering is
/// retired by those two loads — the port's dword read is the law.
pub fn fetch_cast<H: Sys>(m: &mut Machine<H>, a: &mut Actor) -> FarPtr {
    let pair = m.sys.f42_1db5(a, 0);
    FarPtr(m.sys.read_dword_field(pair, 0x64))
}

/// LR0A6F fn17 GetSel28: if +0x28 == 0: +0x28 = +0x30; if +0x30 == 0:
/// assert(ds:0x2960); return +0x28.
pub fn get_sel28<H: Sys>(m: &mut Machine<H>, a: &mut Actor) -> FarPtr {
    if a.sel28.is_null() {
        a.sel28 = a.sel30;
        if a.sel30.is_null() {
            m.sys.err_assert29b(DG_2960);
        }
    }
    a.sel28
}

/// LR0A6F fn18 GetSel2c: if +0x2c == 0: assert(ds:0x298f); return +0x2c.
pub fn get_sel2c<H: Sys>(m: &mut Machine<H>, a: &mut Actor) -> Far {
    if a.sel2c == 0 {
        m.sys.err_assert29b(DG_298F);
    }
    a.sel2c
}

// ---------------------------------------------------------------------------
// The cast builder (LS0DB2 fns 19-21).
// ---------------------------------------------------------------------------

/// LS0DB2 fn19 BuildCast (875 B): the cast census — OrdPut the F12 keys
/// (+0x8) with their 0x36 twins (+0x18); then for v in 1..F14_0e28():
/// scan the keys for *(word*)(key+0x17) == v; missing v → the
/// synthesized row (alloc 0x59 + F12_025c(v) + OrdPut + dirty byte
/// +0x14 = 1 + a twin); then the voice list fill (+0x50 from Op8_196e
/// over Op8_1998's open pair); +0x60 = item 0; F43_091e; +0x30 = key 0
/// (assert if 0); +0x83 = 0; F42_3b9d(a, 0, 0); +0xb2/+0xb6 = -1;
/// +0x91 = 0; +0xbb = 0; +0x92 = 1; +0x95 = 1; F44_2daa.
pub fn build_cast<H: Sys>(m: &mut Machine<H>, h: Far) {
    let mut keys: Vec<u32> = Vec::new();
    let n = m.sys.f12_066b();
    {
        let mut a: Actor = std::mem::take(m.heap.actor_mut(h).expect("actor"));
        for i in 0..n {
            let key = m.sys.f12_0641(i);
            keys.push(key);
            m.sys.ord_put5(&mut a.props, key); // +8
            let e = m.heap.alloc(SZ_REC36);
            if let Some(ef) = e {
                let mut rec = Rec36::default();
                m.sys.f33_049e(&mut rec);
                m.heap.put(ef, Obj::Rec36(Box::new(rec)));
                m.inst_count -= 2; // 0x0e41
            }
            if let Some(ef) = e {
                m.sys.ord_put5(&mut a.inst_a, ef); // +0x18
            }
        }
        *m.heap.actor_mut(h).expect("actor") = a;
    }
    let _n = m.heap.actor(h).map(|a| a.props.count as u16).unwrap_or(0);
    let n2 = m.sys.f14_0e28();
    let mut v: u16 = 1;
    while v < n2 {
        let mut found = false;
        for &key in &keys {
            let w17 = m.sys.read_word_field(FarPtr(key), 0x17);
            if w17 == v {
                found = true;
                break;
            }
        }
        if !found {
            let e2 = m.heap.alloc(SZ_CASTROW);
            if let Some(ef) = e2 {
                let mut row = CastRow::default();
                m.sys.f12_025c(v, &mut row);
                m.heap.put(ef, Obj::CastRow(Box::new(row)));
                m.inst_count -= 0xb; // 0x0f42
            }
            if let Some(ef) = e2 {
                let a = m.heap.actor_mut(h).expect("actor");
                m.sys.ord_put5(&mut a.props, ef); // +8
                let dirty = match m.heap.get_mut(ef) {
                    Some(Obj::CastRow(r)) => {
                        r.dirty = 1; // 0x0f7f — the synthesized flag
                        true
                    }
                    _ => false,
                };
                let _ = dirty;
            }
            let e3 = m.heap.alloc(SZ_REC36);
            if let Some(ef) = e3 {
                let mut rec = Rec36::default();
                m.sys.f33_049e(&mut rec);
                m.heap.put(ef, Obj::Rec36(Box::new(rec)));
                m.inst_count -= 2; // 0x0fab
            }
            if let Some(ef) = e3 {
                let a = m.heap.actor_mut(h).expect("actor");
                m.sys.ord_put5(&mut a.inst_a, ef); // +0x18
            }
        }
        v += 1;
    }
    let pair = m.heap.actor(h).map(|a| a.pair66).unwrap_or(0);
    m.sys.op8_1998(pair); // 0x0ffe
    let n3 = m.sys.op8_193d();
    {
        let a = m.heap.actor_mut(h).expect("actor");
        for i in 0..n3 {
            let item = m.sys.op8_196e(i);
            m.sys.ord_put5(&mut a.inst_b, item); // +0x50
        }
    }
    let item0 = m.sys.op8_196e(0);
    {
        let a = m.heap.actor_mut(h).expect("actor");
        a.sel60 = FarPtr(item0); // +0x60
    }
    if let Some(Obj::Actor(a)) = m.heap.get_mut(h) {
        m.sys.f43_091e(a); // 0x1073
    }
    let key0 = m.sys.f12_0641(0);
    {
        let a = m.heap.actor_mut(h).expect("actor");
        a.sel30 = FarPtr(key0); // +0x30
        if key0 == 0 {
            // the assert arm (0x109e) — the C asserts then falls through
        }
    }
    if key0 == 0 {
        let a = std::mem::take(m.heap.actor_mut(h).expect("actor"));
        m.sys.err_assert29b(DG_29BF);
        m.heap.put(h, Obj::Actor(Box::new(a)));
    }
    let mut a = match m.heap.actor_mut(h) {
        Some(a) => std::mem::take(a),
        None => return,
    };
    a.f83 = 0; // 0x10a9
    m.sys.f42_3b9d(&mut a, 0, 0); // 0x10bc
    a.rec_ae.x = -1; // +0xb2 0x10cc
    a.rec_ae.y = -1; // +0xb6 0x10d5
    a.f91 = 0; // 0x10de
    a.fbb = 0; // 0x10e7
    a.f92 = 1; // 0x10f0
    a.f95 = 1; // 0x10f9
    m.sys.f44_2daa(&mut a); // 0x1106
    m.heap.put(h, Obj::Actor(Box::new(a)));
}

/// LS0DB2 fn20 PurgeLists: F12_1148 over every +8 item; Op8_1998 on the
/// pair; Op8_190f over every +0x50 item.
pub fn purge_lists<H: Sys>(m: &mut Machine<H>, h: Far) {
    let (props, pair, inst_b) = match m.heap.actor(h) {
        Some(a) => (a.props.clone(), a.pair66, a.inst_b.clone()),
        None => return,
    };
    let mut i: i64 = 0;
    while i < props.count as i64 {
        let item = m.sys.list_fetch24(&props, i as i32);
        m.sys.f12_1148(item);
        i += 1;
    }
    m.sys.op8_1998(pair);
    let mut i: i64 = 0;
    while i < inst_b.count as i64 {
        let item = m.sys.list_fetch24(&inst_b, i as i32);
        m.sys.op8_190f(item);
        i += 1;
    }
}

/// LS0DB2 fn21 RebuildAll (386 B): the key/twin refill (no census);
/// +0x60 = Op8_196e(0); OrdPut(+0x50, +0x60); F18_0315(local); F43_091e;
/// +0x30 = key 0 (assert if 0); +0x91 = 0; +0xbb = 0; +0x92 = 1;
/// +0x91 = 0 (the C's own double store); F18_0039(local, 2).
pub fn rebuild_all<H: Sys>(m: &mut Machine<H>, h: Far) {
    let n = m.sys.f12_066b();
    {
        let mut a: Actor = std::mem::take(m.heap.actor_mut(h).expect("actor"));
        for i in 0..n {
            let key = m.sys.f12_0641(i);
            m.sys.ord_put5(&mut a.props, key);
            let e = m.heap.alloc(SZ_REC36);
            if let Some(ef) = e {
                let mut rec = Rec36::default();
                m.sys.f33_049e(&mut rec);
                m.heap.put(ef, Obj::Rec36(Box::new(rec)));
                m.inst_count -= 2; // 0x128c
            }
            if let Some(ef) = e {
                m.sys.ord_put5(&mut a.inst_a, ef);
            }
        }
        *m.heap.actor_mut(h).expect("actor") = a;
    }
    let item0 = m.sys.op8_196e(0);
    let mut local = FarList::default();
    {
        let a = m.heap.actor_mut(h).expect("actor");
        a.sel60 = FarPtr(item0); // 0x12da
        m.sys.ord_put5(&mut a.inst_b, item0); // 0x12ff
        m.sys.list_init(&mut local); // F18_0315(local) 0x1311
        m.sys.f43_091e(a); // 0x131f
    }
    let key0 = m.sys.f12_0641(0);
    let mut a = match m.heap.actor_mut(h) {
        Some(a) => std::mem::take(a),
        None => return,
    };
    a.sel30 = FarPtr(key0); // 0x1333
    if key0 == 0 {
        m.sys.err_assert29b(DG_29DF); // 0x134b
    }
    a.f91 = 0; // 0x1355
    a.fbb = 0; // 0x135e
    a.f92 = 1; // 0x1367
    a.f91 = 0; // 0x1370 — the C's own double store
    m.sys.list_release18(&mut local, 2); // F18_0039(local, 2) 0x137e
    m.heap.put(h, Obj::Actor(Box::new(a)));
}

// ---------------------------------------------------------------------------
// The PV025C sprite-class bodies (fns 3/5/9/20/36 — the only rendered
// bodies of ord53's fn3-43 family; the rest are src2 header-documented
// only and are NOT ported — reconstruction gap, see the coverage table).
// ---------------------------------------------------------------------------

/// PV025C fn3 ctor: New(0x9af); Ord52Ctor3 (ord52:0x025c); Ord53Vt
/// (ord53:0x09a7 — the 0x9af vt run).
pub fn ord53_ctor3<H: Sys>(m: &mut Machine<H>) -> Option<Far> {
    let h = m.heap.alloc(SZ_BUFFER)?;
    let mut b = Buffer::default();
    m.sys.ord52_ctor3(&mut b);
    m.heap.put(h, Obj::Buffer(Box::new(b)));
    Some(h)
}

/// PV025C fn5 the scene pair: Ord50Cmd; Ord40Get(world pair); Ord10Get;
/// Ord40Get(world pair).
pub fn ord53_scene5<H: Sys>(m: &mut Machine<H>, b: &mut Buffer) {
    let pair = m.world_pair;
    m.sys.ord50_cmd(b);
    m.sys.ord40_get(pair);
    m.sys.ord10_get(b);
    m.sys.ord40_get(pair);
}

/// PV025C fn9 relay: Ord44Vt(world pair).
pub fn ord53_relay9<H: Sys>(m: &mut Machine<H>) {
    let pair = m.world_pair;
    m.sys.ord44_vt(pair);
}

/// PV025C fn20 ctor2: New(0x54); Ord53Relay; Ord21Find; Ord53Relay ×2;
/// Assign34(null, 0).
pub fn ord53_ctor20<H: Sys>(m: &mut Machine<H>) -> Option<Far> {
    let h = m.heap.alloc(SZ_BUF57)?;
    let mut b = Buf57::default();
    // Ord53Relay ×3 = the ord53:0x13f7/0x1676 relays (foreign).
    m.sys.ord21_find(&mut b);
    m.sys.assign34(&mut b, FarPtr::NULL);
    m.heap.put(h, Obj::Buf57(Box::new(b)));
    Some(h)
}

/// PV025C fn36 the cell writer: TrioReg55 (cell 0x3cfc); Concat34;
/// Ord42Put; Xfer34 ×2; the [0x2c8c]/[0x2c8e] singleton dword stores.
pub fn ord53_cell36<H: Sys>(m: &mut Machine<H>, b: &mut Buffer) {
    m.sys.trio_reg55();
    m.sys.concat34(b, FarPtr::NULL);
    m.sys.ord42_put(b);
    m.sys.xfer34(b, FarPtr::NULL);
    m.sys.xfer34(b, FarPtr::NULL);
}
