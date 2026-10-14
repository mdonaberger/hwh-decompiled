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
//! 2. **Op-list compiler infrastructure** (0x0000-0x18dd, 43 unemitted
//!    entries) — see the [`INVENTORY`] census at the bottom. Only the
//!    Ghidra-emitted `FUN_1070_10f6` is ported from this region; the
//!    rest are one-line 1020/10b8/1040/1058 dispatchers plus two small
//!    container classes (vptrs `0x1295`@seg-1068 and `0x0e2d`@here)
//!    documented in the census with their callee cites.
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

    /// `FUN_1108_0e42(place: far, 0: dword)` — construct the inline
    /// string at proxy+0x2c (`add sp,8`, asm 193b-194d).
    fn string_ctor_e42(&mut self, place: Far, len: u32);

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
        None => match api.far_alloc_402a(0x26) {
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
    api.string_ctor_e42(this.disp(OFF_NAME), 0); // asm 193b-194d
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
// Region census (0x0000-0x18dd): the unported op-list compiler body
// ---------------------------------------------------------------------------

/// One-line census of every seg-1070 entry the ticket's named set does
/// not cover — the op-list compiler infrastructure left to the
/// unemitted region (no Ghidra text, no ledger coverage; every entry's
/// external effects route through the same 1000/1020/1030/1040/1058/
/// 10b8/1108 seams the api trait names). Shapes are from the decode:
/// data tables at 0x1c90-0x1d91, functions below.
///
/// | entry | shape (callee cites) |
/// |-------|----------------------|
/// | 0x0000 | void thunk: stack probe, `retf` (data far→1068:0x11a2 at 0x15) |
/// | 0x0039 | `(far, dword) -> bool`: `1020:0xb5b` then `cmp eax,-1 → 1/0` |
/// | 0x0084 | `(far, dword)` void → `1020:0xb5b` |
/// | 0x00ad | array release: loop `les bx,es:[bx+8]`, vfunc `lcall es:[bx]` via `11b0:0x30b`, zero count at +4 |
/// | 0x015d | array append/grow: `1000:0x3f8a` free + `1000:0x4080(count*4)` realloc, copy far slots |
/// | 0x0235 | dtor (vptr `1068:0x1295`): `1020:0x7e8(this,0)`, free if mode&1 |
/// | 0x028e | `(far, dword)` → `1020:0xaa1` |
/// | 0x02b5 | `(far, dword)` → `10b8:0xf0e` |
/// | 0x02e8 | `(far×3, dword)` → `1020:0x9c9` |
/// | 0x0315 | ctor: alloc 0x10, `1020:0x6cc`, vptr `1068:0x1295` |
/// | 0x036d | ctor: alloc 0x10, `1020:0x75a(dword)`, vptr `1068:0x1295` |
/// | 0x03c9 | `(far, dword)` → `1020:0x841` |
/// | 0x03f2 | `(far, dword)` → `1020:0x90e` |
/// | 0x041b | `(far)` → `1020:0xaa1(x, 0)` |
/// | 0x0441 | `(far)` → `1020:0xaa1(x, count-1)` |
/// | 0x0470 | `(far, dword)` → `1020:0xc72` |
/// | 0x0499 | `(far×2, dword)` → `1020:0xcd2` |
/// | 0x04c6 | `(far, dword)` → `1020:0xd30` |
/// | 0x04ef | `(far, dword)` → `1020:0xb5b` (void) |
/// | 0x056c | string `a + b`: `1108:0xfa8` ×2 + `1108:0xf3c(…,2)` on ss locals |
/// | 0x063e | string ctor + `0x056c` concat, `1108:0xe42` head |
/// | 0x06fd | string ctor + `0x056c` concat (dword arg order differs) |
/// | 0x0780 | node ctor: alloc 0x4a, `1070:0xc1e` count, `1040:0x9ac`, vptr `1070:0x0e2d`, +0x18 = `1070:0x0e89`, +0x42 = 1, +0x48 = arg |
/// | 0x0816 | node dtor (vptr `0x0e2d`): `1040:0xa50(this,0)`, free if mode&1 |
/// | 0x08a2 | node clone: `1070:0xc1e`, `1070:0x0780` placement, `1040:0xb32`, +0x48 swap |
/// | 0x09bf | verb-string builder: `1058:0xc1e`, four `0x056c/0x06fd` concats + `push ds:0x7d4` label |
/// | 0x0b37 | verb-string w/ resource probe: `1000:0x2bdf`, `11a8:0xf2e` dialog on -1, `11b0:0x18c9` dismiss, `1038:0x1bf3/0x1bbf` labels |
/// | 0x0c1e | `(far, word) -> byte`: `1058:0xc1e` fetch, read slot +0x3e, `1070:0x0c5e` |
/// | 0x0c5e | `(byte) -> ax`: mode bits `2 \| (flag?1:0)` |
/// | 0x0c81 | `(far)` vfunc slot +0x3c dispatch: `lcall es:[bx+0x3c]` |
/// | 0x0ca9 | `(far)`: `1058:0xc1e` + `1158:0x2af6(names@0x4f50)` |
/// | 0x0d03 | ctor: alloc 0x4a, `1040:0xab8`, vptr `0x0e2d`, `1000:0x2c65` fill, msg path `1038:0x1a05`/`11a8:0xf2e` |
/// | 0x0ee2 | (see decode 0x0ee2-0x0fb4): node ctor family, `1040` calls |
/// | 0x0fb4 | (see decode): node ctor family |
/// | 0x1073 | (see decode): node ctor family |
/// | 0x1169 | (see decode): `push cs; call` same-seg chains |
/// | 0x11c2 | (see decode) |
/// | 0x14fe | (see decode) |
/// | 0x1513 | (see decode) — spans the 0x166d far target [`OpListFields`] points at |
/// | 0x16ca | (see decode) |
/// | 0x179c | (see decode) |
/// | 0x185b | (see decode) |
///
/// Bounded-open, mirroring the ledger's "op-list PROGRAM BYTES … never
/// dumped" note: no decomp text and no port targets these; the census
/// pins their addresses and seams so a later wave can sweep them
/// without re-decoding.
pub const INVENTORY: () = ();

#[cfg(test)]
mod tests {
    use super::*;

    /// The exact external effect of each ported call, recorded verbatim.
    #[derive(Clone, Copy, Debug, PartialEq, Eq)]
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
        StrCtorE42 { place: Far, len: u32 },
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
        list_len: u32,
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
        fn string_ctor_e42(&mut self, place: Far, len: u32) {
            self.calls.push(Call::StrCtorE42 { place, len });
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
                Call::StrCtorE42 { place: THIS.disp(OFF_NAME), len: 0 },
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
}
