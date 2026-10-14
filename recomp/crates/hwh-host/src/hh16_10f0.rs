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

    /// `FUN_10a0_03ab(id: word) -> dx:ax` — load resource id
    /// ([`load_image_1c55`] asm 0x1c72; both words are stored, asm
    /// 0x1c7a/0x1c7d).
    fn res_load_03ab(&mut self, id: u16) -> Far;
    /// `FUN_1000_415e(size: word) -> dx:ax` — far alloc with the
    /// out-of-memory retry loop (hh16_raw.c:4732; the record ctors
    /// [`make_sprite1_2702`]/[`make_sprite2_2745`]/[`make_sprite3_2788`]
    /// use 0x54/0x44/0x46 bytes, asm 0x2714/0x2757/0x279a).
    fn mem_alloc_415e(&mut self, size: u16) -> Option<Far>;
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
    /// `FUN_10f0_3e52` — the LANDED blit-dest builder (PROGRESS row 43:
    /// `dest = viewobj_xy + cache[0x14]/[0x16]`, dims = sprite dims or the
    /// subrect 0x18/0x1a; hh16_raw.c:33543-33575). The ported callers
    /// `14fb`/`2282`/`66f0` receive the 8-byte dest rect it writes.
    fn blit_dest_3e52(&mut self, rec: Far, pos: Far) -> [u16; 4];
    /// `FUN_10f0_1ca9` — the LANDED LoadSpritePtr parser (PROGRESS row 45:
    /// Im08 header → cache; hh16_raw.c:32133-32466). The ported caller
    /// [`load_gate_202a`] invokes it inside the EH frame.
    fn load_header_1ca9(&mut self, rec: Far);
    /// `FUN_1080_06b7` — GPort draw with a by-value tail
    /// ([`gport_release_44c1`] asm 0x44dd-0x450c): frame low→high =
    /// `id` (rec->[0]), `h` (dword rec->0x24/0x26), then the two 8-byte
    /// `4831` copies — `[bp+0xa]` block first (`a`,`b`), then the
    /// `[bp+0x12]` block (`c`,`d`) — then the pre-pushed `[bp+0x1a]`
    /// dword (`e`).
    fn gport_draw_06b7(&mut self, id: u16, h: u32, a: u32, b: u32, c: u32, d: u32, e: u32);
    /// `FUN_1060_486b(h: far, rect: far)` — GPort save bits
    /// ([`op_button_state_12aa`] asm 0x13f3); the rect is the 16-byte
    /// long-rect [`op_state_rect_438f`] builds.
    fn gport_save_486b(&mut self, h: Far, rect: [i32; 4]);
    /// `FUN_1060_49b5(h: far, b: far, rect: far, a: far)` — GPort restore
    /// into region (asm 0x1417, 0x10 frame); `rect` = the 8-byte local.
    fn gport_restore_49b5(&mut self, h: Far, b: Far, rect: [u16; 4], a: Far);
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

/// The 7-byte cache-proxy record the binary keeps in the caller's frame:
/// `{dword rec @+0, word mode @+4, byte saved52 @+6}`
/// ([`proxy_init_2bb0`] / [`cache_copy_2cdb`] / [`dispose_2d55`]).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct ProxyObj {
    /// +0 — the bound sprite record.
    pub rec: Far,
    /// +4 — the clip mode (`0x100` = none; `image_mode_1010` otherwise).
    pub mode: u16,
    /// +6 — the saved `rec->0x52` byte.
    pub saved52: u8,
}

/// `FUN_10f0_14fb` — DrawSprite: load, blit, op-apply under the EH frame
/// (hh16_raw.c:31896-31935; asm 31:0x14fb-0x15fc; UNLOCK 0x14b7).
///
/// Args `(rec: far, pos: dword, dims: dword, scope: word, op: word,
/// c: dword, d: dword)` — `pos` is the (x,y) word pair, `dims` the
/// (w,h) word pair, `scope` the word pair handed to `12aa` as its `a`
/// dword. `rec == 0` → `1050:1ac5` (asm 0x15e9) + return. Otherwise:
/// [`proxy_init_2bb0`], `1000:4a6b` EH push, `1038:00d0` (the `push ax`
/// flag word is garbage the callee ignores, asm 0x152d) — when clear:
/// [`proxy_load_2be1`]; sign-extended `dims.lo == rec->0x10` &&
/// `dims.hi == rec->0xc` (asm 0x1554-0x1570 — the compare crosses the
/// pairs) → the landed `FUN_10f0_3e52(rec, pos, &dest)`; else
/// `1118:0c32(base=far(pos.lo,pos.hi), delta=far(pos.lo+w, pos.hi+h))`
/// (asm 0x1572-0x1590). Then [`op_apply_12aa`] with
/// `(scope-pair, rec2, &dest, op, c, d)`. Tail: `1038:0105` EH pop +
/// [`dispose_2d55`].
pub fn draw_sprite_14fb(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    rec: Far,
    pos: u32,
    dims: u32,
    scope: u32,
    op: u16,
    c: u32,
    d: u32,
) {
    if rec == Far::NULL {
        api.warn_1ac5(dgm(0x2d65));
        return;
    }
    let mut proxy = ProxyObj::default();
    proxy_init_2bb0(&mut proxy);
    let frame = dgm(0); // ss:bp-0x36 EH frame local
    api.eh_push_4a6b(frame);
    if api.eh_test_00d0(frame) == 0 {
        let rec2 = proxy_load_2be1(api, state, &mut proxy, rec, 0);
        let rd = api.far_read(rec, 0x14);
        let rdw = |o: usize| u32::from_le_bytes([rd[o], rd[o + 1], rd[o + 2], rd[o + 3]]);
        let base = Far::from(pos);
        if (dims as u16) as i16 as i32 == rdw(0x10) as i32
            && (dims >> 16) as u16 as i16 as i32 == rdw(0x0c) as i32
        {
            // dest rect → the ss:bp-0x12 local (12aa's `b`)
            api.blit_dest_3e52(rec2, base);
        } else {
            let delta = base.fold_add(dims as u16).fold_add((dims >> 16) as u16);
            api.blit_scaled_0c32(base, delta); // dest rect → the same local
        }
        op_apply_12aa(
            api,
            state,
            Far::from(u32::from(scope)),
            rec2,
            dgm(0), // ss:bp-0x12 dest rect local
            op,
            c,
            Far::from(d),
        );
    }
    api.eh_pop_0105(frame);
    dispose_2d55(api, state, &proxy);
}

/// `FUN_10f0_15fc` — DrawSprite variant: dims read from the record
/// (hh16_raw.c:31936-31953; asm 31:0x15fc-0x1651; UNLOCK 0x15b8).
///
/// Args `(rec: far, pos: dword, scope: word, op: word, c: dword,
/// d: dword)`; loads `rec->0xc / rec->0x10` into the dims dword
/// (asm 0x160e-0x161f) and forwards to [`draw_sprite_14fb`] with
/// `dims = {rec->0xc, rec->0x10}`, `scope-pair = (w_e, w_10)`,
/// `c = 0`, `d = (w_12 | c<<16)` (the 0x1a-byte frame, asm 0x1622-0x1643).
pub fn draw_sprite_rec_dims_15fc(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    rec: Far,
    pos: u32,
    scope_lo: u16,
    scope_hi: u16,
    op: u16,
    d: u32,
) {
    let dims = (u32::from(far_u16(api, rec.disp(0x10))) << 16) | u32::from(far_u16(api, rec.disp(0xc)));
    draw_sprite_14fb(
        api,
        state,
        rec,
        pos,
        dims,
        u32::from(scope_lo) | (u32::from(scope_hi) << 16),
        op,
        0,
        d,
    );
}

/// `FUN_10f0_1688` — DrawSprite wrapper: `c = 0` and `d = 0`
/// (hh16_raw.c:31997-32038; asm 31:0x1688-0x182d; UNLOCK 0x1644: the
/// `push 0` at 0x1699 and the 0x10-byte frame).
pub fn draw_sprite_1688(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    rec: Far,
    pos: u32,
    scope_lo: u16,
    scope_hi: u16,
    op: u16,
) {
    draw_sprite_rec_dims_15fc(api, state, rec, pos, scope_lo, scope_hi, op, 0);
}

/// `FUN_10f0_182d` — the sprite dispose dispatcher
/// (hh16_raw.c:32039-32091; asm 31:0x182d-0x18f4; UNLOCK 0x17e9).
///
/// `(rec->0x53 & 8) && (rec->0x53 & 0x10) && rec->0x52 == 0` →
/// [`auto_advance_368b`]`(rec, 0)`. When `rec->3 == 0`: mode =
/// `rec->0x53 >> 5`, overridden by `[0x2b54]` when it equals 4
/// (asm 0x32059/0x3206b `0x2b54` reads); mode 2 →
/// [`dispose_stage_35b3`]; mode 3 → same only when the `&8`/`&0x10`/`0x52`
/// guards hold (asm 0x32085-0x32085 fall-through).
pub fn dispose_dispatch_182d(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    let f53 = far_u8(api, rec.disp(0x53));
    if (f53 & 8) != 0 && (f53 & 0x10) != 0 && far_u8(api, rec.disp(0x52)) == 0 {
        auto_advance_368b(api, state, rec, 0);
    }
    if far_u8(api, rec.disp(3)) == 0 {
        let raw = f53 >> 5;
        let mode = if raw == 4 { state.cache_mode } else { raw };
        if mode == 2 {
            dispose_stage_35b3(api, rec);
        } else if mode == 3 {
            let f53b = far_u8(api, rec.disp(0x53));
            if (f53b & 8) != 0 && (f53b & 0x10) != 0 && far_u8(api, rec.disp(0x52)) == 0 {
                dispose_stage_35b3(api, rec);
            }
        }
    }
}

/// `FUN_10f0_18f4` — dispose when loaded (hh16_raw.c:32092-32110; asm
/// 31:0x18f4-0x1c55; UNLOCK 0x18b0): `rec->2 == 1` → [`dispose_dispatch_182d`].
pub fn dispose_loaded_18f4(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    if far_u8(api, rec.disp(2)) == 1 {
        dispose_dispatch_182d(api, state, rec);
    }
}

/// `FUN_10f0_1c55` — load a sprite resource id (hh16_raw.c:32111-32132;
/// asm 31:0x1c55-0x1ca9; UNLOCK 0x1c11): ids `<= 0x752f` (signed) go to
/// `10a0:03ab`; larger fatal (`Attempt to load sprite image id exceeding
/// kLastLoadedSpriteID`, flag = id) and return NULL.
pub fn load_image_1c55(api: &mut dyn Seg10f0Api, id: u16) -> Far {
    if (id as i16) <= 0x752f {
        api.res_load_03ab(id)
    } else {
        api.fatal_19ba(dgm(0x2d7c), dgm(0x2dba), id);
        Far::NULL
    }
}

/// `FUN_10f0_202a` — the sprite load gate (hh16_raw.c:32467-32541; asm
/// 31:0x202a-0x2133; UNLOCK 0x1fe6). Returns the "loaded" byte.
///
/// `*(word*)rec == 1` → 1. `rec->2 != 1` → 1. `rec->0x40 != 0 ||
/// rec->0x44 != 0` → 1. Otherwise: save `rec->0x52`, set it to 1, EH
/// push/test — clear → [`load_header_1ca9`]`(rec)` (landed) — EH pop,
/// stamp `rec->0x28/0x2a = 1110:18e5()`, restore `0x52`, `1038:0131`,
/// return `rec->0x40 != 0`.
pub fn load_gate_202a(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) -> u8 {
    if far_u16(api, rec) == 1 {
        return 1;
    }
    if far_u8(api, rec.disp(2)) != 1 {
        return 1;
    }
    if far_u32(api, rec.disp(0x40)) != 0 || far_u32(api, rec.disp(0x44)) != 0 {
        return 1;
    }
    let saved = far_u8(api, rec.disp(0x52));
    set_far_u8(api, rec.disp(0x52), 1);
    let frame = dgm(0); // ss:bp-0x2e EH local
    api.eh_push_4a6b(frame);
    if api.eh_test_00d0(frame) == 0 {
        api.load_header_1ca9(rec);
    }
    api.eh_pop_0105(frame);
    let t = api.tick_18e5();
    set_far_u32(api, rec.disp(0x28), t);
    set_far_u8(api, rec.disp(0x52), saved);
    api.eh_end_0131(frame);
    (far_u32(api, rec.disp(0x40)) != 0) as u8
}

/// The wave-binding local of [`paint_slot_lookup_2282`]:
/// `{dword snd @+0, byte mode @+4}` — what `2133` stores and `2232`
/// consumes (`wav->4 = snd->3` is the saved mode byte).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct WaveBinding {
    /// +0 — the bound sound record.
    pub snd: Far,
    /// +4 — the saved `snd->3` mode byte.
    pub mode: u8,
}

/// `FUN_10f0_2133` — qwaveAddCallback: bind a sound record to a sprite
/// record (hh16_raw.c:32542-32657; asm 31:0x2133-0x2232; UNLOCK 0x20ef).
///
/// `*wav = snd; wav->4 = snd->3; snd->3 = 1`. When `snd->8 == 0 &&
/// snd->2 == 1`: proxy init + EH frame; clear test → [`proxy_load_2be1`],
/// [`get_sprite_0f44`]`(rec2, want_ptr, want_buf=false)` (asm 0x21bb
/// pushes the `(0,0)` outBuf), [`image_region_0d55`]`(rec2, ptr)` on a
/// non-null pointer, [`unlock_scope_110d`] (dead arg), EH pop, then
/// [`dispose_2d55`]. Returns `snd->8` (the dword at asm 0x2216).
pub fn wave_bind_2133(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    wav: &mut WaveBinding,
    snd: Far,
) -> Far {
    wav.snd = snd;
    wav.mode = far_u8(api, snd.disp(3));
    set_far_u8(api, snd.disp(3), 1);
    if far_u32(api, snd.disp(8)) == 0 && far_u8(api, snd.disp(2)) == 1 {
        let mut proxy = ProxyObj::default();
        proxy_init_2bb0(&mut proxy);
        let frame = dgm(0); // ss:bp-0x32
        api.eh_push_4a6b(frame);
        if api.eh_test_00d0(frame) == 0 {
            let rec2 = proxy_load_2be1(api, state, &mut proxy, snd, 0);
            let (ptr, _buf) = get_sprite_0f44(api, state, rec2, true, false);
            if ptr != Far::NULL {
                image_region_0d55(api, rec2, ptr);
            }
            unlock_scope_110d(api, state);
        }
        api.eh_pop_0105(frame);
        dispose_2d55(api, state, &proxy);
    }
    Far::from(far_u32(api, snd.disp(8)))
}

/// `FUN_10f0_2232` — re-dispose a held record (hh16_raw.c:32658-32681;
/// asm 31:0x2232-0x2282; UNLOCK 0x21ee): `rec = *holder`; when set:
/// `holder->4 != 2 → rec->3 = holder->4`; then [`dispose_loaded_18f4`].
/// The caller's holder is the [`WaveBinding`] local.
pub fn redispose_2232(api: &mut dyn Seg10f0Api, state: &mut DgroupState, binding: &WaveBinding) {
    if binding.snd != Far::NULL {
        if binding.mode != 2 {
            set_far_u8(api, binding.snd.disp(3), binding.mode);
        }
        dispose_loaded_18f4(api, state, binding.snd);
    }
}

/// `FUN_10f0_2282` — the paint-slot lookup (hh16_raw.c:32682-32738; asm
/// 31:0x2282-0x237b; UNLOCK 0x223e). Args `(rec: far, xy: dword)` (the
/// second dword only feeds the 1128 cursor move). Returns the slot.
///
/// `rec->2 == 2`: cursor = `1128:0000()`; non-null → `3e52(rec, xy,
/// &rect)` + `1128:0432(cursor, &rect)`. Otherwise: `(rec2, snd) =
/// 2133(rec-as-wav…)` — the decomp's shape is `(wav=rec, snd=[bp+0xa])`;
/// when the bound record is live: cursor alloc, `1128:0393(cursor,
/// rec2)`, `1128:0470(cursor, rec->0x14 + xy.lo, rec->0x16 + xy.hi)`;
/// finally [`redispose_2232`]`(rec-as-holder)`.
pub fn paint_slot_lookup_2282(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far, xy: u32) -> Far {
    let mut cursor = Far::NULL;
    if far_u8(api, rec.disp(2)) == 2 {
        cursor = api.cursor_alloc_0000().unwrap_or(Far::NULL);
        if cursor != Far::NULL {
            let dest = crate::blit_dest_3e52(api, rec, Far::from(xy));
            api.cursor_rect_0432(cursor, dgm(0)); // ss:bp-0xe rect local
            let _ = dest;
        }
    } else {
        let mut bound = Far::NULL;
        let _ = &mut bound;
        let snd = wave_bind_2133(api, state, rec, Far::from(xy));
        // 2133(rec, [bp+0xa]) — the decomp's rec2 test below keys on the
        // record 2133 bound into *rec; re-read it.
        bound = Far::from(far_u32(api, rec));
        if snd != 0 && far_u32(api, Far::from(snd)) != 0 {
            cursor = api.cursor_alloc_0000().unwrap_or(Far::NULL);
            if cursor != Far::NULL && far_u32(api, cursor) != 0 {
                api.cursor_bind_0393(cursor, bound);
                let x = far_u16(api, rec.disp(0x14)).wrapping_add(xy as u16);
                let y = far_u16(api, rec.disp(0x16)).wrapping_add((xy >> 16) as u16);
                api.cursor_move_0470(cursor, x, y);
            }
        }
        redispose_2232(api, state, rec);
    }
    cursor
}

/// `FUN_10f0_237b` — accumulate a sprite's dirty bounds into the record
/// (hh16_raw.c:32739-32787; asm 31:0x237b-0x24b9; UNLOCK 0x2337).
///
/// Args `(rec: far, rect: far-or-null)` (`rect` = 0x10 bytes = 4 longs:
/// {left, top, right, bottom} at +0/+4/+8/+0xc). `script = 1020:0000()`.
/// `rect == 0`: clear rec+0x30/0x34; if `rec->0x2c != script || rec->0x38
/// < rec->0xc` → `rec->0x38 = rec->0xc`; `rec->0x3c = rec->0x10`.
/// Else when `rec->0x2c == script`: min/min/max/max the four longs into
/// +0x30/+0x34/+0x3c/+0x38 (asm 0x23b1-0x2437). Else `1000:480f(rect →
/// rec+0x30, 0x10)`. Tail: `rec->0x2c = script`.
pub fn stamp_bounds_237b(api: &mut dyn Seg10f0Api, rec: Far, rect: Option<Far>) {
    let script = api.script_0000();
    match rect {
        None => {
            set_far_u32(api, rec.disp(0x34), 0);
            set_far_u32(api, rec.disp(0x30), 0);
            if far_u32(api, rec.disp(0x2c)) != u32::from(script)
                || (far_u32(api, rec.disp(0x38)) as i32) < (far_u32(api, rec.disp(0xc)) as i32)
            {
                set_far_u32(api, rec.disp(0x38), far_u32(api, rec.disp(0xc)));
            }
            set_far_u32(api, rec.disp(0x3c), far_u32(api, rec.disp(0x10)));
        }
        Some(r) => {
            if far_u32(api, rec.disp(0x2c)) == u32::from(script) {
                let rl = far_u32(api, r) as i32;
                if rl < far_u32(api, rec.disp(0x30)) as i32 {
                    set_far_u32(api, rec.disp(0x30), rl as u32);
                }
                let rt = far_u32(api, r.disp(4)) as i32;
                if rt < far_u32(api, rec.disp(0x34)) as i32 {
                    set_far_u32(api, rec.disp(0x34), rt as u32);
                }
                let rr = far_u32(api, r.disp(0xc)) as i32;
                if far_u32(api, rec.disp(0x3c)) as i32 < rr {
                    set_far_u32(api, rec.disp(0x3c), rr as u32);
                }
                let rb = far_u32(api, r.disp(8)) as i32;
                if far_u32(api, rec.disp(0x38)) as i32 < rb {
                    set_far_u32(api, rec.disp(0x38), rb as u32);
                }
            } else {
                let bytes = api.far_read(r, 0x10);
                api.far_write(rec.disp(0x30), &bytes);
            }
        }
    }
    set_far_u32(api, rec.disp(0x2c), u32::from(script));
}

/// `FUN_10f0_24b9` — stamp the loaded record's bounds
/// (hh16_raw.c:32788-32807; asm 31:0x24b9-0x24fd; UNLOCK 0x2475):
/// `2a32(id)` → non-null → [`stamp_bounds_237b`]`.
pub fn stamp_loaded_24b9(api: &mut dyn Seg10f0Api, state: &mut DgroupState, id: u16, rect: Option<Far>) {
    let rec = sprite_ready_2a32(api, state, id);
    if rec != Far::NULL {
        stamp_bounds_237b(api, rec, rect);
    }
}

/// `FUN_10f0_24fd` — clear a wave record and restamp bounds
/// (hh16_raw.c:32808-32861; asm 31:0x24fd-0x25b7; UNLOCK 0x24b9):
/// `10e0:0cc1()`, zero words +0..+0x25 (the exact store set at asm
/// 0x2513-0x259a: word[0], bytes 2/3, dwords 4/8/0xc/0x10/0x1c/0x20/0x24,
/// words 0x14/0x16/0x18/0x1a), then [`stamp_bounds_237b`]`(rec, None)`.
pub fn wave_clear_24fd(api: &mut dyn Seg10f0Api, rec: Far) {
    api.audio_lock_0cc1();
    set_far_u16(api, rec, 0);
    set_far_u8(api, rec.disp(2), 0);
    set_far_u8(api, rec.disp(3), 0);
    for off in [4u16, 8, 0xc, 0x10, 0x1c, 0x20, 0x24] {
        set_far_u32(api, rec.disp(off), 0);
    }
    for off in [0x14u16, 0x16, 0x18, 0x1a] {
        set_far_u16(api, rec.disp(off), 0);
    }
    stamp_bounds_237b(api, rec, None);
}

/// `FUN_10f0_25b7` — init a sprite (type 1) record
/// (hh16_raw.c:32862-32890; asm 31:0x25b7-0x2657; UNLOCK 0x2573):
/// [`wave_clear_24fd`], clear +0x40/+0x50, `0x53 |= 4; &= 0xfe; &= 0xfd`,
/// `+0x52 = 0`, `|= 8`, `|= 0x10`, `&= 0x1f`, `|= 0x80`, links
/// `+0x44/+0x48 = 0`, `+0x4c = -1`, `+2 = 1` (exact order, asm
/// 0x25d5-0x264e).
pub fn sprite_init_25b7(api: &mut dyn Seg10f0Api, rec: Far) {
    wave_clear_24fd(api, rec);
    set_far_u32(api, rec.disp(0x40), 0);
    set_far_u16(api, rec.disp(0x50), 0);
    let mut f53 = far_u8(api, rec.disp(0x53));
    f53 |= 4;
    set_far_u8(api, rec.disp(0x53), f53);
    let f53 = far_u8(api, rec.disp(0x53)) & 0xfe;
    set_far_u8(api, rec.disp(0x53), f53);
    let f53 = far_u8(api, rec.disp(0x53)) & 0xfd;
    set_far_u8(api, rec.disp(0x53), f53);
    set_far_u8(api, rec.disp(0x52), 0);
    let f53 = far_u8(api, rec.disp(0x53)) | 8;
    set_far_u8(api, rec.disp(0x53), f53);
    let f53 = far_u8(api, rec.disp(0x53)) | 0x10;
    set_far_u8(api, rec.disp(0x53), f53);
    let f53 = far_u8(api, rec.disp(0x53)) & 0x1f;
    set_far_u8(api, rec.disp(0x53), f53);
    let f53 = far_u8(api, rec.disp(0x53)) | 0x80;
    set_far_u8(api, rec.disp(0x53), f53);
    set_far_u32(api, rec.disp(0x44), 0);
    set_far_u32(api, rec.disp(0x48), 0);
    set_far_u32(api, rec.disp(0x4c), 0xffff_ffff);
    set_far_u8(api, rec.disp(2), 1);
}

/// `FUN_10f0_2657` — init a type 2 record (hh16_raw.c:32891-32907; asm
/// 31:0x2657-0x268d; UNLOCK 0x2613): [`wave_clear_24fd`], `+0x40 = 0`,
/// `+2 = 2`.
pub fn sprite_init2_2657(api: &mut dyn Seg10f0Api, rec: Far) {
    wave_clear_24fd(api, rec);
    set_far_u32(api, rec.disp(0x40), 0);
    set_far_u8(api, rec.disp(2), 2);
}

/// `FUN_10f0_268d` — init a type 3 record (hh16_raw.c:32908-32923; asm
/// 31:0x268d-0x26b7; UNLOCK 0x2649): [`wave_clear_24fd`], `+2 = 3`.
pub fn sprite_init3_268d(api: &mut dyn Seg10f0Api, rec: Far) {
    wave_clear_24fd(api, rec);
    set_far_u8(api, rec.disp(2), 3);
}

/// `FUN_10f0_26b7` — zero every slot pointer (hh16_raw.c:32924-32950;
/// asm 31:0x26b7-0x2702; UNLOCK 0x2673): `for i in 0..30999`:
/// `slot = [0x884a] fold+ (i << 2 via 1000:3a24)`; `*slot = 0`
/// (the dword write at asm 0x26c8-0x26e0).
pub fn clear_slots_26b7(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    for i in 0..SPRITE_ID_MAX {
        let prod = api.shl_3a24(i, 0, 2);
        let slot = state.sprite_slots.fold_add(prod as u16);
        set_far_u32(api, slot, 0);
    }
}

/// `FUN_1000_415e(size) -> dx:ax` + ctor wrapper shared by 2702/2745/2788:
/// alloc; non-null → run `ctor`.
fn alloc_ctor(api: &mut dyn Seg10f0Api, size: u16, ctor: fn(&mut dyn Seg10f0Api, Far)) -> Far {
    let rec = api.mem_alloc_415e(size).unwrap_or(Far::NULL);
    if rec != Far::NULL {
        ctor(api, rec);
    }
    rec
}

/// `FUN_10f0_2702` — make a type-1 record: `1000:415e(0x54)` +
/// [`sprite_init_25b7`] (hh16_raw.c:32951-32970; asm 31:0x2702-0x2745;
/// UNLOCK 0x26a9).
pub fn make_sprite1_2702(api: &mut dyn Seg10f0Api) -> Far {
    alloc_ctor(api, 0x54, sprite_init_25b7)
}

/// `FUN_10f0_2745` — make a type-2 record: `415e(0x44)` +
/// [`sprite_init2_2657`] (hh16_raw.c:32971-32990; asm 31:0x2745-0x2788;
/// UNLOCK 0x26ec).
pub fn make_sprite2_2745(api: &mut dyn Seg10f0Api) -> Far {
    alloc_ctor(api, 0x44, sprite_init2_2657)
}

/// `FUN_10f0_2788` — make a type-3 record: `415e(0x46)` +
/// [`sprite_init3_268d`] (hh16_raw.c:32991-33010; asm 31:0x2788-0x27cb;
/// UNLOCK 0x272f).
pub fn make_sprite3_2788(api: &mut dyn Seg10f0Api) -> Far {
    alloc_ctor(api, 0x46, sprite_init3_268d)
}

/// `FUN_10f0_27cb` — make a record by kind, warning on failure
/// (hh16_raw.c:33011-33044; asm 31:0x27cb-0x2846; UNLOCK 0x2772):
/// 1/2/3 → the three makers; NULL → `1050:19ba("MakeSpriteRec returning
/// nil", tag, kind)` (asm 0x2827; the 0x100000-style guard in the decomp
/// is the kinds outside 1..3 falling to the same warning with the kind
/// word).
pub fn make_sprite_27cb(api: &mut dyn Seg10f0Api, kind: u16) -> Far {
    let rec = match kind {
        1 => make_sprite1_2702(api),
        2 => make_sprite2_2745(api),
        3 => make_sprite3_2788(api),
        _ => Far::NULL,
    };
    if rec == Far::NULL {
        api.fatal_19ba(dgm(0x2de9), dgm(0x2e05), kind);
    }
    rec
}

/// `FUN_10f0_2846` — free a record (hh16_raw.c:33045-33061; asm
/// 31:0x2846-0x2870; UNLOCK 0x27ed): non-null → `1000:40be`.
pub fn free_slot_2846(api: &mut dyn Seg10f0Api, rec: Far) {
    if rec != Far::NULL {
        api.mem_free_40be(rec);
    }
}

/// `FUN_10f0_2870` — slot pointer for a sprite id (hh16_raw.c:33062-33085;
/// asm 31:0x2870-0x28db; UNLOCK 0x2817): ids outside `1..=30999` fatal
/// (`sprite id invalid`, flag = id) and return NULL; otherwise
/// [`slot_ptr`].
pub fn sprite_ptr_2870(api: &mut dyn Seg10f0Api, state: &DgroupState, id: u16) -> Far {
    if (id as i16) < 1 || id > SPRITE_ID_MAX {
        api.fatal_19ba(dgm(0x2e0b), dgm(0x2e1d), id);
        return Far::NULL;
    }
    slot_ptr(api, state, id)
}

/// `FUN_10f0_28db` — GetSpritePtr (hh16_raw.c:33086-33148; asm
/// 31:0x28db-0x2a0f; UNLOCK 0x2877). Args `(id: word, flags: word,
/// make: word)`.
///
/// `slot = 2870(id)`; `rec = *slot`. When NULL: `make == 0` → warn
/// (`sprite undefined`) unless `flags & 4`; `make != 0` → when
/// `flags & 2`: busy-latch dance `10c0:1473(0)` + [`load_image_1c55`] +
/// `10c0:1473(1)` sets the go byte, else the byte is 1; when set:
/// `rec = 27cb(flags & 3 >> 1 …)` — the maker kind is the flags' bit-1
/// slice (`27cb` takes the flags word itself per asm 0x295b `push
/// [bp+0xa]`); store through the slot. Tail: `rec != 0` →
/// `rec->[0] = id`; `flags & 1` → [`load_gate_202a`]`; failed and
/// `!(flags & 4)` → warn (`LoadSpritePtr failed`).
pub fn sprite_get_28db(api: &mut dyn Seg10f0Api, state: &mut DgroupState, id: u16, flags: u16, make: u16) -> Far {
    let slot = sprite_ptr_2870(api, state, id);
    let mut rec = if slot != Far::NULL {
        Far::from(far_u32(api, slot))
    } else {
        Far::NULL
    };
    if rec == Far::NULL {
        if make == 0 {
            if flags & 4 == 0 {
                api.fatal_19ba(dgm(0x2e2e), dgm(0x2e3f), id);
            }
        } else {
            let go = if flags & 2 != 0 {
                api.res_busy_1473(0);
                let loaded = load_image_1c55(api, id);
                let ok = (loaded.off | loaded.seg) != 0;
                api.res_busy_1473(1);
                ok
            } else {
                true
            };
            if go {
                let made = make_sprite_27cb(api, flags);
                if slot != Far::NULL {
                    set_far_u32(api, slot, u32::from(made));
                }
                rec = made;
            }
        }
    }
    if rec != Far::NULL {
        set_far_u16(api, rec, id);
        if flags & 1 != 0 && load_gate_202a(api, state, rec) == 0 && flags & 4 == 0 {
            api.fatal_19ba(dgm(0x2e4d), dgm(0x2e62), id);
        }
    }
    rec
}

/// `FUN_10f0_2a0f` — GetSpritePtr(id, 1, 1) (hh16_raw.c:33149-33163; asm
/// 31:0x2a0f-0x2a32; UNLOCK 0x2994).
pub fn sprite_load_2a0f(api: &mut dyn Seg10f0Api, state: &mut DgroupState, id: u16) -> Far {
    sprite_get_28db(api, state, id, 1, 1)
}

/// `FUN_10f0_2a32` — GetSpritePtr(id, 0, 1) (hh16_raw.c:33164-33178; asm
/// 31:0x2a32-0x2bb0; UNLOCK 0x29b7).
pub fn sprite_ready_2a32(api: &mut dyn Seg10f0Api, state: &mut DgroupState, id: u16) -> Far {
    sprite_get_28db(api, state, id, 0, 1)
}

/// `FUN_10f0_2bb0` — proxy init: `{rec = 0, mode = 0x100, saved52 = 2}`
/// (hh16_raw.c:33179-33197; asm 31:0x2bb0-0x2be1; UNLOCK 0x2b35).
pub fn proxy_init_2bb0(proxy: &mut ProxyObj) {
    *proxy = ProxyObj { rec: Far::NULL, mode: 0x100, saved52: 2 };
}

/// `FUN_10f0_2be1` — proxy load with id 0 (hh16_raw.c:33198-33213; asm
/// 31:0x2be1-0x2c35; UNLOCK 0x2b66): forwards `(proxy, rec, 0)` to
/// [`proxy_load_2c35`].
pub fn proxy_load_2be1(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    proxy: &mut ProxyObj,
    rec: Far,
    id: u16,
) -> Far {
    proxy_load_2c35(api, state, proxy, rec, id)
}

/// `FUN_10f0_2c35` — proxy load (hh16_raw.c:33214-33252; asm
/// 31:0x2c35-0x2cdb; UNLOCK 0x2bba): `rec == 0 → 2a32(id)`; live record
/// with `rec->2 != 1 || rec->0x44 == 0` → [`load_gate_202a`]; `rec->2 ==
/// 1` → [`cache_copy_2cdb`] else [`proxy_init_2bb0`]; stamp
/// `rec->0x28/0x2a` with the tick; returns the record.
pub fn proxy_load_2c35(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    proxy: &mut ProxyObj,
    mut rec: Far,
    id: u16,
) -> Far {
    if rec == Far::NULL {
        rec = sprite_ready_2a32(api, state, id);
    }
    if rec != Far::NULL && (far_u8(api, rec.disp(2)) != 1 || far_u32(api, rec.disp(0x44)) == 0) {
        load_gate_202a(api, state, rec);
    }
    if rec != Far::NULL && far_u8(api, rec.disp(2)) == 1 {
        cache_copy_2cdb(api, proxy, rec);
    } else {
        proxy_init_2bb0(proxy);
    }
    if rec != Far::NULL {
        set_far_u32(api, rec.disp(0x28), api.tick_18e5());
    }
    rec
}

/// `FUN_10f0_2cdb` — bind a proxy to a record (hh16_raw.c:33253-33286;
/// asm 31:0x2cdb-0x2d55; UNLOCK 0x2c60): `proxy.rec = rec`; `saved52 =
/// rec->0x52`; `rec->0x52 = 1`; `rec->0x40 != 0` → `mode =
/// (i16)1120:1010(rec->0x40)` + lock, else `mode = 0x100`.
pub fn cache_copy_2cdb(api: &mut dyn Seg10f0Api, proxy: &mut ProxyObj, rec: Far) {
    proxy.rec = rec;
    proxy.saved52 = far_u8(api, rec.disp(0x52));
    set_far_u8(api, rec.disp(0x52), 1);
    if far_u32(api, rec.disp(0x40)) != 0 {
        let h = Far::from(far_u32(api, rec.disp(0x40)));
        proxy.mode = api.image_mode_1010(h) as i16 as u16;
        api.image_lock_0fd1(h);
    } else {
        proxy.mode = 0x100;
    }
}

/// `FUN_10f0_2d55` — proxy dispose (hh16_raw.c:33287-33319; asm
/// 31:0x2d55-0x3498; UNLOCK 0x2cda): record non-null →
/// `mode != 0x100 && rec->0x40 != 0` → `1120:1027(rec->0x40, mode.lo)`;
/// `saved52 != 2 → rec->0x52 = saved52`; [`dispose_dispatch_182d`].
pub fn dispose_2d55(api: &mut dyn Seg10f0Api, state: &mut DgroupState, proxy: &ProxyObj) {
    let rec = proxy.rec;
    if rec != Far::NULL {
        if proxy.mode != 0x100 && far_u32(api, rec.disp(0x40)) != 0 {
            api.image_clip_1027(
                Far::from(far_u32(api, rec.disp(0x40))),
                proxy.mode as u8,
            );
        }
        if proxy.saved52 != 2 {
            set_far_u8(api, rec.disp(0x52), proxy.saved52);
        }
        dispose_dispatch_182d(api, state, rec);
    }
}

// __PART4__





