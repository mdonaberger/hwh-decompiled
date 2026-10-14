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
//!   * Unemitted seg-1018 wrappers seen in raw asm (NOT decomp functions,
//!     census only): 0x166e (→0cad+1427), 0x177a/0x187e/0x190b/0x196a
//!     (event-resolve →0f2b relays; 0x196a also gates 1cb1/2259/2150/1eb6
//!     on actor +0xfa/+0xfe/+0xff/+0xfb), 0x1a01/0x1a29/0x1a40/0x1b1a
//!     (popup zeroing + 23d0 + 0f2b), 0x2104 (actor[0x10/0x12] += word
//!     pair), 0x212d/0x2236 (→2150/2259), 0x2466-0x2501 (→2502 with
//!     DGROUP 4f38 + kind 0..3).
//!
//! Zero render delta: infrastructure module — nothing consumes it (lib.rs
//! gains one `pub mod` line), exactly like [`crate::maint`].

use crate::maint::{
    DGROUP_SEG, Far, SlotTarget, ENTER_TOKEN_ART_ID, EVENT_KIND, EXIT_ART_ID_DEFAULT,
    EXIT_ART_ID_KIND1, POPUP_RECT,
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

/// The seg-1018 actor record — the union of fields THESE 17 bodies touch,
/// named by binary offsets (cites on the consts above and per-method).
/// Distinct from [`crate::maint::ActorEntry`], which stays untouched; the
/// two structs agree on the overlapping offsets (0x27/0x36/0x3c…0xfc).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct TokenActor {
    /// The entry's far base ([bp+6:bp+8] everywhere).
    pub base: Far,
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

    /// `FUN_1000_0f52(far)` → ax — string length. Sites: 16b2 asm 0x16e4,
    /// 17bc asm 0x17e8 (arg = the 1595 string).
    fn strlen_0f52(&mut self, s: Far) -> u16;

    /// `FUN_1000_3212(word)` → al — RTL toupper (Borland RTLS; decomp body
    /// unemitted). Sites: 16b2 asm 0x171f, 17bc asm 0x1823. The pushed
    /// word is the sign-extended byte (`cwde; push ax`).
    fn upper_3212(&mut self, ch: u16) -> u8;

    /// `FUN_1000_0ef4(far, dword)` → ax — the record-string compare
    /// (2259 asm 0x2316-0x232c: arg1 = roster far from `0f0e`, arg2 =
    /// dword at (rec+0xe)+8). Match law: returns 0.
    fn string_cmp_0ef4(&mut self, s: Far, other: u32) -> u16;

    /// `FUN_1000_3f8a(far)` — draw the far text. Sites: 16b2 asm 0x1761,
    /// 17bc asm 0x1865 (arg = the popup string).
    fn draw_text_3f8a(&mut self, s: Far);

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

    /// `FUN_1058_11df(event)` → ax — 1427 (asm 0x144f-0x1455).
    fn fn_11df(&mut self, event: Far) -> u16;

    /// `FUN_1058_11fb(event)` → ax — 1427 (asm 0x1460-0x1466); delta law
    /// with 11df per [`CAPTION_DELTA_NZ`].
    fn fn_11fb(&mut self, event: Far) -> u16;

    /// `FUN_1058_0784(event, index)` → (ax,dx) — 1427 tail selector (asm
    /// 0x1643-0x1651: 6-byte push, 4 cleaned — the maint selector residue
    /// law), consumed by 1340 as the `sel` far.
    fn fn_0784(&mut self, event: Far, index: u16) -> (u16, u16);

    /// `FUN_1088_1e42(far)` → (ax,dx) — 16b2 (asm 0x16c6-0x16cc; arg =
    /// the SEL far, not the actor).
    fn fn_1e42(&mut self, far: Far) -> (u16, u16);

    /// `FUN_1108_1595(far)` → (ax,dx) — string resolve. Sites: 16b2 asm
    /// 0x16d4 (arg = 1e42 return), 17bc asm 0x17d0 (arg = sel+0xe).
    fn fn_1595(&mut self, far: Far) -> (u16, u16);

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
    //    runtime-obtained pointers (not call args). ──

    /// `mov al, es:[bx+off]` — the 16b2/17bc capitalize loop (asm
    /// 0x16fc/0x1800).
    fn far_byte_at(&mut self, base: Far, off: u16) -> u8;
    /// `mov es:[bx+off], al` — the in-place capitalize stores (asm
    /// 0x172d/0x1831).
    fn set_far_byte(&mut self, base: Far, off: u16, v: u8);
    /// `mov ax, es:[bx+off]` — 0edc's arg+0x17 kind read (asm 0x0ef0),
    /// 2259's menu+0x21 payload word (asm 0x22b1), rec[8] guard
    /// (asm 0x2341).
    fn far_word_at(&mut self, base: Far, off: u16) -> u16;
    /// `mov eax, es:[bx+off]` — 1427's P+4 count (asm 0x14c9), 2259's
    /// (rec+0xe)+8 dword (asm 0x230d).
    fn far_dword_at(&mut self, base: Far, off: u16) -> u32;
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
    caption_common(api, actor.popup2, Far { off: s.0, seg: s.1 })
}

/// `FUN_1018_17bc` — popup-1 caption draw (main16_raw.c:7501-7592; asm
/// 1018:0x17bc-0x187d). Returns ax = 0 (asm 0x1873).
///
/// Body 1:1: `S = 1595(sel+0xe)` (asm 0x17d0-0x17e2); same tail with the
/// actor+0x3c pair (asm 0x17e8-0x186b).
pub fn popup1_caption_17bc(api: &mut dyn Seg1018Api, actor: &TokenActor, sel: Far) -> u16 {
    let s = api.fn_1595(Far { off: sel.off.wrapping_add(0xe), seg: sel.seg });
    caption_common(api, actor.popup1, Far { off: s.0, seg: s.1 })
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
    api.draw_text_3f8a(s);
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
        Draw3f8a(Far),
        Msg1963(Far),
        Cad0cad(Far),
        Cad0cadW(Far, u16),
        F045b(Far, Far),
        F04ed(Far, Far),
        F2b64(Far, u16),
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
        recs_1c73: Vec<(u16, u16)>,
        cfg4f28: [(u16, u16); 4],
        cfg4f18: [u32; 4],
        records_f0e: Vec<(Far, u16, u16)>,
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
                recs_1c73: Vec::new(),
                cfg4f28: [(0xa0, 0xa1), (0xb0, 0xb1), (0xc0, 0xc1), (0xd0, 0xd1)],
                cfg4f18: [0x1111_1111, 0x2222_2222, 0x3333_3333, 0x4444_4444],
                records_f0e: vec![
                    (Far { off: 0x1000, seg: 0x1058 }, 0, 0),
                    (Far { off: 0x2000, seg: 0x1058 }, 0, 0),
                    (Far { off: 0x3000, seg: 0x1058 }, 0, 0),
                    (Far { off: 0x4000, seg: 0x1058 }, 0, 0),
                ],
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
        fn string_cmp_0ef4(&mut self, s: Far, other: u32) -> u16 {
            self.calls.push(Call::Cmp0ef4(s, other));
            self.ret0ef4
        }
        fn draw_text_3f8a(&mut self, s: Far) {
            self.calls.push(Call::Draw3f8a(s));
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
        fn fn_1595(&mut self, far: Far) -> (u16, u16) {
            self.calls.push(Call::F1595(far));
            self.ret1595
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
        fn far_byte_at(&mut self, base: Far, off: u16) -> u8 {
            self.calls.push(Call::ByteAt(base, off));
            self.byte_at(base, off)
        }
        fn set_far_byte(&mut self, base: Far, off: u16, v: u8) {
            self.calls.push(Call::SetByte(base, off, v));
            self.mem.insert(key(base, off), v);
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
    }

    impl MaintApi for Rec {
        fn menu_open_1c36(&mut self, _c: Far, _f: u16) {}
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
        fn fn_17bc(&mut self, _: Far, _: Far) {}
        fn sel_06fc(&mut self, _: Far, _: u16) -> (u16, u16) { (0, 0) }
        fn fn_16b2(&mut self, _: Far, _: Far) {}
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
    }

    fn actor() -> TokenActor {
        TokenActor {
            base: Far { off: 0x8000, seg: 0x1188 },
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
        assert!(r.calls.contains(&Call::Draw3f8a(s)));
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
}

