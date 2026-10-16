//! Seg-1018 per-actor maintenance — `FUN_1018_0f2b` (token enter/exit
//! maintenance), `FUN_1018_0ded` (the dormant pose/verb menu builder),
//! and the two caption wells `FUN_1018_17bc`/`FUN_1018_16b2` (previously
//! opaque exit-tail consumers; ported after the ChromeArts verification).
//! Ledger rows FUN_1018_0f2b + FUN_1018_0ded + FUN_1018_16b2 +
//! FUN_1018_17bc (wave-24 absorption batch + the well follow-up).
//!
//! Sources (all read completely before porting):
//!   * Decomp: `decomp/main16_raw.c:6881-7233` (0f2b) and `:6743-6848`
//!     (0ded); `FUN_1018_0edc` (:6854-6878) corroborates the art-id law;
//!     the wells: `:7399-7494` (16b2) and `:7501-7592` (17bc).
//!   * Asm: capstone 16-bit over `iso_extract/MAIN16.DLL` seg 1018
//!     (ordinal 4, file 0xa000, len 0x2e0f) — 0f2b body 1018:0x0f2b-0x1273
//!     (`retf` 0x1273), 0ded body 1018:0x0ded-0x0edb (`retf` 0x0edb),
//!     16b2 body 1018:0x16b2-0x1779 (`retf` 0x1779), 17bc body
//!     1018:0x17bc-0x187d (`retf` 0x187d).
//!     NE relocations live after the segment data (8-byte records per
//!     WALK_STEPPER_SPEC); every relocated `lcall 0,0xffff` below is
//!     resolved through them (fixup offset = the call's offset word).
//!
//! Twin ports: seg1018.rs (wave-28) carries the SAME two bodies scoped to
//! `Seg1018Api`/`TokenActor` (`popup1_caption_17bc`/`popup2_caption_16b2`
//! there). This module's copies are the `MaintApi`/`ActorEntry`-scoped
//! originals the exit tail calls directly; one body law, two contract
//! layers (seg1018 extends this module's trait, never the reverse).
//!
//! DECODE-vs-DECOMP verification (the wave-5/8 notes are confirmed, with
//! these asm corrections to the decomp text):
//!   * The decomp's "string pointer pushes" (`s_... + 9`, tags 0xf3d,
//!     0x1d8, 0xe32, ...) are Ghidra garble of (a) the Borland prologue
//!     `mov ax,DGROUP / inc bp / push bp / __stkchk` (the decomp's
//!     `FUN_1000_4106` is the stack check, not a trace call — reloc fixup
//!     0x39→1000:4106 at 0x0f39/0x0dfb) and (b) the `nop; push cs; call
//!     rel16` same-segment far-call encoding (`0e e8`), whose pushed CS is
//!     the return segment. Real extra data in the call packets: only the
//!     `push ds; push imm` far ptrs 0x1d8/0x1d9 of the two enter pop-ups
//!     (asm 0x122c-0x122f / 0x1252-0x1255) — see [`POPUP1_LABEL`] /
//!     [`POPUP2_LABEL`].
//!   * Caller frame (asm 0x0f3f): `this` far @bp+6/8, `event` far
//!     @bp+0xa/0xc, `index` word @bp+0xe (→ di). `event[0x17] == 0`
//!     selects ENTER (asm 0x0f94-0x0fa4 setax chain into 0x10cd), else
//!     EXIT (0xfa8). Same frame at the seg-1188 compositor rows (below).
//!   * The exit-tail selectors `FUN_1058_06bc/06fc/0740` push 6 bytes
//!     (index, event seg, event off) but the caller cleans only 4
//!     (`add sp,4`, asm 0x1079/0x1098/0x10b7); the 2-byte/call residue is
//!     healed by the SP-restoring epilogue `lea sp,[bp-2]` (asm 0x126d).
//!     Each returns dx:ax which the next near call consumes as a far ptr
//!     (`push dx; push ax` → callee off=ax, seg=dx). The port models the
//!     observable: `(event, index) -> (ax, dx)` threaded into the 17bc /
//!     16b2 / 130d calls.
//!
//! CALLER CENSUS (raw NE, this decode):
//!   * 0f2b: far-called from the seg-1188 compositor (fixup seg50+0x1493,
//!     PROGRESS 2026-10-12 wave-5 note) AND near-called from four
//!     Ghidra-unemitted seg-1018 wrappers at 0x17ad (fn 0x177a), 0x18f9
//!     (fn 0x187e), 0x195b (fn 0x190b), 0x1c7f (fn 0x196a) — each resolves
//!     an event via a call through the thing's [8/0xa] far field and then
//!     relays `0f2b(this, event, index)`.
//!   * 0ded: ZERO callers in the emitted decomp (`grep FUN_1018_0ded`
//!     hits only the definition, main16_raw.c:6738-6743) — the ledger's
//!     "dormant" verdict stands FOR THE DECOMP TEXT. Raw asm refines it:
//!     the unemitted function 1018:0x1274-0x130c calls 0ded at 0x129e
//!     (`push cs; call 0xded`, args = (this, the+8 far field +8, word
//!     [bp+0xe] the body never reads)), and the seg-1188 compositor
//!     far-calls that function at fixup seg50+0x151b with the SAME 5-word
//!     frame as the 0f2b row at seg50+0x1493 (disasm 0x1511-0x151f:
//!     `push es; push es:[bx+0x22]; push es:[bx+0x20]; lcall; add sp,0xa`).
//!     seg50+0x11b0 → `FUN_1018_130d` (an exit-tail callee) is the third
//!     compositor row. So 0ded is decomp-dormant but asm-reachable through
//!     the compositor's unemitted dispatch surface.
//!
//! Zero render delta: this module is unwired infrastructure — no playback
//! surface is touched (lib.rs gains one `pub mod` line; nothing consumes
//! it), exactly like the engine's non-playback paths.

/// A 16-bit far pointer in the callee-arg order the body pushes it
/// (offset word low, segment word high — asm `push seg; push off`).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct Far {
    pub off: u16,
    pub seg: u16,
}

impl Far {
    /// The asm 32-bit NULL compare (`cmp dword [bp+0xa],0`, 0x0f42).
    pub const NULL: Far = Far { off: 0, seg: 0 };

    /// Same-segment address arithmetic (`mov ax,off; add ax,N`, e.g.
    /// 0x0e02 `add ax,0x48`, 0x100f/0x1108 `add ax,0x73`, 0x102e/0x113b
    /// `add dx,0x27`) — 16-bit offset wrap, segment unchanged.
    pub fn disp(self, disp: u16) -> Far {
        Far {
            off: self.off.wrapping_add(disp),
            seg: self.seg,
        }
    }
}

/// MAIN16 DGROUP — the DS every function prologue loads
/// (`mov ax,0xffff; ... mov ds,ax`, relocated: fixup flags 0x2 target
/// ordinal 0x39=57 → gid 0x11c0; PLAN.md seg-naming law). The enter
/// pop-up label far ptrs are DS-relative immediates.
pub const DGROUP_SEG: u16 = 0x11c0;

/// Enter pop-up #1 label far ptr — `push ds; push 0x1d8`
/// (asm 1018:0x122c-0x122f; decomp :7087 renders it as a garbled string).
pub const POPUP1_LABEL: Far = Far {
    off: 0x1d8,
    seg: DGROUP_SEG,
};

/// Enter pop-up #2 label far ptr — `push ds; push 0x1d9`
/// (asm 1018:0x1252-0x1255; decomp :7104).
pub const POPUP2_LABEL: Far = Far {
    off: 0x1d9,
    seg: DGROUP_SEG,
};

/// The five dwords every `FUN_1008_0d71` site pushes
/// (`66 6a 00/ff` ×5: asm 0x0f64-0x0f72, 0x121d-0x1229, 0x1243-0x124f,
/// 0x0e8f-0x0e9d). Push order 0,0,0,-1,0 → memory low→high
/// [0, -1, 0, 0, 0] (last push is the callee's first dword).
pub const POPUP_RECT: [u32; 5] = [0, 0xffff_ffff, 0, 0, 0];

/// Token art id stored to actor+0x36 on ENTER
/// (decomp :7011; asm 1018:0x111a `mov word es:[bx+0x36],0x386`;
/// `FUN_1018_0edc` :6865 is the same store in the standalone selector).
pub const ENTER_TOKEN_ART_ID: u16 = 0x386;

/// Exit art id when the seg-1188 engine-table word +0x14 == 1
/// (decomp :7131; asm 0x0fe2 `mov ax,0x3aa`; cf. `FUN_1018_0edc` :6869).
pub const EXIT_ART_ID_KIND1: u16 = 0x3aa;

/// Exit art id otherwise (decomp :7134; asm 0x0fe7; cf. 0edc :6872).
pub const EXIT_ART_ID_DEFAULT: u16 = 0x387;

// ── Actor/entry offsets (binary layout; only fields the two bodies touch) ──

/// actor+0x27 — the token image record is INTERIOR to the actor (same
/// segment: `mov dx,[bp+6]; add dx,0x27` then `es:[bx+8/+0xa/+0xe]`,
/// asm 0x1028-0x1056 / 0x1135-0x1163). Its touched fields land at
/// actor+0x2f/+0x31/+0x35.
pub const TOKEN_IMAGE_BASE: u16 = 0x27;
/// actor+0x36 — current token art id (enter 0x386 :7011, exit 0x3aa/0x387
/// :7130-7136; read back as the vt+0x34 image id :7024/:7162).
pub const ART_ID: u16 = 0x36;
/// actor+0x3c/+0x3e — enter pop-up #1 position pair
/// (decomp :7090-7091; asm 0x1233/0x1237).
pub const POPUP1_POS: u16 = 0x3c;
/// actor+0x40/+0x42 — enter pop-up #2 position pair
/// (decomp :7107-7108; asm 0x1259/0x125d).
pub const POPUP2_POS: u16 = 0x40;
/// actor+0x44/+0x46 — menu pop-up position pair, read at BOTH the 0f2b
/// head apply (:6972-6973; asm 0x0f81/0x0f85) and the 0ded tail apply
/// (:6842-6843; asm 0x0ec3/0x0ec7).
pub const MENU_POPUP_POS: u16 = 0x44;
/// actor+0x48 — menu container base (address arithmetic off the actor
/// base: 0f2b head `add ax,0x48` 0x0f55; 0ded every container arg,
/// 0x0e02/0x0e45/0x0e6b/0x0e7d).
pub const MENU_CONTAINER: u16 = 0x48;
/// actor+0x73 — `FUN_10d0_1a68` menu-mode target base
/// (decomp :7004/:7151; asm 0x100f/0x1108).
pub const MENU_MODE_BASE: u16 = 0x73;
/// actor+0x9e/+0xa0 — the four 4-byte far-ptr slots whose targets get the
/// literal-id SetImage (decomp :7036-7037; asm 0x118e-0x1198
/// `mov ax,es:[bx+0xa0] / mov dx,es:[bx+0x9e]`). The stored pointers are
/// dereference-only: their VALUES never enter the call args (the pushes
/// read the TARGET's +8/+0xa, asm 0x11a0-0x11a7), so the port indexes the
/// dereferenced [`SlotTarget`] records directly and keeps the stored
/// far ptrs engine-side.
pub const SLOT_PTRS: u16 = 0x9e;
/// actor+0xae (+i*2) — the four word latches set to 1 on enter
/// (decomp :7033; asm 0x01174-0x0117d `si*2` stride).
pub const SLOT_LATCHES: u16 = 0xae;
/// actor+0xb6/+0xb8 (+i*4) — per-slot poll word pairs: OR'd nonzero →
/// vt+0x364 poll, then both cleared (decomp :7057/:7060-7061/:7072-7073;
/// asm 0x11c8-0x11d2 / 0x11de-0x11f1 / 0x11fe-0x1205).
pub const POLL_WORDS: u16 = 0xb6;
/// actor+0xc6/+0xc8 — the word pair every vt+0x368 call passes
/// (decomp :6985-6986/:7119-7120; asm 0x0fc1/0x0fc6, 0x10df/0x10e4).
pub const ART_MODE_ARGS: u16 = 0xc6;
/// actor+0xf9 — the ENTERED byte latch: enter skips its sequence when set
/// and (re)sets it (:6981/:7077; asm 0x0fad... 0x10d0/0x1217); exit clears
/// it only when set (:7114-7115; asm 0x0fad? — 0x10d0 is enter; exit is
/// 0x0fab/0x0fb6).
pub const ENTERED_LATCH: u16 = 0xf9;
/// actor+0xfa — the image gate byte: gates the token-image SetImage on
/// enter (:7012; asm 0x1123) and the 1a68+SetImage pair on exit
/// (:7147; asm 0x1002).
pub const IMAGE_GATE: u16 = 0xfa;
/// actor+0xfc — slot-count word WRITTEN 4 before the enter loop
/// (decomp :7031; asm 0x1168); never read by either body (omitted-read
/// note per ledger discipline — the loop bound is the immediate 4,
/// asm 0x120d `cmp si,4`).
pub const SLOT_COUNT: u16 = 0xfc;

// ── Event / roster offsets ──

/// event+0x15 — word forwarded to `FUN_10d0_1c36` by the 0f2b head
/// (decomp :6949; asm 0x0f4e `push word es:[bx+0x15]`).
pub const EVENT_W15: u16 = 0x15;
/// event+0x17 — enter/exit selector word (0 = enter; decomp :6980;
/// asm 0x0f94 `cmp word es:[bx+0x17],0`).
pub const EVENT_KIND: u16 = 0x17;
/// event+0x21/+0x23 — pop-up position pair for the 0f2b head apply
/// (decomp :6968-6969; asm 0x0f76/0x0f7a).
pub const EVENT_POPUP_POS: u16 = 0x21;
/// roster+4 — dword entry count, the 0ded append-loop bound
/// (decomp :6782 `while (... < *(ulong *)(X + 4))`; asm 0x0e5e
/// `mov eax,es:[bx+4]` + 0x0e63 unsigned `cmp`/`ja`).
pub const ROSTER_COUNT: u16 = 4;

/// Number of slot iterations — the immediate 4 of the enter loop
/// (asm 0x120d `cmp si,4; jl`), also stored to actor+0xfc.
pub const SLOT_ITERATIONS: u32 = 4;

/// The token image record interior to the actor at +0x27 (asm derefs
/// +8/+0xa words as SetImage args and clears the +0xe byte after).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct TokenImage {
    /// record+8 (actor+0x2f) — first pushed word of vt+0x34.
    pub w8: u16,
    /// record+0xa (actor+0x31) — second pushed word of vt+0x34.
    pub wa: u16,
    /// record+0xe (actor+0x35) — cleared to 0 after each vt+0x34
    /// (asm 0x1053/0x1160 `mov byte es:[bx+0xe],0`).
    pub done: u8,
}

/// A remote slot-target record (the far object stored at actor+0x9e+i*4).
/// Only its +8/+0xa words and +0xe byte are touched by the enter loop.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct SlotTarget {
    /// record+8.
    pub w8: u16,
    /// record+0xa.
    pub wa: u16,
    /// record+0xe — cleared to 0 after the slot's SetImage (asm 0x11b9).
    pub done: u8,
}

/// The compositor obj-table entry (`this`, [bp+6:bp+8]) — exactly the
/// fields `FUN_1018_0f2b`/`FUN_1018_0ded` read or write, named by their
/// binary offsets (consts above carry the decomp/asm cites).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ActorEntry {
    /// The entry's far base ([bp+6:bp+8]) — identity passed through to the
    /// unported seg-1018 callees (28b9/2857/1427/130d take it); the ported
    /// wells ([`popup1_caption_17bc`]/[`popup2_caption_16b2`]) read this
    /// entry's popup pairs directly instead.
    pub base: Far,
    /// Interior token image record @+0x27.
    pub token_image: TokenImage,
    /// +0x36 art id.
    pub art_id: u16,
    /// +0x3c/+0x3e.
    pub popup1: (u16, u16),
    /// +0x40/+0x42.
    pub popup2: (u16, u16),
    /// +0x44/+0x46.
    pub menu_popup: (u16, u16),
    /// +0x9e/+0xa0 stored far ptrs (deref-only — see [`SLOT_PTRS`]).
    pub slot_ptrs: [Far; 4],
    /// +0xae..+0xb5 word latches.
    pub slot_latches: [u16; 4],
    /// +0xb6..+0xc5 poll word pairs.
    pub poll_words: [(u16, u16); 4],
    /// +0xc6/+0xc8 vt+0x368 argument pair.
    pub art_mode: (u16, u16),
    /// +0xf9 entered latch (byte).
    pub entered_latch: u8,
    /// +0xfa image gate (byte).
    pub image_gate: u8,
    /// +0xfc slot-count word (written 4, never read here).
    pub slot_count: u16,
}

/// The maintenance event (`event`, [bp+0xa:bp+0xc]) — fields the body reads.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct MaintEvent {
    /// The event's far base (passed to 1427/06bc/06fc/0740; NULL-checked).
    pub base: Far,
    /// +0x15 word (1c36 arg).
    pub w15: u16,
    /// +0x17 kind word (0 = enter).
    pub kind: u16,
    /// +0x21/+0x23 pop-up position pair.
    pub popup: (u16, u16),
}

/// The menu-source container 0ded appends from (`X`, [bp+0xa:bp+0xc]).
/// The raw caller (1018:0x1274) passes `the+8 far field +8` as this base.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct MenuRoster {
    /// The roster's far base ([bp+0xa:bp+0xc]).
    pub base: Far,
    /// dword @roster+4 — entry count ([`ROSTER_COUNT`]).
    pub count: u32,
}

/// Every external effect of the two bodies, one method per callee, with
/// the exact pushed-argument shapes (callee view: bp+6 = last push).
/// Unwired by design; the tests drive a recording impl.
pub trait MaintApi {
    /// `FUN_10d0_1c36(container: far, flag: word)` — menu open/clear.
    /// Sites: 0f2b head (container=this+0x48, flag=event[0x15];
    /// asm 0x0f4b-0x0f61, reloc 0xf5d → 10d0:1c36) and 0ded post-loop
    /// (container, flag=1; asm 0x0e69-0x0e7a, reloc 0xe76).
    fn menu_open_1c36(&mut self, container: Far, flag: u16);

    /// `FUN_1008_0d71(w1, w2, w3, w4, d0..d4)` — the pop-up apply.
    /// Caller cleans 0x1c bytes (asm 0x0f8e/0x1240/0x1266/0x0ed0). The
    /// five dwords are [`POPUP_RECT`] at all four sites — and at the
    /// three unemitted 1018:0x1a40 teardown wells too (asm 0x1a75-
    /// 0x1ae1; six o32 pushes = w3/w4 = 0 + this same rect; pairs
    /// +0x3c/+0x3e, +0x40/+0x42, +0x44/+0x46). Sites:
    /// 0f2b head (w=this[0x44], this[0x46], event[0x21], event[0x23];
    /// reloc 0xf8a → 1008:0d71), the two enter pop-ups (w=this[0x3c],
    /// this[0x3e], 0x1d8, DGROUP / this[0x40], this[0x42], 0x1d9, DGROUP;
    /// relocs 0x123c/0x1262), and the 0ded tail (w=this[0x44],
    /// this[0x46], rec[0x21], rec[0x23]; reloc 0xecc).
    fn popup_apply_0d71(&mut self, w1: u16, w2: u16, w3: u16, w4: u16, rect: [u32; 5]);

    /// api object (`DAT_11c0_4f0c`, `les bx,[0x4f0c]`) vtable slot +0x368:
    /// `lcall es:[bx+0x368]` with (actor[0xc6], actor[0xc8], mode).
    /// mode 0 = enter (asm 0x10da-0x10f2, `push 0`), 1 = exit
    /// (asm 0x0fbc-0x0fd4, `push 1`); decomp :6984-6995 / :7116-7121.
    fn api_art_mode_368(&mut self, w_c6: u16, w_c8: u16, mode: u16);

    /// api vtable slot +0x34 — the SetImage verb: (record+8, record+0xa,
    /// id). asm 0x1037-0x104d / 0x1144-0x115a (token image, id from
    /// actor+0x36) and 0x119e-0x11b3 (slot targets, LITERAL id 1 ×4).
    /// The two record words are read from the RECEIVER record in this
    /// body (asm `les bx,[bp-8/-0xe/-0x12]; push es:[bx+0xa]; push
    /// es:[bx+8]`) — whether they are the real engine receiver or two
    /// scalars is not decidable here [INFERENCE]; the pushed shape is
    /// exact. Callers clear the record's +0xe byte AFTER the call.
    fn api_set_image_34(&mut self, rec_w8: u16, rec_wa: u16, id: u16);

    /// api vtable slot +0x364 — the per-slot poll: (actor[0xb6+i*4],
    /// actor[0xb8+i*4]) (asm 0x11de-0x11f1; decomp :7058-7062).
    fn api_poll_364(&mut self, w_b6: u16, w_b8: u16);

    /// Far read of the seg-1188 engine table: `les bx,[0x4f4c];
    /// cmp word es:[bx+0x14],1` (asm 0x0fd7-0x0fdb; decomp :7126).
    /// Drives the 0x3aa/0x387 exit art-id selection.
    fn compositor_word_14(&mut self) -> u16;

    /// `FUN_1018_28b9(actor: far)` — enter-path helper, same-segment
    /// `push cs; call 0x28b9` (asm 0x10f5-0x1100; decomp :7000).
    fn fn_28b9(&mut self, actor: Far);

    /// `FUN_1018_2857(actor: far)` — exit-path helper
    /// (asm 0x0ff1-0x0ffc; decomp :7145).
    fn fn_2857(&mut self, actor: Far);

    /// `FUN_10d0_1a68(base=this+0x73, mode)` — menu mode apply.
    /// mode 0 on enter (asm 0x1103-0x111b, reloc 0x1110; decomp :7009),
    /// 1 on exit (asm 0x100a-0x101b, reloc 0x1017; decomp :7156).
    fn menu_mode_1a68(&mut self, base: Far, mode: u16);

    /// `FUN_1018_1427(actor, event, index)` — exit tail, 5-word frame
    /// `push di; push [bp+0xc]; push [bp+0xa]; push [bp+8]; push [bp+6]`
    /// (asm 0x1058-0x106a; decomp :7185).
    fn fn_1427(&mut self, actor: Far, event: Far, index: u16);

    /// `FUN_1058_06bc(event, index) -> (ax, dx)` — exit-tail selector
    /// (asm 0x106d-0x1079, reloc 0x1075 → 1058:06bc; decomp :7192).
    fn sel_06bc(&mut self, event: Far, index: u16) -> (u16, u16);

    /// `FUN_1058_06fc(event, index) -> (ax, dx)` (asm 0x108c-0x1098,
    /// reloc 0x1094; decomp :7207).
    fn sel_06fc(&mut self, event: Far, index: u16) -> (u16, u16);

    /// `FUN_1058_0740(event, index) -> (ax, dx)` (asm 0x10ab-0x10b7,
    /// reloc 0x10b3; decomp :7222).
    fn sel_0740(&mut self, event: Far, index: u16) -> (u16, u16);

    /// `FUN_1018_130d(sel: far=(dx:ax), actor)` (asm 0x10ba-0x10c7;
    /// decomp :7229). Also compositor-reached (fixup seg50+0x11b0).
    fn fn_130d(&mut self, sel: Far, actor: Far);

    /// `FUN_10d0_1968(container: far)` — create the menu
    /// (asm 0x0e05-0x0e0e, reloc 0xe0a → 10d0:1968; decomp :6779).
    fn menu_create_1968(&mut self, container: Far);

    /// `FUN_10b8_0f0e(roster: far, index: dword)` — load entry record.
    /// Returns the record far ptr (dx:ax) plus the record's +0x21/+0x23
    /// words — the two derefs the body itself performs at the FINAL call
    /// site (asm 0x0eb5-0x0ebf `les bx,[bp-0x12]; push es:[bx+0x23/0x21]`);
    /// the loop sites read only the pointer (for the +0x19 label). Sites:
    /// loop 0x0e1b-0x0e32 (reloc 0xe2e → 10b8:0f0e; decomp :6790) and
    /// final 0x0e8f-0x0eac (reloc 0xea8; decomp :6833, index literal 1).
    fn entry_record_f0e(&mut self, roster: Far, index: u32) -> (Far, u16, u16);

    /// `FUN_10d0_18b2(container: far, label: far)` — append one entry.
    /// label = record far ptr with +0x19 added to the OFFSET in this body
    /// (asm 0x0e3b-0x0e3e `mov ax,[bp-0xe]; add ax,0x19`; decomp :6795).
    /// Call site 0x0e41-0x0e54, reloc 0xe50 → 10d0:18b2; decomp :6801.
    fn menu_append_18b2(&mut self, container: Far, label: Far);

    /// `FUN_10d0_1ae2(container: far)` — commit the menu
    /// (asm 0x0e7d-0x0e8c, reloc 0xe88 → 10d0:1ae2; decomp :6819).
    fn menu_commit_1ae2(&mut self, container: Far);

    // ── The caption wells' callees (FUN_1018_16b2 / FUN_1018_17bc) ──

    /// `FUN_1108_1595(rec: far) -> (ax, dx)` — resolve a string-handle
    /// record to its text far ptr: the body reads rec+8 (off) / +0xa
    /// (seg) after `FUN_1000_4080(rec+0xc)` (decomp :20363-20377; the
    /// +8/+0xa words are the same pair `FUN_1108_163c` clears). Well
    /// sites: 17bc asm 0x17da (arg = sel+0xe), 16b2 asm 0x16d6
    /// (arg = `FUN_1088_1e42(sel)`).
    fn fn_1595(&mut self, rec: Far) -> Far;

    /// `FUN_1000_0f52(s: far) -> ax` — far strlen: NULL-guarded scan to
    /// the NUL terminator, the capitalize loop's bound (decomp
    /// :1217-1241; well sites asm 0x16ea / 0x17ee, result → di).
    fn strlen_0f52(&mut self, s: Far) -> u16;

    /// `FUN_1000_3212(ch: word) -> al` — Borland `toupper`: the DGROUP
    /// class table at +0x48c5 bit 3 set → ch-0x20, else ch; 0xffff
    /// passes through (decomp :3211-3226). The loop pushes the cwde'd
    /// char word (asm 0x171e-0x1720 / 0x1822-0x1824).
    fn upper_3212(&mut self, ch: u16) -> u8;

    /// `FUN_1000_3f8a(s: far)` — far-heap free of the fetched text:
    /// chain 3f8a → 45b1 → 469a(ptr, heap word DAT_11c0_003d) → 43ad,
    /// NULL-guarded at 469a (`(ptr|word)==0` skips; decomp :3832,
    /// :4364, :4393-4405). Named `far_free_3f8a` in both this module
    /// and seg1018.rs (whose wave-28 `draw_text_3f8a` spelling was
    /// folded away with the duplicate declarations). Well sites: asm
    /// 0x1761-0x176c / 0x1865-0x1870 (arg = the resolved string).
    fn far_free_3f8a(&mut self, s: Far);

    /// `mov al, es:[bx+si]` — byte read on the far string (asm
    /// 0x16fc-0x1701 / 0x1800-0x1805: `les bx,[bp-6]; add bx,si;
    /// mov al,es:[bx]`).
    fn far_byte_at(&mut self, base: Far, off: u16) -> u8;

    /// `mov es:[bx+si], al` — the in-place capitalize store (asm
    /// 0x1728-0x172d / 0x182c-0x1831).
    fn set_far_byte(&mut self, base: Far, off: u16, v: u8);
}

/// `FUN_1018_0f2b` — per-actor token enter/exit maintenance
/// (main16_raw.c:6881-7233; asm 1018:0x0f2b-0x1273, `retf` 0x1273).
/// Returns ax = 0 (both paths end `xor ax,ax`, asm 0x1269).
///
/// Structure 1:1 with the asm:
///   * `event.base == NULL` → no-op (asm 0x0f42 `je 0x33e` → 0x1269).
///   * head: 1c36(actor+0x48, event[0x15]) then 0d71 head apply.
///   * `event[0x17] == 0` → [`enter`], else [`exit`] (module docs).
pub fn token_enter_exit_0f2b(
    api: &mut dyn MaintApi,
    actor: &mut ActorEntry,
    slot_targets: &mut [SlotTarget; 4],
    event: &MaintEvent,
    index: u16,
) -> u16 {
    if event.base == Far::NULL {
        return 0;
    }
    let container = actor.base.disp(MENU_CONTAINER);
    // asm 0x0f4b-0x0f61: push event[0x15]; push actor+0x48 far; lcall 1c36.
    api.menu_open_1c36(container, event.w15);
    // asm 0x0f64-0x0f8e: five rect dwords; event[0x23], event[0x21];
    // actor[0x46], actor[0x44]; lcall 0d71 (callee view: 44, 46, 21, 23).
    api.popup_apply_0d71(
        actor.menu_popup.0,
        actor.menu_popup.1,
        event.popup.0,
        event.popup.1,
        POPUP_RECT,
    );
    // asm 0x0f91-0x0fa4: cmp event[0x17],0 → setax chain.
    if event.kind == 0 {
        enter(api, actor, slot_targets);
    } else {
        exit(api, actor, event, index);
    }
    0
}

/// The ENTER branch (asm 0x10cd-0x1272; decomp :6981-7111).
fn enter(api: &mut dyn MaintApi, actor: &mut ActorEntry, slot_targets: &mut [SlotTarget; 4]) {
    // asm 0x10d0-0x10d6: cmp byte [actor+0xf9],0; jne 0x1214 (skip sequence).
    if actor.entered_latch == 0 {
        // asm 0x10da-0x10f2: push 0; [0xc8]; [0xc6]; vt+0x368 (:6984-6995).
        api.api_art_mode_368(actor.art_mode.0, actor.art_mode.1, 0);
        // asm 0x10f5-0x1100: FUN_1018_28b9(this) (:7000).
        api.fn_28b9(actor.base);
        // asm 0x1103-0x1114: push 0; this+0x73 far; lcall 1a68 (:7009).
        api.menu_mode_1a68(actor.base.disp(MENU_MODE_BASE), 0);
        // asm 0x111a: actor[0x36] = 0x386 (:7011).
        actor.art_id = ENTER_TOKEN_ART_ID;
        // asm 0x1123: gate +0xfa == 0 → token-image SetImage (:7012).
        if actor.image_gate == 0 {
            set_token_image(api, actor);
        }
        // asm 0x1168: actor[0xfc] = 4 (:7031).
        actor.slot_count = SLOT_ITERATIONS as u16;
        // asm 0x116f-0x1212: si = 0..4 loop.
        for i in 0..SLOT_ITERATIONS as usize {
            // asm 0x1174-0x117d: actor[0xae + si*2] = 1 (:7033).
            actor.slot_latches[i] = 1;
            // asm 0x1184-0x11a7: slot far ptr [0x9e+si*4] deref; push 1;
            // push target[0xa]; push target[8]; vt+0x34 (:7036-7052).
            let (w8, wa) = (slot_targets[i].w8, slot_targets[i].wa);
            api.api_set_image_34(w8, wa, 1);
            // asm 0x11b6-0x11b9: target[0xe] = 0 (:7054).
            slot_targets[i].done = 0;
            // asm 0x11be-0x11d2: if ([0xb6+si*4] | [0xb8+si*4]) != 0 (:7057).
            if actor.poll_words[i].0 | actor.poll_words[i].1 != 0 {
                // asm 0x11d4-0x11f1: push [0xb8]; push [0xb6]; vt+0x364.
                api.api_poll_364(actor.poll_words[i].0, actor.poll_words[i].1);
                // asm 0x11f4-0x1205: both cleared AFTER the call (:7072-7073).
                actor.poll_words[i] = (0, 0);
            }
        }
    }
    // asm 0x1214-0x121b: actor[0xf9] = 1 — reached on every enter,
    // latched or not (:7077).
    actor.entered_latch = 1;
    // asm 0x121d-0x1240: rect; ds:0x1d8; [0x3e]; [0x3c]; 0d71 (:7087-7095).
    api.popup_apply_0d71(actor.popup1.0, actor.popup1.1, POPUP1_LABEL.off, POPUP1_LABEL.seg, POPUP_RECT);
    // asm 0x1243-0x1266: same with ds:0x1d9 and [0x40]/[0x42] (:7104-7111).
    api.popup_apply_0d71(actor.popup2.0, actor.popup2.1, POPUP2_LABEL.off, POPUP2_LABEL.seg, POPUP_RECT);
}

/// The EXIT branch (asm 0xfa8-0x10ca; decomp :7107-7229).
fn exit(api: &mut dyn MaintApi, actor: &mut ActorEntry, event: &MaintEvent, index: u16) {
    // asm 0x0fad... 0x0fab-0x0fb1: cmp byte [actor+0xf9],0; je 0xff1 (:7114).
    if actor.entered_latch != 0 {
        // asm 0x0fb3-0x0fb6: actor[0xf9] = 0 (:7115).
        actor.entered_latch = 0;
        // asm 0x0fbc-0x0fd4: push 1; [0xc8]; [0xc6]; vt+0x368 (:7116-7121).
        api.api_art_mode_368(actor.art_mode.0, actor.art_mode.1, 1);
        // asm 0x0fd7-0x0fed: [0x4f4c]+0x14 == 1 ? 0x3aa : 0x387 → [0x36]
        // (:7126-7136).
        actor.art_id = if api.compositor_word_14() == 1 {
            EXIT_ART_ID_KIND1
        } else {
            EXIT_ART_ID_DEFAULT
        };
    }
    // asm 0x0ff1-0x0ffc: FUN_1018_2857(this) — runs on EVERY exit (:7145).
    api.fn_2857(actor.base);
    // asm 0x1002: gate +0xfa == 0 → 1a68(+0x73, 1) + token SetImage (:7147).
    if actor.image_gate == 0 {
        // asm 0x100a-0x101b: push 1; this+0x73 far; lcall 1a68 (:7148-7156).
        api.menu_mode_1a68(actor.base.disp(MENU_MODE_BASE), 1);
        // asm 0x101e-0x1056: token-image SetImage, id read from [0x36]
        // (:7157-7171) — the freshly selected 0x3aa/0x387 when the
        // unenter ran, else whatever the field held.
        set_token_image(api, actor);
    }
    // asm 0x1058-0x106a: 1427(this, event, index) (:7185).
    api.fn_1427(actor.base, event.base, index);
    // asm 0x106d-0x10c7: the three selector/consumer pairs; each return
    // dx:ax becomes the next call's far first arg (off=ax, seg=dx).
    // The first two consumers are the ported wells (this module); 130d
    // stays an opaque hop.
    let (ax, dx) = api.sel_06bc(event.base, index); // :7192
    popup1_caption_17bc(api, actor, Far { off: ax, seg: dx }); // :7200
    let (ax, dx) = api.sel_06fc(event.base, index); // :7207
    popup2_caption_16b2(api, actor, Far { off: ax, seg: dx }); // :7215
    let (ax, dx) = api.sel_0740(event.base, index); // :7222
    api.fn_130d(Far { off: ax, seg: dx }, actor.base); // :7229
}

/// The token-image SetImage shared by both branches (byte-identical asm
/// shapes 0x101e-0x1056 exit / 0x112b-0x1163 enter): id = actor[0x36],
/// record words from the +0x27 interior record, +0xe byte cleared after.
fn set_token_image(api: &mut dyn MaintApi, actor: &mut ActorEntry) {
    let id = actor.art_id; // asm 0x1020-0x1025 / 0x112b-0x1132
    let (w8, wa) = (actor.token_image.w8, actor.token_image.wa);
    api.api_set_image_34(w8, wa, id);
    actor.token_image.done = 0; // asm 0x1050-0x1056 / 0x115d-0x1163
}

/// `FUN_1018_0ded` — the dormant pose/verb menu builder
/// (main16_raw.c:6743-6848; asm 1018:0x0ded-0x0edb, `retf` 0x0edb).
/// Returns ax = 0 (asm 0x0ed3). DORMANCY: zero callers in the emitted
/// decomp; raw-asm reachable only through unemitted 1018:0x1274 (call at
/// 0x129e), which the seg-1188 compositor far-calls at fixup seg50+0x151b
/// (module header has the full census).
///
/// Body 1:1: 1968(container) → for i in 0..roster.count: f0e(roster, i) +
/// 18b2(container, rec+0x19) → 1c36(container, 1) → 1ae2(container) →
/// f0e(roster, 1) → 0d71 tail apply. The raw caller's third stack word
/// ([bp+0xe]) is never read by the body (omitted-never-read note; it
/// exists only in the caller's push at 0x1285).
pub fn pose_verb_menu_0ded(api: &mut dyn MaintApi, actor: &mut ActorEntry, roster: &MenuRoster) -> u16 {
    // asm 0x0dff-0x0e0e: container = this+0x48; lcall 1968 (:6775-6779).
    let container = actor.base.disp(MENU_CONTAINER);
    api.menu_create_1968(container);
    // asm 0x0e11-0x0e19: dword loop counter = 0.
    let mut i: u32 = 0;
    // asm 0x0e5b-0x0e67: while (i < roster[+4]) — UNSIGNED (`ja`).
    while i < roster.count {
        // asm 0x0e1b-0x0e32: push i (dword); roster far; lcall 0f0e (:6790).
        let (rec, _w21, _w23) = api.entry_record_f0e(roster.base, i);
        // asm 0x0e35-0x0e54: label = (rec.off + 0x19, rec.seg); push label;
        // push this+0x48; lcall 18b2 (:6795-6801).
        api.menu_append_18b2(
            container,
            Far {
                off: rec.off.wrapping_add(0x19),
                seg: rec.seg,
            },
        );
        // asm 0x0e57: inc dword [bp-6].
        i += 1;
    }
    // asm 0x0e69-0x0e7a: push 1; container; lcall 1c36 (:6808-6812).
    api.menu_open_1c36(container, 1);
    // asm 0x0e7d-0x0e8c: push container; lcall 1ae2 (:6815-6819).
    api.menu_commit_1ae2(container);
    // asm 0x0e8f-0x0eac: push 1 (dword); roster far; lcall 0f0e (:6833);
    // the record's +0x21/+0x23 words are dereferenced host-side here
    // (asm 0x0eb5-0x0ebf).
    let (_rec, w21, w23) = api.entry_record_f0e(roster.base, 1);
    // asm 0x0eaf-0x0ed0: rect; rec[0x23]; rec[0x21]; this[0x46];
    // this[0x44]; lcall 0d71 (callee view: 44, 46, 21, 23) (:6838-6846).
    api.popup_apply_0d71(actor.menu_popup.0, actor.menu_popup.1, w21, w23, POPUP_RECT);
    0
}

/// `FUN_1018_17bc` — the TITLE well, drawn at the popup-1 pair
/// (main16_raw.c:7501-7592; asm 1018:0x17bc-0x187d). Returns ax = 0
/// (asm 0x1873 `xor ax,ax`).
///
/// Body 1:1. Frame: [bp+6:8] = the actor (second stack arg), [bp+0xa:c]
/// = the far first arg the exit tail threads from `sel_06bc`'s return.
/// The decomp's "string pointer pushes" (:7503-7592 passim) are the
/// usual Ghidra garble of the relocated `lcall 0,0xffff` packets (see
/// module header).
///   * `S = 1595(sel + 0xe)` — the arg's far OFFSET gains 0xe, segment
///     unchanged (asm 0x17d0-0x17e2 `mov ax,[bp+0xa]; add ax,0xe; push
///     [bp+0xc]; push ax; lcall 1595`), result `mov [bp-4],dx; mov
///     [bp-6],ax`.
///   * the shared tail [`caption_common`] with the actor's +0x3c/+0x3e
///     pair (asm 0x1852-0x1859 `push es:[bx+0x3e]; push es:[bx+0x3c]`).
///   * `far_free_3f8a(S)` (asm 0x1865-0x1870) — inside the tail.
/// The actor is read-only here (the body never stores through [bp+6]).
pub fn popup1_caption_17bc(api: &mut dyn MaintApi, actor: &ActorEntry, sel: Far) -> u16 {
    let s = api.fn_1595(Far {
        off: sel.off.wrapping_add(0xe),
        seg: sel.seg,
    });
    caption_common(api, actor.popup1, s)
}

/// `FUN_1018_16b2` — the NAME well, drawn at the popup-2 pair
/// (main16_raw.c:7399-7494; asm 1018:0x16b2-0x1779). Returns ax = 0
/// (asm 0x176f `xor ax,ax`).
///
/// Body 1:1, differing from [`popup1_caption_17bc`] only in the fetch
/// chain and the draw pair:
///   * `S = 1595(1e42(sel))` — `FUN_1088_1e42` is pure far-offset
///     address arithmetic `p + 0x2e` (asm 1088:0x1e53-0x1e59 `mov
///     dx,[bp+8]; mov ax,[bp+6]; add ax,0x2e; retf`), i.e. exactly the
///     [`Far::disp`] law, so no trait hop models it; 16b2 calls it at
///     asm 0x16c6-0x16cc and feeds the far result to 1595 at
///     0x16d4-0x16de.
///   * the shared tail with the actor's +0x40/+0x42 pair (asm
///     0x174e-0x1755 `push es:[bx+0x42]; push es:[bx+0x40]`).
pub fn popup2_caption_16b2(api: &mut dyn MaintApi, actor: &ActorEntry, sel: Far) -> u16 {
    let s = api.fn_1595(sel.disp(0x2e));
    caption_common(api, actor.popup2, s)
}

/// The byte-identical 16b2/17bc tail: `len = strlen(S)` (asm 0x16e4-0x16f2
/// / 0x17e8-0x17f6, result → di), the title-case-after-spaces loop (asm
/// 0x16f4-0x1737 / 0x17f8-0x183b), then the 0d71 draw with (actor pair,
/// S) and the far free of S (asm 0x1739-0x176c / 0x183d-0x1870).
///
/// The loop law (asm 0x16f4 `mov byte [bp-7],1` … 0x1737 `jl`): the
/// cap-next flag starts SET and re-arms on every ' ' (0x20, compared
/// after `cwde`); each first non-space under an armed flag is REPLACED
/// in place by `upper_3212(ch)` (the push carries the cwde'd word) and
/// disarms the flag — capitals, digits and punctuation flow through
/// 3212 unchanged, so they still consume the armed flag. The loop bound
/// is a SIGNED `cmp si,di; jl` over the strlen.
fn caption_common(api: &mut dyn MaintApi, pos: (u16, u16), s: Far) -> u16 {
    let len = api.strlen_0f52(s);
    let mut cap_next = true; // asm 0x16f4/0x17f8: [bp-7] = 1
    for i in 0..len {
        let ch = api.far_byte_at(s, i);
        if ch == b' ' {
            cap_next = true; // asm 0x170a/0x180e
        } else if cap_next {
            let up = api.upper_3212(ch as i8 as i16 as u16); // cwde; push ax
            api.set_far_byte(s, i, up); // asm 0x172d/0x1831
            cap_next = false; // asm 0x1730/0x1834
        }
    }
    // asm 0x1739-0x175d / 0x183d-0x185d: five rect dwords ([POPUP_RECT]);
    // S far; actor pair; lcall 0d71 (callee view: pair.0, pair.1,
    // S.off, S.seg). `add sp,0x1c` = the 28 pushed bytes.
    api.popup_apply_0d71(pos.0, pos.1, s.off, s.seg, POPUP_RECT);
    // asm 0x1761-0x176c / 0x1865-0x1870: push S; lcall 3f8a.
    api.far_free_3f8a(s);
    0
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The exact external effect of each ported call, recorded verbatim.
    #[derive(Clone, Copy, Debug, PartialEq, Eq)]
    enum Call {
        Open1c36 { container: Far, flag: u16 },
        Popup0d71 { w: [u16; 4], rect: [u32; 5] },
        Vt368 { c6: u16, c8: u16, mode: u16 },
        SetImage34 { w8: u16, wa: u16, id: u16 },
        Poll364 { b6: u16, b8: u16 },
        Comp14,
        Fn28b9 { actor: Far },
        Fn2857 { actor: Far },
        Menu1a68 { base: Far, mode: u16 },
        Fn1427 { actor: Far, event: Far, index: u16 },
        Sel06bc { event: Far, index: u16 },
        Sel06fc { event: Far, index: u16 },
        Sel0740 { event: Far, index: u16 },
        Fn130d { sel: Far, actor: Far },
        Menu1968 { container: Far },
        EntryF0e { roster: Far, index: u32 },
        Append18b2 { container: Far, label: Far },
        Commit1ae2 { container: Far },
        // the caption wells' callees
        Resolve1595 { rec: Far },
        Strlen0f52 { s: Far },
        Upper3212 { ch: u16 },
        ByteAt { base: Far, off: u16 },
        SetByte { base: Far, off: u16, v: u8 },
        Free3f8a { s: Far },
    }

    /// Flat far-memory keyed `seg:off` — models the byte-level string the
    /// wells capitalize in place. Unwritten bytes read 0 (the NUL that
    /// ends every poked string).
    fn key(base: Far, off: u16) -> u32 {
        ((base.seg as u32) << 16) | base.off.wrapping_add(off) as u32
    }

    #[derive(Default)]
    struct Rec {
        calls: Vec<Call>,
        /// compositor_word_14 answer.
        kind14: u16,
        /// selector answers (ax, dx) per sel_ name.
        ret06bc: (u16, u16),
        ret06fc: (u16, u16),
        ret0740: (u16, u16),
        /// fn_1595 answer — the resolved string far ptr.
        ret1595: Far,
        /// entry_record_f0e answers per index.
        records: Vec<(Far, u16, u16)>,
        /// far byte memory for far_byte_at/set_far_byte.
        mem: std::collections::BTreeMap<u32, u8>,
    }

    impl Rec {
        fn with_kind(kind14: u16) -> Rec {
            Rec {
                kind14,
                ret06bc: (0x1111, 0x2222),
                ret06fc: (0x3333, 0x4444),
                ret0740: (0x5555, 0x6666),
                records: vec![
                    (Far { off: 0x0a00, seg: 0x10b8 }, 0x60, 0x61),
                    (Far { off: 0x0b00, seg: 0x10b8 }, 0x70, 0x71),
                    (Far { off: 0x0c00, seg: 0x10b8 }, 0x80, 0x81),
                ],
                ..Rec::default()
            }
        }

        fn byte_at(&self, base: Far, off: u16) -> u8 {
            *self.mem.get(&key(base, off)).unwrap_or(&0)
        }

        fn poke_str(&mut self, s: Far, text: &str) {
            for (i, b) in text.bytes().enumerate() {
                self.mem.insert(key(s, i as u16), b);
            }
            self.mem.insert(key(s, text.len() as u16), 0);
        }
    }

    impl MaintApi for Rec {
        fn menu_open_1c36(&mut self, container: Far, flag: u16) {
            self.calls.push(Call::Open1c36 { container, flag });
        }
        fn popup_apply_0d71(&mut self, w1: u16, w2: u16, w3: u16, w4: u16, rect: [u32; 5]) {
            self.calls.push(Call::Popup0d71 { w: [w1, w2, w3, w4], rect });
        }
        fn api_art_mode_368(&mut self, w_c6: u16, w_c8: u16, mode: u16) {
            self.calls.push(Call::Vt368 { c6: w_c6, c8: w_c8, mode });
        }
        fn api_set_image_34(&mut self, rec_w8: u16, rec_wa: u16, id: u16) {
            self.calls.push(Call::SetImage34 { w8: rec_w8, wa: rec_wa, id });
        }
        fn api_poll_364(&mut self, w_b6: u16, w_b8: u16) {
            self.calls.push(Call::Poll364 { b6: w_b6, b8: w_b8 });
        }
        fn compositor_word_14(&mut self) -> u16 {
            self.calls.push(Call::Comp14);
            self.kind14
        }
        fn fn_28b9(&mut self, actor: Far) {
            self.calls.push(Call::Fn28b9 { actor });
        }
        fn fn_2857(&mut self, actor: Far) {
            self.calls.push(Call::Fn2857 { actor });
        }
        fn menu_mode_1a68(&mut self, base: Far, mode: u16) {
            self.calls.push(Call::Menu1a68 { base, mode });
        }
        fn fn_1427(&mut self, actor: Far, event: Far, index: u16) {
            self.calls.push(Call::Fn1427 { actor, event, index });
        }
        fn sel_06bc(&mut self, event: Far, index: u16) -> (u16, u16) {
            self.calls.push(Call::Sel06bc { event, index });
            self.ret06bc
        }
        fn sel_06fc(&mut self, event: Far, index: u16) -> (u16, u16) {
            self.calls.push(Call::Sel06fc { event, index });
            self.ret06fc
        }
        fn sel_0740(&mut self, event: Far, index: u16) -> (u16, u16) {
            self.calls.push(Call::Sel0740 { event, index });
            self.ret0740
        }
        fn fn_130d(&mut self, sel: Far, actor: Far) {
            self.calls.push(Call::Fn130d { sel, actor });
        }
        fn menu_create_1968(&mut self, container: Far) {
            self.calls.push(Call::Menu1968 { container });
        }
        fn entry_record_f0e(&mut self, roster: Far, index: u32) -> (Far, u16, u16) {
            self.calls.push(Call::EntryF0e { roster, index });
            self.records[index as usize % self.records.len()]
        }
        fn menu_append_18b2(&mut self, container: Far, label: Far) {
            self.calls.push(Call::Append18b2 { container, label });
        }
        fn menu_commit_1ae2(&mut self, container: Far) {
            self.calls.push(Call::Commit1ae2 { container });
        }
        fn fn_1595(&mut self, rec: Far) -> Far {
            self.calls.push(Call::Resolve1595 { rec });
            self.ret1595
        }
        fn strlen_0f52(&mut self, s: Far) -> u16 {
            self.calls.push(Call::Strlen0f52 { s });
            // the real 0f52 law: scan to the NUL (decomp :1217-1241).
            let mut n = 0u16;
            while n < 0x1000 && self.byte_at(s, n) != 0 {
                n += 1;
            }
            n
        }
        fn upper_3212(&mut self, ch: u16) -> u8 {
            self.calls.push(Call::Upper3212 { ch });
            // the real 3212 law for ASCII: a-z → A-Z, else identity
            // (the class-table bit-3 set exactly on a-z).
            let b = ch as u8;
            if b.is_ascii_lowercase() {
                b - 32
            } else {
                b
            }
        }
        fn far_free_3f8a(&mut self, s: Far) {
            self.calls.push(Call::Free3f8a { s });
        }
        fn far_byte_at(&mut self, base: Far, off: u16) -> u8 {
            self.calls.push(Call::ByteAt { base, off });
            self.byte_at(base, off)
        }
        fn set_far_byte(&mut self, base: Far, off: u16, v: u8) {
            self.calls.push(Call::SetByte { base, off, v });
            self.mem.insert(key(base, off), v);
        }
    }

    fn actor() -> ActorEntry {
        ActorEntry {
            base: Far { off: 0x8000, seg: 0x1188 },
            token_image: TokenImage { w8: 0x0aa8, wa: 0x1188, done: 1 },
            art_id: 0x999,
            popup1: (0x14, 0x28),
            popup2: (0x3c, 0x50),
            menu_popup: (0x64, 0x78),
            slot_ptrs: [
                Far { off: 0x9000, seg: 0x1188 },
                Far { off: 0x9100, seg: 0x1188 },
                Far { off: 0x9200, seg: 0x1188 },
                Far { off: 0x9300, seg: 0x1188 },
            ],
            slot_latches: [0; 4],
            poll_words: [(7, 8), (0, 0), (9, 0), (0, 0)],
            art_mode: (0x1234, 0x5678),
            entered_latch: 0,
            image_gate: 0,
            slot_count: 0,
        }
    }

    fn slots() -> [SlotTarget; 4] {
        [
            SlotTarget { w8: 0x10, wa: 0x11, done: 1 },
            SlotTarget { w8: 0x20, wa: 0x21, done: 1 },
            SlotTarget { w8: 0x30, wa: 0x31, done: 1 },
            SlotTarget { w8: 0x40, wa: 0x41, done: 1 },
        ]
    }

    fn event(kind: u16) -> MaintEvent {
        MaintEvent {
            base: Far { off: 0x4000, seg: 0x1188 },
            w15: 0x5a5a,
            kind,
            popup: (0xa0, 0xb0),
        }
    }

    fn container(a: &ActorEntry) -> Far {
        a.base.disp(MENU_CONTAINER)
    }

    #[test]
    fn enter_fresh_actor_full_sequence() {
        let mut a = actor();
        let mut s = slots();
        let mut api = Rec::with_kind(0);
        let rc = token_enter_exit_0f2b(&mut api, &mut a, &mut s, &event(0), 3);
        assert_eq!(rc, 0);
        let c = container(&a);
        // Hand-computed from decomp :6984-7095 / asm 0x10da-0x1266: the
        // latch was clear, so the full enter sequence runs, then the two
        // pop-ups. Slots 0 and 2 have armed poll words; 1 and 3 don't.
        assert_eq!(
            api.calls,
            vec![
                // head pair runs unconditionally after the null check
                // (asm 0x0f4b-0x0f8e).
                Call::Open1c36 { container: c, flag: 0x5a5a },
                Call::Popup0d71 { w: [0x64, 0x78, 0xa0, 0xb0], rect: POPUP_RECT },
                Call::Vt368 { c6: 0x1234, c8: 0x5678, mode: 0 },
                Call::Fn28b9 { actor: a.base },
                Call::Menu1a68 { base: a.base.disp(MENU_MODE_BASE), mode: 0 },
                // token image SetImage: id = +0x36 AFTER the 0x386 store.
                Call::SetImage34 { w8: 0x0aa8, wa: 0x1188, id: ENTER_TOKEN_ART_ID },
                // slot loop: latch=1, SetImage LITERAL 1, poll if armed.
                Call::SetImage34 { w8: 0x10, wa: 0x11, id: 1 },
                Call::Poll364 { b6: 7, b8: 8 },
                Call::SetImage34 { w8: 0x20, wa: 0x21, id: 1 },
                Call::SetImage34 { w8: 0x30, wa: 0x31, id: 1 },
                Call::Poll364 { b6: 9, b8: 0 },
                Call::SetImage34 { w8: 0x40, wa: 0x41, id: 1 },
                // the two enter pop-ups with the DGROUP label ptrs.
                Call::Popup0d71 { w: [0x14, 0x28, 0x1d8, DGROUP_SEG], rect: POPUP_RECT },
                Call::Popup0d71 { w: [0x3c, 0x50, 0x1d9, DGROUP_SEG], rect: POPUP_RECT },
            ]
        );
        // Latch and bookkeeping writes (:7031/:7033/:7077).
        assert_eq!(a.entered_latch, 1);
        assert_eq!(a.art_id, ENTER_TOKEN_ART_ID);
        assert_eq!(a.slot_count, 4);
        assert_eq!(a.slot_latches, [1, 1, 1, 1]);
        // Armed poll words cleared AFTER their poll (:7072-7073); unarmed
        // stay zero as they were.
        assert_eq!(a.poll_words, [(0, 0), (0, 0), (0, 0), (0, 0)]);
        // Every receiver's +0xe byte cleared after its SetImage
        // (:7054 + the token-image site :7171).
        assert_eq!(a.token_image.done, 0);
        assert!(s.iter().all(|t| t.done == 0));
        let _ = c;
    }

    #[test]
    fn enter_latched_skips_sequence_but_still_pops_up() {
        let mut a = actor();
        a.entered_latch = 1;
        let mut s = slots();
        let mut api = Rec::with_kind(0);
        token_enter_exit_0f2b(&mut api, &mut a, &mut s, &event(0), 0);
        // asm 0x10d6 `jne 0x1214`: only the latch re-set + two pop-ups.
        assert_eq!(
            api.calls,
            vec![
                Call::Open1c36 { container: container(&a), flag: 0x5a5a },
                Call::Popup0d71 { w: [0x64, 0x78, 0xa0, 0xb0], rect: POPUP_RECT },
                Call::Popup0d71 { w: [0x14, 0x28, 0x1d8, DGROUP_SEG], rect: POPUP_RECT },
                Call::Popup0d71 { w: [0x3c, 0x50, 0x1d9, DGROUP_SEG], rect: POPUP_RECT },
            ]
        );
        assert_eq!(a.entered_latch, 1);
        assert_eq!(a.art_id, 0x999, "no art-id store when the sequence is skipped");
    }

    #[test]
    fn enter_gate_fa_blocks_only_the_token_image() {
        let mut a = actor();
        a.image_gate = 1;
        let mut s = slots();
        let mut api = Rec::with_kind(0);
        token_enter_exit_0f2b(&mut api, &mut a, &mut s, &event(0), 0);
        // asm 0x1129 `jne 0x1165`: no token SetImage, slot loop unchanged.
        assert!(!api.calls.contains(&Call::SetImage34 { w8: 0x0aa8, wa: 0x1188, id: ENTER_TOKEN_ART_ID }));
        assert_eq!(api.calls.iter().filter(|c| matches!(c, Call::SetImage34 { id: 1, .. })).count(), 4);
        assert_eq!(a.token_image.done, 1, "token image untouched");
        assert!(s.iter().all(|t| t.done == 0), "slots still processed");
    }

    #[test]
    fn exit_id_selection_by_compositor_kind() {
        // kind word == 1 → 0x3aa (:7131); else 0x387 (:7134).
        for (kind14, want) in [(1u16, EXIT_ART_ID_KIND1), (0, EXIT_ART_ID_DEFAULT), (2, EXIT_ART_ID_DEFAULT)] {
            let mut a = actor();
            a.entered_latch = 1;
            a.art_id = ENTER_TOKEN_ART_ID;
            let mut s = slots();
            let mut api = Rec::with_kind(kind14);
            token_enter_exit_0f2b(&mut api, &mut a, &mut s, &event(1), 0);
            assert_eq!(a.entered_latch, 0, "latch cleared (:7115)");
            assert_eq!(a.art_id, want);
            // exactly one compositor read, before the art-id store
            // (asm 0x0fd7-0x0fed).
            assert_eq!(api.calls.iter().filter(|c| **c == Call::Comp14).count(), 1);
            // the token SetImage carries the SELECTED id (:7157-7171).
            assert!(api.calls.contains(&Call::SetImage34 { w8: 0x0aa8, wa: 0x1188, id: want }));
        }
    }

    #[test]
    fn exit_tail_order_and_selector_threading() {
        let mut a = actor();
        a.entered_latch = 1;
        let mut sl = slots();
        let mut api = Rec::with_kind(1);
        let ev = event(2);
        // The wells resolve both fetches to this string: "ab cd" →
        // "Ab Cd" after the first in-place capitalize; the second pass
        // re-stores the same bytes (A and C stay under the armed flag).
        let txt = Far { off: 0x7000, seg: 0x11c0 };
        api.ret1595 = txt;
        api.poke_str(txt, "ab cd");
        let rc = token_enter_exit_0f2b(&mut api, &mut a, &mut sl, &ev, 0x2a);
        assert_eq!(rc, 0);
        let c = container(&a);
        // Hand-computed: the head + exit sequence through 1427, then the
        // three selector/consumer pairs. 17bc consumes 06bc's return as
        // its fetch base (offset +0xe); 16b2 consumes 06fc's (+0x2e, the
        // 1e42 law); each draws with its OWN actor pair (popup1 =
        // 0x14/0x28, popup2 = 0x3c/0x50) and frees the text.
        assert_eq!(
            api.calls,
            vec![
                Call::Open1c36 { container: c, flag: 0x5a5a },
                Call::Popup0d71 { w: [0x64, 0x78, 0xa0, 0xb0], rect: POPUP_RECT },
                Call::Vt368 { c6: 0x1234, c8: 0x5678, mode: 1 },
                Call::Comp14,
                Call::Fn2857 { actor: a.base },
                Call::Menu1a68 { base: a.base.disp(MENU_MODE_BASE), mode: 1 },
                Call::SetImage34 { w8: 0x0aa8, wa: 0x1188, id: EXIT_ART_ID_KIND1 },
                Call::Fn1427 { actor: a.base, event: ev.base, index: 0x2a },
                // ── 17bc (06bc → sel 0x1111:0x2222) ──
                Call::Sel06bc { event: ev.base, index: 0x2a },
                Call::Resolve1595 { rec: Far { off: 0x1111 + 0xe, seg: 0x2222 } },
                Call::Strlen0f52 { s: txt },
                Call::ByteAt { base: txt, off: 0 }, // 'a', armed
                Call::Upper3212 { ch: 0x61 },
                Call::SetByte { base: txt, off: 0, v: b'A' },
                Call::ByteAt { base: txt, off: 1 }, // 'b', disarmed
                Call::ByteAt { base: txt, off: 2 }, // ' ', re-arms
                Call::ByteAt { base: txt, off: 3 }, // 'c', armed
                Call::Upper3212 { ch: 0x63 },
                Call::SetByte { base: txt, off: 3, v: b'C' },
                Call::ByteAt { base: txt, off: 4 }, // 'd', disarmed
                Call::Popup0d71 { w: [0x14, 0x28, txt.off, txt.seg], rect: POPUP_RECT },
                Call::Free3f8a { s: txt },
                // ── 16b2 (06fc → sel 0x3333:0x4444, +0x2e) ──
                Call::Sel06fc { event: ev.base, index: 0x2a },
                Call::Resolve1595 { rec: Far { off: 0x3333 + 0x2e, seg: 0x4444 } },
                Call::Strlen0f52 { s: txt },
                Call::ByteAt { base: txt, off: 0 }, // 'A', armed again
                Call::Upper3212 { ch: 0x41 },
                Call::SetByte { base: txt, off: 0, v: b'A' },
                Call::ByteAt { base: txt, off: 1 },
                Call::ByteAt { base: txt, off: 2 },
                Call::ByteAt { base: txt, off: 3 },
                Call::Upper3212 { ch: 0x43 },
                Call::SetByte { base: txt, off: 3, v: b'C' },
                Call::ByteAt { base: txt, off: 4 },
                Call::Popup0d71 { w: [0x3c, 0x50, txt.off, txt.seg], rect: POPUP_RECT },
                Call::Free3f8a { s: txt },
                // ── 130d stays the opaque hop ──
                Call::Sel0740 { event: ev.base, index: 0x2a },
                Call::Fn130d { sel: Far { off: 0x5555, seg: 0x6666 }, actor: a.base },
            ]
        );
        // the in-place result after both passes.
        let got: Vec<u8> = (0..5).map(|i| api.byte_at(txt, i)).collect();
        assert_eq!(got, b"Ab Cd");
        let _ = c;
    }

    #[test]
    fn exit_unlatched_skips_unenter_but_keeps_tail() {
        let mut a = actor();
        a.entered_latch = 0;
        a.art_id = 0x777;
        let mut s = slots();
        let mut api = Rec::with_kind(1);
        token_enter_exit_0f2b(&mut api, &mut a, &mut s, &event(1), 0);
        // asm 0x0fb1 `je 0xff1`: no vt368, no compositor read, no id
        // store — but 2857, the gated pair, and the tail still run.
        assert!(!api.calls.contains(&Call::Vt368 { c6: 0x1234, c8: 0x5678, mode: 1 }));
        assert!(!api.calls.contains(&Call::Comp14));
        assert_eq!(a.art_id, 0x777, "art id untouched");
        // calls[0..2] are the unconditional head pair; 2857 follows.
        assert!(matches!(api.calls[2], Call::Fn2857 { .. }));
        assert!(api.calls.contains(&Call::SetImage34 { w8: 0x0aa8, wa: 0x1188, id: 0x777 }));
    }

    #[test]
    fn exit_gate_fa_skips_menu_mode_and_image() {
        let mut a = actor();
        a.entered_latch = 1;
        a.image_gate = 1;
        let mut s = slots();
        let mut api = Rec::with_kind(0);
        token_enter_exit_0f2b(&mut api, &mut a, &mut s, &event(1), 0);
        // asm 0x1008 `jne 0x1058`: 2857 ran, the 1a68+SetImage pair didn't.
        assert!(api.calls.contains(&Call::Fn2857 { actor: a.base }));
        assert!(!api.calls.iter().any(|c| matches!(c, Call::Menu1a68 { mode: 1, .. })));
        assert_eq!(api.calls.iter().filter(|c| matches!(c, Call::SetImage34 { .. })).count(), 0);
        // tail still runs.
        assert!(api.calls.contains(&Call::Fn1427 { actor: a.base, event: event(1).base, index: 0 }));
    }

    #[test]
    fn caption_title_case_law_hand_computed() {
        // The shared 16b2/17bc loop law (asm 0x16f4-0x1737 / 0x17f8-0x183b):
        // the cap flag starts armed, re-arms on every ' ' (byte == 0x20
        // after cwde), and each first non-space under an armed flag is
        // replaced in place by upper_3212 — capitals/digits/punctuation
        // consume the armed flag too but transform to themselves.
        // Hand-computed pairs:
        let cases: [(&str, &str); 9] = [
            ("john smith", "John Smith"),
            ("MARY JANE", "MARY JANE"),
            ("  lead", "  Lead"),
            ("double  gap", "Double  Gap"),
            ("trailing ", "Trailing "),
            ("o'neil", "O'neil"),
            ("abc DEF g", "Abc DEF G"),
            ("x 5y", "X 5y"),
            ("", ""),
        ];
        let txt = Far { off: 0x7000, seg: 0x11c0 };
        let sel = Far { off: 0x0060, seg: 0x1188 };
        for (input, want) in cases {
            let mut api = Rec::default();
            api.ret1595 = txt;
            api.poke_str(txt, input);
            assert_eq!(popup1_caption_17bc(&mut api, &actor(), sel), 0);
            let got: Vec<u8> = (0..want.len()).map(|i| api.byte_at(txt, i as u16)).collect();
            assert_eq!(got, want.as_bytes(), "input {input:?}");
            if input.is_empty() {
                // strlen 0 → the loop body never runs (asm `xor si,si`
                // … `cmp si,di; jl` fails immediately).
                assert!(!api.calls.iter().any(|c| matches!(c, Call::ByteAt { .. })));
            }
        }
    }

    #[test]
    fn popup1_caption_17bc_fetch_and_fields() {
        let mut api = Rec::default();
        let a = actor();
        let sel = Far { off: 0x0060, seg: 0x1188 };
        let txt = Far { off: 0x0300, seg: 0x11c0 };
        api.ret1595 = txt;
        api.poke_str(txt, "hi there");
        assert_eq!(popup1_caption_17bc(&mut api, &a, sel), 0);
        // fetch = 1595(sel + 0xe), segment unchanged (asm 0x17d0-0x17e2).
        assert_eq!(
            api.calls[0],
            Call::Resolve1595 { rec: Far { off: 0x0060 + 0xe, seg: 0x1188 } }
        );
        // drawn at the actor's +0x3c/+0x3e pair (fixture 0x14/0x28) with
        // S as the label far ptr, then freed (asm 0x183d-0x1870).
        let draws: Vec<[u16; 4]> = api
            .calls
            .iter()
            .filter_map(|c| match c {
                Call::Popup0d71 { w, .. } => Some(*w),
                _ => None,
            })
            .collect();
        assert_eq!(draws, vec![[0x14, 0x28, txt.off, txt.seg]]);
        assert_eq!(api.calls.last(), Some(&Call::Free3f8a { s: txt }));
        let got: Vec<u8> = (0..8).map(|i| api.byte_at(txt, i)).collect();
        assert_eq!(got, b"Hi There");
    }

    #[test]
    fn popup2_caption_16b2_fetch_and_fields() {
        let mut api = Rec::default();
        let a = actor();
        let sel = Far { off: 0x0070, seg: 0x1188 };
        let txt = Far { off: 0x0300, seg: 0x11c0 };
        api.ret1595 = txt;
        api.poke_str(txt, "ab cd");
        assert_eq!(popup2_caption_16b2(&mut api, &a, sel), 0);
        // fetch = 1595(1e42(sel)) = 1595(sel + 0x2e), segment unchanged
        // (16b2 asm 0x16c6-0x16de; 1e42 is the +0x2e far-offset law,
        // 1088:0x1e53-0x1e59).
        assert_eq!(
            api.calls[0],
            Call::Resolve1595 { rec: Far { off: 0x0070 + 0x2e, seg: 0x1188 } }
        );
        // drawn at the actor's +0x40/+0x42 pair (fixture 0x3c/0x50).
        let draws: Vec<[u16; 4]> = api
            .calls
            .iter()
            .filter_map(|c| match c {
                Call::Popup0d71 { w, .. } => Some(*w),
                _ => None,
            })
            .collect();
        assert_eq!(draws, vec![[0x3c, 0x50, txt.off, txt.seg]]);
        assert_eq!(api.calls.last(), Some(&Call::Free3f8a { s: txt }));
        let got: Vec<u8> = (0..5).map(|i| api.byte_at(txt, i)).collect();
        assert_eq!(got, b"Ab Cd");
    }

    #[test]
    fn null_event_is_a_noop() {
        let mut a = actor();
        let mut s = slots();
        let mut api = Rec::with_kind(0);
        let mut ev = event(0);
        ev.base = Far::NULL;
        assert_eq!(token_enter_exit_0f2b(&mut api, &mut a, &mut s, &ev, 0), 0);
        assert!(api.calls.is_empty(), "asm 0x0f42 `je 0x33e` skips everything");
        assert_eq!(a.entered_latch, 0);
    }

    #[test]
    fn menu_builder_append_commit_order() {
        let mut a = actor();
        let roster = MenuRoster {
            base: Far { off: 0x2000, seg: 0x10b8 },
            count: 3,
        };
        let mut api = Rec::with_kind(0);
        let rc = pose_verb_menu_0ded(&mut api, &mut a, &roster);
        assert_eq!(rc, 0);
        let c = container(&a);
        // Hand-computed from decomp :6775-6846 / asm 0x0dff-0x0ed0:
        // create → (label, append) per entry (labels = rec+0x19) →
        // open(1) → commit → final entry(1) → popup apply.
        assert_eq!(
            api.calls,
            vec![
                Call::Menu1968 { container: c },
                Call::EntryF0e { roster: roster.base, index: 0 },
                Call::Append18b2 { container: c, label: Far { off: 0x0a00 + 0x19, seg: 0x10b8 } },
                Call::EntryF0e { roster: roster.base, index: 1 },
                Call::Append18b2 { container: c, label: Far { off: 0x0b00 + 0x19, seg: 0x10b8 } },
                Call::EntryF0e { roster: roster.base, index: 2 },
                Call::Append18b2 { container: c, label: Far { off: 0x0c00 + 0x19, seg: 0x10b8 } },
                Call::Open1c36 { container: c, flag: 1 },
                Call::Commit1ae2 { container: c },
                Call::EntryF0e { roster: roster.base, index: 1 },
                Call::Popup0d71 { w: [0x64, 0x78, 0x70, 0x71], rect: POPUP_RECT },
            ]
        );
    }

    #[test]
    fn menu_builder_empty_roster_still_commits_and_applies() {
        let mut a = actor();
        let roster = MenuRoster {
            base: Far { off: 0x2000, seg: 0x10b8 },
            count: 0,
        };
        let mut api = Rec::with_kind(0);
        pose_verb_menu_0ded(&mut api, &mut a, &roster);
        // No appends; the tail chain (open/commit/final entry/apply) is
        // unconditional (asm 0x0e69-0x0ed0 has no count branch).
        assert!(!api.calls.iter().any(|c| matches!(c, Call::Append18b2 { .. })));
        let c = container(&a);
        assert_eq!(
            api.calls,
            vec![
                Call::Menu1968 { container: c },
                Call::Open1c36 { container: c, flag: 1 },
                Call::Commit1ae2 { container: c },
                Call::EntryF0e { roster: roster.base, index: 1 },
                Call::Popup0d71 { w: [0x64, 0x78, 0x70, 0x71], rect: POPUP_RECT },
            ]
        );
    }

    #[test]
    fn head_apply_uses_actor_then_event_popup_words() {
        // The 0f2b head apply order is (actor[0x44], actor[0x46],
        // event[0x21], event[0x23]) — callee view of the pushes at
        // asm 0x0f73-0x0f89 (:6972-6969). Covered inside the full
        // enter sequence above via the Menu1a68 predecessor; here the
        // gate+latch path isolates it.
        let mut a = actor();
        a.entered_latch = 1;
        let mut s = slots();
        let mut api = Rec::with_kind(0);
        // enter with latch set → head apply + two enter pop-ups only.
        token_enter_exit_0f2b(&mut api, &mut a, &mut s, &event(0), 0);
        assert_eq!(api.calls[1], Call::Popup0d71 { w: [0x64, 0x78, 0xa0, 0xb0], rect: POPUP_RECT });
    }
}
