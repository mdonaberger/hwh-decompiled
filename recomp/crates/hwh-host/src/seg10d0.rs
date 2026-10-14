//! Seg-10d0 pose-list nodes + menu-entry nodes (MAIN16.DLL ordinal 27,
//! runtime cite `10d0`, NE table entry 31, file `0x041c00`, len `0x1e3b`).
//!
//! Sources: decomp `decomp/main16_raw.c:17380-18034` (the twelve
//! `FUN_10d0_*` bodies ported below) cross-checked instruction-for-
//! instruction against capstone 16-bit disassembly of
//! `iso_extract/MAIN16.DLL` seg 31 (1018-method: maint.rs header; cite
//! `10d0` = `0x1000 + 26*8`), including the NE fixup table at
//! `0x043a3b` (`{WORD count=0x1ad}{count x 8-byte records
//! {typ,flags,src:WORD,tseg:WORD,toff:WORD}}`, WALK_STEPPER_SPEC law).
//!
//! # The two object classes
//!
//!   * **Menu-entry node** — `FUN_10d0_06d8`/`075a` construct a 0x4a-byte
//!     object tagged word +0x00 = `0xddc`, +0x18 = `0xe38`, with the
//!     pair-value +0x02/+0x1a = `0x0dd4` (NE additive fixups typ2 fl=04
//!     at sites `0x072a`/`0x0738` → `10d0:0dd4`, the class's method
//!     pointer table embedded in this segment at `0x0dd4-0x0e16`), the
//!     thing far-pointer at +0x44 (stored inside the opaque base-ctor
//!     `FUN_1040_09ac`) and a word at +0x48.
//!   * **Pose-list node** — `FUN_10d0_1594`/`160c` construct a 0x2b-byte
//!     object tagged +0x00 = `0x1e37`, +0x02 = `0x1e2f` (additive fixup
//!     sites `0x15d5`/`0x164d`/`0x172f` → `10d0:1e2f`, the tail method
//!     table at `0x1e1f-0x1e3a` whose entry `10d0:1706` is this class's
//!     dtor), a mode byte +0x04, an interior RefArrayBase header at +5
//!     (count dword at +9 — the `FUN_10b8_0ec1` law, hwh-assets db.rs),
//!     the committed pop-up far handle +0x15/+0x17, a four-word label
//!     block +0x19..+0x1f, a word counter +0x21 and two far
//!     callback/argument pairs +0x23/+0x27.
//!
//! # Coverage decisions (wave-28 grep rule)
//!
//! `FUN_10d0_18b2`, `FUN_10d0_1968`, `FUN_10d0_1a68`, `FUN_10d0_1ae2`,
//! `FUN_10d0_1c36` already appear under `recomp/crates/`
//! (hwh-host maint.rs trait edges `menu_append_18b2`/`menu_create_1968`/
//! `menu_mode_1a68`/`menu_commit_1ae2`/`menu_open_1c36`, plus the
//! hwh-assets db.rs / hwh-logic state_ops.rs commit-law models) and are
//! NOT duplicated here; where a ported body calls them they appear in
//! [`Seg10d0Api`] with the exact same shapes maint.rs documents.
//! Everything else `FUN_10d0_*` in the decomp is ported below.
//!
//! The segment additionally contains four Ghidra-unemitted bodies,
//! ported here 1:1 from the asm with zero-caller proofs:
//!   * `10d0:160c` (`fn_160c`) — pose ctor + [`copy_refarray_17c7`]
//!     tail; the ctor proper (`1594`) is far-called from 1018:03b0/03c2/
//!     03d4 but NO fixup anywhere (nor near call) targets `0x160c`.
//!   * `10d0:17c7` (`fn_17c7`) — RefArray → node-list copy loop;
//!     targeted only by `160c`'s call (fixup site `0x1681`).
//!   * `10d0:1da8`/`10d0:1dcb` — tail thunks; no fixup targets either
//!     (1dcb is reached only through 1da8's internal `lcall`, fixup
//!     site `0x1dc0`).
//!
//! # Decomp-vs-asm corrections applied
//!
//!   * The `FUN_1000_4106(s_…+9, bp+1)` heads and the trailing
//!     `*(long *)0x10 ±= n` of the ctor/dtor bodies are (a) the Borland
//!     `__stkchk` prologue and (b) REAL `inc/dec/sub dword ss:[0x10]`
//!     object-counter ops (e.g. `10d0:074a`, `0x15fc`, `0x171b`,
//!     `0x1832`), not stack noise — both modeled explicitly (see
//!     [`Seg10d0Api::obj_counter_add`]). maint.rs documents the same
//!     prologue garble.
//!   * Ghidra rendered the +0x02/+0x1a descriptor stores as string
//!     pointers (`s_…_11c0_10c1 + 0xf`); raw asm shows
//!     `mov word es:[bx+N], 0` immediates under NE additive fixups →
//!     the [`MENU_ENTRY_DESC_OFF`] / [`POSE_DESC_OFF`] consts.
//!   * `FUN_10d0_1c99`'s not-found return is `mov al,0` with `ah`
//!     stale `0xff` from the failed search's `0xffff` — the decomp's
//!     `0xff00` is reproduced exactly.
//!
//! Caller census (NE fixups, tseg=27): 06d8 ← 1148:2c5c; 075a ←
//! 1148:2d14; 0c6a ← 1148:2d5c; 0cc2 ← 1158:2b8b (+ internal 06d8/075a);
//! 12da ← 1018:14ef; 1594 ← 1018:03b0/03c2/03d4; 1698 ← 1594/160c
//! internal; 1706 ← 1018:0d1f/0d33/0d47/2baf + tail table `0x1e37`;
//! 1a18 ← 1018:04b8/0511; 1a68 ← 1018 (six sites, maint.rs); 1c36 ←
//! 1018 (six sites, maint.rs); 1c99 ← 1018:1333; 1d7b ← 1018:04d6/052f.
//!
//! Zero render delta: unwired infrastructure — lib.rs gains one
//! `pub mod` line and nothing consumes it, exactly like maint.rs.

use crate::maint::Far;

// ── Object sizes / tags / relocated descriptor offsets ──────────────────

/// `FUN_1000_402a(0x4a)` — menu-entry node heap size (asm `10d0:06f0`).
pub const MENU_ENTRY_ALLOC: u16 = 0x4a;
/// `FUN_1000_402a(0x2b)` — pose-node heap size (asm `10d0:15ac`).
pub const POSE_NODE_ALLOC: u16 = 0x2b;
/// `FUN_1000_402a(0x10)` — per-entry list-node size (asm `10d0:17ef`).
pub const LIST_NODE_ALLOC: u16 = 0x10;

/// Menu-entry node tag word +0x00 (asm `10d0:072c` / `0x07b3`).
pub const MENU_ENTRY_TAG: u16 = 0xddc;
/// Menu-entry node second tag +0x18 (asm `10d0:073a` / `0x07c1`).
pub const MENU_ENTRY_TAG2: u16 = 0xe38;
/// Menu-entry +0x02/+0x1a descriptor: NE additive fixups (sites `0x072a`,
/// `0x0738`, typ2 fl=04) targeting the segment's method table `10d0:0dd4`.
pub const MENU_ENTRY_DESC_OFF: u16 = 0x0dd4;
/// Pose-node tag word +0x00 (asm `10d0:15d7` / `0x164f` / `0x1731`).
pub const POSE_TAG: u16 = 0x1e37;
/// Pose-node +0x02 descriptor: NE additive fixups (sites `0x15d5`,
/// `0x164d`, `0x172f`, typ2 fl=04) targeting the tail method table
/// `10d0:1e2f` (entry = dtor [`pose_dtor_1706`] at `0x1e37`).
pub const POSE_DESC_OFF: u16 = 0x1e2f;
/// `FUN_11b0_0000` head args of `fn_17c7`: ax = DGROUP stack-flag
/// offset (fixup site `0x17da`-style `11c0:1fb4`, cf. maint.rs
/// `mov ax,0xffff` DGROUP law), bx = `10d0:17b1` data-blob offset
/// (fixup site `0x17dd`, typ5).
pub const DGROUP_STACKFLAG_OFF: u16 = 0x1fb4;
pub const BLOB_17B1_OFF: u16 = 0x17b1;

// Pose-node raw-layout offsets (byte offsets into [`PoseNode::raw`]).
/// +0x00 tag; +0x02 descriptor; +0x04 mode byte (`pose_reset_1698`,
/// `fn_1a68`-targeted); +0x05 interior RefArrayBase (count dword +9);
/// +0x15/+0x17 pop-up far handle; +0x19..+0x1f label words; +0x21
/// counter; +0x23/+0x25 callback far; +0x27/+0x29 argument far.
pub const POSE_MODE: usize = 0x04;
pub const POSE_POPUP: usize = 0x15;
pub const POSE_LABELS: usize = 0x19;
pub const POSE_COUNT: usize = 0x21;
pub const POSE_CALLBACK: usize = 0x23;
pub const POSE_ARG: usize = 0x27;
/// Menu-entry raw offsets: +0x00/+0x18 tags, +0x02/+0x1a descriptors,
/// +0x44 thing far (via `FUN_1040_09ac`), +0x48 extra word.
pub const MENU_EXTRA: usize = 0x48;

// ── Object models ────────────────────────────────────────────────────────

/// A menu-entry node: the full 0x4a-byte engine object kept as raw bytes
/// so every store below is byte-exact (Ghidra's decomp models these as
/// `((undefined2 *)param_1)[N]` word stores).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct MenuEntryNode {
    pub base: Far,
    pub raw: [u8; MENU_ENTRY_ALLOC as usize],
}

impl MenuEntryNode {
    pub fn new(base: Far) -> Self {
        MenuEntryNode { base, raw: [0; MENU_ENTRY_ALLOC as usize] }
    }
}

/// A pose-list node: the full 0x2b-byte engine object as raw bytes.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct PoseNode {
    pub base: Far,
    pub raw: [u8; POSE_NODE_ALLOC as usize],
}

impl PoseNode {
    pub fn new(base: Far) -> Self {
        PoseNode { base, raw: [0; POSE_NODE_ALLOC as usize] }
    }
    /// The interior RefArrayBase header far base (`this+5`, asm
    /// `mov ax,[bp+6]; add ax,5` at `0x15dc`/`0x1654`/`0x1768`/`0x185a`).
    pub fn list_base(&self) -> Far {
        self.base.disp(5)
    }
    /// Count dword of the interior list (`this+9`).
    pub fn list_count(&self) -> u32 {
        u32::from_le_bytes(self.raw[9..13].try_into().unwrap())
    }
    pub fn set_list_count(&mut self, count: u32) {
        self.raw[9..13].copy_from_slice(&count.to_le_bytes());
    }
    pub fn mode(&self) -> u8 {
        self.raw[POSE_MODE]
    }
    pub fn popup(&self) -> Far {
        Far {
            off: u16::from_le_bytes(self.raw[POSE_POPUP..POSE_POPUP + 2].try_into().unwrap()),
            seg: u16::from_le_bytes(self.raw[POSE_POPUP + 2..POSE_POPUP + 4].try_into().unwrap()),
        }
    }
    pub fn set_popup(&mut self, popup: Far) {
        self.raw[POSE_POPUP..POSE_POPUP + 4].copy_from_slice(&[popup.off.to_le_bytes(), popup.seg.to_le_bytes()].concat());
    }
    pub fn count21(&self) -> u16 {
        u16::from_le_bytes(self.raw[POSE_COUNT..POSE_COUNT + 2].try_into().unwrap())
    }
    pub fn set_count21(&mut self, v: u16) {
        self.raw[POSE_COUNT..POSE_COUNT + 2].copy_from_slice(&v.to_le_bytes());
    }
    pub fn callback(&self) -> Far {
        Far {
            off: u16::from_le_bytes(self.raw[POSE_CALLBACK..POSE_CALLBACK + 2].try_into().unwrap()),
            seg: u16::from_le_bytes(self.raw[POSE_CALLBACK + 2..POSE_CALLBACK + 4].try_into().unwrap()),
        }
    }
    pub fn arg(&self) -> Far {
        Far {
            off: u16::from_le_bytes(self.raw[POSE_ARG..POSE_ARG + 2].try_into().unwrap()),
            seg: u16::from_le_bytes(self.raw[POSE_ARG + 2..POSE_ARG + 4].try_into().unwrap()),
        }
    }
}

/// A modeled far RefArray view — `count` dword at +4 (asm `les bx,[bp+0xa];
/// mov eax,es:[bx+4]`, `0x1870-0x187c`), entries dereffed through the api.
/// Same modeling style as maint.rs `MenuRoster`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct RefArrayView {
    pub base: Far,
    pub count: u32,
}

/// Modeled view of the far item `075a` derefs: item+0x44/+0x46 far field
/// and item+0x48 word (asm `0x0791-0x07ce`). maint.rs `MaintEvent` style.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ItemView {
    pub thing: Far,
    pub extra: u16,
}

// ── Engine-API surface: one method per external callee, exact shapes ────

/// Every external effect of the ported bodies (callee view: bp+6 = last
/// push). Unwired by design; tests drive a recording impl.
pub trait Seg10d0Api {
    /// `FUN_1000_402a(size)` far-heap alloc → dx:ax, `None` on failure
    /// (decomp main16_raw.c:3888-3914).
    fn heap_alloc_402a(&mut self, size: u16) -> Option<Far>;
    /// `FUN_1000_3f8a(off, seg)` far-heap free (decomp :3832-3839).
    fn heap_free_3f8a(&mut self, p: Far);
    /// `FUN_1040_09ac(this: far, thing_off, thing_seg, kind, color: long)`
    /// — the menu-entry base ctor continuation (decomp :9999-10028).
    /// Stores the thing far at node+0x44 (`*(undefined4 *)(this+0x22
    /// words) = param_2`), tags +0x00 = 0xbba / +0x18 = 0xc16, and runs
    /// `FUN_10a0_1884(this, kind, color)`.
    fn entry_base_ctor_09ac(&mut self, this: Far, thing_off: u16, thing_seg: u16, kind: u16, color: i32);
    /// `FUN_1058_0bb1(thing: far, index)` — element of the thing's
    /// RefArray (decomp :11416-11436); returns the entry far (dx:ax).
    fn thing_array_get_0bb1(&mut self, thing: Far, index: u16) -> Far;
    /// `FUN_10e0_18d0(this)` — the 0x1ae8 base ctor (decomp :18207-18231).
    fn pose_base_ctor_18d0(&mut self, this: Far);
    /// `FUN_1108_0fa8(node: far, label: far)` — list-node ctor (called by
    /// the covered `FUN_10d0_18b2` and by [`copy_refarray_17c7`]).
    fn node_ctor_0fa8(&mut self, node: Far, label: Far);
    /// `FUN_10d8_02e2(this+5)` — interior list ctor (decomp :18057+).
    fn list_ctor_02e2(&mut self, base: Far);
    /// `FUN_10d8_0039(this+5, flag)` — interior list dtor (decomp
    /// :18029-18055; flag literal 2 at the [`pose_dtor_1706`] site).
    fn list_dtor_0039(&mut self, base: Far, flag: u16);
    /// `FUN_10e0_191a(this, 0)` — the 0x1ae8 base dtor (decomp
    /// :18233-18256; flag literal 0 at the [`pose_dtor_1706`] site).
    fn pose_base_dtor_191a(&mut self, this: Far, flag: u16);
    /// `FUN_1020_095b(list: far, node_off, node_seg)` — RefArray append,
    /// 4-byte stride, count +4 / entries +8 / capacity +0xc
    /// (decomp :8120-8149).
    fn list_append_095b(&mut self, list: Far, node: Far);
    /// `FUN_10b8_0ec1(base: far, index: dword)` → (entry far, far word at
    /// entry+8, far word at entry+0xa). The two extra words bundle the
    /// body's own `entry+8/+0xa` derefs (asm `1d23-1d3c`), the same
    /// bundling maint.rs documents for `entry_record_f0e`. Bad index is
    /// the `Bad_index_for_RefArrayBase` abort (decomp :16791-16806).
    fn ref_array_get_0ec1(&mut self, base: Far, index: u32) -> (Far, u16, u16);
    /// `FUN_10b8_0f0e(base: far, index: dword)` → entry far
    /// (decomp :16808-16833), used by [`copy_refarray_17c7`].
    fn ref_array_load_0f0e(&mut self, base: Far, index: u32) -> Far;
    /// `FUN_1000_0ef4(a: far, b: far)` — bounded strncmp (decomp
    /// :1141-1173; byte law ported in hwh-assets db.rs `strncmp_bounded`:
    /// 0 means b is a byte-prefix of a).
    fn strncmp_0ef4(&mut self, a: Far, b: Far) -> i16;
    /// api object (`DAT_11c0_4f0c`) vtable slot +0x234 with the committed
    /// pop-up far handle (asm `0x1752-0x1763`: push [+0x17]; push [+0x15];
    /// `lcall es:[bx+0x234]; add sp,4`).
    fn popup_release_234(&mut self, popup: Far);
    /// api vtable slot +0x254 with the node's pop-up far handle
    /// (asm `0x1ddf-0x1df0`), returning ax (the pre-decrement count).
    fn popup_release_254(&mut self, popup: Far) -> u16;
    /// Indirect far call through the node's +0x23 callback with the +0x27
    /// far argument (asm `0x1e06-0x1e18`: push [+0x29]; push [+0x27];
    /// `lcall es:[bx+0x23]`).
    fn call_callback(&mut self, cb: Far, arg: Far);
    /// `FUN_11b0_0000(ax, bx)` — the far-proc every ctor head calls
    /// (fixup → `11b0:0000`); here with the [`DGROUP_STACKFLAG_OFF`] /
    /// [`BLOB_17B1_OFF`] word pair of `fn_17c7` (asm `0x17d9-0x17e3`).
    fn kitchen_sink_11b0(&mut self, ax: u16, bx: u16);
    /// `FUN_10d0_1968(container)` — covered in maint.rs
    /// (`menu_create_1968`); called by [`pose_dtor_1706`] (asm `0x173c`).
    fn menu_create_1968(&mut self, container: Far);
    /// `FUN_10d0_1c36(container, index)` → ax — covered in maint.rs
    /// (`menu_open_1c36`); called by [`find_select_1c99`] (asm
    /// `0x1ccd-0x1cd8`, `push cs; call 0x1c36`, `add sp,6`).
    fn menu_open_1c36(&mut self, container: Far, index: u16) -> u16;
    /// The `inc/dec/sub dword ss:[0x10]` live-object counter
    /// (ctors +1 at `0x074a`/`0x07d5`/`0x15fc`/`0x1688`, dtors −1 at
    /// `0x171b`, and −4 per list-node ctor at `0x1832`).
    fn obj_counter_add(&mut self, delta: i32);
    /// `mov ss:[0x14], ax` — the DGROUP word `18b2`/`1968` also store
    /// (their `*(undefined2 *)0x14` decomp rows); `fn_17c7` writes it
    /// from the stale frame local `[bp-0x24]` (asm `0x1880-0x1885`).
    fn frame_word14_set(&mut self, value: u16);
}

// ── Menu-entry nodes (06d8 / 075a / 0c6a / 0cc2) ─────────────────────────

/// `FUN_10d0_06d8` (decomp :17380-17412; asm `10d0:06d8-0x0759`):
/// construct a menu-entry node for `(thing, extra)`.
///
/// `dst.base == Far::NULL` reproduces the `cmp dword [bp+6],0` alloc
/// path (`FUN_1000_402a(0x4a)`); on alloc failure the node is returned
/// untouched. Either way the object counter gains +1 (`0x074a`, reached
/// from both paths). Success order: `0cc2()` → `09ac(this, thing, 4, 2)`
/// (which stores the thing far at +0x44) → tag/descriptor stores →
/// `+0x48 = extra`. Returns the node far (dx:ax = base).
pub fn menu_entry_ctor_06d8(
    api: &mut dyn Seg10d0Api,
    mut dst: MenuEntryNode,
    thing: Far,
    extra: u16,
) -> MenuEntryNode {
    if dst.base == Far::NULL {
        match api.heap_alloc_402a(MENU_ENTRY_ALLOC) {
            Some(p) => dst.base = p,
            None => {
                // LAB_10d0_074a: the counter increments on the failure path too.
                api.obj_counter_add(1);
                return dst;
            }
        }
    }
    // asm 0x0704-0x0720: color = FUN_10d0_0cc2() (sign-extended long);
    // push 4; push thing; lcall FUN_1040_09ac; add sp,0xe.
    api.entry_base_ctor_09ac(dst.base, thing.off, thing.seg, 4, color_index_0cc2() as i32);
    // asm 0x0723-0x0746: word +2 = 0x0dd4 (fixup), +0 = 0xddc,
    // +0x1a = 0x0dd4 (fixup), +0x18 = 0xe38, +0x48 = param_4.
    dst.raw[0..2].copy_from_slice(&MENU_ENTRY_TAG.to_le_bytes());
    dst.raw[2..4].copy_from_slice(&MENU_ENTRY_DESC_OFF.to_le_bytes());
    dst.raw[0x18..0x1a].copy_from_slice(&MENU_ENTRY_TAG2.to_le_bytes());
    dst.raw[0x1a..0x1c].copy_from_slice(&MENU_ENTRY_DESC_OFF.to_le_bytes());
    dst.raw[MENU_EXTRA..MENU_EXTRA + 2].copy_from_slice(&extra.to_le_bytes());
    api.obj_counter_add(1);
    dst
}

/// `FUN_10d0_075a` (decomp :17413-17449; asm `10d0:075a-0x07e0`):
/// [`menu_entry_ctor_06d8`] variant sourcing the thing far and extra
/// word from an existing item node (asm `0x0791-0x07ce`).
pub fn menu_entry_from_item_075a(
    api: &mut dyn Seg10d0Api,
    mut dst: MenuEntryNode,
    item: &ItemView,
) -> MenuEntryNode {
    if dst.base == Far::NULL {
        match api.heap_alloc_402a(MENU_ENTRY_ALLOC) {
            Some(p) => dst.base = p,
            None => {
                api.obj_counter_add(1);
                return dst;
            }
        }
    }
    api.entry_base_ctor_09ac(dst.base, item.thing.off, item.thing.seg, 4, color_index_0cc2() as i32);
    dst.raw[0..2].copy_from_slice(&MENU_ENTRY_TAG.to_le_bytes());
    dst.raw[2..4].copy_from_slice(&MENU_ENTRY_DESC_OFF.to_le_bytes());
    dst.raw[0x18..0x1a].copy_from_slice(&MENU_ENTRY_TAG2.to_le_bytes());
    dst.raw[0x1a..0x1c].copy_from_slice(&MENU_ENTRY_DESC_OFF.to_le_bytes());
    dst.raw[MENU_EXTRA..MENU_EXTRA + 2].copy_from_slice(&item.extra.to_le_bytes());
    api.obj_counter_add(1);
    dst
}

/// `FUN_10d0_0c6a` (decomp :17450-17476; asm `10d0:0c6a-0x0cc1`):
/// 1 iff the node's stored thing far equals `match_thing` AND
/// `FUN_1058_0bb1(thing, +0x48)` equals `match_index`; else 0.
///
/// asm `0x0c7f-0x0c93`: push [+0x48]; push [+0x46]; push [+0x44];
/// `lcall FUN_1058_0bb1; add sp,6` → dx:ax; then two dword compares
/// (`cmp eax,es:[bx+0x44]` vs `[bp+0xe]`, `cmp eax,[bp+0xa]` vs dx:ax).
pub fn entry_matches_0c6a(
    api: &mut dyn Seg10d0Api,
    node: &MenuEntryNode,
    match_index: Far,
    match_thing: Far,
) -> u16 {
    let thing = Far {
        off: u16::from_le_bytes(node.raw[0x44..0x46].try_into().unwrap()),
        seg: u16::from_le_bytes(node.raw[0x46..0x48].try_into().unwrap()),
    };
    let extra = u16::from_le_bytes(node.raw[MENU_EXTRA..MENU_EXTRA + 2].try_into().unwrap());
    let found = api.thing_array_get_0bb1(thing, extra);
    if thing == match_thing && found == match_index {
        1
    } else {
        0
    }
}

/// `FUN_10d0_0cc2` (decomp :17477-17490; asm `10d0:0cc2-0x0cd9`):
/// the constant color/index 2 (`mov ax,2; retf`).
pub fn color_index_0cc2() -> u16 {
    2
}

// ── Pose-list nodes (12da / 1594 / 160c / 1698 / 1706 / 1a18 / 1d7b) ────

/// `FUN_10d0_12da` (decomp :17491-17506; asm `10d0:12da-0x1315`):
/// `(i16[node+8] / 100) * 1000 + i16[node+0x1e] * 100 + 6`, all 16-bit
/// signed (`cdq; idiv bx`, `imul ax,ax,0x3e8`, `imul dx,dx,0x64`,
/// `add ax,dx`, `add ax,6`) — note both source words are byte-offset
/// reads that straddle the named fields (+8 spans the list header dword,
/// +0x1e straddles the +0x1d/+0x1f label words), which is why the port
/// reads raw bytes.
pub fn menu_id_12da(node: &PoseNode) -> i16 {
    let w8 = i16::from_le_bytes(node.raw[8..10].try_into().unwrap());
    let w1e = i16::from_le_bytes(node.raw[0x1e..0x20].try_into().unwrap());
    let q = w8 / 100; // idiv truncates toward zero, 16-bit
    q.wrapping_mul(1000).wrapping_add(w1e.wrapping_mul(100)).wrapping_add(6)
}

/// `FUN_10d0_1698` (decomp :17536-17562; asm `10d0:1698-0x1705`): reset
/// the pose-node fields — dword +0x15 = 0, byte +4 = 1, word +0x21 = 0,
/// dword +0x23 = 0, dword +0x27 = 0, words +0x19/+0x1b/+0x1d/+0x1f = 0.
pub fn pose_reset_1698(node: &mut PoseNode) {
    node.raw[POSE_POPUP..POSE_POPUP + 4].fill(0); // dword +0x15 = 0
    node.raw[POSE_MODE] = 1; // byte +4 = 1
    node.raw[POSE_COUNT..POSE_COUNT + 2].fill(0); // word +0x21 = 0
    node.raw[POSE_CALLBACK..POSE_CALLBACK + 4].fill(0); // dword +0x23 = 0
    node.raw[POSE_ARG..POSE_ARG + 4].fill(0); // dword +0x27 = 0
    node.raw[POSE_LABELS..POSE_LABELS + 8].fill(0); // +0x19..+0x1f = 0
}

/// `FUN_10d0_1594` (decomp :17507-17535; asm `10d0:1594-0x160b`):
/// construct a pose node — `FUN_1000_402a(0x2b)` when `dst.base` is
/// NULL (failure returns untouched), `FUN_10e0_18d0(this)`, tag
/// +0x00 = `0x1e37` / +0x02 = `0x1e2f`, `FUN_10d8_02e2(this+5)`,
/// [`pose_reset_1698`], counter +1 (`0x15fc`, both paths).
pub fn pose_ctor_1594(api: &mut dyn Seg10d0Api, mut dst: PoseNode) -> PoseNode {
    if dst.base == Far::NULL {
        match api.heap_alloc_402a(POSE_NODE_ALLOC) {
            Some(p) => dst.base = p,
            None => {
                api.obj_counter_add(1);
                return dst;
            }
        }
    }
    api.pose_base_ctor_18d0(dst.base);
    dst.raw[0..2].copy_from_slice(&POSE_TAG.to_le_bytes());
    dst.raw[2..4].copy_from_slice(&POSE_DESC_OFF.to_le_bytes());
    api.list_ctor_02e2(dst.list_base());
    pose_reset_1698(&mut dst);
    api.obj_counter_add(1);
    dst
}

/// `10d0:160c-0x1697` — Ghidra-unemitted pose ctor (asm-ported 1:1).
/// Identical to [`pose_ctor_1594`] through the reset, then closes with
/// [`copy_refarray_17c7`]`(this, extra)` (asm `0x1674-0x1685`, fixup
/// site `0x1681` → `10d0:17c7`) before the counter +1 (`0x1688`).
/// Zero callers: no NE fixup (nor near call anywhere in MAIN16) targets
/// `0x160c`; the live sibling `1594` is far-called from 1018:03b0/03c2/03d4.
pub fn pose_ctor_extra_160c(
    api: &mut dyn Seg10d0Api,
    mut dst: PoseNode,
    src: &RefArrayView,
    stale_bp24: u16,
) -> PoseNode {
    if dst.base == Far::NULL {
        match api.heap_alloc_402a(POSE_NODE_ALLOC) {
            Some(p) => dst.base = p,
            None => {
                api.obj_counter_add(1);
                return dst;
            }
        }
    }
    api.pose_base_ctor_18d0(dst.base);
    dst.raw[0..2].copy_from_slice(&POSE_TAG.to_le_bytes());
    dst.raw[2..4].copy_from_slice(&POSE_DESC_OFF.to_le_bytes());
    api.list_ctor_02e2(dst.list_base());
    pose_reset_1698(&mut dst);
    copy_refarray_17c7(api, &dst, src, stale_bp24);
    api.obj_counter_add(1);
    dst
}

/// `FUN_10d0_1706` (decomp :17563-17598; asm `10d0:1706-0x17a2`): the
/// pose-node dtor (also the class method-table entry at `0x1e37`).
///
/// Order (all 1:1): counter −1 (`0x171b`, before the NULL test);
/// `base == NULL` → done; retag +0x00/+0x02; [`Seg10d0Api::menu_create_1968`]
/// (asm `0x173c`); if the committed pop-up dword +0x15 ≠ 0 →
/// [`Seg10d0Api::popup_release_234`] (asm `0x174f-0x1763`); the interior
/// list dtor with literal flag 2 (asm `0x1766-0x1777`); the 0x1ae8 base
/// dtor with literal flag 0 (asm `0x177a-0x1787`); if `free_flag & 1`,
/// `FUN_1000_3f8a(this)` (asm `0x178a-0x179b`).
pub fn pose_dtor_1706(api: &mut dyn Seg10d0Api, node: &mut PoseNode, free_flag: u16) {
    api.obj_counter_add(-1);
    if node.base == Far::NULL {
        return;
    }
    node.raw[0..2].copy_from_slice(&POSE_TAG.to_le_bytes());
    node.raw[2..4].copy_from_slice(&POSE_DESC_OFF.to_le_bytes());
    api.menu_create_1968(node.base);
    if node.popup() != Far::NULL {
        api.popup_release_234(node.popup());
    }
    api.list_dtor_0039(node.list_base(), 2);
    api.pose_base_dtor_191a(node.base, 0);
    if free_flag & 1 != 0 {
        api.heap_free_3f8a(node.base);
    }
}

/// `FUN_10d0_1a18` (decomp :17717-17742; asm `10d0:1a18-0x1a67`): copy
/// the four label words `src[0..4]` into node +0x19/+0x1b/+0x1d/+0x1f.
pub fn set_labels_1a18(node: &mut PoseNode, src: &[u16; 4]) {
    for (i, w) in src.iter().enumerate() {
        let at = POSE_LABELS + i * 2;
        node.raw[at..at + 2].copy_from_slice(&w.to_le_bytes());
    }
}

/// `FUN_10d0_1d7b` (decomp :18011-18034; asm `10d0:1d7b-0x1da7`): store
/// the callback far at +0x23 and the argument far at +0x27 (dword moves).
pub fn set_callbacks_1d7b(node: &mut PoseNode, callback: Far, arg: Far) {
    node.raw[POSE_CALLBACK..POSE_CALLBACK + 4]
        .copy_from_slice(&[callback.off.to_le_bytes(), callback.seg.to_le_bytes()].concat());
    node.raw[POSE_ARG..POSE_ARG + 4]
        .copy_from_slice(&[arg.off.to_le_bytes(), arg.seg.to_le_bytes()].concat());
}

// ── Search + select (1ce0 / 1c99) ────────────────────────────────────────

/// `FUN_10d0_1ce0` (decomp :17985-18010; asm `10d0:1ce0-0x1d7a`): first
/// interior-list index whose entry string is matched by
/// `FUN_1000_0ef4(entry+8 far, needle+8 far) == 0`; −1 when exhausted.
///
/// Loop law (asm `0x1d00-0x1d6e`): `si: u16`; guard
/// `movsx eax,si; cmp eax,[this+9]; jb` — the sign-extended index is
/// compared UNSIGNED against the count dword at +9 (the interior
/// RefArrayBase count). Per entry: `FUN_10b8_0ec1(this+5, si)` → entry;
/// the far pointer stored at entry+8 (`0x1d23-0x1d3f`) is compare arg a;
/// the needle's +8 far (copied to `[bp-6]` at `0x1cf7`) is arg b;
/// `ax == 0` → return `si` (`mov ax,si`); exhausted → `mov ax,0xffff`.
pub fn find_1ce0(api: &mut dyn Seg10d0Api, container: &PoseNode, needle_str: Far) -> i16 {
    let count = container.list_count();
    let list = container.list_base();
    let mut si: u16 = 0;
    loop {
        // asm 0x1d62-0x1d6e: movsx eax,si; cmp eax,count; jb body.
        if (si as i32) as u32 >= count {
            return -1; // mov ax,0xffff (0x1d70)
        }
        // asm 0x1cf7-0x1d45: index dword = movsx(si); lcall 0ec1(this+5, i)
        // (fixup site 0x1d16); far at entry+8; lcall 0ef4(a, b) (0x1d41).
        let (_entry, str_off, str_seg) = api.ref_array_get_0ec1(list, si as i32 as u32);
        if api.strncmp_0ef4(Far { off: str_off, seg: str_seg }, needle_str) == 0 {
            return si as i16; // mov ax,si (0x1d57)
        }
        si = si.wrapping_add(1);
    }
}

/// `FUN_10d0_1c99` (decomp :17963-17984; asm `10d0:1c99-0x1cdf`):
/// [`find_1ce0`], then select. Not-found returns `0xff00` — asm
/// `cmp si,-1; mov al,0; retf` with `ah` still `0xff` from the search's
/// `0xffff` (decomp's literal `0xff00`, reproduced); otherwise the
/// `push cs; call 0x1c36` result (`add sp,6`) is returned unchanged.
pub fn find_select_1c99(api: &mut dyn Seg10d0Api, container: &PoseNode, needle_str: Far) -> u16 {
    let idx = find_1ce0(api, container, needle_str);
    if idx == -1 {
        return 0xff00;
    }
    api.menu_open_1c36(container.base, idx as u16)
}

// ── RefArray copy loop + tail thunks (17c7 / 1da8 / 1dcb) ────────────────

/// `10d0:17c7-0x188d` — Ghidra-unemitted copy loop (asm-ported 1:1):
/// for each index below the source RefArray count (dword at src+4,
/// `0x1870-0x187c`), alloc a `0x10` list node (`0x17ef-0x1801`); on
/// success load the source entry (`FUN_10b8_0f0e`, fixup `0x181b`),
/// construct the node from it (`FUN_1108_0fa8`, fixup `0x182b`) and take
/// 4 off the object counter (`sub dword ss:[0x10],4`, `0x1832`); then —
/// success or not — append the node far to `this+5`
/// (`FUN_1020_095b`, fixup `0x1865`). Head:
/// `FUN_11b0_0000(DGROUP:1fb4, 10d0:17b1)` (`0x17d9-0x17e3`). Tail: the
/// stale frame local `[bp-0x24]` (never stored — Borland slop) is moved
/// to DGROUP:0x14 (`0x1880-0x1885`), modeled as `stale_bp24`.
/// Zero direct callers except `pose_ctor_extra_160c` (fixup `0x1681`).
pub fn copy_refarray_17c7(
    api: &mut dyn Seg10d0Api,
    dst: &PoseNode,
    src: &RefArrayView,
    stale_bp24: u16,
) {
    api.kitchen_sink_11b0(DGROUP_STACKFLAG_OFF, BLOB_17B1_OFF);
    let list = dst.list_base();
    let mut i: u32 = 0;
    while i < src.count {
        // asm 0x17ef-0x1801: FUN_1000_402a(0x10) → [bp-6]/[bp-4].
        let node = api.heap_alloc_402a(LIST_NODE_ALLOC);
        if let Some(n) = node {
            // asm 0x1803-0x1839: (Borland try markers [bp-0x18]=0xe/6
            // unmodeled) entry = FUN_10b8_0f0e(src, i); FUN_1108_0fa8(node,
            // entry); sub dword ss:[0x10], 4.
            let entry = api.ref_array_load_0f0e(src.base, i);
            api.node_ctor_0fa8(n, entry);
            api.obj_counter_add(-4);
        }
        // asm 0x1840-0x1869: FUN_1020_095b(this+5, node) — the node far
        // (0:0 on alloc failure) is appended unconditionally.
        api.list_append_095b(
            list,
            node.unwrap_or(Far { off: 0, seg: 0 }),
        );
        i += 1;
    }
    api.frame_word14_set(stale_bp24);
}

/// `10d0:1dcb-0x1e1e` — Ghidra-unemitted release thunk (asm-ported 1:1):
/// api vtable +0x254 with the node's pop-up far (pushed +0x17/+0x15,
/// `0x1ddf-0x1df0`), `count21 = ax − 1` (`dec ax`, `0x1df3-0x1dfa`), and
/// when the +0x23 callback far is non-NULL, the indirect far call through
/// it with the +0x27 far argument (`0x1dfe-0x1e18`).
/// Zero callers except [`fn_1da8`].
pub fn fn_1dcb(api: &mut dyn Seg10d0Api, node: &mut PoseNode) {
    let ax = api.popup_release_254(node.popup());
    node.set_count21(ax.wrapping_sub(1));
    let cb = node.callback();
    if cb != Far::NULL {
        api.call_callback(cb, node.arg());
    }
}

/// `10d0:1da8-0x1dca` — Ghidra-unemitted two-arg forwarder (asm-ported
/// 1:1): pushes only the second far argument ([bp+0xc]/[bp+0xa],
/// `0x1db9-0x1dc4`) and far-calls [`fn_1dcb`]; the first argument is
/// never read. Zero callers (no fixup targets `0x1da8`).
pub fn fn_1da8(api: &mut dyn Seg10d0Api, _unused: Far, thing: &mut PoseNode) {
    fn_1dcb(api, thing);
}

// ── Tests: hand-computed fixtures from the decomp/asm logic ─────────────

#[cfg(test)]
mod tests {
    use super::*;

    #[derive(Clone, Debug, PartialEq, Eq)]
    enum Call {
        Alloc(u16),
        Free(Far),
        Ctor09ac { this: Far, thing: Far, kind: u16, color: i32 },
        Get0bb1 { thing: Far, index: u16 },
        Ctor18d0(Far),
        NodeCtor0fa8 { node: Far, label: Far },
        ListCtor02e2(Far),
        ListDtor0039 { base: Far, flag: u16 },
        BaseDtor191a { this: Far, flag: u16 },
        Append095b { list: Far, node: Far },
        Get0ec1 { base: Far, index: u32 },
        Load0f0e { base: Far, index: u32 },
        Strncmp { a: Far, b: Far },
        Popup234(Far),
        Popup254(Far),
        Callback { cb: Far, arg: Far },
        Sink11b0 { ax: u16, bx: u16 },
        Menu1968(Far),
        Menu1c36 { container: Far, index: u16 },
        Counter(i32),
        Word14(u16),
    }

    #[derive(Default)]
    struct Rec {
        log: Vec<Call>,
        /// scripted heap_alloc results, consumed front-to-back.
        allocs: std::collections::VecDeque<Option<Far>>,
        /// scripted 0bb1 results.
        gets: std::collections::VecDeque<Far>,
        /// scripted 0ef4 results.
        strncmps: std::collections::VecDeque<i16>,
        /// scripted 1c36 results.
        opens: std::collections::VecDeque<u16>,
        /// scripted +0x254 results.
        releases: std::collections::VecDeque<u16>,
    }

    impl Rec {
        fn far(off: u16) -> Far {
            Far { off, seg: 0x10d0 }
        }
    }

    impl Seg10d0Api for Rec {
        fn heap_alloc_402a(&mut self, size: u16) -> Option<Far> {
            self.log.push(Call::Alloc(size));
            self.allocs.pop_front().flatten()
        }
        fn heap_free_3f8a(&mut self, p: Far) {
            self.log.push(Call::Free(p));
        }
        fn entry_base_ctor_09ac(&mut self, this: Far, thing_off: u16, thing_seg: u16, kind: u16, color: i32) {
            self.log.push(Call::Ctor09ac { this, thing: Far { off: thing_off, seg: thing_seg }, kind, color });
        }
        fn thing_array_get_0bb1(&mut self, thing: Far, index: u16) -> Far {
            self.log.push(Call::Get0bb1 { thing, index });
            self.gets.pop_front().unwrap_or(Far::NULL)
        }
        fn pose_base_ctor_18d0(&mut self, this: Far) {
            self.log.push(Call::Ctor18d0(this));
        }
        fn node_ctor_0fa8(&mut self, node: Far, label: Far) {
            self.log.push(Call::NodeCtor0fa8 { node, label });
        }
        fn list_ctor_02e2(&mut self, base: Far) {
            self.log.push(Call::ListCtor02e2(base));
        }
        fn list_dtor_0039(&mut self, base: Far, flag: u16) {
            self.log.push(Call::ListDtor0039 { base, flag });
        }
        fn pose_base_dtor_191a(&mut self, this: Far, flag: u16) {
            self.log.push(Call::BaseDtor191a { this, flag });
        }
        fn list_append_095b(&mut self, list: Far, node: Far) {
            self.log.push(Call::Append095b { list, node });
        }
        fn ref_array_get_0ec1(&mut self, base: Far, index: u32) -> (Far, u16, u16) {
            self.log.push(Call::Get0ec1 { base, index });
            (Self::far(0x100 + index as u16), 0x200 + index as u16, 0x10d0)
        }
        fn ref_array_load_0f0e(&mut self, base: Far, index: u32) -> Far {
            self.log.push(Call::Load0f0e { base, index });
            Self::far(0x300 + index as u16)
        }
        fn strncmp_0ef4(&mut self, a: Far, b: Far) -> i16 {
            self.log.push(Call::Strncmp { a, b });
            self.strncmps.pop_front().unwrap_or(1)
        }
        fn popup_release_234(&mut self, popup: Far) {
            self.log.push(Call::Popup234(popup));
        }
        fn popup_release_254(&mut self, popup: Far) -> u16 {
            self.log.push(Call::Popup254(popup));
            self.releases.pop_front().unwrap_or(0)
        }
        fn call_callback(&mut self, cb: Far, arg: Far) {
            self.log.push(Call::Callback { cb, arg });
        }
        fn kitchen_sink_11b0(&mut self, ax: u16, bx: u16) {
            self.log.push(Call::Sink11b0 { ax, bx });
        }
        fn menu_create_1968(&mut self, container: Far) {
            self.log.push(Call::Menu1968(container));
        }
        fn menu_open_1c36(&mut self, container: Far, index: u16) -> u16 {
            self.log.push(Call::Menu1c36 { container, index });
            self.opens.pop_front().unwrap_or(0)
        }
        fn obj_counter_add(&mut self, delta: i32) {
            self.log.push(Call::Counter(delta));
        }
        fn frame_word14_set(&mut self, value: u16) {
            self.log.push(Call::Word14(value));
        }
    }

    fn null_node() -> PoseNode {
        PoseNode::new(Far::NULL)
    }

    // ── 06d8 / 075a ──

    #[test]
    fn menu_entry_ctor_06d8_success_and_fail() {
        // Success: exact call order and stores from asm 0x06d8-0x0759.
        let mut api = Rec::default();
        api.allocs.push_back(Some(Rec::far(0x4000)));
        let node = menu_entry_ctor_06d8(&mut api, MenuEntryNode::new(Far::NULL), Far { off: 0x1234, seg: 0x1068 }, 0xbeef);
        assert_eq!(node.base, Rec::far(0x4000));
        assert_eq!(u16::from_le_bytes(node.raw[0..2].try_into().unwrap()), MENU_ENTRY_TAG);
        assert_eq!(u16::from_le_bytes(node.raw[2..4].try_into().unwrap()), MENU_ENTRY_DESC_OFF);
        assert_eq!(u16::from_le_bytes(node.raw[0x18..0x1a].try_into().unwrap()), MENU_ENTRY_TAG2);
        assert_eq!(u16::from_le_bytes(node.raw[0x1a..0x1c].try_into().unwrap()), MENU_ENTRY_DESC_OFF);
        assert_eq!(u16::from_le_bytes(node.raw[MENU_EXTRA..MENU_EXTRA + 2].try_into().unwrap()), 0xbeef);
        assert_eq!(
            api.log,
            vec![
                Call::Alloc(MENU_ENTRY_ALLOC),
                // 09ac(this, thing off/seg, 4, color 2L) — 0cc2() folded in.
                Call::Ctor09ac { this: Rec::far(0x4000), thing: Far { off: 0x1234, seg: 0x1068 }, kind: 4, color: 2 },
                Call::Counter(1),
            ]
        );
        // Failure: alloc returns NULL → node untouched, counter still +1
        // (asm LAB_10d0_074a), no ctor calls.
        let mut api = Rec::default();
        api.allocs.push_back(None);
        let node = menu_entry_ctor_06d8(&mut api, MenuEntryNode::new(Far::NULL), Far::NULL, 0);
        assert_eq!(node.base, Far::NULL);
        assert_eq!(api.log, vec![Call::Alloc(MENU_ENTRY_ALLOC), Call::Counter(1)]);
        // Pre-allocated dst skips the alloc (cmp dword [bp+6],0 taken).
        let mut api = Rec::default();
        let pre = MenuEntryNode::new(Rec::far(0x5000));
        let node = menu_entry_ctor_06d8(&mut api, pre, Far { off: 7, seg: 9 }, 1);
        assert_eq!(node.base, Rec::far(0x5000));
        assert!(!matches!(api.log[0], Call::Alloc(_)));
    }

    #[test]
    fn menu_entry_from_item_075a_sources_item_fields() {
        // asm 0x0791-0x07ce: thing = item[0x44]/[0x46], extra = item[0x48].
        let mut api = Rec::default();
        api.allocs.push_back(Some(Rec::far(0x6000)));
        let item = ItemView { thing: Far { off: 0x0abc, seg: 0x1068 }, extra: 0x77 };
        let node = menu_entry_from_item_075a(&mut api, MenuEntryNode::new(Far::NULL), &item);
        assert_eq!(
            api.log,
            vec![
                Call::Alloc(MENU_ENTRY_ALLOC),
                Call::Ctor09ac { this: Rec::far(0x6000), thing: item.thing, kind: 4, color: 2 },
                Call::Counter(1),
            ]
        );
        assert_eq!(u16::from_le_bytes(node.raw[MENU_EXTRA..MENU_EXTRA + 2].try_into().unwrap()), 0x77);
    }

    // ── 0c6a / 0cc2 ──

    #[test]
    fn entry_matches_0c6a_both_dwords_required() {
        let thing = Far { off: 0x4444, seg: 0x1068 };
        let mut node = MenuEntryNode::new(Rec::far(0x4000));
        node.raw[0x44..0x48].copy_from_slice(&[thing.off.to_le_bytes(), thing.seg.to_le_bytes()].concat());
        node.raw[MENU_EXTRA..MENU_EXTRA + 2].copy_from_slice(&3u16.to_le_bytes());
        // Match: returned far == match_index and stored thing == match_thing.
        let mut api = Rec::default();
        api.gets.push_back(Far { off: 0x99, seg: 0x1148 });
        assert_eq!(entry_matches_0c6a(&mut api, &node, Far { off: 0x99, seg: 0x1148 }, thing), 1);
        assert_eq!(api.log, vec![Call::Get0bb1 { thing, index: 3 }]);
        // Wrong index far → 0.
        let mut api = Rec::default();
        api.gets.push_back(Far { off: 0x99, seg: 0x1148 });
        assert_eq!(entry_matches_0c6a(&mut api, &node, Far { off: 0x98, seg: 0x1148 }, thing), 0);
        // Wrong stored thing → 0 (0bb1 still called first — asm order).
        let mut api = Rec::default();
        api.gets.push_back(Far { off: 0x99, seg: 0x1148 });
        assert_eq!(entry_matches_0c6a(&mut api, &node, Far { off: 0x99, seg: 0x1148 }, Far { off: 1, seg: 2 }), 0);
        assert_eq!(api.log.len(), 1);
    }

    #[test]
    fn color_index_0cc2_is_two() {
        assert_eq!(color_index_0cc2(), 2);
    }

    // ── 12da ──

    #[test]
    fn menu_id_12da_arithmetic() {
        // (1250/100)*1000 + 7*100 + 6 = 12000 + 706 = 12706.
        let mut node = null_node();
        node.raw[8..10].copy_from_slice(&1250u16.to_le_bytes());
        node.raw[0x1e..0x20].copy_from_slice(&7u16.to_le_bytes());
        assert_eq!(menu_id_12da(&node), 12706);
        // idiv truncates toward zero: (-250)/100 = -2 → -2000 + 706 = -1294.
        let mut node = null_node();
        node.raw[8..10].copy_from_slice(&(-250i16).to_le_bytes());
        node.raw[0x1e..0x20].copy_from_slice(&7u16.to_le_bytes());
        assert_eq!(menu_id_12da(&node), -1294);
        // 16-bit wrap: 0x7fff*1000 wraps like imul ax,ax,0x3e8.
        let mut node = null_node();
        node.raw[8..10].copy_from_slice(&32767u16.to_le_bytes()); // /100 = 327
        node.raw[0x1e..0x20].copy_from_slice(&0u16.to_le_bytes());
        assert_eq!(menu_id_12da(&node), 327i16.wrapping_mul(1000) + 6);
    }

    // ── 1594 / 160c / 1698 ──

    #[test]
    fn pose_ctor_1594_sequence() {
        let mut api = Rec::default();
        api.allocs.push_back(Some(Rec::far(0x7000)));
        let node = pose_ctor_1594(&mut api, null_node());
        assert_eq!(node.base, Rec::far(0x7000));
        assert_eq!(u16::from_le_bytes(node.raw[0..2].try_into().unwrap()), POSE_TAG);
        assert_eq!(u16::from_le_bytes(node.raw[2..4].try_into().unwrap()), POSE_DESC_OFF);
        assert_eq!(node.mode(), 1);
        assert_eq!(node.list_count(), 0);
        assert_eq!(
            api.log,
            vec![
                Call::Alloc(POSE_NODE_ALLOC),
                Call::Ctor18d0(Rec::far(0x7000)),
                Call::ListCtor02e2(Rec::far(0x7005)),
                Call::Counter(1),
            ]
        );
        // Alloc failure: no ctor calls, counter +1 (asm 0x15fc join).
        let mut api = Rec::default();
        api.allocs.push_back(None);
        let node = pose_ctor_1594(&mut api, null_node());
        assert_eq!(node.base, Far::NULL);
        assert_eq!(api.log, vec![Call::Alloc(POSE_NODE_ALLOC), Call::Counter(1)]);
    }

    #[test]
    fn pose_ctor_extra_160c_copies_source_list() {
        // Two source entries, second alloc fails: the NULL node is still
        // appended (asm 0x1840 join), each successful ctor costs -4.
        let mut api = Rec::default();
        api.allocs.push_back(Some(Rec::far(0x7100))); // pose node
        api.allocs.push_back(Some(Rec::far(0x8000))); // entry 0 node
        api.allocs.push_back(None); // entry 1 node fails
        let src = RefArrayView { base: Far { off: 0x2222, seg: 0x10b8 }, count: 2 };
        let node = pose_ctor_extra_160c(&mut api, null_node(), &src, 0x5a5a);
        assert_eq!(node.base, Rec::far(0x7100));
        assert_eq!(
            api.log,
            vec![
                Call::Alloc(POSE_NODE_ALLOC),
                Call::Ctor18d0(Rec::far(0x7100)),
                Call::ListCtor02e2(Rec::far(0x7105)),
                Call::Sink11b0 { ax: DGROUP_STACKFLAG_OFF, bx: BLOB_17B1_OFF },
                Call::Alloc(LIST_NODE_ALLOC),
                Call::Load0f0e { base: src.base, index: 0 },
                Call::NodeCtor0fa8 { node: Rec::far(0x8000), label: Rec::far(0x300) },
                Call::Counter(-4),
                Call::Append095b { list: Rec::far(0x7105), node: Rec::far(0x8000) },
                Call::Alloc(LIST_NODE_ALLOC),
                Call::Append095b { list: Rec::far(0x7105), node: Far::NULL },
                Call::Word14(0x5a5a),
                Call::Counter(1),
            ]
        );
    }

    #[test]
    fn pose_reset_1698_exact_fields() {
        let mut node = null_node();
        node.set_popup(Far { off: 0x11, seg: 0x22 });
        node.set_count21(9);
        node.raw[POSE_MODE] = 0;
        for i in 0..4 {
            let at = POSE_LABELS + i * 2;
            node.raw[at..at + 2].copy_from_slice(&(0x100 + i as u16).to_le_bytes());
        }
        node.raw[POSE_CALLBACK..POSE_CALLBACK + 4].fill(0xaa);
        node.raw[POSE_ARG..POSE_ARG + 4].fill(0xbb);
        pose_reset_1698(&mut node);
        assert_eq!(node.popup(), Far::NULL);
        assert_eq!(node.count21(), 0);
        assert_eq!(node.mode(), 1);
        assert_eq!(node.callback(), Far::NULL);
        assert_eq!(node.arg(), Far::NULL);
        assert!(node.raw[POSE_LABELS..POSE_LABELS + 8].iter().all(|&b| b == 0));
        // Untouched bytes stay untouched (list count at +9 is NOT reset here).
        node.set_list_count(5);
        pose_reset_1698(&mut node);
        assert_eq!(node.list_count(), 5);
    }

    // ── 1706 ──

    #[test]
    fn pose_dtor_1706_full_sequence_and_null_shortcut() {
        let mut api = Rec::default();
        let mut node = PoseNode::new(Rec::far(0x9000));
        node.set_popup(Far { off: 0x33, seg: 0x10a8 });
        pose_dtor_1706(&mut api, &mut node, 1);
        assert_eq!(
            api.log,
            vec![
                Call::Counter(-1),
                Call::Menu1968(Rec::far(0x9000)),
                Call::Popup234(Far { off: 0x33, seg: 0x10a8 }),
                Call::ListDtor0039 { base: Rec::far(0x9005), flag: 2 },
                Call::BaseDtor191a { this: Rec::far(0x9000), flag: 0 },
                Call::Free(Rec::far(0x9000)),
            ]
        );
        // NULL node: only the counter decrement (asm 0x1721 je 0x179e).
        let mut api = Rec::default();
        let mut node = null_node();
        pose_dtor_1706(&mut api, &mut node, 1);
        assert_eq!(api.log, vec![Call::Counter(-1)]);
        // Pop-up 0: no +0x234 call; free_flag 0: no free (asm test si,1).
        let mut api = Rec::default();
        let mut node = PoseNode::new(Rec::far(0x9100));
        pose_dtor_1706(&mut api, &mut node, 0);
        assert_eq!(
            api.log,
            vec![
                Call::Counter(-1),
                Call::Menu1968(Rec::far(0x9100)),
                Call::ListDtor0039 { base: Rec::far(0x9105), flag: 2 },
                Call::BaseDtor191a { this: Rec::far(0x9100), flag: 0 },
            ]
        );
    }

    // ── 1a18 / 1d7b ──

    #[test]
    fn set_labels_1a18_and_callbacks_1d7b() {
        let mut node = null_node();
        set_labels_1a18(&mut node, &[0x1111, 0x2222, 0x3333, 0x4444]);
        for (i, want) in [0x1111u16, 0x2222, 0x3333, 0x4444].into_iter().enumerate() {
            let at = POSE_LABELS + i * 2;
            assert_eq!(u16::from_le_bytes(node.raw[at..at + 2].try_into().unwrap()), want);
        }
        let mut node = null_node();
        set_callbacks_1d7b(&mut node, Far { off: 0xaa, seg: 0xbb }, Far { off: 0xcc, seg: 0xdd });
        assert_eq!(node.callback(), Far { off: 0xaa, seg: 0xbb });
        assert_eq!(node.arg(), Far { off: 0xcc, seg: 0xdd });
    }

    // ── 1ce0 / 1c99 ──

    #[test]
    fn find_1ce0_prefix_match_law() {
        // Container with count 3 at +9; entries' +8 far strings scripted.
        let mut container = PoseNode::new(Rec::far(0xa000));
        container.set_list_count(3);
        let needle = Far { off: 0x777, seg: 0x11c0 };
        // Entry 0 mismatches, entry 1 matches (strncmp == 0 → return si=1).
        let mut api = Rec::default();
        api.strncmps.push_back(5); // 't' vs 'w' style divergence
        api.strncmps.push_back(0);
        assert_eq!(find_1ce0(&mut api, &container, needle), 1);
        assert_eq!(
            api.log,
            vec![
                Call::Get0ec1 { base: Rec::far(0xa005), index: 0 },
                Call::Strncmp { a: Far { off: 0x200, seg: 0x10d0 }, b: needle },
                Call::Get0ec1 { base: Rec::far(0xa005), index: 1 },
                Call::Strncmp { a: Far { off: 0x201, seg: 0x10d0 }, b: needle },
            ]
        );
        // No match at all → -1 after scanning all three.
        let mut api = Rec::default();
        api.strncmps.push_back(1);
        api.strncmps.push_back(-1);
        api.strncmps.push_back(0x7fff);
        assert_eq!(find_1ce0(&mut api, &container, needle), -1);
        assert_eq!(api.log.len(), 6);
        // Count 0 → immediate -1, no entry loads (asm guard at 0x1d62).
        let mut api = Rec::default();
        let empty = PoseNode::new(Rec::far(0xa100));
        assert_eq!(find_1ce0(&mut api, &empty, needle), -1);
        assert!(api.log.is_empty());
    }

    #[test]
    fn find_select_1c99_passthrough_and_ff00() {
        let mut container = PoseNode::new(Rec::far(0xb000));
        container.set_list_count(2);
        let needle = Far { off: 0x55, seg: 0x11c0 };
        // Found: 1c36(container, idx) result returned verbatim.
        let mut api = Rec::default();
        api.strncmps.push_back(0);
        api.opens.push_back(0x1234);
        assert_eq!(find_select_1c99(&mut api, &container, needle), 0x1234);
        assert_eq!(
            api.log,
            vec![
                Call::Get0ec1 { base: Rec::far(0xb005), index: 0 },
                Call::Strncmp { a: Far { off: 0x200, seg: 0x10d0 }, b: needle },
                Call::Menu1c36 { container: Rec::far(0xb000), index: 0 },
            ]
        );
        // Not found: literal 0xff00, and no 1c36 call (asm 0x1cc4 jne).
        let mut api = Rec::default();
        let mut empty = PoseNode::new(Rec::far(0xb100));
        empty.set_list_count(1);
        api.strncmps.push_back(9);
        assert_eq!(find_select_1c99(&mut api, &empty, needle), 0xff00);
        assert!(!api.log.iter().any(|c| matches!(c, Call::Menu1c36 { .. })));
    }

    // ── 17c7 standalone / 1da8 / 1dcb ──

    #[test]
    fn copy_refarray_17c7_head_tail_and_loop() {
        // Standalone: head sink call, one entry copied, tail word14 store.
        let mut api = Rec::default();
        api.allocs.push_back(Some(Rec::far(0xc100)));
        let dst = PoseNode::new(Rec::far(0xc000));
        let src = RefArrayView { base: Far { off: 0x3333, seg: 0x10b8 }, count: 1 };
        copy_refarray_17c7(&mut api, &dst, &src, 0xcafe);
        assert_eq!(
            api.log,
            vec![
                Call::Sink11b0 { ax: DGROUP_STACKFLAG_OFF, bx: BLOB_17B1_OFF },
                Call::Alloc(LIST_NODE_ALLOC),
                Call::Load0f0e { base: src.base, index: 0 },
                Call::NodeCtor0fa8 { node: Rec::far(0xc100), label: Rec::far(0x300) },
                Call::Counter(-4),
                Call::Append095b { list: Rec::far(0xc005), node: Rec::far(0xc100) },
                Call::Word14(0xcafe),
            ]
        );
        // Count 0: head + tail only — the loop body never runs.
        let mut api = Rec::default();
        copy_refarray_17c7(&mut api, &dst, &RefArrayView { base: src.base, count: 0 }, 7);
        assert_eq!(
            api.log,
            vec![
                Call::Sink11b0 { ax: DGROUP_STACKFLAG_OFF, bx: BLOB_17B1_OFF },
                Call::Word14(7),
            ]
        );
    }

    #[test]
    fn fn_1dcb_release_count_and_optional_callback() {
        // +0x254 returns 5 → count21 = 4; callback far set → indirect call.
        let mut api = Rec::default();
        api.releases.push_back(5);
        let mut node = PoseNode::new(Rec::far(0xd000));
        node.set_popup(Far { off: 0x44, seg: 0x10a8 });
        set_callbacks_1d7b(&mut node, Far { off: 0x66, seg: 0x1018 }, Far { off: 0x88, seg: 0x1068 });
        fn_1dcb(&mut api, &mut node);
        assert_eq!(node.count21(), 4);
        assert_eq!(
            api.log,
            vec![
                Call::Popup254(Far { off: 0x44, seg: 0x10a8 }),
                Call::Callback { cb: Far { off: 0x66, seg: 0x1018 }, arg: Far { off: 0x88, seg: 0x1068 } },
            ]
        );
        // NULL callback far → no indirect call (asm 0x1e04 je 0x1e1b).
        let mut api = Rec::default();
        api.releases.push_back(1);
        let mut node = PoseNode::new(Rec::far(0xd100));
        fn_1dcb(&mut api, &mut node);
        assert_eq!(node.count21(), 0);
        assert_eq!(api.log, vec![Call::Popup254(Far::NULL)]);
    }

    #[test]
    fn fn_1da8_forwards_second_arg_only() {
        let mut api = Rec::default();
        api.releases.push_back(3);
        let mut thing = PoseNode::new(Rec::far(0xe000));
        fn_1da8(&mut api, Far { off: 0xdead, seg: 0xbeef }, &mut thing);
        // 1da8 pushes [bp+0xc]/[bp+0xa] (the second far) and lcalls 1dcb;
        // the first argument never reaches the log.
        assert_eq!(api.log, vec![Call::Popup254(Far::NULL)]);
        assert_eq!(thing.count21(), 2);
    }
}
