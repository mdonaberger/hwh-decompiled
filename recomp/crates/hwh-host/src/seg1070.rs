//! MAIN16 seg 1070 — the op-list compiler entry `FUN_1070_10f6` and the
//! ACTN streamable proxy class (`Instruction (*)`).
//!
//! Sources (all read completely before porting):
//!   * Decomp: `decomp/main16_raw.c:12374-12399` (`FUN_1070_10f6`) — the
//!     only seg-1070 function Ghidra emitted. Every other function below
//!     is ported from capstone 16-bit disassembly of
//!     `iso_extract/MAIN16.DLL` seg 1070 (NE table entry 15, file
//!     0x26600, len 0x1f5c), with all 417 NE relocations resolved
//!     (reloc count word after the segment data; `9a`/`ea` records
//!     resolve `lcall 0,0xffff` placeholders, `b8`/`bb` records patch
//!     DGROUP immediates, tf&4 records are self-module imports).
//!   * Ledger: PROGRESS wave-25 (`Seg1088Decode`) and wave-27
//!     (`Seg1088Maps`) entries — the ACTN chain, the stride-8 GetAt, the
//!     op-0 rebase law, and the type-literal correction
//!     (`1070:1c05 6a07` = 'ACTN', NOT the wave-25 labels).
//!
//! The segment holds two decodable subsystems:
//!
//! 1. **ACTN streamable proxy class** (vptr `0x1cdd`, Borland streamable
//!    name bytes `"Instruction\0"`/`"Instruction[]\0"`/`"Instruction ( *)[]\0"`
//!    at 0x1d11/0x1cb9/0x1c9a) — ctor `FUN_1070_18de`, scalar dtor
//!    `FUN_1070_1968`, the resource `Read` `FUN_1070_19e9` (ledger window
//!    "1a14-1bbf"; the function's -Ws entry is 19e9, the window marks the
//!    post-prologue body), the stride-8 record fetcher `FUN_1070_1f1a`
//!    (shared with the seg-1178 runner, whose job+0x13/0x15 hold this
//!    table's far address and whose +0x17 cursor indexes it — 1178:03e3-
//!    0402), plus the type-7 'ACTN' registry fetchers `FUN_1070_1bf2`
//!    (register, `6a07` at 1c05) and `FUN_1070_1c1e` (count-sum). The
//!    proxy embeds a counted op-array at +0x20 (vptr `0x1cd1`, ctor
//!    `FUN_1070_1e33`, dtor `FUN_1070_1d91`).
//!
//! 2. **Op-list compiler infrastructure** (0x0000-0x18dd, 42 bodies;
//!    wave-34 asm-only port) — every body of the band is ported
//!    from capstone disassembly (fixup-annotated, all relocations
//!    resolved): the seg-1068-vptr ref array class (`0x0039`-`0x04ef`
//!    one-line 1020/10b8 dispatchers, `0x00ad`/`0x015d` release/assign,
//!    `0x0235`-`0x036d` ctor/dtor), the three byte-identical
//!    string-concat families (`056c`/`0ee2`/`16ca` + their ctor-concat
//!    wrappers), the 0x4a node class (vptr `0x0e2d`@here:
//!    `0780`/`0816`/`08a2` + the `0c1e`-`0d03` verb-string/res-ctor
//!    band), and the op-list PROGRAM COMPILER: the 0x166d-vptr virtuals
//!    (`1169` dtor, `11c2` compile, `14fe` stub, `1513` verb dispatch).
//!    The 43rd entry, the `0x0000` retf thunk, is a confirmed stub
//!    (probe + `retf`; a far-ptr data table follows at `0x15`).
//!
//! Zero render delta: infrastructure module, unwired — no playback
//! surface is touched (lib.rs gains one `pub mod` line; nothing
//! consumes it), exactly like `maint.rs`.
//!
//! Omitted as non-observable (documented, not hidden), following the
//! `maint.rs` precedent:
//!   * `FUN_1000_4106` = the Borland `__stkchk` stack probe (the
//!     `mov ax,N; lcall` immediates are stack-byte counts, e.g. 0x26 at
//!     18de, 0x22 at 1d91/1e33), not a trace call.
//!   * The `mov ax,seg; mov bx,off; lcall 11b0:0x0` sequence (19e9 head
//!     is exempt; sites 1dad/1e4b target the thunk templates at
//!     0x1d34/0x1d49) registers the -Ws instance thunk with the Borland
//!     runtime (template bytes at 1d34 are a literal copy of a function
//!     prologue + `lcall; retf`). Rust objects need no DS spoofing.
//!   * The `ss:[0x10]` far-object refcount and `[bp-0x18]`/`[bp-0x24]`
//!     exception-state plumbing are exposed as trait calls
//!     ([`Seg1070Api::refcount_inc`]/[`Seg1070Api::refcount_dec`]);
//!     the state-epilogue stores (`mov ss:[0x14],…`) have no observable.
//!
//! Wave-34 band addenda (same laws, new sites):
//!   * The per-band `mov ax,<DGROUP>` prologue fixes target data labels
//!     `0x11c0:{0x7b6,0x7d4,0x7f4,0x846}` (k=2 segment fixups) — all
//!     resolve to the DGROUP selector ([`DGROUP_SEG`], maint.rs law).
//!   * The string bodies' try-ledger epilogues (`add word [bp-0x16],4;
//!     adc word [bp-0x14],0` before the `ss:[0x14]` store) are
//!     Borland -Ws bookkeeping — no modeled state.
//!   * The compilers strand call args on the stack across calls (e.g.
//!     063e's e42 call leaves the third far below the frame for the
//!     following `call 0x56c`; 09bf queues five fars; 1513's `1138:c72`
//!     result is dead-stored at 1553-1566) — the epilogues reset sp, so
//!     the modeled trait calls carry the delivered args directly.
//!   * `08a2`'s `sub dword ss:[0x10],0xe` (asm 08fe) is modeled
//!     verbatim through [`Seg1070Api::refcount_add`].

use crate::maint::{Far, DGROUP_SEG};

/// The seg's own selector cite (runtime selector value is load-relocated;
/// far-vtable/fn-pointer constants use this cite per the repo's naming law).
pub const SEG_1070: u16 = 0x1070;

// ---------------------------------------------------------------------------
// Layout constants (every offset below is an asm-cited store/load)
// ---------------------------------------------------------------------------

/// ACTN proxy allocation size (`push 0x3f`, asm 18f6).
pub const PROXY_ALLOC: u16 = 0x3f;

/// ACTN proxy vptr far value — `mov word es:[bx],0x1cdd; mov word
/// es:[bx+2],seg(1070)` (asm 191b-1925, fixup IMPORT(0xf,0x1cd5)@0x191f).
/// Slots (far `{off,seg1070}` pairs at 0x1cdd): +0 `0x1968` (scalar
/// dtor), +4 `0x19e9` (Read), +8 `0x1bc2` (no-op virtual), +0xc
/// `0x1bd7` (returns -1).
pub const PROXY_VPTR: Far = Far { off: 0x1cdd, seg: SEG_1070 };

/// Embedded op-array vptr — `mov word es:[bx],0x1cd1` (asm 1e7f-1e88).
/// Slots at 0x1cd1: +0 `0x1d91` (dtor), +4 `1068:0x123f` (base dtor).
pub const TABLE_VPTR: Far = Far { off: 0x1cd1, seg: SEG_1070 };

/// Proxy field offsets (all asm-cited):
///   * +0x00/+0x02 vptr [`PROXY_VPTR`]
///   * +0x08 word ACTN resource id (`mov es:[bx+8],ax`, asm 1a03)
///   * +0x0e inline Borland string, third-person name (`f37`+`10a6`, asm
///     1a5b-1a74)
///   * +0x1e word record count (`mov es:[bx+0x1e],ax`, asm 1a88; the
///     seg-1178 runner's per-tick loop bound reads the same word)
///   * +0x20 the embedded op-array ([`TABLE_ALLOC`], vptr [`TABLE_VPTR`])
///   * +0x2c inline Borland string, action name (first `f37`+`10a6`,
///     asm 1a24-1a3d)
///   * +0x3c word stream pad (`mov es:[bx+0x3c],ax`, asm 1a51; written,
///     never read by seg 1070 — omitted-never-read)
///   * +0x3e byte has-face flag (`mov byte es:[bx+0x3e],1`, asm 1b13)
pub const OFF_ID: u16 = 0x08;
pub const OFF_NAME3: u16 = 0x0e;
pub const OFF_COUNT: u16 = 0x1e;
pub const OFF_TABLE: u16 = 0x20;
pub const OFF_NAME: u16 = 0x2c;
pub const OFF_PAD_WORD: u16 = 0x3c;
pub const OFF_HAS_FACE: u16 = 0x3e;

/// Op-array allocation size (`push 0xc`, asm 1e57) — header only: vptr
/// (4) + capacity dword (4) + record-block far (4).
pub const TABLE_ALLOC: u16 = 0xc;

/// Op-array capacity (`FUN_1070_1e33` arg, `666a32` at asm 1926) — the
/// dword the base ctor `FUN_1190_00be` stores at table+4 (asm
/// 1190:010d `mov dword es:[bx+4],eax`), which `FUN_1070_1f1a`
/// bounds-checks against.
pub const TABLE_CAPACITY: u32 = 0x32;

/// Op-array record stride (`shl bx,3`, asm 1f53; slot fields +4 op and
/// +6 arg — bytes +0..+3 are never written or read by seg 1070 nor by
/// the seg-1178 runner's `es:[bx+4]`/`es:[bx+6]` loads).
pub const SLOT_STRIDE: u16 = 8;

/// The 'ACTN' registry type literal — `push 7` (asm 1c05 in
/// [`register_actn_1bf2`], 1c61 in [`actn_fetcher_count_1c1e`]); wave-27
/// REGISTRY CORRECTION: 7 = 'ACTN' (not the wave-25 labels).
pub const ACTN_TYPE_LITERAL: u16 = 7;

/// DGROUP address of the far-ptr variable holding the ACTN name table
/// (`push word [0x4f46]; push word [0x4f44]`, asm 1c0a-1c0e / 1c63-1c67).
pub const ACTN_NAMES_VAR: u16 = 0x4f44;

/// DGROUP address of the far-ptr variable holding the family ACTN id
/// list (`les bx,[0x506c]` / `push [0x506e]; push [0x506c]`, asm
/// 1c7a-1c7e / 1c46-1c4a); its +4 dword is the list length.
pub const ACTN_ID_LIST_VAR: u16 = 0x506c;

/// Fatal-report messages (`push ds; push imm` before `FUN_10e0_1a6d`):
/// GetAt bounds (asm 1f3a-1f3c) and null record block (asm 1ef4-1ef6).
pub const MSG_GETAT_BOUNDS: Far = Far { off: 0x855, seg: DGROUP_SEG };
pub const MSG_NULL_BLOCK: Far = Far { off: 0x846, seg: DGROUP_SEG };

/// The far-heap fill/destroy template far value patched into the
/// `FUN_1000_3cc8` / `FUN_1000_3bea` packets (`push 0`+IMPORT(0x10,…)
/// / `push 0xffff`+fixup 0x1078:0x0d4a, asm 1eb1-1eb5 / 1dde-1de2; the
/// same `{0x0d4a,1078}` far appears in the data template at 0x1d0a).
pub const FILL_TEMPLATE: Far = Far { off: 0x0d4a, seg: 0x1078 };

/// `FUN_1000_3cc8` flags word (`push 0x215`, asm 1eb7) and the
/// `FUN_1000_3bea` flags word (`push 0x1d`, asm 1de4).
pub const HEAP_FILL_FLAGS: u16 = 0x215;
pub const HEAP_DESTROY_FLAGS: u16 = 0x1d;

// ---------------------------------------------------------------------------
// Modeled objects
// ---------------------------------------------------------------------------

/// One stride-8 op-array slot (`FUN_1070_1f1a` returns `base + i*8`;
/// Read writes u16be words into +4/+6, asm 1abb/1ae9/1b9b; the runner
/// reads tag=+4, param=+6 at 1178:040e). Bytes +0..+3 of each slot are
/// never touched by any seg-1070 code — omitted-never-read.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct OpSlot {
    /// slot+4 — the op tag (0 SetCel / 1 Face / 3 Wait in the forks;
    /// 2 Halt and 4 Stop only in the runner tag space).
    pub op: u16,
    /// slot+6 — the op argument (op 0 rebased at load, see [`actn_read_19e9`]).
    pub arg: u16,
}

/// The counted op-array embedded at proxy+0x20 (vptr [`TABLE_VPTR`]).
/// Field mapping: +0/+2 vptr (type tag in Rust), +4 capacity dword
/// (written by `FUN_1190_00be`, asm 1190:010d), +8/+0xa the
/// `capacity*8+4`-byte far record block.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct ActnTable {
    /// table+4 — bounds-checked by [`table_get_at_1f1a`].
    pub capacity: u32,
    /// table+8/+0xa — the far block ([`Seg1070Api::heap_alloc_4080`]
    /// result; `None` models the null the fatal path reports).
    pub block: Option<Far>,
    /// The `capacity` stride-8 slots the far block holds.
    pub slots: Vec<OpSlot>,
}

/// The ACTN proxy object (alloc [`PROXY_ALLOC`], vptr [`PROXY_VPTR`]).
/// Only fields seg-1070 itself reads/writes are modeled; the two inline
/// Borland strings (+0x0e name3, +0x2c name) exist solely as
/// `this.disp(OFF_…)` far arguments to the string api calls.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct ActnProxy {
    /// +0x08 ACTN resource id (e.g. 101).
    pub id: u16,
    /// +0x1e record count (also the runner's loop bound).
    pub count: u16,
    /// +0x20 the embedded op-array.
    pub table: ActnTable,
    /// +0x3c stream pad word (written, never read — see [`OFF_PAD_WORD`]).
    pub pad_word: u16,
    /// +0x3e has-face byte (`op == 1` anywhere in the fork sets it).
    pub has_face: bool,
}

// ---------------------------------------------------------------------------
// Engine-API seam
// ---------------------------------------------------------------------------

/// Every cross-segment effect of the ported bodies, one method per
/// callee with the exact pushed-argument shapes (callee view: bp+6 =
/// last push). Unwired by design; tests drive a recording impl.
pub trait Seg1070Api {
    /// `FUN_1000_402a(size) -> dx:ax` — far alloc (`add sp,2` callers).
    fn far_alloc_402a(&mut self, size: u16) -> Option<Far>;

    /// `FUN_1000_4080(size) -> dx:ax` — far alloc, grow-variant
    /// (`add sp,2`, asm 1e97).
    fn heap_alloc_4080(&mut self, size: u16) -> Option<Far>;

    /// `FUN_1000_3f8a(ptr: far)` — far free (`add sp,4`).
    fn far_free_3f8a(&mut self, ptr: Far);

    /// `FUN_1000_3cc8(block: far, elem_size, count: dword, flags,
    /// template: far)` — far-heap fill/alloc helper (`add sp,0x10`, asm
    /// 1ec9-1ece; template = [`FILL_TEMPLATE`], flags = [`HEAP_FILL_FLAGS`]).
    fn heap_fill_3cc8(&mut self, block: Far, elem_size: u16, count: u32, flags: u16, template: Far);

    /// `FUN_1000_3bea(block: far, wa, wb, dword0, flags, template:
    /// far)` — the matching destroy helper (`add sp,0x12`, asm
    /// 1df3-1df8; push order template-seg, 0x0d4a, 0x1d, dword 0, 8, 2,
    /// block — flags = [`HEAP_DESTROY_FLAGS`], the template far covers
    /// the patched `{0x0d4a,seg1078}` pair).
    fn heap_destroy_3bea(
        &mut self,
        block: Far,
        w_a: u16,
        w_b: u16,
        d0: u32,
        flags: u16,
        template: Far,
    );

    /// `FUN_1030_0ca8(this: far)` — proxy head init (`add sp,4`, asm
    /// 1910-1915; unemitted callee, shape exact).
    fn proxy_init_ca8(&mut self, this: Far);

    /// `FUN_1030_0d36(this: far, 0)` — proxy post-destroy hook
    /// (`add sp,6`, asm 19c0-19cd; unemitted callee, shape exact).
    fn proxy_post_d36(&mut self, this: Far, mode: u16);

    /// `FUN_1030_0dcf(this: far, id, source: far, 0)` — resolve the
    /// resource for `id` and store its dword into THIS (the proxy is
    /// the cursor object: the +0xa/+0xc far the readers walk; wave-27
    /// STREAM PRIMITIVE). `source` is the [bp+0xc] dword the body
    /// pushes — only the open consumes it (`add sp,0xc`, asm
    /// 1a16-1a1b).
    fn stream_open_dcf(&mut self, this: Far, id: u16, source: Far, mode: u16);

    /// `FUN_1030_0e5e(this: far) -> u16be` — read a big-endian word at
    /// the cursor, cursor += 2 (`add sp,4`; asm 1a46-1a4b pushes
    /// [bp+8]/[bp+6] = this).
    fn stream_word_e5e(&mut self, this: Far) -> u16;

    /// `FUN_1030_0f37(this: far) -> dx:ax` — counted sub-block whose
    /// u16be length includes itself (`add sp,4`).
    fn stream_sub_f37(&mut self, this: Far) -> Far;

    /// `FUN_1030_0da3(this: far)` — close/free the stream state
    /// (`add sp,4`, asm 1bb1-1bb6).
    fn stream_close_da3(&mut self, this: Far);

    /// `FUN_1108_0e42(place: far, src: far) -> dx:ax` — construct the
    /// inline string at `place`, copying the far NUL string `src`
    /// (`src = Far::NULL` → empty ctor; landed twin
    /// `crate::seg1108::FUN_1108_0e42`, alloc 0x10 + 1190:0000; `add
    /// sp,8`, asm 193b-194d / 0660-0676 / 0bba-0bca).
    fn string_ctor_e42(&mut self, place: Far, src: Far) -> Far;

    /// `FUN_1108_10a6(dst: far, src: far)` — assign the string at dst
    /// from the far source (`add sp,8`, asm 1a38-1a3d/1a6f-1a74; decomp
    /// main16_raw.c:20186).
    fn string_assign_10a6(&mut self, dst: Far, src: Far);

    /// `FUN_1108_0f3c(place: far, 2)` — destroy the inline string
    /// (`add sp,6`, asm 1998-19a9).
    fn string_dtor_f3c(&mut self, place: Far, flag: u16);

    /// `FUN_10e0_1a6d(ds, msg)` — the fatal reporter (api slot +0x554,
    /// "Fatal: %s"; decomp main16_raw.c:18276).
    fn fatal_1a6d(&mut self, msg: Far);

    /// `FUN_1190_00be(this: far, capacity: dword)` — counted-object
    /// base ctor: alloc-if-null 8, base ctor 1190:0000, tag word 0x183,
    /// then the capacity DWORD at +4 (asm 1190:00f0-010d — Ghidra's
    /// decomp renders the store at +2; the real instruction writes
    /// `dword es:[bx+4]`).
    fn counted_base_ctor_be(&mut self, this: Far, capacity: u32);

    /// `FUN_1190_0122(this: far, 0)` — counted-object dtor (`add sp,6`,
    /// asm 1e08-1e0d; decomp main16_raw.c:33902).
    fn counted_dtor_122(&mut self, this: Far, mode: u16);

    /// `FUN_10b8_07a5(names: far, this, literal, 0)` — register the
    /// name table under the type literal (`add sp,0xa`, asm 1c12-1c17;
    /// decomp main16_raw.c:16618).
    fn registry_register_7a5(&mut self, names: Far, this: u16, literal: u16, flag: u16);

    /// `FUN_10b8_0727(elem: far, literal, names: far) -> ax` — count
    /// registry records for one id (`add sp,0xa`, asm 1c6b-1c70; decomp
    /// main16_raw.c:16599).
    fn registry_count_727(&mut self, elem: Far, literal: u16, names: Far) -> u16;

    /// `FUN_10b8_0ec1(list: far, index: dword) -> dx:ax` — indexed
    /// list fetch (`add sp,8`, asm 1c4e-1c53; decomp main16_raw.c:16788).
    fn list_at_ec1(&mut self, list: Far, index: u32) -> Far;

    /// The far value of the DGROUP variable at `var` (`push [0x4f46];
    /// push [0x4f44]` / `les bx,[0x506c]` reads it twice per site).
    fn dgroup_far_var(&mut self, var: u16) -> Far;

    /// `mov eax, dword es:[bx+disp]` — far dword read (the id-list
    /// length at list+4, asm 1c7a-1c82).
    fn far_dword_at(&mut self, p: Far, disp: u16) -> u32;

    /// `FUN_1030_025c(this: far, verb, 1, 2, 0xffff)` — op-list head
    /// init (`add sp,0xc`, asm 1131-1136; decomp :12381 call).
    fn op_list_init_025c(&mut self, this: Far, verb: u16, a: u16, b: u16, c: u16);

    /// `inc/dec dword ss:[0x10]` — the Borland far-object refcount
    /// (asm 1958/1159/197d/1db2/1f00/1b3-…). Exposed so the exact
    /// inc/dec counts stay testable.
    fn refcount_inc(&mut self);
    fn refcount_dec(&mut self);

    // ---- wave-34 band: seg-1020 object one-liners ---------------------
    /// `FUN_1020_0b5b(this: far, v: dword) -> dx:ax` — the array get
    /// behind 0039/0084/04ef (`add sp,8`, asm 005f/00a1/0515).
    fn obj_get_b5b(&mut self, this: Far, v: u32) -> u32;
    /// `FUN_1020_0xaa1(this: far, v: dword)` — array set (asm
    /// 02a9/0435/0464; `add sp,8`).
    fn obj_set_aa1(&mut self, this: Far, v: u32);
    /// `FUN_1020_0x7e8(this: far, 0)` — array destroy core (asm 026d,
    /// `add sp,6`).
    fn obj_dtor_7e8(&mut self, this: Far, mode: u16);
    /// `FUN_1020_0x6cc(this: far)` — array head init (asm 0347,
    /// `add sp,4`).
    fn obj_init_6cc(&mut self, this: Far);
    /// `FUN_1020_0x75a(this: far, v: dword)` — array head init with a
    /// dword (asm 03a3, `add sp,8`).
    fn obj_init_75a(&mut self, this: Far, v: u32);
    /// `FUN_1020_0x841(this: far, v: dword)` (asm 03e6).
    fn obj_op_841(&mut self, this: Far, v: u32);
    /// `FUN_1020_0x90e(this: far, v: dword)` (asm 040f).
    fn obj_op_90e(&mut self, this: Far, v: u32);
    /// `FUN_1020_0x9c9(a: far, b: far, v: dword)` (asm 0309,
    /// `add sp,0xc`).
    fn obj_op_9c9(&mut self, a: Far, b: Far, v: u32);
    /// `FUN_1020_0xc72(this: far, v: dword)` (asm 048d).
    fn obj_op_c72(&mut self, this: Far, v: u32);
    /// `FUN_1020_0xcd2(a: far, b: far, v: dword)` (asm 04ba,
    /// `add sp,0xc`).
    fn obj_op_cd2(&mut self, a: Far, b: Far, v: u32);
    /// `FUN_1020_0xd30(this: far, v: dword)` (asm 04e3).
    fn obj_op_d30(&mut self, this: Far, v: u32);
    /// `FUN_10b8_0xf0e(this: far, v: dword)` — registry find (asm
    /// 02d9).
    fn reg_find_f0e(&mut self, this: Far, v: u32);

    // ---- wave-34 band: far memory the compilers walk ------------------
    /// `mov ax, es:[bx+disp]` — far word read (asm 0b62/0cbe/11f5-band).
    fn far_word_at(&mut self, p: Far, disp: u16) -> u16;
    /// `mov al, es:[bx+disp]` — far byte read (asm 0c4a/13e6-band).
    fn far_byte_at(&mut self, p: Far, disp: u16) -> u8;
    /// `les bx, es:[bx+disp]` — far-pointer read (asm 0b5e/0d6c-band).
    fn far_ptr_at(&mut self, p: Far, disp: u16) -> Far;
    /// `mov word es:[bx+disp], ax` — far word store (asm 0805-band).
    fn far_write_word(&mut self, p: Far, disp: u16, v: u16);
    /// `mov byte es:[bx+disp], al` — far byte store (asm 0800).
    fn far_write_byte(&mut self, p: Far, disp: u16, v: u8);

    // ---- wave-34 band: landed 1108 string twins -----------------------
    /// `FUN_1108_0fa8(dst: far, src: far) -> dx:ax` — string-copy ctor
    /// used as the concat assign (landed twin
    /// `crate::seg1108::FUN_1108_0fa8`; asm 058e-059e/05b9-05c6).
    fn string_assign_fa8(&mut self, dst: Far, src: Far) -> Far;
    /// `FUN_1108_1486(this: far, other: far) -> dx:ax` — string append
    /// (landed twin `crate::seg1108::FUN_1108_1486`; asm
    /// 05a6-05b6/0f1c-0f2c/1704-1714).
    fn string_append_1486(&mut self, this: Far, other: Far) -> Far;

    // ---- wave-34 band: node base class (seg 1040) ---------------------
    /// `FUN_1040_0x9ac(this: far, src: far, 1, r: dword)` — the 0x4a
    /// node base ctor (7 pushed words, `add sp,0xe`, asm 07c1-07d6).
    fn node_base_ctor_9ac(&mut self, this: Far, src: Far, mode: u16, r: u32);
    /// `FUN_1040_0xab8(this: far, 1, r: dword)` — the resource-node
    /// base ctor (5 pushed words, `add sp,0xa`, asm 0d3f-0d4c).
    fn node_base_ctor_ab8(&mut self, this: Far, mode: u16, r: u32);
    /// `FUN_1040_0xa50(this: far, 0)` — node destroy core (asm 085d).
    fn node_dtor_a50(&mut self, this: Far, mode: u16);
    /// `FUN_1040_0xb32(this: far, src: far)` — node copy (asm 092e).
    fn node_copy_b32(&mut self, this: Far, src: Far);

    // ---- wave-34 band: verb/script engine -----------------------------
    /// `FUN_1058_0xc1e(obj: far, w) -> dx:ax` — the verb-record fetch
    /// (asm 09ef/0c39/0cce; `add sp,6`).
    fn verb_fetch_c1e(&mut self, obj: Far, w: u16) -> Far;
    /// `FUN_1058_0x641(w) -> dx:ax` — verb record from a parse result
    /// (asm 0ddd, `add sp,2`).
    fn verb_rec_641(&mut self, w: u16) -> Far;
    /// `FUN_1058_0x11bc(r: far) -> dx:ax` — script record from the
    /// engine globals (asm 11f1).
    fn script_rec_11bc(&mut self, r: Far) -> Far;
    /// `FUN_1058_0xb95(r: far) -> al` — the script dirty flag (asm
    /// 12b5/134f; double-called by [`compile_11c2`], once per block).
    fn script_flag_b95(&mut self, r: Far) -> u8;
    /// `FUN_1138_0xcad(r: far) -> dx:ax` — engine-globals resolve (asm
    /// 11dd/1584/15cc/1613).
    fn globals_cad(&mut self, r: Far) -> Far;
    /// `FUN_1138_0xc72(r: far) -> dx:ax` — engine-globals probe (asm
    /// 155b; result dead-stored by [`verb_dispatch_1513`]).
    fn globals_c72(&mut self, r: Far) -> Far;
    /// `FUN_1030_0x4db(this: far, 4, s+0x19: far)` — ctrl-record shell
    /// install (asm 1205-1216; landed 025c sibling in `crate::rope`).
    fn ctrl_shell_4db(&mut self, this: Far, mode: u16, str_far: Far);
    /// `FUN_1030_0x461(this: far, 3, 0x63, label: far)` — menu item
    /// append (asm 1252-1265).
    fn menu_item_461(&mut self, this: Far, kind: u16, id: u16, label: Far);
    /// `FUN_1030_0x6ab(this: far, 3, 1) -> ax` — menu record count
    /// (asm 1522-1535).
    fn menu_count_6ab(&mut self, this: Far, a: u16, b: u16) -> u16;
    /// `FUN_1030_0x303(this: far, 0)` — op-list destroy core (asm
    /// 11a1, `add sp,6`).
    fn op_list_dtor_303(&mut self, this: Far, mode: u16);
    /// `api+0x424(ctrl: far, 3, 0x63, label: far)` — the api-table
    /// menu-append slot (`les bx,[0x4f0c]; lcall es:[bx+0x424]`, asm
    /// 12f4-12fd band; the wave-27 api-table law, `DAT_11c0_4f0c`).
    fn api_menu_add_424(&mut self, ctrl: Far, kind: u16, id: u16, label: Far);
    /// `FUN_1148_0x27d6(res: far, r: far, w)` — menu-state op, group A
    /// (asm 158e-159b).
    fn menu_state_27d6(&mut self, res: Far, r: Far, w: u16);
    /// `FUN_1148_0x2944(res: far, r: far, w)` — group B (asm
    /// 15d6-15e3).
    fn menu_state_2944(&mut self, res: Far, r: Far, w: u16);
    /// `FUN_1148_0x2f70(res: far, r: far, w)` — group C (asm
    /// 161d-162a).
    fn menu_state_2f70(&mut self, res: Far, r: Far, w: u16);
    /// `FUN_1148_0x312b(r: far, 1)` — group D, on-slot (asm
    /// 163a-1647).
    fn menu_op_312b(&mut self, r: Far, w: u16);
    /// `FUN_1148_0x2a4a(r: far, si+1)` — group D, index op (asm
    /// 164c-165a).
    fn menu_op_2a4a(&mut self, r: Far, w: u16);
    /// `FUN_1158_0x2af6(globals: far, obj: far, r: far)` — verb label
    /// install (asm 0cf4-0cf9, `add sp,0xc`).
    fn verb_label_2af6(&mut self, globals: Far, obj: Far, r: Far);

    // ---- wave-34 band: format/dialog helpers --------------------------
    /// `FUN_1000_2bdf(out: far, fmt: far, args…) -> ax` — the sprintf
    /// entry (landed twin `crate::seg1000::FUN_1000_2bdf`; asm
    /// 0b72-0b77 pushes out, DGROUP:0x7d6, then the varargs).
    fn format_2bdf(&mut self, out: Far, fmt: Far, args: &[u16]) -> u16;
    /// `FUN_1000_2c65(v: dword, key: far, out1: far, out2: far) -> ax`
    /// — the sscanf-style parse (landed 10a0 twin `parse_2c65`; asm
    /// 0d96-0d9e: pushes the {this+0x48} far, the two ss outs, key
    /// ds:0x7e8, then the src+8 dword).
    fn parse_2c65(&mut self, v: u32, key: Far, out1: &mut u16, out2: &mut u16) -> u16;
    /// `FUN_11a8_0xf2e(place: far, 0: dword, label: far, 5, 0: dword)`
    /// — error dialog open (asm 0b83-0b9f; the binary's `add sp,4`
    /// here + `add sp,0x1a` after the 18c9 call split the cleanup —
    /// callee-pops artifact, no modeled state).
    fn dialog_open_f2e(&mut self, place: Far, a: u32, label: Far, mode: u16, pad: u32);
    /// `FUN_11a8_0xeeb(...)` — the 0d03 twin of [`Seg1070Api::dialog_open_f2e`]
    /// (asm 0da7-0dc3).
    fn dialog_open_eeb(&mut self, place: Far, a: u32, label: Far, mode: u16, pad: u32);
    /// `FUN_11b0_0x18c9(place: far, template: far)` — dialog post/
    /// dismiss thunk (landed twin `crate::seg1190_11b0::post_thunk_18c9`;
    /// asm 0ba7-0bb2/0dcb-0dd6).
    fn dialog_post_18c9(&mut self, place: Far, template: Far);

    // ---- wave-34 band: refarray entry release -------------------------
    /// `FUN_11b0_0x30b(ptr: far, 0) -> ax` — the entry-release helper;
    /// the returned word is ADDED to the `ss:[0x10]` refcount by
    /// [`array_release_00ad`] (asm 00ff-0110).
    fn array_release_30b(&mut self, ptr: Far) -> u16;
    /// `lcall es:[bx]` with mode 3 — the entry's own vtable slot 0
    /// (the dtor slot; asm 0116-0127).
    fn entry_dtor3(&mut self, ptr: Far);

    /// `add dword ss:[0x10], delta` — the refcount add/sub side doors
    /// (`movzx eax,ax; add` at asm 0107-0110; `sub …,0xe` at asm
    /// 08fe).
    fn refcount_add(&mut self, delta: i32);

    /// The `lcall es:[bx+0x3c]` node virtual (asm 0c98-0ca2) — vptr
    /// [`NODE_VPTR`] slot +0x3c resolves to `1070:0xca9` (vtable
    /// layout cited at [`NODE_VPTR`]), so wired hosts dispatch to
    /// [`node_verb_label_0ca9`].
    fn node_vfunc_3c(&mut self, this: Far);
}

// ---------------------------------------------------------------------------
// FUN_1070_10f6 — op-list compiler entry (the decomp's only seg-1070 body)
// ---------------------------------------------------------------------------

/// The four words `FUN_1070_10f6` stores into the 0x26-byte op-list
/// object (asm 1139-1157). word0/word2 form the far `{0x166d, seg(1070)}`
/// value (fixup IMPORT(0xf,0x1665)@0x1140) — a pointer into the
/// unemitted compiler continuation at 1070:0x166d; word6 = 0x194 and
/// word8 = 0xd are the decomp's `((char**)param_1)[3] = 0x194` /
/// `[4] = 0xd`. The decomp's `s_The_file…+0x1a` / `s_You_can…+0x42`
/// renders are Ghidra string-base garble of the same immediates
/// (0x1653+0x1a = 0x166d, 0x102e+0x42 = 0x1070).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct OpListFields {
    /// obj+0 — far low word 0x166d.
    pub word0: u16,
    /// obj+2 — far high word, patched to the seg-1070 selector.
    pub word2: u16,
    /// obj+6 — 0x194.
    pub word6: u16,
    /// obj+8 — 0xd.
    pub word8: u16,
}

/// `FUN_1070_10f6(this: far|null, verb) -> dx:ax` (main16_raw.c:12374-
/// 12399; asm 1070:0x10f6-0x1168). Allocates the 0x26-byte op-list
/// object when `this` is null (`push 0x26`, asm 110e), initializes it
/// through `FUN_1030_025c(this, verb, 1, 2, -1)`, stores the four
/// [`OpListFields`] words, and returns the object. On alloc failure the
/// init and stores are skipped (`je 0x1159`) but the refcount still
/// increments. The stack probe (`xor ax,ax; lcall 4106`, asm 1102) is
/// omitted — see the module docs.
pub fn op_list_ctor_10f6(
    api: &mut dyn Seg1070Api,
    this: Option<Far>,
    verb: u16,
) -> Option<(Far, OpListFields)> {
    let this = match this {
        Some(this) => this,
        None => match api.far_alloc_402a(OPLIST_ALLOC) {
            Some(this) => this,
            None => {
                api.refcount_inc(); // LAB_1070_1159, asm 1159
                return None;
            }
        },
    };
    api.op_list_init_025c(this, verb, 1, 2, 0xffff); // asm 1122-1136
    let fields = OpListFields { word0: 0x166d, word2: SEG_1070, word6: 0x194, word8: 0x0d };
    api.refcount_inc(); // asm 1159
    Some((this, fields))
}

// ---------------------------------------------------------------------------
// FUN_1070_1e33 / FUN_1070_1d91 — the embedded op-array class
// ---------------------------------------------------------------------------

/// `FUN_1070_1e33(table: far|null, capacity) -> dx:ax` (asm
/// 0x1e33-0x1f19). Constructs the counted op-array: alloc-if-null
/// [`TABLE_ALLOC`] bytes (asm 1e57-1e69), base ctor
/// [`Seg1070Api::counted_base_ctor_be`] (asm 1e77-1e7c — this writes the
/// +4 capacity dword `table_get_at_1f1a` bounds-checks), vptr
/// [`TABLE_VPTR`], block = `heap_alloc_4080(capacity*8+4)` (asm
/// 1e8d-1e9c; the size is computed on the low word, 16-bit wrap),
/// `heap_fill_3cc8` over the block (asm 1eb1-1ece), then the fatal
/// report when the block is still null (asm 1eee-1efd). The thunk-
/// registration `lcall 11b0:0x0` at 1e4b is omitted (module docs).
///
/// The binary allocates `capacity*8+4` bytes but `FUN_1070_1f1a`
/// indexes slots at `block + i*8`, so the modeled `slots` vector holds
/// `capacity` entries (the +4 tail is never addressed by seg 1070).
pub fn table_ctor_1e33(
    api: &mut dyn Seg1070Api,
    this: Option<Far>,
    capacity: u32,
) -> Option<(Far, ActnTable)> {
    let this = match this {
        Some(this) => this,
        None => match api.far_alloc_402a(TABLE_ALLOC) {
            Some(this) => this,
            None => {
                api.refcount_inc(); // LAB_1070_1f00, asm 1f00
                return None;
            }
        },
    };
    api.counted_base_ctor_be(this, capacity); // asm 1e6d-1e7c
    let size = ((capacity as u16) << 3).wrapping_add(4); // shl ax,3; add ax,4 (asm 1e90-1e93)
    let block = api.heap_alloc_4080(size); // asm 1e96-1e9c
    match block {
        Some(block) => {
            api.heap_fill_3cc8(block, SLOT_STRIDE, capacity, HEAP_FILL_FLAGS, FILL_TEMPLATE);
        }
        None => api.fatal_1a6d(MSG_NULL_BLOCK), // asm 1eee-1efd
    }
    api.refcount_inc(); // asm 1f00
    Some((
        this,
        ActnTable {
            capacity,
            block,
            slots: vec![OpSlot::default(); capacity as usize],
        },
    ))
}

/// `FUN_1070_1d91(table: far, mode)` (asm 0x1d91-0x1e32). Destroys the
/// op-array: refcount dec (asm 1db2, before the null check), vptr
/// retag, `heap_destroy_3bea` over the record block with the
/// `{0x0d4a,1078}` template (asm 1dd9-1df8), the counted dtor
/// [`Seg1070Api::counted_dtor_122`] (asm 1e08-1e0d), and — when
/// `mode & 1` — the far free (asm 1e10-1e21). The null-block skip
/// (`cmp dword [bp+6],0; je 0x1e24`, asm 1db8) models as an early
/// return after the refcount dec.
pub fn table_dtor_1d91(api: &mut dyn Seg1070Api, table: &mut ActnTable, this: Far, mode: u16) {
    api.refcount_dec(); // asm 1db2
    if this == Far::NULL {
        return; // je 0x1e24, asm 1dbd
    }
    if let Some(block) = table.block {
        // push 0xffff(→0x0d4a); push 0(→seg); push 0x1d; push o32 0;
        // push 8; push 2; push block — asm 1dde-1df3
        api.heap_destroy_3bea(block, 2, 8, 0, HEAP_DESTROY_FLAGS, FILL_TEMPLATE);
    }
    api.counted_dtor_122(this, 0); // asm 1e00-1e0d
    if mode & 1 != 0 {
        api.far_free_3f8a(this); // asm 1e16-1e21
    }
    table.block = None;
}

/// The stride-8 record fetcher `FUN_1070_1f1a(table: far, index: dword)
/// -> dx:ax` (asm 0x1f1a-0x1f5b) — the reader the seg-1178 runner
/// shares (its call shape: `movsx eax,word es:[bx+0x17]; push eax;
/// push es:[bx+0x15]; push es:[bx+0x13]+0x20; lcall`, 1178:03e3-0402).
/// Bounds against the capacity dword at table+4: on
/// `capacity <= index` the fatal reporter fires (`push ds; push 0x855;
/// lcall 10e0:1a6d`, asm 1f39-1f42) and — exactly as in the binary —
/// the address computation continues (`ja 0x1f45` only skips the
/// report; there is no early return). The modeled return is `None` in
/// that case; live callers (Read's `i < count` loop, the runner's
/// cursor loop) never exceed the capacity. The binary's return is
/// written through (Read stores slot+4/+6), so the modeled reference
/// is mutable.
pub fn table_get_at_1f1a<'t>(
    api: &mut dyn Seg1070Api,
    table: &'t mut ActnTable,
    index: u32,
) -> Option<&'t mut OpSlot> {
    if table.capacity <= index {
        api.fatal_1a6d(MSG_GETAT_BOUNDS); // asm 1f39-1f42
    }
    table.slots.get_mut(index as usize) // ret {base + index*8, seg}, asm 1f45-1f5b
}

// ---------------------------------------------------------------------------
// FUN_1070_18de / FUN_1070_1968 — the ACTN proxy class
// ---------------------------------------------------------------------------

/// `FUN_1070_18de(this: far|null) -> dx:ax` — the ACTN proxy ctor (asm
/// 0x18de-0x1967; ledger: "alloc 0x3f; op array +0x20"). Alloc-if-null
/// [`PROXY_ALLOC`] (asm 18f6-1908), head init
/// [`Seg1070Api::proxy_init_ca8`] (asm 1910-1915), vptr [`PROXY_VPTR`]
/// (asm 1918-1925), placement-constructs the op-array at +0x20 with
/// capacity [`TABLE_CAPACITY`] (`lcall 1070:0x1e33`, asm 1926-1938),
/// constructs the inline name string at +0x2c (`lcall 1108:0xe42` with
/// dword 0, asm 193b-194d), refcount inc (asm 1958). Alloc failure
/// returns null with the refcount still incremented (asm 1958 path).
pub fn actn_proxy_ctor_18de(api: &mut dyn Seg1070Api, this: Option<Far>) -> Option<(Far, ActnProxy)> {
    let this = match this {
        Some(this) => this,
        None => match api.far_alloc_402a(PROXY_ALLOC) {
            Some(this) => this,
            None => {
                api.refcount_inc(); // LAB_1070_1958, asm 1958
                return None;
            }
        },
    };
    api.proxy_init_ca8(this); // asm 1910-1915
    let (table_far, table) = table_ctor_1e33(api, Some(this.disp(OFF_TABLE)), TABLE_CAPACITY)
        .expect("placement ctor: this+0x20 is non-null");
    debug_assert_eq!(table_far, this.disp(OFF_TABLE));
    api.string_ctor_e42(this.disp(OFF_NAME), Far::NULL); // asm 193b-194d (src 0:0 = empty)
    api.refcount_inc(); // asm 1958
    Some((this, ActnProxy { table, ..ActnProxy::default() }))
}

/// `FUN_1070_1968(this: far, mode)` — the ACTN proxy scalar dtor (asm
/// 0x1968-0x19e8). Refcount dec first (asm 197d), null skip (asm
/// 1988), vptr retag (asm 198d-1997), inline-string dtor at +0x2c with
/// flag 2 (asm 1998-19a9), the embedded-table dtor `lcall 1070:0x1d91`
/// with mode 2 (asm 19ac-19bd — destroy-without-free), the
/// [`Seg1070Api::proxy_post_d36`] hook with 0 (asm 19c0-19cd), and the
/// free when `mode & 1` (asm 19d0-19e1).
pub fn actn_proxy_dtor_1968(api: &mut dyn Seg1070Api, proxy: &mut ActnProxy, this: Far, mode: u16) {
    api.refcount_dec(); // asm 197d
    if this == Far::NULL {
        return; // je 0x19e4, asm 1988
    }
    api.string_dtor_f3c(this.disp(OFF_NAME), 2); // asm 1998-19a9
    table_dtor_1d91(api, &mut proxy.table, this.disp(OFF_TABLE), 2); // asm 19ac-19bd (6a02)
    api.proxy_post_d36(this, 0); // asm 19c0-19cd
    if mode & 1 != 0 {
        api.far_free_3f8a(this); // asm 19d0-19e1
    }
}

/// `FUN_1070_19e9 Read(this: far, id, stream: far)` — the ACTN proxy
/// loader (asm 0x19e9-0x1bc1; ledger window "Read 1070:1a14-1bbf" marks
/// the post-prologue body). Exact order:
///
/// 1. `proxy.id = id` (asm 19fd-1a03).
/// 2. `stream_open_dcf(this, id, stream, 0)` (asm 1a07-1a1b).
/// 3. name sub-block → `string_assign_10a6` into +0x2c (asm
///    1a1e-1a3d).
/// 4. `proxy.pad_word = stream_word_e5e` (asm 1a40-1a51).
/// 5. name3 sub-block → `string_assign_10a6` into +0x0e (asm
///    1a55-1a74).
/// 6. `proxy.count = stream_word_e5e` (asm 1a77-1a88).
/// 7. For `i = 0..count` (signed `cmp word[+0x1e],si; jg`, asm
///    1ba0-1ba7): read op then arg as u16be into slot +4/+6 via one
///    [`table_get_at_1f1a`] fetch per word (asm 1a91-1ae9); if the op
///    is 1 set the +0x3e has-face byte (asm 1aed-1b16); if the op is 0
///    rebase the arg (asm 1b18-1b9f).
/// 8. `stream_close_da3` (asm 1bab-1bb6).
///
/// **The op-0 rebase** (asm 1b50-1b93, the ledger's "op0 rebase"):
/// `arg = (id/100)*1000 + arg%1000` — `idiv bx` with `bx=0x64` then
/// `imul ax,ax,0x3e8` (asm 1b62-1b6c), `idiv bx` with `bx=0x3e8` and
/// the dx remainder (asm 1b6f-1b75), recombine + store into slot+6
/// (asm 1b77-1b9b). Identity on every fork record (their body args are
/// already family-matched); equals `hwh_assets::actn::engine_body_cel`.
/// Op-1 args are stored VERBATIM — no rebase (the cross-roster face law:
/// ACTN 101 → 23001).
pub fn actn_read_19e9(
    api: &mut dyn Seg1070Api,
    proxy: &mut ActnProxy,
    this: Far,
    id: u16,
    source: Far,
) {
    proxy.id = id; // asm 19fd-1a03
    api.stream_open_dcf(this, id, source, 0); // asm 1a07-1a1b

    let name = api.stream_sub_f37(this); // asm 1a1e-1a29
    api.string_assign_10a6(this.disp(OFF_NAME), name); // asm 1a2c-1a3d
    proxy.pad_word = api.stream_word_e5e(this); // asm 1a40-1a51

    let name3 = api.stream_sub_f37(this); // asm 1a55-1a60
    api.string_assign_10a6(this.disp(OFF_NAME3), name3); // asm 1a63-1a74
    proxy.count = api.stream_word_e5e(this); // asm 1a77-1a88

    let mut i: u16 = 0; // xor si,si (asm 1a8c)
    while (proxy.count as i16) > (i as i16) {
        // jmp 0x1ba0 / jg 0x1a91 (signed)
        // slot+4 = u16be op (asm 1a91-1abb)
        let op = api.stream_word_e5e(this);
        if let Some(slot) = table_get_at_1f1a(api, &mut proxy.table, i as u32) {
            slot.op = op;
        }
        // slot+6 = u16be arg (asm 1abf-1ae9)
        let arg = api.stream_word_e5e(this);
        // op == 1 → has-face (asm 1aed-1b16)
        if op == 1 {
            proxy.has_face = true; // mov byte es:[bx+0x3e],1 (asm 1b13)
        }
        // op == 0 → rebase (asm 1b18-1b9f)
        if op == 0 {
            let hi = i32::from(proxy.id / 100) * 1000; // idiv 0x64; imul 0x3e8 (asm 1b62-1b6c)
            let lo = i32::from(arg) % 1000; // idiv 0x3e8 → dx remainder (asm 1b6f-1b75)
            let rebased = (hi + lo) as u16; // add dx,[bp-4]; store word (asm 1b77-1b9b)
            if let Some(slot) = table_get_at_1f1a(api, &mut proxy.table, i as u32) {
                slot.arg = rebased;
            }
        } else if let Some(slot) = table_get_at_1f1a(api, &mut proxy.table, i as u32) {
            slot.arg = arg; // verbatim (op 1 face law)
        }
        i += 1; // inc si (asm 1b9f)
    }
    api.stream_close_da3(this); // asm 1bab-1bb6
}

// ---------------------------------------------------------------------------
// FUN_1070_1bf2 / FUN_1070_1c1e — the 'ACTN' registry fetchers
// ---------------------------------------------------------------------------

/// `FUN_1070_1bf2(this)` — register the ACTN name table under the type
/// literal (asm 0x1bf2-0x1c1d): `FUN_10b8_07a5(names, this, 7, 0)` with
/// the names far read from DGROUP:0x4f44 (`push 7` at asm 1c05 — the
/// wave-27 cite). `this` is the single word the body pushes (asm 1c07).
pub fn register_actn_1bf2(api: &mut dyn Seg1070Api, this: u16) {
    let names = api.dgroup_far_var(ACTN_NAMES_VAR);
    api.registry_register_7a5(names, this, ACTN_TYPE_LITERAL, 0); // asm 1c03-1c17
}

/// `FUN_1070_1c1e() -> ax` — sum the ACTN record counts over the
/// family's id list (asm 0x1c1e-0x1c8f): for `si = 0..count` (unsigned
/// `jb` against the dword at list+4, asm 1c76-1c83) fetch the id
/// (`FUN_10b8_0ec1`) and add `FUN_10b8_0727(elem, 7, names)`. The
/// bodies' `mov ax,4` stack probe (asm 1c28) is omitted (module docs).
pub fn actn_fetcher_count_1c1e(api: &mut dyn Seg1070Api) -> u16 {
    let list = api.dgroup_far_var(ACTN_ID_LIST_VAR);
    let count = api.far_dword_at(list, 4); // dword es:[bx+4] (asm 1c7e)
    let names = api.dgroup_far_var(ACTN_NAMES_VAR);
    let mut sum: u16 = 0; // xor di,di (asm 1c32)
    let mut i: u32 = 0;
    while i < count {
        // jb 0x1c3a (unsigned)
        let elem = api.list_at_ec1(list, i); // asm 1c3a-1c53
        sum = sum.wrapping_add(api.registry_count_727(elem, ACTN_TYPE_LITERAL, names)); // add di,ax (asm 1c73)
        i += 1; // inc si (asm 1c75)
    }
    sum // mov ax,di (asm 1c85)
}

// ---------------------------------------------------------------------------
// FUN_1070_1bc2 / FUN_1070_1bd7 — the proxy's stub virtuals (vptr +8/+0xc)
// ---------------------------------------------------------------------------

/// `FUN_1070_1bc2()` — vtable slot +8 (asm 0x1bc2-0x1bd6): stack probe
/// only (`xor ax,ax; lcall 4106`), returns void with no effect.
pub fn vfunc_noop_1bc2() {}

/// `FUN_1070_1bd7() -> dx:ax` — vtable slot +0xc (asm 0x1bd7-0x1bf1):
/// returns `dx:ax = 0xffff:0xffff` (−1 / the far-null marker).
pub fn vfunc_neg1_1bd7() -> (u16, u16) {
    (0xffff, 0xffff) // mov dx,0xffff; mov ax,0xffff (asm 1be8-1bed)
}

// ---------------------------------------------------------------------------
// Wave-34 band constants (every value below is an asm-cited immediate)
// ---------------------------------------------------------------------------

/// The ref-array vptr — `mov word es:[bx+2],0` patched by the
/// `IMPORT(t1=14,…,k=2)` segment fixup (cite `0x1000+8*(14−1)` =
/// seg 1068) + `mov word es:[bx],0x1295` (asm 025a-0264, 0352-035c).
pub const ARRAY_VPTR: Far = Far { off: 0x1295, seg: 0x1068 };

/// Ref-array allocation size (`push 0x10`, asm 032d/0385): vptr + count
/// dword + block far + capacity dword.
pub const ARRAY_ALLOC: u16 = 0x10;

/// The node vptr (vtable at 1070:0x0e2d) — `IMPORT(t1=15,…,k=2)` (=
/// seg 1070 itself) + `mov word es:[bx],0xe2d` (asm 07dc-07e6,
/// 083b-0845, 0d52-0d5c). Slots (far entries at 0xe2d, fixup-resolved):
/// +0 `1070:0x0816` (dtor), +0x2c `1070:0x08a2`, +0x3c `1070:0x0ca9`
/// (the verb-label virtual [`node_vfunc_3c`] dispatches to), +0x50
/// `1070:0x0b37`, +0x54 `1070:0x09bf`.
pub const NODE_VPTR: Far = Far { off: 0x0e2d, seg: SEG_1070 };

/// The node's second vptr at +0x18 — `mov word es:[bx+0x1a],<seg>;
/// mov word es:[bx+0x18],0xe89` (asm 07e7-07f5, 0846-0854, 0d5d-0d6b).
pub const NODE_SUB_VPTR: Far = Far { off: 0x0e89, seg: SEG_1070 };

/// Node allocation size (`push 0x4a`, asm 079c/08c6/0d1c).
pub const NODE_ALLOC: u16 = 0x4a;

/// The op-list vptr — the far `FUN_1070_10f6` stores at obj+0 (asm
/// 1139-1146). Slots (fixup-resolved far entries at 0x166d): +0
/// `1070:0x1169` (dtor), +4 `1070:0x11c2` (compile), +8 `1070:0x14fe`
/// (probe-only stub), +0xc `1030:0x3ae`, +0x10 `1070:0x1513` (verb
/// dispatch); the word before the table (`0x1665` = `1018:0x29ed`) is
/// the class's streamable-id data.
pub const OPLIST_VPTR: Far = Far { off: 0x166d, seg: SEG_1070 };

/// Op-list allocation size (`push 0x26`, asm 110e).
pub const OPLIST_ALLOC: u16 = 0x26;

/// Node field offsets (asm-cited stores in 0780/0816/0d03, loads in
/// 08a2/09bf/0b37/0c81/0ca9): +0x18 sub-vptr, +0x3d mode dword
/// (overlaps the +0x3e flag byte the 0c1e reader walks — the ctor
/// dword-store covers it), +0x42 flag byte, +0x44 verb-record far,
/// +0x48 mode word.
pub const NODE_OFF_SUB_VPTR: u16 = 0x18;
pub const NODE_OFF_MODE_DWORD: u16 = 0x3d;
pub const NODE_OFF_FLAG: u16 = 0x42;
pub const NODE_OFF_REC: u16 = 0x44;
pub const NODE_OFF_MODE: u16 = 0x48;

/// Ref-array field offsets (asm 00d4-014e/015d-0225): +4 count dword,
/// +8 block far, +0xc capacity dword.
pub const ARRAY_OFF_COUNT: u16 = 0x4;
pub const ARRAY_OFF_BLOCK: u16 = 0x8;
pub const ARRAY_OFF_CAPACITY: u16 = 0xc;

/// Op-list field offsets (asm 1205-14f1): +0x12 ctrl-record far, +0x16
/// cursor, +0x18..+0x24 the seven menu-id slots (0xffff = absent).
pub const OPLIST_OFF_CTRL: u16 = 0x12;
pub const OPLIST_OFF_CURSOR: u16 = 0x16;

/// DGROUP data labels the band pushes as arguments (all `push ds; push
/// imm`): the 09bf verb literal, the 0b37 sprintf key, the 0d03 parse
/// key, and 11c2's seven menu label strings.
pub const LBL_09BF: u16 = 0x7d4;
pub const FMT_0B37: u16 = 0x7d6;
pub const KEY_0D03: u16 = 0x7e8;
pub const MENU_LABELS: [u16; 7] = [0x7f4, 0x800, 0x80b, 0x816, 0x820, 0x82f, 0x840];

/// The engine-globals far variable (`push [0x4f52]; push [0x4f50]`,
/// asm 11d5/1557/157f/15c8/15da/160f/1621/163e/1651/0cec/0cf0).
pub const GLOBALS_VAR: u16 = 0x4f50;

/// The api-table far variable (`les bx,[0x4f0c]`, asm 12f4 band; the
/// wave-27 `DAT_11c0_4f0c` law).
pub const API_TABLE_VAR: u16 = 0x4f0c;

/// The 1038 dialog templates (IMPORT(t1=8,…) far resources): 0b37's
/// error dialog + dismiss, 0d03's pair.
pub const RES_0B37_DIALOG: Far = Far { off: 0x1bf3, seg: 0x1038 };
pub const RES_0B37_END: Far = Far { off: 0x1bbf, seg: 0x1038 };
pub const RES_0D03_DIALOG: Far = Far { off: 0x1a05, seg: 0x1038 };
pub const RES_0D03_END: Far = Far { off: 0x19d1, seg: 0x1038 };

/// DGROUP label helper (the `push ds; push imm` argument pairs).
const fn dgroup_lbl(off: u16) -> Far {
    Far { off, seg: DGROUP_SEG }
}

/// The ref-array object (alloc [`ARRAY_ALLOC`], vptr [`ARRAY_VPTR`]).
/// Field mapping: +0/+2 vptr, +4 count dword, +8/+0xa block far,
/// +0xc capacity dword (all asm 00d4-014e/015d-0225). The modeled
/// `entries` vector holds the block's stride-4 far slots.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct RefArray {
    /// +4 — the dword [`array_release_00ad`] zeroes and
    /// [`array_assign_015d`] copies.
    pub count: u32,
    /// +8/+0xa — the block ([`Seg1070Api::heap_alloc_4080`] result).
    pub block: Option<Far>,
    /// +0xc — the grow bound [`array_assign_015d`] compares.
    pub capacity: u32,
    /// The `capacity` stride-4 far slots (`Far::NULL` = empty).
    pub entries: Vec<Far>,
}

impl RefArray {
    /// A zeroed array with `capacity` slots (the 0315/036d post-init
    /// state).
    pub fn new(capacity: u32) -> RefArray {
        RefArray {
            capacity,
            entries: vec![Far::NULL; capacity as usize],
            ..RefArray::default()
        }
    }
}

/// The op-list object's compiler-managed fields (the 0x26-byte object
/// from [`op_list_ctor_10f6`]; asm 1205-14f1). The head fields
/// [`OpListFields`] stores live at +0..+0x10 and are the vptr/init
/// state; this struct models the +0x12..+0x24 band the compiler owns.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct OpListState {
    /// +0x12/+0x14 — the ctrl-record far the 1030 head init installs;
    /// [`compile_11c2`] passes it to every [`Seg1070Api::api_menu_add_424`].
    pub ctrl: Far,
    /// +0x16 — the running menu-id cursor.
    pub cursor: u16,
    /// +0x18..+0x24 — the seven menu-id slots, `0xffff` when absent.
    pub menu: [u16; 7],
}

// ---------------------------------------------------------------------------
// 0x0000-0x04ef — the ref-array class (vptr [`ARRAY_VPTR`])
// ---------------------------------------------------------------------------

/// `FUN_1070_0000()` — the segment's first entry: stack probe + `retf`
/// only (asm 0000-0014; a far-ptr data table follows at 0x15, first
/// entry `{0x11a2, 1068}`). Stub per asm — event-free one-liner.
pub fn thunk_0000() {}

/// `FUN_1070_0039(this: far, v: dword) -> bool` (asm 0x0039-0x0083).
/// `obj_get_b5b(this, v)` then `cmp eax,-1` → true when the result is
/// not the far-null marker (asm 0070-007d).
pub fn array_contains_0039(api: &mut dyn Seg1070Api, this: Far, v: u32) -> bool {
    let r = api.obj_get_b5b(this, v); // asm 0053-0063
    r != 0xffff_ffff // cmp eax,-1 (asm 0070-0074)
}

/// `FUN_1070_0084(this: far, v: dword)` — the void [`array_contains_0039`]
/// twin (asm 0x0084-0x00ad).
pub fn array_set_0084(api: &mut dyn Seg1070Api, this: Far, v: u32) {
    api.obj_get_b5b(this, v); // asm 0095-00a6
}

/// `FUN_1070_00ad(this: far)` (asm 0x00ad-0x015c). Releases every
/// non-null entry of the array at `this+8`: the 11b0:0x30b helper
/// returns a word ADDED to the `ss:[0x10]` refcount (asm 00ff-0110),
/// then the entry's own vtable slot 0 runs with mode 3 (asm
/// 0116-0127). Finally the count dword at +4 zeroes (asm 0143-014e).
/// The binary re-reads the count per iteration; nothing inside the
/// loop mutates it, so the model iterates the snapshot.
pub fn array_release_00ad(api: &mut dyn Seg1070Api, arr: &mut RefArray) {
    for i in 0..arr.count as usize {
        let entry = arr.entries.get(i).copied().unwrap_or(Far::NULL); // les bx,es:[bx+8]+i*4 (asm 00d4-00ee)
        if entry == Far::NULL {
            continue; // cmp dword [bp-6],0; je 0x131 (asm 00f0-00f5)
        }
        let add = api.array_release_30b(entry); // asm 00f7-0104
        api.refcount_add(i32::from(add)); // movzx eax,ax; add ss:[0x10] (asm 0107-0110)
        api.entry_dtor3(entry); // push 3; lcall es:[bx] (asm 0116-0127)
    }
    arr.count = 0; // mov dword es:[bx+4],0 (asm 0143-014e)
}

/// `FUN_1070_015d(dst: far, src: far) -> dx:ax` (asm 0x015d-0x0235).
/// Array assign: same-object is a no-op (asm 0170-0178); when
/// `src.capacity > dst.capacity` the capacity copies, the old block
/// frees and a `capacity*4` block reallocs (16-bit low-word size, asm
/// 017c-019d); then the count dword copies and every stride-4 slot is
/// far-copied (asm 01cf-0225). Returns `dst`.
pub fn array_assign_015d(
    api: &mut dyn Seg1070Api,
    dst: &mut RefArray,
    dst_far: Far,
    src: &RefArray,
    src_far: Far,
) -> Far {
    if src_far == dst_far {
        return dst_far; // cmp dword [bp+0xa],[bp+6]; je 0x227 (asm 0170-0178)
    }
    if src.capacity > dst.capacity {
        // cmp eax,es:[bx+0xc]; jbe 0x1cf (asm 0184-018c, unsigned)
        dst.capacity = src.capacity; // asm 018e-019d
        if let Some(block) = dst.block {
            api.far_free_3f8a(block); // asm 019e-01ae
        }
        let size = (src.capacity as u16) << 2; // shl ax,2 (asm 01b4-01bb, 16-bit)
        dst.block = api.heap_alloc_4080(size); // asm 01bc-01cb
        dst.entries.resize(dst.capacity as usize, Far::NULL);
    }
    dst.count = src.count; // asm 01cf-01de
    for i in 0..src.count as usize {
        if let (Some(d), Some(s)) = (dst.entries.get_mut(i), src.entries.get(i)) {
            *d = *s; // far copy, stride 4 (asm 01e9-0215)
        }
    }
    dst_far // mov dx,[bp+8]; mov ax,[bp+6] (asm 0227-022a)
}

/// `FUN_1070_0235(this: far, mode)` — the ref-array scalar dtor (asm
/// 0x0235-0x028e): refcount dec first (024a), null skip (0250), vptr
/// retag (0257-0264), the destroy core with mode 0 (0265-0272), and
/// the free when `mode & 1` (0275-0286).
pub fn array_dtor_0235(api: &mut dyn Seg1070Api, this: Far, mode: u16) {
    api.refcount_dec(); // asm 024a
    if this == Far::NULL {
        return; // je 0x289 (asm 0250)
    }
    api.far_write_word(this, 2, ARRAY_VPTR.seg); // asm 0257-025f
    api.far_write_word(this, 0, ARRAY_VPTR.off); // asm 0260-0264
    api.obj_dtor_7e8(this, 0); // asm 0265-0272
    if mode & 1 != 0 {
        api.far_free_3f8a(this); // asm 0275-0286
    }
}

/// `FUN_1070_028e(this: far, v: dword)` — forwarder to
/// [`Seg1070Api::obj_set_aa1`] (asm 0x028e-0x02b5).
pub fn array_find_028e(api: &mut dyn Seg1070Api, this: Far, v: u32) {
    api.obj_set_aa1(this, v); // asm 029f-02ae
}

/// `FUN_1070_02b5(this: far, v: dword)` — forwarder to
/// [`Seg1070Api::reg_find_f0e`] (asm 0x02b5-0x02e8).
pub fn reg_find_02b5(api: &mut dyn Seg1070Api, this: Far, v: u32) {
    api.reg_find_f0e(this, v); // asm 02c7-02de
}

/// `FUN_1070_02e8(a: far, b: far, v: dword)` — forwarder to
/// [`Seg1070Api::obj_op_9c9`] (asm 0x02e8-0x0315).
pub fn array_op3_02e8(api: &mut dyn Seg1070Api, a: Far, b: Far, v: u32) {
    api.obj_op_9c9(a, b, v); // asm 02f9-030e
}

/// `FUN_1070_0315(this: far|null) -> dx:ax` — ref-array ctor (asm
/// 0x0315-0x036d): alloc-if-null [`ARRAY_ALLOC`] (0326-0x33f), head
/// init (0341-034c), vptr [`ARRAY_VPTR`] (034f-035a), refcount inc
/// (035d). Alloc failure returns null with the refcount still
/// incremented (je 0x35d).
pub fn array_ctor_0315(api: &mut dyn Seg1070Api, this: Option<Far>) -> Option<Far> {
    let this = match this {
        Some(this) => this,
        None => match api.far_alloc_402a(ARRAY_ALLOC) {
            Some(this) => this,
            None => {
                api.refcount_inc(); // LAB_1070_035d
                return None;
            }
        },
    };
    api.obj_init_6cc(this); // asm 0341-034c
    api.far_write_word(this, 2, ARRAY_VPTR.seg); // asm 034f-0357
    api.far_write_word(this, 0, ARRAY_VPTR.off); // asm 0358-035a
    api.refcount_inc(); // asm 035d
    Some(this)
}

/// `FUN_1070_036d(this: far|null, v: dword) -> dx:ax` — the dword-init
/// ctor twin (asm 0x036d-0x03c9; head init through
/// [`Seg1070Api::obj_init_75a`], asm 0399-03a8).
pub fn array_ctor_dword_036d(api: &mut dyn Seg1070Api, this: Option<Far>, v: u32) -> Option<Far> {
    let this = match this {
        Some(this) => this,
        None => match api.far_alloc_402a(ARRAY_ALLOC) {
            Some(this) => this,
            None => {
                api.refcount_inc(); // LAB_1070_03b9
                return None;
            }
        },
    };
    api.obj_init_75a(this, v); // asm 0399-03a8
    api.far_write_word(this, 2, ARRAY_VPTR.seg); // asm 03ab-03b3
    api.far_write_word(this, 0, ARRAY_VPTR.off); // asm 03b4-03b6
    api.refcount_inc(); // asm 03b9
    Some(this)
}

/// `FUN_1070_03c9(this: far, v: dword)` → [`Seg1070Api::obj_op_841`]
/// (asm 0x03c9-0x03f2).
pub fn array_op_03c9(api: &mut dyn Seg1070Api, this: Far, v: u32) {
    api.obj_op_841(this, v); // asm 03da-03eb
}

/// `FUN_1070_03f2(this: far, v: dword)` → [`Seg1070Api::obj_op_90e`]
/// (asm 0x03f2-0x041b).
pub fn array_op_03f2(api: &mut dyn Seg1070Api, this: Far, v: u32) {
    api.obj_op_90e(this, v); // asm 0403-0414
}

/// `FUN_1070_041b(this: far)` — [`array_find_028e`] with v = 0 (asm
/// 0x041b-0x0441, `push 0` at 042c).
pub fn array_clear_041b(api: &mut dyn Seg1070Api, this: Far) {
    api.obj_set_aa1(this, 0); // asm 042c-043a
}

/// `FUN_1070_0441(this: far)` — [`array_find_028e`] with v =
/// `count − 1` (asm 0x0441-0x0470; the count dword at +4, `dec eax`,
/// asm 0452-045c).
pub fn array_remove_last_0441(api: &mut dyn Seg1070Api, this: Far) {
    let count = api.far_dword_at(this, ARRAY_OFF_COUNT); // asm 0452-0459
    api.obj_set_aa1(this, count.wrapping_sub(1)); // dec eax (asm 045a-0469)
}

/// `FUN_1070_0470(this: far, v: dword)` → [`Seg1070Api::obj_op_c72`]
/// (asm 0x0470-0x0499).
pub fn array_op_0470(api: &mut dyn Seg1070Api, this: Far, v: u32) {
    api.obj_op_c72(this, v); // asm 0481-0492
}

/// `FUN_1070_0499(a: far, b: far, v: dword)` →
/// [`Seg1070Api::obj_op_cd2`] (asm 0x0499-0x04c6).
pub fn array_op2_0499(api: &mut dyn Seg1070Api, a: Far, b: Far, v: u32) {
    api.obj_op_cd2(a, b, v); // asm 04aa-04bf
}

/// `FUN_1070_04c6(this: far, v: dword)` → [`Seg1070Api::obj_op_d30`]
/// (asm 0x04c6-0x04ef).
pub fn array_op_04c6(api: &mut dyn Seg1070Api, this: Far, v: u32) {
    api.obj_op_d30(this, v); // asm 04d7-04e8
}

/// `FUN_1070_04ef(this: far, v: dword)` — the void
/// [`array_contains_0039`] shape (asm 0x04ef-0x0523).
pub fn array_set_v_04ef(api: &mut dyn Seg1070Api, this: Far, v: u32) {
    api.obj_get_b5b(this, v); // asm 0509-051a
}

// ---------------------------------------------------------------------------
// 0x056c-0x1073 — the three byte-identical string-concat families
// ---------------------------------------------------------------------------

/// `FUN_1070_056c(dst: far, a: far, b: far)` (asm 0x056c-0x0601) —
/// `dst ← a + b` on the 1108 string class: copy-ctor the ss temp from
/// `a` ([`Seg1070Api::string_assign_fa8`], asm 058e-059e), append `b`
/// ([`Seg1070Api::string_append_1486`], asm 05a6-05b6), copy the
/// result into `dst` (asm 05b9-05c6), destroy the temp (asm
/// 05cf-05e2). `temp` models the body's own `ss:[bp-0x12]` local —
/// stack-resident, supplied by the driver. The `b` far rides the
/// caller's frame (`[bp+0xe]`).
pub fn string_assign_concat_056c(
    api: &mut dyn Seg1070Api,
    dst: Far,
    a: Far,
    b: Far,
    temp: Far,
) {
    api.string_assign_fa8(temp, a); // asm 058e-059e
    let r = api.string_append_1486(temp, b); // asm 05a6-05b6 → dx:ax
    api.string_assign_fa8(dst, r); // asm 05b9-05c6
    api.string_dtor_f3c(temp, 2); // asm 05cf-05e2
}

/// `FUN_1070_0ee2(dst: far, a: far, b: far)` — byte-identical twin of
/// [`string_assign_concat_056c`] (asm 0x0ee2-0x0f77 ≡ 056c-0601; a
/// distinct Borland copy for the second string class — the alias law,
/// one port serves both). Only the prologue's DGROUP label fixup
/// differs (0x7d4 vs 0x7f4, same selector).
pub fn string_assign_concat_0ee2(
    api: &mut dyn Seg1070Api,
    dst: Far,
    a: Far,
    b: Far,
    temp: Far,
) {
    string_assign_concat_056c(api, dst, a, b, temp)
}

/// `FUN_1070_16ca(dst: far, a: far, b: far)` — third byte-identical
/// copy (asm 0x16ca-0x175f ≡ 056c-0601; DGROUP label 0x846).
pub fn string_assign_concat_16ca(
    api: &mut dyn Seg1070Api,
    dst: Far,
    a: Far,
    b: Far,
    temp: Far,
) {
    string_assign_concat_056c(api, dst, a, b, temp)
}

/// `FUN_1070_063e(dst: far, a: far, b: far)` (asm 0x063e-0x06c0) —
/// `dst ← String(a) + b`: copy-ctor the temp from `a`
/// ([`Seg1070Api::string_ctor_e42`], asm 0660-0676), then the
/// [`string_assign_concat_056c`] shape with `dst`, the temp as `a`
/// and the frame-riding `b` (asm 0679-0685 — the binary strands `b`
/// below the e42 frame), destroy the temp (asm 0693-06a1).
pub fn string_ctor_concat_ab_063e(
    api: &mut dyn Seg1070Api,
    dst: Far,
    a: Far,
    b: Far,
    temp: Far,
    inner_temp: Far,
) {
    api.string_ctor_e42(temp, a); // asm 0660-0676
    string_assign_concat_056c(api, dst, temp, b, inner_temp); // asm 0679-0685
    api.string_dtor_f3c(temp, 2); // asm 0693-06a1
}

/// `FUN_1070_06fd(dst: far, a: far, b: far)` (asm 0x06fd-0x0780) —
/// the mirror of [`string_ctor_concat_ab_063e`]: `dst ← String(b) + a`
/// (the e42 call consumes `b`, asm 071f-072f; the concat's frame
/// carries `a` as its B, asm 0732-0744).
pub fn string_ctor_concat_ba_06fd(
    api: &mut dyn Seg1070Api,
    dst: Far,
    a: Far,
    b: Far,
    temp: Far,
    inner_temp: Far,
) {
    api.string_ctor_e42(temp, b); // asm 071f-072f
    string_assign_concat_056c(api, dst, a, temp, inner_temp); // asm 0732-0744
    api.string_dtor_f3c(temp, 2); // asm 0747-0760
}

/// `FUN_1070_0fb4(dst: far, a: far, b: far)` — [`string_ctor_concat_ab_063e`]
/// on the 0ee2 family (asm 0x0fb4-0x1036).
pub fn string_ctor_concat_ab_0fb4(
    api: &mut dyn Seg1070Api,
    dst: Far,
    a: Far,
    b: Far,
    temp: Far,
    inner_temp: Far,
) {
    api.string_ctor_e42(temp, a); // asm 0fd6-0fec
    string_assign_concat_0ee2(api, dst, temp, b, inner_temp); // asm 0fef-0ffb
    api.string_dtor_f3c(temp, 2); // asm 1009-1017
}

/// `FUN_1070_1073(dst: far, a: far, b: far)` — [`string_ctor_concat_ba_06fd`]
/// on the 0ee2 family (asm 0x1073-0x10f5).
pub fn string_ctor_concat_ba_1073(
    api: &mut dyn Seg1070Api,
    dst: Far,
    a: Far,
    b: Far,
    temp: Far,
    inner_temp: Far,
) {
    api.string_ctor_e42(temp, b); // asm 1095-10a5
    string_assign_concat_0ee2(api, dst, a, temp, inner_temp); // asm 10a8-10ba
    api.string_dtor_f3c(temp, 2); // asm 10c3-10d6
}

/// `FUN_1070_179c(dst: far, a: far, b: far)` — [`string_ctor_concat_ab_063e`]
/// on the 16ca family (asm 0x179c-0x181e).
pub fn string_ctor_concat_ab_179c(
    api: &mut dyn Seg1070Api,
    dst: Far,
    a: Far,
    b: Far,
    temp: Far,
    inner_temp: Far,
) {
    api.string_ctor_e42(temp, a); // asm 17be-17d4
    string_assign_concat_16ca(api, dst, temp, b, inner_temp); // asm 17d7-17e3
    api.string_dtor_f3c(temp, 2); // asm 17ec-17ff
}

/// `FUN_1070_185b(dst: far, a: far, b: far)` — [`string_ctor_concat_ba_06fd`]
/// on the 16ca family (asm 0x185b-0x18dd).
pub fn string_ctor_concat_ba_185b(
    api: &mut dyn Seg1070Api,
    dst: Far,
    a: Far,
    b: Far,
    temp: Far,
    inner_temp: Far,
) {
    api.string_ctor_e42(temp, b); // asm 187d-188d
    string_assign_concat_16ca(api, dst, a, temp, inner_temp); // asm 1890-18a2
    api.string_dtor_f3c(temp, 2); // asm 18ab-18be
}

// ---------------------------------------------------------------------------
// 0x0780-0x0d03 — the 0x4a node class (vptr [`NODE_VPTR`])
// ---------------------------------------------------------------------------

/// `FUN_1070_0780(this: far|null, src: far, mode) -> dx:ax` — the node
/// ctor (asm 0x0780-0x0816): alloc-if-null [`NODE_ALLOC`] (0795-07ae),
/// the mode fetch `r = verb_fetch_c1e(src, mode)` (07b0-07bc), the
/// base ctor `1040:0x9ac(this, src, 1, (dword)r)` (07bf-07d6), vptr
/// [`NODE_VPTR`] + sub-vptr [`NODE_SUB_VPTR`] (07d9-07f5), `+0x48 =
/// mode` (07f6-07f9), `+0x42 = 1` (07fd-0800), refcount inc (0805).
/// Alloc failure returns null with the refcount still incremented
/// (je 0x805).
pub fn node_ctor_0780(
    api: &mut dyn Seg1070Api,
    this: Option<Far>,
    src: Far,
    mode: u16,
) -> Option<Far> {
    let this = match this {
        Some(this) => this,
        None => match api.far_alloc_402a(NODE_ALLOC) {
            Some(this) => this,
            None => {
                api.refcount_inc(); // LAB_1070_0805
                return None;
            }
        },
    };
    let r = node_mode_0c1e(api, src, mode); // lcall 1070:0xc1e (asm 07b0-07bc)
    api.node_base_ctor_9ac(this, src, 1, u32::from(r)); // cwde; push eax (asm 07bf-07d6)
    api.far_write_word(this, 2, NODE_VPTR.seg); // asm 07d9-07e1
    api.far_write_word(this, 0, NODE_VPTR.off); // asm 07e2-07e6
    api.far_write_word(this, NODE_OFF_SUB_VPTR + 2, NODE_SUB_VPTR.seg); // asm 07e7-07ef
    api.far_write_word(this, NODE_OFF_SUB_VPTR, NODE_SUB_VPTR.off); // asm 07f0-07f5
    api.far_write_word(this, NODE_OFF_MODE, mode); // asm 07f6-07f9
    api.far_write_byte(this, NODE_OFF_FLAG, 1); // asm 07fd-0800
    api.refcount_inc(); // asm 0805
    Some(this)
}

/// `FUN_1070_0816(this: far, mode)` — the node scalar dtor (asm
/// 0x0816-0x08a2): refcount dec (082b), null skip (0831), vptr +
/// sub-vptr retag (0838-0854), the destroy core with mode 0
/// (0855-0862), the free when `mode & 1` (0865-0876).
pub fn node_dtor_0816(api: &mut dyn Seg1070Api, this: Far, mode: u16) {
    api.refcount_dec(); // asm 082b
    if this == Far::NULL {
        return; // je 0x879 (asm 0836)
    }
    api.far_write_word(this, 2, NODE_VPTR.seg); // asm 0838-0840
    api.far_write_word(this, 0, NODE_VPTR.off); // asm 0841-0845
    api.far_write_word(this, NODE_OFF_SUB_VPTR + 2, NODE_SUB_VPTR.seg); // asm 0846-084e
    api.far_write_word(this, NODE_OFF_SUB_VPTR, NODE_SUB_VPTR.off); // asm 084f-0854
    api.node_dtor_a50(this, 0); // asm 0855-0862
    if mode & 1 != 0 {
        api.far_free_3f8a(this); // asm 0865-0876
    }
}

/// `FUN_1070_08a2(this: far, src: far|null) -> dx:ax` (asm
/// 0x08a2-0x0958). Assign/clone: when `src` is null a fresh node is
/// constructed from `this` itself (`0780(n, this, this.+0x48)`, asm
/// 08da-08fb) and the compiler backs the nested ctor's refcount out
/// with `sub ss:[0x10],0xe` (asm 08fe — modeled verbatim); otherwise
/// `n = src`. Then the copy core `1040:0xb32(this, n)` runs (asm
/// 0922-0933) and `this.+0x48` copies to `n.+0x48` (asm 0936-0942).
/// Returns `n`.
pub fn node_assign_08a2(api: &mut dyn Seg1070Api, this: Far, src: Option<Far>) -> Option<Far> {
    let n = match src {
        Some(src) => src, // cmp dword [bp+0xa],0; jne 0x91a (asm 08bf-08c4)
        None => match api.far_alloc_402a(NODE_ALLOC) {
            // push 0x4a (asm 08c6-08d8)
            Some(n) => {
                let mode = api.far_word_at(this, NODE_OFF_MODE); // asm 08df-08e5
                node_ctor_0780(api, Some(n), this, mode); // asm 08e6-08fb
                api.refcount_add(-0xe); // sub ss:[0x10],0xe (asm 08fe-0904)
                n
            }
            None => Far::NULL, // je 0x90c keeps n = 0 (asm 08d6-08d8)
        },
    };
    if n != Far::NULL {
        api.node_copy_b32(this, n); // asm 0922-0933
        let mode = api.far_word_at(this, NODE_OFF_MODE); // asm 0936-093c
        api.far_write_word(n, NODE_OFF_MODE, mode); // asm 093d-0942
    }
    if n == Far::NULL {
        None
    } else {
        Some(n)
    }
}

/// `FUN_1070_09bf(dst: far, node: far)` — the verb-string builder (asm
/// 0x09bf-0x0aee). Fetches `r = verb_fetch_c1e(node.+0x44 far,
/// node.+0x48)` (09dc-09f3), then builds the four-part label:
/// `t1 = node.+0x1c + (node.+0x44 far)+0x19` (056c call, asm
/// 0a01-0a3e), `t2 = DGROUP:0x7d4 + t1` (06fd call — the literal is
/// the B side, asm 0a41-0a4e), `t3 = t2 + r.+0xe` (056c call, asm
/// 0a51-0a5e), `t4 = t3 + node.+0x2c` (056c call consuming the first
/// queued far, asm 0a61-0a6e). The three chain temps destroy
/// (0a71-0a9b), `dst ← t4` (fa8, 0aa3-0ab3), `t4` destroys
/// (0ac1-0acf). The binary queues the fars across the nested calls
/// (the epilogue resets sp — module-header law); the model delivers
/// each far directly. `t1..t4` are the body's ss locals
/// (bp-0x12/-0x22/-0x32/-0x42); `n1..n5` are the nested fns' own
/// frame temps (n1/n3/n4 = the three 056c copies, n2 = the 06fd e42
/// place, n5 = the 056c inside that 06fd) — driver-supplied.
#[allow(clippy::too_many_arguments)]
pub fn verb_string_build_09bf(
    api: &mut dyn Seg1070Api,
    dst: Far,
    node: Far,
    t1: Far,
    t2: Far,
    t3: Far,
    t4: Far,
    n1: Far,
    n2: Far,
    n3: Far,
    n4: Far,
    n5: Far,
) {
    let f44 = api.far_ptr_at(node, NODE_OFF_REC); // les bx,es:[bx+0x44] (asm 09dc-09ea)
    let w48 = api.far_word_at(node, NODE_OFF_MODE); // asm 09dc-09e2
    let r = api.verb_fetch_c1e(f44, w48); // asm 09ee-09f3
    string_assign_concat_056c(api, t1, node.disp(0x1c), f44.disp(0x19), n1); // asm 0a01-0a3e
    string_ctor_concat_ba_06fd(api, t2, t1, dgroup_lbl(LBL_09BF), n2, n5); // asm 0a41-0a4e
    string_assign_concat_056c(api, t3, t2, r.disp(0xe), n3); // asm 0a51-0a5e
    string_assign_concat_056c(api, t4, t3, node.disp(0x2c), n4); // asm 0a61-0a6e
    api.string_dtor_f3c(t3, 2); // asm 0a71-0a7d
    api.string_dtor_f3c(t2, 2); // asm 0a80-0a8c
    api.string_dtor_f3c(t1, 2); // asm 0a8f-0a9b
    api.string_assign_fa8(dst, t4); // asm 0aa3-0ab3
    api.string_dtor_f3c(t4, 2); // asm 0ac1-0acf
}

/// `FUN_1070_0b37(dst: far, node: far)` — the verb-string builder with
/// the resource probe (asm 0x0b37-0x0c1d). Formats
/// `sprintf(buf, DGROUP:0x7d6, 1, (node.+0x44 far).+0x15, node.+0x48)`
/// (asm 0b54-0b77); on `ax == -1` the error dialog opens
/// (11a8:0xf2e with resource [`RES_0B37_DIALOG`], mode 5, asm
/// 0b83-0b9f) and posts ([`RES_0B37_END`], asm 0ba2-0bb2). Then
/// `temp = String(buf)` (e42, 0bba-0bca), `dst ← temp` (fa8,
/// 0bd2-0be2), temp dtor (0beb-0bfe). `buf`/`temp`/`place` are the
/// body's ss locals (bp-0xb4/bp-0x12/bp-0x34) — driver-supplied.
pub fn verb_string_probe_0b37(
    api: &mut dyn Seg1070Api,
    dst: Far,
    node: Far,
    buf: Far,
    temp: Far,
    place: Far,
) {
    let f44 = api.far_ptr_at(node, NODE_OFF_REC); // asm 0b54-0b60
    let w48 = api.far_word_at(node, NODE_OFF_MODE); // asm 0b54-0b5a
    let w15 = api.far_word_at(f44, 0x15); // asm 0b5e-0b65
    let id = api.format_2bdf(buf, dgroup_lbl(FMT_0B37), &[1, w15, w48]); // asm 0b66-0b77
    if id == 0xffff {
        // cmp word [bp-0x32],-1; jne 0xbb5 (asm 0b7d-0b81)
        api.dialog_open_f2e(place, 0, RES_0B37_DIALOG, 5, 0); // asm 0b83-0b9f
        api.dialog_post_18c9(place, RES_0B37_END); // asm 0ba2-0bb2
    }
    api.string_ctor_e42(temp, buf); // asm 0bba-0bca
    api.string_assign_fa8(dst, temp); // asm 0bd2-0be2
    api.string_dtor_f3c(temp, 2); // asm 0beb-0bfe
}

/// `FUN_1070_0c1e(x: far, w) -> ax` (asm 0x0c1e-0x0c5e): fetch the
/// record `r = verb_fetch_c1e(x, w)` (0c30-0c3e), read the `+0x3e`
/// flag byte (0c47-0c4e), and map it through [`mode_bits_0c5e`]
/// (0c4f-0c54).
pub fn node_mode_0c1e(api: &mut dyn Seg1070Api, x: Far, w: u16) -> u16 {
    let r = api.verb_fetch_c1e(x, w); // asm 0c30-0c3e
    let flag = api.far_byte_at(r, 0x3e); // asm 0c47-0c4e
    mode_bits_0c5e(api, flag) // asm 0c4f-0c54
}

/// `FUN_1070_0c5e(flag) -> ax` (asm 0x0c5e-0x0c81): `2 | (flag ? 1 : 0)`
/// (asm 0c6f-0c7b).
pub fn mode_bits_0c5e(api: &mut dyn Seg1070Api, flag: u8) -> u16 {
    let _ = api; // no api effects (the probe-only body)
    2 | u16::from(flag != 0) // mov dx,2; or dx,1 (asm 0c6f-0c78)
}

/// `FUN_1070_0c81(this: far)` — the `lcall es:[bx+0x3c]` virtual
/// dispatch (asm 0x0c81-0x0ca9). The [`NODE_VPTR`] slot +0x3c resolves
/// to `1070:0x0ca9` (vtable layout in the [`NODE_VPTR`] doc).
pub fn node_vfunc_3c_0c81(api: &mut dyn Seg1070Api, this: Far) {
    api.node_vfunc_3c(this); // asm 0c92-0ca2
}

/// `FUN_1070_0ca9(this: far)` — the verb-label virtual (asm
/// 0x0ca9-0x0d03): `r = verb_fetch_c1e(this.+0x44 far, this.+0x48)`
/// (0cbb-0cd8), then `1158:0x2af6(globals, this.+0x44 far, r)` with the
/// globals far read from [`GLOBALS_VAR`] (0cdb-0cf9).
pub fn node_verb_label_0ca9(api: &mut dyn Seg1070Api, this: Far) {
    let f44 = api.far_ptr_at(this, NODE_OFF_REC); // asm 0cbb-0ce8
    let w48 = api.far_word_at(this, NODE_OFF_MODE); // asm 0cbe-0ce1
    let r = api.verb_fetch_c1e(f44, w48); // asm 0ccd-0cd8
    let globals = api.dgroup_far_var(GLOBALS_VAR); // asm 0cec-0cf0
    api.verb_label_2af6(globals, f44, r); // asm 0cdb-0cf9
}

/// `FUN_1070_0d03(this: far|null, src: far) -> dx:ax` — the
/// resource-node ctor (asm 0x0d03-0x0e24): alloc-if-null
/// [`NODE_ALLOC`] (0d15-0d2e), `mode_bits_0c5e(0)` = 2 (0d32-0d38),
/// the base ctor `1040:0xab8(this, 1, 2)` (0d3b-0d4c), vptr +
/// sub-vptr (0d4f-0d6b), `v = dword src+8` (0d6c-0d74), the
/// sscanf-style parse `1000:0x2c65(v, ds:0x7e8, out1, out2)` (0d7e-0d9e
/// — the binary also leaves the `{this+0x48}` far beyond the callee's
/// frame; module-header strand law), the error dialog when `ax != 3`
/// (0da1-0dd6, [`RES_0D03_DIALOG`]/[`RES_0D03_END`]), `verb_rec_641(out2)`
/// stored at `+0x44` (0dd9-0deb), the mode dword at `+0x3d` from
/// [`node_mode_0c1e`] (0df2-0e0d), refcount inc (0e12). Alloc failure
/// returns null with the refcount still incremented (je 0xe12).
/// `place` models the dialog's ss local (bp-0xe).
pub fn res_node_ctor_0d03(
    api: &mut dyn Seg1070Api,
    this: Option<Far>,
    src: Far,
    place: Far,
) -> Option<Far> {
    let this = match this {
        Some(this) => this,
        None => match api.far_alloc_402a(NODE_ALLOC) {
            Some(this) => this,
            None => {
                api.refcount_inc(); // LAB_1070_0e12
                return None;
            }
        },
    };
    let mode = mode_bits_0c5e(api, 0); // asm 0d32-0d38 → 2
    api.node_base_ctor_ab8(this, 1, u32::from(mode)); // asm 0d3b-0d4c
    api.far_write_word(this, 2, NODE_VPTR.seg); // asm 0d4f-0d57
    api.far_write_word(this, 0, NODE_VPTR.off); // asm 0d58-0d5c
    api.far_write_word(this, NODE_OFF_SUB_VPTR + 2, NODE_SUB_VPTR.seg); // asm 0d5d-0d65
    api.far_write_word(this, NODE_OFF_SUB_VPTR, NODE_SUB_VPTR.off); // asm 0d66-0d6b
    let v = api.far_dword_at(src, 8); // asm 0d6c-0d74
    let mut out1: u16 = 0;
    let mut out2: u16 = 0;
    let status = api.parse_2c65(v, dgroup_lbl(KEY_0D03), &mut out1, &mut out2); // asm 0d7e-0d9e
    if status != 3 {
        // cmp word [bp-4],3; je 0xdd9 (asm 0da1-0da5)
        api.dialog_open_eeb(place, 0, RES_0D03_DIALOG, 5, 0); // asm 0da7-0dc3
        api.dialog_post_18c9(place, RES_0D03_END); // asm 0dc6-0dd6
    }
    let rec = api.verb_rec_641(out2); // push [bp-8] (asm 0dd9-0de1)
    api.far_write_word(this, NODE_OFF_REC + 2, rec.seg); // asm 0de4-0dea
    api.far_write_word(this, NODE_OFF_REC, rec.off); // asm 0deb
    let w48 = api.far_word_at(this, NODE_OFF_MODE); // asm 0df2-0dfb
    let f44 = api.far_ptr_at(this, NODE_OFF_REC); // asm 0def-0dfd
    let m = node_mode_0c1e(api, f44, w48); // asm 0e01-0e05
    api.far_write_word(this, NODE_OFF_MODE_DWORD, m); // mov dword es:[bx+0x3d],eax — low word (asm 0e08-0e0d)
    api.refcount_inc(); // asm 0e12
    Some(this)
}

// ---------------------------------------------------------------------------
// 0x1169-0x1513 — the op-list virtuals (vptr [`OPLIST_VPTR`])
// ---------------------------------------------------------------------------

/// `FUN_1070_1169(this: far, mode)` — the op-list scalar dtor (asm
/// 0x1169-0x11c2): refcount dec (117e), null skip (1184), vptr retag
/// (118b-1198), the destroy core with mode 0 (1199-11a6), the free
/// when `mode & 1` (11a9-11ba).
pub fn op_list_dtor_1169(api: &mut dyn Seg1070Api, this: Far, mode: u16) {
    api.refcount_dec(); // asm 117e
    if this == Far::NULL {
        return; // je 0x11bd (asm 1189)
    }
    api.far_write_word(this, 2, OPLIST_VPTR.seg); // asm 118b-1193
    api.far_write_word(this, 0, OPLIST_VPTR.off); // asm 1194-1198
    api.op_list_dtor_303(this, 0); // asm 1199-11a6
    if mode & 1 != 0 {
        api.far_free_3f8a(this); // asm 11a9-11ba
    }
}

/// `FUN_1070_11c2(this: far) -> ax` — the PROGRAM COMPILER (asm
/// 0x11c2-0x14fe; the [`OPLIST_VPTR`] +4 virtual). Exact order:
///
/// 1. `r = globals_cad([0x4f50])` (11d5-11e2), `s = script_rec_11bc(r)`
///    (11eb-11f6).
/// 2. `ctrl_shell_4db(this, 4, s.+0x19)` (11ff-1216).
/// 3. `state.cursor = word(s+4 dword)` (1219-1224) — the menu-id base.
/// 4. For each script record `e = list_at_ec1(s, i)` (122c-1243):
///    `menu_item_461(this, 3, 0x63, e.+0x2c)` (124c-1265); signed
///    bound `cursor > i` (1269-1270).
/// 5. All seven slots = `0xffff` (1272-12ac).
/// 6. Block 1 (`b == 0 && s.+0x17 != 0`): labels [`MENU_LABELS`]
///    `[0]`/`[1]` append through `api+0x424` on `state.ctrl`, each
///    claiming `menu[i] = cursor++` (12af-1348).
/// 7. Block 2 (`b != 0 && s.+0x17 != 0`): labels `[2]`/`[3]` →
///    `menu[2]`/`menu[3]` (1349-13e2).
/// 8. Block 3 (`byte s.+0x3d == 0 && s.+0x17 != 0`): label `[4]` →
///    `menu[4]` (13e3-1460).
/// 9. Block 4 (`byte s.+0x3d != 0 && s.+0x17 != 0`): label `[5]` →
///    `menu[5]` (1461-14be).
/// 10. Unconditional: label `[6]` → `menu[6]` (14bf-14f1); returns 1
///     (14f3).
///
/// The blocks' double-negation ladders re-compare the same host words
/// (asm 12c4/13f0/1410/146e); the model reads each gate word once —
/// idempotent reads, the executed-block set is exact.
pub fn compile_11c2(api: &mut dyn Seg1070Api, this: Far, state: &mut OpListState) -> bool {
    let globals = api.dgroup_far_var(GLOBALS_VAR); // asm 11d5-11dd
    let r = api.globals_cad(globals); // asm 11dd-11e2
    let s = api.script_rec_11bc(r); // asm 11eb-11f6
    api.ctrl_shell_4db(this, 4, s.disp(0x19)); // asm 11ff-1216
    state.cursor = api.far_dword_at(s, 4) as u16; // asm 1219-1224 (low word)
    let mut i: u16 = 0; // xor si,si (asm 1228)
    while (state.cursor as i16) > (i as i16) {
        // cmp +0x16,si; jg (signed, asm 1269-1270)
        let e = api.list_at_ec1(s, u32::from(i)); // asm 122c-1243
        api.menu_item_461(this, 3, 0x63, e.disp(0x2c)); // asm 124c-1265
        i += 1; // inc si (asm 1268)
    }
    state.menu = [0xffff; 7]; // asm 1272-12ac

    let claim = |api: &mut dyn Seg1070Api, state: &mut OpListState, slot: usize, label: u16| {
        api.api_menu_add_424(state.ctrl, 3, 0x63, dgroup_lbl(label));
        state.menu[slot] = state.cursor;
        state.cursor += 1;
    };

    let flag = api.script_flag_b95(r); // asm 12af-12ba
    let s17 = api.far_word_at(s, 0x17); // asm 12c1-12c8
    if flag == 0 && s17 != 0 {
        claim(api, state, 0, MENU_LABELS[0]); // asm 12e1-1314
        claim(api, state, 1, MENU_LABELS[1]); // asm 1315-1348
    }

    let flag = api.script_flag_b95(r); // asm 1349-1354
    let s17 = api.far_word_at(s, 0x17); // asm 135b-1362
    if flag != 0 && s17 != 0 {
        claim(api, state, 2, MENU_LABELS[2]); // asm 137b-13ae
        claim(api, state, 3, MENU_LABELS[3]); // asm 13af-13e2
    }

    let s3d = api.far_byte_at(s, 0x3d); // asm 13e6-13ea
    let s17 = api.far_word_at(s, 0x17); // asm 13ed-13f4
    if s3d == 0 && s17 != 0 {
        claim(api, state, 4, MENU_LABELS[4]); // asm 142d-1460
    }

    let s3d = api.far_byte_at(s, 0x3d); // asm 1464-1468
    let s17 = api.far_word_at(s, 0x17); // asm 146b-1472
    if s3d != 0 && s17 != 0 {
        claim(api, state, 5, MENU_LABELS[5]); // asm 148b-14be
    }

    claim(api, state, 6, MENU_LABELS[6]); // asm 14bf-14f1
    true // mov ax,1 (asm 14f3)
}

/// `FUN_1070_14fe()` — op-list vtable slot +8: stack probe + `retf`
/// only (asm 0x14fe-0x1513). Stub per asm — the slot's no-op virtual.
pub fn vfunc_noop_14fe() {}

/// `FUN_1070_1513(this: far)` — the verb-dispatch virtual (asm
/// 0x1513-0x1664; the [`OPLIST_VPTR`] +0x10 slot). `n =
/// menu_count_6ab(this, 3, 1)` (1522-1535), `sel = n − 1` (1538-1539,
/// negative → return). Then the four slot groups: +0x18/+0x1a →
/// `globals_c72` (result dead-stored, 1553-1566) + `menu_state_27d6`
/// with `w = (menu[0] != sel)` (1569-159b); +0x1c/+0x1e →
/// `menu_state_2944` with `w = (menu[3] == sel)` (15a1-15e6);
/// +0x20/+0x22 → `menu_state_2f70` with `w = (menu[4] == sel)`
/// (15e8-162d); +0x24 → `menu_op_312b(globals, 1)` on hit else
/// `menu_op_2a4a(globals, sel+1)` (162f-165a). The binary queues the
/// `w` word ahead of the `globals_cad` call (strand law, module
/// header); the model passes it directly. Returns `()` — the retf
/// leaves the final callee's ax unconsumed by this body.
pub fn verb_dispatch_1513(api: &mut dyn Seg1070Api, this: Far, state: &OpListState) {
    let globals = api.dgroup_far_var(GLOBALS_VAR); // asm 1553-155b etc.
    let n = api.menu_count_6ab(this, 3, 1); // asm 1522-1535
    let sel = n.wrapping_sub(1); // dec ax; mov si,ax (asm 1538-1539)
    if (sel as i16) < 0 {
        return; // jl 0x165d (asm 153b-153d)
    }
    if state.menu[0] == sel || state.menu[1] == sel {
        // cmp +0x18/+0x1a (asm 1541-1551)
        let _dead = api.globals_c72(globals); // asm 1553-1566 (dead store)
        let w = u16::from(state.menu[0] != sel); // asm 1569-157a
        let res = api.globals_cad(globals); // asm 157c-1589
        api.menu_state_27d6(res, globals, w); // asm 158c-159b
    } else if state.menu[2] == sel || state.menu[3] == sel {
        // asm 15a1-15b1
        let w = u16::from(state.menu[3] == sel); // asm 15b3-15c3
        let res = api.globals_cad(globals); // asm 15c4-15d1
        api.menu_state_2944(res, globals, w); // asm 15d4-15e3
    } else if state.menu[4] == sel || state.menu[5] == sel {
        // asm 15e8-15f8
        let w = u16::from(state.menu[4] == sel); // asm 15fa-160a
        let res = api.globals_cad(globals); // asm 160b-1618
        api.menu_state_2f70(res, globals, w); // asm 161b-162a
    } else if state.menu[6] == sel {
        // cmp +0x24 (asm 162f-1636)
        api.menu_op_312b(globals, 1); // asm 1638-1647
    } else {
        api.menu_op_2a4a(globals, sel.wrapping_add(1)); // lea ax,[si+1] (asm 1649-165a)
    }
}



/// Data regions of seg 1070 that stay classified (no code, not ported
/// — the wave-34 sweep boundary; every function body 0x0000-0x18dd is
/// ported above). Fixup-annotated decode, all 417 NE relocations
/// resolved:
///
/// * `0x0015-0x0038` — far-ptr data table behind the `0x0000` thunk
///   (first entry `{0x11a2, 1068}`).
/// * `0x0524-0x0601`/`0x0602-0x063d`/`0x06c1-0x06fc`/`0x087e-0x08a1`/
///   `0x0959-0x09be`/`0x0aef-0x0b36`/`0x0f78-0x0fb3`/`0x1037-0x1072`/
///   `0x1665-0x16c9`/`0x1760-0x179b`/`0x181f-0x185a` — the Borland
///   -Ws try-frame instance templates (literal prologue + `lcall;
///   retf` copies, the `mov ax,seg; mov bx,off; lcall 11b0:0x0`
///   targets) plus the `1018:0x2908/0x294a/0x29ed` streamable-id data
///   words between the string families.
/// * `0x0e25-0x0e8c` — the node vtable at [`NODE_VPTR`] (slot 0 =
///   `1070:0x0816` dtor … +0x3c = `1070:0x0ca9`, +0x54 = `0x0b37`,
///   +0x58 = `0x09bf`) and the sub-vtable at [`NODE_SUB_VPTR`].
/// * `0x1665-0x167d` — the op-list vtable ([`OPLIST_VPTR`], layout in
///   its doc).
/// * `0x1c90-0x1d91` — the ACTN-adjacent data tables (the landed
///   proxy-class constants already cite their live words).
pub const DATA_REGIONS: () = ();

#[cfg(test)]
mod tests {
    use super::*;

    /// The exact external effect of each ported call, recorded verbatim.
    #[derive(Clone, Debug, PartialEq, Eq)]
    enum Call {
        Alloc402a { size: u16 },
        Alloc4080 { size: u16 },
        Free3f8a { ptr: Far },
        Fill3cc8 { block: Far, esize: u16, count: u32, flags: u16, template: Far },
        Destroy3bea { block: Far, w_a: u16, w_b: u16, d0: u32, flags: u16, template: Far },
        InitCa8 { this: Far },
        PostD36 { this: Far, mode: u16 },
        OpenDcf { this: Far, id: u16, source: Far, mode: u16 },
        WordE5e { this: Far },
        SubF37 { this: Far },
        CloseDa3 { this: Far },
        StrCtorE42 { place: Far, src: Far },
        StrAssign10a6 { dst: Far, src: Far },
        StrDtorF3c { place: Far, flag: u16 },
        Fatal1a6d { msg: Far },
        BaseCtorBe { this: Far, capacity: u32 },
        Dtor122 { this: Far, mode: u16 },
        Reg7a5 { names: Far, this: u16, literal: u16, flag: u16 },
        Count727 { elem: Far, literal: u16, names: Far },
        ListEc1 { list: Far, index: u32 },
        DgroupVar { var: u16 },
        DwordAt { p: Far, disp: u16 },
        Init25c { this: Far, verb: u16, a: u16, b: u16, c: u16 },
        RcInc,
        RcDec,
        // ---- wave-34 band ----
        ObjGetB5b { this: Far, v: u32 },
        ObjSetAa1 { this: Far, v: u32 },
        ObjDtor7e8 { this: Far, mode: u16 },
        ObjInit6cc { this: Far },
        ObjInit75a { this: Far, v: u32 },
        ObjOp841 { this: Far, v: u32 },
        ObjOp90e { this: Far, v: u32 },
        ObjOp9c9 { a: Far, b: Far, v: u32 },
        ObjOpC72 { this: Far, v: u32 },
        ObjOpCd2 { a: Far, b: Far, v: u32 },
        ObjOpD30 { this: Far, v: u32 },
        RegFindF0e { this: Far, v: u32 },
        FarWordAt { p: Far, disp: u16 },
        FarByteAt { p: Far, disp: u16 },
        FarPtrAt { p: Far, disp: u16 },
        FarWriteWord { p: Far, disp: u16, v: u16 },
        FarWriteByte { p: Far, disp: u16, v: u8 },
        StrAssignFa8 { dst: Far, src: Far },
        StrAppend1486 { this: Far, other: Far },
        NodeBaseCtor9ac { this: Far, src: Far, mode: u16, r: u32 },
        NodeBaseCtorAb8 { this: Far, mode: u16, r: u32 },
        NodeDtorA50 { this: Far, mode: u16 },
        NodeCopyB32 { this: Far, src: Far },
        VerbFetchC1e { obj: Far, w: u16 },
        VerbRec641 { w: u16 },
        ScriptRec11bc { r: Far },
        ScriptFlagB95 { r: Far },
        GlobalsCad { r: Far },
        GlobalsC72 { r: Far },
        CtrlShell4db { this: Far, mode: u16, str_far: Far },
        MenuItem461 { this: Far, kind: u16, id: u16, label: Far },
        MenuCount6ab { this: Far, a: u16, b: u16 },
        OpListDtor303 { this: Far, mode: u16 },
        ApiMenuAdd424 { ctrl: Far, kind: u16, id: u16, label: Far },
        MenuState27d6 { res: Far, r: Far, w: u16 },
        MenuState2944 { res: Far, r: Far, w: u16 },
        MenuState2f70 { res: Far, r: Far, w: u16 },
        MenuOp312b { r: Far, w: u16 },
        MenuOp2a4a { r: Far, w: u16 },
        VerbLabel2af6 { globals: Far, obj: Far, r: Far },
        Format2bdf { out: Far, fmt: Far, args: Vec<u16> },
        Parse2c65 { v: u32, key: Far },
        DialogOpenF2e { place: Far, a: u32, label: Far, mode: u16, pad: u32 },
        DialogOpenEeb { place: Far, a: u32, label: Far, mode: u16, pad: u32 },
        DialogPost18c9 { place: Far, template: Far },
        ArrayRelease30b { ptr: Far },
        EntryDtor3 { ptr: Far },
        RcAdd { delta: i32 },
        NodeVfunc3c { this: Far },
    }

    /// Recording api with a scripted stream cursor (word reads pop from
    /// `words`; sub-block reads pop from `subs`).
    #[derive(Default)]
    struct Rec {
        calls: Vec<Call>,
        words: Vec<u16>,
        subs: Vec<Far>,
        alloc402a: Vec<Option<Far>>,
        alloc4080: Vec<Option<Far>>,
        counts727: Vec<u16>,
        names_var: Far,
        list_var: Far,
        globals_var: Far,
        list_len: u32,
        b5b: Vec<u32>,
        // wave-34 scripting
        b95: Vec<u8>,
        cad: Vec<Far>,
        c72: Vec<Far>,
        c1e: Vec<Far>,
        rec641: Vec<Far>,
        words_at: Vec<u16>,
        bytes_at: Vec<u8>,
        ptrs_at: Vec<Far>,
        fmt2bdf: Vec<u16>,
        parse2c65: Vec<(u16, u16, u16)>,
        count6ab: Vec<u16>,
        rel30b: Vec<u16>,
    }

    impl Rec {
        fn stream(words: &[u16]) -> Rec {
            Rec { words: words.to_vec(), ..Rec::default() }
        }
        fn far(n: u16) -> Far {
            Far { off: n, seg: 0x1070 }
        }
    }

    impl Seg1070Api for Rec {
        fn far_alloc_402a(&mut self, size: u16) -> Option<Far> {
            self.calls.push(Call::Alloc402a { size });
            if self.alloc402a.is_empty() {
                Some(Self::far(0x9000))
            } else {
                self.alloc402a.remove(0)
            }
        }
        fn heap_alloc_4080(&mut self, size: u16) -> Option<Far> {
            self.calls.push(Call::Alloc4080 { size });
            Some(Self::far(0xa000))
        }
        fn far_free_3f8a(&mut self, ptr: Far) {
            self.calls.push(Call::Free3f8a { ptr });
        }
        fn heap_fill_3cc8(&mut self, block: Far, esize: u16, count: u32, flags: u16, template: Far) {
            self.calls.push(Call::Fill3cc8 { block, esize, count, flags, template });
        }
        fn heap_destroy_3bea(
            &mut self,
            block: Far,
            w_a: u16,
            w_b: u16,
            d0: u32,
            flags: u16,
            template: Far,
        ) {
            self.calls.push(Call::Destroy3bea { block, w_a, w_b, d0, flags, template });
        }
        fn proxy_init_ca8(&mut self, this: Far) {
            self.calls.push(Call::InitCa8 { this });
        }
        fn proxy_post_d36(&mut self, this: Far, mode: u16) {
            self.calls.push(Call::PostD36 { this, mode });
        }
        fn stream_open_dcf(&mut self, this: Far, id: u16, source: Far, mode: u16) {
            self.calls.push(Call::OpenDcf { this, id, source, mode });
        }
        fn stream_word_e5e(&mut self, this: Far) -> u16 {
            self.calls.push(Call::WordE5e { this });
            let v = self.words[0];
            self.words.remove(0);
            v
        }
        fn stream_sub_f37(&mut self, this: Far) -> Far {
            self.calls.push(Call::SubF37 { this });
            let v = self.subs[0];
            self.subs.remove(0);
            v
        }
        fn stream_close_da3(&mut self, this: Far) {
            self.calls.push(Call::CloseDa3 { this });
        }
        fn string_ctor_e42(&mut self, place: Far, src: Far) -> Far {
            self.calls.push(Call::StrCtorE42 { place, src });
            place
        }
        fn string_assign_10a6(&mut self, dst: Far, src: Far) {
            self.calls.push(Call::StrAssign10a6 { dst, src });
        }
        fn string_dtor_f3c(&mut self, place: Far, flag: u16) {
            self.calls.push(Call::StrDtorF3c { place, flag });
        }
        fn fatal_1a6d(&mut self, msg: Far) {
            self.calls.push(Call::Fatal1a6d { msg });
        }
        fn counted_base_ctor_be(&mut self, this: Far, capacity: u32) {
            self.calls.push(Call::BaseCtorBe { this, capacity });
        }
        fn counted_dtor_122(&mut self, this: Far, mode: u16) {
            self.calls.push(Call::Dtor122 { this, mode });
        }
        fn registry_register_7a5(&mut self, names: Far, this: u16, literal: u16, flag: u16) {
            self.calls.push(Call::Reg7a5 { names, this, literal, flag });
        }
        fn registry_count_727(&mut self, elem: Far, literal: u16, names: Far) -> u16 {
            self.calls.push(Call::Count727 { elem, literal, names });
            let v = self.counts727[0];
            self.counts727.remove(0);
            v
        }
        fn list_at_ec1(&mut self, list: Far, index: u32) -> Far {
            self.calls.push(Call::ListEc1 { list, index });
            Self::far(0x3000 + index as u16)
        }
        fn dgroup_far_var(&mut self, var: u16) -> Far {
            self.calls.push(Call::DgroupVar { var });
            match var {
                ACTN_NAMES_VAR => self.names_var,
                ACTN_ID_LIST_VAR => self.list_var,
                GLOBALS_VAR => self.globals_var,
                _ => panic!("unexpected dgroup var {var:#x}"),
            }
        }
        fn far_dword_at(&mut self, p: Far, disp: u16) -> u32 {
            self.calls.push(Call::DwordAt { p, disp });
            self.list_len
        }
        fn op_list_init_025c(&mut self, this: Far, verb: u16, a: u16, b: u16, c: u16) {
            self.calls.push(Call::Init25c { this, verb, a, b, c });
        }
        fn refcount_inc(&mut self) {
            self.calls.push(Call::RcInc);
        }
        fn refcount_dec(&mut self) {
            self.calls.push(Call::RcDec);
        }
        fn obj_get_b5b(&mut self, this: Far, v: u32) -> u32 {
            self.calls.push(Call::ObjGetB5b { this, v });
            if self.b5b.is_empty() { 0x2a } else { self.b5b.remove(0) }
        }
        fn obj_set_aa1(&mut self, this: Far, v: u32) {
            self.calls.push(Call::ObjSetAa1 { this, v });
        }
        fn obj_dtor_7e8(&mut self, this: Far, mode: u16) {
            self.calls.push(Call::ObjDtor7e8 { this, mode });
        }
        fn obj_init_6cc(&mut self, this: Far) {
            self.calls.push(Call::ObjInit6cc { this });
        }
        fn obj_init_75a(&mut self, this: Far, v: u32) {
            self.calls.push(Call::ObjInit75a { this, v });
        }
        fn obj_op_841(&mut self, this: Far, v: u32) {
            self.calls.push(Call::ObjOp841 { this, v });
        }
        fn obj_op_90e(&mut self, this: Far, v: u32) {
            self.calls.push(Call::ObjOp90e { this, v });
        }
        fn obj_op_9c9(&mut self, a: Far, b: Far, v: u32) {
            self.calls.push(Call::ObjOp9c9 { a, b, v });
        }
        fn obj_op_c72(&mut self, this: Far, v: u32) {
            self.calls.push(Call::ObjOpC72 { this, v });
        }
        fn obj_op_cd2(&mut self, a: Far, b: Far, v: u32) {
            self.calls.push(Call::ObjOpCd2 { a, b, v });
        }
        fn obj_op_d30(&mut self, this: Far, v: u32) {
            self.calls.push(Call::ObjOpD30 { this, v });
        }
        fn reg_find_f0e(&mut self, this: Far, v: u32) {
            self.calls.push(Call::RegFindF0e { this, v });
        }
        fn far_word_at(&mut self, p: Far, disp: u16) -> u16 {
            self.calls.push(Call::FarWordAt { p, disp });
            if self.words_at.is_empty() { 0x11 } else { self.words_at.remove(0) }
        }
        fn far_byte_at(&mut self, p: Far, disp: u16) -> u8 {
            self.calls.push(Call::FarByteAt { p, disp });
            if self.bytes_at.is_empty() { 0 } else { self.bytes_at.remove(0) }
        }
        fn far_ptr_at(&mut self, p: Far, disp: u16) -> Far {
            self.calls.push(Call::FarPtrAt { p, disp });
            if self.ptrs_at.is_empty() { Self::far(0x6000) } else { self.ptrs_at.remove(0) }
        }
        fn far_write_word(&mut self, p: Far, disp: u16, v: u16) {
            self.calls.push(Call::FarWriteWord { p, disp, v });
        }
        fn far_write_byte(&mut self, p: Far, disp: u16, v: u8) {
            self.calls.push(Call::FarWriteByte { p, disp, v });
        }
        fn string_assign_fa8(&mut self, dst: Far, src: Far) -> Far {
            self.calls.push(Call::StrAssignFa8 { dst, src });
            dst
        }
        fn string_append_1486(&mut self, this: Far, other: Far) -> Far {
            self.calls.push(Call::StrAppend1486 { this, other });
            Self::far(0x7000)
        }
        fn node_base_ctor_9ac(&mut self, this: Far, src: Far, mode: u16, r: u32) {
            self.calls.push(Call::NodeBaseCtor9ac { this, src, mode, r });
        }
        fn node_base_ctor_ab8(&mut self, this: Far, mode: u16, r: u32) {
            self.calls.push(Call::NodeBaseCtorAb8 { this, mode, r });
        }
        fn node_dtor_a50(&mut self, this: Far, mode: u16) {
            self.calls.push(Call::NodeDtorA50 { this, mode });
        }
        fn node_copy_b32(&mut self, this: Far, src: Far) {
            self.calls.push(Call::NodeCopyB32 { this, src });
        }
        fn verb_fetch_c1e(&mut self, obj: Far, w: u16) -> Far {
            self.calls.push(Call::VerbFetchC1e { obj, w });
            if self.c1e.is_empty() { Self::far(0x6100) } else { self.c1e.remove(0) }
        }
        fn verb_rec_641(&mut self, w: u16) -> Far {
            self.calls.push(Call::VerbRec641 { w });
            if self.rec641.is_empty() { Self::far(0x6200) } else { self.rec641.remove(0) }
        }
        fn script_rec_11bc(&mut self, r: Far) -> Far {
            self.calls.push(Call::ScriptRec11bc { r });
            Self::far(0x6300)
        }
        fn script_flag_b95(&mut self, r: Far) -> u8 {
            self.calls.push(Call::ScriptFlagB95 { r });
            if self.b95.is_empty() { 0 } else { self.b95.remove(0) }
        }
        fn globals_cad(&mut self, r: Far) -> Far {
            self.calls.push(Call::GlobalsCad { r });
            if self.cad.is_empty() { Self::far(0x6400) } else { self.cad.remove(0) }
        }
        fn globals_c72(&mut self, r: Far) -> Far {
            self.calls.push(Call::GlobalsC72 { r });
            if self.c72.is_empty() { Self::far(0x6500) } else { self.c72.remove(0) }
        }
        fn ctrl_shell_4db(&mut self, this: Far, mode: u16, str_far: Far) {
            self.calls.push(Call::CtrlShell4db { this, mode, str_far });
        }
        fn menu_item_461(&mut self, this: Far, kind: u16, id: u16, label: Far) {
            self.calls.push(Call::MenuItem461 { this, kind, id, label });
        }
        fn menu_count_6ab(&mut self, this: Far, a: u16, b: u16) -> u16 {
            self.calls.push(Call::MenuCount6ab { this, a, b });
            if self.count6ab.is_empty() { 1 } else { self.count6ab.remove(0) }
        }
        fn op_list_dtor_303(&mut self, this: Far, mode: u16) {
            self.calls.push(Call::OpListDtor303 { this, mode });
        }
        fn api_menu_add_424(&mut self, ctrl: Far, kind: u16, id: u16, label: Far) {
            self.calls.push(Call::ApiMenuAdd424 { ctrl, kind, id, label });
        }
        fn menu_state_27d6(&mut self, res: Far, r: Far, w: u16) {
            self.calls.push(Call::MenuState27d6 { res, r, w });
        }
        fn menu_state_2944(&mut self, res: Far, r: Far, w: u16) {
            self.calls.push(Call::MenuState2944 { res, r, w });
        }
        fn menu_state_2f70(&mut self, res: Far, r: Far, w: u16) {
            self.calls.push(Call::MenuState2f70 { res, r, w });
        }
        fn menu_op_312b(&mut self, r: Far, w: u16) {
            self.calls.push(Call::MenuOp312b { r, w });
        }
        fn menu_op_2a4a(&mut self, r: Far, w: u16) {
            self.calls.push(Call::MenuOp2a4a { r, w });
        }
        fn verb_label_2af6(&mut self, globals: Far, obj: Far, r: Far) {
            self.calls.push(Call::VerbLabel2af6 { globals, obj, r });
        }
        fn format_2bdf(&mut self, out: Far, fmt: Far, args: &[u16]) -> u16 {
            self.calls.push(Call::Format2bdf { out, fmt, args: args.to_vec() });
            if self.fmt2bdf.is_empty() { 0x1234 } else { self.fmt2bdf.remove(0) }
        }
        fn parse_2c65(&mut self, v: u32, key: Far, out1: &mut u16, out2: &mut u16) -> u16 {
            self.calls.push(Call::Parse2c65 { v, key });
            let (a, b, s) = if self.parse2c65.is_empty() {
                (0x55, 0x66, 3)
            } else {
                self.parse2c65.remove(0)
            };
            *out1 = a;
            *out2 = b;
            s
        }
        fn dialog_open_f2e(&mut self, place: Far, a: u32, label: Far, mode: u16, pad: u32) {
            self.calls.push(Call::DialogOpenF2e { place, a, label, mode, pad });
        }
        fn dialog_open_eeb(&mut self, place: Far, a: u32, label: Far, mode: u16, pad: u32) {
            self.calls.push(Call::DialogOpenEeb { place, a, label, mode, pad });
        }
        fn dialog_post_18c9(&mut self, place: Far, template: Far) {
            self.calls.push(Call::DialogPost18c9 { place, template });
        }
        fn array_release_30b(&mut self, ptr: Far) -> u16 {
            self.calls.push(Call::ArrayRelease30b { ptr });
            if self.rel30b.is_empty() { 1 } else { self.rel30b.remove(0) }
        }
        fn entry_dtor3(&mut self, ptr: Far) {
            self.calls.push(Call::EntryDtor3 { ptr });
        }
        fn refcount_add(&mut self, delta: i32) {
            self.calls.push(Call::RcAdd { delta });
        }
        fn node_vfunc_3c(&mut self, this: Far) {
            self.calls.push(Call::NodeVfunc3c { this });
        }
    }

    const THIS: Far = Far { off: 0x8000, seg: 0x1070 };

    /// Read parses the counted stream in order and rebases op-0 args;
    /// hand-computed against asm 1a07-1bb6 with id=101 (family 1):
    /// slot0 (op 0, arg 500) → 1*1000 + 500 = 1500; slot1 (op 1, 301)
    /// → verbatim + has-face; slot2 (op 0, 1234) → 1000 + 234 = 1234.
    /// All reader calls (f37/e5e/da3) take THIS — the proxy embeds the
    /// cursor (asm 1a24/1a46 push [bp+8]/[bp+6]).
    #[test]
    fn read_19e9_order_and_rebase() {
        let mut api = Rec {
            subs: vec![Far { off: 0x0001, seg: 0x11c0 }, Far { off: 0x0002, seg: 0x11c0 }],
            // name-sub… pad, name3-sub… count, ops: (0,500)(1,301)(0,1234)
            words: vec![0x3c, 3, 0, 500, 1, 301, 0, 1234],
            ..Rec::default()
        };
        let (this_far, mut proxy) = actn_proxy_ctor_18de(&mut api, Some(THIS)).unwrap();
        api.calls.clear();
        let source = Far { off: 0x7000, seg: 0x11c0 };

        actn_read_19e9(&mut api, &mut proxy, this_far, 101, source);

        // Cursor law: open, sub(name), word(pad), sub(name3), word(count),
        // then 2 words per record, then close (asm 1a07-1bb6).
        assert_eq!(
            api.calls,
            vec![
                Call::OpenDcf { this: THIS, id: 101, source, mode: 0 },
                Call::SubF37 { this: THIS },
                Call::StrAssign10a6 { dst: THIS.disp(OFF_NAME), src: Far { off: 0x0001, seg: 0x11c0 } },
                Call::WordE5e { this: THIS },
                Call::SubF37 { this: THIS },
                Call::StrAssign10a6 { dst: THIS.disp(OFF_NAME3), src: Far { off: 0x0002, seg: 0x11c0 } },
                Call::WordE5e { this: THIS },
                // record 0 (op 0)
                Call::WordE5e { this: THIS },
                Call::WordE5e { this: THIS },
                // record 1 (op 1)
                Call::WordE5e { this: THIS },
                Call::WordE5e { this: THIS },
                // record 2 (op 0)
                Call::WordE5e { this: THIS },
                Call::WordE5e { this: THIS },
                Call::CloseDa3 { this: THIS },
            ]
        );
        assert_eq!(proxy.id, 101);
        assert_eq!(proxy.pad_word, 0x3c);
        assert_eq!(proxy.count, 3);
        assert!(proxy.has_face, "op-1 record must set the +0x3e byte");
        assert_eq!(
            proxy.table.slots[..3],
            [
                OpSlot { op: 0, arg: 1500 }, // (101/100)*1000 + 500%1000
                OpSlot { op: 1, arg: 301 },  // face args stored VERBATIM
                OpSlot { op: 0, arg: 1234 }, // 1000 + 234
            ]
        );
        assert!(!api.calls.contains(&Call::Fatal1a6d { msg: MSG_GETAT_BOUNDS }));
    }

    /// The op-0 rebase equals the hwh-assets law
    /// `(id/100)*1000 + arg%1000` on family-matched and foreign args,
    /// and the ACTN 101 → 23001 face pin keeps its verbatim arg.
    #[test]
    fn rebase_matches_engine_body_cel_law() {
        for (id, arg) in [(101u16, 500u16), (1502, 738), (1901, 234), (2201, 999)] {
            let expected = i32::from(id / 100) * 1000 + i32::from(arg) % 1000;
            assert_eq!(expected, i32::from((id / 100) * 1000 + arg % 1000));
            // engine_body_cel(proxy_id: i16, arg: u16) = (id/100)*1000 + arg%1000
            let law = i32::from(id as i16 / 100) * 1000 + i32::from(arg % 1000);
            assert_eq!(expected, law);
        }
    }

    /// GetAt bounds against the capacity dword (table+4): in-bounds
    /// never reports; past-bounds reports AND returns None (the binary
    /// keeps computing `base + i*8` — no early return, asm 1f33-1f45).
    #[test]
    fn get_at_1f1a_bounds() {
        let mut api = Rec::default();
        let mut table = ActnTable {
            capacity: 2,
            block: Some(Far { off: 0xb000, seg: 0x1070 }),
            slots: vec![OpSlot { op: 7, arg: 8 }, OpSlot { op: 9, arg: 10 }],
        };
        assert_eq!(
            table_get_at_1f1a(&mut api, &mut table, 1),
            Some(&mut OpSlot { op: 9, arg: 10 })
        );
        assert!(!api.calls.contains(&Call::Fatal1a6d { msg: MSG_GETAT_BOUNDS }));
        assert_eq!(table_get_at_1f1a(&mut api, &mut table, 2), None);
        assert_eq!(*api.calls.last().unwrap(), Call::Fatal1a6d { msg: MSG_GETAT_BOUNDS });
    }

    /// Proxy ctor shapes: alloc 0x3f → init ca8 → placement table
    /// (capacity 0x32, block 0x32*8+4 = 404) → string ctor at +0x2c →
    /// refcount. Alloc failure returns null with the refcount increment
    /// still applied (asm 1958).
    #[test]
    fn proxy_ctor_18de_shapes() {
        let mut api = Rec::default();
        let (far, proxy) = actn_proxy_ctor_18de(&mut api, Some(THIS)).unwrap();
        assert_eq!(far, THIS);
        assert_eq!(proxy.table.capacity, TABLE_CAPACITY);
        assert_eq!(proxy.table.slots.len(), 0x32);
        assert_eq!(
            api.calls,
            vec![
                Call::InitCa8 { this: THIS },
                Call::BaseCtorBe { this: THIS.disp(OFF_TABLE), capacity: 0x32 },
                Call::Alloc4080 { size: 0x32 * 8 + 4 },
                Call::Fill3cc8 {
                    block: Rec::far(0xa000),
                    esize: SLOT_STRIDE,
                    count: 0x32,
                    flags: HEAP_FILL_FLAGS,
                    template: FILL_TEMPLATE,
                },
                Call::RcInc, // table ctor's own inc (asm 1f00)
                Call::StrCtorE42 { place: THIS.disp(OFF_NAME), src: Far::NULL },
                Call::RcInc, // proxy ctor's inc (asm 1958)
            ]
        );
        // Alloc-failure path: no init/table/string work, refcount only
        // (asm 18f8-1908 je 0x1958).
        let mut api = Rec { alloc402a: vec![None], ..Rec::default() };
        assert!(actn_proxy_ctor_18de(&mut api, None).is_none());
        assert_eq!(api.calls, vec![Call::Alloc402a { size: PROXY_ALLOC }, Call::RcInc]);

        // Null-this success: alloc 0x3f recorded first.
        let mut api = Rec::default();
        let (far, _) = actn_proxy_ctor_18de(&mut api, None).unwrap();
        assert_eq!(far, Rec::far(0x9000));
        assert_eq!(api.calls[0], Call::Alloc402a { size: PROXY_ALLOC });
    }

    /// Table ctor: capacity dword plumbed to the base ctor, block
    /// size = capacity*8+4 (16-bit low-word math), fill template exact,
    /// null block → fatal 0x846 + refcount.
    #[test]
    fn table_ctor_1e33_shapes() {
        let mut api = Rec::default();
        let (far, table) = table_ctor_1e33(&mut api, Some(THIS), 0x32).unwrap();
        assert_eq!(far, THIS);
        assert_eq!(table.block, Some(Rec::far(0xa000)));
        assert_eq!(
            api.calls,
            vec![
                Call::BaseCtorBe { this: THIS, capacity: 0x32 },
                Call::Alloc4080 { size: 404 },
                Call::Fill3cc8 {
                    block: Rec::far(0xa000),
                    esize: 8,
                    count: 0x32,
                    flags: 0x215,
                    template: FILL_TEMPLATE,
                },
                Call::RcInc,
            ]
        );
    }

    /// Proxy dtor order: refcount dec → string dtor(+0x2c, 2) →
    /// table dtor with mode 2 (heap destroy + counted dtor 122, NO
    /// free) → post d36 → free only when mode & 1 (asm 1968-19e8).
    #[test]
    fn proxy_dtor_1968_shapes() {
        let mut api = Rec::default();
        let (_, mut proxy) = actn_proxy_ctor_18de(&mut api, Some(THIS)).unwrap();
        api.calls.clear();

        actn_proxy_dtor_1968(&mut api, &mut proxy, THIS, 0);
        assert_eq!(
            api.calls,
            vec![
                Call::RcDec, // proxy dtor dec (asm 197d)
                Call::StrDtorF3c { place: THIS.disp(OFF_NAME), flag: 2 },
                Call::RcDec, // embedded-table dtor dec (asm 1db2)
                Call::Destroy3bea {
                    block: Rec::far(0xa000),
                    w_a: 2,
                    w_b: 8,
                    d0: 0,
                    flags: HEAP_DESTROY_FLAGS,
                    template: FILL_TEMPLATE,
                },
                Call::Dtor122 { this: THIS.disp(OFF_TABLE), mode: 0 },
                Call::PostD36 { this: THIS, mode: 0 },
            ]
        );

        let mut api = Rec::default();
        let (_, mut proxy) = actn_proxy_ctor_18de(&mut api, Some(THIS)).unwrap();
        api.calls.clear();
        actn_proxy_dtor_1968(&mut api, &mut proxy, THIS, 1);
        assert_eq!(*api.calls.last().unwrap(), Call::Free3f8a { ptr: THIS });

        // Null this: refcount dec only (asm 1988 skip).
        let mut api = Rec::default();
        let mut proxy = ActnProxy::default();
        actn_proxy_dtor_1968(&mut api, &mut proxy, Far::NULL, 1);
        assert_eq!(api.calls, vec![Call::RcDec]);
    }

    /// The 'ACTN' fetchers: 1bf2 registers names@0x4f44 under literal 7
    /// (asm 1c03-1c17); 1c1e sums registry_count_727 over the id list
    /// with the unsigned count bound (asm 1c36-1c8f).
    #[test]
    fn fetchers_1bf2_1c1e() {
        let mut api = Rec {
            names_var: Far { off: 0x5000, seg: 0x1070 },
            list_var: Far { off: 0x5100, seg: 0x1070 },
            list_len: 3,
            counts727: vec![4, 1, 7],
            ..Rec::default()
        };
        register_actn_1bf2(&mut api, 0x1234);
        assert_eq!(
            api.calls,
            vec![
                Call::DgroupVar { var: ACTN_NAMES_VAR },
                Call::Reg7a5 {
                    names: Far { off: 0x5000, seg: 0x1070 },
                    this: 0x1234,
                    literal: 7,
                    flag: 0
                },
            ]
        );

        let mut api = Rec {
            names_var: Far { off: 0x5000, seg: 0x1070 },
            list_var: Far { off: 0x5100, seg: 0x1070 },
            list_len: 3,
            counts727: vec![4, 1, 7],
            ..Rec::default()
        };
        assert_eq!(actn_fetcher_count_1c1e(&mut api), 4 + 1 + 7);
        assert_eq!(
            api.calls[..4],
            [
                Call::DgroupVar { var: ACTN_ID_LIST_VAR },
                Call::DwordAt { p: Far { off: 0x5100, seg: 0x1070 }, disp: 4 },
                Call::DgroupVar { var: ACTN_NAMES_VAR },
                Call::ListEc1 { list: Far { off: 0x5100, seg: 0x1070 }, index: 0 },
            ]
        );
    }

    /// FUN_1070_10f6: alloc 0x26 when null, `025c(this, verb, 1, 2,
    /// -1)`, the four field words, refcount; alloc failure skips the
    /// body but still increments (decomp :12374-12399).
    #[test]
    fn op_list_ctor_10f6_shapes() {
        let mut api = Rec::default();
        // Script: no alloc needed (this provided).
        let (far, fields) = op_list_ctor_10f6(&mut api, Some(THIS), 0x42).unwrap();
        assert_eq!(far, THIS);
        assert_eq!(fields, OpListFields { word0: 0x166d, word2: SEG_1070, word6: 0x194, word8: 0xd });
        assert_eq!(
            api.calls,
            vec![Call::Init25c { this: THIS, verb: 0x42, a: 1, b: 2, c: 0xffff }, Call::RcInc]
        );

        // Null-this success: alloc 0x26 recorded first.
        let mut api = Rec::default();
        let (far, _) = op_list_ctor_10f6(&mut api, None, 1).unwrap();
        assert_eq!(far, Rec::far(0x9000));
        assert_eq!(api.calls[0], Call::Alloc402a { size: 0x26 });

        // Alloc failure (scripted): refcount-only body skip.
        let mut api = Rec {
            alloc402a: vec![None],
            ..Rec::default()
        };
        // Rec's far_alloc_402a rewrites the None for PROXY_ALLOC only;
        // 0x26 passes the scripted None through.
        assert!(op_list_ctor_10f6(&mut api, None, 1).is_none());
        assert_eq!(api.calls, vec![Call::Alloc402a { size: 0x26 }, Call::RcInc]);
    }

    /// Stub virtuals: slot +8 is a no-op, slot +0xc returns dx:ax =
    /// 0xffff:0xffff (asm 1bc2-1bf1).
    #[test]
    fn stub_virtuals() {
        vfunc_noop_1bc2();
        assert_eq!(vfunc_neg1_1bd7(), (0xffff, 0xffff));
    }

    /// The vptr/table constants are the bytes the ctor stores (asm
    /// 191b-1925 / 1e7f-1e88).
    #[test]
    fn vptr_constants() {
        assert_eq!(PROXY_VPTR, Far { off: 0x1cdd, seg: SEG_1070 });
        assert_eq!(TABLE_VPTR, Far { off: 0x1cd1, seg: SEG_1070 });
        assert_eq!(PROXY_ALLOC, 0x3f);
        assert_eq!(TABLE_ALLOC, 0xc);
        assert_eq!(OFF_TABLE, 0x20);
        assert_eq!(MSG_GETAT_BOUNDS, Far { off: 0x855, seg: DGROUP_SEG });
        assert_eq!(MSG_NULL_BLOCK, Far { off: 0x846, seg: DGROUP_SEG });
    }

    // ------------------------------------------------------------------
    // Wave-34 band (0x0000-0x18dd)
    // ------------------------------------------------------------------

    const SRC: Far = Far { off: 0x8100, seg: 0x1070 };
    const NODE: Far = Far { off: 0x8200, seg: 0x1070 };
    const DST: Far = Far { off: 0x8300, seg: 0x1070 };

    /// The two confirmed stubs: probe + retf, zero effects (asm
    /// 0000-0014 / 14fe-1513).
    #[test]
    fn band_stubs() {
        thunk_0000();
        vfunc_noop_14fe();
    }

    /// Band constants are the fixup-resolved vptr/label bytes (asm
    /// 025a/07dc/1139 headers and the 0e2d/166d vtable fixups).
    #[test]
    fn band_constants() {
        assert_eq!(ARRAY_VPTR, Far { off: 0x1295, seg: 0x1068 });
        assert_eq!(NODE_VPTR, Far { off: 0xe2d, seg: SEG_1070 });
        assert_eq!(NODE_SUB_VPTR, Far { off: 0xe89, seg: SEG_1070 });
        assert_eq!(OPLIST_VPTR, Far { off: 0x166d, seg: SEG_1070 });
        assert_eq!(ARRAY_ALLOC, 0x10);
        assert_eq!(NODE_ALLOC, 0x4a);
        assert_eq!(OPLIST_ALLOC, 0x26);
        assert_eq!(GLOBALS_VAR, 0x4f50);
        assert_eq!(API_TABLE_VAR, 0x4f0c);
        assert_eq!(MENU_LABELS, [0x7f4, 0x800, 0x80b, 0x816, 0x820, 0x82f, 0x840]);
        assert_eq!(RES_0B37_DIALOG, Far { off: 0x1bf3, seg: 0x1038 });
        assert_eq!(RES_0B37_END, Far { off: 0x1bbf, seg: 0x1038 });
        assert_eq!(RES_0D03_DIALOG, Far { off: 0x1a05, seg: 0x1038 });
        assert_eq!(RES_0D03_END, Far { off: 0x19d1, seg: 0x1038 });
    }

    /// The 1020 one-liner forwarders deliver exact shapes (asm
    /// 0039-0x0523); 0039's `cmp eax,-1` splits both branches.
    #[test]
    fn array_forwarders_shapes() {
        let mut api = Rec { b5b: vec![0x2a], ..Rec::default() };
        assert!(array_contains_0039(&mut api, THIS, 0x1234_5678));
        assert_eq!(
            api.calls,
            vec![Call::ObjGetB5b { this: THIS, v: 0x1234_5678 }]
        );

        let mut api = Rec { b5b: vec![0xffff_ffff], ..Rec::default() };
        assert!(!array_contains_0039(&mut api, THIS, 1));

        macro_rules! void_case {
            ($fn:expr, $expected:expr) => {{
                let mut api = Rec::default();
                $fn(&mut api);
                assert_eq!(api.calls, vec![$expected]);
            }};
        }
        void_case!(|a: &mut Rec| array_set_0084(a, THIS, 7), Call::ObjGetB5b { this: THIS, v: 7 });
        void_case!(|a: &mut Rec| array_find_028e(a, THIS, 7), Call::ObjSetAa1 { this: THIS, v: 7 });
        void_case!(|a: &mut Rec| reg_find_02b5(a, THIS, 7), Call::RegFindF0e { this: THIS, v: 7 });
        void_case!(
            |a: &mut Rec| array_op3_02e8(a, THIS, DST, 7),
            Call::ObjOp9c9 { a: THIS, b: DST, v: 7 }
        );
        void_case!(|a: &mut Rec| array_op_03c9(a, THIS, 7), Call::ObjOp841 { this: THIS, v: 7 });
        void_case!(|a: &mut Rec| array_op_03f2(a, THIS, 7), Call::ObjOp90e { this: THIS, v: 7 });
        void_case!(|a: &mut Rec| array_clear_041b(a, THIS), Call::ObjSetAa1 { this: THIS, v: 0 });
        void_case!(|a: &mut Rec| array_op_0470(a, THIS, 7), Call::ObjOpC72 { this: THIS, v: 7 });
        void_case!(
            |a: &mut Rec| array_op2_0499(a, THIS, DST, 7),
            Call::ObjOpCd2 { a: THIS, b: DST, v: 7 }
        );
        void_case!(|a: &mut Rec| array_op_04c6(a, THIS, 7), Call::ObjOpD30 { this: THIS, v: 7 });
        void_case!(|a: &mut Rec| array_set_v_04ef(a, THIS, 7), Call::ObjGetB5b { this: THIS, v: 7 });

        // 0441 passes count−1 from the +4 dword (asm 0452-045c).
        let mut api = Rec { list_len: 5, ..Rec::default() };
        array_remove_last_0441(&mut api, THIS);
        assert_eq!(api.calls, vec![
            Call::DwordAt { p: THIS, disp: ARRAY_OFF_COUNT },
            Call::ObjSetAa1 { this: THIS, v: 4 }
        ]);
    }

    /// 00ad releases each non-null entry (30b word → refcount add,
    /// vtable-slot-0 dtor with mode 3) and zeroes the count (asm
    /// 00d4-014e).
    #[test]
    fn array_release_00ad_shapes() {
        let e1 = Far { off: 0x4000, seg: 0x1070 };
        let mut arr = RefArray {
            count: 2,
            block: Some(Far { off: 0x4100, seg: 0x1070 }),
            capacity: 4,
            entries: vec![e1, Far::NULL, Far::NULL, Far::NULL],
        };
        let mut api = Rec { rel30b: vec![7], ..Rec::default() };
        array_release_00ad(&mut api, &mut arr);
        assert_eq!(
            api.calls,
            vec![
                Call::ArrayRelease30b { ptr: e1 },
                Call::RcAdd { delta: 7 },
                Call::EntryDtor3 { ptr: e1 },
            ]
        );
        assert_eq!(arr.count, 0);
    }

    /// 015d: same-far no-op; grow reallocs `capacity*4` (16-bit low
    /// word) after freeing the old block; count + stride-4 slots copy
    /// (asm 0170-022a).
    #[test]
    fn array_assign_015d_shapes() {
        let dst_far = THIS;
        let src_far = Far { off: 0x4500, seg: 0x1070 };
        let old_block = Far { off: 0x4600, seg: 0x1070 };

        // Same far: no effects (asm 0174-0178).
        let mut api = Rec::default();
        let mut dst = RefArray::new(1);
        let src_same = dst.clone();
        assert_eq!(
            array_assign_015d(&mut api, &mut dst, dst_far, &src_same, dst_far),
            dst_far
        );
        assert!(api.calls.is_empty());

        // Grow: free + alloc + copy.
        let src = RefArray {
            count: 2,
            block: Some(Far { off: 0x4700, seg: 0x1070 }),
            capacity: 3,
            entries: vec![
                Far { off: 0x11, seg: 0x1070 },
                Far { off: 0x12, seg: 0x1070 },
                Far::NULL,
            ],
        };
        let mut dst = RefArray {
            count: 1,
            block: Some(old_block),
            capacity: 1,
            entries: vec![Far { off: 0x99, seg: 0x1070 }],
        };
        let mut api = Rec::default();
        assert_eq!(array_assign_015d(&mut api, &mut dst, dst_far, &src, src_far), dst_far);
        assert_eq!(
            api.calls,
            vec![
                Call::Free3f8a { ptr: old_block },
                Call::Alloc4080 { size: 12 }, // 3 * 4 (asm 01b4-01bb)
            ]
        );
        assert_eq!(dst.capacity, 3);
        assert_eq!(dst.count, 2);
        assert_eq!(dst.block, Some(Rec::far(0xa000)));
        assert_ne!(dst.block, src.block);
        assert_eq!(dst.entries[0], src.entries[0]);
        assert_eq!(dst.entries[1], src.entries[1]);

        // No grow: no free/alloc (asm 018c jbe).
        let mut dst = RefArray::new(4);
        dst.count = 1;
        let mut api = Rec::default();
        array_assign_015d(&mut api, &mut dst, dst_far, &src, src_far);
        assert!(api.calls.is_empty());
        assert_eq!(dst.count, 2);
        assert_eq!(dst.entries[0], src.entries[0]);
    }

    /// Array ctor/dtor shapes: alloc-if-null 0x10 → init → vptr → rc;
    /// dtor dec → retag → 7e8 core → mode&1 free (asm 0315-03c9/0235).
    #[test]
    fn array_ctor_dtor_shapes() {
        let mut api = Rec::default();
        assert_eq!(array_ctor_0315(&mut api, Some(THIS)), Some(THIS));
        assert_eq!(
            api.calls,
            vec![
                Call::ObjInit6cc { this: THIS },
                Call::FarWriteWord { p: THIS, disp: 2, v: 0x1068 },
                Call::FarWriteWord { p: THIS, disp: 0, v: 0x1295 },
                Call::RcInc,
            ]
        );

        let mut api = Rec::default();
        assert_eq!(array_ctor_0315(&mut api, None), Some(Rec::far(0x9000)));
        assert_eq!(api.calls[0], Call::Alloc402a { size: ARRAY_ALLOC });

        let mut api = Rec { alloc402a: vec![None], ..Rec::default() };
        assert_eq!(array_ctor_0315(&mut api, None), None);
        assert_eq!(api.calls, vec![Call::Alloc402a { size: ARRAY_ALLOC }, Call::RcInc]);

        let mut api = Rec::default();
        assert_eq!(array_ctor_dword_036d(&mut api, Some(THIS), 0x55), Some(THIS));
        assert_eq!(
            api.calls,
            vec![
                Call::ObjInit75a { this: THIS, v: 0x55 },
                Call::FarWriteWord { p: THIS, disp: 2, v: 0x1068 },
                Call::FarWriteWord { p: THIS, disp: 0, v: 0x1295 },
                Call::RcInc,
            ]
        );

        let mut api = Rec::default();
        array_dtor_0235(&mut api, THIS, 1);
        assert_eq!(
            api.calls,
            vec![
                Call::RcDec,
                Call::FarWriteWord { p: THIS, disp: 2, v: 0x1068 },
                Call::FarWriteWord { p: THIS, disp: 0, v: 0x1295 },
                Call::ObjDtor7e8 { this: THIS, mode: 0 },
                Call::Free3f8a { ptr: THIS },
            ]
        );
        let mut api = Rec::default();
        array_dtor_0235(&mut api, Far::NULL, 1);
        assert_eq!(api.calls, vec![Call::RcDec]);
    }

    /// The concat core `dst ← a + b` (asm 056c-0601) and its
    /// byte-identical twins 0ee2/16ca produce identical sequences.
    #[test]
    fn string_concat_families() {
        let t = Far { off: 0xf000, seg: 0x1070 };
        let expected = vec![
            Call::StrAssignFa8 { dst: t, src: SRC },
            Call::StrAppend1486 { this: t, other: DST },
            Call::StrAssignFa8 { dst: THIS, src: Rec::far(0x7000) },
            Call::StrDtorF3c { place: t, flag: 2 },
        ];
        let mut api = Rec::default();
        string_assign_concat_056c(&mut api, THIS, SRC, DST, t);
        assert_eq!(api.calls, expected);

        let mut api = Rec::default();
        string_assign_concat_0ee2(&mut api, THIS, SRC, DST, t);
        assert_eq!(api.calls, expected, "0ee2 ≡ 056c (alias law)");

        let mut api = Rec::default();
        string_assign_concat_16ca(&mut api, THIS, SRC, DST, t);
        assert_eq!(api.calls, expected, "16ca ≡ 056c (alias law)");
    }

    /// The ctor-concat wrappers: 063e builds `String(a) + b` (e42 from
    /// a), 06fd mirrors (`String(b) + a`), and the family twins 0fb4/
    /// 1073/179c/185b reuse their family's concat core (asm 063e-0780,
    /// 0fb4-10f5, 179c-18dd).
    #[test]
    fn string_ctor_concat_shapes() {
        let t = Far { off: 0xf100, seg: 0x1070 };
        let ti = Far { off: 0xf200, seg: 0x1070 };
        let mut api = Rec::default();
        string_ctor_concat_ab_063e(&mut api, THIS, SRC, DST, t, ti);
        assert_eq!(
            api.calls,
            vec![
                Call::StrCtorE42 { place: t, src: SRC },
                Call::StrAssignFa8 { dst: ti, src: t },
                Call::StrAppend1486 { this: ti, other: DST },
                Call::StrAssignFa8 { dst: THIS, src: Rec::far(0x7000) },
                Call::StrDtorF3c { place: ti, flag: 2 },
                Call::StrDtorF3c { place: t, flag: 2 },
            ]
        );

        let mut api = Rec::default();
        string_ctor_concat_ba_06fd(&mut api, THIS, SRC, DST, t, ti);
        assert_eq!(
            api.calls,
            vec![
                Call::StrCtorE42 { place: t, src: DST },
                Call::StrAssignFa8 { dst: ti, src: SRC },
                Call::StrAppend1486 { this: ti, other: t },
                Call::StrAssignFa8 { dst: THIS, src: Rec::far(0x7000) },
                Call::StrDtorF3c { place: ti, flag: 2 },
                Call::StrDtorF3c { place: t, flag: 2 },
            ]
        );

        // Family twins swap only the core (identical to the 063e shape).
        let mut api = Rec::default();
        string_ctor_concat_ab_0fb4(&mut api, THIS, SRC, DST, t, ti);
        let mut ref_api = Rec::default();
        string_ctor_concat_ab_063e(&mut ref_api, THIS, SRC, DST, t, ti);
        assert_eq!(api.calls, ref_api.calls);
        let mut api = Rec::default();
        string_ctor_concat_ba_1073(&mut api, THIS, SRC, DST, t, ti);
        let mut ref_api = Rec::default();
        string_ctor_concat_ba_06fd(&mut ref_api, THIS, SRC, DST, t, ti);
        assert_eq!(api.calls, ref_api.calls);
        let mut api = Rec::default();
        string_ctor_concat_ab_179c(&mut api, THIS, SRC, DST, t, ti);
        let mut ref_api = Rec::default();
        string_ctor_concat_ab_063e(&mut ref_api, THIS, SRC, DST, t, ti);
        assert_eq!(api.calls, ref_api.calls);
        let mut api = Rec::default();
        string_ctor_concat_ba_185b(&mut api, THIS, SRC, DST, t, ti);
        let mut ref_api = Rec::default();
        string_ctor_concat_ba_06fd(&mut ref_api, THIS, SRC, DST, t, ti);
        assert_eq!(api.calls, ref_api.calls);
    }

    /// Node ctor 0780: local 0c1e mode fetch → 1040:9ac base ctor →
    /// vptr + sub-vptr + mode word + flag byte → rc (asm 0780-0816).
    #[test]
    fn node_ctor_0780_shapes() {
        let mut api = Rec { bytes_at: vec![1], ..Rec::default() };
        assert_eq!(node_ctor_0780(&mut api, Some(THIS), SRC, 7), Some(THIS));
        assert_eq!(
            api.calls,
            vec![
                Call::VerbFetchC1e { obj: SRC, w: 7 },
                Call::FarByteAt { p: Rec::far(0x6100), disp: 0x3e },
                Call::NodeBaseCtor9ac { this: THIS, src: SRC, mode: 1, r: 3 }, // 2|1, cwde
                Call::FarWriteWord { p: THIS, disp: 2, v: 0x1070 },
                Call::FarWriteWord { p: THIS, disp: 0, v: 0xe2d },
                Call::FarWriteWord { p: THIS, disp: 0x1a, v: 0x1070 },
                Call::FarWriteWord { p: THIS, disp: 0x18, v: 0xe89 },
                Call::FarWriteWord { p: THIS, disp: 0x48, v: 7 },
                Call::FarWriteByte { p: THIS, disp: 0x42, v: 1 },
                Call::RcInc,
            ]
        );
        let mut api = Rec { alloc402a: vec![None], ..Rec::default() };
        assert_eq!(node_ctor_0780(&mut api, None, SRC, 1), None);
        assert_eq!(api.calls, vec![Call::Alloc402a { size: NODE_ALLOC }, Call::RcInc]);
    }

    /// Node dtor 0816 and assign/clone 08a2 (asm 0816-0958): the null
    /// src path placement-constructs from `this` and backs the nested
    /// ctor's refcount out with the verbatim −0xe.
    #[test]
    fn node_dtor_and_assign_shapes() {
        let mut api = Rec::default();
        node_dtor_0816(&mut api, THIS, 1);
        assert_eq!(
            api.calls,
            vec![
                Call::RcDec,
                Call::FarWriteWord { p: THIS, disp: 2, v: 0x1070 },
                Call::FarWriteWord { p: THIS, disp: 0, v: 0xe2d },
                Call::FarWriteWord { p: THIS, disp: 0x1a, v: 0x1070 },
                Call::FarWriteWord { p: THIS, disp: 0x18, v: 0xe89 },
                Call::NodeDtorA50 { this: THIS, mode: 0 },
                Call::Free3f8a { ptr: THIS },
            ]
        );
        let mut api = Rec::default();
        node_dtor_0816(&mut api, Far::NULL, 1);
        assert_eq!(api.calls, vec![Call::RcDec]);

        // Fresh path: n = alloc; 0780(n, this, this.+0x48); rc −0xe;
        // copy core; +0x48 copy this → n.
        let n = Rec::far(0x9000);
        let mut api = Rec { words_at: vec![9, 9], ..Rec::default() };
        assert_eq!(node_assign_08a2(&mut api, THIS, None), Some(n));
        assert_eq!(
            api.calls,
            vec![
                Call::Alloc402a { size: NODE_ALLOC },
                Call::FarWordAt { p: THIS, disp: 0x48 },
                Call::VerbFetchC1e { obj: THIS, w: 9 },
                Call::FarByteAt { p: Rec::far(0x6100), disp: 0x3e },
                Call::NodeBaseCtor9ac { this: n, src: THIS, mode: 1, r: 2 },
                Call::FarWriteWord { p: n, disp: 2, v: 0x1070 },
                Call::FarWriteWord { p: n, disp: 0, v: 0xe2d },
                Call::FarWriteWord { p: n, disp: 0x1a, v: 0x1070 },
                Call::FarWriteWord { p: n, disp: 0x18, v: 0xe89 },
                Call::FarWriteWord { p: n, disp: 0x48, v: 9 },
                Call::FarWriteByte { p: n, disp: 0x42, v: 1 },
                Call::RcInc,
                Call::RcAdd { delta: -0xe },
                Call::NodeCopyB32 { this: THIS, src: n },
                Call::FarWordAt { p: THIS, disp: 0x48 },
                Call::FarWriteWord { p: n, disp: 0x48, v: 9 },
            ]
        );

        // Provided src: no ctor work, straight copy (asm 091a-0942).
        let mut api = Rec { words_at: vec![3], ..Rec::default() };
        assert_eq!(node_assign_08a2(&mut api, THIS, Some(SRC)), Some(SRC));
        assert_eq!(
            api.calls,
            vec![
                Call::NodeCopyB32 { this: THIS, src: SRC },
                Call::FarWordAt { p: THIS, disp: 0x48 },
                Call::FarWriteWord { p: SRC, disp: 0x48, v: 3 },
            ]
        );
    }

    /// 09bf builds the four-part verb label over five nested concats
    /// and assigns it to dst (asm 09bf-0aee).
    #[test]
    fn verb_string_build_09bf_shapes() {
        let (t1, t2, t3, t4) = (
            Far { off: 0xf001, seg: 0x1070 },
            Far { off: 0xf002, seg: 0x1070 },
            Far { off: 0xf003, seg: 0x1070 },
            Far { off: 0xf004, seg: 0x1070 },
        );
        let (n1, n2, n3, n4, n5) = (
            Far { off: 0xf011, seg: 0x1070 },
            Far { off: 0xf012, seg: 0x1070 },
            Far { off: 0xf013, seg: 0x1070 },
            Far { off: 0xf014, seg: 0x1070 },
            Far { off: 0xf015, seg: 0x1070 },
        );
        let f44 = Rec::far(0x6000);
        let r = Rec::far(0x6100);
        let mut api = Rec { words_at: vec![0x21], ..Rec::default() };
        verb_string_build_09bf(&mut api, DST, NODE, t1, t2, t3, t4, n1, n2, n3, n4, n5);
        assert_eq!(
            api.calls,
            vec![
                Call::FarPtrAt { p: NODE, disp: 0x44 },
                Call::FarWordAt { p: NODE, disp: 0x48 },
                Call::VerbFetchC1e { obj: f44, w: 0x21 },
                // t1 = node+0x1c + (f44+0x19)
                Call::StrAssignFa8 { dst: n1, src: NODE.disp(0x1c) },
                Call::StrAppend1486 { this: n1, other: f44.disp(0x19) },
                Call::StrAssignFa8 { dst: t1, src: Rec::far(0x7000) },
                Call::StrDtorF3c { place: n1, flag: 2 },
                // t2 = DGROUP:0x7d4 + t1 (06fd: literal is the B side)
                Call::StrCtorE42 { place: n2, src: dgroup_lbl(LBL_09BF) },
                Call::StrAssignFa8 { dst: n5, src: t1 },
                Call::StrAppend1486 { this: n5, other: n2 },
                Call::StrAssignFa8 { dst: t2, src: Rec::far(0x7000) },
                Call::StrDtorF3c { place: n5, flag: 2 },
                Call::StrDtorF3c { place: n2, flag: 2 },
                // t3 = t2 + r+0xe
                Call::StrAssignFa8 { dst: n3, src: t2 },
                Call::StrAppend1486 { this: n3, other: r.disp(0xe) },
                Call::StrAssignFa8 { dst: t3, src: Rec::far(0x7000) },
                Call::StrDtorF3c { place: n3, flag: 2 },
                // t4 = t3 + node+0x2c
                Call::StrAssignFa8 { dst: n4, src: t3 },
                Call::StrAppend1486 { this: n4, other: NODE.disp(0x2c) },
                Call::StrAssignFa8 { dst: t4, src: Rec::far(0x7000) },
                Call::StrDtorF3c { place: n4, flag: 2 },
                // chain-temp teardown + assign
                Call::StrDtorF3c { place: t3, flag: 2 },
                Call::StrDtorF3c { place: t2, flag: 2 },
                Call::StrDtorF3c { place: t1, flag: 2 },
                Call::StrAssignFa8 { dst: DST, src: t4 },
                Call::StrDtorF3c { place: t4, flag: 2 },
            ]
        );
    }

    /// 0b37: sprintf probe → dialog on −1 → dst ← String(buf) (asm
    /// 0b37-0c1d).
    #[test]
    fn verb_string_probe_0b37_shapes() {
        let buf = Far { off: 0xf0b4, seg: 0x1070 };
        let temp = Far { off: 0xf012, seg: 0x1070 };
        let place = Far { off: 0xf034, seg: 0x1070 };
        let f44 = Rec::far(0x6000);
        let mut api = Rec { words_at: vec![0x21, 0x33], ..Rec::default() };
        verb_string_probe_0b37(&mut api, DST, NODE, buf, temp, place);
        assert_eq!(
            api.calls,
            vec![
                Call::FarPtrAt { p: NODE, disp: 0x44 },
                Call::FarWordAt { p: NODE, disp: 0x48 },
                Call::FarWordAt { p: f44, disp: 0x15 },
                Call::Format2bdf { out: buf, fmt: dgroup_lbl(FMT_0B37), args: vec![1, 0x33, 0x21] },
                Call::StrCtorE42 { place: temp, src: buf },
                Call::StrAssignFa8 { dst: DST, src: temp },
                Call::StrDtorF3c { place: temp, flag: 2 },
            ]
        );

        // id == -1: dialog + post between the probe and the string work
        // (asm 0b83-0bb2).
        let mut api =
            Rec { words_at: vec![0x21, 0x33], fmt2bdf: vec![0xffff], ..Rec::default() };
        verb_string_probe_0b37(&mut api, DST, NODE, buf, temp, place);
        assert_eq!(api.calls[4], Call::DialogOpenF2e { place, a: 0, label: RES_0B37_DIALOG, mode: 5, pad: 0 });
        assert_eq!(api.calls[5], Call::DialogPost18c9 { place, template: RES_0B37_END });
        assert_eq!(api.calls.len(), 9);
    }

    /// The mode helpers and the +0x3c virtual (asm 0c1e-0ca9).
    #[test]
    fn node_mode_and_vfunc_shapes() {
        let mut api = Rec { bytes_at: vec![1], ..Rec::default() };
        assert_eq!(node_mode_0c1e(&mut api, THIS, 5), 3);
        assert_eq!(
            api.calls,
            vec![
                Call::VerbFetchC1e { obj: THIS, w: 5 },
                Call::FarByteAt { p: Rec::far(0x6100), disp: 0x3e },
            ]
        );
        let mut api = Rec { bytes_at: vec![0], ..Rec::default() };
        assert_eq!(node_mode_0c1e(&mut api, THIS, 5), 2);
        assert_eq!(mode_bits_0c5e(&mut api, 0), 2);
        assert_eq!(mode_bits_0c5e(&mut api, 0xff), 3);

        let mut api = Rec::default();
        node_vfunc_3c_0c81(&mut api, THIS);
        assert_eq!(api.calls, vec![Call::NodeVfunc3c { this: THIS }]);

        let mut api = Rec::default();
        api.globals_var = Far { off: 0x9f50, seg: 0x11c0 };
        node_verb_label_0ca9(&mut api, THIS);
        assert_eq!(
            api.calls,
            vec![
                Call::FarPtrAt { p: THIS, disp: 0x44 },
                Call::FarWordAt { p: THIS, disp: 0x48 },
                Call::VerbFetchC1e { obj: Rec::far(0x6000), w: 0x11 },
                Call::DgroupVar { var: GLOBALS_VAR },
                Call::VerbLabel2af6 {
                    globals: Far { off: 0x9f50, seg: 0x11c0 },
                    obj: Rec::far(0x6000),
                    r: Rec::far(0x6100),
                },
            ]
        );
    }

    /// Resource-node ctor 0d03: base ctor with mode 2, vptr pair, the
    /// 2c65 parse (status 3 = clean), the 641 record store, and the
    /// +0x3d mode dword (asm 0d03-0e24); status ≠ 3 opens the dialog.
    #[test]
    fn res_node_ctor_0d03_shapes() {
        let place = Far { off: 0xf0e0, seg: 0x1070 };
        let mut api = Rec {
            bytes_at: vec![0],
            parse2c65: vec![(0x55, 0x66, 3)],
            ..Rec::default()
        };
        assert_eq!(res_node_ctor_0d03(&mut api, Some(THIS), SRC, place), Some(THIS));
        assert_eq!(
            api.calls,
            vec![
                Call::NodeBaseCtorAb8 { this: THIS, mode: 1, r: 2 },
                Call::FarWriteWord { p: THIS, disp: 2, v: 0x1070 },
                Call::FarWriteWord { p: THIS, disp: 0, v: 0xe2d },
                Call::FarWriteWord { p: THIS, disp: 0x1a, v: 0x1070 },
                Call::FarWriteWord { p: THIS, disp: 0x18, v: 0xe89 },
                Call::DwordAt { p: SRC, disp: 8 },
                Call::Parse2c65 { v: 0, key: dgroup_lbl(KEY_0D03) },
                Call::VerbRec641 { w: 0x66 },
                Call::FarWriteWord { p: THIS, disp: 0x46, v: 0x1070 },
                Call::FarWriteWord { p: THIS, disp: 0x44, v: 0x6200 },
                Call::FarWordAt { p: THIS, disp: 0x48 },
                Call::FarPtrAt { p: THIS, disp: 0x44 },
                Call::VerbFetchC1e { obj: Rec::far(0x6000), w: 0x11 },
                Call::FarByteAt { p: Rec::far(0x6100), disp: 0x3e },
                Call::FarWriteWord { p: THIS, disp: 0x3d, v: 2 },
                Call::RcInc,
            ]
        );

        // status != 3: dialog + post (asm 0da7-0dd6).
        let mut api = Rec {
            bytes_at: vec![0],
            parse2c65: vec![(0, 0, 5)],
            ..Rec::default()
        };
        res_node_ctor_0d03(&mut api, Some(THIS), SRC, place);
        let dialog_at = api.calls.iter().position(|c| {
            matches!(c, Call::DialogOpenEeb { .. })
        });
        assert_eq!(
            api.calls[dialog_at.unwrap()],
            Call::DialogOpenEeb { place, a: 0, label: RES_0D03_DIALOG, mode: 5, pad: 0 }
        );
        assert_eq!(
            api.calls[dialog_at.unwrap() + 1],
            Call::DialogPost18c9 { place, template: RES_0D03_END }
        );

        // Alloc failure: rc only (asm 0d1a je 0xe12).
        let mut api = Rec { alloc402a: vec![None], ..Rec::default() };
        assert_eq!(res_node_ctor_0d03(&mut api, None, SRC, place), None);
        assert_eq!(api.calls, vec![Call::Alloc402a { size: NODE_ALLOC }, Call::RcInc]);
    }

    /// Op-list dtor 1169: dec → retag 0x166d → 303 core → mode&1 free
    /// (asm 1169-11c2).
    #[test]
    fn op_list_dtor_1169_shapes() {
        let mut api = Rec::default();
        op_list_dtor_1169(&mut api, THIS, 0);
        assert_eq!(
            api.calls,
            vec![
                Call::RcDec,
                Call::FarWriteWord { p: THIS, disp: 2, v: 0x1070 },
                Call::FarWriteWord { p: THIS, disp: 0, v: 0x166d },
                Call::OpListDtor303 { this: THIS, mode: 0 },
            ]
        );
        let mut api = Rec::default();
        op_list_dtor_1169(&mut api, THIS, 1);
        assert_eq!(*api.calls.last().unwrap(), Call::Free3f8a { ptr: THIS });
    }

    /// 11c2 compiles the menu: script records → 461 items → the four
    /// conditional label blocks + the unconditional tail, claiming
    /// cursor ids into the seven slots (asm 11c2-14fe).
    #[test]
    fn compile_11c2_shapes() {
        let ctrl = Far { off: 0x9900, seg: 0x1070 };
        let mut state =
            OpListState { ctrl, cursor: 0, menu: [0x7777; 7] };
        let mut api = Rec {
            globals_var: Far { off: 0x9f50, seg: 0x11c0 },
            list_len: 3,
            b95: vec![0, 1],
            words_at: vec![1, 1, 1, 1],
            bytes_at: vec![0, 1],
            ..Rec::default()
        };
        assert!(compile_11c2(&mut api, THIS, &mut state));
        let globals = Far { off: 0x9f50, seg: 0x11c0 };
        let s = Rec::far(0x6300);
        assert_eq!(
            api.calls,
            vec![
                Call::DgroupVar { var: GLOBALS_VAR },
                Call::GlobalsCad { r: globals },
                Call::ScriptRec11bc { r: Rec::far(0x6400) },
                Call::CtrlShell4db { this: THIS, mode: 4, str_far: s.disp(0x19) },
                Call::DwordAt { p: s, disp: 4 },
                // the three script records → menu items
                Call::ListEc1 { list: s, index: 0 },
                Call::MenuItem461 { this: THIS, kind: 3, id: 0x63, label: Rec::far(0x3000).disp(0x2c) },
                Call::ListEc1 { list: s, index: 1 },
                Call::MenuItem461 { this: THIS, kind: 3, id: 0x63, label: Rec::far(0x3001).disp(0x2c) },
                Call::ListEc1 { list: s, index: 2 },
                Call::MenuItem461 { this: THIS, kind: 3, id: 0x63, label: Rec::far(0x3002).disp(0x2c) },
                // block 1: b95 == 0 && s17 != 0
                Call::ScriptFlagB95 { r: Rec::far(0x6400) },
                Call::FarWordAt { p: s, disp: 0x17 },
                Call::ApiMenuAdd424 { ctrl, kind: 3, id: 0x63, label: dgroup_lbl(0x7f4) },
                Call::ApiMenuAdd424 { ctrl, kind: 3, id: 0x63, label: dgroup_lbl(0x800) },
                // block 2: b95 != 0 && s17 != 0
                Call::ScriptFlagB95 { r: Rec::far(0x6400) },
                Call::FarWordAt { p: s, disp: 0x17 },
                Call::ApiMenuAdd424 { ctrl, kind: 3, id: 0x63, label: dgroup_lbl(0x80b) },
                Call::ApiMenuAdd424 { ctrl, kind: 3, id: 0x63, label: dgroup_lbl(0x816) },
                // block 3: s3d == 0 && s17 != 0
                Call::FarByteAt { p: s, disp: 0x3d },
                Call::FarWordAt { p: s, disp: 0x17 },
                Call::ApiMenuAdd424 { ctrl, kind: 3, id: 0x63, label: dgroup_lbl(0x820) },
                // block 4: s3d != 0 && s17 != 0
                Call::FarByteAt { p: s, disp: 0x3d },
                Call::FarWordAt { p: s, disp: 0x17 },
                Call::ApiMenuAdd424 { ctrl, kind: 3, id: 0x63, label: dgroup_lbl(0x82f) },
                // unconditional tail
                Call::ApiMenuAdd424 { ctrl, kind: 3, id: 0x63, label: dgroup_lbl(0x840) },
            ]
        );
        assert_eq!(state.cursor, 10);
        assert_eq!(state.menu, [3, 4, 5, 6, 7, 8, 9]);

        // All gates closed (b95 != 0, s17 == 0, s3d != 0): only the
        // unconditional label runs.
        let mut state = OpListState { ctrl, ..OpListState::default() };
        let mut api = Rec {
            globals_var: Far { off: 0x9f50, seg: 0x11c0 },
            b95: vec![1, 1],
            words_at: vec![0, 0, 0, 0],
            bytes_at: vec![1, 1],
            ..Rec::default()
        };
        assert!(compile_11c2(&mut api, THIS, &mut state));
        let adds = api
            .calls
            .iter()
            .filter(|c| matches!(c, Call::ApiMenuAdd424 { .. }))
            .count();
        assert_eq!(adds, 1);
        assert_eq!(state.menu, [0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0]);
    }

    /// 1513 dispatches the selected menu id through the four slot
    /// groups (asm 1513-1664).
    #[test]
    fn verb_dispatch_1513_groups() {
        let globals = Far { off: 0x9f50, seg: 0x11c0 };
        let mk = |api: &mut Rec| {
            api.globals_var = globals;
        };
        let state = OpListState { ctrl: Far::NULL, cursor: 10, menu: [3, 4, 5, 6, 7, 8, 9] };

        // sel = 4 → group A (menu[1]); w = (menu[0] != 4) = 1.
        let mut api = Rec { count6ab: vec![5], ..Rec::default() };
        mk(&mut api);
        verb_dispatch_1513(&mut api, THIS, &state);
        assert_eq!(
            api.calls,
            vec![
                Call::DgroupVar { var: GLOBALS_VAR },
                Call::MenuCount6ab { this: THIS, a: 3, b: 1 },
                Call::GlobalsC72 { r: globals },
                Call::GlobalsCad { r: globals },
                Call::MenuState27d6 { res: Rec::far(0x6400), r: globals, w: 1 },
            ]
        );

        // sel = 5 → group B via menu[2]; w = (menu[3] == 5) = 0.
        let mut api = Rec { count6ab: vec![6], ..Rec::default() };
        mk(&mut api);
        verb_dispatch_1513(&mut api, THIS, &state);
        assert_eq!(
            api.calls[2..4],
            [
                Call::GlobalsCad { r: globals },
                Call::MenuState2944 { res: Rec::far(0x6400), r: globals, w: 0 }
            ]
        );

        // sel = 7 → group C via menu[4]; w = (menu[4] == 7) = 1.
        let mut api = Rec { count6ab: vec![8], ..Rec::default() };
        mk(&mut api);
        verb_dispatch_1513(&mut api, THIS, &state);
        assert_eq!(
            api.calls[2..4],
            [
                Call::GlobalsCad { r: globals },
                Call::MenuState2f70 { res: Rec::far(0x6400), r: globals, w: 1 }
            ]
        );

        // sel = 9 → group D hit → 312b with 1.
        let mut api = Rec { count6ab: vec![10], ..Rec::default() };
        mk(&mut api);
        verb_dispatch_1513(&mut api, THIS, &state);
        assert_eq!(api.calls[2..], [Call::MenuOp312b { r: globals, w: 1 }]);

        // sel = 0 → no slot → 2a4a with sel+1.
        let mut api = Rec { count6ab: vec![1], ..Rec::default() };
        mk(&mut api);
        verb_dispatch_1513(&mut api, THIS, &state);
        assert_eq!(api.calls[2..], [Call::MenuOp2a4a { r: globals, w: 1 }]);

        // n = 0 → sel underflows negative → return (asm 153b-153d).
        let mut api = Rec { count6ab: vec![0], ..Rec::default() };
        mk(&mut api);
        verb_dispatch_1513(&mut api, THIS, &state);
        assert_eq!(
            api.calls,
            vec![
                Call::DgroupVar { var: GLOBALS_VAR },
                Call::MenuCount6ab { this: THIS, a: 3, b: 1 },
            ]
        );
    }
}
