//! HH16.EXE + UNLOCK.EXE seg 10f0 (NE segment row 31) — the sprite/image
//! engine: the image-buffer (gImageBuf) window manager, the sprite-record
//! cache list, the qwave sound-callback bind/dispose path, the sprite-table
//! get/load family, the cache-proxy (GetSprite/save+restore) wrappers, the
//! overlay (cursor) list, and the GPort save/restore-rect wrappers.
//!
//! # Provenance (both binaries, ported once citing both)
//!
//! HH16 seg-31 and UNLOCK seg-31 carry byte-level-equal code: capstone
//! CS_MODE_16 disassembly over both NE segments (HH16 @ file 0x53800 len
//! 0x6b82, UNLOCK @ 0x51c00 len 0x6a92; NE align shift 9, seg row 31 = label
//! 0x10f0 per `0x1000 + 8*(row-1)`; NE fixup blocks follow each segment's
//! data: `word count` + count×8B records `(type u8, flags u8, src u16,
//! tseg u16, toff u16)`, type 3 = far call/pointer at `src = call+1`) shows
//! all 89 decomp-defined function pairs with identical instruction streams;
//! the residual deltas are call-target address shifts plus 6 functions
//! where the two binaries' compilers fold 32-bit compares differently
//! (`mov ax,lo / or ax,hi / je` vs `cmp dword,0`: 008b, 26b7, 2870, 28db,
//! 2d55, 370a, 3748). Every body below cites both binaries' offsets
//! (UNLOCK id in the census table).
//!
//! # Census — decomp-defined FUN_10f0_* bodies (89 in each binary)
//!
//! * LANDED elsewhere, not re-ported (4): `1651` (GPort copy-bits
//!   7-arg forwarder), `3e52` (blit dest builder), `3ef8` (animated-blit
//!   gate), `1ca9` (LoadSpritePtr parser) — PROGRESS rows 42-45 /
//!   framebuf + player + im08 laws.
//! * PORTED here, from decomp + raw asm (85): `0000 008b 0589 05ae 07c8
//!   080c 0848 085d 08a0 08c3 0992 09c8 09f0 0a10 0a51 0b3c 0b95 0bcf 0d55
//!   0dda 0ed7 0f44 110d 1126 11df 1270 12aa 14fb 15fc 1688 182d 18f4 1c55
//!   202a 2133 2232 2282 237b 24b9 24fd 25b7 2657 268d 26b7 2702 2745 2788
//!   27cb 2846 2870 28db 2a0f 2a32 2bb0 2be1 2c35 2cdb 2d55 3498 3524 35b3
//!   35f2 3621 368b 36b8 370a 3748 4116 42f3 438f 44c1 4518 4557 4eed 5b02
//!   5c82 5d2d 5f30 5f6a 63a6 66f0 67e0 6824 68c7 68e6`.
//!
//! # Census — Ghidra-unemitted bodies (122 prologue starts in each binary,
//! classified from raw asm, NOT ported here — no decomp body)
//!
//! * Real source-level bodies deferred with this census: `00c7` (cache
//!   sizing getter, fild/fstp of rec size, switch via cs:[bx+0x259]),
//!   `0261` (per-rec size setter, x87, calls 10a0:149a), `0c15` (image-ready
//!   test: 09f0 + `[0x2b3c] >= t`), `0c52` (load-and-lock: 0a51+08a0+0b95 +
//!   `[0x2b38]` deref), `0cb8` (`0bcf` thunk), `0cd1`/`0d0e` (slot set/get
//!   via 2a0f + rec+4 dword), `1491`/`14ca` (12aa/1651-style forwarders),
//!   `16b7`/`16e1` (draw-with-far-delta wrapper → 1010:2a91 gate +
//!   1018:06ff + 2a0f + size/delta locals + `[0x1498/0x149a]` fars),
//!   `1920/1973/19c6/1a3f/1a97/1c0f/2116` (dispose/purge family:
//!   1120_0fd1/0fe6/10c0_1450/10a8_03dd), `2a55/2a78/2ac3/2b12/2b61/2c0c`
//!   (make-rec variants), `2dd6` (`2d55` walk variant, end base+0xe458),
//!   `3014/3159/31ed/32e6` (menu/button-op plumbing: 1060_0042/5143/0665/
//!   486b, 1098_1cce, 1128_0060), `37d0` (3748 variant, type-1 filter),
//!   `3837` (1120_03cc/0436 context setter), `3a91` (`sprite id invalid`
//!   fatal wrapper), `3ad9/3cfe` (hot-rect scan: 10a0_0b83, 1118_0cfe/
//!   0f10, 1128_05bb/0652), `4052/415a/421d` (rect-offset variants),
//!   `45e4-5a70 range` (GButtonOp/panel setters — 1060_30b4/4e60/50d3/
//!   5110/5143/5170/519d/51b4/51cb/51e2/5271/5286/540a/55c7/5766/57c4,
//!   1050_1ac5, 10a0_04a7, 10e8_061e/0886/0865, 1090_0000/003a, 1098_16d0/
//!   1744/276d, 1030_0260/07b7, 1090_0c7d), `5d4c-6b4e range` (overlay/
//!   cursor ops — 64d7 full add/remove, 6689/6872/689d/6952/69e1/6a9e/
//!   6ac2/6ae9/6b0e/6b4e, 1088_0a8a/0aa8/0ac6, 1128_0000/0060/0432/0504/
//!   0652, 10e0_0cc1, 1020_0c15). All addressed by exact range in this
//!   census; a follow-up wave ports them from asm.
//! * Compiler residue (classify-only): none observed — every extra
//!   prologue begins a coherent body with the Borland smart prologue and a
//!   terminating `retf`; no pure thunk/data blobs found in row 31.
//!
//! # ASM-vs-decomp corrections (byte-verified, HH16 bytes)
//!
//! * `0b3c` (cache-list insert) does **not** write `[0x8892]` — decomp
//!   line 31348 `*(undefined4 *)0x8892 = param_1` has no counterpart in
//!   the bytes (`0b3c-0b94` contains only `mov eax,[0x8892]` at 0x0b4e and
//!   four es:[bx] link stores). ASM WINS: `[0x8892]`/`[0x8896]` are written
//!   exactly once in the whole binary (init in `0000`, both = `ds:0x884e`),
//!   so `07c8`'s tail-sentinel test and `080c`'s head-sentinel test can
//!   never pass at runtime — the automatic free-oldest/free-newest path is
//!   permanently inert and cache nodes are reclaimed only through the
//!   explicit dispose path `085d → 05ae`.
//! * `1050:19ba` takes THREE args (msg: far, tag: far, flag: word — the
//!   flag push precedes the two ds:string pushes, `add sp,0xa`); the decomp
//!   renders the flag word as part of the string pointer.
//! * `0f44` calls `0b3c` with ONE dword (the record); the decomp's
//!   two-argument render `FUN_10f0_0b3c(iVar6,pcVar8)` is stack residue.
//! * `0dda`'s far-arg arithmetic discards the 64K carry: both `shl
//!   ax,cl`/`shl dx,cl` with `cl=0xffff` (shift count 31 → 0) fold the
//!   carry away; start = `(base.seg : base.off + pos.lo)` and the region
//!   arg far stays as passed (`(data.seg : data.off + size.lo)` for the
//!   0ed7 path). Ported as 16-bit wrapping adds exactly so.
//! * `0000` allocates the sprite-slot table with `10a8:060b(0x1e45c)`
//!   (31055 4-byte far slots, ids 1..30999 usable) and seeds both cache
//!   end pointers to `ds:0x884e`.
//! * `3748`'s walk end is `base.off + 0xe45c` (the `adc ax,0 / shl
//!   ax,cl` fold drops the +1 segment adjust; 14615 slots walked, not the
//!   full 31055 — byte truth, kept).
//! * `FUN_1000_41cb` is the Borland `__stkchk` stack-check prologue
//!   (wave-12 addendum); its garbled decomp args (`s_AnimateIdle...+5,
//!   unaff_BP+1`) are dropped everywhere. Likewise `FUN_1038_00d0/0105/
//!   0131` + `FUN_1000_4a6b` are the Borland EH try-frame push/test/pop;
//!   modeled as host calls, no engine state.
//! * `3524` adds `1138:030b(h,0)`'s word result into the DGROUP live-
//!   object counter at `ss:[0x10]`, then invokes the streamable vtable+0
//!   destructor slot with mode 3 (`lcall es:[bx]`, `add sp,6`).
//!
//! # Zero render delta
//!
//! Unwired infrastructure — lib.rs gains one `pub mod` line; nothing
//! outside this module's tests consumes it.

/// HH16 DGROUP — the DS every prologue holds (NE segment row 43;
/// label law 0x1000 + 8*(43-1)).
pub const DGROUP_SEG: u16 = 0x1150;

// ── DGROUP scalars (word/dword/byte, DS-relative, HH16 addresses) ──

/// `ds:0x2b38/0x2b3a` — the image-buffer object far pair (allocated by
/// [`seek_08c3`] through `10a8:03dd`, released by [`release_buf_0992`]).
/// Its fields `[0]`=off / `[2]`=seg are read directly by `0f44`/`1ca9`
/// (asm 0x1008/0x1069: `les bx,[0x2b38]`).
pub const DG_IMAGE_BUF: u16 = 0x2b38;
/// `ds:0x2b3c` dword — `gImageBufNext`, the window base (`0a51`).
pub const DG_IMAGE_BUF_NEXT: u16 = 0x2b3c;
/// `ds:0x2b40` dword — the latched seek time (`09c8` stores, `0a10` reads).
pub const DG_IMAGE_BUF_TIME: u16 = 0x2b40;
/// `ds:0x2b44` dword — the image-buffer lock count (`0b95` inc / `0bcf` dec).
pub const DG_IMAGE_BUF_LOCKS: u16 = 0x2b44;
/// `ds:0x2b48` dword — `gImageBufSize`, the window end (`0589` zeroes).
pub const DG_IMAGE_BUF_SIZE: u16 = 0x2b48;
/// `ds:0x2b4c` dword — the window start (`0589` zeroes; `0a51` bumps).
pub const DG_IMAGE_BUF_START: u16 = 0x2b4c;
/// `ds:0x2b50` byte — free-oldest-pending flag (`0a51` sets, `05ae` clears).
pub const DG_FREE_PENDING: u16 = 0x2b50;
/// `ds:0x2b54` byte — the cache-mode override read by `182d`
/// (`*(byte *)0x2b54` when `rec->0x53>>5 == 4`).
pub const DG_CACHE_MODE: u16 = 0x2b54;
/// `ds:0x2b5e` byte — cursor flag copied into a new overlay node +0x18
/// by [`overlay_add_5f6a`] (asm 0x6021).
pub const DG_CURSOR_FLAG: u16 = 0x2b5e;
/// `ds:0x2b60` word — handed to `1098:1a01` by [`redraw_frame_68e6`].
pub const DG_WORD_2B60: u16 = 0x2b60;
/// `ds:0x2b66` byte — cleared by [`reset_overlays_68c7`] (asm 0x68c7 tail).
pub const DG_BYTE_2B66: u16 = 0x2b66;
/// `ds:0x884a/0x884c` — the sprite-slot table far pair (`0000` allocates
/// 0x1e45c bytes = 31055 4-byte far slots; ids 1..=30999, `2870`).
pub const DG_SPRITE_SLOTS: u16 = 0x884a;
/// `ds:0x8892/0x8894` — cache-list newest end; init `ds:0x884e`, never
/// rewritten (see the ASM correction note).
pub const DG_CACHE_NEWEST: u16 = 0x8892;
/// `ds:0x8896/0x8898` — cache-list oldest end; init `ds:0x884e`, never
/// rewritten.
pub const DG_CACHE_OLDEST: u16 = 0x8896;
/// `ds:0x884e` — the doubly-linked cache sentinel record (its +0x44/+0x48
/// are the list ends; the records link through their own +0x44/+0x48).
pub const DG_CACHE_SENTINEL: u16 = 0x884e;
/// `ds:0x88a2/0x88a4` — the overlay (cursor) list head far pair
/// ([`init_overlays_5f30`] seeds the sentinel at `ds:0x88a8`).
pub const DG_OVERLAY_HEAD: u16 = 0x88a2;
/// `ds:0x88a6` word — overlay node counter ([`overlay_add_5f6a`]).
pub const DG_OVERLAY_COUNT: u16 = 0x88a6;
/// `ds:0x88a8` — the overlay sentinel record seeded by [`init_overlays_5f30`].
pub const DG_OVERLAY_SENTINEL: u16 = 0x88a8;
/// `ds:0x62d2/0x62d4` — the dirty-rects far pair handed to `1098:0e39`
/// by [`init_0000`] / [`redraw_frame_68e6`].
pub const DG_RECTS_FAR: u16 = 0x62d2;
/// `ds:0x6312/0x6314` — the view-rect far pair (handed to `1098:1fa3`,
/// `15fc`, `1090:0000` by [`redraw_frame_68e6`]/[`overlays_paint_66f0`]).
pub const DG_VIEW_FAR: u16 = 0x6312;
/// `ds:0xf74` word — the segment of the `10a0` globals the MOVI loader
/// ([`load_header_1ca9`], landed) stitches far pointers against.
pub const DG_WORD_F74: u16 = 0xf74;
/// `ds:0x10` dword — the live-object counter `3524` bumps (asm 0x3573
/// `add dword ss:[0x10], eax`).
pub const DG_LIVE_OBJECTS: u16 = 0x10;

/// Sprite-table bounds ([`sprite_ptr_2870`]): valid ids are 1..=30999.
pub const SPRITE_ID_MAX: u16 = 30999; // 0x7917
/// The [`init_0000`] slot-table allocation (31055 4-byte slots).
pub const SLOT_TABLE_BYTES: u32 = 0x1e45c;
/// The [`quit_3748`] walk extent (byte truth — see the correction note).
pub const QUIT_WALK_BYTES: u32 = 0xe45c;
/// Image-seek sizes above this fail [`window_alloc_0a51`] (asm 0x0a6e
/// `cmp dword [bp+6], 0x100000; jg`).
pub const WINDOW_MAX_SIZE: u32 = 0x100000;
/// [`load_image_1c55`]'s resource-id gate (asm 0x1c55 `cmp ax,0x7530`).
pub const RES_ID_MAX: u16 = 30000; // 0x7530

/// DGROUP scalars the ported bodies read or maintain directly
/// (maint.rs law: DGROUP-resident scalars = local state; far memory =
/// host trait).
#[derive(Clone, Debug, PartialEq, Eq, Default)]
pub struct DgroupState {
    /// `ds:0x2b38/0x2b3a` — image-buffer object ([`DG_IMAGE_BUF`]).
    pub image_buf: Far,
    /// `ds:0x2b3c` — window next offset ([`DG_IMAGE_BUF_NEXT`]).
    pub image_buf_next: u32,
    /// `ds:0x2b40` — latched seek time ([`DG_IMAGE_BUF_TIME`]).
    pub image_buf_time: u32,
    /// `ds:0x2b44` — lock count ([`DG_IMAGE_BUF_LOCKS`]).
    pub image_buf_locks: u32,
    /// `ds:0x2b48` — window size ([`DG_IMAGE_BUF_SIZE`]).
    pub image_buf_size: u32,
    /// `ds:0x2b4c` — window start ([`DG_IMAGE_BUF_START`]).
    pub image_buf_start: u32,
    /// `ds:0x2b50` — free-oldest pending ([`DG_FREE_PENDING`]).
    pub free_pending: u8,
    /// `ds:0x2b54` — cache-mode override ([`DG_CACHE_MODE`]).
    pub cache_mode: u8,
    /// `ds:0x2b5e` — cursor flag ([`DG_CURSOR_FLAG`]).
    pub cursor_flag: u8,
    /// `ds:0x2b60` ([`DG_WORD_2B60`]).
    pub word_2b60: u16,
    /// `ds:0x2b66` ([`DG_BYTE_2B66`]).
    pub byte_2b66: u8,
    /// `ds:0x884a/0x884c` — sprite-slot table ([`DG_SPRITE_SLOTS`]).
    pub sprite_slots: Far,
    /// `ds:0x8892/0x8894` — cache newest end ([`DG_CACHE_NEWEST`]).
    pub cache_newest: Far,
    /// `ds:0x8896/0x8898` — cache oldest end ([`DG_CACHE_OLDEST`]).
    pub cache_oldest: Far,
    /// `ds:0x88a2/0x88a4` — overlay head ([`DG_OVERLAY_HEAD`]).
    pub overlay_head: Far,
    /// `ds:0x88a6` — overlay count ([`DG_OVERLAY_COUNT`]).
    pub overlay_count: u16,
    /// `ds:0x62d2/0x62d4` — dirty-rects far ([`DG_RECTS_FAR`]).
    pub rects_far: Far,
    /// `ds:0x6312/0x6314` — view far ([`DG_VIEW_FAR`]).
    pub view_far: Far,
    /// `ds:0x10` — live-object counter ([`DG_LIVE_OBJECTS`]; `3524`).
    pub live_objects: u32,
}

/// A 16-bit far pointer (offset word low, segment word high — the order
/// every `push seg; push off` frame lays down).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct Far {
    pub off: u16,
    pub seg: u16,
}

impl Far {
    /// The asm 32-bit NULL compare (`cmp dword [bp+6],0`).
    pub const NULL: Far = Far { off: 0, seg: 0 };

    /// Same-segment address arithmetic (`mov ax,[bp+6]; add ax,N`); 16-bit
    /// offset wrap, segment kept — matches the binary's near-pointer adds
    /// (e.g. `0dda` base = `img + 0xc` with NO carry, asm 0x0e03).
    pub fn disp(self, disp: u16) -> Far {
        Far { off: self.off.wrapping_add(disp), seg: self.seg }
    }

    /// The binary's carry-folding far add (`adc` into the segment word is
    /// computed then destroyed by `shl ax/dx, cl=0xffff`): the offset wraps
    /// in 16 bits and the segment is kept. Used by `0dda`'s start/end math
    /// and `0f44`'s cache pointer build (asm 0x1019-0x1027).
    pub fn fold_add(self, add: u16) -> Far {
        self.disp(add)
    }

    fn key(self) -> (u16, u16) {
        (self.seg, self.off)
    }

    /// Rebuild from the dx:ax / dword memory image (`(off | seg<<16)`).
    pub fn from(v: u32) -> Far {
        Far { off: v as u16, seg: (v >> 16) as u16 }
    }
}

/// A DGROUP-resident far pointer (`ds:off`) — the form every `push ds;
/// push imm16` argument takes.
pub fn dgm(off: u16) -> Far {
    Far { off, seg: DGROUP_SEG }
}

/// Every external effect of the ported bodies: generic far memory plus one
/// method per exact pushed-arg shape of each foreign callee (callee view:
/// `[bp+6]` = last push). Unwired by design; the tests drive a recording
/// implementation with a `BTreeMap` far-memory model.
pub trait Seg10f0Api {
    // ── generic far memory (the records the bodies poke through es:[bx]) ──

    /// Read `len` bytes at `src` (far reads are host-side per the DGROUP
    /// law; every `es:[bx+N]` access goes through here).
    fn far_read(&mut self, src: Far, len: u16) -> Vec<u8>;
    /// Write `data` at `dst`.
    fn far_write(&mut self, dst: Far, data: &[u8]);

    // ── 10a8 far-heap ──

    /// `FUN_10a8_060b(size: dword) -> dx:ax` — the big-block allocator
    /// ([`init_0000`] slot table 0x1e45c, [`overlay_add_5f6a`] node 0x1d).
    fn alloc_060b(&mut self, size: u32) -> Option<Far>;
    /// `FUN_10a8_03dd(size: dword) -> dx:ax` — the image-buffer allocator
    /// ([`seek_08c3`] fresh-buf path, [`get_sprite_0f44`] out-buf path).
    fn alloc_buf_03dd(&mut self, size: u32) -> Option<Far>;

    // ── 1120 image-buffer object methods (all take the buffer far pair) ──

    /// `FUN_1120_0fd1(buf)` — lock (asm 0x0bb6/0x2d3e/0x5bb6/0x0f9c).
    fn image_lock_0fd1(&mut self, buf: Far);
    /// `FUN_1120_0fe6(buf)` — unlock (asm 0x0913/0x0bf5/0x10d9).
    fn image_unlock_0fe6(&mut self, buf: Far);
    /// `FUN_1120_0e6c(buf, pos: dword)` — seek (asm 0x0923, 8-byte frame).
    fn image_seek_0e6c(&mut self, buf: Far, pos: u32);
    /// `FUN_1120_0e33(buf) -> dx:ax` — tell (asm 0x094f/0x0dda).
    fn image_tell_0e33(&mut self, buf: Far) -> u32;
    /// `FUN_1120_0ddd(buf)` — close/destroy (asm 0x09ab/0x34c1).
    fn image_close_0ddd(&mut self, buf: Far);
    /// `FUN_1120_0833(buf)` — free buffer ([`teardown_008b`], asm 0x00a5).
    fn image_free_0833(&mut self, buf: Far);
    /// `FUN_1120_103c(src, dst, size: dword)` — copy image bytes
    /// ([`get_sprite_0f44`] asm 0x10d1; src = the cache pointer).
    fn image_copy_103c(&mut self, src: Far, dst: Far, size: u32);
    /// `FUN_1120_1010(buf) -> ax` — the proxy mode word ([`cache_copy_2cdb`]
    /// asm 0x2d23, result `cwde`'d into the proxy's +4).
    fn image_mode_1010(&mut self, buf: Far) -> u16;
    /// `FUN_1120_1027(buf, mode: byte)` — set clip mode
    /// ([`dispose_2d55`] asm 0x2da2, 6-byte frame).
    fn image_clip_1027(&mut self, buf: Far, mode: u8);

    // ── 1118 rect/GPort helpers ──

    /// `FUN_1118_0de0(a: far, b: far, out: far) -> al` — rect intersect;
    /// returns the 8-byte rect it writes to the caller's local plus the
    /// `al` flag ([`op_apply_12aa`] asm 0x1301, [`overlays_paint_66f0`]
    /// asm 0x6743, 12-byte frames).
    fn rect_intersect_0de0(&mut self, a: Far, b: Far) -> ([u16; 4], u8);
    /// `FUN_1118_0c32(base: far, delta: far, out: far)` — the scaled
    /// blit dest builder ([`draw_sprite_14fb`] asm 0x158b: delta =
    /// base folded with `(x | y<<16)`); returns the 8-byte rect.
    fn blit_scaled_0c32(&mut self, base: Far, delta: Far) -> [u16; 4];
    /// `FUN_1118_0cfe(rect: far, dx: i16, dy: i16)` — offset a rect
    /// ([`op_state_rect_42f3`] asm calls it with the negated +0x20/+0x1c).
    fn rect_offset_0cfe(&mut self, rect: Far, dx: i16, dy: i16);

    // ── 1090 batch scope ──

    /// `FUN_1090_0000(a: far, out: far)` — begin an update batch; returns
    /// the handle written to the caller's local ([`op_apply_12aa`] asm
    /// 0x135c, [`paint_slot_1126`] 0x115d, [`redraw_frame_68e6`] 0x6905).
    fn batch_begin_0000(&mut self, a: Far) -> Far;
    /// `FUN_1090_003a(out: far)` — end the batch (asm 0x11d0/0x1482/0x6938).
    fn batch_end_003a(&mut self, out: Far);

    // ── 1098 layers ──

    /// `FUN_1098_0e39(rects: far, out: far)` — probe: fills 10 bytes at
    /// `out`; [`init_0000`] consumes the four words as `(w0,w1,w2,w3)`
    /// (asm 0x0047; the 0000 formula is `((w3-w1)*8+0x1f)/0x20*4 * (w2-w0)`).
    fn probe_0e39(&mut self, rects: Far) -> [u16; 4];
    /// `FUN_1098_1bb9(slot: far, src: far)` — bind a layer slot
    /// ([`paint_slot_1126`] asm 0x119f, 8-byte frame).
    fn layer_bind_1bb9(&mut self, slot: Far, src: Far);
    /// `FUN_1098_1c62(slot: far, flag: word)` — set the slot's update flag
    /// (asm 0x11b5, 6-byte frame, literal 1).
    fn layer_flag_1c62(&mut self, slot: Far, flag: u16);
    /// `FUN_1098_2358(a: far, img: far, w: word, flag: word, y: word,
    /// x: word, c: dword, d: far)` — the 0x18-byte paint frame
    /// ([`load_into_11df`] asm 0x1254; arg order = push order reversed:
    /// last push = first arg).
    fn layer_paint_2358(
        &mut self,
        a: Far,
        img: Far,
        w: u16,
        flag: u16,
        y: u16,
        x: u16,
        c: u32,
        d: Far,
    );
    /// `FUN_1098_170a(rect: far, out: far)` — accumulate damage
    /// ([`op_apply_12aa`] asm 0x136f, out at ss:bp-0x3c).
    fn layer_damage_170a(&mut self, rect: Far, out: Far);
    /// `FUN_1098_1744(out: far)` — flush the damage batch (asm 0x1475).
    fn layer_flush_1744(&mut self, out: Far);
    /// `FUN_1098_202b(handle: far)` — invalidate a layer
    /// ([`overlays_paint_66f0`] asm 0x6762).
    fn layer_inval_202b(&mut self, handle: Far);
    /// `FUN_1098_1fa3(rect: far, view: far) -> dx:ax` — layer-or-view
    /// lookup ([`overlays_paint_66f0`] asm 0x6777; result stored to
    /// node+0x10/0x12).
    fn layer_lookup_1fa3(&mut self, rect: Far, view: Far) -> Far;
    /// `FUN_1098_1a01(probe: far, counter: far)` — recount dirty rects;
    /// returns the counter word the callee stores ([`redraw_frame_68e6`]
    /// asm 0x692b; the ported body stores it into `word_2b60`).
    fn layer_recount_1a01(&mut self, probe: Far) -> u16;

    // ── 1128 cursor/pointer module ──

    /// `FUN_1128_0000() -> dx:ax` — allocate a cursor object
    /// ([`paint_slot_1126`] asm 0x22a6).
    fn cursor_alloc_0000(&mut self) -> Option<Far>;
    /// `FUN_1128_0060(cursor: far)` — show/activate (asm 0x11c3/0x35b3).
    fn cursor_show_0060(&mut self, cursor: Far);
    /// `FUN_1128_0393(cursor: far, slot: far)` — bind cursor to slot
    /// ([`paint_slot_1126`] asm 0x2336).
    fn cursor_bind_0393(&mut self, cursor: Far, slot: Far);
    /// `FUN_1128_0432(cursor: far, rect: far)` — set cursor rect
    /// ([`paint_slot_1126`] asm 0x22da).
    fn cursor_rect_0432(&mut self, cursor: Far, rect: Far);
    /// `FUN_1128_0470(cursor: far, x: word, y: word)` — move
    /// (asm 0x235a; x/y = rec+0x14/+0x16 + the caller words).
    fn cursor_move_0470(&mut self, cursor: Far, x: u16, y: u16);

    // ── 1050 reporters ──

    /// `FUN_1050_19ba(msg: far, tag: far, flag: word)` — fatal reporter
    /// (3-arg law, see the correction note; `add sp,0xa`).
    fn fatal_19ba(&mut self, msg: Far, tag: Far, flag: u16);
    /// `FUN_1050_1ac5(msg: far)` — warning reporter
    /// ([`draw_sprite_14fb`] asm 0x15ed, 4-byte frame).
    fn warn_1ac5(&mut self, msg: Far);

    // ── 1000 Borland runtime ──

    /// `FUN_1000_480f(dst: far, src: far; cx = count)` — far memcpy
    /// (hh16_raw.c:5299; the count travels in CX, `add sp` excludes it).
    fn far_copy_480f(&mut self, dst: Far, src: Far, count: u16);
    /// `FUN_1000_4831(seg, off, cx)` — push-by-value helper: copies `cx`
    /// bytes of the caller's `seg:off` local onto the argument stack
    /// (hh16_raw.c:5339). The ported frames record the call order.
    fn stack_args_4831(&mut self, seg: u16, off: u16, count: u16);
    /// `FUN_1000_40be(ptr: far)` — far free ([`free_slot_2846`] asm 0x2864).
    fn mem_free_40be(&mut self, ptr: Far);
    /// `FUN_1000_3a24(lo, hi, cl) -> dx:ax` — 32-bit shift-left helper
    /// (hh16_raw.c:4271 `__lshl`); [`sprite_ptr_2870`] shifts `(id-1)`
    /// by 2, [`clear_slots_26b7`] shifts `i` by 2.
    fn shl_3a24(&mut self, lo: u16, hi: u16, count: u8) -> u32;
    /// `FUN_1000_4a6b(frame: far)` — push the EH try frame
    /// (hh16_raw.c:5461; [`draw_sprite_14fb`] asm 0x1528, ss:bp-0x36).
    fn eh_push_4a6b(&mut self, frame: Far);
    /// `FUN_1038_00d0(frame: far) -> al` — exception-active test
    /// (asm 0x1533, 6-byte frame incl. the `push ax`).
    fn eh_test_00d0(&mut self, frame: Far) -> u8;
    /// `FUN_1038_0105(frame: far)` — pop the try frame (asm 0x15d3).
    fn eh_pop_0105(&mut self, frame: Far);
    /// `FUN_1038_0131(frame: far)` — rethrow/END-NEW bookkeeping
    /// ([`load_gate_202a`] asm 0x20e3).
    fn eh_end_0131(&mut self, frame: Far);
    /// `FUN_1038_022a(img: far)` — begin a streamable op ([`load_region_0ed7`]
    /// asm 0x0efb, 4-byte frame).
    fn stream_begin_022a(&mut self, img: Far);

    // ── 10a0 resources ──

    /// `FUN_10a0_03ab(id: word) -> ax` — load resource id
    /// ([`load_image_1c55`] asm 0x1c55 path).
    fn res_load_03ab(&mut self, id: u16) -> u16;
    /// `FUN_10c0_1450(img: far)` — release a loaded resource
    /// ([`dispose_image_3498`] asm 0x34db, [`scan_hotspots_5b02`] 0x5c5f).
    fn res_release_1450(&mut self, img: Far);
    /// `FUN_10c0_1473(flag: word)` — set the resource-busy latch
    /// ([`sprite_get_28db`] asm 0x2925/0x2945: 0 then 1).
    fn res_busy_1473(&mut self, flag: u16);
    /// `FUN_10a0_18a2(res: far, buf: far, outPtr: far, outLine: far)` —
    /// decode a hotspot resource ([`scan_hotspots_5b02`] asm 0x5b84,
    /// 0x10 frame); returns the line word written to the third out local
    /// ([bp-0x16], tested against rec+0x10/0x12).
    fn res_hotspots_18a2(&mut self, res: Far) -> u16;

    // ── 10d0/10b0 region builders ──

    /// `FUN_10d0_103d(rgn: far, rect: far, id: word) -> dx:ax` — Windows
    /// ImageToRegion ([`image_region_0d55`] asm 0x0dc0, 0xa frame; the
    /// rect is the caller's `{0,0,rec->0xc,rec->0x10}` local).
    fn image_region_103d(&mut self, rgn: Far, rect: [u16; 4], id: u16) -> Far;
    /// `FUN_10b0_103e(rec: far)` — Mac scan-span region build over the
    /// 0x1e-byte record ([`load_region_0dda`] asm 0x0eb5).
    fn region_build_103e(&mut self, rec: RegionRec);

    // ── 1018 Hot# iteration ([`scan_hotspots_5b02`]) ──

    /// `FUN_1018_15f9(arg: dword, 'Hot#': dword) -> ax` — hotspot list
    /// count (asm 0x5b26, 8-byte frame).
    fn hot_count_15f9(&mut self, arg: u32) -> u16;
    /// `FUN_1018_15a1(arg: dword, 'Hot#': dword, i: word) -> dx:ax` — the
    /// i-th hotspot resource (asm 0x5b43, 0xa frame).
    fn hot_at_15a1(&mut self, arg: u32, i: u16) -> Far;

    // ── 10b8/1138/1110/1020/10e0/1080/1060 engine surfaces ──

    /// `FUN_1110_18e5() -> dx:ax` — engine tick clock
    /// ([`load_gate_202a`] 0x20c4, [`stamp_slot_2c35`] 0x2cc1,
    /// [`auto_advance_368b`] 0x369c).
    fn tick_18e5(&mut self) -> u32;
    /// `FUN_1020_0000() -> dx:ax` — the active script/queue handle
    /// ([`stamp_bounds_237b`] asm 0x238d).
    fn script_0000(&mut self) -> Far;
    /// `FUN_1020_0c15(flag: dword)` — request a repaint
    /// ([`overlays_paint_67e0`] asm tail, [`redraw_frame_68e6`] 0x6943;
    /// literal `push 0; push 0`).
    fn paint_0c15(&mut self, flag: u32);
    /// `FUN_10e0_0cc1()` — audio lock ([`wave_clear_24fd`] asm 0x250e).
    fn audio_lock_0cc1(&mut self);
    /// `FUN_1138_0000(a: word, b: word)` — region ctx init
    /// ([`dispose_stage_3524`] asm 0x353c with `(-1, -1)`).
    fn rgn_init_0000(&mut self, a: u16, b: u16);
    /// `FUN_1138_030b(h: far, flag: word) -> ax` — region release
    /// ([`dispose_stage_3524`] asm 0x3567, literal 0).
    fn rgn_release_030b(&mut self, h: Far, flag: u16) -> u16;
    /// `(h: far) lcall es:[bx]` with mode word — the streamable vtable+0
    /// destructor slot ([`dispose_stage_3524`] asm 0x358c, mode 3,
    /// `add sp,6`).
    fn stream_dtor_vcall(&mut self, h: Far, mode: u16);
    /// `FUN_1080_06b7` — GPort draw with a by-value tail
    /// ([`gport_release_44c1`] asm 0x44dd-0x450c): frame low→high =
    /// `id` (rec->[0]), `h` (dword rec->0x24/0x26), then the two 8-byte
    /// `4831` copies — `[bp+0xa]` block first (`a`,`b`), then the
    /// `[bp+0x12]` block (`c`,`d`) — then the pre-pushed `[bp+0x1a]`
    /// dword (`e`).
    fn gport_draw_06b7(&mut self, id: u16, h: u32, a: u32, b: u32, c: u32, d: u32, e: u32);
    /// `FUN_1060_486b(h: far, rect: far)` — GPort save bits
    /// ([`op_button_state_12aa`] asm 0x13f3).
    fn gport_save_486b(&mut self, h: Far, rect: Far);
    /// `FUN_1060_49b5(h: far, b: far, rect: far, a: far)` — GPort restore
    /// into region (asm 0x1417, 0x10 frame).
    fn gport_restore_49b5(&mut self, h: Far, b: Far, rect: Far, a: Far);
    /// `FUN_1088_0aa8()` — audio trigger ([`overlay_add_5f6a`] asm 0x6034).
    fn audio_trigger_0aa8(&mut self);
    /// `FUN_1088_0a8a()` — end-of-overlay sweep
    /// ([`overlays_paint_66f0`] asm 0x67d4).
    fn overlay_sweep_0a8a(&mut self);
}

// ── far-memory convenience (LE, the binary's x86 byte order) ──

/// Read a LE u16 through [`Seg10f0Api::far_read`].
pub fn far_u16(api: &mut dyn Seg10f0Api, src: Far) -> u16 {
    let b = api.far_read(src, 2);
    u16::from_le_bytes([b[0], b[1]])
}

/// Read a LE u32 through [`Seg10f0Api::far_read`].
pub fn far_u32(api: &mut dyn Seg10f0Api, src: Far) -> u32 {
    let b = api.far_read(src, 4);
    u32::from_le_bytes([b[0], b[1], b[2], b[3]])
}

/// Write a LE u16 through [`Seg10f0Api::far_write`].
pub fn set_far_u16(api: &mut dyn Seg10f0Api, dst: Far, v: u16) {
    api.far_write(dst, &v.to_le_bytes());
}

/// Write a LE u32 through [`Seg10f0Api::far_write`].
pub fn set_far_u32(api: &mut dyn Seg10f0Api, dst: Far, v: u32) {
    api.far_write(dst, &v.to_le_bytes());
}

/// Read a byte through [`Seg10f0Api::far_read`].
pub fn far_u8(api: &mut dyn Seg10f0Api, src: Far) -> u8 {
    api.far_read(src, 1)[0]
}

/// Write a byte through [`Seg10f0Api::far_write`].
pub fn set_far_u8(api: &mut dyn Seg10f0Api, dst: Far, v: u8) {
    api.far_write(dst, &[v]);
}

// ── helpers over the sprite-slot table ──

/// The 4-byte slot far address for 1-based `id` (asm 0x2891-0x28ac:
/// `(id-1) << 2` via `1000:3a24`, offset folded against `[0x884a]`).
fn slot_ptr(api: &mut dyn Seg10f0Api, state: &DgroupState, id: u16) -> Far {
    let prod = api.shl_3a24(id.wrapping_sub(1), 0, 2);
    state.sprite_slots.fold_add(prod as u16)
}

/// `((rec->0x10 * 8 + 0x1f) / 0x20) * 4 * rec->0xc` — the row-stride
/// image size used by `05ae`/`0000`/`0f44` (asm 0x06ba-0x06d9, 32-bit
/// signed wraps exactly like the binary).
fn rec_stride(rec_bytes: &[u8]) -> i32 {
    let rd = |d: usize| -> i32 {
        i32::from_le_bytes([rec_bytes[d], rec_bytes[d + 1], rec_bytes[d + 2], rec_bytes[d + 3]])
    };
    let h = rd(0x10);
    let w = rd(0x0c);
    ((h.wrapping_mul(8).wrapping_add(0x1f) / 0x20).wrapping_mul(4)).wrapping_mul(w)
}

// ── image-buffer manager ──

/// `FUN_10f0_0000` — the sprite-engine init (hh16_raw.c:30925-30976; asm
/// 31:0x0000-0x008b; UNLOCK 10f0:0x0000).
///
/// 1. `10a8:060b(0x1e45c)` → `[0x884a/0x884c]` — the 31055-slot far-pointer
///    table (the dx:ax is stored unconditionally, asm 0x0020-0x0024).
/// 2. `[0x8892/0x8894] = [0x8896/0x8898] = ds:0x884e` — both cache ends
///    start at the sentinel (asm 0x0027-0x0039).
/// 3. `1098:0e39([0x62d2], ss:out)` — stack probe; the four words feed
///    `((w3-w1)*8+0x1f)/0x20*4 * (w2-w0)` (asm 0x004f-0x0074).
/// 4. `09c8(size)` — latch the seek time and seek (asm 0x007d).
pub fn init_0000(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    state.sprite_slots = api.alloc_060b(SLOT_TABLE_BYTES).unwrap_or(Far::NULL);
    let sentinel = Far { off: DG_CACHE_SENTINEL, seg: DGROUP_SEG };
    state.cache_newest = sentinel;
    state.cache_oldest = sentinel;
    let w = api.probe_0e39(state.rects_far);
    let lo = ((w[3].wrapping_sub(w[1]) as i32).wrapping_mul(8).wrapping_add(0x1f) / 0x20)
        .wrapping_mul(4);
    let hi = (w[2].wrapping_sub(w[0])) as i16 as i32;
    latch_time_09c8(api, state, lo.wrapping_mul(hi) as u32);
}

/// `FUN_10f0_008b` — sprite-engine teardown (hh16_raw.c:30977-30996; asm
/// 31:0x008b-0x00c6; UNLOCK 10f0:0x008b): free the image buffer when the
/// far pair is non-zero, then [`release_buf_0992`].
pub fn teardown_008b(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    if (state.image_buf.off | state.image_buf.seg) != 0 {
        api.image_free_0833(state.image_buf);
        state.image_buf = Far::NULL;
    }
    release_buf_0992(api, state);
}

/// `FUN_10f0_0589` — zero the image-buffer window
/// (hh16_raw.c:30997-31014; asm 31:0x0589-0x05ae; UNLOCK 0x0545):
/// `[0x2b4c] = [0x2b48] = 0; [0x2b50] = 0`.
pub fn reset_window_0589(state: &mut DgroupState) {
    state.image_buf_start = 0;
    state.image_buf_size = 0;
    state.free_pending = 0;
}

/// `FUN_10f0_05ae` — unlink a cache record (hh16_raw.c:31015-31084; asm
/// 31:0x05ae-0x07c8; UNLOCK 0x056a).
///
/// Guards run only when `rec->0x44` and the read `prev`/`next` are all
/// non-zero (the three `je 0x07c1` epilogue jumps): the is-oldest/newest
/// consistency fatals, the `next == prev` empty-cache reset through
/// [`reset_window_0589`], and the two window-edge adjustments — then the
/// splice writes at 0x078a (`next->0x44 = prev; prev->0x48 = next;
/// rec->0x44/0x48 = 0; rec->0x4c = -1`). `[0x8892]`/`[0x8896]` are compared
/// but never rewritten (see the correction note).
pub fn unlink_05ae(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    let is_oldest = rec == state.cache_oldest;
    let is_newest = rec == state.cache_newest;
    if far_u32(api, rec.disp(0x44)) == 0 {
        return;
    }
    let prev = Far::from(far_u32(api, rec.disp(0x44)));
    let next = Far::from(far_u32(api, rec.disp(0x48)));
    if prev == Far::NULL || next == Far::NULL {
        return;
    }
    let both_ends = (is_oldest && is_newest) as u16;
    if both_ends != (next == prev) as u16 {
        api.fatal_19ba(dgm(0x2c26), dgm(0x2c42), both_ends);
    }
    if next == prev {
        reset_window_0589(state);
    } else {
        let rec_off = far_u32(api, rec.disp(0x4c));
        if (rec_off == state.image_buf_size) as u16 != is_oldest as u16 {
            api.fatal_19ba(dgm(0x2c52), dgm(0x2c74), is_oldest as u16);
        }
        let stride = rec_stride(&api.far_read(rec, 0x14));
        let size = stride.wrapping_add(rec_off as i32) as u32;
        if (size == state.image_buf_start) as u16 != is_newest as u16 {
            api.fatal_19ba(dgm(0x2c84), dgm(0x2ca6), is_newest as u16);
        }
        if is_oldest {
            let next_off = far_u32(api, next.disp(0x4c));
            if (next_off as i32) < (state.image_buf_size as i32) {
                state.free_pending = 0;
            }
            state.image_buf_size = next_off;
        } else if is_newest {
            if (rec_off as i32) > (state.image_buf_start as i32) {
                state.free_pending = 0;
            }
            let prev_all = api.far_read(prev, 0x14);
            state.image_buf_start =
                rec_stride(&prev_all).wrapping_add(far_u32(api, prev.disp(0x4c)) as i32) as u32;
        }
    }
    set_far_u32(api, next.disp(0x44), u32::from(prev));
    set_far_u32(api, prev.disp(0x48), u32::from(next));
    set_far_u32(api, rec.disp(0x48), 0);
    set_far_u32(api, rec.disp(0x44), 0);
    set_far_u32(api, rec.disp(0x4c), 0xffff_ffff);
}

/// `FUN_10f0_07c8` — free the oldest cache record when the list is
/// non-empty (hh16_raw.c:31085-31103; asm 31:0x07c8-0x080c; UNLOCK
/// 0x0784): the tail sentinel test (`[0x8898] == DS && [0x8896] ==
/// 0x884e`) rejects; with the init law of [`init_0000`] it rejects always
/// (correction note) — ported byte-exact.
pub fn free_oldest_07c8(api: &mut dyn Seg10f0Api, state: &mut DgroupState) -> u8 {
    if state.cache_oldest != Far::NULL
        && !(state.cache_oldest.seg == DGROUP_SEG && state.cache_oldest.off == DG_CACHE_SENTINEL)
    {
        unlink_05ae(api, state, state.cache_oldest);
        return 1;
    }
    0
}

/// `FUN_10f0_080c` — free the newest cache record when the head sentinel
/// test fails (hh16_raw.c:31104-31122; asm 31:0x080c-0x0848; UNLOCK 0x07c8).
pub fn free_newest_080c(api: &mut dyn Seg10f0Api, state: &mut DgroupState) -> u8 {
    if state.cache_newest.seg == DGROUP_SEG && state.cache_newest.off == DG_CACHE_SENTINEL {
        return 0;
    }
    unlink_05ae(api, state, state.cache_newest);
    1
}

/// `FUN_10f0_0848` — the sprite-specific post-unlink hook; the body is the
/// stack-check prologue only (hh16_raw.c:31123-31136; asm 31:0x0848-0x085d;
/// UNLOCK 0x0804). Kept as a named no-op call target.
pub fn noop_0848() {}

/// `FUN_10f0_085d` — dispose a loaded sprite record (hh16_raw.c:31137-31160;
/// asm 31:0x085d-0x08a0; UNLOCK 0x0819): `rec->2 == 1` twice — unlink then
/// the 0848 hook, re-reading the byte between (asm 0x0871/0x0888).
pub fn dispose_if_loaded_085d(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    if far_u8(api, rec.disp(2)) == 1 {
        unlink_05ae(api, state, rec);
    }
    if far_u8(api, rec.disp(2)) == 1 {
        noop_0848();
    }
}

/// `FUN_10f0_08a0` — drain the cache then reset the window
/// (hh16_raw.c:31161-31179; asm 31:0x08a0-0x08c3; UNLOCK 0x085c).
pub fn drain_08a0(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    while free_oldest_07c8(api, state) != 0 {}
    reset_window_0589(state);
}

/// `FUN_10f0_08c3` — seek the image buffer to byte `t`
/// (hh16_raw.c:31180-31224; asm 31:0x08c3-0x0992; UNLOCK 0x087f).
///
/// Backward seeks free oldest records until the window covers `t`
/// (asm 0x08d8-0x08f4). With no buffer the time allocates one via
/// `10a8:03dd` and `[bp+6]` keeps `t`; otherwise unlock → `0e6c(t)` →
/// relock when locked → `0e33` supplies the actual position. `[0x2b3c]`
/// tracks the buffer's position (0 when the buffer is NULL) and `dx:ax`
/// returns it.
pub fn seek_08c3(api: &mut dyn Seg10f0Api, state: &mut DgroupState, mut t: u32) -> u32 {
    if (t as i32) < (state.image_buf_next as i32) {
        loop {
            free_oldest_07c8(api, state);
            if state.free_pending != 0 {
                continue;
            }
            if (state.image_buf_start as i32) > (t as i32) {
                continue;
            }
            break;
        }
    }
    if state.image_buf == Far::NULL {
        state.image_buf = api.alloc_buf_03dd(t).unwrap_or(Far::NULL);
    } else {
        api.image_unlock_0fe6(state.image_buf);
        api.image_seek_0e6c(state.image_buf, t);
        if (state.image_buf_locks as i32) > 0 {
            api.image_lock_0fd1(state.image_buf);
        }
        t = api.image_tell_0e33(state.image_buf);
    }
    state.image_buf_next = if state.image_buf != Far::NULL { t } else { 0 };
    state.image_buf_next
}

/// `FUN_10f0_0992` — destroy the image buffer (hh16_raw.c:31225-31243;
/// asm 31:0x0992-0x09c8; UNLOCK 0x094e).
pub fn release_buf_0992(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    if state.image_buf != Far::NULL {
        api.image_close_0ddd(state.image_buf);
        state.image_buf = Far::NULL;
    }
}

/// `FUN_10f0_09c8` — latch the seek time and seek
/// (hh16_raw.c:31244-31260; asm 31:0x09c8-0x09f0; UNLOCK 0x0984).
pub fn latch_time_09c8(api: &mut dyn Seg10f0Api, state: &mut DgroupState, t: u32) {
    state.image_buf_time = t;
    seek_08c3(api, state, t);
}

/// `FUN_10f0_09f0` — seek without re-latching the time
/// (hh16_raw.c:31261-31275; asm 31:0x09f0-0x0a10; UNLOCK 0x09ac).
pub fn seek_now_09f0(api: &mut dyn Seg10f0Api, state: &mut DgroupState, t: u32) {
    seek_08c3(api, state, t);
}

/// `FUN_10f0_0a10` — seek back to the latched time
/// (hh16_raw.c:31276-31291; asm 31:0x0a10-0x0a51; UNLOCK 0x09cc).
pub fn reseek_0a10(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    seek_08c3(api, state, state.image_buf_time);
}

/// `FUN_10f0_0a51` — carve `n` bytes out of the image-buffer window;
/// returns the window offset or `0xffffffff`
/// (hh16_raw.c:31292-31333; asm 31:0x0a51-0x0b3c; UNLOCK 0x0a0d).
///
/// Sizes over [`WINDOW_MAX_SIZE`] fail immediately. When the window has
/// not reached `n` yet, a [`seek_now_09f0`] that fails to advance the
/// position fails. The free loop clears the window (`[0x2b4c] = 0;
/// [0x2b50] = 1`) and then frees oldest/newest per the three signed
/// compares at 0x0aa9-0x0ad8 until `start + n <= size`; the success path
/// bumps `start` and fatals through `1050:19ba` when it passes `next`
/// (asm 0x0b1d, msg `gImageBufNext > gImageBufSize`).
pub fn window_alloc_0a51(api: &mut dyn Seg10f0Api, state: &mut DgroupState, n: u32) -> u32 {
    while (state.image_buf_next as i32) < (n as i32) {
        if n > WINDOW_MAX_SIZE {
            return 0xffff_ffff;
        }
        let saved = state.image_buf_next;
        seek_now_09f0(api, state, n);
        if (state.image_buf_next as i32) <= (saved as i32) {
            return 0xffff_ffff;
        }
    }
    loop {
        let done = if state.free_pending == 0 {
            (state.image_buf_start.wrapping_add(n) as i32) <= (state.image_buf_next as i32)
        } else {
            if (state.image_buf_start.wrapping_add(n) as i32) > (state.image_buf_size as i32) {
                if (state.image_buf_start.wrapping_add(n) as i32)
                    <= (state.image_buf_next as i32)
                    || n > state.image_buf_size
                {
                    free_oldest_07c8(api, state);
                } else {
                    free_newest_080c(api, state);
                }
                false
            } else {
                true
            }
        };
        if done {
            let res = state.image_buf_start;
            state.image_buf_start = state.image_buf_start.wrapping_add(n);
            if (state.image_buf_next as i32) < (state.image_buf_start as i32) {
                api.fatal_19ba(dgm(0x2cb6), dgm(0x2cd4), 0);
            }
            return res;
        }
        if state.free_pending == 0 {
            state.image_buf_start = 0;
            state.free_pending = 1;
        }
    }
}

/// `FUN_10f0_0b3c` — link a record into the cache list at the sentinel
/// end (hh16_raw.c:31334-31356; asm 31:0x0b3c-0x0b95; UNLOCK 0x0af8).
///
/// ASM LAW (correction note): reads the current `[0x8892]` as `old` but
/// never writes it back; the four stores are `old->0x48 = rec`,
/// `ds:0x884e->0x44 = rec`, `rec->0x44 = old`, `rec->0x48 = ds:0x884e`.
pub fn cache_link_0b3c(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    let old = state.cache_newest;
    let sentinel = Far { off: DG_CACHE_SENTINEL, seg: DGROUP_SEG };
    set_far_u32(api, old.disp(0x48), u32::from(rec));
    set_far_u32(api, sentinel.disp(0x44), u32::from(rec));
    set_far_u32(api, rec.disp(0x44), u32::from(old));
    set_far_u32(api, rec.disp(0x48), u32::from(sentinel));
}

/// `FUN_10f0_0b95` — take one image-buffer lock
/// (hh16_raw.c:31357-31375; asm 31:0x0b95-0x0bcf; UNLOCK 0x0b51).
pub fn lock_buf_0b95(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    if state.image_buf != Far::NULL && state.image_buf_locks == 0 {
        api.image_lock_0fd1(state.image_buf);
    }
    state.image_buf_locks = state.image_buf_locks.wrapping_add(1);
}

/// `FUN_10f0_0bcf` — drop one image-buffer lock; on the 0→1 transition
/// seek back to the latched time (hh16_raw.c:31376-31397; asm
/// 31:0x0bcf-0x0d55; UNLOCK 0x0b8b).
pub fn unlock_buf_0bcf(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    state.image_buf_locks = state.image_buf_locks.wrapping_sub(1);
    if state.image_buf != Far::NULL && state.image_buf_locks == 0 {
        api.image_unlock_0fe6(state.image_buf);
    }
    if state.image_buf_locks == 0 {
        reseek_0a10(api, state);
    }
}

/// `FUN_10f0_0d55` — Windows ImageToRegion for a record
/// (hh16_raw.c:31398-31424; asm 31:0x0d55-0x0dda; UNLOCK 0x0d11).
///
/// Skipped when `rec->8` (the cached region) is non-zero. Rect = the
/// 8-byte local `{0, 0, rec->0xc, rec->0x10}` (asm 0x0d74-0x0d8b). Ids
/// `<= 0x752f` fatal (`ImageToRegion called on Windows for loaded
/// sprite`, asm 0x0d98 — the compare is `jg` past the fatal). The
/// `10d0:103d` result lands in `rec->8`.
pub fn image_region_0d55(api: &mut dyn Seg10f0Api, rec: Far, rgn: Far) {
    if far_u32(api, rec.disp(8)) == 0 {
        let id = far_u16(api, rec);
        if (id as i16) <= 0x752f {
            api.fatal_19ba(dgm(0x2ce5), dgm(0x2d17), u32::from(id) as u16);
        }
        let w = far_u16(api, rec.disp(0x10));
        let h = far_u16(api, rec.disp(0xc));
        let handle = api.image_region_103d(rgn, [0, 0, h, w], id);
        set_far_u32(api, rec.disp(8), u32::from(handle));
    }
}

/// `FUN_10f0_0dda` — build the Mac scan-span region record for a sprite
/// slice and hand it to [`image_region_0d55`]
/// (hh16_raw.c:31425-31498; asm 31:0x0dda-0x0ed7; UNLOCK 0x0d96).
///
/// Args `(rec, img: far, size: dword, data: far)`. `hdr = *(img)` (far
/// deref). `base = img + 0xc` when `hdr->0xa == 0`, else `img +
/// hdr->0x1c` (16-bit offset add, no carry). `pos = 0e33(img) - 0xc` or
/// `hdr->0x20` (dword). start = `base` fold-added with `pos.lo`; the
/// `data` far is fold-added with `size.lo` for the end pointer; the
/// 0x18-byte region record laid out per asm 0x0eb0 (`+8` base, `+0xc`
/// start, `+0x10` data, `+0x14` end, `+0x18 (i8)hdr->0xb`, `+0x1c
/// hdr->4`, `+0x1e rec->0x50`; the leading 8 bytes are stack residue the
/// callee owns) goes to `10b0:103e`, then `0d55(rec, data)`.
pub fn load_region_0dda(api: &mut dyn Seg10f0Api, rec: Far, img: Far, size: u32, data: Far) {
    let hdr = Far::from(far_u32(api, img));
    let base = if far_u8(api, hdr.disp(0xa)) == 0 {
        img.disp(0xc)
    } else {
        img.disp(far_u16(api, hdr.disp(0x1c)))
    };
    let pos = if far_u8(api, hdr.disp(0xa)) == 0 {
        api.image_tell_0e33(img).wrapping_sub(0xc)
    } else {
        far_u32(api, hdr.disp(0x20))
    };
    let start = base.fold_add(pos as u16);
    let end = data.fold_add(size as u16);
    let rec18 = RegionRec {
        base,
        start,
        data,
        end,
        kind: far_u8(api, hdr.disp(0xb)) as i8,
        w: far_u16(api, hdr.disp(4)),
        id: far_u16(api, rec.disp(0x50)),
    };
    api.region_build_103e(rec18);
    image_region_0d55(api, rec, data);
}

/// The 0x1e-byte region-builder record [`load_region_0dda`] lays out at
/// ss:bp-0x22 (fields at +8/+0xc/+0x10/+0x14/+0x18/+0x1c/+0x1e per asm
/// 0x0e1c-0x0ead; the leading 8 bytes are uninitialized stack the callee
/// owns and are not modeled).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct RegionRec {
    /// +0x08 — the image-data base far (`img + 0xc` / `img + hdr->0x1c`).
    pub base: Far,
    /// +0x0c — start = base fold-added with the position low word.
    pub start: Far,
    /// +0x10 — the caller's data far, unmodified.
    pub data: Far,
    /// +0x14 — end = data fold-added with `size.lo`.
    pub end: Far,
    /// +0x18 — `(i8)hdr->0xb` sign-extended.
    pub kind: i8,
    /// +0x1c — `hdr->4`.
    pub w: u16,
    /// +0x1e — `rec->0x50`.
    pub id: u16,
}

/// `FUN_10f0_0ed7` — begin a streamable op and load the region for a
/// record's cached image (hh16_raw.c:31499-31521; asm 31:0x0ed7-0x0f44;
/// UNLOCK 0x0e93): `1038:022a(rec->0x40)` then
/// `0dda(rec, rec->0x40, (i16)rec->0x50 * (i16)hdr->4, ptr)` where
/// `hdr = *(rec->0x40)`.
pub fn load_region_0ed7(api: &mut dyn Seg10f0Api, rec: Far, data: Far) {
    let img = Far::from(far_u32(api, rec.disp(0x40)));
    api.stream_begin_022a(img);
    let hdr = Far::from(far_u32(api, img));
    let size = (far_u16(api, rec.disp(0x50)) as i16 as i32)
        .wrapping_mul(far_u16(api, hdr.disp(4)) as i16 as i32);
    load_region_0dda(api, rec, img, size as u32, data);
}

/// `FUN_10f0_0f44` — GetSpriteImage: resolve a record's image bytes into
/// a fresh locked buffer, returning the pointer (the binary writes it
/// through the `out_ptr` stack slot; here it is the first return value,
/// with the allocated buffer second)
/// (hh16_raw.c:31522-31632; asm 31:0x0f44-0x110d; UNLOCK 0x0f00).
///
/// * size = `(i16)rec->0x50 * rec->0xc` (asm 0x0f62-0x0f6f).
/// * `outBuf != 0` → `10a8:03dd(size)`; non-null is locked
///   (`1120:0fd1`, asm 0x0f9c). `11df` passes the literal `(1,0)` dword
///   (asm 0x11f1), `2133` passes `(0,0)` — modeled by `want_buf`.
/// * `outPtr != 0` → [`lock_buf_0b95`] (modeled by `want_ptr`).
/// * Image-backed (`rec->0x40 != 0 && rec->0x53 & 1`): ptr = `*(rec->0x40)`.
/// * Cache-linked (`rec->0x44 != 0`): `rec->0x4c == -1` fatals
///   (`sprite data inconsistent`); ptr = `[0x2b38]` fold-added with
///   `rec->0x4c`.
/// * Otherwise (source present): `ptr = 0a51(size)` → `rec->0x4c/0x4e`;
///   when not `-1`: [`cache_link_0b3c`], rebuild ptr, and
///   [`load_region_0ed7`] — the decomp's two-argument `0b3c` call is
///   stack residue (correction note).
/// * ptr && buf → `1120:103c(ptr → buf, size)`, unlock, ptr = 0.
pub fn get_sprite_0f44(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    rec: Far,
    want_ptr: bool,
    want_buf: bool,
) -> (Far, Far) {
    let size = (far_u16(api, rec.disp(0x50)) as i16 as i32)
        .wrapping_mul(far_u32(api, rec.disp(0xc)) as i32) as u32;
    let mut buf = Far::NULL;
    if want_buf {
        buf = api.alloc_buf_03dd(size).unwrap_or(Far::NULL);
        if buf != Far::NULL {
            api.image_lock_0fd1(buf);
        }
    }
    if want_ptr {
        lock_buf_0b95(api, state);
    }
    let mut ptr;
    if far_u32(api, rec.disp(0x40)) != 0 && (far_u8(api, rec.disp(0x53)) & 1) != 0 {
        ptr = Far::from(far_u32(api, Far::from(far_u32(api, rec.disp(0x40)))));
    } else if far_u32(api, rec.disp(0x44)) != 0 {
        if far_u32(api, rec.disp(0x4c)) == 0xffff_ffff {
            api.fatal_19ba(dgm(0x2d3d), dgm(0x2d56), 0);
        }
        let bufobj = state.image_buf;
        ptr = bufobj.fold_add(far_u32(api, rec.disp(0x4c)) as u16);
    } else {
        ptr = Far::NULL;
        if far_u32(api, rec.disp(0x40)) != 0 {
            let off = window_alloc_0a51(api, state, size);
            set_far_u32(api, rec.disp(0x4c), off);
            if off != 0xffff_ffff {
                cache_link_0b3c(api, state, rec);
                let bufobj = state.image_buf;
                ptr = bufobj.fold_add(off as u16);
                load_region_0ed7(api, rec, ptr);
            }
        }
    }
    if ptr != Far::NULL && want_buf && buf != Far::NULL {
        api.image_copy_103c(ptr, buf, size);
        api.image_unlock_0fe6(buf);
        ptr = Far::NULL;
    }
    (ptr, buf)
}

/// `FUN_10f0_110d` — the image-buffer scope unlock thunk: `0bcf` after the
/// prologue (hh16_raw.c:31633-31647; asm 31:0x110d-0x1126; UNLOCK 0x10c9).
/// Callers push a dead 4-byte arg (asm 0x125c `push [bp+0xc]; push
/// [bp+0xa]` then `add sp,4`) the body never reads.
pub fn unlock_scope_110d(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    unlock_buf_0bcf(api, state);
}

/// `FUN_10f0_1126` — paint a slot's sprite into a rect
/// (hh16_raw.c:31648-31675; asm 31:0x1126-0x11df; UNLOCK 0x10e2).
///
/// Args `(a: far, rec: far, rect: far, src: far, update: byte)`.
/// `slot = *rect` with `off -= rec->0x14; seg -= rec->0x16`
/// (asm 0x1143-0x1154 — the two words are subtracted independently).
/// Then `1090:0000(a)`, `2282(rec)`; when the slot and its `[0]` are
/// non-zero: `1098:1bb9(slot, rec+0x40)`, `1098:1c62(slot, 1)` when
/// `update`, `1128:0060(slot)`; always `1090:003a(batch)`.
pub fn paint_slot_1126(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    a: Far,
    rec: Far,
    rect: Far,
    src: Far,
    update: u8,
) {
    let mut slot = Far::from(far_u32(api, rect));
    slot.off = slot.off.wrapping_sub(far_u16(api, rec.disp(0x14)));
    slot.seg = slot.seg.wrapping_sub(far_u16(api, rec.disp(0x16)));
    let batch = api.batch_begin_0000(a);
    let cur = paint_slot_lookup_2282(api, state, rec);
    if cur != Far::NULL && far_u32(api, cur) != 0 {
        api.layer_bind_1bb9(cur, src);
        if update != 0 {
            api.layer_flag_1c62(cur, 1);
        }
        api.cursor_show_0060(cur);
    }
    api.batch_end_003a(batch);
}

/// `FUN_10f0_11df` — load a sprite image and paint it through the layer
/// slot (hh16_raw.c:31676-31756; asm 31:0x11df-0x1270; UNLOCK 0x119b).
///
/// Args `(a: far, rec: far, c: u32, d: far)` — the 12aa call pushes
/// `(d.lo, d.hi, c, ss, &rect, rec, a)` so `[bp+0x12]` is C's low word
/// and the `test byte [bp+0x12],1` flag test reads C's bit 0.
/// `0f44(rec, outPtr=ss:bp-6, outBuf=(1,0))` — the literal non-null
/// outBuf forces allocate+lock without a copy (asm 0x11f1 `push 1; push
/// 0`). On `img != 0` the `1098:2358` 0x18-byte frame is
/// `(a, img, rec->0x50, flag, rec+0x10 word, rec+0xc word, c, d)` with
/// `flag = (rec->0x53 & 4) != 0 && (c & 1) == 0` (asm 0x122c-0x1240).
/// Tail: [`unlock_scope_110d`] (dead rec arg pushed, asm 0x125c).
pub fn load_into_11df(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    a: Far,
    rec: Far,
    c: u32,
    d: Far,
) {
    let (img, _buf) = get_sprite_0f44(api, state, rec, true, true);
    if img != Far::NULL {
        let flag = ((far_u8(api, rec.disp(0x53)) & 4) != 0 && (c & 1) == 0) as u16;
        let x = far_u16(api, rec.disp(0xc));
        let y = far_u16(api, rec.disp(0x10));
        let w = far_u16(api, rec.disp(0x50));
        api.layer_paint_2358(a, img, w, flag, y, x, c, d);
    }
    unlock_scope_110d(api, state);
}

/// `FUN_10f0_1270` — the END_DISPOSE draw: [`paint_slot_1126`] with
/// `src = rec + 0x40` and `update = 1` (hh16_raw.c:31757-31773; asm
/// 31:0x1270-0x12aa; UNLOCK 0x122c: the `add ax,0x40` at 0x1286).
pub fn dispose_draw_1270(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    a: Far,
    rec: Far,
    rect: Far,
) {
    paint_slot_1126(api, state, a, rec, rect, rec.disp(0x40), 1);
}

/// Read an 8-byte rect (`[u16;4]`, LE) through far memory.
fn read_rect(api: &mut dyn Seg10f0Api, src: Far) -> [u16; 4] {
    let b = api.far_read(src, 8);
    [
        u16::from_le_bytes([b[0], b[1]]),
        u16::from_le_bytes([b[2], b[3]]),
        u16::from_le_bytes([b[4], b[5]]),
        u16::from_le_bytes([b[6], b[7]]),
    ]
}

/// `FUN_10f0_12aa` — the sprite-op apply
/// (hh16_raw.c:31774-31895; asm 31:0x12aa-0x14fb; UNLOCK 0x1266).
///
/// Args `(a: far, rec: far, b: far, op: word, c: dword, d: far)`.
/// `op == 3` returns immediately (asm 0x12bc). `dirty = rec->2 != 1`
/// (asm 0x12c4). Rect local (ss:bp-0x18): when `rec->0x1a != 0` →
/// `d ∩ b` (1118:0de0) when `d != 0`, else copy `b` (`1000:480f`, cx=8)
/// when `b != 0`; when `rec->0x1a == 0` → copy `d` when set. When neither
/// source exists the handle local is nulled (asm 0x133c) and nothing
/// runs. rect && dirty → [`Seg10f0Api::batch_begin_0000`] +
/// [`Seg10f0Api::layer_damage_170a`]. The `rec->2` switch: 1 → copy `b`
/// into the ignored ss:bp-0xa local (asm 0x1381) +
/// [`load_into_11df`]; 2 → [`op_state_rect_438f`] +
/// [`Seg10f0Api::gport_save_486b`] + [`Seg10f0Api::gport_restore_49b5`];
/// 3 → [`op_state_rect_42f3`] + [`dispose_draw_1270`]. Tail (rect &&
/// dirty): [`Seg10f0Api::layer_flush_1744`] + [`Seg10f0Api::batch_end_003a`].
/// The `ss:` local addresses appear in the host call log as `dgm(0)`
/// markers (they never escape the body).
pub fn op_apply_12aa(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    a: Far,
    rec: Far,
    b: Far,
    op: u16,
    c: u32,
    d: Far,
) {
    if op == 3 {
        return;
    }
    let dirty = far_u8(api, rec.disp(2)) != 1;
    let mut rect: Option<[u16; 4]> = None;
    if far_u16(api, rec.disp(0x1a)) != 0 {
        if d != Far::NULL {
            rect = Some(api.rect_intersect_0de0(d, b).0);
        } else if b != Far::NULL {
            api.far_copy_480f(dgm(0), b, 8); // ss:bp-0x18 ← b
            rect = Some(read_rect(api, b));
        }
    } else if d != Far::NULL {
        api.far_copy_480f(dgm(0), d, 8); // ss:bp-0x18 ← d
        rect = Some(read_rect(api, d));
    }
    let mut batch = Far::NULL;
    let mut damage = Far::NULL;
    if let Some(r) = rect {
        if dirty {
            batch = api.batch_begin_0000(a);
            damage = api.layer_damage_170a(r);
        }
    }
    match far_u8(api, rec.disp(2)) {
        1 => {
            api.far_copy_480f(dgm(0), b, 8); // ss:bp-0xa ← b (arg 11df ignores)
            load_into_11df(api, state, a, rec, c, d);
        }
        2 => {
            let h = Far::from((u32::from(far_u16(api, b.disp(2))) << 16)
                | u32::from(far_u16(api, b)));
            let save = op_state_rect_438f(api, rec, h);
            api.gport_save_486b(Far::from(far_u32(api, rec.disp(0x40))), save);
            api.gport_restore_49b5(
                Far::from(far_u32(api, rec.disp(0x40))),
                b,
                rect.unwrap_or([0; 4]),
                a,
            );
        }
        3 => {
            let h = Far::from((u32::from(far_u16(api, b.disp(2))) << 16)
                | u32::from(far_u16(api, b)));
            let out = op_state_rect_42f3(api, rec, h);
            let rect_far = Far {
                off: out[0],
                seg: out[1],
            };
            dispose_draw_1270(api, state, a, rec, rect_far);
        }
        _ => {}
    }
    if let Some(_) = rect {
        if dirty {
            api.layer_flush_1744(damage);
            api.batch_end_003a(batch);
        }
    }
}

/// `FUN_10f0_14fb` — DrawSprite: load, blit, op-apply under the EH frame
/// (hh16_raw.c:31896-31935; asm 31:0x14fb-0x15fc; UNLOCK 0x14b7).
///
/// Args `(rec: far, src: dword, dims: dword, x: i16, y: i16, op: word,
/// c: dword, d: dword)`. `rec == 0` → `1050:1ac5("…")` (asm 0x15e9) and
/// return. Otherwise: [`proxy_init_2bb0`] on a local, `1000:4a6b` EH
/// push, [`Seg10f0Api::eh_test_00d0`] — when no exception: load via
/// [`proxy_load_2be1`]; dims match `rec->0x10/0xc` (signed dwords) →
/// the landed `3e52` dest build, else `1118:0c32` with
/// `delta = src fold+ x/y`; then [`op_apply_12aa`]. Tail: EH pop +
/// [`dispose_2d55`].
pub fn draw_sprite_14fb(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    rec: Far,
    src: u32,
    dims: u32,
    x: i16,
    y: i16,
    op: u16,
    c: u32,
    d: u32,
) {
    if rec == Far::NULL {
        api.warn_1ac5(dgm(0x2d65));
        return;
    }
    let mut proxy = ProxyObj::default();
    proxy_init_2bb0(api, &mut proxy);
    let frame = dgm(0); // ss:bp-0x36 EH frame local
    api.eh_push_4a6b(frame);
    if api.eh_test_00d0(frame) == 0 {
        let rec2 = proxy_load_2be1(api, state, &mut proxy, rec, src);
        let rd = api.far_read(rec, 0x14);
        let rw = |o: usize| u32::from_le_bytes([rd[o], rd[o + 1], rd[o + 2], rd[o + 3]]);
        if (x as i32) == rw(0x10) as i32 && (y as i32) == rw(0x0c) as i32 {
            crate::framebuf_marks_3e52(api, rec2, src);
        } else {
            let base = Far::from(src);
            let delta = base.fold_add(x as u16).fold_add(0);
            let _ = y;
            api.blit_scaled_0c32(base, delta);
        }
        op_apply_12aa(api, state, a_of(proxy), rec2, b_of(proxy), op, c, Far::from(d));
    }
    api.eh_pop_0105(frame);
    dispose_2d55(api, state, proxy_self(&proxy));
}

// __PART3D__




