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
//!   its typed `Buffer`/`Buf57` view for the actor-composite lanes.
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
//! * BCC ctor artifact (BYTE LAW, round 84 decode of ord52:0x025c): the
//!   callee HONORS a nonnull `p` (`cmp dword [bp+6],0; jne 0x0272` — it
//!   initializes the caller's object IN PLACE) and allocates only on the
//!   null arm — `push 0x19` (0x0274), NOT the decomp's 0x416 gloss (that
//!   immediate is the +0x00 vt-table word the ctor stores at 0x02a1).
//!   The caller's `p` is never discarded.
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

/// The 0xc9c-vt list class (PU025C fn9 ctor — BYTE LAW round 86: the
/// decomp's "New 0xc9c" gloss was the +0x00 vt-table word the body stores
/// at 0x06c9 (`26 c7 07 9c 0c`); the class allocs **0x1d** (`6a 1d` at
/// 0x0692 + New at 0x0694); the +2 twin word is the loader patch to
/// ord52:0x0c94 at fixup 0x06c7, the word being twin+8; the ctor also
/// stores the +0x19 far arg and the +0x10 cwde'd fn9-path result and
/// zeroes the +0x14 byte).
pub const SZ_C9C: u16 = 0x1d;
/// The 0xc8c-vt class (PU025C fn12 ctor — BYTE LAW round 86: "New 0xc8c"
/// = the +0x00 vt word @0x07ba, +2 twin loader patch to ord52:0x0c84
/// @fixup 0x07b8; the class allocs **0x21** (`6a 21` @0x078a); ctor
/// stores +0x1d (far arg), passes (p, 4 words) to the shared ctor).
pub const SZ_C8C: u16 = 0x21;
/// The 0xc7c-vt list-builder class (PU025C fn15 — BYTE LAW round 86: the
/// decomp's "New(0xc7c)" gloss was the +0x00 vt word the body stores
/// @0x0aab, +2 twin loader patch to ord52:0x0c74 @fixup 0x0aa9; the class
/// allocs **0x31** (`6a 31` @0x0a5b + New @0x0a5d); +0x1d = the Init18
/// list member, +0x2d = the dword the builder gates to −1).
pub const SZ_C7C: u16 = 0x31;
/// THE CELL LOADER's block (PU025C fn19 0x0f49: `push 0x2b` + New —
/// BYTE LAW round 84: the decomp's "New(0x1187)" gloss was the +0x00
/// vt-table word the body stores at 0x0f94; the +2 twin word is the
/// loader patch to ord52:0x117f).
pub const SZ_PU_CELL: u16 = 0x2b;
/// The 0x416-vt base block (PU025C fn3 0x0274: `push 0x19` + New —
/// BYTE LAW round 84: the decomp's "New(0x416)" gloss was the +0x00 vt
/// word stored at 0x02a1; the +2 twin is the loader patch to ord52:0x040e).
pub const SZ_PU_BASE: u16 = 0x19;
/// The 0x9af-vt sprite block (PV025C fn3 0x0274: `push 0x1b` + New —
/// BYTE LAW round 84: the decomp's "New(0x9af)" gloss was the +0x00 vt
/// word stored at 0x02b0; the +2 twin is the loader patch to ord53:0x09a7).
pub const SZ_PV_BASE: u16 = 0x1b;
/// The 0x94f sprite class (PV025C fn7 header: `Ord53Vt2 0x0500
/// (ord53:0x0947); 0x94f vt`).
pub const SZ_94F: u16 = 0x94f;
/// The 0x8ef sprite class (PV025C fn11 header: `ctor (ord53:0x08e7; 0x8ef
/// vt)`).
pub const SZ_8EF: u16 = 0x8ef;
/// The 0x8df-vt buffer class (PV025C fn15 THE BUFFER CTOR — BYTE LAW
/// round 86: the class allocs **0x4b** (`6a 4b` @0x0764 + New @0x0766);
/// the 0x8df gloss is the +0x00 vt word @0x07a2, +2 twin loader patch to
/// ord53:0x08d7 @fixup 0x07a0 (the [0x08d7,0x0a00) run); +0x19 = the tail
/// member (concat34 seg34:0x0e42 @fixup 0x07b5 / xfer34 seg34:0x10a6
/// @fixup 0x07da ride it), the ord1:0x47c9 fill @fixup 0x07f5 runs cx =
/// 0x22 from +0x29, result dword → +0x10).
pub const SZ_8DF: u16 = 0x4b;
/// The 0x57 record (PV025C fn20 0x0c2c: `push 0x57` + New — the
/// MarkersA `actor::SZ_BUF57` law, re-decoded here round 84; the decomp's
/// "New(0x54)" gloss read the +0x54 FIELD offset, not the size; the +0x00
/// vt word is 0x167e raw with the +2 twin loader-patched to ord53:0x1676).
pub const SZ_BUF57: u16 = 0x57;
/// The object quartet (PU025C fns 27/30/33/36 — BYTE LAW round 86: the
/// header's "New 0x1a1d/0x1a0d/0x19f5/0x19ed" glosses are the class vt
/// stamps, not sizes). TRUE ALLOC SIZES: fn27 **0x19** (`6a 19` @0x1404,
/// vt word 0x1a1d @0x1440, twin loader patch → seg52:0x1a15 @fixup
/// 0x143e, +0x14 byte = 1), fn30 **0x19** (`6a 19` @0x14ff, vt 0x1a0d
/// @0x153b, twin → seg52:0x1a05 @fixup 0x1539), fn33 **0x25** (`6a 25`
/// @0x15f2, vt word **0x19fd** @0x1629 — the decomp glossed the +2 TWIN
/// target seg52:0x19f5 @fixup 0x1627, not the word; stores dwords
/// +0x19/+0x1d/+0x21), fn36 **0x19** (`6a 19` @0x190a, vt 0x19ed @0x1946,
/// twin → seg52:0x19e5 @fixup 0x1944). The word = twin+8 law holds for
/// all four. The vt words themselves: fn27 0x1a1d, fn30 0x1a0d, fn33
/// 0x19fd, fn36 0x19ed (`QUARTET_VT`).
pub const QUARTET: [u16; 4] = [0x19, 0x19, 0x25, 0x19];
/// The quartet's +0x00 vt words (round 86 decode — fn33's corrected from
/// the header's 0x19f5 twin gloss to the stored word 0x19fd).
pub const QUARTET_VT: [u16; 4] = [0x1a1d, 0x1a0d, 0x19fd, 0x19ed];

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
/// ord52:0x117f — fn19/fn20's 0x1187-cell vt. BYTE LAW round 84: never
/// called (no span-4 fixup targets it); it is the +2 twin word the fn19
/// init (fixup 0x0f92) and the fn20 dtor re-stamp (fixup 0x1087) patch.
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
    (0x0eeb, "fn31 — THE ERRFILL sibling form (helper 0x0d1c; the `add sp,4` the callers clean)"),
    (0x0f2e, "fn32 — the 0x0cff-helper form cited at OY0D16/PN1094"),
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
    /// ord52:0x0c94/0x0c84/0x0c74/0x117f — the ord52 VT-TABLE datum (the
    /// [`VT_0C94`]/[`VT_0C84`]/[`VT_0C74`]/[`VT_117F`] consts). BYTE LAW
    /// (round 84): NONE of the four is ever far-CALLED — the seg52 fixup
    /// census has no span-4 (far call operand) entry targeting them; the
    /// decomp's `Ord52Vt*` "calls" are the +0x00 vt words the class bodies
    /// store inline (the +2 twin word is the loader patch). The stamps live
    /// in the fn docs; the trait carries no import for them.
    /// ord52:0x1147 `Ord52Set(p)` (PU025C fn19 0x0f79).
    fn ord52_set(&mut self, p: Far);
    /// ord52:0x10cb `Ord52Chk(p)` (PU025C fn19 0x0f9d).
    fn ord52_chk(&mut self, p: Far);
    /// ord52:0x025c `Ord52Ctor3(p, w, farA, d1, d2) -> Far` — THE SHARED
    /// CTOR SITE (far-called by PV025C fns 3/7/11/15 at 0x02a0/0x052c/
    /// 0x065b/0x0792, `add sp,0x14`; cs-near-called by PU025C fn19 at
    /// 0x0f85). BYTE LAW (round 84): five args (`p` far + the callers'
    /// passthrough dwords/far); the callee honors a nonnull `p`
    /// (`cmp dword [bp+6],0; jne 0x0272` — in-place init of the CALLER'S
    /// object) and re-Nets only on the null arm (`push 0x19` @0x0274 — the
    /// decomp's 0x416 gloss was the +0x00 vt word @0x02a1, not the size).
    /// The port render (below) is the band-home null-arm body; the trait
    /// import keeps the mock-visible call shape.
    fn ord52_ctor3(&mut self, p: Far);
    /// ord52:0x13ec `Ord52Init(p)` (PV025C fn25 0x12b9 header — THE WORLD
    /// LINK).
    fn ord52_init(&mut self, p: Far);

    // -- seg53: the sprite-class relays (PV025C declarations) --------------
    /// ord53:0x09a7/0x0947/0x08d7/0x1cbb/0x1676 — the ord53 VT-TABLE datum
    /// ([`VT_09A7`]/[`VT_0947`]/[`VT_08D7`]/[`VT_1CBB`]). BYTE LAW
    /// (round 84): NONE is ever far-CALLED (the seg53 fixup census has no
    /// span-4 entry targeting any of them); the decomp's `Ord53Vt*`/`Ord53Relay`
    /// "calls" are the +0x00/+0x18 vt words the class bodies store inline —
    /// e.g. fn20/fn21's `Ord53Relay x2` are the raw 0x167e/0x16da stores
    /// whose +2/+0x1a twin words are loader patches to ord53:0x1676
    /// (0x0c60/0x0c6e/0x0cdb/0x0ce9/0x14a2/0x14b0, all span-2 imm patches).
    /// The stamps live in the fn docs; the trait carries no import for them.
    /// ord53:0x13f7 `() -> WORD` — the argless relay (BYTE LAW round 84:
    /// PV025C fn20 calls it at 0x0c40 with NO pushes, `add sp` absent; the
    /// returned ax feeds the Ord21Find third arg through `cwde`).
    fn ord53_relay13f7(&mut self) -> u16;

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
    /// seg24:0x0ec1 `Ord24Node(lst, idx)` — the node fetch (BYTE LAW
    /// round 86: PU025C fn15 calls it TWICE — 0x0a85 the guarded
    /// ctor-arg fetch (only when *(list+4) > 0) and 0x0ad8 the loop
    /// fetch (idx = si); 0x0a5d is the New call, not this import).
    fn ord24_node(&mut self, lst: Far, idx: i32) -> Far;
    /// seg18:0x0315 `Init18(buf)` — `ListNew2` (PU025C fn15 0x0aba; buf
    /// = p+0x1d, round 86 decode).
    fn init18(&mut self, buf: Far);
    /// seg18:0x0039 `Cmp18(buf, mode)` — `Release2` (PU025C fn16b 0x0b6e
    /// header — the 0xc7c dtor).
    fn cmp18(&mut self, buf: Far, mode: u16);
    /// seg5:0x095b `Ord5Set(a, b)` — `OrdPut` (PU025C fn15 0x0af6; b =
    /// p+0x1d, round 86 decode).
    fn ord5_set(&mut self, a: Far, b: Far);

    // -- seg34: the string family (the two TUs' shared declarations) -------
    /// seg34 concat (fixup census, round 86: PU025C fn19 0x0fa7; PV025C
    /// fn15 0x07b5, fn23 0x0eec/0x0f5d, fn27 0x14c6, fn36 0x1a5a — the C
    /// declares one `Concat34(b, s)` for all).
    fn concat34(&mut self, b: Far, s: i32);
    /// seg34:0x0fa8 `Assign34(b, s)` (PV025C fn20 0x0c6c; fn21/fn23
    /// headers).
    fn assign34(&mut self, b: Far, s: i32);
    /// seg34:0x1486 `Assign34b(b, s)` (PV025C fn23 0x0ee2 header — THE
    /// STRING BUILDER).
    fn assign34b(&mut self, b: Far, s: i32);
    /// seg34:0x0f3c `Cmp34(b, mode)` — ONE SHARED CALLEE (BYTE LAW
    /// round 84: the seg53 fixup census carries 21 span-4 sites to
    /// 0x0f3c and seg52 another 14 — the dominant string import of both
    /// TUs; fn19's site @0x103b passes (ss-local buffer, mode 2), fn20's
    /// dtor @0x109b (p+0x19, 2), PV fn21's dtor @0x0cfe (p+0x44, 2)).
    fn cmp34(&mut self, b: Far, m: u16);
    /// seg34:0x10a6 `Xfer34(b, s)` — one extern across both TUs (fn19
    /// 0x0fde: (p+0x19, far arg); fn36 0x1ab3/0x1ae9).
    fn xfer34(&mut self, b: Far, s: i32);
    /// ord34:0x11fd `Ord34Mid(p)` (PV025C fn23 — the ONLY caller, span-4
    /// fixup @0x0fb7). BYTE LAW round 84: fn38's cited 0x1790 twin is a
    /// DISTINCT extern (single span-4 fixup @0x1be4, fn38 only; neither
    /// offset appears in seg52) — not a shared extern; the port renders
    /// fn38 header-only, so only this method exists.
    fn ord34_mid(&mut self, p: Far);
    /// ord34:0x1a28 `Ord34Tail(p)` (PV025C fn24 0x1125 header — THE
    /// LITERAL CTOR).
    fn ord34_tail(&mut self, p: Far);
    /// seg34:0x043f `Ord34Get43f(cell, src) -> WORD` — ord54 fn24's
    /// forward (BYTE LAW round 84: THE GET @ord54:0x0c9d ends in one far
    /// call `seg34:0x043f(this+0x72, *(arg2+8..0xc))`, `add sp,8`, and
    /// RETURNS its dx:ax — the decomp's 0 sentinel was a mis-read; the
    /// "[0x0ccf,0x0d00) table run" is CODE, not data).
    fn ord34_get043f(&mut self, cell: FarPtr, src: FarPtr) -> u16;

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
    /// ord21:0x1884 `Ord21Find(p, 9, relayWord)` (PV025C fn20 0x0c51 —
    /// BYTE LAW round 84: three args, `add sp,0xa` — the dword 9 literal,
    /// then the `cwde`-sign-extended ord53:0x13f7 result; fn27 header).
    fn ord21_find(&mut self, p: Far, nine: u16, relay_word: i32);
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
    /// ord42:0x3df9 `Ord42Put(p)` (PV025C fn36 0x1a7e — THE CELL WRITER;
    /// round 86 decode: the arg is the [0x4f52]:[0x4f50] world pair, and
    /// [bp+6] is never read in the body).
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
/// SITE, five args `(p, a2, farA, d1, d2)` (BYTE LAW round 84):
/// `p == 0 → p = New(0x19)` (0x0274 `push 0x19` — the decomp's 0x416
/// gloss was the +0x00 vt word, not the size); `Ord29Init(p)` (0x0290,
/// ord29:0x18d0); the field sweep — +2 = 0 (0x029b), +0 = 0x416 vt word
/// (0x02a1, the run [0x040e,0x0466); the +2 twin is the loader patch to
/// ord52:0x040e @fixup 0x029f), +0x15 = a2 dword (0x02a9), +4 = d1
/// (0x02b5), +8 = d2 (0x02b9), +0x14 byte = 0 (0x02cd), +0xc = farA
/// (0x02d5); then CONDITIONAL: `[+0xc] != 0 → +0x10 = Ord51Clear([+0xc])`
/// (0x02f4, ord51:0x1dfe — the far result dx:ax) else `+0x10 = 3`
/// (0x030c); gInstCount++ (0x0315); returns p. The port renders the
/// null-arm body (its handle-only Machine carries no fields); the
/// Ord51Clear call proceeds unconditionally in the render, as in the C's
/// non-null-arm shape.
pub fn ord52_ctor3<H: RollSys>(m: &mut Machine<H>) -> Far {
    let p = m.sys.new1(SZ_PU_BASE); // 0x0274 push 0x19 + New
    m.sys.ord29_init(p); // 0x0290 ord29:0x18d0
    m.sys.ord51_clear(p); // 0x02f4 ord51:0x1dfe — C-side: only when [+0xc] != 0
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

/// PU025C fn15 `Ord52Build15` @ 0x0a41 [0x0a41,0x0b5a) — THE LIST BUILDER
/// (BYTE LAW round 86, full body decode): null handle → New(**0x31**,
/// `6a 31` @0x0a5b + New @0x0a5d — the decomp's "New(0xc7c)" gloss was the
/// +0x00 vt word @0x0aab); the guarded `Ord24Node(list, 0L)` fetch
/// (0x0a85, only when *(list+4) > 0) feeds the SHARED CTOR's dword arg
/// (0x0a9b `push cs; call 0x025c` on p — the ctor honors a nonnull p,
/// round 84); the vt stamp [p+2] = loader patch to ord52:0x0c74 (fixup
/// 0x0aa9), [p+0] = 0xc7c raw (0x0aa5/0x0aab); `Init18(p+0x1d)` (0x0aba,
/// seg18:0x0315); then the `for (si = 0; si < *(list+4); si++)` loop —
/// `Ord24Node(list, si)` (0x0ad8) → `Ord5Set(n, p+0x1d)` (0x0af6);
/// [p+0x2d] = d (0x0b14), gated to −1 (0x0b3d) when count > 1 && d > 0
/// && d != 0x12. THE THREADING LAW: the loop-fetched node is the handle
/// `Ord5Set` writes — the builder's return is the 0x31 object, not the
/// node. The 0xc7c dtor (fn16b) releases through `Cmp18` (ord18:0x0039).
pub fn ord52_build15<H: RollSys>(m: &mut Machine<H>, _p: Far, _list: Far, _d: i32) -> Far {
    let p = m.sys.new1(SZ_C7C); // 0x0a5d New — `push 0x31` @0x0a5b
    m.sys.ord24_node(_list, 0); // 0x0a85 — the guarded fetch; result → the ctor dword arg
    m.sys.ord52_ctor3(p); // 0x0a9b push cs; call 0x025c — the in-place init
    // 0x0aa5/0x0aab: the vt stamp — [p+2] = ord52:0x0c74 (fixup 0x0aa9),
    // [p+0] = 0xc7c raw (Machine keeps no fields).
    m.sys.init18(p); // 0x0aba seg18:0x0315 (buf = p+0x1d)
    let n = m.sys.ord24_node(_list, 0); // 0x0ad8 — the loop fetch, idx = si (first si = 0)
    m.sys.ord5_set(n, p); // 0x0af6 seg5:0x095b (b = p+0x1d)
    // 0x0b14: [p+0x2d] = d; the −1 gate (0x0b3d) — Machine keeps no fields.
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
/// (BYTE LAW round 84): trio registration FIRST (0x0f38 — lcall
/// seg55:0x0000, ax patched to ord52:0x0ca4, the EH cell 0x3820 DS init
/// @0x0f1d); `p == 0 → p = New(0x2b)` (0x0f49 `push 0x2b` — the decomp's
/// 0x1187 gloss was the +0x00 vt word @0x0f94); then the cs-near call to
/// THE SHARED CTOR fn3 itself (0x0f85 `push cs; call 0x025c`, five args
/// `(p, si==3, far arg, d, d)`), the SUBCLASS vt stamps (+2 = loader
/// patch to ord52:0x117f @fixup 0x0f92, +0 = 0x1187 raw), the string
/// ladder on the +0x19 tail member: seg34:0x0e42(p+0x19, 0L) @0x0fa6 →
/// +0x29 = si (0x0fb1) → `Ord52Set([+0x29])` (0x0fbc, ord52:0x1147 — the
/// WORD arg, result dword → +0x10) → seg34:0x10a6(p+0x19, far arg)
/// @0x0fde → the +0x29 switch (0x0fe9): `== 1` → +0x14 byte = 1 +
/// `Ord52Chk(p+0x19, p)` (0x1016, ord52:0x10cb), `== 2`/`== 3` → +0x14
/// byte = 0 (0x3 arm then `Cmp34(2, ss-local)` @0x103b, seg34:0x0f3c);
/// gInstCount++ (0x1043); ss:[0x14] = [bp-0x20] (0x104c); returns p.
/// fn20 is the dtor (0x105e: gInstCount−−, the SAME vt re-stamp, the
/// mode-2 cmp34 on p+0x19 @0x109b, the cs-near fn4 call (p, 0L) @0x10ac,
/// flag-bit-1 Delete1 @0x10be). The port renders the call stream on its
/// handle (the C's alloc proceeds on null, as in the C).
pub fn ord52_load19<H: RollSys>(m: &mut Machine<H>, _p: Far) {
    m.sys.trio_reg55(); // 0x0f38 seg55:0x0000 (ax = ord52:0x0ca4)
    let p = m.sys.new1(SZ_PU_CELL); // 0x0f49 push 0x2b + New
    m.sys.concat34(p, 0); // 0x0fa6 seg34:0x0e42 (b = p+0x19 tail, s = 0L)
    m.sys.ord52_set(p); // 0x0fbc ord52:0x1147 — the C passes the [+0x29] word
    m.sys.xfer34(p, 0); // 0x0fde seg34:0x10a6 (b = p+0x19 tail)
    m.sys.ord52_chk(p); // 0x1016 ord52:0x10cb — the C: only on the [+0x29]==1 arm
    m.sys.cmp34(p, 2); // 0x103b seg34:0x0f3c — the C: only on the ==3 arm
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
/// CLASS CTOR on THE SHARED CTOR SITE (BYTE LAW round 84): `p == 0 →
/// p = New(0x1b)` (0x0274 `push 0x1b` — the decomp's 0x9af gloss was the
/// +0x00 vt word @0x02b0, not the size); `Ord52Ctor3(p, 0L, farA, d1,
/// d2)` (0x029f, ord52:0x025c — five args, `add sp,0x14`: the caller's
/// passthrough `[bp+0xa..0x16)`, the base init runs IN PLACE on p); the
/// field sweep — +2 = 0 (0x02aa), +0 = 0x9af vt word (0x02b0; the +2
/// twin is the loader patch to ord53:0x09a7 @fixup 0x02ae), +0x19 word =
/// d3 low word ([bp+0x16], 0x02bb), +0x10 dword = the seg53:0x047c
/// near-call result (0x02c8 `push [+0x19]; push cs; call` — argless
/// helper), +0x14 byte = 0 (0x02db); gInstCount++ (0x02e0); returns p.
/// The port renders the null-arm body; the vt stamp is the C's INLINE
/// store (no import — see the [`RollSys`] seg53 datum note).
pub fn ord53_ctor3<H: RollSys>(m: &mut Machine<H>) -> Far {
    let p = m.sys.new1(SZ_PV_BASE); // 0x0274 push 0x1b + New
    m.sys.ord52_ctor3(p); // 0x029f ord52:0x025c — THE SHARED CTOR SITE
    // 0x02aa-0x02db: +2 patched twin, +0 = 0x9af vt store, +0x19 = d3w,
    // +0x10 = the 0x047c helper result, +0x14 = 0 — the Machine carries
    // no object fields; the store law lives in this doc.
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

/// PV025C fn20 `Ord53Ctor20` @ 0x0c14 [0x0c14,0x0cb2) — THE 0x57 RECORD
/// CTOR (BYTE LAW round 84): `p == 0 → p = New(0x57)` (0x0c2c `push
/// 0x57` — the MarkersA [`SZ_BUF57`] law; the decomp's 0x54 gloss read
/// the +0x54 FIELD offset); `ord53:0x13f7()` @0x0c40 — the ARYLESS
/// relay (no pushes; the decomp labeled the site `Ord53Relay`);
/// `Ord21Find(p, 9, (i32)(i16)ax)` @0x0c51 (ord21:0x1884, `add sp,0xa`);
/// the vt-pair stamps — +2 = loader patch to ord53:0x1676 (@0x0c60),
/// +0 = 0x167e raw (@0x0c62), +0x1a = patched 0x1676 (@0x0c6e), +0x18 =
/// 0x16da raw (@0x0c70) — the header's `Ord53Relay x2` sites 0x0c50/
/// 0x0c5c ARE these imm patches, never calls (span-2 only in the fixup
/// census); `Assign34(p+0x44, arg2 far)` @0x0c86 (ord34:0x0fa8); the
/// tail fields — +0x54 word = arg3 ([bp+0xe], 0x0c9e), +0x56 byte =
/// arg4 ([bp+0x10], 0x0c94); gInstCount++ (0x0ca2); returns p. fn21 is
/// the dtor (0x0cb2: gInstCount−−, the SAME four vt stores, the mode-2
/// cmp34 on p+0x44 @0x0cfe, Ord21Rel(p, 0) @0x0d0d, flag-bit-1 Delete1
/// @0x0d21). The port renders the call stream on its handle; the vt
/// store law lives in this doc.
pub fn ord53_ctor20<H: RollSys>(m: &mut Machine<H>) -> Far {
    let p = m.sys.new1(SZ_BUF57); // 0x0c2c push 0x57 + New
    let relay_word = m.sys.ord53_relay13f7(); // 0x0c40 ord53:0x13f7 (argless)
    m.sys.ord21_find(p, 9, i32::from(relay_word as i16)); // 0x0c51 ord21:0x1884
    // 0x0c5c-0x0c70: the vt-pair stores (+0 = 0x167e raw, +2/+0x1a =
    // patched 0x1676, +0x18 = 0x16da raw) — imm patches, not calls.
    m.sys.assign34(p, 0); // 0x0c86 ord34:0x0fa8 (b = p+0x44, s = arg2)
    // 0x0c8e-0x0c9e: +0x54 word = arg3, +0x56 byte = arg4.
    p
}

/// PV025C fn36 `Ord53Cell36` @ 0x1a2e [0x1a2e,0x1b08) — THE CELL WRITER
/// (BYTE LAW round 86, full body decode): trio registration (0x1a47,
/// cell 0x3cfc — THE SHARED CELL with the ord54 TUs); local [bp−0x24] = 6
/// (0x1a4c); `Concat34(0L, ss:[bp−0x12] buf)` @0x1a59 (fixup 0x1a5a,
/// seg34:0x0e42); then the switch on `[[0x4f4c]]+0x14` (0x1a61-0x1a73):
/// `== 2` → `Ord42Put([0x4f52]:[0x4f50])` @0x1a7e (fixup 0x1a7f,
/// ord42:0x3df9 — THE WORLD PAIR, not `this_`; [bp+6] is never read in
/// the body) → result+0x44's [+8..+0xc] → `Xfer34(→ ss buf)` @0x1ab2
/// (fixup 0x1ab3); `== 1` → the [0x2c8e]:[0x2c8c] singleton +0x1c cell's
/// [+8..+0xc] → `Xfer34` @0x1ae8 (fixup 0x1ae9), si = [bx+0x2c];
/// default → si/2 → [bp−0x36]. BYTE LAW (round 77, re-verified round 86):
/// the fn36 header's trailing "[0x2c8c]/[0x2c8e] singleton dword stores"
/// claim is a decomp mis-summary — the byte span contains only READS of
/// the pair (0x1ac8/0x1acb/0x1af0); the pair's writers are seg47's
/// selector ctor/dtor (see [`DG_2C8C`]). The 0x24..0x3a offsets are the
/// fn36 header's write map.
pub fn ord53_cell36<H: RollSys>(m: &mut Machine<H>, _this_: Far) {
    m.sys.trio_reg55(); // 0x1a47 cell 0x3cfc — the shared cell
    m.sys.concat34(0, 0); // 0x1a59 seg34:0x0e42 (b = 0L, s = ss:[bp−0x12] buf)
    m.sys.ord42_put(m.world_pair.0); // 0x1a7e ord42:0x3df9 — the [0x4f50] world pair (== 2 arm)
    m.sys.xfer34(0, 0); // 0x1ab2 seg34:0x10a6 (== 2 arm: result+0x44's [+8..+0xc] → ss buf)
    m.sys.xfer34(0, 0); // 0x1ae8 seg34:0x10a6 (== 1 arm: [0x2c8c]+0x1c cell → ss buf)
}

// ---------------------------------------------------------------------------
// PW025C — gid 0x11a8, ord 54. THE ERROR/THROW SUPPORT: the rendered
// bodies are the census decomp stubs (comment-only); the fns are the
// helpers every ord46-50 throw path cites.
// ---------------------------------------------------------------------------

/// PW025C fn3 `Ord54Engine3` @ 0x025c [0x025c,0x05c3) — THE ERROR
/// ENGINE (BYTE LAW round 84): `p == 0 → p = New(0xaf)` (0x027d);
/// the 8-word seg48:0x1c38 call (0x02a8: `(p, farA, farB, farC)`); the
/// vt stamps (+2 = loader patch to ord54:0x0ccf @fixup 0x02b7, +0 =
/// 0xcd7 raw @0x02b9); SIX string members at +0x18/+0x27/+0x36/+0x45/
/// +0x54/+0x63 (0xf stride, all `seg12:0x1c58` inits @0x02d0-0x035d —
/// the decomp's "0x1e..0x5a sweep" mis-pinned the offsets); the msgsend
/// ladder over members +0x27..+0x63 (five `[0x4f0c]` APIVTBL slot +0x34
/// calls with the 0x3be-0x3c2 literal tags, each followed by the +0xe
/// terminator clear @0x0417-0x04d7); the 0x38-byte message struct at
/// [bp-0x38] (the {0,0,0, 0xffff×3, 0, 9, …, 0xffff, 1, 0xffff, 1, 0}
/// init @0x04dc-0x052c) through the two `[0x4f0c]` slot +0x138 calls
/// (0x053e/0x053a-region, args incl. ds:0x3cfc) with the struct mutation
/// between them (−0x2a = 0xe, −0x26 = 0x16, −0x24 = 1, −0x20 |= 0x10,
/// −0x38/−0x36/−0x34 = 0xd900/0xe700/0x4100 — the message cells); the
/// `0f 84 1a 03` branch anchor @0x0290 byte-verbatim. The decomp body
/// is comment-only; the port stays the stub.
pub fn ord54_engine3(_this_: Far) {}

/// PW025C fn30 `Ord54Fill30` @ 0x0ea8 [0x0ea8,0x0eeb) — the FIRST of the
/// THREE SIBLING FORMS (BYTE LAW round 84): `p == 0 → p = New(1)`
/// (0x0ec0 `push 1`), then the cs-near helper call `seg54:0x0cff(p)`
/// (0x0edb `push p; push cs; call`), return p. fn31 @0x0eeb [0x0eeb,
/// 0x0f2e) — THE ERRFILL the throw paths cite (`ord54:0x0eeb`): the
/// SAME shape with the helper at 0x0d1c (0x0f1e). fn32 @0x0f2e
/// [0x0f2e,0x0f71): the same shape again with the 0x0cff helper
/// (0x0f61) — the decomp's "7-arg WORD compose into the object's
/// 0x24..0x3a band" was the CALLERS' 13-word frames, not these bodies
/// (the compose twin claim carries no bytes here).
pub fn ord54_fill30(_err: Far, _a: i32, _b: i32, _c: i32, _d: u16, _e: i32, _f: i32) {}

/// PW025C fn24 `Ord54Get24` @ 0x0c9d [0x0c9d,0x0ccf) — THE GET cited at
/// PQ0E6E/PO1D87 (`ord54:0x0c9d`). BYTE LAW round 84: `les bx,[bp+0xa]`
/// then the single far call `seg34:0x043f(this+0x72, *(arg2+8..0xc))`
/// (0x0cc3, `add sp,8`) whose dx:ax IS the return — the decomp's 0
/// sentinel was a mis-read; the "[0x0ccf,0x0d00) 49-B table run" is the
/// NEXT TU'S CODE (the fn30/fn32 helpers' segment-8 DS init sits at
/// 0x0ccf), not data.
pub fn ord54_get24<H: RollSys>(m: &mut Machine<H>, this_: Far, arg2: FarPtr) -> u16 {
    // the C: `mov ax,[bp+6]; add ax,0x72` — the +0x72 cell offset on the
    // handle's offset word (the port's handles are opaque; the render
    // names the forward).
    let cell = FarPtr(this_.wrapping_add(u32::from(0x72u16)));
    m.sys.ord34_get043f(cell, arg2)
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
/// THE EhRegister ENTRY (BYTE LAW round 84, full record decode):
/// `es = ax; dx = bx; cx = bp; bx = es:[bx+4]+cx` (0x0000-0x000a); the
/// registration record the builder fills — ss:[bx+6] = dx, ss:[bx+8] =
/// ax (0x000c/0x0010), ss:[bx+0xa] = sp+4 (0x0014), then lcall
/// seg1:0x0113 (fixup 0x001e) → ss:[bx+0xe] = ax (0x0022), ss:[bx+0x10]
/// = si (0x0026), +2 = 0xffff (0x002a), +4 = the import-patched word
/// (fixup 0x002e), +0xc = the UNWIND entry (the loader patch to
/// seg55:0x2839 — fn48, fixup 0x0034), +0x12 = 0 (0x003c), +0x1a/+0x1c
/// = ss:[0x10]/ss:[0x12] (0x0042/0x004a); the CHAIN PUSH (not a walk):
/// ss:[bx] = ss:[0x14]; ss:[0x14] = bx (0x0052-0x0059); retf (ax = the
/// PREVIOUS chain root, dx = the entry dx). The decomp's NULL-record
/// return was a mis-read of the frameless body.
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
/// 0x18c9) 945 B — THE THROW, header map BYTE-CONFIRMED (round 84 fixup
/// census): the fn25/fn28 addresses ride as IMM PATCHES at fn32's head
/// (0x1522 → seg55:0x0994, 0x1525 → seg55:0x14fa; again @0x1752) and the
/// TEN ord1:0x14db memory calls sit at 0x153a/0x1550/0x156b/0x159a/
/// 0x15bc/0x15fc/0x1615/0x1691/0x16b4/0x186b.
pub fn throw55_public(_err: Far, _id: i32) {}

/// PS0000 fn36 `EhCatch55` @ 0x1adf [0x1adf,0x1ebe) 991 B — THE CATCH:
/// the push-all entry (`50-57 1e 06 8b ec 81 ec` = push ax..di; push ds;
/// push es; mov bp,sp; sub sp,n), the ord1:0x0e00 ×2 frame restore. The
/// type-match walker is fn44 [0x2296,0x2540) 682 B and THE UNWIND is fn48
/// [0x2839,0x2bf7) 958 B — header map BYTE-CONFIRMED (round 84 fixup
/// census): fn48's FIVE ord1:0x14db calls sit at 0x2895/0x28b5/0x2968/
/// 0x297d/0x299a, and fn0's registration record binds +0xc to exactly
/// this fn (the EhRegister loader patch → seg55:0x2839) — the
/// destructor-chain walker consuming the ss:[0x14] ladder's records.
pub fn eh_catch55() {}
