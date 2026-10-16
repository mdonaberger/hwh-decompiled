//! Seg-1058 — the actor-class element records: the 0x59-byte `Elem`
//! constructor pair, the word/far selectors (face `+0x45`, visibility
//! `+0x49`, title `+0x55` speed table), the roster-entry setters, the
//! 0x0a-byte two-flag `Toggle` element (ctor + show/hide/arm/disarm),
//! and the 0x0f-byte `Popup` handle record (ctor + dtor + cursor
//! save/restore). Also hosted here per the wave assignment: the
//! seg-10d0 pose/verb popup commit `FUN_10d0_1ae2`
//! ([`popup_commit_1ae2`]) over the `crate::popup::PopupApi` registry
//! slots — this module is popup.rs's home module family (the 1c58/1d01
//! Popup pair lives in both lanes).
//!
//! Sources (all read completely before porting):
//!   * Decomp: `decomp/main16_raw.c:10849-11861` — 35 emitted
//!     `FUN_1058_*` definitions (025c … 1ea6).
//!   * Asm: capstone 16-bit over `iso_extract/MAIN16.DLL` seg 1058
//!     (NE segment #12, file 0x1e200, len 0x1fcb; sel law
//!     `segname = segnum<<3 | 0x1000`, i.e. `segnum = (name-0x1000)/8+1`
//!     — the maint.rs header's "seg 1018 = ordinal 4" row). Every
//!     function below was disassembled body-wide; asm cites are
//!     `1058:0xNNNN`. The Borland prologue garbles apply (maint
//!     header): `FUN_1000_4106` = `__stkchk` (skipped, arg count in the
//!     decomp is the frame's stack-check budget), and the `nop; push cs;
//!     call rel16` pairs are same-segment far calls.
//!
//! DECODE-vs-DECOMP corrections carried into this port (the decomp text
//! for this segment is the garbled kind — frame-less `__cdecl16far`
//! renderings with phantom immediates):
//!   * 025c/054d (:10849/:11107): the heap alloc is `push 0x59` (89
//!     bytes, asm 027a/0565), NOT the decomp's "0x59 then 0x1000" pair —
//!     the second word is Ghidra garble of the frame. The class pointer
//!     store is `mov word es:[bx],0x1279; mov word es:[bx+2],0`
//!     (asm 02a1/02a7, DGROUP relocs) = the far ptr DGROUP:0x1279.
//!   * The record is 0x59 bytes; decomp offsets through +0x57 match the
//!     asm words exactly (verified per-instruction), so selectors below
//!     keep the decomp's offsets.
//!   * 069c/06bc/06dc/06fc/071c/0740/0764/0784 return dx:ax FAR PTRs
//!     (asm 06b0-06b4 `mov dx,[bx+0x47]; mov ax,[bx+0x45]` …), not the
//!     bare low words the `undefined2` decomp signatures claim.
//!   * 0a2e (:11337): the speed-table fetch is gated on
//!     `[this+0x17] == 0` (asm 0a42 `cmp word es:[bx+0x17],0` → setax →
//!     call when ZERO), the opposite of the decomp's `!= 0` test.
//!   * 1a58 (:11584): asm 1a69 `cmp byte [bp+0xa],0; je` → flag==0 picks
//!     the 0x1a82 call (→ `FUN_1058_1b29`), flag!=0 the 0x1a75 call
//!     (→ `FUN_1058_1ac4`) — matches the decomp's dispatch. 1a8e
//!     mirrors it onto 1b6f/1bb9.
//!   * 1ac4 (:11624) arm order: `+0x36c(flag_a)` THEN `+0x368(flag_b)`
//!     (asm 1afe/1b1d); the 1986 ctor order is the REVERSE (368 then
//!     36c, asm 1a21/1a40).
//!   * The brief's "SetSpeed 088b / walk-to 0556" figures do not exist
//!     as functions in either the decomp or the raw segment (no
//!     retf-bounded body at either offset). The nearest semantics in
//!     this segment are `set_speed_table_0a2e` (writes the `+0x55`
//!     table the brief's SetSpeed names) and `bare_ctor_054d` at
//!     0x054d (the brief's 0x0556 is inside its successor bytes).
//!   * Unemitted seg-1058 bodies seen in raw asm (NOT decomp functions,
//!     out of scope, census only, from retf boundaries): 0x05d4-0x0640
//!     (Elem dtor: counter--, 0e42 label drop ×2, optional free),
//!     0x07c6-0x0a2d (seven bodies), 0x0a79-0x0ad0 (roster+0x40 fetch
//!     wrapper: `0ec1` → trace DGROUP:0x6a1 on -1 → tail-call 0ad1),
//!     0x0b5b-0x0b77 / 0x0b78-0x0b94 (`[this+0x3d] = 0/1`), 0x0c1e-0x0cbe
//!     (1-based `+0x30` fetch with DGROUP:0x6b7/0x6d0/0x6e5 traces and
//!     the api+0x54c error pop), 0x0cbe-0x1147, 0x1198-0x11bb /
//!     0x11bb-0x11de (+0x30 roster-ptr getters), 0x1270-0x1985,
//!     0x1c02-0x1c58, 0x1d6f-0x1daa, 0x1ef2-0x1fcb.
//!
//! Zero render delta: infrastructure module — nothing consumes it
//! (lib.rs gains one `pub mod` line), exactly like [`crate::maint`].

use crate::maint::{Far, DGROUP_SEG};
use crate::popup::{PoseEntry, PopupApi};

/// The Elem class pointer stored to +0x00/+0x02 by both ctors and the
/// dtor (`mov word es:[bx],0x1279 / +2,0`, asm 02a1-02a7 / 058a-0590;
/// decomp renders the reloc'd pair as a string label).
pub const ELEM_CLASS: Far = Far {
    off: 0x1279,
    seg: DGROUP_SEG,
};

/// The Toggle (1986) class pointer (asm 19cb-19cb `mov word es:[bx],0x1c0b`).
pub const TOGGLE_CLASS: Far = Far {
    off: 0x1c0b,
    seg: DGROUP_SEG,
};

/// The Popup (1c58/1d01) class pointer (asm 1ca1 / 1d2c `0x1fc3`).
pub const POPUP_CLASS: Far = Far {
    off: 0x1fc3,
    seg: DGROUP_SEG,
};

/// Elem heap size (asm 027a/0565 `push 0x59`).
pub const ELEM_SIZE: u16 = 0x59;
/// Toggle heap size (asm 199e `push 0xa`).
pub const TOGGLE_SIZE: u16 = 0xa;
/// Popup heap size (asm 1c70 `push 0xf`).
pub const POPUP_SIZE: u16 = 0xf;

/// The hidden-state words 1236 writes when clearing +0x3e
/// (asm 125e/1267 `0xfc19`).
pub const HIDDEN_WORDS: u16 = 0xfc19;

/// The 0x59-byte actor-class element record (ctors 025c/054d). Offsets
/// are the asm's; the `+0x04..+0x14` and `+0x1b..+0x28` ranges are
/// never read or written by this segment (the 1090_1518 init call's
/// business — omitted-never-read here), and +0x15 is read by
/// [`stop_sound_1148`] but never written by it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Elem {
    /// The record's own far address (0:0 = none).
    pub base: Far,
    /// +0x00/+0x02 — class pointer ([`ELEM_CLASS`]).
    pub class: Far,
    /// +0x15 — word passed to `FUN_1028_0e3e` by 1148 (asm 115e).
    pub w15: u16,
    /// +0x17 — variant (025c stores it; 054d stores 0xffff; 0a2e gates
    /// its fetch on this being 0).
    pub variant: u16,
    /// +0x19 — label far ptr built at `base+0x19` by `FUN_1108_0e42`.
    pub label: Far,
    /// +0x29 — roster sub-record +0x20 word (asm 039d).
    pub w29: u16,
    /// +0x2b — roster +0x22 word; drives `FUN_1100_0af5` (asm 03bd).
    pub w2b: u16,
    /// +0x2d — roster +0x24 word; drives `FUN_1088_1d63` (asm 03e9).
    pub w2d: u16,
    /// +0x2f — roster +0x26 word; drives `FUN_1180_0f9c` (asm 0415).
    pub w2f: u16,
    /// +0x31 — roster +0x2c word; the `+0x40` fetch index (asm 0433,
    /// 0ad1 store).
    pub w31: u16,
    /// +0x33 — roster +0x2e word; the `+0x50` fetch index (asm 048a).
    pub w33: u16,
    /// +0x35 — roster +0x1e word (asm 04f8; getter 11fb).
    pub w35: u16,
    /// +0x37 — zeroed by 025c; get 11df / set 1217.
    pub w37: u16,
    /// +0x39 — zeroed by 025c; set from `src[0]` by 0b27, to 0xfc19 by
    /// 1236's hide path.
    pub w39: u16,
    /// +0x3b — 0xff38 from 025c; set from `src[2]` by 0b27, to 0xfc19
    /// by 1236's hide path.
    pub w3b: u16,
    /// +0x3d — byte 1 from 025c (unemitted 0b5b/0b78 flip it).
    pub b3d: u8,
    /// +0x3e — the hidden flag (get 0b95 / set 1236; 025c zeroes it).
    pub b3e: u8,
    /// +0x3f — zeroed by both ctors (asm 0512/05b6).
    pub w3f: u16,
    /// +0x41/+0x43 — the roster far ptr `FUN_1068_0dfc(variant)` returns
    /// (asm 02c9 call, 02d4/02d8 stores; off at +0x41, seg at +0x43).
    pub roster: Far,
    /// +0x45/+0x47 — `FUN_1100_0af5(w2b)` far (asm 03c1 call). The
    /// win16shell_1080 "Rec69c" Role-title sub-record.
    pub role: Far,
    /// +0x49/+0x4b — `FUN_1088_1d63(w2d)` far (asm 03ed call). The
    /// "Rec6dc" Hobby sub-record.
    pub hobby: Far,
    /// +0x4d/+0x4f — `FUN_1180_0f9c(w2f)` far (asm 0419 call).
    pub sub4d: Far,
    /// +0x51/+0x53 — `FUN_10b8_0ec1(roster+0x40, w31)` far (asm 045d-0462).
    pub sub51: Far,
    /// +0x55/+0x57 — `FUN_10b8_0ec1(roster+0x50, w33)` far from 025c
    /// (asm 04b1-04b9), REPLACED by `FUN_1068_10e1(roster, w)` through
    /// 0a2e (asm 0a54-0a71). The win16shell_1080 `get_71c` table.
    pub speed: Far,
}

impl Elem {
    /// The 0:0 record (alloc-fail return shape).
    pub const NULL: Elem = Elem {
        base: Far::NULL,
        class: Far::NULL,
        w15: 0,
        variant: 0,
        label: Far::NULL,
        w29: 0,
        w2b: 0,
        w2d: 0,
        w2f: 0,
        w31: 0,
        w33: 0,
        w35: 0,
        w37: 0,
        w39: 0,
        w3b: 0,
        b3d: 0,
        b3e: 0,
        w3f: 0,
        roster: Far::NULL,
        role: Far::NULL,
        hobby: Far::NULL,
        sub4d: Far::NULL,
        sub51: Far::NULL,
        speed: Far::NULL,
    };
}

/// The 0x0a-byte two-flag element (ctor 1986). Every field is touched
/// by the segment (no omitted ranges beyond the class pair).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Toggle {
    /// The record's own far address.
    pub base: Far,
    /// +0x00/+0x02 — class pointer ([`TOGGLE_CLASS`]).
    pub class: Far,
    /// +0x04/+0x06 — target far the api+0x360 call returns
    /// (asm 19ff-1a06); both api flag mirrors address it.
    pub target: Far,
    /// +0x08 — flag A, mirrored through api slot +0x36c (asm 1a2c/1a40).
    pub flag_a: u8,
    /// +0x09 — flag B, mirrored through api slot +0x368 (asm 1a0d/1a21).
    pub flag_b: u8,
}

/// The 0x0f-byte popup handle record (ctor 1c58, dtor 1d01). The
/// `+0x04..+0x07` range is never read or written (omitted-never-read;
/// the `FUN_10a8_0a1c` init call's business).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Popup {
    /// The record's own far address.
    pub base: Far,
    /// +0x00/+0x02 — class pointer ([`POPUP_CLASS`]).
    pub class: Far,
    /// +0x08/+0x0a — handle far the api+4 call returns (asm 1cbc-1cc0);
    /// addressed by api slots +8/+0x60 and the cursor pair.
    pub handle: Far,
    /// +0x0c — word 1 from the ctor (asm 1ce3); cursor_save/restore
    /// latch (1e7e/1ee1).
    pub word_c: u16,
    /// +0x0e — byte 1 from the ctor (asm 1cec); the cursor-armed latch
    /// (1e48/1eba).
    pub flag_e: u8,
}

/// The external surface of the segment, one method per callee shape
/// (callee view: bp+6 = last push). Unwired by design; the tests drive
/// a recording impl. Same-slot cross-refs: api+0x34 is maint.rs's
/// `api_set_image_34` (there a 3-word receiver-record shape), api+0x368
/// is maint.rs's `api_art_mode_368` (3-word shape) — the handlers take
/// fixed frames while callers push varied widths.
pub trait Seg1058Api {
    // ---- far heap ----

    /// `FUN_1000_402a(size)` — far-heap alloc; `None` models the 0:0
    /// return (the binary's `or ax,dx; je` fail path, asm 028a).
    fn alloc_402a(&mut self, size: u16) -> Option<Far>;
    /// `FUN_1000_3f8a(p)` — far-heap free (1d01's mode&1 tail, asm 1d5d).
    fn free_3f8a(&mut self, p: Far);

    // ---- DGROUP state ----

    /// `inc/dec dword ss:[0x10]` — the DGROUP:0x10 ctor/dtor counter
    /// (asm 0538/0538? — 025c 0x0538, 054d 0x05c4, 1986 0x1a48,
    /// 1c58 0x1cf1 inc; dtors 0x05e9/0x1d16 dec).
    fn counter_inc(&mut self);
    fn counter_dec(&mut self);
    /// The DGROUP word pair 0x4f48/0x4f4a every `FUN_1028_*` call
    /// passes (`push [0x4f4a]; push [0x4f48]`, asm 0657/065b et al.).
    fn sound_handles(&mut self) -> (u16, u16);

    // ---- cross-segment helpers ----

    /// `FUN_1090_1518(this)` — post-alloc init (asm 0296/057f).
    fn init_1518(&mut self, this: Far);
    /// `FUN_1108_0e42(this+0x19, 0)` — build the label object at
    /// `at` (asm 02b9/05a3; dword zero second arg).
    fn label_create_0e42(&mut self, at: Far, zero: u32);
    /// `FUN_1068_0dfc(variant) -> (ax=off, dx=seg)` — the roster far
    /// (asm 02c9 call, stores 02d4-02d8).
    fn roster_of_variant_0dfc(&mut self, variant: u16) -> (u16, u16);
    /// `FUN_1108_10a6(label, text)` — set the label's text line; the
    /// text far is read from the roster sub-record's +8/+0xa words
    /// (asm 037c-038e). Same callee as win16shell_1080's
    /// `dialog_set_text_far_10a6` (there a 2-word text shape).
    fn set_text_10a6(&mut self, label: Far, text: Far);
    /// `FUN_1100_0af5(w) -> (ax, dx)` (asm 03c1).
    fn field_0af5(&mut self, w: u16) -> (u16, u16);
    /// `FUN_1088_1d63(w) -> (ax, dx)` — the DB type-6 (HBBY) tagged
    /// accessor (asm 03ed; win16shell_1080 TextSrc docs).
    fn field_1d63(&mut self, w: u16) -> (u16, u16);
    /// `FUN_1180_0f9c(w) -> (ax, dx)` (asm 0419).
    fn field_0f9c(&mut self, w: u16) -> (u16, u16);
    /// `FUN_10b8_0ec1(roster, index: i32) -> (ax, dx)` — RefArrayBase
    /// fetch, SIGNED index (`movsx eax`, asm 0445/0af0/0bcb), raw dx:ax
    /// pair kept (0:0 on the bad-index path). Cross-ref: win16shell_1080's
    /// `roster_entry_0ec1` (u32 index, Option model).
    fn roster_entry_0ec1(&mut self, roster: Far, index: i32) -> (u16, u16);
    /// `FUN_1028_05a0(h48, h4a, this, 1)` — the ctor tail apply
    /// (asm 0520-0535; 5 words, 10-byte cleanup).
    fn sound_apply_05a0(&mut self, h48: u16, h4a: u16, this: Far, flag: u16);
    /// `FUN_1028_06c4(h48, h4a, id, 1)` (asm 0652-0664).
    fn sound_play_06c4(&mut self, h48: u16, h4a: u16, id: u16, flag: u16);
    /// `FUN_1028_0602(h48, h4a, 1) -> ax` (asm 067d-0692).
    fn sound_query_0602(&mut self, h48: u16, h4a: u16, flag: u16) -> u16;
    /// `FUN_1028_0e3e(h48, h4a, id, 1)` (asm 1159-116f).
    fn sound_stop_0e3e(&mut self, h48: u16, h4a: u16, id: u16, flag: u16);
    /// `FUN_1068_10e1(roster, w) -> (ax, dx)` — 0a2e's speed-table
    /// fetch (asm 0a54-0a71; first arg is the RAW roster far, no disp).
    fn speed_table_10e1(&mut self, roster: Far, w: u16) -> (u16, u16);
    /// `FUN_10e0_18d0(this)` — Toggle post-alloc init (asm 19ba).
    fn init_18d0(&mut self, this: Far);
    /// `FUN_10a8_0a1c(this, wa, wc)` — Popup init (asm 1c8a-1c95).
    fn popup_init_0a1c(&mut self, this: Far, wa: u16, wc: u16);
    /// `FUN_10a8_0a80(this, 0)` — Popup teardown (asm 1d47-1d54).
    fn popup_fini_0a80(&mut self, this: Far, zero: u16);

    // ---- MAIN16 api table (DGROUP:0x4f0c object, `les bx,[0x4f0c];
    //      lcall es:[bx+N]`) ----

    /// Slot +0x104 — the family/element registration: pushed
    /// `dword 0` then the id word (6 bytes), caller cleans 4, the
    /// 2-byte residue is healed by the `lea sp,[bp-2]` epilogue
    /// (asm 02e1-02fe ×16; same residue law as maint.rs's exit-tail
    /// selectors). id = `variant*1000 + i*100 + {6,7,0x38,0x39}`.
    fn api_family_104(&mut self, id: u16);
    /// Slot +0x4 — popup create: `(1, we, w10) -> (ax=off, dx=seg)`
    /// (asm 1ca6-1cc0).
    fn api_create_4(&mut self, one: u16, we: u16, w10: u16) -> (u16, u16);
    /// Slot +0x8 — popup detach: `(handle)` (asm 1d31-1d44).
    fn api_detach_8(&mut self, handle: Far);
    /// Slot +0x34 — the set-image verb: `(target, id)` (asm 1e82-1e97
    /// id=1; 1ec1-1edb id=word_c). maint.rs models the same slot with a
    /// 3-word receiver shape.
    fn api_set_image_34(&mut self, target: Far, id: u16);
    /// Slot +0x60 — popup attach: `(handle, this)` (asm 1cc4-1cdd).
    fn api_attach_60(&mut self, handle: Far, this: Far);
    /// Slot +0x70 — cursor pre-step (asm 1e52-1e62).
    fn api_cursor_hide_70(&mut self, target: Far);
    /// Slot +0x78 — cursor query `-> ax` (asm 1e68-1e7e; the returned
    /// word is the +0x0c latch).
    fn api_cursor_query_78(&mut self, target: Far) -> u16;
    /// Slot +0x360 — Toggle target create:
    /// `(id: u32, we, w10, w12, w14, w16) -> (ax=off, dx=seg)`
    /// (asm 19e0-1a06; 14-byte cleanup).
    fn api_toggle_360(
        &mut self,
        id: u32,
        we: u16,
        w10: u16,
        w12: u16,
        w14: u16,
        w16: u16,
    ) -> (u16, u16);
    /// Slot +0x368 — flag-B mirror: `(target, flag)` (asm 1a12-1a26 et
    /// al.). maint.rs models the same slot with a 3-word shape.
    fn api_flag_b_368(&mut self, target: Far, flag: u16);
    /// Slot +0x36c — flag-A mirror: `(target, flag)` (asm 1a2f-1a45 et
    /// al.).
    fn api_flag_a_36c(&mut self, target: Far, flag: u16);

    // ---- far memory (fault-guarded; `None` = the binary faults) ----

    /// Word read through a far pointer (asm `mov ax, es:[bx+disp]`).
    fn far_word_read(&mut self, at: Far) -> Option<u16>;
    /// Dword read through a far pointer (asm `mov eax, es:[bx+disp]`,
    /// e.g. 0bd6 `+0x44` count, 0734 `+0x24`).
    fn far_dword_read(&mut self, at: Far) -> Option<u32>;
}

/// `FUN_1058_025c` — the Elem constructor (asm 1058:0x025c-0x054c).
/// Allocates 0x59 bytes when `this` is 0:0, then unconditionally
/// initializes. `None` = the 0:0 alloc-fail return (counter still
/// incremented — asm 0287 `je 0x538` lands on the shared tail).
///
/// Call order (each step asm-cited):
///   1. alloc 0x59 when null (027a-028c);
///   2. `init_1518(this)` (0296);
///   3. class store DGROUP:0x1279 (02a1-02a7);
///   4. `label_create_0e42(this+0x19, 0)` (02ac-02be);
///   5. `roster_of_variant_0dfc(variant)` → roster +0x41/+0x43,
///      `variant` → +0x17 (02c1-02d8);
///   6. the 4×4 `api_family_104` loop, `si = 1..=4`
///      (02dc-0361: `jle 0x2e1`);
///   7. `set_text_10a6(label, roster[+0xe+8/+0xa])` (0379-0393);
///   8. roster word copies +0x20/+0x22/+0x24/+0x26/+0x2c/+0x2e/+0x1e
///      → +0x29/+0x2b/+0x2d/+0x2f/+0x31/+0x33/+0x35 (0396-0503), with
///      `field_0af5(w2b)` / `field_1d63(w2d)` / `field_0f9c(w2f)`
///      interleaved (03bd/03e9/0415);
///   9. when `variant != 0`: `roster_entry_0ec1(roster+0x40, sx w31)`
///      → +0x51/+0x53 and `roster_entry_0ec1(roster+0x50, sx w33)` →
///      +0x55/+0x57; else both dwords zero (043e-04d1);
///  10. +0x3b=0xff38, +0x39=0, +0x37=0, +0x3d=1, +0x3f=0, +0x3e=0
///      (04da-051b);
///  11. `sound_apply_05a0(h48, h4a, this, 1)` (0520-0535);
///  12. counter++ (0538), return this (053e-0541).
pub fn elem_ctor_025c(api: &mut dyn Seg1058Api, this: Far, variant: u16) -> Option<Elem> {
    let base = if this == Far::NULL {
        match api.alloc_402a(ELEM_SIZE) {
            Some(p) => p,
            None => {
                api.counter_inc();
                return None;
            }
        }
    } else {
        this
    };
    api.init_1518(base);
    api.label_create_0e42(base.disp(0x19), 0);
    let (r_off, r_seg) = api.roster_of_variant_0dfc(variant);
    let roster = Far { off: r_off, seg: r_seg };
    // asm 02dc: si=1 … 0361 `cmp si,4 / jle` — four iterations, four
    // calls each (0x2e1 block: ids +6/+7/+0x38/+0x39).
    for i in 1..=4u16 {
        for n in [0x6u16, 0x7, 0x38, 0x39] {
            let id = variant
                .wrapping_mul(1000)
                .wrapping_add(i.wrapping_mul(100))
                .wrapping_add(n);
            api.api_family_104(id);
        }
    }
    let label = base.disp(0x19);
    // asm 0379-0393: the text far is the sub-record's +8/+0xa words
    // (sub = roster.disp(0xe)).
    let text = match (
        api.far_word_read(roster.disp(0xe).disp(8)),
        api.far_word_read(roster.disp(0xe).disp(0xa)),
    ) {
        (Some(off), Some(seg)) => Far { off, seg },
        _ => return None, // fault-guard: null sub-record deref
    };
    api.set_text_10a6(label, text);
    let rd = |api: &mut dyn Seg1058Api, disp: u16| -> Option<u16> {
        api.far_word_read(roster.disp(disp))
    };
    let w29 = rd(api, 0x20)?; // asm 0399-03a4
    let w2b = rd(api, 0x22)?; // asm 03ab-03b6
    let role = api.field_0af5(w2b); // asm 03bd-03d0
    let w2d = rd(api, 0x24)?; // asm 03d7-03e2
    let hobby = api.field_1d63(w2d); // asm 03e9-03fc
    let w2f = rd(api, 0x26)?; // asm 0403-040e
    let sub4d = api.field_0f9c(w2f); // asm 0415-0428
    let w31 = rd(api, 0x2c)?; // asm 0433-043a
    let sub51 = if variant != 0 {
        // asm 0445-0471: movsx eax, word [this+0x31]; fetch roster+0x40.
        api.roster_entry_0ec1(roster.disp(0x40), w31 as i16 as i32)
    } else {
        (0, 0) // asm 0477-047a dword zero store
    };
    let w33 = rd(api, 0x2e)?; // asm 048a-0491
    let speed = if variant != 0 {
        api.roster_entry_0ec1(roster.disp(0x50), w33 as i16 as i32) // asm 049c-04c8
    } else {
        (0, 0) // asm 04ce-04d1
    };
    // asm 04da-051b fixed stores.
    let w35 = rd(api, 0x1e)?; // asm 04f5-0503
    let (h48, h4a) = api.sound_handles();
    api.sound_apply_05a0(h48, h4a, base, 1); // asm 0520-0535
    api.counter_inc(); // asm 0538
    Some(Elem {
        base,
        class: ELEM_CLASS,
        w15: 0, // never written by this segment (omitted-never-read)
        variant,
        label,
        w29,
        w2b,
        w2d,
        w2f,
        w31,
        w33,
        w35,
        w37: 0,
        w39: 0,
        w3b: 0xff38,
        b3d: 1,
        b3e: 0,
        w3f: 0,
        roster,
        role: Far { off: role.0, seg: role.1 },
        hobby: Far { off: hobby.0, seg: hobby.1 },
        sub4d: Far { off: sub4d.0, seg: sub4d.1 },
        sub51: Far { off: sub51.0, seg: sub51.1 },
        speed: Far { off: speed.0, seg: speed.1 },
    })
}

/// `FUN_1058_054d` — the bare Elem constructor (asm 1058:0x054d-0x05d3).
/// Same alloc-when-null law, then: `init_1518`, class store,
/// `label_create_0e42(this+0x19, 0)`, `+0x17 = 0xffff` (asm 05ad),
/// `+0x3f = 0` (05b6), `+0x3e = 0` (05bf), counter++, return this.
/// No sound apply, no roster fetch, no family loop.
pub fn bare_ctor_054d(api: &mut dyn Seg1058Api, this: Far) -> Option<Elem> {
    let base = if this == Far::NULL {
        match api.alloc_402a(ELEM_SIZE) {
            Some(p) => p,
            None => {
                api.counter_inc(); // asm 05c4
                return None;
            }
        }
    } else {
        this
    };
    api.init_1518(base); // asm 057f
    api.label_create_0e42(base.disp(0x19), 0); // asm 0595-05a7
    api.counter_inc(); // asm 05c4
    Some(Elem {
        base,
        class: ELEM_CLASS,
        w15: 0,
        variant: 0xffff,
        label: base.disp(0x19),
        w29: 0,
        w2b: 0,
        w2d: 0,
        w2f: 0,
        w31: 0,
        w33: 0,
        w35: 0,
        w37: 0,
        w39: 0,
        w3b: 0,
        b3d: 0,
        b3e: 0,
        w3f: 0,
        roster: Far::NULL,
        role: Far::NULL,
        hobby: Far::NULL,
        sub4d: Far::NULL,
        sub51: Far::NULL,
        speed: Far::NULL,
    })
}

/// `FUN_1058_0641` — play the id through `FUN_1028_06c4(h48, h4a, id, 1)`
/// (asm 0652-0664, 8-byte cleanup).
pub fn play_sound_0641(api: &mut dyn Seg1058Api, id: u16) {
    let (h48, h4a) = api.sound_handles();
    api.sound_play_06c4(h48, h4a, id, 1);
}

/// `FUN_1058_066b` — `FUN_1028_0602(h48, h4a, 1) -> ax`
/// (asm 067d-0692, 6-byte cleanup).
pub fn sound_query_066b(api: &mut dyn Seg1058Api) -> u16 {
    let (h48, h4a) = api.sound_handles();
    api.sound_query_0602(h48, h4a, 1)
}

/// `FUN_1058_069c` — the role far: `(ax=[this+0x45], dx=[this+0x47])`
/// (asm 06ad-06b4). Pure field read; the decomp's `undefined2` return
/// dropped the dx half.
pub fn role_ptr_069c(elem: &Elem) -> (u16, u16) {
    (elem.role.off, elem.role.seg)
}

/// `FUN_1058_06bc` — byte-identical twin of 069c (asm 06cd-06d4; the
/// maint.rs exit-tail selectors call THIS entry, pushed as
/// `(event, index)` whose far arg lands in the `this` slot).
pub fn role_ptr_06bc(elem: &Elem) -> (u16, u16) {
    (elem.role.off, elem.role.seg)
}

/// `FUN_1058_06dc` — the visibility/hobby far: `([this+0x49], [this+0x4b])`
/// (asm 06ed-06f4). The win16shell_1080 "Rec6dc" sub-record.
pub fn hobby_ptr_06dc(elem: &Elem) -> (u16, u16) {
    (elem.hobby.off, elem.hobby.seg)
}

/// `FUN_1058_06fc` — byte-identical twin of 06dc (asm 070d-0714).
pub fn hobby_ptr_06fc(elem: &Elem) -> (u16, u16) {
    (elem.hobby.off, elem.hobby.seg)
}

/// `FUN_1058_071c` — the speed-table far at `*(this+0x55)+0x24`:
/// `les bx, es:[bx+0x55]` then `dx=es:[bx+0x26]; ax=es:[bx+0x24]`
/// (asm 072d-0738). `None` = fault-guard (null table deref).
pub fn title_ptr_071c(api: &mut dyn Seg1058Api, elem: &Elem) -> Option<(u16, u16)> {
    let v = api.far_dword_read(elem.speed.disp(0x24))?;
    Some((v as u16, (v >> 16) as u16))
}

/// `FUN_1058_0740` — byte-identical twin of 071c (asm 0751-075c).
pub fn title_ptr_0740(api: &mut dyn Seg1058Api, elem: &Elem) -> Option<(u16, u16)> {
    let v = api.far_dword_read(elem.speed.disp(0x24))?;
    Some((v as u16, (v >> 16) as u16))
}

/// `FUN_1058_0764` — the +0x51 far: `([this+0x51], [this+0x53])`
/// (asm 0775-077c).
pub fn sel51_ptr_0764(elem: &Elem) -> (u16, u16) {
    (elem.sub51.off, elem.sub51.seg)
}

/// `FUN_1058_0784` — byte-identical twin of 0764 (asm 0795-079c).
pub fn sel51_ptr_0784(elem: &Elem) -> (u16, u16) {
    (elem.sub51.off, elem.sub51.seg)
}

/// `FUN_1058_07a4` — the roster fetch base:
/// `(ax=[this+0x41]+0x40, dx=[this+0x43])` (asm 07b5-07c0).
pub fn roster_ptr_07a4(elem: &Elem) -> (u16, u16) {
    (elem.roster.disp(0x40).off, elem.roster.seg)
}

/// `FUN_1058_0a2e` — the speed-table setter (the brief's "SetSpeed"
/// semantics). When `[this+0x17] == 0` (asm 0a42 setax chain — ZERO,
/// contra the decomp): `FUN_1068_10e1(roster, w) -> +0x55/+0x57`
/// (asm 0a54-0a71). Otherwise a no-op.
pub fn set_speed_table_0a2e(api: &mut dyn Seg1058Api, elem: &mut Elem, w: u16) {
    if elem.variant != 0 {
        return; // asm 0a4e/0a50/0a52: nonzero → no call
    }
    let (off, seg) = api.speed_table_10e1(elem.roster, w);
    elem.speed = Far { off, seg };
}

/// `FUN_1058_0ad1` — roster-entry select: store `index` to +0x31
/// (asm 0ae6-0ae9), then `FUN_10b8_0ec1(roster+0x40, sx index)` →
/// +0x51/+0x53 (asm 0aed-0b1c).
pub fn select_entry_0ad1(api: &mut dyn Seg1058Api, elem: &mut Elem, index: u16) {
    elem.w31 = index;
    let (off, seg) = api.roster_entry_0ec1(elem.roster.disp(0x40), index as i16 as i32);
    elem.sub51 = Far { off, seg };
}

/// `FUN_1058_0b27` — copy the two words at `src` into +0x39/+0x3b:
/// `+0x3b = [src+2]` first (asm 0b3c-0b43), then `+0x39 = [src]`
/// (0b4a-0b52). `src` is a FAR PTR argument (0b39 `les bx,[bp+0xa]`).
pub fn set_words_0b27(api: &mut dyn Seg1058Api, elem: &mut Elem, src: Far) {
    let hi = match api.far_word_read(src.disp(2)) {
        Some(w) => w,
        None => return, // fault-guard
    };
    let lo = match api.far_word_read(src) {
        Some(w) => w,
        None => return, // fault-guard
    };
    elem.w3b = hi;
    elem.w39 = lo;
}

/// `FUN_1058_0b95` — the hidden flag: `al = byte [this+0x3e]`
/// (asm 0ba9).
pub fn hidden_flag_0b95(elem: &Elem) -> u8 {
    elem.b3e
}

/// `FUN_1058_0bb1` — bounded roster fetch: `index < 0` (asm 0bc7 `or
/// si,si; jl`) or `(u32)index > *(u32*)(*(this+0x41)+0x44)` (asm 0bcb-0bdb
/// `cmp eax, dword es:[bx+0x44]; jbe` — UNSIGNED, so index == count
/// still fetches) → the 0:0 pair (asm 0bdd); else
/// `FUN_10b8_0ec1(roster+0x40, sx index)` (0bef-0c0d). `None` =
/// fault-guard (the count deref faults).
pub fn entry_bounded_0bb1(api: &mut dyn Seg1058Api, elem: &Elem, index: i16) -> Option<(u16, u16)> {
    if index < 0 {
        return Some((0, 0));
    }
    let count = api.far_dword_read(elem.roster.disp(0x44))?;
    if (index as i32 as u32) > count {
        return Some((0, 0));
    }
    Some(api.roster_entry_0ec1(elem.roster.disp(0x40), index as i32))
}

/// `FUN_1058_1148` — `FUN_1028_0e3e(h48, h4a, [this+0x15], 1)`
/// (asm 1159-116f) — stop the element's sound id.
pub fn stop_sound_1148(api: &mut dyn Seg1058Api, elem: &Elem) {
    let (h48, h4a) = api.sound_handles();
    api.sound_stop_0e3e(h48, h4a, elem.w15, 1);
}

/// `FUN_1058_1176` — byte-identical twin of 07a4 (asm 1187-1192).
pub fn roster_ptr_1176(elem: &Elem) -> (u16, u16) {
    (elem.roster.disp(0x40).off, elem.roster.seg)
}

/// `FUN_1058_11df` — `ax = [this+0x37]` (asm 11f3).
pub fn get_field37_11df(elem: &Elem) -> u16 {
    elem.w37
}

/// `FUN_1058_11fb` — `ax = [this+0x35]` (asm 120f).
pub fn get_field35_11fb(elem: &Elem) -> u16 {
    elem.w35
}

/// `FUN_1058_1217` — `[this+0x37] = w` (asm 122b-122e).
pub fn set_field37_1217(elem: &mut Elem, w: u16) {
    elem.w37 = w;
}

/// `FUN_1058_1236` — `[this+0x3e] = flag` (asm 124a-124d); when the
/// stored byte is 0 ALSO `[this+0x3b] = [this+0x39] = 0xfc19`
/// (asm 1254-1267).
pub fn set_hidden_1236(elem: &mut Elem, flag: u8) {
    elem.b3e = flag;
    if elem.b3e == 0 {
        elem.w3b = HIDDEN_WORDS;
        elem.w39 = HIDDEN_WORDS;
    }
}

/// `FUN_1058_1986` — the Toggle constructor (asm 1058:0x1986-0x1a57).
/// Alloc 0x0a when null; `init_18d0`; class DGROUP:0x1c0b; both flags
/// zeroed (asm 19d3/19db); `api_toggle_360(id, we..w16)` → target
/// +0x04/+0x06 (19e0-1a06); `api_flag_b_368(target, flag_b)` THEN
/// `api_flag_a_36c(target, flag_a)` (1a12-1a45); counter++; return.
pub fn toggle_ctor_1986(
    api: &mut dyn Seg1058Api,
    this: Far,
    id: u32,
    we: u16,
    w10: u16,
    w12: u16,
    w14: u16,
    w16: u16,
) -> Option<Toggle> {
    let base = if this == Far::NULL {
        match api.alloc_402a(TOGGLE_SIZE) {
            Some(p) => p,
            None => {
                api.counter_inc(); // asm 1a48
                return None;
            }
        }
    } else {
        this
    };
    api.init_18d0(base); // asm 19ba
    let (t_off, t_seg) = api.api_toggle_360(id, we, w10, w12, w14, w16);
    let target = Far { off: t_off, seg: t_seg };
    // asm 1a0d-1a26: flag_b (zero) through +0x368, then 1a2c-1a45:
    // flag_a (zero) through +0x36c — 368 FIRST in the ctor.
    api.api_flag_b_368(target, 0);
    api.api_flag_a_36c(target, 0);
    api.counter_inc(); // asm 1a48
    Some(Toggle {
        base,
        class: TOGGLE_CLASS,
        target,
        flag_a: 0,
        flag_b: 0,
    })
}

/// `FUN_1058_1a58` — dispatch: `flag != 0` → [`toggle_raise_1ac4`]
/// (asm 1a75 call), `flag == 0` → [`toggle_drop_1b29`] (asm 1a82 call).
pub fn toggle_apply_1a58(api: &mut dyn Seg1058Api, t: &mut Toggle, flag: u8) {
    if flag != 0 {
        toggle_raise_1ac4(api, t);
    } else {
        toggle_drop_1b29(api, t);
    }
}

/// `FUN_1058_1a8e` — dispatch: `flag != 0` → [`flag_b_set_1b6f`]
/// (asm 1aab call), `flag == 0` → [`flag_b_clear_1bb9`] (asm 1ab8 call).
pub fn toggle_apply_b_1a8e(api: &mut dyn Seg1058Api, t: &mut Toggle, flag: u8) {
    if flag != 0 {
        flag_b_set_1b6f(api, t);
    } else {
        flag_b_clear_1bb9(api, t);
    }
}

/// `FUN_1058_1ac4` — raise flag A: when `[this+8] == 0` (asm 1ad8),
/// set it 1 (1ae2), then `api_flag_a_36c(target, flag_a)` (1aea-1b03)
/// and `api_flag_b_368(target, flag_b)` (1b09-1b22) — 36c FIRST.
pub fn toggle_raise_1ac4(api: &mut dyn Seg1058Api, t: &mut Toggle) {
    if t.flag_a != 0 {
        return;
    }
    t.flag_a = 1;
    api.api_flag_a_36c(t.target, t.flag_a as u16);
    api.api_flag_b_368(t.target, t.flag_b as u16);
}

/// `FUN_1058_1b29` — drop flag A: when `[this+8] != 0` (asm 1b3d),
/// set it 0 (1b47) and `api_flag_a_36c(target, 0)` (1b4f-1b68).
pub fn toggle_drop_1b29(api: &mut dyn Seg1058Api, t: &mut Toggle) {
    if t.flag_a == 0 {
        return;
    }
    t.flag_a = 0;
    api.api_flag_a_36c(t.target, 0);
}

/// `FUN_1058_1b6f` — set flag B: when `[this+8] != 0 && [this+9] == 0`
/// (asm 1b83/1b8d), `api_flag_b_368(target, 1)` (1b94-1baa); then
/// `[this+9] = 1` unconditionally (1bb0).
pub fn flag_b_set_1b6f(api: &mut dyn Seg1058Api, t: &mut Toggle) {
    if t.flag_a != 0 && t.flag_b == 0 {
        api.api_flag_b_368(t.target, 1);
    }
    t.flag_b = 1;
}

/// `FUN_1058_1bb9` — clear flag B: when `[this+8] != 0 && [this+9] != 0`
/// (asm 1bcd/1bd7), `api_flag_b_368(target, 0)` (1bde-1bf4); then
/// `[this+9] = 0` unconditionally (1bfa).
pub fn flag_b_clear_1bb9(api: &mut dyn Seg1058Api, t: &mut Toggle) {
    if t.flag_a != 0 && t.flag_b != 0 {
        api.api_flag_b_368(t.target, 0);
    }
    t.flag_b = 0;
}

/// `FUN_1058_1c58` — the Popup constructor (asm 1058:0x1c58-0x1d00).
/// Alloc 0x0f when null; `popup_init_0a1c(this, wa, wc)` (1c84-1c95);
/// class DGROUP:0x1fc3 (1c9b-1ca1); `api_create_4(1, we, w10)` →
/// handle +0x08/+0x0a (1ca6-1cc0); `api_attach_60(handle, this)`
/// (1cc4-1cdd); `+0x0c = 1` (1ce3); `+0x0e = 1` (1cec); counter++;
/// return.
pub fn popup_ctor_1c58(
    api: &mut dyn Seg1058Api,
    this: Far,
    wa: u16,
    wc: u16,
    we: u16,
    w10: u16,
) -> Option<Popup> {
    let base = if this == Far::NULL {
        match api.alloc_402a(POPUP_SIZE) {
            Some(p) => p,
            None => {
                api.counter_inc(); // asm 1cf1
                return None;
            }
        }
    } else {
        this
    };
    api.popup_init_0a1c(base, wa, wc);
    let (h_off, h_seg) = api.api_create_4(1, we, w10);
    api.api_attach_60(Far { off: h_off, seg: h_seg }, base);
    api.counter_inc(); // asm 1cf1
    Some(Popup {
        base,
        class: POPUP_CLASS,
        handle: Far { off: h_off, seg: h_seg },
        word_c: 1,
        flag_e: 1,
    })
}

/// `FUN_1058_1d01` — the Popup destructor (asm 1058:0x1d01-0x1d6f).
/// counter-- FIRST (asm 1d16); when `this` non-null: class store
/// (1d26-1d2c), `api_detach_8(handle)` (1d31-1d44),
/// `popup_fini_0a80(this, 0)` (1d47-1d54), and when `mode & 1`:
/// `free_3f8a(this)` (1d57-1d68). `p.base == NULL` skips the body but
/// keeps the counter decrement.
pub fn popup_dtor_1d01(api: &mut dyn Seg1058Api, p: &Popup, mode: u16) {
    api.counter_dec();
    if p.base == Far::NULL {
        return;
    }
    api.api_detach_8(p.handle);
    api.popup_fini_0a80(p.base, 0);
    if mode & 1 != 0 {
        api.free_3f8a(p.base);
    }
}

/// `FUN_1058_1e34` — cursor save (asm 1058:0x1e34-0x1ea5). When
/// `+0x0e == 0`: `api_cursor_hide_70(handle)` (1e52-1e62);
/// `+0x0c = api_cursor_query_78(handle)` (1e68-1e7e);
/// `api_set_image_34(handle, 1)` (1e82-1e97); `+0x0e = 1` (1e9d).
pub fn cursor_save_1e34(api: &mut dyn Seg1058Api, p: &mut Popup) {
    if p.flag_e != 0 {
        return; // asm 1e4d jne 0x1ea2
    }
    api.api_cursor_hide_70(p.handle);
    p.word_c = api.api_cursor_query_78(p.handle);
    api.api_set_image_34(p.handle, 1);
    p.flag_e = 1;
}

/// `FUN_1058_1ea6` — cursor restore (asm 1058:0x1ea6-0x1ef2). When
/// `+0x0e != 0`: `api_set_image_34(handle, [this+0x0c])` (1ec1-1edb);
/// `+0x0c = 1` (1ee1); `+0x0e = 0` (1eea).
pub fn cursor_restore_1ea6(api: &mut dyn Seg1058Api, p: &mut Popup) {
    if p.flag_e == 0 {
        return; // asm 1ebf je 0x1eef
    }
    api.api_set_image_34(p.handle, p.word_c);
    p.word_c = 1;
    p.flag_e = 0;
}

// ---------------------------------------------------------------------------
// FUN_10d0_1ae2 — the pose/verb popup commit (FINDINGS POPUP TEMPLATE
// LAW, wave-42). Hosted here per the wave assignment: the 1058 lane is
// popup.rs's home module family (the 1c58/1d01 Popup pair lives above).
// Sources (both read completely before porting):
//   * Asm: capstone 16-bit over `iso_extract/MAIN16.DLL` seg 10d0 (NE
//     row 27, file 0x41c00, len 0x1e3b), body 10d0:0x1ae2-0x1c35
//     (`retf` 0x1c35). Relocs (tools/ne_relocs.py, Borland 8-byte
//     records): 1af0 → 1000:4106 (`__stkchk`, dropped per the maint
//     header law), 1ae3/1c37 PTR32 → DGROUP:0x1fb4 (the prologue DS
//     load — dropped with it), 1b3b PTR32 + 1b3e BASE → the 10d0
//     selector (the `push 0xffff` ×2 pair — the seg1070
//     `FILL_TEMPLATE` word-pair law: off patch 0x1338 + seg patch),
//     1b77 OFF16 → 10e0:0x1963 (the report lcall), 1bce PTR32 →
//     10b8:0x0ec1 (the item-fetch lcall).
//   * Decomp: `decomp/main16_raw.c:17775-17930` (garbled frame — the
//     asm is the base of truth); the record's field law from the same
//     segment's 1a18 (stores the +0x19 far and the +0x1d/+0x1f gates
//     from one 4-word source), 1a68 (the +0x15 id / +0x04 shown-byte
//     show/hide law) and 1968 (the +0x05/+0x09 pose list, the +0x21
//     counter). Callers: maint 0ded (reloc 0xe88 → 10d0:1ae2, decomp
//     :6819) and the unemitted 1018:0x244c-0x2456 (`1ae2(actor+0x73)`;
//     maint.rs MENU_MODE_BASE).
//
// The body 1:1 (the seven law steps): the gates (1af7-1b06: +0x1d != 0
// AND +0x1f != 0, else bare return) → the cached-dispose (1b0f-1b2e:
// +0x234 when the +0x15 dword != 0) → the create (1b31-1b63: the
// 22-byte packet, dx:ax stored to +0x15/+0x17) → id==0 → the report
// path (1b67-1b84: `push ds; push 0x1fb5; lcall 10e0:1963`, then
// return; 1b85-1b8b is a SECOND, unreachable epilogue+retf — dead
// bytes, no port effect) → the +0x04 hide gate (1b8c-1baa: byte == 0 →
// +0x23c) → the item loop (1bad-1c0d: dword i = 0..count unsigned `ja`
// over the +0x09 count; each fetch via 10b8:0x0ec1, each entry's
// +8/+0xa words to +0x244) → the count commit (1c0f-1c2c: +0x250 with
// `+0x21 + 1`, `inc ax` 16-bit wrap; NOT stored back — the packet arg
// only). `add sp` pins every packet: 4/0x16/4/4/8/8/6.
// ---------------------------------------------------------------------------

/// Runtime selector of MAIN16 NE row 27 (cite 0x10d0 — this body's own
/// segment) — the value the BASE reloc 1b3e patches into the second
/// `push 0xffff` (the house cite-value law, hh16_10d0.rs `SEL_42`).
pub const SEL_10D0: u16 = 0x10d0;

/// The create packet's template far — the PTR32/BASE pair at asm
/// 1b3a/1b3d (relocs 1b3b → 10d0:0x1338 offset + 1b3e → the 10d0
/// selector): a record table in seg 10d0 (first words
/// `ff ff 00 00 04 00 ee ff …`, stride-12 rows). The raw operands are
/// the FINDINGS law's "0xffff x2" view; this is the reloc-resolved
/// value. The +0x230 handler's data, not dereferenced here.
pub const CREATE_TEMPLATE_1338: Far = Far {
    off: 0x1338,
    seg: SEL_10D0,
};

/// The create packet's help far — `push ds; push 0x1fb4` (asm
/// 1b40-1b41): one byte before the "Can't get popup from engine in
/// P…" text at DGROUP:0x1fb5 (decomp :11748's string base).
pub const CREATE_HELP_1FB4: Far = Far {
    off: 0x1fb4,
    seg: DGROUP_SEG,
};

/// The create packet's style dword — `push o32 4` (`66 6a 04`, asm
/// 1b31; 22-byte packet, `add sp,0x16`).
pub const CREATE_STYLE: u32 = 4;

/// The report-path message — `push ds; push 0x1fb5` (asm 1b72-1b73),
/// the "Can't get popup from engine in P…" text (decomp :11748's
/// base), delivered to the 10e0:0x1963 reporter.
pub const REPORT_MSG_1FB5: Far = Far {
    off: 0x1fb5,
    seg: DGROUP_SEG,
};

/// The menu-mode record (actor+0x73 — `maint.rs::MENU_MODE_BASE`) as
/// FUN_10d0_1ae2 touches it; offsets are the asm's. The field law:
/// 1a18 stores `owner`/`gate_a`/`gate_b` from one 4-word source
/// (+0x19/+0x1b the far, +0x1d/+0x1f the gates), 1a68 reads the
/// +0x15 id and +0x04 shown byte, 1968 drains the +0x05/+0x09 pose
/// list and zeroes +0x21.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct CommitRec {
    /// The record's own far address (actor+0x73).
    pub base: Far,
    /// +0x04 — the shown byte (the 1a68 law; 0 → the +0x23c hide
    /// fires inside the commit).
    pub shown: u8,
    /// +0x05/+0x07 — the pose-entry RefArray head (the fetcher gets
    /// this field's ADDRESS; the count dword follows at +0x09).
    pub list: Far,
    /// +0x09 — the entry count dword (the loop's unsigned `ja` bound).
    pub count: u32,
    /// +0x15/+0x17 — the cached engine popup id (0:0 = none; the
    /// create's dx:ax overwrites it).
    pub popup: Far,
    /// +0x19/+0x1b — the owner far (1a18; the create packet passes the
    /// field's ADDRESS, rec.base+0x19).
    pub owner: Far,
    /// +0x1d — gate word 1 (must be nonzero, asm 1af7).
    pub gate_a: u16,
    /// +0x1f — gate word 2 (must be nonzero, asm 1b01).
    pub gate_b: u16,
    /// +0x21 — the selection-count word the commit pushes as `+1`
    /// (16-bit wrap; the record copy is NOT stored back).
    pub sel_count: u16,
}

/// `FUN_10d0_1ae2` — the pose/verb popup commit (asm
/// 10d0:0x1ae2-0x1c35) over the game-popup registry slots of the
/// [`PopupApi`] trait. See the block comment above for the body law.
pub fn popup_commit_1ae2(api: &mut dyn PopupApi, rec: &mut CommitRec) {
    // asm 1af7-1b06: the gates — proceed only when BOTH are nonzero.
    if rec.gate_a == 0 || rec.gate_b == 0 {
        return;
    }
    // asm 1b0f-1b2e: the cached-dispose (+0x234) when the id != 0:0.
    if rec.popup != Far::NULL {
        api.popup_dispose_234(rec.popup);
    }
    // asm 1b31-1b63: the create (+0x230, 22 bytes); dx:ax → +0x15/+0x17.
    rec.popup = api.popup_create_230(
        Far {
            off: rec.base.off.wrapping_add(0x19),
            seg: rec.base.seg,
        },
        0,
        CREATE_HELP_1FB4,
        CREATE_TEMPLATE_1338,
        rec.base,
        CREATE_STYLE,
    );
    // asm 1b67-1b84: id == 0 → the report path, then return (the dead
    // second epilogue at 1b85-1b8b carries no effect).
    if rec.popup == Far::NULL {
        api.popup_report_1963(REPORT_MSG_1FB5);
        return;
    }
    // asm 1b8c-1baa: the +0x04 hide gate — byte == 0 hides.
    if rec.shown == 0 {
        api.popup_hide_23c(rec.popup);
    }
    // asm 1bad-1c0d: the item loop — dword i in 0..count (unsigned).
    let items = Far {
        off: rec.base.off.wrapping_add(5),
        seg: rec.base.seg,
    };
    let mut i: u32 = 0;
    while i < rec.count {
        let entry: PoseEntry = api.pose_entry_0ec1(items, i);
        api.popup_add_item_244(rec.popup, entry.pose_id, entry.word);
        i += 1;
    }
    // asm 1c0f-1c2c: the count commit (+0x250) — `+0x21 + 1` with the
    // 16-bit `inc ax` wrap; the record word itself is not written.
    api.popup_count_commit_250(rec.popup, rec.sel_count.wrapping_add(1));
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Every external call the ports can make, recorded verbatim.
    #[derive(Clone, Copy, Debug, PartialEq, Eq)]
    enum Call {
        Alloc { size: u16 },
        Free { p: Far },
        Counter { delta: i32 },
        Init1518 { this: Far },
        Label0e42 { at: Far, zero: u32 },
        Roster0dfc { variant: u16 },
        SetText10a6 { label: Far, text: Far },
        Field0af5 { w: u16 },
        Field1d63 { w: u16 },
        Field0f9c { w: u16 },
        Entry0ec1 { roster: Far, index: i32 },
        Apply05a0 { h: (u16, u16), this: Far, flag: u16 },
        Play06c4 { h: (u16, u16), id: u16, flag: u16 },
        Query0602 { h: (u16, u16), flag: u16 },
        Stop0e3e { h: (u16, u16), id: u16, flag: u16 },
        Table10e1 { roster: Far, w: u16 },
        Init18d0 { this: Far },
        Popup0a1c { this: Far, wa: u16, wc: u16 },
        Popup0a80 { this: Far, zero: u16 },
        Family104 { id: u16 },
        Create4 { one: u16, we: u16, w10: u16 },
        Detach8 { handle: Far },
        SetImage34 { target: Far, id: u16 },
        Attach60 { handle: Far, this: Far },
        Cursor70 { target: Far },
        Cursor78 { target: Far },
        Toggle360 { id: u32, w: [u16; 5] },
        Flag368 { target: Far, flag: u16 },
        Flag36c { target: Far, flag: u16 },
    }

    #[derive(Default)]
    struct Rec {
        calls: Vec<Call>,
        /// far word answers (word reads land on `Far` keys exactly).
        words: Vec<(Far, u16)>,
        /// far dword answers.
        dwords: Vec<(Far, u32)>,
        handles: (u16, u16),
        roster_ret: (u16, u16),
        field0af5: (u16, u16),
        field1d63: (u16, u16),
        field0f9c: (u16, u16),
        entry_ret: (u16, u16),
        table_ret: (u16, u16),
        toggle_ret: (u16, u16),
        create4_ret: (u16, u16),
        query_ret: u16,
        cursor78: u16,
    }

    impl Rec {
        fn std() -> Rec {
            Rec {
                handles: (0x1111, 0x2222),
                roster_ret: (0x0800, 0x10b8),
                field0af5: (0x0450, 0x10b0),
                field1d63: (0x0490, 0x1088),
                field0f9c: (0x04d0, 0x1180),
                entry_ret: (0x0510, 0x10b8),
                table_ret: (0x0550, 0x10b8),
                toggle_ret: (0x0010, 0x10b8),
                create4_ret: (0x0080, 0x10b8),
                query_ret: 0x1234,
                cursor78: 0xBEEF,
                ..Rec::default()
            }
        }
        fn pop(&mut self, c: Call) {
            self.calls.push(c);
        }
        fn expect(&self, i: usize, c: &Call) {
            assert_eq!(self.calls[i], *c, "call #{i} mismatch");
        }
    }

    impl Seg1058Api for Rec {
        fn alloc_402a(&mut self, size: u16) -> Option<Far> {
            // Bump-allocator stand-in: nth alloc answers 0x4000+n*0xa
            // (count BEFORE recording so the first alloc lands on BASE).
            let n = self.calls.iter().filter(|c| matches!(c, Call::Alloc { .. })).count();
            self.pop(Call::Alloc { size });
            Some(Far { off: 0x4000 + (n as u16) * 0xa, seg: 0x2001 })
        }
        fn free_3f8a(&mut self, p: Far) {
            self.pop(Call::Free { p });
        }
        fn counter_inc(&mut self) {
            self.counter_add(1);
        }
        fn counter_dec(&mut self) {
            self.counter_add(-1);
        }
        fn sound_handles(&mut self) -> (u16, u16) {
            self.handles
        }
        fn init_1518(&mut self, this: Far) {
            self.pop(Call::Init1518 { this });
        }
        fn label_create_0e42(&mut self, at: Far, zero: u32) {
            self.pop(Call::Label0e42 { at, zero });
        }
        fn roster_of_variant_0dfc(&mut self, variant: u16) -> (u16, u16) {
            self.pop(Call::Roster0dfc { variant });
            self.roster_ret
        }
        fn set_text_10a6(&mut self, label: Far, text: Far) {
            self.pop(Call::SetText10a6 { label, text });
        }
        fn field_0af5(&mut self, w: u16) -> (u16, u16) {
            self.pop(Call::Field0af5 { w });
            self.field0af5
        }
        fn field_1d63(&mut self, w: u16) -> (u16, u16) {
            self.pop(Call::Field1d63 { w });
            self.field1d63
        }
        fn field_0f9c(&mut self, w: u16) -> (u16, u16) {
            self.pop(Call::Field0f9c { w });
            self.field0f9c
        }
        fn roster_entry_0ec1(&mut self, roster: Far, index: i32) -> (u16, u16) {
            self.pop(Call::Entry0ec1 { roster, index });
            // The +0x40 and +0x50 arrays answer differently.
            if roster.off == 0x0850 {
                (0x0550, 0x10b8)
            } else {
                self.entry_ret
            }
        }
        fn sound_apply_05a0(&mut self, h48: u16, h4a: u16, this: Far, flag: u16) {
            self.pop(Call::Apply05a0 { h: (h48, h4a), this, flag });
        }
        fn sound_play_06c4(&mut self, h48: u16, h4a: u16, id: u16, flag: u16) {
            self.pop(Call::Play06c4 { h: (h48, h4a), id, flag });
        }
        fn sound_query_0602(&mut self, h48: u16, h4a: u16, flag: u16) -> u16 {
            self.pop(Call::Query0602 { h: (h48, h4a), flag });
            self.query_ret
        }
        fn sound_stop_0e3e(&mut self, h48: u16, h4a: u16, id: u16, flag: u16) {
            self.pop(Call::Stop0e3e { h: (h48, h4a), id, flag });
        }
        fn speed_table_10e1(&mut self, roster: Far, w: u16) -> (u16, u16) {
            self.pop(Call::Table10e1 { roster, w });
            self.table_ret
        }
        fn init_18d0(&mut self, this: Far) {
            self.pop(Call::Init18d0 { this });
        }
        fn popup_init_0a1c(&mut self, this: Far, wa: u16, wc: u16) {
            self.pop(Call::Popup0a1c { this, wa, wc });
        }
        fn popup_fini_0a80(&mut self, this: Far, zero: u16) {
            self.pop(Call::Popup0a80 { this, zero });
        }
        fn api_family_104(&mut self, id: u16) {
            self.pop(Call::Family104 { id });
        }
        fn api_create_4(&mut self, one: u16, we: u16, w10: u16) -> (u16, u16) {
            self.pop(Call::Create4 { one, we, w10 });
            self.create4_ret
        }
        fn api_detach_8(&mut self, handle: Far) {
            self.pop(Call::Detach8 { handle });
        }
        fn api_set_image_34(&mut self, target: Far, id: u16) {
            self.pop(Call::SetImage34 { target, id });
        }
        fn api_attach_60(&mut self, handle: Far, this: Far) {
            self.pop(Call::Attach60 { handle, this });
        }
        fn api_cursor_hide_70(&mut self, target: Far) {
            self.pop(Call::Cursor70 { target });
        }
        fn api_cursor_query_78(&mut self, target: Far) -> u16 {
            self.pop(Call::Cursor78 { target });
            self.cursor78
        }
        fn api_toggle_360(
            &mut self,
            id: u32,
            we: u16,
            w10: u16,
            w12: u16,
            w14: u16,
            w16: u16,
        ) -> (u16, u16) {
            self.pop(Call::Toggle360 { id, w: [we, w10, w12, w14, w16] });
            self.toggle_ret
        }
        fn api_flag_b_368(&mut self, target: Far, flag: u16) {
            self.pop(Call::Flag368 { target, flag });
        }
        fn api_flag_a_36c(&mut self, target: Far, flag: u16) {
            self.pop(Call::Flag36c { target, flag });
        }
        fn far_word_read(&mut self, at: Far) -> Option<u16> {
            self.words.iter().find(|(a, _)| *a == at).map(|(_, w)| *w)
        }
        fn far_dword_read(&mut self, at: Far) -> Option<u32> {
            self.dwords.iter().find(|(a, _)| *a == at).map(|(_, d)| *d)
        }
    }

    impl Rec {
        fn counter_add(&mut self, delta: i32) {
            self.pop(Call::Counter { delta });
        }
    }

    const BASE: Far = Far { off: 0x4000, seg: 0x2001 };
    const ROSTER: Far = Far { off: 0x0800, seg: 0x10b8 };

    #[test]
    fn elem_ctor_025c_happy_path() {
        let mut api = Rec::std();
        // Sub-record reads: text far at roster+0xe+8/+0xa; field words.
        api.words = vec![
            (ROSTER.disp(0xe).disp(8), 0xAB),
            (ROSTER.disp(0xe).disp(0xa), 0x10b8),
            (ROSTER.disp(0x20), 0x11),
            (ROSTER.disp(0x22), 0x22),
            (ROSTER.disp(0x24), 0x33),
            (ROSTER.disp(0x26), 0x44),
            (ROSTER.disp(0x2c), 0x77),
            (ROSTER.disp(0x2e), 0x88),
            (ROSTER.disp(0x1e), 0x55),
        ];
        let elem = elem_ctor_025c(&mut api, Far::NULL, 2).expect("alloc ok");

        // 1 alloc, 2 init1518, 3 label, 4 roster, 5..20 the 16 family
        // calls, 21 set_text, then fields per the asm walk.
        api.expect(0, &Call::Alloc { size: 0x59 });
        api.expect(1, &Call::Init1518 { this: BASE });
        api.expect(2, &Call::Label0e42 { at: BASE.disp(0x19), zero: 0 });
        api.expect(3, &Call::Roster0dfc { variant: 2 });
        // variant*1000 + i*100 + {6,7,0x38,0x39} for i = 1..=4.
        let want_ids = [
            2106u16, 2107, 2156, 2157, 2206, 2207, 2256, 2257, 2306, 2307,
            2356, 2357, 2406, 2407, 2456, 2457,
        ];
        for (k, id) in want_ids.iter().enumerate() {
            api.expect(4 + k, &Call::Family104 { id: *id });
        }
        api.expect(20, &Call::SetText10a6 {
            label: BASE.disp(0x19),
            text: Far { off: 0xAB, seg: 0x10b8 },
        });
        api.expect(21, &Call::Field0af5 { w: 0x22 });
        api.expect(22, &Call::Field1d63 { w: 0x33 });
        api.expect(23, &Call::Field0f9c { w: 0x44 });
        api.expect(24, &Call::Entry0ec1 { roster: ROSTER.disp(0x40), index: 0x77 });
        api.expect(25, &Call::Entry0ec1 { roster: ROSTER.disp(0x50), index: 0x88 });
        api.expect(26, &Call::Apply05a0 { h: (0x1111, 0x2222), this: BASE, flag: 1 });
        api.expect(27, &Call::Counter { delta: 1 });
        assert_eq!(api.calls.len(), 28);

        assert_eq!(elem.base, BASE);
        assert_eq!(elem.class, ELEM_CLASS);
        assert_eq!(elem.variant, 2);
        assert_eq!(elem.label, BASE.disp(0x19));
        assert_eq!(elem.roster, ROSTER);
        assert_eq!(elem.w29, 0x11);
        assert_eq!(elem.w2b, 0x22);
        assert_eq!(elem.w2d, 0x33);
        assert_eq!(elem.w2f, 0x44);
        assert_eq!(elem.w31, 0x77);
        assert_eq!(elem.w33, 0x88);
        assert_eq!(elem.w35, 0x55);
        assert_eq!(elem.w37, 0);
        assert_eq!(elem.w39, 0);
        assert_eq!(elem.w3b, 0xff38);
        assert_eq!(elem.b3d, 1);
        assert_eq!(elem.b3e, 0);
        assert_eq!(elem.w3f, 0);
        assert_eq!(elem.role, Far { off: 0x0450, seg: 0x10b0 });
        assert_eq!(elem.hobby, Far { off: 0x0490, seg: 0x1088 });
        assert_eq!(elem.sub4d, Far { off: 0x04d0, seg: 0x1180 });
        assert_eq!(elem.sub51, Far { off: 0x0510, seg: 0x10b8 });
        assert_eq!(elem.speed, Far { off: 0x0550, seg: 0x10b8 });
    }

    #[test]
    fn elem_ctor_025c_variant_zero_skips_fetches() {
        let mut api = Rec::std();
        api.words = vec![
            (ROSTER.disp(0xe).disp(8), 1),
            (ROSTER.disp(0xe).disp(0xa), 2),
            (ROSTER.disp(0x20), 0),
            (ROSTER.disp(0x22), 0),
            (ROSTER.disp(0x24), 0),
            (ROSTER.disp(0x26), 0),
            (ROSTER.disp(0x2c), 0x31), // still read (asm 0433 unconditional)
            (ROSTER.disp(0x2e), 0x32), // still read (asm 048a unconditional)
            (ROSTER.disp(0x1e), 0),
        ];
        let elem = elem_ctor_025c(&mut api, Far::NULL, 0).expect("alloc ok");
        // No 0ec1 calls at all; the +0x51/+0x55 dwords are zero.
        assert!(!api.calls.iter().any(|c| matches!(c, Call::Entry0ec1 { .. })));
        assert_eq!(elem.sub51, Far::NULL);
        assert_eq!(elem.speed, Far::NULL);
        assert_eq!(elem.w31, 0x31);
        assert_eq!(elem.w33, 0x32);
    }

    #[test]
    fn elem_ctor_025c_alloc_fail_and_existing() {
        // Alloc failure: counter bumps, None returns, nothing else runs.
        struct Fail;
        impl Seg1058Api for Fail {
            fn alloc_402a(&mut self, _: u16) -> Option<Far> { None }
            fn free_3f8a(&mut self, _: Far) {}
            fn counter_inc(&mut self) { COUNT.with(|c| c.set(c.get() + 1)); }
            fn counter_dec(&mut self) { COUNT.with(|c| c.set(c.get() - 1)); }
            fn sound_handles(&mut self) -> (u16, u16) { (0, 0) }
            fn init_1518(&mut self, _: Far) {}
            fn label_create_0e42(&mut self, _: Far, _: u32) {}
            fn roster_of_variant_0dfc(&mut self, _: u16) -> (u16, u16) { (0, 0) }
            fn set_text_10a6(&mut self, _: Far, _: Far) {}
            fn field_0af5(&mut self, _: u16) -> (u16, u16) { (0, 0) }
            fn field_1d63(&mut self, _: u16) -> (u16, u16) { (0, 0) }
            fn field_0f9c(&mut self, _: u16) -> (u16, u16) { (0, 0) }
            fn roster_entry_0ec1(&mut self, _: Far, _: i32) -> (u16, u16) { (0, 0) }
            fn sound_apply_05a0(&mut self, _: u16, _: u16, _: Far, _: u16) {}
            fn sound_play_06c4(&mut self, _: u16, _: u16, _: u16, _: u16) {}
            fn sound_query_0602(&mut self, _: u16, _: u16, _: u16) -> u16 { 0 }
            fn sound_stop_0e3e(&mut self, _: u16, _: u16, _: u16, _: u16) {}
            fn speed_table_10e1(&mut self, _: Far, _: u16) -> (u16, u16) { (0, 0) }
            fn init_18d0(&mut self, _: Far) {}
            fn popup_init_0a1c(&mut self, _: Far, _: u16, _: u16) {}
            fn popup_fini_0a80(&mut self, _: Far, _: u16) {}
            fn api_family_104(&mut self, _: u16) {}
            fn api_create_4(&mut self, _: u16, _: u16, _: u16) -> (u16, u16) { (0, 0) }
            fn api_detach_8(&mut self, _: Far) {}
            fn api_set_image_34(&mut self, _: Far, _: u16) {}
            fn api_attach_60(&mut self, _: Far, _: Far) {}
            fn api_cursor_hide_70(&mut self, _: Far) {}
            fn api_cursor_query_78(&mut self, _: Far) -> u16 { 0 }
            fn api_toggle_360(&mut self, _: u32, _: u16, _: u16, _: u16, _: u16, _: u16) -> (u16, u16) { (0, 0) }
            fn api_flag_b_368(&mut self, _: Far, _: u16) {}
            fn api_flag_a_36c(&mut self, _: Far, _: u16) {}
            fn far_word_read(&mut self, _: Far) -> Option<u16> { None }
            fn far_dword_read(&mut self, _: Far) -> Option<u32> { None }
        }
        thread_local! { static COUNT: std::cell::Cell<i32> = const { std::cell::Cell::new(0) }; }
        let mut f = Fail;
        assert_eq!(elem_ctor_025c(&mut f, Far::NULL, 2), None);
        assert_eq!(COUNT.with(|c| c.get()), 1);
        assert_eq!(bare_ctor_054d(&mut f, Far::NULL), None);
        assert_eq!(COUNT.with(|c| c.get()), 2);

        // Existing (non-null) this: no alloc call, init still runs.
        let mut api = Rec::std();
        api.words = vec![
            (ROSTER.disp(0xe).disp(8), 1),
            (ROSTER.disp(0xe).disp(0xa), 2),
            (ROSTER.disp(0x20), 0),
            (ROSTER.disp(0x22), 0),
            (ROSTER.disp(0x24), 0),
            (ROSTER.disp(0x26), 0),
            (ROSTER.disp(0x2c), 0),
            (ROSTER.disp(0x2e), 0),
            (ROSTER.disp(0x1e), 0),
        ];
        let ext = Far { off: 0x1234, seg: 0x10b8 };
        let elem = elem_ctor_025c(&mut api, ext, 1).expect("in-place init");
        assert_eq!(elem.base, ext);
        assert!(!api.calls.iter().any(|c| matches!(c, Call::Alloc { .. })));
        assert_eq!(api.calls[0], Call::Init1518 { this: ext });
    }

    #[test]
    fn bare_ctor_054d_shape() {
        let mut api = Rec::std();
        let elem = bare_ctor_054d(&mut api, Far::NULL).expect("alloc ok");
        api.expect(0, &Call::Alloc { size: 0x59 });
        api.expect(1, &Call::Init1518 { this: BASE });
        api.expect(2, &Call::Label0e42 { at: BASE.disp(0x19), zero: 0 });
        api.expect(3, &Call::Counter { delta: 1 });
        assert_eq!(api.calls.len(), 4);
        assert_eq!(elem.variant, 0xffff); // asm 05ad
        assert_eq!(elem.class, ELEM_CLASS);
        assert_eq!(elem.b3e, 0);
        assert_eq!(elem.w3f, 0);
        // No roster, no family loop, no sound apply.
        assert!(!api.calls.iter().any(|c| matches!(
            c,
            Call::Roster0dfc { .. } | Call::Family104 { .. } | Call::Apply05a0 { .. }
        )));
    }

    #[test]
    fn sound_and_ptr_selectors() {
        let mut api = Rec::std();
        let mut elem = Elem::NULL;
        elem.base = BASE;
        elem.roster = ROSTER;
        elem.role = Far { off: 0x0450, seg: 0x10b0 };
        elem.hobby = Far { off: 0x0490, seg: 0x1088 };
        elem.sub51 = Far { off: 0x0510, seg: 0x10b8 };
        elem.speed = ROSTER;
        elem.w15 = 0x35;

        play_sound_0641(&mut api, 0x35);
        assert_eq!(
            api.calls[0],
            Call::Play06c4 { h: (0x1111, 0x2222), id: 0x35, flag: 1 }
        );
        assert_eq!(sound_query_066b(&mut api), 0x1234);
        assert_eq!(
            api.calls[1],
            Call::Query0602 { h: (0x1111, 0x2222), flag: 1 }
        );
        stop_sound_1148(&mut api, &elem);
        assert_eq!(
            api.calls[2],
            Call::Stop0e3e { h: (0x1111, 0x2222), id: 0x35, flag: 1 }
        );

        assert_eq!(role_ptr_069c(&elem), (0x0450, 0x10b0));
        assert_eq!(role_ptr_06bc(&elem), (0x0450, 0x10b0));
        assert_eq!(hobby_ptr_06dc(&elem), (0x0490, 0x1088));
        assert_eq!(hobby_ptr_06fc(&elem), (0x0490, 0x1088));
        assert_eq!(sel51_ptr_0764(&elem), (0x0510, 0x10b8));
        assert_eq!(sel51_ptr_0784(&elem), (0x0510, 0x10b8));
        assert_eq!(roster_ptr_07a4(&elem), (0x0840, 0x10b8));
        assert_eq!(roster_ptr_1176(&elem), (0x0840, 0x10b8));

        // 071c reads the dword at speed+0x24 → (ax, dx).
        api.dwords = vec![(ROSTER.disp(0x24), 0xCAFE_BEEF)];
        assert_eq!(title_ptr_071c(&mut api, &elem), Some((0xBEEF, 0xCAFE)));
        assert_eq!(title_ptr_0740(&mut api, &elem), Some((0xBEEF, 0xCAFE)));
        // Null table → fault-guard.
        let mut dead = elem;
        dead.speed = Far::NULL;
        assert_eq!(title_ptr_071c(&mut api, &dead), None);
    }

    #[test]
    fn setters_0a2e_0ad1_0b27_0bb1_1236() {
        let mut api = Rec::std();
        let mut elem = Elem::NULL;
        elem.base = BASE;
        elem.roster = ROSTER;
        elem.variant = 0;

        // 0a2e fires only when +0x17 == 0.
        set_speed_table_0a2e(&mut api, &mut elem, 0xAB);
        assert_eq!(api.calls[0], Call::Table10e1 { roster: ROSTER, w: 0xAB });
        assert_eq!(elem.speed, Far { off: 0x0550, seg: 0x10b8 });
        let mut gated = elem;
        gated.variant = 9; // any nonzero
        api.calls.clear();
        set_speed_table_0a2e(&mut api, &mut gated, 0xAB);
        assert!(api.calls.is_empty());

        // 0ad1 stores the index then fetches roster+0x40.
        select_entry_0ad1(&mut api, &mut elem, 0x1F);
        assert_eq!(api.calls[0], Call::Entry0ec1 { roster: ROSTER.disp(0x40), index: 0x1F });
        assert_eq!(elem.w31, 0x1F);
        assert_eq!(elem.sub51, Far { off: 0x0510, seg: 0x10b8 });

        // 0b27 copies src[+2] → +0x3b THEN src[0] → +0x39.
        let src = Far { off: 0x1234, seg: 0x10b8 };
        api.words = vec![(src, 0xAAAA), (src.disp(2), 0xBBBB)];
        set_words_0b27(&mut api, &mut elem, src);
        assert_eq!(elem.w3b, 0xBBBB);
        assert_eq!(elem.w39, 0xAAAA);

        // 0bb1 bounds: signed, count dword at *(roster)+0x44, jbe
        // (count inclusive). count = 5.
        api.dwords = vec![(ROSTER.disp(0x44), 5)];
        assert_eq!(entry_bounded_0bb1(&mut api, &elem, -1), Some((0, 0)));
        assert_eq!(entry_bounded_0bb1(&mut api, &elem, 6), Some((0, 0)));
        let before = api.calls.len();
        assert_eq!(entry_bounded_0bb1(&mut api, &elem, 5), Some((0x0510, 0x10b8)));
        assert_eq!(
            api.calls[before],
            Call::Entry0ec1 { roster: ROSTER.disp(0x40), index: 5 }
        );
        // Fault-guard on the count deref.
        api.dwords.clear();
        assert_eq!(entry_bounded_0bb1(&mut api, &elem, 1), None);

        // 1236: flag=0 drives both words to 0xfc19; flag=1 leaves them.
        let mut e2 = Elem::NULL;
        set_hidden_1236(&mut e2, 1);
        assert_eq!(e2.b3e, 1);
        assert_eq!(e2.w39, 0);
        assert_eq!(e2.w3b, 0);
        set_hidden_1236(&mut e2, 0);
        assert_eq!(e2.b3e, 0);
        assert_eq!(e2.w39, HIDDEN_WORDS);
        assert_eq!(e2.w3b, HIDDEN_WORDS);

        // Scalar getters/setters.
        assert_eq!(hidden_flag_0b95(&e2), 0);
        set_field37_1217(&mut e2, 0xBEEF);
        assert_eq!(get_field37_11df(&e2), 0xBEEF);
        e2.w35 = 0x77;
        assert_eq!(get_field35_11fb(&e2), 0x77);
    }

    #[test]
    fn toggle_lifecycle() {
        let mut api = Rec::std();
        let mut t = toggle_ctor_1986(&mut api, Far::NULL, 0x1_0002, 1, 2, 3, 4, 5)
            .expect("alloc ok");
        api.expect(0, &Call::Alloc { size: 0xa });
        api.expect(1, &Call::Init18d0 { this: BASE });
        api.expect(2, &Call::Toggle360 { id: 0x1_0002, w: [1, 2, 3, 4, 5] });
        api.expect(3, &Call::Flag368 { target: Far { off: 0x0010, seg: 0x10b8 }, flag: 0 });
        api.expect(4, &Call::Flag36c { target: Far { off: 0x0010, seg: 0x10b8 }, flag: 0 });
        api.expect(5, &Call::Counter { delta: 1 });
        assert_eq!(api.calls.len(), 6);
        assert_eq!(t.class, TOGGLE_CLASS);
        assert_eq!(t.target, Far { off: 0x0010, seg: 0x10b8 });

        // 1a58 flag=0 → drop (1b29): flag_a already 0 → no calls.
        toggle_apply_1a58(&mut api, &mut t, 0);
        assert_eq!(api.calls.len(), 6);
        // 1a58 flag=1 → raise (1ac4): 36c then 368 (asm order).
        toggle_apply_1a58(&mut api, &mut t, 1);
        assert_eq!(t.flag_a, 1);
        assert_eq!(api.calls[6], Call::Flag36c { target: t.target, flag: 1 });
        assert_eq!(api.calls[7], Call::Flag368 { target: t.target, flag: 0 });
        // Raising again is a no-op (asm 1ad8 gate).
        api.calls.clear();
        toggle_raise_1ac4(&mut api, &mut t);
        assert!(api.calls.is_empty());

        // 1a8e flag=1 → 1b6f: visible + not armed → 368(1); flag_b=1.
        toggle_apply_b_1a8e(&mut api, &mut t, 1);
        assert_eq!(api.calls[0], Call::Flag368 { target: t.target, flag: 1 });
        assert_eq!(t.flag_b, 1);
        // Arming again while armed: gate blocks the call, flag stays.
        api.calls.clear();
        toggle_apply_b_1a8e(&mut api, &mut t, 1);
        assert!(api.calls.is_empty());
        assert_eq!(t.flag_b, 1);
        // 1a8e flag=0 → 1bb9: visible + armed → 368(0); flag_b=0.
        toggle_apply_b_1a8e(&mut api, &mut t, 0);
        assert_eq!(api.calls[0], Call::Flag368 { target: t.target, flag: 0 });
        assert_eq!(t.flag_b, 0);
        // Disarm while not armed: no call, byte stays 0.
        api.calls.clear();
        toggle_apply_b_1a8e(&mut api, &mut t, 0);
        assert!(api.calls.is_empty());
        assert_eq!(t.flag_b, 0);

        // Hidden gates: drop flag_a first (1b29 fires 36c(0)), then
        // 1b6f/1bb9 make NO call while flag_a == 0 (asm 1b83/1bcd);
        // the byte writes still land.
        toggle_drop_1b29(&mut api, &mut t);
        assert_eq!(t.flag_a, 0);
        assert_eq!(api.calls[0], Call::Flag36c { target: t.target, flag: 0 });
        api.calls.clear();
        toggle_apply_b_1a8e(&mut api, &mut t, 1);
        assert!(api.calls.is_empty());
        assert_eq!(t.flag_b, 1);
        api.calls.clear();
        toggle_apply_b_1a8e(&mut api, &mut t, 0);
        assert!(api.calls.is_empty());
        assert_eq!(t.flag_b, 0);
    }

    #[test]
    fn popup_lifecycle() {
        let mut api = Rec::std();
        let mut p = popup_ctor_1c58(&mut api, Far::NULL, 0xAA, 0xBB, 0xCC, 0xDD)
            .expect("alloc ok");
        api.expect(0, &Call::Alloc { size: 0xf });
        api.expect(1, &Call::Popup0a1c { this: BASE, wa: 0xAA, wc: 0xBB });
        api.expect(2, &Call::Create4 { one: 1, we: 0xCC, w10: 0xDD });
        api.expect(3, &Call::Attach60 { handle: Far { off: 0x0080, seg: 0x10b8 }, this: BASE });
        api.expect(4, &Call::Counter { delta: 1 });
        assert_eq!(api.calls.len(), 5);
        assert_eq!(p.class, POPUP_CLASS);
        assert_eq!(p.handle, Far { off: 0x0080, seg: 0x10b8 });
        assert_eq!(p.word_c, 1);
        assert_eq!(p.flag_e, 1);

        // 1e34 is gated on +0x0e == 0 — the ctor armed it (1cec), so
        // the save is a no-op until 1ea6 restores.
        api.calls.clear();
        cursor_save_1e34(&mut api, &mut p);
        assert!(api.calls.is_empty());
        // 1ea6 runs: set_image(handle, word_c=1), word_c=1, flag_e=0.
        cursor_restore_1ea6(&mut api, &mut p);
        assert_eq!(api.calls[0], Call::SetImage34 { target: p.handle, id: 1 });
        assert_eq!(p.word_c, 1);
        assert_eq!(p.flag_e, 0);
        // Now 1e34 runs the full save chain: 70, 78, 34(1), +0x0e=1.
        api.cursor78 = 0x4242;
        cursor_save_1e34(&mut api, &mut p);
        assert_eq!(api.calls[1], Call::Cursor70 { target: p.handle });
        assert_eq!(api.calls[2], Call::Cursor78 { target: p.handle });
        assert_eq!(p.word_c, 0x4242);
        assert_eq!(api.calls[3], Call::SetImage34 { target: p.handle, id: 1 });
        assert_eq!(p.flag_e, 1);
        // 1ea6 restores the latched id.
        api.calls.clear();
        cursor_restore_1ea6(&mut api, &mut p);
        assert_eq!(api.calls[0], Call::SetImage34 { target: p.handle, id: 0x4242 });
        assert_eq!(p.word_c, 1);
        assert_eq!(p.flag_e, 0);

        // 1d01: counter-- first, then detach/fini, free on mode&1.
        api.calls.clear();
        popup_dtor_1d01(&mut api, &p, 1);
        assert_eq!(api.calls[0], Call::Counter { delta: -1 });
        assert_eq!(api.calls[1], Call::Detach8 { handle: p.handle });
        assert_eq!(api.calls[2], Call::Popup0a80 { this: BASE, zero: 0 });
        assert_eq!(api.calls[3], Call::Free { p: BASE });
        // mode&1 == 0 skips the free; null base only decrements.
        api.calls.clear();
        popup_dtor_1d01(&mut api, &p, 0);
        assert_eq!(api.calls.len(), 3);
        assert!(!api.calls.iter().any(|c| matches!(c, Call::Free { .. })));
        popup_dtor_1d01(&mut api, &Popup { base: Far::NULL, ..p }, 1);
        assert_eq!(api.calls[3], Call::Counter { delta: -1 });
        assert_eq!(api.calls.len(), 4);
    }

    // -------------------------------------------------------------------
    // popup_commit_1ae2 (FUN_10d0_1ae2) — the seven law steps,
    // hand-computed against asm 10d0:0x1ae2-0x1c35. The packet
    // arithmetic: rec at 0x1188:0x4e20 → items field address
    // 0x1188:0x4e25 (+5), owner field address 0x1188:0x4e39 (+0x19);
    // the create packet's 11 pushed words (22 bytes, `add sp,0x16`) =
    // [04 00 | 88 11 | 20 4e | 38 13 | d0 10 | c0 11 | b4 1f | 00 00 |
    //   88 11 | 39 4e].
    // -------------------------------------------------------------------
    use std::collections::VecDeque;

    /// Every external call the commit body can make, recorded verbatim.
    #[derive(Clone, Debug, PartialEq, Eq)]
    enum MenuCall {
        Create230 { words: [u16; 11] },
        Dispose234 { popup: Far },
        Hide23c { popup: Far },
        AddItem244 { popup: Far, pose_id: u16, word: u16 },
        Commit250 { popup: Far, count: u16 },
        Report1963 { msg: Far },
        Entry0ec1 { list: Far, index: u32 },
    }

    #[derive(Default)]
    struct MenuRec {
        calls: Vec<MenuCall>,
        /// popup_create_230's dx:ax answer (NULL = the report path).
        create: Far,
        /// pose_entry_0ec1 answers, front-popped per fetch.
        entries: VecDeque<PoseEntry>,
    }

    impl PopupApi for MenuRec {
        fn alloc_402a(&mut self, _size: u16) -> Option<Far> {
            unreachable!("1ae2 never allocates")
        }
        fn popup_init_0a1c(&mut self, _this: Far, _wa: u16, _wc: u16) {
            unreachable!("1ae2 never inits")
        }
        fn popup_show_4(&mut self, _arg0: u16, _param_4: u16, _param_5: u16) -> Far {
            unreachable!("1ae2 never shows")
        }
        fn api_attach_60(&mut self, _popup: Far, _this: Far) {
            unreachable!("1ae2 never attaches")
        }
        fn popup_dispose_8(&mut self, _popup: Far) {
            unreachable!("1ae2 never detaches")
        }
        fn popup_fini_0a80(&mut self, _this: Far, _zero: u16) {
            unreachable!("1ae2 never finis")
        }
        fn free_3f8a(&mut self, _this: Far) {
            unreachable!("1ae2 never frees")
        }
        fn counter_inc(&mut self) {
            unreachable!("1ae2 never counts")
        }
        fn counter_dec(&mut self) {
            unreachable!("1ae2 never counts")
        }
        fn popup_create_230(
            &mut self,
            items: Far,
            zero: u16,
            help: Far,
            template: Far,
            rec: Far,
            style: u32,
        ) -> Far {
            // The verbatim packet, push order; the template pair sits
            // seg-low/off-high (the asm 1b3a/1b3d patch order).
            let words = [
                style as u16,
                (style >> 16) as u16,
                rec.seg,
                rec.off,
                template.off,
                template.seg,
                help.seg,
                help.off,
                zero,
                items.seg,
                items.off,
            ];
            self.calls.push(MenuCall::Create230 { words });
            self.create
        }
        fn popup_dispose_234(&mut self, popup: Far) {
            self.calls.push(MenuCall::Dispose234 { popup });
        }
        fn popup_hide_23c(&mut self, popup: Far) {
            self.calls.push(MenuCall::Hide23c { popup });
        }
        fn popup_add_item_244(&mut self, popup: Far, pose_id: u16, word: u16) {
            self.calls.push(MenuCall::AddItem244 { popup, pose_id, word });
        }
        fn popup_count_commit_250(&mut self, popup: Far, count: u16) {
            self.calls.push(MenuCall::Commit250 { popup, count });
        }
        fn popup_report_1963(&mut self, msg: Far) {
            self.calls.push(MenuCall::Report1963 { msg });
        }
        fn pose_entry_0ec1(&mut self, list: Far, index: u32) -> PoseEntry {
            self.calls.push(MenuCall::Entry0ec1 { list, index });
            self.entries.pop_front().unwrap_or(PoseEntry {
                base: Far::NULL,
                pose_id: 0,
                word: 0,
            })
        }
    }

    /// The hand-computed fixture record (actor+0x73 at 0x1188:0x4e20).
    fn fixture() -> CommitRec {
        CommitRec {
            base: Far { off: 0x4e20, seg: 0x1188 },
            shown: 1,
            list: Far { off: 0x5100, seg: 0x10b8 },
            count: 2,
            popup: Far { off: 0x1234, seg: 0x10c0 },
            owner: Far { off: 0x6000, seg: 0x10d0 },
            gate_a: 7,
            gate_b: 9,
            sel_count: 0x41,
        }
    }

    const POPUP_RET: Far = Far { off: 0x0001, seg: 0x10c0 };
    const ITEMS_AT: Far = Far { off: 0x4e25, seg: 0x1188 }; // rec+5
    const OWNER_AT: Far = Far { off: 0x4e39, seg: 0x1188 }; // rec+0x19

    /// Law step 1 — the gates: +0x1d == 0 OR +0x1f == 0 returns with
    /// ZERO calls (asm 1af7 je / 1b01 jne).
    #[test]
    fn commit_1ae2_gates() {
        let mut r = fixture();
        r.gate_a = 0;
        let mut api = MenuRec::default();
        popup_commit_1ae2(&mut api, &mut r);
        assert!(api.calls.is_empty());

        let mut r = fixture();
        r.gate_b = 0;
        let mut api = MenuRec::default();
        popup_commit_1ae2(&mut api, &mut r);
        assert!(api.calls.is_empty());

        // Both nonzero → proceeds (the create is the first call).
        let mut r = fixture();
        let mut api = MenuRec { create: POPUP_RET, ..Default::default() };
        popup_commit_1ae2(&mut api, &mut r);
        assert!(matches!(api.calls[0], MenuCall::Dispose234 { .. }));
    }

    /// Law step 2 — the cached-dispose: a nonzero cached id disposes
    /// FIRST (asm 1b0f-1b2e, `cmp dword [+0x15],0 / je 1b31`); a 0:0 id
    /// skips it.
    #[test]
    fn commit_1ae2_cached_dispose() {
        let mut r = fixture();
        let mut api = MenuRec { create: POPUP_RET, ..Default::default() };
        popup_commit_1ae2(&mut api, &mut r);
        assert_eq!(api.calls[0], MenuCall::Dispose234 { popup: Far { off: 0x1234, seg: 0x10c0 } });
        assert!(matches!(api.calls[1], MenuCall::Create230 { .. }));

        let mut r = fixture();
        r.popup = Far::NULL;
        let mut api = MenuRec { create: POPUP_RET, ..Default::default() };
        popup_commit_1ae2(&mut api, &mut r);
        assert!(matches!(api.calls[0], MenuCall::Create230 { .. }));
    }

    /// Law step 3 — the create packet verbatim: the 22 bytes (11 words,
    /// push order) for rec = 0x1188:0x4e20, plus the callee-view args.
    #[test]
    fn commit_1ae2_create_packet() {
        let mut r = fixture();
        let mut api = MenuRec { create: POPUP_RET, ..Default::default() };
        popup_commit_1ae2(&mut api, &mut r);
        let MenuCall::Create230 { words } = api.calls[1] else {
            panic!("expected Create230, got {:?}", api.calls[1]);
        };
        // dword 4 | rec seg/off | template off/seg (PTR32 1b3b →
        // 0x1338, BASE 1b3e → sel 0x10d0) | DGROUP seg | help off
        // 0x1fb4 | word 0 | items seg/off (rec+0x19 = 0x4e39).
        assert_eq!(
            words,
            [0x0004, 0x0000, 0x1188, 0x4e20, 0x1338, 0x10d0, 0x11c0, 0x1fb4, 0x0000, 0x1188, 0x4e39]
        );
        // The id is stored off=ax seg=dx (asm 1b5c-1b63).
        assert_eq!(r.popup, POPUP_RET);
    }

    /// Law step 4 — the id-0 report path: a 0:0 create answer reports
    /// DGROUP:0x1fb5 to 10e0:0x1963 and RETURNS (no hide, no loop, no
    /// commit; asm 1b67-1b84).
    #[test]
    fn commit_1ae2_id0_report() {
        let mut r = fixture();
        let mut api = MenuRec::default(); // create answers 0:0
        popup_commit_1ae2(&mut api, &mut r);
        assert_eq!(api.calls.len(), 3); // dispose, create, report
        assert_eq!(api.calls[2], MenuCall::Report1963 { msg: REPORT_MSG_1FB5 });
        assert_eq!(REPORT_MSG_1FB5, Far { off: 0x1fb5, seg: DGROUP_SEG });
        assert_eq!(r.popup, Far::NULL); // the 0:0 store still lands
    }

    /// Law step 5 — the hide gate: shown byte == 0 → +0x23c hide right
    /// after the create (asm 1b8c-1baa); != 0 skips it.
    #[test]
    fn commit_1ae2_hide_gate() {
        let mut r = fixture();
        r.shown = 0;
        let mut api = MenuRec { create: POPUP_RET, ..Default::default() };
        popup_commit_1ae2(&mut api, &mut r);
        assert_eq!(api.calls[2], MenuCall::Hide23c { popup: POPUP_RET });
        assert!(matches!(api.calls[3], MenuCall::Entry0ec1 { .. }));

        let mut r = fixture();
        r.shown = 1;
        let mut api = MenuRec { create: POPUP_RET, ..Default::default() };
        popup_commit_1ae2(&mut api, &mut r);
        assert!(!api.calls.iter().any(|c| matches!(c, MenuCall::Hide23c { .. })));
    }

    /// Law step 6 — the item loop: fetches at i = 0..count ONLY
    /// (unsigned `ja`, asm 1c01-1c0d) through the rec+5 address, each
    /// entry's +8/+0xa reads pushed to +0x244 with the id far.
    #[test]
    fn commit_1ae2_item_loop() {
        let mut r = fixture();
        let mut api = MenuRec {
            create: POPUP_RET,
            entries: VecDeque::from([
                PoseEntry { base: Far { off: 0x0a00, seg: 0x10b8 }, pose_id: 0x11, word: 0x22 },
                PoseEntry { base: Far { off: 0x0a10, seg: 0x10b8 }, pose_id: 0x33, word: 0x44 },
            ]),
            ..Default::default()
        };
        popup_commit_1ae2(&mut api, &mut r);
        let fetches: Vec<&MenuCall> =
            api.calls.iter().filter(|c| matches!(c, MenuCall::Entry0ec1 { .. })).collect();
        assert_eq!(fetches.len(), 2);
        assert_eq!(fetches[0], &MenuCall::Entry0ec1 { list: ITEMS_AT, index: 0 });
        assert_eq!(fetches[1], &MenuCall::Entry0ec1 { list: ITEMS_AT, index: 1 });
        assert_eq!(api.calls[3], MenuCall::AddItem244 { popup: POPUP_RET, pose_id: 0x11, word: 0x22 });
        assert_eq!(api.calls[5], MenuCall::AddItem244 { popup: POPUP_RET, pose_id: 0x33, word: 0x44 });

        // count == 0 → zero fetches, the commit still fires.
        let mut r = fixture();
        r.count = 0;
        let mut api = MenuRec { create: POPUP_RET, ..Default::default() };
        popup_commit_1ae2(&mut api, &mut r);
        assert!(!api.calls.iter().any(|c| matches!(c, MenuCall::Entry0ec1 { .. })));
    }

    /// Law step 7 — the count commit: `+0x21 + 1` with the 16-bit
    /// `inc ax` wrap (asm 1c12-1c17), the popup id far first.
    #[test]
    fn commit_1ae2_count_commit() {
        let mut r = fixture(); // sel_count 0x41
        let mut api = MenuRec { create: POPUP_RET, ..Default::default() };
        popup_commit_1ae2(&mut api, &mut r);
        assert_eq!(api.calls.last(), Some(&MenuCall::Commit250 { popup: POPUP_RET, count: 0x42 }));
        assert_eq!(r.sel_count, 0x41); // never stored back

        let mut r = fixture();
        r.sel_count = 0xffff;
        let mut api = MenuRec { create: POPUP_RET, ..Default::default() };
        popup_commit_1ae2(&mut api, &mut r);
        assert_eq!(api.calls.last(), Some(&MenuCall::Commit250 { popup: POPUP_RET, count: 0x0000 }));
    }

    /// The full seven-step order in one recording: gates → dispose →
    /// create → hide (shown == 0) → fetch/add ×2 → commit, and nothing
    /// else (asm call order + `add sp` pins).
    #[test]
    fn commit_1ae2_full_order() {
        let mut r = fixture();
        r.shown = 0;
        let mut api = MenuRec {
            create: POPUP_RET,
            entries: VecDeque::from([
                PoseEntry { base: Far { off: 0x0a00, seg: 0x10b8 }, pose_id: 0x11, word: 0x22 },
                PoseEntry { base: Far { off: 0x0a10, seg: 0x10b8 }, pose_id: 0x33, word: 0x44 },
            ]),
            ..Default::default()
        };
        popup_commit_1ae2(&mut api, &mut r);
        assert_eq!(
            api.calls,
            vec![
                MenuCall::Dispose234 { popup: Far { off: 0x1234, seg: 0x10c0 } },
                MenuCall::Create230 {
                    words: [4, 0, 0x1188, 0x4e20, 0x1338, 0x10d0, 0x11c0, 0x1fb4, 0, 0x1188, 0x4e39]
                },
                MenuCall::Hide23c { popup: POPUP_RET },
                MenuCall::Entry0ec1 { list: ITEMS_AT, index: 0 },
                MenuCall::AddItem244 { popup: POPUP_RET, pose_id: 0x11, word: 0x22 },
                MenuCall::Entry0ec1 { list: ITEMS_AT, index: 1 },
                MenuCall::AddItem244 { popup: POPUP_RET, pose_id: 0x33, word: 0x44 },
                MenuCall::Commit250 { popup: POPUP_RET, count: 0x42 },
            ]
        );
    }
}
