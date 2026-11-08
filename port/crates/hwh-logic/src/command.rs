//! law: the src2 COMMAND band (wave 3 lane CmdBand) — MAIN16 gid 0x1188,
//! export ord 50: THE WORLD-HANDLE object and its ~35 literal-sibling
//! command handlers, ported function-for-function from `src2/app/*.CPP`:
//!
//! * `PP0334` (ord 50 @ 0x0334): the world ctor (fn3, TRUE 914 B +
//!   continuation), the world dtor (fn4, 652 B — the seven ehRelease/
//!   `gInstCount` pairs), the field setters (fn5/fn6) and `cmd7` —
//!   THE COMMAND FARM PROTOTYPE the ~31 siblings clone;
//! * `PQ0E6E` (ord 50 @ 0x0e6e): THE COMMAND FARM — fn8..fn39, the 31
//!   literal per-fn handler bodies (the R2 cmpwin4 collapse pass: "the
//!   census keeps 133-263 B siblings, so the render must keep 31
//!   distinct bodies"), the top relays and the flag/cs selects;
//! * `PO1D87` (ord 50 @ 0x1d87): the SEGMENT TAIL — the field-reset fn
//!   (fn40 = 0x1d87, twin rendering of PQ's fn34), the 46-B relay pair
//!   (fn41/fn42 = 0x1e3a/0x1e68), relay43 (0x1e96, header-only), and
//!   fn44 [0x21d4,0x2356) TRUE 386 B — THE MEGA-RELAY; the RUN
//!   [0x2356,0x23a8) 82 B fx29 is the dispatch-residue table: 41 words
//!   = the ordinals 4..44, exactly the 41 fns this module ports.
//!
//! Round 66: the 0x100 [`World`] flat store (with `FieldAddr`, the
//! WORD-halves `lo`/`hi` splits and the dispatched-slot accessors)
//! ABSORBED into `crate::world` — the src2 world/thing bands' module —
//! and imported back here; the farm bodies ride it unchanged.
//!
//! Every body shares the farm idiom (the PQ0E6E header, verbatim): "ALL
//! bodies re-les this per access (the -Z- form); every cell access is
//! this->[si*2+0x34]; every call result rides += ax." The cell is the
//! per-command tally word; the handlers are the C's literal expansions
//! of the `FARMCHK`/`FARMTAIL` macros — [farm_chk]/[farm_tail] carry the
//! macro, each handler keeps its own body (the RP0667 no-factoring law).
//!
//! Porting law (PLAN.md: port the C, don't redesign):
//! * same decomposition and names (snake_cased from the C `Ord50*`),
//!   same field offsets — the 0x100-byte object is [World]'s flat word
//!   store, so `this->[si*2+0x34]` and `(char far *)this + off` address
//!   arithmetic is carried verbatim (u16 wrap is behavior);
//! * LONG args ride as WORD HALVES at the far-call cell (the owner's
//!   "class-4 law", fn18 header): the handlers split `u32` args into
//!   `(lo, hi)` exactly where the C writes `*(WORD far *)&a` /
//!   `((WORD far *)&a)[1]`;
//! * the foreign bands (seg4/8/10/12/14/16/17/23/29/37/40/42/47/48/49/
//!   51/54/55 + the [0x4f0c] APIV table) are the C's own extern table:
//!   one [CommandSys] trait carrying their names and contracts as the
//!   call sites pin them. No foreign semantics invented here — every
//!   former `[VERIFY]` site in this module is byte-resolved (round 83,
//!   the MAIN16.DLL seg50 NE fixup + prologue-scan decode);
//! * EH cell DGROUP 0x2e8c, the farm head/tail cells (0x2f08..0x35dd)
//!   and the gInstCount cell (ss:[0x10], shared `Tally`) are cited at
//!   every access.
#![allow(dead_code)]

use crate::actor::{Far, FarPtr, Heap, Obj};
use crate::textlist::Tally;
// The 0x100 world object + its address arithmetic ABSORBED into
// `world.rs` (round 66) — the command band rides the imported view.
use crate::world::{hi, lo, world, world_ref, FieldAddr, World, WORLD_VT, WORLD_VT_RESET};

// ---------------------------------------------------------------------------
// Constants (segment stamps, DGROUP cells — each with its src2 cite).
// ---------------------------------------------------------------------------

/// The EH trio cell (all three headers: "EH cell DGROUP 0x2e8c"; the
/// trio registration rides the ctor 0x0348 / dtor 0x07b0 `TrioReg55`).
pub const EH_CELL_2E8C: u16 = 0x2e8c;

/// The mega-relay's string cell (PO1D87 fn44: `Ord29StrCtor((void far *)
/// 0x2e8c)` 0x21ec — the ctor/dtor/str trio rides the same DGROUP cell).
pub const MEGA_STR_CELL: u16 = 0x2e8c;

/// The gInstCount cell (PP0334 `#define gInstCount (*(LONG near *)0x10)`
/// — ss:[0x10], the DGROUP 0x10 cell shared with `textlist`/`roster`).
pub const DG_INSTCOUNT: u16 = 0x10;

/// The APIV table cell (PQ0E6E: "the APIV table ([0x4f0c]) slot views
/// (es:[bx+N] fn ptrs)"; fn9 0x106b / fn20 0x15e8/0x160c deref it).
pub const DG_APIV: u16 = 0x4f0c;

/// The farm head/tail DGROUP cells, per handler (PQ0E6E/PP0334 headers:
/// "every cell access is this->[si*2+0x34]"; the ctor/dtor string cells
/// the `FARMCHK`/`FARMTAIL` arms pass). Each constant names the handler
/// pair it serves (head = the FARMCHK cell, tail = the FARMTAIL cell).
pub const CELL_FARM7: u16 = 0x2f08;
pub const CELL_FARM11_H: u16 = 0x2f6a;
pub const CELL_FARM11_T: u16 = 0x2f97;
pub const CELL_FARM16_H: u16 = 0x2fb4;
pub const CELL_FARM16_T: u16 = 0x2fe1;
pub const CELL_FARM17: u16 = 0x2ffe;
pub const CELL_FARM18_H: u16 = 0x302d;
pub const CELL_FARM18_T: u16 = 0x305a;
pub const CELL_FARM19_H: u16 = 0x3077;
pub const CELL_FARM19_T: u16 = 0x30a4;
pub const CELL_FARM20_GUARD: u16 = 0x30c1;
pub const CELL_FARM20_S1: u16 = 0x310a;
pub const CELL_FARM20_S2: u16 = 0x312a;
pub const CELL_FARM20_T: u16 = 0x313d;
pub const CELL_FARM21_H: u16 = 0x315a;
pub const CELL_FARM21_T: u16 = 0x3187;
pub const CELL_FARM22_H: u16 = 0x31a4;
pub const CELL_FARM22_T: u16 = 0x31d1;
pub const CELL_FARM23_H: u16 = 0x31ee;
pub const CELL_FARM23_T: u16 = 0x321b;
pub const CELL_FARM24_H: u16 = 0x3238;
pub const CELL_FARM24_T: u16 = 0x3265;
pub const CELL_FARM25_H: u16 = 0x3282;
pub const CELL_FARM25_T: u16 = 0x32af;
pub const CELL_FARM26_H: u16 = 0x32cc;
pub const CELL_FARM26_T: u16 = 0x32f9;
pub const CELL_FARM27_H: u16 = 0x3316;
pub const CELL_FARM27_T: u16 = 0x3343;
pub const CELL_FARM29_H: u16 = 0x3360;
pub const CELL_FARM29_T: u16 = 0x338d;
pub const CELL_FARM30_H: u16 = 0x33aa;
pub const CELL_FARM30_T: u16 = 0x33d7;
pub const CELL_FARM31_H: u16 = 0x33f4;
pub const CELL_FARM31_T: u16 = 0x3421;
pub const CELL_FARM32_H: u16 = 0x343e;
pub const CELL_FARM32_T: u16 = 0x346b;
pub const CELL_FARM33_H: u16 = 0x3488;
pub const CELL_FARM33_T: u16 = 0x34b5;
pub const CELL_FARM36_H: u16 = 0x34d2;
pub const CELL_FARM36_T: u16 = 0x34ff;
pub const CELL_FARM37_H: u16 = 0x351c;
pub const CELL_FARM37_T: u16 = 0x3549;
pub const CELL_FARM38_H: u16 = 0x3566;
pub const CELL_FARM38_T: u16 = 0x3593;
pub const CELL_FARM39_H: u16 = 0x35b0;
pub const CELL_FARM39_T: u16 = 0x35dd;
pub const CELL_WATCH9: u16 = 0x2f52;

/// The APIV slot offsets inside the [0x4f0c] table (PQ0E6E `APIVF`:
/// `BYTE p0[0x324]; s324; s328; BYTE p3[0xc]; s338` — far fn ptrs are
/// 4 B, so the struct layout pins s324 @ 0x324, s328 @ 0x328,
/// 0x328+4+0xc = s338 @ 0x338 — the header's "APIV 0x324/0x328/0x338").
pub const APIV_S324: u16 = 0x324;
pub const APIV_S328: u16 = 0x328;
pub const APIV_S338: u16 = 0x338;

/// The export-table (dispatch-residue) RUN address: PO1D87 "RUN
/// [0x2356,0x23a8) 82 B fx29: the dispatch residue table" = 41 words =
/// the ord50 ordinals 4..44 — exactly this module's fn inventory.
pub const DISPATCH_RUN: u16 = 0x2356;

/// The dispatch-residue RUN size (82 B = 0x52 = 41 entry words; PO1D87
/// "RUN [0x2356,0x23a8) 82 B" — 0x23a8-0x2356 = 0x52).
pub const DISPATCH_RUN_SIZE: u16 = 0x52;

// ---------------------------------------------------------------------------
// The 0x100-byte world object (PP0334 fn3 `New(0x100)` 0x034a) ABSORBED
// into `world.rs` (round 66) — the flat store, `FieldAddr`, the
// WORD-halves `lo`/`hi` splits and the dispatched-slot accessors are
// the `world` module's now (the cross-band law: the 0x1188 `World` is
// the C's composite over the 0x1120/0x10f0/0x1180 bands' classes).
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// The CommandSys trait — the C's extern table (foreign bands). Every
// method cites the seg:fn the C calls; contracts are exactly what the
// call sites pin (`add sp,N`, the push laws, the stamp writes). Nothing
// else. `&mut self` everywhere: the foreign bands own their state.
// ---------------------------------------------------------------------------
pub trait CommandSys {
    // -- seg55: EH trio + release; seg1: operator new --------------------
    /// the EH trio registration (cell 0x2e8c): PP0334 ctor 0x0348,
    /// dtor 0x07b0 (`TrioReg55`).
    fn trio_reg55(&mut self);
    /// `New(cb)` (PP0334 0x034a: `p = New(0x100)`) — the modeled heap
    /// allocation the ctor stamps [World] over.
    fn new_obj(&mut self, heap: &mut Heap, cb: u16) -> Far;
    /// `EhRelease55(old)` (ord55:0x030b, PP0334 fn4 0x07b8-0x08d0) —
    /// the refund whose `movzx`'d `ax` the caller adds to gInstCount
    /// (the actor.rs `eh_tally55` law: the add is the call site's).
    fn eh_release55(&mut self, old: Far) -> u16;

    // -- seg48: the field family (swap / clear / base / rel) ------------
    /// `Ord48Swap(p)` (ord48:0x1dad) — the deref form, PQ0E6E fn34's
    /// `O48_1dad(TBL(this_, off))` (the slot VALUE rides).
    fn o48_swap(&mut self, p: Far);
    /// `Ord48Swap((char far *)this_ + off)` (ord48:0x1dad, PO1D87 fn40
    /// 0x1d9b) — the address form (the slot ADDRESS rides; the header
    /// walks `[this+0x18..0x2a]`).
    fn o48_swap_at(&mut self, addr: FieldAddr);
    /// `Ord48SwapW(p, a, b)` (ord48:0x1d80 add sp,6 — fn8 0x0e88 pins
    /// the 3-arg shape; fn5 0x0a2a rides the swap on `v`).
    fn o48_swap_w(&mut self, addr: FieldAddr, a: u16, b: u16);
    /// `Ord48Clear(p)` (ord48:0x1d4a, fn6 0x0b51 — the clear form).
    fn o48_clear(&mut self, addr: FieldAddr);
    /// `Ord48Base(p)` (ord48:0x1c38, ctor 0x035c).
    fn o48_base(&mut self, p: Far);
    /// `Ord48Rel(p)` (ord48:0x1cd0, dtor 0x08e2).
    fn o48_rel(&mut self, p: Far);
    /// **seg48:0x1d29** (fixup @0x0a45, fn5 0x0a3b-0x0a4c; `add sp,8`):
    /// args (v LONG, this far) — the render's "ord48 swap" naming
    /// retires; the fn5 head call is this seg48 fn with the LONG + the
    /// object.
    fn o48_set_base(&mut self, v: u32, this: Far);
    /// The fn5 sub-object arms (0x0a4f-0x0b39, ×7): push v; push the
    /// sub-object far pair; `les bx,es:[slot]; les bx,es:[bx]; lcall
    /// es:[bx+0x20]` — vtable slot 8 of the sub-object; `add sp,8`.
    fn subobj_set_long(&mut self, obj: Far, v: u32);
    /// **seg55:0x30b** (the dtor4-arm fixups @0x07f4/0x0841/0x088e/…;
    /// `add sp,6`): push 0; push the sub-object far pair — the
    /// tally-free helper (the MCD1968-band helper shares the 0x30b
    /// offset in a different segment; round 83 pins seg55 for dtor4).
    fn tally_free55(&mut self, obj: Far) -> u16;
    /// The BCC deleting-dtor wire (the dtor4 arms, 0x080e-0x0821
    /// class): push flag (3); push the object far pair; `les bx,
    /// ptr [bp-x]; les bx, ptr es:[bx]; lcall es:[bx]` — vtable SLOT 0
    /// of the object's vtable.
    fn vtable_delete(&mut self, obj: Far, flag: u16);

    // -- ctor init chain (PP0334 fn3; the rest rides the unrendered
    //    [0x0579,0x06c6) continuation — ord10/12/13/17/23/29/40/47).
    /// `Ord37Init(p)` (ord37:0x0280, 0x0372).
    fn o37_init(&mut self, p: Far);
    /// `Ord4Init(p)` (ord4:0x02f8, 0x0388).
    fn o4_init(&mut self, p: Far);
    /// `Ord16Init(p)` (ord16:0x03bc, 0x039e).
    fn o16_init(&mut self, p: Far);

    // -- seg29: the string cell ops (FARMCHK/FARMTAIL arms) --------------
    /// `Ord29StrDtor(cell)` (ord29:0x1963 add sp,4) — the farm dtor idiom.
    fn o29_strdtor(&mut self, cell: u16);
    /// `Ord29StrCtor(cell)` (ord29:0x1963, PO1D87 fn44 0x21ec — the
    /// ctor arm of the same fn, the cell arg rides DGROUP 0x2e8c).
    fn o29_strctor(&mut self, cell: u16);
    /// `Ord29Str(cell)` (ord29:0x17f3, fn44 0x2278).
    fn o29_str(&mut self, cell: u16);
    /// `Ord29Stamp(cell, v)` (ord29:0x1a98 add sp,6) — the stamp write.
    fn o29_stamp(&mut self, cell: u16, v: u16);
    /// `Ord29Guard(cell)` (ord29:0x1a6d add sp,4, fn20 0x1576).
    fn o29_guard(&mut self, cell: u16);

    // -- seg40: handle queries + tails -----------------------------------
    /// `Ord40Get(h)` (ord40:0x0cad add sp,4, fn7 0x0e15 — the LONG
    /// `[this+8]` form).
    fn o40_get(&mut self, h: FarPtr) -> FarPtr;
    /// `Ord40Get2(TBL(this_, 8))` (ord40:0x0cad, fn9 0x101e / fn11
    /// 0x118b / fn20 0x1589 / fn29 0x1b05 / fn36/37 — the slot form).
    fn o40_get2(&mut self, h: Far) -> FarPtr;
    /// `Ord40Rel(h, i)` (ord40:0x1e2a add sp,8, fn17 0x140c — the
    /// `(LONG)(int)si` sext form).
    fn o40_rel(&mut self, h: Far, i: u32);
    /// `Ord40Tail(TBL(this_, 8))` (ord40:0x1f09 add sp,4, fn8 0x0ff5).
    fn o40_tail(&mut self, h: Far);
    /// `Ord42Sync2(TBL(this_, 8))` (ord42:0x3502 add sp,4, fn8 0x0fe2 —
    /// the `[0x16]==1` sync arm).
    fn o42_sync2(&mut self, h: Far);

    // -- seg12/49: the query chain (fn9/fn20) -----------------------------
    /// `Ord12Q(p)` (ord12:0x07c7 add sp,4).
    fn o12_q(&mut self, p: FarPtr) -> FarPtr;
    /// `Ord49Q(p)` (ord49:0x0ffc add sp,4).
    fn o49_q(&mut self, p: FarPtr) -> FarPtr;

    // -- seg51 probes / seg10 tail ---------------------------------------
    /// `O51_03fc()` (ord51:0x03fc — fn8 0x0e90, fn14 0x1270).
    fn o51_03fc(&mut self);
    /// `O51_041f()` (ord51:0x041f — fn15 0x12b5).
    fn o51_041f(&mut self);
    /// `O10_12cd(b, a)` (ord10:0x12cd add sp,4, fn10 0x1108).
    fn o10_12cd(&mut self, a: u16, b: u16);

    // -- the [0x4f0c] APIV table slots (PQ0E6E `APIVF`) -------------------
    /// slot 0x324: `s324(LONG h, void far *q, WORD v)` (fn20 0x15e8 add
    /// sp,0xa).
    fn apiv_s324(&mut self, h: u32, q: FarPtr, v: u16) -> u16;
    /// slot 0x328: `s328(WORD v, void far *q)` (fn20 0x160c add sp,6).
    fn apiv_s328(&mut self, v: u16, q: FarPtr) -> u16;
    /// slot 0x338: `s338(WORD v, void far *q)` (fn9 0x106b add sp,6).
    fn apiv_s338(&mut self, v: u16, q: FarPtr) -> u16;

    // -- far-field reads through foreign pointers -------------------------
    /// `*(WORD far *)p` — fn9 `r+0x15` 0x1057, fn20 `obj+0x15` 0x15ce.
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16;
    /// `*(LONG far *)p` — fn20 `obj+4` 0x156a, `obj+8` 0x159a.
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32;

    // -- fn8: the 13-slot register sweep (the o16/o37/o4/o29/o47/o54 x2
    //    ladder; every slot call rides `[this+0x14]`, add sp,6) ----------
    fn o16_08b1(&mut self, t: Far, w: u16);
    fn o37_1c81(&mut self, t: Far, w: u16);
    fn o4_2790(&mut self, t: Far, w: u16);
    fn o29_0951(&mut self, t: Far, w: u16);
    fn o47_0a60(&mut self, t: Far, w: u16);
    fn o54_0c38(&mut self, t: Far, w: u16);
    fn o16_08e1(&mut self, t: Far, w: u16);
    fn o37_1ccc(&mut self, t: Far, w: u16);
    fn o4_27c0(&mut self, t: Far, w: u16);
    fn o29_0a51(&mut self, t: Far, w: u16);
    fn o47_0b88(&mut self, t: Far, w: u16);
    fn o54_0c60(&mut self, t: Far, w: u16);

    // -- fn10: the 3-way o17 dispatch (add sp,8; args ride (b, a)) --------
    fn o17_0785(&mut self, t: Far, a: u16, b: u16) -> u16;
    fn o17_08af(&mut self, t: Far, a: u16, b: u16) -> u16;
    fn o17_09d3(&mut self, t: Far, a: u16, b: u16) -> u16;

    // -- the farm handler callees (each: extern name, cite, add-sp) ------
    /// ord37:0x0e42 add sp,0xe (fn7 0x0df4, round 83 byte law): the
    /// push order is SEVEN WORDS — `si`, `[bp+0x10]`, `[bp+0xe]`,
    /// `[bp+0xc]`, `[bp+0xa]`, `this+0x1e`, `this+0x1c` (the sub-object
    /// far pair read from this+0x1c) — `add sp,0xe` = 7 words, callee
    /// pops 0. The "far-return cell rides the remaining 0xe words"
    /// [VERIFY ABI] retires: the wire is exactly the 7 words, no
    /// return cell. The result rides `+= ax` (0x0e05 `add word
    /// es:[bx+0x34], ax`, bx = this + 2*si).
    #[allow(clippy::too_many_arguments)]
    fn o37_cmd7(
        &mut self,
        p: FieldAddr,
        si: u16,
        a: u16,
        b: u16,
        i: u16,
        mode: u16,
        w1e: u16,
        w1c: u16,
    ) -> u16;
    /// ord4:0x1340 add sp,0xa (fn7 0x0e39); the result rides `+= ax`.
    fn o4_cmd7(&mut self, p: FieldAddr) -> u16;
    /// ord37:0x10bd add sp,0xe (fn11 0x116b).
    fn o37_10bd(&mut self, t: Far, a: u16, b: u16, c: u16, d: u16) -> u16;
    /// ord4:0x130d add sp,0xa (fn11 0x11af).
    fn o4_130d(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord37:0x1348 add sp,6 (fn12 0x1206).
    fn o37_1348(&mut self, t: Far, w: u16) -> u16;
    /// ord37:0x13a1 add sp,6 (fn13 0x1241).
    fn o37_13a1(&mut self, t: Far, w: u16) -> u16;
    /// ord37:0x13fa add sp,6 (fn14 0x1286).
    fn o37_13fa(&mut self, t: Far, w: u16) -> u16;
    /// ord37:0x1436 add sp,6 (fn15 0x12cc).
    fn o37_1436(&mut self, t: Far, w: u16) -> u16;
    /// ord37:0x098c add sp,6 (fn16 0x1331).
    fn o37_098c(&mut self, t: Far, w: u16) -> u16;
    /// ord4:0x0daa add sp,6 (fn16 0x1352).
    fn o4_0daa(&mut self, t: Far, w: u16) -> u16;
    /// ord37:0x0d84 add sp,0xa (fn18 0x146b).
    fn o37_0d84(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord4:0x0f2b add sp,0xa (fn18 0x1492).
    fn o4_0f2b(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord4:0x1274 add sp,0xa (fn19 0x151a).
    fn o4_1274(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord29:0x10ec add sp,8 (fn21 0x16a7 — the BYTE arg rides push ax).
    fn o29_10ec(&mut self, t: Far, b: u16, c: u16) -> u16;
    /// ord54:0x0ab9 add sp,8 (fn21 0x16cc).
    fn o54_0ab9(&mut self, t: Far, b: u16, c: u16) -> u16;
    /// ord4:0x196a add sp,8 (fn21 0x16f1).
    fn o4_196a(&mut self, t: Far, b: u16, c: u16) -> u16;
    /// ord37:0x189b add sp,8 (fn22 0x1776).
    fn o37_189b(&mut self, t: Far, a: u16, b: u16) -> u16;
    /// ord37:0x194d add sp,8 (fn23 0x17fb).
    fn o37_194d(&mut self, t: Far, a: u16, b: u16) -> u16;
    /// ord54:0x0a20 add sp,0xa (fn24 0x1883).
    fn o54_0a20(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord37:0x19c6 add sp,0xa (fn25 0x190b).
    fn o37_19c6(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord16:0x063d add sp,0xa (fn26 0x1993).
    fn o16_063d(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord37:0x1254 add sp,0x12 (fn27 0x1a27 — the 18-B cell, the farm's
    /// widest).
    fn o37_1254(&mut self, t: Far, a: u16, b: u16, c: u16, d: u16, e: u16) -> u16;
    /// ord37:0x1058 add sp,0xa (fn28 0x1a82 — the bare lcall, no cell ops).
    fn o37_1058(&mut self, t: Far, a: u16, b: u16, c: u16);
    /// ord37:0x12bd add sp,0xc (fn29 0x1ae5 — the 0xc cell; the C rides
    /// `*(WORD far *)&a` TWICE (0x1ae5: low half in both slots) — the
    /// rendering's law, verbatim).
    fn o37_12bd(&mut self, t: Far, a: u16, b: u16, c: u16, d: u16) -> u16;
    /// ord4:0x166e add sp,8 (fn29 0x1b24).
    fn o4_166e(&mut self, t: Far, a: u16, b: u16) -> u16;
    /// ord37:0x11f1 add sp,0xe (fn30 0x1bb3).
    fn o37_11f1(&mut self, t: Far, a: u16, b: u16, c: u16, d: u16) -> u16;
    /// ord37:0x1194 add sp,0xa (fn31 0x1c3b).
    fn o37_1194(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord37:0x1137 add sp,0xa (fn32 0x1cc3).
    fn o37_1137(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord37:0x1ace add sp,0xe (fn33 0x1d51).
    fn o37_1ace(&mut self, t: Far, a: u16, b: u16, c: u16, d: u16) -> u16;
    /// ord4:0x17bc add sp,0xa (fn36 0x1f7a).
    fn o4_17bc(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord4:0x16b2 add sp,0xa (fn37 0x201f).
    fn o4_16b2(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord37:0x1ebc add sp,0xa (fn38 0x20a7).
    fn o37_1ebc(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord47:0x0f8f add sp,6 (fn38 0x20c8).
    fn o47_0f8f(&mut self, t: Far, w: u16) -> u16;
    /// ord4:0x187e add sp,0xa (fn38 0x20ec).
    fn o4_187e(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord37:0x1f74 add sp,0xa (fn39 0x2118).
    fn o37_1f74(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;
    /// ord4:0x190b add sp,0xa (fn39 0x213d).
    fn o4_190b(&mut self, t: Far, a: u16, b: u16, c: u16) -> u16;

    // -- fn34/fn40: the reset (the slot walk + cell clear) ----------------
    /// ord48:0x1dad add sp,4 (fn34 0x1da3/0x1dc9/0x1ddc/0x1def/0x1e02).
    fn o48_1dad(&mut self, t: Far);
    /// ord37:0x1ba1 add sp,4 (fn34 0x1db6; PO1D87's `Ord37Swap(this_)`
    /// 0x1db9 is the same fn, twin rendering).
    fn o37_1ba1(&mut self, t: Far);
    /// ord54:0x0c0d add sp,4 (fn34 0x1e15; PO1D87's `Ord54Warn` 0x1e17
    /// is the same fn, twin rendering).
    fn o54_0c0d(&mut self, t: Far);
    /// PO1D87 fn40 `Ord37Swap(this_)` (ord37:0x1ba1, 0x1db9) — the
    /// address-form twin of [CommandSys::o37_1ba1].
    fn o37_swap(&mut self, p: FieldAddr);
    /// PO1D87 fn40 `Ord54Warn(this_)` (ord54:0x0c0d, 0x1e17) — the
    /// address-form twin of [CommandSys::o54_0c0d].
    fn o54_warn(&mut self, p: FieldAddr);

    // -- fn35/41/42 relays -------------------------------------------------
    /// ord37:0x1996 add sp,8 (fn35a 0x1e5c; PO1D87's `Ord37Get(p)`
    /// 0x1e4c is the same fn, twin rendering — `relay41`).
    fn o37_1996(&mut self, t: Far, a: u16, b: u16) -> u16;
    /// ord54:0x0c9d add sp,8 (fn35b 0x1e8a; PO1D87's `Ord54Get(p)`
    /// 0x1e7e — `relay42`).
    fn o54_0c9d(&mut self, t: Far, a: u16, b: u16) -> u16;
    /// PO1D87 fn41 `Ord37Get(p)` (ord37:0x1996) — the address-form twin.
    fn o37_get(&mut self, p: FieldAddr) -> u16;
    /// PO1D87 fn42 `Ord54Get(p)` (ord54:0x0c9d) — the address-form twin.
    fn o54_get(&mut self, p: FieldAddr) -> u16;

    // -- fn44: THE MEGA-RELAY (PO1D87; each cite the call offset) ---------
    /// ord37:0x1e0f (fn44 0x21fc).
    fn o37_cmd_mega(&mut self, p: FieldAddr);
    /// ord4:0x177a (fn44 0x2210).
    fn o4_cmd_mega(&mut self, p: FieldAddr);
    /// ord37:0x20b1 (fn44 0x2234).
    fn o37_cmd2(&mut self, p: FieldAddr);
    /// ord4:0x2af1 (fn44 0x2248).
    fn o4_cmd2(&mut self, p: FieldAddr);
    /// ord16:0x0956 (fn44 0x225c).
    fn o16_vt(&mut self, p: FieldAddr);
    /// ord17:0x26f0 (fn44 0x226a).
    fn o17_vt(&mut self, p: FieldAddr);
    /// ord47:0x218a (fn44 0x2286).
    fn o47_big(&mut self, p: FieldAddr);
    /// ord50:0x2300 (fn44 0x2294) — the SELF-band arm: 0x2300 rides
    /// INSIDE fn44's true span [0x21d4,0x2356) (the continuation arm
    /// re-enters; the continuation body is unrendered).
    fn ord50_self(&mut self, p: FieldAddr);
    /// ord54:0x05c3 (fn44 0x22a2).
    fn o54_init(&mut self, p: FieldAddr);
}

// ---------------------------------------------------------------------------
// The farm idioms (PQ0E6E's `FARMCHK`/`FARMTAIL` #defines). The C's
// no-factoring law makes every expansion its own body; these carry the
// MACRO, and each handler below keeps its literal expansion — the same
// shape the R2 cmpwin4 render kept (31 distinct bodies). The
// dispatched-slot accessors (`world`/`world_ref`) ABSORBED into
// `world.rs` (round 66).
// ---------------------------------------------------------------------------

/// `FARMCHK(this_, si, hcell)`: `if (this_[si*2+0x34] != 0) {
/// Ord29StrDtor(hcell); this_[si*2+0x34] = 0; }` — the head arm.
pub fn farm_chk(sys: &mut impl CommandSys, w: &mut World, si: u16, hcell: u16) {
    if w.cell(si) != 0 {
        sys.o29_strdtor(hcell);
        w.set_cell(si, 0);
    }
}

/// `FARMTAIL(this_, si, tcell)`: `if (this_[si*2+0x34] == 0)
/// Ord29StrDtor(tcell);` — the tail arm.
pub fn farm_tail(sys: &mut impl CommandSys, w: &mut World, si: u16, tcell: u16) {
    if w.cell(si) == 0 {
        sys.o29_strdtor(tcell);
    }
}

// ---------------------------------------------------------------------------
// PP0334 — the world ctor/dtor pair + the field setters + the prototype.
// ---------------------------------------------------------------------------

/// PP0334 fn3 `Ord50Ctor3` @ 0x0334 (TRUE 914 B, EH cell 0x2e8c, reg args
/// ax = ord50:0x0000, bx = 0x02be) — round 83 byte law: chk(0x66) (fixup
/// → seg1:0x4106); the EH trio (seg50:0x2be / seg55:0x0 fixups); `cmp
/// dword [bp+6],0` — the C takes a NULL-seeded `this` and **New(0xb4)**
/// (push 0xb4; lcall seg1:0x402a @0x035b; this = dx:ax; the render's
/// `New(0x100)`/WORLD_SIZE retires — the alloc is 0xb4 bytes); the
/// seg48:0x1c38 base (this + 6 zero words, `add sp,0x10`); the vt stamp
/// @0x038b-0x0395: **[this+2] = 0x2378 (the seg50-relative fixup) and
/// [this+0] = 0x2380 (literal)** — the pair {+0: WORLD_VT_RESET,
/// +2: WORLD_VT}; then the init chain. The "[0x0579,0x06c6) sub-ctor
/// continuation" decode (round 83): the chain is the New+ctor ladder —
/// New via seg1:0x402a @0x0579/0x05d8 (**0xea bytes**) /0x062f
/// (**0xaf bytes**), the sub-ctors **seg29:0x25c** (@0x05ae, arg
/// [bp-0x16]), **seg47:0x25c** (@0x0605), **seg54:0x25c** (@0x065d) —
/// the same +0x25c ctor family across three bands; the render's
/// "ord10/12/13/17/23/29/40/47 init chain" naming retires on these
/// bytes (the [VERIFY] continuation row closes).
pub fn ctor3(heap: &mut Heap, sys: &mut impl CommandSys) -> Far {
    sys.trio_reg55(); //                                    0x034c-0x0351 cell 0x2e8c
    let p = sys.new_obj(heap, 0xb4); //                     0x0358-0x0362 New(0xb4)
    heap.put(p, Obj::World(Box::default()));
    sys.o48_base(p); //                                     0x036f-0x0388 seg48:0x1c38 (this + 6 zero words)
    {
        let w = world(heap, p);
        w.set_word(0, WORLD_VT_RESET); // 0x0391 [this+0] = 0x2380 (literal)
        w.set_word(2, WORLD_VT); // 0x038b [this+2] = 0x2378 (the seg50 fixup)
    }
    sys.o37_init(p); //                                     0x0372 ord37:0x0280
    sys.o4_init(p); //                                      0x0388 ord4:0x02f8
    sys.o16_init(p); //                                     0x039e ord16:0x03bc
    p
}

/// PP0334 fn4 `Ord50Dtor4` @ 0x079e (652 B, EH cell 0x2e8c, args 0x0728)
/// — round 83 byte law: chk(0x3a); the EH trio; **`dec dword ss:[0x10]`**
/// @0x07bf (the gInstCount decrement comes FIRST, before the release
/// ladder); `cmp dword [bp+6],0` → the null exit @0x07ca; the vt stamp
/// @0x07d1-0x07db: **[this+2] = 0x2378 (fixup), [this+0] = 0x2380
/// (literal)** — ctor3 stamps the identical pair (the render's "vt
/// reset" asymmetry retires); then the SEVEN release arms @0x07dc-0x0c38,
/// slots +0x18/+0x1c/+0x20/+0x24/+0x28/+0x2c/+0x30, each (round 83
/// decode, NOT `ehRelease55`): obj = dword at this+slot; `cmp dword
/// obj,0` → skip; **seg55:0x30b(0, obj)** (the tally-free helper, `add
/// sp,6`); `movzx eax,ax; add dword ss:[0x10],eax`; **push 3; push obj;
/// les bx,obj; les bx,es:[bx]; lcall es:[bx]** — the vtable SLOT-0
/// delete with flag 3 (the BCC `delete obj` wire); the EH-state words
/// ride [bp-0x30] = {0xe, 6, 0x1e, 0x16, 0x2e, 0x26, 0x3e, 0x36} per
/// arm. Then the field sweep (header-pinned) and the ord48 release
/// 0x0ce2-class. The "[VERIFY slots]" row closes: the slots are pinned
/// AND the arm shape is the tally-free + vtable-delete pair.
pub fn dtor4(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, tally: &mut Tally) {
    sys.trio_reg55(); //                                    0x07b4-0x07ba cell 0x2e8c
    tally.0 -= 1; //                        0x07bf dec dword ss:[0x10]
    {
        let w = world(heap, this);
        w.set_word(0, WORLD_VT_RESET); // 0x07d7 [this+0] = 0x2380
        w.set_word(2, WORLD_VT); // 0x07d1 [this+2] = 0x2378 (the seg50 fixup)
        // 0x07dc-0x0c38: seven (null-guard; seg55:0x30b tally-free;
        // movzx += gInstCount; vtable slot-0 delete with flag 3) arms.
        for slot in [0x18u16, 0x1c, 0x20, 0x24, 0x28, 0x2c, 0x30] {
            let obj = w.tbl(slot);
            if obj != 0 {
                let ax = sys.tally_free55(obj);
                tally.0 += ax as i32; //  movzx eax,ax; add ss:[0x10],eax
                sys.vtable_delete(obj, 3); // push 3; lcall es:[bx] (slot 0)
            }
        }
    }
    sys.o48_rel(this); //                                   0x0ce2-class ord48:0x1cd0
}

/// PP0334 fn5 `Ord50Set10` @ 0x0a2a (295 B) — round 83 byte law (the
/// render's "field store / ord48:0x1d80 swap" law RETIRES — the bytes
/// are a broadcast): args (this far @[bp+6], v LONG @[bp+0xa]) — NO
/// index param; (1) 0x0a3b-0x0a4c: **seg48:0x1d29(v, this)** (`add
/// sp,8`, the caller pops); (2) SEVEN arms @0x0a4f-0x0b39 over the
/// +0x18/+0x1c/+0x20/+0x24/+0x28/+0x2c/+0x30 sub-object dwords: push
/// v; push the sub-object far pair; `les bx,es:[slot]; les bx,es:[bx];
/// lcall es:[bx+0x20]` — the sub-object's **vtable slot 8** setter
/// with the LONG; `add sp,8`; (3) the tail 0x0b3d-0x0b4a: `push 0;
/// push this; push cs; call 0x0c38` = **cmd7(this, 0)**, `add sp,6`.
/// The "[VERIFY: the swapW b-half word]" row closes on these bytes.
pub fn set10(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, v: u32) {
    sys.o48_set_base(v, this); // 0x0a3b-0x0a4c seg48:0x1d29
    // 0x0a4f-0x0b39: the seven vtable slot-8 arms.
    let w = world(heap, this);
    for slot in [0x18u16, 0x1c, 0x20, 0x24, 0x28, 0x2c, 0x30] {
        sys.subobj_set_long(w.tbl(slot), v); // lcall es:[bx+0x20]
    }
    cmd7(heap, sys, this, 0, 0, 0, 0); // 0x0b3d-0x0b4a (push 0; push cs; call 0x0c38 = cmd7(this, 0))
}

/// PP0334 fn6 `Ord50Clear10` @ 0x0b51 (231 B): the same slots via
/// ord48:0x1d4a, the clear form.
pub fn clear10(sys: &mut impl CommandSys, this: Far, i: u16) {
    sys.o48_clear(FieldAddr::of(this).add(i.wrapping_mul(2))); //  0x0b51 ord48:0x1d4a
}

/// PP0334 fn7 `Ord50Cmd7` @ 0x0c38 (356 B) — THE COMMAND FARM PROTOTYPE:
/// "the ~35 handler siblings 0x0d9c..0x1d87 are THIS body with one cell +
/// two call-slot variances each" (the RP0667 law). The cell head arm, the
/// seven-word prototype call, the `+= ax` ride, the handle requery and
/// pair test — round 83: the requery lcall (0x0e09-0x0e19, args
/// this+8/+0xa) returns dx:ax and 0x0e1c/0x0e21 test it against the
/// REQUEST pair: `cmp dx,[bp+0xc]; jne` / `cmp ax,[bp+0xa]; jne` — the
/// "[VERIFY pair-cmp shape]" closes (the returned handle must equal the
/// (b, a) request; match → the 0x0e26 arm — 5 words: si, [bp+0x10],
/// [bp+0xe], this+0x22/0x20, `add sp,0xa` — else the 0x0e5d tail), the
/// `+= ax` rides at 0x0e05/0x0e49, and the tail dtor 0x0e53.
pub fn cmd7(
    heap: &mut Heap,
    sys: &mut impl CommandSys,
    this: Far,
    a: u16,
    b: u16,
    i: u16,
    mode: u16,
) {
    let si = mode; //                                                   0x0dae
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM7); //                            0x0dc5/0x0dd6
        w.add_cell(
            si,
            sys.o37_cmd7(FieldAddr::of(this), si, a, b, i, mode, w.word(0x1e), w.word(0x1c)),
        ); //                                                           0x0df5 + 0x0e05 += ax
        let h = w.h();
        if sys.o40_get(h).is_null() {
            // 0x0e15 Ord40Get([this+8]); 0x0e1c/0x0e21 the pair cmp shape
            w.add_cell(si, sys.o4_cmd7(FieldAddr::of(this))); //       0x0e39 += ax
        }
    }
    sys.o29_strdtor(CELL_FARM7); //                                     0x0e53 tail
}

// ---------------------------------------------------------------------------
// PQ0E6E — THE COMMAND FARM: fn8..fn39 (one fn per handler; the shared
// arg-decode is the `lo`/`hi` WORD-halves law cited at every call site).
// ---------------------------------------------------------------------------

/// fn8 @ 0x0e6e (403 B): the 13-slot register sweep — the o48:1d80 head,
/// the o16/o37/o4/o29/o47/o54 slot ladder ×2 (every slot call rides
/// `[this+0x14]`), the `[0x16]==1` sync, the o40:1f09 tail.
pub fn register8(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u16, b: u16) {
    sys.o48_swap_w(FieldAddr::of(this).add(8), a, b); //                0x0e88 add sp,6
    sys.o51_03fc(); //                                                   0x0e90
    {
        let w = world(heap, this);
        let s = w.w14();
        sys.o16_08b1(w.tbl(0x18), s); //                                 0x0ea7
        sys.o37_1c81(w.tbl(0x1c), s); //                                 0x0ec1
        sys.o4_2790(w.tbl(0x20), s); //                                  0x0edb
        sys.o29_0951(w.tbl(0x28), s); //                                 0x0ef5
        sys.o47_0a60(w.tbl(0x2c), s); //                                 0x0f0f
        sys.o54_0c38(w.tbl(0x30), s); //                                 0x0f29
        sys.o16_08e1(w.tbl(0x18), s); //                                 0x0f43
        sys.o37_1ccc(w.tbl(0x1c), s); //                                 0x0f5d
        sys.o4_27c0(w.tbl(0x20), s); //                                  0x0f77
        sys.o29_0a51(w.tbl(0x28), s); //                                 0x0f91
        sys.o47_0b88(w.tbl(0x2c), s); //                                 0x0fab
        sys.o54_0c60(w.tbl(0x30), s); //                                 0x0fc5
        if w.sync() == 1 {
            sys.o42_sync2(w.tbl(8)); //                                  0x0fe2
        }
        sys.o40_tail(w.tbl(8)); //                                       0x0ff5
    }
}

/// fn9 @ 0x1001 (139 B): the Ord40Get/Ord12/Ord49 chain + APIV 0x338 +
/// the 0x2f52 stamp. The locals ([bp-8]/[-0xc]/[-0x10]/[-0x12]/[-4]) ride
/// the call chain — the C's SSA, carried as the lets.
pub fn watch9(heap: &mut Heap, sys: &mut impl CommandSys, this: Far) {
    let r = {
        let wd = world_ref(heap, this);
        sys.o40_get2(wd.tbl(8)) //                                       0x101e
    };
    let q = sys.o12_q(r); //                                             0x1032
    let w_ = sys.o49_q(q); //                                            0x1046
    let v = sys.read_word_field(r, 0x15); //                             0x1057
    let res = sys.apiv_s338(v, w_); //                                   0x106b (slot 0x338)
    sys.o29_stamp(CELL_WATCH9, res); //                                  0x107d
}

/// fn10 @ 0x108c (135 B): the o17:0785/08af/09d3 3-way dispatch (mode
/// 0/1/2, args ride (b, a)) + the unconditional o10:12cd(b, a) tail.
pub fn view10(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u16, b: u16, mode: u16) {
    let t = world_ref(heap, this).tbl(0x24);
    if mode == 0 {
        //                                                              0x109d
        sys.o17_0785(t, b, a); //                                        0x10c1
    } else if mode == 1 {
        sys.o17_08af(t, b, a); //                                        0x10dd
    } else if mode == 2 {
        sys.o17_09d3(t, b, a); //                                        0x10f8
    }
    sys.o10_12cd(b, a); //                                               0x1108
}

/// fn11 @ 0x1113 (210 B): cells 0x2f6a/0x2f97 + o37:10bd + the o40
/// compare (`r == b`) + o4:130d.
pub fn cmd11(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, b: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM11_H);
        w.add_cell(
            si,
            sys.o37_10bd(w.tbl(0x1c), lo(a), hi(a), lo(b), si), //
        ); //                                                            0x116b add sp,0xe
        let r = sys.o40_get2(w.tbl(8)); //                               0x118b
        if r.0 == b {
            //                                                           0x1193/0x1198
            w.add_cell(
                si,
                sys.o4_130d(w.tbl(0x20), lo(b), hi(b), si), //
            ); //                                                        0x11af add sp,0xa
        }
        farm_tail(sys, w, si, CELL_FARM11_T);
    }
}

/// fn12 @ 0x11e5 (59 B): the bare o37:1348 one-lcall (NO cell ops).
pub fn bare12(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, mode: u16) {
    let si = mode;
    let w = world(heap, this);
    let ax = sys.o37_1348(w.tbl(0x1c), si); //                           0x1206
    w.add_cell(si, ax);
}

/// fn13 @ 0x1220 (59 B): the twin o37:13a1 one-lcall.
pub fn bare13(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, mode: u16) {
    let si = mode;
    let w = world(heap, this);
    let ax = sys.o37_13a1(w.tbl(0x1c), si); //                           0x1241
    w.add_cell(si, ax);
}

/// fn14 @ 0x125b (69 B): the o51:03fc probe + `si == -1` guard +
/// o37:13fa.
pub fn pick14(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, mode: u16) {
    let si = mode;
    sys.o51_03fc(); //                                                   0x1270
    if si != u16::MAX {
        //                                                           0x1275
        let w = world(heap, this);
        w.add_cell(si, sys.o37_13fa(w.tbl(0x1c), si)); //               0x1286
    }
}

/// fn15 @ 0x12a0 (69 B): the o51:041f twin.
pub fn pick15(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, mode: u16) {
    let si = mode;
    sys.o51_041f(); //                                                   0x12b5
    if si != u16::MAX {
        let w = world(heap, this);
        w.add_cell(si, sys.o37_1436(w.tbl(0x1c), si)); //               0x12cc
    }
}

/// fn16 @ 0x12e5 (163 B): cells 0x2fb4/0x2fe1 + o37:098c + o4:0daa.
pub fn cmd16(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM16_H);
        w.add_cell(si, sys.o37_098c(w.tbl(0x1c), si)); //               0x1331
        w.add_cell(si, sys.o4_0daa(w.tbl(0x20), si)); //                0x1352
        farm_tail(sys, w, si, CELL_FARM16_T);
    }
}

/// fn17 @ 0x1388 (145 B): the DEC-counter form — `cell--`, the `> 0`
/// early return (0x13b3 jg, SIGNED), the `< 0` arm (0x13c8 jge → the
/// 0x2ffe dtor + cell = 0), then the o40:1e2a release with the
/// `(LONG)(int)si` sext.
pub fn drop17(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, mode: u16) {
    let si = mode;
    let w = world(heap, this);
    w.set_cell(si, w.cell(si).wrapping_sub(1)); //                       0x13a6 dec
    if (w.cell(si) as i16) > 0 {
        return; //                                                   0x13b3 jg → 0x1414
    }
    if (w.cell(si) as i16) < 0 {
        //                                                          0x13c8 jge
        if w.tbl(8) != 0 {
            //                                                      0x13d3
            sys.o29_strdtor(CELL_FARM17);
        }
        w.set_cell(si, 0); //                                          0x13ea
    }
    if w.tbl(8) != 0 {
        //                                                          0x13f9
        sys.o40_rel(w.tbl(8), (si as i16) as u32); //                   0x140c (LONG)(int)si
    }
}

/// fn18 @ 0x1419 (175 B): cells 0x302d/0x305a + o37:0d84 + o4:0f2b —
/// the LONG arg rides as WORD halves (the owner-shapes class-4 law).
pub fn cmd18(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM18_H);
        w.add_cell(si, sys.o37_0d84(w.tbl(0x1c), lo(a), hi(a), si)); // 0x146b add sp,0xa
        w.add_cell(si, sys.o4_0f2b(w.tbl(0x20), lo(a), hi(a), si)); //  0x1492
        farm_tail(sys, w, si, CELL_FARM18_T);
    }
}

/// fn19 @ 0x14c8 (136 B): cells 0x3077/0x30a4 + o4:1274 (the o37 slot of
/// the family is absent from THIS sibling — the render's variance).
pub fn cmd19(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM19_H);
        w.add_cell(si, sys.o4_1274(w.tbl(0x20), lo(a), hi(a), si)); //  0x151a
        farm_tail(sys, w, si, CELL_FARM19_T);
    }
}

/// fn20 @ 0x1550 (263 B): the APIV double-query form — the o29:1a6d guard
/// on `obj+4 <= 0`, the Ord40Get/Ord12/Ord49 chain, the APIV 0x324 +
/// 0x328 queries with the 0x310a/0x312a stamps, `cell = 1` and the
/// 0x313d tail (the DEAD test: the cell was just set 1 — the render pins
/// it, verbatim).
pub fn qry20(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, obj: FarPtr, mode: u16) {
    let di = mode;
    if (sys.read_dword_field(obj, 4) as i32) <= 0 {
        //                                                               0x156a
        sys.o29_guard(CELL_FARM20_GUARD); //                             0x1576
    }
    let _ = world_ref(heap, this); //   the C re-les `this` at the cell store; the
                                //   body reads NO field before 0x162c (di
                                //   rides mode), the borrow pins the law.
    let r = {
        let w = world_ref(heap, this);
        r0(sys, w)
    };
    let h = sys.read_dword_field(obj, 8); //                             0x159a
    let q = sys.o12_q(r); //                                             0x15a9
    let w_ = sys.o49_q(q); //                                            0x15bd
    let v = sys.read_word_field(obj, 0x15); //                           0x15ce
    let s1 = sys.apiv_s324(h, w_, v); //                                 0x15e8 (slot 0x324)
    sys.o29_stamp(CELL_FARM20_S1, s1); //                                0x15f7
    let s2 = sys.apiv_s328(v, w_); //                                    0x160c (slot 0x328)
    sys.o29_stamp(CELL_FARM20_S2, s2); //                                0x161b
    let w = world(heap, this);
    w.set_cell(di, 1); //                                                0x162c
    if w.cell(di) == 0 {
        //                                                          0x163b the dead test
        sys.o29_strdtor(CELL_FARM20_T);
    }
}

/// fn20's r-value (0x1589): `r = Ord40Get2(TBL(this_, 8))` — split out so
/// the 0x156a guard's read (through `obj`, a foreign pointer) precedes the
/// slot read exactly as the C's instruction order runs.
fn r0(sys: &mut impl CommandSys, w: &World) -> FarPtr {
    sys.o40_get2(w.tbl(8)) //                                            0x1589
}

/// fn21 @ 0x1657 (208 B): cells 0x315a/0x3187 + the o29/o54/o4 triple —
/// the BYTE arg rides push ax (the header's law; the callees take u16).
pub fn cmd21(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, b: u8, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM21_H);
        w.add_cell(si, sys.o29_10ec(w.tbl(0x28), b as u16, si)); //     0x16a7 push ax
        w.add_cell(si, sys.o54_0ab9(w.tbl(0x30), b as u16, si)); //     0x16cc
        w.add_cell(si, sys.o4_196a(w.tbl(0x20), b as u16, si)); //      0x16f1
        farm_tail(sys, w, si, CELL_FARM21_T);
    }
}

/// fn22 @ 0x1717 (133-148 B family): cells 0x31a4/0x31d1 + o37:189b.
pub fn cmd22(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u16, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM22_H);
        w.add_cell(si, sys.o37_189b(w.tbl(0x1c), a, si)); //            0x1776
        farm_tail(sys, w, si, CELL_FARM22_T);
    }
}

/// fn23 @ 0x179c: cells 0x31ee/0x321b + o37:194d.
pub fn cmd23(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u16, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM23_H);
        w.add_cell(si, sys.o37_194d(w.tbl(0x1c), a, si)); //            0x17fb
        farm_tail(sys, w, si, CELL_FARM23_T);
    }
}

/// fn24 @ 0x181d: cells 0x3238/0x3265 + o54:0a20 (the LONG arg as halves).
pub fn cmd24(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM24_H);
        w.add_cell(si, sys.o54_0a20(w.tbl(0x30), lo(a), hi(a), si)); // 0x1883
        farm_tail(sys, w, si, CELL_FARM24_T);
    }
}

/// fn25 @ 0x18a5: cells 0x3282/0x32af + o37:19c6.
pub fn cmd25(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM25_H);
        w.add_cell(si, sys.o37_19c6(w.tbl(0x1c), lo(a), hi(a), si)); // 0x190b
        farm_tail(sys, w, si, CELL_FARM25_T);
    }
}

/// fn26 @ 0x192d: cells 0x32cc/0x32f9 + o16:063d (the o16 slot arm).
pub fn cmd26(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM26_H);
        w.add_cell(si, sys.o16_063d(w.tbl(0x18), lo(a), hi(a), si)); // 0x1993
        farm_tail(sys, w, si, CELL_FARM26_T);
    }
}

/// fn27 @ 0x19b5: cells 0x3316/0x3343 + o37:1254 (the 18-B cell — the
/// farm's widest call: two LONG args as halves + two words).
pub fn cmd27(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, b: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM27_H);
        w.add_cell(
            si,
            sys.o37_1254(w.tbl(0x1c), lo(a), hi(a), lo(b), hi(b), si), //
        ); //                                                            0x1a27 add sp,0x12
        farm_tail(sys, w, si, CELL_FARM27_T);
    }
}

/// fn28 @ 0x1a5d (49 B): the bare o37:1058 lcall (NO cell ops).
pub fn bare28(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, b: u16) {
    let w = world_ref(heap, this);
    sys.o37_1058(w.tbl(0x1c), lo(a), hi(a), b); //                       0x1a82
}

/// fn29 @ 0x1a8e (205 B): cells 0x3360/0x338d + o37:12bd (the 0xc cell;
/// the C rides `*(WORD far *)&a` twice — verbatim) + the o40 compare
/// `r == a` + o4:166e.
pub fn cmd29(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, b: u16, mode: u16) {
    let si = mode;
    let di = b;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM29_H);
        w.add_cell(
            si,
            // 0x1ae5: the C pushes `*(WORD far *)&a` and
            // `*(WORD *)((char far *)&a + 0)` — the SAME low half twice.
            sys.o37_12bd(w.tbl(0x1c), lo(a), lo(a), di, si), //
        ); //                                                            0x1ae5 add sp,0xc
        let r = sys.o40_get2(w.tbl(8)); //                               0x1b05
        if r.0 == a {
            //                                                           0x1b0d/0x1b12
            w.add_cell(si, sys.o4_166e(w.tbl(0x20), di, si)); //         0x1b24
        }
        farm_tail(sys, w, si, CELL_FARM29_T);
    }
}

/// fn30 @ 0x1b5c: cells 0x33aa/0x33d7 + o37:11f1.
pub fn cmd30(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, b: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM30_H);
        w.add_cell(
            si,
            sys.o37_11f1(w.tbl(0x1c), lo(a), hi(a), lo(b), si), //
        ); //                                                            0x1bb3 add sp,0xe
        farm_tail(sys, w, si, CELL_FARM30_T);
    }
}

/// fn31 @ 0x1be9: cells 0x33f4/0x3421 + o37:1194.
pub fn cmd31(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM31_H);
        w.add_cell(si, sys.o37_1194(w.tbl(0x1c), lo(a), hi(a), si)); // 0x1c3b
        farm_tail(sys, w, si, CELL_FARM31_T);
    }
}

/// fn32 @ 0x1c71: cells 0x343e/0x346b + o37:1137.
pub fn cmd32(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM32_H);
        w.add_cell(si, sys.o37_1137(w.tbl(0x1c), lo(a), hi(a), si)); // 0x1cc3
        farm_tail(sys, w, si, CELL_FARM32_T);
    }
}

/// fn33 @ 0x1cf9: cells 0x3488/0x34b5 + o37:1ace.
pub fn cmd33(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, b: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM33_H);
        w.add_cell(
            si,
            sys.o37_1ace(w.tbl(0x1c), lo(a), hi(a), lo(b), si), //
        ); //                                                            0x1d51 add sp,0xe
        farm_tail(sys, w, si, CELL_FARM33_T);
    }
}

/// fn34 @ 0x1d87 (179 B; PO1D87's fn40 is the twin rendering — see
/// [reset40]): the reset. The slot walk (o48:1dad ×5 around the o37:1ba1)
/// + o54:0c0d + THE 0x40-CELL CLEAR LOOP (0x1e2a/0x1e31).
pub fn reset34(heap: &mut Heap, sys: &mut impl CommandSys, this: Far) {
    {
        let w = world_ref(heap, this);
        sys.o48_1dad(w.tbl(0x18)); //                                    0x1da3
        sys.o37_1ba1(w.tbl(0x1c)); //                                    0x1db6
        sys.o48_1dad(w.tbl(0x20)); //                                    0x1dc9
        sys.o48_1dad(w.tbl(0x24)); //                                    0x1ddc
        sys.o48_1dad(w.tbl(0x28)); //                                    0x1def
        sys.o48_1dad(w.tbl(0x2c)); //                                    0x1e02
        sys.o54_0c0d(w.tbl(0x30)); //                                    0x1e15
    }
    let w = world(heap, this);
    let mut dx: u16 = 0;
    while dx < 0x40 {
        //                                                          0x1e31 head
        w.set_cell(dx, 0); //                                            0x1e2a
        dx = dx.wrapping_add(1);
    }
}

/// fn35a @ 0x1e3a (46 B): the o37:1996 relay (PO1D87 `relay41` twin).
pub fn rel35a(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u16, b: u16) -> u16 {
    let t = world_ref(heap, this).tbl(0x1c);
    sys.o37_1996(t, a, b) //                                             0x1e5c add sp,8
}

/// fn35b @ 0x1e68 (46 B): the o54:0c9d relay (PO1D87 `relay42` twin).
pub fn rel35b(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u16, b: u16) -> u16 {
    let t = world_ref(heap, this).tbl(0x30);
    sys.o54_0c9d(t, a, b) //                                             0x1e8a
}

/// fn35c @ 0x1e96 (46 B; PO1D87 census: fn43 is the header-only relay):
/// the cs-forward to fn29 (0x1eba).
pub fn fwd35(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, b: u16, mode: u16) {
    cmd29(heap, sys, this, a, b, mode); //                               0x1eba the cs-forward
}

/// fn41 (PQ census; the true census rides fn34's slot) @ 0x1ec4 (71 B):
/// the flag cs-select — `flag != 0` → fn32 (cs → 0x1c71), else fn31
/// (cs → 0x1be9).
pub fn sel41(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, flag: u16, mode: u16) {
    if flag != 0 {
        //                                                          0x1ed9
        cmd32(heap, sys, this, a, mode); //                              0x1eed cs → 0x1c71
    } else {
        cmd31(heap, sys, this, a, mode); //                              0x1f00 cs → 0x1be9
    }
}

/// fn36 — BYTE-PINNED (round 77): the prologue `b8 ff ff 45 55 8b ec
/// 1e 8e d8 …` (mov ax,DGROUP + the cls3 frame + xor ax,ax + chk(0))
/// opens at **0x1f0b** and the span closes at fn37's prologue —
/// [0x1f0b,0x1fb0) = 165 B, the header's size law confirmed exactly.
/// The decomp render's 0x1f1e (= entry+0x13, the DISPATCH row) rides
/// as the offset law row. Cells byte-present at 0x1f32 (0x34d2) /
/// 0x1fa1 (0x34ff) + the o40 compare `r == a` + o4:17bc (0x1f7a). The
/// o37 slot of the family is absent.
pub fn cmd36(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM36_H);
        let r = sys.o40_get2(w.tbl(8)); //                               0x1f56
        if r.0 == a {
            //                                                           0x1f5e/0x1f63
            w.add_cell(si, sys.o4_17bc(w.tbl(0x20), lo(a), hi(a), si)); // 0x1f7a
        }
        farm_tail(sys, w, si, CELL_FARM36_T);
    }
}

/// fn37 — BYTE-PINNED (round 77): prologue at **0x1fb0**, span
/// [0x1fb0,0x2055) = 165 B (fn38's prologue opens at 0x2055, which the
/// DISPATCH's ord-37 row cites byte-exactly). The render's 0x1fc3
/// (= entry+0x13) rides as the DISPATCH row. Cells byte-present at
/// 0x1fd7 (0x351c) / 0x2046 (0x3549) + the o40 compare + o4:16b2
/// (0x201f).
pub fn cmd37(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM37_H);
        let r = sys.o40_get2(w.tbl(8)); //                               0x1ffb
        if r.0 == a {
            w.add_cell(si, sys.o4_16b2(w.tbl(0x20), lo(a), hi(a), si)); // 0x201f
        }
        farm_tail(sys, w, si, CELL_FARM37_T);
    }
}

/// fn38 @ 0x2055 (208 B): cells 0x3566/0x3593 + o37:1ebc + o47:0f8f +
/// o4:187e (the triple-handler).
pub fn cmd38(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM38_H);
        w.add_cell(si, sys.o37_1ebc(w.tbl(0x1c), lo(a), hi(a), si)); // 0x20a7
        w.add_cell(si, sys.o47_0f8f(w.tbl(0x2c), si)); //               0x20c8
        w.add_cell(si, sys.o4_187e(w.tbl(0x20), lo(a), hi(a), si)); //  0x20ec
        farm_tail(sys, w, si, CELL_FARM38_T);
    }
}

/// fn39 @ 0x2125 (175 B): cells 0x35b0/0x35dd + o37:1f74 + o4:190b.
pub fn cmd39(heap: &mut Heap, sys: &mut impl CommandSys, this: Far, a: u32, mode: u16) {
    let si = mode;
    {
        let w = world(heap, this);
        farm_chk(sys, w, si, CELL_FARM39_H);
        w.add_cell(si, sys.o37_1f74(w.tbl(0x1c), lo(a), hi(a), si)); // 0x2118
        w.add_cell(si, sys.o4_190b(w.tbl(0x20), lo(a), hi(a), si)); //  0x213d
        farm_tail(sys, w, si, CELL_FARM39_T);
    }
}

// ---------------------------------------------------------------------------
// PO1D87 — the segment tail (the true census: fn40..fn44).
// ---------------------------------------------------------------------------

/// fn40 @ [0x1d87,0x1e3a) 179 B `Ord50Reset40` — PO1D87's rendering of
/// the reset span [reset34] ports (the twin): the Ord48Swap field swaps
/// ADDRESS-form on `[this+0x18/0x1c/0x20/0x24/0x28]` (header: the
/// 0x1d9b call walks `[this+0x18..0x2a]` — the five far slots seen as
/// the ten-word pair chain), the Ord37Swap 0x1db9 (ord37:0x1ba1) and the
/// Ord54Warn 0x1e17 (ord54:0x0c0d). The rendering variance (slot address
/// vs slot value, the render pass) is pinned in the coverage table.
pub fn reset40(_heap: &mut Heap, sys: &mut impl CommandSys, this: Far) {
    sys.o48_swap_at(FieldAddr::of(this).add(0x18)); //                   0x1d9b ord48:0x1dad
    sys.o48_swap_at(FieldAddr::of(this).add(0x1c));
    sys.o48_swap_at(FieldAddr::of(this).add(0x20));
    sys.o48_swap_at(FieldAddr::of(this).add(0x24));
    sys.o48_swap_at(FieldAddr::of(this).add(0x28));
    sys.o37_swap(FieldAddr::of(this)); //                                ord37:0x1ba1
    sys.o54_warn(FieldAddr::of(this)); //                                ord54:0x0c0d
}

/// fn41 @ [0x1e3a,0x1e68) 46 B `Ord50Relay41` — PO1D87's address-form
/// rendering of the fn35a relay (ord37:0x1996): `return Ord37Get(p)`.
pub fn relay41(sys: &mut impl CommandSys, this: Far) -> u16 {
    sys.o37_get(FieldAddr::of(this)) //                                  0x1e4c
}

/// fn42 @ [0x1e68,0x1e96) 46 B `Ord50Relay42` — the twin (ord54:0x0c9d):
/// `return Ord54Get(p)`.
pub fn relay42(sys: &mut impl CommandSys, this: Far) -> u16 {
    sys.o54_get(FieldAddr::of(this)) //                                  0x1e7e
}

/// fn43 @ [0x1e96,0x1ec4) 46 B — the header-only relay ("relay43 (the
/// 0x10 cell read)"): the body is unrendered; PQ0E6E's [fwd35] renders
/// the same span as the cs-forward to fn29. GAP row in the coverage
/// table; the 0x10 cell read is the header's only pinned fact.
pub const FN43_OFFSET: u16 = 0x1e96;

/// fn44 @ [0x21d4,0x2356) TRUE 386 B `Ord50Mega44` — THE MEGA-RELAY:
/// the 12-call chain, every cite the call offset (the walk 0x21d4-0x2277
/// + continuation [0x2277,0x2356); the string cell trio rides DGROUP
///   0x2e8c; the 0x2294 self-call re-enters fn44's own continuation span —
///   the [ord50_self] contract). The 82-B [0x2356] table residue is the
///   export (dispatch) RUN — [DISPATCH_RUN].
pub fn mega44(heap: &mut Heap, sys: &mut impl CommandSys, this: Far) {
    let _ = world_ref(heap, this); //  the body rides `this` as a pointer only; the
                                //  borrow pins that the body reads no field.
    sys.o29_strctor(MEGA_STR_CELL); //                                   0x21ec cell 0x2e8c
    sys.o37_cmd_mega(FieldAddr::of(this)); //                            0x21fc ord37:0x1e0f
    sys.o4_cmd_mega(FieldAddr::of(this)); //                             0x2210 ord4:0x177a
    sys.o29_strdtor(MEGA_STR_CELL); //                                   0x2224
    sys.o37_cmd2(FieldAddr::of(this)); //                                0x2234 ord37:0x20b1
    sys.o4_cmd2(FieldAddr::of(this)); //                                 0x2248 ord4:0x2af1
    sys.o16_vt(FieldAddr::of(this)); //                                  0x225c ord16:0x0956
    sys.o17_vt(FieldAddr::of(this)); //                                  0x226a ord17:0x26f0
    sys.o29_str(MEGA_STR_CELL); //                                       0x2278 ord29:0x17f3
    sys.o47_big(FieldAddr::of(this)); //                                 0x2286 ord47:0x218a
    sys.ord50_self(FieldAddr::of(this)); //                              0x2294 ord50:0x2300
    sys.o54_init(FieldAddr::of(this)); //                                0x22a2 ord54:0x05c3
}

// ---------------------------------------------------------------------------
// The dispatch law (offsets as law).
// ---------------------------------------------------------------------------

/// One export-table entry (the ord50 export = gid 0x1188 = "THE
/// COMMAND"): the census ordinal (the segment's fn number per the
/// PO1D87 true census), the segment offset (offsets as law), and the
/// port fn. The RUN [0x2356,0x23a8) 82 B fx29 carries exactly these 41
/// entries (ordinals 4..44 — the trio fns 0-2 + ctor fn3 are the
/// registration prologue; the vt/descriptor RUN [0x025c,0x0334) 216 B
/// bd3303c7 14 fx is their data).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Handler {
    pub ord: u16,
    pub offset: u16,
    pub port: &'static str,
}

/// THE DISPATCH TABLE: ord50 ordinals 4..44 — 41 entries, matching the
/// 82-byte residue word-for-word. Round 83 offset verification: the
/// seg50 Borland-prologue scan (`b8 ff ff 45 55 8b ec 1e 8e d8`) pins
/// 45 fn starts — 0x048, 0x11a, 0x1d9, **0x334, 0x79e, 0x0a2a, 0x0b51,
/// 0x0c38, 0x0d9c**, 0x0e6e … 0x1d87, 0x1e3a-0x1ec4, 0x1f0b, 0x1fb0,
/// 0x2055, 0x2125, 0x21d4 — every fn-row offset below lands EXACTLY on
/// a scan start (ctor3/dtor4/set10/clear10/cmd7 + the 0x0d9c..0x1d87
/// handler run); the `[VERIFY]`-tagged offset rows close.
pub const DISPATCH: [Handler; 41] = [
    Handler { ord: 4, offset: 0x079e, port: "dtor4" },
    Handler { ord: 5, offset: 0x0a2a, port: "set10" },
    Handler { ord: 6, offset: 0x0b51, port: "clear10" },
    Handler { ord: 7, offset: 0x0c38, port: "cmd7" },
    Handler { ord: 8, offset: 0x0e6e, port: "register8" },
    Handler { ord: 9, offset: 0x1001, port: "watch9" },
    Handler { ord: 10, offset: 0x108c, port: "view10" },
    Handler { ord: 11, offset: 0x1113, port: "cmd11" },
    Handler { ord: 12, offset: 0x11e5, port: "bare12" },
    Handler { ord: 13, offset: 0x1220, port: "bare13" },
    Handler { ord: 14, offset: 0x125b, port: "pick14" },
    Handler { ord: 15, offset: 0x12a0, port: "pick15" },
    Handler { ord: 16, offset: 0x12e5, port: "cmd16" },
    Handler { ord: 17, offset: 0x1388, port: "drop17" },
    Handler { ord: 18, offset: 0x1419, port: "cmd18" },
    Handler { ord: 19, offset: 0x14c8, port: "cmd19" },
    Handler { ord: 20, offset: 0x1550, port: "qry20" },
    Handler { ord: 21, offset: 0x1657, port: "cmd21" },
    Handler { ord: 22, offset: 0x1717, port: "cmd22" },
    Handler { ord: 23, offset: 0x179c, port: "cmd23" },
    Handler { ord: 24, offset: 0x181d, port: "cmd24" },
    Handler { ord: 25, offset: 0x18a5, port: "cmd25" },
    Handler { ord: 26, offset: 0x192d, port: "cmd26" },
    Handler { ord: 27, offset: 0x19b5, port: "cmd27" },
    Handler { ord: 28, offset: 0x1a5d, port: "bare28" },
    Handler { ord: 29, offset: 0x1a8e, port: "cmd29" },
    Handler { ord: 30, offset: 0x1b5c, port: "cmd30" },
    Handler { ord: 31, offset: 0x1be9, port: "cmd31" },
    Handler { ord: 32, offset: 0x1c71, port: "cmd32" },
    Handler { ord: 33, offset: 0x1cf9, port: "cmd33" },
    Handler { ord: 34, offset: 0x1ec4, port: "sel41" },
    Handler { ord: 35, offset: 0x1f1e, port: "cmd36" },
    Handler { ord: 36, offset: 0x1fc3, port: "cmd37" },
    Handler { ord: 37, offset: 0x2055, port: "cmd38" },
    Handler { ord: 38, offset: 0x2125, port: "cmd39" },
    Handler { ord: 39, offset: 0x0000, port: "GAP (unrendered census fn)" },
    Handler { ord: 40, offset: 0x1d87, port: "reset34 (twin render: reset40)" },
    Handler { ord: 41, offset: 0x1e3a, port: "rel35a (twin render: relay41)" },
    Handler { ord: 42, offset: 0x1e68, port: "rel35b (twin render: relay42)" },
    Handler { ord: 43, offset: 0x1e96, port: "fwd35 (header relay43: 0x10 cell read)" },
    Handler { ord: 44, offset: 0x21d4, port: "mega44" },
];

/// The trio-registration prologue (PP0334 BYTE-IDENTITY: "fns 0-2 trio
/// twin (cell DGROUP 0x2e8c, args ax = ord50:0x0000, bx = 0x002a/0x0104/
/// 0x01c3)") + the ctor fn3 @ 0x0334: the registration fns ahead of the
/// export table, their trio registration riding [ctor3]/[dtor4]'s
/// `TrioReg55` (the cell 0x2e8c EH registration law).
pub const TRIO_OFFSETS: [u16; 3] = [0x0000, 0x002a, 0x0104];

/// The ctor offset (fn3, 0x0334).
pub const CTOR_OFFSET: u16 = 0x0334;
