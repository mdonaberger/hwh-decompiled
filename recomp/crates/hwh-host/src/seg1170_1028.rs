//! Segments 0x1170 + 0x1028 of MAIN16.DLL — the theater cast-slot family
//! (char-DB accessors, voice/art slot load/release, the RefArrayBase
//! slider) and the show-file family (fades/sound: the `FileObject` that
//! wraps scene+document element handles and the api-object show verbs).
//!
//! Sources (every body below read completely before porting):
//!   * Decomp: `decomp/main16_raw.c` — seg 0x1170 = 22 emitted
//!     `FUN_1170_*` definitions (main16_raw.c:32296-33353), seg 0x1028 =
//!     23 emitted `FUN_1028_*` definitions (main16_raw.c:8306-9409).
//!   * Asm: capstone 16-bit over `iso_extract/MAIN16.DLL`, NE segment
//!     table entry 51 (file 0x72800, len 0x21fa) = cite 0x1170 and entry
//!     10 (file 0xee00, len 0x1c33) = cite 0x1028 (`cite = 0x1000 +
//!     8*(entry-5)`); per-segment NE fixup tables (record = src,flags,
//!     srcoff,tseg,toff at segend+2, stride 8) resolved for every far
//!     call, selector and additive-offset site. Asm cites are
//!     `1028:0xNNNN` / `1170:0xNNNN`.
//!
//! Census — decomp-defined functions (wave 29):
//!   seg 0x1170: 22 defined; LANDED and skipped: `FUN_1170_2010` +
//!     `FUN_1170_1b03` (hwh-host::player cast law / flip-back law) and
//!     `FUN_1170_1c97`'s membership LAW (player's per-instance initial
//!     facing). Ported here 1:1: 0a60, 0b88, 0d16, 0e01, 1087, 1355,
//!     154f, 164a, 1838, 1876, 1897, 18f9, 1bfa, 1c5b, 1c97, 1d5a,
//!     1e55, 203d, 2101, 2122 (20 bodies). `FUN_1170_2010`'s body
//!     (`2122(this)+slot+1`) is inlined at its four internal call
//!     sites as [`cast_key`] with the decomp/asm cites — the landed
//!     law is not duplicated as a public port; 18f9's `1b03` call goes
//!     through [`Seg1170Api::speak_flip_1b03`].
//!   seg 0x1028: 23 defined; LANDED and skipped: `FUN_1028_14fa`,
//!     `FUN_1028_155f`, `FUN_1028_15fe` (hwh-host::fade
//!     TransitionPlayer). Ported here 1:1: 025c, 0498, 05a0, 0602,
//!     06c4, 0726, 07cd, 090a, 09cb, 0b04, 0b7c, 0cbc, 0dcb, 0e3e,
//!     0fdd, 1207, 1280, 132c, 1626, 16a8 (20 bodies). `132c` calls
//!     the landed `155f` through [`Seg1028Api::fade_in_155f`] (log-only
//!     there; the call shape is preserved here).
//!   Unemitted Ghidra bodies seen in raw asm (retf-bounded, census
//!   only, classified — NOT ported): seg 0x1028: 0x011a-0x019d,
//!   0x01d9-0x025c, 0x0317-0x0438 (the FileObject virtual the ctor's
//!   class dword points at: tail dword @0x1a27 = far 1028:0317),
//!   0x063c-0x06c4, 0x0a4f-0x0b04, 0x0e97-0x0fdd, 0x1005-0x11eb,
//!   0x1477-0x14fa, plus the tail descriptor blocks 0x17e5-0x182a /
//!   0x185a-0x189f (error/abort data blobs — the raise-descriptor
//!   fars; their byte patterns false-positive as prologues). seg
//!   0x1170: 0x011a-0x019d, 0x01d9-0x025c, 0x025c-0x05d8, 0x061a-0x082c,
//!   0x082c-0x0941, 0x0941-0x0a60, 0x0a91-0x0b6c (`FUN_1170_0a91`, the
//!   speech teardown cited by player.rs), 0x0f0b-0x1355 (the 0x0f0b/
//!   0x0f34/0x0f4b/0x0f78/0x0f8f/0x0ff6/0x1021/0x105f/0x10ee/0x1113/
//!   0x114c/0x1175/0x119e/0x11c7/0x11f0/0x1219/0x1242/0x126b/0x1292/
//!   0x12b9/0x12e0/0x1307/0x132e selector family and 0x13b5-0x14ef),
//!   0x18b3-0x18f3, 0x1aa7-0x1b03 (`FUN_1170_1aa7`, cited by
//!   player.rs), 0x1bd5-0x1bfa, 0x1c36-0x1c5b, and the 0x213e-0x21fa
//!   tail.
//!
//! DECODE-vs-DECOMP corrections carried into this port (decomp +
//! raw asm are the only sources; asm wins, per correction):
//!   * `1028:07cd`: the decomp's `*(undefined4 *)(iVar2 + 0x1e) =
//!     0x40000` is frame garble — the asm stores the document dwords:
//!     `elem+0x1e = *(*(this+6)+0x19)` and `elem+0x1a =
//!     *(*(this+6)+0x1d)` (asm 0x088f-0x08b6).
//!   * `1028:0e3e`: the decomp shows a 3-arg `FUN_10f8_07d1`; the asm
//!     pushes 4 words `(this+0xa far, word@[bp+0xa])` (asm
//!     0x0e50-0x0e66) — the `[bp+0xc]` word is pushed by callers but
//!     never read.
//!   * `1028:1207`: the decomp's trailing
//!     `_local_10 = CONCAT22(s_You_blew_it_default + 9, ...)` block is
//!     garble of the partial-cleanup `10c0:0e7f(buf, 2)` call (asm
//!     0x1263-0x126f).
//!   * `1170:164a`/`1e55` draw-id argument order: the asm pushes
//!     `[bp-0x3c]`,`[bp-0x38]`,`[bp-0x34]` (164a 0x1776-0x177c, 1e55
//!     0x1f43-0x1f49) so the cdecl args 4..6 are
//!     `([bp-0x34],[bp-0x38],[bp-0x3c])` = 164a `(w*10+2, w*10+3,
//!     w*10+3)`, -1 path `(5, 6, 5)`; 1e55 `(w*1000, w*1000+1,
//!     w*1000+1)`, fallback `(7, 8, 8)`. The decomp's call-site render
//!     `(iVar7, iVar5, iVar6)` = `(3, 2, 3)` / `(5, 5, 6)` mis-rotates
//!     Ghidra's aliased temps (the STORES match: `-0x3c:+3/-0x34:+2/
//!     -0x38:+3`, asm 0x16fa-0x172f).
//!   * `1170:1838`: the decomp's third parameter is frame garble — the
//!     frame reads `[bp+6..0xa]` only (asm 0x1849-0x1858).
//!   * Class-pointer stores (`mov word es:[bx+2],0` + additive fixup,
//!     `mov word es:[bx],imm`): the additive-offset fixup resolves to
//!     the CITING segment's own paragraph (Ghidra renders it as a
//!     string+off garble: 1058's `s_102e+0x2a` = 0x1058, 1028's
//!     `s_1016+0x12` = 0x1028) — modeled per the landed seg1058 house
//!     law as a `Far` with the segment para in the selector half
//!     ([`FILEOBJ_CLASS`]).
//!   * The `11b0:0000` registry prologue calls (ax ← offset fixup to
//!     seg:0000 = 0, bx ← selector fixup to the caller's instance
//!     descriptor immediately before the body) are modeled as
//!     [`Seg1028Api::registry_11b0_0000`] /
//!     [`Seg1170Api::registry_11b0_0000`] with the descriptor offsets
//!     pinned per body (player.rs `registry_11b0_0000` precedent).
//!   * The `[bp-0x18]/[bp-0x1c]` unwind-label words around virtual
//!     destructor dispatches and the `mov ax,[bp-x]; mov ss:[0x14],ax`
//!     tails are Borland try/except residue — never-written epilogue
//!     state, not modeled (house law, maint header).
//!   * `1000:4106` stack-check prologues and the `mov ax,0xffff;
//!     mov ds,ax` DGROUP loads are skipped (house law).
//!
//! Frame slots (error buffers, count dwords, the 0x24-byte `10c0:0c55`
//! records) are threaded as explicit `Far` parameters — the host's far
//! memory backs them at any address, exactly as the binary addresses
//! `ss:[bp-X]`. Zero render delta: unwired infrastructure, nothing
//! consumes it (lib.rs gains one `pub mod` line).

use crate::maint::{DGROUP_SEG, Far};

// =====================================================================
// seg 0x1028 — the show-file / fades-sound family
// =====================================================================

/// The citing-segment selector para the additive-offset class fixups
/// resolve to (`mov word es:[bx+2],0` + additive fixup t1=6 → 0x1028;
/// decomp renders it `s_11c0_1016 + 0x12`).
pub const SEG_1028_PARA: u16 = 0x1028;

/// The FileObject class descriptor far stored to +0x00/+0x02 by the
/// ctor (asm 1028:0x0297-0x02a4): offset word 0x1a27 (a tail-data
/// descriptor; the dword AT 0x1a27 is far 1028:0317 — the unemitted
/// virtual), selector half = the segment para per the additive fixup.
pub const FILEOBJ_CLASS: Far = Far {
    off: 0x1a27,
    seg: SEG_1028_PARA,
};

/// The `0x6e` ('n') transition state byte stamped to +0x117
/// (asm 1028:0x0d68) — same constant as
/// [`crate::fade::TRANSITION_BEGIN_STATE`], which documents the landed
/// 14fa/155f/15fe models.
pub const SHOW_STATE_N: u16 = 0x6e;

/// The show-file object (`this`): ctor 025c, fields per the raw stores.
/// The 0x106-byte show-header copy at +0x11 is written/read only
/// through [`Seg1028Api::far_copy_47c9`] (090a in, 1626 out) — never
/// inspected in-segment, so it stays host-side far memory. The object's
/// far identity is the `base: Far` threaded next to the struct.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct ShowFile {
    /// +0x06/+0x08 — the document object far (0cbc's `1090:025c`
    /// wave-record ctor target; NULL until 0cbc/0dcb).
    pub doc: Far,
    /// +0x0a/+0x0c — the scene-element far (0cbc's `10f8:025c` ctor
    /// target; 07cd's created element).
    pub elem: Far,
    /// +0x0e — the open flag byte.
    pub open: u8,
    /// +0x0f — the driver ref word (never written in-segment; pushed to
    /// the api +0x508/+0x50c/+0x51c verbs).
    pub tag: u16,
    /// +0x117 — the transition state byte (word stores; 0x6e = 'n').
    pub state: u16,
}

/// Every external effect of the seg-1028 bodies, one method per exact
/// pushed-arg shape (callee view: bp+6 = last push). Unwired by design;
/// tests drive a recording impl with a byte-granular far memory.
pub trait Seg1028Api {
    /// `FUN_1000_402a(bytes) -> dx:ax` — far-heap alloc; `None` models
    /// the 0:0 fail return (push 0x119 @0x0274, 0x59 @0x04b7/0x0506,
    /// 0x2d @0x0cd9, 0x37 @0x0d1f, 0x17 @0x054d, 0x15 @0x1757).
    fn alloc_402a(&mut self, size: u16) -> Option<Far>;
    /// `ss:0x10` allocation tally — `inc dword ss:[0x10]` (025c
    /// @0x02c5), `sub ...,0xb` (0498 @0x04e0/0x052e), `-0xc` (0cbc
    /// @0x0d00), `-0x12` (0cbc @0x0d46), `-7` (0498 @0x0576). (No
    /// counter site exists in 132c; the `-3` draws belong to the seg
    /// 0x1170 164a/1e55 ports.)
    fn counter_add(&mut self, delta: i32);
    /// `FUN_11b0_0000(ax=0, bx=descriptor)` — Borland instance-table
    /// registration; bx targets the body's instance descriptor (0498:
    /// 0x0462, 0726:0x0718, 07cd:0x07bf, 0b7c:0x0b56, 0cbc:0x0c96,
    /// 1207:0x11f9, 132c:0x1323, 1626:0x1623, 16a8:0x16a5).
    fn registry_11b0_0000(&mut self, ax: u16, bx: u16);
    /// `FUN_11b0_030b(obj, 0) -> ax` — object-release size query
    /// (0b7c @0x0bb4/0x0c0d); the word is added to ss:0x10 by the port.
    fn release_11b0_030b(&mut self, obj: Far, mode: u16) -> u16;
    /// Virtual-destructor dispatch `les bx,[obj]; les bx,es:[bx];
    /// lcall es:[bx]` with (obj, 3) (0b7c @0x0bcb/0x0c24).
    fn vtbl_delete_0(&mut self, obj: Far, mode: u16);

    // ---- far memory (fault-guarded; `None` = the binary faults) ----
    /// Word read (`mov ax, es:[bx+disp]`).
    fn far_word_read(&mut self, at: Far) -> Option<u16>;
    /// Dword read (`mov eax, es:[bx+disp]`).
    fn far_dword_read(&mut self, at: Far) -> Option<u32>;
    /// Word write (`mov es:[bx+disp], ax` — 07cd @0x0889 elem+0x10).
    fn far_word_write(&mut self, at: Far, v: u16);
    /// Dword write (`mov es:[bx+disp], eax` — 07cd @0x0881/0x089e/0x08b2,
    /// 1280 @0x1304/0x1320).
    fn far_dword_write(&mut self, at: Far, v: u32);
    /// Byte write (`mov es:[bx+disp], al` — 1207 @0x124f, 1280 @0x12d8).
    fn far_byte_write(&mut self, at: Far, v: u8);
    /// Word increment (`inc word es:[bx]` — 05a0 @0x05f4).
    fn far_word_inc(&mut self, at: Far);

    // ---- cross-segment calls ----
    /// `FUN_1030_12dc(this)` — post-alloc object init (025c @0x028f).
    fn obj_init_1030_12dc(&mut self, this: Far);
    /// `FUN_1000_47c9(src, dst)` with CX=len — the far block copy
    /// (`lds si,[bp+6]; les di,[bp+0xa]; rep movsw`, 1000:0x47c9-0x47e2).
    /// 090a copies the 0x106-byte show header INTO this+0x11 (asm
    /// 0x0921-0x0934); 1626 copies it OUT to the frame header buffer
    /// (asm 0x1647-0x165a).
    fn far_copy_47c9(&mut self, src: Far, dst: Far, len: u16);
    /// `FUN_10e0_1a6d(msg)` — the guard raise (`push ds; push imm`,
    /// 07cd @0x07f6 DGROUP:0x2b4, 0e3e @0x0e77 DGROUP:0x317, 1280
    /// @0x129e DGROUP:0x369).
    fn raise_10e0_1a6d(&mut self, msg: Far);
    /// `FUN_1090_025c(p)` — the 0x2d-byte wave-record ctor (0cbc
    /// @0x0cf8).
    fn wave_ctor_1090_025c(&mut self, p: Far);
    /// `FUN_10f8_025c(p)` — the 0x37-byte scene-element ctor (0cbc
    /// @0x0d3e).
    fn elem_ctor_10f8_025c(&mut self, p: Far);
    /// `FUN_1038_1550(p, 0)` — the scene ctor (0498 @0x056e).
    fn scene_ctor_1038_1550(&mut self, p: Far, mode: u16);
    /// `FUN_1058_025c(p, index)` — the seg-1058 Elem ctor, 6-byte
    /// cleanup (0498 @0x04d8 with 0, @0x0526 with si). Cross-ref
    /// [`crate::seg1058::elem_ctor_025c`].
    fn slot_ctor_1058_025c(&mut self, p: Far, index: u16);
    /// `FUN_1068_0e28() -> ax` — the registry count (0498 @0x04fa).
    fn registry_count_1068_0e28(&mut self) -> u16;
    /// `FUN_10f8_07d1(from, w) -> dx:ax` — element lookup, 4-word
    /// frame (0e3e @0x0e61; the `[bp+0xc]` caller word is never read).
    fn elem_find_10f8_07d1_2(&mut self, from: Far, w: u16) -> (u16, u16);
    /// `FUN_10f8_07d1(from, a, b) -> dx:ax` — element lookup, 8-byte
    /// cleanup (06c4 @0x06e7, 07cd @0x0864 `(handle, 0, 4)`, 1280
    /// @0x12b8 `(this+0xa, 0, 4)`).
    fn elem_find_10f8_07d1_4(&mut self, from: Far, a: u16, b: u16) -> (u16, u16);
    /// `FUN_10f8_0a4d(from, w1, w2, w3) -> ax` — list add, 10-byte
    /// cleanup (05a0 @0x05c8: `(this+0xa, w_c, w_d, index)`).
    fn elem_add_10f8_0a4d_a4(&mut self, from: Far, w1: u16, w2: u16, w3: u16) -> u16;
    /// `FUN_10f8_0a4d(from, from, 4)` — the self-add (0cbc @0x0da0:
    /// both word pairs are `[this+0xa]`).
    fn elem_add_10f8_0a4d_fff(&mut self, from: Far, from2: Far, four: u16);
    /// `FUN_10c0_0ff3(p) -> dx:ax` — proxy load (0726 @0x076e, 07cd
    /// @0x084c).
    fn proxy_load_10c0_0ff3(&mut self, p: Far) -> (u16, u16);
    /// `FUN_10c0_136d(p)` — proxy release (0726 @0x0782, 1207 @0x125b,
    /// 1280 @0x12e5).
    fn res_release_10c0_136d(&mut self, p: Far);
    /// `FUN_10c0_0c55(buf, 0, kind)` — the 0x24-byte proxy record init
    /// (0726 @0x0751 kind 3, 07cd @0x080f kind 4).
    fn buf_init_10c0_0c55(&mut self, buf: Far, zero: u16, kind: u16);
    /// `FUN_10c0_0dd0(buf, target, 0, 3)` — the object load that fills
    /// the record; the object dword the body reads back is `*(buf+0x16)`
    /// (asm 0x1245 `cmp dword [bp-0xe],0`) — modeled as the return;
    /// `None` = the null dword.
    fn obj_load_10c0_0dd0(&mut self, buf: Far, target: Far, zero: u16, three: u16) -> Option<Far>;
    /// `FUN_10c0_0e7f(buf, 2)` — record save, 2-arg form (1207
    /// @0x126a, 6-byte cleanup).
    fn buf_save_10c0_0e7f_2(&mut self, buf: Far, two: u16);
    /// `FUN_10c0_0e7f(buf, 2, p)` — record save, 3-arg form (0726
    /// @0x0799, 07cd @0x08f2): 5 words pushed, callee cleans 6 bytes,
    /// the caller pops the far pair (`pop ax; pop dx` — it is the
    /// return value).
    fn buf_save_10c0_0e7f_3(&mut self, buf: Far, two: u16, p: Far);
    /// `FUN_10f8_07bc(handle)` — element arm (07cd @0x08bd).
    fn elem_arm_10f8_07bc(&mut self, handle: Far);
    /// `FUN_10f8_0d7b(handle, n: dword)` — element save with a byte
    /// count (132c @0x13b9, n=0x80).
    fn show_save_10f8_0d7b_d(&mut self, handle: Far, n: u32);
    /// `FUN_10f8_0d7b(handle, value: dx:ax)` — element save with the
    /// 16a8 result (07cd @0x08db).
    fn show_save_10f8_0d7b_p(&mut self, handle: Far, value: u32);
    /// `FUN_10f8_1736(p)` — the scene sweep (0fdd @0x0ff9).
    fn elem_sweep_10f8_1736(&mut self, p: Far);
    /// `FUN_1090_04ff(handle)` — handle note (0726 @0x0782).
    fn handle_note_1090_04ff(&mut self, handle: Far);
    /// `FUN_1090_085b(at, sx index: dword) -> dx:ax` — the word-cell
    /// fetch at `([this+6]+0x21, [this+8])` (05a0 @0x05e8, 0602
    /// @0x0629); the caller reads/increments the word at the result.
    fn word_cell_1090_085b(&mut self, at: Far, index: i32) -> Far;

    // ---- MAIN16 api object (DAT_11c0_4f0c, `les bx,[0x4f0c];
    //      lcall es:[bx+N]`) ----
    // Slot +0x4fc — the landed fade A verb (fade.rs); not called here.
    /// Slot +0x504 — show open: `(path far, mode, at far) -> ax`
    /// (090a @0x094f mode 3 then @0x0973 mode 1, 1626 @0x1670 mode 3
    /// with the out-word at). 10-byte cleanup.
    fn api_show_open_504(&mut self, path: Far, mode: u16, at: Far) -> u16;
    /// Slot +0x508 — show close: `(tag word) -> ax` (09cb @0x09ed,
    /// 1626 @0x1685).
    fn api_show_close_508(&mut self, tag: u16) -> u16;
    /// Slot +0x50c — flush/rename: `(tag word, &out dword)` — the out
    /// dword at [bp-6] is read back into dx:ax (16a8 @0x16cb, 6-byte
    /// cleanup); the port models the readback as the return.
    fn api_flush_50c(&mut self, tag: u16) -> u32;
    /// Slot +0x51c — block read: `(buf far, &count dword, tag word) ->
    /// ax` (132c @0x13d7, 10-byte cleanup); the count dword is by-ref
    /// (bytes written), modeled as the second return word.
    fn api_read_block_51c(&mut self, buf: Far, count: u32, tag: u16) -> (u16, u32);

    // ---- error/abort path (Borland raise machinery) ----
    /// `FUN_11a8_0d36(errbuf, header, ret, desc)` — raise with the
    /// pushed filler words `dword 0, 0, 0, 5, <desc far>, dword 0`
    /// ahead of `(ret, header, errbuf)` — 15-word frame, partial
    /// cleanup (090a @0x09a4, 16a8 @0x16fc; desc = far 1028:0x17e5).
    fn raise_11a8_0d36(&mut self, errbuf: Far, header: Far, ret: u16, desc: Far);
    /// `FUN_11a8_0d9c(errbuf, header, ret, desc)` — same shape, desc =
    /// far 1028:0x185a (09cb @0x0a24, 132c @0x1408/0x1452).
    fn raise_11a8_0d9c(&mut self, errbuf: Far, header: Far, ret: u16, desc: Far);
    /// `FUN_11b0_18c9(w0, w1)` — the abort tail; the pushed word pair
    /// is `(0x17b5, 0x17b5)` after 090a/16a8 raises and `(0x182a,
    /// 0x182a)` after 09cb/132c raises (first word an additive-offset
    /// fixup, second the literal — decomp renders both as DGROUP string
    /// garbles `s_11c0_17ad+8` / `s_11c0_1822+8`).
    fn abort_11b0_18c9(&mut self, w0: u16, w1: u16);
    /// The landed `FUN_1028_155f` fade A (hwh-host::fade) — called by
    /// [`translate_out_132c`] (asm 0x1361-0x1372, `(this, hdr word
    /// pair)` 8-byte cleanup). Recorded here so the 132c call sequence
    /// stays complete; the visual/log law lives in the fade module.
    fn fade_in_155f(&mut self, this: Far, hdr: Far);
}

/// `FUN_1028_025c` — the FileObject constructor (asm 1028:0x025c-0x02d4;
/// decomp main16_raw.c:8309-8332). Allocates 0x119 bytes when `this` is
/// 0:0, then unconditionally: `1030_12dc(this)`, class store
/// [`FILEOBJ_CLASS`], `+6`/`+0xa` dwords = 0, `+0xe` byte = 0,
/// `ss:0x10 += 1`. `None` = the alloc-fail path, which still runs the
/// counter increment (asm 0x0287 `je 0x2c5` lands on the shared tail).
/// Returns the object base + the modeled fields.
pub fn showfile_ctor_025c(api: &mut dyn Seg1028Api, this: Far) -> Option<(Far, ShowFile)> {
    let base = if this == Far::NULL {
        match api.alloc_402a(0x119) {
            Some(p) => p,
            None => {
                api.counter_add(1); // asm 0x02c5, shared tail
                return None;
            }
        }
    } else {
        this
    };
    api.obj_init_1030_12dc(base); // asm 0x028f
    api.far_word_write(base, FILEOBJ_CLASS.off); // asm 0x02a0
    api.far_word_write(base.disp(2), FILEOBJ_CLASS.seg); // asm 0x029a (+fixup)
    api.far_dword_write(base.disp(6), 0); // asm 0x02a8
    api.far_dword_write(base.disp(0xa), 0); // asm 0x02b4
    api.far_byte_write(base.disp(0xe), 0); // asm 0x02c0
    api.counter_add(1); // asm 0x02c5
    Some((base, ShowFile::default()))
}

/// `FUN_1028_0498` — the preload pass (asm 1028:0x0498-0x059f; decomp
/// 8339-8372): registry, one Elem for slot 0, one Elem per registry
/// entry 1..count, one 1038:1550 scene. Each guarded by its own alloc;
/// the tally pays -0xb per Elem and -7 for the scene. (The binary's
/// caller pushes `this`; the callee frame never reads it — asm
/// 0x0da8-0x0db2 is 0cbc's push.)
pub fn preload_all_0498(api: &mut dyn Seg1028Api) {
    api.registry_11b0_0000(0, 0x0462); // asm 0x04ac-0x04b2
    if let Some(p) = api.alloc_402a(0x59) {
        api.slot_ctor_1058_025c(p, 0); // asm 0x04d8
        api.counter_add(-0xb); // asm 0x04e0
    }
    let count = api.registry_count_1068_0e28(); // asm 0x04fa
    let mut i: u16 = 1;
    while i < count {
        if let Some(p) = api.alloc_402a(0x59) {
            api.slot_ctor_1058_025c(p, i); // asm 0x0526
            api.counter_add(-0xb); // asm 0x052e
        }
        i += 1; // asm 0x0548 `inc si`, 0x0549 `cmp si, di`, 0x054b `jl`
    }
    if let Some(p) = api.alloc_402a(0x17) {
        api.scene_ctor_1038_1550(p, 0); // asm 0x056e
        api.counter_add(-7); // asm 0x0576
    }
}

/// `FUN_1028_05a0(this, w_c, w_d, index) -> ax` — the sound apply (asm
/// 1028:0x05a0-0x0601; decomp 8380-8400): add the entry through the
/// element list, then bump the word cell at `([this+6]+0x21)` for the
/// sign-extended index.
pub fn sound_apply_05a0(
    api: &mut dyn Seg1028Api,
    this: &ShowFile,
    w_c: u16,
    w_d: u16,
    index: u16,
) -> u16 {
    // asm 0x05b6-0x05c8: pushes (index, w_d, w_c, this+0xa pair);
    // callee view (this+0xa, w_c, w_d, index).
    let ax = api.elem_add_10f8_0a4d_a4(this.elem, w_c, w_d, index);
    let cell = api.word_cell_1090_085b(
        Far {
            off: this.doc.off.wrapping_add(0x21),
            seg: this.doc.seg,
        },
        index as i16 as i32,
    ); // asm 0x05d3-0x05e8 (movsx)
    api.far_word_inc(cell); // asm 0x05f4
    ax
}

/// `FUN_1028_0602(this, index) -> ax` — the sound query (asm
/// 1028:0x0602-0x063b; decomp 8407-8421): the word at the cell for the
/// sign-extended index. `None` = fault-guard (the binary derefs the
/// cell unchecked).
pub fn sound_query_0602(api: &mut dyn Seg1028Api, this: &ShowFile, index: u16) -> Option<u16> {
    let cell = api.word_cell_1090_085b(
        Far {
            off: this.doc.off.wrapping_add(0x21),
            seg: this.doc.seg,
        },
        index as i16 as i32,
    ); // asm 0x0613-0x0629
    api.far_word_read(cell) // asm 0x0635
}

/// `FUN_1028_06c4(this, w_a, w_b)` — play the sound id (asm
/// 1028:0x06c4-0x0709; decomp 8428-8441): find the element, load the
/// proxy.
pub fn sound_play_06c4(api: &mut dyn Seg1028Api, this: &ShowFile, w_a: u16, w_b: u16) {
    let (ax, dx) = api.elem_find_10f8_07d1_4(this.elem, w_a, w_b); // asm 0x06d6-0x06e7
    api.proxy_load_10c0_0ff3(Far { off: ax, seg: dx }); // asm 0x06f5-0x06fb
}

/// `FUN_1028_0726 -> dx:ax` — the cursor-proxy element create (asm
/// 1028:0x0726-0x07b0; decomp 8448-8472). Registry, `10c0:0c55` record
/// (kind 3), `10c0:0ff3` load, `1090:04ff` note, `10c0:0e7f` save; the
/// popped residue pair is the return. `buf` = the body's frame record
/// at ss:[bp-0x24]. (The binary's caller pushes `this`; the frame never
/// reads it.)
pub fn cursor_proxy_0726(api: &mut dyn Seg1028Api, buf: Far) -> (u16, u16) {
    api.registry_11b0_0000(0, 0x0718); // asm 0x0738-0x073e
    api.buf_init_10c0_0c55(buf, 0, 3); // asm 0x0748-0x0751
    let (ax, dx) = api.proxy_load_10c0_0ff3(buf); // asm 0x0769-0x076e
    let handle = Far { off: ax, seg: dx };
    api.handle_note_1090_04ff(handle); // asm 0x077c-0x0782
    api.buf_save_10c0_0e7f_3(buf, 2, handle); // asm 0x0790-0x0799
    (ax, dx) // asm 0x07a8/0x07a9 `pop ax; pop dx`
}

/// `FUN_1028_07cd(this) -> dx:ax` — the scene-element create (asm
/// 1028:0x07cd-0x0909; decomp 8479-8526). `buf` = ss:[bp-0x24],
/// `errbuf` = 16a8's raise slot. DECOMP CORRECTION: elem+0x1e/+0x1a get
/// the document dwords, not the decomp's `0x40000` literal (module
/// header). The elem derefs are unguarded in the binary (inline mark:
/// the host answers every read in the modeled flow).
pub fn elements_create_07cd(api: &mut dyn Seg1028Api, this: Far, sf: &ShowFile, buf: Far, errbuf: Far) -> (u16, u16) {
    api.registry_11b0_0000(0, 0x07bf); // asm 0x07df-0x07e5
    if sf.doc == Far::NULL {
        api.raise_10e0_1a6d(Far {
            off: 0x2b4,
            seg: DGROUP_SEG,
        }); // asm 0x07f5-0x07f9
    }
    api.buf_init_10c0_0c55(buf, 0, 4); // asm 0x0806-0x080f
    let doc6 = api.far_dword_read(sf.doc.disp(0x19)); // asm 0x081e-0x082b
    let doca = api.far_dword_read(sf.doc.disp(0x1d)); // asm 0x0836-0x0843
    let (ax, dx) = api.proxy_load_10c0_0ff3(buf); // asm 0x0847-0x084c
    let handle = Far { off: ax, seg: dx };
    let (eax, edx) = api.elem_find_10f8_07d1_4(handle, 0, 4); // asm 0x085a-0x0864
    let elem = Far {
        off: eax,
        seg: edx,
    };
    let hv = ((dx as u32) << 16) | ax as u32;
    api.far_dword_write(elem.disp(0x16), hv); // asm 0x087a-0x0881
    api.far_word_write(elem.disp(0x10), 0); // asm 0x0886-0x0889
    api.far_dword_write(elem.disp(0x1e), doc6.unwrap_or(0)); // asm 0x088f-0x089e
    api.far_dword_write(elem.disp(0x1a), doca.unwrap_or(0)); // asm 0x08a3-0x08b2
    api.elem_arm_10f8_07bc(handle); // asm 0x08b7-0x08bd
    let ret = flush_rename_16a8(api, this, sf, errbuf); // asm 0x08c5-0x08d0
    api.show_save_10f8_0d7b_p(handle, ret); // asm 0x08d3-0x08db
    api.buf_save_10c0_0e7f_3(buf, 2, handle); // asm 0x08e9-0x08f2
    (ax, dx) // asm 0x0901/0x0902 `pop ax; pop dx`
}

/// `FUN_1028_090a(this, hdr: far)` — show open (asm 1028:0x090a-0x09ca;
/// decomp 8533-8643). Copies the 0x106-byte header into this+0x11, then
/// the api +0x504 verb (mode 3, retry mode 1); a second failure raises
/// through 11a8:0d36 + 11b0:18c9 (desc far 1028:0x17e5, abort words
/// 0x17b5/0x17b5). `errbuf` = the body's ss:[bp-0x110] frame slot.
/// Returns the success byte 1 (asm 0x091d `[bp-3] = 1`, never cleared —
/// the failure path aborts).
pub fn show_open_090a(api: &mut dyn Seg1028Api, this: Far, hdr: Far, errbuf: Far) -> u8 {
    api.far_copy_47c9(hdr, this.disp(0x11), 0x106); // asm 0x0921-0x0934
    let mut si = api.api_show_open_504(hdr, 3, this.disp(0xf)); // asm 0x0939-0x0954
    if si != 0 {
        si = api.api_show_open_504(hdr, 1, this.disp(0xf)); // asm 0x095d-0x0978
    }
    if si != 0 {
        api.raise_11a8_0d36(errbuf, this.disp(0x11), si, Far { off: 0x17e5, seg: SEG_1028_PARA }); // asm 0x0981-0x09a4
        api.abort_11b0_18c9(0x17b5, 0x17b5); // asm 0x09ac-0x09bd
    }
    1
}

/// `FUN_1028_09cb(this, flag) -> al` — show close (asm
/// 1028:0x09cb-0x0a4e; decomp 8650-8725): the api +0x508 verb; on
/// failure with `flag != 0` raise 11a8:0d9c (desc 0x185a) + abort
/// 0x182a/0x182a; success byte 0 on the failure path.
pub fn show_close_09cb(api: &mut dyn Seg1028Api, this: Far, sf: &ShowFile, flag: u8, errbuf: Far) -> u8 {
    let mut ok = 1u8; // asm 0x09de `[bp-3] = 1`
    let si = api.api_show_close_508(sf.tag); // asm 0x09e2-0x09f2
    if si != 0 {
        if flag != 0 {
            api.raise_11a8_0d9c(errbuf, this.disp(0x11), si, Far { off: 0x185a, seg: SEG_1028_PARA }); // asm 0x0a01-0x0a24
            api.abort_11b0_18c9(0x182a, 0x182a); // asm 0x0a2c-0x0a38
        }
        ok = 0; // asm 0x0a40
    }
    ok
}

/// `FUN_1028_0b04(this)` — close if open (asm 1028:0x0b04-0x0b39;
/// decomp 8732-8742).
pub fn close_0b04(api: &mut dyn Seg1028Api, this: Far, sf: &mut ShowFile, errbuf: Far) {
    if sf.open != 0 {
        // asm 0x0b1f-0x0b2b: `push cs; call 0x9cb` with (this, 0)
        show_close_09cb(api, this, sf, 0, errbuf);
        sf.open = 0; // asm 0x0b2e-0x0b31
    }
}

/// `FUN_1028_0b7c(this)` — release both object handles and close (asm
/// 1028:0x0b7c-0x0c79; decomp 8754-8793). Each handle: release-size
/// query into the tally, virtual delete (obj, 3), clear.
pub fn release_all_0b7c(api: &mut dyn Seg1028Api, this: Far, sf: &mut ShowFile, errbuf: Far) {
    api.registry_11b0_0000(0, 0x0b56); // asm 0x0b8e-0x0b94
    if sf.doc != Far::NULL {
        let sz = api.release_11b0_030b(sf.doc, 0); // asm 0x0bac-0x0bb4
        api.counter_add(sz as i32); // asm 0x0bbc-0x0bc0
        api.vtbl_delete_0(sf.doc, 3); // asm 0x0bcb-0x0bd9
        sf.doc = Far::NULL; // asm 0x0be6-0x0be9
    }
    if sf.elem != Far::NULL {
        let sz = api.release_11b0_030b(sf.elem, 0); // asm 0x0c05-0x0c0d
        api.counter_add(sz as i32); // asm 0x0c15-0x0c19
        api.vtbl_delete_0(sf.elem, 3); // asm 0x0c24-0x0c32
        sf.elem = Far::NULL; // asm 0x0c3f-0x0c42
    }
    if sf.open != 0 {
        show_close_09cb(api, this, sf, 1, errbuf); // asm 0x0c55-0x0c61
        sf.open = 0; // asm 0x0c64-0x0c67
    }
}

/// `FUN_1028_0cbc(this)` — scene build (asm 1028:0x0cbc-0x0dca; decomp
/// 8799-8868): alloc+ctor both handles, stamp `0x6e`, mirror it into
/// `*doc+0x17`, add the element to its own list, run the preload, clear
/// the open flag.
pub fn scene_build_0cbc(api: &mut dyn Seg1028Api, sf: &mut ShowFile) {
    api.registry_11b0_0000(0, 0x0c96); // asm 0x0cce-0x0cd4
    let mut doc = Far::NULL;
    if let Some(p) = api.alloc_402a(0x2d) {
        api.wave_ctor_1090_025c(p); // asm 0x0cf2-0x0cf8
        api.counter_add(-0xc); // asm 0x0d00
        doc = p;
    }
    sf.doc = doc; // asm 0x0d0e-0x0d1b (stores dx:ax — 0:0 on fail)
    let mut elem = Far::NULL;
    if let Some(p) = api.alloc_402a(0x37) {
        api.elem_ctor_10f8_025c(p); // asm 0x0d38-0x0d3e
        api.counter_add(-0x12); // asm 0x0d46
        elem = p;
    }
    sf.elem = elem; // asm 0x0d54-0x0d61
    sf.state = SHOW_STATE_N; // asm 0x0d65-0x0d68 `+0x117 = 0x6e`
    if sf.doc != Far::NULL {
        // asm 0x0d6f-0x0d84: word [this+0x117] → [bp-0x2a] → *(doc)+0x17
        api.far_word_write(sf.doc.disp(0x17), sf.state);
    }
    api.elem_add_10f8_0a4d_fff(sf.elem, sf.elem, 4); // asm 0x0d88-0x0da5
    preload_all_0498(api); // asm 0x0da8-0x0db2
    sf.open = 0; // asm 0x0db5-0x0db8
}

/// `FUN_1028_0dcb(this, hdr: far)` — open (asm 1028:0x0dcb-0x0e3d;
/// decomp 8849-8869): 090a, set open, create the cursor proxy (+6/+8)
/// and the scene element (+0xa/+0xc), then copy `*doc+0x17` into
/// +0x117. `proxy_buf`/`elem_buf` = the two callees' ss:[bp-0x24]
/// records; `errbuf` = 090a's raise slot.
pub fn open_0dcb(api: &mut dyn Seg1028Api, this: Far, sf: &mut ShowFile, hdr: Far, proxy_buf: Far, elem_buf: Far, errbuf: Far) {
    show_open_090a(api, this, hdr, errbuf); // asm 0x0ddc-0x0dec
    sf.open = 1; // asm 0x0def-0x0df2
    let (ax, dx) = cursor_proxy_0726(api, proxy_buf); // asm 0x0df7-0x0e01
    sf.doc = Far { off: ax, seg: dx }; // asm 0x0e04-0x0e0b
    let (ax, dx) = elements_create_07cd(api, this, sf, elem_buf, errbuf); // asm 0x0e0f-0x0e19
    sf.elem = Far { off: ax, seg: dx }; // asm 0x0e1c-0x0e23
    if let Some(w) = api.far_word_read(sf.doc.disp(0x17)) {
        sf.state = w; // asm 0x0e27-0x0e35
    }
}

/// `FUN_1028_0e3e(this, id, flag)` — stop the sound id (asm
/// 1028:0x0e3e-0x0e96; decomp 8875-8895). The `flag` word ([bp+0xc])
/// is pushed by callers (seg1058's stop passes 1) but never read
/// (DECOMP CORRECTION: the 3-arg 07d1 render is garble).
pub fn sound_stop_0e3e(api: &mut dyn Seg1028Api, this: &ShowFile, id: u16, _flag: u16) {
    let (ax, dx) = api.elem_find_10f8_07d1_2(this.elem, id); // asm 0x0e50-0x0e66
    let elem = Far { off: ax, seg: dx };
    if elem == Far::NULL {
        api.raise_10e0_1a6d(Far {
            off: 0x317,
            seg: DGROUP_SEG,
        }); // asm 0x0e76-0x0e7a
    }
    api.res_release_10c0_136d(elem); // asm 0x0e82-0x0e88
}

/// `FUN_1028_0fdd(this)` — the scene sweep (asm 1028:0x0fdd-0x1004;
/// decomp 8902-8912).
pub fn scene_release_0fdd(api: &mut dyn Seg1028Api, this: &ShowFile) {
    api.elem_sweep_10f8_1736(this.elem); // asm 0x0fee-0x0ff9
}

/// `FUN_1028_1207(this)` — arm the reselect target (asm
/// 1028:0x1207-0x127f; decomp 8919-8943): load the object through the
/// proxy record, set its +0x14 byte, release, save. `buf` = the body's
/// ss:[bp-0x24] record.
pub fn arm_token_1207(api: &mut dyn Seg1028Api, this: &ShowFile, buf: Far) {
    api.registry_11b0_0000(0, 0x11f9); // asm 0x1219-0x121f
    let obj = api.obj_load_10c0_0dd0(buf, this.doc, 0, 3); // asm 0x1229-0x1242
    if let Some(o) = obj {
        if o != Far::NULL {
            api.far_byte_write(o.disp(0x14), 1); // asm 0x1245-0x124f
        }
    }
    api.res_release_10c0_136d(buf); // asm 0x1256-0x1260
    api.buf_save_10c0_0e7f_2(buf, 2); // asm 0x1263-0x126f
}

/// `FUN_1028_1280(this)` — reselect (asm 1028:0x1280-0x132b; decomp
/// 8950-8973): find the element, set `*(*elem+0x16)+0x14 = 1`, release,
/// copy elem+0x1e → *doc+0x19 and elem+0x1a → *doc+0x1d. The elem
/// derefs are unguarded in the binary (inline mark).
pub fn reselect_1280(api: &mut dyn Seg1028Api, this: &ShowFile) {
    if this.doc == Far::NULL {
        api.raise_10e0_1a6d(Far {
            off: 0x369,
            seg: DGROUP_SEG,
        }); // asm 0x129d-0x12a1
    }
    let (eax, edx) = api.elem_find_10f8_07d1_4(this.elem, 0, 4); // asm 0x12a9-0x12bd
    let elem = Far {
        off: eax,
        seg: edx,
    };
    if let Some(t) = api.far_dword_read(elem.disp(0x16)) {
        // asm 0x12c6-0x12cf
        if t != 0 {
            let target = Far {
                off: t as u16,
                seg: (t >> 16) as u16,
            };
            api.far_byte_write(target.disp(0x14), 1); // asm 0x12d1-0x12d8
        }
    }
    api.res_release_10c0_136d(elem); // asm 0x12df-0x12ea
    if let Some(v) = api.far_dword_read(elem.disp(0x1e)) {
        api.far_dword_write(this.doc.disp(0x19), v); // asm 0x12ed-0x1304
    }
    if let Some(v) = api.far_dword_read(elem.disp(0x1a)) {
        api.far_dword_write(this.doc.disp(0x1d), v); // asm 0x1309-0x1320
    }
}

/// `FUN_1028_132c(this, hdr: far)` — translate-out (show save; asm
/// 1028:0x132c-0x1476; decomp 8980-9141). Close, the landed 155f fade,
/// re-open, then the 0x80-byte spool: `10f8:0d7b(elem, 0x80)` +
/// api +0x51c block read; api failure raises 0d9c (ret = the api ax)
/// and a short count raises again with ret = 0xffd9 (-39). The 0x20
/// fill of the 0x80-byte spool (asm 0x1390-0x13a6) is frame-local and
/// host-invisible. `buf0` threads the raise slots of the nested close
/// (09cb's ss:[bp-0x10e]), the re-open (090a's ss:[bp-0x110]) and the
/// first raise (ss:[bp-0x190]); `buf1` = the short-count raise slot
/// (ss:[bp-0x29a]); `spool` = ss:[bp-0x86].
pub fn translate_out_132c(api: &mut dyn Seg1028Api, this: Far, sf: &mut ShowFile, hdr: Far, buf0: Far, buf1: Far, spool: Far) {
    if sf.open != 0 {
        show_close_09cb(api, this, sf, 1, buf0); // asm 0x134a-0x1356
        sf.open = 0; // asm 0x1359-0x135c
    }
    api.fade_in_155f(this, hdr); // asm 0x1361-0x1372
    show_open_090a(api, this, hdr, buf0); // asm 0x1375-0x1385
    sf.open = 1; // asm 0x1388-0x138b
    let mut count: u32 = 0x80; // asm 0x1390 `mov dword [bp-6], 0x80`
    api.show_save_10f8_0d7b_d(sf.elem, 0x80); // asm 0x13a8-0x13be
    let (di, written) = api.api_read_block_51c(spool, count, sf.tag); // asm 0x13c1-0x13dc
    count = written;
    if di != 0 {
        api.raise_11a8_0d9c(buf0, this.disp(0x11), di, Far { off: 0x185a, seg: SEG_1028_PARA }); // asm 0x13e5-0x1408
        api.abort_11b0_18c9(0x182a, 0x182a); // asm 0x1410-0x1421
    }
    if count != 0x80 {
        // asm 0x1424 `cmp dword [bp-6], 0x80`; `je 0x146e`
        api.raise_11a8_0d9c(buf1, this.disp(0x11), 0xffd9, Far { off: 0x185a, seg: SEG_1028_PARA }); // asm 0x142e-0x1452 (push -0x27)
        api.abort_11b0_18c9(0x182a, 0x182a); // asm 0x145a-0x146b
    }
}

/// `FUN_1028_1626(this) -> al` — the reopen query (asm
/// 1028:0x1626-0x16a7; decomp 9281-9314): when open, copy the header
/// out, api +0x504 (mode 3, out-word at [bp-6]); failure falls to
/// +0x508 with the out word; returns whether nothing failed.
/// `hdrbuf` = ss:[bp-0x10c], `out` = ss:[bp-6].
pub fn reopen_query_1626(api: &mut dyn Seg1028Api, this: Far, sf: &ShowFile, hdrbuf: Far, out: Far) -> bool {
    if sf.open == 0 {
        return false; // asm 0x163d-0x1645 ([bp-3] stays 0)
    }
    api.far_copy_47c9(this.disp(0x11), hdrbuf, 0x106); // asm 0x1647-0x165a
    let mut si = api.api_show_open_504(hdrbuf, 3, out); // asm 0x165f-0x1675
    if si == 0 {
        // asm 0x167e-0x168a: push [bp-6] (the out word)
        let h = api.far_word_read(out).unwrap_or(0);
        si = api.api_show_close_508(h);
    }
    si == 0 // asm 0x168f-0x169a
}

/// `FUN_1028_16a8(this) -> dx:ax` — flush/rename (asm
/// 1028:0x16a8-0x1725; decomp 9321-9408): api +0x50c writes the out
/// dword at [bp-6]; a nonzero low word raises 0d36 (desc 0x17e5) +
/// abort 0x17b5/0x17b5. `errbuf` = ss:[bp-0x110].
pub fn flush_rename_16a8(api: &mut dyn Seg1028Api, this: Far, sf: &ShowFile, errbuf: Far) -> u32 {
    let v = api.api_flush_50c(sf.tag); // asm 0x16bb-0x16d3
    if (v as u16) != 0 {
        api.raise_11a8_0d36(errbuf, this.disp(0x11), v as u16, Far { off: 0x17e5, seg: SEG_1028_PARA }); // asm 0x16d9-0x16fc
        api.abort_11b0_18c9(0x17b5, 0x17b5); // asm 0x1704-0x1715
    }
    v // asm 0x1718-0x171b `mov dx,[bp-4]; mov ax,[bp-6]`
}

// =====================================================================
// seg 0x1170 — the theater cast-slot family
// =====================================================================

/// The citing-segment selector para (the additive-fixup law pinned for
/// this segment; no modeled class store lives here).
pub const SEG_1170_PARA: u16 = 0x1170;

/// The theater/cast-slot object (`this`): a small header plus the
/// 4-byte-stride slot table. Slot i lives at base+i*4: art far at
/// +0x82, voice far at +0x9e, the +0xb6 dword and the +0xd2 dword per
/// slot (the caps differ: arts 7 slots — 1d5a/0d16 loops — voices 6
/// slots — 154f/0d16 loops). The object's far identity is the `base:
/// Far` threaded next to the struct.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct CastSlots {
    /// +0x14 — the 0b88 kind word (`cmp ax,1`).
    pub w14: u16,
    /// +0x18 — the pending-op counter the 1bfa/1c5b slider drives
    /// (signed `cmp ... 0 / jg` in 18f9).
    pub w18: i16,
    /// +0x1a — the 1897 word (the 1838 family base).
    pub w1a: u16,
    /// +0x2f — the 0b88 latch byte.
    pub b2f: u8,
    /// +0x82 + i*4 — the seven art slot fars (0d16/0e01/1d5a/1e55/1b03).
    pub arts: [Far; 7],
    /// +0x9e + i*4 — the six voice slot fars (0d16/0e01/154f/164a).
    pub voices: [Far; 6],
    /// +0xb6 + i*4 — the per-slot id dword (1e55).
    pub b6: [u32; 7],
    /// +0xd2 + i*4 — the per-slot id dword (164a).
    pub d2: [u32; 7],
}

/// Every external effect of the seg-0x1170 bodies, one method per exact
/// pushed-arg shape. Unwired by design; tests drive a recording impl.
pub trait Seg1170Api {
    /// `FUN_1000_402a(bytes) -> dx:ax` — far alloc (`push 0x15` @0x1757
    /// and @0x1f24 are this segment's only allocs).
    fn alloc_402a(&mut self, size: u16) -> Option<Far>;
    /// `ss:0x10` tally — `+= movzx ax` of [`Self::release_11b0_030b`]
    /// (154f @0x15bf, 1d5a @0x1dca), `-3` per `1060:0186` draw (164a
    /// @0x179c, 1e55 @0x1f69).
    fn counter_add(&mut self, delta: i32);
    /// `FUN_11b0_0000(ax=0, bx=descriptor)` (0b88:0x0b7a, 154f:0x1539,
    /// 164a:0x1634, 1d5a:0x1d44, 1e55:0x1e3f).
    fn registry_11b0_0000(&mut self, ax: u16, bx: u16);
    /// `FUN_11b0_030b(obj, 0) -> ax` — release size query (154f
    /// @0x15b3, 1d5a @0x1dbe).
    fn release_11b0_030b(&mut self, obj: Far, mode: u16) -> u16;
    /// Virtual-destructor dispatch with (obj, 3) (154f @0x15ca-0x15d8,
    /// 1d5a @0x1dd5-0x1de3).
    fn vtbl_delete_0(&mut self, obj: Far, mode: u16);

    // ---- far memory ----
    fn far_word_read(&mut self, at: Far) -> Option<u16>;
    fn far_dword_read(&mut self, at: Far) -> Option<u32>;
    fn far_word_write(&mut self, at: Far, v: u16);
    fn far_dword_write(&mut self, at: Far, v: u32);
    fn far_byte_write(&mut self, at: Far, v: u8);

    // ---- MAIN16 api object ----
    /// Slot +0x34 — the theater verb: `([sub+8], [sub+0xa], kind)` —
    /// kind 0x3b9 (0d16 @0x0d4a) or 1 (0e01 @0x0e34); 6-byte cleanup.
    fn api_theater_34(&mut self, w8: u16, w_a: u16, kind: u16);

    // ---- cross-segment calls ----
    /// `FUN_1058_1a58(at, 1)` — the toggle apply (0d16 @0x0d65 et al.).
    /// Cross-ref [`crate::seg1058::toggle_apply_1a58`].
    fn toggle_apply_1058_1a58(&mut self, at: Far, flag: u16);
    /// `FUN_1058_1b29(at)` — the toggle drop (0e01 @0x0e4d et al.).
    fn toggle_drop_1058_1b29(&mut self, at: Far);
    /// `FUN_1060_0315(at, 1)` — repaint selector (0d16 loops, 164a
    /// @0x1820, 1e55 @0x1ff8).
    fn repaint_1060_0315(&mut self, at: Far, one: u16);
    /// `FUN_1060_040f(at)` — hide selector (0e01 @0x0eb9 et al.).
    fn hide_1060_040f(&mut self, at: Far);
    /// `FUN_1060_0563(at, flag)` — THE MIRROR SETTER (164a @0x17e2,
    /// 1e55 @0x1fba). Cross-ref player.rs.
    fn mirror_set_1060_0563(&mut self, at: Far, flag: u16);
    /// `FUN_1060_034b(at, flag)` — the slot selector (164a @0x1802,
    /// 1e55 @0x1fda).
    fn selector_1060_034b(&mut self, at: Far, flag: u16);
    /// `FUN_1060_0186(new, at, d, a4, a5, a6, a7, a8)` — the 11-word
    /// draw (164a @0x1794, 1e55 @0x1f61; 0x16 cleanup + tally -3).
    fn draw_1060_0186(
        &mut self,
        new: Far,
        at: Far,
        d: u32,
        a4: u16,
        a5: u16,
        a6: u16,
        a7: u16,
        a8: u16,
    );
    /// `FUN_1068_0dfc(key) -> dx:ax` — the DB record fetch (1e55
    /// @0x1ebd).
    fn fetch_1068_0dfc(&mut self, key: u16) -> (u16, u16);
    /// `FUN_1068_0e28() -> ax` — the registry count (2101 @0x2113).
    fn cast_count_1068_0e28(&mut self) -> u16;
    /// `FUN_1058_0641(0, 1) -> dx:ax` — the sound play, 1-word cleanup
    /// residue healed by the next frame (18f9 @0x1a3e).
    fn snd_play_1058_0641(&mut self, zero: u16, one: u16) -> (u16, u16);
    /// `FUN_1150_0362(at, v: dx:ax dword)` — the layout apply (18f9
    /// @0x1a57, 10-byte cleanup including the 0641 residue word).
    fn layout_1150_0362_d(&mut self, at: Far, v: u32);
    /// `FUN_1150_0362(at, rec: far dword, 1)` — the layout apply with
    /// the trailing one (18f9 @0x1a96).
    fn layout_1150_0362_p1(&mut self, at: Far, p: Far, one: u16);
    /// `FUN_1138_0cad(at) -> dx:ax` — the narrator fetch (18f9
    /// @0x19f3 and the re-fetch @0x1a25).
    fn narr_fetch_1138_0cad(&mut self, at: Far) -> (u16, u16);
    /// `FUN_1178_108d() -> ax` — the tag fetch (1876 @0x1888).
    fn tag_fetch_1178_108d(&mut self) -> u16;
    /// `FUN_1178_105f(w, 0) -> dx:ax` — the run (164a @0x16b2).
    fn run_1178_105f(&mut self, w: u16, zero: u16) -> (u16, u16);
    /// `FUN_1178_1d80(at, w)` — the kind shift (0b88 @0x0bc0).
    fn kindshift_1178_1d80(&mut self, at: Far, w: u16);
    /// `FUN_1108_10a6(at, text)` — the label text set (1087 @0x10d5).
    fn text_set_1108_10a6(&mut self, at: Far, text: Far);
    /// `FUN_1148_1db5(at, 0: dword) -> dx:ax` — the roster release
    /// (1087 @0x10b9, 164a @0x16ce, 1c97 @0x1cd2, 0b88 @0x0bd3).
    fn roster_release_1148_1db5(&mut self, at: Far, zero: u32) -> (u16, u16);
    /// `FUN_1148_1e81(at, w2106, buf)` — the insert (0b88 @0x0c2d).
    fn insert_1148_1e81(&mut self, at: Far, w: u16, buf: Far);
    /// `FUN_1148_3be5(at, a, b)` — the pair list (0b88 @0x0c7f/0x0c99).
    fn list_1148_3be5(&mut self, at: Far, a: Far, b: Far);
    /// `FUN_1148_3c46(at, d, 0x12, out)` — the update (0b88 @0x0cb5).
    fn update_1148_3c46(&mut self, at: Far, d: u32, tag: u16, out: Far);
    /// `FUN_1148_3b9d(at, d1, d2)` — the append (0b88 @0x0cd1).
    fn append_1148_3b9d(&mut self, at: Far, d1: u32, d2: u32);
    /// `FUN_1088_0315(buf)` — the guard enter (0b88 @0x0baf).
    fn guard_1088_0315(&mut self, buf: Far);
    /// `FUN_1088_0039(buf, 2)` — the guard exit (0b88 @0x0d00).
    fn guard_pop_1088_0039(&mut self, buf: Far, two: u16);
    /// `FUN_1138_0cff(at) -> dx:ax` — the sound query (0b88
    /// @0x0bf8/0x0c49).
    fn snd_query_1138_0cff(&mut self, at: Far) -> (u16, u16);
    /// `FUN_1020_0b5b(set, elem) -> dx:ax` — the membership scan (1c97
    /// @0x1cff; -1 = absent).
    fn member_scan_1020_0b5b(&mut self, set: Far, elem: Far) -> u32;
    /// `FUN_10b8_0ec1(container, sx index: dword) -> dx:ax` — the
    /// RefArrayBase fetch (203d @0x2094/0x20e1).
    fn elem_key_10b8_0ec1(&mut self, container: Far, index: i32) -> (u16, u16);

    // ---- DGROUP scalars ----
    /// The dword at DGROUP:0x2c90 + slot*4 (1e55 @0x1ea2-0x1ead).
    fn dgroup_slot_2c90(&mut self, slot: u16) -> u32;
    /// The dword at DGROUP:0x2cac + slot*4 (164a @0x1697-0x16a2).
    fn dgroup_slot_2cac(&mut self, slot: u16) -> u32;
    /// The word at DGROUP:0x2106 (0b88 @0x0c21).
    fn word_2106(&mut self) -> u16;
    /// The far at DGROUP:0x4f50/0x4f52 (0b88 @0x0bcb et al.).
    fn far_4f50(&mut self) -> Far;
    /// `FUN_1170_1b03(this, slot, flag)` — the landed flip law
    /// (player.rs). 18f9 calls it at asm 0x1a61-0x1a7a with
    /// (this, di-1, flag); the port records the call so the sequence
    /// stays complete.
    fn speak_flip_1b03(&mut self, this: Far, slot: u16, flag: u8);
}

/// `FUN_1170_2122(this) -> ax` — the DB base word at +0x18 (asm
/// 1170:0x2122-0x213d; decomp 33357-33365). `None` = fault-guard.
pub fn base_2122(api: &mut dyn Seg1170Api, this: Far) -> Option<u16> {
    api.far_word_read(this.disp(0x18)) // asm 0x2133-0x2136
}

/// `FUN_1170_2010(this, slot)` inlined — the char-DB key
/// `2122(this) + slot + 1` (asm 1170:0x2010-0x2028; decomp 33278-33286).
/// FUN_1170_2010 is landed in hwh-host::player (the cast law); this
/// module needs the value for the internal call graph (18f9/1e55/203d),
/// so the 1:1 body is inlined here with its cites.
pub fn cast_key(api: &mut dyn Seg1170Api, this: Far, slot: u16) -> Option<u16> {
    let base = base_2122(api, this)?; // asm 0x2021 lcall 2122
    Some(base.wrapping_add(slot).wrapping_add(1)) // asm 0x2023-0x2026
}

/// `FUN_1170_2101() -> ax` — `1068:0e28() - 1` (asm 1170:0x2101-0x2121;
/// decomp 33341-33349). This is the 1bfa/1c5b slider's query far
/// pointer (1170:2101).
pub fn cast_tag_count_2101(api: &mut dyn Seg1170Api) -> u16 {
    api.cast_count_1068_0e28().wrapping_sub(1) // asm 0x2118-0x211a
}

/// `FUN_1170_1876() -> ax` — `1178:108d() - 1` (asm 1170:0x1876-0x1896;
/// decomp 32922-32930).
pub fn limit_1876(api: &mut dyn Seg1170Api) -> u16 {
    api.tag_fetch_1178_108d().wrapping_sub(1) // asm 0x188d-0x188f
}

/// `FUN_1170_1897(this) -> ax` — the word at +0x1a (asm
/// 1170:0x1897-0x18b2; decomp 32938-32944). `None` = fault-guard.
pub fn base_1897(api: &mut dyn Seg1170Api, this: Far) -> Option<u16> {
    api.far_word_read(this.disp(0x1a)) // asm 0x18a8-0x18ab
}

/// `FUN_1170_1838(this, w) -> ax` — the slot-fit probe (asm
/// 1170:0x1838-0x1875; decomp 32900-32914): `1897(this) + w + 0xb`
/// against `1876() + 0xb`; `0xffff` when the sum does not exceed the
/// limit. (The decomp's third parameter is frame garble — see module
/// header.) `None` = fault-guard on the 1897 read.
pub fn tag_find_1838(api: &mut dyn Seg1170Api, this: Far, w: u16) -> Option<i16> {
    let base = base_1897(api, this)?; // asm 0x184a-0x1855
    let si = base.wrapping_add(w).wrapping_add(0xb); // asm 0x1858-0x185e
    let n = limit_1876(api); // asm 0x1861-0x1865
    // asm 0x1868-0x186c: `add ax,0xb; cmp ax,si; jg keep; mov si,-1`
    if n.wrapping_add(0xb) <= si {
        Some(-1)
    } else {
        Some(si as i16)
    }
}

/// `FUN_1170_0a60(this, kind)` — the kind guard (asm 1170:0x0a60-0x0a90;
/// decomp 32299-32308): kind != 1 runs [`show_0e01`].
pub fn kind_wrap_0a60(api: &mut dyn Seg1170Api, this: Far, slots: &mut CastSlots, kind: u16) {
    if kind != 1 {
        // asm 0x0a7d-0x0a88: `push cs; call 0xe01`
        show_0e01(api, this, slots);
    }
}

/// `FUN_1170_0d16(this)` — the repaint clear (asm 1170:0x0d16-0x0e00;
/// decomp 32505-32533): the +0x34 verb with 0x3b9, clear the sub +0xe
/// byte, apply the four toggles with 1, repaint all voice then art
/// slots. `sub` = the theater sub-object at this+0x4b (asm
/// 0x0d29-0x0d35); its derefs are unguarded in the binary (inline mark).
pub fn repaint_0d16(api: &mut dyn Seg1170Api, this: Far, slots: &mut CastSlots) {
    let sub = Far {
        off: this.off.wrapping_add(0x4b),
        seg: this.seg,
    };
    if let (Some(w8), Some(wa)) = (
        api.far_word_read(sub.disp(8)),
        api.far_word_read(sub.disp(0xa)),
    ) {
        api.api_theater_34(w8, wa, 0x3b9); // asm 0x0d38-0x0d4e
    }
    api.far_byte_write(sub.disp(0xe), 0); // asm 0x0d51-0x0d54
    for d in [0x5au16, 0x64, 0x6e, 0x78] {
        api.toggle_apply_1058_1a58(
            Far {
                off: this.off.wrapping_add(d),
                seg: this.seg,
            },
            1,
        ); // asm 0x0d59-0x0da6
    }
    for i in 0..6u16 {
        api.repaint_1060_0315(slots.voices[i as usize], 1); // asm 0x0dad-0x0dcf
    }
    for i in 0..7u16 {
        api.repaint_1060_0315(slots.arts[i as usize], 1); // asm 0x0dd5-0x0df7
    }
}

/// `FUN_1170_0e01(this)` — the show path (asm 1170:0x0e01-0x0f0a; decomp
/// 32541-32574): the +0x34 verb with kind 1, drop the toggles, hide the
/// nonzero voice/art slots through `1060:040f`.
pub fn show_0e01(api: &mut dyn Seg1170Api, this: Far, slots: &mut CastSlots) {
    let sub = Far {
        off: this.off.wrapping_add(0x4b),
        seg: this.seg,
    }; // asm 0x0e14-0x0e20
    if let (Some(w8), Some(wa)) = (
        api.far_word_read(sub.disp(8)),
        api.far_word_read(sub.disp(0xa)),
    ) {
        api.api_theater_34(w8, wa, 1); // asm 0x0e23-0x0e38
    }
    api.far_byte_write(sub.disp(0xe), 0); // asm 0x0e3b-0x0e3e
    for d in [0x5au16, 0x64, 0x6e, 0x78] {
        api.toggle_drop_1058_1b29(Far {
            off: this.off.wrapping_add(d),
            seg: this.seg,
        }); // asm 0x0e43-0x0e88
    }
    for i in 0..6u16 {
        let v = slots.voices[i as usize];
        if let (Some(lo), Some(hi)) = (api.far_word_read(v), api.far_word_read(v.disp(2))) {
            if (lo | hi) != 0 {
                api.hide_1060_040f(v); // asm 0x0e8f-0x0ebf
            }
        }
    }
    for i in 0..7u16 {
        let a = slots.arts[i as usize];
        if let (Some(lo), Some(hi)) = (api.far_word_read(a), api.far_word_read(a.disp(2))) {
            if (lo | hi) != 0 {
                api.hide_1060_040f(a); // asm 0x0ecb-0x0f01
            }
        }
    }
}

/// `FUN_1170_1087(this)` — the reset (asm 1170:0x1087-0x10ed; decomp
/// 32584-32639): clear +0x18/+0x1a, release the doc roster, set the
/// +0x1c label to DGROUP:0x2cc6, then 1d5a + 154f.
pub fn reset_1087(api: &mut dyn Seg1170Api, this: Far, slots: &mut CastSlots) {
    slots.w18 = 0; // asm 0x1099-0x109c `mov word es:[bx+0x18], 0`
    slots.w1a = 0; // asm 0x10a2-0x10a5
    if let Some(doc) = api.far_dword_read(this.disp(8)) {
        // asm 0x10ab-0x10b9: the far at this+8, `push dword 0`
        let _ = api.roster_release_1148_1db5(
            Far {
                off: doc as u16,
                seg: (doc >> 16) as u16,
            },
            0,
        );
    }
    api.text_set_1108_10a6(
        Far {
            off: this.off.wrapping_add(0x1c),
            seg: this.seg,
        },
        Far {
            off: 0x2cc6,
            seg: DGROUP_SEG,
        },
    ); // asm 0x10c7-0x10da
    release_arts_1d5a(api, this, slots); // asm 0x10de-0x10e2 `push cs; call 0x1d5a`
    release_voices_154f(api, this, slots); // asm 0x10e3-0x10e4 `push cs; call 0x154f`
}

/// `FUN_1170_1355(target: far, up, step, query, notify)` — the
/// RefArrayBase slider (asm 1170:0x1355-0x13b4; decomp 32648-32672).
/// The asm adds/subtracts `step` at the far cell (`add/sub word
/// es:[bx],si`, 0x1370-0x137b), snaps against `query()`'s
/// `(v/step)*step`, floors at 0, and calls `notify()`. `target` models
/// the far cell; `query`/`notify` are the far code pointers at
/// [bp+0x12]/[bp+0x16] — always `1170:2101` and `1170:1d5a` from this
/// segment (1bfa/1c5b).
pub fn slider_1355(
    api: &mut dyn Seg1170Api,
    target: &mut i16,
    up: u8,
    step: u16,
    query: fn(&mut dyn Seg1170Api) -> u16,
    notify: &mut dyn FnMut(&mut dyn Seg1170Api),
) {
    slider_step(api, target, up, step, query);
    notify(api); // asm 0x013ad `lcall [bp+0x16]`
}

/// The 0x1355 body without the notify tail (the 1bfa/1c5b notify is
/// this module's `1d5a`, which needs the slots — kept call-site for
/// borrow clarity; the pushed far code pointers are unchanged).
fn slider_step(
    api: &mut dyn Seg1170Api,
    target: &mut i16,
    up: u8,
    step: u16,
    query: fn(&mut dyn Seg1170Api) -> u16,
) {
    if up != 0 {
        *target = target.wrapping_add(step as i16); // asm 0x01370 `add`
    } else {
        *target = target.wrapping_sub(step as i16); // asm 0x01378 `sub`
    }
    // asm 0x0137e-0x01384: `lcall [bp+0x12]; cdq; idiv si; imul si`
    let v = query(api) as i16;
    let snapped = (v / step as i16) * step as i16;
    if snapped < *target {
        // asm 0x0138e-0x01399: re-query and store
        let v = query(api) as i16;
        let snapped = (v / step as i16) * step as i16;
        *target = snapped;
    }
    if *target < 0 {
        *target = 0; // asm 0x0139c-0x013a8
    }
}

/// `FUN_1170_1bfa(this)` — decrement the pending counter by one step of
/// 7 and notify 1d5a (asm 1170:0x1bfa-0x1c35; decomp 33057-33066): the
/// pushed far code pointers are 1170:2101 (query) and 1170:1d5a
/// (notify), flag 0, target this+0x18 (modeled as [`CastSlots::w18`]).
pub fn release_one_1bfa(api: &mut dyn Seg1170Api, this: Far, slots: &mut CastSlots) {
    slider_step(api, &mut slots.w18, 0, 7, cast_tag_count_2101);
    release_arts_1d5a(api, this, slots); // the 1d5a notify call
}

/// `FUN_1170_1c5b(this)` — the incrementing twin (asm
/// 1170:0x1c5b-0x1c96; decomp 33075-33084): step +7, notify 1d5a.
pub fn release_scan_1c5b(api: &mut dyn Seg1170Api, this: Far, slots: &mut CastSlots) {
    slider_step(api, &mut slots.w18, 1, 7, cast_tag_count_2101);
    release_arts_1d5a(api, this, slots); // the 1d5a notify call
}

/// `FUN_1170_154f()` — release the six voice slots (asm
/// 1170:0x154f-0x1625; decomp 32679-32712), then 164a per slot.
pub fn release_voices_154f(api: &mut dyn Seg1170Api, this: Far, slots: &mut CastSlots) {
    api.registry_11b0_0000(0, 0x1539); // asm 0x1562-0x1568
    for i in 0..6u16 {
        let v = slots.voices[i as usize];
        if v != Far::NULL {
            // asm 0x0157d-0x01587: (w9e | wA0) != 0
            let sz = api.release_11b0_030b(v, 0); // asm 0x015ab-0x015b3
            api.counter_add(sz as i32); // asm 0x015bb-0x015bf
            api.vtbl_delete_0(v, 3); // asm 0x015ca-0x015d8
            slots.voices[i as usize] = Far::NULL; // asm 0x015f0-0x015f7
        }
        load_slot_164a(api, this, slots, i); // asm 0x15fe-0x160c (DAT_11c0_2c8c, si)
    }
}

/// `FUN_1170_1d5a()` — release the seven art slots (asm
/// 1170:0x1d5a-0x1e30; decomp 33170-33203), then 1e55 per slot.
pub fn release_arts_1d5a(api: &mut dyn Seg1170Api, this: Far, slots: &mut CastSlots) {
    api.registry_11b0_0000(0, 0x1d44); // asm 0x1d6d-0x1d73
    for i in 0..7u16 {
        let a = slots.arts[i as usize];
        if a != Far::NULL {
            let sz = api.release_11b0_030b(a, 0); // asm 0x01db6-0x01dbe
            api.counter_add(sz as i32); // asm 0x01dc6-0x01dca
            api.vtbl_delete_0(a, 3); // asm 0x01dd5-0x01de3
            slots.arts[i as usize] = Far::NULL; // asm 0x01dfb-0x01e02
        }
        load_slot_1e55(api, this, slots, i); // asm 0x1e09-0x1e17
    }
}

/// `FUN_1170_164a(this, slot)` — reload the voice slot (asm
/// 1170:0x164a-0x1837; decomp 33213-33270): probe the fit (1838), fetch
/// the doc roster, draw through `1060:0186` with the DGROUP:0x2cac
/// dword, store the new art into the VOICE table (+0x9e/+0xa0), mirror,
/// select, repaint. DECOMP CORRECTION: the draw-id triple is
/// `(w*10+2, w*10+3, w*10+3)` / `(5, 6, 5)` — see module header.
pub fn load_slot_164a(api: &mut dyn Seg1170Api, this: Far, slots: &mut CastSlots, slot: u16) {
    api.registry_11b0_0000(0, 0x1634); // asm 0x1661-0x1667
    let resid = match tag_find_1838(api, this, slot) {
        Some(r) => r, // asm 0x166c-0x167b
        None => return, // fault-guard (1838's 1897 read)
    };
    let d2 = slots.d2[slot as usize]; // asm 0x01688-0x0168e
    let p2cac = api.dgroup_slot_2cac(slot); // asm 0x1692-0x16a2
    let has;
    let mut flip = false;
    let (a4, a5, a6): (i16, i16, i16);
    if resid == -1 {
        has = false;
        // asm 0x1737-0x174f: [bp-0x3c]=5, [bp-0x34]=5, [bp-0x38]=6
        a4 = 5; // [bp-0x34]
        a5 = 6; // [bp-0x38]
        a6 = 5; // [bp-0x3c]
    } else {
        let (ax, dx) = api.run_1178_105f(resid as u16, 0); // asm 0x16ad-0x16b7
        let rec = Far { off: ax, seg: dx };
        let doc = match api.far_dword_read(this.disp(8)) {
            Some(d) => Far {
                off: d as u16,
                seg: (d >> 16) as u16,
            },
            None => return, // fault-guard (asm 0x16c3 derefs)
        };
        let _ = api.roster_release_1148_1db5(doc, 0); // asm 0x016c0-0x016d3
        has = true; // asm 0x16dc
        // asm 0x16e0-0x16f7: les bx,[doc]; les bx,es:[bx+0x64]; ax=[bx+4]
        if let Some(t) = api.far_dword_read(doc.disp(0x64)) {
            let t = Far {
                off: t as u16,
                seg: (t >> 16) as u16,
            };
            if let Some(w) = api.far_word_read(t.disp(4)) {
                flip = w == resid as u16; // asm 0x16eb-0x16f7
            }
        }
        let n = match api.far_word_read(rec.disp(8)) {
            Some(n) => n,
            None => return, // fault-guard (asm 0x16fd)
        };
        // asm 0x16fa-0x172f: imul 0xa, +3/+2/+3, cwde
        a6 = n.wrapping_mul(10).wrapping_add(3) as i16; // [bp-0x3c]
        a4 = n.wrapping_mul(10).wrapping_add(2) as i16; // [bp-0x34]
        a5 = n.wrapping_mul(10).wrapping_add(3) as i16; // [bp-0x38]
    }
    let new = api.alloc_402a(0x15); // asm 0x1757-0x1769
    if let Some(p) = new {
        // asm 0x1770-0x1799: draw(new, this+4, d2, [bp-0x34], [bp-0x38],
        // [bp-0x3c], word 2cac, word 2cae)
        api.draw_1060_0186(
            p,
            Far {
                off: this.off.wrapping_add(4),
                seg: this.seg,
            },
            d2,
            a4 as u16,
            a5 as u16,
            a6 as u16,
            p2cac as u16,
            (p2cac >> 16) as u16,
        );
        api.counter_add(-3); // asm 0x179c
    }
    // asm 0x17aa-0x17bf: store to this+slot*4+0x9e/+0xa0 — the VOICE
    // slot table (the dx:ax pair is 0:0 on alloc failure).
    let stored = new.unwrap_or(Far::NULL);
    slots.voices[slot as usize] = stored;
    if has {
        api.mirror_set_1060_0563(stored, flip as u16); // asm 0x17ca-0x17e7
    }
    api.selector_1060_034b(stored, has as u16); // asm 0x17ea-0x1807
    api.repaint_1060_0315(stored, 1); // asm 0x180a-0x1825
}

/// `FUN_1170_1e55(this, slot)` — reload the art slot (asm
/// 1170:0x1e55-0x200f; decomp 33213-33270): DB fetch with the ×1000 id
/// triple, fallback (7, 8, 8), draw with the DGROUP:0x2c90 dword, store
/// into the ART table (+0x82/+0x84), mirror via 1c97, select, repaint.
pub fn load_slot_1e55(api: &mut dyn Seg1170Api, this: Far, slots: &mut CastSlots, slot: u16) {
    api.registry_11b0_0000(0, 0x1e3f); // asm 0x1e6c-0x1e72
    let key = match cast_key(api, this, slot) {
        Some(k) => k, // asm 0x1e77-0x1e86 (the 2010 call)
        None => return, // fault-guard
    };
    let b6 = slots.b6[slot as usize]; // asm 0x018e-0x0199
    let p2c90 = api.dgroup_slot_2c90(slot); // asm 0x019d-0x01ad
    let count = cast_tag_count_2101(api); // asm 0x1eb0-0x1eb5
    let has;
    let (a4, a5, a6): (i16, i16, i16);
    if (count as i16) < key as i16 {
        // asm 0x1eb5 `cmp ax,[bp-0x26]; jl 0x1f08` → fallback
        has = false;
        // asm 0x1f08-0x1f1c: [bp-0x3c]=8, [bp-0x34]=7, [bp-0x38]=8
        a4 = 7; // [bp-0x34]
        a5 = 8; // [bp-0x38]
        a6 = 8; // [bp-0x3c]
    } else {
        let (ax, dx) = api.fetch_1068_0dfc(key); // asm 0x1eba-0x1ec2
        let rec = Far { off: ax, seg: dx };
        has = true; // asm 0x1ecb
        let n = match api.far_word_read(rec.disp(8)) {
            Some(n) => n,
            None => return, // fault-guard (asm 0x1ed2)
        };
        // asm 0x1ed2-0x1efe: imul 0x3e8 (+1/+0/+1), cwde
        a6 = n.wrapping_mul(0x3e8).wrapping_add(1) as i16; // [bp-0x3c]
        a4 = n.wrapping_mul(0x3e8) as i16; // [bp-0x34]
        a5 = n.wrapping_mul(0x3e8).wrapping_add(1) as i16; // [bp-0x38]
    }
    let new = api.alloc_402a(0x15); // asm 0x1f24-0x1f36
    if let Some(p) = new {
        // asm 0x1f3d-0x1f66: draw(new, this+4, b6, [bp-0x34], [bp-0x38],
        // [bp-0x3c], word 2c90, word 2c92)
        api.draw_1060_0186(
            p,
            Far {
                off: this.off.wrapping_add(4),
                seg: this.seg,
            },
            b6,
            a4 as u16,
            a5 as u16,
            a6 as u16,
            p2c90 as u16,
            (p2c90 >> 16) as u16,
        );
        api.counter_add(-3); // asm 0x1f69
    }
    // asm 0x1f77-0x1f8c: store to this+slot*4+0x82/+0x84 (0:0 on fail)
    let stored = new.unwrap_or(Far::NULL);
    slots.arts[slot as usize] = stored;
    if has {
        let flip = member_1c97(api, this, slot); // asm 0x1f97-0x1fa2
        api.mirror_set_1060_0563(stored, flip); // asm 0x1fa5-0x1fbf
    }
    api.selector_1060_034b(stored, has as u16); // asm 0x1fc2-0x1fdf
    api.repaint_1060_0315(stored, 1); // asm 0x1fe2-0x1ffd
}

/// `FUN_1170_1c97(this, slot) -> al` — the opening-token membership
/// probe (asm 1170:0x1c97-0x1d35; decomp 33095-33163): find the slot's
/// element, scan `*(*(this+8)+0x54)` for it through `1020:0b5b`;
/// present iff the scan is not -1. (The player.rs initial-facing law
/// folds this predicate; this is the 1:1 body.)
pub fn member_1c97(api: &mut dyn Seg1170Api, this: Far, slot: u16) -> u16 {
    let elem = find_elem_203d(api, this, slot); // asm 0x1cad-0x1cbe
    // asm 0x1cc4-0x1cdd: 1db5(*(this+8), dword 0)
    let doc = match api.far_dword_read(this.disp(8)) {
        Some(d) => Far {
            off: d as u16,
            seg: (d >> 16) as u16,
        },
        None => return 0, // fault-guard (asm 0x1cc7 derefs)
    };
    let _ = api.roster_release_1148_1db5(doc, 0);
    if elem == Far::NULL {
        return 0; // asm 0x1ce0-0x1ce5, 0x1d22
    }
    let r = api.member_scan_1020_0b5b(doc.disp(0x54), elem); // asm 0x1cef-0x1d04
    if r == 0xffff_ffff {
        0 // asm 0x1d10-0x1d1b
    } else {
        1 // asm 0x1d16
    }
}

/// `FUN_1170_203d(this, w) -> dx:ax` — the element-by-key scan (asm
/// 1170:0x203d-0x20f4; decomp 33294-33334): scan `*(*(this+8)+8)`'s
/// list for `+0x17 == 2010(this, w)`; re-fetch and return the winner,
/// else 0:0.
pub fn find_elem_203d(api: &mut dyn Seg1170Api, this: Far, w: u16) -> Far {
    // asm 0x2051-0x205f: container = *(this+8) with off += 8
    let container = match api.far_dword_read(this.disp(8)) {
        Some(d) => Far {
            off: (d as u16).wrapping_add(8),
            seg: (d >> 16) as u16,
        },
        None => return Far::NULL, // fault-guard
    };
    let key = match cast_key(api, this, w) {
        Some(k) => k, // asm 0x2065-0x2075 (the 2010 call)
        None => return Far::NULL,
    };
    let count = match api.far_dword_read(container.disp(4)) {
        Some(c) => c,
        None => return Far::NULL, // asm 0x20b5-0x20c1 derefs
    };
    let mut found = false;
    let mut keep: u16 = 0;
    let mut i: u16 = 0;
    // asm 0x207c-0x20c7: while sx(si) < count && !found
    while (i as i16 as i32) < count as i32 && !found {
        let (ax, dx) = api.elem_key_10b8_0ec1(container, i as i16 as i32); // asm 0x208a-0x2099
        let e = Far { off: ax, seg: dx };
        if let Some(k) = api.far_word_read(e.disp(0x17)) {
            if k == key {
                found = true; // asm 0x20ae
                keep = i; // asm 0x20b2
            }
        }
        i += 1;
    }
    if found {
        let (ax, dx) = api.elem_key_10b8_0ec1(container, keep as i16 as i32); // asm 0x20cf-0x20e6
        Far { off: ax, seg: dx }
    } else {
        Far::NULL // asm 0x20f4+
    }
}

/// `FUN_1170_18f9(this, rec: far, flag)` — the speech slot wait (asm
/// 1170:0x18f9-0x1aa6; decomp 32952-33017): the seven-slot key scan,
/// the drain (`1bfa` while +0x18 > 0, then the `203d` scan with the
/// `1c5b` wrap at 7), the narrator recursion, and the 0641+0362 /
/// 1b03+0362 tails.
pub fn slot_wait_18f9(api: &mut dyn Seg1170Api, this: Far, slots: &mut CastSlots, rec: Far, flag: u8) {
    let mut key = match api.far_word_read(rec.disp(0x17)) {
        Some(k) => k, // asm 0x190d-0x1914
        None => return, // fault-guard
    };
    // the last scan's match slot — the asm's `di - 1` for the 1b03 tail
    let mut match_slot: u16 = 0;
    let mut found;
    loop {
        // asm 0x192a-0x1952: the seven-slot key scan; di holds the
        // post-increment index, so the match slot is di-1
        found = false;
        let mut di: u16 = 0;
        while di < 7 && !found {
            if cast_key(api, this, di) == Some(key) {
                found = true; // asm 0x1944
                match_slot = di;
            }
            di += 1;
        }
        // asm 0x1954-0x196d: *(rec+0x17) == 0 → found, key = 0
        if api.far_word_read(rec.disp(0x17)) == Some(0) {
            found = true;
            key = 0;
        }
        if !found {
            // asm 0x1978-0x1990: while *(this+0x18) > 0 → 1bfa
            while slots.w18 > 0 {
                release_one_1bfa(api, this, slots);
            }
            // asm 0x1992-0x19c9: the 203d scan with the >=7 1c5b wrap
            let mut si: u16 = 0;
            loop {
                let p = find_elem_203d(api, this, si);
                if p == rec {
                    break;
                }
                si += 1;
                if si >= 7 {
                    release_scan_1c5b(api, this, slots); // asm 0x199c-0x19a7
                    si = 0;
                }
            }
        }
        // asm 0x19cb-0x19cf: repeat while !found
        if found {
            break;
        }
    }
    // asm 0x19d3-0x1a5f: the *(rec+0x17) == 0 tail
    if api.far_word_read(rec.disp(0x17)) == Some(0) {
        let (ax, dx) = api.narr_fetch_1138_0cad(this.disp(8)); // asm 0x19e8-0x19fe
        let r1 = Far { off: ax, seg: dx };
        if api.far_word_read(r1.disp(0x17)) != Some(0) {
            // asm 0x1a16-0x1a3b: recurse with DAT_11c0_2c8c, re-fetched
            let (ax2, dx2) = api.narr_fetch_1138_0cad(this.disp(8)); // asm 0x1a1a-0x1a2a
            slot_wait_18f9(
                api,
                this, // the binary passes DGROUP:0x2c8c — the same object
                slots,
                Far {
                    off: ax2,
                    seg: dx2,
                },
                flag,
            );
        }
        let (wax, wdx) = api.snd_play_1058_0641(0, 1); // asm 0x1a3e-0x1a4a
        let v = ((wdx as u32) << 16) | wax as u32;
        api.layout_1150_0362_d(this.disp(8), v); // asm 0x1a4a-0x1a5c
    } else {
        // asm 0x1a61-0x1a7d: found ([bp-5]) → 1b03(this, di-1, flag)
        if found {
            api.speak_flip_1b03(this, match_slot, flag);
        }
        if flag == 0 {
            api.layout_1150_0362_p1(this.disp(8), rec, 1); // asm 0x1a83-0x1a9b
        }
    }
}

/// `FUN_1170_0b88(this, w)` — the full hide path (asm
/// 1170:0x0b88-0x0d15; decomp 32318-32498). `guard` = the frame slot
/// ss:[bp-0x12]; `at38`/`at3c` = the frame dword slots ss:[bp-0x38]/
/// [bp-0x3c] the 1148 list/update calls read and write.
pub fn hide_all_0b88(
    api: &mut dyn Seg1170Api,
    this: Far,
    slots: &mut CastSlots,
    w: u16,
    guard: Far,
    at38: Far,
    at3c: Far,
) {
    api.registry_11b0_0000(0, 0x0b7a); // asm 0x0b9a-0x0ba0
    api.guard_1088_0315(guard); // asm 0x0baa-0x0baf
    api.kindshift_1178_1d80(this, w); // asm 0x0bb7-0x0bc0
    let f4f50 = api.far_4f50(); // asm 0x0bcb-0x0bcf (DGROUP:0x4f50/0x4f52)
    let saved = api.roster_release_1148_1db5(f4f50, 0); // asm 0x0bc8-0x0bd8
    if slots.w14 == 1 {
        // asm 0x0be1-0x0bed
        let q = api.snd_query_1138_0cff(f4f50); // asm 0x0bf0-0x0bfd
        if q == saved {
            slots.b2f = 0; // asm 0x0c0a-0x0c0d
        }
        if slots.b2f == 0 {
            let w2106 = api.word_2106(); // asm 0x0c21
            api.insert_1148_1e81(f4f50, w2106, guard); // asm 0x0c1c-0x0c2d
        }
        if slots.b2f != 0 {
            let q = api.snd_query_1138_0cff(f4f50); // asm 0x0c41-0x0c4e
            if q == saved {
                api.append_1148_3b9d(f4f50, 0, 0); // asm 0x0c5b-0x0cd1 (dword 0, dword 0)
            } else {
                let t34 = Far {
                    off: this.off.wrapping_add(0x34),
                    seg: this.seg,
                };
                let t38 = Far {
                    off: this.off.wrapping_add(0x38),
                    seg: this.seg,
                };
                api.list_1148_3be5(f4f50, t34, t38); // asm 0x0c63-0x0c7f
                api.list_1148_3be5(f4f50, at38, at3c); // asm 0x0c87-0x0c99
                let d38 = api.far_dword_read(at38).unwrap_or(0);
                api.update_1148_3c46(f4f50, d38, 0x12, at3c); // asm 0x0ca1-0x0cba
                let d3c = api.far_dword_read(at3c).unwrap_or(0).wrapping_add(1); // asm 0x0cbd
                api.far_dword_write(at3c, d3c);
                api.append_1148_3b9d(f4f50, d3c, d3c); // asm 0x0cc1-0x0cd6
            }
        }
        reset_1087(api, this, slots); // asm 0x0cd9-0x0ce4
        repaint_0d16(api, this, slots); // asm 0x0ce7-0x0cf2
    }
    api.guard_pop_1088_0039(guard, 2); // asm 0x0cf9-0x0d05
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Byte-granular far memory keyed (seg, off).
    struct Mem {
        m: std::collections::BTreeMap<(u16, u16), u8>,
    }
    impl Mem {
        fn w(&mut self, at: Far, v: u16) {
            self.m.insert((at.seg, at.off), v as u8);
            self.m.insert((at.seg, at.off.wrapping_add(1)), (v >> 8) as u8);
        }
        fn r(&self, at: Far) -> Option<u16> {
            let lo = *self.m.get(&(at.seg, at.off))?;
            let hi = *self.m.get(&(at.seg, at.off.wrapping_add(1)))?;
            Some(u16::from(lo) | (u16::from(hi) << 8))
        }
        fn b(&mut self, at: Far, v: u8) {
            self.m.insert((at.seg, at.off), v);
        }
    }

    macro_rules! far {
        ($off:expr, $seg:expr) => {
            Far {
                off: $off,
                seg: $seg,
            }
        };
    }

    // =================================================================
    // seg-1028 host + tests
    // =================================================================

    #[derive(Clone, Copy, Debug, PartialEq, Eq)]
    enum C {
        Alloc { size: u16 },
        Counter { delta: i32 },
        Registry { ax: u16, bx: u16 },
        Release30b { obj: Far, mode: u16 },
        VtblDelete { obj: Far, mode: u16 },
        WRead { at: Far },
        DRead { at: Far },
        WWrite { at: Far, v: u16 },
        DWrite { at: Far, v: u32 },
        BWrite { at: Far, v: u8 },
        WInc { at: Far },
    }

    struct Host {
        calls: Vec<C>,
        mem: Mem,
        ctr: i32,
        allocs: std::collections::VecDeque<Far>,
        raises_d9c: Vec<(Far, Far, u16, Far)>,
        aborts: Vec<(u16, u16)>,
        f504_fail: bool,
        f508_fail: bool,
    }

    impl Host {
        fn new() -> Host {
            Host {
                calls: Vec::new(),
                mem: Mem { m: Default::default() },
                ctr: 0,
                allocs: Default::default(),
                raises_d9c: Vec::new(),
                aborts: Vec::new(),
                f504_fail: false,
                f508_fail: false,
            }
        }
        fn expect(&self, i: usize, c: &C) {
            assert_eq!(self.calls.get(i), Some(c), "call #{i}");
        }
    }

    impl Seg1028Api for Host {
        fn alloc_402a(&mut self, size: u16) -> Option<Far> {
            self.calls.push(C::Alloc { size });
            self.allocs.pop_front()
        }
        fn counter_add(&mut self, delta: i32) {
            self.calls.push(C::Counter { delta });
            self.ctr += delta;
        }
        fn registry_11b0_0000(&mut self, ax: u16, bx: u16) {
            self.calls.push(C::Registry { ax, bx });
        }
        fn release_11b0_030b(&mut self, obj: Far, mode: u16) -> u16 {
            self.calls.push(C::Release30b { obj, mode });
            0x10
        }
        fn vtbl_delete_0(&mut self, obj: Far, mode: u16) {
            self.calls.push(C::VtblDelete { obj, mode });
        }
        fn far_word_read(&mut self, at: Far) -> Option<u16> {
            self.calls.push(C::WRead { at });
            self.mem.r(at)
        }
        fn far_dword_read(&mut self, at: Far) -> Option<u32> {
            self.calls.push(C::DRead { at });
            let lo = self.mem.r(at)?;
            let hi = self.mem.r(far!(at.off.wrapping_add(2), at.seg))?;
            Some((u32::from(hi) << 16) | u32::from(lo))
        }
        fn far_word_write(&mut self, at: Far, v: u16) {
            self.calls.push(C::WWrite { at, v });
            self.mem.w(at, v);
        }
        fn far_dword_write(&mut self, at: Far, v: u32) {
            self.calls.push(C::DWrite { at, v });
            self.mem.w(at, v as u16);
            self.mem.w(far!(at.off.wrapping_add(2), at.seg), (v >> 16) as u16);
        }
        fn far_byte_write(&mut self, at: Far, v: u8) {
            self.calls.push(C::BWrite { at, v });
            self.mem.b(at, v);
        }
        fn far_word_inc(&mut self, at: Far) {
            self.calls.push(C::WInc { at });
            let v = self.mem.r(at).unwrap_or(0).wrapping_add(1);
            self.mem.w(at, v);
        }
        fn obj_init_1030_12dc(&mut self, _this: Far) {}
        fn far_copy_47c9(&mut self, _src: Far, _dst: Far, _len: u16) {}
        fn raise_10e0_1a6d(&mut self, _msg: Far) {}
        fn wave_ctor_1090_025c(&mut self, _p: Far) {}
        fn elem_ctor_10f8_025c(&mut self, _p: Far) {}
        fn scene_ctor_1038_1550(&mut self, _p: Far, _mode: u16) {}
        fn slot_ctor_1058_025c(&mut self, _p: Far, _index: u16) {}
        fn registry_count_1068_0e28(&mut self) -> u16 {
            3
        }
        fn elem_find_10f8_07d1_2(&mut self, _from: Far, _w: u16) -> (u16, u16) {
            (0x31, 0x32)
        }
        fn elem_find_10f8_07d1_4(&mut self, _from: Far, _a: u16, _b: u16) -> (u16, u16) {
            (0x41, 0x42)
        }
        fn elem_add_10f8_0a4d_a4(&mut self, _f: Far, _a: u16, _b: u16, _c: u16) -> u16 {
            0x77
        }
        fn elem_add_10f8_0a4d_fff(&mut self, _f: Far, _f2: Far, _four: u16) {}
        fn proxy_load_10c0_0ff3(&mut self, _p: Far) -> (u16, u16) {
            (0x51, 0x52)
        }
        fn res_release_10c0_136d(&mut self, _p: Far) {}
        fn buf_init_10c0_0c55(&mut self, _buf: Far, _zero: u16, _kind: u16) {}
        fn obj_load_10c0_0dd0(&mut self, buf: Far, _t: Far, _z: u16, _th: u16) -> Option<Far> {
            // the object dword lives at buf+0x16 in host memory
            let lo = self.mem.r(far!(buf.off.wrapping_add(0x16), buf.seg))?;
            let hi = self.mem.r(far!(buf.off.wrapping_add(0x18), buf.seg))?;
            Some(far!(lo, hi))
        }
        fn buf_save_10c0_0e7f_2(&mut self, _buf: Far, _two: u16) {}
        fn buf_save_10c0_0e7f_3(&mut self, _buf: Far, _two: u16, _p: Far) {}
        fn elem_arm_10f8_07bc(&mut self, _handle: Far) {}
        fn show_save_10f8_0d7b_d(&mut self, _p: Far, _n: u32) {}
        fn show_save_10f8_0d7b_p(&mut self, _p: Far, _v: u32) {}
        fn elem_sweep_10f8_1736(&mut self, _p: Far) {}
        fn handle_note_1090_04ff(&mut self, _p: Far) {}
        fn word_cell_1090_085b(&mut self, at: Far, _index: i32) -> Far {
            at
        }
        fn api_show_open_504(&mut self, _p: Far, _m: u16, at: Far) -> u16 {
            self.mem.w(at, 0xBEEF);
            if self.f504_fail {
                5
            } else {
                0
            }
        }
        fn api_show_close_508(&mut self, _tag: u16) -> u16 {
            if self.f508_fail {
                4
            } else {
                0
            }
        }
        fn api_flush_50c(&mut self, _tag: u16) -> u32 {
            0x1234_0007
        }
        fn api_read_block_51c(&mut self, _b: Far, count: u32, _t: u16) -> (u16, u32) {
            (0, count - 1) // one byte short
        }
        fn raise_11a8_0d36(&mut self, _b: Far, _h: Far, _r: u16, _d: Far) {}
        fn raise_11a8_0d9c(&mut self, b: Far, h: Far, r: u16, d: Far) {
            self.raises_d9c.push((b, h, r, d));
        }
        fn abort_11b0_18c9(&mut self, w0: u16, w1: u16) {
            self.aborts.push((w0, w1));
        }
        fn fade_in_155f(&mut self, _t: Far, _h: Far) {}
    }

    #[test]
    fn showfile_ctor_025c_allocates_and_zeroes() {
        let mut h = Host::new();
        h.allocs.push_back(far!(0x4000, 0x2001));
        let (base, sf) = showfile_ctor_025c(&mut h, Far::NULL).unwrap();
        assert_eq!(base, far!(0x4000, 0x2001));
        assert_eq!(sf, ShowFile::default());
        h.expect(0, &C::Alloc { size: 0x119 });
        h.expect(1, &C::WWrite { at: base, v: 0x1a27 });
        h.expect(2, &C::WWrite { at: far!(0x4002, 0x2001), v: 0x1028 });
        h.expect(3, &C::DWrite { at: far!(0x4006, 0x2001), v: 0 });
        h.expect(4, &C::DWrite { at: far!(0x400a, 0x2001), v: 0 });
        h.expect(5, &C::BWrite { at: far!(0x400e, 0x2001), v: 0 });
        h.expect(6, &C::Counter { delta: 1 });
        assert_eq!(h.ctr, 1);
        assert_eq!(h.calls.len(), 7);
        // alloc fail keeps the tally (asm 0x0287 je → shared tail)
        let mut h2 = Host::new();
        assert!(showfile_ctor_025c(&mut h2, Far::NULL).is_none());
        assert_eq!(h2.ctr, 1);
        assert_eq!(h2.calls.len(), 2);
    }

    #[test]
    fn preload_0498_loops_the_registry() {
        let mut h = Host::new();
        for i in 0..4 {
            h.allocs.push_back(far!(0x4000 + i * 0x59, 0x2001));
        }
        preload_all_0498(&mut h);
        // 1 + (count-1 = 2) elems + 1 scene = 4 allocs, tally -0xb*3 -7
        assert_eq!(h.calls.iter().filter(|c| matches!(c, C::Alloc { .. })).count(), 4);
        assert_eq!(h.ctr, -0xb * 3 - 7);
        h.expect(0, &C::Registry { ax: 0, bx: 0x0462 });
    }

    #[test]
    fn sound_apply_query_05a0_0602() {
        let mut h = Host::new();
        let sf = ShowFile {
            doc: far!(0x0e00, 0x2001),
            ..ShowFile::default()
        };
        let ax = sound_apply_05a0(&mut h, &sf, 0x11, 0x22, 3);
        assert_eq!(ax, 0x77);
        assert!(h.calls.contains(&C::WInc { at: far!(0x0e21, 0x2001) }));
        h.mem.w(far!(0x0e21, 0x2001), 0x1234);
        assert_eq!(sound_query_0602(&mut h, &sf, 2), Some(0x1234));
        assert!(h.calls.contains(&C::WRead { at: far!(0x0e21, 0x2001) }));
    }

    #[test]
    fn close_then_release_0b7c_pays_the_tally() {
        let mut h = Host::new();
        let base = far!(0x2000, 0x1028);
        let mut sf = ShowFile {
            doc: far!(0x0600, 0x2001),
            elem: far!(0x0700, 0x2001),
            open: 1,
            tag: 9,
            state: 0x6e,
        };
        release_all_0b7c(&mut h, base, &mut sf, far!(0x100, 0));
        assert_eq!(sf.doc, Far::NULL);
        assert_eq!(sf.elem, Far::NULL);
        assert_eq!(sf.open, 0);
        assert_eq!(h.ctr, 0x10 * 2); // two 030b releases
        h.expect(0, &C::Registry { ax: 0, bx: 0x0b56 });
        h.expect(1, &C::Release30b { obj: far!(0x0600, 0x2001), mode: 0 });
        h.expect(2, &C::Counter { delta: 0x10 });
        h.expect(3, &C::VtblDelete { obj: far!(0x0600, 0x2001), mode: 3 });
        assert!(h.calls.contains(&C::Release30b { obj: far!(0x0700, 0x2001), mode: 0 }));
    }

    #[test]
    fn translate_out_132c_raises_on_short_count() {
        let mut h = Host::new();
        let base = far!(0x3000, 0x1028);
        let mut sf = ShowFile {
            elem: far!(0x0700, 0x2001),
            open: 1,
            tag: 7,
            ..ShowFile::default()
        };
        let buf0 = far!(0x900, 0);
        let buf1 = far!(0xa00, 0);
        translate_out_132c(&mut h, base, &mut sf, far!(0x4000, 0x2001), buf0, buf1, far!(0x800, 0));
        assert_eq!(sf.open, 1);
        // 0x80-1 bytes "written" → the short-count raise with ret 0xffd9
        assert_eq!(h.raises_d9c.len(), 1);
        let (b, hdr, r, d) = h.raises_d9c[0];
        assert_eq!((b, r), (buf1, 0xffd9));
        assert_eq!(hdr, base.disp(0x11));
        assert_eq!(d, far!(0x185a, 0x1028));
        assert_eq!(h.aborts, vec![(0x182a, 0x182a)]);
    }

    #[test]
    fn reopen_query_1626_needs_open() {
        let mut h = Host::new();
        let base = far!(0x3000, 0x1028);
        let closed = ShowFile::default();
        assert!(!reopen_query_1626(&mut h, base, &closed, far!(0x500, 0), far!(0x600, 0)));
        assert!(h.calls.is_empty());
        let open = ShowFile {
            open: 1,
            ..ShowFile::default()
        };
        h.mem.w(far!(0x600, 0), 0xBEEF);
        assert!(reopen_query_1626(&mut h, base, &open, far!(0x500, 0), far!(0x600, 0)));
    }

    #[test]
    fn show_close_09cb_flag_gates_the_raise() {
        let mut h = Host::new();
        let base = far!(0x3000, 0x1028);
        let sf = ShowFile { tag: 3, ..ShowFile::default() };
        // success path: byte 1, silent
        assert_eq!(show_close_09cb(&mut h, base, &sf, 1, far!(0x700, 0)), 1);
        assert!(h.raises_d9c.is_empty());
        // api failure with flag 0: byte 0, still silent (asm 0x09fb gate)
        h.f508_fail = true;
        assert_eq!(show_close_09cb(&mut h, base, &sf, 0, far!(0x700, 0)), 0);
        assert!(h.raises_d9c.is_empty());
        // api failure with flag 1: the 0d9c raise (desc 0x185a) + abort
        assert_eq!(show_close_09cb(&mut h, base, &sf, 1, far!(0x700, 0)), 0);
        assert_eq!(h.raises_d9c.len(), 1);
        let (b, hdr, r, d) = h.raises_d9c[0];
        assert_eq!((b, r, d), (far!(0x700, 0), 4, far!(0x185a, 0x1028)));
        assert_eq!(hdr, base.disp(0x11));
        assert_eq!(h.aborts, vec![(0x182a, 0x182a)]);
    }

    // =================================================================
    // seg-1170 host + tests
    // =================================================================

    #[derive(Clone, Copy, Debug, PartialEq, Eq)]
    enum K {
        WRead { at: Far },
        DRead { at: Far },
        WWrite { at: Far, v: u16 },
        DWrite { at: Far, v: u32 },
        BWrite { at: Far, v: u8 },
        Alloc { size: u16 },
        Counter { delta: i32 },
        Registry { ax: u16, bx: u16 },
        Release30b { obj: Far, mode: u16 },
        VtblDelete { obj: Far, mode: u16 },
        Theater34 { w8: u16, wa: u16, kind: u16 },
        Toggle1a58 { at: Far, flag: u16 },
        Toggle1b29 { at: Far },
        Repaint0315 { at: Far, one: u16 },
        Hide040f { at: Far },
        Mirror0563 { at: Far, flag: u16 },
        Selector034b { at: Far, flag: u16 },
        Draw0186 { new: Far, at: Far, d: u32, a: [u16; 5] },
        Fetch0dfc { key: u16 },
        Count0e28,
        Play0641 { zero: u16, one: u16 },
        Layout0362D { at: Far, v: u32 },
        Layout0362P1 { at: Far, p: Far, one: u16 },
        Cad0 { at: Far },
        Tag108d,
        Run105f { w: u16, zero: u16 },
        Kind1d80 { at: Far, w: u16 },
        Text10a6 { at: Far, text: Far },
        Release1db5 { at: Far, zero: u32 },
        Insert1e81 { at: Far, w: u16, buf: Far },
        List3be5 { at: Far, a: Far, b: Far },
        Update3c46 { at: Far, d: u32, tag: u16, out: Far },
        Append3b9d { at: Far, d1: u32, d2: u32 },
        Guard0315 { buf: Far },
        Guard0039 { buf: Far, two: u16 },
        Query0cff { at: Far },
        Scan0b5b { set: Far, elem: Far },
        Key0ec1 { container: Far, index: i32 },
        Dg2c90 { slot: u16 },
        Dg2cac { slot: u16 },
        Word2106,
        Far4f50,
        Flip1b03 { this: Far, slot: u16, flag: u8 },
    }

    struct HostK {
        calls: Vec<K>,
        mem: Mem,
        ctr: i32,
        allocs: std::collections::VecDeque<Far>,
        count: u16,
        d2c90: [u32; 7],
        d2cac: [u32; 7],
        rec8: u16,
        scan: u32,
    }

    impl HostK {
        fn expect(&self, i: usize, c: &K) {
            assert_eq!(self.calls.get(i), Some(c), "call #{i}");
        }
        fn new() -> HostK {
            HostK {
                calls: Vec::new(),
                mem: Mem { m: Default::default() },
                ctr: 0,
                allocs: Default::default(),
                count: 4,
                d2c90: [0; 7],
                d2cac: [0; 7],
                rec8: 3,
                scan: 5,
            }
        }
    }

    impl Seg1170Api for HostK {
        fn alloc_402a(&mut self, size: u16) -> Option<Far> {
            self.calls.push(K::Alloc { size });
            self.allocs.pop_front()
        }
        fn counter_add(&mut self, delta: i32) {
            self.calls.push(K::Counter { delta });
            self.ctr += delta;
        }
        fn registry_11b0_0000(&mut self, ax: u16, bx: u16) {
            self.calls.push(K::Registry { ax, bx });
        }
        fn release_11b0_030b(&mut self, obj: Far, mode: u16) -> u16 {
            self.calls.push(K::Release30b { obj, mode });
            0x20
        }
        fn vtbl_delete_0(&mut self, obj: Far, mode: u16) {
            self.calls.push(K::VtblDelete { obj, mode });
        }
        fn far_word_read(&mut self, at: Far) -> Option<u16> {
            self.calls.push(K::WRead { at });
            self.mem.r(at)
        }
        fn far_dword_read(&mut self, at: Far) -> Option<u32> {
            self.calls.push(K::DRead { at });
            let lo = self.mem.r(at)?;
            let hi = self.mem.r(far!(at.off.wrapping_add(2), at.seg))?;
            Some((u32::from(hi) << 16) | u32::from(lo))
        }
        fn far_word_write(&mut self, at: Far, v: u16) {
            self.calls.push(K::WWrite { at, v });
            self.mem.w(at, v);
        }
        fn far_dword_write(&mut self, at: Far, v: u32) {
            self.calls.push(K::DWrite { at, v });
            self.mem.w(at, v as u16);
            self.mem.w(far!(at.off.wrapping_add(2), at.seg), (v >> 16) as u16);
        }
        fn far_byte_write(&mut self, at: Far, v: u8) {
            self.calls.push(K::BWrite { at, v });
            self.mem.b(at, v);
        }
        fn api_theater_34(&mut self, w8: u16, wa: u16, kind: u16) {
            self.calls.push(K::Theater34 { w8, wa, kind });
        }
        fn toggle_apply_1058_1a58(&mut self, at: Far, flag: u16) {
            self.calls.push(K::Toggle1a58 { at, flag });
        }
        fn toggle_drop_1058_1b29(&mut self, at: Far) {
            self.calls.push(K::Toggle1b29 { at });
        }
        fn repaint_1060_0315(&mut self, at: Far, one: u16) {
            self.calls.push(K::Repaint0315 { at, one });
        }
        fn hide_1060_040f(&mut self, at: Far) {
            self.calls.push(K::Hide040f { at });
        }
        fn mirror_set_1060_0563(&mut self, at: Far, flag: u16) {
            self.calls.push(K::Mirror0563 { at, flag });
        }
        fn selector_1060_034b(&mut self, at: Far, flag: u16) {
            self.calls.push(K::Selector034b { at, flag });
        }
        fn draw_1060_0186(&mut self, new: Far, at: Far, d: u32, a4: u16, a5: u16, a6: u16, a7: u16, a8: u16) {
            self.calls.push(K::Draw0186 {
                new,
                at,
                d,
                a: [a4, a5, a6, a7, a8],
            });
        }
        fn fetch_1068_0dfc(&mut self, key: u16) -> (u16, u16) {
            self.calls.push(K::Fetch0dfc { key });
            // the record's +8 word rides the rec8 fixture
            self.mem.w(
                far!(0x0f00u16.wrapping_add(key).wrapping_add(8), 0x1068),
                self.rec8,
            );
            (0x0f00 + key, 0x1068)
        }
        fn cast_count_1068_0e28(&mut self) -> u16 {
            self.calls.push(K::Count0e28);
            self.count
        }
        fn snd_play_1058_0641(&mut self, zero: u16, one: u16) -> (u16, u16) {
            self.calls.push(K::Play0641 { zero, one });
            (0x99, 0)
        }
        fn layout_1150_0362_d(&mut self, at: Far, v: u32) {
            self.calls.push(K::Layout0362D { at, v });
        }
        fn layout_1150_0362_p1(&mut self, at: Far, p: Far, one: u16) {
            self.calls.push(K::Layout0362P1 { at, p, one });
        }
        fn narr_fetch_1138_0cad(&mut self, at: Far) -> (u16, u16) {
            self.calls.push(K::Cad0 { at });
            (0x0aa0, 0x1138)
        }
        fn tag_fetch_1178_108d(&mut self) -> u16 {
            self.calls.push(K::Tag108d);
            9
        }
        fn run_1178_105f(&mut self, w: u16, zero: u16) -> (u16, u16) {
            self.calls.push(K::Run105f { w, zero });
            (0x0b00 + w, 0x1178)
        }
        fn kindshift_1178_1d80(&mut self, at: Far, w: u16) {
            self.calls.push(K::Kind1d80 { at, w });
        }
        fn text_set_1108_10a6(&mut self, at: Far, text: Far) {
            self.calls.push(K::Text10a6 { at, text });
        }
        fn roster_release_1148_1db5(&mut self, at: Far, zero: u32) -> (u16, u16) {
            self.calls.push(K::Release1db5 { at, zero });
            (0x0c00, 0x1148)
        }
        fn insert_1148_1e81(&mut self, at: Far, w: u16, buf: Far) {
            self.calls.push(K::Insert1e81 { at, w, buf });
        }
        fn list_1148_3be5(&mut self, at: Far, a: Far, b: Far) {
            self.calls.push(K::List3be5 { at, a, b });
        }
        fn update_1148_3c46(&mut self, at: Far, d: u32, tag: u16, out: Far) {
            self.calls.push(K::Update3c46 { at, d, tag, out });
        }
        fn append_1148_3b9d(&mut self, at: Far, d1: u32, d2: u32) {
            self.calls.push(K::Append3b9d { at, d1, d2 });
        }
        fn guard_1088_0315(&mut self, buf: Far) {
            self.calls.push(K::Guard0315 { buf });
        }
        fn guard_pop_1088_0039(&mut self, buf: Far, two: u16) {
            self.calls.push(K::Guard0039 { buf, two });
        }
        fn snd_query_1138_0cff(&mut self, at: Far) -> (u16, u16) {
            self.calls.push(K::Query0cff { at });
            (0x0c00, 0x1148)
        }
        fn member_scan_1020_0b5b(&mut self, set: Far, elem: Far) -> u32 {
            self.calls.push(K::Scan0b5b { set, elem });
            self.scan
        }
        fn elem_key_10b8_0ec1(&mut self, container: Far, index: i32) -> (u16, u16) {
            self.calls.push(K::Key0ec1 { container, index });
            (0x0d00 + index as u16, 0x10b8)
        }
        fn dgroup_slot_2c90(&mut self, slot: u16) -> u32 {
            self.calls.push(K::Dg2c90 { slot });
            self.d2c90[slot as usize]
        }
        fn dgroup_slot_2cac(&mut self, slot: u16) -> u32 {
            self.calls.push(K::Dg2cac { slot });
            self.d2cac[slot as usize]
        }
        fn word_2106(&mut self) -> u16 {
            self.calls.push(K::Word2106);
            0x2106
        }
        fn far_4f50(&mut self) -> Far {
            self.calls.push(K::Far4f50);
            far!(0x4f50, DGROUP_SEG)
        }
        fn speak_flip_1b03(&mut self, this: Far, slot: u16, flag: u8) {
            self.calls.push(K::Flip1b03 { this, slot, flag });
        }
    }

    #[test]
    fn accessor_littles_2122_2010_2101_1876_1897_1838() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        h.mem.w(this.disp(0x18), 0x42);
        assert_eq!(base_2122(&mut h, this), Some(0x42));
        assert_eq!(cast_key(&mut h, this, 3), Some(0x46)); // 0x42+3+1
        assert_eq!(cast_tag_count_2101(&mut h), 3); // count 4 - 1
        assert_eq!(limit_1876(&mut h), 8); // 9 - 1
        h.mem.w(this.disp(0x1a), 7);
        assert_eq!(base_1897(&mut h, this), Some(7));
        h.mem.w(this.disp(0x1a), 6);
        // si = 6+1+0xb = 18 < 8+0xb = 19 → kept
        assert_eq!(tag_find_1838(&mut h, this, 1), Some(18));
        h.mem.w(this.disp(0x1a), 7); // si = 19 ≥ 19 → -1
        assert_eq!(tag_find_1838(&mut h, this, 1), Some(-1));
        h.mem.w(this.disp(0x1a), 0xfff0); // wraps to 0xfffb ≥ 19 → -1
        assert_eq!(tag_find_1838(&mut h, this, 0), Some(-1));
    }

    // slider query far-pointer stand-ins (fn items — the binary's are
    // static far code pointers 1170:2101/1170:1d5a)
    fn q95(_api: &mut dyn Seg1170Api) -> u16 {
        95
    }
    fn q30(_api: &mut dyn Seg1170Api) -> u16 {
        30
    }
    fn q7(_api: &mut dyn Seg1170Api) -> u16 {
        7
    }
    fn n_noop(_api: &mut dyn Seg1170Api) {}

    #[test]
    fn slider_1355_snaps_and_floors() {
        let mut h = HostK::new();
        let mut target: i16 = 100;
        slider_1355(&mut h, &mut target, 0, 7, q95, &mut n_noop);
        // 100 - 7 = 93; snap 95/7*7 = 91 < 93 → store 91
        assert_eq!(target, 91);
        // two queries recorded through the snap re-read
        target = 3;
        slider_1355(&mut h, &mut target, 1, 7, q30, &mut n_noop);
        // 3 + 7 = 10; snap 30/7*7 = 28 ≥ 10 → no store; not < 0
        assert_eq!(target, 10);
        target = -7;
        slider_1355(&mut h, &mut target, 0, 7, q7, &mut n_noop);
        assert_eq!(target, 0); // floored at 0 (asm 0x0139c-0x013a8)
    }

    #[test]
    fn release_one_1bfa_drains_and_notifies_1d5a() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        h.mem.w(this.disp(0x18), 9); // DB base → 2101 count path: count 4
        let mut slots = CastSlots::default();
        slots.w18 = 30; // 30 - 7 = 23; snap 3/7*7 = 0 < 23 → re-query → 0
        // the notify (1d5a) needs 7 allocs for its reload loop; give it
        // none — the alloc guards skip the draws but the loop still runs
        release_one_1bfa(&mut h, this, &mut slots);
        assert_eq!(slots.w18, 0); // snapped down to 3/7*7 (re-query 3 → 0)
        // 1d5a ran (registry 0x1d44) and did the 7-slot 1e55 pass
        assert!(h.calls.contains(&K::Registry { ax: 0, bx: 0x1d44 }));
        assert_eq!(h.calls.iter().filter(|c| matches!(c, K::Registry { bx: 0x1e3f, .. })).count(), 7);
    }

    #[test]
    fn load_slot_1e55_fallback_uses_7_8_8() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        h.mem.w(this.disp(0x18), 9); // DB base → key 9+2+1 = 12
        let mut slots = CastSlots::default();
        slots.b6[2] = 0xAABB_CCDD;
        h.d2c90[2] = 0x1122_3344;
        h.allocs.push_back(far!(0x5000, 0x2001));
        // count 4 < key 12 → fallback path
        load_slot_1e55(&mut h, this, &mut slots, 2);
        let new = far!(0x5000, 0x2001);
        assert_eq!(slots.arts[2], new);
        let i = h
            .calls
            .iter()
            .position(|c| matches!(c, K::Draw0186 { .. }))
            .unwrap();
        assert_eq!(
            h.calls[i],
            K::Draw0186 {
                new,
                at: far!(0x1004, 0x2001),
                d: 0xAABB_CCDD,
                a: [7, 8, 8, 0x3344, 0x1122],
            }
        );
        assert!(h.calls.contains(&K::Counter { delta: -3 }));
        // fallback has=false → no mirror call
        assert!(!h.calls.contains(&K::Mirror0563 { at: new, flag: 1 }));
        assert!(h.calls.contains(&K::Selector034b { at: new, flag: 0 }));
        assert!(h.calls.contains(&K::Repaint0315 { at: new, one: 1 }));
    }

    #[test]
    fn load_slot_1e55_db_path_draws_the_x1000_triple() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        h.mem.w(this.disp(0x18), 9);
        h.count = 30; // ≥ key 12 → DB path
        let mut slots = CastSlots::default();
        h.allocs.push_back(far!(0x5000, 0x2001));
        // plant the membership chain so 1c97 → 1: *(this+8) = doc far
        h.mem.w(this.disp(8), 0x0e00);
        h.mem.w(this.disp(0xa), 0x2001);
        // container = doc(off 0x0e00)+8; count dword at +4
        h.mem.w(far!(0x0e0c, 0x2001), 1);
        h.mem.w(far!(0x0e0e, 0x2001), 0);
        h.mem.w(far!(0x0e10, 0x2001), 0);
        // element 0 (Key0ec1 → (0x0d00, 0x10b8)): +0x17 == key 12
        h.mem.w(far!(0x0d17, 0x10b8), 12);
        load_slot_1e55(&mut h, this, &mut slots, 2);
        let i = h
            .calls
            .iter()
            .position(|c| matches!(c, K::Fetch0dfc { .. }))
            .unwrap();
        assert_eq!(h.calls[i], K::Fetch0dfc { key: 12 });
        let d = h
            .calls
            .iter()
            .position(|c| matches!(c, K::Draw0186 { .. }))
            .unwrap();
        // rec+8 = 3 (rec8) → 3000, 3001, 3001 (args 4..6)
        assert!(matches!(&h.calls[d], K::Draw0186 { a, .. } if a[0] == 3000 && a[1] == 3001 && a[2] == 3001));
        // member scan hit → mirror set with 1
        assert!(h.calls.contains(&K::Mirror0563 { at: far!(0x5000, 0x2001), flag: 1 }));
    }

    #[test]
    fn member_1c97_scans_the_doc_set() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        h.mem.w(this.disp(0x18), 9); // DB base → key(2) = 12
        h.mem.w(this.disp(8), 0x0e00);
        h.mem.w(this.disp(0xa), 0x2001);
        h.mem.w(far!(0x0e0c, 0x2001), 1); // container count dword low
        h.mem.w(far!(0x0e0e, 0x2001), 0); // count dword high
        h.mem.w(far!(0x0d17, 0x10b8), 12); // elem 0's +0x17 == key (9+2+1)
        assert_eq!(member_1c97(&mut h, this, 2), 1); // scan 5 != -1
        h.scan = 0xffff_ffff;
        assert_eq!(member_1c97(&mut h, this, 2), 0);
        // key miss → 0 without the scan
        h.mem.w(far!(0x0d17, 0x10b8), 99);
        h.scan = 5;
        assert_eq!(member_1c97(&mut h, this, 2), 0);
        assert!(h.calls.contains(&K::Release1db5 { at: far!(0x0e00, 0x2001), zero: 0 }));
    }

    #[test]
    fn release_voices_154f_clears_and_reloads() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        // 1897 base 8 → 1838: si = 8+slot+0xb ≥ 8+0xb for slot ≥ 0 →
        // every slot takes the -1 path (asm 0x1868-0x186c)
        h.mem.w(this.disp(0x1a), 8);
        let mut slots = CastSlots::default();
        slots.voices[0] = far!(0x6000, 0x2001);
        slots.d2[0] = 0x5152_5354;
        for i in 0..6 {
            h.allocs.push_back(far!(0x5000 + i * 0x10, 0x2001));
        }
        release_voices_154f(&mut h, this, &mut slots);
        h.expect(0, &K::Registry { ax: 0, bx: 0x1539 });
        assert_eq!(slots.voices[0], far!(0x5000, 0x2001));
        assert_eq!(slots.voices[1], far!(0x5010, 0x2001));
        assert_eq!(h.ctr, 0x20 - 3 * 6); // one release, six draws
        assert!(h.calls.contains(&K::VtblDelete { obj: far!(0x6000, 0x2001), mode: 3 }));
        // six 164a reloads, each with the -1 draw ids (5, 6, 5)
        assert_eq!(h.calls.iter().filter(|c| matches!(c, K::Registry { bx: 0x1634, .. })).count(), 6);
        let draws: Vec<_> = h.calls.iter().filter(|c| matches!(c, K::Draw0186 { .. })).collect();
        assert_eq!(draws.len(), 6);
        assert!(matches!(draws[0], K::Draw0186 { a, .. } if a[0] == 5 && a[1] == 6 && a[2] == 5));
    }

    #[test]
    fn slot_wait_18f9_zero_key_tail_plays_and_layouts() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        h.mem.w(this.disp(0x18), 9);
        let rec = far!(0x8000, 0x3001);
        // *(rec+0x17) = 0 → the scan short-circuits to found, key = 0
        h.mem.w(rec.disp(0x17), 0);
        // the narrator fetch result (0x0aa0, 0x1138): its +0x17 = 0 →
        // no recursion
        h.mem.w(far!(0x0ab7, 0x1138), 0);
        slot_wait_18f9(&mut h, this, &mut CastSlots::default(), rec, 1);
        assert!(h.calls.contains(&K::Play0641 { zero: 0, one: 1 }));
        assert!(h.calls.contains(&K::Layout0362D { at: this.disp(8), v: 0x99 }));
        assert!(!h.calls.iter().any(|c| matches!(c, K::Flip1b03 { .. })));
    }

    #[test]
    fn slot_wait_18f9_key_match_flips_and_layouts() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        h.mem.w(this.disp(0x18), 3); // key(di) = 3+di+1 → 5 at di = 1
        let rec = far!(0x8000, 0x3001);
        h.mem.w(rec.disp(0x17), 5); // nonzero → scan for it
        slot_wait_18f9(&mut h, this, &mut CastSlots::default(), rec, 0);
        // the found tail: 1b03(this, di-1 = 1, flag 0) + 0362(rec, 1)
        assert!(h.calls.contains(&K::Flip1b03 { this, slot: 1, flag: 0 }));
        assert!(h.calls.contains(&K::Layout0362P1 { at: this.disp(8), p: rec, one: 1 }));
        assert!(!h.calls.iter().any(|c| matches!(c, K::Play0641 { .. })));
    }

    #[test]
    fn repaint_0d16_drives_theater_and_slots() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        let sub = far!(0x104b, 0x2001);
        h.mem.w(sub.disp(8), 0x1111);
        h.mem.w(sub.disp(0xa), 0x2222);
        let mut slots = CastSlots::default();
        slots.arts[3] = far!(0x7000, 0x2001);
        slots.voices[5] = far!(0x7100, 0x2001);
        repaint_0d16(&mut h, this, &mut slots);
        assert!(h.calls.contains(&K::Theater34 { w8: 0x1111, wa: 0x2222, kind: 0x3b9 }));
        assert!(h.calls.contains(&K::BWrite { at: sub.disp(0xe), v: 0 }));
        // four toggles then 6 voices + 7 arts repaints
        assert_eq!(h.calls.iter().filter(|c| matches!(c, K::Toggle1a58 { flag: 1, .. })).count(), 4);
        assert_eq!(h.calls.iter().filter(|c| matches!(c, K::Repaint0315 { one: 1, .. })).count(), 13);
    }

    #[test]
    fn show_0e01_hides_only_nonzero_slots() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        let sub = far!(0x104b, 0x2001);
        h.mem.w(sub.disp(8), 0x1111);
        h.mem.w(sub.disp(0xa), 0x2222);
        let mut slots = CastSlots::default();
        slots.arts[0] = far!(0x7000, 0x2001);
        h.mem.w(far!(0x7000, 0x2001), 5); // art 0's low word nonzero
        h.mem.w(far!(0x7002, 0x2001), 0); // high word (the (lo|hi) test)
        show_0e01(&mut h, this, &mut slots);
        assert!(h.calls.contains(&K::Theater34 { w8: 0x1111, wa: 0x2222, kind: 1 }));
        assert_eq!(h.calls.iter().filter(|c| matches!(c, K::Toggle1b29 { .. })).count(), 4);
        assert_eq!(h.calls.iter().filter(|c| matches!(c, K::Hide040f { .. })).count(), 1);
    }

    #[test]
    fn kind_wrap_0a60_guards_on_1() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        let sub = far!(0x104b, 0x2001);
        h.mem.w(sub.disp(8), 1);
        h.mem.w(sub.disp(0xa), 2);
        let mut slots = CastSlots::default();
        kind_wrap_0a60(&mut h, this, &mut slots, 1);
        assert!(h.calls.is_empty()); // kind 1 → no-op
        kind_wrap_0a60(&mut h, this, &mut slots, 0);
        assert!(h.calls.contains(&K::Theater34 { w8: 1, wa: 2, kind: 1 }));
    }

    #[test]
    fn reset_1087_clears_and_releases() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        h.mem.w(this.disp(8), 0x0e00);
        h.mem.w(this.disp(0xa), 0x2001);
        let mut slots = CastSlots::default();
        slots.w18 = 33;
        slots.w1a = 44;
        reset_1087(&mut h, this, &mut slots);
        assert_eq!((slots.w18, slots.w1a), (0, 0));
        assert!(h.calls.contains(&K::Release1db5 { at: far!(0x0e00, 0x2001), zero: 0 }));
        assert!(h.calls.contains(&K::Text10a6 { at: far!(0x101c, 0x2001), text: far!(0x2cc6, DGROUP_SEG) }));
        assert!(h.calls.contains(&K::Registry { ax: 0, bx: 0x1d44 }));
        assert!(h.calls.contains(&K::Registry { ax: 0, bx: 0x1539 }));
    }

    #[test]
    fn find_elem_203d_scans_for_the_key() {
        let mut h = HostK::new();
        let this = far!(0x1000, 0x2001);
        h.mem.w(this.disp(0x18), 9); // DB base → key(slot 1) = 11
        h.mem.w(this.disp(8), 0x0e00);
        h.mem.w(this.disp(0xa), 0x2001);
        h.mem.w(far!(0x0e0c, 0x2001), 2); // count dword low
        h.mem.w(far!(0x0e0e, 0x2001), 0); // count dword high
        h.mem.w(far!(0x0d17, 0x10b8), 5); // elem 0: +0x17 = 5 (miss)
        h.mem.w(far!(0x0d18, 0x10b8), 11); // elem 1: +0x17 = 11 (hit)
        assert_eq!(find_elem_203d(&mut h, this, 1), far!(0x0d01, 0x10b8));
        // re-fetch recorded with the winner's index
        assert!(h.calls.contains(&K::Key0ec1 { container: far!(0x0e08, 0x2001), index: 1 }));
        // all-miss → 0:0
        h.mem.w(far!(0x0d18, 0x10b8), 12);
        assert_eq!(find_elem_203d(&mut h, this, 1), Far::NULL);
    }
}
