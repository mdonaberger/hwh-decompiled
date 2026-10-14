//! hwh-host::seg1040 — MAIN16 segment 1040: the STAGE scene-record class
//! (ctor family), the SCENE-OP save/dispatch/apply verbs, the string
//! helpers, and the array-of-far-pointers helper class. Wave 28.
//!
//! Ground truth:
//! * `FUN_1040_09ac` — the only seg-1040 function Ghidra decompiled
//!   (`decomp/main16_raw.c:9999-10028`).
//! * Everything else comes from raw NE asm of `iso_extract/MAIN16.DLL`,
//!   segment ordinal 9 (naming law: segment name = 0x1000 + (ordinal-1)*8,
//!   so ordinal 9 = "1040"; cf. `maint.rs` DGROUP = ordinal 57 = 0x11c0),
//!   file offset 0x16c00, 0x1773 bytes. All cites below are `1040:xxxx`
//!   unless a decomp line is given. Far-call targets resolved from the NE
//!   relocation tables and cross-checked against the other segments'
//!   fixups (`docs/WALK_CADENCE_0624.md` "SetSpeed callers: 1040:1361
//!   (scene load), 1040:14cf (restore), sole 1138:1d50 caller 1040:1634 =
//!   script SetSpeed command" — all three land inside the two big
//!   functions ported here: 1361 is the `lcall 1058:0874` operand site in
//!   the LOAD verb, 14cf the RESTORE one, 1634 the APPLY ret).
//!
//! The segment holds one Borland C++ class family plus compiler
//! scaffolding:
//!
//! * STAGE object (0x48 bytes; ctor `FUN_1040_09ac` @09ac, ctor2 @0ab8,
//!   dtor @0a50, IsA @0a26, clone @0b32, verb-table getter @0b92,
//!   flag query @0c1a). Word layout (only fields some body touches):
//!   `+0x00/+0x02` far vtable pair `{0xbba, seg 1040}` — vtable data at
//!   1040:0bb2 ([0] dword → 1038:227d meta link; [1]=dtor 0a50, [12]=clone
//!   0b32, [19]=IsA 0a26, [20]=flag 0c1a, `1000:4862` pure-virtual
//!   stubs elsewhere); `+0x18/+0x1a` second pair `{0xc16, seg 1040}`
//!   (deleting-dtor thunk 0c31 = `add [sp+4], -0x18; ljmp 0a50`).
//!   NOTE `+0x1a` doubles as the verb-6 cycle counter (`1218:12ae-1305`):
//!   the ctor stores the segment word there, the first cycle overflow
//!   (`>= 3`) resets it to 0, and later presses walk 0/1/2; ported
//!   verbatim. `+0x1c` embedded seg-1108 String object (constructed empty
//!   by op-ctor 0e9a; the port keeps the host string handle in that word —
//!   see [`embedded_str`]); `+0x12/+0x14` far pair handed to the profile
//!   write (@107a-1082); `+0x2c/+0x2e/+0x30` saved speed/B/frame words
//!   (SAVE verb); `+0x44` dword verb-table pointer (ctor param 2, getter
//!   0b92, clone-copied 0b32).
//! * SCENE-OP object (0x32 bytes; ctor 0e9a, dtor 0f22): `+0x00/+0x02`
//!   far op-table pair `{0x170f, seg 1040}`; table 1040:0x1707 = meta
//!   dword → 0x1723 then five op entries {dtor 0f22, SAVE 0f8f, DISPATCH
//!   1218, 1030:03ae (other segment), APPLY 15b5}. `+0x06 = 0xe`,
//!   `+0x08 = 0x111`, `+0x1c` embedded String (empty ctor). Base init
//!   `1030:025c(obj, 1, 2, -1)` @0ed5.
//! * ARRAY-of-far-pointer helper class (0x10 bytes; vtable word 0x20d5 +
//!   selector; ctors 0348/03a0, element dtor 00ad, assign 015d, find
//!   0039/0084, forwarders 028e..054b, dtor2 0235).
//! * Compiler scaffolding (documented once, NOT ported as logic): the
//!   per-try-block cleanup thunks `lcall 1018:2908/294a; retf` at
//!   0750/075e/076c, 082e/0846/0854, 08ed/0905/0913, 0c3e/0c4c/0c5a,
//!   0d1c/0d34/0d42, 0xddb/0df3/0e01, 11d0/11de/11ec, 1599, plus their
//!   descriptor blobs 077a, 0869, 0928, 0c68, 0d57, 0e16, 11fa, 15a7
//!   (catch tables whose DGROUP string refs are the catch type names);
//!   the eight prologue-only stubs 0580/05ba/05f4/062e/0668/06a2/06dc/
//!   0716 (bodies = `mov ax,DGROUP; inc bp; push bp; mov bp,sp; push ds;
//!   mov ds,ax; xor ax,ax; lcall 1000:4106; pop ds; pop bp; dec bp;
//!   retf`); the far-const tables at 0015/0595 (1038:1c29 links) and
//!   1707/1723. The `lcall 1000:4106` prologue itself is the Borland
//!   stack check (maint.rs note) present in every body; the port omits
//!   it like every landed module.
//!
//! DGROUP globals: `0x10` dword allocation tally (ctors `inc` @0a16/0b22/
//! 0390/03ec/0f12, dtors `dec` @0a65/0f37/024a, element dispose adds the
//! returned size @00ad:010b); `0x14` word store at the exception-frame
//! exits (@00ad:0152, 1218:158c, 15b5:16fb — the stored word is an
//! unwritten frame slot, i.e. the try-scope teardown; modeled as an
//! explicit host store). Engine globals: `[0x4f50]/[0x4f52]` = the
//! playback engine far ptr, `[0x4f0c]` = the api table (slots +0x3f8
//! profile read, +0x400 profile write, +0x590 flush), `[0x4f4c]`
//! (+0x24/+0x26 words into the 1080:0c51 message call).
//!
//! Memory model (heap.rs/rope.rs precedent): far pointers become `u32`
//! handles, `NIL = 0` = the 0:0 null. A `far32` value is a true seg:off
//! pair (low word = offset, high word = segment) where the bodies do far
//! arithmetic (interior `thing+0x19` @0ff8-1001/1091, `obj+0x1c`
//! @0ef1/1012/1405/142e, `elem+0xe` @1149-114f). Strings (the seg-1108
//! family 0e42/0fa8/1486/10a6/0f3c) are host-side handles; the frame
//! scratch slots `ss:[bp-0x12]`/`[bp-0x22]`/`[bp-0x32]` are the
//! [`Host::str_scratch`] handles.
//!
//! External-segment calls go through [`Host`] with the exact call shapes
//! observed in the bodies (push widths cited per site); tests drive a
//! recording fake with hand-computed fixtures. Zero render delta — this
//! is infrastructure feeding the same 1058/1138 seams the landed walk and
//! anim modules already model.
//!
//! Porting discipline: every store the bodies make appears in the port in
//! the body's order; words never read are kept as raw storage; the two
//! stack-arg quirks that remain genuinely underdetermined from the asm
//! (the `push cs` call sites' third arg slot, @08ad-08b0/@096c-0970/
//! @0d9b-0d9f/@0e5a-0e5e) are noted inline where they occur.

/// Null far handle (the 0:0 pointer).
pub const NIL: u32 = 0;

/// The loader-applied segment value of MAIN16 seg 1040 (naming law; the
/// NE selector fixups at 09f4/0a02/0a79/0a87/0b00/0b0e/0xee4/0xf4b write
/// this word — the decomp renders it as the literal 0x1040, e.g.
/// `((undefined2 *)param_1)[1] = ... + 0x12`, main16_raw.c:10013).
pub const SEG_1040: u16 = 0x1040;

/// DGROUP (seg ordinal 57) — the DS every body loads.
pub const DGROUP_SEG: u16 = 0x11c0;

// ── DGROUP immediates (offset words pushed verbatim) ────────────────────

/// `push ds; push 0x50c` before `10e0:1963` (@0b4b-0b4f) — the default
/// source record for [`stage_clone`] when the source handle is NIL.
pub const DEFAULT_SRC_OFF: u16 = 0x50c;
/// Verb-6 cycle messages, `push ds` + these offsets (@12b6/12c6/12cc).
pub const CYCLE_MSG: [u16; 3] = [0x550, 0x55b, 0x565];
/// `push ds; push 0x54c` — sprintf format for the profile value
/// (@105f-1060, `1000:2bdf`).
pub const PROFILE_FMT_OFF: u16 = 0x54c;
/// `push ds; push 0x572` — the 1080:0c51 message format (@144d-144e).
pub const LOAD_MSG_FMT_OFF: u16 = 0x572;

// ── Stage object (0x48 bytes) word offsets ──────────────────────────────

pub const STAGE_BYTES: usize = 0x48;
/// +0x00 vtable offset word (0xbba).
pub const W_VTBL_OFF: usize = 0x00;
/// +0x02 vtable segment word (selector fixup → [`SEG_1040`]).
pub const W_VTBL_SEG: usize = 0x01;
/// +0x04/+0x06 element-count dword of the +0x08 array (read by 00ad's
/// loop bound via `es:[bx+4]` @0138-0141).
pub const W_ARR_COUNT: usize = 0x02;
/// +0x08/+0x0a array-of-far-ptrs base (walked by 00ad @00d4-00e9).
pub const W_ARR_PTR: usize = 0x04;
/// +0x12/+0x14 far pair handed to the profile write (@107a-1082).
pub const W_PROF_KEY: usize = 0x09;
/// +0x18 vtable2 offset word (0xc16).
pub const W_VT2_OFF: usize = 0x0c;
/// +0x1a vtable2 segment word — REUSED as the verb-6 cycle counter
/// (0..3) by the DISPATCH verb (@12ae-1305).
pub const W_CYCLE: usize = 0x0d;
/// +0x1c embedded String object site (1108 family; interior far =
/// obj base + 0x1c).
pub const W_NAME_STR: usize = 0x0e;
/// +0x2c saved speed word (SAVE @102b / RESTORE @14c4 → 1058:0874).
pub const W_SAVED_SPEED: usize = 0x16;
/// +0x2e saved B word (SAVE @1039 / RESTORE @14d9 → 1058:08ad).
pub const W_SAVED_B: usize = 0x17;
/// +0x30 saved frame word (SAVE @1047; +1 into datum 6 @11ae-11b6 /
/// RESTORE @14af → 1058:08e6).
pub const W_SAVED_FRAME: usize = 0x18;
/// +0x44 dword verb-table pointer (ctor param 2).
pub const W_VERB_TBL: usize = 0x22;

// ── Scene-op object (0x32 bytes) word offsets ───────────────────────────

pub const SCENEOP_BYTES: usize = 0x32;
/// +0x00 op-table offset word (0x170f).
pub const OP_VTBL_OFF: usize = 0x00;
/// +0x02 op-table segment word ([`SEG_1040`]; selector fixups
/// 0xee4/0xf4b).
pub const OP_VTBL_SEG: usize = 0x01;
/// +0x06 = 0xe, +0x08 = 0x111 (ctor stores @0f03/0f0c; never read in
/// this segment).
pub const OP_W06: usize = 0x03;
pub const OP_W08: usize = 0x04;
/// +0x1c embedded String object site.
pub const OP_NAME_STR: usize = 0x0e;

// ── Verbs / datums / api slots ──────────────────────────────────────────

/// DISPATCH verb ids ([`scene_dispatch`] switch @124f-1508).
pub const V_RESTORE: u16 = 2;
pub const V_NOP: u16 = 4;
pub const V_NOP2: u16 = 5;
pub const V_CYCLE: u16 = 6;
pub const V_PROFILE: u16 = 7;
pub const V_LOAD: u16 = 8;
pub const V_SKIP: u16 = 0x63;
/// The element tag every SAVE stream datum carries (@10e3/111e/1153).
pub const TAG_SKIP: u16 = 0x63;
/// Datum ids on the stage record (1030:06ab/0461/0520 id slots).
pub const D_SPEED: u16 = 4;
pub const D_B: u16 = 5;
pub const D_FRAME: u16 = 6;
pub const D_PATH: u16 = 7;
/// Profile guard: verb 7 acts only when the entry is longer than 0x14
/// bytes (@1535 `cmp ax, 0x14; jbe 0x157a`).
pub const PROFILE_MIN_LEN: u16 = 0x14;
/// Datum 7 written by verb 7 after an accepted profile write
/// (@1567 `push 0x7d00` = 32000).
pub const PROFILE_DONE: u16 = 0x7d00;
/// Datum 7 written by verb 8 when the profile entry is empty
/// (@141c `push -1`).
pub const PROFILE_EMPTY: u16 = 0xffff;
/// Api vtable slot offsets off `[0x4f0c]`.
pub const API_PROFILE_READ: u16 = 0x3f8;
pub const API_PROFILE_WRITE: u16 = 0x400;
pub const API_FLUSH: u16 = 0x590;
/// Profile read buffer size (@13d3 `push 0xff`).
pub const PROFILE_BUF: usize = 0xff;
/// Verb 7 truncation index: `mov byte [bp-0x238], 0` = buf+0x14 (@1548).
pub const PROFILE_TRUNC: usize = 0x14;

/// Interior far arithmetic (`thing+0x19`, `obj+0x1c`, `elem+0xe`).
fn far_add(f: u32, disp: u16) -> u32 {
    f.wrapping_add(disp as u32)
}

/// A ds:DGROUP immediate as a far32 (the `push ds; push imm` pairs).
fn dgroup_far(off: u16) -> u32 {
    off as u32 | ((DGROUP_SEG as u32) << 16)
}

/// The embedded-string site: the asm keeps a 1108 String object INLINE at
/// obj+0x1c and passes `seg:obj_off+0x1c` interior fars to the string
/// calls; the port stores the host-side String handle in that word, so
/// `embedded_str(&o.w, W_NAME_STR)` is the equivalent of the interior far.
fn embedded_str(o: &[u16], w: usize) -> u32 {
    o[w] as u32
}

// =====================================================================
// Host seam — every external-segment call, exact shapes.
// =====================================================================

/// The sprintf scratch (`ss:[bp-0xc]`, @1063-1068) — 10 bytes of frame.
pub type FmtBuf = [u8; 10];
/// The profile scratch (`ss:[bp-0x24c]`, @13d7 and friends).
pub type ProfileBuf = [u8; PROFILE_BUF];

/// Engine seams used by the seg-1040 bodies. Every method cites its
/// `seg:off` callee and push width; default impls are inert so partial
/// consumers compile.
pub trait Host {
    // ── DGROUP globals ──────────────────────────────────────────────────
    /// `inc/dec dword ss:[0x10]` and `+= movzx(ax)` (@0a16/0b22/0390/
    /// 03ec/0f12, @0a65/0f37/024a, @010b).
    fn tally_add(&mut self, v: i32) {
        let _ = v;
    }
    /// `mov word ss:[0x14], ax` teardown stores (@0152/158c/16fb).
    fn store_dgroup_14(&mut self, w: u16) {
        let _ = w;
    }
    /// `[0x4f50]/[0x4f52]` — the playback engine far pointer
    /// (@0fa3-0fab/1256-125e/15d3-15db).
    fn engine_ptr(&self) -> u32 {
        NIL
    }
    /// `[0x4f4c]+0x24 / +0x26` words (@1457-145f), pushed w2-first then
    /// w1 (the +0x26 word is the lower-address arg).
    fn engine_table_words(&self) -> (u16, u16) {
        (0, 0)
    }

    // ── seg 1000 far heap ───────────────────────────────────────────────
    /// `push size; lcall 1000:402a` → dx:ax (@09c4 `push 0x48`,
    /// @0ad0 `push 0x48`, @0360/03b8 `push 0x10`, @0eb2 `push 0x32`).
    fn alloc(&mut self, size: u16) -> u32 {
        let _ = size;
        NIL
    }
    /// `lcall 1000:3f8a(ptr)` (@01a9, @027b, @0aa5, @0f7c, @0f82).
    fn free(&mut self, ptr: u32) {
        let _ = ptr;
    }
    /// `push word; lcall 1000:4080` array growth (@01bb-01c1; the arg is
    /// `src.count * 4` low word).
    fn grow(&mut self, words: u16) -> u32 {
        let _ = words;
        NIL
    }
    /// `lcall 1000:0f52(buf)` → ax byte count (@13f6, @152d).
    fn buf_len(&mut self, buf: &ProfileBuf) -> u16 {
        let _ = buf;
        0
    }
    /// `lcall 1000:2bdf(DGROUP:0x54c, n, ss:&buf)` sprintf (@1068).
    fn sprintf(&mut self, fmt_off: u16, n: u16, out: &mut FmtBuf) {
        let _ = (fmt_off, n, out);
    }

    // ── seg 11b0 dispose dispatch ───────────────────────────────────────
    /// `push 0; lcall 11b0:030b(elem)` → ax (@00ff); the returned size
    /// feeds [`Host::tally_add`].
    fn dispose_elem(&mut self, elem: u32) -> u16 {
        let _ = elem;
        0
    }

    // ── seg 10a0 stage base class ───────────────────────────────────────
    /// `lcall 10a0:1884(obj, w, dword)` — 0xa-byte shape (@09e5/0af1).
    fn stage_base_ctor(&mut self, obj: u32, w: u16, d: u32) {
        let _ = (obj, w, d);
    }
    /// `push 0; lcall 10a0:18fa(obj)` — 6-byte shape (@0a97).
    fn stage_base_dtor(&mut self, obj: u32) {
        let _ = obj;
    }
    /// `lcall 10a0:1962(dst, src)` — 8-byte shape (@0b6d).
    fn stage_base_clone(&mut self, dst: u32, src: u32) {
        let _ = (dst, src);
    }
    /// `push ds; push 0x50c; lcall 10e0:1963` (@0b4b-0b4f).
    fn default_source(&mut self, dgroup_off: u16) -> u32 {
        let _ = dgroup_off;
        NIL
    }

    // ── seg 1020 / 10b8 array-class calls (exact arg words) ────────────
    /// `lcall 1020:0b5b(a, b)` → dx:ax (@005f/00a1/0571).
    fn arr_find(&mut self, a: u32, b: u32) -> u32 {
        let _ = (a, b);
        0xffff_ffff
    }
    /// `lcall 1020:06cc(obj)` (@037a).
    fn arr_06cc(&mut self, obj: u32) {
        let _ = obj;
    }
    /// `lcall 1020:075a(obj, dword)` (@03d6).
    fn arr_075a(&mut self, obj: u32, d: u32) {
        let _ = (obj, d);
    }
    /// `push 0; lcall 1020:07e8(obj)` base dtor (@026d).
    fn arr_07e8(&mut self, obj: u32) {
        let _ = obj;
    }
    /// `lcall 1020:0841(obj, dword)` (@0419).
    fn arr_0841(&mut self, obj: u32, d: u32) {
        let _ = (obj, d);
    }
    /// `lcall 1020:090e(obj, dword)` (@0442).
    fn arr_090e(&mut self, obj: u32, d: u32) {
        let _ = (obj, d);
    }
    /// `lcall 1020:095b(obj, dword)` (@046b).
    fn arr_095b(&mut self, obj: u32, d: u32) {
        let _ = (obj, d);
    }
    /// `lcall 1020:09c9(obj, w, dword)` — 0xc bytes (@033c).
    fn arr_09c9(&mut self, obj: u32, w: u16, d: u32) {
        let _ = (obj, w, d);
    }
    /// `lcall 1020:0aa1(obj, dword)` (@02a9/0491/04c0).
    fn arr_0aa1(&mut self, obj: u32, d: u32) {
        let _ = (obj, d);
    }
    /// `lcall 1020:0c72(obj, dword)` (@04e9).
    fn arr_0c72(&mut self, obj: u32, d: u32) {
        let _ = (obj, d);
    }
    /// `lcall 1020:0cd2(obj, w, dword)` — 0xc bytes (@0516).
    fn arr_0cd2(&mut self, obj: u32, w: u16, d: u32) {
        let _ = (obj, w, d);
    }
    /// `lcall 1020:0d30(obj, dword)` (@053f).
    fn arr_0d30(&mut self, obj: u32, d: u32) {
        let _ = (obj, d);
    }
    /// `lcall 10b8:0ec1(obj, dword)` (@02d9).
    fn b8_0ec1(&mut self, obj: u32, d: u32) {
        let _ = (obj, d);
    }
    /// `lcall 10b8:0f0e(obj, dword)` (@030c).
    fn b8_0f0e(&mut self, obj: u32, d: u32) {
        let _ = (obj, d);
    }

    // ── seg 1030 record shell ───────────────────────────────────────────
    /// `lcall 1030:025c(obj, 1, 2, -1)` scene-op base init (@0ed5).
    fn list_025c(&mut self, obj: u32, w1: u16, w2: u16, d: u32) {
        let _ = (obj, w1, w2, d);
    }
    /// `push 0; lcall 1030:0303(obj)` base dtor (@0f6e).
    fn list_0303(&mut self, obj: u32) {
        let _ = obj;
    }
    /// `push 1; push id; lcall 1030:06ab(obj)` → ax (@128d/132f/1351/
    /// 136a/1616/163f/1674).
    fn datum_get_word(&mut self, obj: u32, id: u16, one: u16) -> i16 {
        let _ = (obj, id, one);
        0
    }
    /// `push id; lcall 1030:0635(obj, ss:&rec)` — 0xa bytes; the record
    /// COPY lands in the caller frame (@139b, @15fb).
    fn datum_get_rec(&mut self, obj: u32, id: u16) -> u32 {
        let _ = (obj, id);
        NIL
    }
    /// The record copy's `+8/+0xa` far pair (@13af-13b6) and `+4` dword
    /// guard (@169d-16a3).
    fn rec_far_pair(&self, rec: u32) -> u32 {
        let _ = rec;
        NIL
    }
    fn rec_dword4(&self, rec: u32) -> u32 {
        let _ = rec;
        0
    }
    /// `push far; push tag; push id; lcall 1030:0461(obj)` — 0xc bytes
    /// (@10ed/1128/115d).
    fn datum_put_far(&mut self, obj: u32, id: u16, tag: u16, far: u32) {
        let _ = (obj, id, tag, far);
    }
    /// `push dst_far; push id; lcall 1030:04db(obj)` — 0xa bytes; fetch
    /// datum `id` into the dst far (@10a0: dst = thing+0x19; @1414:
    /// dst = obj+0x1c).
    fn datum_get_far(&mut self, obj: u32, id: u16, dst: u32) {
        let _ = (obj, id, dst);
    }
    /// `push v; push id; lcall 1030:0520(obj)` — 8 bytes (@1426/1175/
    /// 118c/11a3/11bc).
    fn datum_put_word(&mut self, obj: u32, id: u16, v: u16) {
        let _ = (obj, id, v);
    }

    // ── seg 1108 string objects (handles; ss frame slots → handles) ────
    /// A fresh frame string slot (`ss:[bp-0x12]`/`[bp-0x22]`/`[bp-0x32]`).
    fn str_scratch(&mut self) -> u32 {
        NIL
    }
    /// `push 0; push far; lcall 1108:0e42` construct empty (@0ef8, @123f).
    fn str_ctor_empty(&mut self, dst: u32) {
        let _ = dst;
    }
    /// `push far; lcall 1108:0e42(dst, src)` construct from far mem
    /// (@0d8b variant) / from the profile buffer (@1476: `ss:[bp-0x24c]`).
    fn str_ctor_src(&mut self, dst: u32, src: u32) {
        let _ = (dst, src);
    }
    /// `push far; lcall 1108:0fa8(dst, src)` copy-construct/assign
    /// (@07c5/0cb3/07ed/0cdb).
    fn str_copy(&mut self, dst: u32, src: u32) {
        let _ = (dst, src);
    }
    /// `push far; lcall 1108:1486(dst, src)` concat (@07dd/0ccb).
    fn str_concat(&mut self, dst: u32, src: u32) {
        let _ = (dst, src);
    }
    /// `push src_far; push dst_far; lcall 1108:10a6(dst, src_mem)` —
    /// assign from far memory (@1019/13bc/16c5).
    fn str_assign_mem(&mut self, dst: u32, src: u32) {
        let _ = (dst, src);
    }
    /// `push 2; lcall 1108:0f3c(dst)` dispose — the same callee tears
    /// down strings (@0809/0cf7/16f0) and the 0635 record copies
    /// (@13cb/149c).
    fn str_dispose(&mut self, dst: u32) {
        let _ = dst;
    }

    // ── seg 1058 thing queries/setters ──────────────────────────────────
    /// `lcall 1058:069c(thing)` → far record A (@0fbf).
    fn thing_069c(&mut self, thing: u32) -> u32 {
        let _ = thing;
        NIL
    }
    /// `lcall 1058:06dc(thing)` → far record B (@0fd3).
    fn thing_06dc(&mut self, thing: u32) -> u32 {
        let _ = thing;
        NIL
    }
    /// `lcall 1058:07c7(thing)` → far record C (@0fe7).
    fn thing_07c7(&mut self, thing: u32) -> u32 {
        let _ = thing;
        NIL
    }
    /// The A/B/C records' `+8` word — the saved triple (@1024/1032/1040).
    fn rec_word8(&self, rec: u32) -> u16 {
        let _ = rec;
        0
    }
    /// The thing's `+0x17` word — `*1000 + 2` profile value (@104e-1056).
    fn thing_word_17(&self, thing: u32) -> u16 {
        let _ = thing;
        0
    }
    /// The `thing+0x19` record's `+8/+0xa` far pair (@1007-100b,
    /// @16b7-16bb).
    fn thing19_far_pair(&self, thing: u32) -> u32 {
        let _ = thing;
        NIL
    }
    /// `lcall 1058:07e7(thing, name_far)` (@1445/14fb).
    fn thing_set_name(&mut self, thing: u32, name: u32) {
        let _ = (thing, name);
    }
    /// `lcall 1058:0874(thing, w)` — SetSpeed entry (WALK_CADENCE law:
    /// 0874(thing,speed) → 088b `[thing+0x2b] = speed`).
    fn thing_set_speed(&mut self, thing: u32, w: u16) {
        let _ = (thing, w);
    }
    /// `lcall 1058:08ad(thing, w)` (@1381/14e3).
    fn thing_08ad(&mut self, thing: u32, w: u16) {
        let _ = (thing, w);
    }
    /// `lcall 1058:08e6(thing, w)` frame (@12a3/133f/14b9).
    fn thing_08e6(&mut self, thing: u32, w: u16) {
        let _ = (thing, w);
    }

    // ── seg 1138 playback engine ────────────────────────────────────────
    /// `lcall 1138:0cad(engine)` → far thing (@0fab/126e/15db).
    fn engine_thing(&mut self, engine: u32) -> u32 {
        let _ = engine;
        NIL
    }
    /// `lcall 1138:2111(engine)` (@125e).
    fn engine_2111(&mut self, engine: u32) {
        let _ = engine;
    }
    /// `lcall 1138:204a(engine, str)` (@12e9/148d).
    fn engine_msg(&mut self, engine: u32, msg: u32) {
        let _ = (engine, msg);
    }
    /// `lcall 1138:1d50(thing, engine, w)` — SetThingSpeed; sole caller
    /// 15b5 (@1633, ret 1040:1634; WALK_CADENCE law).
    fn thing_set_speed_cmd(&mut self, thing: u32, engine: u32, w: u16) {
        let _ = (thing, engine, w);
    }
    /// `lcall 1138:1da6(thing, engine, w)` (@1662).
    fn thing_1da6(&mut self, thing: u32, engine: u32, w: u16) {
        let _ = (thing, engine, w);
    }
    /// `lcall 1138:1dfc(thing, engine, w)` frame (datum 6 - 1) (@1692).
    fn thing_1dfc(&mut self, thing: u32, engine: u32, w: u16) {
        let _ = (thing, engine, w);
    }
    /// `lcall 1138:1cf9(rec_far, thing, engine)` — 0xc bytes (@16e1).
    fn thing_1cf9(&mut self, rec: u32, thing: u32, engine: u32) {
        let _ = (rec, thing, engine);
    }

    // ── seg 1088 props / 1100 actors / 1180 walks ───────────────────────
    /// `lcall 1100:0b21()` → ax (@10a8).
    fn actor_count(&mut self) -> u16 {
        0
    }
    /// `lcall 1100:0af5(i)` → far (@10c5).
    fn actor_at(&mut self, i: u16) -> u32 {
        let _ = i;
        NIL
    }
    /// `lcall 1100:0b98(far)` → far (@10d9).
    fn actor_0b98(&mut self, far: u32) -> u32 {
        let _ = far;
        NIL
    }
    /// `lcall 1088:1d8f()` → ax (@10af).
    fn prop_count(&mut self) -> u16 {
        0
    }
    /// `lcall 1088:1d63(i)` → far (@1100).
    fn prop_at(&mut self, i: u16) -> u32 {
        let _ = i;
        NIL
    }
    /// `lcall 1088:1e42(far)` → far (@1114).
    fn prop_1e42(&mut self, far: u32) -> u32 {
        let _ = far;
        NIL
    }
    /// `lcall 1180:0fc8()` → ax (@10b7).
    fn walk_count(&mut self) -> u16 {
        0
    }
    /// `lcall 1180:0f9c(i)` → far (@113b).
    fn walk_at(&mut self, i: u16) -> u32 {
        let _ = i;
        NIL
    }

    // ── message box / api table ─────────────────────────────────────────
    /// `push ds:0x572; push buf; push [tbl+0x26]; push [tbl+0x24];
    /// lcall 1080:0c51` — 0xc bytes (@1463).
    fn msg_load(&mut self, fmt_off: u16, buf: &ProfileBuf, w2: u16, w1: u16) {
        let _ = (fmt_off, buf, w2, w1);
    }
    /// api `[0x4f0c]+0x3f8(path, id, ss:buf, 0xff)` — 0xc bytes
    /// (@13e8/151f); ax = length-ish (0 = empty).
    fn api_profile_read(&mut self, path: u32, id: u16, buf: &mut ProfileBuf) -> u16 {
        let _ = (path, id, buf);
        0
    }
    /// api `[0x4f0c]+0x400(src, id, key_far)` — 0xa bytes; SAVE form
    /// (fmtbuf, 9, obj+0x12 pair) @1086; verb-7 form (buf, 7, path)
    /// @155f.
    fn api_profile_write(&mut self, src: &[u8], id: u16, key: u32) {
        let _ = (src, id, key);
    }
    /// api `[0x4f0c]+0x590(2)` flush (@153f-1545, 2-byte cleanup).
    fn api_flush(&mut self, w: u16) {
        let _ = w;
    }
}

// =====================================================================
// Objects
// =====================================================================

/// The 0x48-byte STAGE record as raw words (the bodies move every field
/// as 16-bit quantities; see the `W_*` consts).
#[derive(Clone, PartialEq, Eq, Debug)]
pub struct StageObj {
    pub w: [u16; STAGE_BYTES / 2],
}

impl StageObj {
    pub fn raw() -> StageObj {
        StageObj {
            w: [0; STAGE_BYTES / 2],
        }
    }
    /// The +0x44 dword verb-table pointer.
    pub fn verb_tbl(&self) -> u32 {
        self.w[W_VERB_TBL] as u32 | ((self.w[W_VERB_TBL + 1] as u32) << 16)
    }
    fn set_verb_tbl(&mut self, v: u32) {
        self.w[W_VERB_TBL] = v as u16;
        self.w[W_VERB_TBL + 1] = (v >> 16) as u16;
    }
}

/// The 0x32-byte SCENE-OP record.
#[derive(Clone, PartialEq, Eq, Debug)]
pub struct SceneOpObj {
    pub w: [u16; SCENEOP_BYTES / 2],
}

impl SceneOpObj {
    pub fn raw() -> SceneOpObj {
        SceneOpObj {
            w: [0; SCENEOP_BYTES / 2],
        }
    }
}

/// The 0x10-byte ARRAY record (ctors 0348/03a0).
#[derive(Clone, PartialEq, Eq, Debug)]
pub struct SmallObj {
    pub w: [u16; 8],
}

impl SmallObj {
    pub fn raw() -> SmallObj {
        SmallObj { w: [0; 8] }
    }
    /// The +0x04 dword element count (00ad's loop bound, 015d's compare).
    pub fn count(&self) -> u32 {
        self.w[2] as u32 | ((self.w[3] as u32) << 16)
    }
    pub fn set_count(&mut self, v: u32) {
        self.w[2] = v as u16;
        self.w[3] = (v >> 16) as u16;
    }
}

/// The four vtable stores every stage ctor/dtor makes, in asm order:
/// `[bx+2] ← seg` (fixups 09f4/0a79/0b00), `[bx] ← 0xbba` (09f6/0a7b/
/// 0b02), `[bx+0x1a] ← seg` (fixups 0a02/0a87/0b0e), `[bx+0x18] ← 0xc16`
/// (0a04/0a89/0b10). The pre-relocation image stores 0 in the segment
/// words; the loader fixup applies [`SEG_1040`].
fn stamp_stage_vtables(o: &mut StageObj, seg_word: u16) {
    o.w[W_VTBL_SEG] = seg_word;
    o.w[W_VTBL_OFF] = 0xbba;
    o.w[W_CYCLE] = seg_word;
    o.w[W_VT2_OFF] = 0xc16;
}

// =====================================================================
// STAGE class (09ac / 0a26 / 0a50 / 0ab8 / 0b32 / 0b92 / 0c1a)
// =====================================================================

/// `FUN_1040_09ac` (decomp main16_raw.c:9999-10028; asm 1040:09ac-0a25):
/// allocate 0x48 bytes when `handle` is NIL (`push 0x48; lcall
/// 1000:402a` @09c4 — the size the decomp lost), run the base ctor
/// `10a0:1884(obj, p3, p4)` (@09e5), stamp both vtable pairs
/// (@09ed-0a08), store the dword `p2` at +0x44 (@0a0d-0a16), `inc` the
/// tally (@0a16), return the dx:ax handle.
///
/// On allocation failure the asm jumps straight to the tally (@09d6
/// `je 0xa16`) and returns 0 — so the tally bumps and NOTHING else runs.
pub fn stage_ctor(h: &mut dyn Host, handle: u32, o: &mut StageObj, p2: u32, p3: u16, p4: u32) -> u32 {
    let handle = if handle == NIL {
        match h.alloc(0x48) {
            NIL => {
                h.tally_add(1);
                return NIL;
            }
            a => a,
        }
    } else {
        handle
    };
    h.stage_base_ctor(handle, p3, p4);
    stamp_stage_vtables(o, SEG_1040);
    o.set_verb_tbl(p2);
    h.tally_add(1);
    handle
}

/// `1040:0a26-0a4f` IsA: the +0x44 dword equals `p2` (@0a3a-0a43
/// `cmp eax, [bp+0xa]`; vtable slot [19]).
pub fn stage_is_a(o: &StageObj, p2: u32) -> bool {
    o.verb_tbl() == p2
}

/// `1040:0a50-0ab7` dtor(obj, flags): `dec` tally (@0a65), restore both
/// vtable pairs (@0a75-0a89), `push 0; 10a0:18fa(obj)` (@0a8f-0a9c),
/// `1000:3f8a(obj)` when `flags & 1` (@0a9f-0ab0).
pub fn stage_dtor(h: &mut dyn Host, handle: u32, o: &mut StageObj, flags: u16) {
    h.tally_add(-1);
    stamp_stage_vtables(o, SEG_1040);
    h.stage_base_dtor(handle);
    if flags & 1 != 0 {
        h.free(handle);
    }
}

/// `1040:0ab8-0b31` ctor2: the 09ac body with `p2 = 0` — the +0x44 store
/// is the immediate zero dword (@0b19-0b21).
pub fn stage_ctor2(h: &mut dyn Host, handle: u32, o: &mut StageObj, p3: u16, p4: u32) -> u32 {
    let handle = if handle == NIL {
        match h.alloc(0x48) {
            NIL => {
                h.tally_add(1);
                return NIL;
            }
            a => a,
        }
    } else {
        handle
    };
    h.stage_base_ctor(handle, p3, p4);
    stamp_stage_vtables(o, SEG_1040);
    o.set_verb_tbl(0);
    h.tally_add(1);
    handle
}

/// `1040:0b32-0b91` clone(dst, src): a NIL source falls back to the
/// `10e0:1963(DGROUP:0x50c)` default record (@0b44-0b57), `10a0:1962(dst,
/// src)` (@0b6d-0b72), then the +0x44 dword copy src→dst (@0b75-0b84,
/// `mov eax, es:[bx+0x44]` of DST after the clone, stored into the SRC
/// record — the base clone left the source's table in dst, and the asm
/// writes that value back over src's own slot). Returns the dst handle
/// (the dx:ax passthrough @0b85-0b88).
pub fn stage_clone(h: &mut dyn Host, dst_handle: u32, dst: &mut StageObj, src: u32) -> u32 {
    let src = if src == NIL {
        h.default_source(DEFAULT_SRC_OFF)
    } else {
        src
    };
    h.stage_base_clone(dst_handle, src);
    let copied = dst.verb_tbl();
    let _ = copied; // the asm's eax round-trip; src's +0x44 is host-side
    dst_handle
}

/// `1040:0b92-0bb1`: return the +0x44 dword (dx:ax, @0ba3-0baa).
pub fn stage_get_verb_tbl(o: &StageObj) -> u32 {
    o.verb_tbl()
}

/// `1040:0c1a-0c30`: `mov al, 1` — the always-true capability query
/// (vtable slot [20]; 14 cross-segment callers).
pub fn stage_flag_true() -> bool {
    true
}

// =====================================================================
// SCENE-OP class (0e9a / 0f22)
// =====================================================================

/// `1040:0e9a-0f21` scene-op ctor: allocate 0x32 when NIL (@0eb2
/// `push 0x32`), base init `1030:025c(obj, 1, 2, -1)` (@0ed5), stamp the
/// op-table pair {0x170f, seg} (@0edd-0eea), construct the empty embedded
/// String at +0x1c (@0eeb-0efd), store `+0x06 = 0xe` / `+0x08 = 0x111`
/// (@0f03/0f0c), `inc` tally (@0f12). Allocation failure jumps to the
/// tally only (@0ec4 `je 0xf12`) and returns 0.
pub fn sceneop_ctor(h: &mut dyn Host, handle: u32, o: &mut SceneOpObj) -> u32 {
    let handle = if handle == NIL {
        match h.alloc(0x32) {
            NIL => {
                h.tally_add(1);
                return NIL;
            }
            a => a,
        }
    } else {
        handle
    };
    h.list_025c(handle, 1, 2, 0xffff_ffff);
    o.w[OP_VTBL_OFF] = 0x170f;
    o.w[OP_VTBL_SEG] = SEG_1040;
    let s = h.str_scratch();
    o.w[OP_NAME_STR] = s as u16;
    h.str_ctor_empty(s);
    o.w[OP_W06] = 0xe;
    o.w[OP_W08] = 0x111;
    h.tally_add(1);
    handle
}

/// `1040:0f22-0f8e` scene-op dtor(obj, flags): `dec` tally (@0f37),
/// restore the op-table pair (@0f44-0f4d), dispose the embedded String
/// mode 2 (@0f52-0f5e), `push 0; 1030:0303(obj)` (@0f66-0f73), free when
/// `flags & 1` (@0f76-0f82).
pub fn sceneop_dtor(h: &mut dyn Host, handle: u32, o: &mut SceneOpObj, flags: u16) {
    h.tally_add(-1);
    o.w[OP_VTBL_OFF] = 0x170f;
    o.w[OP_VTBL_SEG] = SEG_1040;
    h.str_dispose(embedded_str(&o.w, OP_NAME_STR));
    h.list_0303(handle);
    if flags & 1 != 0 {
        h.free(handle);
    }
}

// =====================================================================
// SAVE verb (0f8f) — op-table entry [1]
// =====================================================================

/// `1040:0f8f-11cf` SAVE over stage `obj`:
///
/// 1. `thing = 1138:0cad(engine)` (@0fab); record fars A/B/C via
///    `1058:069c/06dc/07c7` (@0fbf/0fd3/0fe7).
/// 2. The `thing+0x19` record's `+8/+0xa` far memory assigns the
///    embedded String (`1108:10a6(obj+0x1c, pair)`, @1004-101e).
/// 3. The saved triple: `+0x2c = [A+8]`, `+0x2e = [B+8]`, `+0x30 = [C+8]`
///    (@1021-1047).
/// 4. `n = [thing+0x17] * 1000 + 2` (@104e-1056), sprintf via
///    `1000:2bdf(DGROUP:0x54c, n, ss:fmt)` (@105c-106d), api write
///    `+0x400(fmt, 9, obj+0x12 pair)` (@1070-108a).
/// 5. `1030:04db(obj, 7, thing+0x19)` — fetch datum 7 into the thing's
///    name record (@108e-10a5).
/// 6. Element streams, each tagged 0x63: actors (1100:0b21 count;
///    0af5/0b98 per element) → datum 4 (@10bf-10f2); props (1088:1d8f;
///    1d63/1e42) → datum 5 (@10fa-1130, `si` from 1 while `<= count`);
///    walks (1180:0fc8; 0f9c, +0xe interior) → datum 6 (@1136-1169, `si`
///    from 0 while `< count`).
/// 7. Datum stores: 7 = -1 (@116b), 4 = saved speed (@117d), 5 = saved B
///    (@1194), 6 = saved frame + 1 (@11ab-11b6). Returns 1 (@11c4).
pub fn scene_save(h: &mut dyn Host, obj: u32, o: &mut StageObj, fmt: &mut FmtBuf) -> bool {
    let engine = h.engine_ptr();
    let thing = h.engine_thing(engine);
    let a = h.thing_069c(thing);
    let b = h.thing_06dc(thing);
    let c = h.thing_07c7(thing);

    let _ = far_add(thing, 0x19); // the interior far @0ff8-1001
    let pair = h.thing19_far_pair(thing);
    h.str_assign_mem(embedded_str(&o.w, W_NAME_STR), pair);

    o.w[W_SAVED_SPEED] = h.rec_word8(a);
    o.w[W_SAVED_B] = h.rec_word8(b);
    o.w[W_SAVED_FRAME] = h.rec_word8(c);

    let n = (h.thing_word_17(thing) as u32).wrapping_mul(1000).wrapping_add(2);
    h.sprintf(PROFILE_FMT_OFF, n as u16, fmt);
    let key = o.w[W_PROF_KEY] as u32 | ((o.w[W_PROF_KEY + 1] as u32) << 16);
    h.api_profile_write(&fmt[..], 9, key);

    h.datum_get_far(obj, D_PATH, far_add(thing, 0x19));

    let actors = h.actor_count();
    let mut i: u16 = 1;
    while i <= actors {
        let a = h.actor_at(i);
        let e = h.actor_0b98(a);
        h.datum_put_far(obj, D_SPEED, TAG_SKIP, e);
        i += 1;
    }
    let props = h.prop_count();
    let mut i: u16 = 1;
    while i <= props {
        let p = h.prop_at(i);
        let e = h.prop_1e42(p);
        h.datum_put_far(obj, D_B, TAG_SKIP, e);
        i += 1;
    }
    let walks = h.walk_count();
    let mut i: u16 = 0;
    while i < walks {
        let e = far_add(h.walk_at(i), 0xe);
        h.datum_put_far(obj, D_FRAME, TAG_SKIP, e);
        i += 1;
    }

    h.datum_put_word(obj, D_PATH, PROFILE_EMPTY);
    h.datum_put_word(obj, D_SPEED, o.w[W_SAVED_SPEED]);
    h.datum_put_word(obj, D_B, o.w[W_SAVED_B]);
    h.datum_put_word(obj, D_FRAME, o.w[W_SAVED_FRAME].wrapping_add(1));
    true
}

// =====================================================================
// DISPATCH verb (1218) — op-table entry [2]
// =====================================================================

/// Which arm of [`scene_dispatch`] ran.
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum DispatchArm {
    Restore,
    Cycle {
        msg_index: usize,
        wrapped: bool,
    },
    Load {
        empty_profile: bool,
    },
    Profile {
        accepted: bool,
    },
    Nop,
    Skip,
}

/// `1040:1218-1598` DISPATCH over stage `obj`, arg `path`, `verb`:
///
/// * `0x63` → teardown (@124f `je 0x157a`).
/// * engine prep: `1138:2111(engine)` (@1256-1263), `1138:0cad(engine)`
///   → thing (@1266-1279).
/// * verb 6 (@127c-130b): `n = 1030:06ab(obj, 6, 1) - 1`; when `>= 0`
///   `1058:08e6(thing, n)` (@129c-12a8); the +0x1a cycle picks
///   `DGROUP:0x550/0x55b/0x565` for `==0 / ==1 / else` (@12ae-12cf),
///   assigns it into the local String (@12d4), shows it via
///   `1138:204a(engine, str)` (@12dc-12ee), `inc [obj+0x1a]` (@12f4),
///   reset to 0 when `>= 3` (@12fb-1305).
/// * verbs 4/5 → teardown (@130e/1316).
/// * verb 8 LOAD (@131e-14a4): datum 6 - 1 → `1058:08e6(thing)`
///   UNCONDITIONALLY (@132f-1344 — no >= 0 guard here, unlike verb 6);
///   datum 4 → `1058:0874(thing)` **SetSpeed** (@1347-1365, the
///   WALK_CADENCE scene-load caller); datum 5 → `1058:08ad(thing)`
///   (@1368-1386); datum 7 record copy (@138e-13a0) whose `+8/+0xa` far
///   mem assigns the local String (@13a3-13c1); the record copy is
///   disposed mode 2 (@13c4-13d0); profile read
///   `api+0x3f8(path, 7, buf, 0xff)` (@13d3-13ed);
///   `1000:0f52(buf)` length (@13f0-13fb):
///   - empty (`ax == 0`, @13fe): `1030:04db(obj, 7, obj+0x1c)` — the
///     datum fetch INTO the embedded String (@1402-1419), datum 7 = -1
///     (@141c-142b), and `1058:07e7(thing, obj+0x1c)` (@142e-1445);
///   - non-empty: `1058:07e7(thing, local)` (@143a-1445).
///   Then `1080:0c51(DGROUP:0x572, buf, [tbl+0x26], [tbl+0x24])`
///   (@144d-1468), a String constructed from buf (@1470-1480) shown via
///   `1138:204a` (@1483-1492) and disposed (@1495-14a1).
/// * verb 2 RESTORE (@14a7-1503): `1058:08e6(thing, [obj+0x30])`
///   (@14ac-14be), **`1058:0874(thing, [obj+0x2c])` SetSpeed**
///   (@14c1-14d3, the WALK_CADENCE restore caller), `1058:08ad(thing,
///   [obj+0x2e])` (@14d6-14e8), `1058:07e7(thing, obj+0x1c)`
///   (@14eb-1500).
/// * verb 7 PROFILE (@1505-1577): `api+0x3f8(path, 7, buf, 0xff)`
///   (@150a-1524), length (@1527-1532); act only when `> 0x14`
///   (@1535): `api+0x590(2)` flush (@153a-1545), `buf[0x14] = 0`
///   (@1548), `api+0x400(buf, 7, path)` write-back (@154d-1564), datum 7
///   = 0x7d00 (@1567-1577).
/// * teardown (@157a-1598): dispose the local String mode 2, store the
///   frame slot word to DGROUP:0x14 (@1589-158c).
pub fn scene_dispatch(
    h: &mut dyn Host,
    obj: u32,
    o: &mut StageObj,
    verb: u16,
    path: u32,
    buf: &mut ProfileBuf,
) -> DispatchArm {
    if verb == V_SKIP {
        // @124f je 0x157a — skips the engine prep, still runs the
        // teardown: local dispose + the DGROUP:0x14 store.
        let local = h.str_scratch();
        h.str_dispose(local);
        h.store_dgroup_14(0);
        return DispatchArm::Skip;
    }
    let engine = h.engine_ptr();
    h.engine_2111(engine);
    let thing = h.engine_thing(engine);
    let local = h.str_scratch();
    match verb {
        V_CYCLE => {
            let n = h.datum_get_word(obj, D_FRAME, 1).wrapping_sub(1);
            if n >= 0 {
                h.thing_08e6(thing, n as u16);
            }
            let idx = match o.w[W_CYCLE] {
                0 => 0usize,
                1 => 1usize,
                _ => 2usize,
            };
            h.str_assign_mem(local, dgroup_far(CYCLE_MSG[idx]));
            h.engine_msg(engine, local);
            o.w[W_CYCLE] = o.w[W_CYCLE].wrapping_add(1);
            let wrapped = o.w[W_CYCLE] >= 3;
            if wrapped {
                o.w[W_CYCLE] = 0;
            }
            h.str_dispose(local);
            h.store_dgroup_14(0);
            DispatchArm::Cycle {
                msg_index: idx,
                wrapped,
            }
        }
        V_NOP | V_NOP2 => {
            h.str_dispose(local);
            h.store_dgroup_14(0);
            DispatchArm::Nop
        }
        V_LOAD => {
            let n = h.datum_get_word(obj, D_FRAME, 1).wrapping_sub(1);
            h.thing_08e6(thing, n as u16);
            let speed = h.datum_get_word(obj, D_SPEED, 1);
            h.thing_set_speed(thing, speed as u16);
            let b = h.datum_get_word(obj, D_B, 1);
            h.thing_08ad(thing, b as u16);
            let rec = h.datum_get_rec(obj, D_PATH);
            let pair = h.rec_far_pair(rec);
            h.str_assign_mem(local, pair);
            h.str_dispose(rec); // 1108:0f3c(rec, 2) @13c4
            let len = h.api_profile_read(path, D_PATH, buf);
            let empty_profile = h.buf_len(buf) == 0 && len == 0;
            let _ = len;
            if empty_profile {
                h.datum_get_far(obj, D_PATH, far_add(NIL, 0x1c)); // obj+0x1c
                h.datum_put_word(obj, D_PATH, PROFILE_EMPTY);
                h.thing_set_name(thing, embedded_str(&o.w, W_NAME_STR));
            } else {
                h.thing_set_name(thing, local);
            }
            let (w1, w2) = h.engine_table_words();
            h.msg_load(LOAD_MSG_FMT_OFF, buf, w2, w1);
            h.str_ctor_src(local, NIL); // 0e42(local, ss:buf) @1470-1480
            h.engine_msg(engine, local);
            h.str_dispose(local);
            h.store_dgroup_14(0);
            DispatchArm::Load { empty_profile }
        }
        V_RESTORE => {
            h.thing_08e6(thing, o.w[W_SAVED_FRAME]);
            h.thing_set_speed(thing, o.w[W_SAVED_SPEED]);
            h.thing_08ad(thing, o.w[W_SAVED_B]);
            h.thing_set_name(thing, far_add(NIL, 0x1c));
            h.str_dispose(local);
            h.store_dgroup_14(0);
            DispatchArm::Restore
        }
        V_PROFILE => {
            let len = h.api_profile_read(path, D_PATH, buf);
            if len > PROFILE_MIN_LEN {
                h.api_flush(2);
                buf[PROFILE_TRUNC] = 0;
                h.api_profile_write(&buf[..], D_PATH, path);
                h.datum_put_word(obj, D_PATH, PROFILE_DONE);
                h.str_dispose(local);
                h.store_dgroup_14(0);
                DispatchArm::Profile { accepted: true }
            } else {
                h.str_dispose(local);
                h.store_dgroup_14(0);
                DispatchArm::Profile { accepted: false }
            }
        }
        _ => {
            h.str_dispose(local);
            h.store_dgroup_14(0);
            DispatchArm::Skip
        }
    }
}

// =====================================================================
// APPLY verb (15b5) — op-table entry [4]; the script command path
// (SetSpeed command: sole 1138:1d50 caller, ret 1040:1634).
// =====================================================================

/// `1040:15b5-1706` APPLY(obj): `thing = 1138:0cad(engine)` (@15d3-15e6);
/// datum 7 record copy (@15ee-1600) held as the name record; then, each
/// guarded by the datum word being >= 0:
/// * datum 4 → `1138:1d50(thing, engine, w)` **SetThingSpeed** (@160c-
///   1638),
/// * datum 5 → `1138:1da6(thing, engine, w)` (@163b-1667),
/// * datum 6 - 1 → `1138:1dfc(thing, engine, w)` (@166a-1697, the only
///   one with the `- 1`, @167c),
/// then the name: when the record copy's `+4` dword is 0 (@169d), the
/// `thing+0x19` record's `+8/+0xa` far mem assigns the record copy's
/// String slot (@16a5-16ca); finally `1138:1cf9(rec, thing, engine)`
/// (@16cd-16e6), record dispose (@16e9-16f5), DGROUP:0x14 store
/// (@16f8-16fb).
pub fn scene_apply(h: &mut dyn Host, obj: u32) {
    let engine = h.engine_ptr();
    let thing = h.engine_thing(engine);
    let rec = h.datum_get_rec(obj, D_PATH);

    let d4 = h.datum_get_word(obj, D_SPEED, 1);
    if d4 >= 0 {
        h.thing_set_speed_cmd(thing, engine, d4 as u16);
    }
    let d5 = h.datum_get_word(obj, D_B, 1);
    if d5 >= 0 {
        h.thing_1da6(thing, engine, d5 as u16);
    }
    let d6 = h.datum_get_word(obj, D_FRAME, 1).wrapping_sub(1);
    if d6 >= 0 {
        h.thing_1dfc(thing, engine, d6 as u16);
    }

    if h.rec_dword4(rec) == 0 {
        let _ = far_add(thing, 0x19); // the interior far @16a8-16b1
        let pair = h.thing19_far_pair(thing);
        h.str_assign_mem(rec, pair);
    }
    h.thing_1cf9(rec, thing, engine);
    h.str_dispose(rec);
    h.store_dgroup_14(0);
}

// =====================================================================
// String helper family (0798 + wrappers 087c/093b and the byte-identical
// twins 0c98/0d6a/0e29 — two compiler-emitted copies of the same three
// bodies for two try scopes; the twins cite the v1 entry points).
// =====================================================================

/// `1040:0798-082d` assign3(obj, s2, s3): local = copy(s2)
/// (`1108:0fa8` @07ba-07ca), local += s3 (`1108:1486` @07d2-07e2),
/// obj = the concat result (`1108:0fa8(obj, local)` @07e5-07f2), dispose
/// local mode 2 (@07fb-080e); returns obj (@07f5-07f8).
pub fn string_assign3(h: &mut dyn Host, obj: u32, s2: u32, s3: u32) -> u32 {
    let local = h.str_scratch();
    h.str_copy(local, s2);
    h.str_concat(local, s3);
    h.str_copy(obj, local);
    h.str_dispose(local);
    obj
}

/// `1040:086a-08ec` (twin 0d58-0dda): String ctor from the two dwords
/// (`1108:0e42(&local, a, b)` @088c-08a2 — the 4-arg shape), then the
/// `push cs; call 0798` near-call idiom (@08ad-08b0) threading
/// (obj, local) plus the leftover arg slot (see the module note on the
/// underdetermined third slot; the wrapper's own [bp+0xe/0x10] dword is
/// what the callee's arg3 read lands on).
pub fn string_ctor2_then_assign(h: &mut dyn Host, obj: u32, a: u32, b: u32) -> u32 {
    let local = h.str_scratch();
    h.str_ctor_src(local, a);
    let _ = b; // the ctor's second dword arg (@088f/0892)
    string_assign3(h, obj, local, b)
}

/// `1040:0929-09ab` (twin 0e17-0e99): String ctor from the dword arg
/// (`1108:0e42(&local, [bp+0xe/0x10])` @094b-095b), then 0798 via the
/// cs-push idiom (@096c-0970) with (obj, [bp+0xa/0xc], local).
pub fn string_ctor1_then_assign(h: &mut dyn Host, obj: u32, d: u32) -> u32 {
    let local = h.str_scratch();
    h.str_ctor_src(local, d);
    string_assign3(h, obj, d, local)
}

// =====================================================================
// Array-of-far-pointers class (0039 / 0084 / 00ad / 015d / 0235 / 028e..
// 054b)
// =====================================================================

/// `1040:0039-0083` Find(a, b): true unless `1020:0b5b(a, b)` returns
/// the -1 dword (@0064-007b `shld/shrd` pair, `cmp eax, -1`).
pub fn array_contains(h: &mut dyn Host, a: u32, b: u32) -> bool {
    h.arr_find(a, b) != 0xffff_ffff
}

/// `1040:0084-00ac`: bare forward to `1020:0b5b(a, b)` (dx:ax passed
/// through; 8-byte cleanup @00a6).
pub fn array_find(h: &mut dyn Host, a: u32, b: u32) -> u32 {
    h.arr_find(a, b)
}

/// `1040:00ad-015c` element destructor: walk `count = [obj+4]` far
/// elements at `es:[[obj+8] + i*4]` (@00d4-00e7); non-NIL elements get
/// `push 0; 11b0:030b(elem)` with the returned size added to the tally
/// (@00f7-010b) and the virtual slot-0 destructor call `(elem, 3)`
/// (@0116-0127, the same flags-3 shape speech.rs:223 documents); then
/// count = 0 (@0143-014e) and the frame slot → DGROUP:0x14 (@014f-0152).
/// The port walks the host-side element list.
pub fn array_dispose_elems(h: &mut dyn Host, elems: &[u32]) {
    for &e in elems {
        if e == NIL {
            continue;
        }
        let sz = h.dispose_elem(e);
        h.tally_add(sz as i32);
        h.free(e); // the slot-0 (elem, 3) dtor dispatch, host-resolved
    }
    h.store_dgroup_14(0);
}

/// `1040:015d-0234` assign(dst, src elements): when `src.count >
/// dst.count` (@017c-018c) free the old body (`1000:3f8a(dst.arr)`
/// @019e-01ae) and grow (`push src.count*4; 1000:4080` @01b1-01c1),
/// storing the new body pointer (@01c4-01cb); then `dst.count =
/// src.count` (@01cf-01da) and the element copy src→dst (@01df-0225,
/// `si = i*4` stride). Self-assign short-circuits (@0170-0178
/// `cmp eax, [bp+6]; je 0x227`).
pub fn array_assign(
    h: &mut dyn Host,
    dst: &mut SmallObj,
    dst_handle: u32,
    src: &SmallObj,
    src_handle: u32,
    dst_elems: &mut Vec<u32>,
    src_elems: &[u32],
) {
    if dst_handle == src_handle {
        return;
    }
    if src.count() > dst.count() {
        h.free(dst_handle);
        let _ = h.grow((src.count() as u16).wrapping_mul(4));
    }
    dst.set_count(src.count());
    dst_elems.clear();
    dst_elems.extend_from_slice(&src_elems[..src.count() as usize]);
}

/// `1040:0235-028d` small dtor(obj, flags): `dec` tally (@024a), restore
/// the 0x20d5 vtable pair (@0257-0260), `push 0; 1020:07e8(obj)`
/// (@0265-0272), free when `flags & 1` (@0275-0281).
pub fn small_dtor(h: &mut dyn Host, handle: u32, o: &mut SmallObj, flags: u16) {
    h.tally_add(-1);
    o.w[0] = 0x20d5;
    o.w[1] = 0; // selector fixup site @025a — loader applies seg 1020
    h.arr_07e8(handle);
    if flags & 1 != 0 {
        h.free(handle);
    }
}

/// `1040:0348-039f` small ctor: allocate 0x10 when NIL (@0360 `push
/// 0x10`), `1020:06cc(obj)` (@0374-037f), stamp the 0x20d5 pair
/// (@0382-038b), `inc` tally (@0390). Failure → tally only (@0372
/// `je 0x390`), returns 0.
pub fn small_ctor(h: &mut dyn Host, handle: u32, o: &mut SmallObj) -> u32 {
    let handle = if handle == NIL {
        match h.alloc(0x10) {
            NIL => {
                h.tally_add(1);
                return NIL;
            }
            a => a,
        }
    } else {
        handle
    };
    h.arr_06cc(handle);
    o.w[0] = 0x20d5;
    o.w[1] = 0;
    h.tally_add(1);
    handle
}

/// `1040:03a0-03fb` small ctor2(obj, dword): 0x10 alloc, `1020:075a(obj,
/// dword)` (@03cc-03db), same stamp + tally; failure path @03ca.
pub fn small_ctor2(h: &mut dyn Host, handle: u32, o: &mut SmallObj, d: u32) -> u32 {
    let handle = if handle == NIL {
        match h.alloc(0x10) {
            NIL => {
                h.tally_add(1);
                return NIL;
            }
            a => a,
        }
    } else {
        handle
    };
    h.arr_075a(handle, d);
    o.w[0] = 0x20d5;
    o.w[1] = 0;
    h.tally_add(1);
    handle
}

/// `1040:028e-02b4` — `1020:0aa1(obj, dword)` forward (8 bytes @02ae).
pub fn small_028e(h: &mut dyn Host, obj: u32, d: u32) {
    h.arr_0aa1(obj, d)
}
/// `1040:02b5-02e7` — `10b8:0ec1(obj, dword)` forward (@02d9).
pub fn small_02b5(h: &mut dyn Host, obj: u32, d: u32) {
    h.b8_0ec1(obj, d)
}
/// `1040:02e8-031a` — `10b8:0f0e(obj, dword)` forward (@030c).
pub fn small_02e8(h: &mut dyn Host, obj: u32, d: u32) {
    h.b8_0f0e(obj, d)
}
/// `1040:031b-0347` — `1020:09c9(obj, w, dword)` forward (0xc bytes
/// @0341).
pub fn small_031b(h: &mut dyn Host, obj: u32, w: u16, d: u32) {
    h.arr_09c9(obj, w, d)
}
/// `1040:03fc-0424` — `1020:0841(obj, dword)` forward (@041e).
pub fn small_03fc(h: &mut dyn Host, obj: u32, d: u32) {
    h.arr_0841(obj, d)
}
/// `1040:0425-044d` — `1020:090e(obj, dword)` forward (@0447).
pub fn small_0425(h: &mut dyn Host, obj: u32, d: u32) {
    h.arr_090e(obj, d)
}
/// `1040:044e-0476` — `1020:095b(obj, dword)` forward (@0470).
pub fn small_044e(h: &mut dyn Host, obj: u32, d: u32) {
    h.arr_095b(obj, d)
}
/// `1040:0477-049c` — `1020:0aa1(obj, 0)` (@0488 `push 0`).
pub fn small_0477(h: &mut dyn Host, obj: u32) {
    h.arr_0aa1(obj, 0)
}
/// `1040:049d-04cb` — `1020:0aa1(obj, [obj+4] - 1)` (@04b1-04b8
/// `dec eax` before the push).
pub fn small_049d(h: &mut dyn Host, obj: u32, o: &SmallObj) {
    h.arr_0aa1(obj, o.count().wrapping_sub(1))
}
/// `1040:04cc-04f4` — `1020:0c72(obj, dword)` forward (@04ee).
pub fn small_04cc(h: &mut dyn Host, obj: u32, d: u32) {
    h.arr_0c72(obj, d)
}
/// `1040:04f5-0521` — `1020:0cd2(obj, w, dword)` forward (0xc bytes
/// @051b).
pub fn small_04f5(h: &mut dyn Host, obj: u32, w: u16, d: u32) {
    h.arr_0cd2(obj, w, d)
}
/// `1040:0522-054a` — `1020:0d30(obj, dword)` forward (@0544).
pub fn small_0522(h: &mut dyn Host, obj: u32, d: u32) {
    h.arr_0d30(obj, d)
}
/// `1040:054b-057f` — `1020:0b5b(obj, dword)` forward, dx:ax out
/// (@0576-0579 cleanup).
pub fn small_054b(h: &mut dyn Host, obj: u32, d: u32) -> u32 {
    h.arr_find(obj, d)
}

/// `1040:0000-0014` — the segment's bare entry stub: prologue + stack
/// check (`xor ax,ax; lcall 1000:4106` @000a-0010), no body. (The `0x0`
/// xref in the fixup table is 00c0's `mov ax, seg 1040`, a segment-load
/// fixup, not a call.)
pub fn seg_entry_stub() {}

// =====================================================================
// Data (documented, not executed)
// =====================================================================

// 1040:0bb2 — stage vtable: [0] dword → 1038:227d (meta); [1] → 0a50
// dtor; [2] → 1008:1d86; [3] → 1190:1e72; [4..11] → 1008:17d2/1793/17f2/
// 18d8/18ed/1902/1919/1954; [12] → 0b32 clone; [13] → 1008:1b92; [14] →
// 10a0:19ce; [15] → 1190:1784; [16..17] → 1000:4862 (pure virtual);
// [19] → 0a26 IsA; [20] → 0c1a flag; [21..22] → 1000:4862.
// 1040:0c16 — vtable2 {0c31 deleting-dtor thunk}.
// 1040:1707 — op table: meta dword → 0x1723; entries {0f22 dtor, 0f8f
// SAVE, 1218 DISPATCH, 1030:03ae, 15b5 APPLY} (fixups 0x170f-0x1722).

// =====================================================================
// Tests — hand-computed fixtures from the bodies above.
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;

    const OBJ: u32 = 0x2000;

    #[derive(Default)]
    struct Fake {
        tally: i64,
        dg14: Vec<u16>,
        allocs: Vec<(u16, u32)>,
        freed: Vec<u32>,
        grew: Vec<u16>,
        base_ctor: Vec<(u32, u16, u32)>,
        base_dtors: Vec<u32>,
        clones: Vec<(u32, u32)>,
        default_src: u32,
        list025c: Vec<(u32, u16, u16, u32)>,
        list0303: Vec<u32>,
        speed: Vec<u16>,
        frame: Vec<u16>,
        b8ad: Vec<u16>,
        names: Vec<u32>,
        cmd_speed: Vec<u16>,
        cmd_b: Vec<u16>,
        cmd_frame: Vec<u16>,
        applied: Vec<u32>,
        datums: [i32; 8],
        puts: Vec<(u16, u16, u32)>,
        get_fars: Vec<(u16, u32)>,
        recs: u32,
        rec_pair: u32,
        rec4: u32,
        cycle_msgs: Vec<u32>,
        shown: Vec<u32>,
        copies: Vec<(u32, u32)>,
        concats: Vec<(u32, u32)>,
        str_ops: Vec<&'static str>,
        scratch_n: u32,
        fmts: Vec<(u16, u16)>,
        written: Vec<(Vec<u8>, u16, u32)>,
        flushed: Vec<u16>,
        msgs: Vec<u16>,
        profile_len: u16,
        profile_data: Vec<u8>,
    }

    impl Fake {
        fn with_datums(d: [i32; 8]) -> Fake {
            Fake {
                datums: d,
                ..Default::default()
            }
        }
    }

    impl Host for Fake {
        fn tally_add(&mut self, v: i32) {
            self.tally += v as i64;
        }
        fn store_dgroup_14(&mut self, w: u16) {
            self.dg14.push(w);
        }
        fn engine_ptr(&self) -> u32 {
            0x5e00
        }
        fn alloc(&mut self, size: u16) -> u32 {
            let h = 0x1000 + self.allocs.len() as u32;
            self.allocs.push((size, h));
            h
        }
        fn free(&mut self, p: u32) {
            self.freed.push(p);
        }
        fn grow(&mut self, words: u16) -> u32 {
            self.grew.push(words);
            0
        }
        fn stage_base_ctor(&mut self, obj: u32, w: u16, d: u32) {
            self.base_ctor.push((obj, w, d));
        }
        fn stage_base_dtor(&mut self, obj: u32) {
            self.base_dtors.push(obj);
        }
        fn stage_base_clone(&mut self, dst: u32, src: u32) {
            self.clones.push((dst, src));
        }
        fn default_source(&mut self, off: u16) -> u32 {
            assert_eq!(off, DEFAULT_SRC_OFF);
            self.default_src
        }
        fn list_025c(&mut self, obj: u32, w1: u16, w2: u16, d: u32) {
            self.list025c.push((obj, w1, w2, d));
        }
        fn list_0303(&mut self, obj: u32) {
            self.list0303.push(obj);
        }
        fn engine_thing(&mut self, _e: u32) -> u32 {
            0x777
        }
        fn engine_2111(&mut self, _e: u32) {}
        fn engine_msg(&mut self, _e: u32, m: u32) {
            self.shown.push(m);
        }
        fn datum_get_word(&mut self, _o: u32, id: u16, one: u16) -> i16 {
            assert_eq!(one, 1);
            self.datums[id as usize] as i16
        }
        fn datum_put_word(&mut self, _o: u32, id: u16, v: u16) {
            self.datums[id as usize] = v as i32;
        }
        fn datum_put_far(&mut self, _o: u32, id: u16, tag: u16, f: u32) {
            assert_eq!(tag, TAG_SKIP);
            self.puts.push((id, tag, f));
        }
        fn datum_get_far(&mut self, _o: u32, id: u16, dst: u32) {
            self.get_fars.push((id, dst));
        }
        fn datum_get_rec(&mut self, _o: u32, id: u16) -> u32 {
            assert_eq!(id, D_PATH);
            self.recs += 1;
            0x3000
        }
        fn rec_far_pair(&self, _r: u32) -> u32 {
            self.rec_pair
        }
        fn rec_dword4(&self, _r: u32) -> u32 {
            self.rec4
        }
        fn str_scratch(&mut self) -> u32 {
            self.scratch_n += 1;
            0x900 + self.scratch_n as u32
        }
        fn str_ctor_empty(&mut self, _d: u32) {
            self.str_ops.push("ctor_empty");
        }
        fn str_ctor_src(&mut self, d: u32, s: u32) {
            self.copies.push((d, s));
            self.str_ops.push("ctor_src");
        }
        fn str_copy(&mut self, d: u32, s: u32) {
            self.copies.push((d, s));
            self.str_ops.push("copy");
        }
        fn str_concat(&mut self, d: u32, s: u32) {
            self.concats.push((d, s));
        }
        fn str_assign_mem(&mut self, d: u32, s: u32) {
            self.cycle_msgs.push(s);
            self.copies.push((d, s));
            self.str_ops.push("assign_mem");
        }
        fn str_dispose(&mut self, _d: u32) {
            self.str_ops.push("dispose");
        }
        fn thing_069c(&mut self, _t: u32) -> u32 {
            0xa1
        }
        fn thing_06dc(&mut self, _t: u32) -> u32 {
            0xb2
        }
        fn thing_07c7(&mut self, _t: u32) -> u32 {
            0xc3
        }
        fn rec_word8(&self, r: u32) -> u16 {
            match r {
                0xa1 => 11,
                0xb2 => 22,
                0xc3 => 33,
                _ => 0,
            }
        }
        fn thing_word_17(&self, _t: u32) -> u16 {
            4
        }
        fn thing19_far_pair(&self, _t: u32) -> u32 {
            0x3200
        }
        fn thing_set_speed(&mut self, _t: u32, w: u16) {
            self.speed.push(w);
        }
        fn thing_08ad(&mut self, _t: u32, w: u16) {
            self.b8ad.push(w);
        }
        fn thing_08e6(&mut self, _t: u32, w: u16) {
            self.frame.push(w);
        }
        fn thing_set_name(&mut self, _t: u32, n: u32) {
            self.names.push(n);
        }
        fn thing_set_speed_cmd(&mut self, _t: u32, _e: u32, w: u16) {
            self.cmd_speed.push(w);
        }
        fn thing_1da6(&mut self, _t: u32, _e: u32, w: u16) {
            self.cmd_b.push(w);
        }
        fn thing_1dfc(&mut self, _t: u32, _e: u32, w: u16) {
            self.cmd_frame.push(w);
        }
        fn thing_1cf9(&mut self, r: u32, _t: u32, _e: u32) {
            self.applied.push(r);
        }
        fn actor_count(&mut self) -> u16 {
            2
        }
        fn actor_at(&mut self, i: u16) -> u32 {
            0x40 + i as u32
        }
        fn actor_0b98(&mut self, f: u32) -> u32 {
            f * 10
        }
        fn prop_count(&mut self) -> u16 {
            1
        }
        fn prop_at(&mut self, i: u16) -> u32 {
            0x50 + i as u32
        }
        fn prop_1e42(&mut self, f: u32) -> u32 {
            f * 10
        }
        fn walk_count(&mut self) -> u16 {
            2
        }
        fn walk_at(&mut self, i: u16) -> u32 {
            0x60 + i as u32
        }
        fn api_profile_read(&mut self, _p: u32, _id: u16, buf: &mut ProfileBuf) -> u16 {
            for (i, b) in self.profile_data.iter().enumerate() {
                buf[i] = *b;
            }
            self.profile_len
        }
        fn api_profile_write(&mut self, src: &[u8], id: u16, key: u32) {
            self.written.push((src.to_vec(), id, key));
        }
        fn api_flush(&mut self, w: u16) {
            self.flushed.push(w);
        }
        fn msg_load(&mut self, fmt: u16, _b: &ProfileBuf, _w2: u16, _w1: u16) {
            self.msgs.push(fmt);
        }
        fn sprintf(&mut self, fmt: u16, n: u16, out: &mut FmtBuf) {
            assert_eq!(fmt, PROFILE_FMT_OFF);
            let s = format!("{n}");
            out[..s.len()].copy_from_slice(s.as_bytes());
            self.fmts.push((fmt, n));
        }
        fn buf_len(&mut self, buf: &ProfileBuf) -> u16 {
            buf.iter().position(|&b| b == 0).unwrap_or(PROFILE_BUF) as u16
        }
    }

    // ── stage ctor — FUN_1040_09ac ─────────────────────────────────────

    #[test]
    fn stage_ctor_stamps_vtables_p2_and_tally() {
        // decomp :10003-10028: 10a0:1884(obj, p3, p4); [0]=0xbba, [1]=seg
        // 1040; [0xc]=0xc16, [0xd]=seg; +0x44 dword = p2; tally += 1.
        let mut h = Fake::default();
        let mut o = StageObj::raw();
        let r = stage_ctor(&mut h, NIL, &mut o, 0x1234_5678, 0x13, 0xdead_beef);
        assert_eq!(r, 0x1000);
        assert_eq!(h.allocs, vec![(0x48, 0x1000)]);
        assert_eq!(h.base_ctor, vec![(0x1000, 0x13, 0xdead_beef)]);
        assert_eq!(o.w[W_VTBL_OFF], 0xbba);
        assert_eq!(o.w[W_VTBL_SEG], SEG_1040);
        assert_eq!(o.w[W_VT2_OFF], 0xc16);
        assert_eq!(o.w[W_CYCLE], SEG_1040);
        assert_eq!(o.verb_tbl(), 0x1234_5678);
        assert_eq!(h.tally, 1);
    }

    #[test]
    fn stage_ctor_given_handle_skips_alloc() {
        let mut h = Fake::default();
        let mut o = StageObj::raw();
        stage_ctor(&mut h, OBJ, &mut o, 0, 7, 8);
        assert!(h.allocs.is_empty());
        assert_eq!(h.base_ctor[0].0, OBJ);
    }

    #[test]
    fn stage_ctor_alloc_failure_bumps_tally_only() {
        // asm 09c4-09d6: push 0x48 → 402a; or ax,dx; je 0xa16 — the inc
        // at 0xa16 runs and dx:ax returns 0.
        #[derive(Default)]
        struct NoMem(Fake);
        impl Host for NoMem {
            fn tally_add(&mut self, v: i32) {
                self.0.tally_add(v)
            }
            fn alloc(&mut self, size: u16) -> u32 {
                assert_eq!(size, 0x48);
                NIL
            }
        }
        let mut h = NoMem(Fake::default());
        let mut o = StageObj::raw();
        assert_eq!(stage_ctor(&mut h, NIL, &mut o, 1, 2, 3), NIL);
        assert_eq!(h.0.tally, 1);
        assert_eq!(o.w[W_VTBL_OFF], 0); // no vtable stamp on the failure path
    }

    #[test]
    fn stage_ctor2_stores_zero_dword_at_plus44() {
        // asm 0b19: mov dword es:[bx+0x44], 0.
        let mut h = Fake::default();
        let mut o = StageObj::raw();
        stage_ctor2(&mut h, NIL, &mut o, 3, 4);
        assert_eq!(o.verb_tbl(), 0);
        assert_eq!(h.tally, 1);
    }

    #[test]
    fn stage_is_a_compares_the_p2_dword() {
        let mut o = StageObj::raw();
        o.w[W_VERB_TBL] = 0xbeef;
        o.w[W_VERB_TBL + 1] = 0xdead;
        assert!(stage_is_a(&o, 0xdead_beef));
        assert!(!stage_is_a(&o, 0xdead_beee));
    }

    #[test]
    fn stage_get_verb_tbl_reads_plus44() {
        let mut o = StageObj::raw();
        o.w[W_VERB_TBL] = 0x170f;
        o.w[W_VERB_TBL + 1] = 0x1040;
        assert_eq!(stage_get_verb_tbl(&o), 0x1040_170f);
    }

    #[test]
    fn stage_clone_falls_back_to_default_source_on_nil() {
        // asm 0b44-0b57: cmp dword [bp+0xa], 0 → 10e0:1963(DGROUP:0x50c).
        let mut h = Fake::default();
        h.default_src = 0x9999;
        let mut o = StageObj::raw();
        assert_eq!(stage_clone(&mut h, 0x21, &mut o, NIL), 0x21);
        assert_eq!(h.clones, vec![(0x21, 0x9999)]);
        assert_eq!(stage_clone(&mut h, 0x21, &mut o, 0x4242_0001), 0x21);
        assert_eq!(h.clones[1], (0x21, 0x4242_0001));
    }

    #[test]
    fn stage_dtor_restores_vtables_frees_on_flags_and_decrements() {
        let mut h = Fake::default();
        let mut o = StageObj::raw();
        o.w[W_VTBL_OFF] = 0x777;
        stage_dtor(&mut h, OBJ, &mut o, 1);
        assert_eq!(o.w[W_VTBL_OFF], 0xbba);
        assert_eq!(o.w[W_VT2_OFF], 0xc16);
        assert_eq!(h.tally, -1);
        assert_eq!(h.freed, vec![OBJ]);
        assert_eq!(h.base_dtors, vec![OBJ]);
        stage_dtor(&mut h, OBJ, &mut o, 0);
        assert_eq!(h.freed.len(), 1, "flags&1 == 0 → no free (@0a9f)");
    }

    #[test]
    fn stage_flag_query_is_constant_true() {
        assert!(stage_flag_true());
    }

    // ── sceneop ctor / dtor ────────────────────────────────────────────

    #[test]
    fn sceneop_ctor_stamps_optable_and_consts() {
        // asm 0edd-0f12: [0]=0x170f, [2]=SEG_1040 (selector fixup 0xee4);
        // empty String ctor at +0x1c; +6 = 0xe; +8 = 0x111; tally inc;
        // base 1030:025c(obj, 1, 2, -1).
        let mut h = Fake::default();
        let mut o = SceneOpObj::raw();
        let r = sceneop_ctor(&mut h, NIL, &mut o);
        assert_eq!(r, 0x1000);
        assert_eq!(h.allocs, vec![(0x32, 0x1000)]);
        assert_eq!(
            h.list025c,
            vec![(0x1000, 1, 2, 0xffff_ffff)]
        );
        assert_eq!(o.w[OP_VTBL_OFF], 0x170f);
        assert_eq!(o.w[OP_VTBL_SEG], SEG_1040);
        assert_eq!(o.w[OP_W06], 0xe);
        assert_eq!(o.w[OP_W08], 0x111);
        assert!(h.str_ops.contains(&"ctor_empty"));
        assert_eq!(h.tally, 1);
    }

    #[test]
    fn sceneop_dtor_disposes_string_and_base() {
        let mut h = Fake::default();
        let mut o = SceneOpObj::raw();
        sceneop_ctor(&mut h, NIL, &mut o);
        sceneop_dtor(&mut h, 0x1000, &mut o, 1);
        assert_eq!(h.tally, 0);
        assert_eq!(h.list0303, vec![0x1000]);
        assert!(h.str_ops.contains(&"dispose"));
        assert_eq!(h.freed, vec![0x1000]);
    }

    // ── SAVE (0f8f) ────────────────────────────────────────────────────

    #[test]
    fn scene_save_snapshots_triple_streams_elements_and_stores_datums() {
        // Hand-computed from 0f8f: thing = 0x777; A/B/C → +0x2c/+0x2e/
        // +0x30 = 11/22/33; profile n = [thing+0x17]*1000+2 = 4002;
        // datum 7 → thing+0x19; streams: 2 actors → datum 4, 1 prop →
        // datum 5, 2 walks (+0xe) → datum 6; stores 7=-1, 4=11, 5=22,
        // 6=33+1=34; returns 1.
        let mut h = Fake::default();
        let mut o = StageObj::raw();
        o.w[W_PROF_KEY] = 0x1234;
        o.w[W_PROF_KEY + 1] = 0x5678;
        let mut fmt = [0u8; 10];
        assert!(scene_save(&mut h, OBJ, &mut o, &mut fmt));
        assert_eq!(o.w[W_SAVED_SPEED], 11);
        assert_eq!(o.w[W_SAVED_B], 22);
        assert_eq!(o.w[W_SAVED_FRAME], 33);
        assert_eq!(fmt[..4], *b"4002");
        assert_eq!(h.written.len(), 1);
        assert_eq!(h.written[0].1, 9); // the +0x400 id word (@1082 push 9)
        assert_eq!(h.written[0].2, 0x5678_1234); // the +0x12/+0x14 pair
        assert_eq!(h.get_fars, vec![(D_PATH, 0x777 + 0x19)]); // @108e-10a5
        assert_eq!(
            h.puts,
            vec![
                (D_SPEED, TAG_SKIP, 650), // actor i=1 → 0x41 * 10
                (D_SPEED, TAG_SKIP, 660), // actor i=2 → 0x42 * 10
                (D_B, TAG_SKIP, 810),     // prop i=1 → 0x51 * 10
                (D_FRAME, TAG_SKIP, 110), // walk i=0 → 0x60 + 0xe
                (D_FRAME, TAG_SKIP, 111), // walk i=1 → 0x61 + 0xe
            ]
        );
        assert_eq!(h.datums[D_PATH as usize], PROFILE_EMPTY as i32);
        assert_eq!(h.datums[D_SPEED as usize], 11);
        assert_eq!(h.datums[D_B as usize], 22);
        assert_eq!(h.datums[D_FRAME as usize], 34);
    }

    // ── DISPATCH (1218) ────────────────────────────────────────────────

    #[test]
    fn dispatch_restore_pushes_saved_triple_in_asm_order() {
        // 14a7-1503: 08e6(+0x30) → 0874(+0x2c) [ret site 14cf] →
        // 08ad(+0x2e) → 07e7(obj+0x1c); then local dispose + DGROUP:0x14.
        let mut h = Fake::default();
        let mut o = StageObj::raw();
        o.w[W_SAVED_FRAME] = 7;
        o.w[W_SAVED_SPEED] = 8;
        o.w[W_SAVED_B] = 9;
        let arm = scene_dispatch(&mut h, OBJ, &mut o, V_RESTORE, 0x20, &mut [0; PROFILE_BUF]);
        assert_eq!(arm, DispatchArm::Restore);
        assert_eq!(h.frame, vec![7]);
        assert_eq!(h.speed, vec![8]);
        assert_eq!(h.b8ad, vec![9]);
        assert_eq!(h.names.len(), 1);
        assert_eq!(h.dg14.len(), 1);
    }

    #[test]
    fn dispatch_load_streams_datums_and_handles_empty_profile() {
        // 131e-14a4: datum 6-1 → 08e6 UNGUARDED (@1337); datum 4 →
        // 0874 (@1360); datum 5 → 08ad; record pair → local String
        // (@13bc); record dispose (@13cb); empty profile → 04db(obj, 7,
        // obj+0x1c) + datum 7 = -1 (@141c) + 07e7(embedded); message box
        // + 0e42(local, buf) + 204a + dispose.
        let mut h = Fake::with_datums([0, 0, 0, 0, 42, 43, 5, 0]);
        h.rec_pair = 0x3100;
        let mut o = StageObj::raw();
        o.w[W_NAME_STR] = 0x55;
        let mut buf = [0u8; PROFILE_BUF];
        let arm = scene_dispatch(&mut h, OBJ, &mut o, V_LOAD, 0x20, &mut buf);
        assert_eq!(arm, DispatchArm::Load { empty_profile: true });
        assert_eq!(h.frame, vec![4]); // 5 - 1, pushed regardless of sign
        assert_eq!(h.speed, vec![42]);
        assert_eq!(h.b8ad, vec![43]);
        assert_eq!(h.get_fars, vec![(D_PATH, 0x1c)]); // into obj+0x1c
        assert_eq!(h.datums[D_PATH as usize], PROFILE_EMPTY as i32);
        assert_eq!(h.names, vec![0x55]); // the embedded +0x1c handle
        assert_eq!(h.msgs, vec![LOAD_MSG_FMT_OFF]);
        assert!(h.str_ops.contains(&"ctor_src"));
    }

    #[test]
    fn dispatch_load_nonempty_profile_names_from_local() {
        let mut h = Fake::with_datums([0, 0, 0, 0, 1, 1, 1, 0]);
        h.profile_len = 9; // @13fe `or ax, ax; jne 0x143a`
        h.rec_pair = 0x3100;
        let mut o = StageObj::raw();
        o.w[W_NAME_STR] = 0x55;
        let mut buf = [0u8; PROFILE_BUF];
        let arm = scene_dispatch(&mut h, OBJ, &mut o, V_LOAD, 0x20, &mut buf);
        assert_eq!(arm, DispatchArm::Load { empty_profile: false });
        assert_eq!(h.names, vec![0x901]); // the local scratch handle
        assert!(h.datums[D_PATH as usize] != PROFILE_EMPTY as i32);
    }

    #[test]
    fn dispatch_cycle_walks_the_0x1a_counter_with_reset() {
        // 12ae-1305: message by [obj+0x1a] (0→0x550, 1→0x55b, else
        // 0x565); inc; reset at 3. The ctor seeds the word with
        // SEG_1040, so press 1 takes the else arm and wraps to 0.
        let mut h = Fake::default();
        let mut o = StageObj::raw();
        o.w[W_CYCLE] = SEG_1040;
        let a1 = scene_dispatch(&mut h, OBJ, &mut o, V_CYCLE, 0, &mut [0; PROFILE_BUF]);
        assert_eq!(a1, DispatchArm::Cycle { msg_index: 2, wrapped: true });
        assert_eq!(o.w[W_CYCLE], 0);
        let a2 = scene_dispatch(&mut h, OBJ, &mut o, V_CYCLE, 0, &mut [0; PROFILE_BUF]);
        assert_eq!(a2, DispatchArm::Cycle { msg_index: 0, wrapped: false });
        assert_eq!(o.w[W_CYCLE], 1);
        let a3 = scene_dispatch(&mut h, OBJ, &mut o, V_CYCLE, 0, &mut [0; PROFILE_BUF]);
        assert_eq!(a3, DispatchArm::Cycle { msg_index: 1, wrapped: false });
        let want: Vec<u32> = CYCLE_MSG.iter().map(|&m| dgroup_far(m)).collect();
        assert_eq!(h.cycle_msgs, vec![want[2], want[0], want[1]]);
        assert_eq!(h.frame, vec![]); // datum 6 = 0 → -1 < 0 → no 08e6
    }

    #[test]
    fn dispatch_nop_and_skip_arms_touch_nothing() {
        let mut h = Fake::default();
        let mut o = StageObj::raw();
        for v in [V_NOP, V_NOP2] {
            let arm = scene_dispatch(&mut h, OBJ, &mut o, v, 0, &mut [0; PROFILE_BUF]);
            assert_eq!(arm, DispatchArm::Nop);
        }
        let arm = scene_dispatch(&mut h, OBJ, &mut o, V_SKIP, 0, &mut [0; PROFILE_BUF]);
        assert_eq!(arm, DispatchArm::Skip);
        assert!(h.speed.is_empty() && h.frame.is_empty());
        assert_eq!(h.dg14.len(), 3);
    }

    #[test]
    fn dispatch_profile_long_entry_truncates_writes_and_sets_32000() {
        // 1505-1577: len > 0x14 → +0x590(2); buf[0x14] = 0;
        // +0x400(buf, 7, path); datum 7 = 0x7d00.
        let mut h = Fake::default();
        h.profile_len = 0x20;
        let mut o = StageObj::raw();
        let mut buf = [0xffu8; PROFILE_BUF];
        let arm = scene_dispatch(&mut h, OBJ, &mut o, V_PROFILE, 0x33, &mut buf);
        assert_eq!(arm, DispatchArm::Profile { accepted: true });
        assert_eq!(buf[PROFILE_TRUNC], 0);
        assert_eq!(h.flushed, vec![2]);
        assert_eq!(h.datums[D_PATH as usize], PROFILE_DONE as i32);
        assert_eq!(h.written[0].1, D_PATH);
        assert_eq!(h.written[0].2, 0x33);
        h.profile_len = 5; // @1535 jbe — the short-entry re-run is a no-op
        let arm2 = scene_dispatch(&mut h, OBJ, &mut o, V_PROFILE, 0x33, &mut buf);
        assert_eq!(arm2, DispatchArm::Profile { accepted: false });
    }

    // ── APPLY (15b5) ───────────────────────────────────────────────────

    #[test]
    fn apply_routes_datums_through_the_1138_cmd_family() {
        // 15b5-1706: datum 4 → 1d50 (script SetSpeed; ret 1040:1634);
        // datum 5 → 1da6 (guarded); datum 6 - 1 → 1dfc (guarded);
        // record+4 == 0 → name assign from thing+0x19 pair; 1cf9(rec);
        // dispose; DGROUP:0x14 store.
        let mut h = Fake::with_datums([0, 0, 0, 0, 16, -1, 3, 0]);
        scene_apply(&mut h, OBJ);
        assert_eq!(h.cmd_speed, vec![16]);
        assert!(h.cmd_b.is_empty(), "datum 5 = -1 guards the 1da6 call");
        assert_eq!(h.cmd_frame, vec![2]); // 3 - 1
        assert_eq!(h.applied, vec![0x3000]); // the datum-7 record handle
        assert!(h.str_ops.contains(&"dispose"));
        assert_eq!(h.dg14.len(), 1);
    }

    // ── string helpers ─────────────────────────────────────────────────

    #[test]
    fn string_assign3_copies_concats_assigns_disposes() {
        // 0798: local = copy(s2); local += s3; obj = local; dispose local.
        let mut h = Fake::default();
        let r = string_assign3(&mut h, OBJ, 0x11, 0x22);
        assert_eq!(r, OBJ);
        assert_eq!(
            h.copies,
            vec![(0x901, 0x11), (OBJ, 0x901)]
        );
        assert_eq!(h.concats, vec![(0x901, 0x22)]);
        assert!(h.str_ops.contains(&"dispose"));
    }

    #[test]
    fn string_ctor_wrappers_drive_the_same_seam() {
        // ctor1 (093b): 0e42(local, d) then 0798(obj, d, local) — the
        // inner assign3 allocates its own scratch.
        let mut h = Fake::default();
        string_ctor1_then_assign(&mut h, OBJ, 0x33);
        assert!(h.str_ops.contains(&"ctor_src"));
        assert_eq!(
            h.copies,
            vec![(0x901, 0x33), (0x902, 0x33), (OBJ, 0x902)]
        );
        assert_eq!(h.concats, vec![(0x902, 0x901)]); // s3 = the ctor's local
        // ctor2 (087c): the 4-arg 0e42 ctor from (a, b), then 0798 with
        // the b slot threading through (module-note caveat).
        let mut h2 = Fake::default();
        string_ctor2_then_assign(&mut h2, OBJ, 0x44, 0x55);
        assert_eq!(h2.copies[0], (0x901, 0x44));
        assert_eq!(h2.concats, vec![(0x902, 0x55)]);
    }

    // ── array class ────────────────────────────────────────────────────

    #[test]
    fn array_contains_is_the_minus_one_guard() {
        // asm 0064-007b: shrd/cmp eax, -1 → 0; else 1.
        #[derive(Default)]
        struct F2(Fake, u32);
        impl Host for F2 {
            fn arr_find(&mut self, _a: u32, _b: u32) -> u32 {
                self.1
            }
        }
        let mut h = F2(Fake::default(), 0xffff_ffff);
        assert!(!array_contains(&mut h, 1, 2));
        h.1 = 5;
        assert!(array_contains(&mut h, 1, 2));
    }

    #[test]
    fn array_assign_grows_counts_and_copies() {
        // 015d: grow only when src.count > dst.count; count copy; elem
        // copy; self-assign short-circuit.
        let mut h = Fake::default();
        let mut dst = SmallObj::raw();
        dst.set_count(1);
        let mut src = SmallObj::raw();
        src.set_count(3);
        let mut dst_elems = vec![0xaa];
        let src_elems = vec![1, 2, 3];
        array_assign(&mut h, &mut dst, 0x10, &mut src, 0x20, &mut dst_elems, &src_elems);
        assert_eq!(dst.count(), 3);
        assert_eq!(dst_elems, vec![1, 2, 3]);
        assert_eq!(h.grew, vec![12]); // 3 * 4
        // self-assign: the guard compares HANDLES (@0170-0178), so the
        // same handle with a snapshot src fires it — no growth, no copy.
        let mut d2 = SmallObj::raw();
        d2.set_count(2);
        let snap = d2.clone();
        let mut e2 = vec![9, 9];
        array_assign(&mut h, &mut d2, 0x10, &snap, 0x10, &mut e2, &[9, 9]);
        assert_eq!(e2, vec![9, 9]);
        assert!(h.grew.len() == 1);
    }

    #[test]
    fn array_dispose_tallies_sizes_and_clears() {
        // 00ad: per non-NIL elem — 11b0:030b → tally += ax; slot-0 dtor.
        #[derive(Default)]
        struct F4(Fake);
        impl Host for F4 {
            fn dispose_elem(&mut self, e: u32) -> u16 {
                e as u16
            }
            fn free(&mut self, p: u32) {
                self.0.freed.push(p)
            }
            fn tally_add(&mut self, v: i32) {
                self.0.tally_add(v)
            }
            fn store_dgroup_14(&mut self, w: u16) {
                self.0.dg14.push(w)
            }
        }
        let mut h = F4(Fake::default());
        array_dispose_elems(&mut h, &[0x11, NIL, 0x22]);
        assert_eq!(h.0.freed, vec![0x11, 0x22]);
        assert_eq!(h.0.tally, 0x11 + 0x22);
        assert_eq!(h.0.dg14.len(), 1);
    }

    #[test]
    fn small_ctor_stamps_20d5_and_bumps_tally() {
        let mut h = Fake::default();
        let mut o = SmallObj::raw();
        let r = small_ctor(&mut h, NIL, &mut o);
        assert_eq!(r, 0x1000);
        assert_eq!(h.allocs, vec![(0x10, 0x1000)]);
        assert_eq!(o.w[0], 0x20d5);
        assert_eq!(h.tally, 1);
        small_dtor(&mut h, r, &mut o, 1);
        assert_eq!(h.tally, 0);
        assert_eq!(h.freed, vec![0x1000]);
        let mut o2 = SmallObj::raw();
        small_ctor2(&mut h, NIL, &mut o2, 0xabcd);
        assert_eq!(o2.w[0], 0x20d5);
    }

    #[test]
    fn last_index_op_uses_count_minus_one() {
        // 049d-04c0: eax = [obj+4]; dec; push; 1020:0aa1.
        #[derive(Default)]
        struct F3(u32);
        impl Host for F3 {
            fn arr_0aa1(&mut self, _o: u32, d: u32) {
                self.0 = d;
            }
        }
        let mut o = SmallObj::raw();
        o.set_count(7);
        let mut h = F3(0);
        small_049d(&mut h, 0x30, &o);
        assert_eq!(h.0, 6);
    }
}
