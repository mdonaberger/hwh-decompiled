//! hwh-host::hh16_1080 — HH16.EXE / UNLOCK.EXE segment 1080: the engine-API
//! trampoline family plus the spec-string, game-popup and rect-slot (scroll
//! bar) registries. The same body bytes live in both binaries: HH16 seg 1080
//! (NE entry 17, file 0x35800, len 0x1d32) and UNLOCK seg 1080 (NE entry 21
//! per the dis_ne.py pinned view, file 0x33c00, same len); capstone 16-bit
//! disassembly of both shows byte-identical control flow — the ONLY byte
//! differences (430 bytes, all 2-byte runs) are the per-binary DGROUP data
//! offsets baked into immediates (all 174 NE fixups in both copies are lazy
//! `lcall 0:0xffff` imports plus one seg-10c0 selector push; no data fixups).
//! Ported once, citing both.
//!
//! # Census
//!
//! Prologue scan (`8c d0 90 45 55 8b ec 1e 8e d8`) over the raw segment
//! finds **89 bodies**. Ghidra emitted only 47 `FUN_1080_*` functions in
//! `decomp/hh16_raw.c` (15464-16642) / `decomp/unlock_raw.c` (identical
//! region 15280-16458); the other **42 bodies are Ghidra-unemitted**
//! (nothing relocates to them) and are ported here from asm, named by
//! their 1080 offsets with the same `fun_1080_XXXX` shape.
//!
//! * 5 decomp bodies are already ported in [`crate::unlock_loader`]:
//!   `FUN_1080_0815` (extension word → ".dll"/".rf"/""), `FUN_1080_0856`
//!   (8.3 clamp+append), `FUN_1080_08c4` (candidate render+probe),
//!   `FUN_1080_097f` (NULL-token shape) and `FUN_1080_0b10` (the
//!   LoadLibrary search driver). Not re-ported; the calls this segment's
//!   other bodies make into them are modeled as [`Seg1080Host`] methods
//!   with the exact pushed words.
//! * 84 uncovered bodies ported here: 42 decomp-emitted + 42 asm-only.
//! * Data, classified not ported: four inter-body Borland C++
//!   exception/RTTI blocks at 0x11ec-0x120f, 0x12c3-0x12e6, 0x13ca-0x13ed,
//!   0x1501-0x1524 (each: a far-ptr slot fixup-patched to its tail type
//!   descriptor — fixups @0x11ec→1080:1c77, @0x12c3→1080:1c94,
//!   @0x13ca→1080:1cb1, @0x1501→1080:1ccf — plus catch-table words) and
//!   the tail pool 0x1c77-0x1d32 (four `{04 00, flag, 20, 0a 00, far-ptr,
//!   type-name}` descriptors naming "CNativeScrollBar *", "CCustomScrollBar
//!   *", "CGenericScrollBar *", "CScrollBar *" with formatter targets
//!   1080:1ce6 (@0x1c7d) / 1050:1214 (@0x1c9a) / 1050:1148 (@0x1cb7) /
//!   1050:1260 (@0x1cd5), plus the "CNativeScrollBar" class block at
//!   0x1cfe). No prologue, never executed.
//!
//! # DGROUP cells (state) — per-binary offsets
//!
//! Every body runs with ds = ss (prologue `mov ax,ss / mov ds,ax`), so
//! `ss:[0x10]` reads below are DGROUP cells too.
//!
//! | role | HH16 | UNLOCK |
//! |---|---|---|
//! | engine-api struct ptr | 0x1938 | 0x122c |
//! | deferred-call flag byte | 0x136e | 0xc62 |
//! | deferred dword arg | 0x6164 | 0x584c |
//! | drive-token count word | 0x1370 | 0xc64 |
//! | spec table (20×6B) | 0x6168 | 0x5850 |
//! | popup mode word | 0x61e0 | 0x58c8 |
//! | popup table (20×8B) | 0x61e6 | 0x58ce |
//! | popup defaults (4 words) | 0x62ce..0x62d4 | 0x59b6..0x59bc |
//! | popup default word | 0x341c | 0x2d04 |
//! | rect table (8×7B) | 0x6286 | 0x596e |
//! | accumulator dword | 0x0010 | 0x0010 |
//!
//! String constants (content byte-verified in both DGROUPs): 0x137e/0xc72
//! ".dll", 0x137a/0xc6e ".rf", 0x1383/0xc77 "", 0x1387/0xc7b ".wmo",
//! 0x138c/0xc80 "Alternate Directory", 0x13a0/0xc94 "GetPopupId returned
//! invalid id", 0x13bf/0xcb3 "DisposeGamePopup". File-image defaults
//! (byte-verified): every modeled cell 0; the only non-zero file-image
//! neighbors are the drive-token entry[0] placeholder {0x0000, 0xffff} at
//! 0x1372 (unlock_loader's domain) and the extension strings.
//!
//! # Law notes (asm over decomp corrections)
//!
//! * Every body opens with the Borland smart prologue and a `FUN_1000_41cb`
//!   stack-check/overflow probe ("Runtime Error: Stack Overflow",
//!   hh16_raw.c:4765); skipped per the standing stack-check policy.
//! * `FUN_1080_005c` returns dx:ax (asm 0x00ad-0x00b6 stores and returns
//!   both words); the decomp's `undefined2` (hh16_raw.c:15520) drops dx —
//!   the port returns the full u32.
//! * `FUN_1080_1525`'s vt[0] raise is `vt[0](obj, 3)` — asm 0x1597-0x15a8
//!   pushes exactly (3, off, seg); the decomp's `(msg, 3, size)` triple
//!   (hh16_raw.c:16533 region) misreads the double-`les` chain.
//! * `FUN_1080_1525`/`fun_1080_1210`/`fun_1080_12e7`/`fun_1080_13ee` end
//!   with `mov ss:[0x14], [bp-0x24]` where that local is never written
//!   (asm 0x15ba/0x12b3/0x13ba/0x14f0): never-initialized epilogue residue,
//!   not modeled; likewise the `mov word [bp-0x18], 0xe/6` try-flag writes
//!   (0x1592/0x159c, 0x124c/0x1280, 0x1325/0x134f, 0x142d/0x1457).
//! * The dword accumulator at DGROUP:0x10 IS modeled ([`Seg1080State::
//!   accum`]): 1525 adds `movzx(1138:030b(0, ptr))` (asm 0x1588-0x158e),
//!   1210 subtracts 2 (asm 0x1279), 12e7 subtracts 2 (asm 0x1348), 13ee
//!   subtracts 3 (asm 0x1450).
//! * `fun_1080_0a15`/`fun_1080_0a79` return di, never initialized when the
//!   candidate loop never succeeds (asm 0x0a27-0x0a6e has no `xor di,di`);
//!   the port uses 0 on that path — the only divergence from the original's
//!   stack-garbage read, same class as unlock_loader's 0321 note.
//! * FUN_1080_1117 is a true no-op body (prologue + 41cb only, asm
//!   0x1117-0x112b); the (slot, word) near calls other bodies make to it
//!   are recorded as [`Seg1080Host::marker_1117`].
//! * `FUN_1080_0728`/`fun_1080_0767` are byte-identical duplicate bodies
//!   (asm 0x0728-0x0766 / 0x0767-0x07a5); both ported.
//!
//! Zero render delta: unwired infrastructure, nothing outside this module's
//! tests consumes it.

use crate::startup::FarPtr;

/// DGROUP offset of a cell or table (per-binary constants below; the host
/// resolves the data-segment identity).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct DgroupRef(pub u16);

/// DGROUP cell offsets — HH16.EXE.
pub mod dgroup_hh16 {
    /// engine-api struct ptr (asm `les bx,[0x1938]`).
    pub const API_PTR: u16 = 0x1938;
    /// deferred-call flag byte (asm `cmp byte [0x136e],0`).
    pub const NULL_API_FLAG: u16 = 0x136e;
    /// deferred dword arg (asm `mov dword [0x6164],eax`).
    pub const DEFERRED_ARG: u16 = 0x6164;
    /// spec count word (asm `cmp si,[0x1370]`).
    pub const SPEC_COUNT: u16 = 0x1370;
    /// spec table, 20×6B (asm `si*6+0x6168`).
    pub const SPEC_TABLE: u16 = 0x6168;
    /// popup mode word (asm `mov word [0x61e0],3`).
    pub const POPUP_MODE: u16 = 0x61e0;
    /// popup table, 20×8B (asm `bx+0x61e6`).
    pub const POPUP_TABLE: u16 = 0x61e6;
    /// popup default words (asm `push word [0x62ce]`...`[0x62d4]`).
    pub const POPUP_DEFAULTS: u16 = 0x62ce;
    /// popup default word (asm `push word [0x341c]`).
    pub const POPUP_WORD: u16 = 0x341c;
    /// rect table, 8×7B (asm `bx*7+0x6286`).
    pub const RECT_TABLE: u16 = 0x6286;
    /// ".wmo" (asm `push 0x1387` @0x0c4c).
    pub const EXT_WMO: u16 = 0x1387;
    /// "Alternate Directory" (asm `push 0x138c` @0x0cdd).
    pub const SPEC_PROMPT_FMT: u16 = 0x138c;
    /// "GetPopupId returned invalid id" (asm `push 0x13a0` @0x0f1d).
    pub const GETPOPUPID_MSG: u16 = 0x13a0;
    /// "DisposeGamePopup" trace arg (asm `push 0x13bf` @0x0f19).
    pub const DISPOSEGAMEPOPUP_ARG: u16 = 0x13bf;
    /// DGROUP:0x10 accumulator dword (asm `add dword ss:[0x10],eax`).
    pub const ACCUM: u16 = 0x0010;
}

/// DGROUP cell offsets — UNLOCK.EXE (same roles; deltas +0x70c low
/// cluster, +0x918 high cluster, +0x718 for the popup word).
pub mod dgroup_unlock {
    pub const API_PTR: u16 = 0x122c;
    pub const NULL_API_FLAG: u16 = 0xc62;
    pub const DEFERRED_ARG: u16 = 0x584c;
    pub const SPEC_COUNT: u16 = 0xc64;
    pub const SPEC_TABLE: u16 = 0x5850;
    pub const POPUP_MODE: u16 = 0x58c8;
    pub const POPUP_TABLE: u16 = 0x58ce;
    pub const POPUP_DEFAULTS: u16 = 0x59b6;
    pub const POPUP_WORD: u16 = 0x2d04;
    pub const RECT_TABLE: u16 = 0x596e;
    pub const EXT_WMO: u16 = 0xc7b;
    pub const SPEC_PROMPT_FMT: u16 = 0xc80;
    pub const GETPOPUPID_MSG: u16 = 0xc94;
    pub const DISPOSEGAMEPOPUP_ARG: u16 = 0xcb3;
    pub const ACCUM: u16 = 0x0010;
}

/// A 6-byte spec-table entry (asm reads `[bx*6+0x6168]` word @+0 and dword
/// @+2, 08c4 0x094f-0x0959; `FUN_1000_480f(dst, value, cx=6)` fills it from
/// the 4-byte {off, seg} value — bytes 4-5 are that fill's residue, modeled
/// 0).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct SpecEntry {
    /// word at +0 (registered off).
    pub w0: u16,
    /// dword at +2 (registered seg in the low half).
    pub dw2: u32,
}

/// An 8-byte game-popup slot (id dword @+0 = 0x61e6/0x61e8, target dword
/// @+4 = 0x61ea/0x61ec; asm 0x0e69-0x0e8d).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct PopupSlot {
    /// id dword (+0).
    pub id: u32,
    /// target dword (+4).
    pub target: u32,
}

/// A 7-byte rect-slot entry: far object ptr (+0 = 0x6286/0x6288), flag_a
/// byte (+4 = 0x628a), active byte (+5 = 0x628b), flag_c byte (+6 = 0x628c)
/// (setter asm 0x1141-0x1174).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct RectSlot {
    /// far pointer to the slot object.
    pub ptr: FarPtr,
    /// byte 0x628a.
    pub flag_a: u8,
    /// byte 0x628b (shown latch).
    pub active: u8,
    /// byte 0x628c (touch-direction latch).
    pub flag_c: u8,
}

/// DGROUP state for segment 1080. `Default` = the byte-verified file image
/// (all zeros).
#[derive(Debug, Clone, Default)]
pub struct Seg1080State {
    /// engine-api struct far ptr (0x1938/0x122c).
    pub api_ptr: FarPtr,
    /// deferred-call flag byte (0x136e/0xc62).
    pub null_api_flag: u8,
    /// deferred dword arg (0x6164/0x584c).
    pub deferred_arg: u32,
    /// spec count word (0x1370/0xc64).
    pub spec_count: u16,
    /// spec table, 20 × 6 bytes (0x6168/0x5850).
    pub spec_table: [SpecEntry; 20],
    /// popup mode word (0x61e0/0x58c8).
    pub popup_mode: u16,
    /// popup table, 20 × 8 bytes (0x61e6/0x58ce).
    pub popups: [PopupSlot; 20],
    /// popup default words 0x62ce/0x62d0/0x62d2/0x62d4 (0x59b6..0x59bc).
    pub popup_defaults: [u16; 4],
    /// popup default word 0x341c/0x2d04.
    pub popup_word: u16,
    /// rect table, 8 × 7 bytes (0x6286/0x596e).
    pub rects: [RectSlot; 8],
    /// DGROUP:0x10 dword accumulator (`ss:[0x10]` with ds=ss).
    pub accum: u32,
}

/// Host seam for segment 1080: every cross-segment call with its exact
/// pushed-arg shape (asm cites per method), the engine-api vtable slots,
/// the rect-object vtable dispatches, and the object-memory probes.
pub trait Seg1080Host {
    // ---- memory probes (the bodies' `cmp dword ...,0` reads) ----

    /// dword at api-struct+slot != 0 (`les bx,[0x1938]; cmp dword
    /// es:[bx+N],0` — asm 0x007a, 0x00d5, 0x0113, 0x013c, 0x01b8, 0x01ef,
    /// 0x0226, 0x026c, 0x02ad, 0x02df, 0x0321, 0x0360, 0x03a2, 0x03f8,
    /// 0x042a, 0x0464, 0x049c, 0x04cb, 0x04fe, 0x0527, 0x055a, 0x05c4,
    /// 0x05fc).
    fn api_slot_nonzero(&mut self, api: FarPtr, slot: u16) -> bool;
    /// dword at object+off != 0 (`les bx,[bp+6]; cmp dword es:[bx+off],0`
    /// — asm 0x0019 (+0xc), 0x0049 (+0x10), 0x0164 (+0x24), 0x018b (+0x28)).
    fn obj_slot_nonzero(&mut self, obj: FarPtr, off: u16) -> bool;
    /// far pointer != 0:0 (`cmp dword [bp+N],0` — asm 0x062a, 0x064f,
    /// 0x066e, 0x06c8, 0x070b, 0x073f, 0x077e).
    fn far_nonzero(&mut self, p: FarPtr) -> bool;
    /// engine-api cell != 0 (`cmp dword [0x1938],0` — asm 0x03dd;
    /// DGROUP role probe, host maps the per-binary offset).
    fn api_ptr_nonzero(&mut self) -> bool;

    // ---- seg-1000 runtime helpers ----

    /// 1000:415e(size) — far heap alloc, returns dx:ax (0:0 on failure).
    /// asm 0x1238-0x123f (push 0x2a), 0x1311-0x1318 (0x56), 0x1419-0x1420
    /// (0x6e); decomp hh16_raw.c FUN_1000_415e.
    fn alloc_415e(&mut self, size: u16) -> FarPtr;
    /// 1000:4831 — register-arg block probe (ax=ss:off, dx=ss, cx=len; no
    /// stack args). asm 0x06d3-0x06ec in `FUN_1080_06b7`, len 8 twice.
    fn probe_block_4831(&mut self, buf: FarPtr, len: u16);
    /// 1000:480f(dst_dgroup, value_dword, cx=len) — fill a table entry.
    /// asm 0x07f3-0x07fe (`cx=6`, dst = ds:[0x1370]*6+0x6168).
    fn fill_entry_480f(&mut self, dst: DgroupRef, value: u32, len: u16);
    /// 1050:1d9c(entry_dgroup) -> al — spec-slot busy probe.
    /// asm 0x07bc-0x07d6.
    fn slot_busy_1d9c(&mut self, entry: DgroupRef) -> bool;
    /// 1050:19ba(fmt, arg) — 2-far-arg trace. asm 0x0f17-0x0f25 (fmt =
    /// "GetPopupId returned invalid id", arg = "DisposeGamePopup"; the
    /// extra `push si` at 0x0f17 pairs with the single exit `pop si` —
    /// `add sp,0xa` clears it with the 8 arg bytes).
    fn trace_19ba(&mut self, fmt: &str, arg: &str);
    /// 1050:1dc7(src, out_cell) -> al — asm 0x0cfe-0x0d13 (src = the
    /// prompt buffer, out = the ss:bp-8 cell whose far address 0cac then
    /// registers via 07a6); the host writes the cell's far address.
    fn classify_1dc7(&mut self, src: &str, out: &mut FarPtr) -> bool;

    // ---- seg-10e0 / 10a0 / 1118 / 1018 / 10a8 ----

    /// 10e0:0cc1 — throttled pump, no args, result ignored. asm 0x09ce,
    /// 0x0a2d, 0x0a69 (0b10's sites are unlock_loader's).
    fn pump_cc1(&mut self);
    /// 10a0:1609(name, byte) -> ax (compared against -1). asm
    /// 0x0a32-0x0a44 (byte [bp+0xc] zero-extended).
    fn probe_10a0_1609(&mut self, name: &str, b: u8) -> i16;
    /// 10a0:163e(name, byte) -> ax (compared against -1). asm
    /// 0x0a91-0x0aa3.
    fn probe_10a0_163e(&mut self, name: &str, b: u8) -> i16;
    /// 10a0:02a4() -> al — touch-capability probe. asm 0x17a5-0x17ac,
    /// 0x17fe-0x1805.
    fn touch_probe_02a4(&mut self) -> bool;
    /// 1118:01fd(a, b, 1, d, e) -> ax. asm 0x0c60-0x0c76 (`add sp,0xa`).
    /// Body ported: [`crate::seg1118::FUN_1118_01fd`] (vtable +0x504).
    fn rope_resolve_01fd(&mut self, a: u16, b: u16, c: u16, d: u16, e: u16) -> u16;
    /// 1018:004a(name, buf, 0x4000) -> ax. asm 0x0ae5-0x0af9 (buf is the
    /// ss:bp-0x8c OpenFile-style cell; word compared against -1).
    fn file_probe_004a(&mut self, name: &str, mode: u16) -> u16;
    /// 10a8:004f(buf) — asm 0x0cf0-0x0cfb.
    fn note_10a8_004f(&mut self, buf: &str);

    // ---- FUN_1080_08c4 / 097f candidate shapes (bodies owned by
    // unlock_loader; exact pushed words per caller) ----

    /// FUN_1080_08c4(path, spec, index, token|None, w12, w14) -> the out
    /// probe word when al!=0, None on failure. Caller shapes: 097f (asm
    /// 0x0991-0x09b0), 09b9 (asm 0x09d3-0x09f0: w12=si, w14=4), 0b10
    /// inner loop (asm 0x0b36-0x0b57: token = drive token, w12/w14 =
    /// ss:bp-0x112 dest, out = ss:bp-0xa).
    fn candidate_08c4(
        &mut self,
        path: &str,
        spec: u16,
        index: u16,
        token: Option<&str>,
        w12: u16,
        w14: u16,
    ) -> Option<u16>;
    /// FUN_1080_097f(path, spec, index, dest) -> (al, dest content) —
    /// NULL-token shape; the (w4, w5) word pair 097f forwards into 08c4's
    /// w12/w14 is the render-dest far cell (ss:bp-0x108 for 0a15/0a79,
    /// ss:bp-0x112 for 0b10's outer loop, ss:bp-0x22 for 0c11), modeled as
    /// the returned buffer content (only 0a15/0a79 read it back, via the
    /// 10a0:1609/163e probes); 08c4's own out is 097f's dead local [bp-4]
    /// (asm 0x0991-0x09b2). Callers: 0a15 (asm 0x0a4e-0x0a65), 0a79 (asm
    /// 0x0aad-0x0ac6), 0c11 (asm 0x0c89-0x0c9e).
    fn candidate_097f(&mut self, path: &str, spec: u16, index: u16, dest: &mut String) -> bool;

    // ---- engine-api struct calls (ptr at DGROUP 0x1938/0x122c; one
    // method per slot + pushed shape) ----

    /// slot +0x0c, no args, al result (arg-object form). asm 0x0021-0x002b.
    fn api_000c(&mut self, obj: FarPtr) -> u8;
    /// slot +0x10, no args, void (arg-object form). asm 0x0051-0x0057.
    fn api_0010(&mut self, obj: FarPtr);
    /// slot +0x14, dword arg, dx:ax result. asm 0x009e-0x00b2.
    fn api_0014(&mut self, a: u32) -> u32;
    /// slot +0x18, (word, word, dword), void. asm 0x00dd-0x00f0.
    fn api_0018(&mut self, a: u16, b: u16, c: u32);
    /// slot +0x1c, no args, void (caller pre-checks ptr and slot, asm
    /// 0x0107-0x0121).
    fn api_001c(&mut self);
    /// slot +0x20, no args, void. asm 0x0138-0x014c.
    fn api_0020(&mut self);
    /// slot +0x24, no args, void (arg-object form). asm 0x016c-0x0172.
    fn api_0024(&mut self, obj: FarPtr);
    /// slot +0x28, no args, void (arg-object form). asm 0x0193-0x0199.
    fn api_0028(&mut self, obj: FarPtr);
    /// slot +0x2c, no args, al result. asm 0x01c0-0x01ce.
    fn api_002c(&mut self) -> u8;
    /// slot +0x30, no args, al result. asm 0x01f7-0x0205.
    fn api_0030(&mut self) -> u8;
    /// slot +0x34, four words, al result. asm 0x022e-0x0248.
    fn api_0034(&mut self, a: u16, b: u16, c: u16, d: u16) -> u8;
    /// slot +0x38, four words, al result. asm 0x0274-0x028e.
    fn api_0038(&mut self, a: u16, b: u16, c: u16, d: u16) -> u8;
    /// slot +0x3c, two words, void. asm 0x02b5-0x02c6.
    fn api_003c(&mut self, a: u16, b: u16);
    /// slot +0x40, (dword, five words), void (`add sp,0xe`). asm
    /// 0x02e7-0x0305.
    fn api_0040(&mut self, a: u32, b: u16, c: u16, d: u16, e: u16, f: u16);
    /// slot +0x44, (word, word, dword), ax result. asm 0x0329-0x0340.
    fn api_0044(&mut self, a: u16, b: u16, c: u32) -> u16;
    /// slot +0x48, four words, ax result, default 0xffff. asm 0x0368-0x0381.
    fn api_0048(&mut self, a: u16, b: u16, c: u16, d: u16) -> u16;
    /// slot +0x4c, (word, word, byte-as-word), al result, default 0.
    /// asm 0x03aa-0x03c2 (`mov al,[bp+0xa]; push ax`, `add sp,6`).
    fn api_004c(&mut self, a: u16, b: u16, c: u8) -> u8;
    /// slot +0x50, dword arg, void. asm 0x0400-0x0410.
    fn api_0050(&mut self, a: u32);
    /// slot +0x54, two words -> presence bool (al=1 dispatched, 0 null
    /// slot). asm 0x0432-0x044e.
    fn api_0054(&mut self, a: u16, b: u16) -> u8;
    /// slot +0x58, dword arg -> presence bool. asm 0x046c-0x0486.
    fn api_0058(&mut self, a: u32) -> u8;
    /// slot +0x5c, one word, void. asm 0x04a4-0x04b2.
    fn api_005c(&mut self, a: u16);
    /// slot +0x60, (dword, word), void. asm 0x04d3-0x04e5.
    fn api_0060(&mut self, a: u32, b: u16);
    /// slot +0x64, no args, void. asm 0x0506-0x0510.
    fn api_0064(&mut self);
    /// slot +0x68, (word, dword), void. asm 0x052f-0x0541.
    fn api_0068(&mut self, a: u16, b: u32);
    /// slot +0x6c, dword arg, void. asm 0x0562-0x0571.
    fn api_006c(&mut self, a: u32);
    /// slot +0x70, two words, ax result, default 0. asm 0x0595-0x05a8.
    fn api_0070(&mut self, a: u16, b: u16) -> u16;
    /// slot +0x74, four words, void. asm 0x05cc-0x05e3.
    fn api_0074(&mut self, a: u16, b: u16, c: u16, d: u16);
    /// slot +0x78, two words, void. asm 0x0604-0x0615.
    fn api_0078(&mut self, a: u16, b: u16);

    // ---- far-callback invocations (`lcall [bp+N]` through an argument
    // pointer) ----

    /// far(word) — asm 0x0631-0x063a (`add sp,2`).
    fn callback_w(&mut self, cb: FarPtr, a: u16);
    /// far() — asm 0x0656-0x065c.
    fn callback_0(&mut self, cb: FarPtr);
    /// far(word, dword, dword, dword, dword, word, word) — asm
    /// 0x0694-0x06b3 (`add sp,0x16`; callee frame: word [bp+0xa], dword
    /// [bp+0xc], dwords [bp+0x10]/[bp+0x14]/[bp+0x18], words
    /// [bp+0x1c]/[bp+0x1e]).
    #[allow(clippy::too_many_arguments)]
    fn callback_22(
        &mut self,
        cb: FarPtr,
        a: u16,
        b: u32,
        c: u32,
        d: u32,
        e: u32,
        f: u16,
        g: u16,
    );
    /// far(dword, blk8, blk8, word) after two 1000:4831 register-arg
    /// probes — asm 0x06cf-0x06f6 (`add sp,0x16`).
    fn callback_blocks(&mut self, cb: FarPtr, a: u32, blk1: FarPtr, blk2: FarPtr, g: u16);
    /// far(four words) — asm 0x0712-0x0724 (`add sp,8`).
    fn callback_4w(&mut self, cb: FarPtr, a: u16, b: u16, c: u16, d: u16);
    /// far(four words) -> ax, byte result (`mov ah,0`) — asm 0x0746-0x075d
    /// and the duplicate 0x0785-0x079c.
    fn callback_4w_byte(&mut self, cb: FarPtr, a: u16, b: u16, c: u16, d: u16) -> u8;

    // ---- misc segment callees ----

    /// 10d8:08fc(word) — asm 0x11dd-0x11e5 (`fun_1080_11cc` forwarder).
    fn call_10d8_08fc(&mut self, a: u16);
    /// 1138:0000(ax, bx) — object-system register; ax = this segment's
    /// free-slot scan offset 0x10e0 (load-time-patched `mov ax,0xffff`,
    /// fixups @0x1224/@0x12fb/@0x1403), bx = throw-context offset in the
    /// inter-body RTTI blocks (0x11fa / 0x12d1 / 0x13d8, fixups @0x1227/
    /// @0x12fe/@0x1406; 0x150f for 1525 @0x153f). asm 0x1223-0x122d.
    fn objects_1138_0000(&mut self, scan_fn: u16, ctx: u16);
    /// 1138:030b(seg, off, 0) -> ax — object byte size. asm 0x1578-0x1587.
    fn size_1138_030b(&mut self, ptr: FarPtr, z: u16) -> u16;
    /// 10d8:0925(obj, w62ce, w62d0, slot, w6, w8, wa, wc, we, 0) — native
    /// scroll-bar ctor. asm 0x1251-0x1276 (11 words).
    #[allow(clippy::too_many_arguments)]
    fn ctor_10d8_0925(
        &mut self,
        obj: FarPtr,
        d0: u16,
        d1: u16,
        slot: u16,
        a: u16,
        b: u16,
        c: u16,
        d: u16,
        e: u16,
        z: u16,
    );
    /// 1050:0000(obj, slot, w6, w8, wa, wc, we) — custom scroll-bar ctor.
    /// asm 0x132a-0x1348 (8 words).
    #[allow(clippy::too_many_arguments)]
    fn ctor_1050_0000(&mut self, obj: FarPtr, slot: u16, a: u16, b: u16, c: u16, d: u16, e: u16);
    /// 1050:0cf8(obj, slot, w6, w8, wa, wc, we) — generic scroll-bar ctor.
    /// asm 0x1432-0x1450 (8 words).
    #[allow(clippy::too_many_arguments)]
    fn ctor_1050_0cf8(&mut self, obj: FarPtr, slot: u16, a: u16, b: u16, c: u16, d: u16, e: u16);
    /// 10c0:097f() — popup-system reset. asm 0x0d45-0x0d4a.
    fn popups_reset_10c0_097f(&mut self);
    /// 10c0:0b96(fmt, idx) -> ax, prompt written into buf — asm
    /// 0x0ccf-0x0ce8 (fmt = "Alternate Directory", buf ss:bp-0x108,
    /// size word 0x100; 0 = keep going).
    fn spec_prompt_0b96(&mut self, fmt: &str, idx: u16, buf: &mut String, size: u16) -> u16;
    /// 1020:0c15(name_far) — asm 0x0d9a-0x0da8 (`fun_1080_0d89`
    /// forwarder; the ss:bp-0xa cell pointer from 0582).
    fn call_1020_0c15(&mut self, name: &str);
    /// 10c0:0582(out_cell, dword) -> the name written to the ss:bp-0xa
    /// cell — asm 0x0dbe-0x0dd1.
    fn popup_name_0582(&mut self, id: u32) -> String;
    /// 10c0:053c(a, b) -> ax — popup lookup by id. asm 0x0ec1-0x0ecf.
    fn popup_find_053c(&mut self, id: u32) -> i16;
    /// 10c0:04d7(a, b) — popup dispose half. asm 0x0ef6-0x0f01.
    fn popup_dispose_04d7(&mut self, id: u32);
    /// 10c0:06c3(byte, dword) — asm 0x0f96-0x0fac (`fun_1080_0f71`).
    fn popup_hide_06c3(&mut self, b: u8, id: u32);
    /// 10c0:06eb(dword) — asm 0x0fe4-0x0ff1 (`FUN_1080_0fba`).
    fn popup_06eb(&mut self, id: u32);
    /// 10c0:05af(dword, word, word) — asm 0x1038-0x1050 (words 0x61e8,
    /// 0x61e6, [bp+0xa], [bp+0xc]).
    fn popup_show_05af(&mut self, id: u32, a: u16, b: u16);
    /// 10c0:0560(dword) -> dx:ax. asm 0x10a6-0x10b7.
    fn popup_move_0560(&mut self, id: u32) -> u32;
    /// 1098:0c79(w62d2, w62d4) -> ax. asm 0x0e0b-0x0e1a.
    fn popup_pre_1098_0c79(&mut self, a: u16, b: u16) -> u16;
    /// 1128:0f01(w62ce, w62d0, prev_ax) -> ax. asm 0x0e1c-0x0e2c.
    fn popup_pre_1128_0f01(&mut self, a: u16, b: u16, prev: u16) -> u16;
    /// 10c0:02ec(17 words) -> dx:ax popup id. asm 0x0e2c-0x0e5b
    /// (`add sp,0x22` = 17 words; the `push 0`/`push 0xffff` pair at
    /// 0x0e38-0x0e3e is fixup-patched to the far pointer 10c0:0000 —
    /// PTR32 offset fixup @0x0e39 + BASE segment fixup @0x0e3c, reloc
    /// rows t1=25 t2=0; `zero` is the `66 6a 00` dword 0; `style` is the
    /// ninth [bp+0x18] dword pushed at 0x0e31; `prev_c79` is the 0x0e1b
    /// push — the 1098:0c79 ax that survives the 1128:0f01 call and
    /// closes the packet).
    #[allow(clippy::too_many_arguments)]
    fn popup_create_02ec(
        &mut self,
        a: u16,
        b: u16,
        c: u16,
        d: u16,
        e: u16,
        slot: u16,
        g: u16,
        h: u16,
        win: FarPtr,
        zero: u32,
        style: u32,
        k: u16,
        l: u16,
        prev_c79: u16,
    ) -> u32;
    /// 1090:0000(out ss:bp-8 cell, word, word) — asm 0x1012-0x1022.
    fn begin_1090_0000(&mut self, a: u16, b: u16);
    /// 1090:003a(out cell) — asm 0x1059-0x1063.
    fn end_1090_003a(&mut self);

    // ---- rect-object vtable dispatches (`les bx,[bp+N]; les bx,es:[bx];
    // lcall es:[bx+slot]`) ----

    /// vt+0x04(obj, word, word) — asm 0x164f-0x166c (`fun_1080_161c`).
    fn vt_0004(&mut self, obj: FarPtr, a: u16, b: u16);
    /// vt+0x08(obj) — asm 0x168e-0x16a6 (`fun_1080_1674`).
    fn vt_0008(&mut self, obj: FarPtr);
    /// vt+0x0c(obj, word, dword) — asm 0x1900-0x1920 (`fun_1080_18cf`).
    fn vt_000c(&mut self, obj: FarPtr, a: u16, b: u32);
    /// vt+0x10(obj, word) -> dx:ax — asm 0x1955-0x1975 (`fun_1080_1928`).
    fn vt_0010(&mut self, obj: FarPtr, a: u16) -> u32;
    /// vt+0x1c(obj, dword, word, word, dword) — asm 0x1b2f-0x1b5a.
    fn vt_001c(&mut self, obj: FarPtr, a: u32, b: u16, c: u16, d: u32);
    /// vt+0x20(obj, dword, word, word) — asm 0x1b8f-0x1bb6.
    fn vt_0020(&mut self, obj: FarPtr, a: u32, b: u16, c: u16);
    /// vt+0x28(obj, dword, dword) — asm 0x19b3-0x19d8.
    fn vt_0028(&mut self, obj: FarPtr, a: u32, b: u32);
    /// vt+0x2c(obj, word, word, word, word) — asm 0x1a0d-0x1a36.
    fn vt_002c(&mut self, obj: FarPtr, a: u16, b: u16, c: u16, d: u16);
    /// vt+0x38(obj, dword) — asm 0x1a7e-0x1a9f.
    fn vt_0038(&mut self, obj: FarPtr, a: u32);
    /// vt+0x40(obj) -> dx:ax — asm 0x1ad4-0x1af1.
    fn vt_0040(&mut self, obj: FarPtr) -> u32;
    /// vt+0x5c(obj) — show. asm 0x16d4-0x16ec.
    fn vt_005c(&mut self, obj: FarPtr);
    /// vt+0x60(obj) — hide. asm 0x172e-0x1746.
    fn vt_0060(&mut self, obj: FarPtr);
    /// vt+0x64(obj, byte-as-word) — asm 0x184d-0x186e.
    fn vt_0064_byte(&mut self, obj: FarPtr, a: u8);
    /// vt+0x64(obj, six words) — ctor tails. asm 0x1369-0x138b (12e7),
    /// 0x1471-0x1493 (13ee).
    fn vt_0064_6w(&mut self, obj: FarPtr, a: u16, b: u16, c: u16, d: u16, e: u16, f: u16);
    /// vt+0x68(obj) — ctor tail. asm 0x138e-0x139e / 0x14c2-0x14d2.
    fn vt_0068(&mut self, obj: FarPtr);
    /// vt+0x74(obj, word, word, dword) -> al — scan predicate. asm
    /// 0x1bef-0x1c19.
    fn vt_0074(&mut self, obj: FarPtr, a: u16, b: u16, c: u32) -> bool;
    /// vt+0x78(obj, i, off, seg) — the 4× ctor loop; off = [bp+0x1c] +
    /// 6*i, seg = [bp+0x1e]. asm 0x149a-0x14bb.
    fn vt_0078(&mut self, obj: FarPtr, i: u16, off: u16, seg: u16);
    /// vt[0](obj, 3) — the allocator-failure raise in 1525. asm
    /// 0x1597-0x15a8 (pushes exactly 3, [bp-4], [bp-6]).
    fn vt_0000_raise(&mut self, obj: FarPtr);
    /// FUN_1080_1117 marker near-call with (slot, word): 1 on show paths
    /// (asm 0x117c-0x1183, 0x16f9-0x1700), 0xffff on hide paths (asm
    /// 0x11bd-0x11c4, 0x1753-0x175a). The 1117 body itself is a no-op.
    fn marker_1117(&mut self, slot: u16, v: u16);
}

// ---------------------------------------------------------------------------
// Engine-API trampolines — the DGROUP api-struct family and the
// argument-object variants. Default results are exactly the asm's
// pre-initialized locals.
// ---------------------------------------------------------------------------

/// FUN_1080_0000 (asm 0x0000-0x0035; decomp hh16_raw.c:15464 /
/// unlock_raw.c:15280): arg-object slot +0x0c call, default al=1
/// (asm 0x0012 `mov byte [bp-3],1`).
pub fn fun_1080_0000(host: &mut dyn Seg1080Host, obj: FarPtr) -> u8 {
    // asm 0x0016-0x001f: les bx,[bp+6]; cmp dword es:[bx+0xc],0
    if host.obj_slot_nonzero(obj, 0x0c) {
        return host.api_000c(obj);
    }
    1
}

/// FUN_1080_0035 (asm 0x0035-0x005c; decomp :15497): arg-object slot
/// +0x10, void.
pub fn fun_1080_0035(host: &mut dyn Seg1080Host, obj: FarPtr) {
    // asm 0x0046-0x004f: cmp dword es:[bx+0x10],0
    if host.obj_slot_nonzero(obj, 0x10) {
        host.api_0010(obj);
    }
}

/// FUN_1080_005c (asm 0x005c-0x00c0; decomp :15517): api slot +0x14 with a
/// dword arg; fires the deferred null-engine-api call first. Returns the
/// full dx:ax (asm 0x00ad-0x00b6 — the decomp's `undefined2` drops dx).
pub fn fun_1080_005c(host: &mut dyn Seg1080Host, st: &mut Seg1080State, a: u32) -> u32 {
    // asm 0x006e: mov dword [bp-6],0
    let mut r: u32 = 0;
    // asm 0x0076-0x0080: cmp dword es:[bx+0x14],0
    if host.api_slot_nonzero(st.api_ptr, 0x14) {
        // asm 0x0082-0x0087: cmp byte [0x136e],0
        if st.null_api_flag != 0 {
            // asm 0x0089-0x0099: push [0x6166]; push [0x6164]; call 03cc;
            // mov byte [0x136e],0
            fun_1080_03cc(host, st, st.deferred_arg);
            st.null_api_flag = 0;
        }
        // asm 0x009e-0x00aa: push dword [bp+6]; lcall es:[bx+0x14]
        r = host.api_0014(a);
    }
    r
}

/// FUN_1080_00c0 (asm 0x00c0-0x00f6; decomp :15543): slot +0x18, (word,
/// word, dword), void.
pub fn fun_1080_00c0(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u16, b: u16, c: u32) {
    if host.api_slot_nonzero(st.api_ptr, 0x18) {
        host.api_0018(a, b, c);
    }
}

/// FUN_1080_00f6 (asm 0x00f6-0x0127; decomp :15563): double guard —
/// struct ptr (asm 0x0107 `cmp dword [0x1938],0`) and slot +0x1c.
pub fn fun_1080_00f6(host: &mut dyn Seg1080Host, st: &Seg1080State) {
    if host.api_ptr_nonzero() && host.api_slot_nonzero(st.api_ptr, 0x1c) {
        host.api_001c();
    }
}

/// FUN_1080_0127 (asm 0x0127-0x0150; decomp :15583): slot +0x20, void.
pub fn fun_1080_0127(host: &mut dyn Seg1080Host, st: &Seg1080State) {
    if host.api_slot_nonzero(st.api_ptr, 0x20) {
        host.api_0020();
    }
}

/// FUN_1080_0150 (asm 0x0150-0x0177; decomp :15603): arg-object slot
/// +0x24, void.
pub fn fun_1080_0150(host: &mut dyn Seg1080Host, obj: FarPtr) {
    if host.obj_slot_nonzero(obj, 0x24) {
        host.api_0024(obj);
    }
}

/// FUN_1080_0177 (asm 0x0177-0x019e; decomp :15623): arg-object slot
/// +0x28, void.
pub fn fun_1080_0177(host: &mut dyn Seg1080Host, obj: FarPtr) {
    if host.obj_slot_nonzero(obj, 0x28) {
        host.api_0028(obj);
    }
}

/// FUN_1080_019e (asm 0x019e-0x01d5; decomp :15643): slot +0x2c, al,
/// default 0 (asm 0x01b0 `mov byte [bp-3],0`).
pub fn fun_1080_019e(host: &mut dyn Seg1080Host, st: &Seg1080State) -> u8 {
    if host.api_slot_nonzero(st.api_ptr, 0x2c) {
        return host.api_002c();
    }
    0
}

/// FUN_1080_01d5 (asm 0x01d5-0x020b; decomp :15665): slot +0x30, al,
/// default 1 (asm 0x01e7 `mov byte [bp-3],1`).
pub fn fun_1080_01d5(host: &mut dyn Seg1080Host, st: &Seg1080State) -> u8 {
    if host.api_slot_nonzero(st.api_ptr, 0x30) {
        return host.api_0030();
    }
    1
}

/// fun_1080_020c (Ghidra-unemitted; asm 0x020c-0x0252): slot +0x34, four
/// words, al, default 0.
pub fn fun_1080_020c(
    host: &mut dyn Seg1080Host,
    st: &Seg1080State,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
) -> u8 {
    if host.api_slot_nonzero(st.api_ptr, 0x34) {
        return host.api_0034(a, b, c, d);
    }
    0
}

/// fun_1080_0252 (Ghidra-unemitted; asm 0x0252-0x0298): slot +0x38, four
/// words, al, default 0.
pub fn fun_1080_0252(
    host: &mut dyn Seg1080Host,
    st: &Seg1080State,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
) -> u8 {
    if host.api_slot_nonzero(st.api_ptr, 0x38) {
        return host.api_0038(a, b, c, d);
    }
    0
}

/// fun_1080_0298 (Ghidra-unemitted; asm 0x0298-0x02ca): slot +0x3c, two
/// words, void.
pub fn fun_1080_0298(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u16, b: u16) {
    if host.api_slot_nonzero(st.api_ptr, 0x3c) {
        host.api_003c(a, b);
    }
}

/// fun_1080_02ca (Ghidra-unemitted; asm 0x02ca-0x0309): slot +0x40,
/// (dword, five words), void (`add sp,0xe`).
pub fn fun_1080_02ca(
    host: &mut dyn Seg1080Host,
    st: &Seg1080State,
    a: u32,
    b: u16,
    c: u16,
    d: u16,
    e: u16,
    f: u16,
) {
    if host.api_slot_nonzero(st.api_ptr, 0x40) {
        host.api_0040(a, b, c, d, e, f);
    }
}

/// fun_1080_0309 (Ghidra-unemitted; asm 0x0309-0x0347): slot +0x44, (word,
/// word, dword), ax via si, default 0 (asm 0x031b `xor si,si`).
pub fn fun_1080_0309(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u16, b: u16, c: u32) -> u16 {
    let mut si: u16 = 0;
    if host.api_slot_nonzero(st.api_ptr, 0x44) {
        si = host.api_0044(a, b, c);
    }
    si
}

/// FUN_1080_0347 (asm 0x0347-0x0388; decomp :15687): slot +0x48, four
/// words, ax via si, default 0xffff (asm 0x0359 `mov si,0xffff`).
pub fn fun_1080_0347(
    host: &mut dyn Seg1080Host,
    st: &Seg1080State,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
) -> u16 {
    let mut si: u16 = 0xffff;
    if host.api_slot_nonzero(st.api_ptr, 0x48) {
        si = host.api_0048(a, b, c, d);
    }
    si
}

/// fun_1080_0388 (Ghidra-unemitted; asm 0x0388-0x03cb): slot +0x4c, (word,
/// word, byte), al, default 0.
pub fn fun_1080_0388(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u16, b: u16, c: u8) -> u8 {
    if host.api_slot_nonzero(st.api_ptr, 0x4c) {
        return host.api_004c(a, b, c);
    }
    0
}

/// FUN_1080_03cc (asm 0x03cc-0x0415; decomp :15710): the deferred-call
/// registrar. Null engine api → set the flag byte and park the dword at
/// DGROUP 0x6164; otherwise dispatch slot +0x50 with the dword.
pub fn fun_1080_03cc(host: &mut dyn Seg1080Host, st: &mut Seg1080State, a: u32) {
    // asm 0x03dd-0x03e3: cmp dword [0x1938],0; jne 0x3f4 — store the
    // deferred arg when the api struct is NULL, dispatch otherwise.
    if !host.api_ptr_nonzero() {
        // asm 0x03e5-0x03ee: mov byte [0x136e],1; mov dword [0x6164],eax
        st.null_api_flag = 1;
        st.deferred_arg = a;
    } else if host.api_slot_nonzero(st.api_ptr, 0x50) {
        // asm 0x0400-0x0410: push [bp+8]; push [bp+6]; lcall es:[bx+0x50]
        host.api_0050(a);
    }
}

/// fun_1080_0415 (Ghidra-unemitted; asm 0x0415-0x044e): slot +0x54, two
/// words — presence probe: al=1 when the slot dispatched, 0 when null
/// (asm 0x0443 `mov al,1` / 0x0449 `mov al,0`).
pub fn fun_1080_0415(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u16, b: u16) -> u8 {
    if host.api_slot_nonzero(st.api_ptr, 0x54) {
        return host.api_0054(a, b);
    }
    0
}

/// fun_1080_044f (Ghidra-unemitted; asm 0x044f-0x0486): slot +0x58, dword
/// arg — presence probe, same 1/0 shape (asm 0x047b `mov al,1` /
/// 0x0481 `mov al,0`).
pub fn fun_1080_044f(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u32) -> u8 {
    if host.api_slot_nonzero(st.api_ptr, 0x58) {
        return host.api_0058(a);
    }
    0
}

/// FUN_1080_0487 (asm 0x0487-0x04b5; decomp :15734): slot +0x5c, one
/// word, void.
pub fn fun_1080_0487(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u16) {
    if host.api_slot_nonzero(st.api_ptr, 0x5c) {
        host.api_005c(a);
    }
}

/// fun_1080_04b6 (Ghidra-unemitted; asm 0x04b6-0x04e8): slot +0x60,
/// (dword, word), void.
pub fn fun_1080_04b6(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u32, b: u16) {
    if host.api_slot_nonzero(st.api_ptr, 0x60) {
        host.api_0060(a, b);
    }
}

/// FUN_1080_04e9 (asm 0x04e9-0x0511; decomp :15754): slot +0x64, void.
pub fn fun_1080_04e9(host: &mut dyn Seg1080Host, st: &Seg1080State) {
    if host.api_slot_nonzero(st.api_ptr, 0x64) {
        host.api_0064();
    }
}

/// fun_1080_0512 (Ghidra-unemitted; asm 0x0512-0x0544): slot +0x68, (word,
/// dword), void.
pub fn fun_1080_0512(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u16, b: u32) {
    if host.api_slot_nonzero(st.api_ptr, 0x68) {
        host.api_0068(a, b);
    }
}

/// FUN_1080_0545 (asm 0x0545-0x0574; decomp :15774): slot +0x6c, dword
/// arg, void.
pub fn fun_1080_0545(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u32) {
    if host.api_slot_nonzero(st.api_ptr, 0x6c) {
        host.api_006c(a);
    }
}

/// fun_1080_0575 (Ghidra-unemitted; asm 0x0575-0x05ae): slot +0x70, two
/// words, ax via si, default 0.
pub fn fun_1080_0575(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u16, b: u16) -> u16 {
    let mut si: u16 = 0;
    if host.api_slot_nonzero(st.api_ptr, 0x70) {
        si = host.api_0070(a, b);
    }
    si
}

/// FUN_1080_05af (asm 0x05af-0x05e6; decomp :15794): slot +0x74, four
/// words, void.
pub fn fun_1080_05af(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u16, b: u16, c: u16, d: u16) {
    if host.api_slot_nonzero(st.api_ptr, 0x74) {
        host.api_0074(a, b, c, d);
    }
}

/// FUN_1080_05e7 (asm 0x05e7-0x0618; decomp :15815): slot +0x78, two
/// words, void.
pub fn fun_1080_05e7(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u16, b: u16) {
    if host.api_slot_nonzero(st.api_ptr, 0x78) {
        host.api_0078(a, b);
    }
}

// ---------------------------------------------------------------------------
// Far-callback invokers — `lcall [bp+N]` through an argument far pointer.
// ---------------------------------------------------------------------------

/// FUN_1080_0619 (asm 0x0619-0x063d; decomp :15835): far(word).
pub fn fun_1080_0619(host: &mut dyn Seg1080Host, cb: FarPtr, a: u16) {
    // asm 0x062a: cmp dword [bp+8],0
    if host.far_nonzero(cb) {
        host.callback_w(cb, a);
    }
}

/// fun_1080_063e (Ghidra-unemitted; asm 0x063e-0x065c): far(), void.
pub fn fun_1080_063e(host: &mut dyn Seg1080Host, cb: FarPtr) {
    if host.far_nonzero(cb) {
        host.callback_0(cb);
    }
}

/// FUN_1080_065d (asm 0x065d-0x067b; decomp :15853): far(), void — same
/// shape as 063e, separate body.
pub fn fun_1080_065d(host: &mut dyn Seg1080Host, cb: FarPtr) {
    if host.far_nonzero(cb) {
        host.callback_0(cb);
    }
}

/// fun_1080_067c (Ghidra-unemitted; asm 0x067c-0x06b6): far(word, dword,
/// dword, dword, dword, word, word), `add sp,0x16`.
#[allow(clippy::too_many_arguments)]
pub fn fun_1080_067c(
    host: &mut dyn Seg1080Host,
    cb: FarPtr,
    a: u16,
    b: u32,
    c: u32,
    d: u32,
    e: u32,
    f: u16,
    g: u16,
) {
    if host.far_nonzero(cb) {
        host.callback_22(cb, a, b, c, d, e, f, g);
    }
}

/// FUN_1080_06b7 (asm 0x06b7-0x06f9; decomp :15871): far(dword, blk8,
/// blk8, word) with the two 1000:4831 register-arg probes before the call.
pub fn fun_1080_06b7(
    host: &mut dyn Seg1080Host,
    cb: FarPtr,
    a: u32,
    blk1: FarPtr,
    blk2: FarPtr,
    g: u16,
) {
    if host.far_nonzero(cb) {
        // asm 0x06cf: push dword [bp+0x1c] (the dword rides in the call)
        // asm 0x06d3-0x06ec: lea ax,[bp+0x14]/[bp+0xc]; mov dx,ss;
        // mov cx,8; lcall 1000:4831 — twice
        host.probe_block_4831(blk1, 8);
        host.probe_block_4831(blk2, 8);
        host.callback_blocks(cb, a, blk1, blk2, g);
    }
}

/// FUN_1080_06fa (asm 0x06fa-0x0727; decomp :15892): far(four words).
pub fn fun_1080_06fa(host: &mut dyn Seg1080Host, cb: FarPtr, a: u16, b: u16, c: u16, d: u16) {
    if host.far_nonzero(cb) {
        host.callback_4w(cb, a, b, c, d);
    }
}

/// fun_1080_0728 (Ghidra-unemitted; asm 0x0728-0x0766): far(four words),
/// byte result (`mov ah,0` on the word result), default 0.
pub fn fun_1080_0728(host: &mut dyn Seg1080Host, cb: FarPtr, a: u16, b: u16, c: u16, d: u16) -> u8 {
    // asm 0x073a: mov word [bp-4],0
    let mut r: u16 = 0;
    if host.far_nonzero(cb) {
        r = host.callback_4w_byte(cb, a, b, c, d) as u16;
    }
    // asm 0x075d: mov al,byte [bp-4]
    r as u8
}

/// fun_1080_0767 (Ghidra-unemitted; asm 0x0767-0x07a5): byte-identical
/// duplicate of 0728.
pub fn fun_1080_0767(host: &mut dyn Seg1080Host, cb: FarPtr, a: u16, b: u16, c: u16, d: u16) -> u8 {
    let mut r: u16 = 0;
    if host.far_nonzero(cb) {
        r = host.callback_4w_byte(cb, a, b, c, d) as u16;
    }
    r as u8
}

// ---------------------------------------------------------------------------
// Spec table (DGROUP 0x1370 count word, 0x6168 20×6B entries).
// ---------------------------------------------------------------------------

/// FUN_1080_07a6 (asm 0x07a6-0x0814; decomp :15912): register the {off,
/// seg} value as a 6-byte spec entry unless any live entry probes busy or
/// the table is full (20). Returns al.
pub fn fun_1080_07a6(host: &mut dyn Seg1080Host, st: &mut Seg1080State, off: u16, seg: u16) -> bool {
    // asm 0x07b8: xor si,si; 0x07db: cmp si,[0x1370]; jl body
    for i in 0..st.spec_count {
        // asm 0x07bc-0x07d6: FUN_1050_1d9c(ds:si*6+0x6168)
        if host.slot_busy_1d9c(DgroupRef(dgroup_hh16::SPEC_TABLE + 6 * i)) {
            return false; // asm 0x07d8: jmp 0x080e (al=0)
        }
    }
    // asm 0x07e1-0x07e6: cmp word [0x1370],0x14; jge 0x080e
    if st.spec_count >= 0x14 {
        return false;
    }
    // asm 0x07e8-0x0803: FUN_1000_480f(ds:[0x1370]*6+0x6168,
    // (off|seg<<16), cx=6); inc word [0x1370]
    let idx = st.spec_count;
    host.fill_entry_480f(
        DgroupRef(dgroup_hh16::SPEC_TABLE + 6 * idx),
        (off as u32) | ((seg as u32) << 16),
        6,
    );
    st.spec_table[idx as usize] = SpecEntry {
        w0: off,
        dw2: seg as u32, // bytes 4-5 = 480f fill residue, modeled 0
    };
    st.spec_count += 1;
    true // asm 0x0807: mov al,1
}

/// fun_1080_09b9 (Ghidra-unemitted; asm 0x09b9-0x0a14): pump once, then
/// scan spec indices 0..20 driving the covered FUN_1080_08c4 with
/// token=None, w12=si, w14=4 (asm 0x09d3-0x09f0); stop at the first zero
/// probe word, 0xffd5 when 08c4 fails. Returns the probe word.
pub fn fun_1080_09b9(host: &mut dyn Seg1080Host, path: &str, spec: u16, index: u16) -> u16 {
    // asm 0x09cb-0x09ce: push si; xor si,si; FUN_10e0_0cc1
    host.pump_cc1();
    let mut si: u16 = 0;
    loop {
        let probe: u16;
        match host.candidate_08c4(path, spec, index, None, si, 4) {
            None => {
                probe = 0xffd5; // asm 0x09f5: mov word [bp-4],0xffd5
                break probe;
            }
            Some(w) => {
                probe = w;
                if probe == 0 {
                    break probe; // asm 0x09fc-0x0a02
                }
            }
        }
        si += 1;
        if si >= 0x14 {
            break probe; // asm 0x0a05-0x0a08: cmp si,0x14; jl loop
        }
    }
}

/// FUN_1080_0a15 (asm 0x0a15-0x0a78; decomp :16077): pump-paced scan for
/// the first spec index whose 10a0:1609 probe misses (-1 sentinel). Returns
/// di (0 = the never-succeeded path's uninitialized register — header law
/// note).
pub fn fun_1080_0a15(host: &mut dyn Seg1080Host, path: &str, spec: u16, b: u8) -> i16 {
    // asm 0x0a29: xor si,si (di is never initialized — header note)
    let mut si: u16 = 0;
    let mut di: i16 = 0;
    let mut dest = String::new(); // ss:bp-0x108
    // asm 0x0a4e-0x0a67: 097f(..., dest=ss:bp-0x108); loop while al != 0
    while host.candidate_097f(path, spec, si, &mut dest) {
        // asm 0x0a2d-0x0a31: FUN_10e0_0cc1
        host.pump_cc1();
        // asm 0x0a32-0x0a44: byte [bp+0xc]; ss:bp-0x108; FUN_10a0_1609
        di = host.probe_10a0_1609(&dest, b);
        if di != -1 {
            break; // asm 0x0a4b: jmp 0x0a69
        }
        si += 1; // asm 0x0a4d
    }
    // asm 0x0a69: FUN_10e0_0cc1; 0x0a6e: mov ax,di
    host.pump_cc1();
    di
}

/// FUN_1080_0a79 (asm 0x0a79-0x0ad2; decomp :16122): same scan without the
/// pumps, probe 10a0:163e, keeping the last -1 in di. Returns ax=di
/// (uninitialized-entry path modeled 0 — header note).
pub fn fun_1080_0a79(host: &mut dyn Seg1080Host, path: &str, spec: u16, b: u8) -> i16 {
    let mut si: u16 = 0;
    let mut di: i16 = 0;
    let mut dest = String::new(); // ss:bp-0x108
    while host.candidate_097f(path, spec, si, &mut dest) {
        // asm 0x0a91-0x0aa3: FUN_10a0_163e
        di = host.probe_10a0_163e(&dest, b);
        if di != -1 {
            break; // asm 0x0aaa: jmp 0x0ac8
        }
        si += 1; // asm 0x0aac
    }
    di // asm 0x0ac8: mov ax,di
}

/// fun_1080_0ad3 (Ghidra-unemitted; asm 0x0ad3-0x0b0f): 1018:004a
/// file-probe wrapper; returns 1 unless the probe returned -1.
pub fn fun_1080_0ad3(host: &mut dyn Seg1080Host, name: &str) -> bool {
    // asm 0x0ae5-0x0af9: push [bp+8]; push [bp+6]; push ss; lea ax,
    // [bp-0x8c]; push ax; push 0x4000; FUN_1018_004a
    let ax = host.file_probe_004a(name, 0x4000);
    // asm 0x0afc-0x0b07: cmp word [bp-4],-1; je 0 / mov ax,1
    ax != 0xffff
}

/// fun_1080_0c11 (Ghidra-unemitted; asm 0x0c11-0x0caa): resolve a name to
/// a rope id — build "name" + ".wmo" (DGROUP 0x1387/0xc7b) into the
/// ss:bp-0x22 cell (FUN_1000_156c strcpy + FUN_1000_14b6 strcat, asm
/// 0x0c38-0x0c59), then per spec index: 097f(path = dest = the same
/// ss:bp-0x22 cell, spec=0, forwarded words = (c, d)), and on success
/// 1118:01fd(c, d, 1, e, f); 0 ends the walk, anything else re-marks
/// *out = 0xffff and continues. Returns the iterations performed.
pub fn fun_1080_0c11(
    host: &mut dyn Seg1080Host,
    name: &str,
    c: u16,
    d: u16,
    e: u16,
    f: u16,
    out: &mut u16,
) -> u16 {
    // asm 0x0c27-0x0c36: *out = 0xffff; early exit when already resolved
    *out = 0xffff;
    let mut iters: u16 = 0;
    // asm 0x0c38-0x0c59: strcpy(ss:bp-0x22, name); strcat(ss:bp-0x22,
    // ds:0x1387 ".wmo")
    let mut buf = format!("{name}.wmo");
    let mut si: u16 = 0;
    loop {
        // asm 0x0c89-0x0c9e: 097f(path = dest = ss:bp-0x22, spec=0,
        // index=si, forwarded (w12,w14) = (c, d))
        let path = buf.clone();
        if !host.candidate_097f(&path, 0, si, &mut buf) {
            break; // asm 0x0ca0: je 0x0ca2 (fallthrough to end)
        }
        iters += 1;
        // asm 0x0c60-0x0c76: FUN_1118_01fd(c, d, 1, e, f)
        let di = host.rope_resolve_01fd(c, d, 1, e, f);
        if di == 0 {
            break; // asm 0x0c7a: jmp 0x0ca2
        }
        // asm 0x0c80-0x0c83: mov word es:[bx],0xffff
        *out = 0xffff;
        si += 1; // asm 0x0c88
    }
    iters
}

// ---------------------------------------------------------------------------
// Game-popup registry (mode word 0x61e0, 20×8B table at 0x61e6).
// ---------------------------------------------------------------------------

/// fun_1080_0cac (Ghidra-unemitted; asm 0x0cac-0x0d2d): register the
/// popup-mode cell (ds:0x61e0, asm 0x0cc0-0x0cc9) then walk spec indices
/// 1.. rendering the "Alternate Directory" prompt (10c0:0b96), piping each
/// through 10a8:004f + 1050:1dc7 and re-registering on classify hits.
///
/// ALIAS (wave-31): decomp `FUN_1080_0cac` == this body, EXACT modulo
/// DGROUP twin immediates — hh16_raw.c:16248 / unlock_raw.c:16064 define
/// the same-offset body; byte-compare HH16 vs UNLOCK asm 0x0cac-0x0d2d =
/// 2 two-byte runs (0x0cc2 HH16 `0x61e0` ↔ UN `0x58c8`, −0x918 band;
/// 0x0cde HH16 `0x138c` ↔ UN `0x0c80`, −0x70c band), zero other deltas.
pub fn fun_1080_0cac(host: &mut dyn Seg1080Host, st: &mut Seg1080State) {
    // asm 0x0cc0-0x0cc9: push ds; push 0x61e0; FUN_1080_07a6
    fun_1080_07a6(host, st, dgroup_hh16::POPUP_MODE, 0x0000 /* ds */);
    // asm 0x0ccc: mov si,1
    let mut si: u16 = 1;
    let mut buf = String::new(); // ss:bp-0x108
    loop {
        // asm 0x0ccf-0x0ce8: FUN_10c0_0b96(ds:0x138c, si, ss:bp-0x108,
        // 0x100); di = ax; 0 = keep going
        let di = host.spec_prompt_0b96("Alternate Directory", si, &mut buf, 0x100);
        if di != 0 {
            break; // asm 0x0cea-0x0cee
        }
        // asm 0x0cf0-0x0cfb: FUN_10a8_004f(ss:bp-0x108)
        host.note_10a8_004f(&buf);
        // asm 0x0cfe-0x0d13: FUN_1050_1dc7(ss:bp-0x108, ss:bp-8) -> al
        let mut cell = FarPtr::new(0, 0);
        let hit = host.classify_1dc7(&buf, &mut cell);
        if hit {
            // asm 0x0d15-0x0d1f: push ss; lea ax,[bp-8]; push ax;
            // FUN_1080_07a6
            fun_1080_07a6(host, st, cell.off, cell.seg);
        }
        si += 1; // asm 0x0d22
    }
}

/// FUN_1080_0d2e (asm 0x0d2e-0x0d51; decomp :16271): mode = 3, popup reset,
/// spec walk.
pub fn fun_1080_0d2e(host: &mut dyn Seg1080Host, st: &mut Seg1080State) {
    // asm 0x0d3f: mov word [0x61e0],3
    st.popup_mode = 3;
    // asm 0x0d45: lcall 10c0:097f
    host.popups_reset_10c0_097f();
    // asm 0x0d4a: call 0cac
    fun_1080_0cac(host, st);
}

/// fun_1080_0d52 (Ghidra-unemitted; asm 0x0d52-0x0d88): first free popup
/// slot (id == 0) or 0xffff.
pub fn fun_1080_0d52(st: &Seg1080State) -> u16 {
    // asm 0x0d63-0x0d82: dx in 0..0x14; [dx*8+0x61e6] | [dx*8+0x61e8]
    for i in 0..0x14usize {
        if st.popups[i].id == 0 {
            return i as u16;
        }
    }
    0xffff // asm 0x0d82: mov ax,0xffff
}

/// FUN_1080_0d89 (asm 0x0d89-0x0dac; decomp :16289): 1020:0c15 forwarder.
pub fn fun_1080_0d89(host: &mut dyn Seg1080Host, name: &str) {
    host.call_1020_0c15(name);
}

/// FUN_1080_0dac (asm 0x0dac-0x0de3; decomp :16304): 10c0:0582 renders the
/// popup name for id into the ss:bp-0xa cell, then 0d89 hands the cell to
/// 1020:0c15.
pub fn fun_1080_0dac(host: &mut dyn Seg1080Host, id: u32) {
    // asm 0x0dbe-0x0dd1: FUN_10c0_0582(ss:bp-0xa, dword [bp+6])
    let name = host.popup_name_0582(id);
    // asm 0x0dd1-0x0dda: push ss; push ax([bp-0xa]); call 0d89
    fun_1080_0d89(host, &name);
}

/// fun_1080_0de4 (Ghidra-unemitted; asm 0x0de4-0x0eae): create a game
/// popup — free slot (0d52), 1098:0c79 → 1128:0f01 → 10c0:02ec chain
/// seeded from the DGROUP default words, store {id, target} in the slot,
/// announce via 0dac. Returns the id dword (0 when no slot).
///
/// Nine params (22 bytes at the only caller, MAIN16 10d0:1b31-1b59
/// `add sp,0x16`): (a,b) = items far (rec+0x19), c = 0, (d,e) = help far
/// (MAIN16 DGROUP:0x1fb4, ""), target = the template far (10d0:0x1338 —
/// stored into the registry row, never pushed on), (g,h) = rec far,
/// style = dword 4 ([bp+0x18], pushed into the 02ec packet at 0x0e31).
pub fn fun_1080_0de4(
    host: &mut dyn Seg1080Host,
    st: &mut Seg1080State,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
    e: u16,
    target: u32,
    g: u16,
    h: u16,
    style: u32,
) -> u32 {
    // asm 0x0df6-0x0dfb: FUN_1080_0d52; [bp-6] dword = 0
    let slot = fun_1080_0d52(st);
    let mut id: u32 = 0;
    if (slot as i16) >= 0 {
        // asm 0x0e0b-0x0e1a: FUN_1098_0c79([0x62d2], [0x62d4])
        let p1 = host.popup_pre_1098_0c79(st.popup_defaults[2], st.popup_defaults[3]);
        // asm 0x0e1b-0x0e2c: FUN_1128_0f01([0x62ce], [0x62d0], ax)
        let p2 = host.popup_pre_1128_0f01(st.popup_defaults[0], st.popup_defaults[1], p1);
        // asm 0x0e2c-0x0e5b: FUN_10c0_02ec(17 words)
        let r = host.popup_create_02ec(
            a, b, c, d, e, slot, g, h,
            FarPtr::new(0x10c0, 0x0000), // PTR32 @0x0e39 + BASE @0x0e3c
            0,                           // `66 6a 00` dword 0
            style,                       // dword [bp+0x18] (asm 0x0e31)
            st.popup_word,
            p2,
            p1, // the 0x0e1b push — 17th packet word
        );
        // asm 0x0e5c-0x0e67: mov [bp-4],dx; mov [bp-6],ax; cmp dword,0
        if r != 0 {
            // asm 0x0e69-0x0e8d: popup[si].id = r; popup[si].target =
            // dword [bp+0x10]
            st.popups[slot as usize] = PopupSlot { id: r, target };
            // asm 0x0e8f-0x0e99: push [bp-4]; push [bp-6]; call 0dac
            fun_1080_0dac(host, r);
            id = r;
        } else {
            // asm 0x0e9e: mov si,0xffff (dead store — si not read after)
        }
    }
    // asm 0x0ea1-0x0ea4: mov dx,[bp-4]; mov ax,[bp-6]
    id
}

/// FUN_1080_0eaf (asm 0x0eaf-0x0f2c; decomp :16329): close the popup with
/// this id — validate via 10c0:053c, trace-and-bail on an invalid id,
/// else 0dac + 10c0:04d7 + clear the slot.
pub fn fun_1080_0eaf(host: &mut dyn Seg1080Host, st: &mut Seg1080State, id: u32) {
    // asm 0x0ec1-0x0ecf: FUN_10c0_053c -> si
    let si = host.popup_find_053c(id);
    // asm 0x0ed1-0x0ee7: jl / cmp si,0x14 jge / slot id == 0 → trace
    if si < 0 || si >= 0x14 || st.popups[si as usize].id == 0 {
        // asm 0x0f17-0x0f25: FUN_1050_19ba(ds:0x13a0, ds:0x13bf)
        host.trace_19ba("GetPopupId returned invalid id", "DisposeGamePopup");
        return;
    }
    // asm 0x0ee9-0x0ef3: push [bp+8]; push [bp+6]; call 0dac
    fun_1080_0dac(host, id);
    // asm 0x0ef6-0x0f01: FUN_10c0_04d7
    host.popup_dispose_04d7(id);
    // asm 0x0f04-0x0f0f: word [si*8+0x61e8] = 0; word [si*8+0x61e6] = 0
    st.popups[si as usize].id = 0;
}

/// FUN_1080_0f2d (asm 0x0f2d-0x0f70; decomp :16356): close every live
/// popup through 0eaf.
pub fn fun_1080_0f2d(host: &mut dyn Seg1080Host, st: &mut Seg1080State) {
    for i in 0..0x14usize {
        // asm 0x0f48-0x0f50: id != 0
        if st.popups[i].id != 0 {
            let id = st.popups[i].id;
            fun_1080_0eaf(host, st, id);
        }
    }
}

/// fun_1080_0f71 (Ghidra-unemitted; asm 0x0f71-0x0fb9): hide every live
/// popup through 10c0:06c3 with the byte argument.
pub fn fun_1080_0f71(host: &mut dyn Seg1080Host, st: &Seg1080State, b: u8) {
    for i in 0..0x14usize {
        if st.popups[i].id != 0 {
            host.popup_hide_06c3(b, st.popups[i].id);
        }
    }
}

/// FUN_1080_0fba (asm 0x0fba-0x0ffe; decomp :16377): drive 10c0:06eb over
/// every live popup.
pub fn fun_1080_0fba(host: &mut dyn Seg1080Host, st: &Seg1080State) {
    for i in 0..0x14usize {
        if st.popups[i].id != 0 {
            host.popup_06eb(st.popups[i].id);
        }
    }
}

/// FUN_1080_0fff (asm 0x0fff-0x106d; decomp :16398): 1090:0000 begin /
/// 10c0:05af per live popup / 1090:003a end.
pub fn fun_1080_0fff(host: &mut dyn Seg1080Host, st: &Seg1080State, a: u16, b: u16) {
    // asm 0x1012-0x1022: FUN_1090_0000(ss:bp-8, [bp+6], [bp+8])
    host.begin_1090_0000(a, b);
    for i in 0..0x14usize {
        if st.popups[i].id != 0 {
            // asm 0x1038-0x1050: FUN_10c0_05af([bp+0xc], [bp+0xa],
            // 0x61e8, 0x61e6) — callee (id, a, b)
            host.popup_show_05af(st.popups[i].id, a, b);
        }
    }
    // asm 0x1059-0x1063: FUN_1090_003a(ss:bp-8)
    host.end_1090_003a();
}

/// FUN_1080_106e (asm 0x106e-0x10de; decomp :16424): move the popup's
/// target to its id — 10c0:0560 gives the delta (dx:ax), 06fa applies it.
pub fn fun_1080_106e(host: &mut dyn Seg1080Host, st: &Seg1080State, slot: u16) {
    let i = slot as usize;
    // asm 0x1088-0x109f: id != 0 && target != 0
    if st.popups[i].id == 0 || st.popups[i].target == 0 {
        return;
    }
    // asm 0x10a6-0x10b7: FUN_10c0_0560(id) -> dx:ax
    let u = host.popup_move_0560(st.popups[i].id);
    // asm 0x10b8-0x10d7: FUN_1080_06fa — pushes 0x61e8, 0x61e6, 0x61ec,
    // 0x61ea, dx, ax → callee cb = target far, words = (id off, id seg,
    // u lo, u hi)
    let target = FarPtr::new((st.popups[i].target >> 16) as u16, st.popups[i].target as u16);
    fun_1080_06fa(
        host,
        target,
        st.popups[i].id as u16,
        (st.popups[i].id >> 16) as u16,
        u as u16,
        (u >> 16) as u16,
    );
}

// ---------------------------------------------------------------------------
// Rect-slot (scroll bar) registry — 8×7B table at DGROUP 0x6286.
// ---------------------------------------------------------------------------

/// fun_1080_10e0 (Ghidra-unemitted; asm 0x10e0-0x1116): first rect slot
/// with a null object ptr, or 0xffff.
pub fn fun_1080_10e0(st: &Seg1080State) -> u16 {
    for i in 0..8usize {
        // asm 0x10fa-0x1102: [bx*7+0x6286] | [bx*7+0x6288]
        if st.rects[i].ptr == FarPtr::new(0, 0) {
            return i as u16;
        }
    }
    0xffff // asm 0x1110
}

/// FUN_1080_1117 (asm 0x1117-0x112b; decomp :16449): no-op body (prologue
/// + 41cb only); the (slot, word) marker calls land in
/// [`Seg1080Host::marker_1117`].
pub fn fun_1080_1117(host: &mut dyn Seg1080Host, slot: u16, v: u16) {
    host.marker_1117(slot, v);
}

/// fun_1080_112c (Ghidra-unemitted; asm 0x112c-0x118a): the rect-slot
/// setter — store the object far ptr, flag_a, active; flag_c = 1; when
/// active != 0 fire the 1117 marker with 1.
pub fn fun_1080_112c(
    host: &mut dyn Seg1080Host,
    st: &mut Seg1080State,
    slot: u16,
    off: u16,
    seg: u16,
    flag_a: u8,
    active: u8,
) {
    let i = slot as usize;
    // asm 0x1146-0x1150: entry ptr = (dx=[bp+8] off, ax=[bp+0xa] seg)
    st.rects[i].ptr = FarPtr::new(seg, off);
    // asm 0x1159-0x115c: [bx+0x628a] = [bp+0xc]
    st.rects[i].flag_a = flag_a;
    // asm 0x1165-0x1168: [bx+0x628b] = [bp+0xe]
    st.rects[i].active = active;
    // asm 0x1171: mov byte [bx+0x628c],1
    st.rects[i].flag_c = 1;
    // asm 0x1176-0x1183: cmp byte [bp+0xe],0; je; push 1; push si; call 1117
    if active != 0 {
        fun_1080_1117(host, slot, 1);
    }
}

/// FUN_1080_118b (asm 0x118b-0x11cb; decomp :16463): clear the slot's
/// object ptr; fire the 1117 marker with 0xffff when the slot was active.
pub fn fun_1080_118b(host: &mut dyn Seg1080Host, st: &mut Seg1080State, slot: u16) {
    let i = slot as usize;
    // asm 0x11a5-0x11ab: [bx+0x6288] = 0; [bx+0x6286] = 0
    st.rects[i].ptr = FarPtr::new(0, 0);
    // asm 0x11b6: cmp byte [bx+0x628b],0
    if st.rects[i].active != 0 {
        // asm 0x11bd: push -1; push si; call 1117
        fun_1080_1117(host, slot, 0xffff);
    }
}

/// fun_1080_11cc (Ghidra-unemitted; asm 0x11cc-0x11eb): 10d8:08fc
/// forwarder.
pub fn fun_1080_11cc(host: &mut dyn Seg1080Host, a: u16) {
    host.call_10d8_08fc(a);
}

/// fun_1080_1210 (Ghidra-unemitted; asm 0x1210-0x12c2): create a native
/// scroll bar — register the object system (1138:0000 with the 0x10e0
/// free-slot scan and the 0x11fa throw context), claim a rect slot, alloc
/// 0x2a bytes, run the 10d8:0925 ctor, debit the DGROUP:0x10 accumulator
/// by 2, and bind the object into the slot (inactive). Returns the slot,
/// or 0xffff on any failure.
pub fn fun_1080_1210(
    host: &mut dyn Seg1080Host,
    st: &mut Seg1080State,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
    e: u16,
) -> u16 {
    // asm 0x1223-0x122d: mov ax,0xffff→0x10e0; mov bx,0xffff→0x11fa;
    // FUN_1138_0000
    host.objects_1138_0000(0x10e0, 0x11fa);
    // asm 0x122e-0x1232: call 0x10e0 (near)
    let slot = fun_1080_10e0(st);
    if (slot as i16) < 0 {
        return slot; // asm 0x1236: jl 0x12b1 (ax = si)
    }
    // asm 0x1238-0x1248: push 0x2a; FUN_1000_415e -> dx:ax
    let obj = host.alloc_415e(0x2a);
    if obj != FarPtr::new(0, 0) {
        // asm 0x124c-0x1276: FUN_10d8_0925(obj, [0x62ce], [0x62d0], si,
        // w6, w8, wa, wc, we, 0)
        host.ctor_10d8_0925(
            obj,
            st.popup_defaults[0],
            st.popup_defaults[1],
            slot,
            a, b, c, d, e,
            0,
        );
        // asm 0x1279: sub dword ss:[0x10],2
        st.accum = st.accum.wrapping_sub(2);
    }
    // asm 0x1287-0x12ac: [bp-0x26/28] = obj; if 0 → si = 0xffff; else
    // 112c(slot, obj, 0, 0)
    if obj == FarPtr::new(0, 0) {
        return 0xffff; // asm 0x12ae: mov si,0xffff
    }
    fun_1080_112c(host, st, slot, obj.off, obj.seg, 0, 0);
    slot // asm 0x12b1: mov ax,si
}

/// fun_1080_12e7 (Ghidra-unemitted; asm 0x12e7-0x13c9): create a custom
/// scroll bar — same skeleton with alloc 0x56, the 1050:0000 ctor,
/// accumulator −2, and the vt+0x64(6 words) + vt+0x68 init calls before
/// binding the slot active (flag_a=1, active=1).
pub fn fun_1080_12e7(
    host: &mut dyn Seg1080Host,
    st: &mut Seg1080State,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
    e: u16,
    f: u16,
    g: u16,
    h: u16,
) -> u16 {
    // asm 0x12fa-0x1309: 1138:0000(0x10e0, 0x12d1); call 0x10e0
    host.objects_1138_0000(0x10e0, 0x12d1);
    let slot = fun_1080_10e0(st);
    if (slot as i16) < 0 {
        return slot; // asm 0x130d: jl 0x13b8
    }
    // asm 0x1311-0x1323: push 0x56; FUN_1000_415e
    let obj = host.alloc_415e(0x56);
    if obj != FarPtr::new(0, 0) {
        // asm 0x132a-0x1348: FUN_1050_0000(obj, si, w6, w8, wa, wc, we)
        host.ctor_1050_0000(obj, slot, a, b, c, d, e);
        // asm 0x1348: sub dword ss:[0x10],2
        st.accum = st.accum.wrapping_sub(2);
        // asm 0x1369-0x138b: vt+0x64(obj, [bp+0x10], [bp+0x12], [bp+0x14],
        // [bp+0x16], [bp+0x18], [bp+0x1a])
        host.vt_0064_6w(obj, e, f, g, h, 0, 0);
        // asm 0x138e-0x139e: vt+0x68(obj)
        host.vt_0068(obj);
    }
    if obj == FarPtr::new(0, 0) {
        return 0xffff; // asm 0x13b5: mov si,0xffff
    }
    // asm 0x13a1-0x13b0: push 1; push 1; [obj]; si; call 112c
    fun_1080_112c(host, st, slot, obj.off, obj.seg, 1, 1);
    slot // asm 0x13b8: mov ax,si
}

/// fun_1080_13ee (Ghidra-unemitted; asm 0x13ee-0x1500): create a generic
/// scroll bar — alloc 0x6e, the 1050:0cf8 ctor, accumulator −3, the
/// vt+0x64(6 words) init, four vt+0x78 calls with stride-6 offsets
/// ([bp+0x1c] + 6*i over a far table at [bp+0x1e]), vt+0x68, then bind
/// active.
pub fn fun_1080_13ee(
    host: &mut dyn Seg1080Host,
    st: &mut Seg1080State,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
    e: u16,
    f: u16,
    g: u16,
    h: u16,
    table: FarPtr,
) -> u16 {
    // asm 0x1402-0x140e: 1138:0000(0x10e0, 0x13d8); call 0x10e0
    host.objects_1138_0000(0x10e0, 0x13d8);
    let slot = fun_1080_10e0(st);
    if (slot as i16) < 0 {
        return slot; // asm 0x1415: jl 0x14ee
    }
    // asm 0x1419-0x1426: push 0x6e; FUN_1000_415e
    let obj = host.alloc_415e(0x6e);
    if obj != FarPtr::new(0, 0) {
        // asm 0x1432-0x1450: FUN_1050_0cf8(obj, di, w6, w8, wa, wc, we)
        host.ctor_1050_0cf8(obj, slot, a, b, c, d, e);
        // asm 0x1450: sub dword ss:[0x10],3
        st.accum = st.accum.wrapping_sub(3);
        // asm 0x1471-0x1493: vt+0x64(obj, [bp+0x10..0x1a])
        host.vt_0064_6w(obj, e, f, g, h, 0, 0);
        // asm 0x1496-0x14bb: si2 in 0..4: vt+0x78(obj, si2,
        // [bp+0x1c] + 6*si2, [bp+0x1e])
        for i in 0..4u16 {
            host.vt_0078(obj, i, table.off + 6 * i, table.seg);
        }
        // asm 0x14c2-0x14d2: vt+0x68(obj)
        host.vt_0068(obj);
    }
    if obj == FarPtr::new(0, 0) {
        return 0xffff; // asm 0x14eb: mov di,0xffff
    }
    // asm 0x14d5-0x14e4: push 1; push 1; [obj]; di; call 112c
    fun_1080_112c(host, st, slot, obj.off, obj.seg, 1, 1);
    slot // asm 0x14ee: mov ax,di
}

/// FUN_1080_1525 (asm 0x1525-0x15c8; decomp :16483): blit-out and free
/// slot — 1138:0000(0x10e0, 0x150f), guard slot, size via 1138:030b,
/// credit the accumulator, vt[0](obj, 3) raise, clear the slot.
pub fn fun_1080_1525(host: &mut dyn Seg1080Host, st: &mut Seg1080State, slot: u16) {
    // asm 0x153b-0x1546: FUN_1138_0000(0x10e0, 0x150f)
    host.objects_1138_0000(0x10e0, 0x150f);
    // asm 0x1546-0x155c: or si,si; cmp si,8; entry ptr == 0 → done
    if (slot as i16) < 0 || slot >= 8 {
        return;
    }
    let ptr = st.rects[slot as usize].ptr;
    if ptr == FarPtr::new(0, 0) {
        return;
    }
    // asm 0x1563-0x1576: dw = entry ptr; cmp 0
    // asm 0x1578-0x158e: FUN_1138_030b(seg, off, 0); add dword [0x10],zx
    let n = host.size_1138_030b(ptr, 0);
    st.accum = st.accum.wrapping_add(n as u32);
    // asm 0x1597-0x15a8: vt[0](obj, 3)
    host.vt_0000_raise(ptr);
    // asm 0x15b2-0x15b7: push si; call 118b
    fun_1080_118b(host, st, slot);
}

/// FUN_1080_15c9 (asm 0x15c9-0x15f1; decomp :16515): 1525 over all 8
/// slots.
pub fn fun_1080_15c9(host: &mut dyn Seg1080Host, st: &mut Seg1080State) {
    for i in 0..8u16 {
        fun_1080_1525(host, st, i);
    }
}

/// FUN_1080_15f2 (asm 0x15f2-0x161b; decomp :16533): 1876 over all 8
/// slots (far call via fixup @0x160a even though same-segment).
pub fn fun_1080_15f2(host: &mut dyn Seg1080Host, st: &mut Seg1080State) {
    for i in 0..8u16 {
        fun_1080_1876(host, st, i);
    }
}

/// fun_1080_161c (Ghidra-unemitted; asm 0x161c-0x1673): vt+0x04(obj, w8,
/// wa) for a live slot.
pub fn fun_1080_161c(host: &mut dyn Seg1080Host, st: &Seg1080State, slot: u16, a: u16, b: u16) {
    if (slot as i16) < 0 || slot >= 8 {
        return; // asm 0x1631-0x1638
    }
    let ptr = st.rects[slot as usize].ptr;
    if ptr == FarPtr::new(0, 0) {
        return; // asm 0x1647
    }
    host.vt_0004(ptr, a, b);
}

/// fun_1080_1674 (Ghidra-unemitted; asm 0x1674-0x16ad): vt+0x08(obj), no
/// guard.
pub fn fun_1080_1674(host: &mut dyn Seg1080Host, st: &Seg1080State, slot: u16) {
    let ptr = st.rects[slot as usize].ptr;
    host.vt_0008(ptr);
}

/// fun_1080_16ae (Ghidra-unemitted; asm 0x16ae-0x1707; decomp :16551 has
/// the same body): show — vt+0x5c, set active, fire the 1117 marker(1).
///
/// ALIAS (wave-31): decomp `FUN_1080_16ae` == this body, EXACT modulo
/// DGROUP twin immediates — hh16_raw.c:16551 / unlock_raw.c:16367 define
/// the same-offset body; byte-compare HH16 vs UNLOCK asm 0x16ae-0x1707 =
/// 5 two-byte runs (0x16ca/0x16f6 `0x5973`↔`0x628b`, 0x16d6 `0x5970`↔
/// `0x6288`, 0x16da/0x16e3 `0x596e`↔`0x6286` — all +0x918), zero other
/// deltas.
pub fn fun_1080_16ae(host: &mut dyn Seg1080Host, st: &mut Seg1080State, slot: u16) {
    let i = slot as usize;
    // asm 0x16c8: cmp byte [bx+0x628b],0; jne done
    if st.rects[i].active != 0 {
        return;
    }
    // asm 0x16d4-0x16e8: vt+0x5c(obj)
    host.vt_005c(st.rects[i].ptr);
    // asm 0x16f4: mov byte [bx+0x628b],1
    st.rects[i].active = 1;
    // asm 0x16f9-0x1700: push 1; push si; call 1117
    fun_1080_1117(host, slot, 1);
}

/// fun_1080_1708 (Ghidra-unemitted; asm 0x1708-0x1761; decomp :16573 has
/// the same body): hide — vt+0x60, clear active, marker(0xffff).
///
/// ALIAS (wave-31): decomp `FUN_1080_1708` == this body, EXACT modulo
/// DGROUP twin immediates — hh16_raw.c:16573 / unlock_raw.c:16389 define
/// the same-offset body; byte-compare HH16 vs UNLOCK asm 0x1708-0x1761 =
/// 5 two-byte runs (same +0x918 rect-cell cluster as 16ae), zero other
/// deltas.
pub fn fun_1080_1708(host: &mut dyn Seg1080Host, st: &mut Seg1080State, slot: u16) {
    let i = slot as usize;
    if st.rects[i].active == 0 {
        return; // asm 0x1722-0x1727: cmp byte [bx+0x628b],0; je done
    }
    host.vt_0060(st.rects[i].ptr);
    st.rects[i].active = 0;
    // asm 0x1753: push -1; push si; call 1117
    fun_1080_1117(host, slot, 0xffff);
}

/// fun_1080_1762 (Ghidra-unemitted; asm 0x1762-0x17ba): touch-on — set
/// flag_c=1, gate on flag_a / the 10a0:02a4 capability probe, then show.
pub fn fun_1080_1762(host: &mut dyn Seg1080Host, st: &mut Seg1080State, slot: u16) {
    if (slot as i16) < 0 || slot >= 8 {
        return; // asm 0x1777-0x177e
    }
    let i = slot as usize;
    if st.rects[i].ptr == FarPtr::new(0, 0) {
        return; // asm 0x178d
    }
    // asm 0x1794: mov byte [bx+0x628c],1
    st.rects[i].flag_c = 1;
    // asm 0x179e-0x17ac: cmp flag_a; jne show; FUN_10a0_02a4; or al,al;
    // je done
    if st.rects[i].flag_a != 0 || host.touch_probe_02a4() {
        // asm 0x17ae-0x17b3: push si; call 16ae
        fun_1080_16ae(host, st, slot);
    }
}

/// fun_1080_17bb (Ghidra-unemitted; asm 0x17bb-0x1813): touch-off —
/// flag_c=0, same gate, then hide.
pub fn fun_1080_17bb(host: &mut dyn Seg1080Host, st: &mut Seg1080State, slot: u16) {
    if (slot as i16) < 0 || slot >= 8 {
        return; // asm 0x17d0-0x17d7
    }
    let i = slot as usize;
    if st.rects[i].ptr == FarPtr::new(0, 0) {
        return; // asm 0x17e6
    }
    // asm 0x17ed: mov byte [bx+0x628c],0
    st.rects[i].flag_c = 0;
    if st.rects[i].flag_a != 0 || host.touch_probe_02a4() {
        // asm 0x1807-0x180c: push si; call 1708
        fun_1080_1708(host, st, slot);
    }
}

/// fun_1080_1814 (Ghidra-unemitted; asm 0x1814-0x1875; decomp's FUN_1080_
/// span covers it folded into 1876's listing): vt+0x64(obj, byte) for a
/// live, unflagged slot.
pub fn fun_1080_1814(host: &mut dyn Seg1080Host, st: &Seg1080State, slot: u16, b: u8) {
    if (slot as i16) < 0 || slot >= 8 {
        return; // asm 0x1829-0x1830
    }
    let i = slot as usize;
    if st.rects[i].ptr == FarPtr::new(0, 0) || st.rects[i].flag_a != 0 {
        return; // asm 0x183f-0x184b
    }
    host.vt_0064_byte(st.rects[i].ptr, b);
}

/// FUN_1080_1876 (asm 0x1876-0x18ce; decomp :16595): route by flag_c —
/// 1 → show (16ae), 0 → hide (1708); only for live, unflagged slots.
pub fn fun_1080_1876(host: &mut dyn Seg1080Host, st: &mut Seg1080State, slot: u16) {
    if (slot as i16) < 0 || slot >= 8 {
        return; // asm 0x188b-0x1892
    }
    let i = slot as usize;
    if st.rects[i].ptr == FarPtr::new(0, 0) || st.rects[i].flag_a != 0 {
        return; // asm 0x18a1-0x18ad
    }
    // asm 0x18b4-0x18c7: cmp byte [bx+0x628c],0; je hide
    if st.rects[i].flag_c != 0 {
        fun_1080_16ae(host, st, slot);
    } else {
        fun_1080_1708(host, st, slot);
    }
}

/// fun_1080_18cf (Ghidra-unemitted; asm 0x18cf-0x1927): vt+0x0c(obj, word,
/// dword).
pub fn fun_1080_18cf(host: &mut dyn Seg1080Host, st: &Seg1080State, slot: u16, a: u16, b: u32) {
    if (slot as i16) < 0 || slot >= 8 {
        return; // asm 0x18e4-0x18eb
    }
    let ptr = st.rects[slot as usize].ptr;
    if ptr == FarPtr::new(0, 0) {
        return; // asm 0x18fa
    }
    host.vt_000c(ptr, a, b);
}

/// fun_1080_1928 (Ghidra-unemitted; asm 0x1928-0x1985): vt+0x10(obj,
/// word) -> dx:ax; the guarded-out path returns 0 (asm 0x197d-0x197f
/// `xor dx,dx; xor ax,ax`).
pub fn fun_1080_1928(host: &mut dyn Seg1080Host, st: &Seg1080State, slot: u16, a: u16) -> u32 {
    if (slot as i16) < 0 || slot >= 8 {
        return 0;
    }
    let ptr = st.rects[slot as usize].ptr;
    if ptr == FarPtr::new(0, 0) {
        return 0;
    }
    host.vt_0010(ptr, a)
}

/// fun_1080_1986 (Ghidra-unemitted; asm 0x1986-0x19df): vt+0x28(obj,
/// dword, dword).
pub fn fun_1080_1986(host: &mut dyn Seg1080Host, st: &Seg1080State, slot: u16, a: u32, b: u32) {
    if (slot as i16) < 0 || slot >= 8 {
        return; // asm 0x199b-0x19a2
    }
    let ptr = st.rects[slot as usize].ptr;
    if ptr == FarPtr::new(0, 0) {
        return; // asm 0x19b1
    }
    host.vt_0028(ptr, a, b);
}

/// fun_1080_19e0 (Ghidra-unemitted; asm 0x19e0-0x1a50): vt+0x2c(obj, four
/// words) for a live slot; the guarded-out path zeroes both dword
/// out-params instead (asm 0x1a3b-0x1a48).
pub fn fun_1080_19e0(
    host: &mut dyn Seg1080Host,
    st: &Seg1080State,
    slot: u16,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
    out1: &mut FarPtr,
    out2: &mut FarPtr,
) {
    if (slot as i16) >= 0 && slot < 8 && st.rects[slot as usize].ptr != FarPtr::new(0, 0) {
        host.vt_002c(st.rects[slot as usize].ptr, a, b, c, d);
    } else {
        // asm 0x1a3b-0x1a48: les bx,[bp+0xc]; dword es:[bx] = 0;
        // les bx,[bp+8]; dword es:[bx] = 0
        *out1 = FarPtr::new(0, 0);
        *out2 = FarPtr::new(0, 0);
    }
}

/// fun_1080_1a51 (Ghidra-unemitted; asm 0x1a51-0x1aa6): vt+0x38(obj,
/// dword).
pub fn fun_1080_1a51(host: &mut dyn Seg1080Host, st: &Seg1080State, slot: u16, a: u32) {
    if (slot as i16) < 0 || slot >= 8 {
        return; // asm 0x1a66-0x1a6d
    }
    let ptr = st.rects[slot as usize].ptr;
    if ptr == FarPtr::new(0, 0) {
        return; // asm 0x1a7c
    }
    host.vt_0038(ptr, a);
}

/// fun_1080_1aa7 (Ghidra-unemitted; asm 0x1aa7-0x1b01): vt+0x40(obj) ->
/// dx:ax; guarded-out path returns 0 (asm 0x1af9-0x1afb).
pub fn fun_1080_1aa7(host: &mut dyn Seg1080Host, st: &Seg1080State, slot: u16) -> u32 {
    if (slot as i16) < 0 || slot >= 8 {
        return 0;
    }
    let ptr = st.rects[slot as usize].ptr;
    if ptr == FarPtr::new(0, 0) {
        return 0;
    }
    host.vt_0040(ptr)
}

/// fun_1080_1b02 (Ghidra-unemitted; asm 0x1b02-0x1b61): vt+0x1c(obj,
/// dword, word, word, dword).
pub fn fun_1080_1b02(
    host: &mut dyn Seg1080Host,
    st: &Seg1080State,
    slot: u16,
    a: u32,
    b: u16,
    c: u16,
    d: u32,
) {
    if (slot as i16) < 0 || slot >= 8 {
        return; // asm 0x1b17-0x1b1e
    }
    let ptr = st.rects[slot as usize].ptr;
    if ptr == FarPtr::new(0, 0) {
        return; // asm 0x1b2d
    }
    host.vt_001c(ptr, a, b, c, d);
}

/// FUN_1080_1b62 (asm 0x1b62-0x1bbd; decomp :16620): vt+0x20(obj, dword,
/// word, word).
pub fn fun_1080_1b62(
    host: &mut dyn Seg1080Host,
    st: &Seg1080State,
    slot: u16,
    a: u32,
    b: u16,
    c: u16,
) {
    if (slot as i16) < 0 || slot >= 8 {
        return; // asm 0x1b77-0x1b7e
    }
    let ptr = st.rects[slot as usize].ptr;
    if ptr == FarPtr::new(0, 0) {
        return; // asm 0x1b8d
    }
    host.vt_0020(ptr, a, b, c);
}

/// fun_1080_1bbe (Ghidra-unemitted; asm 0x1bbe-0x1c30): scan all live,
/// flagged slots with vt+0x74(obj, word, word, dword); first true wins.
pub fn fun_1080_1bbe(
    host: &mut dyn Seg1080Host,
    st: &Seg1080State,
    a: u16,
    b: u16,
    c: u32,
) -> bool {
    for i in 0..8usize {
        // asm 0x1bd9-0x1bed: ptr != 0 && flag_a != 0
        if st.rects[i].ptr != FarPtr::new(0, 0) && st.rects[i].flag_a != 0 {
            // asm 0x1bef-0x1c19: vt+0x74(obj, w6, w8, dwa); or al,al
            if host.vt_0074(st.rects[i].ptr, a, b, c) {
                return true; // asm 0x1c1d: mov al,1; ret
            }
        }
    }
    false // asm 0x1c2a: mov al,0
}

/// fun_1080_1c31 (Ghidra-unemitted; asm 0x1c31-0x1c5d): 1814(byte) over
/// all 8 slots.
pub fn fun_1080_1c31(host: &mut dyn Seg1080Host, st: &Seg1080State, b: u8) {
    for i in 0..8u16 {
        fun_1080_1814(host, st, i, b);
    }
}

/// fun_1080_1c5e (Ghidra-unemitted; asm 0x1c5e-0x1c76): returns 0
/// (asm 0x1c6f-0x1c71 `xor dx,dx; xor ax,ax`).
pub fn fun_1080_1c5e() -> u32 {
    0
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Recording host: every seam call lands in `events` in order;
    /// per-call scripts drive the loop bodies (hand-computed fixtures from
    /// the asm shapes above).
    #[derive(Default)]
    struct Mock {
        events: Vec<Ev>,
        // api struct slots: slot -> (present, result word pair / byte)
        api_slots: std::collections::BTreeMap<u16, bool>,
        api_0014_ret: u32,
        obj_slots: std::collections::BTreeMap<(u32, u16), bool>,
        api_ptr_present: bool,
        alloc_results: std::collections::VecDeque<FarPtr>,
        c4: std::collections::VecDeque<Option<u16>>, // 08c4 probe words
        c4_fail: bool,
        f97: std::collections::VecDeque<(bool, String)>, // 097f (al, dest)
        probe_1609: std::collections::VecDeque<i16>,
        probe_163e: std::collections::VecDeque<i16>,
        file_probe: u16,
        f01fd: std::collections::VecDeque<u16>,
        prompt: std::collections::VecDeque<u16>,
        classify: std::collections::VecDeque<(bool, FarPtr)>,
        name_0582: String,
        find_053c: std::collections::VecDeque<i16>,
        create_02ec: u32,
        size_030b: u16,
        touch: bool,
        busy: bool,
        vt74: std::collections::VecDeque<bool>,
        slot_nonzero_0c: bool,
    }

    #[derive(Debug, PartialEq, Eq)]
    enum Ev {
        Api000c(FarPtr),
        Api0010(FarPtr),
        Api0014(u32),
        ApiSlot { slot: u32, args: String },
        Api0050(u32),
        ApiProbe { slot: u16 },
        ApiPtrProbe,
        Callback(&'static str, String),
        Alloc(u16, FarPtr),
        Probe4831(FarPtr, u16),
        Fill480f(DgroupRef, u32, u16),
        Busy1d9c(DgroupRef),
        Trace(String, String),
        Classify(String, FarPtr),
        Pump,
        Probe1609(String, u8),
        Probe163e(String, u8),
        Touch02a4,
        Rope01fd(u16, u16, u16, u16, u16),
        FileProbe(String, u16),
        Note004f(String),
        C4(String, u16, u16, Option<String>, u16, u16),
        F97(String, u16, u16),
        Prompt(String, u16, u16),
        C15(String),
        Name0582(u32),
        Find053c(u32),
        Dispose04d7(u32),
        Hide06c3(u8, u32),
        P06eb(u32),
        Show05af(u32, u16, u16),
        Move0560(u32),
        PreC79(u16, u16),
        PreF01(u16, u16, u16),
        Create02ec(String),
        Begin1090(u16, u16),
        End1090,
        ObjProbe(FarPtr, u16),
        FarProbe(FarPtr),
        Vt(&'static str, String),
        Marker1117(u16, u16),
        Call08fc(u16),
        Objects1138(u16, u16),
    }

    impl Mock {
        fn s(p: FarPtr) -> String {
            format!("{:04x}:{:04x}", p.seg, p.off)
        }
    }

    impl Seg1080Host for Mock {
        fn api_slot_nonzero(&mut self, _api: FarPtr, slot: u16) -> bool {
            self.events.push(Ev::ApiProbe { slot });
            self.api_slots.get(&slot).copied().unwrap_or(false)
        }
        fn obj_slot_nonzero(&mut self, obj: FarPtr, off: u16) -> bool {
            self.events.push(Ev::ObjProbe(obj, off));
            self.obj_slots
                .get(&(obj.off as u32, off))
                .copied()
                .unwrap_or(self.slot_nonzero_0c)
        }
        fn far_nonzero(&mut self, p: FarPtr) -> bool {
            self.events.push(Ev::FarProbe(p));
            p != FarPtr::new(0, 0)
        }
        fn api_ptr_nonzero(&mut self) -> bool {
            self.events.push(Ev::ApiPtrProbe);
            self.api_ptr_present
        }
        fn alloc_415e(&mut self, size: u16) -> FarPtr {
            let r = self.alloc_results.pop_front().unwrap_or(FarPtr::new(0, 0));
            self.events.push(Ev::Alloc(size, r));
            r
        }
        fn probe_block_4831(&mut self, buf: FarPtr, len: u16) {
            self.events.push(Ev::Probe4831(buf, len));
        }
        fn fill_entry_480f(&mut self, dst: DgroupRef, value: u32, len: u16) {
            self.events.push(Ev::Fill480f(dst, value, len));
        }
        fn slot_busy_1d9c(&mut self, entry: DgroupRef) -> bool {
            self.events.push(Ev::Busy1d9c(entry));
            self.busy
        }
        fn trace_19ba(&mut self, fmt: &str, arg: &str) {
            self.events.push(Ev::Trace(fmt.into(), arg.into()));
        }
        fn classify_1dc7(&mut self, src: &str, out: &mut FarPtr) -> bool {
            let (hit, cell) = self.classify.pop_front().unwrap_or((false, FarPtr::new(0, 0)));
            *out = cell;
            self.events.push(Ev::Classify(src.into(), cell));
            hit
        }
        fn pump_cc1(&mut self) {
            self.events.push(Ev::Pump);
        }
        fn probe_10a0_1609(&mut self, name: &str, b: u8) -> i16 {
            self.events.push(Ev::Probe1609(name.into(), b));
            self.probe_1609.pop_front().unwrap_or(-1)
        }
        fn probe_10a0_163e(&mut self, name: &str, b: u8) -> i16 {
            self.events.push(Ev::Probe163e(name.into(), b));
            self.probe_163e.pop_front().unwrap_or(-1)
        }
        fn touch_probe_02a4(&mut self) -> bool {
            self.events.push(Ev::Touch02a4);
            self.touch
        }
        fn rope_resolve_01fd(&mut self, a: u16, b: u16, c: u16, d: u16, e: u16) -> u16 {
            self.events.push(Ev::Rope01fd(a, b, c, d, e));
            self.f01fd.pop_front().unwrap_or(0)
        }
        fn file_probe_004a(&mut self, name: &str, mode: u16) -> u16 {
            self.events.push(Ev::FileProbe(name.into(), mode));
            self.file_probe
        }
        fn note_10a8_004f(&mut self, buf: &str) {
            self.events.push(Ev::Note004f(buf.into()));
        }
        fn candidate_08c4(
            &mut self,
            path: &str,
            spec: u16,
            index: u16,
            token: Option<&str>,
            w12: u16,
            w14: u16,
        ) -> Option<u16> {
            self.events.push(Ev::C4(
                path.into(),
                spec,
                index,
                token.map(String::from),
                w12,
                w14,
            ));
            if self.c4_fail {
                return None;
            }
            self.c4.pop_front().flatten()
        }
        fn candidate_097f(&mut self, path: &str, spec: u16, index: u16, dest: &mut String) -> bool {
            self.events.push(Ev::F97(path.into(), spec, index));
            let (ok, d) = self.f97.pop_front().unwrap_or((false, String::new()));
            *dest = d;
            ok
        }
        fn api_000c(&mut self, obj: FarPtr) -> u8 {
            self.events.push(Ev::Api000c(obj));
            7
        }
        fn api_0010(&mut self, obj: FarPtr) {
            self.events.push(Ev::Api0010(obj));
        }
        fn api_0014(&mut self, a: u32) -> u32 {
            self.events.push(Ev::Api0014(a));
            self.api_0014_ret
        }
        fn api_0018(&mut self, a: u16, b: u16, c: u32) {
            self.events.push(Ev::ApiSlot { slot: 0x18, args: format!("{a},{b},{c}") });
        }
        fn api_001c(&mut self) {
            self.events.push(Ev::ApiSlot { slot: 0x1c, args: String::new() });
        }
        fn api_0020(&mut self) {
            self.events.push(Ev::ApiSlot { slot: 0x20, args: String::new() });
        }
        fn api_0024(&mut self, obj: FarPtr) {
            self.events.push(Ev::ApiSlot { slot: 0x24, args: Mock::s(obj) });
        }
        fn api_0028(&mut self, obj: FarPtr) {
            self.events.push(Ev::ApiSlot { slot: 0x28, args: Mock::s(obj) });
        }
        fn api_002c(&mut self) -> u8 {
            self.events.push(Ev::ApiSlot { slot: 0x2c, args: String::new() });
            9
        }
        fn api_0030(&mut self) -> u8 {
            self.events.push(Ev::ApiSlot { slot: 0x30, args: String::new() });
            8
        }
        fn api_0034(&mut self, a: u16, b: u16, c: u16, d: u16) -> u8 {
            self.events.push(Ev::ApiSlot { slot: 0x34, args: format!("{a},{b},{c},{d}") });
            1
        }
        fn api_0038(&mut self, a: u16, b: u16, c: u16, d: u16) -> u8 {
            self.events.push(Ev::ApiSlot { slot: 0x38, args: format!("{a},{b},{c},{d}") });
            2
        }
        fn api_003c(&mut self, a: u16, b: u16) {
            self.events.push(Ev::ApiSlot { slot: 0x3c, args: format!("{a},{b}") });
        }
        fn api_0040(&mut self, a: u32, b: u16, c: u16, d: u16, e: u16, f: u16) {
            self.events.push(Ev::ApiSlot { slot: 0x40, args: format!("{a},{b},{c},{d},{e},{f}") });
        }
        fn api_0044(&mut self, a: u16, b: u16, c: u32) -> u16 {
            self.events.push(Ev::ApiSlot { slot: 0x44, args: format!("{a},{b},{c}") });
            0x1234
        }
        fn api_0048(&mut self, a: u16, b: u16, c: u16, d: u16) -> u16 {
            self.events.push(Ev::ApiSlot { slot: 0x48, args: format!("{a},{b},{c},{d}") });
            0xbeef
        }
        fn api_004c(&mut self, a: u16, b: u16, c: u8) -> u8 {
            self.events.push(Ev::ApiSlot { slot: 0x4c, args: format!("{a},{b},{c}") });
            3
        }
        fn api_0050(&mut self, a: u32) {
            self.events.push(Ev::Api0050(a));
        }
        fn api_0054(&mut self, a: u16, b: u16) -> u8 {
            self.events.push(Ev::ApiSlot { slot: 0x54, args: format!("{a},{b}") });
            1
        }
        fn api_0058(&mut self, a: u32) -> u8 {
            self.events.push(Ev::ApiSlot { slot: 0x58, args: format!("{a}") });
            1
        }
        fn api_005c(&mut self, a: u16) {
            self.events.push(Ev::ApiSlot { slot: 0x5c, args: format!("{a}") });
        }
        fn api_0060(&mut self, a: u32, b: u16) {
            self.events.push(Ev::ApiSlot { slot: 0x60, args: format!("{a},{b}") });
        }
        fn api_0064(&mut self) {
            self.events.push(Ev::ApiSlot { slot: 0x64, args: String::new() });
        }
        fn api_0068(&mut self, a: u16, b: u32) {
            self.events.push(Ev::ApiSlot { slot: 0x68, args: format!("{a},{b}") });
        }
        fn api_006c(&mut self, a: u32) {
            self.events.push(Ev::ApiSlot { slot: 0x6c, args: format!("{a}") });
        }
        fn api_0070(&mut self, a: u16, b: u16) -> u16 {
            self.events.push(Ev::ApiSlot { slot: 0x70, args: format!("{a},{b}") });
            0x77
        }
        fn api_0074(&mut self, a: u16, b: u16, c: u16, d: u16) {
            self.events.push(Ev::ApiSlot { slot: 0x74, args: format!("{a},{b},{c},{d}") });
        }
        fn api_0078(&mut self, a: u16, b: u16) {
            self.events.push(Ev::ApiSlot { slot: 0x78, args: format!("{a},{b}") });
        }
        fn callback_w(&mut self, cb: FarPtr, a: u16) {
            self.events.push(Ev::Callback("w", format!("{} {a}", Mock::s(cb))));
        }
        fn callback_0(&mut self, cb: FarPtr) {
            self.events.push(Ev::Callback("0", Mock::s(cb)));
        }
        fn callback_22(&mut self, cb: FarPtr, a: u16, b: u32, c: u32, d: u32, e: u32, f: u16, g: u16) {
            self.events.push(Ev::Callback("22", format!("{} {a} {b} {c} {d} {e} {f} {g}", Mock::s(cb))));
        }
        fn callback_blocks(&mut self, cb: FarPtr, a: u32, blk1: FarPtr, blk2: FarPtr, g: u16) {
            self.events.push(Ev::Callback("blk", format!("{} {a} {} {} {g}", Mock::s(cb), Mock::s(blk1), Mock::s(blk2))));
        }
        fn callback_4w(&mut self, cb: FarPtr, a: u16, b: u16, c: u16, d: u16) {
            self.events.push(Ev::Callback("4w", format!("{} {a} {b} {c} {d}", Mock::s(cb))));
        }
        fn callback_4w_byte(&mut self, cb: FarPtr, a: u16, b: u16, c: u16, d: u16) -> u8 {
            self.events.push(Ev::Callback("4wb", format!("{} {a} {b} {c} {d}", Mock::s(cb))));
            2 // word result 0x102; the body keeps the low byte (asm 0x0758 mov ah,0)

        }
        fn call_10d8_08fc(&mut self, a: u16) {
            self.events.push(Ev::Call08fc(a));
        }
        fn objects_1138_0000(&mut self, scan_fn: u16, ctx: u16) {
            self.events.push(Ev::Objects1138(scan_fn, ctx));
        }
        fn size_1138_030b(&mut self, ptr: FarPtr, z: u16) -> u16 {
            self.events.push(Ev::Vt("030b", format!("{} {z}", Mock::s(ptr))));
            self.size_030b
        }
        fn ctor_10d8_0925(&mut self, obj: FarPtr, d0: u16, d1: u16, slot: u16, a: u16, b: u16, c: u16, d: u16, e: u16, z: u16) {
            self.events.push(Ev::Vt("ctor0925", format!("{} {d0} {d1} {slot} {a} {b} {c} {d} {e} {z}", Mock::s(obj))));
        }
        fn ctor_1050_0000(&mut self, obj: FarPtr, slot: u16, a: u16, b: u16, c: u16, d: u16, e: u16) {
            self.events.push(Ev::Vt("ctor1050_0000", format!("{} {slot} {a} {b} {c} {d} {e}", Mock::s(obj))));
        }
        fn ctor_1050_0cf8(&mut self, obj: FarPtr, slot: u16, a: u16, b: u16, c: u16, d: u16, e: u16) {
            self.events.push(Ev::Vt("ctor1050_0cf8", format!("{} {slot} {a} {b} {c} {d} {e}", Mock::s(obj))));
        }
        fn popups_reset_10c0_097f(&mut self) {
            self.events.push(Ev::ApiSlot { slot: 0xc097f, args: String::new() });
        }
        fn spec_prompt_0b96(&mut self, fmt: &str, idx: u16, buf: &mut String, size: u16) -> u16 {
            self.events.push(Ev::Prompt(fmt.into(), idx, size));
            *buf = format!("prompt{idx}");
            self.prompt.pop_front().unwrap_or(1)
        }
        fn call_1020_0c15(&mut self, name: &str) {
            self.events.push(Ev::C15(name.into()));
        }
        fn popup_name_0582(&mut self, id: u32) -> String {
            self.events.push(Ev::Name0582(id));
            self.name_0582.clone()
        }
        fn popup_find_053c(&mut self, id: u32) -> i16 {
            self.events.push(Ev::Find053c(id));
            self.find_053c.pop_front().unwrap_or(-1)
        }
        fn popup_dispose_04d7(&mut self, id: u32) {
            self.events.push(Ev::Dispose04d7(id));
        }
        fn popup_hide_06c3(&mut self, b: u8, id: u32) {
            self.events.push(Ev::Hide06c3(b, id));
        }
        fn popup_06eb(&mut self, id: u32) {
            self.events.push(Ev::P06eb(id));
        }
        fn popup_show_05af(&mut self, id: u32, a: u16, b: u16) {
            self.events.push(Ev::Show05af(id, a, b));
        }
        fn popup_move_0560(&mut self, id: u32) -> u32 {
            self.events.push(Ev::Move0560(id));
            0x0004_0002
        }
        fn popup_pre_1098_0c79(&mut self, a: u16, b: u16) -> u16 {
            self.events.push(Ev::PreC79(a, b));
            0x11
        }
        fn popup_pre_1128_0f01(&mut self, a: u16, b: u16, prev: u16) -> u16 {
            self.events.push(Ev::PreF01(a, b, prev));
            0x22
        }
        fn popup_create_02ec(&mut self, a: u16, b: u16, c: u16, d: u16, e: u16, slot: u16, g: u16, h: u16, win: FarPtr, zero: u32, style: u32, k: u16, l: u16, prev_c79: u16) -> u32 {
            self.events.push(Ev::Create02ec(format!(
                "{a},{b},{c},{d},{e},{slot},{g},{h},{},{zero},{style},{k},{l},{prev_c79}",
                Mock::s(win)
            )));
            self.create_02ec
        }
        fn begin_1090_0000(&mut self, a: u16, b: u16) {
            self.events.push(Ev::Begin1090(a, b));
        }
        fn end_1090_003a(&mut self) {
            self.events.push(Ev::End1090);
        }
        fn vt_0004(&mut self, obj: FarPtr, a: u16, b: u16) {
            self.events.push(Ev::Vt("0004", format!("{} {a} {b}", Mock::s(obj))));
        }
        fn vt_0008(&mut self, obj: FarPtr) {
            self.events.push(Ev::Vt("0008", Mock::s(obj)));
        }
        fn vt_000c(&mut self, obj: FarPtr, a: u16, b: u32) {
            self.events.push(Ev::Vt("000c", format!("{} {a} {b}", Mock::s(obj))));
        }
        fn vt_0010(&mut self, obj: FarPtr, a: u16) -> u32 {
            self.events.push(Ev::Vt("0010", format!("{} {a}", Mock::s(obj))));
            0x9988_7766
        }
        fn vt_001c(&mut self, obj: FarPtr, a: u32, b: u16, c: u16, d: u32) {
            self.events.push(Ev::Vt("001c", format!("{} {a} {b} {c} {d}", Mock::s(obj))));
        }
        fn vt_0020(&mut self, obj: FarPtr, a: u32, b: u16, c: u16) {
            self.events.push(Ev::Vt("0020", format!("{} {a} {b} {c}", Mock::s(obj))));
        }
        fn vt_0028(&mut self, obj: FarPtr, a: u32, b: u32) {
            self.events.push(Ev::Vt("0028", format!("{} {a} {b}", Mock::s(obj))));
        }
        fn vt_002c(&mut self, obj: FarPtr, a: u16, b: u16, c: u16, d: u16) {
            self.events.push(Ev::Vt("002c", format!("{} {a} {b} {c} {d}", Mock::s(obj))));
        }
        fn vt_0038(&mut self, obj: FarPtr, a: u32) {
            self.events.push(Ev::Vt("0038", format!("{} {a}", Mock::s(obj))));
        }
        fn vt_0040(&mut self, obj: FarPtr) -> u32 {
            self.events.push(Ev::Vt("0040", Mock::s(obj)));
            0x1122_3344
        }
        fn vt_005c(&mut self, obj: FarPtr) {
            self.events.push(Ev::Vt("005c", Mock::s(obj)));
        }
        fn vt_0060(&mut self, obj: FarPtr) {
            self.events.push(Ev::Vt("0060", Mock::s(obj)));
        }
        fn vt_0064_byte(&mut self, obj: FarPtr, a: u8) {
            self.events.push(Ev::Vt("0064b", format!("{} {a}", Mock::s(obj))));
        }
        fn vt_0064_6w(&mut self, obj: FarPtr, a: u16, b: u16, c: u16, d: u16, e: u16, f: u16) {
            self.events.push(Ev::Vt("0064w", format!("{} {a} {b} {c} {d} {e} {f}", Mock::s(obj))));
        }
        fn vt_0068(&mut self, obj: FarPtr) {
            self.events.push(Ev::Vt("0068", Mock::s(obj)));
        }
        fn vt_0074(&mut self, obj: FarPtr, a: u16, b: u16, c: u32) -> bool {
            self.events.push(Ev::Vt("0074", format!("{} {a} {b} {c}", Mock::s(obj))));
            self.vt74.pop_front().unwrap_or(false)
        }
        fn vt_0078(&mut self, obj: FarPtr, i: u16, off: u16, seg: u16) {
            self.events.push(Ev::Vt("0078", format!("{} {i} {off} {seg}", Mock::s(obj))));
        }
        fn vt_0000_raise(&mut self, obj: FarPtr) {
            self.events.push(Ev::Vt("0000raise", Mock::s(obj)));
        }
        fn marker_1117(&mut self, slot: u16, v: u16) {
            self.events.push(Ev::Marker1117(slot, v));
        }
    }

    const OBJ: FarPtr = FarPtr::new(0x1000, 0x1234);

    #[test]
    fn api_trampolines_default_results() {
        let mut m = Mock::default();
        let st = Seg1080State::default();
        // Null slots → the asm's pre-initialized defaults (0x01b0 = 0,
        // 0x01e7 = 1, 0x0359 = 0xffff, 0x031b = 0, 0x0587 = 0, 0x0012 = 1).
        assert_eq!(fun_1080_019e(&mut m, &st), 0);
        assert_eq!(fun_1080_01d5(&mut m, &st), 1);
        assert_eq!(fun_1080_0347(&mut m, &st, 1, 2, 3, 4), 0xffff);
        assert_eq!(fun_1080_0309(&mut m, &st, 1, 2, 3), 0);
        assert_eq!(fun_1080_0575(&mut m, &st, 1, 2), 0);
        assert_eq!(fun_1080_0000(&mut m, OBJ), 1);
        assert_eq!(fun_1080_0415(&mut m, &st, 1, 2), 0);
        assert_eq!(fun_1080_044f(&mut m, &st, 9), 0);
        assert_eq!(fun_1080_0388(&mut m, &st, 1, 2, 7), 0);
        assert_eq!(fun_1080_020c(&mut m, &st, 1, 2, 3, 4), 0);
        assert_eq!(fun_1080_0252(&mut m, &st, 1, 2, 3, 4), 0);
        // No dispatches without live slots.
        assert!(m.events.iter().all(|e| matches!(
            e,
            Ev::ApiProbe { .. } | Ev::ObjProbe(..)
        )));
    }

    #[test]
    fn api_dispatch_and_result_shapes() {
        let mut m = Mock::default();
        let mut st = Seg1080State::default();
        st.api_ptr = FarPtr::new(0x0fe0, 0x0000);
        for s in [0x14u16, 0x18, 0x34, 0x40, 0x44, 0x48, 0x4c] {
            m.api_slots.insert(s, true);
        }
        m.api_0014_ret = 0x1234_005c;
        // asm 0x00ad-0x00b6: full dx:ax returned (decomp dropped dx).
        assert_eq!(fun_1080_005c(&mut m, &mut st, 0x55), 0x1234_005c);
        assert_eq!(fun_1080_020c(&mut m, &st, 1, 2, 3, 4), 1);
        fun_1080_02ca(&mut m, &st, 0x11223344, 5, 6, 7, 8, 9);
        assert_eq!(fun_1080_0309(&mut m, &st, 1, 2, 3), 0x1234);
        assert_eq!(fun_1080_0347(&mut m, &st, 1, 2, 3, 4), 0xbeef);
        assert_eq!(fun_1080_0388(&mut m, &st, 1, 2, 7), 3);
        // Push shapes: 00c0 (w, w, dw) and 02ca (dw first, then words
        // 0xa..0x12).
        fun_1080_00c0(&mut m, &st, 1, 2, 3);
        assert_eq!(
            m.events.iter().rev().find(|e| matches!(e, Ev::ApiSlot { slot: 0x18, .. })),
            Some(&Ev::ApiSlot { slot: 0x18, args: "1,2,3".into() })
        );
        assert!(m.events.contains(&Ev::ApiSlot {
            slot: 0x40,
            args: "287454020,5,6,7,8,9".into(),
        }));
        // 0388 pushes the byte arg zero-extended (asm 0x03aa mov al,[bp+0xa]).
        assert!(m.events.contains(&Ev::ApiSlot { slot: 0x4c, args: "1,2,7".into() }));
    }

    #[test]
    fn api_00f6_double_guard_and_03cc_deferred() {
        let mut m = Mock::default();
        let mut st = Seg1080State::default();
        // Struct ptr null → no dispatch even with the slot live
        // (asm 0x0107 cmp dword [0x1938],0 fires first).
        m.api_slots.insert(0x1c, true);
        fun_1080_00f6(&mut m, &st);
        assert!(!m.events.iter().any(|e| matches!(e, Ev::ApiSlot { slot: 0x1c, .. })));
        // 03cc with a null api parks the dword (asm 0x03e5-0x03ee).
        fun_1080_03cc(&mut m, &mut st, 0xdeadbeef);
        assert_eq!(st.null_api_flag, 1);
        assert_eq!(st.deferred_arg, 0xdeadbeef);
        assert!(!m.events.iter().any(|e| matches!(e, Ev::Api0050(..))));
        // api registered → dispatches slot +0x50 (asm 0x03f4-0x0410) and
        // does NOT park.
        m.api_ptr_present = true;
        m.api_slots.insert(0x50, true);
        fun_1080_03cc(&mut m, &mut st, 7);
        assert_eq!(st.null_api_flag, 1); // untouched
        assert!(m.events.contains(&Ev::Api0050(7)));
        // 005c with the flag set: deferred 03cc first (asm 0x0089-0x0099),
        // flag cleared, then slot +0x14 (asm 0x009e-0x00aa).
        m.api_slots.insert(0x14, true);
        m.api_0014_ret = 5;
        assert_eq!(fun_1080_005c(&mut m, &mut st, 0xaa), 5);
        assert_eq!(st.null_api_flag, 0);
        let mut ev = m.events.iter().rev();
        assert!(matches!(ev.next(), Some(Ev::Api0014(0xaa))));
        assert!(matches!(ev.next(), Some(Ev::Api0050(0xdeadbeef))));
    }

    #[test]
    fn fun_1080_07a6_registration() {
        let mut m = Mock::default();
        let mut st = Seg1080State::default();
        // Empty table → fill at index 0 with (off|seg<<16), count 0→1
        // (asm 0x07e8-0x0803).
        assert!(fun_1080_07a6(&mut m, &mut st, 0x1234, 0x0fe0));
        assert_eq!(st.spec_count, 1);
        assert_eq!(st.spec_table[0], SpecEntry { w0: 0x1234, dw2: 0x0fe0 });
        assert!(m.events.contains(&Ev::Fill480f(DgroupRef(0x6168), 0x0fe0_1234, 6)));
        // Busy probe → false before any fill (asm 0x07d6-0x07d8).
        let mut busy = Mock::default();
        busy.busy = true;
        let mut st_b = Seg1080State::default();
        st_b.spec_count = 1;
        assert!(!fun_1080_07a6(&mut busy, &mut st_b, 1, 2));
        assert_eq!(st_b.spec_count, 1);
        assert!(busy.events.contains(&Ev::Busy1d9c(DgroupRef(0x6168))));
        // Full table → false without probing further (asm 0x07e1-0x07e6).
        st.spec_count = 0x14;
        assert!(!fun_1080_07a6(&mut m, &mut st, 1, 2));
    }

    #[test]
    fn fun_1080_09b9_scan() {
        let mut m = Mock::default();
        // 08c4 succeeds with probe 7 (si=0), then 3 (si=1), then 0 → stop.
        m.c4 = std::collections::VecDeque::from(vec![Some(7), Some(3), Some(0)]);
        assert_eq!(fun_1080_09b9(&mut m, "thing", 4, 9), 0);
        let c4s: Vec<_> = m.events.iter().filter_map(|e| match e {
            Ev::C4(p, spec, idx, tok, w12, w14) => Some((p.clone(), *spec, *idx, tok.clone(), *w12, *w14)),
            _ => None,
        }).collect();
        assert_eq!(c4s.len(), 3);
        // asm 0x09d3-0x09f0: token = None, w12 = si, w14 = 4.
        assert_eq!(c4s[0], ("thing".into(), 4, 9, None, 0, 4));
        assert_eq!(c4s[1], ("thing".into(), 4, 9, None, 1, 4));
        assert_eq!(c4s[2], ("thing".into(), 4, 9, None, 2, 4));
        // Single pump before the loop (asm 0x09ce).
        assert_eq!(m.events.iter().filter(|e| matches!(e, Ev::Pump)).count(), 1);
        // 08c4 failure → 0xffd5 (asm 0x09f5).
        let mut m2 = Mock::default();
        m2.c4_fail = true;
        assert_eq!(fun_1080_09b9(&mut m2, "x", 4, 9), 0xffd5);
    }

    #[test]
    fn fun_1080_0a15_0a79_scans() {
        let mut m = Mock::default();
        m.f97 = std::collections::VecDeque::from(vec![
            (true, "cand0".into()),
            (true, "cand1".into()),
        ]);
        m.probe_1609 = std::collections::VecDeque::from(vec![-1, 5]);
        assert_eq!(fun_1080_0a15(&mut m, "path", 2, 0x41), 5);
        // Pumps: one per inner iteration + the exit pump (asm 0x0a2d,
        // 0x0a69).
        assert_eq!(m.events.iter().filter(|e| matches!(e, Ev::Pump)).count(), 3);
        // Probe receives the rendered dest + the byte arg (asm 0x0a32-0x0a44).
        assert!(m.events.contains(&Ev::Probe1609("cand1".into(), 0x41)));
        assert!(m.events.contains(&Ev::Probe1609("cand0".into(), 0x41)));
        // Never-succeeds path: single exit pump, di = entry garbage
        // modeled 0 (header note).
        let mut m2 = Mock::default();
        assert_eq!(fun_1080_0a15(&mut m2, "p", 1, 2), 0);
        assert_eq!(m2.events.iter().filter(|e| matches!(e, Ev::Pump)).count(), 1);
        // 0a79: same result, zero pumps (asm has none).
        let mut m3 = Mock::default();
        m3.f97 = std::collections::VecDeque::from(vec![(true, "c".into())]);
        m3.probe_163e = std::collections::VecDeque::from(vec![0x1234]);
        assert_eq!(fun_1080_0a79(&mut m3, "p", 3, 9), 0x1234);
        assert!(!m3.events.iter().any(|e| matches!(e, Ev::Pump)));
        assert!(m3.events.contains(&Ev::Probe163e("c".into(), 9)));
    }

    #[test]
    fn fun_1080_0ad3_and_0c11() {
        let mut m = Mock::default();
        m.file_probe = 0x1234;
        assert!(fun_1080_0ad3(&mut m, "foo.rf"));
        assert!(m.events.contains(&Ev::FileProbe("foo.rf".into(), 0x4000)));
        m.file_probe = 0xffff;
        assert!(!fun_1080_0ad3(&mut m, "foo.rf"));

        // 0c11: buf = name + ".wmo"; two successful 097f renders with
        // 01fd = 9 then 0 → stop with 2 iterations, out stays 0xffff
        // (asm 0x0c27-0x0c9e).
        let mut m = Mock::default();
        // each render rewrites the ss:bp-0x22 cell with the same candidate
        m.f97 = std::collections::VecDeque::from(vec![
            (true, "nm.wmo".into()),
            (true, "nm.wmo".into()),
        ]);
        m.f01fd = std::collections::VecDeque::from(vec![9, 0]);
        let mut out = 0x7777;
        let iters = fun_1080_0c11(&mut m, "nm", 0xa, 0xb, 0xc, 0xd, &mut out);
        assert_eq!(iters, 2);
        assert_eq!(out, 0xffff);
        // 01fd shape: (c, d, 1, e, f) (asm 0x0c60-0x0c76).
        assert!(m.events.contains(&Ev::Rope01fd(0xa, 0xb, 1, 0xc, 0xd)));
        // 097f path = the ".wmo" cell (asm 0x0c43-0x0c59 strcpy+strcat,
        // 0x0c89-0x0c9e dest = same cell).
        assert!(m.events.contains(&Ev::F97("nm.wmo".into(), 0, 0)));
        assert!(m.events.contains(&Ev::F97("nm.wmo".into(), 0, 1)));
    }

    #[test]
    fn fun_1080_0d2e_0cac_walk() {
        let mut m = Mock::default();
        let mut st = Seg1080State::default();
        m.prompt = std::collections::VecDeque::from(vec![1]); // first 0b96 nonzero → stop
        fun_1080_0d2e(&mut m, &mut st);
        // mode = 3 (asm 0x0d3f), reset (0x0d45), mode cell registered
        // (0x0cc0-0x0cc9), one prompt at index 1 (asm 0x0ccc mov si,1).
        assert_eq!(st.popup_mode, 3);
        assert!(m.events.contains(&Ev::ApiSlot { slot: 0xc097f, args: String::new() }));
        assert!(m.events.contains(&Ev::Fill480f(DgroupRef(0x6168), dgroup_hh16::POPUP_MODE as u32, 6)));
        assert!(m.events.contains(&Ev::Prompt("Alternate Directory".into(), 1, 0x100)));
        assert_eq!(st.spec_count, 1);
        // Classify hit re-registers the returned cell (asm 0x0d15-0x0d1f).
        let mut m2 = Mock::default();
        let mut st2 = Seg1080State::default();
        m2.prompt = std::collections::VecDeque::from(vec![0, 2]);
        m2.classify = std::collections::VecDeque::from(vec![(true, FarPtr::new(0x0042, 0))]);
        fun_1080_0cac(&mut m2, &mut st2);
        assert!(m2.events.contains(&Ev::Note004f("prompt1".into())));
        assert!(m2.events.contains(&Ev::Classify("prompt1".into(), FarPtr::new(0x0042, 0))));
        assert_eq!(st2.spec_count, 2);
        assert_eq!(st2.spec_table[1], SpecEntry { w0: 0, dw2: 0x0042 });
    }

    #[test]
    fn fun_1080_0d52_0de4_create() {
        let mut st = Seg1080State::default();
        st.popups[0].id = 1;
        st.popups[1].id = 2;
        assert_eq!(fun_1080_0d52(&st), 2); // first free = slot 2
        st.popups.iter_mut().for_each(|p| p.id = 9);
        assert_eq!(fun_1080_0d52(&st), 0xffff);

        // Happy create: exact 02ec arg chain (asm 0x0e0b-0x0e5b) with the
        // DGROUP defaults seeded, the 0x10c0:0000 win ptr, the [bp+0x18]
        // style dword in the packet (target is stored, never pushed) and
        // both ax results closing the 17-word packet.
        let mut m = Mock::default();
        let mut st = Seg1080State::default();
        st.popup_defaults = [0x11, 0x22, 0x33, 0x44];
        st.popup_word = 0x66;
        m.create_02ec = 0x5566_7788;
        m.name_0582 = "popup name".into();
        let id = fun_1080_0de4(&mut m, &mut st, 1, 2, 3, 4, 5, 0xaabb_ccdd, 7, 8, 4);
        assert_eq!(id, 0x5566_7788);
        assert_eq!(st.popups[0], PopupSlot { id: 0x5566_7788, target: 0xaabb_ccdd });
        assert!(m.events.contains(&Ev::PreC79(0x33, 0x44)));
        assert!(m.events.contains(&Ev::PreF01(0x11, 0x22, 0x11)));
        assert!(m.events.contains(&Ev::Create02ec(format!(
            "1,2,3,4,5,0,7,8,{},0,4,102,34,17",
            Mock::s(FarPtr::new(0x10c0, 0)),
        ))));
        // 0dac announce: 0582(id) → 1020:0c15(name) (asm 0x0dbe-0x0dda).
        assert!(m.events.contains(&Ev::Name0582(0x5566_7788)));
        assert!(m.events.contains(&Ev::C15("popup name".into())));
        // 02ec returns 0 → no store, no announce (asm 0x0e9e dead si).
        let mut m2 = Mock::default();
        let mut st2 = Seg1080State::default();
        m2.create_02ec = 0;
        assert_eq!(fun_1080_0de4(&mut m2, &mut st2, 1, 2, 3, 4, 5, 6, 7, 8, 4), 0);
        assert_eq!(st2.popups[0], PopupSlot::default());
        assert!(!m2.events.iter().any(|e| matches!(e, Ev::Name0582(..))));
        // No free slot → body exits before any host call (asm 0x0e07 jl).
        let mut st3 = Seg1080State::default();
        st3.popups.iter_mut().for_each(|p| p.id = 1);
        let mut m3 = Mock::default();
        assert_eq!(fun_1080_0de4(&mut m3, &mut st3, 1, 2, 3, 4, 5, 6, 7, 8, 4), 0);
        assert!(m3.events.is_empty());
    }

    #[test]
    fn fun_1080_0eaf_0f2d_close() {
        let mut m = Mock::default();
        let mut st = Seg1080State::default();
        st.popups[3] = PopupSlot { id: 0x1234_5678, target: 9 };
        m.find_053c = std::collections::VecDeque::from(vec![3]);
        m.name_0582 = "the popup".into();
        fun_1080_0eaf(&mut m, &mut st, 0x1234_5678);
        // Dispose sequence: 0dac → 04d7 → clear (asm 0x0ee9-0x0f0f).
        assert!(m.events.contains(&Ev::Name0582(0x1234_5678)));
        assert!(m.events.contains(&Ev::Dispose04d7(0x1234_5678)));
        assert_eq!(st.popups[3].id, 0);
        // Invalid slot → exact trace pair, no dispose (asm 0x0f17-0x0f25).
        let mut m2 = Mock::default();
        let mut st2 = Seg1080State::default();
        m2.find_053c = std::collections::VecDeque::from(vec![-1]);
        fun_1080_0eaf(&mut m2, &mut st2, 0x42);
        assert!(m2.events.contains(&Ev::Trace(
            "GetPopupId returned invalid id".into(),
            "DisposeGamePopup".into()
        )));
        assert!(!m2.events.iter().any(|e| matches!(e, Ev::Dispose04d7(..))));
        // Out-of-range and zero-id lookups trace too (asm 0x0ed5/0x0ee7).
        let mut m3 = Mock::default();
        m3.find_053c = std::collections::VecDeque::from(vec![0x14]);
        fun_1080_0eaf(&mut m3, &mut st2, 1);
        assert!(m3.events.iter().any(|e| matches!(e, Ev::Trace(..))));
        // 0f2d closes every live popup through 0eaf (asm 0x0f43-0x0f63).
        let mut m4 = Mock::default();
        let mut st4 = Seg1080State::default();
        st4.popups[1].id = 0x11;
        st4.popups[19].id = 0x22;
        m4.find_053c = std::collections::VecDeque::from(vec![1, 19]);
        m4.name_0582 = "n".into();
        fun_1080_0f2d(&mut m4, &mut st4);
        assert_eq!(st4.popups[1].id, 0);
        assert_eq!(st4.popups[19].id, 0);
    }

    #[test]
    fn fun_1080_0f71_0fba_0fff_106e() {
        let mut st = Seg1080State::default();
        st.popups[2] = PopupSlot { id: 0x100, target: 0 };
        st.popups[4] = PopupSlot { id: 0x200, target: 0 };
        let mut m = Mock::default();
        fun_1080_0f71(&mut m, &st, 0x5a);
        assert_eq!(m.events.iter().filter(|e| matches!(e, Ev::Hide06c3(0x5a, _))).count(), 2);
        let mut m2 = Mock::default();
        fun_1080_0fba(&mut m2, &st);
        assert_eq!(m2.events.iter().filter(|e| matches!(e, Ev::P06eb(..))).count(), 2);
        // 0fff: begin → 05af per live popup → end (asm 0x1012-0x1063).
        let mut m3 = Mock::default();
        fun_1080_0fff(&mut m3, &st, 0x33, 0x44);
        assert_eq!(m3.events[0], Ev::Begin1090(0x33, 0x44));
        assert!(m3.events.contains(&Ev::Show05af(0x100, 0x33, 0x44)));
        assert!(m3.events.contains(&Ev::Show05af(0x200, 0x33, 0x44)));
        assert_eq!(*m3.events.last().unwrap(), Ev::End1090);
        // 106e: 0560(id) then 06fa(target, id off, id seg, u lo, u hi)
        // (asm 0x10a6-0x10d7).
        let mut st2 = Seg1080State::default();
        st2.popups[0] = PopupSlot { id: 0x2222_1111, target: 0x4444_3333 };
        let mut m4 = Mock::default();
        fun_1080_106e(&mut m4, &st2, 0);
        assert!(m4.events.contains(&Ev::Move0560(0x2222_1111)));
        assert!(m4.events.contains(&Ev::Callback(
            "4w",
            "4444:3333 4369 8738 2 4".into() // u = 0x0004_0002
        )));
    }

    #[test]
    fn rect_slots_112c_118b_10e0() {
        let mut m = Mock::default();
        let mut st = Seg1080State::default();
        fun_1080_112c(&mut m, &mut st, 5, 0xbeef, 0x0fe0, 0x7a, 1);
        assert_eq!(st.rects[5].ptr, FarPtr::new(0x0fe0, 0xbeef));
        assert_eq!(st.rects[5].flag_a, 0x7a);
        assert_eq!(st.rects[5].active, 1);
        assert_eq!(st.rects[5].flag_c, 1); // asm 0x1171
        assert!(m.events.contains(&Ev::Marker1117(5, 1))); // asm 0x117c
        // inactive → no marker (asm 0x1176 je).
        let mut m2 = Mock::default();
        let mut st2 = Seg1080State::default();
        fun_1080_112c(&mut m2, &mut st2, 0, 1, 2, 3, 0);
        assert!(!m2.events.iter().any(|e| matches!(e, Ev::Marker1117(..))));
        // 118b clears and marks 0xffff only when active (asm 0x11b6-0x11c4).
        let mut m3 = Mock::default();
        fun_1080_118b(&mut m3, &mut st, 5);
        assert_eq!(st.rects[5].ptr, FarPtr::new(0, 0));
        assert!(m3.events.contains(&Ev::Marker1117(5, 0xffff)));
        // 10e0: first null slot / none free (asm 0x10fa-0x1110).
        st.rects[0].ptr = FarPtr::new(1, 1);
        st.rects[1].ptr = FarPtr::new(1, 1);
        assert_eq!(fun_1080_10e0(&st), 2);
        st.rects.iter_mut().for_each(|r| r.ptr = FarPtr::new(1, 1));
        assert_eq!(fun_1080_10e0(&st), 0xffff);
    }

    #[test]
    fn rect_show_hide_route_and_gates() {
        let mut st = Seg1080State::default();
        st.rects[2] = RectSlot { ptr: FarPtr::new(0x10c0, 0x962), flag_a: 0, active: 0, flag_c: 1 };
        // 16ae: vt+0x5c, active=1, marker(slot,1) (asm 0x16d4-0x1700).
        let mut m = Mock::default();
        fun_1080_16ae(&mut m, &mut st, 2);
        assert!(m.events.contains(&Ev::Vt("005c", "10c0:0962".into())));
        assert_eq!(st.rects[2].active, 1);
        assert!(m.events.contains(&Ev::Marker1117(2, 1)));
        // Already active → no-op (asm 0x16c8 jne).
        let mut m2 = Mock::default();
        fun_1080_16ae(&mut m2, &mut st, 2);
        assert!(!m2.events.iter().any(|e| matches!(e, Ev::Vt(..))));
        // 1708: vt+0x60, active=0, marker(0xffff) (asm 0x172e-0x175a).
        let mut m3 = Mock::default();
        fun_1080_1708(&mut m3, &mut st, 2);
        assert!(m3.events.contains(&Ev::Vt("0060", "10c0:0962".into())));
        assert_eq!(st.rects[2].active, 0);
        assert!(m3.events.contains(&Ev::Marker1117(2, 0xffff)));
        // 1876 routes on flag_c (asm 0x18b4-0x18c7).
        st.rects[2].flag_c = 1;
        let mut m4 = Mock::default();
        fun_1080_1876(&mut m4, &mut st, 2);
        assert!(m4.events.contains(&Ev::Vt("005c", "10c0:0962".into())));
        st.rects[2].active = 1; // 1708 only acts on an active slot (asm 0x1722)
        st.rects[2].flag_c = 0;
        let mut m5 = Mock::default();
        fun_1080_1876(&mut m5, &mut st, 2);
        assert!(m5.events.contains(&Ev::Vt("0060", "10c0:0962".into())));
        assert_eq!(st.rects[2].active, 0);
        // 1762: flag_a set bypasses the touch probe (asm 0x179e-0x17ac);
        // otherwise the probe gates the show.
        let mut st3 = Seg1080State::default();
        st3.rects[1] = RectSlot { ptr: FarPtr::new(0x10, 0x20), flag_a: 1, active: 0, flag_c: 1 };
        let mut m6 = Mock::default();
        fun_1080_1762(&mut m6, &mut st3, 1);
        assert!(!m6.events.iter().any(|e| matches!(e, Ev::Touch02a4)));
        assert!(m6.events.contains(&Ev::Vt("005c", "0010:0020".into())));
        assert_eq!(st3.rects[1].flag_c, 1);
        let mut st4 = Seg1080State::default();
        st4.rects[1] = RectSlot { ptr: FarPtr::new(0x10, 0x20), flag_a: 0, active: 0, flag_c: 0 };
        let mut m7 = Mock::default();
        m7.touch = false;
        fun_1080_1762(&mut m7, &mut st4, 1);
        assert!(m7.events.contains(&Ev::Touch02a4));
        assert!(!m7.events.iter().any(|e| matches!(e, Ev::Vt("005c", _))));
        // 17bb mirrors with flag_c=0 + hide (asm 0x17ed-0x180c).
        st4.rects[1].active = 1; // 1708 only hides an active slot (asm 0x1722)
        let mut m8 = Mock::default();
        m8.touch = true;
        fun_1080_17bb(&mut m8, &mut st4, 1);
        assert!(m8.events.contains(&Ev::Vt("0060", "0010:0020".into())));
        assert_eq!(st4.rects[1].active, 0);
    }

    #[test]
    fn fun_1080_1525_blit_free() {
        let mut st = Seg1080State::default();
        st.rects[3] = RectSlot { ptr: FarPtr::new(0x0fe0, 0x40), flag_a: 0, active: 1, flag_c: 1 };
        let mut m = Mock::default();
        m.size_030b = 0x30;
        fun_1080_1525(&mut m, &mut st, 3);
        // 1138:0000(0x10e0, 0x150f) first (asm 0x153b-0x1546).
        assert_eq!(m.events[0], Ev::Objects1138(0x10e0, 0x150f));
        // size credited, raise, clear (asm 0x1588-0x15b7).
        assert_eq!(st.accum, 0x30);
        assert!(m.events.contains(&Ev::Vt("030b", "0fe0:0040 0".into())));
        assert!(m.events.contains(&Ev::Vt("0000raise", "0fe0:0040".into())));
        assert_eq!(st.rects[3].ptr, FarPtr::new(0, 0));
        // Guarded slot → nothing but the 1138 register (asm 0x1546-0x155c).
        let mut m2 = Mock::default();
        let mut st2 = Seg1080State::default();
        fun_1080_1525(&mut m2, &mut st2, 3);
        assert_eq!(m2.events, vec![Ev::Objects1138(0x10e0, 0x150f)]);
        assert_eq!(st2.accum, 0);
        // 15c9 loops all 8 (asm 0x15df-0x15eb).
        let mut m3 = Mock::default();
        let mut st3 = Seg1080State::default();
        fun_1080_15c9(&mut m3, &mut st3);
        assert_eq!(m3.events.iter().filter(|e| matches!(e, Ev::Objects1138(..))).count(), 8);
    }

    #[test]
    fn fun_1080_1210_12e7_13ee_creators() {
        let obj = FarPtr::new(0x0fe0, 0x900);
        // 1210: register(scan=0x10e0, ctx=0x11fa), slot 0, alloc 0x2a,
        // ctor 10d8:0925 with the defaults + slot + args + 0, accum −2,
        // bind inactive (asm 0x1223-0x12ac).
        let mut m = Mock::default();
        let mut st = Seg1080State::default();
        st.popup_defaults = [1, 2, 3, 4];
        m.alloc_results.push_back(obj);
        assert_eq!(fun_1080_1210(&mut m, &mut st, 5, 6, 7, 8, 9), 0);
        assert_eq!(m.events[0], Ev::Objects1138(0x10e0, 0x11fa));
        assert!(m.events.contains(&Ev::Alloc(0x2a, obj)));
        assert!(m.events.contains(&Ev::Vt("ctor0925", format!("0fe0:0900 1 2 0 5 6 7 8 9 0"))));
        assert_eq!(st.accum, 0xffff_fffe); // −2
        assert_eq!(st.rects[0].ptr, obj);
        assert_eq!(st.rects[0].flag_a, 0);
        assert_eq!(st.rects[0].active, 0);
        assert_eq!(st.rects[0].flag_c, 1);
        // Alloc failure → si = 0xffff, no ctor, no bind (asm 0x1248 je,
        // 0x12ae mov si,0xffff).
        let mut m2 = Mock::default();
        let mut st2 = Seg1080State::default();
        assert_eq!(fun_1080_1210(&mut m2, &mut st2, 1, 2, 3, 4, 5), 0xffff);
        assert!(!m2.events.iter().any(|e| matches!(e, Ev::Vt("ctor0925", _))));
        assert!(!m2.events.iter().any(|e| matches!(e, Ev::Vt("0064b", _) | Ev::Marker1117(..))));
        // No free slot → exits right after the register call (asm 0x1236).
        let mut st3 = Seg1080State::default();
        st3.rects.iter_mut().for_each(|r| r.ptr = FarPtr::new(1, 1));
        let mut m3 = Mock::default();
        assert_eq!(fun_1080_1210(&mut m3, &mut st3, 1, 2, 3, 4, 5), 0xffff);
        assert_eq!(m3.events, vec![Ev::Objects1138(0x10e0, 0x11fa)]);
        // 12e7: alloc 0x56, ctor 1050:0000, accum −2, vt+0x64 6-word init
        // (e,f,g,h,0,0), vt+0x68, bind (1,1) (asm 0x1311-0x13b0).
        let mut m4 = Mock::default();
        let mut st4 = Seg1080State::default();
        m4.alloc_results.push_back(obj);
        assert_eq!(fun_1080_12e7(&mut m4, &mut st4, 1, 2, 3, 4, 5, 6, 7, 8), 0);
        assert!(m4.events.contains(&Ev::Objects1138(0x10e0, 0x12d1)));
        assert!(m4.events.contains(&Ev::Alloc(0x56, obj)));
        assert!(m4.events.contains(&Ev::Vt("ctor1050_0000", "0fe0:0900 0 1 2 3 4 5".into())));
        assert!(m4.events.contains(&Ev::Vt("0064w", "0fe0:0900 5 6 7 8 0 0".into())));
        assert!(m4.events.contains(&Ev::Vt("0068", "0fe0:0900".into())));
        assert_eq!(st4.accum, 0xffff_fffe);
        assert_eq!(st4.rects[0].active, 1);
        // 13ee: alloc 0x6e, ctor 1050:0cf8, accum −3, four vt+0x78 with
        // stride-6 offsets, vt+0x68 (asm 0x1419-0x14e4).
        let mut m5 = Mock::default();
        let mut st5 = Seg1080State::default();
        m5.alloc_results.push_back(obj);
        assert_eq!(fun_1080_13ee(&mut m5, &mut st5, 1, 2, 3, 4, 5, 6, 7, 8, FarPtr::new(0x10c0, 0x400)), 0);
        assert!(m5.events.contains(&Ev::Objects1138(0x10e0, 0x13d8)));
        assert!(m5.events.contains(&Ev::Alloc(0x6e, obj)));
        assert!(m5.events.contains(&Ev::Vt("ctor1050_0cf8", "0fe0:0900 0 1 2 3 4 5".into())));
        assert_eq!(st5.accum, 0xffff_fffd);
        assert!(m5.events.contains(&Ev::Vt("0078", "0fe0:0900 0 1024 4288".into())));
        assert!(m5.events.contains(&Ev::Vt("0078", "0fe0:0900 3 1042 4288".into())));
    }

    #[test]
    fn rect_vt_wrappers() {
        let mut st = Seg1080State::default();
        st.rects[1] = RectSlot { ptr: FarPtr::new(0x10c0, 0x500), flag_a: 0, active: 0, flag_c: 0 };
        let mut m = Mock::default();
        fun_1080_161c(&mut m, &st, 1, 0xa, 0xb);
        assert!(m.events.contains(&Ev::Vt("0004", "10c0:0500 10 11".into())));
        fun_1080_1674(&mut m, &st, 1);
        assert!(m.events.contains(&Ev::Vt("0008", "10c0:0500".into())));
        fun_1080_18cf(&mut m, &st, 1, 7, 0x8899);
        assert!(m.events.contains(&Ev::Vt("000c", "10c0:0500 7 34969".into())));
        assert_eq!(fun_1080_1928(&mut m, &st, 1, 3), 0x9988_7766);
        assert_eq!(fun_1080_1aa7(&mut m, &st, 1), 0x1122_3344);
        fun_1080_1986(&mut m, &st, 1, 1, 2);
        assert!(m.events.contains(&Ev::Vt("0028", "10c0:0500 1 2".into())));
        fun_1080_1a51(&mut m, &st, 1, 0x55);
        assert!(m.events.contains(&Ev::Vt("0038", "10c0:0500 85".into())));
        fun_1080_1b02(&mut m, &st, 1, 0x10, 0x20, 0x30, 0x40);
        assert!(m.events.contains(&Ev::Vt("001c", "10c0:0500 16 32 48 64".into())));
        fun_1080_1b62(&mut m, &st, 1, 0x10, 0x20, 0x30);
        assert!(m.events.contains(&Ev::Vt("0020", "10c0:0500 16 32 48".into())));
        // 19e0 happy: vt+0x2c; guarded: both outs zeroed (asm 0x1a3b-0x1a48).
        let mut o1 = FarPtr::new(9, 9);
        let mut o2 = FarPtr::new(9, 9);
        fun_1080_19e0(&mut m, &st, 1, 1, 2, 3, 4, &mut o1, &mut o2);
        assert!(m.events.contains(&Ev::Vt("002c", "10c0:0500 1 2 3 4".into())));
        assert_eq!(o1, FarPtr::new(9, 9));
        let st2 = Seg1080State::default();
        let mut o3 = FarPtr::new(7, 7);
        let mut o4 = FarPtr::new(7, 7);
        fun_1080_19e0(&mut m, &st2, 1, 1, 2, 3, 4, &mut o3, &mut o4);
        assert_eq!((o3, o4), (FarPtr::new(0, 0), FarPtr::new(0, 0)));
        // 1928/1aa7 guarded → 0 (asm 0x197d/0x1af9 xor dx,xor ax).
        assert_eq!(fun_1080_1928(&mut m, &st2, 1, 1), 0);
        assert_eq!(fun_1080_1aa7(&mut m, &st2, 1), 0);
        // 1814 + 1c31 loop + flag_a gate (asm 0x1841-0x186e).
        let mut m2 = Mock::default();
        fun_1080_1814(&mut m2, &st, 1, 0x77);
        assert!(m2.events.contains(&Ev::Vt("0064b", "10c0:0500 119".into())));
        st.rects[1].flag_a = 1;
        let mut m3 = Mock::default();
        fun_1080_1c31(&mut m3, &st, 1);
        assert!(!m3.events.iter().any(|e| matches!(e, Ev::Vt("0064b", _))));
        // 1bbe: first live+flagged slot's true wins (asm 0x1bd9-0x1c1d).
        st.rects[1].flag_a = 0;
        st.rects[1].ptr = FarPtr::new(0, 0);
        st.rects[5] = RectSlot { ptr: FarPtr::new(0x10c0, 0x600), flag_a: 1, active: 0, flag_c: 0 };
        let mut m4 = Mock::default();
        m4.vt74 = std::collections::VecDeque::from(vec![true]);
        assert!(fun_1080_1bbe(&mut m4, &st, 3, 4, 5));
        assert!(m4.events.contains(&Ev::Vt("0074", "10c0:0600 3 4 5".into())));
        // 1c5e returns 0 (asm 0x1c6f-0x1c71); 1117 is a pure marker.
        assert_eq!(fun_1080_1c5e(), 0);
        let mut m5 = Mock::default();
        fun_1080_1117(&mut m5, 4, 0xffff);
        assert_eq!(m5.events, vec![Ev::Marker1117(4, 0xffff)]);
    }

    #[test]
    fn callback_invokers() {
        let mut m = Mock::default();
        let cb = FarPtr::new(0x10c0, 0x1234);
        fun_1080_0619(&mut m, cb, 0x55);
        assert!(m.events.contains(&Ev::Callback("w", "10c0:1234 85".into())));
        fun_1080_063e(&mut m, cb);
        assert!(m.events.contains(&Ev::Callback("0", "10c0:1234".into())));
        // Null callback → no call (asm 0x062a cmp dword,0).
        let mut m2 = Mock::default();
        fun_1080_0619(&mut m2, FarPtr::new(0, 0), 1);
        assert!(!m2.events.iter().any(|e| matches!(e, Ev::Callback(..))));
        // 06b7: two 4831 probes then the block call (asm 0x06d3-0x06f6).
        let mut m3 = Mock::default();
        fun_1080_06b7(&mut m3, cb, 0x99, FarPtr::new(0, 0x14), FarPtr::new(0, 0x0c), 0x33);
        assert!(m3.events.contains(&Ev::Probe4831(FarPtr::new(0, 0x14), 8)));
        assert!(m3.events.contains(&Ev::Probe4831(FarPtr::new(0, 0x0c), 8)));
        assert!(m3.events.contains(&Ev::Callback(
            "blk",
            "10c0:1234 153 0000:0014 0000:000c 51".into()
        )));
        // 0728: byte of the word result (asm 0x0758 mov ah,0 / 0x075d).
        let mut m4 = Mock::default();
        assert_eq!(fun_1080_0728(&mut m4, cb, 1, 2, 3, 4), 0x02); // 0x102 as u8
        // 067c 7-arg shape (asm 0x0694-0x06b3).
        let mut m5 = Mock::default();
        fun_1080_067c(&mut m5, cb, 1, 2, 3, 4, 5, 6, 7);
        assert!(m5.events.contains(&Ev::Callback("22", "10c0:1234 1 2 3 4 5 6 7".into())));
    }


}


