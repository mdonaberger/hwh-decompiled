//! MAIN16.DLL seg 1158 tails — the mood/SETTING panel control-flow
//! wrappers (`FUN_1158_025c` open, `FUN_1158_0b6a` collect,
//! `FUN_1158_0b96` sort+open, `FUN_1158_0bc9` mode-gated apply,
//! `FUN_1158_0cc6` rebuild), the .ini flush helper (`FUN_1158_0f84`),
//! and the token-list → control-record builder (`FUN_1158_3365`).
//! Wave-31 tail batch — all seven decomp ids were uncovered.
//!
//! Sources (read completely before porting):
//!   * Decomp: `decomp/main16_raw.c:27963-27983` (025c), `:28829-28885`
//!     (0b6a/0b96/0bc9), `:28981-28997` (0cc6), `:29018-29131` (0f84),
//!     `:30676-31253` (3365).
//!   * Asm: capstone CS_MODE_16 over `iso_extract/MAIN16.DLL` seg 1158
//!     (NE table row 48, file 0x69600, len 0x445a; label law
//!     `0x1000 + 8*(row-5)`). Body bounds from the terminating `retf`:
//!     025c:0x025c-0x0291 · 0b6a:0x0b6a-0x0b95 · 0b96:0x0b96-0x0bc8 ·
//!     0bc9:0x0bc9-0x0c10 · 0cc6:0x0cc6-0x0d00 · 0f84:0x0f84-0x105d ·
//!     3365:0x3365-0x3939. From 0x4046 the segment is data (token-kind
//!     name strings "TokenMenuInstruction…" etc.) — no further bodies.
//!   * NE relocations: count word at segment end (file 0x6da5a = 610),
//!     610×8B `<BBHHH>` records `{kind, flags, src, tseg, toff}`
//!     descending by src; target label = `0x1000 + 8*(tseg-1)`
//!     (calibrated on seg-1018: src 0xf5d → 10d0:1c36; see
//!     seg1120_tails for the full law). Every `lcall 0,0xffff` below is
//!     resolved through src = call offset + 1.
//!
//! Frame-buffer identities: the ss-relative `[bp-…]` locals are passed
//! to callees as `push ss; lea ax,[bp-N]`. The port threads the raw
//! displacement (`BUF_*` consts, mod-2^16) — the identity the callee
//! sees — never inventing a segment value.
//!
//! DECOMP-vs-ASM corrections (asm wins):
//!   * The `s_...+N` renders in the 3365/0f84 decomp are DGROUP far
//!     immediates (artifact class per maint.rs) — not ported.
//!   * 0f84's decomp claims a broken frame ("input stackpointer is not
//!     used"); the asm frame is NORMAL: arg1 far @bp+6/8, arg2 dword
//!     @bp+0xa (`[bp+0xa]` read at 0x0fee/0x0ff6, `[bp+6/8]` at 0x1034).
//!   * 3365's decomp ends with `*(undefined2 *)0x14 = *(undefined2 *)(iVar2
//!     + -0x82)` — the asm (0x392c `mov ax,[bp-0x80]; mov ss:[0x14],ax`)
//!     stores a frame slot NO instruction in 0x3365-0x3939 ever writes
//!     (resynced linear sweep: the only touch is the read at 0x392c).
//!     The declared Ghidra signature is void and both real callers
//!     (0cc6 near 0x0cdf; 3365-internal 0f84 calls discard AX) never
//!     read it — the port returns `()` and documents the stale slot.
//!     Nothing is invented.
//!   * 3365's unwind-state cookie ([bp-0x74]: 6→0xe→0x16→0x1e→0x26) and
//!     the `add dword ss:[0x10],…` cookie fixups (0x38c1) are Borland
//!     exception-frame residue — not ported (house law).
//!   * The `66 6a 00` "push 0" packets are DWORD pushes (`push imm32`),
//!     matching the callee dword args below.
//!
//! Caller census (decomp + asm): 025c ← FUN_1188 compositor
//! (main16_raw.c:33740-area); 0b6a ← the FUN_1158_0eb6 gate (asm
//! 0x0ee2) and rebuild paths; 0b96/0bc9 ← seg-1158 menu paths;
//! 0cc6 ← FUN_1158_0eb6-adjacent rebuild path; 0f84 ← 3365 only
//! (near calls 0x36e7/0x3759/0x3868); 3365 ← 0cc6 only (near 0x0cdf).
//! All unwired infrastructure — zero playback delta.

/// A 16-bit far pointer (offset low, segment high — callee arg order).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct Far {
    pub off: u16,
    pub seg: u16,
}

impl Far {
    /// asm 32-bit NULL probe (`cmp dword [bp-0xa6],0`, 3365:0x37ba;
    /// `or ax,dx; je`, 0f84:0x0fdb).
    pub const NULL: Far = Far { off: 0, seg: 0 };
}

/// MAIN16 DGROUP (prologue fixups → 11c0:2c14).
pub const DGROUP_SEG: u16 = 0x11c0;

// ── ss-relative frame displacements (identity passed to callees) ──

/// 0f84 `[bp-0x12]` stream local (asm `lea ax,[bp-0x12]` 0x0fb2).
pub const BUF_STREAM: u16 = (-0x12i16) as u16;
/// 0f84 `[bp-0x5a]` lookup buffer (asm 0x0fbf).
pub const BUF_LOOKUP: u16 = (-0x5ai16) as u16;
/// 3365 `[bp-0xe]` stream local (asm 0x3388).
pub const B_STREAM: u16 = (-0x0ei16) as u16;
/// 3365 `[bp-0x1e]` builder 1 (asm 0x3402).
pub const B1: u16 = (-0x1ei16) as u16;
/// 3365 `[bp-0x2e]` builder 2 (asm 0x341a).
pub const B2: u16 = (-0x2ei16) as u16;
/// 3365 `[bp-0x3e]` control-record buffer (asm 0x342d).
pub const B3: u16 = (-0x3ei16) as u16;
/// 3365 `[bp-0x4e]` parse-out buffer (asm 0x3548).
pub const B4: u16 = (-0x4ei16) as u16;
/// 3365 `[bp-0x5e]` text-out buffer (asm 0x3665).
pub const B5: u16 = (-0x5ei16) as u16;

// ── Panel-object offsets (only fields the seven bodies touch) ──

/// obj+0x66/0x68 — the far POINTER pair handed to 1008:119e/1008:0bde as
/// their first arg (asm 0x33c0-0x33c7 `les bx,[bp+6];
/// push es:[bx+0x68]; push es:[bx+0x66]` — off=+0x66, seg=+0x68).
pub const LIST66: u16 = 0x66;
/// obj+0x7f — "rebuilt" latch: 025c clears (0x0279), 0cc6 sets (0x0ce8).
pub const LATCH7F: u16 = 0x7f;
/// obj+0x91 — collect latch: 0b6a sets (0x0b7e).
pub const LATCH91: u16 = 0x91;
/// obj+0x92 — open latch: 025c sets (0x0270).
pub const LATCH92: u16 = 0x92;

/// The 0x22-byte control record built at [bp-0xd0] (3365:0x35b2-0x3612),
/// word order low→high. `struct_push_47eb` copies it by value
/// (dx:ss = &rec, cx = 0x22, asm 0x3629-0x3636).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ControlRecord {
    pub w: [u16; 17],
}

impl ControlRecord {
    /// The exact 17 word stores of 3365:0x35b2-0x3612 (store order
    /// -0xd0,-0xce,-0xcc,-0xca,-0xc8,-0xc6,-0xc4,-0xc2,-0xc0,-0xbe,
    /// -0xbc,-0xba,-0xb8,-0xb6,-0xb4,-0xb2,-0xb0).
    pub fn new() -> Self {
        ControlRecord {
            w: [
                0x0000, // -0xd0
                0x0000, // -0xce
                0x0000, // -0xcc
                0xffff, // -0xca
                0xffff, // -0xc8
                0xffff, // -0xc6
                0x0000, // -0xc4
                0x0009, // -0xc2
                0x0000, // -0xc0
                0x0000, // -0xbe
                0x0000, // -0xbc
                0x0000, // -0xba
                0x0000, // -0xb8 (stored last in the asm)
                0xffff, // -0xb6
                0xffff, // -0xb4
                0x0001, // -0xb2
                0x0001, // -0xb0
            ],
        }
    }
}

impl Default for ControlRecord {
    fn default() -> Self {
        Self::new()
    }
}

/// The mood-panel object state touched by the seven bodies.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct MoodPanel {
    pub base: Far,
    /// obj+0x66 — container far OFF word (paired with [`Self::list_seg`]).
    pub list_off: u16,
    /// obj+0x68 — container far SEG word.
    pub list_seg: u16,
    pub latch7f: u8,
    pub latch91: u8,
    pub latch92: u8,
}

impl MoodPanel {
    pub fn new(base: Far) -> Self {
        MoodPanel {
            base,
            list_off: 0,
            list_seg: 0,
            latch7f: 0,
            latch91: 0,
            latch92: 0,
        }
    }

    /// The far pair the bodies push as first arg of 119e/0bde
    /// (`push es:[bx+0x68]; push es:[bx+0x66]` — off first).
    pub fn list(&self) -> Far {
        Far {
            off: self.list_off,
            seg: self.list_seg,
        }
    }
}

/// Every external effect of the seven bodies, one method per exact
/// pushed-argument shape (first arg = last push). Unwired by design;
/// the tests drive a recording impl.
pub trait Seg1158Api {
    // ── 0bc9's engine-table probe ──
    /// `les bx,[0x4f4c]; cmp word es:[bx+0x14],3` (0bc9:0x0bda-0x0bde) —
    /// the seg-1188 engine-table word (maint.rs `compositor_word_14` seam).
    fn engine_word_14(&mut self) -> u16;

    // ── the small wrappers' same-segment callees (covered ids) ──
    /// `FUN_1158_2401(obj: far, flag: word)` — repaint/refresh. Sites:
    /// 025c:0x027e-0x028b (1), 0b96:0x0bb5-0x0bc2 (1), 0bc9:0x0bfd-0x0c0a
    /// (1), 0cc6:0x0ced-0x0cfa (0). 6 bytes, clean 6.
    fn refresh_2401(&mut self, obj: Far, flag: u16);
    /// `FUN_1158_2daa(obj: far)` — collect. Site: 0b6a:0x0b84-0x0b8f
    /// (also the 0eb6 gate, not this module). 4 bytes, clean 4.
    fn collect_2daa(&mut self, obj: Far);
    /// `FUN_1158_2004(obj: far)` — sort. Site: 0b96:0x0ba7-0x0bb2.
    fn sort_2004(&mut self, obj: Far);
    /// `FUN_1158_1e01(obj: far, mode: word, flag: word)` — apply. Site:
    /// 0bc9:0x0bef-0x0bfa (mode = engine_word_14()==3 ? 8 : 9, flag 1).
    /// 8 bytes, clean 8.
    fn apply_1e01(&mut self, obj: Far, mode: u16, flag: u16);

    // ── 0f84's callees ──
    /// `FUN_1108_0e42(buf: far, zero: dword)` — stream reset. Site:
    /// 0f84:0x0fae-0x0fb6 (push dword 0; push ss; push &[bp-0x12]; clean 8).
    fn stream_reset_0e42(&mut self, buf: u16, zero: u32);
    /// `FUN_1190_05a0(buf: far)` — lookup-buffer ctor. Site:
    /// 0f84:0x0fbe-0x0fc8 (&[bp-0x5a]).
    fn lookup_buf_ctor_05a0(&mut self, buf: u16);
    /// `FUN_1000_402a(size: word) -> Far` — far alloc. Site:
    /// 0f84:0x0fcb-0x0fd2 (0x4b); NULL-checked at 0x0fdb (`or ax,dx`).
    fn alloc_handle_402a(&mut self, size: u16) -> Far;
    /// `FUN_11a0_074b(handle: far, zero: dword, key: dword, key1: dword,
    /// lookup: far, stream: far)` — the .ini lookup. Site:
    /// 0f84:0x0fe4-0x1008 (pushes &lookup, &stream, key+1, key, 0, handle;
    /// clean 0x18).
    fn lookup_074b(&mut self, handle: Far, zero: u32, key: u32, key1: u32, lookup: u16, stream: u16);
    /// The word the body returns — `[bp-0x34]` = lookup-buffer +0x26
    /// (asm 0x1050 `mov ax,[bp-0x34]`; the buffer is engine-side, only
    /// THIS read is in the body, like seg1120's rec_id_95).
    fn lookup_word_26(&mut self, lookup: u16) -> u16;
    /// `FUN_1158_0eec(obj: far, handle: far, flag: word)` — the posted-cue
    /// appender (speech.rs seam). Site: 0f84:0x102c-0x103b (near
    /// `push cs; call 0xeec`, flag 1; clean 0xa).
    fn append_0eec(&mut self, obj: Far, handle: Far, flag: u16);
    /// `FUN_1108_0f3c(buf: far, mode: word)` — flush/destroy local.
    /// Sites: 0f84:0x1041-0x104d (&[bp-0x12], 2); 3365:0x3565-0x3571
    /// (&[bp-0x4e], 2), 0x368e-0x369a (&[bp-0x5e], 2), 0x38f0-0x3928
    /// (&[bp-0x3e]/&[bp-0x2e]/&[bp-0x1e]/&[bp-0xe], 2).
    fn flush_0f3c(&mut self, buf: u16, mode: u16);

    // ── 3365's callees ──
    /// `FUN_1178_09d2(stream: far)` — stream ctor. Site: 3365:0x3387-0x3391
    /// (&[bp-0xe]).
    fn ctor_09d2(&mut self, stream: u16);
    /// `FUN_1148_3be5(obj: far, out0: far, out1: far)` — the token index
    /// range. Site: 3365:0x3394-0x33a9 (outs &[bp-0xa], &[bp-6]; the port
    /// returns the two dword outs by value).
    fn range_3be5(&mut self, obj: Far) -> (u32, u32);
    /// `FUN_1008_119e(container: far, first: dword, last: dword, sentinel:
    /// dword) -> Far` — list iterator open. Site: 3365:0x33b5-0x33d7
    /// (sentinel = -1; result → [bp-0x88:0x86]).
    fn iter_open_119e(&mut self, container: Far, first: u32, last: u32, sentinel: u32) -> Far;
    /// `FUN_1108_12cc(buf: far, n: dword)` — buffer grow/init. Sites:
    /// 3365:0x33ff-0x340b (&[bp-0x1e], end-first), 0x3417-0x3423
    /// (&[bp-0x2e], end-first), 0x3426-0x3436 (&[bp-0x3e], 0x80).
    fn buf_grow_12cc(&mut self, buf: u16, n: u32);
    /// `FUN_1108_13e5(buf: far, n: dword)` — buffer tail-grow. Sites:
    /// 3365:0x34a6-0x34c0 (&[bp-0x3e], next-cur_hi+2), 0x37d2-0x37ea
    /// (&[bp-0x3e], end-cur_hi+1).
    fn buf_grow_13e5(&mut self, buf: u16, n: u32);
    /// `FUN_1108_1668(buf: far)` — control-record target refresh. Sites:
    /// 3365:0x34fa-0x3503, 0x3824-0x382e (&[bp-0x3e]).
    fn rec_refresh_1668(&mut self, buf: u16);
    /// The [bp-0x3e]+8 far-ptr read the body stages into [bp-0x98:0x96]
    /// (asm 0x343e/0x34c3/0x37ed `mov eax,[bp-0x36]`; engine-side field).
    fn buf_target_8(&mut self, buf: u16) -> Far;
    /// `FUN_1108_1486(a: far, b: far)` — buffer append. Sites:
    /// 3365:0x3507-0x3528 (&[bp-0x1e],&[bp-0x3e] / &[bp-0x2e],&[bp-0x3e]),
    /// 0x3554-0x3562 (&[bp-0x1e],&[bp-0x4e]), 0x3679-0x3686
    /// (&[bp-0x2e],text), 0x3831-0x3852 (tail ×2).
    fn buf_append_1486(&mut self, a: u16, b: u16);
    /// `FUN_10c8_1ab7(token: far, out: far)` — token parse. Site:
    /// 3365:0x353f-0x3551 (&[bp-0x4e]).
    fn parse_1ab7(&mut self, token: Far, out: u16);
    /// Iterator vtable +4 (`les bx,[it]; les bx,es:[bx]; lcall es:[bx+4]`,
    /// 3365:0x3450-0x345f, `this` = iterator pushed, clean 4) — first token.
    fn iter_first_04(&mut self, it: Far) -> Far;
    /// Iterator vtable +0x10 (3365:0x347a-0x348d) — next index (dword).
    fn iter_index_10(&mut self, it: Far) -> u32;
    /// Iterator vtable +8 (3365:0x3790-0x37a3) — advance → next token.
    fn iter_advance_08(&mut self, it: Far) -> Far;
    /// Iterator vtable +0 (3365:0x38cc-0x38dd, `push 3; push it`) — dtor.
    fn iter_dtor_00(&mut self, it: Far, mode: u16);
    /// `FUN_11b0_030b(it: far, zero: word) -> u16` — iterator retain
    /// query; the result feeds the exception cookie (0x38ad-0x38c1,
    /// residue — the port records the call only).
    fn iter_retain_030b(&mut self, it: Far, zero: u16) -> u16;
    /// The token record's dword kind at +4 (`les bx,[token];
    /// cmp dword es:[bx+4],…` — 0x352f (0x11), 0x3745 (5), 0x3768 (9)).
    fn token_kind_4(&mut self, token: Far) -> u32;
    /// Token vtable +0x10 (3365:0x3574-0x3587) — token index (dword).
    fn token_index_10(&mut self, token: Far) -> u32;
    /// `FUN_1000_4080(size: word) -> Far` — alloc. Site: 3365:0x3592-0x359d
    /// (size = token_index LOW word + 1, asm `mov ax,[bp-0xa0]; inc ax`).
    fn alloc_4080(&mut self, size: u16) -> Far;
    /// `FUN_1000_47eb` struct-push (dx:ss = &rec, cx = 0x22; stack args
    /// (alloc far, 0, 0, 0)). Site: 3365:0x3618-0x3636.
    fn struct_push_47eb(&mut self, alloc: Far, rec: ControlRecord);
    /// Token vtable +0x14 — `token->vt14(rec by value, alloc, 0, 0, 0)`
    /// (3365:0x3637-0x364a, this = token; the 0x22-byte record rides the
    /// stack via the 47eb helper; the tail `add sp,0x36` covers this push
    /// set). The three zero dwords are folded into the doc'd shape.
    fn token_ctl_14(&mut self, token: Far, rec: ControlRecord, alloc: Far);
    /// `FUN_1000_3f8a(p: far)` — free. Site: 3365:0x36a5-0x36b2.
    fn free_3f8a(&mut self, p: Far);
    /// `FUN_1190_1e1e(token: far) -> bool` — gate (AL). Site:
    /// 3365:0x36be-0x36d0 (`or al,al; je 0x3790`).
    fn gate_1e1e(&mut self, token: Far) -> bool;
    /// `FUN_1108_0e42(src: far, out: far) -> Far` — text-of (two-far
    /// shape, distinct from [`Self::stream_reset_0e42`]). Site:
    /// 3365:0x365c-0x3675 (result → [bp-0xae:0xac]).
    fn text_of_0e42(&mut self, src: Far, out: u16) -> Far;
    /// `FUN_1008_0bde(container: far, target: far, lo: dword, hi: dword,
    /// z1: dword, z2: dword, z3: dword)` — list control emit. Sites:
    /// 3365:0x34cc-0x34f7 and 0x37f6-0x3821 (clean 0x1c).
    fn list_ctl_0bde(&mut self, container: Far, target: Far, lo: u32, hi: u32);
    /// `FUN_1190_1e1e`-adjacent flush/sort `FUN_1108_163c(buf: far)`.
    /// Sites: 3365:0x3714-0x372b (&[bp-0x1e], &[bp-0x2e]).
    fn flush_163c(&mut self, buf: u16);
    /// Token vtable +0x38 — `token->vt38(index: dword)` (3365:0x3775-0x378d).
    fn token_ctl_38(&mut self, token: Far, index: u32);
    /// `FUN_1158_39be(obj: far, b1: far, b2: far, cur: dword, end: dword)`
    /// — the landed speech.rs span-bind seam. Sites: 3365:0x36f2-0x3711
    /// and 0x3873-0x3892 (near `push cs; call 0x39be`; clean 0x14).
    fn span_bind_39be(&mut self, obj: Far, b1: u16, b2: u16, cur: u32, end: u32);
}

/// `FUN_1158_025c` (asm 0x025c-0x0291, retf 0x0291; decomp :27966-27982)
/// — open: latch +0x92, clear +0x7f, refresh with flag 1.
pub fn fun_1158_025c(api: &mut dyn Seg1158Api, obj: &mut MoodPanel) {
    // asm 0x026d-0x0270: `mov byte es:[bx+0x92],1`.
    obj.latch92 = 1;
    // asm 0x0276-0x0279: `mov byte es:[bx+0x7f],0`.
    obj.latch7f = 0;
    // asm 0x027e-0x028b: push 1; push obj far; call 0x2401; add sp,6.
    api.refresh_2401(obj.base, 1);
}

/// `FUN_1158_0b6a` (asm 0x0b6a-0x0b95, retf 0x0b95; decomp :28832-28845)
/// — collect: latch +0x91, collect.
pub fn fun_1158_0b6a(api: &mut dyn Seg1158Api, obj: &mut MoodPanel) {
    // asm 0x0b7b-0x0b7e: `mov byte es:[bx+0x91],1`.
    obj.latch91 = 1;
    // asm 0x0b84-0x0b8f: push obj far; call 0x2daa; add sp,4.
    api.collect_2daa(obj.base);
}

/// `FUN_1158_0b96` (asm 0x0b96-0x0bc8, retf 0x0bc8; decomp :28848-28861)
/// — sort then refresh(1).
pub fn fun_1158_0b96(api: &mut dyn Seg1158Api, obj: &mut MoodPanel) {
    // asm 0x0ba7-0x0bb2: sort; 0x0bb5-0x0bc2: refresh(1).
    api.sort_2004(obj.base);
    api.refresh_2401(obj.base, 1);
}

/// `FUN_1158_0bc9` (asm 0x0bc9-0x0c10, retf 0x0c10; decomp :28864-28884)
/// — engine-table-gated apply: mode = word14==3 ? 8 : 9, then refresh(1).
pub fn fun_1158_0bc9(api: &mut dyn Seg1158Api, obj: &mut MoodPanel) {
    // asm 0x0bda-0x0bed: mode = (es:[bx+0x14]==3) ? 8 : 9.
    let mode: u16 = if api.engine_word_14() == 3 { 8 } else { 9 };
    // asm 0x0bef-0x0bfa: push 1; push mode; push obj far; call 0x1e01.
    api.apply_1e01(obj.base, mode, 1);
    // asm 0x0bfd-0x0c0a: refresh(1).
    api.refresh_2401(obj.base, 1);
}

/// `FUN_1158_0cc6` (asm 0x0cc6-0x0d00, retf 0x0d00; decomp :28984-28996)
/// — rebuild: run the 3365 builder, set +0x7f, refresh(0).
pub fn fun_1158_0cc6(api: &mut dyn Seg1158Api, obj: &mut MoodPanel) {
    // asm 0x0cd7-0x0ce2: near call 0x3365 (push cs; call; add sp,4).
    fun_1158_3365(api, obj);
    // asm 0x0ce5-0x0ce8: `mov byte es:[bx+0x7f],1`.
    obj.latch7f = 1;
    // asm 0x0ced-0x0cfa: refresh(0).
    api.refresh_2401(obj.base, 0);
}

/// `FUN_1158_0f84` (asm 0x0f84-0x105d, retf 0x105d; decomp :29021-29130)
/// — .ini flush: reset the stream local, build the lookup buffer, far-
/// alloc a 0x4b handle, run the keyed lookup, post the cue, flush.
/// Returns the word the lookup left at lookup+0x26 ([bp-0x34], asm 0x1050).
pub fn fun_1158_0f84(api: &mut dyn Seg1158Api, obj: &MoodPanel, key: u32) -> u16 {
    // The Borland 11b0:0000 frame register + stkchk (0x0f8e-0x0fa0) and
    // the [bp-0x28] cookie churn (6/0x16/0xe) are residue — not ported.
    // asm 0x0fae-0x0fb6: 1108:0e42(&stream, 0).
    api.stream_reset_0e42(BUF_STREAM, 0);
    // asm 0x0fbe-0x0fc8: 1190:05a0(&lookup).
    api.lookup_buf_ctor_05a0(BUF_LOOKUP);
    // asm 0x0fcb-0x0fdd: handle = 1000:402a(0x4b); NULL → skip the lookup.
    let handle = api.alloc_handle_402a(0x4b);
    if handle != Far::NULL {
        // asm 0x0fe4-0x1008: 11a0:074b(handle, 0, key, key+1, &lookup, &stream).
        api.lookup_074b(handle, 0, key, key.wrapping_add(1), BUF_LOOKUP, BUF_STREAM);
    }
    // asm 0x1019-0x102a: pair = handle (dword); if != 0 → append cue.
    if handle != Far::NULL {
        // asm 0x102c-0x103b: near call 0xeec(obj, handle, 1).
        api.append_0eec(obj.base, handle, 1);
    }
    // asm 0x1041-0x104d: 1108:0f3c(&stream, 2).
    api.flush_0f3c(BUF_STREAM, 2);
    // asm 0x1050-0x1053: return word [bp-0x34] (lookup+0x26).
    api.lookup_word_26(BUF_LOOKUP)
}

/// `FUN_1158_3365` (asm 0x3365-0x3939, retf 0x3939; decomp :30678-31252)
/// — walk the panel's script-token list, emit control records into the
/// builder buffers, bind speech spans through 39be, flush. Returns
/// nothing observable (see the module-header stale-slot correction).
pub fn fun_1158_3365(api: &mut dyn Seg1158Api, obj: &mut MoodPanel) {
    // Frame: stream [bp-0xe], b1 [bp-0x1e], b2 [bp-0x2e], b3 [bp-0x3e],
    // b4 [bp-0x4e], b5 [bp-0x5e], record [bp-0xd0], cookie [bp-0x74].
    // Locals: cur [bp-0x84], it [bp-0x88:0x86], next [bp-0x8c:0x8a],
    // cur_hi [bp-0x90], end [bp-0x94], token [bp-0xa6:0xa4],
    // rec_target [bp-0x98:0x96], alloc [bp-0x9c:0x9a], flush [bp-0xa1].
    // asm 0x3387-0x3391: 1178:09d2(&stream).
    api.ctor_09d2(B_STREAM);
    // asm 0x3394-0x33b0: (first,last) = 1148:3be5(obj); cur = first.
    let (first, last) = api.range_3be5(obj.base);
    let mut cur: u32 = first;
    // asm 0x33b5-0x33d7: it = 1008:119e(obj.list, first, last, -1).
    let it = api.iter_open_119e(obj.list(), first, last, 0xffff_ffff);
    // asm 0x33db-0x33f1: next=0; cur_hi=0; end=last.
    let mut next: u32 = 0;
    let mut cur_hi: u32;
    let end: u32 = last;
    // asm 0x33f6-0x3436: grow b1/b2 to (end-first); b3 to 0x80.
    let span0 = end.wrapping_sub(first);
    api.buf_grow_12cc(B1, span0);
    api.buf_grow_12cc(B2, span0);
    api.buf_grow_12cc(B3, 0x80);
    // asm 0x3439: flush latch = 0. 0x343e-0x3442: rec_target = b3+8.
    let mut flush = false;
    let mut rec_target = api.buf_target_8(B3);
    // asm 0x3447-0x3477: cur = first; token = it->first(); cur_hi = first;
    // jmp 0x37ba (loop test).
    let mut token = api.iter_first_04(it);
    cur_hi = first;
    // asm 0x37ba-0x37c0: while (token != NULL).
    while token != Far::NULL {
        // asm 0x347a-0x34a2: next = it->index10(); if next <= cur_hi skip.
        next = api.iter_index_10(it);
        if next > cur_hi {
            // asm 0x34a6-0x34c0: grow b3 (next-cur_hi+2); refresh target.
            api.buf_grow_13e5(B3, next.wrapping_sub(cur_hi).wrapping_add(2));
            rec_target = api.buf_target_8(B3);
            // asm 0x34cc-0x34f7: 1008:0bde(obj.list, target, cur_hi, next, 0,0,0).
            api.list_ctl_0bde(obj.list(), rec_target, cur_hi, next);
            // asm 0x34fa-0x3503: 1108:1668(&b3).
            api.rec_refresh_1668(B3);
            // asm 0x3507-0x3528: append b3 into b1 and b2.
            api.buf_append_1486(B1, B3);
            api.buf_append_1486(B2, B3);
        }
        // asm 0x352b-0x3535: token.kind4 == 0x11?
        if api.token_kind_4(token) == 0x11 {
            // asm 0x3539-0x3551 (cookie 0xe): 10c8:1ab7(token, &b4).
            api.parse_1ab7(token, B4);
            // asm 0x3554-0x3562: 1108:1486(&b1, &b4).
            api.buf_append_1486(B1, B4);
            // asm 0x3565-0x3571: 1108:0f3c(&b4, 2).
            api.flush_0f3c(B4, 2);
            // asm 0x3574-0x358e: idx = token->vt10().
            let idx = api.token_index_10(token);
            // asm 0x3592-0x35a4: alloc = 1000:4080(lo(idx)+1).
            let alloc = api.alloc_4080((idx as u16).wrapping_add(1));
            // asm 0x35a8-0x35ae: if alloc != 0 →
            if alloc != Far::NULL {
                // asm 0x35b2-0x3636: build the 0x22-byte record; struct-
                // push via 1000:47eb (dx:ss=&rec, cx=0x22; args alloc,0,0,0).
                let rec = ControlRecord::new();
                api.struct_push_47eb(alloc, rec);
                // asm 0x3637-0x364a: token->vt14(rec, alloc, 0, 0, 0).
                api.token_ctl_14(token, rec, alloc);
                // asm 0x364d-0x3686: text = 1108:0e42(alloc, &b5) (res →
                // [bp-0xae:0xac]); append (&b2, text).
                let text = api.text_of_0e42(alloc, B5);
                api.buf_append_1486(B2, text.disp(0));
                // asm 0x368e-0x369a: 1108:0f3c(&b5, 2).
                api.flush_0f3c(B5, 2);
            }
            // asm 0x369d-0x36b5: if alloc != 0 → 1000:3f8a(alloc); alloc=0.
            if alloc != Far::NULL {
                api.free_3f8a(alloc);
            }
        }
        // asm 0x36be-0x36d0: gate = 1190:1e1e(token) (AL).
        if api.gate_1e1e(token) {
            // asm 0x36d4-0x36ed: if flush { 0f84(obj, next); flush = 0 }.
            if flush {
                fun_1158_0f84(api, obj, next);
                flush = false;
            }
            // asm 0x36f2-0x3711: 39be(obj, &b1, &b2, cur, next).
            api.span_bind_39be(obj.base, B1, B2, cur, next);
            // asm 0x3714-0x372b: 1108:163c(&b1); 1108:163c(&b2).
            api.flush_163c(B1);
            api.flush_163c(B2);
            // asm 0x372e-0x3735: cur = next + 1.
            cur = next.wrapping_add(1);
            // asm 0x373a-0x375f: if flush && token.kind4 != 5 → 0f84; clear.
            if flush && api.token_kind_4(token) != 5 {
                fun_1158_0f84(api, obj, next);
                flush = false;
            }
            // asm 0x3764-0x3770: if token.kind4 == 9 → flush = 1.
            if api.token_kind_4(token) == 9 {
                flush = true;
            }
            // asm 0x3775-0x378d: token->vt38(next).
            api.token_ctl_38(token, next);
        }
        // asm 0x3790-0x37b5: token = it->advance08(); cur_hi = next + 1.
        token = api.iter_advance_08(it);
        cur_hi = next.wrapping_add(1);
    }
    // asm 0x37c4-0x37ce: if cur_hi <= end (signed):
    if (cur_hi as i32) <= (end as i32) {
        // asm 0x37d2-0x37f1: grow b3 (end-cur_hi+1); refresh target.
        api.buf_grow_13e5(B3, end.wrapping_sub(cur_hi).wrapping_add(1));
        rec_target = api.buf_target_8(B3);
        // asm 0x37f6-0x3821: 1008:0bde(obj.list, target, cur_hi, end, 0,0,0).
        api.list_ctl_0bde(obj.list(), rec_target, cur_hi, end);
        // asm 0x3824-0x3852: refresh + two appends.
        api.rec_refresh_1668(B3);
        api.buf_append_1486(B1, B3);
        api.buf_append_1486(B2, B3);
        // asm 0x3855-0x386e: if flush { 0f84(obj, next); flush = 0 }.
        if flush {
            fun_1158_0f84(api, obj, next);
            flush = false;
        }
        // asm 0x3873-0x3892: 39be(obj, &b1, &b2, cur, end).
        api.span_bind_39be(obj.base, B1, B2, cur, end);
    }
    // asm 0x3895-0x38e7: if it != 0 → retain-query + vtable+0 dtor; it=0.
    if it != Far::NULL {
        let _ = api.iter_retain_030b(it, 0);
        api.iter_dtor_00(it, 3);
    }
    // asm 0x38f0-0x3928: flush b3, b2, b1, stream (mode 2 each).
    api.flush_0f3c(B3, 2);
    api.flush_0f3c(B2, 2);
    api.flush_0f3c(B1, 2);
    api.flush_0f3c(B_STREAM, 2);
    // asm 0x392c-0x392f: stale-slot store (module header) — void return.
    let _ = rec_target;
}

// ── tests ──

#[cfg(test)]
mod tests {
    use super::*;

    #[derive(Clone, Copy, Debug, PartialEq, Eq)]
    enum Call {
        Word14(u16),
        Refresh2401 { obj: Far, flag: u16 },
        Collect2daa { obj: Far },
        Sort2004 { obj: Far },
        Apply1e01 { obj: Far, mode: u16, flag: u16 },
        Reset0e42 { buf: u16, zero: u32 },
        Ctor05a0 { buf: u16 },
        Alloc402a { size: u16 },
        Lookup074b { handle: Far, zero: u32, key: u32, key1: u32 },
        LookupWord26,
        Append0eec { obj: Far, handle: Far, flag: u16 },
        Flush0f3c { buf: u16, mode: u16 },
        Ctor09d2 { buf: u16 },
        Range3be5 { obj: Far },
        Open119e { c: Far, first: u32, last: u32, sentinel: u32 },
        Grow12cc { buf: u16, n: u32 },
        Grow13e5 { buf: u16, n: u32 },
        Refresh1668,
        Target8,
        Append1486 { a: u16, b: u16 },
        Parse1ab7 { token: Far },
        ItFirst04,
        ItIndex10,
        ItAdvance08,
        ItDtor00 { mode: u16 },
        ItRetain030b,
        Kind4 { token: Far },
        TokIndex10 { token: Far },
        Alloc4080 { size: u16 },
        Push47eb { alloc: Far },
        TokCtl14 { token: Far, alloc: Far },
        Free3f8a { p: Far },
        Gate1e1e { token: Far },
        Text0e42 { src: Far },
        List0bde { c: Far, target: Far, lo: u32, hi: u32 },
        Flush163c { buf: u16 },
        TokCtl38 { token: Far, index: u32 },
        Bind39be { obj: Far, b1: u16, b2: u16, cur: u32, end: u32 },
    }

    /// Scripted tokens drive the 3365 walk; each probe pops one script
    /// entry: (kind4, gate, index10).
    struct Rec {
        calls: Vec<Call>,
        word14: u16,
        range: (u32, u32),
        it: Far,
        /// per-token script (kinds cycle).
        script: Vec<(u32, bool, u32)>,
        alloc_handle: Far,
        lookup_word: u16,
    }

    impl Default for Rec {
        fn default() -> Self {
            Rec {
                calls: Vec::new(),
                word14: 0,
                range: (0, 0),
                it: Far { off: 0x900, seg: 0x1008 },
                script: Vec::new(),
                alloc_handle: Far { off: 0x700, seg: 0x11a0 },
                lookup_word: 0x5a5a,
            }
        }
    }

    impl Rec {
        fn cnt(&self, pat: fn(&Call) -> bool) -> usize {
            self.calls.iter().filter(|c| pat(c)).count()
        }
    }

    impl Seg1158Api for Rec {
        fn engine_word_14(&mut self) -> u16 {
            self.calls.push(Call::Word14(self.word14));
            self.word14
        }
        fn refresh_2401(&mut self, obj: Far, flag: u16) {
            self.calls.push(Call::Refresh2401 { obj, flag });
        }
        fn collect_2daa(&mut self, obj: Far) {
            self.calls.push(Call::Collect2daa { obj });
        }
        fn sort_2004(&mut self, obj: Far) {
            self.calls.push(Call::Sort2004 { obj });
        }
        fn apply_1e01(&mut self, obj: Far, mode: u16, flag: u16) {
            self.calls.push(Call::Apply1e01 { obj, mode, flag });
        }
        fn stream_reset_0e42(&mut self, buf: u16, zero: u32) {
            self.calls.push(Call::Reset0e42 { buf, zero });
        }
        fn lookup_buf_ctor_05a0(&mut self, buf: u16) {
            self.calls.push(Call::Ctor05a0 { buf });
        }
        fn alloc_handle_402a(&mut self, size: u16) -> Far {
            self.calls.push(Call::Alloc402a { size });
            self.alloc_handle
        }
        fn lookup_074b(&mut self, handle: Far, zero: u32, key: u32, key1: u32, _l: u16, _s: u16) {
            self.calls.push(Call::Lookup074b { handle, zero, key, key1 });
        }
        fn lookup_word_26(&mut self, _l: u16) -> u16 {
            self.calls.push(Call::LookupWord26);
            self.lookup_word
        }
        fn append_0eec(&mut self, obj: Far, handle: Far, flag: u16) {
            self.calls.push(Call::Append0eec { obj, handle, flag });
        }
        fn flush_0f3c(&mut self, buf: u16, mode: u16) {
            self.calls.push(Call::Flush0f3c { buf, mode });
        }
        fn ctor_09d2(&mut self, buf: u16) {
            self.calls.push(Call::Ctor09d2 { buf });
        }
        fn range_3be5(&mut self, obj: Far) -> (u32, u32) {
            self.calls.push(Call::Range3be5 { obj });
            self.range
        }
        fn iter_open_119e(&mut self, c: Far, first: u32, last: u32, sentinel: u32) -> Far {
            self.calls.push(Call::Open119e { c, first, last, sentinel });
            self.it
        }
        fn buf_grow_12cc(&mut self, buf: u16, n: u32) {
            self.calls.push(Call::Grow12cc { buf, n });
        }
        fn buf_grow_13e5(&mut self, buf: u16, n: u32) {
            self.calls.push(Call::Grow13e5 { buf, n });
        }
        fn rec_refresh_1668(&mut self, _buf: u16) {
            self.calls.push(Call::Refresh1668);
        }
        fn buf_target_8(&mut self, _buf: u16) -> Far {
            self.calls.push(Call::Target8);
            Far { off: 0x1100, seg: 0x1108 }
        }
        fn buf_append_1486(&mut self, a: u16, b: u16) {
            self.calls.push(Call::Append1486 { a, b });
        }
        fn parse_1ab7(&mut self, token: Far, _out: u16) {
            self.calls.push(Call::Parse1ab7 { token });
        }
        fn iter_first_04(&mut self, _it: Far) -> Far {
            self.calls.push(Call::ItFirst04);
            Far { off: 0x10, seg: 0x1190 }
        }
        fn iter_index_10(&mut self, _it: Far) -> u32 {
            self.calls.push(Call::ItIndex10);
            0
        }
        fn iter_advance_08(&mut self, _it: Far) -> Far {
            self.calls.push(Call::ItAdvance08);
            let n = self.cnt(|c| matches!(c, Call::ItAdvance08));
            if n < self.script.len() {
                Far { off: 0x20 + n as u16, seg: 0x1190 }
            } else {
                Far::NULL
            }
        }
        fn iter_dtor_00(&mut self, _it: Far, mode: u16) {
            self.calls.push(Call::ItDtor00 { mode });
        }
        fn iter_retain_030b(&mut self, _it: Far, zero: u16) -> u16 {
            self.calls.push(Call::ItRetain030b);
            let _ = zero;
            0
        }
        fn token_kind_4(&mut self, token: Far) -> u32 {
            self.calls.push(Call::Kind4 { token });
            let n = (token.off.wrapping_sub(0x10) / 0x10) as usize % self.script.len().max(1);
            self.script.get(n).map(|s| s.0).unwrap_or(0)
        }
        fn token_index_10(&mut self, token: Far) -> u32 {
            self.calls.push(Call::TokIndex10 { token });
            7
        }
        fn alloc_4080(&mut self, size: u16) -> Far {
            self.calls.push(Call::Alloc4080 { size });
            if size == 8 {
                Far { off: 0x800, seg: 0x1000 }
            } else {
                Far::NULL
            }
        }
        fn struct_push_47eb(&mut self, alloc: Far, _rec: ControlRecord) {
            self.calls.push(Call::Push47eb { alloc });
        }
        fn token_ctl_14(&mut self, token: Far, _rec: ControlRecord, alloc: Far) {
            self.calls.push(Call::TokCtl14 { token, alloc });
        }
        fn free_3f8a(&mut self, p: Far) {
            self.calls.push(Call::Free3f8a { p });
        }
        fn gate_1e1e(&mut self, token: Far) -> bool {
            self.calls.push(Call::Gate1e1e { token });
            let n = (token.off.wrapping_sub(0x10) / 0x10) as usize % self.script.len().max(1);
            self.script.get(n).map(|s| s.1).unwrap_or(false)
        }
        fn text_of_0e42(&mut self, src: Far, _out: u16) -> Far {
            self.calls.push(Call::Text0e42 { src });
            Far { off: 0x600, seg: 0x1108 }
        }
        fn list_ctl_0bde(&mut self, c: Far, target: Far, lo: u32, hi: u32) {
            self.calls.push(Call::List0bde { c, target, lo, hi });
        }
        fn flush_163c(&mut self, buf: u16) {
            self.calls.push(Call::Flush163c { buf });
        }
        fn token_ctl_38(&mut self, token: Far, index: u32) {
            self.calls.push(Call::TokCtl38 { token, index });
        }
        fn span_bind_39be(&mut self, obj: Far, b1: u16, b2: u16, cur: u32, end: u32) {
            self.calls.push(Call::Bind39be { obj, b1, b2, cur, end });
        }
    }

    fn panel() -> MoodPanel {
        let mut p = MoodPanel::new(Far { off: 0x4000, seg: 0x2244 });
        p.list_off = 0x0066;
        p.list_seg = 0x0068;
        p
    }

    #[test]
    fn open_025c_latches_and_refreshes() {
        let mut api = Rec::default();
        let mut p = panel();
        fun_1158_025c(&mut api, &mut p);
        assert_eq!(p.latch92, 1);
        assert_eq!(p.latch7f, 0);
        assert_eq!(
            api.calls,
            vec![Call::Refresh2401 { obj: p.base, flag: 1 }]
        );
    }

    #[test]
    fn collect_0b6a_and_sort_0b96() {
        let mut api = Rec::default();
        let mut p = panel();
        fun_1158_0b6a(&mut api, &mut p);
        assert_eq!(p.latch91, 1);
        assert_eq!(api.calls, vec![Call::Collect2daa { obj: p.base }]);
        let mut api = Rec::default();
        fun_1158_0b96(&mut api, &mut p);
        assert_eq!(
            api.calls,
            vec![
                Call::Sort2004 { obj: p.base },
                Call::Refresh2401 { obj: p.base, flag: 1 },
            ]
        );
    }

    #[test]
    fn apply_0bc9_engine_gate_selects_8_or_9() {
        let mut api = Rec::default();
        api.word14 = 3;
        let mut p = panel();
        fun_1158_0bc9(&mut api, &mut p);
        assert_eq!(
            api.calls,
            vec![
                Call::Word14(3),
                Call::Apply1e01 { obj: p.base, mode: 8, flag: 1 },
                Call::Refresh2401 { obj: p.base, flag: 1 },
            ]
        );
        let mut api = Rec::default();
        api.word14 = 2;
        fun_1158_0bc9(&mut api, &mut p);
        assert_eq!(
            api.calls[1],
            Call::Apply1e01 { obj: p.base, mode: 9, flag: 1 }
        );
    }

    #[test]
    fn rebuild_0cc6_runs_builder_then_latches() {
        let mut api = Rec::default();
        api.range = (0, 0);
        let mut p = panel();
        fun_1158_0cc6(&mut api, &mut p);
        assert_eq!(p.latch7f, 1);
        assert_eq!(api.calls.last(), Some(&Call::Refresh2401 { obj: p.base, flag: 0 }));
        // The builder ran (ctor + range + open + grow + flush chain).
        assert_eq!(api.calls[0], Call::Ctor09d2 { buf: B_STREAM });
        assert!(matches!(api.calls[1], Call::Range3be5 { .. }));
    }

    #[test]
    fn flush_0f84_allocates_looks_up_posts_and_flushes() {
        let mut api = Rec::default();
        let p = panel();
        let r = fun_1158_0f84(&mut api, &p, 0x1234);
        assert_eq!(r, 0x5a5a);
        assert_eq!(
            api.calls,
            vec![
                Call::Reset0e42 { buf: BUF_STREAM, zero: 0 },
                Call::Ctor05a0 { buf: BUF_LOOKUP },
                Call::Alloc402a { size: 0x4b },
                Call::Lookup074b {
                    handle: Far { off: 0x700, seg: 0x11a0 },
                    zero: 0,
                    key: 0x1234,
                    key1: 0x1235,
                },
                Call::Append0eec { obj: p.base, handle: Far { off: 0x700, seg: 0x11a0 }, flag: 1 },
                Call::Flush0f3c { buf: BUF_STREAM, mode: 2 },
                Call::LookupWord26,
            ]
        );
        // NULL handle skips the lookup AND the cue post (asm 0x0fdb/0x1025).
        let mut api = Rec::default();
        api.alloc_handle = Far::NULL;
        fun_1158_0f84(&mut api, &p, 1);
        assert!(!api.calls.iter().any(|c| matches!(c, Call::Lookup074b { .. })));
        assert!(!api.calls.iter().any(|c| matches!(c, Call::Append0eec { .. })));
        assert_eq!(api.cnt(|c| matches!(c, Call::Flush0f3c { .. })), 1);
    }

    /// 3365 with an EMPTY range: the loop never runs (first==NULL token
    /// because first==0 → the decomp/asm loop guard is token!=NULL — with
    /// range (0,0) the iterator open gets sentinels and first() returns
    /// NULL (script empty)), then the cur_hi<=end tail emits ONE tail
    /// control record + one bind, then the teardown chain.
    #[test]
    fn builder_3365_empty_range_tail_legs() {
        let mut api = Rec::default();
        api.range = (0, 0);
        let mut p = panel();
        fun_1158_3365(&mut api, &mut p);
        assert_eq!(api.calls[0], Call::Ctor09d2 { buf: B_STREAM });
        assert_eq!(
            api.calls[2],
            Call::Open119e { c: p.list(), first: 0, last: 0, sentinel: 0xffff_ffff }
        );
        assert_eq!(api.calls[3], Call::Grow12cc { buf: B1, n: 0 });
        assert_eq!(api.calls[4], Call::Grow12cc { buf: B2, n: 0 });
        assert_eq!(api.calls[5], Call::Grow12cc { buf: B3, n: 0x80 });
        // Loop: first() → NULL token (script empty → token 0x10? no —
        // iter_first_04 returns a FIXED token; with an empty script the
        // advance loop yields NULL after the first pass).
        // Tail legs: grow13e5(+1), target, 0bde(cur_hi..end), refresh,
        // 2 appends, bind(cur,end).
        assert!(api.calls.iter().any(|c| matches!(
            c,
            Call::List0bde { lo: 0, hi: 0, .. }
        )));
        assert!(api.calls.iter().any(|c| matches!(
            c,
            Call::Bind39be { cur: 0, end: 0, .. }
        )));
        // Teardown: dtor only when the iterator is non-NULL (it is), then
        // four mode-2 flushes in b3,b2,b1,stream order.
        assert_eq!(api.calls.last(), Some(&Call::Flush0f3c { buf: B_STREAM, mode: 2 }));
        let flushes: Vec<u16> = api
            .calls
            .iter()
            .filter_map(|c| match c {
                Call::Flush0f3c { buf, mode: 2 } => Some(*buf),
                _ => None,
            })
            .collect();
        assert_eq!(flushes, vec![B3, B2, B1, B_STREAM]);
        assert!(api.calls.iter().any(|c| matches!(c, Call::ItDtor00 { mode: 3 })));
    }

    /// 3365 with two tokens: kind-0x11 leg emits the record/text chain;
    /// the gated token emits bind+163c+vt38 and the kind-9 flush latch
    /// fires the trailing 0f84 with the NEXT index.
    #[test]
    fn builder_3365_walks_tokens_and_latches_flush() {
        let mut api = Rec::default();
        api.range = (1, 5);
        // token 1: kind 0x11, ungated. token 2: kind 9, gated.
        api.script = vec![(0x11, false, 1), (9, true, 2)];
        let mut p = panel();
        fun_1158_3365(&mut api, &mut p);
        // Parse leg for token 1.
        assert!(api.calls.iter().any(|c| matches!(c, Call::Parse1ab7 { .. })));
        // alloc(7+1=8) → non-NULL → struct push + vt14 + text + free.
        assert_eq!(
            api.calls.iter().find(|c| matches!(c, Call::Alloc4080 { .. })),
            Some(&Call::Alloc4080 { size: 8 })
        );
        assert!(api.calls.iter().any(|c| matches!(c, Call::Push47eb { .. })));
        assert!(api.calls.iter().any(|c| matches!(c, Call::TokCtl14 { .. })));
        assert!(api.calls.iter().any(|c| matches!(c, Call::Text0e42 { .. })));
        assert!(api.calls.iter().any(|c| matches!(c, Call::Free3f8a { .. })));
        // Gated token: bind + two 163c + vt38(index 2).
        assert!(api.calls.iter().any(|c| matches!(
            c,
            Call::Bind39be { cur: 1, end: 2, .. }
        )));
        assert_eq!(api.cnt(|c| matches!(c, Call::Flush163c { .. })), 2);
        assert!(api.calls.iter().any(|c| matches!(c, Call::TokCtl38 { index: 2, .. })));
        // The kind-9 latch fired 0f84 AFTER the bind (key = next = 2):
        // its effect chain = Alloc402a(0x4b) post-bind.
        let bind_pos = api
            .calls
            .iter()
            .position(|c| matches!(c, Call::Bind39be { .. }))
            .unwrap();
        assert!(api.calls[bind_pos..]
            .iter()
            .any(|c| matches!(c, Call::Alloc402a { size: 0x4b })));
    }
}
