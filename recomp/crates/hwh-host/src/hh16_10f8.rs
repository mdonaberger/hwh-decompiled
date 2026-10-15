//! hwh-host::hh16_10f8 — HH16.EXE + UNLOCK.EXE seg-10f8 (NE table entry
//! 34 / 36): the roster engine (grow-by-value dword rosters on seg-10a8
//! handles), the roster dispose, the nearest-free-slot finder, the
//! 256-entry LUT inverter and slot reorderer, the 49-entry animation
//! record/far-handler table builder, and the image-free wrapper.
//!
//! # Provenance (both binaries, ported once citing both)
//!
//! HH16 seg = NE table entry 34, file `0x5b800`, len `0x18ab` (the
//! decomp's own annotation `Segment: 32 / Offset: 0005b800 / Length:
//! 18ab` in hh16_raw.c:34495-34508; dis_ne law: `--base 3`, cite 10f8 =
//! `0x1000 + 8*(34−1)`). UNLOCK seg = NE table entry 36, file
//! `0x59a00`, len `0x18ab` (annotation `Offset: 00059a00` in
//! unlock_raw.c:34288-34301; `--base 5`, row 36 = `0x1000 + 8*35`).
//! Same length in both binaries.
//!
//! The two segments are **byte-identical on every decomp-defined body**:
//! the full-segment raw diff is 76 bytes, all of them DGROUP immediate
//! words — `048c`'s two string words (asm 0x4b6/0x4c3, HH 0x31f6/0x2f32
//! vs UN 0x2ae2/0x281e, twin −0x714) and words inside the (now ported)
//! unemitted band. Wave-34 twin verification at the exact operand
//! offsets splits the old blanket −0x714 claim into three verified
//! clusters: **−0x714** for the 0x32xx DGROUP strings (0x3232↔0x2b1e,
//! 0x3234↔0x2b20, 0x3243↔0x2b2f, 0x3245↔0x2b31, 0x3254↔0x2b40,
//! 0x327b↔0x2b67, 0x32a4↔0x2b90, 0x32a6↔0x2b92, 0x32bc↔0x2ba8,
//! 0x32d4↔0x2bc0, 0x32d6↔0x2bc2, 0x32e9↔0x2bd5), **−0x918** for the
//! cursor/screen/flag cells (0x62d2↔0x59ba, 0x62d4↔0x59bc,
//! 0x6312↔0x59fa, 0x6314↔0x59fc, 0x6316↔0x59fe, 0x6318↔0x5a00,
//! 0x71ce↔0x68b6, 0x893e↔0x8026), and **−0x70c** for the 150d pair
//! (0x1498↔0xd8c, 0x149a↔0xd8e) — the same low/high-cluster shape as
//! the hh16_1138_1088.rs DGROUP maps. The code bytes around every
//! delta are identical, so all bodies port once citing both listings.
//!
//! # Fixup law (262 records in each binary, identical streams)
//!
//! `word count` after the segment data, then `<BBHHH>` records
//! {kind, tf, src, tseg, toff}; target cite = `0x1000 + 8*(t1−1)`
//! (HH16 physical = fixup row here: 10f8 is entry 34 with t1=34 in its
//! own records' targets tseg=32 → cite 10f8; UNLOCK physical row =
//! t1 + 4). Per this segment's bytes: kind 3 = far call/pointer, src =
//! call address + 1 (the `9a` offset operand); kind 5 = a 16-bit
//! immediate OFFSET word at src (patched to `toff`); kind 2 = a 16-bit
//! immediate SELECTOR word at src (patched to the tseg runtime
//! selector; `toff` is a linker-carried dummy — every kind-2 record
//! into this segment carries toff=0x94a), tf=4 on the vtable/self
//! variants. The only binary deltas are call targets inside the
//! unemitted region (10b0:0c3b↔0c32 @0x7e9; 10f0:501b↔4f2b @0x0bae,
//! 31ed↔315a @0x0b7f, 6b4e↔6a5e @0x0829, 6b6f↔6a7f @0x094a/0x0a14/
//! 0x0ab3) — none inside a ported body.
//!
//! # Census — decomp-defined FUN_10f8_* bodies (14 in each binary,
//! same ids in both: hh16_raw.c:34491-34949 / unlock_raw.c:34284-34742)
//!
//! * SKIPPED, already referenced in-repo (6): `FUN_10f8_02b6` (roster
//!   free — seam `Seg1018Host::roster_02b6`,
//!   hh16_1020_1018.rs:400-402), `FUN_10f8_035c`/`FUN_10f8_05e4`/
//!   `FUN_10f8_0695` (palette-slot pack/activate/reorder —
//!   hh16_1098.rs:293-297 cites + the palette.rs:11-72 law),
//!   `FUN_10f8_0371` (color Manhattan distance — palette.rs:64 +
//!   player.rs:511 nearest-match law), `FUN_10f8_048c` (palette-slot
//!   swap — palette.rs:40).
//! * PORTED here (8, from decomp + raw asm): `FUN_10f8_0000 FUN_10f8_0021
//!   FUN_10f8_0324 FUN_10f8_03f4 FUN_10f8_0521 FUN_10f8_0553
//!   FUN_10f8_1555 FUN_10f8_1888`. (`03f4` is missing from the wave's
//!   /tmp/defs_hh16.txt census file — the decomp defines it at
//!   hh16_raw.c:34633 / unlock_raw.c:34426 and nothing in-tree
//!   referenced it, so it is an eighth uncovered body, ported here.)
//!
//! # Census — Ghidra-unemitted bodies (54 prologue starts, ported from
//! raw asm — no decomp body exists; 68 total prologues per binary,
//! byte-identical lists. Wave-34.)
//!
//! * Roster trio inside the 0021-02b6 decomp gap (the roster family's
//!   working set, all reachable through the same cell/block layout as
//!   [`roster_new_0021`]): `0088` ([`roster_find_0088`]: walk `count`
//!   entries, entry `i` dword at block+4i+4 == arg and != 0 → i, else
//!   0xffff), `00f1` ([`roster_append_00f1`]: find; if absent and
//!   count==capacity → di=capacity+0xa, resize via 10a8:03b1(cell,
//!   0000(di)), error-gate via 1120:0284, capacity=di, zero the first
//!   new entry, 0xffff sentinel at entry di; then entries[count]=value,
//!   count++), `01ec` ([`roster_remove_01ec`]: find, zero entry, shift
//!   the tail down (bounded by CAPACITY, stopping at zero slots),
//!   count−−).
//! * The 0x06be-0x1554 dispatch region (51 starts): `06be`
//!   ([`menu_strings_install_06be`]: eleven 10a8:0afe menu-append calls
//!   with DGROUP string/pad pairs), `07bf` ([`menu_dispatch_07bf`]:
//!   11-way jump table at cs:0x8df over `arg−1`, script/rect/blt/paint
//!   cases plus two DGROUP flag toggles), `08f5`
//!   ([`anim_menu_install_08f5`]: menu insert (100n+0xa) + check
//!   (100n+0xb) keyed on the DGROUP count word 0x3232 and flag byte
//!   0x71ce) and the 48 handler bodies `096e 0a38 0ad7 0b64 0b8a 0bba
//!   0be8 0c16 0c4a 0c7f 0cc7 0d01 0dbb 0df7 0e32 0e6e 0ea6 0eee 0f26
//!   0f61 0f98 0fc3 0ff3 1031 1063 109f 10d6 110a 113e 1172 11a8 11d6
//!   1207 123b 1269 129d 12d1 1316 1359 1389 13bb 13ed 141f 1451 1481
//!   14ab 14dd 150d` — exactly the 48 offsets
//!   [`anim_record_table_1555`] stores into the table (each entry's
//!   kind-5/kind-2 fixup pair patches its handler offset + the 10f8
//!   selector), ported below as `anim_096e` … `anim_150d` with per-body
//!   asm cites.
//!
//! Classified data between the bodies (NOT ported): the 11-word near
//! jump table at `0x8df` (07bf's case targets) and three 36-byte
//! Borland exception scope descriptors at `0x94a-0x96d`, `0xa14-0xa37`,
//! `0xab3-0xad6` (each: a kind-3 far at +0 patched to 10f0:6b6f — the
//! shared cleanup handler — and a kind-5 word at +0x22 patched back to
//! the descriptor's own base; 096e/0a38/0ad7 pass `descriptor+0xe` to
//! FUN_1138_0000 as their scope table).
//!
//! # Laws (asm wins; the decomp renders are Ghidra artifacts)
//!
//! * Every body opens `mov ax,ss; nop; inc bp; push bp; mov bp,sp;
//!   push ds; mov ds,ax` + the `FUN_1000_41cb` `__stkchk` prologue
//!   (fixup t1=1 → 1000:41cb) with the Borland trace-tag pushes Ghidra
//!   folds into its args (`s_AnimateIdle…_1150_114b+5`, `unaff_BP+1`)
//!   — dropped everywhere per the hh16_10a8.rs/hh16_10d0.rs law.
//! * Roster cell/block layout (0021 + the unemitted trio): the arg is
//!   a FAR TO A CELL; `les bx,[bp+6]; les bx,es:[bx]` double-derefs to
//!   the block. Block: +0 count word, +2 capacity word, entries at
//!   +4, 4-byte stride, entry value = dword.
//! * `FUN_10f8_1555`'s table: 49 far entries, 0xc4 bytes on a
//!   seg-10a8 handle. Entry i (0..47) = {OFFS[i], SEL_10F8}; entry 48
//!   = {0x6b, SEL_1090}. The file bytes store 0xffff in every word
//!   (asm `26 c7 47 xx ff ff` / `26 c7 07 ff ff`); the kind-5 records
//!   patch the offset words to the handler offsets and the kind-2
//!   (tf=4 for the 1090 pair) patch the selector words to the runtime
//!   selectors — the decomp's `s_No_room_for_animation_record…+0xc`
//!   odd-word renders are Ghidra folding the loaded selector 0x10f8
//!   into a DGROUP string address (0x10ec+0xc). Raw immediates win.
//! * `FUN_10f8_03f4`'s signed compares: the count clamp (`cmp di,0x100;
//!   jl`) and the loop bound (`cmp si,di; jl`) and the distance gate
//!   (`jge` after `cwde`) are all SIGNED 16/32-bit.
//! * `FUN_10f8_0553`'s 0x600-byte ss local (`mov ax,0x600` stkchk
//!   reservation, `lea dx,[bp-0x602]`) is a host-owned frame cell.
//! * Ghidra's `undefined2` renders on far returns carry the low word
//! only; `FUN_10f8_03f4`'s `uVar6`/`FUN_10f8_1555`'s handle return
//! dx:ax as modeled below.
//! * Wave-34 (asm-only band): the `mov ax,N; lcall 1000:41cb` stkchk
//! reservations are dropped per the hh16_10a8.rs law; the Borland
//! exception-state words (`mov word [bp-0x18], 0xe/6`) and the 32-bit
//! scratch reads of the never-written `[bp-0x24]` into `ss:[0x14]`
//! (096e/0a38/0ad7 tails) are compiler scaffolding — unmodeled. The
//! `ss:[0x10]` dword IS live: the live-object tally this module's
//! handlers adjust after ctor/cleanup calls (`dec`/`sub 1` after
//! 1060:0042/0313, `+= 030b's ax` in 0a38) — modeled as
//! [`Seg10f8Api::tally_add`] per the seg1098_1128.rs tally law.
//! * FUN_1138_0000 is reached with register args (`mov ax,0xffff(→SEL);
//! mov bx,0xffff(→scope); lcall 1138:0`) — the scope-frame ctor of
//! hh16_1138_1088.rs:601; here a census seam
//! ([`Seg10f8Api::try_scope_1138_0000`]). The indirect vtable call in
//! 0a38 (`les bx,obj; les bx,es:[bx]; lcall es:[bx]` with (obj, 3)
//! pushed) matches the seg1098_1128.rs `vcall_w3_slot0` idiom.
//! * Handler return registers, per asm: bodies whose null path runs
//! `xor dx,ax` return the callee's dx:ax ([`Far`]); bodies whose null
//! path runs `xor ax,ax`/`mov al,0` return ax only (u16); guard-only
//! bodies return nothing.
//!
//! **Status: unwired infrastructure** — zero render delta (nothing
//! outside this module's tests consumes it).

use crate::maint::Far;

/// Runtime selector of the seg-10f8 NE entry (cite label; the value the
/// kind-2 tf=4 fixups store into the 1555 table's odd words at load).
pub const SEL_10F8: u16 = 0x10f8;

/// Runtime selector of the seg-1090 NE entry (cite label; the 1555
/// table's 49th entry dispatches into 1090:0x6b).
pub const SEL_1090: u16 = 0x1090;

/// DGROUP cells addressed by the wave-34 bodies — HH16.EXE offsets
/// (`Far { off, seg: crate::hh16_1000::DGROUP_SEG }`; UNLOCK twins in
/// [`dgroup_unlock`]). All are raw DS-absolute immediates with NO NE
/// fixup record (link-time resolved, hh16_1138_1088.rs law).
pub mod dgroup_hh16 {
    /// 08f5's base-count word (movsx'd, ×100 + 0xa/0xb menu ids).
    pub const COUNT_3232: u16 = 0x3232;
    /// 06be's eleven 10a8:0afe menu-name strings.
    pub const S_3234: u16 = 0x3234;
    pub const S_3243: u16 = 0x3243;
    pub const S_3245: u16 = 0x3245;
    pub const S_3254: u16 = 0x3254;
    pub const S_327B: u16 = 0x327b;
    pub const S_32A4: u16 = 0x32a4;
    pub const S_32A6: u16 = 0x32a6;
    pub const S_32BC: u16 = 0x32bc;
    pub const S_32D4: u16 = 0x32d4;
    pub const S_32D6: u16 = 0x32d6;
    pub const S_32E9: u16 = 0x32e9;
    /// 07bf case-3/7/8 cursor-object far (dword; also named
    /// `CURSOR_ARGS` in hh16_1138_1088::dgroup_hh16::s1088).
    pub const CURSOR_PTR_62D2: u16 = 0x62d2; // dword with 0x62d4
    /// 07bf case-4/7 rect-object far (dword).
    pub const BUF_6316: u16 = 0x6316; // dword with 0x6318
    /// 07bf case-8 rect-object far (dword; also `SCREEN` in
    /// hh16_1138_1088::dgroup_hh16::s1088).
    pub const SCREEN_6312: u16 = 0x6312; // dword with 0x6314
    /// 07bf case-11 / 08f5 check-toggle byte.
    pub const FLAG_71CE: u16 = 0x71ce;
    /// 07bf case-10 fallthrough toggle byte.
    pub const FLAG_893E: u16 = 0x893e;
    /// 150d's panel-mode far (dword cell read at runtime).
    pub const MODE_FAR_1498: u16 = 0x1498; // dword with 0x149a
}

/// UNLOCK.EXE twins of [`dgroup_hh16`] (verified at the operand bytes:
/// −0x714 string cluster, −0x918 cell cluster, −0x70c 150d pair — see
/// the provenance header).
pub mod dgroup_unlock {
    pub const COUNT_3232: u16 = 0x2b1e;
    pub const S_3234: u16 = 0x2b20;
    pub const S_3243: u16 = 0x2b2f;
    pub const S_3245: u16 = 0x2b31;
    pub const S_3254: u16 = 0x2b40;
    pub const S_327B: u16 = 0x2b67;
    pub const S_32A4: u16 = 0x2b90;
    pub const S_32A6: u16 = 0x2b92;
    pub const S_32BC: u16 = 0x2ba8;
    pub const S_32D4: u16 = 0x2bc0;
    pub const S_32D6: u16 = 0x2bc2;
    pub const S_32E9: u16 = 0x2bd5;
    pub const CURSOR_PTR_62D2: u16 = 0x59ba; // dword with 0x59bc
    pub const BUF_6316: u16 = 0x59fe; // dword with 0x5a00
    pub const SCREEN_6312: u16 = 0x59fa; // dword with 0x59fc
    pub const FLAG_71CE: u16 = 0x68b6;
    pub const FLAG_893E: u16 = 0x8026;
    pub const MODE_FAR_1498: u16 = 0x0d8c; // dword with 0x0d8e
}

/// DGROUP-absolute address (`push ds; push imm` sites; the segment is
/// the runtime DS — [`crate::hh16_1000::DGROUP_SEG`] for HH16).
fn dgroup(off: u16) -> Far {
    Far { off, seg: crate::hh16_1000::DGROUP_SEG }
}

/// The 48 handler offsets [`anim_record_table_1555`] stores as entries
/// 0..47 (raw asm order; each is a kind-5 fixup `toff` into this
/// segment, byte-identical in both binaries).
pub const ANIM_HANDLERS: [u16; 48] = [
    0x096e, 0x0a38, 0x0ad7, 0x0b64, 0x0b8a, 0x0bba, 0x0be8, 0x0c16, 0x0c4a, 0x0c7f, 0x0cc7,
    0x0d01, 0x0dbb, 0x0df7, 0x0e32, 0x0e6e, 0x0ea6, 0x0eee, 0x0f26, 0x0f61, 0x0f98, 0x0fc3,
    0x0ff3, 0x1031, 0x1063, 0x109f, 0x10d6, 0x110a, 0x113e, 0x1172, 0x11a8, 0x11d6, 0x1207,
    0x123b, 0x1269, 0x129d, 0x12d1, 0x1316, 0x1359, 0x1389, 0x13bb, 0x13ed, 0x141f, 0x1451,
    0x1481, 0x14ab, 0x14dd, 0x150d,
];

/// Host seam for the ported bodies: far memory plus the exact
/// pushed-arg shapes the bodies call out to (one method per frame).
pub trait Seg10f8Api {
    // ── far memory (LE) ──
    fn ld8(&mut self, p: Far) -> u8;
    fn st8(&mut self, p: Far, v: u8);

    // ── ss-frame locals ──
    /// The bodies' ss-frame cells (0553's 0x600-byte [bp-0x602]
    /// buffer): the host owns addressable backing; calls within one
    /// body must return distinct cells (the binary's frame slots).
    fn frame_local(&mut self, bytes: u16) -> Far;

    // ── seg-10a8 allocator ──
    /// `FUN_10a8_04ae(size: dword) -> dx:ax` — the flag-1 far alloc
    /// (hh16_10a8.rs:678 law; asm 0x0049). `None` = the 0:0 failure.
    fn alloc_a8_04ae(&mut self, size: u32) -> Option<Far>;
    /// `FUN_10a8_060b(size: dword) -> dx:ax` — the far alloc
    /// (hh16_10a8.rs:723 law; asm 0x156d). `None` = the 0:0 failure.
    fn alloc_a8_060b(&mut self, size: u32) -> Option<Far>;
    /// `FUN_10a8_03b1(cell: far, size: dword)` — in-place realloc
    /// (hh16_10a8.rs:631 law; unemitted 00f1's asm 0x0154).
    fn realloc_a8_03b1(&mut self, cell: Far, size: u32);

    // ── seg-1120 memory family ──
    /// `FUN_1120_0284() -> ax` — read the memory-error word
    /// (hh16_1120.rs:459 `get_error_0284`; unemitted 00f1 asm 0x015c).
    fn mem_error_0284(&mut self) -> u16;
    /// `FUN_1120_0ddd(h: far)` — dispose (hh16_10d0.rs:181 law; asm
    /// 0x034f).
    fn mem_free_0ddd(&mut self, h: Far);
    /// `FUN_1120_0833(ptr: far)` — far free (hh16_10e0.rs:839 law;
    /// asm 0x189f).
    fn free_1120_0833(&mut self, p: Far);

    // ── landed seg-10f8 siblings (seam law, hh16_1020_1018.rs:400) ──
    /// `FUN_10f8_02b6(ptr far)` — roster/array free (asm 0x0342 near
    /// call).
    fn roster_free_02b6(&mut self, ptr: Far);

    // ── landed palette family (palette.rs law) ──
    /// `FUN_10f8_0371(a: far, b: far) -> ax` — the color Manhattan
    /// distance (palette.rs:64; asm 0x045a near call, `add sp,8`).
    fn color_dist_0371(&mut self, a: Far, b: Far) -> u16;

    // ── seg-1000 RTL ──
    /// `FUN_1000_480f(dst: far, src: far; cx = count)` — far copy
    /// (hh16_10d0.rs:187 law; asm 0x058f dst←src, 0x05d0 dst←ss buf).
    fn rtl_copy_480f(&mut self, dst: Far, src: Far, count: u16);

    // ── wave-34: the unemitted band's callees ──

    // ---- live-object tally (the ss:[0x10] dword; seg1098_1128.rs law) ----
    /// Exact deltas: −1 after 1060:0042 (096e) and 1060:0313 (0ad7),
    /// `+= FUN_1138_030b's ax` in 0a38.
    fn tally_add(&mut self, d: i32);

    // ---- exception scope frames (landed law hh16_1138_1088.rs:601) ----
    /// `mov ax,0xffff(→SEL_10F8); mov bx,0xffff(→scope); lcall 1138:0`
    /// — __try install (096e scope 0x958, 0a38 scope 0xa22, 0ad7 scope
    /// 0xac1; the descriptors are classified data, not ported).
    fn try_scope_1138_0000(&mut self, _sel: u16, _scope: u16) {}
    /// `push 0 (dword); push obj far; lcall 1138:030b` → ax (0a38 asm
    /// 0xa73; landed twin crate::hh16_1138_1088::fun_1138_030b).
    fn scope_scan_1138_030b(&mut self, rec: Far, delta: u16) -> u16;

    // ---- object vtable (`les bx,obj; les bx,es:[bx]; lcall es:[bx]`) ----
    /// slot +0x00 with (this far, word 3) (0a38 asm 0xa92).
    fn vcall_w3_slot0(&mut self, this: Far);

    // ---- seg-1000 RTL imports (landed twins in crate::hh16_1000) ----
    /// `push 0x93; lcall 1000:415e` → dx:ax — malloc with new-handler
    /// retry (096e asm 0x98f, 0ad7 asm 0xaff; hh16_1000.rs:3636).
    fn malloc_1000_415e(&mut self, bytes: u16) -> Far;
    /// `push far; lcall 1000:15dc` → ax — far strlen (096e asm 0x9bf;
    /// hh16_1000.rs:54, landed as hh16_1110::strlen_15dc).
    fn strlen_1000_15dc(&mut self, s: Far) -> u16;

    // ---- seg-10a8 menu family (landed twins in crate::hh16_10a8) ----
    /// `push pad; push ds; push name_off; push base; push menu far;
    /// lcall 10a8:0afe` — append the DGROUP `name` under `base`
    /// (06be's eleven sites, asm 0x6e0..0x7b2; the +0x10 pad word is
    /// unread by the callee; hh16_10a8.rs:948).
    fn menu_append_a8_0afe(&mut self, menu: Far, base: u16, name: Far, pad: u16);
    /// `push id32 (dword); push menu far; lcall 10a8:0bdb` — insert a
    /// disabled command (08f5 asm 0x91c; hh16_10a8.rs:994).
    fn menu_insert_a8_0bdb(&mut self, menu: Far, id32: i32);
    /// `push check; push id (dword); push menu far; lcall 10a8:0b85` —
    /// CheckMenuItem (08f5 asm 0x93e; hh16_10a8.rs:977).
    fn menu_check_a8_0b85(&mut self, menu: Far, id: u32, check: u8);

    // ---- 07bf dispatch callees ----
    /// `lcall 10b0:0c3b` — re-run the active script (case 1 asm 0x7e8;
    /// landed twin crate::hh16_10b0::FUN_10b0_0c3b).
    fn script_rerun_10b0_0c3b(&mut self);
    /// `push far; lcall 1098:1118` — bounds + invalidate (case 3 asm
    /// 0x7f8; landed twin crate::hh16_1098::FUN_1098_1118; the arg is
    /// the cursor-object far stored at DGROUP 0x62d2).
    fn layer_invalidate_1098_1118(&mut self, obj: Far);
    /// `push out near; push obj far; lcall 1098:0e39` — build the
    /// dest/base rect into the ss out buffer (cases 4/7/8 asm 0x810/
    /// 0x83d/0x876; seam law hh16_1020_1018.rs:400).
    fn rect_build_1098_0e39(&mut self, obj: Far, out: Far);
    /// `lcall 1020:0c15` with the ss buffer near-ptr (case 4 asm
    /// 0x81d; landed seam `paint_0c15`, hh16_10f0.rs:508).
    fn paint_flush_1020_0c15(&mut self, arg: Far);
    /// `push r2 far; push r1 far; push spt far; push dst far;
    /// lcall 1098:1eca` — equal-extents blt (case 7 asm 0x85f; landed
    /// twin crate::hh16_1098::FUN_1098_1eca).
    fn blt_equal_1098_1eca(&mut self, dst: Far, spt: Far, r1: Far, r2: Far);
    /// `lcall 10e0:0e17` — zero-arg form (cases 1 asm 0x7e3 and 10 asm
    /// 0x8a2; 10e0 band is wave-34 lane 6's unemitted census seam).
    fn anim_10e0_e17(&mut self);
    /// `push d; push c; push b; push a; lcall 10e0:0e17` — four-far
    /// form (case 8 asm 0x898; a/b are the ss buffer, c the 0x62d2
    /// cursor far, d the 0x6312 screen far).
    fn anim_10e0_e17_4f(&mut self, a: Far, b: Far, c: Far, d: Far);
    /// `lcall 10f0:6b4e` — overlay flush, zero args (case 5 asm 0x828;
    /// 10f0 band census seam).
    fn overlay_10f0_6b4e(&mut self);

    // ---- 0b64/0b8a 10f0 forwarders ----
    /// `push c; push b; push a; lcall 10f0:31ed` — stage attach (0b64
    /// asm 0xb7e; 10f0 band census seam, twin 31ed↔315a).
    fn attach_10f0_31ed(&mut self, a: u16, b: u16, c: u16);
    /// `push x; lcall 10f0:501b` → dx:ax (0b8a asm 0xbad; 10f0 band
    /// census seam, twin 501b↔4f2b).
    fn stage_10f0_501b(&mut self, x: u16) -> Far;

    // ---- 1060 panel-module imports ----
    /// `FUN_1060_0042` text-record variant (096e asm 0x9de; shared
    /// callee of hh16_10f0.rs:744's `panel_create_0042` — this site
    /// pushes 24 bytes: h far@+6, id=−1@+0xa, str far@+0xc, len
    /// dword@+0x10, w@+0x14/0x16/0x18, 0 dword@+0x1a).
    #[allow(clippy::too_many_arguments)]
    fn fwd_1060_0042(
        &mut self,
        h: Far,
        id: i16,
        s: Far,
        len: u32,
        wa: u16,
        wc: u16,
        we: u16,
        zero: u32,
    );
    /// `FUN_1060_0313(h far, src far)` (0ad7 asm 0xb21).
    fn fwd_1060_0313(&mut self, h: Far, src: Far);
    /// `FUN_1060_0684(p far, v dword)` (0bba asm 0xbdd).
    fn fwd_1060_0684(&mut self, p: Far, v: u32);
    /// `FUN_1060_0856(p far, v dword)` (0be8 asm 0xc0b).
    fn fwd_1060_0856(&mut self, p: Far, v: u32);
    /// `FUN_1060_0905(h far)` → dx:ax — panel free (0c16 asm 0xc34;
    /// shared callee of hh16_10f0.rs:759 `panel_free_0905`).
    fn panel_free_0905(&mut self, h: Far) -> Far;
    /// `FUN_1060_0929` 28-byte site shape (0c7f asm 0xcbb): h far@+6,
    /// words@+0xa/0xc, dwords@+0xe/0x12, words@+0x16..0x1c, dword@+0x1e.
    #[allow(clippy::too_many_arguments)]
    fn fwd_1060_0929(
        &mut self,
        h: Far,
        a: u16,
        b: u16,
        c: u32,
        d: u32,
        e: u16,
        f: u16,
        g: u16,
        i: u16,
        j: u32,
    );
    /// `FUN_1060_0b02(p far, v dword, w)` → ax (0cc7 asm 0xcec).
    fn fwd_1060_0b02(&mut self, p: Far, v: u32, w: u16) -> u16;
    /// `FUN_1060_0caa(p far, dword far-pair, dword)` → dx:ax — the
    /// shared record-setter (0d01 asm 0xd2c passes (dst, src far, tag
    /// dword) and ignores the result; 0dbb asm 0xde1 forwards (p,
    /// dword, dword) and returns it — the +0xa dword is far-typed per
    /// 0d01's null check).
    fn fwd_1060_0caa(&mut self, p: Far, src: Far, tag: u32) -> Far;
    /// `FUN_1060_0cc3(p far, a dword, w×3, b byte)` (0df7 asm 0xe26).
    #[allow(clippy::too_many_arguments)]
    fn fwd_1060_0cc3(&mut self, p: Far, a: u32, w1: u16, w2: u16, w3: u16, b: u8);
    /// `FUN_1060_0d89(p far, a dword, w×3)` (0f61 asm 0xf8c).
    fn fwd_1060_0d89(&mut self, p: Far, a: u32, w1: u16, w2: u16, w3: u16);
    /// `FUN_1060_0e88(p far, a dword, b dword)` → dx:ax (0e32 asm 0xe58).
    fn fwd_1060_0e88(&mut self, p: Far, a: u32, b: u32) -> Far;
    /// `FUN_1060_0f29(p far, a/b/c dwords)` (0e6e asm 0xe9a).
    fn fwd_1060_0f29(&mut self, p: Far, a: u32, b: u32, c: u32);
    /// `FUN_1060_0f8f` 28-byte site shape (0ea6 asm 0xee2; shared
    /// callee of hh16_10f0.rs `panel_animate_0f8f`).
    #[allow(clippy::too_many_arguments)]
    fn fwd_1060_0f8f(
        &mut self,
        h: Far,
        a: u16,
        b: u16,
        c: u32,
        d: u32,
        e: u16,
        f: u16,
        g: u16,
        i: u16,
        j: u32,
    );
    /// `FUN_1060_1bed(h far, w, w, dword, dword)` (0eee asm 0xf1a;
    /// shared callee of hh16_10f0.rs `panel_scroll_1bed`).
    fn fwd_1060_1bed(&mut self, h: Far, a: u16, b: u16, c: u32, d: u32);
    /// `FUN_1060_1dbd(h far, w, w, w, dword, dword)` (0f26 asm 0xf55;
    /// shared callee of hh16_10f0.rs `panel_erase_1dbd`, same shape).
    #[allow(clippy::too_many_arguments)]
    fn panel_erase_1dbd(&mut self, h: Far, w: u16, x: u16, y: u16, a: u32, b: u32);
    /// `FUN_1060_2269(h far, w, w, w)` → ax (0ff3 asm 0x101d; shared
    /// callee of hh16_10f0.rs `panel_geom_2269` — this site pushes 3
    /// trailing words).
    fn fwd_1060_2269(&mut self, h: Far, a: u16, b: u16, c: u16) -> u16;
    /// `FUN_1060_22c3(h far, a dword, b dword)` (1031 asm 0x1057;
    /// shared callee of hh16_10f0.rs `panel_bounds_22c3`).
    fn fwd_1060_22c3(&mut self, h: Far, a: u32, b: u32);
    /// `FUN_1060_26f9(h far, a dword, b dword)` → dx:ax (1063 asm 0x1089).
    fn fwd_1060_26f9(&mut self, h: Far, a: u32, b: u32) -> Far;
    /// `FUN_1060_2781(h far, w)` → dx:ax (109f asm 0x10c0).
    fn fwd_1060_2781(&mut self, h: Far, w: u16) -> Far;
    /// `FUN_1060_2834(h far)` → dx:ax (10d6 asm 0x10f4).
    fn fwd_1060_2834(&mut self, h: Far) -> Far;
    /// `FUN_1060_2a45(h far)` → dx:ax (110a asm 0x1128).
    fn fwd_1060_2a45(&mut self, h: Far) -> Far;
    /// `FUN_1060_2adf(h far)` → dx:ax (113e asm 0x115c).
    fn fwd_1060_2adf(&mut self, h: Far) -> Far;
    /// `FUN_1060_2d4e(h far, a dword)` → al (1172 asm 0x1194).
    fn fwd_1060_2d4e(&mut self, h: Far, a: u32) -> u16;
    /// `FUN_1060_2fcc(h far, a dword)` (11a8 asm 0x11ca).
    fn fwd_1060_2fcc(&mut self, h: Far, a: u32);
    /// `FUN_1060_30b4(h far, a dword, b word)` — stage mode set (11d6
    /// asm 0x11fb; shared callee of hh16_10f0.rs `stage_mode_30b4`).
    fn stage_mode_30b4(&mut self, h: Far, a: u32, b: u16);
    /// `FUN_1060_3686(h far)` → dx:ax (1207 asm 0x1225).
    fn fwd_1060_3686(&mut self, h: Far) -> Far;
    /// `FUN_1060_36a6(h far, a dword)` (123b asm 0x125d).
    fn fwd_1060_36a6(&mut self, h: Far, a: u32);
    /// `FUN_1060_370a(h far, a dword, b dword, w)` (1269 asm 0x1291).
    fn fwd_1060_370a(&mut self, h: Far, a: u32, b: u32, w: u16);
    /// `FUN_1060_39c9(h far, a dword, b dword, w)` (129d asm 0x12c5).
    fn fwd_1060_39c9(&mut self, h: Far, a: u32, b: u32, w: u16);
    /// `FUN_1060_3c24(h far, a dword, w→movsx dword, w, w)` → dx:ax
    /// (12d1 asm 0x1300; the +0xa word is sign-extended before push).
    fn fwd_1060_3c24(&mut self, h: Far, a: u32, b: i32, c: u16, d: u16) -> Far;
    /// `FUN_1060_3d5e(h far, w→movsx dword, a dword, b dword)` → dx:ax
    /// (1316 asm 0x1343; the +0xa word is sign-extended before push).
    fn fwd_1060_3d5e(&mut self, h: Far, w: i32, a: u32, b: u32) -> Far;
    /// `FUN_1060_3de1(h far, w, w)` (1359 asm 0x137d).
    fn fwd_1060_3de1(&mut self, h: Far, a: u16, b: u16);
    /// `FUN_1060_3e03(h far, a dword, b dword)` (1389 asm 0x13af).
    fn fwd_1060_3e03(&mut self, h: Far, a: u32, b: u32);
    /// `FUN_1060_3e56(h far, a dword, b dword)` (13bb asm 0x13e1).
    fn fwd_1060_3e56(&mut self, h: Far, a: u32, b: u32);
    /// `FUN_1060_4116(h far)` → al (13ed asm 0x140b).
    fn fwd_1060_4116(&mut self, h: Far) -> u16;
    /// `FUN_1060_415b(h far, a dword, b dword)` (141f asm 0x1445).
    fn fwd_1060_415b(&mut self, h: Far, a: u32, b: u32);
    /// `FUN_1060_4675(h far, w, w)` (1451 asm 0x1475).
    fn fwd_1060_4675(&mut self, h: Far, a: u16, b: u16);
    /// `FUN_1060_482a(h far)` (1481 asm 0x149f).
    fn fwd_1060_482a(&mut self, h: Far);
    /// `FUN_1060_483f(h far)` → al (14ab asm 0x14c9).
    fn fwd_1060_483f(&mut self, h: Far) -> u16;
    /// `FUN_1060_4856(h far, w, w)` (14dd asm 0x1501).
    fn fwd_1060_4856(&mut self, h: Far, a: u16, b: u16);
    /// `FUN_1060_4c63(h far, w×4, the DGROUP 0x1498 far)` → dx:ax (150d
    /// asm 0x153f; shared callee of hh16_10f0.rs `panel_mode_4c63` —
    /// this site pushes the 0x1498 far last, callee +0x12).
    #[allow(clippy::too_many_arguments)]
    fn fwd_1060_4c63(&mut self, h: Far, a: u16, b: u16, c: u16, d: u16, far_1498: Far) -> Far;
}

// ── helpers (the binary's byte order / 16-bit offset arithmetic) ──

/// Same-segment 16-bit offset add (`add ax,dx` / `add bx,ax`; the
/// `add word …` never carries into the segment).
fn plus(f: Far, delta: u16) -> Far {
    Far { off: f.off.wrapping_add(delta), seg: f.seg }
}

fn ld16(api: &mut dyn Seg10f8Api, p: Far) -> u16 {
    u16::from_le_bytes([api.ld8(p), api.ld8(plus(p, 1))])
}
fn st16(api: &mut dyn Seg10f8Api, p: Far, v: u16) {
    api.st8(p, v as u8);
    api.st8(plus(p, 1), (v >> 8) as u8);
}

/// Read a stored far word-pair ({off, seg}) as a [`Far`].
fn far_ptr(api: &mut dyn Seg10f8Api, p: Far) -> Far {
    Far { off: ld16(api, p), seg: ld16(api, plus(p, 2)) }
}

/// `FUN_10f8_0000` — the roster block size in bytes
/// (hh16_raw.c:34491-34514; asm 0x0000-0x0020; UNLOCK
/// unlock_raw.c:34284): `mov ax,[bp+6]; inc ax; shl ax,2; add ax,4;
/// xor dx,dx` — all 16-bit ops with the high word zeroed, so the
/// result is the u16 wrap of `(n+1)*4+4` as a u32.
pub fn roster_size_0000(_api: &mut dyn Seg10f8Api, n: u16) -> u32 {
    let v = n.wrapping_add(1).wrapping_shl(2).wrapping_add(4);
    v as u32
}

/// `FUN_10f8_0021` — make a roster of `n` slots
/// (hh16_raw.c:34516-34539; asm 0x0021-0x0087; UNLOCK :34309):
/// allocate the cell with 10a8:04ae(roster_size_0000(n)) (asm 0x002f
/// near call + 0x0049 lcall, 2+4-byte cleanups), store the block far
/// through the cell, block+2 = n (capacity; count untouched), entry n
/// (block+4n+4) = 0xffff sentinel dword, return the cell.
pub fn roster_new_0021(api: &mut dyn Seg10f8Api, n: u16) -> Far {
    let size = roster_size_0000(api, n); // push n; call 0000 (asm 0x0037-0x003c)
    let cell = api.alloc_a8_04ae(size).unwrap_or(Far::NULL); // asm 0x0045-0x004e
    if cell == Far::NULL {
        // fault-guard: the binary stores through the null cell here
        // (les bx,[bp-0xa]; les bx,es:[bx] would fault) — marked per
        // the hh16_1098.rs:53 law.
        return cell;
    }
    let block = far_ptr(api, cell); // les bx,[bp-0xa]; les bx,es:[bx] (asm 0x0057-0x005c)
    st16(api, plus(block, 2), n); // mov word es:[bx+2], si (asm 0x005d)
    // entry n = the dword at block+4n+4 (asm 0x0061-0x0079)
    let tail = plus(plus(block, n.wrapping_shl(2)), 4);
    st16(api, tail, 0xffff); // mov word es:[bx+4], 0xffff (asm 0x0074)
    st16(api, plus(tail, 2), 0xffff); // mov word es:[bx+6], 0xffff (asm 0x006e)
    cell
}

/// `FUN_10f8_0324` — dispose a roster
/// (hh16_raw.c:34571-34587; asm 0x0324-0x035a; UNLOCK :34364): if the
/// far is non-zero, free the block (`roster_free_02b6`, asm 0x0342
/// near call) then dispose the handle (`mem_free_0ddd`, asm 0x034f
/// lcall → 1120:0ddd, fixup src 0x0350).
pub fn roster_dispose_0324(api: &mut dyn Seg10f8Api, p: Far) {
    if (p.off | p.seg) != 0 {
        // cmp dword [bp+6],0 / je 0x357 (asm 0x0335-0x033a)
        api.roster_free_02b6(p); // asm 0x033c-0x0346
        api.mem_free_0ddd(p); // asm 0x0349-0x0354
    }
}

/// `FUN_10f8_03f4` — nearest free slot
/// (hh16_raw.c:34633-34670; asm 0x03f4-0x048b; UNLOCK :34426): `cell`
/// → block = the far stored at the cell (asm 0x0408-0x040d); the
/// ENTRIES ARRAY is the far stored at block+0/+2 (asm 0x0447-0x0458
/// pushes `{block[0]+8i+0xa, block[2]}`) and the count word sits at
/// block+6 (asm 0x040e). bound = min(count+1, 0xff) (signed); walk i
/// in 1..bound, and when `order[i] == i` (byte == word), score the
/// entry with 0371; a strictly smaller signed distance (cwde + `jge`)
/// takes the slot. Returns 0xffff when nothing qualified.
pub fn nearest_slot_03f4(api: &mut dyn Seg10f8Api, cell: Far, color: Far, order: Far) -> u16 {
    let block = far_ptr(api, cell); // les bx,[bp+6]; les bx,es:[bx] (asm 0x0408-0x040d)
    let array = far_ptr(api, block); // mov ax,es:[bx] / push es:[bx+2] (asm 0x0444-0x0458)
    let mut bound = (ld16(api, plus(block, 6)).wrapping_add(1)) as i16; // asm 0x040e-0x0413
    let mut best_dist: i32 = 0x7d00; // mov dword [bp-8], 0x7d00 (asm 0x0415)
    let mut best_idx: u16 = 0xffff; // mov word [bp-4], 0xffff (asm 0x041d)
    if bound >= 0x100 {
        bound = 0xff; // cmp di,0x100 / jl / mov di,0xff (asm 0x0422-0x0428)
    }
    let mut i: u16 = 1; // mov si,1 (asm 0x042b)
    while (i as i16) < bound {
        // cmp si,di / jl (asm 0x047c-0x047e)
        if (api.ld8(plus(order, i)) as u16) == i {
            // mov al,es:[bx]; mov ah,0; cmp ax,si (asm 0x0430-0x043c)
            let entry = plus(plus(array, i.wrapping_shl(3)), 0xa); // asm 0x0447-0x0458
            let d = api.color_dist_0371(entry, color) as i16 as i32; // cwde (asm 0x0459-0x0462)
            if d < best_dist {
                // cmp eax,[bp-8] / jge (asm 0x0466-0x046e)
                best_dist = d; // asm 0x0470-0x0474
                best_idx = i; // mov [bp-4], si (asm 0x0478)
            }
        }
        i = i.wrapping_add(1); // inc si (asm 0x047b)
    }
    best_idx // mov ax,[bp-4] (asm 0x0480)
}

/// `FUN_10f8_0521` — invert a 256-byte LUT
/// (hh16_raw.c:34707-34723; asm 0x0521-0x0552; UNLOCK :34500): for i in
/// 0..0x100 (signed `jl`, dx is the counter): `dst[src[i]] = i`.
pub fn invert_lut_0521(api: &mut dyn Seg10f8Api, src: Far, dst: Far) {
    let mut i: u16 = 0; // xor dx,dx (asm 0x0532)
    while (i as i16) < 0x100 {
        // cmp dx,0x100 / jl (asm 0x0549-0x054d)
        let v = api.ld8(plus(src, i)); // mov al,es:[bx] (asm 0x0536-0x053e)
        api.st8(plus(dst, v as u16), i as u8); // mov byte es:[bx], dl (asm 0x0540-0x0545)
        i = i.wrapping_add(1); // inc dx (asm 0x0548)
    }
}

/// `FUN_10f8_0553` — reorder the palette slots
/// (hh16_raw.c:34725-34753; asm 0x0553-0x05e3; UNLOCK :34518): the
/// ENTRIES ARRAY is the far stored at `block`+0/+2 (asm 0x0577-0x058b
/// pushes `{block[0]+8i+0xa, block[2]}`). Pack the 256 6-byte slot
/// records (entry i at array+8i+0xa) into a 0x600-byte ss local
/// (6-byte stride), then scatter slot `order[i]` ← pack[i].
pub fn reorder_slots_0553(api: &mut dyn Seg10f8Api, block: Far, order: Far) {
    let array = far_ptr(api, block); // les bx,[bp+6]; mov ax,es:[bx] / push es:[bx+2] (asm 0x0577-0x058b)
    let buf = api.frame_local(0x600); // mov ax,0x600 stkchk; lea dx,[bp-0x602] (asm 0x055d-0x056f)
    let mut i: u16 = 0; // xor si,si (asm 0x0566)
    while (i as i16) < 0x100 {
        // cmp si,0x100 / jl (asm 0x0595-0x0599)
        let src = plus(plus(array, i.wrapping_shl(3)), 0xa); // asm 0x0577-0x058b
        let dst = plus(buf, i * 6); // imul ax,ax,6; add ax,dx (asm 0x056a-0x0573)
        api.rtl_copy_480f(dst, src, 6); // mov cx,6; lcall 480f (asm 0x058c-0x058f)
        i = i.wrapping_add(1); // inc si (asm 0x0594)
    }
    let mut i: u16 = 0; // xor si,si (asm 0x059b)
    while (i as i16) < 0x100 {
        // cmp si,0x100 / jl (asm 0x05d6-0x05da)
        let slot = api.ld8(plus(order, i)) as u16; // mov dl,es:[bx] (asm 0x05aa-0x05af)
        let dst = plus(plus(array, slot.wrapping_shl(3)), 0xa); // asm 0x05a2-0x05bf
        let src = plus(buf, i * 6); // imul ax,ax,6; add ax,dx (asm 0x05c0-0x05c9)
        api.rtl_copy_480f(dst, src, 6); // mov cx,6; lcall 480f (asm 0x05cd-0x05d0)
        i = i.wrapping_add(1); // inc si (asm 0x05d5)
    }
}

/// `FUN_10f8_1555` — build the animation record/handler table
/// (hh16_raw.c:34816-34929; asm 0x1555-0x1887; UNLOCK :34609): allocate
/// 0xc4 bytes with 10a8:060b (asm 0x1567-0x156e, fixup src 0x156e),
/// store 49 far entries — 48 in-segment handlers ([`ANIM_HANDLERS`],
/// each entry a kind-5 offset patch + kind-2 selector patch into
/// {off, SEL_10F8}) and the tail {0x6b, SEL_1090} (fixups src 0x1872
/// kind-2 tf=4 / 0x1879 kind-5) — and return the handle (asm 0x187b).
pub fn anim_record_table_1555(api: &mut dyn Seg10f8Api) -> Far {
    let cell = api.alloc_a8_060b(0xc4).unwrap_or(Far::NULL); // push 0xc4; lcall 060b (asm 0x1567-0x156e)
    if cell == Far::NULL {
        // fault-guard: the binary stores the table through the null
        // cell here (les bx,[bp-6]; 26 c7 47 02 … would fault) —
        // marked per the hh16_1098.rs:53 law.
        return cell;
    }
    for (i, &off) in ANIM_HANDLERS.iter().enumerate() {
        // entries 0..47 at cell+4i (asm 0x157e-0x1866 store pairs)
        st16(api, plus(cell, (i as u16) * 4), off);
        st16(api, plus(cell, (i as u16) * 4 + 2), SEL_10F8);
    }
    // entry 48 at cell+0xc0: {0x6b, SEL_1090} (asm 0x186d-0x187a)
    st16(api, plus(cell, 0xc0), 0x6b);
    st16(api, plus(cell, 0xc2), SEL_1090);
    cell
}

/// `FUN_10f8_1888` — free an image buffer
/// (hh16_raw.c:34931-34949; asm 0x1888-0x18aa; UNLOCK :34724): tail
/// call to 1120:0833 (asm 0x189f lcall, fixup src 0x18a0).
pub fn free_image_1888(api: &mut dyn Seg10f8Api, p: Far) {
    api.free_1120_0833(p);
}

// ═══════════════════════════════════════════════════════════════════
// Wave-34 — the 54 Ghidra-unemitted bodies (asm-only ports; the
// disassembly is the spec, HH16.EXE/UNLOCK.EXE raw-identical cites)
// ═══════════════════════════════════════════════════════════════════

/// `FUN_10f8_0088` — roster find by value (asm 0x0088-0x00f0): walk
/// `count` entries (signed `jg` loop, cx from 0), entry `i` dword at
/// block+4i+4; a zero dword never matches (asm 0x00c1 `je`), a match
/// returns i, exhaustion returns 0xffff. Args: (cell far, value dword)
/// — 8 pushed bytes, `call 0088` sites at 0x0111/0x020d.
pub fn roster_find_0088(api: &mut dyn Seg10f8Api, cell: Far, value: u32) -> u16 {
    let block = far_ptr(api, cell); // les bx,[bp+6]; les bx,es:[bx] (asm 0x00a6)
    let mut cx: u16 = 0; // xor cx,cx (asm 0x00a2)
    loop {
        if (ld16(api, block) as i16) <= (cx as i16) {
            // cmp word es:[bx],cx; jg exits (asm 0x00e2-0x00e5)
            break;
        }
        let e = plus(plus(block, cx.wrapping_shl(2)), 4);
        let entry = u32::from(ld16(api, e)) | (u32::from(ld16(api, plus(e, 2))) << 16);
        // asm 0x00b3-0x00c1: entry dword → [bp-6]; zero entries skip
        if entry != 0 && entry == value {
            return cx; // mov ax,cx; retf (asm 0x00d2-0x00da)
        }
        cx = cx.wrapping_add(1); // inc cx (asm 0x00db)
    }
    0xffff // mov ax,0xffff (asm 0x00e7)
}

/// `FUN_10f8_00f1` — roster append (asm 0x00f1-0x01eb): find first;
/// present → return its index. Absent and count==capacity → resize:
/// di = capacity + 0xa, `realloc_a8_03b1(cell, 0000(di))` (asm
/// 0x0154, fixup src 0x155 → 10a8:03b1), abort the resize on the
/// 1120:0284 error word (asm 0x015c) — then capacity=di, zero entry
/// [di−10] (asm 0x017c, the first new slot) and the 0xffff sentinel
/// dword at entry [di] (asm 0x0195). Shared tail (asm 0x01a1): a
/// still-full roster returns 0xffff; else entries[count]=value,
/// count++, return the old count.
pub fn roster_append_00f1(api: &mut dyn Seg10f8Api, cell: Far, value: u32) -> u16 {
    let si = roster_find_0088(api, cell, value); // push args; call 0x88 (asm 0x0111)
    if si != 0xffff {
        return si; // jne 0x1e4 (asm 0x011c)
    }
    let block = far_ptr(api, cell);
    if ld16(api, block) == ld16(api, plus(block, 2)) {
        // cmp count, capacity (asm 0x012f)
        let di = ld16(api, plus(block, 2)).wrapping_add(0xa); // mov ax,[bx+2]; add ax,0xa (asm 0x013b)
        let size = roster_size_0000(api, di);
        api.realloc_a8_03b1(cell, size); // asm 0x014c-0x0159
        if api.mem_error_0284() != 0 {
            // lcall 1120:0284; or ax,ax; jne 0x1a1 (asm 0x015c-0x0163)
            if ld16(api, block) == ld16(api, plus(block, 2)) {
                return 0xffff; // asm 0x01b6
            }
        } else {
            st16(api, plus(block, 2), di); // capacity = di (asm 0x016b)
            let first_new = block.off.wrapping_add(di.wrapping_shl(2)).wrapping_sub(0x24);
            st16(api, Far { off: first_new, seg: block.seg }, 0); // es:[bx-0x24] (asm 0x0182)
            st16(api, Far { off: first_new + 2, seg: block.seg }, 0); // es:[bx-0x22] (asm 0x017c)
            let tail = plus(plus(block, di.wrapping_shl(2)), 4);
            st16(api, tail, 0xffff); // es:[bx+4] (asm 0x019b)
            st16(api, plus(tail, 2), 0xffff); // es:[bx+6] (asm 0x0195)
        }
    }
    let count = ld16(api, block); // asm 0x01a7
    if count == ld16(api, plus(block, 2)) {
        return 0xffff; // still full (asm 0x01b0-0x01b9)
    }
    st16(api, block, count.wrapping_add(1)); // inc word es:[bx] (asm 0x01c4)
    let e = plus(plus(block, count.wrapping_shl(2)), 4);
    st16(api, e, (value & 0xffff) as u16); // es:[bx+4] = dx (asm 0x01e0)
    st16(api, plus(e, 2), (value >> 16) as u16); // es:[bx+6] = ax (asm 0x01dc)
    count // mov ax,si (asm 0x01e4)
}

/// `FUN_10f8_01ec` — roster remove by value (asm 0x01ec-0x02b5): find;
/// miss → done. Zero entry[i] (asm 0x022c), then scan di from i while
/// CAPACITY > di (asm 0x029e compares block+2, not count): a nonzero
/// entry[di+1] shifts down into entry[di] and its old slot zeroes
/// (asm 0x0254-0x0291); zero slots are skipped. Finally count−− (asm
/// 0x02aa). Returns nothing (ax is scratch at every retf path).
pub fn roster_remove_01ec(api: &mut dyn Seg10f8Api, cell: Far, value: u32) {
    let i = roster_find_0088(api, cell, value); // push args; call 0x88 (asm 0x020d)
    if i == 0xffff {
        return; // je 0x2ad (asm 0x021a)
    }
    let block = far_ptr(api, cell);
    let e = plus(plus(block, i.wrapping_shl(2)), 4);
    st16(api, e, 0); // zero entry[i] (asm 0x022c-0x0232)
    st16(api, plus(e, 2), 0);
    let cap = ld16(api, plus(block, 2));
    let mut di = i; // mov di,[bp-4] (asm 0x0238)
    while (cap as i16) > (di as i16) {
        // cmp word es:[bx+2],di; jg (asm 0x029e)
        let cur = plus(plus(block, di.wrapping_shl(2)), 4);
        let nxt = plus(cur, 4);
        let next = u32::from(ld16(api, nxt)) | (u32::from(ld16(api, plus(nxt, 2))) << 16);
        if next != 0 {
            // asm 0x024a-0x0252: read entry[di+1] first, then shift
            let lo = ld16(api, nxt);
            let hi = ld16(api, plus(nxt, 2));
            st16(api, cur, lo); // entry[di] = entry[di+1] (asm 0x0276)
            st16(api, plus(cur, 2), hi);
            st16(api, nxt, 0); // entry[di+1] = 0 (asm 0x028b)
            st16(api, plus(nxt, 2), 0);
        }
        di = di.wrapping_add(1); // inc di (asm 0x0297)
    }
    let count = ld16(api, block).wrapping_sub(1);
    st16(api, block, count); // dec count (asm 0x02aa)
}

/// `FUN_10f8_06be` — menu strings install (asm 0x06be-0x07be): eleven
/// identical `menu_append_a8_0afe(menu, base, DGROUP name, pad)` calls
/// (asm 0x06d3-0x07b7, each `add sp,0xc`; fixups src 0x6e1..0x7b3 all
/// → 10a8:0afe) with the string/pad pairs below. Args: (menu far, base
/// word); the base word rides in si (asm 0x06d0).
pub fn menu_strings_install_06be(api: &mut dyn Seg10f8Api, menu: Far, base: u16) {
    use dgroup_hh16 as dg;
    const CALLS: [(u16, u16); 11] = [
        (0x31, dg::S_3234),
        (0x00, dg::S_3243),
        (0x32, dg::S_3245),
        (0x33, dg::S_3254),
        (0x34, dg::S_327B),
        (0x00, dg::S_32A4),
        (0x35, dg::S_32A6),
        (0x36, dg::S_32BC),
        (0x00, dg::S_32D4),
        (0x00, dg::S_32D6),
        (0x00, dg::S_32E9),
    ];
    for &(pad, str_off) in &CALLS {
        api.menu_append_a8_0afe(menu, base, dgroup(str_off), pad);
    }
}

/// `FUN_10f8_07bf` — the menu dispatch switch (asm 0x07bf-0x08de):
/// `bx = arg − 1; if bx > 0xa → al=0` (asm 0x07d1-0x07d8), then the
/// 11-word near jump table at cs:0x8df (classified data) — case targets
/// 7e3/8cd/7f0/803/828/8cd/830/869/8cd/8a2/8ba. Returns al (0/1).
/// Case 10 (asm 0x8a2) calls `anim_10e0_e17` then FALLS THROUGH into
/// the 0x8a7 flag toggle — ported verbatim.
pub fn menu_dispatch_07bf(api: &mut dyn Seg10f8Api, sel: u16) -> u8 {
    use dgroup_hh16 as dg;
    let idx = sel.wrapping_sub(1); // mov bx,[bp+6]; dec bx (asm 0x07d1)
    if idx > 0xa {
        return 0; // ja 0x8cd (asm 0x07d8)
    }
    match idx {
        0 => {
            // 0x7e3: two zero-arg calls → true
            api.anim_10e0_e17(); // lcall 10e0:0e17 (fixup src 0x7e4)
            api.script_rerun_10b0_0c3b(); // lcall 10b0:0c3b (fixup src 0x7e9)
            1
        }
        1 | 5 | 8 => 0, // table words 0x8cd for sels 2/6/9 (asm 0x08cd)
        2 => {
            // 0x7f0: push DGROUP:0x62d2 far; lcall 1098:0x1118
            api.layer_invalidate_1098_1118(dgroup(dg::CURSOR_PTR_62D2));
            1
        }
        3 => {
            // 0x803: rect build into the ss buffer, then paint flush
            let buf = api.frame_local(0xa); // the [bp-0xa] ss local
            api.rect_build_1098_0e39(dgroup(dg::BUF_6316), buf); // asm 0x0810
            api.paint_flush_1020_0c15(buf); // asm 0x081d
            1
        }
        4 => {
            // 0x828: overlay flush
            api.overlay_10f0_6b4e();
            1
        }
        6 => {
            // 0x830: rect build + equal-extents blt
            let buf = api.frame_local(0xa);
            api.rect_build_1098_0e39(dgroup(dg::BUF_6316), buf); // asm 0x083d
            api.blt_equal_1098_1eca(buf, buf, dgroup(dg::CURSOR_PTR_62D2), dgroup(dg::BUF_6316));
            1
        }
        7 => {
            // 0x869: rect build (SCREEN) + 10e0:0e17 four-far form
            let buf = api.frame_local(0xa);
            api.rect_build_1098_0e39(dgroup(dg::SCREEN_6312), buf); // asm 0x0876
            api.anim_10e0_e17_4f(buf, buf, dgroup(dg::CURSOR_PTR_62D2), dgroup(dg::SCREEN_6312));
            1
        }
        9 => {
            // 0x8a2: e17, then FALLS INTO 0x8a7's toggle of FLAG_893E
            api.anim_10e0_e17();
            toggle(api, dgroup(dg::FLAG_893E));
            1
        }
        10 => {
            // 0x8ba: toggle FLAG_71CE
            toggle(api, dgroup(dg::FLAG_71CE));
            1
        }
        _ => unreachable!("idx > 0xa returned above"),
    }
}

/// The `cmp byte/ jne / mov ax,1.. / mov [addr],al` toggle idiom (asm
/// 0x08a7-0x08b5 / 0x08ba-0x08c8): new = (old == 0).
fn toggle(api: &mut dyn Seg10f8Api, p: Far) {
    let v = if api.ld8(p) == 0 { 1 } else { 0 };
    api.st8(p, v);
}

/// `FUN_10f8_08f5` — animation menu install (asm 0x08f5-0x0949): with
/// n = the movsx DGROUP count word 0x3232 (asm 0x0906), insert menu
/// command 100n+0xa disabled (`menu_insert_a8_0bdb`, asm 0x091c →
/// 10a8:0bdb) and check command 100n+0xb per the DGROUP 0x71ce byte
/// (`menu_check_a8_0b85`, asm 0x093e → 10a8:0b85). Arg: menu far.
pub fn anim_menu_install_08f5(api: &mut dyn Seg10f8Api, menu: Far) {
    use dgroup_hh16 as dg;
    let n = ld16(api, dgroup(dg::COUNT_3232)) as i16; // movsx eax,word [0x3232]
    let id_a = (i32::from(n)) * 100 + 0xa; // imul eax,eax,0x64; add eax,0xa (asm 0x090c)
    api.menu_insert_a8_0bdb(menu, id_a); // asm 0x091c
    let check = api.ld8(dgroup(dg::FLAG_71CE)); // mov al,[0x71ce] (asm 0x0924)
    let id_b = (i32::from(n)) * 100 + 0xb; // asm 0x0932
    api.menu_check_a8_0b85(menu, id_b as u32, check); // asm 0x093e
}

/// `FUN_10f8_096e` — create a text animation record (asm 0x096e-0x0a13):
/// scope 0x958, h = `malloc_1000_415e(0x93)` (asm 0x098f); on success
/// tally −1 path: len = strlen(s) when s non-null else 0 (asm
/// 0x09b1-0x09ca), `fwd_1060_0042(h, −1, s, len, wa, wc, we, 0)` (asm
/// 0x09de, 24-byte block), tally −1 (asm 0x09e6 `dec dword ss:[0x10]`).
/// Returns h (dx:ax; 0:0 when the malloc failed — asm 0x099c `je`).
pub fn anim_096e(api: &mut dyn Seg10f8Api, s: Far, wa: u16, wc: u16, we: u16) -> Far {
    api.try_scope_1138_0000(SEL_10F8, 0x958); // asm 0x0986 (ax→SEL, bx→0x958)
    let h = api.malloc_1000_415e(0x93); // push 0x93; lcall (asm 0x098b)
    if h != Far::NULL {
        // or ax,dx; je 0x9f3 (asm 0x099c)
        let len = if s != Far::NULL {
            u32::from(api.strlen_1000_15dc(s)) // asm 0x09be → 1000:15dc
        } else {
            0 // xor ax,ax (asm 0x09c8)
        };
        api.fwd_1060_0042(h, -1, s, len, wa, wc, we, 0); // asm 0x09de → 1060:0x42
        api.tally_add(-1); // dec dword ss:[0x10] (asm 0x09e6)
    }
    h // dx:ax = h (asm 0x09f3-0x0a05)
}

/// `FUN_10f8_0a38` — invoke an object's slot-0 method (asm
/// 0x0a38-0x0ab2): scope 0xa22; null obj → done. `scope_scan_1138_030b
/// (obj, 0)` (asm 0x0a73 → 1138:030b), its ax joins the tally (asm
/// 0x0a7f `add dword ss:[0x10],eax`), then the indirect vtable call
/// `vcall_w3_slot0(obj)` (asm 0x0a92 `les bx,[bp-6]; les bx,es:[bx];
/// lcall es:[bx]` with (obj, 3) pushed). Returns nothing (ax scratch).
pub fn anim_0a38(api: &mut dyn Seg10f8Api, obj: Far) {
    api.try_scope_1138_0000(SEL_10F8, 0xa22); // asm 0x0a50 (ax→SEL, bx→0xa22)
    if obj != Far::NULL {
        // cmp dword [bp+6],0 (asm 0x0a55; the 0x0a5c re-copy re-tests
        // the same dword — one guard here)
        let n = api.scope_scan_1138_030b(obj, 0); // asm 0x0a73
        api.tally_add(i32::from(n)); // asm 0x0a7f
        api.vcall_w3_slot0(obj); // asm 0x0a92
    }
}

/// `FUN_10f8_0ad7` — clone a handle through 1060:0313 (asm
/// 0x0ad7-0x0b63): scope 0xac1; null src → 0:0. h = malloc(0x93) (asm
/// 0x0aff); on success `fwd_1060_0313(h, src)` (asm 0x0b21), tally −1
/// (asm 0x0b29 `sub ss:[0x10],1; sbb ss:[0x12],0`), return h; malloc
/// failure returns 0:0 (asm 0x0b51 `xor dx,ax`).
pub fn anim_0ad7(api: &mut dyn Seg10f8Api, src: Far) -> Far {
    api.try_scope_1138_0000(SEL_10F8, 0xac1); // asm 0x0aef
    if src == Far::NULL {
        return Far::NULL; // je 0xb51 (asm 0x0af9)
    }
    let h = api.malloc_1000_415e(0x93); // asm 0x0afe
    if h != Far::NULL {
        // or ax,dx; je 0xb3c (asm 0x0b0c)
        api.fwd_1060_0313(h, src); // asm 0x0b21
        api.tally_add(-1); // asm 0x0b29
    }
    h
}

/// `FUN_10f8_0b64` — stage attach forwarder (asm 0x0b64-0x0b89): three
/// pushed words tail-call `attach_10f0_31ed` (asm 0x0b7e, fixup src
/// 0x0b7f, twin 31ed↔315a). Void.
pub fn anim_0b64(api: &mut dyn Seg10f8Api, a: u16, b: u16, c: u16) {
    api.attach_10f0_31ed(a, b, c);
}

/// `FUN_10f8_0b8a` — stage query forwarder (asm 0x0b8a-0x0bb9): word
/// 0 → 0:0 (asm 0x0b9f), else `stage_10f0_501b(x)` (asm 0x0bad, twin
/// 501b↔4f2b); returns its dx:ax.
pub fn anim_0b8a(api: &mut dyn Seg10f8Api, x: u16) -> Far {
    if x == 0 {
        Far::NULL // xor dx,ax (asm 0x0ba3)
    } else {
        api.stage_10f0_501b(x)
    }
}

/// `FUN_10f8_0bba` — panel setter forwarder (asm 0x0bba-0x0be7): null
/// guard on the far (asm 0x0bcb), then `fwd_1060_0684(p, v)` (asm
/// 0x0bdd). Void.
pub fn anim_0bba(api: &mut dyn Seg10f8Api, p: Far, v: u32) {
    if p != Far::NULL {
        api.fwd_1060_0684(p, v);
    }
}

/// `FUN_10f8_0be8` — panel setter forwarder (asm 0x0be8-0x0c15):
/// 0bba's byte-identical twin modulo the call target (asm 0x0c0b →
/// 1060:0x856). Void.
pub fn anim_0be8(api: &mut dyn Seg10f8Api, p: Far, v: u32) {
    if p != Far::NULL {
        api.fwd_1060_0856(p, v);
    }
}

/// `FUN_10f8_0c16` — panel free (asm 0x0c16-0x0c49): null h → 0:0,
/// else `panel_free_0905(h)` and return its dx:ax (asm 0x0c34 →
/// 1060:0x905).
pub fn anim_0c16(api: &mut dyn Seg10f8Api, h: Far) -> Far {
    if h == Far::NULL {
        Far::NULL // xor dx,ax (asm 0x0c42)
    } else {
        api.panel_free_0905(h)
    }
}

/// `FUN_10f8_0c4a` — read a panel field (asm 0x0c4a-0x0c7e): null →
/// 0:0; else block = the far stored at cell+6 (asm 0x0c65 `les
/// bx,es:[bx+6]`) and the dword at block+0x21 is returned (asm 0x0c69,
/// dx=[+0x23] ax=[+0x21]).
pub fn anim_0c4a(api: &mut dyn Seg10f8Api, cell: Far) -> u32 {
    if cell == Far::NULL {
        return 0; // xor dx,ax (asm 0x0c77)
    }
    let block = far_ptr(api, plus(cell, 6)); // asm 0x0c62-0x0c65
    let lo = ld16(api, plus(block, 0x21));
    let hi = ld16(api, plus(block, 0x23));
    u32::from(lo) | (u32::from(hi) << 16)
}

/// `FUN_10f8_0c7f` — panel draw forwarder (asm 0x0c7f-0x0cc6): null
/// guard, then the raw 28-byte push image (h far@+6, words@+0xa/0xc,
/// dwords@+0xe/0x12, words@+0x16/0x18/0x1a/0x1c, dword@+0x1e) →
/// `fwd_1060_0929` (asm 0x0cbb). Void.
#[allow(clippy::too_many_arguments)]
pub fn anim_0c7f(
    api: &mut dyn Seg10f8Api,
    h: Far,
    a: u16,
    b: u16,
    c: u32,
    d: u32,
    e: u16,
    f: u16,
    g: u16,
    i: u16,
    j: u32,
) {
    if h != Far::NULL {
        api.fwd_1060_0929(h, a, b, c, d, e, f, g, i, j);
    }
}

/// `FUN_10f8_0cc7` — panel op forwarder (asm 0x0cc7-0x0d00): null →
/// ax=0 (asm 0x0cfb `xor ax,ax`), else `fwd_1060_0b02(p, v, w)` and
/// return its ax (asm 0x0ced → 1060:0xb02).
pub fn anim_0cc7(api: &mut dyn Seg10f8Api, p: Far, v: u32, w: u16) -> u16 {
    if p == Far::NULL {
        0
    } else {
        api.fwd_1060_0b02(p, v, w)
    }
}

/// `FUN_10f8_0d01` — init a 0x22-byte animation record (asm
/// 0x0d01-0x0dba): src far non-null → `fwd_1060_0caa(dst, src, tag)`
/// (asm 0x0d2c → 1060:0xcaa); null → the 17-word default record (asm
/// 0x0d45-0x0d95 ss template, `rep movsw` cx=0x11 into dst at asm
/// 0x0da9). Returns dst (dx:ax, asm 0x0dac).
pub fn anim_0d01(api: &mut dyn Seg10f8Api, dst: Far, src: Far, tag: u32) -> Far {
    if src != Far::NULL {
        // cmp dword [bp+0xa],0 (asm 0x0d15)
        api.fwd_1060_0caa(dst, src, tag);
    } else {
        // The ss template at [bp-0x24..-0x4], word order as stored (asm
        // 0x0d45-0x0d95), copied to dst by rep movsw — the observable
        // is dst's 17 words.
        const DEFAULT: [u16; 17] = [
            0x0000, 0x0000, 0x0000, 0xffff, 0xffff, 0xffff, 0x0000, 0x0009, 0x0000, 0x0000,
            0x0000, 0x0000, 0x0000, 0xffff, 0xffff, 0x0001, 0x0001,
        ];
        for (i, &w) in DEFAULT.iter().enumerate() {
            st16(api, plus(dst, (i as u16) * 2), w);
        }
    }
    dst
}

/// `FUN_10f8_0dbb` — record setter forwarder (asm 0x0dbb-0x0df6): null
/// → 0:0, else `fwd_1060_0caa(p, dword, dword)` (asm 0x0de1; the +0xa
/// dword is far-typed per 0d01's null check) and return its dx:ax.
pub fn anim_0dbb(api: &mut dyn Seg10f8Api, p: Far, src: Far, tag: u32) -> Far {
    if p == Far::NULL {
        Far::NULL // xor dx,ax (asm 0x0def)
    } else {
        api.fwd_1060_0caa(p, src, tag)
    }
}

/// `FUN_10f8_0df7` — panel op forwarder (asm 0x0df7-0x0e31): null
/// guard, then `(p far, a dword, w×3, byte)` → `fwd_1060_0cc3` (asm
/// 0x0e26, the trailing byte rides [bp+0x14] via `mov al; push ax`).
/// Void.
pub fn anim_0df7(api: &mut dyn Seg10f8Api, p: Far, a: u32, w1: u16, w2: u16, w3: u16, b: u8) {
    if p != Far::NULL {
        api.fwd_1060_0cc3(p, a, w1, w2, w3, b);
    }
}

/// `FUN_10f8_0e32` — panel op forwarder (asm 0x0e32-0x0e6d): null →
/// 0:0, else `fwd_1060_0e88(p, a, b)` → its dx:ax (asm 0x0e58).
pub fn anim_0e32(api: &mut dyn Seg10f8Api, p: Far, a: u32, b: u32) -> Far {
    if p == Far::NULL {
        Far::NULL // xor dx,ax (asm 0x0e66)
    } else {
        api.fwd_1060_0e88(p, a, b)
    }
}

/// `FUN_10f8_0e6e` — panel op forwarder (asm 0x0e6e-0x0ea5): null
/// guard, then `(p far, a/b/c dwords)` → `fwd_1060_0f29` (asm 0x0e9a).
/// Void.
pub fn anim_0e6e(api: &mut dyn Seg10f8Api, p: Far, a: u32, b: u32, c: u32) {
    if p != Far::NULL {
        api.fwd_1060_0f29(p, a, b, c);
    }
}

/// `FUN_10f8_0ea6` — panel animate forwarder (asm 0x0ea6-0x0eed): null
/// guard, then the raw 28-byte push image (same layout as 0c7f) →
/// `fwd_1060_0f8f` (asm 0x0ee2). Void.
#[allow(clippy::too_many_arguments)]
pub fn anim_0ea6(
    api: &mut dyn Seg10f8Api,
    h: Far,
    a: u16,
    b: u16,
    c: u32,
    d: u32,
    e: u16,
    f: u16,
    g: u16,
    i: u16,
    j: u32,
) {
    if h != Far::NULL {
        api.fwd_1060_0f8f(h, a, b, c, d, e, f, g, i, j);
    }
}

/// `FUN_10f8_0eee` — panel scroll forwarder (asm 0x0eee-0x0f25): null
/// guard, then `(h far, w, w, dword, dword)` → `fwd_1060_1bed` (asm
/// 0x0f1a). Void.
pub fn anim_0eee(api: &mut dyn Seg10f8Api, h: Far, a: u16, b: u16, c: u32, d: u32) {
    if h != Far::NULL {
        api.fwd_1060_1bed(h, a, b, c, d);
    }
}

/// `FUN_10f8_0f26` — panel erase forwarder (asm 0x0f26-0x0f60): null
/// guard, then `(h far, w×3, dword, dword)` → `panel_erase_1dbd` (asm
/// 0x0f55). Void.
pub fn anim_0f26(api: &mut dyn Seg10f8Api, h: Far, w: u16, x: u16, y: u16, a: u32, b: u32) {
    if h != Far::NULL {
        api.panel_erase_1dbd(h, w, x, y, a, b);
    }
}

/// `FUN_10f8_0f61` — panel op forwarder (asm 0x0f61-0x0f97): null
/// guard, then `(p far, a dword, w×3)` → `fwd_1060_0d89` (asm 0x0f8c).
/// Void.
pub fn anim_0f61(api: &mut dyn Seg10f8Api, p: Far, a: u32, w1: u16, w2: u16, w3: u16) {
    if p != Far::NULL {
        api.fwd_1060_0d89(p, a, w1, w2, w3);
    }
}

/// `FUN_10f8_0f98` — read an object's byte (asm 0x0f98-0x0fc2): null →
/// al=0 (asm 0x0fbd), else `al = [obj+0xa]` (asm 0x0fb3 — single
/// deref; the arg IS the object, not a cell).
pub fn anim_0f98(api: &mut dyn Seg10f8Api, obj: Far) -> u8 {
    if obj == Far::NULL {
        0
    } else {
        api.ld8(plus(obj, 0xa))
    }
}

/// `FUN_10f8_0fc3` — write an object's byte (asm 0x0fc3-0x0ff2): null
/// guard, else `[obj+0xa] = v` (asm 0x0fe8; the [bp-3] hop is compiler
/// scratch). Void.
pub fn anim_0fc3(api: &mut dyn Seg10f8Api, obj: Far, v: u8) {
    if obj != Far::NULL {
        api.st8(plus(obj, 0xa), v);
    }
}

/// `FUN_10f8_0ff3` — panel query forwarder (asm 0x0ff3-0x1030): null →
/// al=0 (asm 0x102b), else `(h far, w×3)` → `fwd_1060_2269` (asm
/// 0x101d) and return its ax.
pub fn anim_0ff3(api: &mut dyn Seg10f8Api, h: Far, a: u16, b: u16, c: u16) -> u16 {
    if h == Far::NULL {
        0
    } else {
        api.fwd_1060_2269(h, a, b, c)
    }
}

/// `FUN_10f8_1031` — panel bounds forwarder (asm 0x1031-0x1062): null
/// guard, then `(h far, a dword, b dword)` → `fwd_1060_22c3` (asm
/// 0x1057). Void.
pub fn anim_1031(api: &mut dyn Seg10f8Api, h: Far, a: u32, b: u32) {
    if h != Far::NULL {
        api.fwd_1060_22c3(h, a, b);
    }
}

/// `FUN_10f8_1063` — panel op forwarder (asm 0x1063-0x109e): null →
/// 0:0, else `fwd_1060_26f9(h, a, b)` → its dx:ax (asm 0x1089).
pub fn anim_1063(api: &mut dyn Seg10f8Api, h: Far, a: u32, b: u32) -> Far {
    if h == Far::NULL {
        Far::NULL // xor dx,ax (asm 0x1097)
    } else {
        api.fwd_1060_26f9(h, a, b)
    }
}

/// `FUN_10f8_109f` — panel op forwarder (asm 0x109f-0x10d5): null →
/// 0:0, else `fwd_1060_2781(h, w)` → its dx:ax (asm 0x10c0).
pub fn anim_109f(api: &mut dyn Seg10f8Api, h: Far, w: u16) -> Far {
    if h == Far::NULL {
        Far::NULL
    } else {
        api.fwd_1060_2781(h, w)
    }
}

/// `FUN_10f8_10d6` — panel op forwarder (asm 0x10d6-0x1109): null →
/// 0:0, else `fwd_1060_2834(h)` → its dx:ax (asm 0x10f4).
pub fn anim_10d6(api: &mut dyn Seg10f8Api, h: Far) -> Far {
    if h == Far::NULL {
        Far::NULL
    } else {
        api.fwd_1060_2834(h)
    }
}

/// `FUN_10f8_110a` — panel op forwarder (asm 0x110a-0x113d): null →
/// 0:0, else `fwd_1060_2a45(h)` → its dx:ax (asm 0x1128).
pub fn anim_110a(api: &mut dyn Seg10f8Api, h: Far) -> Far {
    if h == Far::NULL {
        Far::NULL
    } else {
        api.fwd_1060_2a45(h)
    }
}

/// `FUN_10f8_113e` — panel op forwarder (asm 0x113e-0x1171): null →
/// 0:0, else `fwd_1060_2adf(h)` → its dx:ax (asm 0x115c).
pub fn anim_113e(api: &mut dyn Seg10f8Api, h: Far) -> Far {
    if h == Far::NULL {
        Far::NULL
    } else {
        api.fwd_1060_2adf(h)
    }
}

/// `FUN_10f8_1172` — panel op forwarder (asm 0x1172-0x11a7): null →
/// al=0 (asm 0x11a2), else `fwd_1060_2d4e(h, a)` and return its ax
/// (asm 0x1194).
pub fn anim_1172(api: &mut dyn Seg10f8Api, h: Far, a: u32) -> u16 {
    if h == Far::NULL {
        0
    } else {
        api.fwd_1060_2d4e(h, a)
    }
}

/// `FUN_10f8_11a8` — panel op forwarder (asm 0x11a8-0x11d5): null
/// guard, then `(h far, a dword)` → `fwd_1060_2fcc` (asm 0x11ca). Void.
pub fn anim_11a8(api: &mut dyn Seg10f8Api, h: Far, a: u32) {
    if h != Far::NULL {
        api.fwd_1060_2fcc(h, a);
    }
}

/// `FUN_10f8_11d6` — stage mode forwarder (asm 0x11d6-0x1206): null
/// guard, then `(h far, a dword, b word)` → `stage_mode_30b4` (asm
/// 0x11fb). Void.
pub fn anim_11d6(api: &mut dyn Seg10f8Api, h: Far, a: u32, b: u16) {
    if h != Far::NULL {
        api.stage_mode_30b4(h, a, b);
    }
}

/// `FUN_10f8_1207` — panel op forwarder (asm 0x1207-0x123a): null →
/// 0:0, else `fwd_1060_3686(h)` → its dx:ax (asm 0x1225).
pub fn anim_1207(api: &mut dyn Seg10f8Api, h: Far) -> Far {
    if h == Far::NULL {
        Far::NULL
    } else {
        api.fwd_1060_3686(h)
    }
}

/// `FUN_10f8_123b` — panel op forwarder (asm 0x123b-0x1268): null
/// guard, then `(h far, a dword)` → `fwd_1060_36a6` (asm 0x125d). Void.
pub fn anim_123b(api: &mut dyn Seg10f8Api, h: Far, a: u32) {
    if h != Far::NULL {
        api.fwd_1060_36a6(h, a);
    }
}

/// `FUN_10f8_1269` — panel op forwarder (asm 0x1269-0x129c): null
/// guard, then `(h far, a dword, b dword, w)` → `fwd_1060_370a` (asm
/// 0x1291). Void.
pub fn anim_1269(api: &mut dyn Seg10f8Api, h: Far, a: u32, b: u32, w: u16) {
    if h != Far::NULL {
        api.fwd_1060_370a(h, a, b, w);
    }
}

/// `FUN_10f8_129d` — panel op forwarder (asm 0x129d-0x12d0): 1269's
/// twin modulo the call target (asm 0x12c5 → 1060:0x39c9). Void.
pub fn anim_129d(api: &mut dyn Seg10f8Api, h: Far, a: u32, b: u32, w: u16) {
    if h != Far::NULL {
        api.fwd_1060_39c9(h, a, b, w);
    }
}

/// `FUN_10f8_12d1` — panel op forwarder (asm 0x12d1-0x1315): null →
/// 0:0, else `fwd_1060_3c24(h, a, movsx(w), c, d)` → its dx:ax (asm
/// 0x1300; the +0xe word is sign-extended before the dword push, asm
/// 0x12ef).
pub fn anim_12d1(api: &mut dyn Seg10f8Api, h: Far, a: u32, w: u16, c: u16, d: u16) -> Far {
    if h == Far::NULL {
        Far::NULL // xor dx,ax (asm 0x130e)
    } else {
        api.fwd_1060_3c24(h, a, i32::from(w as i16), c, d)
    }
}

/// `FUN_10f8_1316` — panel op forwarder (asm 0x1316-0x1358): null →
/// 0:0, else `fwd_1060_3d5e(h, movsx(w), a, b)` → its dx:ax (asm
/// 0x1343; sign-extended word at asm 0x1336).
pub fn anim_1316(api: &mut dyn Seg10f8Api, h: Far, w: u16, a: u32, b: u32) -> Far {
    if h == Far::NULL {
        Far::NULL
    } else {
        api.fwd_1060_3d5e(h, i32::from(w as i16), a, b)
    }
}

/// `FUN_10f8_1359` — panel op forwarder (asm 0x1359-0x1388): null
/// guard, then `(h far, w, w)` → `fwd_1060_3de1` (asm 0x137d). Void.
pub fn anim_1359(api: &mut dyn Seg10f8Api, h: Far, a: u16, b: u16) {
    if h != Far::NULL {
        api.fwd_1060_3de1(h, a, b);
    }
}

/// `FUN_10f8_1389` — panel op forwarder (asm 0x1389-0x13ba): null
/// guard, then `(h far, a dword, b dword)` → `fwd_1060_3e03` (asm
/// 0x13af). Void.
pub fn anim_1389(api: &mut dyn Seg10f8Api, h: Far, a: u32, b: u32) {
    if h != Far::NULL {
        api.fwd_1060_3e03(h, a, b);
    }
}

/// `FUN_10f8_13bb` — panel op forwarder (asm 0x13bb-0x13ec): 1389's
/// twin modulo the call target (asm 0x13e1 → 1060:0x3e56). Void.
pub fn anim_13bb(api: &mut dyn Seg10f8Api, h: Far, a: u32, b: u32) {
    if h != Far::NULL {
        api.fwd_1060_3e56(h, a, b);
    }
}

/// `FUN_10f8_13ed` — panel query forwarder (asm 0x13ed-0x141e): null →
/// al=0 (asm 0x1419), else `fwd_1060_4116(h)` → its ax (asm 0x140b).
pub fn anim_13ed(api: &mut dyn Seg10f8Api, h: Far) -> u16 {
    if h == Far::NULL {
        0
    } else {
        api.fwd_1060_4116(h)
    }
}

/// `FUN_10f8_141f` — panel op forwarder (asm 0x141f-0x1450): null
/// guard, then `(h far, a dword, b dword)` → `fwd_1060_415b` (asm
/// 0x1445). Void.
pub fn anim_141f(api: &mut dyn Seg10f8Api, h: Far, a: u32, b: u32) {
    if h != Far::NULL {
        api.fwd_1060_415b(h, a, b);
    }
}

/// `FUN_10f8_1451` — panel op forwarder (asm 0x1451-0x1480): null
/// guard, then `(h far, w, w)` → `fwd_1060_4675` (asm 0x1475). Void.
pub fn anim_1451(api: &mut dyn Seg10f8Api, h: Far, a: u16, b: u16) {
    if h != Far::NULL {
        api.fwd_1060_4675(h, a, b);
    }
}

/// `FUN_10f8_1481` — panel op forwarder (asm 0x1481-0x14aa): null
/// guard, then `fwd_1060_482a(h)` (asm 0x149f). Void.
pub fn anim_1481(api: &mut dyn Seg10f8Api, h: Far) {
    if h != Far::NULL {
        api.fwd_1060_482a(h);
    }
}

/// `FUN_10f8_14ab` — panel query forwarder (asm 0x14ab-0x14dc): null →
/// al=0 (asm 0x14d7), else `fwd_1060_483f(h)` → its ax (asm 0x14c9).
pub fn anim_14ab(api: &mut dyn Seg10f8Api, h: Far) -> u16 {
    if h == Far::NULL {
        0
    } else {
        api.fwd_1060_483f(h)
    }
}

/// `FUN_10f8_14dd` — panel op forwarder (asm 0x14dd-0x150c): null
/// guard, then `(h far, w, w)` → `fwd_1060_4856` (asm 0x1501). Void.
pub fn anim_14dd(api: &mut dyn Seg10f8Api, h: Far, a: u16, b: u16) {
    if h != Far::NULL {
        api.fwd_1060_4856(h, a, b);
    }
}

/// `FUN_10f8_150d` — panel-mode draw forwarder (asm 0x150d-0x1553):
/// null → 0:0, else `fwd_1060_4c63(h, w×4, the far stored at DGROUP
/// 0x1498)` (asm 0x1525-0x153f — the 0x1498/0x149a words are RUNTIME
/// reads, twin −0x70c) and return its dx:ax.
pub fn anim_150d(api: &mut dyn Seg10f8Api, h: Far, a: u16, b: u16, c: u16, d: u16) -> Far {
    if h == Far::NULL {
        return Far::NULL; // xor dx,ax (asm 0x154d)
    }
    use dgroup_hh16 as dg;
    let cell = dgroup(dg::MODE_FAR_1498);
    let off = ld16(api, cell);
    let seg = ld16(api, plus(cell, 2));
    api.fwd_1060_4c63(h, a, b, c, d, Far { off, seg })
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::HashMap;

    /// Byte-granular far memory + recording seams (the house test
    /// harness shape: hh16_10d0.rs tests).
    struct Host {
        mem: HashMap<(u16, u16), u8>,
        calls: Vec<String>,
        next_cell: u16,
        allocs: Vec<(u32, Far)>,
        mallocs: Vec<(u16, Far)>,
        tally: i32,
        mem_error: u16,
    }
    impl Host {
        fn new() -> Self {
            Self {
                mem: HashMap::new(),
                calls: Vec::new(),
                next_cell: 0x9000,
                allocs: Vec::new(),
                mallocs: Vec::new(),
                tally: 0,
                mem_error: 0,
            }
        }
        fn ld16(&mut self, p: Far) -> u16 {
            u16::from_le_bytes([self.ld8(p), self.ld8(plus(p, 1))])
        }
        fn st16(&mut self, p: Far, v: u16) {
            self.st8(p, v as u8);
            self.st8(plus(p, 1), (v >> 8) as u8);
        }
        fn seed(&mut self, p: Far, bytes: &[u8]) {
            for (i, &b) in bytes.iter().enumerate() {
                self.mem.insert((p.seg, p.off + i as u16), b);
            }
        }
        fn read(&self, p: Far, n: usize) -> Vec<u8> {
            (0..n)
                .map(|i| self.mem.get(&(p.seg, p.off + i as u16)).copied().unwrap_or(0))
                .collect()
        }
        /// Install a roster cell + zeroed block of `n` slots at a fixed
        /// address (models the 10a8_04ae backing).
        fn install_roster(&mut self, n: u16) -> (Far, Far) {
            let cell = Far { off: 0x8000, seg: 0x1 };
            let block = Far { off: 0x4000, seg: 0x2 };
            let size = roster_size_0000(&mut NullApi, n) as usize;
            let cell_bytes = [block.off.to_le_bytes(), block.seg.to_le_bytes()].concat();
            self.seed(cell, &cell_bytes);
            self.seed(block, &vec![0u8; size]);
            (cell, block)
        }
    }
    struct NullApi;
    impl Seg10f8Api for NullApi {
        fn ld8(&mut self, _p: Far) -> u8 {
            0
        }
        fn st8(&mut self, _p: Far, _v: u8) {}
        fn frame_local(&mut self, _bytes: u16) -> Far {
            Far::NULL
        }
        fn alloc_a8_04ae(&mut self, _size: u32) -> Option<Far> {
            None
        }
        fn alloc_a8_060b(&mut self, _size: u32) -> Option<Far> {
            None
        }
        fn realloc_a8_03b1(&mut self, _cell: Far, _size: u32) {}
        fn mem_error_0284(&mut self) -> u16 {
            0
        }
        fn mem_free_0ddd(&mut self, _h: Far) {}
        fn free_1120_0833(&mut self, _p: Far) {}
        fn roster_free_02b6(&mut self, _ptr: Far) {}
        fn color_dist_0371(&mut self, _a: Far, _b: Far) -> u16 {
            0
        }
        fn rtl_copy_480f(&mut self, _dst: Far, _src: Far, _count: u16) {}
        fn tally_add(&mut self, _d: i32) {}
        fn try_scope_1138_0000(&mut self, _sel: u16, _scope: u16) {}
        fn scope_scan_1138_030b(&mut self, _rec: Far, _delta: u16) -> u16 {
            0
        }
        fn vcall_w3_slot0(&mut self, _this: Far) {}
        fn malloc_1000_415e(&mut self, _bytes: u16) -> Far {
            Far::NULL
        }
        fn strlen_1000_15dc(&mut self, _s: Far) -> u16 {
            0
        }
        fn menu_append_a8_0afe(&mut self, _menu: Far, _base: u16, _name: Far, _pad: u16) {}
        fn menu_insert_a8_0bdb(&mut self, _menu: Far, _id32: i32) {}
        fn menu_check_a8_0b85(&mut self, _menu: Far, _id: u32, _check: u8) {}
        fn script_rerun_10b0_0c3b(&mut self) {}
        fn layer_invalidate_1098_1118(&mut self, _obj: Far) {}
        fn rect_build_1098_0e39(&mut self, _obj: Far, _out: Far) {}
        fn paint_flush_1020_0c15(&mut self, _arg: Far) {}
        fn blt_equal_1098_1eca(&mut self, _dst: Far, _spt: Far, _r1: Far, _r2: Far) {}
        fn anim_10e0_e17(&mut self) {}
        fn anim_10e0_e17_4f(&mut self, _a: Far, _b: Far, _c: Far, _d: Far) {}
        fn overlay_10f0_6b4e(&mut self) {}
        fn attach_10f0_31ed(&mut self, _a: u16, _b: u16, _c: u16) {}
        fn stage_10f0_501b(&mut self, _x: u16) -> Far {
            Far::NULL
        }
        fn fwd_1060_0042(
            &mut self,
            _h: Far,
            _id: i16,
            _s: Far,
            _len: u32,
            _wa: u16,
            _wc: u16,
            _we: u16,
            _zero: u32,
        ) {
        }
        fn fwd_1060_0313(&mut self, _h: Far, _src: Far) {}
        fn fwd_1060_0684(&mut self, _p: Far, _v: u32) {}
        fn fwd_1060_0856(&mut self, _p: Far, _v: u32) {}
        fn panel_free_0905(&mut self, _h: Far) -> Far {
            Far::NULL
        }
        #[allow(clippy::too_many_arguments)]
        fn fwd_1060_0929(
            &mut self,
            _h: Far,
            _a: u16,
            _b: u16,
            _c: u32,
            _d: u32,
            _e: u16,
            _f: u16,
            _g: u16,
            _i: u16,
            _j: u32,
        ) {
        }
        fn fwd_1060_0b02(&mut self, _p: Far, _v: u32, _w: u16) -> u16 {
            0
        }
        fn fwd_1060_0caa(&mut self, _p: Far, _src: Far, _tag: u32) -> Far {
            Far::NULL
        }
        fn fwd_1060_0cc3(&mut self, _p: Far, _a: u32, _w1: u16, _w2: u16, _w3: u16, _b: u8) {}
        fn fwd_1060_0d89(&mut self, _p: Far, _a: u32, _w1: u16, _w2: u16, _w3: u16) {}
        fn fwd_1060_0e88(&mut self, _p: Far, _a: u32, _b: u32) -> Far {
            Far::NULL
        }
        fn fwd_1060_0f29(&mut self, _p: Far, _a: u32, _b: u32, _c: u32) {}
        #[allow(clippy::too_many_arguments)]
        fn fwd_1060_0f8f(
            &mut self,
            _h: Far,
            _a: u16,
            _b: u16,
            _c: u32,
            _d: u32,
            _e: u16,
            _f: u16,
            _g: u16,
            _i: u16,
            _j: u32,
        ) {
        }
        fn fwd_1060_1bed(&mut self, _h: Far, _a: u16, _b: u16, _c: u32, _d: u32) {}
        fn panel_erase_1dbd(&mut self, _h: Far, _w: u16, _x: u16, _y: u16, _a: u32, _b: u32) {}
        fn fwd_1060_2269(&mut self, _h: Far, _a: u16, _b: u16, _c: u16) -> u16 {
            0
        }
        fn fwd_1060_22c3(&mut self, _h: Far, _a: u32, _b: u32) {}
        fn fwd_1060_26f9(&mut self, _h: Far, _a: u32, _b: u32) -> Far {
            Far::NULL
        }
        fn fwd_1060_2781(&mut self, _h: Far, _w: u16) -> Far {
            Far::NULL
        }
        fn fwd_1060_2834(&mut self, _h: Far) -> Far {
            Far::NULL
        }
        fn fwd_1060_2a45(&mut self, _h: Far) -> Far {
            Far::NULL
        }
        fn fwd_1060_2adf(&mut self, _h: Far) -> Far {
            Far::NULL
        }
        fn fwd_1060_2d4e(&mut self, _h: Far, _a: u32) -> u16 {
            0
        }
        fn fwd_1060_2fcc(&mut self, _h: Far, _a: u32) {}
        fn stage_mode_30b4(&mut self, _h: Far, _a: u32, _b: u16) {}
        fn fwd_1060_3686(&mut self, _h: Far) -> Far {
            Far::NULL
        }
        fn fwd_1060_36a6(&mut self, _h: Far, _a: u32) {}
        fn fwd_1060_370a(&mut self, _h: Far, _a: u32, _b: u32, _w: u16) {}
        fn fwd_1060_39c9(&mut self, _h: Far, _a: u32, _b: u32, _w: u16) {}
        fn fwd_1060_3c24(&mut self, _h: Far, _a: u32, _b: i32, _c: u16, _d: u16) -> Far {
            Far::NULL
        }
        fn fwd_1060_3d5e(&mut self, _h: Far, _w: i32, _a: u32, _b: u32) -> Far {
            Far::NULL
        }
        fn fwd_1060_3de1(&mut self, _h: Far, _a: u16, _b: u16) {}
        fn fwd_1060_3e03(&mut self, _h: Far, _a: u32, _b: u32) {}
        fn fwd_1060_3e56(&mut self, _h: Far, _a: u32, _b: u32) {}
        fn fwd_1060_4116(&mut self, _h: Far) -> u16 {
            0
        }
        fn fwd_1060_415b(&mut self, _h: Far, _a: u32, _b: u32) {}
        fn fwd_1060_4675(&mut self, _h: Far, _a: u16, _b: u16) {}
        fn fwd_1060_482a(&mut self, _h: Far) {}
        fn fwd_1060_483f(&mut self, _h: Far) -> u16 {
            0
        }
        fn fwd_1060_4856(&mut self, _h: Far, _a: u16, _b: u16) {}
        fn fwd_1060_4c63(&mut self, _h: Far, _a: u16, _b: u16, _c: u16, _d: u16, _f: Far) -> Far {
            Far::NULL
        }
    }

    impl Seg10f8Api for Host {
        fn ld8(&mut self, p: Far) -> u8 {
            self.mem.get(&(p.seg, p.off)).copied().unwrap_or(0)
        }
        fn st8(&mut self, p: Far, v: u8) {
            self.mem.insert((p.seg, p.off), v);
        }
        fn frame_local(&mut self, bytes: u16) -> Far {
            let f = Far { off: self.next_cell, seg: 0x7 };
            self.next_cell += bytes;
            f
        }
        fn alloc_a8_04ae(&mut self, size: u32) -> Option<Far> {
            self.calls.push(format!("04ae({size:#x})"));
            self.allocs.pop().map(|(s, f)| {
                assert_eq!(s, size);
                f
            })
        }
        fn alloc_a8_060b(&mut self, size: u32) -> Option<Far> {
            self.calls.push(format!("060b({size:#x})"));
            self.allocs.pop().map(|(s, f)| {
                assert_eq!(s, size);
                f
            })
        }
        fn realloc_a8_03b1(&mut self, cell: Far, size: u32) {
            self.calls.push(format!("03b1({}, {size:#x})", cell.off));
        }
        fn mem_error_0284(&mut self) -> u16 {
            self.mem_error
        }
        fn mem_free_0ddd(&mut self, h: Far) {
            self.calls.push(format!("0ddd({:#x})", h.off));
        }
        fn free_1120_0833(&mut self, p: Far) {
            self.calls.push(format!("0833({:#x})", p.off));
        }
        fn roster_free_02b6(&mut self, p: Far) {
            self.calls.push(format!("02b6({:#x})", p.off));
        }
        fn color_dist_0371(&mut self, a: Far, b: Far) -> u16 {
            self.calls
                .push(format!("0371({:#x}, {:#x})", a.off, b.off));
            (a.off & 0xff) as u16
        }
        fn rtl_copy_480f(&mut self, dst: Far, src: Far, count: u16) {
            self.calls
                .push(format!("480f({} <- {} x{})", dst.off, src.off, count));
            for i in 0..count {
                let b = self.ld8(plus(src, i));
                self.st8(plus(dst, i), b);
            }
        }
        fn tally_add(&mut self, d: i32) {
            self.calls.push(format!("tally({d:+})"));
            self.tally += d;
        }
        fn try_scope_1138_0000(&mut self, sel: u16, scope: u16) {
            self.calls.push(format!("scope({sel:#x},{scope:#x})"));
        }
        fn scope_scan_1138_030b(&mut self, rec: Far, delta: u16) -> u16 {
            self.calls
                .push(format!("030b({:#x},{delta:#x})", rec.off));
            5
        }
        fn vcall_w3_slot0(&mut self, this: Far) {
            self.calls.push(format!("vtbl0({:#x},3)", this.off));
        }
        fn malloc_1000_415e(&mut self, bytes: u16) -> Far {
            self.calls.push(format!("415e({bytes:#x})"));
            self.mallocs
                .pop()
                .map(|(s, f)| {
                    assert_eq!(s, bytes);
                    f
                })
                .unwrap_or(Far::NULL)
        }
        fn strlen_1000_15dc(&mut self, s: Far) -> u16 {
            let mut n = 0u16;
            while n < 0x100 && self.ld8(plus(s, n)) != 0 {
                n += 1;
            }
            self.calls.push(format!("15dc({:#x})={n}", s.off));
            n
        }
        fn menu_append_a8_0afe(&mut self, menu: Far, base: u16, name: Far, pad: u16) {
            self.calls.push(format!(
                "0afe({:#x},{base:#x},dgroup:{:#x},{pad:#x})",
                menu.off, name.off
            ));
        }
        fn menu_insert_a8_0bdb(&mut self, menu: Far, id32: i32) {
            self.calls.push(format!("0bdb({:#x},{id32})", menu.off));
        }
        fn menu_check_a8_0b85(&mut self, menu: Far, id: u32, check: u8) {
            self.calls
                .push(format!("0b85({:#x},{id},{check})", menu.off));
        }
        fn script_rerun_10b0_0c3b(&mut self) {
            self.calls.push("0c3b()".into());
        }
        fn layer_invalidate_1098_1118(&mut self, obj: Far) {
            self.calls.push(format!("1118({:#x})", obj.off));
        }
        fn rect_build_1098_0e39(&mut self, obj: Far, out: Far) {
            self.calls
                .push(format!("0e39({:#x},{:#x})", obj.off, out.off));
        }
        fn paint_flush_1020_0c15(&mut self, arg: Far) {
            self.calls.push(format!("0c15({:#x})", arg.off));
        }
        fn blt_equal_1098_1eca(&mut self, dst: Far, spt: Far, r1: Far, r2: Far) {
            self.calls.push(format!(
                "1eca({:#x},{:#x},{:#x},{:#x})",
                dst.off, spt.off, r1.off, r2.off
            ));
        }
        fn anim_10e0_e17(&mut self) {
            self.calls.push("e17()".into());
        }
        fn anim_10e0_e17_4f(&mut self, a: Far, b: Far, c: Far, d: Far) {
            self.calls
                .push(format!("e17_4f({:#x},{:#x},{:#x},{:#x})", a.off, b.off, c.off, d.off));
        }
        fn overlay_10f0_6b4e(&mut self) {
            self.calls.push("6b4e()".into());
        }
        fn attach_10f0_31ed(&mut self, a: u16, b: u16, c: u16) {
            self.calls.push(format!("31ed({a:#x},{b:#x},{c:#x})"));
        }
        fn stage_10f0_501b(&mut self, x: u16) -> Far {
            self.calls.push(format!("501b({x:#x})"));
            Far { off: 0xbeef, seg: 0x33 }
        }
        #[allow(clippy::too_many_arguments)]
        fn fwd_1060_0042(
            &mut self,
            h: Far,
            id: i16,
            s: Far,
            len: u32,
            wa: u16,
            wc: u16,
            we: u16,
            zero: u32,
        ) {
            self.calls.push(format!(
                "0042({:#x},{id},{:#x},{len},{wa},{wc},{we},{zero})",
                h.off, s.off
            ));
        }
        fn fwd_1060_0313(&mut self, h: Far, src: Far) {
            self.calls.push(format!("0313({:#x},{:#x})", h.off, src.off));
        }
        fn fwd_1060_0684(&mut self, p: Far, v: u32) {
            self.calls.push(format!("0684({:#x},{v:#x})", p.off));
        }
        fn fwd_1060_0856(&mut self, p: Far, v: u32) {
            self.calls.push(format!("0856({:#x},{v:#x})", p.off));
        }
        fn panel_free_0905(&mut self, h: Far) -> Far {
            self.calls.push(format!("0905({:#x})", h.off));
            Far { off: 0x1122, seg: 0x33 }
        }
        #[allow(clippy::too_many_arguments)]
        fn fwd_1060_0929(
            &mut self,
            h: Far,
            a: u16,
            b: u16,
            c: u32,
            d: u32,
            e: u16,
            f: u16,
            g: u16,
            i: u16,
            j: u32,
        ) {
            self.calls
                .push(format!("0929({:#x},{a},{b},{c:#x},{d:#x},{e},{f},{g},{i},{j:#x})", h.off));
        }
        fn fwd_1060_0b02(&mut self, p: Far, v: u32, w: u16) -> u16 {
            self.calls.push(format!("0b02({:#x},{v:#x},{w})", p.off));
            0x77
        }
        fn fwd_1060_0caa(&mut self, p: Far, src: Far, tag: u32) -> Far {
            self.calls
                .push(format!("0caa({:#x},{:#x},{tag:#x})", p.off, src.off));
            Far { off: 0x4433, seg: 0x33 }
        }
        fn fwd_1060_0cc3(&mut self, p: Far, a: u32, w1: u16, w2: u16, w3: u16, b: u8) {
            self.calls
                .push(format!("0cc3({:#x},{a:#x},{w1},{w2},{w3},{b})", p.off));
        }
        fn fwd_1060_0d89(&mut self, p: Far, a: u32, w1: u16, w2: u16, w3: u16) {
            self.calls
                .push(format!("0d89({:#x},{a:#x},{w1},{w2},{w3})", p.off));
        }
        fn fwd_1060_0e88(&mut self, p: Far, a: u32, b: u32) -> Far {
            self.calls
                .push(format!("0e88({:#x},{a:#x},{b:#x})", p.off));
            Far { off: 0x5544, seg: 0x33 }
        }
        fn fwd_1060_0f29(&mut self, p: Far, a: u32, b: u32, c: u32) {
            self.calls
                .push(format!("0f29({:#x},{a:#x},{b:#x},{c:#x})", p.off));
        }
        #[allow(clippy::too_many_arguments)]
        fn fwd_1060_0f8f(
            &mut self,
            h: Far,
            a: u16,
            b: u16,
            c: u32,
            d: u32,
            e: u16,
            f: u16,
            g: u16,
            i: u16,
            j: u32,
        ) {
            self.calls
                .push(format!("0f8f({:#x},{a},{b},{c:#x},{d:#x},{e},{f},{g},{i},{j:#x})", h.off));
        }
        fn fwd_1060_1bed(&mut self, h: Far, a: u16, b: u16, c: u32, d: u32) {
            self.calls
                .push(format!("1bed({:#x},{a},{b},{c:#x},{d:#x})", h.off));
        }
        fn panel_erase_1dbd(&mut self, h: Far, w: u16, x: u16, y: u16, a: u32, b: u32) {
            self.calls
                .push(format!("1dbd({:#x},{w},{x},{y},{a:#x},{b:#x})", h.off));
        }
        fn fwd_1060_2269(&mut self, h: Far, a: u16, b: u16, c: u16) -> u16 {
            self.calls.push(format!("2269({:#x},{a},{b},{c})", h.off));
            0x66
        }
        fn fwd_1060_22c3(&mut self, h: Far, a: u32, b: u32) {
            self.calls.push(format!("22c3({:#x},{a:#x},{b:#x})", h.off));
        }
        fn fwd_1060_26f9(&mut self, h: Far, a: u32, b: u32) -> Far {
            self.calls.push(format!("26f9({:#x},{a:#x},{b:#x})", h.off));
            Far { off: 0x6655, seg: 0x33 }
        }
        fn fwd_1060_2781(&mut self, h: Far, w: u16) -> Far {
            self.calls.push(format!("2781({:#x},{w})", h.off));
            Far { off: 0x7766, seg: 0x33 }
        }
        fn fwd_1060_2834(&mut self, h: Far) -> Far {
            self.calls.push(format!("2834({:#x})", h.off));
            Far { off: 0x8877, seg: 0x33 }
        }
        fn fwd_1060_2a45(&mut self, h: Far) -> Far {
            self.calls.push(format!("2a45({:#x})", h.off));
            Far { off: 0x9988, seg: 0x33 }
        }
        fn fwd_1060_2adf(&mut self, h: Far) -> Far {
            self.calls.push(format!("2adf({:#x})", h.off));
            Far { off: 0xaa99, seg: 0x33 }
        }
        fn fwd_1060_2d4e(&mut self, h: Far, a: u32) -> u16 {
            self.calls.push(format!("2d4e({:#x},{a:#x})", h.off));
            0x55
        }
        fn fwd_1060_2fcc(&mut self, h: Far, a: u32) {
            self.calls.push(format!("2fcc({:#x},{a:#x})", h.off));
        }
        fn stage_mode_30b4(&mut self, h: Far, a: u32, b: u16) {
            self.calls.push(format!("30b4({:#x},{a:#x},{b})", h.off));
        }
        fn fwd_1060_3686(&mut self, h: Far) -> Far {
            self.calls.push(format!("3686({:#x})", h.off));
            Far { off: 0xbbaa, seg: 0x33 }
        }
        fn fwd_1060_36a6(&mut self, h: Far, a: u32) {
            self.calls.push(format!("36a6({:#x},{a:#x})", h.off));
        }
        fn fwd_1060_370a(&mut self, h: Far, a: u32, b: u32, w: u16) {
            self.calls
                .push(format!("370a({:#x},{a:#x},{b:#x},{w})", h.off));
        }
        fn fwd_1060_39c9(&mut self, h: Far, a: u32, b: u32, w: u16) {
            self.calls
                .push(format!("39c9({:#x},{a:#x},{b:#x},{w})", h.off));
        }
        fn fwd_1060_3c24(&mut self, h: Far, a: u32, b: i32, c: u16, d: u16) -> Far {
            self.calls
                .push(format!("3c24({:#x},{a:#x},{b},{c},{d})", h.off));
            Far { off: 0xccbb, seg: 0x33 }
        }
        fn fwd_1060_3d5e(&mut self, h: Far, w: i32, a: u32, b: u32) -> Far {
            self.calls
                .push(format!("3d5e({:#x},{w},{a:#x},{b:#x})", h.off));
            Far { off: 0xddcc, seg: 0x33 }
        }
        fn fwd_1060_3de1(&mut self, h: Far, a: u16, b: u16) {
            self.calls.push(format!("3de1({:#x},{a},{b})", h.off));
        }
        fn fwd_1060_3e03(&mut self, h: Far, a: u32, b: u32) {
            self.calls.push(format!("3e03({:#x},{a:#x},{b:#x})", h.off));
        }
        fn fwd_1060_3e56(&mut self, h: Far, a: u32, b: u32) {
            self.calls.push(format!("3e56({:#x},{a:#x},{b:#x})", h.off));
        }
        fn fwd_1060_4116(&mut self, h: Far) -> u16 {
            self.calls.push(format!("4116({:#x})", h.off));
            0x44
        }
        fn fwd_1060_415b(&mut self, h: Far, a: u32, b: u32) {
            self.calls.push(format!("415b({:#x},{a:#x},{b:#x})", h.off));
        }
        fn fwd_1060_4675(&mut self, h: Far, a: u16, b: u16) {
            self.calls.push(format!("4675({:#x},{a},{b})", h.off));
        }
        fn fwd_1060_482a(&mut self, h: Far) {
            self.calls.push(format!("482a({:#x})", h.off));
        }
        fn fwd_1060_483f(&mut self, h: Far) -> u16 {
            self.calls.push(format!("483f({:#x})", h.off));
            0x33
        }
        fn fwd_1060_4856(&mut self, h: Far, a: u16, b: u16) {
            self.calls.push(format!("4856({:#x},{a},{b})", h.off));
        }
        fn fwd_1060_4c63(&mut self, h: Far, a: u16, b: u16, c: u16, d: u16, f: Far) -> Far {
            self.calls
                .push(format!("4c63({:#x},{a},{b},{c},{d},{:#x}:{:#x})", h.off, f.off, f.seg));
            Far { off: 0xee66, seg: 0x33 }
        }
    }

    #[test]
    fn roster_size_0000_matches_asm() {
        let mut h = Host::new();
        // (0+1)*4+4 = 8, the asm xor ax,ax -> 8 return (0x0011-0x001b).
        assert_eq!(roster_size_0000(&mut h, 0), 8);
        // 9 slots -> (9+1)*4+4 = 0x2c (asm 0x0011..0x001b: inc/shl 2/add 4).
        assert_eq!(roster_size_0000(&mut h, 9), 0x2c);
        // 16-bit wrap: 0x3fff -> (0x4000<<2 wraps to 0) + 4 = 4.
        assert_eq!(roster_size_0000(&mut h, 0x3fff), 4);
    }

    #[test]
    fn roster_new_0021_lays_out_block() {
        let mut h = Host::new();
        let (cell, block) = h.install_roster(0);
        h.allocs.push((0x2c, cell));
        let ret = roster_new_0021(&mut h, 9);
        assert_eq!(ret, cell);
        assert_eq!(h.calls, vec!["04ae(0x2c)"]);
        // block+2 = 9 (capacity), count untouched.
        assert_eq!(h.read(plus(block, 2), 2), 9u16.to_le_bytes());
        assert_eq!(h.read(block, 2), 0u16.to_le_bytes());
        // entry 9 at block+0x28: the 0xffff sentinel dword.
        assert_eq!(h.read(plus(plus(block, 9 * 4), 4), 4), 0xffffffffu32.to_le_bytes());
        // entry 8 untouched.
        assert_eq!(h.read(plus(plus(block, 8 * 4), 4), 4), 0u32.to_le_bytes());
    }

    #[test]
    fn roster_dispose_0324_guards_null() {
        let mut h = Host::new();
        roster_dispose_0324(&mut h, Far::NULL);
        assert!(h.calls.is_empty());
        let p = Far { off: 0x1234, seg: 0x5 };
        roster_dispose_0324(&mut h, p);
        assert_eq!(h.calls, vec!["02b6(0x1234)", "0ddd(0x1234)"]);
    }

    #[test]
    fn nearest_slot_03f4_scores_ordered_slots() {
        let mut h = Host::new();
        let (cell, block) = h.install_roster(0);
        // block+6 = 5 -> bound = 6; slots 1..6 eligible.
        h.seed(plus(block, 6), &5u16.to_le_bytes());
        // block far pair at +0/+2 and entry stride 8, records at +0xa.
        let order = Far { off: 0x6000, seg: 0x3 };
        let mut order_bytes = vec![0u8; 0x100];
        for i in 0..0x100usize {
            order_bytes[i] = i as u8; // every slot ordered
        }
        h.seed(order, &order_bytes);
        // Seed entry i dword with i so color_dist (low byte of entry off
        // is fixed here — the harness dist = entry off & 0xff, which is
        // (8i+0xa)&0xff): distances rise with i.
        for i in 1..=5u16 {
            let e = plus(plus(block, i * 8), 0xa);
            h.seed(e, &(0xa + 8 * i).to_le_bytes());
        }
        let color = Far { off: 0x7000, seg: 0x4 };
        let idx = nearest_slot_03f4(&mut h, cell, color, order);
        // slot 1 wins: dist (0x12) < 0x7d00, later slots are larger.
        assert_eq!(idx, 1);
        assert_eq!(h.calls[0], "0371(0x12, 0x7000)");
        assert_eq!(h.calls.len(), 5);
    }

    #[test]
    fn nearest_slot_03f4_order_gate_and_clamp() {
        let mut h = Host::new();
        let (cell, block) = h.install_roster(0);
        // block+6 = 0x200 -> bound clamps to 0xff (signed jl 0x100).
        h.seed(plus(block, 6), &0x200u16.to_le_bytes());
        let order = Far { off: 0x6000, seg: 0x3 };
        let mut order_bytes = vec![0u8; 0x100];
        order_bytes[3] = 3; // only slot 3 ordered
        h.seed(order, &order_bytes);
        for i in 1..=0xfdu16 {
            let e = plus(plus(block, i * 8), 0xa);
            h.seed(e, &(0xa + 8 * i).to_le_bytes());
        }
        let color = Far { off: 0x7000, seg: 0x4 };
        assert_eq!(nearest_slot_03f4(&mut h, cell, color, order), 3);
        // Only the ordered slot was scored.
        assert_eq!(h.calls, vec!["0371(0x22, 0x7000)"]);
    }

    #[test]
    fn invert_lut_0521_inverts() {
        let mut h = Host::new();
        let src = Far { off: 0x1000, seg: 0x8 };
        let dst = Far { off: 0x2000, seg: 0x8 };
        let mut src_bytes = vec![0u8; 0x100];
        for (i, b) in src_bytes.iter_mut().enumerate() {
            *b = ((i * 7 + 3) & 0xff) as u8;
        }
        h.seed(src, &src_bytes);
        invert_lut_0521(&mut h, src, dst);
        for i in 0..0x100usize {
            assert_eq!(h.ld8(plus(dst, src_bytes[i] as u16)), i as u8, "i={i}");
        }
    }

    #[test]
    fn reorder_slots_0553_scatters() {
        let mut h = Host::new();
        // asm 0x0577-0x057a derefs the arg: the arg is a CELL whose first
        // far word is the ARRAY base; records live at array + i*8 + 0xa.
        let cell = Far { off: 0x2000, seg: 0x8 };
        let array = Far { off: 0x3000, seg: 0x9 };
        let order = Far { off: 0x6000, seg: 0x3 };
        h.seed(cell, &[array.off.to_le_bytes(), array.seg.to_le_bytes()].concat());
        // 0x100 slots, stride 8, records at +0xa.
        let mut block_bytes = vec![0u8; 0x100 * 8 + 0xa];
        for i in 0..0x100usize {
            for j in 0..6usize {
                block_bytes[0xa + i * 8 + j] = (0x10 * i + j as usize) as u8;
            }
        }
        h.seed(array, &block_bytes);
        // order = a fixed permutation: order[j] = (j*13+5) & 0xff.
        let mut order_bytes = vec![0u8; 0x100];
        for (j, b) in order_bytes.iter_mut().enumerate() {
            *b = ((j * 13 + 5) & 0xff) as u8;
        }
        h.seed(order, &order_bytes);
        reorder_slots_0553(&mut h, cell, order);
        // final[order[j]] == original[j] (entry order[j] got pack j).
        for j in 0..0x100usize {
            let k = order_bytes[j] as usize;
            for t in 0..6usize {
                let want = (0x10 * j + t) as u8;
                assert_eq!(
                    h.ld8(plus(array, (0xa + k * 8 + t) as u16)),
                    want,
                    "slot {k} byte {t}"
                );
            }
        }
    }

    #[test]
    fn anim_record_table_1555_builds_49_entries() {
        let mut h = Host::new();
        let cell = Far { off: 0x5000, seg: 0xa };
        h.allocs.push((0xc4, cell));
        let ret = anim_record_table_1555(&mut h);
        assert_eq!(ret, cell);
        assert_eq!(h.calls, vec!["060b(0xc4)"]);
        for (i, &off) in ANIM_HANDLERS.iter().enumerate() {
            let e = plus(cell, (i as u16) * 4);
            assert_eq!(h.read(e, 2), off.to_le_bytes(), "entry {i} off");
            assert_eq!(h.read(plus(e, 2), 2), SEL_10F8.to_le_bytes(), "entry {i} sel");
        }
        assert_eq!(h.read(plus(cell, 0xc0), 2), 0x6bu16.to_le_bytes());
        assert_eq!(h.read(plus(cell, 0xc2), 2), SEL_1090.to_le_bytes());
    }

    #[test]
    fn free_image_1888_tail_calls() {
        let mut h = Host::new();
        let p = Far { off: 0x4321, seg: 0xb };
        free_image_1888(&mut h, p);
        assert_eq!(h.calls, vec!["0833(0x4321)"]);
    }

    // ── wave-34 tests ──

    fn seed_roster(h: &mut Host, cell: Far, block: Far, count: u16, cap: u16, entries: &[u32]) {
        h.seed(
            cell,
            &[block.off.to_le_bytes(), block.seg.to_le_bytes()].concat(),
        );
        let mut bytes = vec![0u8; 4 + 4 * cap as usize + 8];
        bytes[0..2].copy_from_slice(&count.to_le_bytes());
        bytes[2..4].copy_from_slice(&cap.to_le_bytes());
        for (i, &v) in entries.iter().enumerate() {
            let o = 4 + 4 * i;
            bytes[o..o + 4].copy_from_slice(&v.to_le_bytes());
        }
        h.seed(block, &bytes);
    }

    #[test]
    fn roster_find_0088_matches_skips_zero_and_misses() {
        let mut h = Host::new();
        let cell = Far { off: 0x8000, seg: 0x1 };
        let block = Far { off: 0x4000, seg: 0x2 };
        seed_roster(&mut h, cell, block, 3, 5, &[7, 0, 9]);
        assert_eq!(roster_find_0088(&mut h, cell, 9), 2);
        assert_eq!(roster_find_0088(&mut h, cell, 8), 0xffff);
        // a zero entry never matches, even for a zero value (asm 0x00c1)
        assert_eq!(roster_find_0088(&mut h, cell, 0), 0xffff);
        // count bound: entry beyond count is invisible
        h.st16(block, 1);
        assert_eq!(roster_find_0088(&mut h, cell, 9), 0xffff);
    }

    #[test]
    fn roster_append_00f1_present_spare_and_grow() {
        // present: returns the found index without touching memory
        let mut h = Host::new();
        let cell = Far { off: 0x8000, seg: 0x1 };
        let block = Far { off: 0x4000, seg: 0x2 };
        seed_roster(&mut h, cell, block, 2, 5, &[7, 9]);
        assert_eq!(roster_append_00f1(&mut h, cell, 9), 1);
        assert!(h.calls.is_empty());
        // spare capacity: entries[count]=value, count++
        assert_eq!(roster_append_00f1(&mut h, cell, 11), 2);
        assert_eq!(h.ld16(block), 3);
        let e = plus(plus(block, 2 * 4), 4);
        assert_eq!(h.ld16(e), 11);
        assert_eq!(h.ld16(plus(e, 2)), 0);
        // grow path: full roster reallocs to capacity+0xa slots
        let mut h2 = Host::new();
        seed_roster(&mut h2, cell, block, 5, 5, &[1, 2, 3, 4, 5]);
        let got = roster_append_00f1(&mut h2, cell, 42);
        assert_eq!(got, 5);
        // realloc(cell, roster_size_0000(15)) = (15+1)*4+4 = 0x44
        assert_eq!(h2.calls, vec!["03b1(32768, 0x44)"]);
        assert_eq!(h2.ld16(plus(block, 2)), 15); // capacity = 5 + 0xa
        assert_eq!(h2.ld16(block), 6); // count++
        // sentinel dword at entry 15 (asm 0x0195); the resize's zeroed
        // first-new-entry (entry 5) is then overwritten by the append
        let e15 = plus(plus(block, 15 * 4), 4);
        assert_eq!((h2.ld16(e15), h2.ld16(plus(e15, 2))), (0xffff, 0xffff));
        let e = plus(plus(block, 5 * 4), 4);
        assert_eq!(h2.ld16(e), 42); // entries[5] = value
    }

    #[test]
    fn roster_append_00f1_grow_error_returns_ffff() {
        let mut h = Host::new();
        let cell = Far { off: 0x8000, seg: 0x1 };
        let block = Far { off: 0x4000, seg: 0x2 };
        seed_roster(&mut h, cell, block, 5, 5, &[1, 2, 3, 4, 5]);
        h.mem_error = 1; // 1120:0284 reports failure
        assert_eq!(roster_append_00f1(&mut h, cell, 9), 0xffff);
        assert_eq!(h.ld16(block), 5); // count untouched
        assert_eq!(h.ld16(plus(block, 2)), 5); // capacity untouched
    }

    #[test]
    fn roster_remove_01ec_shifts_tail_and_decrements() {
        let mut h = Host::new();
        let cell = Far { off: 0x8000, seg: 0x1 };
        let block = Far { off: 0x4000, seg: 0x2 };
        seed_roster(&mut h, cell, block, 3, 8, &[11, 22, 33]);
        roster_remove_01ec(&mut h, cell, 22);
        assert_eq!(h.ld16(block), 2); // count--
        let rd = |h: &mut Host, i: u16| {
            let e = plus(plus(block, i * 4), 4);
            let lo = h.ld16(e);
            let hi = h.ld16(plus(e, 2));
            u32::from(lo) | (u32::from(hi) << 16)
        };
        let e0 = rd(&mut h, 0);
        let e1 = rd(&mut h, 1);
        let e2 = rd(&mut h, 2);
        assert_eq!((e0, e1, e2), (11, 33, 0));
        // miss: no memory writes
        let mut h2 = Host::new();
        seed_roster(&mut h2, cell, block, 2, 8, &[11, 22]);
        roster_remove_01ec(&mut h2, cell, 99);
        assert_eq!(h2.ld16(block), 2);
    }

    #[test]
    fn menu_strings_install_06be_records_11_appends() {
        use dgroup_hh16 as dg;
        let mut h = Host::new();
        let menu = Far { off: 0x1234, seg: 0x5 };
        menu_strings_install_06be(&mut h, menu, 0x77);
        let want = [
            (0x31, dg::S_3234),
            (0x00, dg::S_3243),
            (0x32, dg::S_3245),
            (0x33, dg::S_3254),
            (0x34, dg::S_327B),
            (0x00, dg::S_32A4),
            (0x35, dg::S_32A6),
            (0x36, dg::S_32BC),
            (0x00, dg::S_32D4),
            (0x00, dg::S_32D6),
            (0x00, dg::S_32E9),
        ];
        assert_eq!(h.calls.len(), 11);
        for (i, &(pad, s)) in want.iter().enumerate() {
            assert_eq!(
                h.calls[i],
                format!("0afe(0x1234,0x77,dgroup:{s:#x},{pad:#x})"),
                "call {i}"
            );
        }
    }

    #[test]
    fn menu_dispatch_07bf_all_cases() {
        use dgroup_hh16 as dg;
        let cursor = dgroup(dg::CURSOR_PTR_62D2).off;
        let buf = dgroup(dg::BUF_6316).off;
        let screen = dgroup(dg::SCREEN_6312).off;
        // out-of-range selectors (0 and 12) return 0
        for v in [0u16, 12] {
            let mut h = Host::new();
            assert_eq!(menu_dispatch_07bf(&mut h, v), 0);
            assert!(h.calls.is_empty());
        }
        // v=2/6/9 default to 0
        for v in [2u16, 6, 9] {
            let mut h = Host::new();
            assert_eq!(menu_dispatch_07bf(&mut h, v), 0);
            assert!(h.calls.is_empty());
        }
        let mut h = Host::new();
        assert_eq!(menu_dispatch_07bf(&mut h, 1), 1);
        assert_eq!(h.calls, vec!["e17()", "0c3b()"]);
        let mut h = Host::new();
        assert_eq!(menu_dispatch_07bf(&mut h, 3), 1);
        assert_eq!(h.calls, vec![format!("1118({cursor:#x})")]);
        let mut h = Host::new();
        assert_eq!(menu_dispatch_07bf(&mut h, 4), 1);
        assert_eq!(h.calls.len(), 2);
        assert_eq!(h.calls[0], format!("0e39({buf:#x},0x9000)"));
        assert_eq!(h.calls[1], format!("0c15(0x9000)"));
        let mut h = Host::new();
        assert_eq!(menu_dispatch_07bf(&mut h, 5), 1);
        assert_eq!(h.calls, vec!["6b4e()"]);
        let mut h = Host::new();
        assert_eq!(menu_dispatch_07bf(&mut h, 7), 1);
        assert_eq!(
            h.calls,
            vec![
                format!("0e39({buf:#x},0x9000)"),
                format!("1eca(0x9000,0x9000,{cursor:#x},{buf:#x})")
            ]
        );
        let mut h = Host::new();
        assert_eq!(menu_dispatch_07bf(&mut h, 8), 1);
        assert_eq!(
            h.calls,
            vec![
                format!("0e39({screen:#x},0x9000)"),
                format!("e17_4f(0x9000,0x9000,{cursor:#x},{screen:#x})")
            ]
        );
        // v=10: e17 then the FLAG_893E fallthrough toggle
        for (init, want) in [(0u8, 1u8), (1, 0), (0xff, 0)] {
            let mut h = Host::new();
            h.st8(dgroup(dg::FLAG_893E), init);
            assert_eq!(menu_dispatch_07bf(&mut h, 10), 1);
            assert_eq!(h.ld8(dgroup(dg::FLAG_893E)), want, "init {init}");
            assert_eq!(h.calls[0], "e17()");
        }
        // v=11: the FLAG_71CE toggle
        for (init, want) in [(0u8, 1u8), (7, 0)] {
            let mut h = Host::new();
            h.st8(dgroup(dg::FLAG_71CE), init);
            assert_eq!(menu_dispatch_07bf(&mut h, 11), 1);
            assert_eq!(h.ld8(dgroup(dg::FLAG_71CE)), want);
        }
    }

    #[test]
    fn anim_menu_install_08f5_ids_from_dgroup() {
        use dgroup_hh16 as dg;
        let mut h = Host::new();
        h.st16(dgroup(dg::COUNT_3232), 3);
        h.st8(dgroup(dg::FLAG_71CE), 1);
        let menu = Far { off: 0x2100, seg: 0x5 };
        anim_menu_install_08f5(&mut h, menu);
        assert_eq!(
            h.calls,
            vec!["0bdb(0x2100,310)", "0b85(0x2100,311,1)"] // 100*3+0xa / +0xb
        );
    }

    #[test]
    fn anim_096e_creates_text_record() {
        let mut h = Host::new();
        let s = Far { off: 0x7000, seg: 0x4 };
        h.seed(s, b"abc\0");
        let handle = Far { off: 0x6000, seg: 0x9 };
        h.mallocs.push((0x93, handle));
        let ret = anim_096e(&mut h, s, 5, 6, 7);
        assert_eq!(ret, handle);
        assert_eq!(h.tally, -1);
        assert_eq!(
            h.calls,
            vec![
                "scope(0x10f8,0x958)",
                "415e(0x93)",
                "15dc(0x7000)=3",
                "0042(0x6000,-1,0x7000,3,5,6,7,0)",
                "tally(-1)",
            ]
        );
        // null string: len 0, no strlen
        let mut h2 = Host::new();
        h2.mallocs.push((0x93, handle));
        anim_096e(&mut h2, Far::NULL, 0, 0, 0);
        assert!(h2.calls.iter().any(|c| c == "0042(0x6000,-1,0x0,0,0,0,0,0)"));
        assert!(!h2.calls.iter().any(|c| c.starts_with("15dc")));
        // malloc failure: h = 0:0, no 0042, no tally
        let mut h3 = Host::new();
        assert_eq!(anim_096e(&mut h3, s, 0, 0, 0), Far::NULL);
        assert_eq!(h3.calls, vec!["scope(0x10f8,0x958)", "415e(0x93)"]);
        assert_eq!(h3.tally, 0);
    }

    #[test]
    fn anim_0a38_scan_and_vcall() {
        let mut h = Host::new();
        let obj = Far { off: 0x3000, seg: 0x6 };
        anim_0a38(&mut h, obj);
        assert_eq!(h.calls, vec!["scope(0x10f8,0xa22)", "030b(0x3000,0x0)", "tally(+5)", "vtbl0(0x3000,3)"]);
        // null obj: scope only
        let mut h2 = Host::new();
        anim_0a38(&mut h2, Far::NULL);
        assert_eq!(h2.calls, vec!["scope(0x10f8,0xa22)"]);
        assert_eq!(h2.tally, 0);
    }

    #[test]
    fn anim_0ad7_clone_paths() {
        let mut h = Host::new();
        let src = Far { off: 0x3000, seg: 0x6 };
        let handle = Far { off: 0x6000, seg: 0x9 };
        h.mallocs.push((0x93, handle));
        assert_eq!(anim_0ad7(&mut h, src), handle);
        assert_eq!(
            h.calls,
            vec!["scope(0x10f8,0xac1)", "415e(0x93)", "0313(0x6000,0x3000)", "tally(-1)"]
        );
        assert_eq!(h.tally, -1);
        // null src → 0:0 before the malloc
        let mut h2 = Host::new();
        assert_eq!(anim_0ad7(&mut h2, Far::NULL), Far::NULL);
        assert_eq!(h2.calls, vec!["scope(0x10f8,0xac1)"]);
        // malloc failure → 0:0 after the malloc
        let mut h3 = Host::new();
        assert_eq!(anim_0ad7(&mut h3, src), Far::NULL);
        assert_eq!(h3.calls, vec!["scope(0x10f8,0xac1)", "415e(0x93)"]);
    }

    #[test]
    fn anim_0c4a_reads_cell6_field() {
        let mut h = Host::new();
        let cell = Far { off: 0x8000, seg: 0x1 };
        let block = Far { off: 0x4000, seg: 0x2 };
        // the far stored at cell+6 → block (asm 0x0c62 `les bx,es:[bx+6]`)
        h.seed(plus(cell, 6), &[block.off.to_le_bytes(), block.seg.to_le_bytes()].concat());
        h.st16(plus(block, 0x21), 0xaabb);
        h.st16(plus(block, 0x23), 0xccdd);
        assert_eq!(anim_0c4a(&mut h, cell), 0xccddaabb);
        assert_eq!(anim_0c4a(&mut h, Far::NULL), 0);
    }

    #[test]
    fn anim_0d01_default_record_and_src_path() {
        let mut h = Host::new();
        let dst = Far { off: 0x5000, seg: 0xa };
        let src = Far { off: 0x3000, seg: 0x6 };
        // src path: one 0caa call, dst untouched
        assert_eq!(anim_0d01(&mut h, dst, src, 0x1234), dst);
        assert_eq!(h.calls, vec!["0caa(0x5000,0x3000,0x1234)"]);
        // null src: the 17-word default record (asm 0x0d45-0x0d95)
        let mut h2 = Host::new();
        assert_eq!(anim_0d01(&mut h2, dst, Far::NULL, 0), dst);
        assert!(h2.calls.is_empty());
        let want: [u16; 17] = [
            0, 0, 0, 0xffff, 0xffff, 0xffff, 0, 9, 0, 0, 0, 0, 0, 0xffff, 0xffff, 1, 1,
        ];
        for (i, &w) in want.iter().enumerate() {
            assert_eq!(h2.ld16(plus(dst, (i as u16) * 2)), w, "word {i}");
        }
    }

    #[test]
    fn anim_150d_reads_runtime_mode_far() {
        use dgroup_hh16 as dg;
        let mode_val = Far { off: 0x8112, seg: 0x7 };
        let mut h2 = Host::new();
        h2.st16(dgroup(dg::MODE_FAR_1498), mode_val.off);
        h2.st16(plus(dgroup(dg::MODE_FAR_1498), 2), mode_val.seg);
        anim_150d(&mut h2, Far { off: 0x5000, seg: 0xa }, 1, 2, 3, 4);
        assert_eq!(h2.calls, vec!["4c63(0x5000,1,2,3,4,0x8112:0x7)"]);
        // null guard
        let mut h3 = Host::new();
        assert_eq!(anim_150d(&mut h3, Far::NULL, 0, 0, 0, 0), Far::NULL);
        assert!(h3.calls.is_empty());
    }

    #[test]
    fn anim_0f98_0fc3_byte_get_set() {
        let mut h = Host::new();
        let obj = Far { off: 0x3000, seg: 0x6 };
        h.st8(plus(obj, 0xa), 0x5a);
        assert_eq!(anim_0f98(&mut h, obj), 0x5a);
        assert_eq!(anim_0f98(&mut h, Far::NULL), 0);
        anim_0fc3(&mut h, obj, 0x21);
        assert_eq!(h.ld8(plus(obj, 0xa)), 0x21);
        anim_0fc3(&mut h, Far::NULL, 0x99); // no fault, no write
        assert_eq!(h.ld8(plus(obj, 0xa)), 0x21);
    }

    #[test]
    fn anim_0c16_0cc7_0dbb_returns() {
        let mut h = Host::new();
        let p = Far { off: 0x3000, seg: 0x6 };
        assert_eq!(anim_0c16(&mut h, p), Far { off: 0x1122, seg: 0x33 });
        assert_eq!(h.calls, vec!["0905(0x3000)"]);
        assert_eq!(anim_0c16(&mut h, Far::NULL), Far::NULL);
        assert_eq!(anim_0cc7(&mut h, p, 0x10, 0x20), 0x77);
        assert_eq!(anim_0cc7(&mut h, Far::NULL, 0, 0), 0);
        assert_eq!(anim_0dbb(&mut h, p, Far { off: 1, seg: 2 }, 0x40), Far { off: 0x4433, seg: 0x33 });
        assert_eq!(anim_0dbb(&mut h, Far::NULL, Far::NULL, 0), Far::NULL);
        // 0bba/0be8 guard and forward
        anim_0bba(&mut h, p, 0x501);
        anim_0be8(&mut h, p, 0x502);
        anim_0bba(&mut h, Far::NULL, 0);
        assert_eq!(h.calls[3], "0684(0x3000,0x501)");
        assert_eq!(h.calls[4], "0856(0x3000,0x502)");
        assert_eq!(h.calls.len(), 5);
    }

    fn p() -> Far {
        Far { off: 0x3000, seg: 0x6 }
    }

    #[test]
    fn anim_0b64_0b8a_forwarders() {
        let mut h = Host::new();
        anim_0b64(&mut h, 1, 2, 3);
        assert_eq!(h.calls, vec!["31ed(0x1,0x2,0x3)"]);
        assert_eq!(anim_0b8a(&mut h, 0), Far::NULL);
        assert_eq!(anim_0b8a(&mut h, 9), Far { off: 0xbeef, seg: 0x33 });
        assert_eq!(h.calls[1], "501b(0x9)");
    }

    #[test]
    fn forwarder_family_targets_and_guards() {
        // Every guarded 1060-forwarding handler (the 38 null-checked
        // members of the ANIM_HANDLERS band): non-null → exactly one
        // 1060 call; null → zero calls. 096e/0a38/0ad7 (EH preambles),
        // 0b64/0b8a (unguarded 10f0 forwards), 0c4a/0d01/0f98/0fc3
        // (memory laws) carry their own tests above.
        type Case = (&'static str, Box<dyn Fn(&mut Host, Far)>);
        let cases: Vec<Case> = vec![
            ("0684", Box::new(|h, t| anim_0bba(h, t, 1))),
            ("0856", Box::new(|h, t| anim_0be8(h, t, 1))),
            ("0905", Box::new(|h, t| {
                anim_0c16(h, t);
            })),
            (
                "0929",
                Box::new(|h, t| anim_0c7f(h, t, 1, 2, 3, 4, 5, 6, 7, 8, 9)),
            ),
            ("0b02", Box::new(|h, t| {
                anim_0cc7(h, t, 1, 2);
            })),
            ("0caa", Box::new(|h, t| {
                anim_0dbb(h, t, t, 1);
            })),
            ("0cc3", Box::new(|h, t| anim_0df7(h, t, 1, 2, 3, 4, 5))),
            ("0e88", Box::new(|h, t| {
                anim_0e32(h, t, 1, 2);
            })),
            ("0f29", Box::new(|h, t| anim_0e6e(h, t, 1, 2, 3))),
            (
                "0f8f",
                Box::new(|h, t| anim_0ea6(h, t, 1, 2, 3, 4, 5, 6, 7, 8, 9)),
            ),
            ("1bed", Box::new(|h, t| anim_0eee(h, t, 1, 2, 3, 4))),
            ("1dbd", Box::new(|h, t| anim_0f26(h, t, 1, 2, 3, 4, 5))),
            ("0d89", Box::new(|h, t| anim_0f61(h, t, 1, 2, 3, 4))),
            ("2269", Box::new(|h, t| {
                anim_0ff3(h, t, 1, 2, 3);
            })),
            ("22c3", Box::new(|h, t| anim_1031(h, t, 1, 2))),
            ("26f9", Box::new(|h, t| {
                anim_1063(h, t, 1, 2);
            })),
            ("2781", Box::new(|h, t| {
                anim_109f(h, t, 1);
            })),
            ("2834", Box::new(|h, t| {
                anim_10d6(h, t);
            })),
            ("2a45", Box::new(|h, t| {
                anim_110a(h, t);
            })),
            ("2adf", Box::new(|h, t| {
                anim_113e(h, t);
            })),
            ("2d4e", Box::new(|h, t| {
                anim_1172(h, t, 1);
            })),
            ("2fcc", Box::new(|h, t| anim_11a8(h, t, 1))),
            ("30b4", Box::new(|h, t| anim_11d6(h, t, 1, 2))),
            ("3686", Box::new(|h, t| {
                anim_1207(h, t);
            })),
            ("36a6", Box::new(|h, t| anim_123b(h, t, 1))),
            ("370a", Box::new(|h, t| anim_1269(h, t, 1, 2, 3))),
            ("39c9", Box::new(|h, t| anim_129d(h, t, 1, 2, 3))),
            ("3c24", Box::new(|h, t| {
                anim_12d1(h, t, 1, 2, 3, 4);
            })),
            ("3d5e", Box::new(|h, t| {
                anim_1316(h, t, 1, 2, 3);
            })),
            ("3de1", Box::new(|h, t| anim_1359(h, t, 1, 2))),
            ("3e03", Box::new(|h, t| anim_1389(h, t, 1, 2))),
            ("3e56", Box::new(|h, t| anim_13bb(h, t, 1, 2))),
            ("4116", Box::new(|h, t| {
                anim_13ed(h, t);
            })),
            ("415b", Box::new(|h, t| anim_141f(h, t, 1, 2))),
            ("4675", Box::new(|h, t| anim_1451(h, t, 1, 2))),
            ("482a", Box::new(|h, t| anim_1481(h, t))),
            ("483f", Box::new(|h, t| {
                anim_14ab(h, t);
            })),
            ("4856", Box::new(|h, t| anim_14dd(h, t, 1, 2))),
            ("4c63", Box::new(|h, t| {
                anim_150d(h, t, 1, 2, 3, 4);
            })),
        ];
        assert_eq!(cases.len(), 39); // 48 handlers − 9 with dedicated tests
        for (target, f) in &cases {
            let mut h = Host::new();
            f(&mut h, p());
            assert_eq!(h.calls.len(), 1, "target {target}: got {:?}", h.calls);
            assert!(
                h.calls[0].starts_with(&format!("{target}(")),
                "target {target}: got {}",
                h.calls[0]
            );
            let mut h2 = Host::new();
            f(&mut h2, Far::NULL);
            assert!(h2.calls.is_empty(), "target {target} must be guarded");
        }
    }
}
