//! law: the src2 P1-roll gids 0x1198/0x11a0/0x11a8/0x11b0 — the 0xc9c/
//! 0x416 registry band, the sprite-class family, the error/throw support,
//! and the RTL8 EH machine (MAIN16.DLL ord 52/53/54/55), ported
//! function-for-function from `src2/app/`:
//!
//! * [`PU025C`] (gid 0x1198, ord 52 @ 0x025c, 6693 B, NE file off 0x80400,
//!   333 fixups, base 0x11980000) — the 0x416-class base ctor, the
//!   0xc9c-class registry, THE SCENE DRIVER (the [0x4f4c]/[0x4f4e] world
//!   pair), the 0xc7c list builder, the pair driver, THE CELL LOADER
//!   (cell 0x3820, the 0x1187 cell) and the relay, plus the 0x1a1d/0x1a0d/
//!   0x19f5/0x19ed object quartet (header-documented). EH cells 0x37fc +
//!   0x3820; four class TRIOs (fn0-2, fn16-18, fn28-30, fn37-39).
//! * [`PV025C`] (gid 0x11a0, ord 53 @ 0x025c, 7383 B, NE file off 0x82a00,
//!   402 fixups, base 0x11a00000) — the sprite-class family
//!   (0x9af/0x94f/0x8ef/0x8df vtables): the 0x9af buffer ctor on the
//!   SHARED ctor site ord52:0x025c, the 288-B scene pair, the relays,
//!   the 0x54 record ctor, THE CELL WRITER. EH cells 0x38cc + 0x3cfc;
//!   THE CELL-SHARING DATUM: fns 30-43's TU reads DGROUP 0x3cfc — THE
//!   SAME CELL AS ORD54's TUs (one source TU spanning two segments, the
//!   roll-6 ord43/44 law repeated).
//! * [`PW025C`] (gid 0x11a8, ord 54 @ 0x025c, 3953 B, NE file off 0x85400,
//!   198 fixups, base 0x11a80000) — THE ERROR/THROW SUPPORT: the 650-B
//!   error engine, the second engine, the init trio, the 7-arg message
//!   compose (ErrFill), THE WARN (cited at PO1D87) and THE GET (cited at
//!   PQ0E6E/PO1D87) — the helpers every ord46-50 throw path cites
//!   (ord54:0x0eeb/0x0f2e/0x0c9d/0x0c38/0x0c0d/0x0ab9/0x0a20/0x09b4/
//!   0x05c3). EH cell 0x3cfc (SHARED WITH THE ORD53 TAIL).
//! * [`PS0000`] (gid 0x11b0, ord 55 @ 0x0000, 15716 B, NE file off 0x86a00,
//!   163 fixups, base 0x11b00000) — THE RTL8 EH MACHINE (66 walk spans):
//!   the frameless EhRegister thunk (fn0, ss:[0x14] chain root), the
//!   EhRelease, THE THROW (fn32, 945 B), the public Throw entry (fn34,
//!   the 13-word argument frame cited at every ord46-50 throw path:
//!   `ord55:0x18c9 add sp,0x1a`), THE CATCH (fn36, 991 B, push-all
//!   entry) and THE UNWIND (fn48, 958 B, the destructor-chain walker).
//!   THE PROLOGUE LAW: NO class-1/2 prologues — every framed fn opens
//!   `inc bp; push bp; mov bp,sp` (cls3) and closes `leave; dec bp;
//!   retf` (`c9 4d cb`); this segment renders from the staged RTL8
//!   COMMON16 source set (the BCRTL8 CUTOVER — the C0W ord-1
//!   byte-identity already proven for the RTL8 drop), NOT from app-side
//!   hand renders.
//!
//! SIBLING FAMILY SHAPE (the header datum): THREE of the four gids open at
//! THE SHARED CTOR SITE 0x025c (PU025C fn3, PV025C fn3/fn7/fn15, PW025C
//! fn3); PV025C's class ctors far-call the ord52 ctor
//! (`Ord52Ctor3 0x0273 (ord52:0x025c)`) — one ctor, three classes on top
//! of it. PS0000 opens at 0x0000 (the RTL8 drop has no class trio; the
//! sibling tail band is `PT0000` gid 0x11b8, whose 0x0000/0x0304 pair is
//! PS0000 fn11-15's virtual-unwind twin — "all five pair with
//! ord56:0x0000/0x0304"). The fn0-2 TRIO (the EH ctor/
//! dtor/CHK registration) carries the IDENTICAL args 0x002a/0x0104/0x01c3
//! in all three 0x025c bands ([`TRIO_ARGS`]).
//!
//! SIBLING LANES (cite, never duplicate):
//! * ord 50 = gid 0x1188 (`PP0334` the world ctor, `PQ0E6E` THE COMMAND,
//!   `PO1D87` THE WORLD-HANDLE) — the `Ord50*` externs the scene driver
//!   and the pair driver call: the Src2Core lane ports that band in
//!   `crate::core`; this module carries them as [`RollSys`] imports,
//!   doc-cited to the ord50 offsets.
//! * THE PV025C TWIN: `crate::actor` (wave 1 lane B) already ports the
//!   same five rendered ord53 bodies (`ord53_ctor3`/`ord53_scene5`/
//!   `ord53_relay9`/`ord53_ctor20`/`ord53_cell36`) over `actor::Sys` in
//!   its typed `Buffer`/`Buf54` view for the actor-composite lanes.
//!   This module is the BAND-HOME port (the four gids as one coherent
//!   roll, untyped heap handles, the band's own [`RollSys`] import
//!   surface); the actor twin keeps the typed view. One source, two
//!   views — reconciled in the coverage table (round 60), never a third.
//!   One fidelity note: actor's `ord53_ctor20` folds the C's three
//!   `Ord53Relay` calls into a comment; the port here keeps all three,
//!   as the rendered body writes them.
//!
//! Porting law (the campaign ledger, port/docs/SRC2-PORT.md):
//! * same decomposition and names (snake_cased from the C), same integer
//!   arithmetic — u16/u32 wrap is behavior; C `LONG` args stay `i32`;
//! * the C's 16:16 far heap is the shared `actor::Heap` with typed slots;
//!   `New` failure is the C's 0:0 return (`Heap::alloc` → `None`);
//! * foreign bands (seg29/34/5/18/24/40/44/50/51/52/53/21/34/10/1/7/42/
//!   43) are the C's own extern declarations: one [`RollSys`] trait
//!   carrying their names and contracts as the call sites pin them —
//!   every method is a declared import of one of the four TUs, cited to
//!   its `ord:offset`; methods the rendered bodies do not call keep
//!   their call site in the doc comment (header-pinned, gap-noted);
//! * BCC ctor artifact: the ctors take `this_` and REASSIGN `p = New(cb)`
//!   (the decompilation of the new-expression); the ctor initializes
//!   ITS OWN allocation and returns it. `Ord53Ctor3`'s `p` argument is
//!   thus discarded by `Ord52Ctor3` — [VERIFY] carries the artifact.
//! * header-pinned writes whose span the module header pins but the
//!   rendered body elides (the fn3 0x10..0x19 field sweep, the fn19
//!   0x10..0x29 sweep, the fn36 [0x2c8c]/[0x2c8e] singleton stores) are
//!   documented with the header cite, never fabricated.

#![allow(dead_code)]

use crate::actor::{Far, FarPtr, Heap};

// ---------------------------------------------------------------------------
// The band facts (gid/ord/def-site, sizes, DGROUP cells — each cited).
// ---------------------------------------------------------------------------

/// gid 0x1198, MAIN16 ord 52 @ 0x025c (`PU025C` header, 6693 B).
pub const GID_PU: u16 = 0x1198;
/// gid 0x11a0, MAIN16 ord 53 @ 0x025c (`PV025C` header, 7383 B).
pub const GID_PV: u16 = 0x11a0;
/// gid 0x11a8, MAIN16 ord 54 @ 0x025c (`PW025C` header, 3953 B).
pub const GID_PW: u16 = 0x11a8;
/// gid 0x11b0, MAIN16 ord 55 @ 0x0000 (`PS0000` header, 15716 B).
pub const GID_PS: u16 = 0x11b0;

/// THE SHARED CTOR SITE: the def-site of ord 52/53/54 (three of the four
/// rolls) and the target of PV025C's class-ctor far calls — fn3 0x0273,
/// fn7 0x0500 family, fn15 0x074b all open on `Ord52Ctor3`/`ord52:0x025c`.
pub const SHARED_CTOR_SITE: u16 = 0x025c;

/// The fn0-2 class TRIO (the EH ctor/dtor/CHK registration) args, IDENTICAL
/// in all three 0x025c bands: PU025C "fn0-2 TRIO (cell 0x37fc, args
/// 0x002a/0x0104/0x01c3)", PV025C "fn0-2 TRIO (cell 0x38cc, args
/// 0x002a/0x0104/0x01c3)", PW025C "fn0-2 TRIO (cell 0x3cfc, args
/// 0x002a/0x0104/0x01c3)". PS0000 (the RTL8 drop) has no trio.
pub const TRIO_ARGS: [u16; 3] = [0x002a, 0x0104, 0x01c3];

/// PU025C EH cell A — the fn0-2/fn16-18 trio cell (header: "EH cells 0x37fc
/// + 0x3820"; fn0-2/fn16-18 "cell 0x37fc").
pub const EH_CELL_PU_A: u16 = 0x37fc;
/// PU025C EH cell B — the fn28-30/fn37-39 trio cell and fn19's loader cell
/// ("fn19 … THE CELL LOADER (cell 0x3820)").
pub const EH_CELL_PU_B: u16 = 0x3820;
/// PV025C EH cell A — the fn0-2/fn17-19 trio cell.
pub const EH_CELL_PV_A: u16 = 0x38cc;
/// THE SHARED CELL datum: PV025C's EH cell B (`PV025C` header "0x3cfc
/// (SHARED WITH ORD54)") IS PW025C's only EH cell (`PW025C` header
/// "(SHARED WITH ORD53 TAIL)") — one source TU spanning segments 53+54,
/// the roll-6 ord43/44 law repeated.
pub const EH_CELL_SHARED_PV_PW: u16 = 0x3cfc;

// The four PU025C class trios (header registration rows): cell + the ctor/
// dtor/CHK entry pair (ax/bx are ord52-relative entry offsets).
/// PU025C fn16-18 trio: `ax = ord52:0x041e` (inside the 0x416-class vtable
/// run [0x040e,0x0466)), `bx = 0x0448/0x0522/0x05e1`.
pub const TRIO_PU_2: (u16, u16, [u16; 3]) = (EH_CELL_PU_A, 0x041e, [0x0448, 0x0522, 0x05e1]);
/// PU025C fn28-30 trio: `ax = ord52:0x0ca4, bx = 0x0cce/0x0da8/0x0e67`.
pub const TRIO_PU_3: (u16, u16, [u16; 3]) = (EH_CELL_PU_B, 0x0ca4, [0x0cce, 0x0da8, 0x0e67]);
/// PU025C fn37-39 trio: `ax = ord52:0x1190, bx = 0x11ba/0x1294/0x1353`.
pub const TRIO_PU_4: (u16, u16, [u16; 3]) = (EH_CELL_PU_B, 0x1190, [0x11ba, 0x1294, 0x1353]);
/// PV025C fn17-19 trio: `ax = ord53:0x09b8, bx = 0x09e2/0x0abc/0x0b7b`
/// (cell 0x38cc).
pub const TRIO_PV_2: (u16, u16, [u16; 3]) = (EH_CELL_PV_A, 0x09b8, [0x09e2, 0x0abc, 0x0b7b]);
/// PV025C fn31-33 trio: `ax = ord53:0x16ea, bx = 0x1714/0x17ee/0x18ad`
/// (cell 0x3cfc — the shared cell).
pub const TRIO_PV_3: (u16, u16, [u16; 3]) = (EH_CELL_SHARED_PV_PW, 0x16ea, [0x1714, 0x17ee, 0x18ad]);

/// The 0xc9c-class vtable stamp target (PU025C fn9: `New 0xc9c; Ord52Vt
/// 0x0691 (ord52:0x0c94)` — header; the fn9 ctor is not rendered).
pub const SZ_C9C: u16 = 0xc9c;
/// The 0xc8c class (PU025C fn12 header: `ctor (New 0xc8c; Ord52Vt2 0x0789
/// (ord52:0x0c84); 0x1d/0x21 fields)`).
pub const SZ_C8C: u16 = 0xc8c;
/// The list-builder object (PU025C fn15 0x0a51: `New(0xc7c)`).
pub const SZ_C7C: u16 = 0xc7c;
/// THE CELL LOADER's cell (PU025C fn19 0x0f41: `p = New(0x1187)`; header
/// "the 0x1187 cell + 0x10..0x29 sweep").
pub const SZ_1187: u16 = 0x1187;
/// The 0x416-class base block (PU025C fn3 0x0271: `p = New(0x416)`).
pub const SZ_416: u16 = 0x416;
/// The sprite-class buffer (PV025C fn3: `New(0x9af)` — `actor::SZ_BUFFER`).
pub const SZ_9AF: u16 = 0x9af;
/// The 0x94f sprite class (PV025C fn7 header: `Ord53Vt2 0x0500
/// (ord53:0x0947); 0x94f vt`).
pub const SZ_94F: u16 = 0x94f;
/// The 0x8ef sprite class (PV025C fn11 header: `ctor (ord53:0x08e7; 0x8ef
/// vt)`).
pub const SZ_8EF: u16 = 0x8ef;
/// The 0x8df buffer class (PV025C fn15 header: THE BUFFER CTOR — `0x8df vt
/// run [0x08d7,0x0a00) … = THE 0x8df-CLASS VTABLE`).
pub const SZ_8DF: u16 = 0x8df;
/// The 0x54 record (PV025C fn20 0x0c24: `New(0x54)` — `actor::SZ_BUF54`).
pub const SZ_54: u16 = 0x54;
/// The object quartet (PU025C header): fn27 `New 0x1a1d`, fn30 `New
/// 0x1a0d`, fn33 `New 0x19f5`, fn36 `New 0x19ed` — the four header-only
/// classes (ctor/dtor/CHK, no rendered bodies).
pub const QUARTET: [u16; 4] = [0x1a1d, 0x1a0d, 0x19f5, 0x19ed];

// DGROUP cells (the C's `#define DG_…` accessors and the header cites).
/// ds:[0x4f4c] — the first world-pair slot (`DG_4f4c`, a far pointer;
/// fn17's store target).
pub const DG_4F4C: u16 = 0x4f4c;
/// ds:[0x4f4e] — the second world-pair slot (`DG_4f4e`).
pub const DG_4F4E: u16 = 0x4f4e;
/// ds:[0x4f50] — the world-pair low word (`DG_4f50`; fn22/fn25 header).
pub const DG_4F50: u16 = 0x4f50;
/// ds:[0x4f52] — the world-pair high word (`DG_4f52`).
pub const DG_4F52: u16 = 0x4f52;
/// ds:[0x2c8c]/[0x2c8e] — the stage-state singleton dword pair. BYTE
/// LAW (round 77): PV025C contains NO store to either cell — the
/// full-segment scan finds only fn36's three reader sites (0x1ac8
/// `a1 8e 2c` mov ax,[0x2c8e]; 0x1acb `8b 16 8c 2c` mov dx,[0x2c8c];
/// 0x1af0 `c4 1e 8c 2c` les bx,[0x2c8c]) — and the ONLY writers in
/// all of MAIN16 are seg47 (gid 0x1170, the selector band the port
/// already carries as `selector::ord47_ctor`/`ord47_dtor`): the ctor
/// load+store `66 8b 46 06` @0x03b6 / `66 a3 8c 2c` @0x03ba (the arg
/// record pointer) and the dtor clear `66 c7 06 8c 2c 00000000`
/// @0x074f. The PV025C fn36 header's "singleton stores" line was a
/// decomp mis-summary; nothing to value-pin here.
pub const DG_2C8C: u16 = 0x2c8c;
/// The [0x2c8e] twin (written only by seg47's dword store/clear, above).
pub const DG_2C8E: u16 = 0x2c8e;
/// ss:[0x14] — the EH registration-CHAIN root (`gEhRoot`, PS0000; fn0's
/// chain walk 0x0053-0x005d, fn48 THE UNWIND's ladder consumer). The
/// `gInstCount`-class global family (ss:[0x10] is `actor::Machine`'s).
pub const SS_14: u16 = 0x14;

/// The [0x4f50]/[0x4f52] pair as the C PASSES it: `((LONG)0x4f52 << 16) |
/// 0x4f50` — the packed pair of the two CELL ADDRESSES (PV025C fn5
/// 0x037f/0x03d7, fn9 0x05dd). Same datum as `actor::WORLD_PAIR`; the
/// runtime init is BYTE-PINNED (round 77): the pair's writers are all
/// in MAIN16 seg20 (gid 0x1098, unported) — far-ptr stores `89 16 52 4f`
/// mov [0x4f52],dx + `a3 50 4f` mov [0x4f50],ax at 0x0901/0x0905,
/// 0x0c5a/0x0c5e, 0x0e28/0x0e2c, and dword-zero clears `66 c7 06 50 4f
/// 00 00 00 00` at 0x0bbc/0x1091/0x154f/0x17c4/0x1bef; the [0x4f4c]/
/// [0x4f4e] twin is written by seg23 (gid 0x10b8) @0x0607/0x060b with
/// its clear @0x0836 — "outside these modules" byte-confirmed (neither
/// seg is a roll gid) with the writer sites pinned.
pub const WORLD_PAIR: FarPtr = FarPtr(0x4f52_4f50);

// The PW025C vtable stamps (header: the Ord52Vt* call targets, one per
// class in the band).
/// ord52:0x0c94 — fn9's 0xc9c-class vt (`Ord52Vt 0x0691`).
pub const VT_0C94: u16 = 0x0c94;
/// ord52:0x0c84 — fn12's 0xc8c-class vt (`Ord52Vt2 0x0789`).
pub const VT_0C84: u16 = 0x0c84;
/// ord52:0x0c74 — fn15's 0xc7c list-builder vt (`Ord52Vt3 0x0a71`).
pub const VT_0C74: u16 = 0x0c74;
/// ord52:0x117f — fn19/fn20's 0x1187-cell vt (`Ord52Vt4 0x0f55`; fn20
/// re-stamps).
pub const VT_117F: u16 = 0x117f;
/// ord53:0x09a7 — fn3's 0x9af-class vt (run [0x09a7..]).
pub const VT_09A7: u16 = 0x09a7;
/// ord53:0x0947 — fn7's 0x94f-class vt.
pub const VT_0947: u16 = 0x0947;
/// ord53:0x08d7 — fn15's 0x8df-class vt (run [0x08d7,0x0a00)).
pub const VT_08D7: u16 = 0x08d7;
/// ord53:0x1cbb — fn34's vt (`Ord53Vt4 0x0196c`; "0x1cc3 vt run").
pub const VT_1CBB: u16 = 0x1cbb;

/// THE THROW PATH MAP (PW025C header): the ord54 in-span offsets every
/// ord46-50 throw site cites (`ord54:0x0eeb`, `ord54:0x0c0d` …), with the
/// census fn each offset opens. Cited from PO1D87/PQ0E6E/OY0D16/PN1094
/// (the Src2Core lane's ord-50 band — cite, never duplicate).
pub const EH_THROW_PATHS: &[(u16, &str)] = &[
    (0x05c3, "fn3/4 boundary — the error engines"),
    (0x09b4, "fn12 — THE WARN"),
    (0x0a20, "fn13 — the cited helper"),
    (0x0ab9, "fn16 — the cited helper"),
    (0x0c0d, "fn21 — THE WARN cited at PO1D87"),
    (0x0c38, "fn22 — the cited decomp FUN_11a8_0c38"),
    (0x0c9d, "fn24 — THE GET cited at PQ0E6E/PO1D87"),
    (0x0eeb, "fn30 — THE ERRFILL (7-arg word compose, `add sp,4`)"),
    (0x0f2e, "fn32 — the ERRFILL-3 `add sp,4` form cited at OY0D16/PN1094"),
];

// ---------------------------------------------------------------------------
// The machine: the bands' DGROUP/ss globals + the far heap.
// ---------------------------------------------------------------------------

/// The roll bands' DGROUP/ss globals + far heap. `dg_4f4c`/`dg_4f4e` ARE
/// ds:[0x4f4c]/[0x4f4e] (the world-pair slots `Ord52Pair17` clears);
/// `world_pair` IS the packed [0x4f50]/[0x4f52] pair literal the relays
/// pass (writers byte-pinned to MAIN16 seg20/23, round 77);
/// `single_2c8c/2c8e` ARE the
/// ds:[0x2c8c]/[0x2c8e] singleton dwords (written only by seg47's
/// selector ctor/dtor — round-77 byte law);
/// `g_eh_root` IS ss:[0x14] — the PS0000 EH registration-chain root.
pub struct Machine<H: RollSys> {
    pub sys: H,
    pub heap: Heap,
    /// ds:[0x4f4c] — the far-pointer world-pair slot.
    pub dg_4f4c: Far,
    /// ds:[0x4f4e] — the far-pointer world-pair slot.
    pub dg_4f4e: Far,
    /// The [0x4f50]/[0x4f52] pair, packed as the C passes it.
    pub world_pair: FarPtr,
    /// ds:[0x2c8c] singleton dword (written only by MAIN16 seg47's
    /// selector ctor/dtor — round-77 byte law; the port keeps the
    /// DGROUP-zero init, the selector lanes own the lifetime).
    pub single_2c8c: u32,
    /// ds:[0x2c8e] singleton dword (same seg47-only writer law).
    pub single_2c8e: u32,
    /// ss:[0x14] — the EH registration-chain root (PS0000 `gEhRoot`).
    pub g_eh_root: FarPtr,
}

impl<H: RollSys> Machine<H> {
    pub fn new(sys: H) -> Machine<H> {
        Machine {
            sys,
            heap: Heap::default(),
            dg_4f4c: 0,
            dg_4f4e: 0,
            world_pair: WORLD_PAIR,
            single_2c8c: 0,
            single_2c8e: 0,
            g_eh_root: FarPtr::NULL,
        }
    }
}

// ---------------------------------------------------------------------------
// The host seam: one method per import site (the wave-1 seam law). Each
// cite is the `ord:offset` the C's call lands on. Object-pointer args are
// band-heap handles (`Far`); stack-buffer/foreign-pointer args are
// `FarPtr` (the C's far `seg:off`); C `LONG` args are `i32`.
// ---------------------------------------------------------------------------

/// The four TUs' extern surface — every method is a declaration in one of
/// `PU025C.CPP`/`PV025C.CPP`/`PW025C.CPP`/`PS0000.CPP`. Methods
/// the rendered bodies call are cited with the in-span call offset; the
/// rest carry their header-pinned call site (gap-noted in the coverage
/// table).
pub trait RollSys {
    // -- seg1/BCC runtime (all four TU declarations) ------------------------
    /// `Chkstk1(WORD cb)` — the BCC far-fn local-frame probe (declared in
    /// all four TUs; the call site is each fn's prologue, span-pinned).
    fn chkstk1(&mut self, cb: u16);
    /// seg1:0x402a `New(WORD cb)` — THE ALLOCATOR, declared in every TU.
    /// The C's 0:0 exhaustion return is modeled as the 0 handle; the host
    /// hands slots from its far [`Heap`] (the `Heap::alloc` seam), the
    /// mock hands a deterministic counter.
    fn new1(&mut self, cb: u16) -> Far;
    /// seg1:0x3f8a `Delete1(p)` — PU025C fn4/fn10/fn13/fn16b/fn20 and
    /// PV025C fn4/fn8/fn12/fn16/fn21/fn35 dtors (header-pinned; the
    /// dtors are not rendered).
    fn delete1(&mut self, p: Far);
    /// seg1:0x47c9 fill (PV025C fn15 0x074b-header fill, fn27 header: the
    /// 0x4b/0x22 and 0x3c/0x400 consts).
    fn ord47_fill(&mut self, buf: FarPtr, cell: u16, n: u16);
    /// seg1:0x2bdf `StrLit1(dst, n, lit)` (PV025C fn24 0x1139 header: the
    /// 0x36/0x38/0x3a/0x43a consts, cell 0x3cd7).
    fn str_lit1(&mut self, dst: FarPtr, n: i32, lit: FarPtr);
    /// seg1:0x2c65 `StrCtor(dst, out, cell, n) -> WORD` (PV025C fn27
    /// 0x14e5 header: cells 0x38cc/0x3cec).
    fn str_ctor(&mut self, dst: FarPtr, out: FarPtr, cell: u16, n: i32) -> u16;
    /// seg1:0x402a THE RTL New (PS0000 fn7 header cite `ord1:0x402a`) —
    /// the RTL8 drop's allocator view.
    fn rtl_new(&mut self, cb: u16) -> Far;
    /// seg1:0x3f8a THE RTL Delete (PS0000 fn10 header cite `ord1:0x3f8a`).
    fn rtl_delete(&mut self, p: Far);
    /// seg1:0x14db THE RT八 memory calls (PS0000 fn32 "ten ord1:0x14db",
    /// fn48 "five ord1:0x14db phases").
    fn rtl_mem(&mut self, p: Far);

    // -- seg55: the EH trio machinery (PU025C/PV025C/PW025C declarations) --
    /// seg55:0x002a-class trio registration (`TrioReg55(void)`; the cell
    /// is the TU's data block: PU fn19 0x0f32 cell 0x3820, PV fn36 0x1a44
    /// cell 0x3cfc — the shared cell).
    fn trio_reg55(&mut self);

    // -- seg29: the string/object cell family (PU025C declarations) --------
    /// seg29:0x18d0 `Ord29Init(p)` (PU025C fn3 0x0285).
    fn ord29_init(&mut self, p: Far);
    /// seg29:0x191a `Ord29Rel(p)` (PU025C fn4 dtor 0x0325-header cite).
    fn ord29_rel(&mut self, p: Far);
    /// seg29:0x1963 `Ord29StrCtor(cell)` (PU025C fn34/fn35 header: the
    /// [0x3820] throw tail and the cell-reset relay).
    fn ord29_str_ctor(&mut self, cell: Far);

    // -- seg51/52: the class bands (PU025C fn3; the ord52 vts) -------------
    /// seg51:0x1dfe `Ord51Clear(p)` (PU025C fn3 0x02a1).
    fn ord51_clear(&mut self, p: Far);
    /// ord52:0x0c94 `Ord52Vt(p)` (PU025C fn9 0x0691 header — the 0xc9c vt).
    fn ord52_vt(&mut self, p: Far);
    /// ord52:0x0c84 `Ord52Vt2(p)` (PU025C fn12 0x0789 header — the 0xc8c
    /// vt).
    fn ord52_vt2(&mut self, p: Far);
    /// ord52:0x0c74 `Ord52Vt3(p)` (PU025C fn15 0x0a71 — the 0xc7c vt).
    fn ord52_vt3(&mut self, p: Far);
    /// ord52:0x117f `Ord52Vt4(p)` (PU025C fn19 0x0f55 — the 0x1187-cell
    /// vt; fn20 re-stamps).
    fn ord52_vt4(&mut self, p: Far);
    /// ord52:0x1147 `Ord52Set(p)` (PU025C fn19 0x0f79).
    fn ord52_set(&mut self, p: Far);
    /// ord52:0x10cb `Ord52Chk(p)` (PU025C fn19 0x0f9d).
    fn ord52_chk(&mut self, p: Far);
    /// ord52:0x025c `Ord52Ctor3(p)` — THE SHARED CTOR SITE (PV025C fn3
    /// 0x0273 far call; fn7/fn15 header cites). This module's own ord52
    /// ctor [`ord52_ctor3`] is the band-home body; the PV025C TU calls it
    /// cross-band, and the C's far-call edge rides the seam — [VERIFY]
    /// carries the BCC ctor re-`New` artifact (the callee re-Nets its own
    /// 0x416 block; the caller's `p` is discarded).
    fn ord52_ctor3(&mut self, p: Far);
    /// ord52:0x13ec `Ord52Init(p)` (PV025C fn25 0x12b9 header — THE WORLD
    /// LINK).
    fn ord52_init(&mut self, p: Far);

    // -- seg53: the sprite-class relays (PV025C declarations) --------------
    /// ord53:0x09a7 `Ord53Vt(p)` (PV025C fn3 0x0281 — the 0x9af vt).
    fn ord53_vt(&mut self, p: Far);
    /// ord53:0x0947 `Ord53Vt2(p)` (PV025C fn7 0x0500 header — the 0x94f
    /// vt).
    fn ord53_vt2(&mut self, p: Far);
    /// ord53:0x08d7 `Ord53Vt3(p)` (PV025C fn15 0x0763 header — the 0x8df
    /// vt).
    fn ord53_vt3(&mut self, p: Far);
    /// ord53:0x1cbb `Ord53Vt4(p)` (PV025C fn34 0x196c header).
    fn ord53_vt4(&mut self, p: Far);
    /// ord53:0x1676 `Ord53Relay(p)` (the TU's declared target; fn20
    /// 0x0c50/0x0c5c — the pair the header calls `Ord53Relay x2`; fn21
    /// header cites it twice more).
    fn ord53_relay(&mut self, p: Far);
    /// ord53:0x13f7 — the fn20 0x0c2c relay cite (the C's decomp labels
    /// this call site `Ord53Relay`; the target is 0x13f7).
    fn ord53_relay13f7(&mut self, p: Far);

    // -- seg50: THE COMMAND band = gid 0x1188 (the Src2Core lane) ----------
    /// ord50:0x2125 `Ord50Cmd(p)` (PU025C fn14 0x0847 — `PQ0E6E`'s band;
    /// sibling lane, cite only).
    fn ord50_cmd(&mut self, p: Far);
    /// ord50:0x1113 `Ord50Big(p)` (PU025C fn14 0x0877).
    fn ord50_big(&mut self, p: Far);
    /// ord50:0x0d9c `Ord50Cmd4(p)` (PU025C fn14 0x08a3).
    fn ord50_cmd4(&mut self, p: Far);
    /// ord50:0x1e96 `Ord50Get(p)` (PU025C fn14 0x08bd).
    fn ord50_get(&mut self, p: Far);
    /// ord50:0x1ec4 `Ord50Get2(p)` (PU025C fn14 0x08cb).
    fn ord50_get2(&mut self, p: Far);
    /// ord50:0x1657 `Ord50Cmd(p)` (PV025C fn5 0x035f — the C re-declares
    /// the name `Ord50Cmd` for a DIFFERENT ord50 entry).
    fn ord50_cmd1657(&mut self, p: Far);

    // -- seg24/18/5: the list bands (PU025C declarations) ------------------
    /// seg24:0x0ec1 `Ord24Node(lst, idx)` — the node fetch (PU025C fn15
    /// 0x0a5d; the header cites a second call the body elides).
    fn ord24_node(&mut self, lst: Far, idx: i32) -> Far;
    /// seg18:0x0315 `Init18(buf)` — `ListNew2` (PU025C fn15 0x0a85).
    fn init18(&mut self, buf: Far);
    /// seg18:0x0039 `Cmp18(buf, mode)` — `Release2` (PU025C fn16b 0x0b6e
    /// header — the 0xc7c dtor).
    fn cmp18(&mut self, buf: Far, mode: u16);
    /// seg5:0x095b `Ord5Set(a, b)` — `OrdPut` (PU025C fn15 0x0ab1).
    fn ord5_set(&mut self, a: Far, b: Far);

    // -- seg34: the string family (the two TUs' shared declarations) -------
    /// seg34 concat (PU025C fn19 0x0f65; PV025C fn15/fn23/fn27/fn36 0x1a4c
    /// headers/bodies — the C declares one `Concat34(b, s)` for all).
    fn concat34(&mut self, b: Far, s: i32);
    /// seg34:0x0fa8 `Assign34(b, s)` (PV025C fn20 0x0c6c; fn21/fn23
    /// headers).
    fn assign34(&mut self, b: Far, s: i32);
    /// seg34:0x1486 `Assign34b(b, s)` (PV025C fn23 0x0ee2 header — THE
    /// STRING BUILDER).
    fn assign34b(&mut self, b: Far, s: i32);
    /// seg34 cmp (PU025C fn19 0x0fad `Cmp34(b, 2)`; fn20 header; PV025C
    /// fn16/fn21/fn23/fn38 headers — mode-word variants, [VERIFY] the
    /// shared callee law).
    fn cmp34(&mut self, b: Far, m: u16);
    /// seg34 xfer (PU025C fn19 0x0f89; PV025C fn15/fn22/fn36 0x1a60/0x1a6e
    /// headers/bodies).
    fn xfer34(&mut self, b: Far, s: i32);
    /// ord34:0x11fd `Ord34Mid(p)` (PV025C fn23 0x0f2a header — THE STRING
    /// BUILDER's mid slice; fn38 cites the 0x1790 twin, [VERIFY] the
    /// shared extern).
    fn ord34_mid(&mut self, p: Far);
    /// ord34:0x1a28 `Ord34Tail(p)` (PV025C fn24 0x1125 header — THE
    /// LITERAL CTOR).
    fn ord34_tail(&mut self, p: Far);

    // -- seg40/44: the handle + stamp bands (the two TUs' declarations) ----
    /// ord40:0x1ff8 `Ord40Get(p)` (PU025C fn22 0x10ee — the relay's get;
    /// the header cites the [0x4f50]/[0x4f52] pair as the data).
    fn ord40_get1ff8(&mut self, p: Far) -> Far;
    /// ord40:0x25e6 `Ord40Get(h)` (PV025C fn5 0x037f — the world-pair
    /// get; the TU's decl takes the packed LONG pair).
    fn ord40_get25e6(&mut self, h: FarPtr);
    /// ord40:0x0cad `Ord40Get3(h)` (PV025C fn5 0x03d7 — the header pins
    /// this second body call to 0x0cad; the C's decomp reuses the
    /// `Ord40Get` name).
    fn ord40_get0cad(&mut self, h: FarPtr);
    /// ord44:0x2ce3 `Ord44Vt(p)` (PU025C fn22 0x10fa — the relay's stamp).
    fn ord44_vt2ce3(&mut self, p: Far);
    /// ord44:0x2c56 `Ord44Vt(h)` (PV025C fn9 0x05dd — the relay).
    fn ord44_vt2c56(&mut self, h: FarPtr);
    /// ord44:0x2c2b `Ord44Vt2(h)` (PV025C fn13 0x06fb header — the relay).
    fn ord44_vt2c2b(&mut self, h: FarPtr);
    /// ord44:0x2a92 `Ord44Vt3(h)` (PV025C fn16b 0x0888/fn25b 0x13c0
    /// headers — the relay pair; fn25b carries the 0x3d const).
    fn ord44_vt2a92(&mut self, h: FarPtr);
    /// ord44:0x0eec `Ord44Set(h)` (PV025C fn25 0x12c5/0x12f1 header — THE
    /// WORLD LINK's pair set, twice).
    fn ord44_set0eec(&mut self, h: FarPtr);

    // -- seg10/21/7/42/43: the remaining ord53 imports ----------------------
    /// ord10:0x0895 `Ord10Get(p)` (PV025C fn5 0x03cb).
    fn ord10_get(&mut self, p: Far);
    /// ord21:0x1884 `Ord21Find(p)` (PV025C fn20 0x0c3c; fn27 header).
    fn ord21_find(&mut self, p: Far);
    /// ord21:0x1962 `Ord21Add(p)` (PV025C fn22 0x0d6e header — ctor2).
    fn ord21_add(&mut self, p: Far);
    /// ord21:0x18fa `Ord21Rel(p)` (PV025C fn21 0x0cd8 header — the dtor).
    fn ord21_rel(&mut self, p: Far);
    /// ord7:0x025c `Ord7Base(p, a)` (PV025C fn34 0x195a header — ctor
    /// onto the ord7 base's OWN 0x025c site).
    fn ord7_base(&mut self, p: Far, a: Far);
    /// ord7:0x0303 `Ord7Rel(p)` (PV025C fn35 0x198f header — the dtor).
    fn ord7_rel(&mut self, p: Far);
    /// ord7:0x0635 `Ord7Get(p) -> WORD` (PV025C fn38 0x1ba4 header — THE
    /// TAIL ENGINE).
    fn ord7_get(&mut self, p: Far) -> u16;
    /// ord7:0x06ab `Ord7Get2(p) -> WORD` (PV025C fn38 0x1bcc header).
    fn ord7_get2(&mut self, p: Far) -> u16;
    /// ord42:0x3df9 `Ord42Put(p)` (PV025C fn36 0x1a54 — THE CELL WRITER).
    fn ord42_put(&mut self, p: Far);
    /// ord42:0x3205 `Ord42Put2(p)` (PV025C fn38 0x1bdc header — THE TAIL
    /// ENGINE).
    fn ord42_put2(&mut self, p: Far);
    /// ord43:0x08ce `Ord43Ping(p)` (PV025C fn38 0x1bea header — the
    /// roll-6 ord43/44 shared-TU family).
    fn ord43_ping(&mut self, p: Far);
}

// ---------------------------------------------------------------------------
// PU025C — gid 0x1198, ord 52. The rendered bodies (fns 3/14/15/17/19/22);
// the rest of the fn3-38 family is header-documented (coverage table).
// ---------------------------------------------------------------------------

/// PU025C fn3 `Ord52Ctor3` @ 0x025c [0x025c,0x0325) — THE SHARED CTOR
/// SITE: `New(0x416)`; `Ord29Init` (ord29:0x18d0); `Ord51Clear`
/// (ord51:0x1dfe); return. THE 0x416-CLASS VTABLE is the run
/// [0x040e,0x0466) (33b4fa5d, 9 fixups); the ctor's 0x10/0x12/0x14/0x15/
/// 0x16/0x19 field sweep is header-pinned, values [VERIFY] (the rendered
/// body elides it).
pub fn ord52_ctor3<H: RollSys>(m: &mut Machine<H>) -> Far {
    let p = m.sys.new1(SZ_416); // 0x0271 New(0x416)
    m.sys.ord29_init(p); // 0x0285 ord29:0x18d0
    m.sys.ord51_clear(p); // 0x02a1 ord51:0x1dfe
    p
}

/// PU025C fn14 `Ord52Scene14` @ 0x0833 [0x0833,0x0a0b) — THE SCENE DRIVER
/// (the [0x4f4c]/[0x4f4e] world pair; the 0x3d/0xa0b consts): the
/// rendered five-call ladder, every step an ord50 (gid 0x1188, the
/// Src2Core lane) entry. THE ARTIFACT ROW: the walk is 36 B +
/// continuation [0x0857,0x0a0b); the 54-B residue [0x0a0b,0x0a41) is the
/// dword table (2,3,4…). Header cites ten extern sites in the span
/// (adding Ord50Cmd2 0x0859 ord50:0x1419, Ord12Vt 0x0865 ord12:0x071c,
/// Ord50Cmd3 0x0889 ord50:0x1cf9, Ord12Vt2 0x0895 ord12:0x0764, Ord12Vt3
/// 0x08af ord12:0x11df) — the rendered body names the five.
pub fn ord52_scene14<H: RollSys>(m: &mut Machine<H>, this_: Far) {
    m.sys.ord50_cmd(this_); // 0x0847 ord50:0x2125
    m.sys.ord50_big(this_); // 0x0877 ord50:0x1113
    m.sys.ord50_cmd4(this_); // 0x08a3 ord50:0x0d9c
    m.sys.ord50_get(this_); // 0x08bd ord50:0x1e96
    m.sys.ord50_get2(this_); // 0x08cb ord50:0x1ec4
}

/// PU025C fn15 `Ord52Build15` @ 0x0a41 [0x0a41,0x0b5a) — THE LIST BUILDER:
/// `New(0xc7c)`; `Ord24Node(0L, 0L)` (ord24:0x0ec1) fetches the node the
/// builder OWNS; `Ord52Vt3` (ord52:0x0c74) stamps the new 0xc7c object;
/// `Init18` (ord18:0x0315) the local list; `Ord5Set(n, 0L)` (ord5:0x095b)
/// appends through the fetched node. THE THREADING LAW: the node `Ord24Node`
/// returns is the handle `Ord5Set` writes — the builder's return is the
/// 0xc7c object, not the node. Header cites a second `Ord24Node` and the
/// 0x2d/0x31 consts (span-pinned, body elided); the 0xc7c dtor (fn16b)
/// releases through `Cmp18` (ord18:0x0039).
pub fn ord52_build15<H: RollSys>(m: &mut Machine<H>) -> Far {
    let p = m.sys.new1(SZ_C7C); // 0x0a51 New(0xc7c)
    let n = m.sys.ord24_node(0, 0); // 0x0a5d ord24:0x0ec1 (lst = 0L, idx = 0L)
    m.sys.ord52_vt3(p); // 0x0a71 ord52:0x0c74
    m.sys.init18(0); // 0x0a85 ord18:0x0315 (buf = 0L)
    m.sys.ord5_set(n, 0); // 0x0ab1 ord5:0x095b
    p
}

/// PU025C fn17 `Ord52Pair17` @ 0x0bc6 [0x0bc6,0x0c62) — THE PAIR DRIVER:
/// the [0x4f4c]/[0x4f4e] world stores (the rendered body clears both
/// slots). Header cites `Ord50Cmd5` 0x0bd8 (ord50:0x0c38) and `Ord50Cmd6`
/// 0x0bf4 (ord50:0x2055) as the span's leading calls (header-pinned, the
/// rendered body shows only the stores — gap-noted). The 138-B data run
/// [0x0c62,0x0cec) (0aa9d5c8, 15 fixups) follows.
pub fn ord52_pair17<H: RollSys>(m: &mut Machine<H>, _this_: Far) {
    m.dg_4f4c = 0; // the [0x4f4c] store
    m.dg_4f4e = 0; // the [0x4f4e] store
}

/// PU025C fn19 `Ord52Load19` @ 0x0f1c [0x0f1c,0x105e) — THE CELL LOADER
/// (cell 0x3820): trio registration FIRST (0x0f32), `New(0x1187)`,
/// `Ord52Vt4` (ord52:0x117f) stamps the cell, then the ord34 string
/// ladder around the ord52 cell writes: `Concat34` → `Ord52Set`
/// (ord52:0x1147) → `Xfer34` → `Ord52Chk` (ord52:0x10cb) → `Cmp34(…, 2)`
/// — the mode-2 compare closes the cell. The 0x1187 cell + the 0x10..0x29
/// sweep are header-pinned (values [VERIFY]); fn20 is the dtor
/// (ord52:0x117f re-stamp; `Cmp34`; `Delete1`). The C's ctor artifact:
/// the body REASSIGNS `p = New(0x1187)` and the void fn returns nothing —
/// the cell lives only in the band's allocation stream (alloc failure =
/// the C's 0:0 handle; the calls proceed on null, as in the C).
pub fn ord52_load19<H: RollSys>(m: &mut Machine<H>, _p: Far) {
    m.sys.trio_reg55(); // 0x0f32 cell 0x3820
    let p = m.sys.new1(SZ_1187); // 0x0f41 New(0x1187)
    m.sys.ord52_vt4(p); // 0x0f55 ord52:0x117f
    m.sys.concat34(0, 0); // 0x0f65 (b = 0L, s = 0L)
    m.sys.ord52_set(p); // 0x0f79 ord52:0x1147
    m.sys.xfer34(0, 0); // 0x0f89
    m.sys.ord52_chk(p); // 0x0f9d ord52:0x10cb
    m.sys.cmp34(0, 2); // 0x0fad (b = 0L, mode = 2)
}

/// PU025C fn22 `Ord52Relay22` @ 0x10e0 [0x10e0,0x1147) — THE RELAY:
/// `Ord40Get` (ord40:0x1ff8) then `Ord44Vt` (ord44:0x2ce3); the header
/// cites the [0x4f50]/[0x4f52] pair as the relay's data (the rendered
/// body passes `this_`). fn23 (0x1147) is the band's getter (header).
pub fn ord52_relay22<H: RollSys>(m: &mut Machine<H>, this_: Far) {
    m.sys.ord40_get1ff8(this_); // 0x10ee ord40:0x1ff8 (return discarded)
    m.sys.ord44_vt2ce3(this_); // 0x10fa ord44:0x2ce3
}

// ---------------------------------------------------------------------------
// PV025C — gid 0x11a0, ord 53. The rendered bodies (fns 3/5/9/20/36) of
// the fn3-43 family; see the coverage table for the header-documented rest.
// ---------------------------------------------------------------------------

/// PV025C fn3 `Ord53Ctor3` @ 0x025c [0x025c,0x02f0) — THE 0x9af SPRITE-
/// CLASS CTOR on THE SHARED CTOR SITE: `New(0x9af shape)`;
/// `Ord52Ctor3` (ord52:0x025c — the PU025C fn3 above, cross-band);
/// `Ord53Vt` (ord53:0x09a7 — the 0x9af vt run [0x09a7..]) stamps. The
/// 0x10/0x12/0x14/0x16/0x19/0x1b field sweep is header-pinned [VERIFY].
/// The C's ctor artifact: the callee re-Nets the 0x416 base [VERIFY].
pub fn ord53_ctor3<H: RollSys>(m: &mut Machine<H>) -> Far {
    let p = m.sys.new1(SZ_9AF); // 0x026f New(0x9af shape)
    m.sys.ord52_ctor3(p); // 0x0273 ord52:0x025c — THE SHARED CTOR SITE
    m.sys.ord53_vt(p); // 0x0281 ord53:0x09a7
    p
}

/// PV025C fn5 `Ord53Scene5` @ 0x0349 [0x0349,0x0469) 288 B — THE SCENE
/// PAIR (the [0x4f4c]/[0x4f4e]/[0x4f50]/[0x4f52] world): the rendered
/// ladder is `Ord50Cmd` (ord50:0x1657) → `Ord40Get` (ord40:0x25e6, the
/// packed world pair) → `Ord10Get` (ord10:0x0895) → `Ord40Get`
/// (0x03d7 — the header pins this call to Ord40Get3 ord40:0x0cad). The
/// header cites six more sites the body elides (Ord50Cmd2 0x036f
/// ord50:0x0c38, Ord40Get2 0x038d ord40:0x260d, the Ord50Farm quad
/// 0x03a1-0x03bd ord50:0x11e5/0x1220/0x125b/0x12a0, Ord50Cmd3 0x03e5
/// ord50:0x1419) — gap-noted.
pub fn ord53_scene5<H: RollSys>(m: &mut Machine<H>, this_: Far) {
    m.sys.ord50_cmd1657(this_); // 0x035f ord50:0x1657
    m.sys.ord40_get25e6(m.world_pair); // 0x037f ord40:0x25e6
    m.sys.ord10_get(this_); // 0x03cb ord10:0x0895
    m.sys.ord40_get0cad(m.world_pair); // 0x03d7 ord40:0x0cad (Ord40Get3)
}

/// PV025C fn9 `Ord53Relay9` @ 0x05cb [0x05cb,0x05ff) — THE RELAY:
/// `Ord44Vt` (ord44:0x2c56) on the packed [0x4f52]:[0x4f50] pair. fn10 is
/// the band's CHK.
pub fn ord53_relay9<H: RollSys>(m: &mut Machine<H>, _this_: Far) {
    m.sys.ord44_vt2c56(m.world_pair); // 0x05dd ord44:0x2c56
}

/// PV025C fn20 `Ord53Ctor20` @ 0x0c14 [0x0c14,0x0cb2) — THE 0x54 RECORD
/// CTOR: `New(0x54)`; THE THREE-RELAY SHAPE — `Ord53Relay` cites 0x0c2c
/// (ord53:0x13f7), then `Ord21Find` (ord21:0x1884), then the header's
/// `Ord53Relay x2` pair (0x0c50/0x0c5c, ord53:0x1676); `Assign34(0L, 0L)`
/// (ord34:0x0fa8) closes. The 0x54/0x56/0x57 fields and the cell 0x167e
/// refs are header-pinned [VERIFY]; fn21 is the dtor (Ord53Relay ×2;
/// Cmp34; Ord21Rel ord21:0x18fa; Delete1 — header).
pub fn ord53_ctor20<H: RollSys>(m: &mut Machine<H>) -> Far {
    let p = m.sys.new1(SZ_54); // 0x0c24 New(0x54 shape)
    m.sys.ord53_relay13f7(p); // 0x0c2c ord53:0x13f7
    m.sys.ord21_find(p); // 0x0c3c ord21:0x1884
    m.sys.ord53_relay(p); // 0x0c50 ord53:0x1676
    m.sys.ord53_relay(p); // 0x0c5c ord53:0x1676
    m.sys.assign34(0, 0); // 0x0c6c ord34:0x0fa8 (b = 0L, s = 0L)
    p
}

/// PV025C fn36 `Ord53Cell36` @ 0x1a2e [0x1a2e,0x1b08) — THE CELL WRITER:
/// trio registration FIRST (0x1a44, cell 0x3cfc — THE SHARED CELL with
/// the ord54 TUs), `Concat34`, `Ord42Put` (ord42:0x3df9), `Xfer34` ×2.
/// BYTE LAW (round 77): the fn36 header's trailing "[0x2c8c]/[0x2c8e]
/// singleton dword stores" claim is a decomp mis-summary — the byte
/// span contains only READS of the pair (0x1ac8/0x1acb/0x1af0); the
/// pair's writers are seg47's selector ctor/dtor (see [`DG_2C8C`]).
/// The 0x24..0x3a offsets are the fn36 header's write map.
pub fn ord53_cell36<H: RollSys>(m: &mut Machine<H>, this_: Far) {
    m.sys.trio_reg55(); // 0x1a44 cell 0x3cfc — the shared cell
    m.sys.concat34(0, 0); // 0x1a4c
    m.sys.ord42_put(this_); // 0x1a54 ord42:0x3df9
    m.sys.xfer34(0, 0); // 0x1a60
    m.sys.xfer34(0, 0); // 0x1a6e
}

// ---------------------------------------------------------------------------
// PW025C — gid 0x11a8, ord 54. THE ERROR/THROW SUPPORT: the rendered
// bodies are the census decomp stubs (comment-only); the fns are the
// helpers every ord46-50 throw path cites.
// ---------------------------------------------------------------------------

/// PW025C fn3 `Ord54Engine3` @ 0x025c — TRUE 871 B (walk 650 +
/// continuation [0x04e6,0x05c3)) — THE ERROR ENGINE: the message-table
/// walker (the 0x2c-class message cells), string builds, the 0x1e..0x5a
/// field sweep; the `of:je 0f 84 1a 03` branch anchor @0x290. The decomp
/// body is comment-only — the sweep/string law is header-pinned
/// [VERIFY], the engine is the entry every throw path walks into.
pub fn ord54_engine3(_this_: Far) {}

/// PW025C fn30 `Ord54Fill30` @ 0x0ea8 — THE ERRFILL cited at the ord46-50
/// throw paths (`ord54:0x0eeb add sp,4` — the 7-arg WORD compose INTO the
/// error object: the a/b/c/d/e/f words, d a WORD, the rest LONGs). fn31
/// [0x0eeb,0x0f2e) and fn32 [0x0f2e,0x0f71) are the two sibling forms (the
/// 0x0f2e add-sp-4 form cited at OY0D16/PN1094 — see [`EH_THROW_PATHS`]).
/// The decomp body is comment-only: the compose lands in the object's
/// 0x24..0x3a band (fn36's write map twin) [VERIFY].
pub fn ord54_fill30(_err: Far, _a: i32, _b: i32, _c: i32, _d: u16, _e: i32, _f: i32) {}

/// PW025C fn24 `Ord54Get24` @ 0x0c9d — THE GET cited at PQ0E6E/PO1D87
/// (`ord54:0x0c9d`): the decomp returns 0 (the [VERIFY] cell read lives in
/// the 49-B table run [0x0ccf,0x0d00) 2b39f200 11 fx the fn24/fn25 pair
/// straddles).
pub fn ord54_get24(_p: Far) -> u16 {
    0
}

/// PW025C fn21 `Ord54Warn21` @ 0x0c0d — THE WARN cited at PO1D87
/// (`ord54:0x0c0d`): the decomp body is comment-only; fn20 is the 0x0c0d
/// Warn cited form (header census correction: fn20 [0x0bc5,0x0c0d) is the
/// pair's leading fn).
pub fn ord54_warn21(_p: Far) {}

// ---------------------------------------------------------------------------
// PS0000 — gid 0x11b0, ord 55. THE RTL8 EH MACHINE: the rendered bodies
// (fns 0/5/34/36) of the 66-span segment; fn32/fn44/fn48/fn62 are the
// anchor map's header rows (coverage table).
// ---------------------------------------------------------------------------

/// PS0000 fn0 `EhRegister55` @ 0x0000 [0x0000,0x005f) 95 B FRAMELESS —
/// THE EhRegister ENTRY: `es = ax; dx = bx; cx = bp; bx = es:[bx+4]+cx;
/// ss:[bx+6]/+8 = dx/ax; ax = sp+4 → ss:[bx+0xa]` — the registration-record
/// builder — then the ss:[0x14] chain walk (0x0053-0x005d) to the chain
/// root; retf. The decomp returns the NULL record (0L); the builder law
/// is header-pinned [VERIFY] (the 66-span RTL8 census, not the decomp).
pub fn eh_register55(_rec: FarPtr) -> FarPtr {
    FarPtr::NULL
}

/// PS0000 fn5 `EhRelease55Public` @ 0x030b [0x030b,0x0363) 88 B —
/// THE EhRelease (the ord55:0x030b cited in NE0280/OW061A): reads the
/// [bp+6] pair; the registration-record unlink (the ss:[0x14] ladder's
/// other end). The decomp body is comment-only.
pub fn eh_release55_public(_old: FarPtr) {}

/// PS0000 fn34 `Throw55Public` @ 0x18c9 [0x18c9,0x1921) 88 B — THE PUBLIC
/// THROW ENTRY cited at every ord46-50 throw path (`ord55:0x18c9 add
/// sp,0x1a` — the 13-word argument frame). It walks into fn32 [0x1518,
/// 0x18c9) 945 B — THE THROW (fn25 0x0994 probe; fn28 0x14fa phase; ten
/// ord1:0x14db memory calls; the catch-block scan) [VERIFY: header map].
pub fn throw55_public(_err: Far, _id: i32) {}

/// PS0000 fn36 `EhCatch55` @ 0x1adf [0x1adf,0x1ebe) 991 B — THE CATCH:
/// the push-all entry (`50-57 1e 06 8b ec 81 ec` = push ax..di; push ds;
/// push es; mov bp,sp; sub sp,n), the ord1:0x0e00 ×2 frame restore. The
/// type-match walker is fn44 [0x2296,0x2540) 682 B and THE UNWIND is fn48
/// [0x2839,0x2bf7) 958 B (five ord1:0x14db phases; the destructor-chain
/// walker — fn0's ss:[0x14] ladder consumer) [VERIFY: header map].
pub fn eh_catch55() {}
