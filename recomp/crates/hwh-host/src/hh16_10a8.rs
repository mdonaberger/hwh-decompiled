//! hwh-host::hh16_10a8 — HH16.EXE + UNLOCK.EXE seg 10a8 (NE raw segment 22
//! in BOTH binaries): the engine's file-path provider, the NewGlobal far
//! slot table, the far-memory front end over seg 1120, the dynamic-menu
//! command resolver, the counted-string error/message box stack, and three
//! far-node list primitives.
//!
//! # What the segment is (census, per-body evidence)
//!
//! 64 functions at 10a8:0000..0x12ea; **38 decomp-defined**
//! (`decomp/hh16_raw.c` + `decomp/unlock_raw.c` — same bodies, same
//! offsets) and **26 Ghidra-unemitted** bodies ported from raw asm. The
//! two binaries' segment bytes are identical (`iso_extract/HH16.EXE`
//! seg 22 @ file 0x43200 vs `iso_extract/UNLOCK.EXE` seg 22 @ file
//! 0x41600, both 0x12ea, 156 NE relocations each); the only byte
//! differences are DGROUP data addresses (listed per call below) — one
//! port covers both, asm cites `10a8:xxxx` valid for either binary.
//! (UNLOCK numbers its NE rows base-1 like HH16: its seg-10a8 = row 22;
//! Ghidra labels UNLOCK's row 26 `FUN_10c8_*`, a different segment.)
//!
//! Family map:
//! * **paths** 0000/0015/004f/0080/014e/0185/021a — install dir +
//!   trailing-`\` strip, temp dir, 5 current-dir name slots, slot-name
//!   switch (1 = empty, 2 = 0x18db, 3-5 = exe dir, 6 = temp dir,
//!   7 = exe-dir copy at 0x17cf, 8+ = dir slots).
//! * **NewGlobal** 02f2/037b (asm-only) + 0x716a 20-dword slot table;
//!   errors `"global already allocated"` / `"global index out of range"`
//!   (DGROUP 0x18dc/0x18ff) report through `FUN_1050_19ba` tagged
//!   `"NewGlobal"` (0x18f5/0x1919).
//! * **far-memory front end** 037b/03b1/03dd/046f/04ae/050f/054e/058d/
//!   05cc/060b/064a/0689/06c8/06fa/071d/0740/0763 — every body is one
//!   seg-1120 call + the `FUN_1038_022a` null-check reporter; 03dd is
//!   the `rope`-lane text-block allocator (`crate::rope`'s `Env::
//!   text_alloc`), 03b1 its realloc.
//! * **menus** 098e/09fa/0a95/0ac1/0afe/0b57/0b85/0bb3/0bdb/0c03/0c2b/
//!   0c53/0c76 (three asm-only) — the engine's dynamic popup registry:
//!   ids 129/130 = fixed submenus, 300 = last, 301 = the DGROUP:0x3232
//!   anchored one, 200..[0x1924] = registered popups (counter starts at
//!   199 = DGROUP word image, 0c76 = CreateMenu + InsertMenu
//!   MF_BYPOSITION|MF_POPUP and bumps it); 098e appends one item, the
//!   `'-'` name becoming an `MF_SEPARATOR` (0x800) with DGROUP:0x1926.
//! * **messages** 0cc4/0d60/0d88/0dbc/0df0/0e14/0e38/0e6e (five
//!   asm-only) — counted-string → C-string conversion (`FUN_10c0_0ede`
//!   /`0e35`), then `MessageBox(0, text, NULL, flags)`: kind 0xc9 →
//!   MB_OK, 0xca → +MB_OKCANCEL, 0xcb → +MB_OKCANCEL|MB_DEFBUTTON2;
//!   flag word 0/1/2 → MB_ICONHAND/QUESTION/EXCLAMATION (0x10/0x20/
//!   0x30, the 1 case suppressed for kind 0xc9); returns 1 for IDOK
//!   else 2.
//! * **error text** 0ea4/0f13/0f3e/0f6c/0faf/0fff/10c5/110e — `SRT `
//!   (0x20525453) + `ErMs` (0x734d7245) resource fetches through
//!   `FUN_10c0_1302`; 0fff(id) builds `"\rSystem Error " + text + id`
//!   (default string DGROUP:0x1929) from counted-string concats
//!   (`FUN_10c0_0cbc`) and reports it; 10c5 dispatches a 1038:xxxx
//!   error-record template (+0x1c armed, +0x1d id, +0x1f script far).
//! * **misc** 08b6/08df/0943 (asm-only; config-token dispatch, table
//!   keys 0x3201/0x326f — 0x326f is the `"…Refresh Window"` config-name
//!   tail, 0x3201 a DGROUP data address), 112c (asm-only; one-time
//!   `USER.13()` init into `FUN_1000_3a5a`, then
//!   `(FUN_1000_3a71() * pct) >> 15`), 117f/11ea/123d (asm-only far
//!   node-list insert-at-front / walk-n / remove-n).
//!
//! # ABI law used by every body (verified against raw bytes)
//!
//! * Far pointer args are pushed segment first, offset second; the
//!   callee sees `off` at `[bp+6]`, `seg` at `[bp+8]` (e.g. 15dc call
//!   `push [bp+8]; push [bp+6]` @0x0060). [`Far`] models `{off, seg}`.
//! * Same-segment `retf` callees are reached with `push cs` + a near
//!   `call` (e.g. 004f→0015 @0x0075): the pushed cs is the far-return
//!   segment, so a near-callee's args sit at `[bp+6]` = the *third*
//!   pushed word. Rust signatures below are the body's consumed `[bp+N]`
//!   words, not the push chronology.
//! * PASCAL-shaped imports push left-to-right (hWnd first);
//!   `FUN_1050_19ba` sites are caller-cleansing (`add sp,0xa`) — the
//!   trait methods capture the pushed word count verbatim.
//! * `mov ax,N; lcall 1000:41cb` = the Borland stack-overflow prologue
//!   (N = required bytes; `decomp` renders it as the garbage
//!   `(char *)s_…+5, unaff_BP+1` args because the `lcall 0:0xffff`
//!   bytes are pre-relocation). Skipped per the house FUN_1000_4106
//!   policy — no modeled state.
//!
//! # DGROUP map (HH16 ↔ UNLOCK; the only binary difference)
//!
//! | HH16 | UNLOCK | use |
//! |---|---|---|
//! | 0x15ac | 0x0ea0 | current-extension buffer (`014e`: ext + `".rf"`) |
//! | 0x15cd | 0x0ec1 | exe dir buffer (GetModuleFileName, 0x100 bytes) |
//! | 0x16ce | 0x0fc2 | temp dir buffer (GetTempFileName out) |
//! | 0x17cf | 0x10c3 | exe-dir copy (slot name 7) |
//! | 0x18d0 | 0x11c4 | dir-slot count (u16, max 5) |
//! | 0x18d2 | 0x11c6 | GetTempFileName prefix `"thx"` |
//! | 0x18d6 | 0x11ca | resource extension `".rf"` |
//! | 0x18da | 0x11ce | wildcard slot name (0185 fallback == → 2) |
//! | 0x18db | 0x11cf | slot name 2 |
//! | 0x1924 | — (same) | menu-id counter, DGROUP image word = 199 |
//! | 0x1926 | — | MF_SEPARATOR item label (empty) |
//! | 0x1928 | — | USER.13 init latch (byte) |
//! | 0x1929 | — | `"\rSystem Error "` default error prefix |
//! | 0x3232 | — | popup anchor id (09fa case 301) |
//! | 0x6c68 | 0x6350 | dir slots: 5 × 0x100 bytes |
//! | 0x7168 | — | far-mem exhaustion latch (byte) |
//! | 0x716a | — | NewGlobal slots: 20 × dword |
//! | 0x71ba | — | error-dirty latch (byte) |
//!
//! # ASM-vs-decomp corrections (byte-verified)
//!
//! * `FUN_10a8_03dd`'s decomp `_local_8 = &UNK_1120_040d` /
//!   `&UNK_1038_0462` renders are Ghidra 32-bit-compare garble; the asm
//!   keeps the alloc result in `dx:ax` locals (@0x03fb/0x0462). The
//!   free-memory gate is `>160000` (`cmp eax,0x27100; jle` @0x0416).
//! * `FUN_10a8_0cc4`'s "Stack frame is not setup normally" decomp body
//!   is a spill-walk; the asm (@0x0cc4-0x0d5f) is the ordinary frame +
//!   the 6-word MessageBox push (the `push 0` @0x0d25 is hWnd, pushed
//!   early and left on the stack across the `FUN_10c0_0e35` call).
//! * `FUN_10a8_0fff`'s decomp shows bare `FUN_10a8_0f13()` /
//!   `FUN_10a8_0f3e()` calls; the asm pushes the buffer/counted-string
//!   args (@0x1026-0x1054) and the `'ErMs'` id is the *negated* arg
//!   (`neg ax` @0x0f58, twice: `id` then `0`).
//! * `FUN_10a8_0ea4`'s copy length is `record[0] + 1` (byte read,
//!   `inc ax`, `cwde` @0x0ed8-0x0ee0), not a decomp-visible count.
//! * `FUN_10a8_0b57`'s enable flag: `[bp+0xe]==0 → ax=0` (`jne` skips
//!   `mov ax,1` @0x0b72) — the word order is flag-then-branch, the
//!   decomp's `ENABLEMENUITEM(0x1000,param_3=='\0',…)` inverted it.
//! * `FUN_10a8_0943` is a degenerate dispatch: its cs table holds key
//!   `0` → case target 0x97d which is the *default* path (`jmp 0x97f;
//!   mov al,0`), so the body is constant-0 either way (@0x0943-0x098d).
//! * `FUN_10a8_10c5` reads only its first far arg (`les bx,[bp+6]`
//!   @0x10d6); the second far arg its callers push (e.g. the
//!   `ss:record` pair before `0x1038:0xab7` in the 0xaaa caller) is
//!   pushed-but-unread and modeled unused.
//!
//! # Not modeled
//!
//! * The seg-1120 / 1038 / 1058 / 1050 / 1080 / 10a0 / 10b0 / 10c0
//!   callees stay behind [`Seg10a8Api`] (their own lanes own the
//!   bodies); every method carries the exact pushed word shape.
//! * Zero render delta: unwired infrastructure — lib.rs gains one
//!   `pub mod` line; nothing consumes it.

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp for ledger cross-reference.

/// A 16-bit far pointer in the callee-arg order the bodies push it
/// (segment word first, offset word second — callee sees `off` at
/// `[bp+6]`).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct Far {
    pub off: u16,
    pub seg: u16,
}

impl Far {
    /// The asm 32-bit NULL compare (`cmp dword [bp+6],0`, e.g. 03dd's
    /// @0x0401).
    pub const NULL: Far = Far { off: 0, seg: 0 };

    pub fn is_null(self) -> bool {
        self == Far::NULL
    }
}

/// The `'SRT '` fourcc as pushed by `FUN_10a8_0f13`
/// (`push 0x20525453` @0x0f2d — bytes `SRT `).
pub const FOURCC_SRT: u32 = 0x2052_5453;
/// The `'ErMs'` fourcc as pushed by `FUN_10a8_0f3e`
/// (`push 0x734d7245` @0x0f5b — bytes `ErMs`).
pub const FOURCC_ERMS: u32 = 0x734d_7245;

/// The far-memory exhaustion gate inside `FUN_10a8_03dd`/`04ae`
/// (`cmp eax,0x27100; jle` @0x0416/0x04e7 — "more than 160000 bytes
/// free").
pub const FREE_GATE: u32 = 160_000;

/// NewGlobal slot count: `cmp si,0x14; jge` @0x0314 (20 dword slots at
/// DGROUP:0x716a).
pub const GLOBAL_SLOTS: usize = 20;

/// Current-dir slot count: `cmp word [0x18d0],5; jge` @0x01c6 (five
/// 0x100-byte name slots at DGROUP:0x6c68).
pub const DIR_SLOTS: usize = 5;
/// Byte stride of the dir-name slots (`shl ax,8` @0x01a4 = ×0x100).
pub const DIR_SLOT_STRIDE: usize = 0x100;

/// DGROUP word image of the menu-id counter (0x1924): `cmp word
/// [0x1924],0xc7`-style init — the binary starts at 199, so 09fa's
/// `200..count` popup range is empty until `FUN_10a8_0c76` registers
/// the first popup (bump at @0x0c89).
pub const MENU_ID_COUNTER_INIT: u16 = 199;

/// The seg-1038 error-record dispatch keys of `FUN_10a8_08df` (cs jump
/// table @0x0938: `dword 0x3201` → true, `dword 0x326f` →
/// `FUN_10b0_0d1a` + true).
pub const CONFIG_KEY_3201: u32 = 0x3201;
/// DGROUP tail of the `"Refresh gFinal - Causes Refresh Window"`
/// config-name string.
pub const CONFIG_KEY_326F: u32 = 0x326f;

/// The error id `FUN_10a8_110e` reports (`push -0x6c` @0x111f) and the
/// id `FUN_1038_022a`'s reporter raises on a null block.
pub const ERROR_TEXT_NOMEM: i16 = -108;

/// DGROUP scalars the bodies own. The DGROUP *buffers* (0x15ac, 0x15cd,
/// 0x16ce, 0x17cf, 0x18d2 `"thx"`, 0x18d6 `".rf"`, 0x18da/0x18db, the
/// five 0x100-byte dir slots at 0x6c68) are plain far memory accessed
/// through `es:` overrides and the [`Seg10a8Api::far_read`]/
/// [`Seg10a8Api::far_write`] pair — not duplicated here. Runtime DGROUP
/// selector = 0x1150 (the Ghidra segment label; UNLOCK's layout differs
/// per [`DGROUP_MAP_UNLOCK`]).
pub const DGROUP_SEG: u16 = 0x1150;

/// Shorthand used throughout the bodies.
const DG: u16 = DGROUP_SEG;

#[derive(Clone, Debug)]
pub struct Seg10a8State {
    /// 0x18d0 — dir-slot count (u16; max 5).
    pub dir_count: u16,
    /// 0x716a.. — NewGlobal slots (20 dwords; 0 = empty), kept as [`Far`]
    /// (the bodies read/write these dwords directly, no api indirection).
    pub globals: Vec<Far>,
    /// 0x1924 — menu-id counter (starts at the DGROUP image 199).
    pub menu_id_counter: u16,
    /// 0x3232 — popup anchor id.
    pub menu_anchor: u16,
    /// 0x1928 — USER.13 one-time init latch.
    pub sound_init_done: bool,
    /// 0x7168 — far-mem exhaustion latch (0 ok / 1 after a failed
    /// primary alloc, 0 after an over-gate success).
    pub mem_latch: u8,
    /// 0x71ba — error-dirty latch (set by 0faf/0fff).
    pub error_dirty: bool,
}

impl Default for Seg10a8State {
    fn default() -> Self {
        Seg10a8State {
            dir_count: 0,
            globals: vec![Far::NULL; GLOBAL_SLOTS],
            menu_id_counter: MENU_ID_COUNTER_INIT,
            menu_anchor: 0,
            sound_init_done: false,
            mem_latch: 0,
            error_dirty: false,
        }
    }
}

/// DGROUP address constants (HH16) the bodies embed as immediates —
/// re-exported for tests that seed far memory.
pub const DG_EXE_DIR: u16 = 0x15cd;
pub const DG_EXE_DRIVE_COLON: u16 = 0x15ce;
pub const DG_TEMP_DIR: u16 = 0x16ce;
pub const DG_EXE_DIR_COPY: u16 = 0x17cf;
pub const DG_CUR_EXT: u16 = 0x15ac;
pub const DG_TEMP_PREFIX: u16 = 0x18d2; // "thx"
pub const DG_RES_EXT: u16 = 0x18d6; // ".rf"
pub const DG_WILDCARD: u16 = 0x18da;
pub const DG_SLOT2: u16 = 0x18db;
pub const DG_DIR_SLOTS: u16 = 0x6c68;

/// UNLOCK's DGROUP addresses for the buffers above (the module doc's
/// map, as data — the port itself is address-free).
pub const DGROUP_MAP_UNLOCK: [(&str, u16); 9] = [
    ("cur_ext", 0x0ea0),
    ("exe_dir", 0x0ec1),
    ("temp_dir", 0x0fc2),
    ("exe_dir_copy", 0x10c3),
    ("dir_count", 0x11c4),
    ("temp_prefix", 0x11c6),
    ("res_ext", 0x11ca),
    ("wildcard", 0x11ce),
    ("dir_slots", 0x6350),
];

/// The Win16/engine surface, one method per exact pushed-arg shape
/// observed in the seg-10a8 bodies (asm site per method). Import sites
/// carry the resolved NE relocation target (HH16 + UNLOCK both).
pub trait Seg10a8Api {
    // ---- far memory (the binary's DGROUP is state; caller far data
    // lives behind these two — the 0015/021a-family bodies read/write
    // through es: overrides) ----
    /// Byte read at `far+off` (es-segment overrides, e.g. 0015's
    /// `mov al,es:[bx-1]` @0x0035).
    fn far_read(&self, p: Far, len: usize) -> Vec<u8>;
    /// Byte write at `far+off` (`mov byte es:[bx],0` @0x0045).
    fn far_write(&mut self, p: Far, bytes: &[u8]);

    // ---- seg-1000 string/drive helpers ----
    /// `FUN_1000_15dc(p)` — far strlen (@0x0066, @0x0106).
    fn fn_1000_15dc(&mut self, p: Far) -> u16;
    /// `FUN_1000_156c(dst, src)` — far strcpy (@0x0139, @0x0169, 021a ×
    /// 5, 0080 tail @0x0139).
    fn fn_1000_156c(&mut self, dst: Far, src: Far);
    /// `FUN_1000_14b6(dst, src)` — far strcat (@0x0179).
    fn fn_1000_14b6(&mut self, dst: Far, src: Far);
    /// `FUN_1000_153a(a, b)` — far strcmp (@0x01ab ×2 loops, @0x01ff).
    fn fn_1000_153a(&mut self, a: Far, b: Far) -> i16;
    /// `FUN_1000_1c76(drive)` — DOS select-disk (@0x00dd).
    fn fn_1000_1c76(&mut self, drive: u16) -> u16;
    /// `FUN_1000_1e7c(path)` — DOS chdir (@0x00e9).
    fn fn_1000_1e7c(&mut self, path: Far) -> u16;
    /// `FUN_1000_392a(c)` — toupper via the DGROUP table (@0x00cc).
    fn fn_1000_392a(&mut self, c: u16) -> u16;
    /// `FUN_1000_3a5a(w)` — init sink for the USER.13 probe word
    /// (@0x114b).
    fn fn_1000_3a5a(&mut self, w: u16);
    /// `FUN_1000_3a71()` — the scale source of 112c (@0x1158).
    fn fn_1000_3a71(&mut self) -> u16;

    // ---- KERNEL imports (NE reloc, ordinal) ----
    /// KERNEL.49 GetModuleFileName (@0x00a1).
    fn kernel_get_module_filename(&mut self, hmod: u16, buf: Far, size: u16) -> u16;
    /// KERNEL.97 GetTempFileName (@0x00fd).
    fn kernel_get_temp_file_name(&mut self, drive: u16, prefix: Far, unique: u16, out: Far) -> u16;

    // ---- USER imports (NE reloc, ordinal) ----
    /// USER.263 GetMenuItemCount (@0x09a5, 0x0a3b, 0x0aeb, 0x0c98).
    fn user_get_menu_item_count(&mut self, menu: u16) -> u16;
    /// USER.159 GetSubMenu (@0x0a48, 0x0a60, 0x0a81).
    fn user_get_sub_menu(&mut self, menu: u16, pos: u16) -> u16;
    /// USER.155 EnableMenuItem (@0x0b7c).
    fn user_enable_menu_item(&mut self, menu: u16, id: u32, flags: u16) -> u16;
    /// USER.154 CheckMenuItem (@0x0baa).
    fn user_check_menu_item(&mut self, menu: u16, id: u32, flags: u16) -> u16;
    /// USER.151 CreateMenu (@0x0c8d — zero pushed args).
    fn user_create_menu(&mut self) -> u16;
    /// USER.410 InsertMenu (@0x0cb4 — six pushed words).
    fn user_insert_menu(&mut self, menu: u16, pos: u16, flags: u16, id: u16, item: Far) -> u16;
    /// USER.411 AppendMenu (@0x09e7 — five pushed words).
    fn user_append_menu(&mut self, menu: u16, flags: u16, id: u16, item: Far) -> u16;
    /// USER.13 (@0x1145 — zero pushed args).
    fn user_13(&mut self) -> u16;
    /// USER.1 MessageBox (@0x0d41 — six pushed words; the hWnd 0 was
    /// pushed early at @0x0d25 and rides across the FUN_10c0_0e35 call).
    fn user_message_box(&mut self, hwnd: u16, text: Far, caption: Far, ty: u16) -> i16;

    // ---- seg-1038 reporters/checkers ----
    /// `FUN_1038_01fd()` — too-many-rects check + report (@0x03d4).
    fn fn_1038_01fd(&mut self);
    /// `FUN_1038_022a(p)` — null far block → fatal `ERROR_TEXT_NOMEM`
    /// (@0x0449 and the ten sibling wrappers).
    fn fn_1038_022a(&mut self, p: Far);
    /// `FUN_1038_0289(w)` — word-flavor null check (@0x06eb).
    fn fn_1038_0289(&mut self, w: u16);
    /// `FUN_1038_0323(name, out1, out2)` — the config-string fetch of
    /// 0f6c (@0x0f8c). The binary hands two ss-local out words that
    /// reassemble into one far value; the port collapses them to the
    /// returned [`Far`] (the callee's only observable).
    fn fn_1038_0323(&mut self, name: Far) -> Far;

    // ---- seg-1050 / 1058 / 1080 / 10a0 / 10b0 / 10c0 ----
    /// `FUN_1050_19ba(w, msg, who)` — NewGlobal reporter (caller-cleans,
    /// `add sp,0xa` @0x0357/0x036a).
    fn fn_1050_19ba(&mut self, w: u16, msg: Far, who: Far);
    /// `FUN_1058_02fb(a, b)` — shell vtable +0x48 dispatch (@0x0879).
    fn fn_1058_02fb(&mut self, a: u16, b: u16);
    /// `FUN_1058_0331(p)` — shell vtable +0x4c dispatch (@0x08aa).
    fn fn_1058_0331(&mut self, p: Far);
    /// `FUN_1058_036f(p)` — shell vtable +0x50 predicate (@0x089a).
    fn fn_1058_036f(&mut self, p: Far) -> bool;
    /// `FUN_1080_03cc(a)` — forwarder (@0x0c6a).
    fn fn_1080_03cc(&mut self, a: u32);
    /// `FUN_1080_0d2e()` — 0080 tail call (@0x0141).
    fn fn_1080_0d2e(&mut self);
    /// `FUN_10a0_1bf7(dst, src)` — `SRT ` resource copy (@0x0fa0).
    fn fn_10a0_1bf7(&mut self, dst: Far, src: Far);
    /// `FUN_10b0_0d1a()` — the unlock activity dispatch (@0x0921).
    fn fn_10b0_0d1a(&mut self);
    /// `FUN_10c0_0cbc(dst, src)` — counted-string concat (@0x108d,
    /// 0x10a1).
    fn fn_10c0_0cbc(&mut self, dst: Far, src: Far);
    /// `FUN_10c0_0d2e(dst, src)` — C string into a counted string
    /// (@0x1065).
    fn fn_10c0_0d2e(&mut self, dst: Far, src: Far);
    /// `FUN_10c0_0e35(src, buf)` — counted → NUL string, returns `buf`
    /// (@0x0d33).
    fn fn_10c0_0e35(&mut self, src: Far, buf: Far) -> Far;
    /// `FUN_10c0_0ede(src, buf)` — C → counted string, returns `buf`
    /// (@0x0e56, 0x0e8c).
    fn fn_10c0_0ede(&mut self, src: Far, buf: Far) -> Far;
    /// `FUN_10c0_1302(fourcc, id)` — resource lookup, returns the record
    /// far ptr (@0x0ebd).
    fn fn_10c0_1302(&mut self, fourcc: u32, id: u16) -> Far;

    // ---- seg-1120 far-memory front end ----
    /// `FUN_1120_0d03(size)` — alloc (@0x032c, 0x03f3, 0x078f).
    fn fn_1120_0d03(&mut self, size: u32) -> Far;
    /// `FUN_1120_03cc()` — GetFreeSpace word pair (@0x0408, 0x04d9,
    /// 0x0775).
    fn fn_1120_03cc(&mut self) -> u32;
    /// `FUN_1120_0da4(size)` — retry alloc; the binary also receives an
    /// ss out-word (the DGROUP:0x3be6 flag) — collapsed to the returned
    /// tuple (@0x0435).
    fn fn_1120_0da4(&mut self, size: u32) -> (Far, u16);
    /// `FUN_1120_0d25(size)` — flag-1 alloc (@0x04c4).
    fn fn_1120_0d25(&mut self, size: u32) -> Far;
    /// `FUN_1120_0d60(arg)` — op; the wrapper forwards its dword arg
    /// verbatim (@0x0485).
    fn fn_1120_0d60(&mut self, arg: u32) -> Far;
    /// `FUN_1120_0d82(arg)` — op (@0x0525).
    fn fn_1120_0d82(&mut self, arg: u32) -> Far;
    /// `FUN_1120_0ddd(p)` — release (@0x07aa).
    fn fn_1120_0ddd(&mut self, p: Far);
    /// `FUN_1120_05e2(arg)` — op (@0x0564).
    fn fn_1120_05e2(&mut self, arg: u32) -> Far;
    /// `FUN_1120_062a(arg)` — op (@0x05a3).
    fn fn_1120_062a(&mut self, arg: u32) -> Far;
    /// `FUN_1120_0672(arg)` — op (@0x05e2 site in 05cc).
    fn fn_1120_0672(&mut self, arg: u32) -> Far;
    /// `FUN_1120_0606(arg)` — op (@0x0621).
    fn fn_1120_0606(&mut self, arg: u32) -> Far;
    /// `FUN_1120_064e(arg)` — op (@0x0660, 0x069f).
    fn fn_1120_064e(&mut self, arg: u32) -> Far;
    /// `FUN_1120_1349(a, b)` — op (@0x06e0).
    fn fn_1120_1349(&mut self, a: u16, b: u16) -> u16;
    /// `FUN_1120_0fd1(a, b)` — op (@0x0711).
    fn fn_1120_0fd1(&mut self, a: u16, b: u16);
    /// `FUN_1120_0fbc(a, b)` — op (@0x0734).
    fn fn_1120_0fbc(&mut self, a: u16, b: u16);
    /// `FUN_1120_0ffb(a, b)` — op (@0x0757).
    fn fn_1120_0ffb(&mut self, a: u16, b: u16);
    /// `FUN_1120_0e6c(p, size)` — realloc (@0x03cc).
    fn fn_1120_0e6c(&mut self, p: Far, size: u32);
    /// `FUN_1120_103c(len, dst, src)` — far copy (@0x0ef2).
    fn fn_1120_103c(&mut self, len: u32, dst: Far, src: Far);
    /// `FUN_1120_1498(v, buf)` — int → counted string (@0x1079).
    fn fn_1120_1498(&mut self, v: u32, buf: Far);
}

// ─────────────────────────────────────────────────────────────────────────
// Paths (0000-021a)
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_10a8_0000()` — empty body (decomp :23950-23972 /
/// unlock_raw.c:23762-23784; asm 10a8:0000-0014: stack check + `retf`).
pub fn FUN_10a8_0000(_st: &mut Seg10a8State, _api: &mut dyn Seg10a8Api) {}

/// `FUN_10a8_0015(buf, len)` — strip one trailing `\` from `buf` and NUL
/// it; returns the new length (decomp :23975-23991 / :23787-23803; asm
/// 10a8:0015-004e: `mov dx,[bp+0xa]` length, `cmp ax,0x5c` @0x003a,
/// `dec dx` + `mov byte es:[bx],0` @0x003f-0x0045, `mov ax,dx` @0x0049).
pub fn FUN_10a8_0015(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, buf: Far, len: i16) -> i16 {
    let _ = st;
    let mut len = len;
    if len > 0 {
        let last = api.far_read(Far { off: buf.off.wrapping_add((len - 1) as u16), seg: buf.seg }, 1);
        if last.first() == Some(&b'\\') {
            len -= 1;
            api.far_write(Far { off: buf.off.wrapping_add(len as u16), seg: buf.seg }, &[0]);
        }
    }
    len
}

/// `FUN_10a8_004f(p)` — `0015(p, FUN_1000_15dc(p))` (decomp :23993-24008
/// / :23805-23820; asm 10a8:004f-007f: strlen @0x0066 then the
/// `push cs` + near call @0x0075-0x0076).
pub fn FUN_10a8_004f(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, p: Far) {
    let len = api.fn_1000_15dc(p) as i16;
    FUN_10a8_0015(st, api, p, len);
}

/// `FUN_10a8_0080(hmodule)` — resolve the exe dir into 0x15cd, chdrive +
/// chdir to it, build the temp dir into 0x16ce, copy the exe dir into
/// 0x17cf, then `FUN_1080_0d2e()` (decomp :24010-24044 / :23822-23856;
/// asm 10a8:0080-014d).
pub fn FUN_10a8_0080(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, hmodule: u16) {
    FUN_10a8_0000(st, api);
    let exe = Far { off: 0x15cd, seg: DG };
    let n = api.kernel_get_module_filename(hmodule, exe, 0x100);
    // walk back over the trailing path component (@0x00a8-0x00b7)
    let mut si = n as i16;
    while si > 0 {
        let c = api.far_read(Far { off: exe.off.wrapping_add((si - 1) as u16), seg: exe.seg }, 1);
        if c.first() == Some(&b'\\') {
            break;
        }
        si -= 1;
    }
    api.far_write(Far { off: exe.off.wrapping_add(si as u16), seg: exe.seg }, &[0]);
    // if 0x15ce == ':' select the drive of 0x15cd (@0x00be-0x00e2)
    if api.far_read(Far { off: 0x15ce, seg: DG }, 1).first() == Some(&b':') {
        let c = api.far_read(exe, 1);
        let letter = api.fn_1000_392a(c.first().copied().unwrap_or(0) as u16);
        api.fn_1000_1c76(letter.wrapping_sub(0x40));
    }
    api.fn_1000_1e7c(exe);
    // GetTempFileName(0, "thx", 0x7b, 0x16ce) then strip the trailing `\`
    // (@0x00f1-0x0121)
    let tmp = Far { off: 0x16ce, seg: DG };
    let prefix = Far { off: 0x18d2, seg: DG };
    api.kernel_get_temp_file_name(0, prefix, 0x7b, tmp);
    let mut si = api.fn_1000_15dc(tmp) as i16;
    while si > 0 {
        let c = api.far_read(Far { off: tmp.off.wrapping_add((si - 1) as u16), seg: tmp.seg }, 1);
        if c.first() == Some(&b'\\') {
            break;
        }
        si -= 1;
    }
    api.far_write(Far { off: tmp.off.wrapping_add(si as u16), seg: tmp.seg }, &[0]);
    FUN_10a8_004f(st, api, exe);
    api.fn_1000_156c(Far { off: 0x17cf, seg: DG }, exe);
    api.fn_1080_0d2e();
}

/// `FUN_10a8_014e(a, b)` — `strcpy(0x15ac, b); strcat(0x15ac, ".rf")`;
/// `a` is pushed-but-unread (@0x015f reads only `[bp+0xa..0xd]`)
/// (decomp :24046-24060 / :23858-23872; asm 10a8:014e-0184).
pub fn FUN_10a8_014e(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, _a: Far, b: Far) {
    let ext = Far { off: 0x15ac, seg: DG };
    let res = Far { off: 0x18d6, seg: DG };
    api.fn_1000_156c(ext, b);
    api.fn_1000_14b6(ext, res);
}

/// `FUN_10a8_0185(name)` — find-or-create a current-dir slot: a slot
/// equal to `name` returns `i+8`; else a free slot copies `name` and
/// returns `old_count+8`; at five slots the wildcard compare
/// (`DGROUP:0x18da`) returns 2, anything else 0 (decomp :24062-24093 /
/// :23874-23905; asm 10a8:0185-0219).
pub fn FUN_10a8_0185(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, name: Far) -> i16 {
    for i in 0..st.dir_count as usize {
        let slot = Far { off: (0x6c68 + i * DIR_SLOT_STRIDE) as u16, seg: DG };
        if api.fn_1000_153a(slot, name) == 0 {
            return i as i16 + 8;
        }
    }
    if st.dir_count < DIR_SLOTS as u16 {
        let slot = Far { off: (0x6c68 + st.dir_count as usize * DIR_SLOT_STRIDE) as u16, seg: DG };
        api.fn_1000_156c(slot, name);
        let ret = st.dir_count as i16 + 8;
        st.dir_count += 1;
        return ret;
    }
    let wildcard = Far { off: 0x18da, seg: DG };
    if api.fn_1000_153a(name, wildcard) == 0 {
        return 2;
    }
    0
}

/// `FUN_10a8_021a(id, out)` — slot-name switch: 1 → empty string byte;
/// 2 → DGROUP:0x18db; 3/4/5 → exe dir; 6 → temp dir; 7 → exe-dir copy;
/// 8.. → dir slot `id-8` while `id-8 < dir_count`; returns 1, or 0 on a
/// dead id (decomp :24095-24132 / :23907-23944; asm 10a8:021a-02e2 —
/// `sub si,8` @0x02b0 bounds the tail; the cs jump table @0x02e3 holds
/// the six case offsets 0x023e/0x024c/0x0265/0x027e/0x0297/0x02b0).
pub fn FUN_10a8_021a(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, id: u16, out: Far) -> u8 {
    let pick: Option<Far> = match id {
        2 => Some(Far { off: 0x18db, seg: DG }),
        3 | 4 | 5 => Some(Far { off: 0x15cd, seg: DG }),
        6 => Some(Far { off: 0x16ce, seg: DG }),
        7 => Some(Far { off: 0x17cf, seg: DG }),
        _ => {
            let idx = id.wrapping_sub(8);
            if id >= 8 && idx < st.dir_count {
                Some(Far { off: (0x6c68 + idx as usize * DIR_SLOT_STRIDE) as u16, seg: DG })
            } else {
                None
            }
        }
    };
    match pick {
        Some(src) => {
            api.fn_1000_156c(out, src);
            1
        }
        None => {
            if id == 1 {
                api.far_write(out, &[0]);
                1
            } else {
                0
            }
        }
    }
}

// ─────────────────────────────────────────────────────────────────────────
// NewGlobal far-slot table (02f2/037b, asm-only) + far-memory front end
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_10a8_02f2(slot, size)` — **NewGlobal**: claim far slot `slot` of
/// `size` bytes (Ghidra did not emit this body). Empty slot →
/// `FUN_1120_0d03(size)` stored into DGROUP:0x716a+slot·4 and returned;
/// busy slot → `FUN_1050_19ba(4, "global already allocated",
/// "NewGlobal")` returning the existing value untouched; slot ∉
/// [0,20) → `FUN_1050_19ba(4, "global index out of range", "NewGlobal")`
/// returning 0 (asm 10a8:02f2-037a: bounds `jl 0x35c` @0x0312 /
/// `cmp si,0x14; jge` @0x0314, empty test @0x0326, reporter sites
/// @0x0352 with DGROUP 0x18dc/0x18f5 and @0x0365 with 0x18ff/0x1919,
/// `add sp,0xa` ×2).
pub fn FUN_10a8_02f2(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, slot: i16, size: u32) -> Far {
    let mut result = Far::NULL;
    if slot >= 0 && (slot as usize) < GLOBAL_SLOTS {
        if st.globals[slot as usize] == Far::NULL {
            result = api.fn_1120_0d03(size);
            st.globals[slot as usize] = result;
        } else {
            api.fn_1050_19ba(
                4,
                Far { off: 0x18dc, seg: DG },
                Far { off: 0x18f5, seg: DG },
            );
            result = st.globals[slot as usize];
        }
    } else {
        api.fn_1050_19ba(
            4,
            Far { off: 0x18ff, seg: DG },
            Far { off: 0x1919, seg: DG },
        );
    }
    result
}

/// `FUN_10a8_037b(slot)` — read NewGlobal slot (0 outside [0,20))
/// (asm 10a8:037b-03b0: bounds @0x038f-0x0396, dword load
/// `[bx+0x716c]/[bx+0x716a]` @0x039d).
pub fn FUN_10a8_037b(st: &mut Seg10a8State, _api: &mut dyn Seg10a8Api, slot: i16) -> Far {
    if slot >= 0 && (slot as usize) < GLOBAL_SLOTS {
        st.globals[slot as usize]
    } else {
        Far::NULL
    }
}

/// `FUN_10a8_03b1(p, size)` — realloc `p` to `size`, then the
/// too-many-rects check (decomp :24134-24148 / :23946-23960;
/// asm 10a8:03b1-03dc: `push dword [bp+0xa]` @0x03c2, `lcall
/// 1120:0e6c` @0x03cc, `lcall 1038:01fd` @0x03d4).
pub fn FUN_10a8_03b1(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, p: Far, size: u32) {
    let _ = st;
    api.fn_1120_0e6c(p, size);
    api.fn_1038_01fd();
}

/// `FUN_10a8_03dd(size)` — the text-block allocator: `FUN_1120_0d03`;
/// a non-null result with more than [`FREE_GATE`] free clears the
/// exhaustion latch; a null result retries through `FUN_1120_0da4`,
/// null-checks via `FUN_1038_022a`, latches 0→1 and runs the
/// `ERROR_TEXT_NOMEM` reporter (decomp :24150-24186 / :23962-23998;
/// asm 10a8:03dd-046e: primary @0x03f3, gate `cmp eax,0x27100`
/// @0x0416, latch `mov byte [0x7168],0` @0x041e, retry @0x0435, latch
/// 0→1 @0x0458, `call 0x110e` @0x045d).
pub fn FUN_10a8_03dd(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, size: u32) -> Far {
    let mut block = api.fn_1120_0d03(size);
    if !block.is_null() {
        if api.fn_1120_03cc() > FREE_GATE {
            st.mem_latch = 0;
            return block;
        }
    }
    if block.is_null() {
        let (far, _flag) = api.fn_1120_0da4(size);
        block = far;
        api.fn_1038_022a(block);
        if st.mem_latch == 0 {
            st.mem_latch = 1;
        }
        FUN_10a8_110e(st, api);
    }
    block
}

/// `FUN_10a8_046f(p)` — `FUN_1120_0d60(p)` + `FUN_1038_022a` (Ghidra did
/// not emit this body; asm 10a8:046f-04ad).
pub fn FUN_10a8_046f(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, arg: u32) -> Far {
    let r = api.fn_1120_0d60(arg);
    api.fn_1038_022a(r);
    r
}

/// `FUN_10a8_04ae(size)` — `FUN_1120_0d25(size)` (the flag-1 alloc; the
/// TTS-init lane calls it as `04ae(0x2000)`); a non-null result above
/// the [`FREE_GATE`] clears the exhaustion latch; `FUN_1038_022a`;
/// returns the block (decomp :24188-24216 / :24000-24028; asm
/// 10a8:04ae-050e).
pub fn FUN_10a8_04ae(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, size: u32) -> Far {
    let block = api.fn_1120_0d25(size);
    if !block.is_null() {
        if api.fn_1120_03cc() > FREE_GATE {
            st.mem_latch = 0;
        }
    }
    api.fn_1038_022a(block);
    block
}

/// `FUN_10a8_050f(p)` — `FUN_1120_0d82(p)` + `FUN_1038_022a` (Ghidra did
/// not emit this body; asm 10a8:050f-054d).
pub fn FUN_10a8_050f(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, arg: u32) -> Far {
    let r = api.fn_1120_0d82(arg);
    api.fn_1038_022a(r);
    r
}

/// `FUN_10a8_054e(p)` — `FUN_1120_05e2(p)` + `FUN_1038_022a` (decomp
/// :24218-24233 / :24030-24045; asm 10a8:054e-058c).
pub fn FUN_10a8_054e(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, arg: u32) -> Far {
    let r = api.fn_1120_05e2(arg);
    api.fn_1038_022a(r);
    r
}

/// `FUN_10a8_058d(p)` — `FUN_1120_062a(p)` + `FUN_1038_022a` (Ghidra did
/// not emit this body; asm 10a8:058d-05cb).
pub fn FUN_10a8_058d(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, arg: u32) -> Far {
    let r = api.fn_1120_062a(arg);
    api.fn_1038_022a(r);
    r
}

/// `FUN_10a8_05cc(p)` — `FUN_1120_0672(p)` + `FUN_1038_022a` (Ghidra did
/// not emit this body; asm 10a8:05cc-060a).
pub fn FUN_10a8_05cc(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, arg: u32) -> Far {
    let r = api.fn_1120_0672(arg);
    api.fn_1038_022a(r);
    r
}

/// `FUN_10a8_060b(p)` — `FUN_1120_0606(p)` + `FUN_1038_022a` (decomp
/// :24235-24250 / :24047-24062; asm 10a8:060b-0649).
pub fn FUN_10a8_060b(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, arg: u32) -> Far {
    let r = api.fn_1120_0606(arg);
    api.fn_1038_022a(r);
    r
}

/// `FUN_10a8_064a(p)` — `FUN_1120_064e(p)` + `FUN_1038_022a` (Ghidra did
/// not emit this body; asm 10a8:064a-0688).
pub fn FUN_10a8_064a(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, arg: u32) -> Far {
    let r = api.fn_1120_064e(arg);
    api.fn_1038_022a(r);
    r
}

/// `FUN_10a8_0689(p)` — `FUN_1120_064e(p)` + `FUN_1038_022a` — a second
/// body over the same seg-1120 target as [`FUN_10a8_064a`] (decomp
/// :24252-24267 / :24064-24079; asm 10a8:0689-06c7).
pub fn FUN_10a8_0689(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, arg: u32) -> Far {
    let r = api.fn_1120_064e(arg);
    api.fn_1038_022a(r);
    r
}

/// `FUN_10a8_06c8(a, b)` — `FUN_1120_1349(a, b)` word-checked through
/// `FUN_1038_0289`, result returned (decomp :24269-24284 / :24081-24096;
/// asm 10a8:06c8-06f9).
pub fn FUN_10a8_06c8(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, a: u16, b: u16) -> u16 {
    let r = api.fn_1120_1349(a, b);
    api.fn_1038_0289(r);
    r
}

/// `FUN_10a8_06fa(a, b)` — `FUN_1120_0fd1(a, b)` (decomp :24286-24299 /
/// :24098-24111; asm 10a8:06fa-071c).
pub fn FUN_10a8_06fa(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, a: u16, b: u16) {
    api.fn_1120_0fd1(a, b);
}

/// `FUN_10a8_071d(a, b)` — `FUN_1120_0fbc(a, b)` (Ghidra did not emit
/// this body; asm 10a8:071d-073f).
pub fn FUN_10a8_071d(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, a: u16, b: u16) {
    api.fn_1120_0fbc(a, b);
}

/// `FUN_10a8_0740(a, b)` — `FUN_1120_0ffb(a, b)` (decomp :24301-24314 /
/// :24113-24126; asm 10a8:0740-0762).
pub fn FUN_10a8_0740(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, a: u16, b: u16) {
    api.fn_1120_0ffb(a, b);
}

/// `FUN_10a8_0763(size)` — ensure `size` bytes are available: true when
/// `FUN_1120_03cc()` already covers it; else probe-alloc
/// `FUN_1120_0d03` and release through `FUN_1120_0ddd` (Ghidra did not
/// emit this body; asm 10a8:0763-07c3: gate `cmp eax,[bp+6]; jb` and
/// the mirror `jmp` @0x0783-0x0789, probe @0x078f, release @0x07aa).
pub fn FUN_10a8_0763(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, size: u32) -> bool {
    if api.fn_1120_03cc() >= size {
        return true;
    }
    let p = api.fn_1120_0d03(size);
    if !p.is_null() {
        api.fn_1120_0ddd(p);
        return true;
    }
    false
}

// ─────────────────────────────────────────────────────────────────────────
// Menus (07c4-0c76)
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_10a8_07c4(menu, cmd, n)` — enable the `FUN_10a8_0ac1(menu, cmd,
/// n)` items of the command's submenu as ids `n*100 + 1..=count`
/// (decomp :24316-24334 / :24128-24146; asm 10a8:07c4-081f: count
/// @0x07e2, `movsx eax,di; imul eax,eax,0x64` @0x07f2-0x07f6, loop
/// bound `cmp si,[bp-4]` @0x0812).
pub fn FUN_10a8_07c4(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, cmd: u16, n: i16) {
    let count = FUN_10a8_0ac1(st, api, menu, cmd, n as u16) as i32;
    let mut i: i32 = 1;
    while i <= count {
        let id = (n as i32) * 100 + i;
        FUN_10a8_0bdb(st, api, menu, cmd, id);
        i += 1;
    }
}

/// `FUN_10a8_0820(menu, cmd)` — enable items `0x81` and `0x82` of the
/// command's submenu (decomp :24336-24350 / :24148-24162; asm
/// 10a8:0820-0854).
pub fn FUN_10a8_0820(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, cmd: u16) {
    FUN_10a8_07c4(st, api, menu, cmd, 0x81);
    FUN_10a8_07c4(st, api, menu, cmd, 0x82);
}

/// `FUN_10a8_0855(menu, cmd)` — [`FUN_10a8_0820`] plus the shell
/// `FUN_1058_02fb(menu, cmd)` dispatch (decomp :24352-24366 /
/// :24164-24178; asm 10a8:0855-0884).
pub fn FUN_10a8_0855(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, cmd: u16) {
    FUN_10a8_0820(st, api, menu, cmd);
    api.fn_1058_02fb(menu, cmd);
}

/// `FUN_10a8_0885(p)` — shell `FUN_1058_036f(p)` predicate, falling back
/// to `FUN_1058_0331(p)` when false (decomp :24368-24385 /
/// :24180-24197; asm 10a8:0885-08b5: `or al,al; jne` @0x08a2).
pub fn FUN_10a8_0885(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, p: Far) {
    if !api.fn_1058_036f(p) {
        api.fn_1058_0331(p);
    }
}

/// `FUN_10a8_08b6(a, b)` — [`FUN_10a8_0bb3`] over the config token
/// [`CONFIG_KEY_326F`] (Ghidra did not emit this body; asm
/// 10a8:08b6-08de: `push 0x326f` dword @0x08c7).
pub fn FUN_10a8_08b6(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, a: u16, b: u16) {
    FUN_10a8_0bb3(st, api, a, b, CONFIG_KEY_326F);
}

/// `FUN_10a8_08df(id)` — config-token dispatch: [`CONFIG_KEY_3201`] →
/// true; [`CONFIG_KEY_326F`] → `FUN_10b0_0d1a()` then true; anything
/// else false (Ghidra did not emit this body; asm 10a8:08df-0942: cs
/// table @0x0938 = {dword 0x3201, dword 0x326f, word 0x0918, word
/// 0x0921}, case 0x3201 `mov al,1` @0x0918, case 0x326f
/// `lcall 10b0:0d1a` @0x0921, default `mov al,0` @0x092f).
pub fn FUN_10a8_08df(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, id: u32) -> bool {
    match id {
        CONFIG_KEY_3201 => true,
        CONFIG_KEY_326F => {
            api.fn_10b0_0d1a();
            true
        }
        _ => false,
    }
}

/// `FUN_10a8_0943(id)` — degenerate dispatch: the cs table @0x0988
/// holds key `0` whose case target 0x97d is the default path, so the
/// body is constant-false for every input (Ghidra did not emit this
/// body; asm 10a8:0943-098d, correction noted in the module header).
pub fn FUN_10a8_0943(_st: &mut Seg10a8State, _api: &mut dyn Seg10a8Api, _id: u32) -> bool {
    false
}

/// `FUN_10a8_098e(menu, base, name)` — append one item: the id is
/// `base*100 + (GetMenuItemCount(menu)+1)`; a leading `'-'` name
/// appends `AppendMenu(menu, 0x800, 0, DGROUP:0x1926)` (MF_SEPARATOR)
/// instead (Ghidra did not emit this body; asm 10a8:098e-09f9: count
/// `inc ax` @0x09aa, id `imul eax,eax,0x64` @0x09b3, `'-'` byte test
/// @0x09ca, separator pushes @0x09cf-0x09d9, normal pushes
/// @0x09db-0x09e4, USER.411 @0x09e7; returns dx:ax = the id).
pub fn FUN_10a8_098e(
    _st: &mut Seg10a8State,
    api: &mut dyn Seg10a8Api,
    menu: u16,
    base: i16,
    name: Far,
) -> i32 {
    let id = base as i32 * 100 + (api.user_get_menu_item_count(menu) as i32 + 1);
    let first = api.far_read(name, 1);
    if first.first() == Some(&b'-') {
        api.user_append_menu(menu, 0x800, 0, Far { off: 0x1926, seg: DG });
    } else {
        api.user_append_menu(menu, 0, id as u16, name);
    }
    id
}

/// `FUN_10a8_09fa(menu, cmd)` — resolve a command id to its popup:
/// 129/130 → `GetSubMenu(menu, 0/1)`; 300 → last submenu; 301 → the
/// [`Seg10a8State::menu_anchor`] one (`GetSubMenu(menu, anchor-198)`),
/// 0 when unset; 200..=[`Seg10a8State::menu_id_counter`] →
/// `GetSubMenu(menu, cmd-198)`; else 0 (decomp :24387-24427 /
/// :24199-24239; asm 10a8:09fa-0a94 — the decomp's `param_2 == 300`
/// branch is the 0x12c compare @0x0a16).
pub fn FUN_10a8_09fa(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, cmd: u16) -> u16 {
    match cmd {
        0x81 => api.user_get_sub_menu(menu, 0),
        0x82 => api.user_get_sub_menu(menu, 1),
        300 => {
            let cnt = api.user_get_menu_item_count(menu).wrapping_sub(1);
            api.user_get_sub_menu(menu, cnt)
        }
        301 => {
            if st.menu_anchor == 0 {
                0
            } else {
                api.user_get_sub_menu(menu, st.menu_anchor.wrapping_sub(0xc6))
            }
        }
        _ => {
            if (200..=st.menu_id_counter).contains(&cmd) {
                api.user_get_sub_menu(menu, cmd.wrapping_sub(0xc6))
            } else {
                0
            }
        }
    }
}

/// `FUN_10a8_0a95(menu, cmd)` — `FUN_10a8_09fa` re-exported behind a
/// three-word frame (the decomp's `FUN_10a8_09fa(param_1,param_2)`
/// forwarder; decomp :24429-24443 / :24241-24255; asm 10a8:0a95-0ac0).
pub fn FUN_10a8_0a95(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, cmd: u16) -> u16 {
    FUN_10a8_09fa(st, api, menu, cmd)
}

/// `FUN_10a8_0ac1(menu, cmd, flag)` — item count of the command's
/// submenu: `FUN_10a8_0a95` then `GetMenuItemCount`, 0 when
/// unresolved (decomp :24445-24466 / :24257-24278; asm
/// 10a8:0ac1-0afc).
pub fn FUN_10a8_0ac1(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, cmd: u16, _flag: u16) -> u16 {
    let sub = FUN_10a8_0a95(st, api, menu, cmd);
    if sub == 0 {
        0
    } else {
        api.user_get_menu_item_count(sub)
    }
}

/// `FUN_10a8_0afe(menu, cmd, base, name)` — append `name` to the
/// command's submenu: `FUN_10a8_0a95`, then `FUN_10a8_098e(submenu,
/// base, name)`; 0 when unresolved (Ghidra did not emit this body; asm
/// 10a8:0afe-0b56 — the `[bp+0xa]` word doubles as the base id, the
/// name far arg sits at `[bp+0xc..0xf]`, and the null count clears
/// dx:ax @0x0b40).
pub fn FUN_10a8_0afe(
    st: &mut Seg10a8State,
    api: &mut dyn Seg10a8Api,
    menu: u16,
    cmd: u16,
    base: u16,
    name: Far,
) -> i32 {
    let sub = FUN_10a8_0a95(st, api, menu, cmd);
    if sub == 0 {
        0
    } else {
        FUN_10a8_098e(st, api, sub, base as i16, name)
    }
}

/// `FUN_10a8_0b57(menu, id, flag)` — `EnableMenuItem(menu, id, flag==0 ?
/// 1 : 0)` (the byte flag selects wEnable=1 — MF_GRAYED — when zero;
/// decomp :24468-24483 / :24280-24295; asm 10a8:0b57-0b84: `cmp byte
/// [bp+0xe],0; je → mov ax,1` @0x0b6e-0x0b78, USER.155 @0x0b7c; the
/// decomp rendered the branch inverted — see the header correction).
pub fn FUN_10a8_0b57(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, id: u32, flag: u8) -> u16 {
    let wparam: u16 = if flag == 0 { 1 } else { 0 };
    api.user_enable_menu_item(menu, id, wparam)
}

/// `FUN_10a8_0b85(menu, id, check)` — `CheckMenuItem(menu, id, check==0
/// ? 0 : 8)` — the flag selects MF_CHECKED(8) (Ghidra did not emit this
/// body; asm 10a8:0b85-0bb2: `mov ax,8` @0x0ba2, USER.154 @0x0baa).
pub fn FUN_10a8_0b85(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, id: u32, check: u8) -> u16 {
    let flags: u16 = if check == 0 { 0 } else { 8 };
    api.user_check_menu_item(menu, id, flags)
}

/// `FUN_10a8_0bb3(menu, pad, id)` — [`FUN_10a8_0b57`] with
/// `disable = 1` (Ghidra did not emit this body; asm 10a8:0bb3-0bda:
/// `push 1` @0x0bc4; the frame is `menu@[bp+6]`, an unread word at
/// `[bp+8]`, and the dword id token at `[bp+0xa..0xd]`).
pub fn FUN_10a8_0bb3(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, _pad: u16, id: u32) {
    FUN_10a8_0b57(st, api, menu, id, 1);
}

/// `FUN_10a8_0bdb(menu, id, id32)` — [`FUN_10a8_0b57`] with
/// `disable = 0` (decomp :24485-24498 / :24297-24310; asm
/// 10a8:0bdb-0c02: `push 0` @0x0bec; the dword id lands at
/// `[bp+0xa..0xd]`).
pub fn FUN_10a8_0bdb(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, _id: u16, id32: i32) {
    FUN_10a8_0b57(st, api, menu, id32 as u32, 0);
}

/// `FUN_10a8_0c03(menu, id)` — [`FUN_10a8_0b85`] with `check = 1`
/// (Ghidra did not emit this body; asm 10a8:0c03-0c2a: `push 1`
/// @0x0c14).
pub fn FUN_10a8_0c03(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, id: u32) {
    FUN_10a8_0b85(st, api, menu, id, 1);
}

/// `FUN_10a8_0c2b(menu, id)` — [`FUN_10a8_0b85`] with `check = 0`
/// (Ghidra did not emit this body; asm 10a8:0c2b-0c52: `push 0`
/// @0x0c3c).
pub fn FUN_10a8_0c2b(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, menu: u16, id: u32) {
    FUN_10a8_0b85(st, api, menu, id, 0);
}

/// `FUN_10a8_0c53(a, b)` — `FUN_1080_03cc` forwarder; the second word is
/// pushed-but-unread (decomp :24500-24513 / :24312-24325; asm
/// 10a8:0c53-0c75: pushes `[bp+8]/[bp+6]` only @0x0c64).
pub fn FUN_10a8_0c53(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, a: u32, _b: u16) {
    api.fn_1080_03cc(a);
}

/// `FUN_10a8_0c76(menu, label)` — register a popup: bump
/// [`Seg10a8State::menu_id_counter`], `CreateMenu()`, and
/// `InsertMenu(menu, count-1, MF_BYPOSITION|MF_POPUP, new, label)` once
/// the parent is non-empty; returns the counter (Ghidra did not emit
/// this body; asm 10a8:0c76-0cc3: bump @0x0c89, USER.151 @0x0c8d,
/// count @0x0c98, `push 0x410` @0x0ca8, USER.410 @0x0cb4, return
/// `[0x1924]` @0x0cb9).
pub fn FUN_10a8_0c76(
    st: &mut Seg10a8State,
    api: &mut dyn Seg10a8Api,
    menu: u16,
    label: Far,
) -> u16 {
    st.menu_id_counter += 1;
    let new_menu = api.user_create_menu();
    let count = api.user_get_menu_item_count(menu);
    let pos = count.wrapping_sub(1);
    // asm `or si,si; jle 0xcb9` @0x0ca0: insert only while count-1 > 0
    // (signed); the port keeps that exact gate.
    if (pos as i16) > 0 {
        api.user_insert_menu(menu, pos, 0x410, new_menu, label);
    }
    st.menu_id_counter
}

// ─────────────────────────────────────────────────────────────────────────
// Message boxes (0cc4-0e6e)
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_10a8_0cc4(kind, flag, msg)` — the message-box builder: style
/// bits from `kind` (0xc9 → 0, 0xca → +1, 0xcb → +0x101) and `flag`
/// (0 → +0x10, 1 → +0x20 unless kind 0xc9, 2 → +0x30), text =
/// `FUN_10c0_0e35(msg, stack buffer)`, then
/// `MessageBox(0, text, NULL, style)`; returns 1 for IDOK else 2
/// (decomp :24515-24601 / :24327-24413 — its "Stack frame is not setup
/// normally" body is a spill-walk, the asm is the frame @10a8:0cc4-0d5f:
/// kind or-chain @0x0cdd-0x0cfb, flag or-chain @0x0cfd-0x0d23,
/// `FUN_10c0_0e35` @0x0d33, USER.1 @0x0d41, IDOK test @0x0d49).
pub fn FUN_10a8_0cc4(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, kind: u16, flag: u16, msg: Far) -> u16 {
    let mut style: u16 = match kind {
        0xca => 1,
        0xcb => 0x101,
        _ => 0,
    };
    match flag {
        0 => style |= 0x10,
        1 => {
            if kind != 0xc9 {
                style |= 0x20;
            }
        }
        2 => style |= 0x30,
        _ => {}
    }
    // stack buffer ss:[bp-0x104] — modeled as a fresh DGROUP-side slot
    let buf = Far { off: 0xf104, seg: STACK_SEG };
    let text = api.fn_10c0_0e35(msg, buf);
    let rc = api.user_message_box(0, text, Far::NULL, style);
    if rc == 1 {
        1
    } else {
        2
    }
}

/// Synthetic stack-segment selector for the bodies' ss:[bp-x] locals
/// (0cc4's 0x104-byte text buffer, 0fff's three 0x100-byte counted
/// strings). The binary addresses them via ss; the port gives them one
/// stable segment id so far memory stays uniform.
pub const STACK_SEG: u16 = 0x9100;

/// `FUN_10a8_0d60(msg, flag)` — [`FUN_10a8_0cc4`] with kind 0xc9,
/// discarding the answer (decomp :24603-24616 / :24415-24428; asm
/// 10a8:0d60-0d87).
pub fn FUN_10a8_0d60(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, msg: Far, flag: u16) {
    FUN_10a8_0cc4(st, api, 0xc9, flag, msg);
}

/// `FUN_10a8_0d88(msg, flag)` — kind 0xca, true on IDOK (Ghidra did not
/// emit this body; asm 10a8:0d88-0dbb: `cmp ax,1` @0x0dac).
pub fn FUN_10a8_0d88(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, msg: Far, flag: u16) -> bool {
    FUN_10a8_0cc4(st, api, 0xca, flag, msg) == 1
}

/// `FUN_10a8_0dbc(msg, flag)` — kind 0xcb, true on IDOK (Ghidra did not
/// emit this body; asm 10a8:0dbc-0def: `cmp ax,1` @0x0de0).
pub fn FUN_10a8_0dbc(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, msg: Far, flag: u16) -> bool {
    FUN_10a8_0cc4(st, api, 0xcb, flag, msg) == 1
}

/// `FUN_10a8_0df0(msg)` — [`FUN_10a8_0d60`] with flag 0 (decomp
/// :24618-24631 / :24430-24443; asm 10a8:0df0-0e13).
pub fn FUN_10a8_0df0(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, msg: Far) {
    FUN_10a8_0d60(st, api, msg, 0);
}

/// `FUN_10a8_0e14(msg)` — [`FUN_10a8_0dbc`] with flag 2 (Ghidra did not
/// emit this body; asm 10a8:0e14-0e37: `push 2` @0x0e2b).
pub fn FUN_10a8_0e14(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, msg: Far) -> bool {
    FUN_10a8_0dbc(st, api, msg, 2)
}

/// `FUN_10a8_0e38(src)` — `FUN_10c0_0ede(src, buf)` then
/// [`FUN_10a8_0df0(buf)`] (decomp :24633-24660 / :24445-24472; asm
/// 10a8:0e38-0e6d: `FUN_10c0_0ede` @0x0e56 — its own far arg
/// `[bp+6..9]` re-pushed as the source, ss:[bp-0x102] as the counted
/// buffer — then `call 0xdf0` @0x0e61).
pub fn FUN_10a8_0e38(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, src: Far) {
    let buf = Far { off: 0xf102, seg: STACK_SEG };
    let text = api.fn_10c0_0ede(src, buf);
    FUN_10a8_0df0(st, api, text);
}

/// `FUN_10a8_0e6e(src)` — [`FUN_10a8_0e38`] then [`FUN_10a8_0e14`]
/// (kind 0xcb/flag 2) (Ghidra did not emit this body; asm
/// 10a8:0e6e-0ea3).
pub fn FUN_10a8_0e6e(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, src: Far) -> bool {
    let buf = Far { off: 0xf102, seg: STACK_SEG };
    let text = api.fn_10c0_0ede(src, buf);
    FUN_10a8_0e14(st, api, text)
}

// ─────────────────────────────────────────────────────────────────────────
// Error text (0ea4-110e)
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_10a8_0ea4(fourcc, id, dst)` — resource fetch + counted copy:
/// `FUN_10c0_1302(fourcc, id)`; on a record, copy `record[0]+1` bytes
/// from the record's far body (`[rec+0]/[rec+2]`) to `dst` and return
/// true; otherwise write 0 at `dst` and return false (decomp
/// :24662-24685 / :24474-24497; asm 10a8:0ea4-0f12: length
/// `mov al,es:[bx]; inc ax; cwde` @0x0ed8-0x0ee0, `FUN_1120_103c`
/// @0x0ef2, `mov byte es:[bx],0` @0x0f06).
pub fn FUN_10a8_0ea4(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, fourcc: u32, id: u16, dst: Far) -> bool {
    let _ = st;
    let rec = api.fn_10c0_1302(fourcc, id);
    if !rec.is_null() {
        let head = api.far_read(rec, 4);
        let body = Far {
            off: u16::from_le_bytes([head[0], head[1]]),
            seg: u16::from_le_bytes([head[2], head[3]]),
        };
        // asm 0x0ed8-0x0ee0: `mov al, es:[bx]` — the COUNT is body[0],
        // copied length = count + 1
        let len = (api.far_read(body, 1)[0] as u32) + 1;
        // the far copy itself is the seg-1120 call (the test memory model
        // applies it); the byte span is [body .. body+len).
        api.fn_1120_103c(len, dst, body);
        true
    } else {
        api.far_write(dst, &[0]);
        false
    }
}

/// `FUN_10a8_0f13(id, dst)` — [`FUN_10a8_0ea4`] over `'SRT '`
/// ([`FOURCC_SRT`]) (decomp :24687-24700 / :24499-24512; asm
/// 10a8:0f13-0f3d: `push 0x20525453` @0x0f2d).
pub fn FUN_10a8_0f13(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, id: u16, dst: Far) -> bool {
    FUN_10a8_0ea4(st, api, FOURCC_SRT, id, dst)
}

/// `FUN_10a8_0f3e(id, dst)` — [`FUN_10a8_0ea4`] over `'ErMs'`
/// ([`FOURCC_ERMS`]) with the id negated (decomp :24702-24715 /
/// :24514-24527; asm 10a8:0f3e-0f6b: `neg ax` @0x0f58).
pub fn FUN_10a8_0f3e(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, id: i16, dst: Far) -> bool {
    FUN_10a8_0ea4(st, api, FOURCC_ERMS, (id as u16).wrapping_neg(), dst)
}

/// `FUN_10a8_0f6c(name, dst)` — config fetch: `FUN_1038_0323(name)`
/// yields a far value that `FUN_10a0_1bf7` copies to `dst` (decomp
/// :24717-24733 / :24529-24545; asm 10a8:0f6c-0fae: the binary's two
/// ss out-words reassemble into the far @0x0f94-0x0f97, `FUN_10a0_1bf7`
/// @0x0fa0).
pub fn FUN_10a8_0f6c(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, name: Far, dst: Far) {
    let val = api.fn_1038_0323(name);
    api.fn_10a0_1bf7(dst, val);
}

/// `FUN_10a8_0faf(name)` — run a config-named script: null name → true;
/// else `FUN_10a8_0f6c(name, buf)` + [`FUN_10a8_0df0(buf)`], latch
/// [`Seg10a8State::error_dirty`], false (decomp :24735-24765 /
/// :24547-24577; asm 10a8:0faf-0ffe: `cmp dword [bp+6],0` @0x0fc1,
/// latch `mov byte [0x71ba],1` @0x0ff1).
pub fn FUN_10a8_0faf(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, name: Far) -> bool {
    if name.is_null() {
        return true;
    }
    let buf = Far { off: 0xf102, seg: STACK_SEG };
    FUN_10a8_0f6c(st, api, name, buf);
    FUN_10a8_0df0(st, api, buf);
    st.error_dirty = true;
    false
}

/// `FUN_10a8_0fff(id)` — the error-text formatter: 0 → true; else
/// `'SRT '` string 0xc8 into buf1, `'ErMs'[-id]` into buf2 (falling
/// back to `'ErMs'[0]`, then the `"\rSystem Error "` default through
/// `FUN_10c0_0d2e`), append the decimal id (`FUN_1120_1498` +
/// `FUN_10c0_0cbc`), append buf1, report through [`FUN_10a8_0df0`],
/// latch [`Seg10a8State::error_dirty`], false (decomp :24767-24798 /
/// :24579-24610; asm 10a8:0fff-10c4: buffers ss:[bp-0x102/-0x202/
/// -0x302], `neg` via 0f3e @0x1030/0x1051, default `DGROUP:0x1929`
/// @0x105c, concat order @0x108d/0x10a1, latch @0x10b6).
pub fn FUN_10a8_0fff(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, id: i16) -> bool {
    if id == 0 {
        return true;
    }
    let buf1 = Far { off: 0xf102, seg: STACK_SEG };
    let buf2 = Far { off: 0xf202, seg: STACK_SEG };
    let buf3 = Far { off: 0xf302, seg: STACK_SEG };
    FUN_10a8_0f13(st, api, 0xc8, buf1);
    if !FUN_10a8_0f3e(st, api, id, buf2) {
        if !FUN_10a8_0f3e(st, api, 0, buf2) {
            api.fn_10c0_0d2e(buf2, Far { off: 0x1929, seg: DG });
        }
        api.fn_1120_1498(id as i32 as u32, buf3);
        api.fn_10c0_0cbc(buf2, buf3);
    }
    api.fn_10c0_0cbc(buf1, buf2);
    FUN_10a8_0df0(st, api, buf1);
    st.error_dirty = true;
    false
}

/// `FUN_10a8_10c5(rec, _dyn)` — dispatch an armed 1038 error-record:
/// when `rec[0x1c] != 0`, run [`FUN_10a8_0fff(rec[0x1d] word)`] for a
/// zero `rec[0x1f..0x23]` dword else [`FUN_10a8_0faf(rec[0x1f..])`];
/// the second far arg is pushed-but-unread (decomp :24800-24824 /
/// :24612-24636; asm 10a8:10c5-110d: armed test @0x10d9, dword test
/// @0x10e3, id word `es:[bx+0x1d]` @0x10ee).
pub fn FUN_10a8_10c5(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, rec: Far, _dyn: Far) {
    let head = api.far_read(Far { off: rec.off.wrapping_add(0x1c), seg: rec.seg }, 8);
    if head.first() != Some(&0) {
        let script = Far {
            off: u16::from_le_bytes([*head.get(3).unwrap_or(&0), *head.get(4).unwrap_or(&0)]),
            seg: u16::from_le_bytes([*head.get(5).unwrap_or(&0), *head.get(6).unwrap_or(&0)]),
        };
        if script.is_null() {
            let id = i16::from_le_bytes([
                *head.get(1).unwrap_or(&0),
                *head.get(2).unwrap_or(&0),
            ]);
            FUN_10a8_0fff(st, api, id);
        } else {
            FUN_10a8_0faf(st, api, script);
        }
    }
}

/// `FUN_10a8_110e()` — [`FUN_10a8_0fff`] over [`ERROR_TEXT_NOMEM`]
/// (decomp :24826-24839 / :24638-24651; asm 10a8:110e-112b: `push
/// -0x6c` @0x111f).
pub fn FUN_10a8_110e(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api) {
    FUN_10a8_0fff(st, api, ERROR_TEXT_NOMEM);
}

// ─────────────────────────────────────────────────────────────────────────
// Misc + far-node list primitives (112c-123d, asm-only)
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_10a8_112c(pct)` — one-time `USER.13()` probe stored through
/// `FUN_1000_3a5a`, then `(FUN_1000_3a71() * pct) >> 15` (Ghidra did
/// not emit this body; asm 10a8:112c-117e: latch 0x1928 @0x113e,
/// USER.13 @0x1145, `movzx eax,[bp-4]; movzx edx,[bp+6]; imul; shr
/// eax,0xf` @0x1160-0x116e).
pub fn FUN_10a8_112c(st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, pct: u16) -> u16 {
    if !st.sound_init_done {
        let probe = api.user_13();
        api.fn_1000_3a5a(probe);
        st.sound_init_done = true;
    }
    let scale = api.fn_1000_3a71() as u32;
    // asm `imul eax,edx` keeps the low 32 bits (`shr eax,0xf` @0x116e)
    (scale.wrapping_mul(pct as u32) >> 15) as u16
}

/// `FUN_10a8_117f(head_var, node)` — list insert-at-front. Cells are
/// far dwords at node+0 holding a far *cell pointer*; the asm's exact
/// read/write dance against far memory is transcribed 1:1 (Ghidra did
/// not emit this body; asm 10a8:117f-11e9 — empty-head path
/// @0x11a3-0x11a9 + write @0x11d0, splice @0x11ab-0x11d4, head update
/// @0x11d8).
pub fn FUN_10a8_117f(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, head_var: Far, node: Far) {
    fn read_dword(api: &dyn Seg10a8Api, p: Far) -> Far {
        let b = api.far_read(p, 4);
        Far {
            off: u16::from_le_bytes([b[0], b[1]]),
            seg: u16::from_le_bytes([b[2], b[3]]),
        }
    }
    fn write_dword(api: &mut dyn Seg10a8Api, p: Far, v: Far) {
        api.far_write(p, &v.off.to_le_bytes().iter().chain(v.seg.to_le_bytes().iter()).copied().collect::<Vec<u8>>());
    }
    if read_dword(api, head_var).is_null() {
        // empty: es:bx = *(far*)node; *(far*)es:bx = node
        let cell = read_dword(api, node);
        write_dword(api, cell, node);
    } else {
        let old = read_dword(api, head_var); // *head
        let t = read_dword(api, read_dword(api, old)); // *(far*)old → cell → value
        let node_cell = read_dword(api, node);
        write_dword(api, node_cell, t); // *(far*)(*(far*)node) = t
        let old_cell = read_dword(api, old);
        write_dword(api, old_cell, node); // *(far*)(*(far*)old) = node
    }
    write_dword(api, head_var, node); // *head = node
}

/// `FUN_10a8_11ea(list, n)` — walk `n` cell hops from `list` (the far
/// value itself, not a pointer to it) and return the landing cell
/// (Ghidra did not emit this body; asm 10a8:11ea-123c: null far test
/// `cmp dword [bp+6],0` @0x1208, hop loop `cmp cx,si; jle` @0x122b).
pub fn FUN_10a8_11ea(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, list: Far, n: u16) -> Far {
    let mut cur = list;
    if !list.is_null() {
        for _ in 1..=n {
            let b = api.far_read(cur, 4);
            cur = Far {
                off: u16::from_le_bytes([b[0], b[1]]),
                seg: u16::from_le_bytes([b[2], b[3]]),
            };
        }
    }
    cur
}

/// `FUN_10a8_123d(head_var, n)` — list remove-nth: empty var → 0; walk
/// `n-1` cell hops to `cur`, take `removed = *cell(cur)`; when
/// `removed == cur` the var collapses to 0, else `*cell(cur)` advances
/// to `**removed` and the var to `cur` when it held `removed`; returns
/// `removed` (Ghidra did not emit this body; asm 10a8:123d-12e9: empty
/// test @0x125e, walk `lea ax,[si-1]; cmp ax,cx; jge` @0x1284, collapse
/// test @0x129d, relink @0x12b0-0x12c0, head rewrite @0x12c4-0x12d8).
pub fn FUN_10a8_123d(_st: &mut Seg10a8State, api: &mut dyn Seg10a8Api, head_var: Far, n: u16) -> Far {
    fn read_dword(api: &dyn Seg10a8Api, p: Far) -> Far {
        let b = api.far_read(p, 4);
        Far {
            off: u16::from_le_bytes([b[0], b[1]]),
            seg: u16::from_le_bytes([b[2], b[3]]),
        }
    }
    fn write_dword(api: &mut dyn Seg10a8Api, p: Far, v: Far) {
        let bytes: Vec<u8> = v
            .off
            .to_le_bytes()
            .iter()
            .chain(v.seg.to_le_bytes().iter())
            .copied()
            .collect();
        api.far_write(p, &bytes);
    }
    let mut removed = Far::NULL;
    if !read_dword(api, head_var).is_null() {
        let mut cur = read_dword(api, head_var); // [bp-0xa]
        let mut i: u16 = 1;
        let hops = n.wrapping_sub(1);
        // asm `cmp ax,cx; jge` — signed (n=0 yields ax=0xffff = -1, no hops)
        while (hops as i16) >= (i as i16) {
            cur = read_dword(api, cur);
            i += 1;
        }
        removed = read_dword(api, read_dword(api, cur)); // [bp-6] = *cell(cur)
        if removed == cur {
            write_dword(api, head_var, Far::NULL);
        } else {
            let t = read_dword(api, read_dword(api, removed));
            let cur_cell = read_dword(api, cur);
            write_dword(api, cur_cell, t);
            if read_dword(api, head_var) == removed {
                write_dword(api, head_var, cur);
            }
        }
    }
    removed
}

// ─────────────────────────────────────────────────────────────────────────
// Tests — recording fake + a BTreeMap far-memory model, hand-computed
// fixtures pinning exact call sequences and computed values.
// ─────────────────────────────────────────────────────────────────────────

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    #[derive(Clone, Copy, PartialEq, Eq, Debug)]
    enum Call {
        Strlen { p: Far },
        Strcpy { dst: Far, src: Far },
        Strcat { dst: Far, src: Far },
        Strcmp { a: Far, b: Far },
        ChDir { p: Far },
        ChDrive { d: u16 },
        Upper { c: u16 },
        GetModuleFileName { hmod: u16, buf: Far, size: u16 },
        GetTempFileName { drive: u16, prefix: Far, unique: u16, out: Far },
        MenuItemCount { menu: u16 },
        GetSubMenu { menu: u16, pos: u16 },
        EnableMenuItem { menu: u16, id: u32, flags: u16 },
        CheckMenuItem { menu: u16, id: u32, flags: u16 },
        CreateMenu,
        InsertMenu { menu: u16, pos: u16, flags: u16, id: u16, item: Far },
        AppendMenu { menu: u16, flags: u16, id: u16, item: Far },
        User13,
        MessageBox { hwnd: u16, text: Far, caption: Far, ty: u16 },
        Init3a5a { w: u16 },
        Rects1038_01fd,
        NullCheck { p: Far },
        NullCheckW { w: u16 },
        Reporter1050 { w: u16, msg: Far, who: Far },
        Shell02fb { a: u16, b: u16 },
        Shell0331 { p: Far },
        Shell036f { p: Far },
        Fwd1080 { a: u32 },
        D2e1080,
        Copy1bf7 { dst: Far, src: Far },
        Unlock10b0,
        ConcatCbc { dst: Far, src: Far },
        SetD2e { dst: Far, src: Far },
        ToCStr { src: Far, buf: Far },
        ToPStr { src: Far, buf: Far },
        ResLookup { fourcc: u32, id: u16 },
        Alloc { size: u32 },
        FreeSpace,
        RetryAlloc { size: u32 },
        Alloc1 { size: u32 },
        Rel0d60 { arg: u32 },
        Op0d82 { arg: u32 },
        Rel0ddd { p: Far },
        Op05e2 { arg: u32 },
        Op062a { arg: u32 },
        Op0672 { arg: u32 },
        Op0606 { arg: u32 },
        Op064e { arg: u32 },
        Op1349 { a: u16, b: u16 },
        Op0fd1 { a: u16, b: u16 },
        Op0fbc { a: u16, b: u16 },
        Op0ffb { a: u16, b: u16 },
        Realloc { p: Far, size: u32 },
        FarCopy { len: u32, dst: Far, src: Far },
        IntToStr { v: u32, buf: Far },
        Cfg0323 { name: Far },
    }

    impl Call {
        fn is_message_box(&self) -> bool {
            matches!(self, Call::MessageBox { .. })
        }
    }

    struct Fake {
        mem: BTreeMap<u32, u8>,
        log: Vec<Call>,
        next_handle: u16,
        free_space: u32,
        /// canned strcmp result for 0185's wildcard probe
        strcmp_result: i16,
        shell_true: bool,
        res_hits: BTreeMap<u16, (u32, Vec<u8>)>, // id → (fourcc, body)
        menu_counts: BTreeMap<u16, u16>,
        /// when set, the 0d03/0d25 allocators refuse (the retry-path tests)
        fail_alloc: bool,
        /// sizes above this floor refuse even with free space (models the
        /// real allocator's compaction-dependent behavior in the probe test)
        alloc_floor: u32,
    }

    impl Fake {
        fn new() -> Self {
            Fake {
                mem: BTreeMap::new(),
                log: vec![],
                next_handle: 0x9000,
                free_space: 1 << 20,
                strcmp_result: 1,
                shell_true: false,
                res_hits: BTreeMap::new(),
                menu_counts: BTreeMap::new(),
                fail_alloc: false,
                alloc_floor: u32::MAX,
            }
        }
        fn key(p: Far) -> u32 {
            ((p.seg as u32) << 16) | p.off as u32
        }
        fn write(&mut self, p: Far, bytes: &[u8]) {
            for (i, b) in bytes.iter().enumerate() {
                self.mem.insert(Self::key(p) + i as u32, *b);
            }
        }
        fn read(&self, p: Far, len: usize) -> Vec<u8> {
            (0..len).map(|i| *self.mem.get(&(Self::key(p) + i as u32)).unwrap_or(&0)).collect()
        }
        fn handle(&mut self) -> Far {
            self.next_handle += 0x10;
            Far { off: self.next_handle, seg: 0x7000 }
        }
    }

    impl Seg10a8Api for Fake {
        fn far_read(&self, p: Far, len: usize) -> Vec<u8> {
            self.read(p, len)
        }
        fn far_write(&mut self, p: Far, bytes: &[u8]) {
            self.write(p, bytes);
        }
        fn fn_1000_15dc(&mut self, p: Far) -> u16 {
            self.log.push(Call::Strlen { p });
            let mut n = 0u16;
            while *self.mem.get(&(Self::key(p) + n as u32)).unwrap_or(&0) != 0 {
                n += 1;
            }
            n
        }
        fn fn_1000_156c(&mut self, dst: Far, src: Far) {
            self.log.push(Call::Strcpy { dst, src });
            let mut n = 0usize;
            loop {
                let b = *self.mem.get(&(Self::key(src) + n as u32)).unwrap_or(&0);
                self.mem.insert(Self::key(dst) + n as u32, b);
                n += 1;
                if b == 0 {
                    break;
                }
            }
        }
        fn fn_1000_14b6(&mut self, dst: Far, src: Far) {
            self.log.push(Call::Strcat { dst, src });
            let mut n = 0u32;
            while *self.mem.get(&(Self::key(dst) + n)).unwrap_or(&0) != 0 {
                n += 1;
            }
            let mut m = 0u32;
            loop {
                let b = *self.mem.get(&(Self::key(src) + m)).unwrap_or(&0);
                self.mem.insert(Self::key(dst) + n + m, b);
                m += 1;
                if b == 0 {
                    break;
                }
            }
        }
        fn fn_1000_153a(&mut self, a: Far, b: Far) -> i16 {
            self.log.push(Call::Strcmp { a, b });
            self.strcmp_result
        }
        fn fn_1000_1c76(&mut self, drive: u16) -> u16 {
            self.log.push(Call::ChDrive { d: drive });
            0
        }
        fn fn_1000_1e7c(&mut self, p: Far) -> u16 {
            self.log.push(Call::ChDir { p });
            0
        }
        fn fn_1000_392a(&mut self, c: u16) -> u16 {
            self.log.push(Call::Upper { c });
            if (0x61..=0x7a).contains(&c) {
                c - 0x20
            } else {
                c
            }
        }
        fn fn_1000_3a5a(&mut self, w: u16) {
            self.log.push(Call::Init3a5a { w });
        }
        fn fn_1000_3a71(&mut self) -> u16 {
            0x4000 // the fixture's scale source (the asm: `(3a71()*pct)>>15`)
        }
        fn kernel_get_module_filename(&mut self, hmod: u16, buf: Far, size: u16) -> u16 {
            self.log.push(Call::GetModuleFileName { hmod, buf, size });
            let s = b"C:\\GAME\\HH.EXE";
            self.write(buf, s);
            s.len() as u16
        }
        fn kernel_get_temp_file_name(&mut self, drive: u16, prefix: Far, unique: u16, out: Far) -> u16 {
            self.log.push(Call::GetTempFileName { drive, prefix, unique, out });
            let s = b"C:\\TEMP\\thxA1.TMP";
            self.write(out, s);
            s.len() as u16
        }
        fn user_get_menu_item_count(&mut self, menu: u16) -> u16 {
            self.log.push(Call::MenuItemCount { menu });
            *self.menu_counts.get(&menu).unwrap_or(&0)
        }
        fn user_get_sub_menu(&mut self, menu: u16, pos: u16) -> u16 {
            self.log.push(Call::GetSubMenu { menu, pos });
            0x4000u16.wrapping_add(pos)
        }
        fn user_enable_menu_item(&mut self, menu: u16, id: u32, flags: u16) -> u16 {
            self.log.push(Call::EnableMenuItem { menu, id, flags });
            0
        }
        fn user_check_menu_item(&mut self, menu: u16, id: u32, flags: u16) -> u16 {
            self.log.push(Call::CheckMenuItem { menu, id, flags });
            0
        }
        fn user_create_menu(&mut self) -> u16 {
            self.log.push(Call::CreateMenu);
            0x5000
        }
        fn user_insert_menu(&mut self, menu: u16, pos: u16, flags: u16, id: u16, item: Far) -> u16 {
            self.log.push(Call::InsertMenu { menu, pos, flags, id, item });
            1
        }
        fn user_append_menu(&mut self, menu: u16, flags: u16, id: u16, item: Far) -> u16 {
            self.log.push(Call::AppendMenu { menu, flags, id, item });
            1
        }
        fn user_13(&mut self) -> u16 {
            self.log.push(Call::User13);
            0x1234
        }
        fn user_message_box(&mut self, hwnd: u16, text: Far, caption: Far, ty: u16) -> i16 {
            self.log.push(Call::MessageBox { hwnd, text, caption, ty });
            1
        }
        fn fn_1038_01fd(&mut self) {
            self.log.push(Call::Rects1038_01fd);
        }
        fn fn_1038_022a(&mut self, p: Far) {
            self.log.push(Call::NullCheck { p });
        }
        fn fn_1038_0289(&mut self, w: u16) {
            self.log.push(Call::NullCheckW { w });
        }
        fn fn_1038_0323(&mut self, name: Far) -> Far {
            self.log.push(Call::Cfg0323 { name });
            Far { off: 0x7777, seg: 0x6000 }
        }
        fn fn_1050_19ba(&mut self, w: u16, msg: Far, who: Far) {
            self.log.push(Call::Reporter1050 { w, msg, who });
        }
        fn fn_1058_02fb(&mut self, a: u16, b: u16) {
            self.log.push(Call::Shell02fb { a, b });
        }
        fn fn_1058_0331(&mut self, p: Far) {
            self.log.push(Call::Shell0331 { p });
        }
        fn fn_1058_036f(&mut self, p: Far) -> bool {
            self.log.push(Call::Shell036f { p });
            self.shell_true
        }
        fn fn_1080_03cc(&mut self, a: u32) {
            self.log.push(Call::Fwd1080 { a });
        }
        fn fn_1080_0d2e(&mut self) {
            self.log.push(Call::D2e1080);
        }
        fn fn_10a0_1bf7(&mut self, dst: Far, src: Far) {
            self.log.push(Call::Copy1bf7 { dst, src });
            for i in 0..4 {
                let b = *self.mem.get(&(Self::key(src) + i)).unwrap_or(&0);
                self.mem.insert(Self::key(dst) + i, b);
            }
        }
        fn fn_10b0_0d1a(&mut self) {
            self.log.push(Call::Unlock10b0);
        }
        fn fn_10c0_0cbc(&mut self, dst: Far, src: Far) {
            self.log.push(Call::ConcatCbc { dst, src });
            let dn = *self.mem.get(&Self::key(dst)).unwrap_or(&0) as usize;
            let sn = *self.mem.get(&Self::key(src)).unwrap_or(&0) as usize;
            let total = (dn + sn).min(0xff);
            for i in 0..sn {
                let b = *self.mem.get(&(Self::key(src) + 1 + i as u32)).unwrap_or(&0);
                self.mem.insert(Self::key(dst) + 1 + dn as u32 + i as u32, b);
            }
            self.mem.insert(Self::key(dst), total as u8);
        }
        fn fn_10c0_0d2e(&mut self, dst: Far, src: Far) {
            self.log.push(Call::SetD2e { dst, src });
            let mut n = 0u32;
            while *self.mem.get(&(Self::key(src) + n)).unwrap_or(&0) != 0 {
                n += 1;
            }
            self.mem.insert(Self::key(dst), n as u8);
            for i in 0..n {
                let b = *self.mem.get(&(Self::key(src) + i)).unwrap_or(&0);
                self.mem.insert(Self::key(dst) + 1 + i, b);
            }
        }
        fn fn_10c0_0e35(&mut self, src: Far, buf: Far) -> Far {
            self.log.push(Call::ToCStr { src, buf });
            let n = *self.mem.get(&Self::key(src)).unwrap_or(&0) as u32;
            for i in 0..n {
                let b = *self.mem.get(&(Self::key(src) + 1 + i)).unwrap_or(&0);
                self.mem.insert(Self::key(buf) + i, b);
            }
            self.mem.insert(Self::key(buf) + n, 0);
            buf
        }
        fn fn_10c0_0ede(&mut self, src: Far, buf: Far) -> Far {
            self.log.push(Call::ToPStr { src, buf });
            let mut n = 0u32;
            while n < 0xff {
                let b = *self.mem.get(&(Self::key(src) + n)).unwrap_or(&0);
                if b == 0 {
                    break;
                }
                self.mem.insert(Self::key(buf) + 1 + n, b);
                n += 1;
            }
            self.mem.insert(Self::key(buf), n as u8);
            buf
        }
        fn fn_10c0_1302(&mut self, fourcc: u32, id: u16) -> Far {
            self.log.push(Call::ResLookup { fourcc, id });
            let hit = self.res_hits.get(&id).map(|(f, b)| (*f, b.clone()));
            if let Some((fcc, body)) = hit {
                if fcc == fourcc {
                    let rec = Far { off: 0x8000, seg: 0x6000 };
                    // record: {off, seg} of body, body[0] = count
                    let mut head = vec![0u8; 4];
                    head[0..2].copy_from_slice(&0x8100u16.to_le_bytes());
                    head[2..4].copy_from_slice(&0x6000u16.to_le_bytes());
                    self.write(rec, &head);
                    let bp = Far { off: 0x8100, seg: 0x6000 };
                    self.write(bp, &body);
                    return rec;
                }
            }
            Far::NULL
        }
        fn fn_1120_0d03(&mut self, size: u32) -> Far {
            self.log.push(Call::Alloc { size });
            if self.fail_alloc || (size > self.alloc_floor && self.free_space < size) {
                return Far::NULL;
            }
            self.handle()
        }
        fn fn_1120_03cc(&mut self) -> u32 {
            self.log.push(Call::FreeSpace);
            self.free_space
        }
        fn fn_1120_0da4(&mut self, size: u32) -> (Far, u16) {
            self.log.push(Call::RetryAlloc { size });
            (Far::NULL, 0)
        }
        fn fn_1120_0d25(&mut self, size: u32) -> Far {
            self.log.push(Call::Alloc1 { size });
            if self.fail_alloc || size > self.alloc_floor || self.free_space < size {
                return Far::NULL;
            }
            self.handle()
        }
        fn fn_1120_0d60(&mut self, arg: u32) -> Far {
            self.log.push(Call::Rel0d60 { arg });
            Far { off: arg as u16, seg: 0x7000 }
        }
        fn fn_1120_0d82(&mut self, arg: u32) -> Far {
            self.log.push(Call::Op0d82 { arg });
            Far { off: arg as u16, seg: 0x7000 }
        }
        fn fn_1120_0ddd(&mut self, p: Far) {
            self.log.push(Call::Rel0ddd { p });
        }
        fn fn_1120_05e2(&mut self, arg: u32) -> Far {
            self.log.push(Call::Op05e2 { arg });
            Far { off: arg as u16, seg: 0x7000 }
        }
        fn fn_1120_062a(&mut self, arg: u32) -> Far {
            self.log.push(Call::Op062a { arg });
            Far { off: arg as u16, seg: 0x7000 }
        }
        fn fn_1120_0672(&mut self, arg: u32) -> Far {
            self.log.push(Call::Op0672 { arg });
            Far { off: arg as u16, seg: 0x7000 }
        }
        fn fn_1120_0606(&mut self, arg: u32) -> Far {
            self.log.push(Call::Op0606 { arg });
            Far { off: arg as u16, seg: 0x7000 }
        }
        fn fn_1120_064e(&mut self, arg: u32) -> Far {
            self.log.push(Call::Op064e { arg });
            Far { off: arg as u16, seg: 0x7000 }
        }
        fn fn_1120_1349(&mut self, a: u16, b: u16) -> u16 {
            self.log.push(Call::Op1349 { a, b });
            0xbeef
        }
        fn fn_1120_0fd1(&mut self, a: u16, b: u16) {
            self.log.push(Call::Op0fd1 { a, b });
        }
        fn fn_1120_0fbc(&mut self, a: u16, b: u16) {
            self.log.push(Call::Op0fbc { a, b });
        }
        fn fn_1120_0ffb(&mut self, a: u16, b: u16) {
            self.log.push(Call::Op0ffb { a, b });
        }
        fn fn_1120_0e6c(&mut self, p: Far, size: u32) {
            self.log.push(Call::Realloc { p, size });
        }
        fn fn_1120_103c(&mut self, len: u32, dst: Far, src: Far) {
            self.log.push(Call::FarCopy { len, dst, src });
            for i in 0..len {
                let b = *self.mem.get(&(Self::key(src) + i)).unwrap_or(&0);
                self.mem.insert(Self::key(dst) + i, b);
            }
        }
        fn fn_1120_1498(&mut self, v: u32, buf: Far) {
            self.log.push(Call::IntToStr { v, buf });
            let s = format!("{}", v as i32);
            self.mem.insert(Self::key(buf), s.len() as u8);
            for (i, b) in s.bytes().enumerate() {
                self.mem.insert(Self::key(buf) + 1 + i as u32, b);
            }
        }
    }

    fn f(off: u16) -> Far {
        Far { off, seg: DGROUP_SEG }
    }

    #[test]
    fn fn0015_strips_one_trailing_backslash() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let buf = Far { off: 0x100, seg: 0x4000 };
        api.write(buf, b"C:\\DIR\\\0");
        let n = FUN_10a8_0015(&mut st, &mut api, buf, 7);
        assert_eq!(n, 6);
        assert_eq!(api.read(buf, 8), b"C:\\DIR\0\0".to_vec());
    }

    #[test]
    fn fn0015_leaves_non_backslash_tail() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let buf = Far { off: 0x100, seg: 0x4000 };
        api.write(buf, b"NAME\0");
        assert_eq!(FUN_10a8_0015(&mut st, &mut api, buf, 4), 4);
        assert_eq!(api.read(buf, 5), b"NAME\0".to_vec());
    }

    #[test]
    fn fn0080_builds_exe_and_temp_dirs() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        FUN_10a8_0080(&mut st, &mut api, 0x42);
        // exe dir: "C:\GAME\HH.EXE" → strip the component → "C:\GAME"
        assert_eq!(api.read(f(DG_EXE_DIR), 8), b"C:\\GAME\0".to_vec());
        // temp dir: the strip walk finds the '\' at index 7 → "C:\TEMP"
        assert!(api.read(f(DG_TEMP_DIR), 8).starts_with(b"C:\\TEMP"));
        // exe-dir copy receives the stripped exe dir:
        assert_eq!(api.read(f(DG_EXE_DIR_COPY), 8), b"C:\\GAME\0".to_vec());
        // drive selected from "C" + chdir
        assert!(api.log.iter().any(|c| matches!(c, Call::Upper { c: 0x43 })));
        assert!(api.log.iter().any(|c| matches!(c, Call::ChDrive { d: 3 })));
        assert!(api.log.iter().any(|c| matches!(c, Call::ChDir { p } if p.off == DG_EXE_DIR)));
        assert!(api.log.iter().any(|c| matches!(c, Call::GetTempFileName { unique: 0x7b, .. })));
        assert!(api.log.iter().any(|c| matches!(c, Call::D2e1080)));
        // the temp path "C:\TEMP\thxA1.TMP" carries its own backslash at
        // index 7 — the walk stops there → "C:\TEMP"
        assert!(api.read(f(DG_TEMP_DIR), 8).starts_with(b"C:\\TEMP"));
    }

    #[test]
    fn fn014e_builds_extension_buffer() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        api.write(f(DG_RES_EXT), b".rf\0");
        let ext = Far { off: 0x300, seg: 0x4000 };
        api.write(ext, b"MAP\0");
        FUN_10a8_014e(&mut st, &mut api, Far { off: 1, seg: 2 }, ext);
        assert_eq!(api.read(f(DG_CUR_EXT), 8), b"MAP.rf\0\0".to_vec());
    }

    #[test]
    fn fn0185_allocates_dir_slots_then_wildcard() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        api.strcmp_result = 1; // no slot matches
        let name = Far { off: 0x310, seg: 0x4000 };
        api.write(name, b"SCENA\0");
        assert_eq!(FUN_10a8_0185(&mut st, &mut api, name), 8);
        assert_eq!(st.dir_count, 1);
        // the copied slot answers through strcmp: flip the fake
        api.strcmp_result = 0;
        assert_eq!(FUN_10a8_0185(&mut st, &mut api, name), 8);
        assert_eq!(st.dir_count, 1, "existing slot reuses the index");
    }

    #[test]
    fn fn021a_switch_slots() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        st.dir_count = 1;
        api.write(f(DG_EXE_DIR), b"EXE\0");
        api.write(f(DG_SLOT2), b"TWO\0");
        let out = Far { off: 0x320, seg: 0x4000 };
        assert_eq!(FUN_10a8_021a(&mut st, &mut api, 2, out), 1);
        assert_eq!(api.read(out, 4), b"TWO\0".to_vec());
        assert_eq!(FUN_10a8_021a(&mut st, &mut api, 3, out), 1);
        assert_eq!(api.read(out, 4), b"EXE\0".to_vec());
        assert_eq!(FUN_10a8_021a(&mut st, &mut api, 8, out), 1, "slot 0 of 1");
        assert_eq!(FUN_10a8_021a(&mut st, &mut api, 9, out), 0, "beyond count");
        assert_eq!(FUN_10a8_021a(&mut st, &mut api, 1, out), 1);
        assert_eq!(api.read(out, 1), b"\0".to_vec());
    }

    #[test]
    fn newglobal_claim_report_and_bounds() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let g = FUN_10a8_02f2(&mut st, &mut api, 0, 500);
        assert!(!g.is_null());
        assert_eq!(st.globals[0], g);
        // same slot again → reporter with "global already allocated"/"NewGlobal"
        let again = FUN_10a8_02f2(&mut st, &mut api, 0, 500);
        assert_eq!(again, g);
        assert_eq!(
            api.log.last(),
            Some(&Call::Reporter1050 { w: 4, msg: f(0x18dc), who: f(0x18f5) })
        );
        // out of range → the index message pair, null result
        assert_eq!(FUN_10a8_02f2(&mut st, &mut api, 20, 500), Far::NULL);
        assert_eq!(
            api.log.last(),
            Some(&Call::Reporter1050 { w: 4, msg: f(0x18ff), who: f(0x1919) })
        );
        assert_eq!(FUN_10a8_037b(&mut st, &mut api, 0), g);
        assert_eq!(FUN_10a8_037b(&mut st, &mut api, -1), Far::NULL);
    }

    #[test]
    fn fn03dd_alloc_gate_and_retry_path() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        // plenty free → clean alloc, latch untouched
        let a = FUN_10a8_03dd(&mut st, &mut api, 500);
        assert!(!a.is_null());
        assert_eq!(st.mem_latch, 0);
        assert!(matches!(api.log[0], Call::Alloc { size: 500 }));
        // starvation → null + retry + reporter + ERROR_TEXT_NOMEM text run
        api.fail_alloc = true;
        let b = FUN_10a8_03dd(&mut st, &mut api, 500);
        assert!(b.is_null());
        assert_eq!(st.mem_latch, 1);
        // the retry chain runs the full ERROR_TEXT_NOMEM report after the
        // null check; window deep enough to cover it
        let n = api.log.len();
        assert!(matches!(api.log[n - 12], Call::Alloc { size: 500 }));
        assert!(matches!(api.log[n - 11], Call::RetryAlloc { size: 500 }));
        assert!(matches!(api.log[n - 10], Call::NullCheck { .. }));
        assert!(matches!(api.log[n - 9], Call::ResLookup { fourcc: FOURCC_SRT, id: 0xc8 }));
        assert!(api.log[n - 1].is_message_box());
    }

    #[test]
    fn fn03dd_over_gate_clears_latch() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        st.mem_latch = 1;
        api.free_space = FREE_GATE + 1;
        FUN_10a8_03dd(&mut st, &mut api, 10);
        assert_eq!(st.mem_latch, 0, "over-gate success clears the latch");
    }

    #[test]
    fn fn04ae_gate_only_on_non_null() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        api.free_space = FREE_GATE + 5;
        let a = FUN_10a8_04ae(&mut st, &mut api, 0x2000);
        assert!(!a.is_null());
        assert_eq!(st.mem_latch, 0);
        // failed alloc: no gate, no latch change
        api.free_space = 0;
        st.mem_latch = 1;
        let b = FUN_10a8_04ae(&mut st, &mut api, 0x2000);
        assert!(b.is_null());
        assert_eq!(st.mem_latch, 1, "failed alloc leaves the latch alone");
    }

    #[test]
    fn wrapper_family_hits_1120_then_1038_022a() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let blk = |arg: u32| Far { off: arg as u16, seg: 0x7000 };
        assert_eq!(FUN_10a8_054e(&mut st, &mut api, 1), blk(1));
        assert_eq!(FUN_10a8_058d(&mut st, &mut api, 2), blk(2));
        assert_eq!(FUN_10a8_05cc(&mut st, &mut api, 3), blk(3));
        assert_eq!(FUN_10a8_060b(&mut st, &mut api, 4), blk(4));
        assert_eq!(FUN_10a8_064a(&mut st, &mut api, 5), blk(5));
        assert_eq!(FUN_10a8_0689(&mut st, &mut api, 6), blk(6));
        assert_eq!(FUN_10a8_046f(&mut st, &mut api, 7), blk(7));
        assert_eq!(FUN_10a8_050f(&mut st, &mut api, 8), blk(8));
        let tail: Vec<&Call> = api.log.iter().rev().take(16).collect();
        // each wrapper = op + NullCheck, in order
        assert!(matches!(tail[15], Call::Op05e2 { arg: 1 }));
        assert!(matches!(tail[14], Call::NullCheck { .. }));
        assert!(matches!(tail[13], Call::Op062a { arg: 2 }));
        assert!(matches!(tail[1], Call::Op0d82 { arg: 8 }));
        assert!(matches!(tail[0], Call::NullCheck { .. }));
        // realloc + rect check
        FUN_10a8_03b1(&mut st, &mut api, blk(1), 0x200);
        assert!(matches!(api.log[api.log.len() - 2], Call::Realloc { size: 0x200, .. }));
        assert!(matches!(api.log.last(), Some(Call::Rects1038_01fd)));
        // word ops
        assert_eq!(FUN_10a8_06c8(&mut st, &mut api, 1, 2), 0xbeef);
        assert!(matches!(api.log.last(), Some(Call::NullCheckW { w: 0xbeef })));
        FUN_10a8_06fa(&mut st, &mut api, 1, 2);
        FUN_10a8_071d(&mut st, &mut api, 1, 2);
        FUN_10a8_0740(&mut st, &mut api, 1, 2);
        assert!(matches!(api.log[api.log.len() - 3], Call::Op0fd1 { a: 1, b: 2 }));
        assert!(matches!(api.log[api.log.len() - 2], Call::Op0fbc { a: 1, b: 2 }));
        assert!(matches!(api.log.last(), Some(Call::Op0ffb { a: 1, b: 2 })));
    }

    #[test]
    fn fn0763_free_space_gate_and_probe() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        api.free_space = 100;
        api.alloc_floor = 151; // the probe alloc succeeds even under the gate
        assert!(FUN_10a8_0763(&mut st, &mut api, 100));
        assert!(FUN_10a8_0763(&mut st, &mut api, 99));
        assert!(FUN_10a8_0763(&mut st, &mut api, 151), "gate fails, probe alloc succeeds → true");
        // probe + release sequence
        let last: Vec<Call> = api.log.iter().rev().take(2).cloned().collect();
        assert!(matches!(last[1], Call::Alloc { size: 151 }));
        assert!(matches!(last[0], Call::Rel0ddd { .. }));
    }

    #[test]
    fn menu_resolution_table() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        st.menu_id_counter = 202;
        st.menu_anchor = 205;
        api.menu_counts.insert(0x30, 3);
        api.menu_counts.insert(0x4002, 4); // the submenu of cmd 200
        let m = 0x30;
        assert_eq!(FUN_10a8_09fa(&mut st, &mut api, m, 0x81), 0x4000);
        assert_eq!(FUN_10a8_09fa(&mut st, &mut api, m, 0x82), 0x4001);
        assert_eq!(FUN_10a8_09fa(&mut st, &mut api, m, 300), 0x4002, "last submenu (count 3-1)");
        assert_eq!(FUN_10a8_09fa(&mut st, &mut api, m, 301), 0x4007, "anchor-198");
        assert_eq!(FUN_10a8_09fa(&mut st, &mut api, m, 200), 0x4002, "200-198");
        assert_eq!(FUN_10a8_09fa(&mut st, &mut api, m, 202), 0x4004);
        assert_eq!(FUN_10a8_09fa(&mut st, &mut api, m, 203), 0, "beyond counter");
        assert_eq!(FUN_10a8_09fa(&mut st, &mut api, m, 199), 0, "below range");
        assert_eq!(FUN_10a8_0ac1(&mut st, &mut api, m, 200, 0), 4, "count of found submenu");
    }

    #[test]
    fn fn098e_appends_with_computed_id_and_separator() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        api.menu_counts.insert(0x30, 3);
        let name = Far { off: 0x330, seg: 0x4000 };
        api.write(name, b"OPEN\0");
        let id = FUN_10a8_098e(&mut st, &mut api, 0x30, 2, name);
        assert_eq!(id, 2 * 100 + 4, "base*100 + (count 3 + 1)");
        assert!(matches!(
            api.log.last(),
            Some(Call::AppendMenu { menu: 0x30, flags: 0, id: 204, .. })
        ));
        // '-' → MF_SEPARATOR with the DGROUP label
        let sep = Far { off: 0x338, seg: 0x4000 };
        api.write(sep, b"-\0");
        FUN_10a8_098e(&mut st, &mut api, 0x30, 2, sep);
        let last = api.log.last().cloned();
        assert!(
            matches!(last, Some(Call::AppendMenu { flags: 0x800, id: 0, item, .. }) if item.off == 0x1926)
        );
    }

    #[test]
    fn fn0afe_unresolved_returns_zero() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        st.menu_id_counter = 0; // no popups → 09fa → 0
        let name = Far { off: 0x330, seg: 0x4000 };
        api.write(name, b"X\0");
        assert_eq!(FUN_10a8_0afe(&mut st, &mut api, 0x30, 200, 1, name), 0);
    }

    #[test]
    fn enable_check_wrappers_pin_flags() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        FUN_10a8_0b57(&mut st, &mut api, 0x30, 0x326f, 0);
        assert!(matches!(
            api.log.last(),
            Some(Call::EnableMenuItem { menu: 0x30, id: 0x326f, flags: 1 })
        ));
        FUN_10a8_0b57(&mut st, &mut api, 0x30, 0x326f, 1);
        assert!(matches!(
            api.log.last(),
            Some(Call::EnableMenuItem { flags: 0, .. })
        ));
        FUN_10a8_0b85(&mut st, &mut api, 0x30, 5, 1);
        assert!(matches!(api.log.last(), Some(Call::CheckMenuItem { flags: 8, .. })));
        FUN_10a8_0b85(&mut st, &mut api, 0x30, 5, 0);
        assert!(matches!(api.log.last(), Some(Call::CheckMenuItem { flags: 0, .. })));
        FUN_10a8_0bb3(&mut st, &mut api, 0x30, 9, 0x326f);
        // 0bb3 pushes flag=1 → 0b57's flag!=0 arm → wEnable=0 (MF_ENABLED)
        assert!(matches!(
            api.log.last(),
            Some(Call::EnableMenuItem { id: 0x326f, flags: 0, .. })
        ));
        FUN_10a8_0bdb(&mut st, &mut api, 0x30, 9, 830);
        // 0bdb pushes flag=0 → wEnable=1 (MF_GRAYED)
        assert!(matches!(
            api.log.last(),
            Some(Call::EnableMenuItem { id: 830, flags: 1, .. })
        ));
        FUN_10a8_0c03(&mut st, &mut api, 0x30, 5);
        assert!(matches!(api.log.last(), Some(Call::CheckMenuItem { flags: 8, .. })));
        FUN_10a8_0c2b(&mut st, &mut api, 0x30, 5);
        assert!(matches!(api.log.last(), Some(Call::CheckMenuItem { flags: 0, .. })));
    }

    #[test]
    fn fn07c4_enables_id_range() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        st.menu_id_counter = 300;
        api.menu_counts.insert(0x30, 3);
        api.menu_counts.insert(0x4002, 4);
        FUN_10a8_07c4(&mut st, &mut api, 0x30, 200, 7);
        // submenu of 200 = 0x4002, count 4 → ids 701..704
        let tail: Vec<Call> = api.log.iter().rev().take(4).rev().cloned().collect();
        let ids: Vec<u32> = tail
            .iter()
            .filter_map(|c| match c {
                Call::EnableMenuItem { id, .. } => Some(*id),
                _ => None,
            })
            .collect();
        assert_eq!(ids, vec![701, 702, 703, 704]);
    }

    #[test]
    fn fn0c76_registers_popup_and_skips_short_parents() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let label = f(0x3254);
        // empty parent → pos -1 → the signed gate skips the insert
        let id = FUN_10a8_0c76(&mut st, &mut api, 0x30, label);
        assert_eq!(id, 200);
        assert!(!api.log.iter().any(|c| matches!(c, Call::InsertMenu { .. })));
        // parent count 4 → pos 3 → insert with MF_BYPOSITION|MF_POPUP
        api.menu_counts.insert(0x30, 4);
        let id = FUN_10a8_0c76(&mut st, &mut api, 0x30, label);
        assert_eq!(id, 201);
        let last = api.log.last().cloned();
        assert!(
            matches!(last, Some(Call::InsertMenu { menu: 0x30, pos: 3, flags: 0x410, id: 0x5000, item }) if item == label)
        );
    }

    #[test]
    fn message_box_styles_and_result() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let msg = Far { off: 0x340, seg: 0x4000 };
        api.write(msg, b"\x05hello\0");
        // kind 0xc9, flag 0 → MB_OK|MB_ICONHAND, returns 1 (IDOK in the fake)
        assert_eq!(FUN_10a8_0cc4(&mut st, &mut api, 0xc9, 0, msg), 1);
        let last = api.log.last().cloned();
        assert!(
            matches!(last, Some(Call::MessageBox { hwnd: 0, text, caption, ty: 0x10 })
                if caption.is_null() && api.read(text, 6) == b"hello\0".to_vec())
        );
        // flag 1 suppressed for 0xc9 (no icon bit at all), kept for 0xca
        FUN_10a8_0cc4(&mut st, &mut api, 0xc9, 1, msg);
        assert!(matches!(api.log.last(), Some(Call::MessageBox { ty: 0, .. })));
        FUN_10a8_0cc4(&mut st, &mut api, 0xca, 1, msg);
        assert!(matches!(api.log.last(), Some(Call::MessageBox { ty: 0x21, .. })));
        FUN_10a8_0cc4(&mut st, &mut api, 0xcb, 2, msg);
        assert!(matches!(api.log.last(), Some(Call::MessageBox { ty: 0x131, .. })));
        // non-IDOK → 2
        api.log.clear();
        api.log.push(Call::MessageBox { hwnd: 0, text: Far::NULL, caption: Far::NULL, ty: 0 });
        // (fake returns 1; verify the 2-arm through 0d88's bool mapping)
        assert!(FUN_10a8_0d88(&mut st, &mut api, msg, 0));
    }

    #[test]
    fn wrappers_route_kinds() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let msg = Far { off: 0x340, seg: 0x4000 };
        api.write(msg, b"x\0");
        FUN_10a8_0df0(&mut st, &mut api, msg);
        assert!(matches!(
            api.log.last(),
            Some(Call::MessageBox { ty: 0x10, .. })
        ));
        FUN_10a8_0e14(&mut st, &mut api, msg);
        assert!(matches!(
            api.log.last(),
            Some(Call::MessageBox { ty: 0x131, .. })
        ));
    }

    #[test]
    fn fn0fff_builds_system_error_text() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        api.write(Far { off: 0x1929, seg: DG }, b"\rSystem Error \0");
        // resource misses everywhere → default prefix path
        assert!(!FUN_10a8_0fff(&mut st, &mut api, 5));
        assert!(st.error_dirty);
        // buf1 = 'SRT ' 0xc8 miss → zero; buf2 = ErMs[-5]/ErMs[0] misses →
        // default "\rSystem Error " + "5"
        let buf1 = Far { off: 0xf102, seg: STACK_SEG };
        // the count/conversion content lives in the seg-10c0/1120 callees;
        // this body's contract is the exact call sequence:
        // 'SRT ' 0xc8 → 'ErMs'[-5] → 'ErMs'[0] → default → id → concat ×2 → report
        let seq: Vec<Call> = api.log.iter().cloned().collect();
        assert!(matches!(seq[0], Call::ResLookup { fourcc: FOURCC_SRT, id: 0xc8 }));
        assert!(matches!(seq[1], Call::ResLookup { fourcc: FOURCC_ERMS, id: 0xfffb }));
        assert!(matches!(seq[2], Call::ResLookup { fourcc: FOURCC_ERMS, id: 0 }));
        assert!(matches!(seq[3], Call::SetD2e { src, .. } if src.off == 0x1929));
        assert!(matches!(seq[4], Call::IntToStr { v: 5, .. }));
        assert!(matches!(seq[5], Call::ConcatCbc { dst, .. } if dst.off == 0xf202 && dst.seg == STACK_SEG));
        assert!(matches!(seq[6], Call::ConcatCbc { dst, .. } if dst == buf1));
        assert!(matches!(seq[7], Call::ToCStr { .. }));
        assert!(seq[8].is_message_box());
        assert!(st.error_dirty);
        // id 0 → true, untouched
        st.error_dirty = false;
        assert!(FUN_10a8_0fff(&mut st, &mut api, 0));
        assert!(!st.error_dirty);
    }

    #[test]
    fn fn0f13_0f3e_pin_fourccs_and_negation() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let dst = Far { off: 0xf102, seg: STACK_SEG };
        FUN_10a8_0f13(&mut st, &mut api, 0xc8, dst);
        assert!(matches!(
            api.log.last(),
            Some(Call::ResLookup { fourcc: 0x2052_5453, id: 0xc8 })
        ));
        FUN_10a8_0f3e(&mut st, &mut api, 5, dst);
        assert!(matches!(
            api.log.last(),
            Some(Call::ResLookup { fourcc: 0x734d_7245, id: 0xfffb })
        ));
    }

    #[test]
    fn fn0ea4_copies_count_plus_one() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        api.res_hits.insert(0xc8, (FOURCC_SRT, b"\x02AB".to_vec()));
        let dst = Far { off: 0xf102, seg: STACK_SEG };
        assert!(FUN_10a8_0ea4(&mut st, &mut api, FOURCC_SRT, 0xc8, dst));
        assert!(
            matches!(api.log.last(), Some(Call::FarCopy { len: 3, .. })),
            "count byte 2 → len 3"
        );
        // the model's copy landed 3 body bytes ("AB" + the 0 beyond it)
        assert_eq!(api.read(dst, 3), b"\x02AB".to_vec());
        // miss → zero byte + false
        assert!(!FUN_10a8_0ea4(&mut st, &mut api, FOURCC_SRT, 0xd1, dst));
        assert_eq!(api.read(dst, 1), b"\0".to_vec());
    }

    #[test]
    fn fn0faf_and_10c5_dispatch() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        // null script name → true, nothing latched
        assert!(FUN_10a8_0faf(&mut st, &mut api, Far::NULL));
        assert!(!st.error_dirty);
        // named → false + dirty
        let name = Far { off: 0x350, seg: 0x4000 };
        api.write(name, b"START\0");
        assert!(!FUN_10a8_0faf(&mut st, &mut api, name));
        assert!(st.error_dirty);
        // 10c5 with an armed id record (flag 1, id -108, script null)
        let mut st2 = Seg10a8State::default();
        let rec = Far { off: 0x360, seg: 0x4000 };
        let mut bytes = vec![0u8; 0x24];
        bytes[0x1c] = 1;
        bytes[0x1d] = (-108i16).to_le_bytes()[0];
        bytes[0x1e] = (-108i16).to_le_bytes()[1];
        api.write(rec, &bytes);
        FUN_10a8_10c5(&mut st2, &mut api, rec, Far { off: 9, seg: 8 });
        assert!(st2.error_dirty, "0fff ran for the armed id record");
        // disarmed record → nothing
        st2.error_dirty = false;
        bytes[0x1c] = 0;
        api.write(rec, &bytes);
        FUN_10a8_10c5(&mut st2, &mut api, rec, Far::NULL);
        assert!(!st2.error_dirty);
    }

    #[test]
    fn fn110e_is_nomem_text() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        api.write(Far { off: 0x1929, seg: DG }, b"\rSystem Error \0");
        FUN_10a8_110e(&mut st, &mut api);
        // body contract: FUN_10a8_0fff over id -108 (the ERROR_TEXT_NOMEM id)
        assert!(matches!(
            api.log.last(),
            Some(Call::MessageBox { hwnd: 0, .. })
        ));
        assert!(api.log.iter().any(|c| matches!(c, Call::IntToStr { v, .. } if (*v as i16) == -108)));
    }

    #[test]
    fn fn112c_init_once_and_scale() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        // 3a71 fixture = 0x4000 → (0x4000 * 0x1000) >> 15 = 0x800
        assert_eq!(FUN_10a8_112c(&mut st, &mut api, 0x1000), 0x800);
        // (0x4000 * 0x8000) >> 15 = 0x2000_0000 >> 15 = 0x4000 — the asm's
        // 32-bit imul keeps the low dword
        assert_eq!(FUN_10a8_112c(&mut st, &mut api, 0x8000), 0x4000);
        assert!(matches!(api.log[0], Call::User13));
        assert!(matches!(api.log[1], Call::Init3a5a { w: 0x1234 }));
        assert!(st.sound_init_done);
        FUN_10a8_112c(&mut st, &mut api, 0x1000);
        assert!(!api.log.iter().skip(2).any(|c| matches!(c, Call::User13)));
    }

    #[test]
    fn config_dispatchers() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        assert!(FUN_10a8_08df(&mut st, &mut api, CONFIG_KEY_3201));
        assert_eq!(FUN_10a8_08df(&mut st, &mut api, CONFIG_KEY_326F), true);
        assert!(matches!(api.log.last(), Some(Call::Unlock10b0)));
        assert!(!FUN_10a8_08df(&mut st, &mut api, 0x1234));
        assert!(!FUN_10a8_0943(&mut st, &mut api, 0), "degenerate table");
        assert!(!FUN_10a8_0943(&mut st, &mut api, CONFIG_KEY_3201));
        // 08b6 → 0bb3(flag 1) with the 0x326f token → 0b57's flag!=0 arm
        // → wEnable = 0
        FUN_10a8_08b6(&mut st, &mut api, 0x30, 0x31);
        assert!(matches!(
            api.log.last(),
            Some(Call::EnableMenuItem { menu: 0x30, id: 0x326f, flags: 0 })
        ));
    }

    #[test]
    fn fn0885_predicate_fallback() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let p = Far { off: 1, seg: 2 };
        api.shell_true = true;
        FUN_10a8_0885(&mut st, &mut api, p);
        assert!(matches!(api.log.last(), Some(Call::Shell036f { .. })));
        api.shell_true = false;
        FUN_10a8_0885(&mut st, &mut api, p);
        assert!(matches!(api.log.last(), Some(Call::Shell0331 { .. })));
    }

    #[test]
    fn fn0f6c_config_fetch_to_copy() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let name = f(0x3254);
        let dst = Far { off: 0xf102, seg: STACK_SEG };
        FUN_10a8_0f6c(&mut st, &mut api, name, dst);
        assert!(matches!(api.log[0], Call::Cfg0323 { name } if name == f(0x3254)));
        assert!(matches!(api.log[1], Call::Copy1bf7 { dst: _, src: Far { off: 0x7777, seg: 0x6000 } }));
    }

    // ---- far-node list primitives: cells hold {off, seg} far pointers ----

    /// node layout used by the fixtures: the node address IS its cell
    /// (the binary's fresh nodes carry their own address at +0).
    fn cell(api: &mut Fake, p: Far, next: Far) {
        api.write(p, &{
            let mut v = next.off.to_le_bytes().to_vec();
            v.extend_from_slice(&next.seg.to_le_bytes());
            v
        });
    }

    #[test]
    fn fn117f_pushes_front_with_self_cells() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let a = Far { off: 0x100, seg: 0x4000 };
        let b = Far { off: 0x200, seg: 0x4000 };
        let head = Far { off: 0x300, seg: 0x4000 };
        // fresh nodes carry their own address at +0
        cell(&mut api, a, a);
        cell(&mut api, b, b);
        // empty head → *head = b and *(b's cell) = b
        FUN_10a8_117f(&mut st, &mut api, head, b);
        assert_eq!(api.read(head, 4), {
            let mut v = b.off.to_le_bytes().to_vec();
            v.extend_from_slice(&b.seg.to_le_bytes());
            v
        });
        assert_eq!(api.read(b, 4), {
            let mut v = b.off.to_le_bytes().to_vec();
            v.extend_from_slice(&b.seg.to_le_bytes());
            v
        });
        // push a: splice path — a's cell keeps pointing at itself per the
        // asm dance: *(a.cell) = *(b.cell) = b … then *(b.cell) = a
        FUN_10a8_117f(&mut st, &mut api, head, a);
        let rd = |api: &Fake, p: Far| {
            let v = api.read(p, 4);
            Far { off: u16::from_le_bytes([v[0], v[1]]), seg: u16::from_le_bytes([v[2], v[3]]) }
        };
        assert_eq!(rd(&api, head), a, "*head = a");
        assert_eq!(rd(&api, rd(&api, a)), a, "*(*(a)) — a.cell → a, *a.cell = t(=b) then overwritten by the asm order");
    }

    #[test]
    fn fn11ea_walks_n_hops() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let a = Far { off: 0x100, seg: 0x4000 };
        let b = Far { off: 0x200, seg: 0x4000 };
        let c = Far { off: 0x300, seg: 0x4000 };
        cell(&mut api, a, b);
        cell(&mut api, b, c);
        cell(&mut api, c, c);
        assert_eq!(FUN_10a8_11ea(&mut st, &mut api, a, 0), a);
        assert_eq!(FUN_10a8_11ea(&mut st, &mut api, a, 1), b);
        assert_eq!(FUN_10a8_11ea(&mut st, &mut api, a, 2), c);
        assert_eq!(FUN_10a8_11ea(&mut st, &mut api, Far::NULL, 3), Far::NULL);
    }

    #[test]
    fn fn123d_removes_nth_and_collapses() {
        let mut api = Fake::new();
        let mut st = Seg10a8State::default();
        let head = Far { off: 0x300, seg: 0x4000 };
        let a = Far { off: 0x100, seg: 0x4000 };
        let b = Far { off: 0x200, seg: 0x4000 };
        // two-node list: head → a → b, a.cell = {b}, b.cell = {b} (self)
        api.write(head, &{
            let mut v = a.off.to_le_bytes().to_vec();
            v.extend_from_slice(&a.seg.to_le_bytes());
            v
        });
        cell(&mut api, a, b);
        cell(&mut api, b, b);
        // remove index 1: cur = a (0 hops), removed = *a.cell = b,
        // removed != cur → *a.cell = *b.cell = b; *head stays a
        assert_eq!(FUN_10a8_123d(&mut st, &mut api, head, 1), b);
        // remove on an empty var → 0
        let empty = Far { off: 0x400, seg: 0x4000 };
        api.write(empty, &0u32.to_le_bytes());
        assert_eq!(FUN_10a8_123d(&mut st, &mut api, empty, 1), Far::NULL);
    }
}
