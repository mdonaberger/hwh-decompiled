//! hwh-host::win16shell_1080 — the MAIN16 seg-1080 shell rows + the HH16
//! seg-1098 WM_TIMER tick (wave 26 ShellRowsB: ledger rows 28/116/117/118/119).
//!
//! **Ledger-label context.** Rows 116-119 name `FUN_1080_1150`
//! "RegistrationDlgProc", `FUN_1080_2633` "VoiceSelectDlgProc",
//! `FUN_1080_08af` "CharacterSelectDlgProc" and `FUN_1080_111f` "AboutBox".
//! The bodies are the base of truth (standing directive: ASM/decomp only,
//! never fit) and none of the four is a Win16 dialog procedure — the wave-25
//! ScoutWin16 finding holds: zero direct USER/GDI calls, no
//! DialogBox/EndDialog/GetDlgItem anywhere. What the bodies actually are:
//!
//! * `FUN_1080_111f(text)` — normalize an About-style text buffer in place:
//!   `FUN_1048_0f50` deletes the spaces that precede every sentence-break
//!   punctuation char, then `FUN_1048_0ece` capitalizes the first letter of
//!   every sentence (MacRoman-input, ASCII-output; `FUN_1048_12cd` is the
//!   sibling that folds the high punctuation and is NOT called here).
//! * `FUN_1080_08af(thing, dialog)` — cast-picker click: resolve the thing
//!   by name (`FUN_1138_0c72`), run the ~1 s index carousel (the same
//!   api+0x580 tick loop as `FUN_1080_2633`), then show
//!   `family*100 + index + 10000` via `FUN_1080_254a` and open the cast
//!   field menu `FUN_1080_0c51`.
//! * `FUN_1080_2633(id, text)` — voice-picker carousel: cycle
//!   `FUN_1080_25a8` = api+0x55c(count)+1 for up to 60 ticks
//!   (api+0x580) until the DGROUP latch `0x0894` changes, then display the
//!   picked voice name through `FUN_1080_24e6` (api+0x4cc fill).
//! * `FUN_1080_1150(thing, dialog, sub, roster, max)` — the cast-dialog
//!   FIELD COMMAND parser: the typed line is `<keyword><digits>`; the
//!   trailing digit run is parsed (separators `0xd7/0xc2/0xac` skipped),
//!   stripped from the substring (`FUN_1100_1b5d`), turned into a 0-based
//!   roster index clamped to `max`, and the keyword is matched against the
//!   110-literal DGROUP table (pronouns, `Scene/Setting/Name`, the
//!   `Role*`/`Hobby*`/`Mood*`/`Setting*`/`Scene*`/`Character*`/`Actor*`
//!   field names). Pronoun and record-field arms display text through
//!   `FUN_1108_10a6`; field arms resolve a sprite/message id
//!   `<family>*10 + base` and run the three-mode tail (keep-current /
//!   cycle-different / pick-fresh, selected by the line's last-char
//!   separator byte) with `FUN_1080_25a8` + `FUN_1080_24e6`.
//! * `FUN_1098_015b(queue)` (HH16.EXE) — the WM_TIMER ~30fps tick body
//!   (ledger row 28): when the queue's `+4` pending word is not `-1`,
//!   drain `count+1` stride-8 records through `FUN_1000_480f` (6 bytes
//!   each, with the `-2,-2,-2 → 0xfe00` and `0,0,0 → 0x100` sentinel
//!   fixups), reload them from the `FUN_1120_1c90` palette table in two
//!   halves (`[0, half)` and `[0x100-half, count)`), capped at 0x100
//!   records, and dispose the palette (`FUN_1120_1a7a`). Returns whether
//!   any work was done. The `s_Too_many_rects_in_one_time_slice` string
//!   the decomp shows at `:18611` is the NEXT function's trace tag
//!   (Ghidra string-push artifact, maint.rs precedent) — no such check
//!   exists in this body; the cap is the `0x100` record clamp.
//!
//! The seg-1048 text helpers (`FUN_1048_0e4f/0ece/0f50/108f/11e8/1262/1294`)
//! are pure byte transforms and are ported as free functions. Everything
//! that reaches host memory or the engine api table flows through
//! [`Win16Helpers`] with the exact call shapes (see the method docs).
//!
//! Memory model: MAIN16/HH16 far pointers are [`Far`] values
//! (`crate::maint` precedent); the picker latches are the DGROUP words
//! `0x0892`/`0x0894`. Zero render delta: unwired infrastructure — lib.rs
//! gains one `pub mod` line; nothing consumes it.

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp for ledger cross-reference.

use crate::maint::{Far, DGROUP_SEG};

// =====================================================================
// Sources
// =====================================================================
//
// Decomp: decomp/main16_raw.c — 111f :13360-13376, 1150 :13377-14482,
// 08af :12683-12737, 2633 :14656-14690, 254a :14579-14602, 24e6
// :14555-14578, 25a8 :14603-14622, 25e5 :14623-14655, 0c51 (seam)
// :12820-13359, 1048 helpers :10154-10331 (0e4f) / :10301-10331 (108f)
// / :10410-10424 (11e8) / :10480-10500 (1262/1294) / :10213-10296
// (0ece/0f50); 1100 helpers :19508-19703 (0b98/0bb6/0bd4/1aeb/1b5d);
// 1058 getters :11204-11283 (069c/06dc/071c); 1138_0c72 :22072-22108.
// hh16: FUN_1098_015b decomp/hh16_raw.c:18534-18616.
//
// Asm: capstone 16-bit over iso_extract/MAIN16.DLL (seg table entry =
// (cite-0x1000)/8 + 5) and iso_extract/HH16.EXE (entry = (cite-0x1000)/8
// + 1; seg 1098 = entry 20, file 0x3bc00). NE relocations live after the
// segment data (8-byte <BBHHH> records, tf&4 = import); every relocated
// `lcall 0,0xffff` below is resolved through them (fixup offset = the
// call's offset-word address). Bodies: 1080:0x111f-0x114f, 0x1150-0x23d5,
// 0x08af-0x09d2, 0x2633-0x26ae, 0x254a-0x25a7, 0x24e6-0x2549,
// 0x25a8-0x25e4, 0x25e5-0x2632; 1048:0x0e4f-0x0e97, 0x0ece-0x0f4c,
// 0x0f50-0x0fcc, 0x108f-0x10fa, 0x11a9-0x11e7, 0x11e8-0x1207,
// 0x1262-0x1293, 0x1294-0x12cc; 1100:0x1aeb-0x1b5c, 0x1b5d-0x1b98,
// 0x0b98/0x0bb6/0x0bd4 trampolines; 1058:0x069c/0x06dc/0x071c;
// 1138:0x0c72; hh16 1098:0x015d-0x03a8, 1000:0x480f-0x4828 (far copy,
// CX bytes, (src, dst) order — `lds si,[bp+6]; les di,[bp+0xa]`).

/// MAIN16 api-table base: the DGROUP far-ptr slot `DAT_11c0_4f0c`
/// (`les bx, ptr [0x4f0c]; lcall es:[bx+off]` at every site below).
pub const API_TABLE_SLOT: u16 = 0x4f0c;

/// api+0x4c8 — `FUN_1080_254a`'s display call
/// (asm 1080:0x256e `lcall es:[bx+0x4c8]`, args `(id, text off, text seg,
/// timeout dword)`; handler unrecovered).
pub const API_DISPLAY_4C8: u16 = 0x4c8;
/// api+0x4cc — the thing-entry name fill: `(id, index, ss:dest off,
/// ss:dest seg, 0x100 size)` in `FUN_1080_24e6` (asm 0x250e) and the
/// `(id, index, ss:&flag, ss, 0x100)` probe in `FUN_1080_25e5`
/// (asm 0x2615); handler unrecovered.
pub const API_ENTRY_FILL_4CC: u16 = 0x4cc;
/// api+0x54c — the empty-fill error pop (asm 0x258b / 0x2528+).
pub const API_ERROR_54C: u16 = 0x54c;
/// api+0x55c — the one-word-arg query behind `FUN_1080_25a8`
/// (`push n; lcall es:[bx+0x55c]`, asm 0x25cf) and `FUN_1080_08af`'s
/// head/loop (`push 4` / `push di`, asm 0x0903 / 0x094b); the DI
/// register carries the caller's context word. Handler unrecovered.
pub const API_QUERY_55C: u16 = 0x55c;
/// api+0x580 — the 32-bit tick source of the two carousels
/// (`lcall es:[bx+0x580]` → dx:ax, asm 0x2655 / 0x0939); DI/SI carry
/// (id, latch). Handler unrecovered.
pub const API_TICK_580: u16 = 0x580;

/// The carousel budget: `t0 + 0x3c` ticks (asm 0x2688 / 0x0972
/// `add edx,0x3c`) — 60 ticks at the api+0x580 rate.
pub const CAROUSEL_TICKS: u32 = 0x3c;

/// FUN_1080_24e6's fill size (asm 0x2695 `push 0x100`; api arg 5).
pub const NAME_BUF_LEN: usize = 0x100;

/// FUN_1098_015b's record cap (asm 0x026e `cmp word [bp-4],0x100`).
pub const TIMER_RECORD_CAP: u16 = 0x100;

/// FUN_1098_015b's stride-8 record field count (asm 0x022f
/// `mov cx,3; rep movsw` — three words per record).
pub const TIMER_RECORD_WORDS: usize = 3;

// =====================================================================
// Win16Helpers — the host seam
// =====================================================================

/// The external surface of the five bodies. Everything that leaves the
/// ported control flow is here, one method per callee shape, each doc
/// carrying its asm cite. Unrecovered handlers (api slots) are modeled
/// per the dispatch.rs house style: exact stack/register shape, host
/// decides semantics.
pub trait Win16Helpers {
    // ---- far memory primitives (the `les bx, es:[bx+disp]` shapes) ----

    /// Read a far-pointer field: the `les bx, ptr es:[bx+disp]` loads
    /// (08af 0x08e2 `es:[bx+6]`; 1150 0x118c; 08af 0x0913 `es:[bx+0x220]`).
    /// `None` models a null far deref (the binary faults; fault-guard).
    fn far_field_read(&mut self, at: Far, disp: u16) -> Option<Far>;

    /// Read a word through a far pointer (`mov ax, es:[bx+disp]` —
    /// 1150 0x13e9 `+0x29`, 0x141d `+0x20`, 0x1451 `+0x3e`, 0x14af
    /// `+0x17`, 0x1190 `+0x26`; 08af 0x08f6/0x0920 `+0x20/+0x24`).
    fn far_word_read(&mut self, at: Far) -> Option<u16>;

    /// Write a word through a far pointer — the 1150 tail stores
    /// (`mov es:[bx], ax`, 0x2311 / 0x2349 / 0x23b6) into the thing's
    /// `+0x18..` current-selection and `+0x11c..` committed arrays.
    fn far_word_write(&mut self, at: Far, v: u16);

    /// `FUN_1000_480f(src, dst, cx)` — far block copy, CX bytes,
    /// (src, dst) order (hh16 1000:0x480f-0x4828). The port receives the
    /// copied bytes as the drain's local buffer.
    fn far_copy_480f(&mut self, src: Far, len: u16) -> Vec<u8>;

    // ---- MAIN16 → HH16 api table (DAT_11c0_4f0c slots) ----

    /// api+0x4cc fill: copy the thing's entry-name into `buf` (≤ 0x100
    /// bytes, asm 0x250e); returns whether the buffer came back non-empty
    /// is the CALLER's check — the api has no flag here.
    fn api_entry_fill_4cc(&mut self, id: u16, index: u16, buf: &mut [u8]);

    /// api+0x4cc probe (the `FUN_1080_25e5` shape, asm 0x2615): the same
    /// handler with `ss:&flag` as the dest; the port models the observable
    /// — the flag byte (`cmp byte [bp-0x102],0`, 0x261e).
    fn api_entry_probe_4cc(&mut self, id: u16, index: u16) -> bool;

    /// api+0x4c8 display (asm 0x256e): `(id, text off, text seg, timeout
    /// dword)`. Handler unrecovered.
    fn api_display_4c8(&mut self, id: u16, text: Far, timeout: u32);

    /// api+0x54c error pop (asm 0x258b: `push di; push si; push ds; push
    /// 0xee9; lcall es:[bx+0x54c]` → args `(0xee9, DS, id, index)`;
    /// 24e6's twin pushes 0xeeb at 0x2528). Handler unrecovered.
    fn api_error_54c(&mut self, tag: u16, id: u16, index: u16);

    /// api+0x55c query: one stack word (`stack`) + the caller's DI in
    /// `di`; returns ax. Callers: 25a8 (di = the carousel's context id,
    /// stack = the 25e5 count, asm 0x25cf); 08af head (`di` =
    /// obj+0x20 word, stack = 4, asm 0x0903) and loop (stack = di,
    /// asm 0x094b). Handler unrecovered.
    fn api_query_55c(&mut self, di: u16, stack: u16) -> i16;

    /// api+0x580 tick: DI = the picker id, SI = the latch/candidate;
    /// returns dx:ax as u32 (asm 0x2655 / 0x0939). Handler unrecovered;
    /// the carousels only compare successive reads against `t0 + 60`.
    fn api_tick_580(&mut self, di: u16, si: u16) -> u32;

    // ---- cross-segment callees ----

    /// `FUN_1138_0c72(name far)` (main16_raw.c:22072-22108): resolve a
    /// thing by its `thing+8` far name through `FUN_1148_1db5`; returns
    /// the result record's far ptr (the caller reads `+6`).
    fn find_thing_0c72(&mut self, name: Far) -> Option<Far>;

    /// `FUN_10b8_0ec1(roster far, index)` — RefArrayBase fetch
    /// (hwh-assets::db law: `+0x04` count, `+0x08` entries, stride 4;
    /// `Bad_index_for_RefArrayBase` on overflow). `None` = the bad-index
    /// abort path (the binary traces and walks on into a fault;
    /// fault-guard).
    fn roster_entry_0ec1(&mut self, roster: Far, index: u32) -> Option<Far>;

    /// The seg-1100 string object's vtable+4 slot (`les bx,
    /// ptr es:[bx]; lcall es:[bx+4]` with `(this, dword index)` —
    /// 1150 0x124f / 0x127c / 0x12f9 / 0x134a / 0x137d): far ptr to the
    /// i-th byte of the owner string. `None` = out of range (the binary
    /// reads adjacent memory; the port stops the walk there — fault-guard).
    fn string_char_1100(&mut self, owner: Far, index: u32) -> Option<u8>;

    /// The seg-1100 String's length field (`*(u32*)(owner + 4)`) — the
    /// `FUN_1100_1b5d` "Looking beyond ends" guard reads it
    /// (main16_raw.c:19690).
    fn string_len_1100(&mut self, owner: Far) -> Option<u32>;

    /// `FUN_1108_10a6(dialog, text far)` — set the dialog's text line
    /// from a far string (asm 0x22d2-0x22dd path: the pronoun literals,
    /// the record-field arms).
    fn dialog_set_text_far_10a6(&mut self, dialog: Far, text: Far);

    /// `FUN_1108_10a6(dialog, ss:buf)` — the stack-buffer path
    /// (asm 0x23b9-0x23ca: the tail's 0x100-byte `FUN_1080_24e6` fill).
    fn dialog_set_text_local_10a6(&mut self, dialog: Far, text: &[u8]);

    /// `FUN_10e0_1a6d(tag, ctx far)` — the shell trace sink
    /// (asm 0x253d / 0x259c: `push ds; push imm; ... lcall 10e0:1a6d`).
    fn trace_1a6d(&mut self, tag: u16, ctx: Far);

    // ---- DGROUP picker latches ----

    /// `DAT_11c0_0892` — the character-picker latch (08af reads it at
    /// 0x0931/0x0956 and stores 0x097b).
    fn picker_0892(&mut self) -> u16;
    /// Store `DAT_11c0_0892` (asm 0x097b `mov word [0x892], si`).
    fn set_picker_0892(&mut self, v: u16);
    /// `DAT_11c0_0894` — the voice-picker latch (2633: 0x264d / 0x266c /
    /// 0x2691).
    fn picker_0894(&mut self) -> u16;
    /// Store `DAT_11c0_0894` (asm 0x2691).
    fn set_picker_0894(&mut self, v: u16);

    // ---- HH16 timer-tick (FUN_1098_015b) hooks ----

    /// `FUN_1120_1c90(&out)` — the palette table (hh16_raw.c; asm
    /// 0x0242-0x024f): returns the table's far identity, its bytes
    /// (4-byte stride records, the body reads bytes +4/+5/+6 of each)
    /// and the `out` word the callee stores through the ss pointer
    /// (the half-count the reload loops use).
    fn palette_1c90(&mut self) -> (Far, Vec<u8>, i16);
    /// `FUN_1120_1a7a(palette far)` — dispose the palette table
    /// (asm 0x0389-0x0394; the decomp's "Too_many_rects" string there is
    /// the next function's trace tag, not an argument).
    fn dispose_palette_1a7a(&mut self, table: Far);

    /// `FUN_1080_0c51(thing, dialog, text)` — the cast-field menu
    /// open (main16_raw.c:12820-13359; 08af tail asm 0x09a9-0x09c7,
    /// 12 bytes: three far ptrs). The body is outside this slice; the
    /// hook models the call. Default: no-op.
    fn menu_open_0c51(&mut self, thing: Far, dialog: Far, text: Far) {
        let _ = (thing, dialog, text);
    }
}

// =====================================================================
// FUN_1080_111f — About text normalization (rows 119)
// =====================================================================

/// `FUN_1048_0e4f(ch)` — sentence-break char: `: ! , . ; ?` → 1
/// (main16_raw.c:10175-10200; asm 1048:0x0e4f-0x0e97, the cmp chain
/// 0x3a/0x21/0x2c/0x2e/0x3b/0x3f).
fn is_sentence_break_0e4f(ch: u8) -> bool {
    matches!(ch, b':' | b'!' | b',' | b'.' | b';' | b'?')
}

/// `FUN_1048_11e8(ch)` — is ASCII digit (main16_raw.c:10410-10424;
/// asm 0x11e8: `(ch - 0x30) < 10`).
fn is_digit_11e8(ch: u8) -> bool {
    ch.wrapping_sub(b'0') < 10
}

/// `FUN_1048_1262(ch)` — is lowercase `a..z` (main16_raw.c:10480-10499).
fn is_lower_1262(ch: u8) -> bool {
    ch > b'`' && ch < b'{'
}

/// `FUN_1048_1294(ch)` — uppercase if lowercase, else unchanged
/// (main16_raw.c:10480-10500; asm 0x1294: `if lower: ch -= 0x20`).
fn to_upper_1294(ch: u8) -> u8 {
    if is_lower_1262(ch) {
        ch - 0x20
    } else {
        ch
    }
}

/// `FUN_1048_108f(ch, prev, latch)` → the next latch. `!`/`:`/`?` end a
/// sentence; `.` ends one only when `prev != '.'`; `"`, space and the
/// high dashes `0xd2/0xd3` pass the latch through; everything else
/// clears it (main16_raw.c:10301-10331; asm 0x108f-0x10fa, AL return).
fn sentence_flag_108f(ch: u8, prev: u8, latch: bool) -> bool {
    match ch {
        b'!' | b':' | b'?' => true,
        b'.' => prev != b'.',
        0x22 | b' ' | 0xd2 | 0xd3 => latch,
        _ => false,
    }
}

/// `FUN_1048_0ece(text)` — capitalize the first letter of every sentence,
/// in place (main16_raw.c:10213-10257; asm 0x0ece-0x0f4c). The latch
/// starts set; on a latched char `FUN_1048_1294` folds it and the result
/// is written back (`mov es:[bx], al`, 0x0f09 — the decomp's `= uVar1`
/// lost the AL return); the latch updates through `FUN_1048_108f(ch,
/// prev, latch)` (0x0f2d-0x0f47).
fn capitalize_sentences_0ece(text: &mut [u8]) {
    let mut latch = true;
    for i in 0..text.len() {
        if latch {
            let up = to_upper_1294(text[i]);
            text[i] = up;
        }
        let prev = if i < 1 { 0 } else { text[i - 1] };
        latch = sentence_flag_108f(text[i], prev, latch);
    }
}

/// `FUN_1048_0f50(text)` — delete every space that precedes a
/// sentence-break char, in place (main16_raw.c:10259-10296; asm
/// 0x0f50-0x0fcc). For each `i` with `0e4f(text[i])`: `k = 1; while
/// (k <= i && text[i-k] == ' ') { shift-left-delete text[i-k]; k++ }`
/// (asm 0x0f84-0x0fb2: `mov di,1` … `inc di`, the inner copy at
/// 0x0f92-0x0fab).
fn collapse_space_before_punct_0f50(text: &mut [u8]) {
    for i in 0..text.len() {
        if !is_sentence_break_0e4f(text[i]) {
            continue;
        }
        let mut k: usize = 1;
        while k <= i && text[i - k] == b' ' {
            let s = i - k;
            let mut j = s;
            while j + 1 < text.len() && text[j] != 0 {
                text[j] = text[j + 1];
                j += 1;
            }
            if j < text.len() {
                text[j] = 0;
            }
            k += 1;
        }
    }
}

/// `FUN_1080_111f(text)` (asm 1080:0x111f-0x114f): `FUN_1048_0f50(text)`
/// (call 0x112b, fixup 0x112c) then `FUN_1048_0ece(text)` (0x1144, fixup
/// 0x1145), both with the single far arg `[bp+0xa/0xc]`. The text
/// buffer is NUL-terminated storage in the original; the port takes the
/// filled slice (trailing NUL included or not — the loops stop at the
/// first NUL).
pub fn FUN_1080_111f(text: &mut [u8]) {
    let end = text.iter().position(|&b| b == 0).unwrap_or(text.len());
    let (live, _tail) = text.split_at_mut(end);
    collapse_space_before_punct_0f50(live);
    capitalize_sentences_0ece(live);
}

// =====================================================================
// FUN_1080_25e5 / FUN_1080_25a8 / FUN_1080_24e6 — picker primitives
// =====================================================================

/// `FUN_1080_25e5(id)` → the count of valid voice entries (asm
/// 1080:0x25e5-0x2632; decomp :14623-14655). The asm is a do-while: the
/// probe for `si` runs FIRST, then `si` increments and the flag is
/// tested (`jmp 0x261e` enters the body on the initial flag=1); return
/// `si - 2` — the highest 1-based index that probed true, `0xffff`
/// (`1 - 2` word wrap) when the first probe misses.
pub fn voice_count_25e5(shell: &mut dyn Win16Helpers, id: u16) -> u16 {
    let mut si: u16 = 1;
    loop {
        let ok = shell.api_entry_probe_4cc(id, si);
        si = si.wrapping_add(1);
        if !ok {
            break;
        }
    }
    si.wrapping_sub(2)
}

/// `FUN_1080_25a8(id, di)` → `api_55c(di, voice_count_25e5(id)) + 1`
/// (asm 1080:0x25a8-0x25e4: `push [bp+6]; call 25e5; push [bp-6]; lcall
/// es:[bx+0x55c]; inc ax`). `di` is the caller's live DI (2633 keeps the
/// picker id there).
pub fn next_index_25a8(shell: &mut dyn Win16Helpers, id: u16, di: u16) -> u16 {
    let count = voice_count_25e5(shell, id);
    shell.api_query_55c(di, count).wrapping_add(1) as u16
}

/// `FUN_1080_24e6(id, index, buf)` (asm 1080:0x24e6-0x2549; decomp
/// :14555-14578): fill `buf` through api+0x4cc `(id, index, ss:buf,
/// 0x100)`, then if the buffer is empty raise the error path
/// (api+0x54c `0xeeb` + trace `0xee7`, asm 0x2526-0x2544). The `text`
/// far ptr the caller passes is the buffer's home; the port models the
/// fill into `buf`.
pub fn show_entry_name_24e6(shell: &mut dyn Win16Helpers, id: u16, index: u16, buf: &mut [u8]) {
    shell.api_entry_fill_4cc(id, index, buf);
    if buf.first().copied().unwrap_or(0) == 0 {
        shell.api_error_54c(0xeeb, id, index);
        shell.trace_1a6d(0xee7, Far { off: 0x0, seg: DGROUP_SEG });
    }
}

/// `FUN_1080_254a(thing, id, text, timeout)` (asm 1080:0x254a-0x25a7;
/// decomp :14579-14602): api+0x4c8 `(id, text, timeout)`; on an empty
/// text far ptr the error path (api+0x54c `0xee9` + trace `0xf08`,
/// asm 0x2586-0x25a0).
pub fn show_message_254a(shell: &mut dyn Win16Helpers, id: u16, text: Far, timeout: u32) {
    shell.api_display_4c8(id, text, timeout);
    if text == Far::NULL {
        shell.api_error_54c(0xee9, id, 0);
        shell.trace_1a6d(0xf08, Far { off: 0x0, seg: DGROUP_SEG });
    }
}

// =====================================================================
// FUN_1080_08af — character-picker click (row 118)
// =====================================================================

/// `FUN_1080_08af(thing, dialog)` (asm 1080:0x08af-0x09d2; decomp
/// :12683-12737). `thing` is the far record arg1; `dialog` is arg2
/// (the `[bp+0xa/0xc]` far pair threaded to `FUN_1080_0c51`).
///
/// Flow (byte-exact):
///   1. `res = FUN_1138_0c72(*(far*)(thing+8))` (asm 0x08c9-0x08d6);
///   2. `obj2 = *(far*)(res + 6)` (0x08e2-0x08ea);
///   3. `di = *(u16*)(obj2 + 0x20)` (0x08f6); `api_55c(di, 4) == 1` →
///      `obj2 = *(far*)(thing + 0x220)` (0x08fd-0x0919);
///   4. `base = *(u16*)(obj2 + 0x24) * 100` (0x0920-0x0927);
///   5. carousel (0x0931-0x097b): `si = latch_0892; t0 = api_580(di, si);
///      loop { si = api_55c(di, di) + 1; if si != latch_0892 break; if
///      api_580(di, si) >= t0 + 60 break; } latch_0892 = si`;
///   6. `FUN_1080_254a(thing, base + si + 0x2710, *(far*)(thing+0x228),
///      2000)` (0x097f-0x09a6);
///   7. `FUN_1080_0c51(thing, dialog, *(far*)(thing+0x228))`
///      (0x09a9-0x09c7).
pub fn FUN_1080_08af(shell: &mut dyn Win16Helpers, thing: Far, dialog: Far) {
    // 1-2. find the thing by its +8 name far field; obj2 = res+6 field.
    let name = match shell.far_field_read(thing, 8) {
        Some(f) => f,
        None => return, // fault-guard: the binary faults on the null name
    };
    let res = match shell.find_thing_0c72(name) {
        Some(f) => f,
        None => return, // fault-guard
    };
    let mut obj2 = match shell.far_field_read(res, 6) {
        Some(f) => f,
        None => return, // fault-guard
    };
    // 3.
    let di = match shell.far_word_read(obj2.disp(0x20)) {
        Some(w) => w,
        None => return, // fault-guard
    };
    if shell.api_query_55c(di, 4) == 1 {
        obj2 = match shell.far_field_read(thing, 0x220) {
            Some(f) => f,
            None => return, // fault-guard
        };
    }
    // 4.
    let base: u16 = match shell.far_word_read(obj2.disp(0x24)) {
        Some(w) => w.wrapping_mul(100),
        None => return, // fault-guard
    };
    // 5. the carousel (identical shape to FUN_1080_2633's loop).
    let latch = shell.picker_0892();
    let t0 = shell.api_tick_580(di, latch);
    let mut si;
    loop {
        si = shell.api_query_55c(di, di).wrapping_add(1) as u16;
        if si != latch {
            break;
        }
        if shell.api_tick_580(di, si).wrapping_sub(t0) >= CAROUSEL_TICKS {
            break;
        }
    }
    shell.set_picker_0892(si);
    // 6.
    let text = match shell.far_field_read(thing, 0x228) {
        Some(f) => f,
        None => return, // fault-guard
    };
    let id = base.wrapping_add(si).wrapping_add(0x2710);
    show_message_254a(shell, id, text, 2000);
    // 7.
    shell.menu_open_0c51(thing, dialog, text);
}

// =====================================================================
// FUN_1080_2633 — voice-picker carousel (row 117)
// =====================================================================

/// `FUN_1080_2633(text, id)` (asm 1080:0x2633-0x26ae; decomp
/// :14656-14690). `text` is the far name buffer `[bp+6/8]`, `id` is
/// `[bp+0xa]` (loaded into DI, 0x2647).
///
/// Flow: `si = latch_0894; t0 = api_580(id, si); loop { si =
/// FUN_1080_25a8(id, id); if si != latch_0894 break; if api_580(id, si)
/// >= t0 + 60 break; } latch_0894 = si; FUN_1080_24e6(id, si, text,
/// 0x100)`.
pub fn FUN_1080_2633(shell: &mut dyn Win16Helpers, text: Far, id: u16) {
    let latch = shell.picker_0894();
    let t0 = shell.api_tick_580(id, latch);
    let mut si;
    loop {
        si = next_index_25a8(shell, id, id);
        if si != latch {
            break;
        }
        if shell.api_tick_580(id, si).wrapping_sub(t0) >= CAROUSEL_TICKS {
            break;
        }
    }
    shell.set_picker_0894(si);
    let mut buf = [0u8; NAME_BUF_LEN];
    show_entry_name_24e6(shell, id, si, &mut buf);
    shell.dialog_set_text_local_10a6(text, &buf);
}

// =====================================================================
// FUN_1080_1150 — the cast-field command parser (row 116)
// =====================================================================

/// The trailing-run separator bytes (asm 0x128b/0x12b1/0x12d7/0x1308/
/// 0x1333/0x135c compares against `0xffd7/0xffc2/0xffac`): skipped in
/// both digit loops; the LAST char of the line selects the tail mode
/// (`0xd7` → keep-current, `0xc2|0xac` → cycle-different, else fresh).
pub const SEP_D7: u8 = 0xd7;
/// See [`SEP_D7`].
pub const SEP_C2: u8 = 0xc2;
/// See [`SEP_D7`].
pub const SEP_AC: u8 = 0xac;

/// The seg-1100 SubString the body works on (fields per `FUN_1100_1b5d`
/// / `FUN_1100_1aeb`, main16_raw.c:19648-19703): `+4` length (dword),
/// `+8` owner far, `+0xc` start (dword), `+0x10` cursor (dword).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct SubStr {
    pub owner: Far,
    pub start: u32,
    pub len: u32,
    pub cursor: u32,
}

impl SubStr {
    /// `FUN_1100_1b5d(sub, delta)` — advance the cursor by a signed
    /// delta (main16_raw.c:19677-19703; asm 1100:0x1b5d-0x1b98): the
    /// "Looking beyond ends in SubString" guard fires when
    /// `owner_len < cursor + delta` or `cursor + delta == 0`; otherwise
    /// `cursor += delta; cursor = max(cursor, start); len = cursor -
    /// start`. Returns `false` on the guard (the binary traces through
    /// `FUN_10e0_1a6d` and skips the update).
    pub fn advance_1b5d(&mut self, shell: &mut dyn Win16Helpers, delta: i32) -> bool {
        let target = (self.cursor as i64) + (delta as i64);
        let owner_len = match shell.string_len_1100(self.owner) {
            Some(l) => l as i64,
            None => return false, // fault-guard
        };
        if owner_len < target || target == 0 {
            shell.trace_1a6d(0, Far { off: 0x235d, seg: DGROUP_SEG });
            return false;
        }
        self.cursor = target as u32;
        if (self.cursor as i64) < self.start as i64 {
            self.cursor = self.start;
        }
        self.len = self.cursor - self.start;
        true
    }
}

/// `FUN_1000_0f52(s)` — strlen (main16_raw.c:1217-1246).
fn strlen_0f52(s: &[u8]) -> u16 {
    s.iter().position(|&b| b == 0).unwrap_or(s.len()) as u16
}

/// `FUN_1000_0f76(a, b, n)` — bounded compare of `min(n, strlen(b))`
/// bytes (main16_raw.c:1247-1290): the first difference, as
/// `a[m-1] - b[m-1]`.
fn strncmp_0f76(a: &[u8], b: &[u8], n: u16) -> i32 {
    let m = (n as usize).min(b.iter().position(|&c| c == 0).unwrap_or(b.len()));
    for i in 0..m {
        if a[i] != b[i] {
            return a[i] as i32 - b[i] as i32;
        }
    }
    0
}

/// `FUN_1100_1aeb(sub, literal)` — the keyword compare
/// (main16_raw.c:19648-19676; asm 1100:0x1aeb-0x1b5c): `strlen(lit) ==
/// sub.len` and the bounded compare of the substring bytes against the
/// literal is zero. `bytes` is the substring content read through the
/// owner string (`FUN_1000_0f76(s1 = owner.data + start, s2 = lit,
/// n = len)`).
fn str_eq_1aeb(literal: &[u8], bytes: &[u8]) -> bool {
    if strlen_0f52(literal) as u32 != bytes.len() as u32 {
        return false;
    }
    strncmp_0f76(bytes, literal, bytes.len() as u16) == 0
}

/// Where a display arm's text far ptr comes from (all resolve through
/// [`Win16Helpers::far_field_read`]):
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum TextSrc {
    /// A displacement off the RefArray record `ra` — Scene/Setting `+0x8`
    /// (asm 0x1644 `es:[bx+8]`), Name `+0x21` (0x169f `add dx,0x19` then
    /// the `+8` push pair 0x16ab/0x16af), Mood `+0x16` (0x1c2f
    /// `add dx,0xe` + the `+8` push pair 0x1c3b/0x1c3f).
    Rec(u16),
    /// A displacement off the `FUN_1058_069c` sub-record
    /// (`ra.disp(0x45)`): RoleTitle `+0x16` (the `FUN_1100_0b98` `+0xe`
    /// adjust, asm 0x16d3, plus `+8`), RoleTitlePlural/RolePluralTitle
    /// `+0x26` (`FUN_1100_0bb6` `+0x1e`, asm 0x1721), RoleField `+0x36`
    /// (`FUN_1100_0bd4` `+0x2e`, asm 0x1759).
    Rec69c(u16),
    /// A displacement off the `FUN_1058_06dc` sub-record
    /// (`ra.disp(0x49)`): HobbyField `+0x36` (`FUN_1088_1e42` `+0x2e`,
    /// asm 0x1993), HobbyTitlePlural/HobbyPluralTitle `+0x26`
    /// (`FUN_1088_1e24` `+0x1e`, asm 0x19e1), HobbyTitle `+0x16`
    /// (`FUN_1088_1e06` `+0xe`, asm 0x1a19). The 1e06/1e24/1e42 trio is
    /// the HBBY-class tagged accessors (DB type 6, `FUN_1088_1d63`; the
    /// HBBY Read `FUN_1088_1c5f` fills exactly +0xe/+0x1e/+0x2e with the
    /// stream's counted sub-blocks — Seg1088Maps decode), and this body
    /// applies them to the `ra+0x49` record as pure offset math
    /// (hwh-assets::db :14828-14861).
    Rec6dc(u16),
}

/// Which fetched word multiplies a field arm's sprite-id family.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum MulSrc {
    /// `*(u16*)(get_71c(ra) + 0x20)` — asm 0x140d/0x141d-0x1421
    /// (`get_71c` = the far ptr at `ra+0x55`, main16_raw.c:11260-11283).
    M2c,
    /// `*(u16*)(ra.disp(0x45) + 0x3e)` — `FUN_1058_069c`
    /// (main16_raw.c:11204-11222), asm 0x1441/0x1451-0x1455.
    M36,
    /// `*(u16*)(ra.disp(0x49) + 0x3e)` — `FUN_1058_06dc`
    /// (main16_raw.c:11232-11250), asm 0x1475.
    M40,
    /// `*(u16*)(ra + 0x17) * 10` — asm 0x14af-0x14b3 (`imul ax,ax,0xa`).
    M42,
    /// `*(u16*)(obj2 + 0x26) * 10` — the head value (asm 0x1190-0x1197),
    /// also `[bp-0x18]`; drives the Setting/Scene 0x4001-0x4004 family.
    Base18,
}

/// One compare-chain row: match ANY of `lits` (DGROUP offsets, in chain
/// order) → run the arm. The rows are in exact compare-chain order
/// (first match wins), transcribed from the asm walk.
struct Row {
    lits: &'static [u16],
    kind: Kind,
}

enum Kind {
    /// Pronoun arms: display the gender-selected DGROUP literal through
    /// `FUN_1108_10a6` and return (the tail's id word stays 0, asm
    /// 0x14fb-0x152a / 0x156f-0x159e / 0x15e3-0x1612: `g == 1` → picks.0,
    /// `g == 2` → picks.1, else picks.2).
    Pronoun([(i16, u16); 2], u16),
    /// Display `far_field_read(base.disp(disp))` through 10a6 and return
    /// (the `jmp 0x22d2` arms).
    Text(TextSrc),
    /// The field arms: `id = mul()*10 + base` ([bp-8]), the current-array
    /// displacement `cur` and the committed-array displacement `dest`
    /// ([bp-0xc/0xe] and [bp-0x10/0x12]), then the three-mode tail at
    /// `0x22e0`.
    Field(MulSrc, u16, u16, u16),
}

/// The keyword table. Literals are byte-exact DGROUP contents — note the
/// combined forms `"SheHe"`, `"HeShe"`, `"HerHis"`, … are single
/// NUL-terminated literals in the pool (file 0x8c000+), and
/// `FUN_1100_1aeb`'s length gate only matches the full literal.
const ROWS: &[Row] = &[
    // 0x14b9/0x14cf/0x14e5 → tail 0x14fb-0x152a
    Row { lits: &[0x8e6, 0x8e9, 0x8ef], kind: Kind::Pronoun([(1, 0x8f5), (2, 0x8f8)], 0x8fc) },
    // 0x152d/0x1543/0x1559 → 0x156f-0x159e
    Row { lits: &[0x8ff, 0x903, 0x90a], kind: Kind::Pronoun([(1, 0x911), (2, 0x915)], 0x919) },
    // 0x15a1/0x15b7/0x15cd → 0x15e3-0x1612
    Row { lits: &[0x91d, 0x921, 0x928], kind: Kind::Pronoun([(1, 0x92f), (2, 0x933)], 0x937) },
    // 0x1615/0x162b → the 0x1641 record-field arm
    Row { lits: &[0x93a, 0x940], kind: Kind::Text(TextSrc::Rec(0x8)) },
    // 0x1663 → 0x1679-0x16af (add dx,0x19 then +8 → +0x21)
    Row { lits: &[0x948], kind: Kind::Text(TextSrc::Rec(0x21)) },
    // 0x16b6 → 0x16cc (0xb98 +0xe, then +8 → +0x16 on the 69c rec)
    Row { lits: &[0x94d], kind: Kind::Text(TextSrc::Rec69c(0x16)) },
    // 0x16ee/0x1704 → 0x171a (0xbb6 +0x1e, then +8 → +0x26)
    Row { lits: &[0x957, 0x967], kind: Kind::Text(TextSrc::Rec69c(0x26)) },
    // 0x173c → 0x1752 (0xbd4 +0x2e, then +8 → +0x36)
    Row { lits: &[0x977], kind: Kind::Text(TextSrc::Rec69c(0x36)) },
    // 0x1774/0x178a → 0x17a0 (m36*10 + 0x3e9)
    Row { lits: &[0x981, 0x98a], kind: Kind::Field(MulSrc::M36, 0x3e9, 0x18, 0x11c) },
    // 0x17ce/0x17e4/0x17fa → 0x1810 (m36*10 + 0x3ea)
    Row { lits: &[0x996, 0x9a2, 0x9b1], kind: Kind::Field(MulSrc::M36, 0x3ea, 0x18, 0x11c) },
    // 0x183e/0x1854/0x186a → 0x18c5 (m36*10 + 0x3eb)
    Row { lits: &[0x9c0, 0x9d3, 0x9e6], kind: Kind::Field(MulSrc::M36, 0x3eb, 0x2c, 0x130) },
    // 0x1880/0x1896/0x18ac → 0x194b's family (m36*10 + 0x3ec)
    Row { lits: &[0x9f1, 0xa02, 0xa13], kind: Kind::Field(MulSrc::M36, 0x3ec, 0x2c, 0x130) },
    // 0x18f0/0x1906/0x191c/0x1932 → 0x1955's tail build (m36*10 + 0x3ec,
    // cur 0x2c, dest 0x130 — the second 0x3ec arm; asm 0x195a `add dx,0x2c`)
    Row { lits: &[0xa1c, 0xa2d, 0xa3e, 0xa4d], kind: Kind::Field(MulSrc::M36, 0x3ec, 0x2c, 0x130) },
    // 0x1976 → 0x198c (1e42 on the 6dc rec, +8 → +0x36)
    Row { lits: &[0xa5c], kind: Kind::Text(TextSrc::Rec6dc(0x36)) },
    // 0x19ae/0x19c4 → 0x19da (1e24, +0x26)
    Row { lits: &[0xa67, 0xa78], kind: Kind::Text(TextSrc::Rec6dc(0x26)) },
    // 0x19fc → 0x1a12 (1e06, +0x16)
    Row { lits: &[0xa89], kind: Kind::Text(TextSrc::Rec6dc(0x16)) },
    // 0x1a34/0x1a4a → 0x1a60 (m40*10 + 0x7d1)
    Row { lits: &[0xa94, 0xa9e], kind: Kind::Field(MulSrc::M40, 0x7d1, 0x40, 0x144) },
    // 0x1a8e/0x1aa4/0x1aba → 0x1ad3 (m40*10 + 0x7d2)
    Row { lits: &[0xaab, 0xab8, 0xac8], kind: Kind::Field(MulSrc::M40, 0x7d2, 0x40, 0x144) },
    // 0x1afe..0x1b6c → 0x1b85 (m40*10 + 0x7d3, the LAB_1b82 pair)
    Row { lits: &[0xad8, 0xaec, 0xb00, 0xb0c, 0xb1e, 0xb30], kind: Kind::Field(MulSrc::M40, 0x7d3, 0x54, 0x158) },
    // 0x1b8d..0x1bcf → 0x1be8 (m40*10 + 0x7d4)
    Row { lits: &[0xb3a, 0xb4c, 0xb5e, 0xb6e], kind: Kind::Field(MulSrc::M40, 0x7d4, 0x54, 0x158) },
    // 0x1c13 → 0x1c2b (record +0x16 text)
    Row { lits: &[0xb7e], kind: Kind::Text(TextSrc::Rec(0x16)) },
    // 0x1c46 → 0x1c5f (m2c*10 + 0xbb9)
    Row { lits: &[0xb83], kind: Kind::Field(MulSrc::M2c, 0xbb9, 0x68, 0x16c) },
    // 0x1c8a → 0x1ca3 (0xbba)
    Row { lits: &[0xb8a], kind: Kind::Field(MulSrc::M2c, 0xbba, 0x7c, 0x180) },
    // 0x1cce → 0x1ce7 (0xbbb)
    Row { lits: &[0xb9c], kind: Kind::Field(MulSrc::M2c, 0xbbb, 0x90, 0x194) },
    // 0x1d13 → 0x1d2c (0xbbc)
    Row { lits: &[0xbac], kind: Kind::Field(MulSrc::M2c, 0xbbc, 0xa4, 0x1a8) },
    // 0x1d58 → 0x1d71 (0xbbd)
    Row { lits: &[0xbbf], kind: Kind::Field(MulSrc::M2c, 0xbbd, 0xb8, 0x1bc) },
    // 0x1d9d/0x1db3/0x1dc9/0x1ddf → 0x1df4-ish (base18 + 0xfa1)
    Row { lits: &[0xbd0, 0xbdc, 0xbeb, 0xbf5], kind: Kind::Field(MulSrc::Base18, 0xfa1, 0xcc, 0x1d0) },
    // 0x1e21/0x1e39/0x1e51/0x1e67/0x1e7d/0x1e93/0x1ea9/0x1ebf → 0x1e0b
    // (base18 + 0xfa2)
    Row { lits: &[0xc02, 0xc11, 0xc23, 0xc30, 0xc40, 0xc4f, 0xc61, 0xc6e], kind: Kind::Field(MulSrc::Base18, 0xfa2, 0xcc, 0x1d0) },
    // 0x1f01..0x1f6f → 0x1eeb (base18 + 0xfa3)
    Row { lits: &[0xc7e, 0xc94, 0xcaa, 0xcb8, 0xccc, 0xce0], kind: Kind::Field(MulSrc::Base18, 0xfa3, 0xe0, 0x1e4) },
    // 0x1fb1/0x1fc7 → 0x1ff3 (base18 + 0xfa4)
    Row { lits: &[0xcec, 0xd00], kind: Kind::Field(MulSrc::Base18, 0xfa4, 0xe0, 0x1e4) },
    // 0x2009..0x204b → 0x2077 (m42*10 + 0x3e9? no — 5001; asm 0x204b arm)
    Row { lits: &[0xd12, 0xd23, 0xd31, 0xd3e], kind: Kind::Field(MulSrc::M42, 0x5001, 0xf4, 0x1f8) },
    // 0x208d..0x212b → 0x2157 (m42*10 + 0x5002)
    Row { lits: &[0xd48, 0xd5c, 0xd6d, 0xd7d, 0xd8a, 0xd9e, 0xdaf, 0xdbf], kind: Kind::Field(MulSrc::M42, 0x5002, 0xf4, 0x1f8) },
    // 0x216d..0x21f3 → 0x221f (m42*10 + 0x5003)
    Row { lits: &[0xdcc, 0xde2, 0xdfa, 0xe12, 0xe22, 0xe36, 0xe4a], kind: Kind::Field(MulSrc::M42, 0x5003, 0x108, 0x20c) },
    // 0x2235..0x228d → 0x22b9 (m42*10 + 0x5004)
    Row { lits: &[0xe56, 0xe6a, 0xe80, 0xe96, 0xea8], kind: Kind::Field(MulSrc::M42, 0x5004, 0x108, 0x20c) },
];

/// The DGROUP literal bytes at `off` (file 0x8c000 pool), for tests and
/// for the pronoun display arms.
pub fn dgroup_literal(off: u16) -> &'static [u8] {
    const POOL: &[(u16, &[u8])] = &[
        (0x8e6, b"He"),
        (0x8e9, b"SheHe"),
        (0x8ef, b"HeShe"),
        (0x8f5, b"he"),
        (0x8f8, b"she"),
        (0x8fc, b"it"),
        (0x8ff, b"His"),
        (0x903, b"HerHis"),
        (0x90a, b"HisHer"),
        (0x911, b"his"),
        (0x915, b"her"),
        (0x919, b"its"),
        (0x91d, b"Him"),
        (0x921, b"HerHim"),
        (0x928, b"HimHer"),
        (0x92f, b"him"),
        (0x933, b"her"),
        (0x937, b"it"),
        (0x93a, b"Scene"),
        (0x940, b"Setting"),
        (0x948, b"Name"),
        (0x94d, b"RoleTitle"),
        (0x957, b"RoleTitlePlural"),
        (0x967, b"RolePluralTitle"),
        (0x977, b"RoleField"),
        (0x981, b"RoleVerb"),
        (0x98a, b"RoleAbility"),
        (0x996, b"RoleVerbing"),
        (0x9a2, b"RoleAbilitying"),
        (0x9b1, b"RoleAbilityIng"),
        (0x9c0, b"RoleSingularObject"),
        (0x9d3, b"RoleObjectSingular"),
        (0x9e6, b"RoleObject"),
        (0x9f1, b"RoleSingularNoun"),
        (0xa02, b"RoleNounSingular"),
        (0xa13, b"RoleNoun"),
        (0xa1c, b"RolePluralObject"),
        (0xa2d, b"RoleObjectPlural"),
        (0xa3e, b"RolePluralNoun"),
        (0xa4d, b"RoleNounPlural"),
        (0xa5c, b"HobbyField"),
        (0xa67, b"HobbyTitlePlural"),
        (0xa78, b"HobbyPluralTitle"),
        (0xa89, b"HobbyTitle"),
        (0xa94, b"HobbyVerb"),
        (0xa9e, b"HobbyAbility"),
        (0xaab, b"HobbyVerbing"),
        (0xab8, b"HobbyAbilityIng"),
        (0xac8, b"HobbyAbilitying"),
        (0xad8, b"HobbySingularObject"),
        (0xaec, b"HobbyObjectSingular"),
        (0xb00, b"HobbyObject"),
        (0xb0c, b"HobbySingularNoun"),
        (0xb1e, b"HobbyNounSingular"),
        (0xb30, b"HobbyNoun"),
        (0xb3a, b"HobbyPluralObject"),
        (0xb4c, b"HobbyObjectPlural"),
        (0xb5e, b"HobbyPluralNoun"),
        (0xb6e, b"HobbyNounPlural"),
        (0xb7e, b"Mood"),
        (0xb83, b"Moodly"),
        (0xb8a, b"MoodQuestionIntro"),
        (0xb9c, b"MoodQuestionTag"),
        (0xbac, b"MoodStatementIntro"),
        (0xbbf, b"MoodStatementTag"),
        (0xbd0, b"SettingVerb"),
        (0xbdc, b"SettingAbility"),
        (0xbeb, b"SceneVerb"),
        (0xbf5, b"SceneAbility"),
        (0xc02, b"SettingVerbing"),
        (0xc11, b"SettingAbilitying"),
        (0xc23, b"SceneVerbing"),
        (0xc30, b"SceneAbilitying"),
        (0xc40, b"SettingVerbIng"),
        (0xc4f, b"SettingAbilityIng"),
        (0xc61, b"SceneVerbIng"),
        (0xc6e, b"SceneAbilityIng"),
        (0xc7e, b"SettingSingularObject"),
        (0xc94, b"SettingObjectSingular"),
        (0xcaa, b"SettingObject"),
        (0xcb8, b"SceneSingularObject"),
        (0xccc, b"SceneObjectSingular"),
        (0xce0, b"SceneObject"),
        (0xcec, b"SettingPluralObject"),
        (0xd00, b"ScenePluralObject"),
        (0xd12, b"CharacterAbility"),
        (0xd23, b"CharacterVerb"),
        (0xd31, b"ActorAbility"),
        (0xd3e, b"ActorVerb"),
        (0xd48, b"CharacterAbilitying"),
        (0xd5c, b"CharacterVerbing"),
        (0xd6d, b"ActorAbilitying"),
        (0xd7d, b"ActorVerbing"),
        (0xd8a, b"CharacterAbilityIng"),
        (0xd9e, b"CharacterVerbIng"),
        (0xdaf, b"ActorAbilityIng"),
        (0xdbf, b"ActorVerbIng"),
        (0xdcc, b"CharacterSingularNoun"),
        (0xde2, b"CharacterSingularObject"),
        (0xdfa, b"CharacterObjectSingular"),
        (0xe12, b"CharacterObject"),
        (0xe22, b"ActorSingularObject"),
        (0xe36, b"ActorObjectSingular"),
        (0xe4a, b"ActorObject"),
        (0xe56, b"CharacterPluralNoun"),
        (0xe6a, b"CharacterPluralObject"),
        (0xe80, b"CharacterObjectPlural"),
        (0xe96, b"ActorPluralObject"),
        (0xea8, b"ActorObjectPlural"),
    ];
    for (o, s) in POOL {
        if *o == off {
            return s;
        }
    }
    b""
}

/// The tail mode, selected by the line's last char (asm 0x11a5-0x122e
/// latches `[bp-9]` = last==0xd7 and `[bp-0xa]` = last==0xc2||0xac; the
/// tail tests them at 0x22e8/0x234e).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum TailMode {
    /// `[bp-9]`: keep the current selection if one is set (0x22ee-0x234c).
    KeepCurrent,
    /// `[bp-0xa]`: cycle while the pick equals the committed one and
    /// count > 1 (0x2354-0x2381).
    Cycle,
    /// neither separator: pick fresh (0x2385-0x2390).
    Fresh,
}

/// `FUN_1080_1150(shell, thing, dialog, sub, roster, max)` (asm
/// 1080:0x1150-0x23d5; decomp :13377-14482).
///
/// Byte-exact flow:
///   1. `res = FUN_1138_0c72(*(far*)(thing+8))`; `obj2 = *(far*)(res+6)`;
///      `base18 = *(u16*)(obj2 + 0x26) * 10` (asm 0x1170-0x1197).
///   2. `len = sub.len` low word (0x119a-0x11a2); the tail-mode latches
///      from `char(len-1)` (0x11a5-0x122e).
///   3. Loop A (0x1231-0x12de): from `i = len-1` down, count trailing
///      digits, skipping separators, stopping at the first other char.
///   4. `FUN_1100_1b5d(sub, -count)` (0x1399-0x13ad) — strip the digit
///      run from the substring.
///   5. Loop B (0x12e4-0x1395): `n = Σ char(len-i)` over `i =
///      count..=1`, skipping separators, `n = n*10 + (c - '0')` in u16
///      wrap; then `n = n-1`, `-1 → 0`, clamp to `max` (0x13b0-0x13c4).
///   6. Five `FUN_10b8_0ec1(roster, n0)` fetches (0x13d8, 0x13f8,
///      0x1403+0x1437+0x146b+0x149e pairs) and the field reads:
///      `g = ra+0x29`, `m2c`, `m36`, `m40`, `m42`, `base18`.
///   7. The compare-chain walk over [`ROWS`].
pub fn FUN_1080_1150(
    shell: &mut dyn Win16Helpers,
    thing: Far,
    dialog: Far,
    sub: &mut SubStr,
    roster: Far,
    max: u16,
) {
    // 1.
    let name = match shell.far_field_read(thing, 8) {
        Some(f) => f,
        None => return, // fault-guard
    };
    let res = match shell.find_thing_0c72(name) {
        Some(f) => f,
        None => return, // fault-guard
    };
    let obj2 = match shell.far_field_read(res, 6) {
        Some(f) => f,
        None => return, // fault-guard
    };
    let base18: u16 = match shell.far_word_read(obj2.disp(0x26)) {
        Some(w) => w.wrapping_mul(10),
        None => return, // fault-guard
    };
    // 2.
    let len = sub.len as u16;
    let last = match shell.string_char_1100(sub.owner, len.wrapping_sub(1) as u32) {
        Some(c) => c,
        None => 0, // fault-guard: the binary reads adjacent memory
    };
    let mode = if last == SEP_D7 {
        TailMode::KeepCurrent
    } else if last == SEP_C2 || last == SEP_AC {
        TailMode::Cycle
    } else {
        TailMode::Fresh
    };
    // 3. loop A — count the trailing digit run.
    let owner = sub.owner;
    let element = |shell: &mut dyn Win16Helpers, i: i32| -> Option<u8> {
        if i < 0 {
            None // fault-guard: the binary reads element(-1) adjacent memory
        } else {
            shell.string_char_1100(owner, i as u32)
        }
    };
    let mut count: u16 = 0;
    let mut si: i32 = len as i32 - 1;
    loop {
        let c = match element(shell, si) {
            Some(c) => c,
            None => break, // fault-guard
        };
        if is_digit_11e8(c) || c == SEP_D7 || c == SEP_C2 || c == SEP_AC {
            if is_digit_11e8(c) {
                count += 1;
            }
            si -= 1;
            continue;
        }
        break;
    }
    // 4.
    sub.advance_1b5d(shell, -(count as i32));
    // 5. loop B — parse the digit run.
    let mut n: u16 = 0;
    let mut i = count;
    while i >= 1 {
        let c = match element(shell, len as i32 - i as i32) {
            Some(c) => c,
            None => break, // fault-guard
        };
        if c != SEP_D7 && c != SEP_C2 && c != SEP_AC {
            n = n.wrapping_mul(10).wrapping_add((c.wrapping_sub(b'0')) as u16);
        }
        i -= 1;
    }
    let mut n0: i32 = n as i32 - 1;
    if n0 == -1 {
        n0 = 0;
    }
    let n0: u16 = if (max as i32) < n0 { max } else { n0 as u16 };
    // 6. the fetch block.
    let ra = match shell.roster_entry_0ec1(roster, n0 as u32) {
        Some(f) => f,
        None => return, // Bad_index fault-guard
    };
    let g: i16 = match shell.far_word_read(ra.disp(0x29)) {
        Some(w) => w as i16,
        None => return, // fault-guard
    };
    // the second fetch feeds the 1058 getters (asm 0x13f8-0x147c).
    let m2c = match shell
        .roster_entry_0ec1(roster, n0 as u32)
        .and_then(|r| shell.far_field_read(r, 0x55))
        .and_then(|d| shell.far_word_read(d.disp(0x20)))
    {
        Some(w) => w,
        None => return, // fault-guard
    };
    let m36 = match shell
        .roster_entry_0ec1(roster, n0 as u32)
        .and_then(|r| shell.far_word_read(r.disp(0x45).disp(0x3e)))
    {
        Some(w) => w,
        None => return, // fault-guard
    };
    let m40 = match shell
        .roster_entry_0ec1(roster, n0 as u32)
        .and_then(|r| shell.far_word_read(r.disp(0x49).disp(0x3e)))
    {
        Some(w) => w,
        None => return, // fault-guard
    };
    let m42 = match shell
        .roster_entry_0ec1(roster, n0 as u32)
        .and_then(|r| shell.far_word_read(r.disp(0x17)))
    {
        Some(w) => w.wrapping_mul(10),
        None => return, // fault-guard
    };
    let mul = |src: MulSrc| -> u16 {
        match src {
            MulSrc::M2c => m2c,
            MulSrc::M36 => m36,
            MulSrc::M40 => m40,
            MulSrc::M42 => m42,
            MulSrc::Base18 => base18,
        }
    };
    // 7. the compare chain — each `FUN_1100_1aeb` gates on
    // `strlen(lit) == sub.len` BEFORE touching any bytes (asm 1100
    // 0x1b0a-0x1b16), so the port reads exactly that many bytes only
    // when the gate passes (this also bounds the read on a wrapped
    // negative-cursor length, which can match no literal at all).
    let owner = sub.owner;
    let start = sub.start;
    for row in ROWS {
        let mut hit: Option<u16> = None;
        for &off in row.lits {
            let lit = dgroup_literal(off);
            if strlen_0f52(lit) as u64 != sub.len as u64 {
                continue;
            }
            let mut bytes = Vec::with_capacity(lit.len());
            for k in 0..lit.len() {
                match shell.string_char_1100(owner, start + k as u32) {
                    Some(c) => bytes.push(c),
                    None => break, // fault-guard: the read hit absent memory
                }
            }
            if str_eq_1aeb(lit, &bytes) {
                hit = Some(off);
                break;
            }
        }
        if hit.is_none() {
            continue;
        }
        match &row.kind {
            Kind::Pronoun(picks, dflt) => {
                let off = if g == picks[0].0 {
                    picks[0].1
                } else if g == picks[1].0 {
                    picks[1].1
                } else {
                    *dflt
                };
                shell.dialog_set_text_far_10a6(dialog, Far { off, seg: DGROUP_SEG });
                return;
            }
            Kind::Text(src) => {
                let base = match src {
                    TextSrc::Rec(d) => ra.disp(*d),
                    TextSrc::Rec69c(d) => ra.disp(0x45).disp(*d),
                    TextSrc::Rec6dc(d) => ra.disp(0x49).disp(*d),
                };
                if let Some(text) = shell.far_field_read(base, 0) {
                    shell.dialog_set_text_far_10a6(dialog, text);
                }
                return;
            }
            Kind::Field(msrc, base, cur, dest) => {
                let id = mul(*msrc).wrapping_mul(10).wrapping_add(*base);
                run_tail(shell, thing, dialog, id, mode, n0, *cur, *dest);
                return;
            }
        }
    }
}

/// The three-mode tail at asm 0x22e0-0x23cd. `cur_disp`/`dest_disp` are
/// the arm's array displacements off `thing`; element `n0` lives at
/// `disp + 2*n0` (asm `add ax,di; add ax,di`).
fn run_tail(
    shell: &mut dyn Win16Helpers,
    thing: Far,
    dialog: Far,
    id: u16,
    mode: TailMode,
    n0: u16,
    cur_disp: u16,
    dest_disp: u16,
) {
    if id == 0 {
        return; // asm 0x22e0: `cmp word [bp-8],0; je 0x23cd`
    }
    let mut buf = [0u8; NAME_BUF_LEN];
    // the asm's DI at the tail is still the parsed index n0 (set at
    // 0x13c4 `mov di,ax`, never reassigned) — 25a8's api_55c sees it.
    match mode {
        TailMode::KeepCurrent => {
            let cur_at = thing.disp(cur_disp).disp(n0.wrapping_mul(2));
            let mut cur = shell.far_word_read(cur_at).unwrap_or(0);
            if cur == 0 {
                cur = next_index_25a8(shell, id, n0);
                shell.far_word_write(cur_at, cur);
            }
            show_entry_name_24e6(shell, id, cur, &mut buf);
            let v = shell.far_word_read(cur_at).unwrap_or(0);
            shell.far_word_write(thing.disp(dest_disp).disp(n0.wrapping_mul(2)), v);
        }
        TailMode::Cycle => {
            let dest_at = thing.disp(dest_disp).disp(n0.wrapping_mul(2));
            let committed = shell.far_word_read(dest_at).unwrap_or(0);
            let mut v;
            loop {
                v = next_index_25a8(shell, id, n0);
                let count = voice_count_25e5(shell, id) as i16;
                if count <= 1 || v != committed {
                    break;
                }
            }
            show_entry_name_24e6(shell, id, v, &mut buf);
            shell.far_word_write(dest_at, v);
        }
        TailMode::Fresh => {
            let v = next_index_25a8(shell, id, n0);
            show_entry_name_24e6(shell, id, v, &mut buf);
            shell.far_word_write(thing.disp(dest_disp).disp(n0.wrapping_mul(2)), v);
        }
    }
    shell.dialog_set_text_local_10a6(dialog, &buf);
}

// =====================================================================
// FUN_1098_015b — the HH16 WM_TIMER tick (row 28)
// =====================================================================

/// The HH16 deferred-rect queue object (the far ptr at `*param_1`):
/// `+0`/`+2` far ptr to the producer's record area, `+4` pending word
/// (`-1` = idle sentinel), `+6` count word, records at `+0xa`, stride 8,
/// three words used per record.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct RectQueue {
    /// The far ptr stored at the object's `+0/+2` — the drain's source.
    pub base: Far,
    /// `+4`.
    pub pending: i16,
    /// `+6`.
    pub count: u16,
    /// The records at `+0xa` (stride 8 in the binary; the port stores
    /// the three used words per record).
    pub records: Vec<[u16; 3]>,
}

/// `FUN_1098_015b(queue)` → "did work" (asm 1098:0x015d-0x03a8; decomp
/// hh16_raw.c:18534-18616). Byte-exact flow:
///
///   * `obj = *(far*)param_1`; `skip = obj+4 == -1` (0x016f-0x0183);
///     skip → return false (0x0397-0x03a4 return `!skip`).
///   * `n = obj+6 + 1` (0x0194-0x0199); `obj+4 = -1` (0x01a2).
///   * drain (0x01b4-0x0240): per record, `tmp = FUN_1000_480f(base +
///     i*8 + 0xa, 6 bytes)` (0x01b4-0x01d5, CX=6); the sentinel fixups
///     (0x01d7-0x0214): all-`0xfffe` → three `0xfe00`, all-zero → three
///     `0x100`; write the three words back (0x0215-0x0234, `rep movsw`
///     CX=3 into `obj + 0xa + i*8`).
///   * `pal = FUN_1120_1c90(&half)` (0x0242-0x0252); `half2 = half / 2`
///     signed (0x0255-0x025b); `half2 = min(half2, n)` (0x025f-0x0264);
///     `n = min(n, 0x100)` (0x0267-0x0272).
///   * reload first half (0x027a-0x02f8): `records[i] = { pal[4i+4]<<8,
///     pal[4i+5]<<8, pal[4i+6]<<8 }` for `i in 0..half2`.
///   * reload second half (0x02fa-0x0388): same for `i in (0x100-half2)..n`.
///   * `FUN_1120_1a7a(pal)` (0x0389-0x0394); return true.
pub fn FUN_1098_015b(shell: &mut dyn Win16Helpers, q: &mut RectQueue) -> bool {
    if q.pending == -1 {
        return false;
    }
    let n0 = q.count.wrapping_add(1);
    q.pending = -1;
    // drain
    for i in 0..n0 as usize {
        let src = q.base.disp((i * 8) as u16).disp(0xa);
        let bytes = shell.far_copy_480f(src, 6);
        let mut w = [0u16; 3];
        for k in 0..3 {
            w[k] = u16::from_le_bytes([bytes[2 * k], bytes[2 * k + 1]]);
        }
        if w[0] == 0xfffe && w[1] == 0xfffe && w[2] == 0xfffe {
            w = [0xfe00; 3];
        } else if w[0] == 0 && w[1] == 0 && w[2] == 0 {
            w = [0x100; 3];
        }
        if let Some(rec) = q.records.get_mut(i) {
            *rec = w;
        }
    }
    // palette reload
    let (pal_far, pal, half) = shell.palette_1c90();
    let mut half2: i32 = (half / 2) as i32;
    if half2 > n0 as i32 {
        half2 = n0 as i32;
    }
    let n = if n0 > TIMER_RECORD_CAP { TIMER_RECORD_CAP } else { n0 } as i32;
    let byte = |i: i32, k: i32| -> u8 {
        let idx = (4 * i + k) as usize;
        pal.get(idx).copied().unwrap_or(0)
    };
    for i in 0..half2 {
        set_record(q, i, byte(i, 4), byte(i, 5), byte(i, 6));
    }
    for i in (TIMER_RECORD_CAP as i32 - half2)..n {
        set_record(q, i, byte(i, 4), byte(i, 5), byte(i, 6));
    }
    shell.dispose_palette_1a7a(pal_far);
    true
}

fn set_record(q: &mut RectQueue, i: i32, b4: u8, b5: u8, b6: u8) {
    if let Some(rec) = q.records.get_mut(i as usize) {
        *rec = [
            (b4 as u16) << 8,
            (b5 as u16) << 8,
            (b6 as u16) << 8,
        ];
    }
}


// =====================================================================
// tests — hand-computed from the decomp/asm above
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;

    /// Test-side `seg:off` formatter (maint::Far has no LowerHex impl).
    fn fp(f: Far) -> String {
        format!("{:04x}:{:04x}", f.seg, f.off)
    }

    /// Scripted host: far memory as (seg,off)-keyed bytes; api slots as
    /// FIFO queues (index 0 = the next call); the string length map for
    /// [`Win16Helpers::string_len_1100`].
    #[derive(Default)]
    struct Fake {
        mem: std::collections::BTreeMap<(u16, u16), u8>,
        fill: Vec<Vec<u8>>,
        probes: Vec<bool>,
        query_55c: Vec<i16>,
        ticks: Vec<u32>,
        string_lens: std::collections::BTreeMap<(u16, u16), u32>,
        log: Vec<String>,
        latch_0892: u16,
        latch_0894: u16,
        palette: Option<(Far, Vec<u8>, i16)>,
    }

    impl Fake {
        fn put(&mut self, f: Far, bytes: &[u8]) {
            for (i, &b) in bytes.iter().enumerate() {
                self.mem.insert((f.seg, f.off.wrapping_add(i as u16)), b);
            }
        }
        fn put_word(&mut self, f: Far, v: u16) {
            self.put(f, &v.to_le_bytes());
        }
        fn put_far(&mut self, f: Far, v: Far) {
            self.put(f, &v.off.to_le_bytes());
            self.put(f.disp(2), &v.seg.to_le_bytes());
        }
        fn blob(&self, f: Far, len: usize) -> Vec<u8> {
            (0..len)
                .map(|i| self.mem.get(&(f.seg, f.off.wrapping_add(i as u16))).copied().unwrap_or(0))
                .collect()
        }
        /// Register every ROWS literal (with its NUL) in DGROUP so the
        /// pronoun display arms read real bytes.
        fn put_dgroup(&mut self) {
            let mut offs: Vec<u16> = Vec::new();
            for row in ROWS {
                for off in row.lits {
                    if !offs.contains(off) {
                        offs.push(*off);
                    }
                }
                if let Kind::Pronoun(picks, dflt) = &row.kind {
                    for (_, off) in picks {
                        if !offs.contains(off) {
                            offs.push(*off);
                        }
                    }
                    if !offs.contains(dflt) {
                        offs.push(*dflt);
                    }
                }
            }
            for off in offs {
                let mut b = dgroup_literal(off).to_vec();
                b.push(0);
                self.put(Far { off, seg: DGROUP_SEG }, &b);
            }
        }
    }

    impl Win16Helpers for Fake {
        fn far_field_read(&mut self, at: Far, disp: u16) -> Option<Far> {
            let a = at.disp(disp);
            let off = u16::from_le_bytes([
                self.mem.get(&(a.seg, a.off)).copied()?,
                self.mem.get(&(a.seg, a.off.wrapping_add(1))).copied()?,
            ]);
            let seg = u16::from_le_bytes([
                self.mem.get(&(a.seg, a.off.wrapping_add(2))).copied()?,
                self.mem.get(&(a.seg, a.off.wrapping_add(3))).copied()?,
            ]);
            self.log.push(format!("field_read {} -> {}", fp(a), fp(Far { off, seg })));
            Some(Far { off, seg })
        }
        fn far_word_read(&mut self, at: Far) -> Option<u16> {
            let b = self.blob(at, 2);
            let v = u16::from_le_bytes([b[0], b[1]]);
            self.log.push(format!("word_read {} -> {v:#x}", fp(at)));
            Some(v)
        }
        fn far_word_write(&mut self, at: Far, v: u16) {
            self.log.push(format!("word_write {} = {v:#x}", fp(at)));
            self.put_word(at, v);
        }
        fn far_copy_480f(&mut self, src: Far, len: u16) -> Vec<u8> {
            self.blob(src, len as usize)
        }
        fn api_entry_fill_4cc(&mut self, id: u16, index: u16, buf: &mut [u8]) {
            let v = if self.fill.is_empty() { Vec::new() } else { self.fill.remove(0) };
            self.log.push(format!("fill4cc id {id} idx {index}"));
            for (d, s) in buf.iter_mut().zip(v) {
                *d = s;
            }
        }
        fn api_entry_probe_4cc(&mut self, id: u16, index: u16) -> bool {
            let r = if self.probes.is_empty() { false } else { self.probes.remove(0) };
            self.log.push(format!("probe4cc id {id} idx {index} -> {r}"));
            r
        }
        fn api_display_4c8(&mut self, id: u16, text: Far, timeout: u32) {
            self.log.push(format!("display4c8 id {id:#x} text {} to {timeout}", fp(text)));
        }
        fn api_error_54c(&mut self, tag: u16, id: u16, index: u16) {
            self.log.push(format!("error54c {tag:#x} id {id} idx {index}"));
        }
        fn api_query_55c(&mut self, di: u16, stack: u16) -> i16 {
            let r = if self.query_55c.is_empty() { -1 } else { self.query_55c.remove(0) };
            self.log.push(format!("query55c di {di} stack {stack} -> {r}"));
            r
        }
        fn api_tick_580(&mut self, di: u16, si: u16) -> u32 {
            let r = if self.ticks.is_empty() { u32::MAX } else { self.ticks.remove(0) };
            self.log.push(format!("tick580 di {di} si {si} -> {r:#x}"));
            r
        }
        fn find_thing_0c72(&mut self, name: Far) -> Option<Far> {
            Some(Far { off: 0xf000, seg: name.seg })
        }
        fn roster_entry_0ec1(&mut self, roster: Far, index: u32) -> Option<Far> {
            let entries = Far { off: roster.off.wrapping_add(8), seg: roster.seg };
            self.far_field_read(entries.disp((index * 4) as u16), 0)
        }
        fn string_char_1100(&mut self, owner: Far, index: u32) -> Option<u8> {
            if index > u16::MAX as u32 {
                return None; // a wrapped-cursor index cannot address 16-bit memory
            }
            self.mem.get(&(owner.seg, owner.off.wrapping_add(index as u16))).copied()
        }
        fn string_len_1100(&mut self, owner: Far) -> Option<u32> {
            self.string_lens.get(&(owner.seg, owner.off)).copied()
        }
        fn dialog_set_text_far_10a6(&mut self, dialog: Far, text: Far) {
            let s = self.blob(text, 40);
            let n = s.iter().position(|&b| b == 0).unwrap_or(s.len());
            self.log.push(format!("dlg_far {} {:?}", fp(dialog), String::from_utf8_lossy(&s[..n])));
        }
        fn dialog_set_text_local_10a6(&mut self, dialog: Far, text: &[u8]) {
            let n = text.iter().position(|&b| b == 0).unwrap_or(text.len());
            self.log.push(format!("dlg_local {} {:?}", fp(dialog), String::from_utf8_lossy(&text[..n])));
        }
        fn trace_1a6d(&mut self, tag: u16, ctx: Far) {
            self.log.push(format!("trace {tag:#x} {}", fp(ctx)));
        }
        fn picker_0892(&mut self) -> u16 {
            self.latch_0892
        }
        fn set_picker_0892(&mut self, v: u16) {
            self.latch_0892 = v;
        }
        fn picker_0894(&mut self) -> u16 {
            self.latch_0894
        }
        fn set_picker_0894(&mut self, v: u16) {
            self.latch_0894 = v;
        }
        fn palette_1c90(&mut self) -> (Far, Vec<u8>, i16) {
            self.palette.take().unwrap_or((Far::NULL, Vec::new(), 0))
        }
        fn dispose_palette_1a7a(&mut self, table: Far) {
            self.log.push(format!("dispose1a7a {}", fp(table)));
        }
        fn menu_open_0c51(&mut self, thing: Far, dialog: Far, text: Far) {
            self.log.push(format!("menu_open {} {} {}", fp(thing), fp(dialog), fp(text)));
        }
    }

    const THING: Far = Far { off: 0x3000, seg: 0x4000 };
    const DIALOG: Far = Far { off: 0x5000, seg: 0x4000 };

    // ---- FUN_1080_111f ----

    #[test]
    fn about_111f_caps_sentences_and_eats_pre_punct_spaces() {
        let mut text = *b"the end . he said!  ok\0\0\0\0";
        FUN_1080_111f(&mut text);
        let n = text.iter().position(|&b| b == 0).unwrap();
        // 0f50 eats the space before '.' and nothing after '!'; 0ece caps
        // 't' (latch starts set), 'h' (after '.'), 'o' (after '!').
        assert_eq!(&text[..n], b"The end. He said!  Ok");
    }

    #[test]
    fn about_111f_leaves_interior_spaces_alone() {
        let mut text = *b"a b, c\0";
        FUN_1080_111f(&mut text);
        let n = text.iter().position(|&b| b == 0).unwrap();
        assert_eq!(&text[..n], b"A b, c");
    }

    #[test]
    fn sentence_flag_108f_matches_the_cmp_chain() {
        assert!(sentence_flag_108f(b'!', 0, false));
        assert!(sentence_flag_108f(b':', 0, false));
        assert!(sentence_flag_108f(b'?', 0, false));
        assert!(sentence_flag_108f(b'.', b'o', false));
        assert!(!sentence_flag_108f(b'.', b'.', false)); // '..' does not re-arm
        assert!(!sentence_flag_108f(b'x', 0, false));
        assert!(!sentence_flag_108f(b'x', 0, true)); // plain char clears
        // '"', space and the dashes PASS the latch through unchanged.
        assert_eq!(sentence_flag_108f(b' ', 0, true), true);
        assert_eq!(sentence_flag_108f(b' ', 0, false), false);
        assert_eq!(sentence_flag_108f(0xd2, 0, true), true);
        assert_eq!(sentence_flag_108f(0x22, 0, false), false);
    }

    #[test]
    fn str_eq_1aeb_is_the_length_gated_compare() {
        // FUN_1000_0f52/0f76 + the 1aeb gate: "He" matches only "He";
        // the combined pool literal "SheHe" matches only "SheHe".
        assert!(str_eq_1aeb(b"He", b"He"));
        assert!(!str_eq_1aeb(b"He", b"She"));
        assert!(!str_eq_1aeb(b"SheHe", b"She"));
        assert!(str_eq_1aeb(b"SheHe", b"SheHe"));
    }

    // ---- picker primitives 25e5/25a8/24e6/254a ----

    #[test]
    fn voice_count_25e5_is_the_asm_do_while() {
        let mut f = Fake::default();
        // call(1) true, call(2) true, call(3) false → si=4 → 2.
        f.probes = vec![true, true, false];
        assert_eq!(voice_count_25e5(&mut f, 7), 2);
        // first call misses → si=2 → 2-2 = 0 (the do-while increments
        // before testing the flag).
        let mut f = Fake::default();
        f.probes = vec![false];
        assert_eq!(voice_count_25e5(&mut f, 7), 0);
    }

    #[test]
    fn next_index_25a8_is_query_plus_one() {
        let mut f = Fake::default();
        f.probes = vec![true, true, false]; // stack word = 2
        f.query_55c = vec![3];
        assert_eq!(next_index_25a8(&mut f, 9, 9), 4);
        assert!(f.log.contains(&"query55c di 9 stack 2 -> 3".to_string()));
    }

    #[test]
    fn show_entry_name_24e6_raises_the_error_path_on_empty_fill() {
        let mut f = Fake::default();
        let mut buf = [0u8; NAME_BUF_LEN];
        f.fill = vec![b"Brando\0".to_vec()];
        show_entry_name_24e6(&mut f, 5, 2, &mut buf);
        assert_eq!(&buf[..7], b"Brando\0");
        assert!(!f.log.iter().any(|l| l.starts_with("error54c")));

        let mut f = Fake::default();
        let mut buf = [0u8; NAME_BUF_LEN];
        show_entry_name_24e6(&mut f, 5, 2, &mut buf);
        assert!(f.log.contains(&"error54c 0xeeb id 5 idx 2".to_string()));
        assert!(f.log.contains(&"trace 0xee7 11c0:0000".to_string()));
    }

    // ---- FUN_1080_2633 ----

    #[test]
    fn carousel_2633_stops_when_the_latch_changes() {
        let mut f = Fake::default();
        f.latch_0894 = 4;
        // head tick 100; 25a8: probes(2) + query 3 → 4 == latch; tick 130
        // < 160; 25a8: query 8 → 9 != latch → break; latch = 9; fill+show.
        f.ticks = vec![100, 130];
        f.probes = vec![true, true, false, true, true, false];
        f.query_55c = vec![3, 8];
        f.fill = vec![b"Voice9\0".to_vec()];
        FUN_1080_2633(&mut f, DIALOG, 11);
        assert_eq!(f.latch_0894, 9);
        assert!(f.log.contains(&format!("dlg_local {} \"Voice9\"", fp(DIALOG))));
        assert!(f.log.contains(&"fill4cc id 11 idx 9".to_string()));
    }

    #[test]
    fn carousel_2633_times_out_after_60_ticks() {
        let mut f = Fake::default();
        f.latch_0894 = 4;
        // every 25a8 returns 4 (== latch); ticks 1000, 1030 keep going,
        // 1060 >= 1000+0x3c breaks with the latch unchanged.
        f.ticks = vec![1000, 1030, 1060];
        f.probes = vec![true, true, false, true, true, false, true, true, false];
        f.query_55c = vec![3, 3, 3];
        f.fill = vec![b"Voice4\0".to_vec()];
        FUN_1080_2633(&mut f, DIALOG, 11);
        assert_eq!(f.latch_0894, 4);
    }

    // ---- FUN_1080_08af ----

    fn setup_08af(f: &mut Fake) {
        f.put_far(THING.disp(8), Far { off: 0x10, seg: 0x4000 });
        // res+6 → obj2 0x900; obj2+0x20 = 0x77 (di); obj2+0x24 = 2 → base 200.
        f.put_far(Far { off: 0xf000, seg: 0x4000 }.disp(6), Far { off: 0x900, seg: 0x4000 });
        f.put_word(Far { off: 0x920, seg: 0x4000 }, 0x77);
        f.put_word(Far { off: 0x924, seg: 0x4000 }, 2);
        f.put_far(THING.disp(0x220), Far { off: 0x800, seg: 0x4000 });
        f.put_far(THING.disp(0x228), Far { off: 0x600, seg: 0x4000 });
    }

    #[test]
    fn picker_08af_carousel_then_message_and_menu() {
        let mut f = Fake::default();
        setup_08af(&mut f);
        f.latch_0892 = 1;
        // head query 0 (≠1, no swap); loop query 3 → si 4 ≠ latch → break.
        f.query_55c = vec![0, 3];
        f.ticks = vec![500];
        FUN_1080_08af(&mut f, THING, DIALOG);
        assert_eq!(f.latch_0892, 4);
        // id = base(200) + si(4) + 0x2710 = 10204 = 0x27dc.
        assert!(f.log.contains(&format!("display4c8 id 0x27dc text {} to 2000", fp(Far { off: 0x600, seg: 0x4000 }))));
        assert!(f.log.contains(&format!(
            "menu_open {} {} {}",
            fp(THING),
            fp(DIALOG),
            fp(Far { off: 0x600, seg: 0x4000 })
        )));
        // the head query carried the literal 4 on the stack.
        assert!(f.log.contains(&"query55c di 119 stack 4 -> 0".to_string()));
    }

    #[test]
    fn picker_08af_swaps_obj_when_head_query_says_one() {
        let mut f = Fake::default();
        setup_08af(&mut f);
        // after the swap obj2 = thing+0x220 → 0x800; its +0x24 = 4 → base 400.
        f.put_word(Far { off: 0x824, seg: 0x4000 }, 4);
        f.latch_0892 = 2;
        f.query_55c = vec![1, 7];
        f.ticks = vec![0];
        FUN_1080_08af(&mut f, THING, DIALOG);
        assert_eq!(f.latch_0892, 8);
        assert!(f.log.contains(&"display4c8 id 0x28a8 text 4000:0600 to 2000".to_string()));
    }

    // ---- FUN_1080_1150 ----

    /// Host state for one `FUN_1080_1150` call. The substring content is
    /// `line` positioned at `start` inside the owner string (the caller
    /// positions the cursor past the line's prefix — the demo dialog
    /// passes `owner[start..cursor]`).
    fn setup_1150(line: &[u8]) -> (Fake, Far, Far, SubStr, Far, Far, Far) {
        let mut f = Fake::default();
        f.put_dgroup();
        let thing = Far { off: 0x3000, seg: 0x4000 };
        let dialog = Far { off: 0x5000, seg: 0x4000 };
        f.put_far(thing.disp(8), Far { off: 0x10, seg: 0x4000 });
        f.put_far(Far { off: 0xf000, seg: 0x4000 }.disp(6), Far { off: 0x900, seg: 0x4000 });
        f.put_word(Far { off: 0x926, seg: 0x4000 }, 400); // base18 = 4000
        // owner string: data at 0x7000 (leave room before `start`).
        let owner = Far { off: 0x7000, seg: 0x4000 };
        let start: u32 = 0;
        f.put(owner, line);
        f.string_lens.insert((owner.seg, owner.off), start + line.len() as u32);
        let sub = SubStr { owner, start, len: line.len() as u32, cursor: start + line.len() as u32 };
        // roster: +8 entries[0] → rec 0xa000.
        let roster = Far { off: 0x8000, seg: 0x4000 };
        let rec = Far { off: 0xa000, seg: 0x4000 };
        f.put_word(roster.disp(4), 12);
        for i in 0..12u16 {
            f.put_far(roster.disp(8 + i * 4), rec);
        }
        f.put_word(rec.disp(0x29), 2); // g = 2 (female)
        f.put_word(rec.disp(0x17), 500); // m42 = 5000
        f.put_far(rec.disp(0x55), Far { off: 0xb00, seg: 0x4000 });
        f.put_word(Far { off: 0xb20, seg: 0x4000 }, 300); // m2c = 300
        f.put_word(rec.disp(0x45 + 0x3e), 100); // m36 = 100
        f.put_word(rec.disp(0x49 + 0x3e), 200); // m40 = 200
        (f, thing, dialog, sub, roster, rec, owner)
    }

    #[test]
    fn parse_1150_trailing_digits_clamp_and_fresh_tail() {
        // "RoleVerb12", max 200: count 2, n 12, n0 11; last char '2' →
        // Fresh. Keyword survives the 1b5d strip → RoleVerb arm:
        // id = m36*10 + 0x3e9 = 1000 + 1001 = 2001.
        let (mut f, thing, dialog, mut sub, roster, _rec, _owner) = setup_1150(b"RoleVerb12");
        f.probes = vec![true, true, false]; // count 2 (the Cycle check never runs)
        f.query_55c = vec![0]; // fresh pick → 1
        FUN_1080_1150(&mut f, thing, dialog, &mut sub, roster, 200);
        assert!(f.log.contains(&"query55c di 11 stack 2 -> 0".to_string()));
        let dest = thing.disp(0x11c).disp(22);
        assert!(f.log.contains(&format!("word_write {} = 0x1", fp(dest))));
        assert!(f.log.contains(&"fill4cc id 2001 idx 1".to_string()));
    }

    #[test]
    fn parse_1150_zero_digits_leaves_the_substring_whole() {
        // "Name" with no digits: count 0 → the 1b5d delta is 0 and the
        // cursor (4) is non-zero, so no guard fires; the whole line is the
        // keyword. Name matches and displays ra+0x21's far field.
        let (mut f, thing, dialog, mut sub, roster, rec, _owner) = setup_1150(b"Name");
        f.put_far(rec.disp(0x21), Far { off: 0x400, seg: 0x4000 });
        f.put(Far { off: 0x400, seg: 0x4000 }, b"Ned\0");
        FUN_1080_1150(&mut f, thing, dialog, &mut sub, roster, 5);
        assert!(!f.log.iter().any(|l| l.starts_with("trace")));
        assert!(f.log.contains(&format!("dlg_far {} \"Ned\"", fp(dialog))));
    }

    #[test]
    fn parse_1151_empty_substring_trips_the_looking_beyond_guard() {
        // A zero-length substring: advance(-0) targets cursor 0 → the
        // `cursor + delta == 0` guard traces and skips the update; no
        // literal can match length 0, so the body ends quietly.
        let (mut f, thing, dialog, mut sub, roster, _rec, _owner) = setup_1150(b"");
        FUN_1080_1150(&mut f, thing, dialog, &mut sub, roster, 5);
        assert!(f.log.iter().any(|l| l.contains("trace 0x0 11c0:235d")));
        assert!(!f.log.iter().any(|l| l.starts_with("dlg_")));
    }

    #[test]
    fn parse_1150_pronouns_display_by_gender() {
        let (mut f, thing, dialog, mut sub, roster, _rec, _owner) = setup_1150(b"SheHe");
        FUN_1080_1150(&mut f, thing, dialog, &mut sub, roster, 5);
        // g = ra+0x29 = 2 → 'she' (DGROUP 0x8f8).
        assert!(f.log.contains(&format!("dlg_far {} \"she\"", fp(dialog))));
    }

    #[test]
    fn parse_1150_literal_gate_is_byte_exact() {
        // "She" alone matches nothing (every gate fails on length 3 vs
        // the 5-byte combined literal).
        let (mut f, thing, dialog, mut sub, roster, _rec, _owner) = setup_1150(b"She");
        FUN_1080_1150(&mut f, thing, dialog, &mut sub, roster, 5);
        assert!(!f.log.iter().any(|l| l.starts_with("dlg_")));
        // "He" DOES match (the 2-byte literal head of the chain).
        let (mut f, thing, dialog, mut sub, roster, _rec, _owner) = setup_1150(b"He");
        FUN_1080_1150(&mut f, thing, dialog, &mut sub, roster, 5);
        assert!(f.log.iter().any(|l| l.starts_with("dlg_far")));
    }

    #[test]
    fn parse_1150_fresh_tail_end_to_end() {
        // "RoleVerb12" (last char '2' → Fresh): one 25a8 → 6; the
        // committed array gets it; the current array is untouched.
        let (mut f, thing, dialog, mut sub, roster, _rec, _owner) = setup_1150(b"RoleVerb12");
        f.probes = vec![true, true, false]; // voice count 2 for the Cycle check (not reached)
        f.query_55c = vec![5]; // pick → 6
        FUN_1080_1150(&mut f, thing, dialog, &mut sub, roster, 200);
        assert!(f.log.contains(&format!("word_write {} = 0x6", fp(thing.disp(0x11c + 22)))));
        assert!(!f.log.iter().any(|l| l.contains(&fp(thing.disp(0x18 + 22)))));
        assert!(f.log.contains(&"fill4cc id 2001 idx 6".to_string()));
    }

    #[test]
    fn tail_modes_keep_current_cycle_fresh() {
        // The three-mode tail driven directly (the modes are selected by
        // the line's last char; a trailing separator keeps the stripped
        // substring one byte long, so no keyword matches end-to-end — the
        // faithful behavior — and the dialog reaches the tail through the
        // api only when the separator handling upstream applies).
        let thing = THING;
        let id = 2001u16;
        let n0 = 3u16;

        // KeepCurrent with a stored selection: no pick, display + copy.
        let mut f = Fake::default();
        f.put_dgroup();
        f.put_word(thing.disp(0x18).disp(2 * n0), 5);
        f.fill = vec![b"V5\0".to_vec()];
        run_tail(&mut f, thing, DIALOG, id, TailMode::KeepCurrent, n0, 0x18, 0x11c);
        assert!(!f.log.iter().any(|l| l.starts_with("query55c")));
        assert!(f.log.contains(&format!("word_write {} = 0x5", fp(thing.disp(0x11c).disp(2 * n0)))));
        assert!(f.log.contains(&"fill4cc id 2001 idx 5".to_string()));

        // KeepCurrent with an empty slot: pick 6, store to both arrays.
        let mut f = Fake::default();
        f.query_55c = vec![5];
        run_tail(&mut f, thing, DIALOG, id, TailMode::KeepCurrent, n0, 0x18, 0x11c);
        assert!(f.log.contains(&format!("word_write {} = 0x6", fp(thing.disp(0x18).disp(2 * n0)))));
        assert!(f.log.contains(&format!("word_write {} = 0x6", fp(thing.disp(0x11c).disp(2 * n0)))));

        // Cycle: committed 6, pick 6, count 2 (> 1) → re-roll; pick 9 exits.
        let mut f = Fake::default();
        f.put_dgroup();
        f.put_word(thing.disp(0x11c).disp(2 * n0), 6);
        f.probes = vec![true, true, false, true, true, false, true, true, false];
        f.query_55c = vec![5, 8]; // 6 then 9
        f.fill = vec![b"V9\0".to_vec()];
        run_tail(&mut f, thing, DIALOG, id, TailMode::Cycle, n0, 0x18, 0x11c);
        assert!(f.log.contains(&"query55c di 3 stack 2 -> 5".to_string()));
        assert!(f.log.contains(&"query55c di 3 stack 2 -> 8".to_string()));
        assert!(f.log.contains(&format!("word_write {} = 0x9", fp(thing.disp(0x11c).disp(2 * n0)))));

        // Cycle with count <= 1: single pick, no re-roll (signed `jle`).
        let mut f = Fake::default();
        f.probes = vec![true, false]; // count 0 → 0 as i16 ≤ 1
        f.query_55c = vec![5];
        run_tail(&mut f, thing, DIALOG, id, TailMode::Cycle, n0, 0x18, 0x11c);
        assert_eq!(f.log.iter().filter(|l| l.starts_with("query55c")).count(), 1);

        // Fresh: unconditional pick.
        let mut f = Fake::default();
        f.query_55c = vec![2];
        run_tail(&mut f, thing, DIALOG, id, TailMode::Fresh, n0, 0x18, 0x11c);
        assert!(f.log.contains(&format!("word_write {} = 0x3", fp(thing.disp(0x11c).disp(2 * n0)))));
    }

    #[test]
    fn parse_1150_clamps_to_max_and_maps_zero_to_zero() {
        // "RoleVerb99", max 3 → n 99, n0 98 → clamp 3.
        let (mut f, thing, dialog, mut sub, roster, _rec, _owner) = setup_1150(b"RoleVerb99");
        f.probes = vec![true, true, false]; // the tail's count word = 2
        f.query_55c = vec![0];
        FUN_1080_1150(&mut f, thing, dialog, &mut sub, roster, 3);
        assert!(f.log.contains(&"query55c di 3 stack 2 -> 0".to_string()));
        // "RoleVerb0" → n 0, n0 = -1 → 0.
        let (mut f, thing, dialog, mut sub, roster, _rec, _owner) = setup_1150(b"RoleVerb0");
        f.probes = vec![true, true, false];
        f.query_55c = vec![0];
        FUN_1080_1150(&mut f, thing, dialog, &mut sub, roster, 3);
        assert!(f.log.contains(&"query55c di 0 stack 2 -> 0".to_string()));
    }

    #[test]
    fn keyword_table_is_complete_ordered_and_unique() {
        let mut all = Vec::new();
        for row in ROWS {
            all.extend_from_slice(row.lits);
        }
        let mut sorted = all.clone();
        sorted.sort_unstable();
        sorted.dedup();
        assert_eq!(all.len(), sorted.len(), "duplicate literal in ROWS");
        assert!(all.windows(2).all(|w| w[0] < w[1]), "chain order");
        for off in all {
            assert!(!dgroup_literal(off).is_empty(), "unmapped literal {off:#x}");
        }
    }

    // ---- FUN_1098_015b ----

    fn queue(records: &[[u16; 3]], pending: i16, count: u16) -> RectQueue {
        RectQueue {
            base: Far { off: 0x2000, seg: 0x3000 },
            pending,
            count,
            records: records.to_vec(),
        }
    }

    #[test]
    fn timer_015b_idle_sentinel_returns_false_without_touching_state() {
        let mut f = Fake::default();
        let mut q = queue(&[[1, 2, 3]], -1, 7);
        assert!(!FUN_1098_015b(&mut f, &mut q));
        assert_eq!(q.pending, -1);
        assert_eq!(q.records, vec![[1, 2, 3]]);
        assert!(f.log.is_empty());
    }

    #[test]
    fn timer_015b_drains_count_plus_one_with_sentinel_fixups() {
        let mut f = Fake::default();
        // producer records at base+0xa: r0 = {-2,-2,-2} → 0xfe00×3;
        // r1 = {0,0,0} → 0x100×3; r2 = {5,6,7} passthrough.
        let base = Far { off: 0x2000, seg: 0x3000 };
        for (i, rec) in [[0xfffeu16, 0xfffe, 0xfffe], [0, 0, 0], [5, 6, 7]].iter().enumerate() {
            for (k, &w) in rec.iter().enumerate() {
                f.put_word(base.disp((0xa + i * 8 + k * 2) as u16), w);
            }
        }
        let mut q = queue(&[[9, 9, 9]; 3], 0, 2); // count+1 = 3 records
        assert!(FUN_1098_015b(&mut f, &mut q));
        assert_eq!(q.pending, -1);
        assert_eq!(q.records, vec![[0xfe00; 3], [0x100; 3], [5, 6, 7]]);
    }

    #[test]
    fn timer_015b_reloads_first_palette_half_when_count_is_small() {
        let mut f = Fake::default();
        // palette bytes: entry i's RGB at 4i+4/5/6. half word = 8 → half2 = 4.
        let mut pal = vec![0u8; 4 * 300 + 4];
        for i in 0..300usize {
            pal[4 * i + 4] = i as u8;
            pal[4 * i + 5] = (i + 1) as u8;
            pal[4 * i + 6] = (i + 2) as u8;
        }
        f.palette = Some((Far { off: 0xd00, seg: 0x3000 }, pal, 8));
        let mut q = queue(&[[0, 0, 0]; 6], 0, 5); // n = 6 ≤ 0x100
        let base = Far { off: 0x2000, seg: 0x3000 };
        for i in 0..6usize {
            for k in 0..3usize {
                f.put_word(base.disp((0xa + i * 8 + k * 2) as u16), 0x4142);
            }
        }
        assert!(FUN_1098_015b(&mut f, &mut q));
        // first half: 0..4 from palette[0..4]; second loop (256-4)..6 is
        // empty — records 4,5 keep their drained words.
        for i in 0..4usize {
            assert_eq!(q.records[i], [(i as u16) << 8, ((i + 1) as u16) << 8, ((i + 2) as u16) << 8]);
        }
        assert_eq!(q.records[4], [0x4142; 3]);
        assert!(f.log.contains(&"dispose1a7a 3000:0d00".to_string()));
    }

    #[test]
    fn timer_015b_second_half_wraps_and_count_caps_at_0x100() {
        let mut f = Fake::default();
        let mut pal = vec![0u8; 4 * 260 + 4];
        for i in 0..260usize {
            pal[4 * i + 4] = (i & 0xff) as u8;
            pal[4 * i + 5] = 0x55;
            pal[4 * i + 6] = 0x77;
        }
        // half = 512 → half2 = 256 = min(256, n); count+1 = 260 → n = 0x100.
        f.palette = Some((Far { off: 0xd00, seg: 0x3000 }, pal, 512));
        let mut q = queue(&[[0, 0, 0]; 260], 0, 259);
        let base = Far { off: 0x2000, seg: 0x3000 };
        for i in 0..260usize {
            for k in 0..3usize {
                f.put_word(base.disp((0xa + i * 8 + k * 2) as u16), 0x0102);
            }
        }
        assert!(FUN_1098_015b(&mut f, &mut q));
        // second half starts at 0x100 - 256 = 0: the same 0..256 range is
        // overwritten by the same palette entries; records 256.. stay drained.
        assert_eq!(q.records[0], [0 << 8, 0x5500, 0x7700]);
        assert_eq!(q.records[255], [(255u16) << 8, 0x5500, 0x7700]);
        assert_eq!(q.records[256], [0x0102, 0x0102, 0x0102]);
        assert_eq!(q.records[259], [0x0102, 0x0102, 0x0102]);
    }
}
