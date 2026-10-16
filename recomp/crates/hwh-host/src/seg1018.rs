//! Seg-1018 — text rendering, token enter/exit helpers, caption draws, and
//! the pose-op dispatch/setup pair (`FUN_1018_0edc` … `FUN_1018_28b9`).
//!
//! Sources (all read completely before porting):
//!   * Decomp: `decomp/main16_raw.c:6852-8012` — the emitted `FUN_1018_*`
//!     bodies outside the wave-24 pair already in [`crate::maint`]
//!     (`FUN_1018_0f2b`/`FUN_1018_0ded`). The emitted FUN_ headers list 19
//!     seg-1018 functions; 2 live in maint, these 17 here. There is NO
//!     `FUN_1018_1429` in the decomp; the exit-tail configurator is
//!     `FUN_1018_1427` (ported below).
//!   * Asm: capstone 16-bit over `iso_extract/MAIN16.DLL` seg 1018
//!     (ordinal 4, file 0xa000, len 0x2e0f; code ends 0x2907, then NE
//!     relocs/strings). Every function below was disassembled body-wide;
//!     asm cites are `1018:0xNNNN`. The Borland prologue garbles apply
//!     (maint header): `FUN_1000_4106` = `__stkchk` (skipped), and the
//!     `push cs; call rel16` pairs are same-segment far calls, so
//!     intra-segment edges (1c8c→1cb1, 1cb1→0edc, 2790→1c8c, 27c0→1eb6,
//!     2857/28b9→0edc, 1427→1340) are REAL Rust calls here, not api hops.
//!
//! DECODE-vs-DECOMP corrections carried into this port:
//!   * 0edc (:6855): the +0x17 read is on the SECOND ARG's far target
//!     (the `FUN_1138_0cad` return), not a static — modelled with
//!     [`Seg1018Api::far_word_at`].
//!   * 1427 (:7306): the api vt+0x360 push block is 6 words/14 bytes —
//!     DGROUP dwords `4f18[i]`, `4f28[i*4]`, `4f2a[i*4]`, and the `12da`
//!     handle +delta THREE times (handle, handle+1, handle); decomp shows
//!     it as a bare `(**ppcVar1)(...)`. The tail selector is
//!     `FUN_1058_0784(event, index)` — a 6-byte push with 4 cleaned (asm
//!     0x1643-0x1651), the same residue law as maint's 06bc/06fc/0740.
//!   * 2150 (:7757): arm order per asm — kind1 `18f9(rec, s16(actor+0x69), 0)`
//!     THEN `0ec1(2c8c, ret)`; kind2 `22ee(rec, s16(actor+0x69), 1)` THEN
//!     `0ec1(actor+8 field, ret)` (decomp lists 0ec1 first).
//!   * 2502 (:7882): the `far` param ([bp+6/8]) is NEVER read by the body
//!     (omitted-never-read; the unemitted wrappers 1018:0x2466-0x2501 push
//!     DGROUP `[0x4f38]` into it). The body works on dword `DAT_11c0_4f50`.
//!   * 16b2 (:7399)/17bc (:7501): the string source differs — 16b2 resolves
//!     `FUN_1108_1595(FUN_1088_1e42(sel))`, 17bc resolves
//!     `FUN_1108_1595(sel+0xe)`; both then mutate the string bytes IN
//!     PLACE (capitalize-after-space via `FUN_1000_3212`) before the
//!     0d71 popup + `FUN_1000_3f8a` draw.
//!   * Unemitted seg-1018 wrappers (NOT decomp functions — census only in
//!     main16_raw.c, resolved from the raw asm + the seg-8 NE reloc
//!     block): the small ones (≤0x100 bytes) are ported below — 0x1274
//!     (menu-commit relay: 0ded + 0cad gate + 1c36 + 0d71), 0x166e
//!     (→0cad+1427), 0x177a (UNconditional 0f2b relay), 0x187e (0f2b
//!     relay gated on FUN_1020_0b5b array-index-of != -1), 0x190b (0f2b
//!     relay gated on resolved == event), 0x196a (show/hide latch
//!     dispatcher gating 1cb1/2259/2150/1eb6 on actor +0xfa/+0xfe/+0xff/
//!     +0xfb), 0x1a01 (resolve-and-return), 0x1a29 (return-0), 0x2104
//!     (actor[0x10/0x12] += word pair), 0x212d/0x2236 (→2150/2259
//!     thunks), 0x2466/0x248d/0x24b4/0x24db (→2502 with DGROUP far var
//!     0x4f38 + kind 0..3), and the three >0x100 bodies — 0x1a40
//!     (popup teardown: 1968/1ae2 on +0x48 and +0x73, three POPUP_RECT
//!     wells, 1178:1d4a = the decomp-pinned `actor+8 = 0` store),
//!     0x1b1a (popup rebuild: 0cad ×3, 1178:1d29 = `actor+8 = event`,
//!     the +0xfa art clear, the 18b2 loop over event+8, 1c36/1ae2/
//!     23d0, the 0f2b relay), 0x2583 (focused-token caret: the
//!     0cad AL gate, resolved[0x17] law, 11df index, kind1 → 1150:057f
//!     / kind2 → 1148:2dee with mode = idx==1?2:1), and 0x269c
//!     (movie-install handler, landed 2026-10-16 — see below). The
//!     0x17bc-
//!     0x187d block is NOT a wrapper — it is the EMITTED
//!     FUN_1018_17bc (popup1_caption_17bc); the raw-asm body confirms
//!     the decomp (sel+0xe resolve, in-place capitalize via 3212,
//!     popup1 0d71). All stub targets below are NE-reloc-resolved (e.g.
//!     0x1300 → cite 0x1000:0x0d71 = FUN_1008_0d71; 0x18b9 → cite
//!     0x1020:0x0b5b = FUN_1020_0b5b; 0x1b4d → cite 1178:1d29 =
//!     FUN_1178_1d29, decomp :33531).
//!
//! The last REMAIN unemitted body, `0x269c-0x278f` (244 B), is LANDED
//! below as [`movie_install_269c`] — the help-topic movie-install
//! handler. Evidence that closed it (wave-13 gate turn):
//!   * Reach = far-callback REGISTRATION, not a call: relocs 0x0985
//!     (BASE) + 0x0988 (OFF16) at `push seg; push 0x269c` (asm
//!     0x0984-0x0989, t1=4 → entry 8 = cite 1018) inside the
//!     1018:0x0984-0x09a0 block that pushes help-topic ids 0x39f/0x3a0/
//!     0x3a1 + a dword into `les bx,[0x4f0c]; lcall es:[bx+0x360]`
//!     (`add sp,0xe`, cdecl — the handler reads NO stack args).
//!   * The "[bp-0x28] return" gloss was the EH chain-unlink: `11b0:0000`
//!     (entry 59, the BC++ RTL/EH seg) builds the context block at
//!     caller_bp + descriptor[+4] — descriptor 1018:0x2676, +4 = 0xffd8
//!     → block at [bp-0x28]; block+0 ← DGROUP:0x14 (chain head), [0x14]
//!     ← &block, block+0xc = the context index (the body's 0xe/6/0x1e/
//!     0x16 try-states). Both exits' `mov ax,[bp-0x28]; mov ss:[0x14],
//!     ax` = the unlink; `sub/add dword ss:[0x10]` = the live-object
//!     tally the block+0x1a/0x1c fields save/restore.
//!   * [bp-8] (block+0x20, above the init's +0..+0x1c stores) = the
//!     never-bound catch index — written by no reachable path, IDENTICAL
//!     residue in the EMITTED twin FUN_1098_0716 (same skeleton
//!     byte-for-byte; its asm 0x079f/0x07be read it too) — dropped at
//!     the modeled call shape per the landed 0716-family law.
//! Modeled: [`Seg1018Api::try_install_11b0_0000`] / `alloc_1000_402a` /
//! `movie_ctor_1070_10f6` / `set_movie_1030_035c` / `trace_11b0_030b` /
//! `vcall_w3_slot0` / `tally_add` + the [0x4f58] in-out dword.
//!
//! The rest of the 0x269c-0x2907 band is EMITTED and ported (2790 →
//! slot_text_show_2790, 27c0 → slot_text_hide_27c0, 2857/28b9 →
//! token_exit_art_2857/token_enter_art_28b9); 0x265a-0x269b and
//! 0x2908+ are reloc'd data tables.
//!
//! Zero render delta: infrastructure module — nothing consumes it (lib.rs
//! gains one `pub mod` line), exactly like [`crate::maint`].

use crate::maint::{
    DGROUP_SEG, Far, SlotTarget, ENTER_TOKEN_ART_ID, EVENT_KIND, EXIT_ART_ID_DEFAULT,
    EXIT_ART_ID_KIND1, MENU_CONTAINER, POPUP_RECT,
};

/// DGROUP 1018:0x1da — the "no match" message label far ptr passed to
/// `FUN_10e0_1963` by the 2259 dispatch miss (asm 0x23bb-0x23bc
/// `push ds; push 0x1da`).
pub const SHOW_MSG_LABEL: Far = Far { off: 0x1da, seg: DGROUP_SEG };

/// 1cb1 (:7644 asm 0x1d31): the +0x27 token SetImage id when the mode
/// byte is nonzero.
pub const TOKEN_ART_MODE_NZ: u16 = 0x3a9;

/// 1eb6 (:7712 asm 0x1f0c): the +0x18 caption-record SetImage id on hide.
pub const CAPTION_HIDE_ART: u16 = 0x3ba;

/// 1427 (asm 0x1473-0x147a): the latch delta — 0 when
/// `FUN_1058_11df(event) == FUN_1058_11fb(event)`, else 0x32.
pub const CAPTION_DELTA_NZ: u16 = 0x32;

/// 2259 (asm 0x22bf-0x22c2): the menu-container RefArray base is menu+5
/// (`FUN_10b8_0f0e(menu+5, payload)`).
pub const MENU_ARRAY_BASE: u16 = 0x5;

/// 1427's per-slot config tables are DGROUP dword arrays at 0x4f18
/// (`push dword [bx+0x4f18]`, asm 0x1521) and 0x4f28/0x4f2a
/// (`push word [bx+0x4f2a]; push word [bx+0x4f28]`, asm 0x14fe-0x1502),
/// indexed by `slot*4`.
pub const CFG_TABLE_4F18: u16 = 0x4f18;
pub const CFG_TABLE_4F28: u16 = 0x4f28;

// ── Actor offsets touched by THESE bodies (beyond maint's set) ──

/// actor+0x08/+0x0a — the thing's far field (off@+8, seg@+0xa): the 2a1c
/// head arg (2150 asm 0x2162; 2259 asm 0x226d), the 0cad arg (1340 asm
/// 0x1354), the 0ec1 arg (2150 kind2 asm 0x21de), the 18f9/22ee record
/// base +8 (asm 0x219b/`add dx,8`).
pub const THING_FIELD: u16 = 0x8;
/// actor+0x14 — slot-text kind word (27c0 decomp :7937-7945; asm 0x27e5).
pub const SLOT_KIND: u16 = 0x14;
/// actor+0x18 — the caption record INTERIOR to the actor (1cb1 asm
/// 0x1cfc-0x1d26 SetImage id 1; 1eb6 asm 0x1efd-0x1f28 SetImage 0x3ba).
/// Same +8/+0xa/+0xe shape as maint's token image record.
pub const CAPTION_RECORD: u16 = 0x18;
/// actor+0x36 — current token art id (read by 1eb6 asm 0x1f30; written
/// by 0edc/1cb1 — the maint art-id law).
pub const ART_ID: u16 = 0x36;
/// actor+0x38/+0x3a — the hint/hide position pair (1cb1 asm 0x1daa,
/// 1eb6 asm 0x1fb3).
pub const HINT_POS: u16 = 0x38;
/// actor+0x69 — the speech payload word, sign-extended to dword for
/// 18f9/22ee (2150 asm 0x21bd/0x21fd `movsx eax, word es:[bx+0x69]`).
pub const PAYLOAD_W: u16 = 0x69;
/// actor+0xca/+0xcc — the SECOND art-mode pair (vt+0x368 in 2857/28b9
/// asm 0x287e/0x28cf; vt+0x36c in 1cb1/1eb6 asm 0x1e8f/0x20dc).
pub const ART_MODE2: u16 = 0xca;
/// actor+0xfe — set to 1 by the 2259 head when the thing is visible
/// (asm 0x2287); read only by unemitted 1018:0x196a.
pub const VISIBLE_LATCH: u16 = 0xfe;
/// actor+0xff — set to 1 by the 2150 head when the thing is visible
/// (asm 0x217c); read only by unemitted 1018:0x196a.
pub const POLL_LATCH: u16 = 0xff;
/// actor+0xfb — the menu-up latch, written/read ONLY by unemitted
/// 1018:0x196a (set 1 after the 1cb1 show arm, asm 0x199f; tested and
/// cleared around the 1eb6 hide arm, asm 0x19dc-0x19f9).
pub const MENU_UP_LATCH: u16 = 0xfb;
/// actor+0x10/+0x12 — the position-delta word pair added by unemitted
/// 1018:0x2104 (`add word es:[bx+0x10],ax` asm 0x211b, +0x12 asm
/// 0x2125). No emitted seg-1018 body touches them.
pub const POS_DELTA: u16 = 0x10;

/// The seg-1018 actor record — the union of fields THESE 17 bodies touch,
/// named by binary offsets (cites on the consts above and per-method).
/// Distinct from [`crate::maint::ActorEntry`], which stays untouched; the
/// two structs agree on the overlapping offsets (0x27/0x36/0x3c…0xfc).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct TokenActor {
    /// The entry's far base ([bp+6:bp+8] everywhere).
    pub base: Far,
    /// +0x10/+0x12 — position-delta word pair ([`POS_DELTA`], 2104 adds).
    pub pos_delta: (u16, u16),
    /// +0x08/+0x0a — the thing's far field ([`THING_FIELD`]).
    pub thing: Far,
    /// +0x14 — slot-text kind ([`SLOT_KIND`], 27c0 only).
    pub slot_kind: u16,
    /// +0x18 — interior caption record ([`CAPTION_RECORD`]).
    pub caption_record: SlotTarget,
    /// +0x27 — interior token image record (maint law).
    pub token_image: SlotTarget,
    /// +0x36 — current token art id ([`ART_ID`]).
    pub art_id: u16,
    /// +0x38/+0x3a — hint position pair ([`HINT_POS`]).
    pub hint_pos: (u16, u16),
    /// +0x3c/+0x3e — popup #1 position pair (17bc asm 0x1852-0x1859).
    pub popup1: (u16, u16),
    /// +0x40/+0x42 — popup #2 position pair (16b2 asm 0x174e-0x1755).
    pub popup2: (u16, u16),
    /// +0x44/+0x46 — menu popup position pair (maint law; 27c0/1eb6 arms).
    pub menu_popup: (u16, u16),
    /// +0x69 — speech payload word ([`PAYLOAD_W`]).
    pub payload_word: u16,
    /// +0xae..+0xb5 — the four word latches (1340/1427/1eb6 loops).
    pub slot_latches: [u16; 4],
    /// +0xb6..+0xc5 — per-slot poll word pairs (maint law).
    pub poll_words: [(u16, u16); 4],
    /// +0xc6/+0xc8 — vt+0x36c/0x368 pair #1.
    pub art_mode: (u16, u16),
    /// +0xca/+0xcc — vt+0x36c/0x368 pair #2 ([`ART_MODE2`]).
    pub art_mode2: (u16, u16),
    /// +0xf9 — entered latch (1eb6 gates the slot section).
    pub entered_latch: u8,
    /// +0xfa — image gate (1cb1 early-out; 1eb6 gate; 1340/1427 draw gate).
    pub image_gate: u8,
    /// +0xfb — menu-up latch ([`MENU_UP_LATCH`], 196a sets/tests/clears).
    pub menu_up_latch: u8,
    /// +0xfc — slot-count word (WRITTEN 4 by 1427 asm 0x1480; READ by
    /// 1340 asm 0x13bf/0x1595 and 1eb6 asm 0x2025 — unlike maint's
    /// write-only pair, these bodies DO read it).
    pub slot_count: u16,
    /// +0xfe — visible latch ([`VISIBLE_LATCH`], 2259 writes).
    pub visible_latch: u8,
    /// +0xff — poll latch ([`POLL_LATCH`], 2150 writes).
    pub poll_latch: u8,
}

impl Default for TokenActor {
    fn default() -> Self {
        TokenActor {
            base: Far { off: 0x8000, seg: 0x1188 },
            pos_delta: (0, 0),
            thing: Far { off: 0x0100, seg: 0x1188 },
            slot_kind: 0,
            caption_record: SlotTarget::default(),
            token_image: SlotTarget::default(),
            art_id: 0,
            hint_pos: (0, 0),
            popup1: (0, 0),
            popup2: (0, 0),
            menu_popup: (0, 0),
            payload_word: 0,
            slot_latches: [0; 4],
            poll_words: [(0, 0); 4],
            art_mode: (0, 0),
            art_mode2: (0, 0),
            entered_latch: 0,
            image_gate: 0,
            menu_up_latch: 0,
            slot_count: 0,
            visible_latch: 0,
            poll_latch: 0,
        }
    }
}

/// Every EXTERNAL-segment effect of the 17 bodies, one method per callee,
/// exact pushed-argument shapes (callee view: bp+6 = last push). Same-seg
/// 1018 edges are real Rust calls, not trait hops. Extends
/// [`crate::maint::MaintApi`] so the shared callees (0d71/1a68/1968/18b2/
/// 1ae2/f0e/set-image/poll/art-mode/word14) keep ONE convention.
pub trait Seg1018Api: crate::maint::MaintApi {
    /// `FUN_1158_2a1c(far)` → al — the visibility check. Sites: 2150 head
    /// (asm 0x2162-0x2175, arg = thing field), 2259 head (asm 0x226d),
    /// 2502 head (asm 0x2517, arg = dword DAT_11c0_4f50).
    fn visibility_2a1c(&mut self, base: Far) -> u8;

    // strlen_0f52 / upper_3212 / far_free_3f8a / fn_1595 / far_byte_at /
    // set_far_byte are inherited from [`crate::maint::MaintApi`] — the
    // caption wells' callees live there once (one declaration per
    // callee); the wave-28 duplicates were folded into it.

    /// `FUN_1000_0ef4(far, dword)` → ax — the record-string compare
    /// (2259 asm 0x2316-0x232c: arg1 = roster far from `0f0e`, arg2 =
    /// dword at (rec+0xe)+8). Match law: returns 0.
    fn string_cmp_0ef4(&mut self, s: Far, other: u32) -> u16;

    /// `FUN_10e0_1963(far)` — show message by label (2259 miss path, asm
    /// 0x23bb-0x23bf; arg = [`SHOW_MSG_LABEL`]).
    fn show_msg_1963(&mut self, label: Far);

    /// `FUN_1138_0cad(far)` → (ax,dx) — the 4-byte-push sites: 1340
    /// (asm 0x1354, arg = thing field), 1cb1 (asm 0x1cd7), 1eb6 (asm
    /// 0x1eca), 2857 (asm 0x2894), 28b9 (asm 0x28e5) — arg = dword
    /// DAT_11c0_4f50 at the latter four.
    fn cad_0cad(&mut self, far: Far) -> (u16, u16);

    /// `FUN_1138_0cad(far, word)` — the 6-byte-push variant: callee sees
    /// (far, word). Sites: 2259 kind1 (asm 0x2378-0x238a, word = rec[8];
    /// 2-byte residue healed by the epilogue), 2502 kind1 (asm 0x2557,
    /// word = the mode).
    fn cad_0cad_word(&mut self, far: Far, word: u16) -> (u16, u16);

    /// `FUN_1150_045b(far, far)` — 2259 kind1 commit (asm 0x2392-0x239f;
    /// arg2 = the 0cad return).
    fn fn_045b(&mut self, actor: Far, far: Far);

    /// `FUN_1150_04ed(far, far)` — 2502 kind1 commit (asm 0x2568-0x2572;
    /// arg1 = dword DAT_11c0_4f50, arg2 = the 0cad return).
    fn fn_04ed(&mut self, far: Far, far2: Far);

    /// `FUN_1148_2b64(far, word)` — 2502 kind2 (asm 0x2544-0x254d;
    /// exactly 6 bytes cleaned).
    fn fn_2b64(&mut self, far: Far, mode: u16);

    /// `FUN_1148_2dee(far, word)` — 2583 kind2 arm (asm 0x260a-0x2626;
    /// 6 bytes cleaned; arg1 = dword DAT_11c0_4f50, word = the mode).
    /// The decomp frame is garbled (main16_raw.c:26234 "Stack frame is
    /// not setup normally") — modeled at call shape, like fn_045b/04ed.
    fn fn_2dee(&mut self, far: Far, mode: u16);

    /// `FUN_1150_057f(far, far, word)` — 2583 kind1 arm (asm
    /// 0x262a-0x264c; 0xa bytes cleaned; args = dword DAT_11c0_4f50,
    /// the 0cad return, the mode; the decomp body shows the editor-glue
    /// string pushes — same garbled-frame hop law).
    fn fn_057f(&mut self, far: Far, resolved: Far, mode: u16);

    /// `FUN_1148_24cb(far, word)` — 2259 kind2 (asm 0x235c-0x236a; word =
    /// rec[8]).
    fn fn_24cb(&mut self, actor: Far, id: u16);

    /// `FUN_1178_1d80(far, word)` — 27c0 head (asm 0x27d1-0x27d7; word =
    /// [bp+0xa]).
    fn fn_1d80(&mut self, actor: Far, word: u16);

    /// `FUN_1008_0a43(w, w)` — position hide. Sites: 1eb6 word14==1 arm
    /// (asm 0x1f75) + the 4-pair sweep (asm 0x1fb0-0x1ff4), 27c0 kind1
    /// (asm 0x280c).
    fn fn_0a43(&mut self, w1: u16, w2: u16);

    /// `FUN_1008_0ab9(w, w)` — position show. Sites: 1cb1 4-pair sweep
    /// (asm 0x1da7-0x1de7), 1eb6 word14!=1 arm (asm 0x1f8c), 27c0 kind2
    /// (asm 0x2832).
    fn fn_0ab9(&mut self, w1: u16, w2: u16);

    /// `FUN_1058_07a4(far)` → (ax,dx) — 1340 head (asm 0x1367-0x1369;
    /// arg = the 0cad return).
    fn select_07a4(&mut self, far: Far) -> (u16, u16);

    /// `FUN_1058_1176(event)` → (ax,dx) — 1427 head (asm 0x143b-0x1441);
    /// the return is the far struct whose +4 dword counts the entries.
    fn fn_1176(&mut self, event: Far) -> (u16, u16);

    /// `FUN_1058_11df(event)` → ax — 1427 (asm 0x144f-0x1455); 2583's
    /// kind index (asm 0x25e6-0x25f2, arg = the 0cad return).
    fn fn_11df(&mut self, event: Far) -> u16;

    /// `FUN_1058_11fb(event)` → ax — 1427 (asm 0x1460-0x1466); delta law
    /// with 11df per [`CAPTION_DELTA_NZ`].
    fn fn_11fb(&mut self, event: Far) -> u16;

    /// `FUN_1058_0784(event, index)` → (ax,dx) — 1427 tail selector (asm
    /// 0x1643-0x1651: 6-byte push, 4 cleaned — the maint selector residue
    /// law), consumed by 1340 as the `sel` far.
    fn fn_0784(&mut self, event: Far, index: u16) -> (u16, u16);

    /// `FUN_1088_1e42(far)` → (ax,dx) — 16b2 (asm 0x16c6-0x16cc; arg =
    /// the SEL far, not the actor). Pure far-offset `+0x2e` (asm
    /// 1088:0x1e53-0x1e59); modeled as a canned hop here, inlined as
    /// `Far::disp` in maint.rs.
    fn fn_1e42(&mut self, far: Far) -> (u16, u16);

    /// `FUN_10d0_12da(far)` → ax — 1427 in-range handle (asm 0x14ec-0x14ee;
    /// arg = the `0f0e` element far).
    fn fn_12da(&mut self, far: Far) -> u16;

    /// `FUN_10d0_1c99(far, far)` — menu-select commit (130d asm
    /// 0x131e-0x1332: arg1 = actor+0x73, arg2 = sel+0xe).
    fn fn_1c99(&mut self, base: Far, far: Far);

    /// `FUN_10e8_1c3f()` → ax — entry count (2259 asm 0x22d7, 23d0 asm
    /// 0x23f5).
    fn entry_count_1c3f(&mut self) -> u16;

    /// `FUN_10e8_1c73(word)` → (ax,dx) — fetch entry i (1-based). Sites:
    /// 2259 asm 0x22e4 (word si), 23d0 asm 0x2406 (low word of the dword
    /// loop index).
    fn entry_at_1c73(&mut self, index: u16) -> (u16, u16);

    /// `FUN_1170_18f9(far, dword, word)` → (ax,dx) — 2150 kind1 slot loop
    /// (asm 0x21f8-0x2211; rec = thing+8, payload = s16(actor+0x69),
    /// flag = 0).
    fn speech_18f9(&mut self, rec: Far, payload: u32, flag: u16) -> (u16, u16);

    /// `FUN_1148_22ee(far, dword, word)` → (ax,dx) — 2150 kind2 (asm
    /// 0x21b8-0x21d1; same shapes, flag = 1; 2-byte push residue).
    fn speech_22ee(&mut self, rec: Far, payload: u32, flag: u16) -> (u16, u16);

    /// `FUN_10b8_0ec1(far, far)` — speech cleanup (2150 kind1 asm
    /// 0x2219-0x2223: (dword DAT_11c0_2c8c, 18f9 ret); kind2 asm
    /// 0x21d9-0x21e6: (thing field, 22ee ret)).
    fn fn_0ec1(&mut self, a: Far, b: Far);

    /// api object (`DAT_11c0_4f0c`) vt+0x360 — 1427 in-range config call
    /// (asm 0x14fe-0x152a, 0xe bytes): (dword DGROUP 4f18[i], handle+delta,
    /// handle+delta+1, handle+delta, word 4f28[i*4], word 4f2a[i*4]) →
    /// (ax,dx) stored into the slot poll pair.
    fn api_config_360(
        &mut self,
        d4f18: u32,
        h: u16,
        h1: u16,
        h2: u16,
        w4f28: u16,
        w4f2a: u16,
    ) -> (u16, u16);

    /// api vt+0x36c — word-pair + mode. Sites: 1427 (poll pair, 0) when
    /// gate set (asm 0x1551-0x156b), 1cb1 ((b6,b8),0) per polled slot +
    /// (c6,c8,0) + (ca,cc,0) (asm 0x1e47-0x1e9d), 1eb6 (same with mode 1,
    /// asm 0x2092-0x20e6).
    fn api_word_mode_36c(&mut self, w1: u16, w2: u16, mode: u16);

    /// dword `DAT_11c0_4f50` — the focused-token global far (0,0 = none).
    /// Readers: 1cb1 (asm 0x1cc4 dword cmp + 0x1cd7), 1eb6 (asm 0x1eca),
    /// 2502 (asm 0x2517/0x2545/0x2558), 2857 (asm 0x2894), 28b9 (asm
    /// 0x28e5).
    fn global_actor_4f50(&mut self) -> Far;

    /// dword `DAT_11c0_2c8c` — the kind1 speech target (2150 asm 0x21f0
    /// dword cmp, 0x221b push).
    fn speech_target_2c8c(&mut self) -> Far;

    /// The 1427 config words: DGROUP [0x4f28+i*4] and [0x4f2a+i*4]
    /// (asm 0x14fe-0x1502).
    fn cfg_words_4f28(&mut self, i: usize) -> (u16, u16);
    /// The 1427 config dwords: DGROUP [0x4f18+i*4] (asm 0x1521).
    fn cfg_dword_4f18(&mut self, i: usize) -> u32;

    // ── far-memory primitives: the bodies' own `es:[bx+N]` accesses on
    //    runtime-obtained pointers (not call args). far_byte_at /
    //    set_far_byte are inherited from [`crate::maint::MaintApi`]. ──

    /// `mov ax, es:[bx+off]` — 0edc's arg+0x17 kind read (asm 0x0ef0),
    /// 2259's menu+0x21 payload word (asm 0x22b1), rec[8] guard
    /// (asm 0x2341).
    fn far_word_at(&mut self, base: Far, off: u16) -> u16;
    /// `mov eax, es:[bx+off]` — 1427's P+4 count (asm 0x14c9), 2259's
    /// (rec+0xe)+8 dword (asm 0x230d).
    fn far_dword_at(&mut self, base: Far, off: u16) -> u32;

    // ── the unemitted wrappers' relays (same-seg 1018 targets whose
    //    Rust ports take maint structs the wrappers never materialize —
    //    the MaintApi::fn_1427/fn_130d api-hop law) ──

    /// The wrappers' intra-segment relay into [`crate::maint::`]
    /// `FUN_1018_0f2b` (`push cs; call 0xf2b`, asm 0x18f9/0x195b; frame =
    /// far actor, far event, word index; the event far is the 0cad
    /// RESOLVE of the thing field, and the body returns ax = 0).
    fn relay_0f2b(&mut self, actor: Far, event: Far, index: u16) -> u16;

    /// 1274's relay into [`crate::maint::`] `FUN_1018_0ded`
    /// (`push cs; call 0xded`, asm 0x129d-0x129e; frame = far actor,
    /// far roster = thing.disp(8), word — the maint header's "the+8 far
    /// field +8"; the word is never read by the 0ded body).
    fn relay_0ded(&mut self, actor: Far, roster: Far, word: u16);

    /// `FUN_1020_0b5b(header, off, seg)` → ax — the far-array index-of
    /// (decomp main16_raw.c:8238: header +4 dword count, +8 far array of
    /// 4-byte far entries; entry low == off && entry high == seg → its
    /// 0-based index, else -1 = 0xffff). 187e's gate (asm 0x18b8-0x18cd,
    /// `cmp eax,-1`).
    fn lookup_0b5b(&mut self, header: Far, off: u16, seg: u16) -> u16;

    /// DGROUP far VARIABLE at 0x4f38 (words 0x4f38/0x4f3a) — pushed by
    /// the four 2502 thunks as 2502's never-read far param (asm
    /// 0x2479-0x247f and repeats; NE relocs keep it unrelocated — the
    /// body never reads it).
    fn global_far_4f38(&mut self) -> Far;

    // ── the 269c movie-install handler's callees (the seg-1098
    //    0716-family laws, mirrored one declaration per callee) ──

    /// `FUN_1000_4106` — the frame stack check/alloc (269c asm 0x26a6-
    /// 0x26ab, ax = 0x26; the callee relocates its own return address —
    /// pure frame, no writer of the locals). Default no-op.
    fn stack_check_1000_4106(&mut self, _n: u16) {}

    /// `11b0:0000` — the Borland EH context install (269c asm
    /// 0x26ae-0x26b9: ax = cite 1018 → es, bx = 0x2676 → the scope
    /// descriptor; the callee reads es:[bx+4] = 0xffd8 and builds the
    /// context block at caller_bp − 0x28: block+0 ← DGROUP:0x14 (the
    /// chain head), [0x14] ← &block, block+0xc = the context index the
    /// body drives with 6/0xe/0x16/0x1e, block+0x1a/0x1c ← DGROUP:0x10/
    /// 0x12). Default no-op — the block is unlinked on every exit.
    fn try_install_11b0_0000(&mut self, _seg: u16, _desc: u16) {}

    /// `FUN_1000_402a(bytes)` → dx:ax — malloc (269c asm 0x26db-0x26e2,
    /// 0x26 bytes; the 50b8 out-of-memory retry loop is inside).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;

    /// `FUN_1070_10f6(obj: far, kind: word)` — the movie-record ctor
    /// (269c asm 0x26f4-0x2702: (p, 0xca), 6 bytes cleaned; the callee
    /// self-allocs 0x26 on a null obj, runs FUN_1030_025c(obj, kind, 1,
    /// 2, 0xffff) + the field stamps, tally +1 inside — decomp :12377).
    fn movie_ctor_1070_10f6(&mut self, obj: Far, kind: u16);

    /// `FUN_1030_035c(obj: far)` → ax — the api+0x3e0 movie install
    /// (269c asm 0x2720-0x272d; decomp :9466: slot +0x3e0 gets
    /// (0x1000, obj+4, obj+6, obj+8), returns *(obj+0x10)). The
    /// [0x4f58] dword is the host's in-out slot — the body reloads it
    /// AFTER the call.
    fn set_movie_1030_035c(&mut self, obj: Far) -> u16;

    /// `11b0:030b(container: far, index: word, 0)` → ax — the host
    /// trace (269c asm 0x273f-0x274f; `add dword ss:[0x10], ax` after).
    /// The 0716-family law: the middle word is the never-bound catch
    /// index ([bp-8], written by no reachable path — identical residue
    /// in the emitted FUN_1098_0716, asm 0x079f) — dropped at the
    /// modeled call shape.
    fn trace_11b0_030b(&mut self, zero: u32, obj: Far) -> u16;

    /// container vtable slot 0, 3-word pack (269c asm 0x275e-0x276f:
    /// `les bx,[bp-0xa]; les bx,es:[bx]; lcall es:[bx]` with
    /// (container, the same unbound [bp-8] index, 3) — index dropped).
    fn vcall_w3_slot0(&mut self, this: Far);

    /// the DGROUP:0x10 live-object tally dword (seg-1108/1198 law;
    /// 269c: −3 after the ctor at asm 0x2705, + ax after the trace at
    /// asm 0x2753).
    fn tally_add(&mut self, d: i32);

    /// dword store/load for the [0x4f58] in-out slot (asm 0x2719-0x271d
    /// word pair, 0x2730 `mov eax,[0x4f58]`, 0x2779-0x2781 clear).
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_dword(&self, p: Far) -> u32;
}

// ── The 17 ports ─────────────────────────────────────────────────────────

/// `FUN_1018_0edc` — the art-id selector (main16_raw.c:6855-6878; asm
/// 1018:0x0edc-0x0f2a). Void (no ax set).
///
/// Body 1:1: `ev[0x17] == 0` → actor+0x36 = 0x386 (enter token art, asm
/// 0x0ef7-0x0f05); else compositor word14 == 1 → 0x3aa else 0x387 (asm
/// 0x0f0d-0x0f23). The +0x17 read is on the ARG's far target (asm
/// 0x0eed-0x0ef0) — callers pass the `0cad` return.
pub fn art_id_select_0edc(api: &mut dyn Seg1018Api, actor: &mut TokenActor, ev: Far) {
    if api.far_word_at(ev, EVENT_KIND) == 0 {
        actor.art_id = ENTER_TOKEN_ART_ID;
    } else if api.compositor_word_14() == 1 {
        actor.art_id = EXIT_ART_ID_KIND1;
    } else {
        actor.art_id = EXIT_ART_ID_DEFAULT;
    }
}

/// `FUN_1018_130d` — the menu-select relay (main16_raw.c:7240-7250; asm
/// 1018:0x130d-0x133f). Returns ax = 0 (asm 0x133a).
///
/// Body 1:1: `FUN_10d0_1c99(actor+0x73, sel+0xe)` (asm 0x131e-0x1332,
/// `add sp,8`). No actor fields touched — pure far relay.
pub fn menu_select_130d(api: &mut dyn Seg1018Api, actor: Far, sel: Far) -> u16 {
    api.fn_1c99(
        Far { off: actor.off.wrapping_add(0x73), seg: actor.seg },
        Far { off: sel.off.wrapping_add(0xe), seg: sel.seg },
    );
    0
}

/// `FUN_1018_1340` — the slot image sync (main16_raw.c:7255-7300; asm
/// 1018:0x1340-0x1426). Returns ax = 0 (asm 0x141c).
///
/// Body 1:1: `R = 07a4(0cad(thing field))` (asm 0x1354-0x1374); loop 1
/// `0f0e(R, i)` — when the element far equals `sel`, actor+0xfc = i (asm
/// 0x1395-0x13a2); loop 2 (gate +0xfa CLEAR only, asm 0x13b4):
/// `SetImage(slot_i, (slot_count==i) + latch_i)` then slot[0xe] = 0 (asm
/// 0x13f7-0x1414).
pub fn image_sync_1340(
    api: &mut dyn Seg1018Api,
    actor: &mut TokenActor,
    slots: &mut [SlotTarget; 4],
    sel: Far,
) -> u16 {
    let (cad_ax, cad_dx) = api.cad_0cad(actor.thing);
    let (ax, dx) = api.select_07a4(Far { off: cad_ax, seg: cad_dx });
    let roster = Far { off: ax, seg: dx };
    for i in 0..4u16 {
        // asm 0x137b: movsx eax, si — the index is sign-extended.
        let (elem, _w21, _w23) =
            api.entry_record_f0e(roster, (i as i16 as i32) as u32);
        if elem.off == sel.off && elem.seg == sel.seg {
            actor.slot_count = i; // asm 0x13a2
        }
    }
    for i in 0..4usize {
        if actor.image_gate != 0 {
            continue; // asm 0x13b4 jne 0x1416
        }
        let selected = u16::from(actor.slot_count as usize == i);
        let id = selected.wrapping_add(actor.slot_latches[i]);
        api.api_set_image_34(slots[i].w8, slots[i].wa, id); // asm 0x13f7-0x140b
        slots[i].done = 0; // asm 0x1411
    }
    0
}

/// `FUN_1018_1427` — the slot configurator (main16_raw.c:7306-7391; asm
/// 1018:0x1427-0x16b1, 5-word frame actor/event/index). Returns ax = 0
/// (asm 0x1663).
///
/// Body 1:1: `P = 1176(event)` (asm 0x143b); `delta = (11df(event) ==
/// 11fb(event)) ? 0 : 0x32` (asm 0x144f-0x147a); actor+0xfc = 4 (asm
/// 0x1480); per slot 0..4:
///   * poll pair OR'd nonzero → vt+0x364 dispose (asm 0x1496-0x14bf);
///   * `(u32)i < P[+4]` → in-range (asm 0x14c2-0x14ce jae): `elem =
///     0f0e(P, i)`; `handle = 12da(elem)` (asm 0x14ec); vt+0x360(4f18[i],
///     handle+delta, handle+delta+1, handle+delta, 4f28[i], 4f2a[i]) →
///     poll pair STORED (asm 0x14f6-0x1541); gate set → vt+0x36c(pair, 0)
///     (asm 0x154f-0x156b); latch_i = handle + delta (asm 0x1573-0x1582);
///     gate clear → `SetImage(slot_i, (slot_count==i) + latch_i)` +
///     slot[0xe] = 0 (asm 0x158a-0x15ea);
///   * else out-of-range: latch_i = 1 (asm 0x15fa); `SetImage(slot_i, 1)`
///     + slot[0xe] = 0 — NO gate check here (asm 0x1601-0x1636);
/// then `1340(actor, 0784(event, index))` (asm 0x1643-0x1660).
pub fn configure_slots_1427(
    api: &mut dyn Seg1018Api,
    actor: &mut TokenActor,
    slots: &mut [SlotTarget; 4],
    event: Far,
    index: u16,
) -> u16 {
    let (p_ax, p_dx) = api.fn_1176(event);
    let p = Far { off: p_ax, seg: p_dx };
    let w11df = api.fn_11df(event);
    let w11fb = api.fn_11fb(event);
    let delta: u16 = if w11df == w11fb { 0 } else { CAPTION_DELTA_NZ };
    actor.slot_count = 4; // asm 0x1480
    for i in 0..4usize {
        let (b6, b8) = actor.poll_words[i];
        if b6 | b8 != 0 {
            api.api_poll_364(b6, b8); // asm 0x14ac-0x14bf
        }
        if (i as u32) < api.far_dword_at(p, 4) {
            let (elem, _w21, _w23) = api.entry_record_f0e(p, (i as i16 as i32) as u32);
            let handle = api.fn_12da(elem); // asm 0x14ec-0x14ee
            let hd = handle.wrapping_add(delta);
            let (w4f28, w4f2a) = api.cfg_words_4f28(i);
            let d4f18 = api.cfg_dword_4f18(i);
            let (ax, dx) = api.api_config_360(d4f18, hd, hd.wrapping_add(1), hd, w4f28, w4f2a);
            actor.poll_words[i] = (ax, dx); // asm 0x1537-0x1541
            if actor.image_gate != 0 {
                api.api_word_mode_36c(ax, dx, 0); // asm 0x1551-0x156b
            }
            actor.slot_latches[i] = hd; // asm 0x1573-0x1582
            if actor.image_gate == 0 {
                let selected = u16::from(actor.slot_count == i as u16);
                let id = selected.wrapping_add(actor.slot_latches[i]);
                api.api_set_image_34(slots[i].w8, slots[i].wa, id); // asm 0x15ce-0x15e0
                slots[i].done = 0; // asm 0x15ea
            }
        } else {
            actor.slot_latches[i] = 1; // asm 0x15fa
            api.api_set_image_34(slots[i].w8, slots[i].wa, 1); // asm 0x161b-0x162c
            slots[i].done = 0; // asm 0x1636
        }
    }
    let (s_ax, s_dx) = api.fn_0784(event, index);
    image_sync_1340(api, actor, slots, Far { off: s_ax, seg: s_dx });
    0
}

/// `FUN_1018_16b2` — popup-2 caption draw (main16_raw.c:7399-7494; asm
/// 1018:0x16b2-0x1779). Returns ax = 0 (asm 0x176f).
///
/// Body 1:1: `S = 1595(1e42(sel))` (asm 0x16c6-0x16de); then the shared
/// len + capitalize + 0d71(actor+0x40 pair, S) + `3f8a(S)` tail (asm
/// 0x16e4-0x1767).
pub fn popup2_caption_16b2(api: &mut dyn Seg1018Api, actor: &TokenActor, sel: Far) -> u16 {
    let (a, d) = api.fn_1e42(sel);
    let s = api.fn_1595(Far { off: a, seg: d });
    caption_common(api, actor.popup2, s)
}

/// `FUN_1018_17bc` — popup-1 caption draw (main16_raw.c:7501-7592; asm
/// 1018:0x17bc-0x187d). Returns ax = 0 (asm 0x1873).
///
/// Body 1:1: `S = 1595(sel+0xe)` (asm 0x17d0-0x17e2); same tail with the
/// actor+0x3c pair (asm 0x17e8-0x186b).
pub fn popup1_caption_17bc(api: &mut dyn Seg1018Api, actor: &TokenActor, sel: Far) -> u16 {
    let s = api.fn_1595(Far { off: sel.off.wrapping_add(0xe), seg: sel.seg });
    caption_common(api, actor.popup1, s)
}

/// The shared 16b2/17bc tail: len + capitalize loop + 0d71 + 3f8a
/// (byte-identical asm 0x16f8-0x1767 / 0x17f8-0x186b).
fn caption_common(api: &mut dyn Seg1018Api, pos: (u16, u16), s: Far) -> u16 {
    let len = api.strlen_0f52(s);
    let mut cap_next = true; // asm `mov byte [bp-7], 1`
    for i in 0..len {
        let ch = api.far_byte_at(s, i);
        if ch == b' ' {
            cap_next = true; // asm 0x170a
        } else if cap_next {
            let up = api.upper_3212(ch as i8 as i16 as u16); // cwde; push ax
            api.set_far_byte(s, i, up); // asm 0x172d
            cap_next = false; // asm 0x1730
        }
    }
    api.popup_apply_0d71(pos.0, pos.1, s.off, s.seg, POPUP_RECT);
    api.far_free_3f8a(s);
    0
}

/// `FUN_1018_1c8c` — token show, mode 0 (main16_raw.c:7597-7605; asm
/// 1018:0x1c8c-0x1cb0). Same-seg `1cb1(actor, 0)` (asm 0x1c9d-0x1ca7).
pub fn token_show_1c8c(api: &mut dyn Seg1018Api, actor: &mut TokenActor, slots: &mut [SlotTarget; 4]) {
    token_show_mode_1cb1(api, actor, slots, 0);
}

/// `FUN_1018_1cb1` — the token show body (main16_raw.c:7612-7688; asm
/// 1018:0x1cb1-0x1eb5). `mode` is the [bp+0xa] word, read as a BYTE
/// (asm 0x1cf6/0x1d2b `cmp byte [bp+0xa], 0`).
///
/// Body 1:1:
///   * dword DAT_11c0_4f50 == 0 → actor+0x36 = 0x386 (asm 0x1cc4-0x1ccf);
///     else `0edc(actor, 0cad(4f50))` (asm 0x1cd7-0x1cf0);
///   * mode byte == 0 → `SetImage(+0x18 record, 1)` + rec[0xe] = 0 (asm
///     0x1cfc-0x1d26);
///   * id = mode byte != 0 ? 0x3a9 : 1; `SetImage(+0x27 record, id)` +
///     rec[0xe] = 0 (asm 0x1d2b-0x1d67);
///   * gate +0xfa set → return (asm 0x1d6c-0x1d7e);
///   * `1a68(actor+0x48, 0)` (asm 0x1d7f), `1a68(actor+0x73, 0)` (asm
///     0x1d93), `0ab9` × 4 on (0x38,0x3a)/(0x3c,0x3e)/(0x40,0x42)/
///     (0x44,0x46) (asm 0x1da7-0x1df0);
///   * per slot: `SetImage(slot_i, 1)` + slot[0xe] = 0; polled slots →
///     vt+0x36c(pair, 0) (asm 0x1df3-0x1e66);
///   * vt+0x36c(c6, c8, 0) + vt+0x36c(ca, cc, 0) (asm 0x1e6f-0x1ea2);
///   * actor+0xfa = 1 (asm 0x1ea8).
pub fn token_show_mode_1cb1(
    api: &mut dyn Seg1018Api,
    actor: &mut TokenActor,
    slots: &mut [SlotTarget; 4],
    mode: u16,
) {
    let g = api.global_actor_4f50();
    if g.off == 0 && g.seg == 0 {
        actor.art_id = ENTER_TOKEN_ART_ID; // asm 0x1ccf
    } else {
        let (ax, dx) = api.cad_0cad(g);
        art_id_select_0edc(api, actor, Far { off: ax, seg: dx });
    }
    let mode_b = (mode & 0xff) as u8; // asm reads the low byte
    if mode_b == 0 {
        api.api_set_image_34(actor.caption_record.w8, actor.caption_record.wa, 1);
        actor.caption_record.done = 0; // asm 0x1d26
    }
    let id = if mode_b != 0 { TOKEN_ART_MODE_NZ } else { 1 };
    api.api_set_image_34(actor.token_image.w8, actor.token_image.wa, id);
    actor.token_image.done = 0; // asm 0x1d67
    if actor.image_gate != 0 {
        return; // asm 0x1d6c-0x1d7e
    }
    api.menu_mode_1a68(menu_container(actor), 0);
    api.menu_mode_1a68(menu_mode_base(actor), 0);
    api.fn_0ab9(actor.hint_pos.0, actor.hint_pos.1);
    api.fn_0ab9(actor.popup1.0, actor.popup1.1);
    api.fn_0ab9(actor.popup2.0, actor.popup2.1);
    api.fn_0ab9(actor.menu_popup.0, actor.menu_popup.1);
    for i in 0..4usize {
        api.api_set_image_34(slots[i].w8, slots[i].wa, 1); // asm 0x1e11-0x1e22
        slots[i].done = 0; // asm 0x1e2c
        if actor.poll_words[i].0 | actor.poll_words[i].1 != 0 {
            let (b6, b8) = actor.poll_words[i];
            api.api_word_mode_36c(b6, b8, 0); // asm 0x1e47-0x1e61
        }
    }
    api.api_word_mode_36c(actor.art_mode.0, actor.art_mode.1, 0); // asm 0x1e6f
    api.api_word_mode_36c(actor.art_mode2.0, actor.art_mode2.1, 0); // asm 0x1e8a
    actor.image_gate = 1; // asm 0x1ea8
}

fn menu_container(actor: &TokenActor) -> Far {
    Far { off: actor.base.off.wrapping_add(0x48), seg: actor.base.seg }
}

fn menu_mode_base(actor: &TokenActor) -> Far {
    Far { off: actor.base.off.wrapping_add(0x73), seg: actor.base.seg }
}

/// `FUN_1018_1eb6` — the token hide body (main16_raw.c:7693-7752; asm
/// 1018:0x1eb6-0x2103).
///
/// Body 1:1:
///   * `0edc(actor, 0cad(4f50))` UNCONDITIONALLY (asm 0x1eca-0x1ee3 — no
///     4f50==0 arm here, unlike 1cb1);
///   * gate +0xfa clear → return (asm 0x1ee9-0x1efc);
///   * `SetImage(+0x18, 0x3ba)` + rec[0xe] = 0 (asm 0x1efd-0x1f28);
///   * `SetImage(+0x27, actor+0x36)` + rec[0xe] = 0 (asm 0x1f2d-0x1f62);
///   * word14 == 1 → `0a43(0x44, 0x46)` + `1a68(actor+0x48, 0)` (asm
///     0x1f67-0x1fad); else `0ab9(0x44, 0x46)` + `1a68(actor+0x48, 1)`;
///   * `0a43` × 4 on (0x38,0x3a)/(0x3c,0x3e)/(0x40,0x42)/(0x44,0x46)
///     (asm 0x1fb0-0x1ff9);
///   * entered latch +0xf9 CLEAR → `1a68(actor+0x73, 1)` (asm 0x2009) +
///     per slot: `SetImage(slot_i, (slot_count==i) + latch_i)` +
///     slot[0xe] = 0; polled → vt+0x36c(pair, 1) (asm 0x2022-0x20b1);
///   * vt+0x36c(c6, c8, 1) + vt+0x36c(ca, cc, 1) (asm 0x20bc-0x20ef);
///   * actor+0xfa = 0 (asm 0x20f5).
pub fn token_hide_1eb6(api: &mut dyn Seg1018Api, actor: &mut TokenActor, slots: &mut [SlotTarget; 4]) {
    let g = api.global_actor_4f50();
    let (ax, dx) = api.cad_0cad(g);
    art_id_select_0edc(api, actor, Far { off: ax, seg: dx });
    if actor.image_gate == 0 {
        return; // asm 0x1eec-0x1efc
    }
    api.api_set_image_34(actor.caption_record.w8, actor.caption_record.wa, CAPTION_HIDE_ART);
    actor.caption_record.done = 0; // asm 0x1f28
    api.api_set_image_34(actor.token_image.w8, actor.token_image.wa, actor.art_id);
    actor.token_image.done = 0; // asm 0x1f62
    if api.compositor_word_14() == 1 {
        api.fn_0a43(actor.menu_popup.0, actor.menu_popup.1); // asm 0x1f75
        api.menu_mode_1a68(menu_container(actor), 0); // asm 0x1f85-0x1fa8
    } else {
        api.fn_0ab9(actor.menu_popup.0, actor.menu_popup.1); // asm 0x1f8c
        api.menu_mode_1a68(menu_container(actor), 1); // asm 0x1f9c-0x1fa8
    }
    api.fn_0a43(actor.hint_pos.0, actor.hint_pos.1); // asm 0x1fb0
    api.fn_0a43(actor.popup1.0, actor.popup1.1); // asm 0x1fc3
    api.fn_0a43(actor.popup2.0, actor.popup2.1); // asm 0x1fd6
    api.fn_0a43(actor.menu_popup.0, actor.menu_popup.1); // asm 0x1fe9
    if actor.entered_latch == 0 {
        api.menu_mode_1a68(menu_mode_base(actor), 1); // asm 0x2009-0x2015
        for i in 0..4usize {
            let selected = u16::from(actor.slot_count == i as u16);
            let id = selected.wrapping_add(actor.slot_latches[i]);
            api.api_set_image_34(slots[i].w8, slots[i].wa, id); // asm 0x205d-0x206d
            slots[i].done = 0; // asm 0x2077
            if actor.poll_words[i].0 | actor.poll_words[i].1 != 0 {
                let (b6, b8) = actor.poll_words[i];
                api.api_word_mode_36c(b6, b8, 1); // asm 0x2092-0x20ac
            }
        }
    }
    api.api_word_mode_36c(actor.art_mode.0, actor.art_mode.1, 1); // asm 0x20bc
    api.api_word_mode_36c(actor.art_mode2.0, actor.art_mode2.1, 1); // asm 0x20d7
    actor.image_gate = 0; // asm 0x20f5
}

/// `FUN_1018_2150` — the speech poll (main16_raw.c:7757-7787; asm
/// 1018:0x2150-0x2235).
///
/// Body 1:1: `visible = 2a1c(thing field)`; visible → actor+0xff = 1,
/// return (asm 0x2175-0x2182). Invisible: compositor word14 kind —
///   * 1: dword DAT_11c0_2c8c != 0 → `18f9(thing+8, s16(+0x69), 0)` then
///     `0ec1(2c8c, ret)` (asm 0x21f0-0x2228);
///   * 2: `22ee(thing+8, s16(+0x69), 1)` then `0ec1(thing field, ret)`
///     (asm 0x21b8-0x21eb);
///   * else: nothing (asm 0x222d).
pub fn speech_poll_2150(api: &mut dyn Seg1018Api, actor: &mut TokenActor) {
    if api.visibility_2a1c(actor.thing) != 0 {
        actor.poll_latch = 1; // asm 0x217c
        return;
    }
    let rec = Far { off: actor.thing.off.wrapping_add(8), seg: actor.thing.seg };
    let payload = (actor.payload_word as i16 as i32) as u32; // movsx
    match api.compositor_word_14() {
        1 => {
            let t = api.speech_target_2c8c();
            if t.off != 0 || t.seg != 0 {
                let (ax, dx) = api.speech_18f9(rec, payload, 0);
                api.fn_0ec1(t, Far { off: ax, seg: dx });
            }
        }
        2 => {
            let (ax, dx) = api.speech_22ee(rec, payload, 1);
            api.fn_0ec1(actor.thing, Far { off: ax, seg: dx });
        }
        _ => {}
    }
}

/// `FUN_1018_2259` — the pose-op dispatch (main16_raw.c:7792-7849; asm
/// 1018:0x2259-0x23cf).
///
/// Body 1:1: visible → actor+0xfe = 1, return (asm 0x226d-0x2295).
/// Invisible: `menu = actor+0x73`; `payload = s16(menu[0x21])` (asm
/// 0x22ae-0x22b7); `R = 0f0e(menu+5, payload)` (asm 0x22bb-0x22c9);
/// `count = 1c3f()` (asm 0x22d7); loop i = 1..=count (signed 16-bit,
/// asm 0x23b5-0x23b7 `cmp si, di; jle`): `rec = 1c73(i)`; match when
/// `0ef4(R, dword(rec+0xe+8)) == 0 && rec[8] != 0` (asm 0x233e-0x2346)
/// → mode dispatch on the compositor word14: kind1 `0cad(actor, rec8)` →
/// `045b(actor, ret)` (asm 0x2378-0x23a4); kind2 `24cb(actor, rec8)`
/// (asm 0x235c-0x2373); else nothing (asm 0x23a9); no match →
/// `1963(DGROUP:0x1da)` (asm 0x23bb-0x23c3).
pub fn pose_op_dispatch_2259(api: &mut dyn Seg1018Api, actor: &mut TokenActor) {
    if api.visibility_2a1c(actor.thing) != 0 {
        actor.visible_latch = 1; // asm 0x2287
        return;
    }
    let menu = menu_mode_base(actor);
    let payload = (api.far_word_at(menu, 0x21) as i16 as i32) as u32; // movsx
    let (rec, _w21, _w23) = api.entry_record_f0e(
        Far { off: menu.off.wrapping_add(MENU_ARRAY_BASE), seg: menu.seg },
        payload,
    );
    let roster = rec;
    let count = api.entry_count_1c3f();
    let mut rec8: Option<u16> = None;
    let mut i: i32 = 1;
    while i <= count as i16 as i32 {
        let (ax, dx) = api.entry_at_1c73(i as u16);
        let entry = Far { off: ax, seg: dx };
        let rec_e = Far { off: entry.off.wrapping_add(0xe), seg: entry.seg };
        let dword = api.far_dword_at(rec_e, 8);
        if api.string_cmp_0ef4(roster, dword) == 0 {
            // asm 0x233e: the rec[8] word is read only after the compare.
            let w8 = api.far_word_at(entry, 8);
            if w8 != 0 {
                rec8 = Some(w8);
                break;
            }
        }
        i += 1;
    }
    let Some(rec8) = rec8 else {
        api.show_msg_1963(SHOW_MSG_LABEL); // asm 0x23bb
        return;
    };
    match api.compositor_word_14() {
        1 => {
            let (ax, dx) = api.cad_0cad_word(actor.base, rec8);
            api.fn_045b(actor.base, Far { off: ax, seg: dx });
        }
        2 => api.fn_24cb(actor.base, rec8),
        _ => {}
    }
}

/// `FUN_1018_23d0` — the pose menu setup (main16_raw.c:7854-7877; asm
/// 1018:0x23d0-0x2465).
///
/// Body 1:1: `1968(actor+0x73)` (asm 0x23e2-0x23ed); `count = 1c3f()`
/// (asm 0x23f5); loop i = 1..=count (signed, asm 0x2442-0x244a `jge`):
/// `rec = 1c73(low word i)`; `18b2(actor+0x73, rec+0xe)` (asm
/// 0x2406-0x2436); then `1ae2(actor+0x73)` (asm 0x244c-0x2456).
pub fn pose_menu_setup_23d0(api: &mut dyn Seg1018Api, actor: &TokenActor) {
    let base = menu_mode_base(actor);
    api.menu_create_1968(base);
    let count = api.entry_count_1c3f();
    let mut i: i32 = 1;
    while i <= count as i16 as i32 {
        let (ax, dx) = api.entry_at_1c73(i as u16);
        api.menu_append_18b2(base, Far { off: ax.wrapping_add(0xe), seg: dx });
        i += 1;
    }
    api.menu_commit_1ae2(base);
}

/// `FUN_1018_2502` — the global show-mode dispatch (main16_raw.c:7882-7907;
/// asm 1018:0x2502-0x2582). The [bp+6/8] far param is NEVER read
/// (omitted-never-read — unemitted wrappers push DGROUP 4f38 there).
///
/// Body 1:1: `visible = 2a1c(4f50)`; visible → return (asm 0x2527-0x252f).
/// mode = [bp+0xa] (asm 0x2514); compositor word14 kind —
///   * 1: `0cad(4f50, mode)` → `04ed(4f50, ret)` (asm 0x2557-0x2577);
///   * 2: `2b64(4f50, mode)` (asm 0x2544-0x254d);
///   * else: nothing (asm 0x257c).
pub fn global_show_mode_2502(api: &mut dyn Seg1018Api, _unused_far: Far, mode: u16) {
    let g = api.global_actor_4f50();
    if api.visibility_2a1c(g) != 0 {
        return; // asm 0x2527-0x252f
    }
    match api.compositor_word_14() {
        1 => {
            let (ax, dx) = api.cad_0cad_word(g, mode);
            api.fn_04ed(g, Far { off: ax, seg: dx });
        }
        2 => api.fn_2b64(g, mode),
        _ => {}
    }
}

/// `FUN_1018_2790` — the slot-text show relay (main16_raw.c:7912-7924; asm
/// 1018:0x2790-0x27bf). kind ([bp+0xa]) == 3 → `1c8c(actor)` (asm
/// 0x27a1-0x27b2); anything else → nothing.
pub fn slot_text_show_2790(api: &mut dyn Seg1018Api, actor: &mut TokenActor, slots: &mut [SlotTarget; 4], kind: u16) {
    if kind == 3 {
        token_show_1c8c(api, actor, slots);
    }
}

/// `FUN_1018_27c0` — the slot-text hide body (main16_raw.c:7929-7951; asm
/// 1018:0x27c0-0x2856). Note: the +0x14 read is on THIS arg's record (not
/// the compositor table).
///
/// Body 1:1: `1d80(actor, [bp+0xa])` (asm 0x27d1-0x27df); kind =
/// actor[0x14] (asm 0x27e2-0x27e9):
///   * 1 → `1a68(actor+0x48, 0)` + `0a43(0x44, 0x46)` (asm 0x27f5-0x2814);
///   * 2 → `1a68(actor+0x48, 1)` + `0ab9(0x44, 0x46)` (asm 0x281b-0x283a);
///   * else → return, NO 1eb6 (asm 0x27f3/0x2851);
/// then `1eb6(actor)` (asm 0x2842-0x2849).
pub fn slot_text_hide_27c0(api: &mut dyn Seg1018Api, actor: &mut TokenActor, slots: &mut [SlotTarget; 4], w: u16) {
    api.fn_1d80(actor.base, w);
    match actor.slot_kind {
        1 => {
            api.menu_mode_1a68(menu_container(actor), 0);
            api.fn_0a43(actor.menu_popup.0, actor.menu_popup.1);
        }
        2 => {
            api.menu_mode_1a68(menu_container(actor), 1);
            api.fn_0ab9(actor.menu_popup.0, actor.menu_popup.1);
        }
        _ => return, // asm 0x27f3 jmp 0x2851 (no 1eb6)
    }
    token_hide_1eb6(api, actor, slots);
}

/// `FUN_1018_2857` — the exit art helper (main16_raw.c:7956-7980; asm
/// 1018:0x2857-0x28b8).
///
/// Body 1:1: compositor word14 == 1 → return, nothing (asm 0x2868-0x2877).
/// Else vt+0x368(ca, cc, 1) (asm 0x2879-0x2891) + `0edc(actor,
/// 0cad(4f50))` (asm 0x2894-0x28ad).
pub fn token_exit_art_2857(api: &mut dyn Seg1018Api, actor: &mut TokenActor) {
    if api.compositor_word_14() == 1 {
        return; // asm 0x2877 jmp 0x28b5
    }
    api.api_art_mode_368(actor.art_mode2.0, actor.art_mode2.1, 1);
    let g = api.global_actor_4f50();
    let (ax, dx) = api.cad_0cad(g);
    art_id_select_0edc(api, actor, Far { off: ax, seg: dx });
}

/// `FUN_1018_28b9` — the enter art helper (main16_raw.c:7985-8010; asm
/// 1018:0x28b9-0x2907).
///
/// Body 1:1: vt+0x368(ca, cc, 0) (asm 0x28ca-0x28e2) + `0edc(actor,
/// 0cad(4f50))` (asm 0x28e5-0x28fe). No word14 arm.
pub fn token_enter_art_28b9(api: &mut dyn Seg1018Api, actor: &mut TokenActor) {
    api.api_art_mode_368(actor.art_mode2.0, actor.art_mode2.1, 0);
    let g = api.global_actor_4f50();
    let (ax, dx) = api.cad_0cad(g);
    art_id_select_0edc(api, actor, Far { off: ax, seg: dx });
}

// ── The unemitted wrappers (raw asm only — census-only in the decomp) ──

/// Unemitted `1018:0x1274-0x130c` — the menu-commit handler (the
/// compositor rows call it with 0f2b's 5-word frame: far actor @bp+6,
/// far event @bp+0xa, word @bp+0xe). Returns ax = 0 (asm 0x1307).
///
/// Body 1:1 (all stubs NE-reloc-resolved, seg-8 block):
///   * `0ded(actor, thing.disp(8), word)` (asm 0x1285-0x12a3: word,
///     thing seg/off+8, actor, cs; `call 0xded`; `add sp,0xa`);
///   * `(ax,dx) = 0cad(thing)` (asm 0x12a4-0x12b4); `(dx,ax) !=
///     (event.seg,event.off)` → return 0 WITHOUT the tail (asm
///     0x12b7/0x12bc `jne 0x1307`);
///   * `1c36(actor+0x48, event[0x15])` (asm 0x12c1-0x12d9, reloc
///     0x12d3 → 10d0:1c36);
///   * `0d71(menu_popup.0, .1, event[0x21], event[0x23], POPUP_RECT)`
///     (asm 0x12da-0x1305: five o32 dwords 0,0,0,-1,0 then 0x23/0x21
///     then +0x46/+0x44; reloc 0x1300 → 0x1000:0x0d71;
///     `add sp,0x1c`).
pub fn menu_commit_1274(
    api: &mut dyn Seg1018Api,
    actor: &mut TokenActor,
    event: Far,
    word: u16,
) -> u16 {
    api.relay_0ded(actor.base, actor.thing.disp(8), word); // asm 0x1285-0x12a3
    let (ax, dx) = api.cad_0cad(actor.thing); // asm 0x12a4-0x12b4
    if ax != event.off || dx != event.seg {
        return 0; // asm 0x12b7/0x12bc → 0x1307
    }
    // asm 0x12c1-0x12d9: event[0x15] pushed first, then the +0x48 far.
    let w15 = api.far_word_at(event, 0x15);
    api.menu_open_1c36(actor.base.disp(MENU_CONTAINER), w15);
    // asm 0x12da-0x1305: event[0x23] pushed before event[0x21]; callee
    // view (bp+6=21, bp+8=23) — same shape as the 0f2b head apply.
    let w23 = api.far_word_at(event, 0x23);
    let w21 = api.far_word_at(event, 0x21);
    api.popup_apply_0d71(
        actor.menu_popup.0,
        actor.menu_popup.1,
        w21,
        w23,
        POPUP_RECT,
    );
    0 // asm 0x1307
}

/// Unemitted `1018:0x166e-0x16b1` — the configure relay. Returns
/// 1427's ax (asm 0x16a5-0x16ab passthrough).
///
/// Body 1:1: `(ax,dx) = 0cad(thing)` (asm 0x1683-0x1693, reloc
/// 0x168f → 1138:0cad); then `1427(actor, resolved, index)` (asm
/// 0x1696-0x16a2: `push cs; call 0x1427`; `add sp,0xa`; the [bp+0xc]
/// word is 1427's index arg).
pub fn configure_relay_166e(
    api: &mut dyn Seg1018Api,
    actor: &mut TokenActor,
    slots: &mut [SlotTarget; 4],
    index: u16,
) -> u16 {
    let (ax, dx) = api.cad_0cad(actor.thing); // asm 0x1683-0x1693
    configure_slots_1427(api, actor, slots, Far { off: ax, seg: dx }, index) // asm 0x1696-0x16a2
}

/// Unemitted `1018:0x177a-0x17bb` — the unconditional 0f2b relay (the
/// maint header's "fn 0x177a" — call site 0x17ad). Returns the
/// accumulated 0f2b ax (as [`enter_exit_listed_187e`]).
///
/// Body 1:1: `0f2b(actor, 0cad(thing), index)` with NO gate (asm
/// 0x178e-0x17b0: index, thing resolve (reloc 0x179d → 1138:0cad),
/// actor, cs; `add sp,0xa`; `si += ax`; return si).
pub fn enter_exit_177a(api: &mut dyn Seg1018Api, actor: &TokenActor, index: u16) -> u16 {
    let mut si: u16 = 0; // asm 0x178c
    let (ax, dx) = api.cad_0cad(actor.thing); // asm 0x1791-0x17a1
    let relayed = api.relay_0f2b(actor.base, Far { off: ax, seg: dx }, index); // asm 0x17a4-0x17b0
    si.wrapping_add(relayed) // asm 0x17b3-0x17b5
}

/// Unemitted `1018:0x187e-0x190a` — the listed-event 0f2b relay.
/// Returns the accumulated 0f2b ax (always 0 — [`crate::maint::`]
/// `token_enter_exit_0f2b` ends `xor ax,ax` — but 1:1 the si sum).
///
/// Body 1:1: `(ax,dx) = 0cad(thing)` (asm 0x1893-0x18a3); gate
/// `0b5b(sel, ax, dx) != -1` (asm 0x18ac-0x18cd, reloc 0x18b9 →
/// 1020:0b5b, `cmp eax,-1`); on hit: RE-resolve (asm 0x18da-0x18ed)
/// and `0f2b(actor, resolved, index)` (asm 0x18f0-0x18fc, `si += ax`).
pub fn enter_exit_listed_187e(
    api: &mut dyn Seg1018Api,
    actor: &TokenActor,
    sel: Far,
    index: u16,
) -> u16 {
    let mut si: u16 = 0; // asm 0x1891
    let (ax, dx) = api.cad_0cad(actor.thing); // asm 0x1893-0x18a3
    let hit = api.lookup_0b5b(sel, ax, dx); // asm 0x18ac-0x18c6
    if hit != 0xffff {
        // asm 0x18c9 `je 0x18d4` skips the relay on the -1 miss
        let (ax, dx) = api.cad_0cad(actor.thing); // asm 0x18da-0x18ed
        let relayed =
            api.relay_0f2b(actor.base, Far { off: ax, seg: dx }, index); // asm 0x18f0-0x18fc
        si = si.wrapping_add(relayed); // asm 0x18ff
    }
    si // asm 0x1901
}

/// Unemitted `1018:0x190b-0x1969` — the equal-event 0f2b relay.
/// Returns the accumulated 0f2b ax (as [`enter_exit_listed_187e`]).
///
/// Body 1:1: `(ax,dx) = 0cad(thing)` (asm 0x191f-0x192f); `(dx,ax) ==
/// (event.seg,event.off)` else plain return (asm 0x1932/0x193a); on
/// hit: RE-resolve (asm 0x193f-0x194f) and `0f2b(actor, resolved,
/// index)` (asm 0x1952-0x195e, `si += ax`).
pub fn enter_exit_equal_190b(
    api: &mut dyn Seg1018Api,
    actor: &TokenActor,
    event: Far,
    index: u16) -> u16 {
    let mut si: u16 = 0; // asm 0x191d
    let (ax, dx) = api.cad_0cad(actor.thing); // asm 0x191f-0x192f
    if ax == event.off && dx == event.seg {
        // asm 0x1932 cmp dx,[bp+0xc] / 0x193a cmp ax,[bp+0xa]
        let (ax, dx) = api.cad_0cad(actor.thing); // asm 0x193f-0x194f
        let relayed =
            api.relay_0f2b(actor.base, Far { off: ax, seg: dx }, index); // asm 0x1952-0x195e
        si = si.wrapping_add(relayed); // asm 0x1961
    }
    si // asm 0x1963
}

/// Unemitted `1018:0x196a-0x1a00` — the show/hide latch dispatcher.
/// Returns ax = 0 (asm 0x19fb). `mode` is the [bp+0xa] BYTE (asm
/// 0x197b `cmp byte [bp+0xa],0`).
///
/// Body 1:1 (all four callees are intra-segment `push cs; call` — the
/// actor byte reads are direct struct touches, no api hops):
///   * mode != 0 (show): +0xfa == 0 → `1cb1(actor, 1)` (asm
///     0x198c-0x1999, `add sp,6`) then +0xfb = 1 (asm 0x199f); +0xfa
///     set → nothing (asm 0x198a);
///   * mode == 0 (hide): +0xfe != 0 → `2259(actor)` (asm 0x19b2-0x19bd);
///     +0xff != 0 → `2150(actor)` (asm 0x19cb-0x19d6); +0xfb != 0 →
///     `1eb6(actor)` (asm 0x19ec-0x19ef) then +0xfb = 0 (asm 0x19f5).
pub fn show_hide_latch_196a(
    api: &mut dyn Seg1018Api,
    actor: &mut TokenActor,
    slots: &mut [SlotTarget; 4],
    mode: u16,
) -> u16 {
    if (mode & 0xff) != 0 {
        // asm 0x197b-0x197f
        if actor.image_gate == 0 {
            // asm 0x1984 cmp byte es:[bx+0xfa],0
            token_show_mode_1cb1(api, actor, slots, 1); // asm 0x198c-0x1999
            actor.menu_up_latch = 1; // asm 0x199f
        }
    } else {
        if actor.visible_latch != 0 {
            // asm 0x19aa cmp byte es:[bx+0xfe],0
            pose_op_dispatch_2259(api, actor); // asm 0x19b2-0x19bd
        }
        if actor.poll_latch != 0 {
            // asm 0x19c3 cmp byte es:[bx+0xff],0
            speech_poll_2150(api, actor); // asm 0x19cb-0x19d6
        }
        if actor.menu_up_latch != 0 {
            // asm 0x19dc cmp byte es:[bx+0xfb],0
            token_hide_1eb6(api, actor, slots); // asm 0x19e4-0x19ef
            actor.menu_up_latch = 0; // asm 0x19f5
        }
    }
    0 // asm 0x19fb
}

/// Unemitted `1018:0x1a01-0x1a28` — the thing resolve. The 0cad return
/// is left in ax:dx by the asm epilogue — the port returns it.
pub fn resolve_thing_1a01(api: &mut dyn Seg1018Api, actor: &TokenActor) -> (u16, u16) {
    api.cad_0cad(actor.thing) // asm 0x1a12-0x1a22 (reloc 0x1a1e → 1138:0cad)
}

/// Unemitted `1018:0x1a29-0x1a3f` — the return-0 stub (asm 0x1a3a
/// `mov al,0`). No observable effect beyond the skipped __stkchk.
pub fn zero_1a29() -> u16 {
    0 // asm 0x1a3a
}

/// Unemitted `1018:0x2104-0x212c` — the position-delta add. No return
/// contract (asm leaves ax = w12; no caller-visible ax law).
///
/// Body 1:1: `actor[0x10] += w10` (asm 0x211b `add word es:[bx+0x10]`);
/// `actor[0x12] += w12` (asm 0x2125) — 16-bit wrapping. Only external
/// effect is the skipped __stkchk (asm 0x2110), so no api parameter.
pub fn add_pos_2104(actor: &mut TokenActor, w10: u16, w12: u16) {
    actor.pos_delta.0 = actor.pos_delta.0.wrapping_add(w10); // asm 0x2118-0x211f
    actor.pos_delta.1 = actor.pos_delta.1.wrapping_add(w12); // asm 0x2122-0x2129
}

/// Unemitted `1018:0x212d-0x214f` — the 2150 thunk (`push cs; call
/// 0x2150` asm 0x2144-0x2146 with the `nop` at 0x2144; `add sp,4`).
pub fn speech_thunk_212d(api: &mut dyn Seg1018Api, actor: &mut TokenActor) {
    speech_poll_2150(api, actor)
}

/// Unemitted `1018:0x2236-0x2258` — the 2259 thunk (`push cs; call
/// 0x2259` asm 0x224e-0x224f with the `nop` at 0x224d; `add sp,4`).
pub fn dispatch_thunk_2236(api: &mut dyn Seg1018Api, actor: &mut TokenActor) {
    pose_op_dispatch_2259(api, actor)
}

/// The four unemitted 2502 thunks (`1018:0x2466/0x248d/0x24b4/0x24db`,
/// 39 bytes each): push kind 0..3 (asm 0x2477/0x249e/0x24c5/0x24ec),
/// push the DGROUP far var 0x4f38 (asm 0x2479-0x247f and repeats),
/// `push cs; call 0x2502` (asm 0x2483 and repeats; `add sp,6`). The far
/// is 2502's never-read first param ([`global_show_mode_2502`]).
pub fn global_show_2466(api: &mut dyn Seg1018Api) {
    let far = api.global_far_4f38(); // asm 0x2479-0x247f
    global_show_mode_2502(api, far, 0);
}
pub fn global_show_248d(api: &mut dyn Seg1018Api) {
    let far = api.global_far_4f38(); // asm 0x24a0-0x24a6
    global_show_mode_2502(api, far, 1);
}
pub fn global_show_24b4(api: &mut dyn Seg1018Api) {
    let far = api.global_far_4f38(); // asm 0x24c7-0x24cd
    global_show_mode_2502(api, far, 2);
}
pub fn global_show_24db(api: &mut dyn Seg1018Api) {
    let far = api.global_far_4f38(); // asm 0x24ee-0x24f4
    global_show_mode_2502(api, far, 3);
}

/// Unemitted `1018:0x2583-0x2659` — the focused-token caret (215 B).
/// Works entirely on dword `DAT_11c0_4f50` (the focused-token global);
/// the actor record is never touched.
///
/// Body 1:1 (all stubs NE-reloc-resolved, seg-8 block):
///   * `0cad(4f50)` — the AL gate: al != 0 → return (asm 0x2596-0x25b1;
///     reloc 0x259f → 1138:0cad; `or al,al; je` continues the body).
///     NOTE the PROGRESS-row gloss "1158:2a1c(4f50) gate" was wrong —
///     no 2a1c reloc exists in this body; the gate is this 0cad AL.
///   * `0cad(4f50)` again → the resolved far (dx:ax → [bp-4:bp-6]) (asm
///     0x25b2-0x25c7, reloc 0x25bb); `(0,0)` → return (asm 0x25c8).
///   * `resolved[0x17] == 0` → return (asm 0x25d1-0x25e4; the word14
///     read law — [`EVENT_KIND`] — on the arg's far target).
///   * `si = 11df(resolved)` (asm 0x25e6-0x25f4, reloc 0x25ed);
///     `kind = compositor_word_14()` (asm 0x25f6-0x25fe, `les
///     bx,[0x4f4c]` — the maint law).
///   * `mode = si == 1 ? 2 : 1` (asm 0x260a-0x2617 / 0x262a-0x2637).
///   * kind 2 → `2dee(4f50, mode)` (asm 0x2617-0x2626, reloc 0x2621 →
///     1148:2dee; 6 bytes cleaned); kind 1 → `057f(4f50, resolved,
///     mode)` (asm 0x2637-0x264c, reloc 0x2647 → 1150:057f; 0xa bytes
///     cleaned); other kinds → nothing (asm 0x2608/0x2650). The
///     PROGRESS-row mapping ("kind1 → 2dee / kind2 → 057f") is
///     inverted vs the relocs — the asm above is the law.
///
/// No return contract (the kind arms leave ax = mode, the gate exits
/// leave the tested words — no caller-visible ax law), so the port is
/// void, [`add_pos_2104`] precedent.
pub fn focused_token_caret_2583(api: &mut dyn Seg1018Api) {
    // asm 0x2583-0x2593: skipped __stkchk (ax = 4); asm 0x2595 push si /
    // 0x25aa pop si — saved and never used, no Rust counterpart.
    let g = api.global_actor_4f50();
    // asm 0x2596-0x25a8: the AL gate — nonzero returns.
    if api.cad_0cad(g).0 & 0xff != 0 {
        return; // asm 0x25aa-0x25b1 epilogue
    }
    // asm 0x25b2-0x25d0: re-resolve; (0,0) → return.
    let ret = api.cad_0cad(g);
    let resolved = Far { off: ret.0, seg: ret.1 };
    if resolved.off == 0 && resolved.seg == 0 {
        return; // asm 0x25cd je 0x2652
    }
    // asm 0x25d1-0x25e4: resolved[0x17] == 0 → return.
    if api.far_word_at(resolved, EVENT_KIND) == 0 {
        return; // asm 0x25e4 jne 0x2652
    }
    // asm 0x25e6-0x25fe: the kind index, then the compositor kind.
    let index = api.fn_11df(resolved);
    let kind = api.compositor_word_14();
    let mode: u16 = if index == 1 { 2 } else { 1 };
    match kind {
        2 => api.fn_2dee(g, mode),           // asm 0x260a-0x2628
        1 => api.fn_057f(g, resolved, mode), // asm 0x262a-0x264e
        _ => {}                              // asm 0x2608/0x2650 → exit
    }
}

/// Seg-1018 selector (the 269c EH descriptor lives here).
pub const SEG_1018: u16 = 0x1018;

/// Unemitted `1018:0x269c-0x278f` (244 B) — the help-topic movie-install
/// handler. The 0x269c-0x2907 band's last unemitted body; the rest is
/// emitted+ported (2790/27c0/2857/28b9), 0x265a-0x269b is the scope/
/// name-pointer data band.
///
/// Caller shape (the reach — the prior "0x294a table" gloss, pinned to
/// the relocs): registered as a far CALLBACK, never called by a direct
/// fixup. The registration lives in the still-unported 1018:0x0984-0x09a0
/// block: `push 0x269c` (reloc 0x0988 OFF16, t1=4 → entry 8 = cite 1018)
/// + `push seg` (reloc 0x0985 BASE, same target) + `push 0x39f/0x3a0/
/// 0x3a1` (help-topic ids — the s_…_doesn_t_work topic family, 0x12
/// stride) + one dword arg, into `les bx,[0x4f0c]; lcall es:[bx+0x360]`
/// (the host engine object captured by `_SCRIPTMAIN`), `add sp,0xe` —
/// cdecl: the DISPATCHER cleans, the handler reads NO stack args ([bp+6…]
/// never read; frame = far/no-arg callback). Zero xrefs of every other
/// channel: no t1=8/t2=0x269c record in any segment of MAIN16+HH16, no
/// near jcc/call/jmp in entry 8, no fallthrough (the 0x265a band is
/// data), not in the 3-ordinal export table.
///
/// Body 1:1 (all stubs NE-reloc-resolved, seg-8 block):
///   * stack check 0x26 (asm 0x26a6-0x26ab → 1000:4106 — the allocate-
///     and-relocate-return-address helper, no local writer).
///   * EH install (asm 0x26ae-0x26b9 → 11b0:0000, descriptor
///     1018:0x2676): block at [bp-0x28] (descriptor+4 = 0xffd8), block+0
///     ← DGROUP:0x14 (the context-chain head), [0x14] ← &block,
///     block+0xc ← 0 = the context index the body drives with
///     0xe/6/0x1e/0x16 (asm 0x26ef/0x270c/0x2759/0x2772). BOTH exits'
///     `mov ax,[bp-0x28]; mov ss:[0x14],ax` (asm 0x26cd-0x26d3 /
///     0x2782-0x2788) is the chain UNLINK — the prior row's "returns
///     [bp-0x28]" gloss was the misread; there is no return value. The
///     `sub/add dword ss:[0x10]` (asm 0x2705/0x2753) = the live-object
///     tally (block+0x1a/0x1c save/restore it in the init).
///   * `obj = alloc(0x26)` (asm 0x26db-0x26e2 → 1000:402a); null → skip
///     the ctor (asm 0x26ed je 0x2713) but STILL store + install.
///   * obj ok → try 0xe, `movie_ctor_1070_10f6(obj, 0xca)` (asm
///     0x26ef-0x2702, reloc 0x26fe; decomp :12377), tally −3 (asm
///     0x2705), try 6.
///   * `[0x4f58] = obj` (asm 0x2713-0x271d word pair), `set_movie_
///     1030_035c(obj)` (asm 0x2720-0x272d, reloc 0x2729), reload
///     `cur = [0x4f58]` (asm 0x2730-0x2737).
///   * cur != 0 → try 0x1e, `trace_11b0_030b(0, cur)` → tally += ax
///     (asm 0x273f-0x2756), vtable slot 0 (cur, <index>, 3) (asm
///     0x275e-0x276f), try 0x16.
///   * `[0x4f58] = 0` (asm 0x2779-0x2781), unlink, `retf`.
///
/// The index word ([bp-8], block+0x20 — ABOVE the init's +0..+0x1c
/// stores) is the never-bound catch variable: written by no reachable
/// path in evidence. Identical residue in the EMITTED twin
/// `FUN_1098_0716` (same skeleton byte-for-byte — malloc 0x26, ctor,
/// [0x4f58] stash, 1030:035c, trace, vtbl0(.,.,3), tally deltas, unlink;
/// asm 0x079f/0x07be read [bp-8] there too) — the landed 0716-family
/// law drops it at the modeled call shape.
pub fn movie_install_269c(api: &mut dyn Seg1018Api) {
    api.stack_check_1000_4106(0x26); // asm 0x26a6-0x26ab
    api.try_install_11b0_0000(SEG_1018, 0x2676); // asm 0x26ae-0x26b9
    let obj = api.alloc_1000_402a(0x26); // asm 0x26db-0x26e2
    if obj != Far::NULL {
        // asm 0x26eb-0x2711: the try-protected ctor arm.
        api.movie_ctor_1070_10f6(obj, 0xca); // asm 0x26f4-0x2702
        api.tally_add(-3); // asm 0x2705
    }
    let slot = Far { off: 0x4f58, seg: DGROUP_SEG };
    api.put_dword(slot, (obj.off as u32) | ((obj.seg as u32) << 16)); // asm 0x2713-0x271d
    let _ = api.set_movie_1030_035c(obj); // asm 0x2720-0x272d
    let raw = api.get_dword(slot); // asm 0x2730-0x2737
    let cur = Far { off: raw as u16, seg: (raw >> 16) as u16 };
    if cur != Far::NULL {
        // asm 0x2738-0x2777: the try-protected notify arm.
        let n = api.trace_11b0_030b(0, cur); // asm 0x273f-0x274f
        api.tally_add(n as i32); // asm 0x274f-0x2758
        api.vcall_w3_slot0(cur); // asm 0x275e-0x276f
    }
    api.put_dword(slot, 0); // asm 0x2779-0x2781
    // asm 0x2782-0x278f: the EH unlink + retf (no return value).
}

/// Unemitted `1018:0x1a40-0x1b19` — the popup teardown (218 B). Frame:
/// far actor @bp+6.
///
/// Body 1:1 (all stubs NE-reloc-resolved, seg-8 block):
///   * `1968(actor+0x48)` + `1ae2(actor+0x48)` (asm 0x1a51-0x1a72,
///     relocs 0x1a5c/0x1a6e) — create+commit the pose-menu container;
///   * three `0d71` wells on the +0x3c/+0x3e, +0x40/+0x42, +0x44/+0x46
///     pairs with the 6× o32-push shape (0,0,0,-1,0,0) — callee view
///     (pair.0, pair.1, 0, 0, [`POPUP_RECT`]) (asm 0x1a75-0x1ae1,
///     relocs 0x1a93/0x1ab8/0x1add → 1008:0d71; `add sp,0x1c` each) —
///     the maint [`crate::maint::POPUP_RECT`] law at three new sites;
///   * `1968(actor+0x73)` + `1ae2(actor+0x73)` (asm 0x1ae4-0x1b05,
///     relocs 0x1aef/0x1b01);
///   * `1178:1d4a(actor)` — decomp-pinned pure store
///     `*(far*)(actor+8) = 0` (main16_raw.c:33543-33553; asm 0x1b08-
///     0x1b13, reloc 0x1b0f; the decomp's only other instruction is the
///     skipped `__stkchk`), so the port clears [`TokenActor::thing`]
///     directly — the [`add_pos_2104`] no-api law for pure stores.
pub fn popup_teardown_1a40(api: &mut dyn Seg1018Api, actor: &mut TokenActor) {
    // asm 0x1a4a-0x1a50: skipped __stkchk (ax = 0).
    let pose_menu = menu_container(actor);
    api.menu_create_1968(pose_menu); // asm 0x1a51-0x1a60
    api.menu_commit_1ae2(pose_menu); // asm 0x1a63-0x1a72
    // asm 0x1a75-0x1ae1: the three clear wells. The six o32 pushes are
    // callee words w3/w4 = 0 plus POPUP_RECT (0, -1, 0, 0, 0) — the
    // maint `popup_apply_0d71` shape at 0x1c bytes cleaned.
    api.popup_apply_0d71(actor.popup1.0, actor.popup1.1, 0, 0, POPUP_RECT);
    api.popup_apply_0d71(actor.popup2.0, actor.popup2.1, 0, 0, POPUP_RECT);
    api.popup_apply_0d71(actor.menu_popup.0, actor.menu_popup.1, 0, 0, POPUP_RECT);
    let thing_menu = menu_mode_base(actor);
    api.menu_create_1968(thing_menu); // asm 0x1ae4-0x1af3
    api.menu_commit_1ae2(thing_menu); // asm 0x1af6-0x1b05
    // asm 0x1b08-0x1b13: FUN_1178_1d4a — *(far*)(actor+8) = 0.
    actor.thing = Far::default();
}

/// Unemitted `1018:0x1b1a-0x1c8b` — the popup rebuild (370 B). Frame:
/// far actor @bp+6, far event @bp+0xa. The wave-24 "stubs unresolved"
/// note is resolved: every lcall is reloc+decomp-pinned. Returns the
/// 0f2b relay's ax (asm 0x1c82 — the epilogue follows without an ax
/// write; the 0f2b contract pins it at 0).
///
/// Body 1:1:
///   * `0cad(event)` → resolved [bp-8:bp-0xa] (asm 0x1b2c-0x1b3f,
///     reloc 0x1b33 → 1138:0cad);
///   * `1178:1d29(actor, event)` — decomp-pinned pure store
///     `*(far*)(actor+8) = event` (main16_raw.c:33531-33541; asm
///     0x1b40-0x1b53, reloc 0x1b4d → 1178:1d29) → the port stores
///     [`TokenActor::thing`] directly (the [`add_pos_2104`] law);
///   * `actor[0xfa] == 0` → the art clear: `api+0x34` SetImage with the
///     +0x27 record's own words and id `actor[0x36]` (asm 0x1b5f-0x1b94:
///     base = actor+0x27, pushes [bx+0xa]/[bx+8]/[bp-0xc], `les
///     bx,[0x4f0c]; lcall es:[bx+0x34]`), then record byte +0xe = 0
///     (asm 0x1b94; the maint api_set_image_34 law) — the port touches
///     [`TokenActor::token_image`] directly;
///   * `1968(event+8)` header + `1968(actor+0x48)` (asm 0x1b99-0x1bb7,
///     reloc 0x1bb3 → 10d0:1968): the container far is event+8 (asm
///     0x1b99-0x1ba7 [bp-0x12:bp-0x14]);
///   * loop `i = 0..*(dword*)(event+0xc)`: `0f0e(event+8, i)` then
///     `18b2(actor+0x48, elem+0x19)` (asm 0x1bba-0x1c10, relocs
///     0x1bd7 → 10b8:0f0e / 0x1bf9 → 10d0:18b2; count at header+4 =
///     event+0xc, unsigned `ja` — the 0ded loop law);
///   * `resolved != 0` → `0cad(event)` again, then
///     `1c36(actor+0x48, resolved2[0x15])` (asm 0x1c12-0x1c45, relocs
///     0x1c20 → 1138:0cad / 0x1c3f → 10d0:1c36);
///   * `1ae2(actor+0x48)` (asm 0x1c46-0x1c56, reloc 0x1c51);
///   * `23d0(actor)` — intra-segment `push cs; call` (asm 0x1c5e-0x1c65)
///     → the real Rust call [`pose_menu_setup_23d0`];
///   * `0cad(event)` a third time — 6 bytes pushed: the far plus a word
///     0 (asm 0x1c66 `push 0`) whose cleanup is DEFERRED into the next
///     call's `add sp,0xa` (asm 0x1c73 cleans 4, 0x1c82 cleans 8 + the
///     carried 2) — the word is 0f2b's third frame slot;
///   * `0f2b(actor, resolved3, 0)` — intra-segment `push cs; call` (asm
///     0x1c7e-0x1c82) → [`Seg1018Api::relay_0f2b`] with index 0.
pub fn popup_rebuild_1b1a(
    api: &mut dyn Seg1018Api,
    actor: &mut TokenActor,
    event: Far,
) -> u16 {
    // asm 0x1b24-0x1b2b: skipped __stkchk (ax = 0x1e).
    let resolved = {
        let r = api.cad_0cad(event); // asm 0x1b2c-0x1b37
        Far { off: r.0, seg: r.1 }
    };
    // asm 0x1b40-0x1b53: FUN_1178_1d29 — *(far*)(actor+8) = event.
    actor.thing = event;
    // asm 0x1b54-0x1b98: the +0xfa art clear.
    if actor.image_gate == 0 {
        // asm 0x1b5f-0x1b66: id = actor[0x36]; 0x1b7b-0x1b8d: the api
        // +0x34 SetImage with the +0x27 record's own words; 0x1b94:
        // record byte +0xe = 0.
        api.api_set_image_34(actor.token_image.w8, actor.token_image.wa, actor.art_id);
        actor.token_image.done = 0;
    }
    // asm 0x1b99-0x1bb7: the list header far = event+8; 1968(actor+0x48).
    let list = Far { off: event.off.wrapping_add(8), seg: event.seg };
    api.menu_create_1968(menu_container(actor));
    // asm 0x1bba-0x1c10: while i < *(dword*)(header+4) — unsigned.
    let mut i: u32 = 0;
    while i < api.far_dword_at(list, 4) {
        // asm 0x1bc4-0x1bda: 0f0e(event+8, i); 0x1be4-0x1bfd: label =
        // elem+0x19 (offset-only add), 18b2(actor+0x48, label).
        let (elem, _w8, _wa) = api.entry_record_f0e(list, i);
        api.menu_append_18b2(
            menu_container(actor),
            Far { off: elem.off.wrapping_add(0x19), seg: elem.seg },
        );
        i += 1; // asm 0x1c00
    }
    // asm 0x1c12-0x1c45: resolved != 0 → re-resolve + 1c36 flag arm.
    if resolved.off != 0 || resolved.seg != 0 {
        let r = api.cad_0cad(event); // asm 0x1c19-0x1c24
        let flag = api.far_word_at(Far { off: r.0, seg: r.1 }, 0x15); // asm 0x1c2d-0x1c30
        api.menu_open_1c36(menu_container(actor), flag);
    }
    api.menu_commit_1ae2(menu_container(actor)); // asm 0x1c46-0x1c56
    pose_menu_setup_23d0(api, actor); // asm 0x1c5e-0x1c65 push cs; call 0x23d0
    // asm 0x1c66-0x1c82: the third resolve (word-0 residue healed at
    // 0x1c82), then the 0f2b relay.
    let r = api.cad_0cad(event);
    let resolved3 = Far { off: r.0, seg: r.1 };
    api.relay_0f2b(actor.base, resolved3, 0) // asm 0x1c76-0x1c82
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::maint::MaintApi;
    use std::collections::BTreeMap;

    type Key = (u16, u16);

    fn key(base: Far, off: u16) -> Key {
        (base.seg, base.off.wrapping_add(off))
    }

    /// The exact external effect of each ported call, recorded verbatim.
    #[derive(Clone, Copy, Debug, PartialEq, Eq)]
    enum Call {
        Vis2a1c(Far),
        Strlen0f52(Far),
        Upper3212(u16),
        Cmp0ef4(Far, u32),
        Free3f8a(Far),
        Msg1963(Far),
        Cad0cad(Far),
        Cad0cadW(Far, u16),
        F045b(Far, Far),
        F04ed(Far, Far),
        F2b64(Far, u16),
        F2dee(Far, u16),
        F057f(Far, Far, u16),
        F24cb(Far, u16),
        F1d80(Far, u16),
        A43(u16, u16),
        Ab9(u16, u16),
        Sel07a4(Far),
        F1176(Far),
        F11df(Far),
        F11fb(Far),
        F0784(Far, u16),
        F1e42(Far),
        F1595(Far),
        F12da(Far),
        F1c99(Far, Far),
        C1c3f,
        C1c73(u16),
        Sp18f9 { rec: Far, payload: u32, flag: u16 },
        Sp22ee { rec: Far, payload: u32, flag: u16 },
        F0ec1(Far, Far),
        Api360 { d: u32, h: u16, h1: u16, h2: u16, w5: u16, w6: u16 },
        Api36c { w1: u16, w2: u16, mode: u16 },
        G4f50,
        G2c8c,
        ByteAt(Far, u16),
        SetByte(Far, u16, u8),
        WordAt(Far, u16),
        DwordAt(Far, u16),
        // unemitted-wrapper callees
        Relay0f2b { actor: Far, event: Far, index: u16 },
        Relay0ded { actor: Far, roster: Far, word: u16 },
        Lookup0b5b { header: Far, off: u16, seg: u16 },
        G4f38,
        Menu1c36(Far, u16),
        // maint-trait callees
        Vt368 { a: u16, b: u16, mode: u16 },
        SetImage34 { w8: u16, wa: u16, id: u16 },
        Poll364 { b6: u16, b8: u16 },
        Comp14,
        Menu1a68(Far, u16),
        Menu1968(Far),
        Append18b2(Far, Far),
        Commit1ae2(Far),
        EntryF0e { roster: Far, index: u32 },
        Popup0d71 { w: [u16; 4], rect: [u32; 5] },
        // 269c movie-install callees
        Alloc402a(u16),
        Ctor10f6(Far, u16),
        Set035c(Far),
        Trace030b(u32, Far),
        Vslot0(Far),
        Tally(i32),
    }

    struct Rec {
        calls: Vec<Call>,
        vis: u8,
        kind14: u16,
        g4f50: Far,
        g2c8c: Far,
        mem: BTreeMap<Key, u8>,
        ret1176: (u16, u16),
        ret11df: u16,
        ret11fb: u16,
        ret0784: (u16, u16),
        ret07a4: (u16, u16),
        ret1e42: (u16, u16),
        ret1595: (u16, u16),
        ret12da: u16,
        ret0cad: (u16, u16),
        ret18f9: (u16, u16),
        ret22ee: (u16, u16),
        ret360: (u16, u16),
        ret0ef4: u16,
        count1c3f: u16,
        ret0b5b: u16,
        g4f38: Far,
        recs_1c73: Vec<(u16, u16)>,
        cfg4f28: [(u16, u16); 4],
        cfg4f18: [u32; 4],
        records_f0e: Vec<(Far, u16, u16)>,
        // 269c rig state
        alloc_fail: bool,
        next_alloc: u16,
        tally: i32,
        ret035c: (u16, u16),
        ret030b: u16,
    }

    impl Default for Rec {
        fn default() -> Self {
            Rec {
                calls: Vec::new(),
                vis: 0,
                kind14: 0,
                g4f50: Far::default(),
                g2c8c: Far::default(),
                mem: BTreeMap::new(),
                ret1176: (0x0040, 0x1058),
                ret11df: 0,
                ret11fb: 0,
                ret0784: (0x0050, 0x1058),
                ret07a4: (0x0060, 0x1058),
                ret1e42: (0x0090, 0x1088),
                ret1595: (0x0300, 0x11c0),
                ret12da: 0x30,
                ret0cad: (0x0aa0, 0x1138),
                ret18f9: (0x11, 0x1170),
                ret22ee: (0x22, 0x1148),
                ret360: (0x77, 0x88),
                ret0ef4: 0,
                count1c3f: 0,
                ret0b5b: 0xffff,
                g4f38: Far { off: 0x0700, seg: 0x11c0 },
                recs_1c73: Vec::new(),
                cfg4f28: [(0xa0, 0xa1), (0xb0, 0xb1), (0xc0, 0xc1), (0xd0, 0xd1)],
                cfg4f18: [0x1111_1111, 0x2222_2222, 0x3333_3333, 0x4444_4444],
                records_f0e: vec![
                    (Far { off: 0x1000, seg: 0x1058 }, 0, 0),
                    (Far { off: 0x2000, seg: 0x1058 }, 0, 0),
                    (Far { off: 0x3000, seg: 0x1058 }, 0, 0),
                    (Far { off: 0x4000, seg: 0x1058 }, 0, 0),
                ],
                alloc_fail: false,
                next_alloc: 0x6000,
                tally: 0,
                ret035c: (0, 0),
                ret030b: 0,
            }
        }
    }

    impl Rec {
        fn poke_word(&mut self, base: Far, off: u16, v: u16) {
            self.mem.insert(key(base, off), v as u8);
            self.mem.insert(key(base, off.wrapping_add(1)), (v >> 8) as u8);
        }
        fn poke_dword(&mut self, base: Far, off: u16, v: u32) {
            for k in 0..4 {
                self.mem.insert(key(base, off.wrapping_add(k)), (v >> (k * 8)) as u8);
            }
        }
        fn poke_str(&mut self, s: Far, text: &str) {
            for (i, b) in text.bytes().enumerate() {
                self.mem.insert(key(s, i as u16), b);
            }
            self.mem.insert(key(s, text.len() as u16), 0);
        }
        fn count(&self, f: impl Fn(&Call) -> bool) -> usize {
            self.calls.iter().filter(|c| f(c)).count()
        }
        fn byte_at(&self, base: Far, off: u16) -> u8 {
            *self.mem.get(&key(base, off)).unwrap_or(&0)
        }
        fn s1595(&self) -> Far {
            Far { off: self.ret1595.0, seg: self.ret1595.1 }
        }
    }

    impl Seg1018Api for Rec {
        fn visibility_2a1c(&mut self, base: Far) -> u8 {
            self.calls.push(Call::Vis2a1c(base));
            self.vis
        }
        fn string_cmp_0ef4(&mut self, s: Far, other: u32) -> u16 {
            self.calls.push(Call::Cmp0ef4(s, other));
            self.ret0ef4
        }
        fn show_msg_1963(&mut self, label: Far) {
            self.calls.push(Call::Msg1963(label));
        }
        fn cad_0cad(&mut self, far: Far) -> (u16, u16) {
            self.calls.push(Call::Cad0cad(far));
            self.ret0cad
        }
        fn cad_0cad_word(&mut self, far: Far, word: u16) -> (u16, u16) {
            self.calls.push(Call::Cad0cadW(far, word));
            self.ret0cad
        }
        fn fn_045b(&mut self, actor: Far, far: Far) {
            self.calls.push(Call::F045b(actor, far));
        }
        fn fn_2dee(&mut self, far: Far, mode: u16) {
            self.calls.push(Call::F2dee(far, mode));
        }
        fn fn_057f(&mut self, far: Far, resolved: Far, mode: u16) {
            self.calls.push(Call::F057f(far, resolved, mode));
        }
        fn fn_04ed(&mut self, far: Far, far2: Far) {
            self.calls.push(Call::F04ed(far, far2));
        }
        fn fn_2b64(&mut self, far: Far, mode: u16) {
            self.calls.push(Call::F2b64(far, mode));
        }
        fn fn_24cb(&mut self, actor: Far, id: u16) {
            self.calls.push(Call::F24cb(actor, id));
        }
        fn fn_1d80(&mut self, actor: Far, word: u16) {
            self.calls.push(Call::F1d80(actor, word));
        }
        fn fn_0a43(&mut self, w1: u16, w2: u16) {
            self.calls.push(Call::A43(w1, w2));
        }
        fn fn_0ab9(&mut self, w1: u16, w2: u16) {
            self.calls.push(Call::Ab9(w1, w2));
        }
        fn select_07a4(&mut self, far: Far) -> (u16, u16) {
            self.calls.push(Call::Sel07a4(far));
            self.ret07a4
        }
        fn fn_1176(&mut self, event: Far) -> (u16, u16) {
            self.calls.push(Call::F1176(event));
            self.ret1176
        }
        fn fn_11df(&mut self, event: Far) -> u16 {
            self.calls.push(Call::F11df(event));
            self.ret11df
        }
        fn fn_11fb(&mut self, event: Far) -> u16 {
            self.calls.push(Call::F11fb(event));
            self.ret11fb
        }
        fn fn_0784(&mut self, event: Far, index: u16) -> (u16, u16) {
            self.calls.push(Call::F0784(event, index));
            self.ret0784
        }
        fn fn_1e42(&mut self, far: Far) -> (u16, u16) {
            self.calls.push(Call::F1e42(far));
            self.ret1e42
        }
        fn fn_12da(&mut self, far: Far) -> u16 {
            self.calls.push(Call::F12da(far));
            self.ret12da
        }
        fn fn_1c99(&mut self, base: Far, far: Far) {
            self.calls.push(Call::F1c99(base, far));
        }
        fn entry_count_1c3f(&mut self) -> u16 {
            self.calls.push(Call::C1c3f);
            self.count1c3f
        }
        fn entry_at_1c73(&mut self, index: u16) -> (u16, u16) {
            self.calls.push(Call::C1c73(index));
            self.recs_1c73[(index - 1) as usize % self.recs_1c73.len().max(1)]
        }
        fn speech_18f9(&mut self, rec: Far, payload: u32, flag: u16) -> (u16, u16) {
            self.calls.push(Call::Sp18f9 { rec, payload, flag });
            self.ret18f9
        }
        fn speech_22ee(&mut self, rec: Far, payload: u32, flag: u16) -> (u16, u16) {
            self.calls.push(Call::Sp22ee { rec, payload, flag });
            self.ret22ee
        }
        fn fn_0ec1(&mut self, a: Far, b: Far) {
            self.calls.push(Call::F0ec1(a, b));
        }
        fn api_config_360(&mut self, d: u32, h: u16, h1: u16, h2: u16, w5: u16, w6: u16) -> (u16, u16) {
            self.calls.push(Call::Api360 { d, h, h1, h2, w5, w6 });
            self.ret360
        }
        fn api_word_mode_36c(&mut self, w1: u16, w2: u16, mode: u16) {
            self.calls.push(Call::Api36c { w1, w2, mode });
        }
        fn global_actor_4f50(&mut self) -> Far {
            self.calls.push(Call::G4f50);
            self.g4f50
        }
        fn speech_target_2c8c(&mut self) -> Far {
            self.calls.push(Call::G2c8c);
            self.g2c8c
        }
        fn cfg_words_4f28(&mut self, i: usize) -> (u16, u16) {
            self.cfg4f28[i]
        }
        fn cfg_dword_4f18(&mut self, i: usize) -> u32 {
            self.cfg4f18[i]
        }
        fn far_word_at(&mut self, base: Far, off: u16) -> u16 {
            self.calls.push(Call::WordAt(base, off));
            let lo = self.byte_at(base, off) as u16;
            let hi = self.byte_at(base, off.wrapping_add(1)) as u16;
            lo | (hi << 8)
        }
        fn far_dword_at(&mut self, base: Far, off: u16) -> u32 {
            self.calls.push(Call::DwordAt(base, off));
            let mut v = 0u32;
            for k in 0..4 {
                v |= (self.byte_at(base, off.wrapping_add(k)) as u32) << (k * 8);
            }
            v
        }
        fn relay_0f2b(&mut self, actor: Far, event: Far, index: u16) -> u16 {
            self.calls.push(Call::Relay0f2b { actor, event, index });
            0 // FUN_1018_0f2b returns ax = 0 (maint asm 0x1269)
        }
        fn relay_0ded(&mut self, actor: Far, roster: Far, word: u16) {
            self.calls.push(Call::Relay0ded { actor, roster, word });
        }
        fn lookup_0b5b(&mut self, header: Far, off: u16, seg: u16) -> u16 {
            self.calls.push(Call::Lookup0b5b { header, off, seg });
            self.ret0b5b
        }
        fn global_far_4f38(&mut self) -> Far {
            self.calls.push(Call::G4f38);
            self.g4f38
        }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            self.calls.push(Call::Alloc402a(bytes));
            if self.alloc_fail {
                return Far::NULL;
            }
            let b = Far { off: self.next_alloc, seg: 0x1c00 };
            self.next_alloc += bytes;
            b
        }
        fn movie_ctor_1070_10f6(&mut self, obj: Far, kind: u16) {
            self.calls.push(Call::Ctor10f6(obj, kind));
        }
        fn set_movie_1030_035c(&mut self, obj: Far) -> u16 {
            self.calls.push(Call::Set035c(obj));
            // The host install leaves its container id in the [0x4f58]
            // in-out slot (the body reloads it right after the call).
            let cur = Far { off: self.ret035c.0, seg: self.ret035c.1 };
            self.poke_dword(Far { off: 0x4f58, seg: DGROUP_SEG }, 0, (cur.off as u32) | ((cur.seg as u32) << 16));
            self.ret035c.0
        }
        fn trace_11b0_030b(&mut self, zero: u32, obj: Far) -> u16 {
            self.calls.push(Call::Trace030b(zero, obj));
            self.ret030b
        }
        fn vcall_w3_slot0(&mut self, this: Far) {
            self.calls.push(Call::Vslot0(this));
        }
        fn tally_add(&mut self, d: i32) {
            self.calls.push(Call::Tally(d));
            self.tally += d;
        }
        fn put_dword(&mut self, p: Far, v: u32) {
            self.poke_dword(p, 0, v);
        }
        fn get_dword(&self, p: Far) -> u32 {
            (0..4).fold(0u32, |acc, k| {
                acc | ((self.byte_at(p, k as u16) as u32) << (k * 8))
            })
        }
    }

    impl MaintApi for Rec {
        fn menu_open_1c36(&mut self, c: Far, f: u16) {
            self.calls.push(Call::Menu1c36(c, f));
        }
        fn popup_apply_0d71(&mut self, w1: u16, w2: u16, w3: u16, w4: u16, rect: [u32; 5]) {
            self.calls.push(Call::Popup0d71 { w: [w1, w2, w3, w4], rect });
        }
        fn api_art_mode_368(&mut self, a: u16, b: u16, mode: u16) {
            self.calls.push(Call::Vt368 { a, b, mode });
        }
        fn api_set_image_34(&mut self, w8: u16, wa: u16, id: u16) {
            self.calls.push(Call::SetImage34 { w8, wa, id });
        }
        fn api_poll_364(&mut self, b6: u16, b8: u16) {
            self.calls.push(Call::Poll364 { b6, b8 });
        }
        fn compositor_word_14(&mut self) -> u16 {
            self.calls.push(Call::Comp14);
            self.kind14
        }
        fn fn_28b9(&mut self, _: Far) {}
        fn fn_2857(&mut self, _: Far) {}
        fn menu_mode_1a68(&mut self, base: Far, mode: u16) {
            self.calls.push(Call::Menu1a68(base, mode));
        }
        fn fn_1427(&mut self, _: Far, _: Far, _: u16) {}
        fn sel_06bc(&mut self, _: Far, _: u16) -> (u16, u16) { (0, 0) }
        fn sel_06fc(&mut self, _: Far, _: u16) -> (u16, u16) { (0, 0) }
        fn sel_0740(&mut self, _: Far, _: u16) -> (u16, u16) { (0, 0) }
        fn fn_130d(&mut self, _: Far, _: Far) {}
        fn menu_create_1968(&mut self, c: Far) {
            self.calls.push(Call::Menu1968(c));
        }
        fn entry_record_f0e(&mut self, roster: Far, index: u32) -> (Far, u16, u16) {
            self.calls.push(Call::EntryF0e { roster, index });
            self.records_f0e[index as usize % self.records_f0e.len()]
        }
        fn menu_append_18b2(&mut self, c: Far, l: Far) {
            self.calls.push(Call::Append18b2(c, l));
        }
        fn menu_commit_1ae2(&mut self, c: Far) {
            self.calls.push(Call::Commit1ae2(c));
        }
        // the maint-side well callees (maint::popup1_caption_17bc /
        // popup2_caption_16b2 over dyn MaintApi, inherited by
        // Seg1018Api) — recorded through the same Call variants the
        // Seg1018Api impls used before the fold.
        fn fn_1595(&mut self, rec: Far) -> Far {
            self.calls.push(Call::F1595(rec));
            self.s1595()
        }
        fn strlen_0f52(&mut self, s: Far) -> u16 {
            self.calls.push(Call::Strlen0f52(s));
            let mut n = 0u16;
            while n < 0x1000 && self.byte_at(s, n) != 0 {
                n += 1;
            }
            n
        }
        fn upper_3212(&mut self, ch: u16) -> u8 {
            self.calls.push(Call::Upper3212(ch));
            let b = ch as u8;
            if b.is_ascii_lowercase() { b - 32 } else { b }
        }
        fn far_free_3f8a(&mut self, s: Far) {
            self.calls.push(Call::Free3f8a(s));
        }
        fn far_byte_at(&mut self, base: Far, off: u16) -> u8 {
            self.calls.push(Call::ByteAt(base, off));
            self.byte_at(base, off)
        }
        fn set_far_byte(&mut self, base: Far, off: u16, v: u8) {
            self.calls.push(Call::SetByte(base, off, v));
            self.mem.insert(key(base, off), v);
        }
    }

    fn actor() -> TokenActor {
        TokenActor {
            base: Far { off: 0x8000, seg: 0x1188 },
            pos_delta: (0x30, 0x40),
            thing: Far { off: 0x0100, seg: 0x1188 },
            slot_kind: 0,
            caption_record: SlotTarget { w8: 0x0aa8, wa: 0x1188, done: 1 },
            token_image: SlotTarget { w8: 0x0ab8, wa: 0x1188, done: 1 },
            art_id: 0x999,
            hint_pos: (0x11, 0x12),
            popup1: (0x14, 0x28),
            popup2: (0x3c, 0x50),
            menu_popup: (0x64, 0x78),
            payload_word: 0,
            slot_latches: [0, 2, 0, 0],
            poll_words: [(1, 2), (0, 0), (3, 4), (0, 0)],
            art_mode: (0x1234, 0x5678),
            art_mode2: (0x9a, 0x9b),
            entered_latch: 0,
            image_gate: 0,
            menu_up_latch: 0,
            slot_count: 9,
            visible_latch: 0,
            poll_latch: 0,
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

    fn set_images(r: &Rec) -> Vec<(u16, u16, u16)> {
        r.calls
            .iter()
            .filter_map(|c| match c {
                Call::SetImage34 { w8, wa, id } => Some((*w8, *wa, *id)),
                _ => None,
            })
            .collect()
    }

    // ── 0edc ──

    #[test]
    fn art_id_select_three_ways() {
        let ev = Far { off: 0x00c0, seg: 0x1138 };
        // enter: ev[0x17] == 0 → 0x386, no compositor read.
        let mut r = Rec::default();
        let mut a = actor();
        r.poke_word(ev, EVENT_KIND, 0);
        art_id_select_0edc(&mut r, &mut a, ev);
        assert_eq!(a.art_id, 0x386);
        assert_eq!(r.count(|c| matches!(c, Call::Comp14)), 0);

        // exit kind1 → 0x3aa; other kind → 0x387.
        for (kind, want) in [(1u16, 0x3aau16), (2, 0x387)] {
            let mut r = Rec::default();
            let mut a = actor();
            r.poke_word(ev, EVENT_KIND, 1);
            r.kind14 = kind;
            art_id_select_0edc(&mut r, &mut a, ev);
            assert_eq!(a.art_id, want);
        }
    }

    // ── 130d ──

    #[test]
    fn menu_select_relays_1c99() {
        let mut r = Rec::default();
        let a = Far { off: 0x8000, seg: 0x1188 };
        let s = Far { off: 0x0060, seg: 0x1188 };
        assert_eq!(menu_select_130d(&mut r, a, s), 0);
        assert_eq!(
            r.calls,
            vec![Call::F1c99(
                Far { off: 0x8073, seg: 0x1188 },
                Far { off: 0x006e, seg: 0x1188 }
            )]
        );
    }

    // ── 1340 ──

    #[test]
    fn image_sync_matches_sel_and_draws_when_open() {
        let mut r = Rec::default();
        let mut a = actor();
        let mut sl = slots();
        let sel = Far { off: 0x2000, seg: 0x1058 };
        assert_eq!(image_sync_1340(&mut r, &mut a, &mut sl, sel), 0);
        // head chain: 0cad(thing) then 07a4(ret).
        assert_eq!(r.calls[0], Call::Cad0cad(a.thing));
        assert_eq!(r.calls[1], Call::Sel07a4(Far { off: 0x0aa0, seg: 0x1138 }));
        // match at i == 1 → slot_count = 1.
        assert_eq!(a.slot_count, 1);
        // loop 2 (gate clear): id = selected + latch = [0, 3, 0, 0].
        assert_eq!(
            set_images(&r),
            vec![(0x10, 0x11, 0), (0x20, 0x21, 3), (0x30, 0x31, 0), (0x40, 0x41, 0)]
        );
        assert!(sl.iter().all(|s| s.done == 0));

        // gate set → head chain only, no draws.
        let mut r = Rec::default();
        let mut a = actor();
        a.image_gate = 1;
        image_sync_1340(&mut r, &mut a, &mut slots(), sel);
        assert_eq!(set_images(&r).len(), 0);
    }

    // ── 1427 ──

    #[test]
    fn configure_slots_mixed_range_and_tail() {
        let mut r = Rec::default();
        let mut a = actor();
        a.poll_words = [(0, 0); 4]; // no dispose
        let mut sl = slots();
        let ev = Far { off: 0x0210, seg: 0x1188 };
        r.ret11df = 5;
        r.ret11fb = 5; // delta 0
        let p = Far { off: r.ret1176.0, seg: r.ret1176.1 };
        r.poke_dword(p, 4, 2); // two in-range entries
        configure_slots_1427(&mut r, &mut a, &mut sl, ev, 7);

        // delta law + slot_count = 4.
        assert_eq!(a.slot_count, 4);
        // in-range config calls with handle 0x30 (ret12da), delta 0.
        assert_eq!(
            r.calls.iter().filter_map(|c| match c {
                Call::Api360 { d, h, h1, h2, w5, w6 } => Some((*d, *h, *h1, *h2, *w5, *w6)),
                _ => None,
            }).collect::<Vec<_>>(),
            vec![
                (0x1111_1111, 0x30, 0x31, 0x30, 0xa0, 0xa1),
                (0x2222_2222, 0x30, 0x31, 0x30, 0xb0, 0xb1),
            ]
        );
        // poll pairs stored from the config returns; out-of-range untouched.
        assert_eq!(a.poll_words[0], (0x77, 0x88));
        assert_eq!(a.poll_words[1], (0x77, 0x88));
        assert_eq!(a.poll_words[2], (0, 0));
        // latches: handle in-range, 1 out-of-range.
        assert_eq!(a.slot_latches, [0x30, 0x30, 1, 1]);
        // gate clear → SetImage (slot_count==4 → selected=0 everywhere).
        assert_eq!(
            set_images(&r)[..4],
            [(0x10, 0x11, 0x30), (0x20, 0x21, 0x30), (0x30, 0x31, 1), (0x40, 0x41, 1)]
        );
        // tail: 0784(event, index) then the 1340 relay with its sel.
        assert!(r.calls.contains(&Call::F0784(ev, 7)));
        assert!(r.calls.contains(&Call::Cad0cad(a.thing)));
    }

    #[test]
    fn configure_slots_gate_and_delta_and_dispose() {
        let mut r = Rec::default();
        let mut a = actor();
        a.image_gate = 1; // in-range SetImages suppressed; 36c mode 0 fires
        let mut sl = slots();
        let ev = Far { off: 0x0210, seg: 0x1188 };
        r.ret11df = 1;
        r.ret11fb = 2; // delta 0x32
        let p = Far { off: r.ret1176.0, seg: r.ret1176.1 };
        r.poke_dword(p, 4, 1); // one in-range entry
        r.ret12da = 0x10;
        configure_slots_1427(&mut r, &mut a, &mut sl, ev, 0);

        assert_eq!(a.slot_latches[0], 0x10 + 0x32);
        assert_eq!(a.slot_latches[1], 1);
        // gate set → vt+0x36c(pair, 0) for the stored config pair; the only
        // SetImages are the OUT-OF-RANGE ones (no gate check there, asm
        // 0x1601-0x1636).
        assert!(r.calls.contains(&Call::Api36c { w1: 0x77, w2: 0x88, mode: 0 }));
        assert_eq!(
            set_images(&r),
            vec![(0x20, 0x21, 1), (0x30, 0x31, 1), (0x40, 0x41, 1)]
        );
        // poll dispose fired before the range check (preset pair (1,2)).
        assert!(r.calls.contains(&Call::Poll364 { b6: 1, b8: 2 }));
    }

    // ── 17bc / 16b2 captions ──

    #[test]
    fn popup1_caption_capitalizes_after_spaces() {
        let mut r = Rec::default();
        let a = actor();
        let sel = Far { off: 0x0060, seg: 0x1188 };
        let s = r.s1595();
        r.poke_str(s, "hi there folks");
        assert_eq!(popup1_caption_17bc(&mut r, &a, sel), 0);
        // string resolve: 1595(sel+0xe).
        assert_eq!(r.calls[0], Call::F1595(Far { off: 0x006e, seg: 0x1188 }));
        // in-place capitalize: "Hi There Folks".
        let got: Vec<u8> = (0..14).map(|i| r.byte_at(s, i)).collect();
        assert_eq!(got, b"Hi There Folks");
        // popup with popup1 pair + POPUP_RECT, then draw.
        assert_eq!(
            r.calls.iter().filter_map(|c| match c {
                Call::Popup0d71 { w, rect } => Some((*w, *rect)),
                _ => None,
            }).collect::<Vec<_>>(),
            vec![([0x14, 0x28, s.off, s.seg], crate::maint::POPUP_RECT)]
        );
        assert!(r.calls.contains(&Call::Free3f8a(s)));
    }

    #[test]
    fn popup2_caption_resolves_through_1e42() {
        let mut r = Rec::default();
        let a = actor();
        let sel = Far { off: 0x0070, seg: 0x1188 };
        let s = r.s1595();
        r.poke_str(s, "ab cd");
        assert_eq!(popup2_caption_16b2(&mut r, &a, sel), 0);
        assert_eq!(r.calls[0], Call::F1e42(sel));
        assert_eq!(r.calls[1], Call::F1595(Far { off: 0x0090, seg: 0x1088 }));
        let got: Vec<u8> = (0..5).map(|i| r.byte_at(s, i)).collect();
        assert_eq!(got, b"Ab Cd");
        assert_eq!(
            r.calls.iter().filter_map(|c| match c {
                Call::Popup0d71 { w, .. } => Some(*w),
                _ => None,
            }).collect::<Vec<_>>(),
            vec![[0x3c, 0x50, s.off, s.seg]]
        );
    }

    // ── 1c8c / 1cb1 / 2790 ──

    #[test]
    fn token_show_mode_full_and_gate_paths() {
        // fresh actor, 4f50 = 0, mode 0 → full show.
        let mut r = Rec::default();
        let mut a = actor();
        let mut sl = slots();
        token_show_mode_1cb1(&mut r, &mut a, &mut sl, 0);
        assert_eq!(a.art_id, 0x386);
        assert_eq!(
            set_images(&r),
            vec![
                (0x0aa8, 0x1188, 1),            // caption record, mode 0
                (0x0ab8, 0x1188, 1),            // token record
                (0x10, 0x11, 1), (0x20, 0x21, 1), (0x30, 0x31, 1), (0x40, 0x41, 1),
            ]
        );
        assert_eq!(r.calls.iter().filter(|c| matches!(c, Call::Menu1a68(_, 0))).count(), 2);
        assert_eq!(
            r.calls.iter().filter(|c| matches!(c, Call::Ab9(_, _))).count(),
            4
        );
        assert!(r.calls.contains(&Call::Api36c { w1: 1, w2: 2, mode: 0 }));
        assert!(r.calls.contains(&Call::Api36c { w1: 3, w2: 4, mode: 0 }));
        assert!(r.calls.contains(&Call::Api36c { w1: 0x1234, w2: 0x5678, mode: 0 }));
        assert!(r.calls.contains(&Call::Api36c { w1: 0x9a, w2: 0x9b, mode: 0 }));
        assert_eq!(a.image_gate, 1);

        // mode 1 → token id 0x3a9, NO caption SetImage.
        let mut r = Rec::default();
        let mut a = actor();
        token_show_mode_1cb1(&mut r, &mut a, &mut slots(), 1);
        assert_eq!(
            set_images(&r)[..2],
            [(0x0ab8, 0x1188, 0x3a9), (0x10, 0x11, 1)]
        );

        // gate pre-set → early return after the two record SetImages.
        let mut r = Rec::default();
        let mut a = actor();
        a.image_gate = 1;
        token_show_mode_1cb1(&mut r, &mut a, &mut slots(), 0);
        assert_eq!(set_images(&r).len(), 2);
        assert_eq!(r.calls.iter().filter(|c| matches!(c, Call::Menu1a68(_, _))).count(), 0);

        // 4f50 set → 0cad + 0edc kind selection (ev kind 1, kind14 2 → 0x387).
        let mut r = Rec::default();
        let mut a = actor();
        r.g4f50 = Far { off: 0x4f50, seg: 0x11c0 };
        r.kind14 = 2;
        r.poke_word(Far { off: r.ret0cad.0, seg: r.ret0cad.1 }, EVENT_KIND, 1);
        token_show_mode_1cb1(&mut r, &mut a, &mut slots(), 0);
        assert_eq!(a.art_id, 0x387);
    }

    #[test]
    fn slot_text_show_gates_on_kind_3() {
        let mut r = Rec::default();
        let mut a = actor();
        slot_text_show_2790(&mut r, &mut a, &mut slots(), 1);
        assert!(r.calls.is_empty());
        slot_text_show_2790(&mut r, &mut a, &mut slots(), 3);
        assert_eq!(a.image_gate, 1); // the 1cb1 full show ran
    }

    // ── 1eb6 / 27c0 ──

    #[test]
    fn token_hide_full_word14_arms() {
        // word14 == 1 arm, entered latch clear.
        let mut r = Rec::default();
        let mut a = actor();
        a.image_gate = 1;
        let mut sl = slots();
        r.poke_word(Far { off: r.ret0cad.0, seg: r.ret0cad.1 }, EVENT_KIND, 0);
        r.kind14 = 1;
        token_hide_1eb6(&mut r, &mut a, &mut sl);
        assert_eq!(a.art_id, 0x386);
        assert_eq!(
            set_images(&r)[..2],
            [(0x0aa8, 0x1188, 0x3ba), (0x0ab8, 0x1188, 0x386)]
        );
        assert!(r.calls.contains(&Call::A43(0x64, 0x78))); // menu popup, word14==1
        assert!(r.calls.contains(&Call::Menu1a68(Far { off: 0x8048, seg: 0x1188 }, 0)));
        assert!(r.calls.contains(&Call::Menu1a68(Far { off: 0x8073, seg: 0x1188 }, 1)));
        // slot section: ids = selected(0) + latch → [0, 2, 0, 0].
        assert_eq!(
            set_images(&r)[2..],
            [(0x10, 0x11, 0), (0x20, 0x21, 2), (0x30, 0x31, 0), (0x40, 0x41, 0)]
        );
        assert!(r.calls.contains(&Call::Api36c { w1: 1, w2: 2, mode: 1 }));
        assert!(r.calls.contains(&Call::Api36c { w1: 0x9a, w2: 0x9b, mode: 1 }));
        assert_eq!(a.image_gate, 0);

        // word14 != 1 arm → 0ab9 + 1a68(+0x48, 1); art law: word14 != 1
        // → 0x387 (0x3aa requires word14 == 1).
        let mut r = Rec::default();
        let mut a = actor();
        a.image_gate = 1;
        r.kind14 = 2;
        r.poke_word(Far { off: r.ret0cad.0, seg: r.ret0cad.1 }, EVENT_KIND, 1);
        token_hide_1eb6(&mut r, &mut a, &mut slots());
        assert_eq!(a.art_id, 0x387);
        assert!(r.calls.contains(&Call::Ab9(0x64, 0x78)));
        assert!(r.calls.contains(&Call::Menu1a68(Far { off: 0x8048, seg: 0x1188 }, 1)));

        // gate clear → unconditional 0edc only.
        let mut r = Rec::default();
        let mut a = actor();
        token_hide_1eb6(&mut r, &mut a, &mut slots());
        assert_eq!(set_images(&r).len(), 0);

        // entered latch set → no slot section (art-mode 36c still fires).
        let mut r = Rec::default();
        let mut a = actor();
        a.image_gate = 1;
        a.entered_latch = 1;
        token_hide_1eb6(&mut r, &mut a, &mut slots());
        assert_eq!(set_images(&r).len(), 2);
        assert!(r.calls.contains(&Call::Api36c { w1: 0x1234, w2: 0x5678, mode: 1 }));
    }

    #[test]
    fn slot_text_hide_kind_gate() {
        let mut r = Rec::default();
        let mut a = actor();
        a.slot_kind = 1;
        a.image_gate = 1;
        r.kind14 = 1;
        r.poke_word(Far { off: r.ret0cad.0, seg: r.ret0cad.1 }, EVENT_KIND, 0);
        slot_text_hide_27c0(&mut r, &mut a, &mut slots(), 5);
        assert!(r.calls.contains(&Call::F1d80(a.base, 5)));
        assert!(r.calls.contains(&Call::Menu1a68(Far { off: 0x8048, seg: 0x1188 }, 0)));
        assert_eq!(a.image_gate, 0); // 1eb6 completed

        // kind 3 → only the 1d80 head, no 1eb6.
        let mut r = Rec::default();
        let mut a = actor();
        a.slot_kind = 3;
        slot_text_hide_27c0(&mut r, &mut a, &mut slots(), 5);
        assert_eq!(r.calls, vec![Call::F1d80(a.base, 5)]);
    }

    // ── 2150 ──

    #[test]
    fn speech_poll_arms() {
        // visible → +0xff = 1 only.
        let mut r = Rec::default();
        let mut a = actor();
        r.vis = 1;
        speech_poll_2150(&mut r, &mut a);
        assert_eq!(a.poll_latch, 1);
        assert_eq!(r.calls, vec![Call::Vis2a1c(a.thing)]);

        // kind1 with target → 18f9(thing+8, s16(0x69), 0) then 0ec1(2c8c, ret).
        let mut r = Rec::default();
        let mut a = actor();
        a.payload_word = 0xffff; // sign-extends to 0xffffffff
        r.kind14 = 1;
        r.g2c8c = Far { off: 0x2c8c, seg: 0x11c0 };
        speech_poll_2150(&mut r, &mut a);
        assert!(r.calls.contains(&Call::Sp18f9 {
            rec: Far { off: 0x0108, seg: 0x1188 },
            payload: 0xffff_ffff,
            flag: 0,
        }));
        assert!(r.calls.contains(&Call::F0ec1(
            Far { off: 0x2c8c, seg: 0x11c0 },
            Far { off: 0x11, seg: 0x1170 }
        )));

        // kind1 without target → nothing beyond the reads.
        let mut r = Rec::default();
        let mut a = actor();
        r.kind14 = 1;
        speech_poll_2150(&mut r, &mut a);
        assert!(!r.calls.iter().any(|c| matches!(c, Call::Sp18f9 { .. })));

        // kind2 → 22ee(...,1) then 0ec1(thing, ret).
        let mut r = Rec::default();
        let mut a = actor();
        a.payload_word = 3;
        r.kind14 = 2;
        speech_poll_2150(&mut r, &mut a);
        assert!(r.calls.contains(&Call::Sp22ee {
            rec: Far { off: 0x0108, seg: 0x1188 },
            payload: 3,
            flag: 1,
        }));
        assert!(r.calls.contains(&Call::F0ec1(
            Far { off: 0x0100, seg: 0x1188 },
            Far { off: 0x22, seg: 0x1148 }
        )));

        // other kinds → nothing.
        let mut r = Rec::default();
        let mut a = actor();
        r.kind14 = 3;
        speech_poll_2150(&mut r, &mut a);
        assert!(!r.calls.iter().any(|c| matches!(c, Call::Sp18f9 { .. } | Call::Sp22ee { .. })));
    }

    // ── 2259 / 23d0 ──

    #[test]
    fn pose_op_dispatch_match_and_miss() {
        let menu = Far { off: 0x8073, seg: 0x1188 };
        let roster = Far { off: 0x1000, seg: 0x1058 };

        // visible → +0xfe = 1 only.
        let mut r = Rec::default();
        let mut a = actor();
        r.vis = 1;
        pose_op_dispatch_2259(&mut r, &mut a);
        assert_eq!(a.visible_latch, 1);
        assert_eq!(r.calls, vec![Call::Vis2a1c(a.thing)]);

        // invisible, match at i==2 (rec[8] = 0x55), kind1.
        let mut r = Rec::default();
        let mut a = actor();
        r.poke_word(menu, 0x21, 2); // payload word (movsx trivial)
        r.records_f0e = vec![(roster, 0, 0)]; // 0f0e(menu+5, 2) → roster
        r.count1c3f = 3;
        r.recs_1c73 = vec![(0x10, 0x10e8), (0x30, 0x10e8), (0x50, 0x10e8)];
        for (i, off) in [0x10u16, 0x30, 0x50].into_iter().enumerate() {
            let e = Far { off, seg: 0x10e8 };
            r.poke_dword(Far { off: off + 0xe, seg: 0x10e8 }, 8, 0x1000 + i as u32);
            r.poke_word(e, 8, if i == 1 { 0x55 } else { 0 });
        }
        r.kind14 = 1;
        pose_op_dispatch_2259(&mut r, &mut a);
        assert!(r.calls.contains(&Call::Cmp0ef4(roster, 0x1000)));
        assert!(r.calls.contains(&Call::Cmp0ef4(roster, 0x1001)));
        assert!(!r.calls.iter().any(|c| matches!(c, Call::Cmp0ef4(_, 0x1002)))); // stopped at i==2
        assert!(r.calls.contains(&Call::Cad0cadW(a.base, 0x55)));
        assert!(r.calls.contains(&Call::F045b(a.base, Far { off: 0x0aa0, seg: 0x1138 })));

        // kind2 dispatch.
        let mut r = Rec::default();
        let mut a = actor();
        r.poke_word(menu, 0x21, 1);
        r.records_f0e = vec![(roster, 0, 0)];
        r.count1c3f = 1;
        r.recs_1c73 = vec![(0x10, 0x10e8)];
        r.poke_dword(Far { off: 0x1e, seg: 0x10e8 }, 8, 7);
        r.poke_word(Far { off: 0x10, seg: 0x10e8 }, 8, 0x66);
        r.kind14 = 2;
        pose_op_dispatch_2259(&mut r, &mut a);
        assert!(r.calls.contains(&Call::F24cb(a.base, 0x66)));

        // no match → 1963(DGROUP:0x1da).
        let mut r = Rec::default();
        let mut a = actor();
        r.poke_word(menu, 0x21, 1);
        r.records_f0e = vec![(roster, 0, 0)];
        r.count1c3f = 1;
        r.recs_1c73 = vec![(0x10, 0x10e8)];
        r.poke_dword(Far { off: 0x1e, seg: 0x10e8 }, 8, 7);
        r.poke_word(Far { off: 0x10, seg: 0x10e8 }, 8, 0); // rec[8] == 0 → no match
        pose_op_dispatch_2259(&mut r, &mut a);
        assert_eq!(r.calls.last(), Some(&Call::Msg1963(SHOW_MSG_LABEL)));
    }

    #[test]
    fn pose_menu_setup_drains_and_commits() {
        let mut r = Rec::default();
        let a = actor();
        r.count1c3f = 2;
        r.recs_1c73 = vec![(0x40, 0x10e8), (0x80, 0x10e8)];
        pose_menu_setup_23d0(&mut r, &a);
        assert_eq!(
            r.calls,
            vec![
                Call::Menu1968(Far { off: 0x8073, seg: 0x1188 }),
                Call::C1c3f,
                Call::C1c73(1),
                Call::Append18b2(Far { off: 0x8073, seg: 0x1188 }, Far { off: 0x4e, seg: 0x10e8 }),
                Call::C1c73(2),
                Call::Append18b2(Far { off: 0x8073, seg: 0x1188 }, Far { off: 0x8e, seg: 0x10e8 }),
                Call::Commit1ae2(Far { off: 0x8073, seg: 0x1188 }),
            ]
        );

        // count 0 → create + commit only.
        let mut r = Rec::default();
        let a = actor();
        pose_menu_setup_23d0(&mut r, &a);
        assert_eq!(r.calls.len(), 3);
        assert_eq!(r.calls[0], Call::Menu1968(Far { off: 0x8073, seg: 0x1188 }));
        assert_eq!(r.calls[2], Call::Commit1ae2(Far { off: 0x8073, seg: 0x1188 }));
    }

    // ── 2502 ──

    #[test]
    fn global_show_mode_dispatch() {
        let g = Far { off: 0x4f50, seg: 0x11c0 };
        // visible → nothing.
        let mut r = Rec::default();
        r.vis = 1;
        r.g4f50 = g;
        global_show_mode_2502(&mut r, Far::default(), 1);
        assert_eq!(r.calls, vec![Call::G4f50, Call::Vis2a1c(g)]);

        // kind1 → 0cad(4f50, mode) + 04ed(4f50, ret).
        let mut r = Rec::default();
        r.g4f50 = g;
        r.kind14 = 1;
        global_show_mode_2502(&mut r, Far::default(), 7);
        assert!(r.calls.contains(&Call::Cad0cadW(g, 7)));
        assert!(r.calls.contains(&Call::F04ed(g, Far { off: 0x0aa0, seg: 0x1138 })));

        // kind2 → 2b64(4f50, mode).
        let mut r = Rec::default();
        r.g4f50 = g;
        r.kind14 = 2;
        global_show_mode_2502(&mut r, Far::default(), 7);
        assert!(r.calls.contains(&Call::F2b64(g, 7)));

        // other kind → reads only.
        let mut r = Rec::default();
        r.g4f50 = g;
        r.kind14 = 3;
        global_show_mode_2502(&mut r, Far::default(), 7);
        assert!(!r.calls.iter().any(|c| matches!(c, Call::F2b64(_, _) | Call::F04ed(_, _))));
    }

    // ── 2857 / 28b9 ──

    #[test]
    fn art_helpers() {
        // 2857 word14==1 → no-op beyond the compositor read itself.
        let mut r = Rec::default();
        let mut a = actor();
        r.kind14 = 1;
        token_exit_art_2857(&mut r, &mut a);
        assert_eq!(r.calls, vec![Call::Comp14]);

        // 2857 else-arm → vt+0x368(ca, cc, 1) + 0cad(4f50) + 0edc; the
        // art law with word14 != 1 → 0x387 (0x3aa needs word14 == 1,
        // where this helper early-returns).
        let mut r = Rec::default();
        let mut a = actor();
        r.g4f50 = Far { off: 0x4f50, seg: 0x11c0 };
        r.kind14 = 2;
        r.poke_word(Far { off: r.ret0cad.0, seg: r.ret0cad.1 }, EVENT_KIND, 1);
        token_exit_art_2857(&mut r, &mut a);
        assert!(r.calls.contains(&Call::Vt368 { a: 0x9a, b: 0x9b, mode: 1 }));
        assert!(r.calls.contains(&Call::Cad0cad(Far { off: 0x4f50, seg: 0x11c0 })));
        assert_eq!(a.art_id, 0x387);

        // 28b9 always → vt+0x368(ca, cc, 0) + the same chain.
        let mut r = Rec::default();
        let mut a = actor();
        r.g4f50 = Far { off: 0x4f50, seg: 0x11c0 };
        r.kind14 = 1; // no arm here — still runs
        r.poke_word(Far { off: r.ret0cad.0, seg: r.ret0cad.1 }, EVENT_KIND, 1);
        token_enter_art_28b9(&mut r, &mut a);
        assert!(r.calls.contains(&Call::Vt368 { a: 0x9a, b: 0x9b, mode: 0 }));
        assert_eq!(a.art_id, 0x3aa);
    }

    // ── unemitted wrapper: 1274 ──

    #[test]
    fn menu_commit_1274_gate_and_tail() {
        let ev = Far { off: 0x0aa0, seg: 0x1138 }; // == ret0cad
        // hit: 0ded relay, resolve, 1c36(actor+0x48, ev[0x15]), 0d71 tail.
        let mut r = Rec::default();
        let mut a = actor();
        r.poke_word(ev, 0x15, 0x33);
        r.poke_word(ev, 0x21, 0x77);
        r.poke_word(ev, 0x23, 0x99);
        assert_eq!(menu_commit_1274(&mut r, &mut a, ev, 0x5a), 0);
        assert_eq!(
            r.calls,
            vec![
                Call::Relay0ded {
                    actor: Far { off: 0x8000, seg: 0x1188 },
                    roster: Far { off: 0x0108, seg: 0x1188 }, // thing.disp(8)
                    word: 0x5a,
                },
                Call::Cad0cad(Far { off: 0x0100, seg: 0x1188 }),
                Call::WordAt(ev, 0x15),
                Call::Menu1c36(Far { off: 0x8048, seg: 0x1188 }, 0x33),
                Call::WordAt(ev, 0x23), // pushed before 0x21
                Call::WordAt(ev, 0x21),
                Call::Popup0d71 {
                    w: [0x64, 0x78, 0x77, 0x99],
                    rect: POPUP_RECT,
                },
            ]
        );

        // miss (resolved != event): relay + resolve only, no tail.
        let mut r = Rec::default();
        let mut a = actor();
        let miss = Far { off: 0x0aa1, seg: 0x1138 };
        assert_eq!(menu_commit_1274(&mut r, &mut a, miss, 0x5a), 0);
        assert_eq!(
            r.calls,
            vec![
                Call::Relay0ded {
                    actor: Far { off: 0x8000, seg: 0x1188 },
                    roster: Far { off: 0x0108, seg: 0x1188 },
                    word: 0x5a,
                },
                Call::Cad0cad(Far { off: 0x0100, seg: 0x1188 }),
            ]
        );
    }

    // ── unemitted wrapper: 166e ──

    #[test]
    fn configure_relay_166e_threads_resolved_event() {
        let mut r = Rec::default();
        let mut a = actor();
        let mut sl = slots();
        assert_eq!(configure_relay_166e(&mut r, &mut a, &mut sl, 3), 0);
        // resolve first, then 1427 on the resolved far.
        assert_eq!(r.calls[0], Call::Cad0cad(Far { off: 0x0100, seg: 0x1188 }));
        assert_eq!(r.calls[1], Call::F1176(Far { off: 0x0aa0, seg: 0x1138 }));
        // 1427's tail selector carries the wrapper's index word.
        assert!(r.calls.contains(&Call::F0784(Far { off: 0x0aa0, seg: 0x1138 }, 3)));
    }

    // ── unemitted wrapper: 177a ──

    #[test]
    fn enter_exit_177a_relays_unconditionally() {
        let mut r = Rec::default();
        let a = actor();
        assert_eq!(enter_exit_177a(&mut r, &a, 4), 0);
        assert_eq!(
            r.calls,
            vec![
                Call::Cad0cad(Far { off: 0x0100, seg: 0x1188 }),
                Call::Relay0f2b {
                    actor: Far { off: 0x8000, seg: 0x1188 },
                    event: Far { off: 0x0aa0, seg: 0x1138 },
                    index: 4,
                },
            ]
        );
    }

    // ── unemitted wrapper: 187e ──

    #[test]
    fn enter_exit_listed_187e_gates_on_0b5b() {
        let sel = Far { off: 0x0b00, seg: 0x1020 };
        // listed → re-resolve + relay; si accumulates the 0f2b ax (0).
        let mut r = Rec::default();
        let a = actor();
        r.ret0b5b = 5;
        assert_eq!(enter_exit_listed_187e(&mut r, &a, sel, 7), 0);
        assert_eq!(
            r.calls,
            vec![
                Call::Cad0cad(Far { off: 0x0100, seg: 0x1188 }),
                Call::Lookup0b5b { header: sel, off: 0x0aa0, seg: 0x1138 },
                Call::Cad0cad(Far { off: 0x0100, seg: 0x1188 }),
                Call::Relay0f2b {
                    actor: Far { off: 0x8000, seg: 0x1188 },
                    event: Far { off: 0x0aa0, seg: 0x1138 },
                    index: 7,
                },
            ]
        );

        // -1 miss → resolve + lookup only.
        let mut r = Rec::default();
        let a = actor();
        assert_eq!(enter_exit_listed_187e(&mut r, &a, sel, 7), 0);
        assert_eq!(r.calls.len(), 2);
        assert!(matches!(r.calls[1], Call::Lookup0b5b { .. }));
    }

    // ── unemitted wrapper: 190b ──

    #[test]
    fn enter_exit_equal_190b_gates_on_dword_cmp() {
        // resolved == event → relay.
        let mut r = Rec::default();
        let a = actor();
        let ev = Far { off: 0x0aa0, seg: 0x1138 };
        assert_eq!(enter_exit_equal_190b(&mut r, &a, ev, 9), 0);
        assert_eq!(
            r.calls,
            vec![
                Call::Cad0cad(Far { off: 0x0100, seg: 0x1188 }),
                Call::Cad0cad(Far { off: 0x0100, seg: 0x1188 }),
                Call::Relay0f2b {
                    actor: Far { off: 0x8000, seg: 0x1188 },
                    event: ev,
                    index: 9,
                },
            ]
        );

        // either word differs → the single resolve only.
        for bad in [Far { off: 0x0aa1, seg: 0x1138 }, Far { off: 0x0aa0, seg: 0x1139 }] {
            let mut r = Rec::default();
            let a = actor();
            assert_eq!(enter_exit_equal_190b(&mut r, &a, bad, 9), 0);
            assert_eq!(r.calls, vec![Call::Cad0cad(Far { off: 0x0100, seg: 0x1188 })]);
        }
    }

    // ── unemitted wrapper: 196a ──

    #[test]
    fn show_hide_latch_196a_arms() {
        // show arm, gate clear → 1cb1(.,1) runs, +0xfb set.
        let mut r = Rec::default();
        let mut a = actor();
        assert_eq!(show_hide_latch_196a(&mut r, &mut a, &mut slots(), 1), 0);
        assert_eq!(r.calls[0], Call::G4f50); // 1cb1's head
        assert_eq!(a.menu_up_latch, 1);
        assert_eq!(a.image_gate, 1);
        assert_eq!(a.art_id, 0x386); // g4f50 (0,0) → enter art id
        assert!(set_images(&r).contains(&(0x0ab8, 0x1188, 0x3a9))); // mode 1 id

        // show arm, +0xfa set → NOTHING (no api call at all).
        let mut r = Rec::default();
        let mut a = actor();
        a.image_gate = 1;
        assert_eq!(show_hide_latch_196a(&mut r, &mut a, &mut slots(), 1), 0);
        assert!(r.calls.is_empty());
        assert_eq!(a.menu_up_latch, 0);

        // hide arm, only +0xfb set → 1eb6 runs (2259/2150 skipped),
        // +0xfb cleared.
        let mut r = Rec::default();
        let mut a = actor();
        a.menu_up_latch = 1;
        a.image_gate = 1;
        assert_eq!(show_hide_latch_196a(&mut r, &mut a, &mut slots(), 0), 0);
        assert_eq!(r.count(|c| matches!(c, Call::Vis2a1c(_))), 0);
        assert_eq!(a.menu_up_latch, 0);
        assert_eq!(a.image_gate, 0); // 1eb6's tail clear

        // hide arm with all three latches → 2259, 2150, then 1eb6.
        let mut r = Rec::default();
        let mut a = actor();
        a.visible_latch = 1;
        a.poll_latch = 1;
        a.menu_up_latch = 1;
        a.image_gate = 1;
        r.vis = 1;
        assert_eq!(show_hide_latch_196a(&mut r, &mut a, &mut slots(), 0), 0);
        assert_eq!(r.calls[0], Call::Vis2a1c(Far { off: 0x0100, seg: 0x1188 }));
        assert_eq!(r.calls[1], Call::Vis2a1c(Far { off: 0x0100, seg: 0x1188 }));
        assert_eq!(r.calls[2], Call::G4f50); // 1eb6's head
        assert_eq!(a.menu_up_latch, 0);
    }

    // ── unemitted wrappers: 1a01 / 1a29 / 2104 ──

    #[test]
    fn tiny_wrappers() {
        // 1a01: resolve, return it.
        let mut r = Rec::default();
        let a = actor();
        assert_eq!(resolve_thing_1a01(&mut r, &a), (0x0aa0, 0x1138));
        assert_eq!(r.calls, vec![Call::Cad0cad(Far { off: 0x0100, seg: 0x1188 })]);

        // 1a29: constant zero.
        assert_eq!(zero_1a29(), 0);

        // 2104: wrapping adds on +0x10/+0x12, no external effect.
        // actor() starts the pair at (0x30, 0x40).
        let mut r = Rec::default();
        let mut a = actor();
        add_pos_2104(&mut a, 5, 0xffff); // 0x30+5=0x35; 0x40+0xffff=0x3f
        assert_eq!(a.pos_delta, (0x35, 0x3f));
        add_pos_2104(&mut a, 0xffff, 3); // 0x35 wraps to 0x34; 0x3f+3=0x42
        assert_eq!(a.pos_delta, (0x34, 0x42));
        assert!(r.calls.is_empty());
    }

    // ── unemitted wrappers: 212d / 2236 thunks ──

    #[test]
    fn thunks_forward_their_bodies() {
        // 212d → 2150: visible thing → +0xff = 1, one call.
        let mut r = Rec::default();
        let mut a = actor();
        r.vis = 1;
        speech_thunk_212d(&mut r, &mut a);
        assert_eq!(r.calls, vec![Call::Vis2a1c(Far { off: 0x0100, seg: 0x1188 })]);
        assert_eq!(a.poll_latch, 1);

        // 2236 → 2259: visible thing → +0xfe = 1, one call.
        let mut r = Rec::default();
        let mut a = actor();
        r.vis = 1;
        dispatch_thunk_2236(&mut r, &mut a);
        assert_eq!(r.calls, vec![Call::Vis2a1c(Far { off: 0x0100, seg: 0x1188 })]);
        assert_eq!(a.visible_latch, 1);
    }

    // ── unemitted wrappers: 2466/248d/24b4/24db ──

    #[test]
    fn global_show_thunks_push_kind_0_to_3() {
        let g = Far { off: 0x4f50, seg: 0x11c0 };
        for (f, want) in [
            (global_show_2466 as fn(&mut dyn Seg1018Api), 0u16),
            (global_show_248d as fn(&mut dyn Seg1018Api), 1),
            (global_show_24b4 as fn(&mut dyn Seg1018Api), 2),
            (global_show_24db as fn(&mut dyn Seg1018Api), 3),
        ] {
            let mut r = Rec::default();
            r.g4f50 = g;
            r.kind14 = 2; // 2502's kind2 arm observes the mode word
            r.vis = 0;
            want_mode(&mut r, f, want);
        }
    }

    fn want_mode(r: &mut Rec, f: fn(&mut dyn Seg1018Api), mode: u16) {
        f(r);
        assert_eq!(
            r.calls,
            vec![
                Call::G4f38,
                Call::G4f50,
                Call::Vis2a1c(Far { off: 0x4f50, seg: 0x11c0 }),
                Call::Comp14, // 2502's kind match reads word14
                Call::F2b64(Far { off: 0x4f50, seg: 0x11c0 }, mode),
            ]
        );
    }

    // ── unemitted >0x100: 2583 ──

    /// 2583 works on the 4f50 global only; give the resolves a NULL-low
    /// AL (gate passes) and a non-null far (0x0a00, 0x1138).
    fn caret_rec() -> Rec {
        let mut r = Rec::default();
        r.g4f50 = Far { off: 0x4f50, seg: 0x11c0 };
        r.ret0cad = (0x0a00, 0x1138); // al = 0x00 → the AL gate passes
        r
    }

    #[test]
    fn focused_token_caret_2583_gates_and_dispatches() {
        let g = Far { off: 0x4f50, seg: 0x11c0 };
        let res = Far { off: 0x0a00, seg: 0x1138 };

        // Full path, kind 2 → 2dee(4f50, 1) — index 3 != 1 → mode 1.
        let mut r = caret_rec();
        r.poke_word(res, EVENT_KIND, 1); // resolved[0x17] != 0 → continue
        r.ret11df = 3;
        r.kind14 = 2;
        focused_token_caret_2583(&mut r);
        assert_eq!(
            r.calls,
            vec![
                Call::G4f50,
                Call::Cad0cad(g),           // AL gate (0 → continue)
                Call::Cad0cad(g),           // the resolve
                Call::WordAt(res, 0x17),    // the == 0 exit law
                Call::F11df(res),           // index 3
                Call::Comp14,               // kind = 2
                Call::F2dee(g, 1),          // mode = 3 == 1 ? 2 : 1
            ]
        );

        // Kind 1 → 057f(4f50, res, 2) — index 1 → mode 2.
        let mut r = caret_rec();
        r.poke_word(res, EVENT_KIND, 1);
        r.ret11df = 1;
        r.kind14 = 1;
        focused_token_caret_2583(&mut r);
        assert!(r.calls.contains(&Call::F057f(g, res, 2)));
        assert!(!r.calls.iter().any(|c| matches!(c, Call::F2dee(_, _))));

        // Other kinds → no dispatch beyond the reads.
        let mut r = caret_rec();
        r.poke_word(res, EVENT_KIND, 1);
        r.kind14 = 7;
        focused_token_caret_2583(&mut r);
        assert_eq!(r.calls.len(), 6); // G4f50, 2×Cad, WordAt, 11df, Comp14

        // AL gate set (al = 0xa0) → single resolve, nothing else.
        let mut r = Rec::default();
        r.g4f50 = g; // default ret0cad (0x0aa0, 0x1138) has al != 0
        focused_token_caret_2583(&mut r);
        assert_eq!(r.calls, vec![Call::G4f50, Call::Cad0cad(g)]);

        // Resolved (0,0) → the two resolves only.
        let mut r = caret_rec();
        r.ret0cad = (0, 0);
        focused_token_caret_2583(&mut r);
        assert_eq!(r.calls, vec![Call::G4f50, Call::Cad0cad(g), Call::Cad0cad(g)]);

        // resolved[0x17] == 0 → the [0x17] exit law.
        let mut r = caret_rec();
        r.poke_word(res, EVENT_KIND, 0);
        focused_token_caret_2583(&mut r);
        assert_eq!(
            r.calls,
            vec![
                Call::G4f50,
                Call::Cad0cad(g),
                Call::Cad0cad(g),
                Call::WordAt(res, 0x17),
            ]
        );
    }

    // ── unemitted >0x100: 1a40 ──

    #[test]
    fn popup_teardown_1a40_clears_and_detaches() {
        let mut r = Rec::default();
        let mut a = actor();
        popup_teardown_1a40(&mut r, &mut a);
        assert_eq!(
            r.calls,
            vec![
                // pose-menu container (+0x48) create + commit.
                Call::Menu1968(Far { off: 0x8048, seg: 0x1188 }),
                Call::Commit1ae2(Far { off: 0x8048, seg: 0x1188 }),
                // three clear wells — callee (pair, 0, 0, POPUP_RECT).
                Call::Popup0d71 { w: [0x14, 0x28, 0, 0], rect: POPUP_RECT },
                Call::Popup0d71 { w: [0x3c, 0x50, 0, 0], rect: POPUP_RECT },
                Call::Popup0d71 { w: [0x64, 0x78, 0, 0], rect: POPUP_RECT },
                // thing-menu container (+0x73) create + commit.
                Call::Menu1968(Far { off: 0x8073, seg: 0x1188 }),
                Call::Commit1ae2(Far { off: 0x8073, seg: 0x1188 }),
            ]
        );
        // 1178:1d4a: the actor's +8 far detaches to (0,0).
        assert_eq!(a.thing, Far::default());
        // The 1d4a store is the only structural write (decomp :33543).
        assert_eq!(a.token_image, SlotTarget { w8: 0x0ab8, wa: 0x1188, done: 1 });
    }

    // ── unemitted >0x100: 1b1a ──

    #[test]
    fn popup_rebuild_1b1a_rebuilds_and_relays() {
        let event = Far { off: 0x2000, seg: 0x1058 };
        let list = Far { off: 0x2008, seg: 0x1058 }; // event + 8
        let res = Far { off: 0x0a00, seg: 0x1138 };

        let mut r = Rec::default();
        r.ret0cad = (res.off, res.seg); // all three resolves return `res`
        r.poke_word(res, 0x15, 0x33); // the 1c36 flag
        r.poke_dword(list, 4, 2); // *(dword*)(event+0xc) = 2 entries
        r.records_f0e = vec![
            (Far { off: 0x1000, seg: 0x1058 }, 0, 0),
            (Far { off: 0x2000, seg: 0x1058 }, 0, 0),
        ];
        let mut a = actor();
        assert_eq!(popup_rebuild_1b1a(&mut r, &mut a, event), 0);
        assert_eq!(
            r.calls,
            vec![
                Call::Cad0cad(event), // the head resolve
                // +0xfa clear → the +0x27 record SetImage + done clear.
                Call::SetImage34 { w8: 0x0ab8, wa: 0x1188, id: 0x999 },
                Call::Menu1968(Far { off: 0x8048, seg: 0x1188 }),
                // the two-entry 18b2 loop (labels at elem+0x19); the
                // header count re-reads at entry and after each inc.
                Call::DwordAt(list, 4),
                Call::EntryF0e { roster: list, index: 0 },
                Call::Append18b2(Far { off: 0x8048, seg: 0x1188 }, Far { off: 0x1019, seg: 0x1058 }),
                Call::DwordAt(list, 4),
                Call::EntryF0e { roster: list, index: 1 },
                Call::Append18b2(Far { off: 0x8048, seg: 0x1188 }, Far { off: 0x2019, seg: 0x1058 }),
                Call::DwordAt(list, 4),
                // resolved != 0 → re-resolve + the 1c36 flag arm.
                Call::Cad0cad(event),
                Call::WordAt(res, 0x15),
                Call::Menu1c36(Far { off: 0x8048, seg: 0x1188 }, 0x33),
                Call::Commit1ae2(Far { off: 0x8048, seg: 0x1188 }),
                // 23d0: count 0 → create + count + commit of +0x73.
                Call::Menu1968(Far { off: 0x8073, seg: 0x1188 }),
                Call::C1c3f,
                Call::Commit1ae2(Far { off: 0x8073, seg: 0x1188 }),
                // the third resolve, then the 0f2b relay (index = the
                // deferred word 0).
                Call::Cad0cad(event),
                Call::Relay0f2b { actor: Far { off: 0x8000, seg: 0x1188 }, event: res, index: 0 },
            ]
        );
        // 1178:1d29: the actor's +8 far now holds the event.
        assert_eq!(a.thing, event);
        // The art clear consumed the record's done byte.
        assert_eq!(a.token_image.done, 0);

        // +0xfa set → no SetImage, done byte untouched.
        let mut r = Rec::default();
        r.ret0cad = (res.off, res.seg);
        r.poke_word(res, 0x15, 0x33);
        r.poke_dword(list, 4, 0);
        let mut a = actor();
        a.image_gate = 1;
        assert_eq!(popup_rebuild_1b1a(&mut r, &mut a, event), 0);
        assert!(r.calls.contains(&Call::Cad0cad(event)));
        assert_eq!(a.token_image.done, 1);
        assert!(r.calls.contains(&Call::Relay0f2b { actor: a.base, event: res, index: 0 }));

        // resolved (0,0) → no re-resolve / 1c36 arm.
        let mut r = Rec::default();
        r.ret0cad = (0, 0);
        r.poke_dword(list, 4, 0);
        let mut a = actor();
        a.image_gate = 1;
        popup_rebuild_1b1a(&mut r, &mut a, event);
        assert_eq!(r.count(|c| matches!(c, Call::Cad0cad(_))), 2); // head + tail
        assert!(!r.calls.iter().any(|c| matches!(c, Call::Menu1c36(_, _))));
    }

    // ── unemitted >0x100: 269c (the help-topic movie-install handler) ──

    #[test]
    fn movie_install_269c_installs_and_notifies() {
        // Hand-computed happy path: obj = alloc(0x26) → (0x6000,0x1c00);
        // ctor (obj, 0xca); tally −3; [0x4f58] = obj; the set_movie host
        // leaves container (0x0b00,0x1098) in the in-out slot; the reload
        // reads it; trace → 0x42; tally −3+0x42 = 0x3f; vtbl slot0 on the
        // container; the slot ends cleared (asm 0x2779-0x2781).
        let obj = Far { off: 0x6000, seg: 0x1c00 };
        let cont = Far { off: 0x0b00, seg: 0x1098 };
        let slot = Far { off: 0x4f58, seg: DGROUP_SEG };
        let mut r = Rec::default();
        r.ret035c = (cont.off, cont.seg);
        r.ret030b = 0x42;
        movie_install_269c(&mut r);
        assert_eq!(
            r.calls,
            vec![
                Call::Alloc402a(0x26),
                Call::Ctor10f6(obj, 0xca),
                Call::Tally(-3),
                Call::Set035c(obj),
                Call::Trace030b(0, cont),
                Call::Tally(0x42),
                Call::Vslot0(cont),
            ]
        );
        assert_eq!(r.tally, -3 + 0x42);
        assert_eq!(r.get_dword(slot), 0);
    }

    #[test]
    fn movie_install_269c_alloc_fail_still_installs_null() {
        // asm 0x26ed `je 0x2713`: the ctor/tally arm is skipped, but the
        // (0,0) still goes through the [0x4f58] store + the 035c install
        // (asm 0x2713-0x272d); the reload is null → no trace/vtbl
        // (asm 0x273d `je 0x2779`).
        let mut r = Rec::default();
        r.alloc_fail = true;
        movie_install_269c(&mut r);
        assert_eq!(
            r.calls,
            vec![Call::Alloc402a(0x26), Call::Set035c(Far::NULL)]
        );
        assert_eq!(r.tally, 0);
        assert_eq!(r.get_dword(Far { off: 0x4f58, seg: DGROUP_SEG }), 0);
    }

    #[test]
    fn movie_install_269c_null_container_skips_notify() {
        // set_movie leaves [0x4f58] = 0 → the reload fails the cur arm
        // (asm 0x273d); only the ctor arm + tally −3 ran.
        let obj = Far { off: 0x6000, seg: 0x1c00 };
        let mut r = Rec::default();
        movie_install_269c(&mut r);
        assert_eq!(
            r.calls,
            vec![
                Call::Alloc402a(0x26),
                Call::Ctor10f6(obj, 0xca),
                Call::Tally(-3),
                Call::Set035c(obj),
            ]
        );
        assert_eq!(r.tally, -3);
    }
}

