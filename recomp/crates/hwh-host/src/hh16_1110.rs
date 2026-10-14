//! hwh-host::hh16_1110 — HH16.EXE + UNLOCK.EXE seg-1110: the application
//! shell — WinMain, the main WndProc, the DDE server, the message pump,
//! the idle integrator, the modifier-key masks, the cleanup/quit path —
//! plus the nine engine-facing helper bodies Ghidra never emitted.
//!
//! # Sources & method
//!
//! Every body is ported from the decomp text cross-checked
//! instruction-by-instruction against a full capstone 16-bit disassembly
//! of both segments with NE-fixup resolution (this wave parsed each NE
//! directly: HH16.EXE seg-1110 = entry 35, file 0x62200, len 0x1c7a;
//! UNLOCK.EXE seg-1110 = entry 35, file 0x60400, len 0x1c32; the cite
//! law `seg = 0x1000 + 8*(entry−1)` holds for both images; fixup
//! records `(B srcinfo, B tgtinfo, H srcoff, H t1, H t2)` with
//! `tgtinfo&3==1` = import-by-ordinal `(module-ref, ordinal)` and
//! `==0` = internal `(segment-entry, offset)`; UNLOCK's segment table
//! lives at ne+0x40 — its ne+0x22 header word does not point at it).
//!
//! HH16↔UNLOCK body identity was verified by aligning the 53 prologue
//! starts of each segment (the `8c d0 90 45 55` Borland far-prologue
//! scan) and comparing the normalized instruction streams: branch
//! targets resolved through the function map, import fixups through
//! (module, ordinal), DGROUP operands correlated positionally — 44 of
//! the 46 bodies match with zero conflicts; WndProc's three
//! `jmp word cs:[bx+…]` tables compare entry-by-entry under the uniform
//! −0x48 drift (HH16 tables at 0x138e/0x1372/0x1362, 7/14/8 entries).
//!
//! # Census (46 bodies per binary)
//!
//! | body | HH16 | UNLOCK | decomp (hh16 / unlock_raw.c) |
//! |---|---|---|---|
//! | [`FUN_1110_0000`] | 0000 | 0000 | 36009 / 35802 |
//! | [`FUN_1110_00d7`] | 00d7 | 00d7 | 36050 / 35843 |
//! | [`dde_callback_013f`] | 013f | 013f | 36124 / 35917 |
//! | [`FUN_1110_0265`] | 0265 | 0265 | 36235 / 36029 |
//! | [`FUN_1110_02fe`] | 02fe | 02fe | 36320 / 36114 |
//! | [`FUN_1110_0362`] | 0362 | 0362 | 36354 / 36149 |
//! | [`FUN_1110_041b`] | 041b | 041b | 36464 / 36259 — **divergent** |
//! | [`fpe_handler_04b1`] | 04b1 | 04a1 | — (unemitted) |
//! | [`FUN_1110_04e9`] | 04e9 | 04d9 | 36559 / 36332 |
//! | [`FUN_1110_052f`] | 052f | 051f | 36620 / 36393 |
//! | [`FUN_1110_05be_hh16`]/[`FUN_1110_05be_unlock`] | 05be | 05ae | 36659 / 36432 — **divergent** |
//! | [`FUN_1110_0774`] | 0774 | 072c | 36936 / 36678 |
//! | [`FUN_1110_0789`] | 0789 | 0741 | 36950 / 36692 |
//! | [`FUN_1110_07ed`] | 07ed | 07a5 | 37033 / 36775 |
//! | [`FUN_1110_0816`] | 0816 | 07ce | 37050 / 36792 |
//! | [`FUN_1110_088a`] | 088a | 0842 | 37084 / 36826 |
//! | [`FUN_1110_08e3`] | 08e3 | 089b | 37111 / 36851 |
//! | [`FUN_1110_0974`] | 0974 | 092c | 37147 / 36887 |
//! | [`FUN_1110_0af2`] | 0af2 | 0aaa | 37358 / 37098 |
//! | [`FUN_1110_0b0c`] | 0b0c | 0ac4 | 37374 / 37114 |
//! | [`clear_display_0b59`] | 0b59 | 0b11 | — (unemitted) |
//! | [`FUN_1110_0b79`] | 0b79 | 0b31 | 37398 / 37138 |
//! | [`FUN_1110_0be0`] | 0be0 | 0b98 | 37424 / 37164 |
//! | [`wndproc_0c19`] | 0c19 | 0bd1 | 37442 / 37182 |
//! | [`FUN_1110_139c`] | 139c | 1354 | 38380 / 38120 |
//! | [`FUN_1110_1400`] | 1400 | 13b8 | 38412 / 38152 |
//! | [`FUN_1110_143b`] | 143b | 13f3 | 38434 / 38174 |
//! | [`FUN_1110_145a`] | 145a | 1412 | 38451 / 38191 |
//! | [`FUN_1110_1479`] | 1479 | 1431 | 38468 / 38208 |
//! | [`event_pump_14a8`] | 14a8 | 1460 | — (unemitted) |
//! | [`capture_pump_1523`] | 1523 | 14db | — (unemitted) |
//! | [`peek_mouse_1549`] | 1549 | 1501 | — (unemitted; ← 10b8:1373) |
//! | [`flush_mouse_15ad`] | 15ad | 1565 | — (unemitted; ← 10b8:13c6) |
//! | [`flush_mouse_remove_15da`] | 15da | 1592 | — (unemitted; ← 10b8:13b2) |
//! | [`FUN_1110_1607`] | 1607 | 15bf | 38488 / 38228 |
//! | [`FUN_1110_16c4`] | 16c4 | 167c | 38516 / 38256 |
//! | [`client_delta_1744`] | 1744 | 16fc | — (unemitted; ← 1100:0df2/0dff) |
//! | [`client_mouse_1784`] | 1784 | 173c | — (unemitted; ← 1020/1050/1058/1078/1088) |
//! | [`capture_byte_17cb`] | 17cb | 1783 | — (unemitted; same callers) |
//! | [`capture_byte_tail_17e7`] | 17e7 | 179f | — (unemitted) |
//! | [`button_down_1800`] | 1800 | 17b8 | — (unemitted; same callers) |
//! | [`FUN_1110_1850`] | 1850 | 1808 | 38551 / 38291 |
//! | [`FUN_1110_187d`] | 187d | 1835 | 38566 / 38306 |
//! | [`FUN_1110_18e5`] | 18e5 | 189d | 38588 / 38328 |
//! | [`capability_mask_1938`] | 1938 | 18f0 | — (unemitted; ← 1060:4efe/50b5) |
//! | [`mask_to_record_1952`] | 1952 | 190a | — (unemitted; ← 1100:076a) |
//! | [`FUN_1110_19ca`] | 19ca | 1982 | 38647 / 38387 |
//! | [`FUN_1110_1a7d`] | 1a7d | 1a35 | 38696 / 38436 |
//! | [`async_mask_1ba5`] | 1ba5 | 1b5d | — (unemitted) |
//! | [`FUN_1110_1bc3`] | 1bc3 | 1b7b | 38809 / 38549 |
//! | [`FUN_1110_1c0d`] | 1c0d | 1bc5 | 38840 / 38580 |
//! | [`get_mask_1c3e`] | 1c3e | 1bf6 | — (unemitted; ← mask_to_record) |
//! | [`FUN_1110_1c5c`] | 1c5c | 1c14 | 38858 / 38598 |
//!
//! "(unemitted)" bodies have no Ghidra decomp text; they were recovered
//! from the raw asm and located via a binary-wide NE fixup/xref sweep
//! (every fixup in both images targeting seg-1110 offsets outside the
//! decomp function list; callers cited above).
//!
//! # UNLOCK 1110 ALIAS TABLE (wave-31, byte-verified)
//!
//! unlock_raw.c defines 35 `FUN_1110_*` bodies in seg-1110. Six share
//! their HH16 offsets (0000, 00d7, 0265, 02fe, 0362, 041b) and are
//! census-covered above; 0aaa/15bf are census-covered via the hh16_10b0
//! twin cites; the remaining 27 ids are the rows below. Each was
//! re-verified this wave against its ported body by normalized capstone
//! CS_MODE_16 stream comparison over prologue..next-prologue: own-
//! segment near targets and internal far-call fixups → (prologue-start
//! ordinal, delta-from-start), other-segment far targets → (label,
//! toff), import fixups → (module, ordinal), and every DGROUP-carrying
//! word (displacements AND `offset` immediates) → twin-map rank through
//! the DGROUP map above plus [`dgroup_lit`]. Both images' fixup `t1` is
//! cite-space (`0x1000 + 8*(t1−1)`); UNLOCK's segment TABLE row is
//! `t1 + 4` (its 1110 is table row 39, file 0x60400). Classes: `exact`
//! = file bytes equal (far-call file words are 0xffff placeholders in
//! both images; fixup-resolved targets compared); `twin` = equal modulo
//! the counted twin-mapped DGROUP words. No UNLOCK-only body exists:
//! 05ae is the 05be two-flavor split, already ported in full as
//! [`FUN_1110_05be_unlock`]. Map corrections (asm wins): the key-cache
//! displacement is 0x8c57+vk ↔ 0x833f+vk (the decomp renders it negated
//! as `param + -0x73a9`/`-0x7cc1`); the integral cell spans
//! 0x3782/84 ↔ 0x2f94/96; the RTL ctype-reader pair 0x4a73 ↔ 0x4285
//! (−0x7ee band) also appears as a `test [bx+disp],0xe` operand.
//!
//! | UNLOCK id | UN asm | body | HH16 asm | class | decomp u/h | evidence |
//! |---|---|---|---|---|---|---|
//! | FUN_1110_04d9 | 04d9-051e | [`FUN_1110_04e9`] | 04e9-052e | twin | 36332/36559 | 1 word: "Mac Window" 0x3430↔0x3c1e |
//! | FUN_1110_051f | 051f-05ad | [`FUN_1110_052f`] | 052f-05bd | twin | 36393/36620 | 3 words: ".EXE" 0x2e3d↔0x355c, ctype 0x4285↔0x4a73, "Mac Window" |
//! | FUN_1110_05ae | 05ae-072b | [`FUN_1110_05be_unlock`] | = UNLOCK asm | div-by-design | 36432/36659 | vs [`FUN_1110_05be_hh16`]: 2KB vs 4KB stack (UN 0x05b5/HH 0x05c5), HH-only `SetHandleCount(0x28)` (HH 0x05ec-0x05ee), UnMain bounded copy vs prefs `Name`+fatal (UN 0x0665-0x067c) |
//! | FUN_1110_072c | 072c-0740 | [`FUN_1110_0774`] | 0774-0788 | exact | 36678/36936 | all words equal |
//! | FUN_1110_0741 | 0741-07a4 | [`FUN_1110_0789`] | 0789-07ec | twin | 36692/36950 | 2 words: alloc literals 0x2f39↔0x3728, 0x2f60↔0x374f |
//! | FUN_1110_07a5 | 07a5-07cd | [`FUN_1110_07ed`] | 07ed-0815 | twin | 36775/37033 | 1 word: "Quitting" 0x2f86↔0x3775 |
//! | FUN_1110_07ce | 07ce-0841 | [`FUN_1110_0816`] | 0816-0889 | twin | 36792/37050 | 2 words: instance 0x59b6/b8↔0x62ce/d0 |
//! | FUN_1110_0842 | 0842-089a | [`FUN_1110_088a`] | 088a-08e2 | twin | 36826/37084 | 5 words: accel 0x8234↔0x8b4c ×2, instance ×3 |
//! | FUN_1110_089b | 089b-092b | [`FUN_1110_08e3`] | 08e3-0973 | twin | 36851/37111 | 3 words: dialog-mode 0x2bee↔0x3306 ×2, quit 0x2d06↔0x341e |
//! | FUN_1110_092c | 092c-0aa9 | [`FUN_1110_0974`] | 0974-0af1 | twin | 36887/37147 | 17 words: tick ×7, idle-limit ×3, idle/paint latches ×4, cmd buf ×2, quit |
//! | FUN_1110_0ac4 | 0ac4-0b10 | [`FUN_1110_0b0c`] | 0b0c-0b58 | exact | 37114/37374 | all words equal |
//! | FUN_1110_0b31 | 0b31-0b97 | [`FUN_1110_0b79`] | 0b79-0bdf | twin | 37138/37398 | 1 word: roster 0x5a38↔0x6350 |
//! | FUN_1110_0b98 | 0b98-0bd0 | [`FUN_1110_0be0`] | 0be0-0c18 | exact | 37164/37424 | all words equal |
//! | FUN_1110_1354 | 1354-13b7 | [`FUN_1110_139c`] | 139c-13ff | twin | 38120/38380 | 3 words: palette-claimed 0x2d0c↔0x3424 ×3 |
//! | FUN_1110_13b8 | 13b8-13f2 | [`FUN_1110_1400`] | 1400-143a | twin | 38152/38412 | 4 words: capture latches 0x833c/d/e↔0x8c54/55/56 |
//! | FUN_1110_13f3 | 13f3-1411 | [`FUN_1110_143b`] | 143b-1459 | twin | 38174/38434 | 1 word: capturing 0x833e↔0x8c56 |
//! | FUN_1110_1412 | 1412-1430 | [`FUN_1110_145a`] | 145a-1478 | twin | 38191/38451 | 2 words: cap latches 0x833c/d↔0x8c54/55 |
//! | FUN_1110_1431 | 1431-145f | [`FUN_1110_1479`] | 1479-14a7 | twin | 38208/38468 | 2 words: event-hook 0x2f90↔0x377e ×2 |
//! | FUN_1110_167c | 167c-16fb | [`FUN_1110_16c4`] | 16c4-1743 | twin | 38256/38516 | 5 words: thing 0x0d8c/8e↔0x1498/9a ×5 |
//! | FUN_1110_1808 | 1808-1834 | [`FUN_1110_1850`] | 1850-187c | exact | 38291/38551 | all words equal (self-call fixup 0x1835↔0x187d normalizes to ordinal 43) |
//! | FUN_1110_1835 | 1835-189c | [`FUN_1110_187d`] | 187d-18e4 | twin | 38306/38566 | 8 words: carry 0x2f9c↔0x378a ×3, now ×2, integral 0x2f94↔0x3782 ×2 + 0x2f96↔0x3784 |
//! | FUN_1110_189d | 189d-18ef | [`FUN_1110_18e5`] | 18e5-1937 | twin | 38328/38588 | 1 word: palette gate 0x7f1c↔0x8834 |
//! | FUN_1110_1982 | 1982-1a34 | [`FUN_1110_19ca`] | 19ca-1a7c | twin | 38387/38647 | 4 words: key cache 0x833f↔0x8c57 ×4 |
//! | FUN_1110_1a35 | 1a35-1b5c | [`FUN_1110_1a7d`] | 1a7d-1ba4 | exact | 38436/38696 | all words equal |
//! | FUN_1110_1b7b | 1b7b-1bc4 | [`FUN_1110_1bc3`] | 1bc3-1c0c | exact | 38549/38809 | all words equal |
//! | FUN_1110_1bc5 | 1bc5-1bf5 | [`FUN_1110_1c0d`] | 1c0d-1c3d | exact | 38580/38840 | all words equal |
//! | FUN_1110_1c14 | 1c14-1c31 | [`FUN_1110_1c5c`] | 1c5c-1c79 | exact | 38598/38858 | all words equal |
//!
//! # ASM-vs-decomp corrections
//!
//! * The `xor ax,ax`/`mov ax,N` + `lcall 1000:41cb` prologues (and the
//!   trace-tag pushes Ghidra folds into `FUN_1000_41cb(tag, line)`) are
//!   the Borland `__stkchk` stack check (maint.rs decode) — skipped, no
//!   modeled state.
//! * seg-1000 RTL: `FUN_1000_156c`=strcpy, `14b6`=strcat, `15dc`=strlen
//!   (capped 0xffff), `1598`=stricmp, `1600`=strncpy (NUL-padded),
//!   `1634`=strstr, `3d10`=atoi (hh16_raw.c:1632/1494/1711/1668/1741/
//!   1784/4583). They run over [`Seg1110Host::mem_read`]/[`mem_write`]
//!   instead of trait methods.
//! * DDEML is imported by ordinal directly from seg-1110 (fixups
//!   `tf&3==1`): 2=DdeInitialize, 3=DdeUninitialize, 16=DdeGetData
//!   (shape `(hData, dst, cbMax, cbOff)`), 21=DdeCreateStringHandle,
//!   22=DdeFreeStringHandle (shape `(idInst, hsz)→BOOL`; the 16/22 names
//!   are shape-matched), 27=DdeNameService. The callback's transaction
//!   codes are the documented DDEML constants: 0x8002 XTYP_REGISTER,
//!   0x1062 XTYP_CONNECT, 0x4050 XTYP_EXECUTE, 0x80c2
//!   XTYP_CONNECT_CONFIRM.
//! * The USER/GDI/KERNEL import thunks take the engine's reversed
//!   argument order on the wire (`(lparam, wparam, msg, hwnd)`-style;
//!   the `push cs; call rel16` far-call simulation produces the same
//!   frame as a real far call, args at [bp+6]). The trait methods keep
//!   the natural order and document the observed frame.
//! * WndProc entry frame (asm 0c2d-0c30, `retf 0xa`): `[bp+6]`=lParam
//!   dword, `[bp+0xa]`=wParam, `[bp+0xc]`=msg, `[bp+0xe]`=hwnd word.
//!   Confirmed per-arm: the dispatch compares `[bp+0xc]` (`cmp di,0x201`
//!   0x105f), the VK remap reads `[bp+0xa]` (`sub bx,0x21` 0x1123),
//!   WM_MOUSEMOVE's POINT comes from `[bp+6]` (0x0ff4), BeginPaint takes
//!   `si=[bp+0xe]` (0x0ecc).
//! * [`FUN_1110_041b`] divergence: HH16 fetches the required-byte count
//!   from the configuration (`10c0:0afc("Min Memory", buf, 0x14)`, then
//!   `atoi(buf)` — asm 0x0438-0x0462); UNLOCK hard-codes 2500000
//!   (`mov dword [bp-8],0x2625a0` UNLOCK 0x0433) rendered with
//!   `_WSPRINTF(buf,"%ld",…)` (UNLOCK 0x0445). The gate messages are
//!   `(title, " can only run with ", buf, " or more bytes…")` in both.
//! * [`FUN_1110_05be`] divergence: HH16 (a) requests a 4 KB stack frame
//!   (UNLOCK 2 KB), (b) issues `SetHandleCount(0x28)` (HH16 0x0621,
//!   absent in UNLOCK), (c) fetches the prefs.ini `Name` entry into the
//!   title buffer and treats a non-empty result as the fatal
//!   prefs-missing error, while UNLOCK bounded-copies the literal
//!   `UnMain` (`1000:1600(0x8134 ← "UnMain", 0x100)` + explicit NUL at
//!   0x8233, UNLOCK 0x0665-0x0678) and always proceeds.
//!
//! # DGROUP map (HH16 ↔ UNLOCK, positional correlation, zero conflicts)
//!
//! 0x1498/49a↔0d8c/8e thing ptr · 0x2016↔0x1902 dispatch word ·
//! 0x3306↔0x2bee dialog-mode · 0x341c↔0x2d04 cmd-show · 0x341e↔0x2d06
//! quit · 0x341f↔0x2d07 idle latch · 0x3420↔0x2d08 paint ·
//! 0x3421↔0x2d09 modal-up · 0x3422↔0x2d0a modal hwnd ·
//! 0x3424↔0x2d0c palette-claimed · 0x3782/84↔0x2f94/96 integral ·
//! 0x3786↔0x2f98 now · 0x378a↔0x2f9c carry · 0x377e↔0x2f90 event-hook ·
//! 0x62ce/d0↔0x59b6/b8 instance · 0x62da/dc↔0x59c2/c4 restore far ptr ·
//! 0x62ee↔0x59d6 idle limit · 0x6350↔0x5a38 roster ·
//! 0x6c60/62↔0x6348/a CD path · 0x8834↔0x7f1c palette gate ·
//! 0x8a40↔0x8128 DDE inst · 0x8a44/46↔0x812c/e service HSZ ·
//! 0x8a48/4a↔0x8130/2 "System" HSZ · 0x8a4c↔0x8134 title[0x100] ·
//! 0x8b4c↔0x8234 accel · 0x8b4e↔0x8236 cmd[0x50] · 0x8c4e/50↔0x8336/8
//! tick · 0x8c52↔0x833a clicks · 0x8c54↔0x833c · 0x8c55↔0x833d ·
//! 0x8c56↔0x833e capture latches · 0xb5c↔0x44a paint gate · key cache
//! 0x8c57+vk↔0x833f+vk (the decomp prints these displacements negated
//! as `param + -0x73a9`/`-0x7cc1` — same cells; the same-band RTL ctype
//! reader pair is 0x4a73↔0x4285).
//!
//! DGROUP string literals are byte-verified in both binaries; offset
//! pairs live in [`dgroup_lit`]. Unwired infrastructure: nothing outside
//! this module consumes it; zero render delta.

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp for cross-reference.

use crate::maint::Far;

/// DGROUP selector for both binaries (the decomp `_1150_` label suffixes).
pub const DGROUP: u16 = 0x1150;

/// Scratch selector for ss:[bp-N] locals. Ported bodies mirror their
/// frames with [`lp`]; test far-memory keys on (seg, off), so locals and
/// DGROUP coexist without collision.
pub const LOCAL_SEG: u16 = 0x7f00;

/// ss:[bp+`off`] mirror (16-bit wrap, e.g. `lp(-0x102)`).
pub fn lp(off: i16) -> Far {
    Far { seg: LOCAL_SEG, off: off as u16 }
}

/// `ds:DGROUP + off`.
pub fn dg(off: u16) -> Far {
    Far { seg: DGROUP, off }
}

// =====================================================================
// DGROUP state
// =====================================================================

/// Every DGROUP cell the seg-1110 bodies read or write; field names
/// carry the HH16 offset, the doc the UNLOCK equivalent.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct DgroupState {
    /// 0x1498/49a ↔ 0d8c/8e — thing far ptr (16c4, WndProc click arm).
    pub thing_1498: Far,
    /// 0x2016 ↔ 0x1902 — the dispatch word the WndProc default arm
    /// compares the message against (runtime-initialized; asm 0x1311).
    pub msg_id_2016: u16,
    /// 0x3306 ↔ 0x2bee — nonzero routes 08e3 through IsDialogMessage.
    pub dialog_mode_3306: u16,
    /// 0x341c ↔ 0x2d04 — cmd-show latch (05be, asm 0x06d9).
    pub cmd_show_341c: u16,
    /// 0x341e ↔ 0x2d06 — quit flag (0af2 sets, 0974 polls).
    pub quit_341e: u8,
    /// 0x341f ↔ 0x2d07 — the 1058_01fc latch gating the idle drain.
    pub idle_flag_341f: u8,
    /// 0x3420 ↔ 0x2d08 — paint-pending flag (0974 → 00d7).
    pub paint_3420: u8,
    /// 0x3421 ↔ 0x2d09 — modal-up flag (WndProc 0x1c arm).
    pub modal_up_3421: u8,
    /// 0x3422 ↔ 0x2d0a — modal dialog hwnd.
    pub modal_hwnd_3422: u16,
    /// 0x3424 ↔ 0x2d0c — palette-claimed latch (139c).
    pub palette_claimed_3424: u8,
    /// 0x3782/84 ↔ 0x2f94/96 — idle integral, low dword (187d; the dx:ax
    /// return splits 0x3784:0x3782).
    pub integral_3782: u32,
    /// 0x3786 ↔ 0x2f98 — last `now` (187d).
    pub now_3786: i32,
    /// 0x378a ↔ 0x2f9c — carry accumulator (187d).
    pub carry_378a: i32,
    /// 0x377e ↔ 0x2f90 — installed event-hook far ptr (1479/14a8).
    pub event_hook_377e: Far,
    /// 0x62ce/d0 ↔ 0x59b6/b8 — instance far ptr (0816/088a/WndProc 7).
    pub instance_62ce: Far,
    /// The far VALUE stored at 0x62da/dc ↔ 0x59c2/c4 (WndProc WM_SETFOCUS).
    pub restore_ptr_62da: Far,
    /// 0x62ee ↔ 0x59d6 — idle clamp, read via `movsx` (0974).
    pub idle_limit_62ee: u16,
    /// 0x6350 ↔ 0x5a38 — roster far ptr (0b79).
    pub roster_6350: Far,
    /// 0x6c60/62 ↔ 0x6348/a — CD path far ptr (05be CD-missing message).
    pub cd_path_6c60: Far,
    /// 0x8834 ↔ 0x7f1c — palette-mode gate (18e5).
    pub palette_mode_8834: u16,
    /// 0x8a40 ↔ 0x8128 — DDEML instance (0265/02fe).
    pub dde_inst_8a40: u32,
    /// 0x8a44/46 ↔ 0x812c/e — service-name HSZ (lo/hi).
    pub hsz_service_8a44: u32,
    /// 0x8a48/4a ↔ 0x8130/2 — "System" HSZ (lo/hi).
    pub hsz_system_8a48: u32,
    /// 0x8a4c ↔ 0x8134 — 0x100-byte title/caption buffer.
    pub title_8a4c: [u8; 0x100],
    /// 0x8b4c ↔ 0x8234 — accelerator handle (05be/088a).
    pub accel_8b4c: u16,
    /// 0x8b4e ↔ 0x8236 — command buffer (05be cmdline, DdeCallback target).
    pub cmd_8b4e: [u8; 0x50],
    /// 0x8c4e/50 ↔ 0x8336/8 — tick dword (0974).
    pub tick_8c4e: u32,
    /// 0x8c52 ↔ 0x833a — click counter (WndProc 0x201/0x203).
    pub clicks_8c52: u16,
    /// 0x8c54 ↔ 0x833c — 1400 latch.
    pub cap_a_8c54: u8,
    /// 0x8c55 ↔ 0x833d — 1400/17cb latch.
    pub cap_b_8c55: u8,
    /// 0x8c56 ↔ 0x833e — capture-active latch.
    pub capturing_8c56: u8,
    /// 0xb5c ↔ 0x44a — WM_PAINT gate (WndProc case 0xf).
    pub paint_gate_b5c: u16,
    /// The 256-byte async-key cache at 0x73a9+vk ↔ 0x7cc1+vk.
    pub key_cache: [u8; 256],
}

impl Default for DgroupState {
    fn default() -> Self {
        Self {
            thing_1498: Far::NULL,
            msg_id_2016: 0,
            dialog_mode_3306: 0,
            cmd_show_341c: 0,
            quit_341e: 0,
            idle_flag_341f: 0,
            paint_3420: 0,
            modal_up_3421: 0,
            modal_hwnd_3422: 0,
            palette_claimed_3424: 0,
            integral_3782: 0,
            now_3786: 0,
            carry_378a: 0,
            event_hook_377e: Far::NULL,
            instance_62ce: Far::NULL,
            restore_ptr_62da: Far::NULL,
            idle_limit_62ee: 0,
            roster_6350: Far::NULL,
            cd_path_6c60: Far::NULL,
            palette_mode_8834: 0,
            dde_inst_8a40: 0,
            hsz_service_8a44: 0,
            hsz_system_8a48: 0,
            title_8a4c: [0; 0x100],
            accel_8b4c: 0,
            cmd_8b4e: [0; 0x50],
            tick_8c4e: 0,
            clicks_8c52: 0,
            cap_a_8c54: 0,
            cap_b_8c55: 0,
            capturing_8c56: 0,
            paint_gate_b5c: 0,
            key_cache: [0; 256],
        }
    }
}

impl DgroupState {
    /// `byte ds:[0x73a9+vk]` ↔ `ds:[0x7cc1+vk]`.
    pub fn key_cache_get(&self, vk: u16) -> u8 {
        if vk < 256 { self.key_cache[vk as usize] } else { 0 }
    }
    /// Store into the same cache cell.
    pub fn key_cache_set(&mut self, vk: u16, v: u8) {
        if vk < 256 {
            self.key_cache[vk as usize] = v;
        }
    }
}

/// DGROUP string literals byte-verified in both binaries:
/// `(text, HH16 offset, UNLOCK offset)`; `0` = not present in that image.
pub mod dgroup_lit {
    pub type Lit = (&'static str, u16, u16);
    pub const SORRY: Lit = ("Sorry, ", 0x3425, 0x2d0d);
    pub const CLICK_OK: Lit = ("  Click OK to return to Windows.", 0x342d, 0x2d15);
    pub const OPEN: Lit = ("open", 0x344e, 0x2d36);
    pub const QUOTE_OPEN: Lit = ("(\"", 0x3453, 0x2d3b);
    pub const QUOTE_CLOSE: Lit = ("\")", 0x3456, 0x2d3e);
    pub const SYSTEM: Lit = ("System", 0x3459, 0x2d41);
    pub const RESOURCES_USED: Lit = ("system resources have been used up.", 0x3460, 0x2d48);
    pub const ONLY_256: Lit = (" can only run with a 256-color display driver.", 0x3484, 0x2d6c);
    pub const ONLY_256_PLANE: Lit = (
        " can only run with a 256-color single-color-plane display driver.",
        0x34b3,
        0x2d9b,
    );
    pub const MIN_MEMORY: Lit = ("Min Memory", 0x34f5, 0x2dcd);
    pub const RUN_WITH: Lit = (" can only run with ", 0x3500, 0x2de1);
    pub const OR_MORE_BYTES: Lit = (" or more bytes of available memory.", 0x3514, 0x2df5);
    pub const EXE_EXT: Lit = (".EXE", 0x355c, 0x2e3d);
    pub const FPE_TEXT: Lit = ("Floating point exception.", 0x3538, 0x2e19);
    pub const FPE_TAG: Lit = ("fpeSignal", 0x3552, 0x2e33);
    pub const FPE_FAIL: Lit = ("Unable to install FPE signal", 0x3583, 0x2e64);
    pub const QUEUE_FAIL: Lit = ("Unable to allocate message queue!", 0x3561, 0x2e42);
    pub const WINMAIN: Lit = ("WinMain", 0x35a0, 0x2e81);
    pub const MENUBAR_ACCEL: Lit = ("MenuBarAccel", 0x35a8, 0x2e89);
    pub const NAME_KEY: Lit = ("Name", 0x35b5, 0); // HH16 only
    pub const ERROR_TEXT: Lit = ("Error", 0x35ba, 0); // HH16 only
    pub const PREFS_MISSING: Lit = ("this application could not find the \"prefs.ini\" file, or the \"Name\" entry in the \"prefs.ini\" file is", 0x35c0, 0);
    pub const CANT_ACCESS: Lit = (" is unable to access the file \"", 0x368c, 0x2e9d);
    pub const CD_PLEASE: Lit = ("\".  Please make sure that the CD is in the CD-ROM drive.", 0x36ac, 0x2ebd);
    pub const NEEDS_16BIT: Lit = (
        " requires 16 bit sound. Your system does not support 16 bit sound.",
        0x36e5,
        0x2ef6,
    );
    pub const ALLOC_BEFORE: Lit = ("Allocation before CleanUpMemoryManager", 0x3728, 0x2f39);
    pub const ALLOC_AFTER: Lit = ("Allocation after CleanUpMemoryManager", 0x374f, 0x2f60);
    pub const QUITTING: Lit = ("Quitting", 0x3775, 0x2f86);
    pub const STOP_MASK: Lit = ("stopMask not implemented", 0x378e, 0x2fa0);
    pub const FLUSH_EVENTS: Lit = ("FlushEvents", 0x37a7, 0x2fb9);
    pub const UNMAIN: Lit = ("UnMain", 0, 0x2e96); // UNLOCK only
    pub const MAC_WINDOW: Lit = ("Mac Window", 0x3c1e, 0x3430);
}

// =====================================================================
// Host seam
// =====================================================================

/// Every host-visible effect of the seg-1110 bodies, one method per
/// exact pushed-argument frame (callee view; asm cites per method).
/// The Borland RTL string/number helpers run over `mem_read`/`mem_write`
/// instead (module doc). Wire frames are the engine's reversed order
/// where the asm shows it; parameters here use the natural order.
pub trait Seg1110Host {
    // ---- far memory ----
    /// Read `len` bytes at `at` (absent cells read 0).
    fn mem_read(&mut self, at: Far, len: u16) -> Vec<u8>;
    /// Write `data` at `at`.
    fn mem_write(&mut self, at: Far, data: &[u8]);

    // ---- Borland RTL / runtime helpers ----
    /// `FUN_1050_19ba(fmt, arg, n)` — the 3-arg diagnostic trace
    /// (asm 04b1 0x04b2-0x04d2, 05be 0x0654-0x0663, 1607 0x1625-0x1633).
    fn trace_19ba(&mut self, fmt: Far, arg: Far, n: u16);
    /// `FUN_1000_4a6b(&frame) -> ax` — Borland try-frame install
    /// (asm 0974 0x0986-0x098b, 0x09c5-0x09ca, WndProc 0x0c63-0x0c68).
    fn exc_install_4a6b(&mut self, frame: Far) -> u16;
    /// `FUN_1038_00d0(prev_ax, &frame) -> al` — exception-pending check
    /// (asm 0974 0x0990-0x099b, WndProc 0x0c6d-0x0c78; `add sp,6`).
    fn exc_check_00d0(&mut self, prev: u16, frame: Far) -> bool;
    /// `FUN_1038_0105(&frame)` — frame clear (asm 0974 0x0aa0/0x0ac3).
    fn exc_clear_0105(&mut self, frame: Far);
    /// `FUN_10a8_10c5(&frame)` — the seg-10a8 idle poll after each clear
    /// (asm 0974 0x0aa5/0x0ad0).
    fn idle_poll_10c5(&mut self, frame: Far);
    /// `FUN_1000_4b6f(sig, handler far) -> dx:ax` — signal install,
    /// `-1:-1` = failure (asm 05be 0x063a-0x0647; hh16_raw.c:5532).
    fn signal_install_4b6f(&mut self, sig: u16, handler: Far) -> (u16, u16);
    /// `FUN_10c0_0afc(key far, buf far, len) -> ax` — configuration-file
    /// getter (asm 041b 0x0438-0x0449, 05be 0x067c-0x068f; hh16_raw.c:
    /// 26212 forwards to FUN_1050_18ec(…, "configuration")).
    fn config_get_0afc(&mut self, key: Far, buf: Far, len: u16) -> u16;
    /// `FUN_10c0_0ede(buf far, text far)` — rope pre-render
    /// (asm 00d7 0x00f0-0x0101).
    fn prerender_0ede(&mut self, buf: Far, text: Far);
    /// `FUN_1118_00d6(dst far, src far, q dword, n word) -> ax` —
    /// seg-1118 rope render + OpenFile probe (asm 00d7 0x0104-0x011a).
    fn rope_render_00d6(&mut self, dst: Far, src: Far, q: u32, n: u16) -> u16;
    /// `FUN_1080_00c0(text far, n word)` — seg-1080 text show
    /// (asm 00d7 0x011d-0x0135).
    fn shell_text_00c0(&mut self, text: Far, n: u16);
    /// USER!266 `SETMESSAGEQUEUE(n) -> ax` (asm 05be 0x0607-0x060d).
    fn set_message_queue_266(&mut self, n: u16) -> u16;

    // ---- USER imports (module!ordinal per the NE fixups) ----
    /// USER!1 `MESSAGEBOX(hwnd, text, caption, style)` (asm 0000 0x00bd-0x00d0).
    fn message_box_1(&mut self, hwnd: u16, text: Far, caption: Far, style: u16) -> i16;
    /// USER!66 `GETDC(hwnd)` (asm 0362 0x0375-0x037c, 139c 0x13b2-0x13b9).
    fn get_dc_66(&mut self, hwnd: u16) -> u16;
    /// USER!68 `RELEASEDC(hwnd, hdc)` (asm 0362 0x03b9-0x03c1, 139c 0x13f1-0x13f9).
    fn release_dc_68(&mut self, hwnd: u16, hdc: u16) -> u16;
    /// USER!50 `FINDWINDOW(class, title)` (asm 04e9 0x04fc-0x050a).
    fn find_window_50(&mut self, class: Far, title: Far) -> u16;
    /// USER!42 `SHOWWINDOW(hwnd, cmd)` (asm 04e9 0x0510-0x0518).
    fn show_window_42(&mut self, hwnd: u16, cmd: u16);
    /// USER!45 `BRINGWINDOWTOTOP(hwnd)` (asm 04e9 0x0518-0x051e).
    fn bring_window_to_top_45(&mut self, hwnd: u16);
    /// USER!59 `SETACTIVEWINDOW(hwnd)` (asm 04e9 0x051e-0x0524).
    fn set_active_window_59(&mut self, hwnd: u16);
    /// USER!177 `LOADACCELERATORS(inst, name)` (asm 05be 0x0666-0x0670).
    fn load_accelerators_177(&mut self, inst: u16, name: Far) -> u16;
    /// USER!178 `TRANSLATEACCELERATOR` — 4-word frame as pushed
    /// `(msg far, haccel, hwnd)` (asm 088a 0x08c1-0x08d1).
    fn translate_accelerator_178(&mut self, msg: Far, accel: u16, hwnd: u16) -> u16;
    /// USER!90 `ISDIALOGMESSAGE(dlg, msg far)` (asm 08e3 0x0956-0x0961).
    fn is_dialog_message_90(&mut self, dlg: u16, msg: Far) -> bool;
    /// USER!113 `TRANSLATEMESSAGE(msg far)` (asm 08e3 0x0964-0x096c).
    fn translate_message_113(&mut self, msg: Far);
    /// USER!114 `DISPATCHMESSAGE(msg far)` (asm 08e3 0x096d-0x0974).
    fn dispatch_message_114(&mut self, msg: Far);
    /// USER!109 `PEEKMESSAGE(msg far, hwnd, lo, hi, remove) -> ax`
    /// (asm 0974 0x0a5f-0x0a71, 14a8 0x14ba-0x14cc, 1549/15ad/15da,
    /// 1607 0x163c-0x16a6).
    fn peek_message_109(&mut self, msg: Far, hwnd: u16, lo: u16, hi: u16, remove: u16) -> bool;
    /// USER!6 `POSTQUITMESSAGE(n)` (asm WndProc 0x0fc9-0x0fd0).
    fn post_quit_message_6(&mut self, n: i16);
    /// USER!18 `SETCAPTURE(hwnd)` (asm 1400 0x141f-0x1426).
    fn set_capture_18(&mut self, hwnd: u16);
    /// USER!19 `RELEASECAPTURE()` (asm 143b 0x144b-0x1452).
    fn release_capture_19(&mut self);
    /// USER!107 `DEFWINDOWPROC(hwnd, msg, wparam, lparam dword) -> dx:ax`
    /// (asm WndProc 0x0d8d-0x0d92, 0x0f37-0x0f3c, tail 0x1346-0x134b).
    fn def_window_proc_107(&mut self, hwnd: u16, msg: u16, wparam: u16, lparam: u32) -> u32;
    /// USER!46 `GETPARENT(hwnd)` (asm WndProc 0x0df5-0x0dfd).
    fn get_parent_46(&mut self, hwnd: u16) -> u16;
    /// USER!22 `SETWINDOWPOS(hwnd, after, x, y, cx, cy, flags)` — the
    /// WM_SETFOCUS restore arm pushes `(after_q, hwnd_q, 0, 0, 0, 0,
    /// 0x13)` (asm WndProc 0x0dcc-0x0de1; `add sp,0x10`? the frame is
    /// 0x10 bytes with the hwnd as the 6th slot; kept (hwnd, after)).
    fn set_window_pos_22(&mut self, hwnd: u16, after: u16, flags: u16);
    /// USER!157 `GETMENU(hwnd)` (asm WndProc 0x0d39-0x0d3f).
    fn get_menu_157(&mut self, hwnd: u16) -> u16;
    /// USER!22? `SETFOCUS(hwnd)` — the WM_COMMAND notif==8 arm
    /// (asm WndProc 0x1214-0x121a; decomp SETFOCUS).
    fn set_focus(&mut self, hwnd: u16) -> u16;
    /// USER!111 `SENDMESSAGE(hwnd, msg, wparam, lparam dword) -> dx:ax`
    /// (asm WndProc 0x0e46-0x0e4b, 0x0f72-0x0f77, 0x1051-0x1056).
    fn send_message_111(&mut self, hwnd: u16, msg: u16, wparam: u16, lparam: u32) -> u32;
    /// USER!39 `BEGINPAINT(hwnd, ps far)` (asm WndProc 0x0ecc-0x0ed2).
    fn begin_paint_39(&mut self, hwnd: u16, ps: Far) -> u16;
    /// USER!40 `ENDPAINT(hwnd, ps far)` (asm WndProc 0x0f1c-0x0f22).
    fn end_paint_40(&mut self, hwnd: u16, ps: Far);
    /// USER!119 `GETMESSAGEPOS() -> dx:ax` (asm WndProc 0x0fe2-0x0ff0).
    fn get_message_pos_119(&mut self) -> u32;
    /// USER!120 `GETMESSAGETIME() -> dx:ax` (asm WndProc 0x1091-0x109f).
    fn get_message_time_120(&mut self) -> u32;
    /// USER!133 `GETWINDOWWORD(hwnd, index)` (asm WndProc 0x1268-0x126b).
    fn get_window_word_133(&mut self, hwnd: u16, index: i16) -> u16;
    /// USER!179 `GETSYSTEMMETRICS(idx)` (asm WndProc 0x0f4a-0x0f4c, arg 4).
    fn get_system_metrics_179(&mut self, idx: u16) -> u16;
    /// USER!17 `GetCursorPos(point far)` — shape-matched, decomp does
    /// not label this thunk (asm 1784 0x179f-0x17a4).
    fn get_cursor_pos_17(&mut self, point: Far);
    /// USER!29 `SCREENTOCLIENT(hwnd, point far)` (asm 16c4 0x1708-0x170e).
    fn screen_to_client_29(&mut self, hwnd: u16, point: Far);
    /// USER!13 `GETTICKCOUNT() -> dx:ax` (asm 18e5 0x191b).
    fn get_tick_count_13(&mut self) -> u32;
    /// USER!249 `GETASYNCKEYSTATE(vk)` (asm 19ca 0x19e1-0x19e7).
    fn get_async_key_state_249(&mut self, vk: u16) -> u16;
    /// USER!186 `SWAPMOUSEBUTTON(flag) -> ax` (asm 19ca 0x19f9-0x1a0b).
    fn swap_mouse_button_186(&mut self, flag: u16) -> u16;
    /// USER!106 `GETKEYSTATE(vk)` (asm 19ca 0x1a33-0x1a39).
    fn get_key_state_106(&mut self, vk: u16) -> u16;
    /// USER!222 `GETKEYBOARDSTATE(buf far)` (asm 1a7d 0x1b30-0x1b36).
    fn get_keyboard_state_222(&mut self, buf: Far);

    // ---- KERNEL imports ----
    /// KERNEL!169 `GETFREESPACE(n) -> dx:ax` (asm 041b 0x046c-0x0473).
    fn get_free_space_169(&mut self, n: u16) -> u32;
    /// KERNEL!137 `FATALAPPEXIT(action, text far)` (asm 05be
    /// 0x0606-0x060c, 07ed 0x0807-0x080d).
    fn fatal_app_exit_137(&mut self, action: u16, text: Far);
    /// KERNEL!199 `SETHANDLECOUNT(n)` (asm 05be HH16-only 0x0621-0x0627).
    fn set_handle_count_199(&mut self, n: u16) -> u16;
    /// KERNEL!49 `GETMODULEFILENAME(inst, buf far, len)` (asm 052f 0x0541-0x0553).
    fn get_module_filename_49(&mut self, inst: u16, buf: Far, len: u16) -> u16;

    // ---- GDI imports ----
    /// GDI!80 `GETDEVICECAPS(hdc, idx)` (asm 0362 0x03a3-0x03b6).
    fn get_device_caps_80(&mut self, hdc: u16, idx: u16) -> u16;
    /// GDI!374 `GETSYSTEMPALETTEUSE(hdc)` (asm 139c 0x13bf-0x13c6).
    fn get_system_palette_use_374(&mut self, hdc: u16) -> u16;
    /// GDI!373 `SETSYSTEMPALETTEUSE(hdc, use_)` (asm 139c 0x13ca-0x13e7).
    fn set_system_palette_use_373(&mut self, hdc: u16, use_: u16) -> u16;

    // ---- DDEML imports (by ordinal, direct from seg-1110) ----
    /// DDEML!2 `DdeInitialize(res dword, afcmd dword, callback far, pidinst far) -> ax`
    /// (asm 0265 0x0288-0x029e).
    fn dde_initialize_2(&mut self, res: u32, afcmd: u32, callback: Far, pid_inst: Far) -> u16;
    /// DDEML!3 `DdeUninitialize(idinst dword)` (asm 02fe 0x034b-0x0355).
    fn dde_uninitialize_3(&mut self, id_inst: u32);
    /// DDEML!16 `DdeGetData(hdata dword, dst far, cbmax dword, cboff dword)`
    /// (asm DdeCallback 0x01b6-0x01cc; name shape-matched).
    fn dde_get_data_16(&mut self, hdata: u32, dst: Far, cbmax: u32, cboff: u32);
    /// DDEML!21 `DdeCreateStringHandle(idinst dword, psz far, codepage) -> dx:ax`
    /// (asm 0265 0x02ae-0x02d8).
    fn dde_create_string_handle_21(&mut self, id_inst: u32, psz: Far, codepage: u16) -> u32;
    /// DDEML!22 `DdeFreeStringHandle(idinst dword, hsz dword) -> ax`
    /// (asm 02fe 0x0317-0x0343; name shape-matched).
    fn dde_free_string_handle_22(&mut self, id_inst: u32, hsz: u32) -> u16;
    /// DDEML!27 `DdeNameService(idinst dword, hsz1 dword, hsz2 dword, afcmd dword)`
    /// (asm 0265 0x02e0-0x02f7, afcmd=1 = DNS_REGISTER).
    fn dde_name_service_27(&mut self, id_inst: u32, hsz1: u32, hsz2: u32, afcmd: u32);

    // ---- engine callees (other segments; unwired infrastructure) ----
    /// `FUN_1128_0f01(p far) -> ax` (asm 088a 0x08ab-0x08bb, WndProc
    /// 0x0da6-0x0dc9 ×2).
    fn query_1128_0f01(&mut self, p: Far) -> u16;
    /// `FUN_1088_148b(arg dword)` (asm 0b59 0x0b6a, 0816 0x0861-0x086e,
    /// 0b0c/0b79 tails, WndProc 0x0e15-0x0e1d).
    fn display_1088_148b(&mut self, arg: u32);
    /// `FUN_1088_155a(handle dword)` (asm 0b0c 0x0b36-0x0b41).
    fn display_delete_155a(&mut self, handle: u32);
    /// `FUN_1088_159b(handle dword, cmd far)` (asm 0b79 0x0ba3-0x0bb8).
    fn display_cmd_159b(&mut self, handle: u32, cmd: Far);
    /// `FUN_1090_003a(p far)` (asm 0be0 0x0c03-0x0c12).
    fn release_1090_003a(&mut self, p: Far);
    /// `FUN_1128_0f40(arg word) -> dx:ax` (asm 0b0c 0x0b1e-0x0b29, 0b79
    /// 0x0b8b-0x0b99, WndProc 0x0f80-0x0f89).
    fn acquire_1128_0f40(&mut self, arg: u16) -> u32;
    /// `FUN_1128_0fdb(handle dword) -> dx:ax` (asm WndProc 0x0f89-0x0f93).
    fn query_1128_0fdb(&mut self, handle: u32) -> u32;
    /// `FUN_1018_177a()` (asm 0789 0x07b9).
    fn cleanup_1018_177a(&mut self);
    /// `FUN_10e0_0db1(arg dword)` (asm 0789 0x07a4-0x07ac).
    fn call_10e0_0db1(&mut self, arg: u32);
    /// `FUN_10e0_0938()` (asm 0789 0x07af).
    fn call_10e0_0938(&mut self);
    /// `FUN_10a0_1ce1()` (asm 0789 0x07b4).
    fn call_10a0_1ce1(&mut self);
    /// `FUN_1120_012f()` — CleanUpMemoryManager body (asm 0789 0x07d7).
    fn cleanup_1120_012f(&mut self);
    /// `FUN_10a0_1bd2(id word) -> dx:ax` (asm 0816 0x0828-0x0833).
    fn res_10a0_1bd2(&mut self, id: u16) -> u32;
    /// `FUN_1120_103c(n dword, buf far, table far)` — 12-byte frame
    /// (asm 0816 0x0847-0x085e, `add sp,0xc`).
    fn fill_1120_103c(&mut self, n: u32, buf: Far, table: Far);
    /// `FUN_1058_0056(buf far, a word, b word)` (asm 0816 0x0871-0x0880).
    fn draw_1058_0056(&mut self, buf: Far, a: u16, b: u16);
    /// `FUN_1128_09da(lparam dword, hwnd word)` (asm WndProc 0x0d62-0x0d6e).
    fn event_1128_09da(&mut self, lparam: u32, hwnd: u16);
    /// `FUN_1128_0eb2(lparam dword, hwnd word)` — the WM_DESTROY twin
    /// (asm WndProc 0x0fc0-0x0fc9: `push si; push di; push [bp+0xa];
    /// push dword [bp+6]`? — the 4-word shape `(si, di)` + lparam).
    fn event_1128_0eb2(&mut self, wparam: u16, hwnd: u16);
    /// `FUN_1128_07be(cmdshow word, cmdline_seg word, wndproc far)`
    /// (asm 05be 0x0742-0x0751, `add sp,8`).
    fn call_1128_07be(&mut self, cmdshow: u16, cmdline_seg: u16, wndproc: Far);
    /// `FUN_10c0_0f32() -> ax` (asm 05be 0x0754-0x0759).
    fn call_10c0_0f32(&mut self) -> u16;
    /// `FUN_10a8_0080(h word)` (asm 05be 0x0673-0x0679).
    fn call_10a8_0080(&mut self, h: u16);
    /// `FUN_10a8_014e(h word, name far)` (asm 05be 0x06dd-0x06e7).
    fn call_10a8_014e(&mut self, h: u16, name: Far);
    /// `FUN_10a8_0885(cmd dword)` (asm WndProc 0x122d-0x1251).
    fn call_10a8_0885(&mut self, cmd: u32);
    /// `FUN_10a8_0855(menu far)` — one far arg, 4-byte cleanup
    /// (asm WndProc 0x0d48-0x0d51).
    fn call_10a8_0855(&mut self, menu: Far);
    /// `FUN_10a0_14ec() -> ax` (asm 05be 0x06f3-0x06f8; −1 = CD missing).
    fn load_10a0_14ec(&mut self) -> u16;
    /// `FUN_10e0_08ae() -> ax` (asm 05be 0x071f-0x0724; 0 = no 16-bit sound).
    fn sound_10e0_08ae(&mut self) -> u16;
    /// `FUN_1120_0000() -> al` (asm 05be 0x06ea-0x06f1).
    fn init_1120_0000(&mut self) -> bool;
    /// `FUN_1028_00b9(msg far) -> al` (asm 08e3 0x0928-0x092f).
    fn check_1028_00b9(&mut self, msg: Far) -> bool;
    /// `FUN_1130_0832(lparam word, wparam word, msg word, hwnd dword) -> al`
    /// — the engine forward filter (asm WndProc 0x0c3f-0x0c52).
    fn forward_1130_0832(&mut self, lparam: u16, wparam: u16, msg: u16, hwnd: u32) -> bool;
    /// `FUN_1058_01fc() -> al` (asm 0974 0x0a75-0x0a7a).
    fn tick_1058_01fc(&mut self) -> u8;
    /// `FUN_1058_00aa(pt dword)` (asm WndProc 0x101f-0x1028).
    fn call_1058_00aa(&mut self, pt: u32);
    /// `FUN_1058_00e8(lparam dword, time dword, mask word, clicks word)`
    /// (asm WndProc 0x10f0-0x10f9, `add sp,0xc`).
    fn record_1058_00e8(&mut self, lparam: u32, time: u32, mask: u16, clicks: u16);
    /// `FUN_1058_0134(msg word, key word, flag word)` — 6-byte frame
    /// (asm WndProc 0x11aa-0x11b6, `add sp,6`).
    fn size_1058_0134(&mut self, msg: u16, key: u16, flag: u16);
    /// `FUN_1058_016e(rect far)` (asm WndProc 0x0f03-0x0f0d).
    fn rect_1058_016e(&mut self, r: Far);
    /// `FUN_1058_01a0(a word)` (asm WndProc 0x0de9-0x0df0, 0x0e0b-0x0e12).
    fn call_1058_01a0(&mut self, a: u16);
    /// `FUN_1058_01d0()` (asm WndProc 0x0fa4-0x0fa9).
    fn call_1058_01d0(&mut self);
    /// `FUN_1058_025b()` (asm WndProc 0x0e5e).
    fn call_1058_025b(&mut self);
    /// `FUN_1058_0283()` (asm WndProc 0x0ea0).
    fn call_1058_0283(&mut self);
    /// `FUN_1098_0f54(out far)` (asm WndProc 0x0e7e-0x0e88, 0x0eae-0x0eb8).
    fn sheet_1098_0f54(&mut self, out: Far);
    /// `FUN_1098_05cf(a word, b word)` (asm WndProc 0x0e92-0x0e9d, 0x0ebb-0x0ec6).
    fn sheet_1098_05cf(&mut self, a: u16, b: u16);
    /// `FUN_1098_0c3f(p word) -> ax` (asm 16c4 0x16f2-0x16ff).
    fn thing_1098_0c3f(&mut self, p: u16) -> u16;
    /// `FUN_1098_1192(thing dword, pt far)` (asm 16c4 0x172c-0x1734,
    /// WndProc 0x10d0-0x10dd).
    fn map_1098_1192(&mut self, thing: u32, pt: Far);
    /// `FUN_10e0_09be(arg word)` (asm WndProc 0x1317-0x131c).
    fn call_10e0_09be(&mut self, arg: u16);
    /// `FUN_10e0_0e8c() -> ax` (asm WndProc 0x12d2).
    fn call_10e0_0e8c(&mut self) -> u16;
    /// `FUN_10e0_1157() -> ax` (asm WndProc 0x1300).
    fn call_10e0_1157(&mut self) -> u16;
    /// `FUN_10e0_0f9b(wparam word, lparam_lo word, lparam_hi word) -> ax`
    /// (asm WndProc 0x12e3-0x12f1).
    fn call_10e0_0f9b(&mut self, wparam: u16, lparam_lo: u16, lparam_hi: u16) -> u16;
    /// `FUN_10e0_27fc(a dword, b dword) -> dx:ax` (asm 18e5 0x18fe-0x1909).
    fn call_10e0_27fc(&mut self, a: u32, b: u32) -> u32;
    /// `FUN_1080_106e(id word)` (asm WndProc 0x11df-0x11e7).
    fn call_1080_106e(&mut self, id: u16);
    /// `FUN_1080_1b62(base word, v dword, b word, a word)` — the
    /// scroll-arm engine call (asm WndProc 0x12c3-0x12cb, `add sp,0xa`).
    fn call_1080_1b62(&mut self, base: u16, v: u32, b: u16, a: u16);
}

// =====================================================================
// RTL helpers (seg-1000 semantics over the host memory prims)
// =====================================================================

/// NUL-terminated C-string read.
pub fn cstr(h: &mut dyn Seg1110Host, at: Far) -> Vec<u8> {
    let mut out = Vec::new();
    let mut i = 0u16;
    loop {
        let b = *h.mem_read(at.disp(i), 1).first().unwrap_or(&0);
        if b == 0 {
            break;
        }
        out.push(b);
        if i == u16::MAX {
            break;
        }
        i += 1;
    }
    out
}

/// `FUN_1000_156c` strcpy (unlock_raw.c:1632-1651).
pub fn strcpy_156c(h: &mut dyn Seg1110Host, dst: Far, src: Far) {
    let s = cstr(h, src);
    h.mem_write(dst, &s);
}

/// `FUN_1000_14b6` strcat (unlock_raw.c:1494).
pub fn strcat_14b6(h: &mut dyn Seg1110Host, dst: Far, src: Far) {
    let mut d = cstr(h, dst);
    d.extend_from_slice(&cstr(h, src));
    h.mem_write(dst, &d);
}

/// `FUN_1000_15dc` strlen, capped at 0xffff (unlock_raw.c:1711).
pub fn strlen_15dc(h: &mut dyn Seg1110Host, s: Far) -> u16 {
    cstr(h, s).len().min(0xffff) as u16
}

/// `FUN_1000_1598` stricmp (hh16_raw.c:1668-1740): case-folds A-Z only,
/// stops at a difference or NUL, returns `a - b` byte math.
pub fn stricmp_1598(h: &mut dyn Seg1110Host, a: Far, b: Far) -> i16 {
    let mut i = 0u16;
    loop {
        let ca = *h.mem_read(a.disp(i), 1).first().unwrap_or(&0);
        let cb = *h.mem_read(b.disp(i), 1).first().unwrap_or(&0);
        if ca == 0 {
            return ca as i16 - cb as i16;
        }
        if ca != cb {
            let fa = if (0x60 < ca) && (ca < 0x7b) { ca - 0x20 } else { ca };
            let fb = if (0x60 < cb) && (cb < 0x7b) { cb - 0x20 } else { cb };
            if fa != fb {
                return fa as i16 - fb as i16;
            }
        }
        i += 1;
    }
}

/// `FUN_1000_1600` strncpy (hh16_raw.c:1741-1783): copies min(n, len)
/// then NUL-pads to n; returns dst.
pub fn strncpy_1600(h: &mut dyn Seg1110Host, dst: Far, src: Far, n: u16) -> Far {
    let s = cstr(h, src);
    let out: Vec<u8> = (0..n)
        .map(|i| if (i as usize) < s.len() { s[i as usize] } else { 0 })
        .collect();
    h.mem_write(dst, &out);
    dst
}

/// `FUN_1000_1634` strstr (hh16_raw.c:1784+): first occurrence or NULL.
pub fn strstr_1634(h: &mut dyn Seg1110Host, hay: Far, needle: &[u8]) -> Option<Far> {
    if needle.is_empty() {
        return None;
    }
    let hay_v = cstr(h, hay);
    if hay_v.len() < needle.len() {
        return None;
    }
    for i in 0..=hay_v.len() - needle.len() {
        if &hay_v[i..i + needle.len()] == needle {
            return Some(hay.disp(i as u16));
        }
    }
    None
}

/// `FUN_1000_3d10` atoi (hh16_raw.c:4583-4640): skip space-class, sign,
/// decimal digits (16-bit accumulate); returns dx:ax with dx = 0/0xffff
/// by sign (the asm keeps the cdq-consistent pair).
pub fn atoi_3d10(h: &mut dyn Seg1110Host, s: Far) -> u32 {
    let v = cstr(h, s);
    let mut i = 0usize;
    while i < v.len() && matches!(v[i], b' ' | b'\t' | b'\n' | b'\r' | 0x0b | 0x0c) {
        i += 1;
    }
    let mut neg = false;
    if i < v.len() && (v[i] == b'+' || v[i] == b'-') {
        neg = v[i] == b'-';
        i += 1;
    }
    let mut acc: u16 = 0;
    while i < v.len() && v[i].is_ascii_digit() {
        acc = acc.wrapping_mul(10).wrapping_add((v[i] - b'0') as u16);
        i += 1;
    }
    let ax = if neg { acc.wrapping_neg() } else { acc };
    let dx = if neg { 0xffff } else { 0 };
    ((dx as u32) << 16) | ax as u32
}

/// Far-dword read helper over the host memory.
fn far_at(h: &mut dyn Seg1110Host, at: Far) -> Far {
    let b = h.mem_read(at, 4);
    Far { off: u16::from_le_bytes([b[0], b[1]]), seg: u16::from_le_bytes([b[2], b[3]]) }
}

// =====================================================================
// Bodies — application shell
// =====================================================================

/// `FUN_1110_0000` — the fatal-inform box (hh16_raw.c:36009-36049 /
/// unlock_raw.c:35802-35842; asm 1110:0x0000-0x00d7 both binaries).
/// `strcpy(local, "Sorry, ")` (asm 0x0012-0x0021), `strcat(local, argᵢ)`
/// for each of the up-to-5 non-NULL far-string slots (the
/// `cmp dword [bp+6+4i],0` probes, asm 0x0024-0x00ab), `strcat(local,
/// "  Click OK…")` (asm 0x00ab-0x00ba), then
/// `MESSAGEBOX(NULL, local, ds:0x8a4c, 0)` (asm 0x00bd-0x00d0).
pub fn FUN_1110_0000(h: &mut dyn Seg1110Host, args: &[Far]) {
    let buf = lp(-0x102);
    h.mem_write(buf, b"Sorry, "); // strcpy_156c(buf, ds:0x3425)
    for a in args.iter().take(5) {
        if *a != Far::NULL {
            strcat_14b6(h, buf, *a);
        }
    }
    let tail = lp(-0x210);
    h.mem_write(tail, dgroup_lit::CLICK_OK.0.as_bytes());
    strcat_14b6(h, buf, tail);
    h.message_box_1(0, buf, dg(0x8a4c), 0);
}

/// The `FUN_1110_0000` call shapes used by the in-segment gates (asm
/// push orders; slot 1 is the title buffer where the site pushes it).
fn inform(h: &mut dyn Seg1110Host, args: &[Far]) {
    FUN_1110_0000(h, args);
}

/// `FUN_1110_00d7` — the paint/show-text step (hh16_raw.c:36050-36123 /
/// unlock_raw.c:35843-35916; asm 1110:0x00d7-0x013f both). With a
/// non-NULL text: prerender (`10c0:0ede` asm 0x00f0), rope-render into
/// the second local (`1118:00d6(dst←src, 0, 1)` asm 0x0104-0x011a), then
/// `1080:00c0(dst, 1)` (asm 0x011d-0x0135); with NULL:
/// `1080:00c0(NULL, 0)` (asm 0x012a-0x0135 via the `jmp 0x130` join).
pub fn FUN_1110_00d7(h: &mut dyn Seg1110Host, text: Far) {
    let a = lp(-0x208);
    let b = lp(-0x108);
    if text != Far::NULL {
        h.prerender_0ede(a, text);
        h.rope_render_00d6(b, a, 0, 1);
        h.shell_text_00c0(b, 1);
    } else {
        h.shell_text_00c0(Far::NULL, 0);
    }
}

/// The DDE callback `@DDECALLBACK$QUIUINX7HCONV…` (hh16_raw.c:36124+ /
/// unlock_raw.c:35917+; asm 1110:0x013f-0x0265 both, `retf 0x1c`).
///
/// Frame (asm 0x0151-0x01c1): [bp+0x20] wType word, [bp+6] fmt word,
/// [bp+8] hConv dword, [bp+0xe] hData dword, [bp+0x12] hsz1 dword,
/// [bp+0x16] hsz2 dword; [bp+0x1a]/[bp+0x1e] unread.
///
/// * 0x8002 XTYP_REGISTER / 0x80c2 XTYP_CONNECT_CONFIRM → 0
///   (asm 0x0151-0x0172).
/// * 0x1062 XTYP_CONNECT: 1 iff hsz1 == service HSZ && hsz2 == "System"
///   HSZ (asm 0x017f-0x01b3, the four word compares against
///   0x8a44/0x8a46/0x8a48/0x8a4a).
/// * 0x4050 XTYP_EXECUTE: `DdeGetData(hData, ss:buf, 0x50, 0)` (asm
///   0x01b6-0x01cc), `strstr(buf,"open")` (0x01cd-0x01dd), then
///   `strstr(buf,"(\"")` / `strstr(buf,"\")")` (0x01e1-0x020c); either
///   NULL → 0; NUL at the close quote (0x022a-0x022d), skip 2 (0x0231),
///   `strcpy(ds:0x8b4e, p)` (0x0235-0x0244); returns 0.
pub fn dde_callback_013f(
    h: &mut dyn Seg1110Host,
    st: &mut DgroupState,
    w_type: u16,
    _fmt: u16,
    _hconv: u32,
    hdata: u32,
    hsz1: u32,
    hsz2: u32,
) -> u16 {
    let buf = lp(-0x5a);
    match w_type {
        0x8002 | 0x80c2 => 0,
        0x1062 => {
            if hsz1 == st.hsz_service_8a44 && hsz2 == st.hsz_system_8a48 {
                1
            } else {
                0
            }
        }
        0x4050 => {
            h.dde_get_data_16(hdata, buf, 0x50, 0);
            if strstr_1634(h, buf, dgroup_lit::OPEN.0.as_bytes()).is_none() {
                return 0;
            }
            let p_open = match strstr_1634(h, buf, dgroup_lit::QUOTE_OPEN.0.as_bytes()) {
                Some(p) => p,
                None => return 0,
            };
            let p_close = match strstr_1634(h, buf, dgroup_lit::QUOTE_CLOSE.0.as_bytes()) {
                Some(p) => p,
                None => return 0,
            };
            h.mem_write(p_close, &[0]); // mov byte es:[bx],0
            strcpy_156c(h, dg(0x8b4e), p_open.disp(2)); // add word [bp-6],2 first
            0
        }
        _ => 0,
    }
}

/// `FUN_1110_0265` — DDE register (hh16_raw.c:36235-36319 /
/// unlock_raw.c:36029-36113; asm 1110:0x0265-0x02fe both). Zeroes the
/// instance dword, `DdeInitialize(0, 0x20, cs:0x013f, &0x8a40)`;
/// nonzero → return (asm 0x0277-0x02ad). Then
/// `DdeCreateStringHandle(inst, name, 1004)` → service HSZ
/// (0x02ae-0x02c8), `DdeCreateStringHandle(inst, "System", 1004)` →
/// system HSZ (0x02c8-0x02df), `DdeNameService(inst, service, NULL, 1)`
/// (0x02e0-0x02f7).
pub fn FUN_1110_0265(h: &mut dyn Seg1110Host, st: &mut DgroupState, name: Far) {
    st.dde_inst_8a40 = 0;
    let cell = dg(0x8a40);
    if h.dde_initialize_2(0, 0x20, Far { off: 0x013f, seg: 0x1110 }, cell) != 0 {
        return;
    }
    st.dde_inst_8a40 = u32::from_le_bytes(h.mem_read(cell, 4).try_into().expect("4 bytes"));
    let inst = st.dde_inst_8a40;
    st.hsz_service_8a44 = h.dde_create_string_handle_21(inst, name, 0x3ec);
    st.hsz_system_8a48 = h.dde_create_string_handle_21(inst, dg(dgroup_lit::SYSTEM.1), 0x3ec);
    h.dde_name_service_27(inst, st.hsz_service_8a44, 0, 1);
}

/// `FUN_1110_02fe` — DDE teardown (hh16_raw.c:36320-36353 /
/// unlock_raw.c:36114-36148; asm 1110:0x02fe-0x0362 both). If the
/// service HSZ is registered: free it, 0 → return (asm 0x030f-0x0330);
/// free the "System" HSZ, 0 → return (asm 0x0331-0x034a); then
/// `DdeUninitialize(inst)` and zero the instance (asm 0x034b-0x0355).
/// A NULL service HSZ skips the first free (`cmp dword [0x8a44],0;
/// je 0x331`).
pub fn FUN_1110_02fe(h: &mut dyn Seg1110Host, st: &mut DgroupState) {
    let inst = st.dde_inst_8a40;
    if st.hsz_service_8a44 != 0 && h.dde_free_string_handle_22(inst, st.hsz_service_8a44) == 0 {
        return;
    }
    if st.hsz_system_8a48 != 0 && h.dde_free_string_handle_22(inst, st.hsz_system_8a48) == 0 {
        return;
    }
    h.dde_uninitialize_3(inst);
    st.dde_inst_8a40 = 0;
}

/// `FUN_1110_0362` — the display gate (hh16_raw.c:36354-36463 /
/// unlock_raw.c:36149-36258; asm 1110:0x0362-0x041b both).
/// `GETDC(NULL)` (asm 0x0375); NULL → the resources-used box (asm
/// 0x0382-0x0396) and al=0. `GETDEVICECAPS(hdc, 12=BITSPIXEL)` must be 8
/// (asm 0x03a3-0x03c1) and `GETDEVICECAPS(hdc, 14=PLANES)` must be 1
/// (asm 0x03e9-0x040f) or the matching 256-color box shows. RELEASEDC
/// (asm 0x03b9); return al.
pub fn FUN_1110_0362(h: &mut dyn Seg1110Host) -> bool {
    let hdc = h.get_dc_66(0);
    if hdc == 0 {
        inform(h, &[lit(dgroup_lit::RESOURCES_USED)]);
        return false;
    }
    let bits = h.get_device_caps_80(hdc, 0xc);
    let planes = h.get_device_caps_80(hdc, 0xe);
    h.release_dc_68(0, hdc);
    if bits != 8 {
        inform(h, &[dg(0x8a4c), lit(dgroup_lit::ONLY_256)]);
        return false;
    }
    if planes != 1 {
        inform(h, &[dg(0x8a4c), lit(dgroup_lit::ONLY_256_PLANE)]);
        return false;
    }
    true
}

fn lit(l: dgroup_lit::Lit) -> Far {
    dg(l.1)
}

/// `FUN_1110_041b` — memory gate, **HH16 flavor** (hh16_raw.c:36464-
/// 36558; asm 1110:0x041b-0x04b1). `config_get_0afc("Min Memory", buf,
/// 0x14)` (asm 0x0438-0x0449); returns 0 → `atoi(buf)` supplies the
/// required dword (asm 0x0452-0x0462); required == 0 → al=1. Else
/// `GETFREESPACE(0)` (asm 0x046c): below → the
/// `(title, " can only run with ", buf, " or more bytes…")` box (asm
/// 0x0482-0x0497) and al=0 (asm 0x049d); else al=1 (asm 0x04a7).
pub fn FUN_1110_041b(h: &mut dyn Seg1110Host) -> bool {
    let buf = lp(-0x1a);
    let fetched = h.config_get_0afc(lit(dgroup_lit::MIN_MEMORY), buf, 0x14);
    let required = if fetched == 0 { atoi_3d10(h, buf) } else { 0 };
    if required == 0 {
        return true;
    }
    if h.get_free_space_169(0) < required {
        inform(
            h,
            &[
                dg(0x8a4c),
                lit(dgroup_lit::RUN_WITH),
                buf,
                lit(dgroup_lit::OR_MORE_BYTES),
            ],
        );
        return false;
    }
    true
}

/// `FUN_1110_041b` — **UNLOCK flavor** (unlock_raw.c:36259-36331; asm
/// UNLOCK 1110:0x041b-0x04a1). required = 2500000 hard-coded (asm
/// 0x0433-0x0438) rendered with `_WSPRINTF(buf, "%ld", 2500000)` (asm
/// 0x0439-0x0456); the gate always runs and always names 2500000.
pub fn FUN_1110_041b_unlock(h: &mut dyn Seg1110Host) -> bool {
    let buf = lp(-0x1e);
    let required: u32 = 2_500_000;
    let text = format!("{}", required as i32);
    h.mem_write(buf, text.as_bytes());
    if h.get_free_space_169(0) < required {
        inform(
            h,
            &[
                dg(0x8a4c),
                lit(dgroup_lit::RUN_WITH),
                buf,
                lit(dgroup_lit::OR_MORE_BYTES),
            ],
        );
        return false;
    }
    true
}

/// The FPE handler at HH16 1110:0x04b1 / UNLOCK 1110:0x04a1 (Ghidra
/// unemitted; asm-recovered — installed by 05be
/// `signal_install_4b6f(8, cs:here)` and re-arms itself, asm
/// 0x04d5-0x04e8 / 0x04c5-0x04d8). Traces ("Floating point exception.",
/// "fpeSignal", sig) then reinstalls. `self_at` = 1110:0x04b1 (0x04a1).
pub fn fpe_handler_04b1(h: &mut dyn Seg1110Host, sig: u16, self_at: Far) {
    h.trace_19ba(lit(dgroup_lit::FPE_TEXT), lit(dgroup_lit::FPE_TAG), sig);
    h.signal_install_4b6f(8, self_at);
}

/// `FUN_1110_04e9` — raise the previous instance (hh16_raw.c:36559-36619
/// / unlock_raw.c:36332-36392; asm 1110:0x04e9-0x052f / 0x04d9-0x051f).
/// `FINDWINDOW(NULL, "Mac Window")`; found → `SHOWWINDOW(hwnd, 9)`,
/// `BRINGWINDOWTOTOP(hwnd)`, `SETACTIVEWINDOW(hwnd)`; returns found.
/// FUN_1110_04d9 == FUN_1110_04e9 (twin, 1 DGROUP word; UN asm 0x04d9..0x051f).
pub fn FUN_1110_04e9(h: &mut dyn Seg1110Host) -> bool {
    let hwnd = h.find_window_50(Far::NULL, lit(dgroup_lit::MAC_WINDOW));
    if hwnd != 0 {
        h.show_window_42(hwnd, 9);
        h.bring_window_to_top_45(hwnd);
        h.set_active_window_59(hwnd);
        true
    } else {
        false
    }
}

/// `FUN_1110_052f` — window-title rewrite (hh16_raw.c:36620-36658 /
/// unlock_raw.c:36393-36431; asm 1110:0x052f-0x05be / 0x051f-0x05ae).
/// `GETMODULEFILENAME(inst, buf, 0x100)` → len (asm 0x0541-0x0553);
/// case-insensitive `".EXE"` compare at len−4 (asm 0x0558-0x056e);
/// match → NUL there, walk back over space-class bytes (the RTL ctype
/// `test [bx+0x4a73],0xe`, asm 0x0570-0x0589), then `strlen` of the
/// stem and `strncpy("Mac Window", buf+stem, len)` (asm 0x058b-0x05b3).
/// FUN_1110_051f == FUN_1110_052f (twin, 3 DGROUP words; UN asm 0x051f..0x05ad).
pub fn FUN_1110_052f(h: &mut dyn Seg1110Host, hinst: u16) {
    let buf = lp(-0x102);
    let len = h.get_module_filename_49(hinst, buf, 0x100);
    let mut si = len.wrapping_sub(4);
    if stricmp_1598(h, buf.disp(si), lit(dgroup_lit::EXE_EXT)) != 0 {
        return;
    }
    let mut v = h.mem_read(buf, 0x100);
    if (si as usize) < v.len() {
        v[si as usize] = 0;
        h.mem_write(buf, &v);
    }
    si -= 1; // the unconditional `dec si` at 0x0575
    loop {
        if si == 0 {
            break;
        }
        let ch = *h.mem_read(buf.disp(si.wrapping_sub(1)), 1).first().unwrap_or(&0);
        if !matches!(ch, b' ' | b'\t' | b'\n' | b'\r' | 0x0b | 0x0c) {
            break;
        }
        si -= 1;
    }
    let n = strlen_15dc(h, buf.disp(si));
    if n != 0 {
        strncpy_1600(h, lit(dgroup_lit::MAC_WINDOW), buf.disp(si), n);
    }
}

/// `FUN_1110_05be` — WinMain, **HH16 flavor** (hh16_raw.c:36659-36935;
/// asm 1110:0x05be-0x0774; `retf 0xa`, 5 word params: hInstance [bp+6],
/// hPrev [bp+8], cmdline off/seg [bp+0xa/c], cmdshow [bp+0xe]).
/// Returns [bp-4] (1 until the 10c0_0f32 result replaces it).
pub fn FUN_1110_05be_hh16(
    h: &mut dyn Seg1110Host,
    st: &mut DgroupState,
    hinst: u16,
    cmdline: Far,
    cmdshow: u16,
) -> u16 {
    let mut result: u16 = 1; // mov word [bp-4],1 (asm 0x05f6)
    FUN_1110_052f(h, hinst); // asm 0x05d2 passes [bp+6]
    if FUN_1110_04e9(h) {
        return 0; // asm 0x05e5-0x05f3
    }
    let mut si: u16 = 0x40; // SetMessageQueue loop (asm 0x05fb-0x060f)
    loop {
        if si == 0 || h.set_message_queue_266(si) != 0 {
            break;
        }
        si -= 8;
    }
    if si < 8 {
        h.fatal_app_exit_137(0, lit(dgroup_lit::QUEUE_FAIL)); // asm 0x0611-0x061c
    }
    h.set_handle_count_199(0x28); // HH16-only (asm 0x0621-0x0627)
    strcpy_156c(h, dg(0x8b4e), cmdline); // asm 0x0628-0x0632 ([bp+0xa:0xc])
    let (dx, ax) = h.signal_install_4b6f(8, Far { off: 0x04b1, seg: 0x1110 });
    if dx == 0xffff && ax == 0xffff {
        h.trace_19ba(lit(dgroup_lit::FPE_FAIL), lit(dgroup_lit::WINMAIN), 8);
    }
    st.accel_8b4c = h.load_accelerators_177(hinst, lit(dgroup_lit::MENUBAR_ACCEL));
    h.call_10a8_0080(hinst); // asm 0x0673-0x0679
    let title = dg(0x8a4c);
    if h.config_get_0afc(lit(dgroup_lit::NAME_KEY), title, 0x100) != 0 {
        h.mem_write(title, dgroup_lit::ERROR_TEXT.0.as_bytes()); // asm 0x069b-0x06a8
        inform(h, &[lit(dgroup_lit::PREFS_MISSING)]); // asm 0x06ab-0x06bf
        return result; // jmp 0x766
    }
    if !FUN_1110_0362(h) {
        return result; // je 0x766
    }
    if !FUN_1110_041b(h) {
        return result; // je 0x766
    }
    st.cmd_show_341c = cmdshow; // mov [0x341c], di (asm 0x06d9)
    h.call_10a8_014e(hinst, title); // asm 0x06dd-0x06e7
    if !h.init_1120_0000() {
        return result; // je 0x766
    }
    if h.load_10a0_14ec() == 0xffff {
        inform(
            h,
            &[
                dg(0x8a4c),
                lit(dgroup_lit::CANT_ACCESS),
                st.cd_path_6c60,
                lit(dgroup_lit::CD_PLEASE),
            ],
        ); // asm 0x06fd-0x0718
        FUN_1110_0789(h, st); // jmp 0x75c (asm 0x071b) — 07be/0f32 skipped
        return result;
    }
    if h.sound_10e0_08ae() == 0 {
        inform(h, &[dg(0x8a4c), lit(dgroup_lit::NEEDS_16BIT)]); // asm 0x0728-0x073d
        FUN_1110_0789(h, st); // jmp 0x75c (asm 0x0740)
        return result;
    }
    h.call_1128_07be(cmdshow, 0, Far { off: 0x0c19, seg: 0x1110 }); // asm 0x0742-0x0751
    result = h.call_10c0_0f32(); // asm 0x0754-0x0759
    FUN_1110_0789(h, st); // asm 0x075c-0x0763
    result // mov ax,[bp-4]; retf 0xa (asm 0x0766-0x0771)
}

/// `FUN_1110_05be` — WinMain, **UNLOCK flavor** (unlock_raw.c:36432-
/// 36677; asm UNLOCK 1110:0x05ae-0x072c). Same chain minus
/// SetHandleCount, with the config fetch replaced by the bounded
/// `UnMain` copy (asm 0x0665-0x0678) and no error branch.
/// FUN_1110_05ae == FUN_1110_05be_unlock (this body IS the UNLOCK asm
/// 0x05ae..0x072b; wave-31 stream check vs FUN_1110_05be_hh16 shows
/// exactly the three corrections above plus branch-delta drift).
pub fn FUN_1110_05be_unlock(
    h: &mut dyn Seg1110Host,
    st: &mut DgroupState,
    hinst: u16,
    cmdline: Far,
    cmdshow: u16,
) -> u16 {
    let mut result: u16 = 1;
    FUN_1110_052f(h, hinst);
    if FUN_1110_04e9(h) {
        return 0;
    }
    let mut si: u16 = 0x40;
    loop {
        if si == 0 || h.set_message_queue_266(si) != 0 {
            break;
        }
        si -= 8;
    }
    if si < 8 {
        h.fatal_app_exit_137(0, lit(dgroup_lit::QUEUE_FAIL));
    }
    strcpy_156c(h, dg(0x8b4e), cmdline);
    let (dx, ax) = h.signal_install_4b6f(8, Far { off: 0x04a1, seg: 0x1110 });
    if dx == 0xffff && ax == 0xffff {
        h.trace_19ba(lit(dgroup_lit::FPE_FAIL), lit(dgroup_lit::WINMAIN), 8);
    }
    st.accel_8b4c = h.load_accelerators_177(hinst, lit(dgroup_lit::MENUBAR_ACCEL));
    h.call_10a8_0080(hinst);
    let title = dg(0x8134);
    // 1000:1600(title ← "UnMain", 0x100) + byte[0x8233] = 0 (asm 0x0665-0x0678)
    let src = lp(-0x40);
    h.mem_write(src, dgroup_lit::UNMAIN.0.as_bytes());
    strncpy_1600(h, title, src, 0x100);
    h.mem_write(dg(0x8233), &[0]);
    if !FUN_1110_0362(h) {
        return result;
    }
    if !FUN_1110_041b_unlock(h) {
        return result;
    }
    st.cmd_show_341c = cmdshow;
    h.call_10a8_014e(hinst, title);
    if !h.init_1120_0000() {
        return result;
    }
    if h.load_10a0_14ec() == 0xffff {
        inform(
            h,
            &[
                dg(0x8134),
                lit(dgroup_lit::CANT_ACCESS),
                st.cd_path_6c60,
                lit(dgroup_lit::CD_PLEASE),
            ],
        );
        FUN_1110_0789(h, st); // jmp to the 0789 tail — 07be/0f32 skipped
        return result;
    }
    if h.sound_10e0_08ae() == 0 {
        inform(h, &[dg(0x8134), lit(dgroup_lit::NEEDS_16BIT)]);
        FUN_1110_0789(h, st);
        return result;
    }
    h.call_1128_07be(cmdshow, 0, Far { off: 0x0bd1, seg: 0x1110 });
    result = h.call_10c0_0f32();
    FUN_1110_0789(h, st);
    result
}

/// `FUN_1110_0774` — the trace stub (hh16_raw.c:36936-36949 /
/// unlock_raw.c:36678-36691; asm 1110:0x0774-0x0789 / 0x072c-0x0741):
/// stack-check prologue + `retf`, no observable state.
/// FUN_1110_072c == FUN_1110_0774 (exact; UN asm 0x072c..0x0740).
pub fn FUN_1110_0774() {}

/// `FUN_1110_0789` — CleanUpMemoryManager (hh16_raw.c:36950-37032 /
/// unlock_raw.c:36692-36774; asm 1110:0x0789-0x07ed / 0x0741-0x07a5).
/// The word arg is unread (no `[bp+6]` access). Sequence: `139c(0)`
/// (asm 0x079a), `10e0:0db1(0 dword)` (0x07a4), `10e0:0938()` (0x07af),
/// `10a0:1ce1()` (0x07b4), `1018:177a()` (0x07b9), the three `0774()`
/// tail-calls whose string pushes feed the skipped trace prologue
/// (0x07c4/0x07d1/0x07e3), `1120:012f()` (0x07d7).
/// FUN_1110_0741 == FUN_1110_0789 (twin, 2 DGROUP words; UN asm 0x0741..0x07a4).
pub fn FUN_1110_0789(h: &mut dyn Seg1110Host, st: &mut DgroupState) {
    FUN_1110_139c(h, st, 0);
    h.call_10e0_0db1(0);
    h.call_10e0_0938();
    h.call_10a0_1ce1();
    h.cleanup_1018_177a();
    FUN_1110_0774();
    FUN_1110_0774();
    FUN_1110_0774();
    h.cleanup_1120_012f();
}

/// `FUN_1110_07ed` — Quit (hh16_raw.c:37033-37049 / unlock_raw.c:36775-
/// 36791; asm 1110:0x07ed-0x0816 / 0x07a5-0x07ce): `0789(0)` (asm
/// 0x07fe-0x0804) then `FATALAPPEXIT(0, "Quitting")` (asm 0x0807-0x080d).
/// FUN_1110_07a5 == FUN_1110_07ed (twin, 1 DGROUP word; UN asm 0x07a5..0x07cd).
pub fn FUN_1110_07ed(h: &mut dyn Seg1110Host, st: &mut DgroupState) {
    FUN_1110_0789(h, st);
    h.fatal_app_exit_137(0, lit(dgroup_lit::QUITTING));
}

/// `FUN_1110_0816` — palette/about init (hh16_raw.c:37050-37083 /
/// unlock_raw.c:36792-36825; asm 1110:0x0816-0x088a / 0x07ce-0x0842).
/// `10a0:1bd2(0x81)` → rec (asm 0x0828); `table = *rec` (asm 0x0839-0x083f);
/// `count = (byte)*table + 1` sign-extended (asm 0x083f-0x0847);
/// `1120:103c(count, ss:buf, *rec far)` (asm 0x0847-0x085e);
/// `1088:148b(instance_62ce)` (asm 0x0861-0x086e); `1058:0056(buf, 0, 0)`
/// (asm 0x0871-0x0880).
/// FUN_1110_07ce == FUN_1110_0816 (twin, 2 DGROUP words; UN asm 0x07ce..0x0841).
pub fn FUN_1110_0816(h: &mut dyn Seg1110Host, st: &DgroupState) {
    let rec = h.res_10a0_1bd2(0x81);
    let rec_far = Far { off: rec as u16, seg: (rec >> 16) as u16 };
    let table = far_at(h, rec_far);
    let first = *h.mem_read(table, 1).first().unwrap_or(&0);
    let count = (first as u16).wrapping_add(1) as u32; // inc ax; cwde
    let buf = lp(-0x106);
    let t = far_at(h, rec_far);
    h.fill_1120_103c(count, buf, t);
    let inst = st.instance_62ce;
    h.display_1088_148b(inst.off as u32 | ((inst.seg as u32) << 16));
    h.draw_1058_0056(buf, 0, 0);
}

/// `FUN_1110_088a` — accelerator check (hh16_raw.c:37084-37110 /
/// unlock_raw.c:36826-36850; asm 1110:0x088a-0x08e3 / 0x0842-0x089b).
/// Requires accel_8b4c != 0 and instance_62ce != NULL (asm 0x089c-0x08ab);
/// `1128:0f01(instance)` must be non-zero (asm 0x08ab-0x08bf); then
/// `TRANSLATEACCELERATOR(msg far, accel, hwnd)` (asm 0x08c1-0x08d1);
/// non-zero → al=1.
/// FUN_1110_0842 == FUN_1110_088a (twin, 5 DGROUP words; UN asm 0x0842..0x089a).
pub fn FUN_1110_088a(h: &mut dyn Seg1110Host, st: &DgroupState, msg: Far) -> bool {
    if st.accel_8b4c == 0 || st.instance_62ce == Far::NULL {
        return false;
    }
    let hwnd = h.query_1128_0f01(st.instance_62ce);
    if hwnd == 0 {
        return false;
    }
    h.translate_accelerator_178(msg, st.accel_8b4c, hwnd) != 0
}

/// `FUN_1110_08e3` — message dispatch (hh16_raw.c:37111-37146 /
/// unlock_raw.c:36851-36886; asm 1110:0x08e3-0x0974 / 0x089b-0x092c).
/// dialog_mode == 0: the msg word at +2 == 0x12 sets quit_341e (asm
/// 0x08fe-0x0904); else `1028:00b9(msg)` (0x0928) and, failing that,
/// [`FUN_1110_088a`] (0x0938), and failing that TRANSLATE+DISPATCH
/// (0x0950-0x0974). dialog_mode != 0: ISDIALOGMESSAGE(NULL, msg) and
/// TRANSLATE+DISPATCH when unhandled (asm 0x0945-0x0964).
/// FUN_1110_089b == FUN_1110_08e3 (twin, 3 DGROUP words; UN asm 0x089b..0x092b).
pub fn FUN_1110_08e3(h: &mut dyn Seg1110Host, st: &mut DgroupState, msg: Far) {
    if st.dialog_mode_3306 == 0 {
        let w = h.mem_read(msg.disp(2), 2);
        if u16::from_le_bytes([w[0], w[1]]) == 0x12 {
            st.quit_341e = 1;
        } else if !h.check_1028_00b9(msg) && !FUN_1110_088a(h, st, msg) {
            h.translate_message_113(msg);
            h.dispatch_message_114(msg);
        }
    } else if !h.is_dialog_message_90(0, msg) {
        h.translate_message_113(msg);
        h.dispatch_message_114(msg);
    }
}

/// `FUN_1110_0974` — the pump (hh16_raw.c:37147-37357 /
/// unlock_raw.c:36887-37097; asm 1110:0x0974-0x0af2 / 0x092c-0x0aaa).
/// Try-frame install + pending check (asm 0x0986-0x0a02); latch the 08e3
/// dispatcher as the event hook (0x09a4-0x09af); about/palette init
/// (0x09b3); stamp the tick from [`FUN_1110_18e5`] (0x09b6-0x09bf); then
/// loop while !quit_341e: clamp the tick against idle_limit (0x09e3-
/// 0x0a0c), drain messages unless idle_flag is set and the tick is
/// current (0x0a10-0x0a73, the 0x201/0x203 break at 0x0a4f-0x0a5d),
/// `1058:01fc` → idle_flag (0x0a75-0x0a7a), flush a pending 00d7 paint
/// (0x0a7d-0x0a9b), frame clear + seg-10a8 poll per iteration and at the
/// exit (0x0aa0-0x0ae1). Returns the modeled final latch (the asm's ax
/// reads dead stack at 0x0add-0x0aeb — the 1038 frame side effects; see
/// the deviations note in the test module doc).
/// FUN_1110_092c == FUN_1110_0974 (twin, 17 DGROUP words; UN asm 0x092c..0x0aa9).
pub fn FUN_1110_0974(h: &mut dyn Seg1110Host, st: &mut DgroupState) -> u8 {
    let frame = lp(-0x3c);
    let prev = h.exc_install_4a6b(frame);
    if h.exc_check_00d0(prev, frame) {
        h.exc_clear_0105(frame);
        h.idle_poll_10c5(frame);
        return 0;
    }
    FUN_1110_1479(h, st, Far { off: 0x08e3, seg: 0x1110 }); // asm 0x09a4-0x09af
    FUN_1110_0816(h, st); // asm 0x09b2-0x09b6
    st.tick_8c4e = FUN_1110_18e5(h, st); // asm 0x09b6-0x09bf
    let mut last: u8 = st.idle_flag_341f;
    while st.quit_341e == 0 {
        let prev = h.exc_install_4a6b(frame);
        if h.exc_check_00d0(prev, frame) {
            // asm 0x09df jne 0xaa0 — skip to the clear/poll tail
            h.exc_clear_0105(frame);
            h.idle_poll_10c5(frame);
            if st.quit_341e != 0 {
                break;
            }
            continue;
        }
        let now = FUN_1110_18e5(h, st) as i32; // asm 0x09e3-0x09eb
        // clamp (asm 0x09ee-0x0a0c): tick - now > limit → tick = limit + now
        if (st.tick_8c4e as i32).wrapping_sub(now) > st.idle_limit_62ee as i16 as i32 {
            st.tick_8c4e =
                ((st.idle_limit_62ee as i16 as i32).wrapping_add(now)) as u32;
        }
        // drain gate (asm 0x0a10-0x0a3d)
        let delta = (st.tick_8c4e as i32).wrapping_sub(now);
        if !(st.idle_flag_341f != 0 && delta >= 0) {
            if delta < 0 {
                st.tick_8c4e =
                    ((st.idle_limit_62ee as i16 as i32).wrapping_add(now)) as u32;
            }
            let msg = lp(-0x18);
            loop {
                if !h.peek_message_109(msg, 0, 0, 0, 1) {
                    break;
                }
                FUN_1110_08e3(h, st, msg);
                let m = u16::from_le_bytes(h.mem_read(msg.disp(2), 2).try_into().unwrap());
                if m == 0x201 || m == 0x203 {
                    break; // asm 0x0a4f-0x0a5d
                }
            }
        }
        last = h.tick_1058_01fc(); // asm 0x0a75-0x0a7a
        st.idle_flag_341f = last;
        if st.paint_3420 != 0 {
            // asm 0x0a84-0x0a98: byte[0x8b4e] != 0 → 00d7(ds:0x8b4e) else 00d7(NULL)
            let arg = if st.cmd_8b4e[0] != 0 { dg(0x8b4e) } else { Far::NULL };
            FUN_1110_00d7(h, arg);
            st.paint_3420 = 0;
        }
        h.exc_clear_0105(frame);
        h.idle_poll_10c5(frame);
    }
    h.exc_clear_0105(frame);
    h.idle_poll_10c5(frame);
    last
}

/// `FUN_1110_0af2` — set the quit flag (hh16_raw.c:37358-37373 /
/// unlock_raw.c:37098-37113; asm 1110:0x0af2-0x0b0c / 0x0aaa-0x0ac4).
pub fn FUN_1110_0af2(st: &mut DgroupState) {
    st.quit_341e = 1;
}

/// `FUN_1110_0b0c` — display flush (hh16_raw.c:37374-37397 /
/// unlock_raw.c:37114-37137; asm 1110:0x0b0c-0x0b59 / 0x0ac4-0x0b11):
/// `1128:0f40(arg) -> handle`; non-zero → `1088:155a(handle)`;
/// `1088:148b(handle)`.
/// FUN_1110_0ac4 == FUN_1110_0b0c (exact; UN asm 0x0ac4..0x0b10).
pub fn FUN_1110_0b0c(h: &mut dyn Seg1110Host, arg: u16) {
    let handle = h.acquire_1128_0f40(arg);
    if handle != 0 {
        h.display_delete_155a(handle);
    }
    h.display_1088_148b(handle);
}

/// The display-clear helper at 1110:0x0b59 (Ghidra unemitted; asm
/// 0x0b59-0x0b79 / 0x0b11-0x0b31): `1088:148b(NULL dword)`.
pub fn clear_display_0b59(h: &mut dyn Seg1110Host) {
    h.display_1088_148b(0);
}

/// `FUN_1110_0b79` — display command (hh16_raw.c:37398-37423 /
/// unlock_raw.c:37138-37163; asm 1110:0x0b79-0x0be0 / 0x0b31-0x0b98):
/// `(rec far [bp+6], arg word [bp+0xa])`. `1128:0f40(arg) -> handle`;
/// non-zero → `1088:159b(handle, rec+4)` (asm 0x0ba3-0x0bb8) and
/// `*rec = [0x6350]->+0x10` (asm 0x0bbb-0x0bc7); `1088:148b(handle)`.
/// FUN_1110_0b31 == FUN_1110_0b79 (twin, 1 DGROUP word; UN asm 0x0b31..0x0b97).
pub fn FUN_1110_0b79(h: &mut dyn Seg1110Host, st: &DgroupState, rec: Far, arg: u16) {
    let handle = h.acquire_1128_0f40(arg);
    if handle != 0 {
        h.display_cmd_159b(handle, rec.disp(4));
        let base = far_at(h, st.roster_6350);
        let v = h.mem_read(base.disp(0x10), 4);
        h.mem_write(rec, &v);
    }
    h.display_1088_148b(handle);
}

/// `FUN_1110_0be0` — display flush 2 (hh16_raw.c:37424-37440 /
/// unlock_raw.c:37164-37179; asm 1110:0x0be0-0x0c19 / 0x0b98-0x0bd1):
/// `1088:148b(*rec dword)` then `1090:003a(rec+4)`.
/// FUN_1110_0b98 == FUN_1110_0be0 (exact; UN asm 0x0b98..0x0bd0).
pub fn FUN_1110_0be0(h: &mut dyn Seg1110Host, rec: Far) {
    let v = h.mem_read(rec, 4);
    h.display_1088_148b(u32::from_le_bytes([v[0], v[1], v[2], v[3]]));
    h.release_1090_003a(rec.disp(4));
}

/// The WndProc `@WNDPROC$QPX6HWND__UIUIL` (hh16_raw.c:37442-38379 /
/// unlock_raw.c:37182-38119; asm 1110:0x0c19-0x139c / 0x0bd1-0x1354).
///
/// Frame (asm 0x0c2d-0x0c30, `retf 0xa`): `[bp+6]` lParam dword,
/// `[bp+0xa]` wParam word, `[bp+0xc]` msg word, `[bp+0xe]` hwnd word.
/// The forward filter `1130:0832` runs first (0x0c3f-0x0c52, al=0 →
/// return 0); a Borland try-frame guards the body (0x0c63-0x0c78); the
/// tail (LAB_132a 0x132a-0x135f) clears the frame and, when the handler
/// did not claim the message (`[bp-0x35]`), runs
/// `DEFWINDOWPROC(hwnd, msg, wparam, lparam)` (asm 0x133d-0x134b) and
/// returns the accumulated dx:ax (locals [bp-0x34:0x32], zeroed 0x0c33).
pub fn wndproc_0c19(
    h: &mut dyn Seg1110Host,
    st: &mut DgroupState,
    lparam: u32,
    wparam: u16,
    msg: u16,
    hwnd: u16,
) -> u32 {
    let mut result: u32 = 0;
    let mut claimed = false; // byte [bp-0x35], init 1 (asm 0x0c3b) — see tail
    let mut defcall = true; // the tail's DefWindowProc gate
    if !h.forward_1130_0832(lparam as u16, wparam, msg, hwnd as u32) {
        return 0; // asm 0x0c52-0x0c60
    }
    let frame = lp(-0x7e);
    let prev = h.exc_install_4a6b(frame);
    if h.exc_check_00d0(prev, frame) {
        // asm jumps to LAB_132a with the flag unmodified → DefWindowProc runs
        h.exc_clear_0105(frame);
        return h.def_window_proc_107(hwnd, msg, wparam, lparam) as u32;
    }
    let lp_lo = lparam as u16;
    let lp_hi = (lparam >> 16) as u16;
    match msg {
        0x102 => {
            // WM_CHAR (asm 0x117a-0x11c9): lParam bit31 gates the key arm
            if lparam & 0x8000_0000 == 0 {
                let key = FUN_1110_1c5c(h, st);
                let rec = lp(-0xc);
                FUN_1110_0b79(h, st, rec, hwnd);
                let flag: u16 = if lparam > 1 { 1 } else { 0 };
                h.size_1058_0134(wparam, key, flag);
                FUN_1110_0be0(h, rec);
            }
            claimed = true;
        }
        0x114 | 0x115 => {
            // LAB_1260 (asm 0x1260-0x12d0)
            let base = h.get_window_word_133(lp_hi, -0xc);
            match wparam {
                0 => h.call_1080_1b62(base, 0xffff_ffff, 3, 0),
                1 => h.call_1080_1b62(base, 1, 3, 0),
                2 => h.call_1080_1b62(base, 0xffff_ffff, 4, 0),
                3 => h.call_1080_1b62(base, 1, 4, 0),
                4 => h.call_1080_1b62(base, lp_lo as u32, 0, 1),
                6 => h.call_1080_1b62(base, 0, 0, 1),
                7 => h.call_1080_1b62(base, 0, 0, 2),
                _ => { /* asm 0x1279 ja → tail, no claim */ }
            }
        }
        0x116 => {
            // WM_INITMENUPOPUP (asm 0x0d39-0x0d54)
            let menu = h.get_menu_157(hwnd);
            if menu != 0 {
                h.call_10a8_0855(dg(0x8a4c)); // the binary passes ds:[bp-0x2c]
            }
            claimed = true;
        }
        0x201 | 0x203 => {
            // LAB_103e (asm 0x103e-0x1111)
            if st.modal_hwnd_3422 != 0 {
                h.send_message_111(st.modal_hwnd_3422, 0x40f, 0, 0);
                st.modal_hwnd_3422 = 0;
                claimed = true;
            } else {
                if msg == 0x201 {
                    st.clicks_8c52 = 1;
                } else {
                    st.clicks_8c52 = st.clicks_8c52.wrapping_add(1);
                }
                if FUN_1110_1400(h, st, hwnd) {
                    let pt = lp(-0x1a);
                    h.mem_write(pt, &lparam.to_le_bytes());
                    let time = h.get_message_time_120();
                    let now = FUN_1110_1850(h, st, time); // asm 0x10a3-0x10b2
                    let mask = FUN_1110_1bc3(wparam); // asm 0x10b5-0x10c0
                    let rec = lp(-0xc);
                    FUN_1110_0b79(h, st, rec, hwnd);
                    h.map_1098_1192(far32(st.thing_1498), pt); // asm 0x10d0-0x10dd
                    h.record_1058_00e8(lparam, now, mask, st.clicks_8c52);
                    FUN_1110_0be0(h, rec);
                    FUN_1110_143b(h, st);
                }
                claimed = true;
            }
        }
        0x20 => {
            // WM_MOUSEMOVE (asm 0x0fd7-0x1037)
            if wparam == hwnd && lp_lo == 1 {
                let pos = h.get_message_pos_119();
                let pt = lp(-0x1a);
                h.mem_write(pt, &pos.to_le_bytes());
                let rec = lp(-0xc);
                FUN_1110_0b79(h, st, rec, hwnd);
                FUN_1110_16c4(h, st, pt);
                let ptv = h.mem_read(pt, 4);
                h.call_1058_00aa(u32::from_le_bytes(ptv.try_into().unwrap()));
                FUN_1110_0be0(h, rec);
                claimed = true;
            }
        }
        0x30f => {
            // (asm 0x0eae-0x0ec9)
            let out = lp(-0x28);
            h.sheet_1098_0f54(out);
            let v = h.mem_read(out, 4);
            h.sheet_1098_05cf(u16::from_le_bytes([v[0], v[1]]), u16::from_le_bytes([v[2], v[3]]));
            claimed = false;
        }
        0x3bb => {
            result = h.call_10e0_0e8c() as u32; // cwde (asm 0x12d2-0x12d9)
            claimed = true;
        }
        0x3bc => {
            result = h.call_10e0_1157() as u32;
            claimed = true;
        }
        0x3bd => {
            result = h.call_10e0_0f9b(wparam, lp_lo, lp_hi) as u32;
            claimed = true;
        }
        0x1c => {
            // WM_ACTIVATEAPP (asm 0x0e27-0x0eab)
            let up = (wparam & 0xff) as u8;
            if st.modal_hwnd_3422 != 0 && up != 0 {
                h.send_message_111(st.modal_hwnd_3422, 0x40f, 0, 0);
                st.modal_hwnd_3422 = 0;
            }
            if up == 0 && st.modal_up_3421 != 0 {
                h.call_1058_025b();
            }
            FUN_1110_139c(h, st, up as u16);
            if up != 0 && st.modal_up_3421 == 0 {
                let out = lp(-0x28);
                h.sheet_1098_0f54(out);
                let v = h.mem_read(out, 4);
                if v != [0, 0, 0, 0] {
                    h.sheet_1098_05cf(
                        u16::from_le_bytes([v[0], v[1]]),
                        u16::from_le_bytes([v[2], v[3]]),
                    );
                }
                h.call_1058_0283();
            }
            st.modal_up_3421 = up;
            defcall = false;
        }
        0xf => {
            // WM_PAINT (asm 0x0ecc-0x0f2b)
            let ps = lp(-0x5a);
            h.begin_paint_39(hwnd, ps);
            let rec = lp(-0xc);
            FUN_1110_0b79(h, st, rec, hwnd);
            // PAINTSTRUCT rcPaint (ps+2..ps+0xa) → local rect [bp-0x22]:
            // stored top, left, bottom, right (asm 0x0ee4-0x0ef9)
            let rc = h.mem_read(ps.disp(2), 8);
            let mut rect = [0u8; 8];
            rect[0..2].copy_from_slice(&rc[2..4]); // top
            rect[2..4].copy_from_slice(&rc[0..2]); // left
            rect[4..6].copy_from_slice(&rc[6..8]); // bottom
            rect[6..8].copy_from_slice(&rc[4..6]); // right
            let r = lp(-0x22);
            h.mem_write(r, &rect);
            if st.paint_gate_b5c == 0 {
                h.rect_1058_016e(r);
            }
            FUN_1110_0be0(h, rec);
            h.end_paint_40(hwnd, ps);
            claimed = true;
        }
        0x24 => {
            // WM_GETMINMAXINFO (asm 0x0f2e-0x0f5c)
            result = h.def_window_proc_107(hwnd, msg, wparam, lparam);
            let mmi = lp(-0x30);
            h.mem_write(mmi, &lparam.to_le_bytes());
            let add = h.get_system_metrics_179(4);
            let at = far_at(h, mmi).disp(0x12);
            let cur = u16::from_le_bytes(h.mem_read(at, 2).try_into().unwrap());
            h.mem_write(at, &cur.wrapping_add(add).to_le_bytes());
            claimed = true;
        }
        0x100 => {
            // WM_KEYDOWN vk remap (asm 0x1120-0x1175)
            match wparam {
                0x21 => nxt(&mut 0),
                0x22 => nxt(&mut 0),
                0x23 => nxt(&mut 0),
                0x24 => nxt(&mut 0),
                0x25 => nxt(&mut 0),
                0x26 => nxt(&mut 0),
                0x27 => nxt(&mut 0),
                0x28 => nxt(&mut 0),
                0x2e => nxt(&mut 0),
                _ => {
                    // asm 0x1171: [bp-0x35]=0 → claim, jump to the tail
                    h.exc_clear_0105(frame);
                    return result;
                }
            }
            let remapped = match wparam {
                0x21 => 0x106u16,
                0x22 => 0x107,
                0x23 => 0x109,
                0x24 => 0x108,
                0x25 => 0x102,
                0x26 => 0x104,
                0x27 => 0x103,
                0x28 => 0x105,
                0x2e => 0x101,
                _ => msg,
            };
            let _ = remapped;
            let key = FUN_1110_1c5c(h, st);
            let rec = lp(-0xc);
            FUN_1110_0b79(h, st, rec, hwnd);
            let flag: u16 = if lparam > 1 { 1 } else { 0 };
            h.size_1058_0134(wparam, key, flag);
            FUN_1110_0be0(h, rec);
            claimed = true;
        }
        0x111 => {
            // WM_COMMAND (asm 0x11cc-0x125d)
            if lp_lo == 0 {
                if lp_hi == 0 || lp_hi == 1 {
                    h.call_10a8_0885(wparam as u32);
                    claimed = true;
                }
            } else if lp_hi == 9 {
                h.call_1080_106e(wparam);
            } else if lp_hi == 7 {
                st.modal_hwnd_3422 = lp_lo;
            } else if lp_hi == 8 {
                st.modal_hwnd_3422 = 0;
                h.set_focus(hwnd);
            }
        }
        1 => {
            // WM_CREATE (asm 0x0d57-0x0d75)
            FUN_1110_0265(h, st, dg(0x8a4c));
            h.event_1128_09da(lparam, hwnd);
            claimed = true;
        }
        2 => {
            // WM_DESTROY (asm 0x0fbc-0x0fd0)
            FUN_1110_02fe(h, st);
            h.event_1128_0eb2(wparam, hwnd);
            h.post_quit_message_6(0);
            claimed = true;
        }
        3 => {
            // WM_MOVE modal hand-off (asm 0x0f5f-0x0f77)
            if st.modal_hwnd_3422 != 0 {
                h.send_message_111(st.modal_hwnd_3422, 0x40f, 0, 0);
                st.modal_hwnd_3422 = 0;
            }
            defcall = false;
        }
        5 => {
            // WM_SIZE (asm 0x0f80-0x0fb5)
            let handle = h.acquire_1128_0f40(hwnd);
            if h.query_1128_0fdb(handle) != 0 {
                let rec = lp(-0xc);
                FUN_1110_0b79(h, st, rec, hwnd);
                h.call_1058_01d0();
                FUN_1110_0be0(h, rec);
            }
            claimed = true;
        }
        7 | 8 => {
            // WM_SETFOCUS / WM_KILLFOCUS → LAB_0d84 (asm 0x0d78-0x0e24)
            result = h.def_window_proc_107(hwnd, msg, wparam, lparam);
            if msg == 7 {
                // latch = 1 branch (asm 0x0d9e-0x0df3)
                if st.restore_ptr_62da != Far::NULL {
                    let a = h.query_1128_0f01(st.instance_62ce); // [bp-0x38]
                    let b = h.query_1128_0f01(st.restore_ptr_62da); // [bp-0x3a]
                    h.set_window_pos_22(b, a, 0x13);
                }
                FUN_1110_0b0c(h, hwnd);
                h.call_1058_01a0(1);
            } else {
                // latch = 0 branch (asm 0x0df5-0x0e1d)
                if h.get_parent_46(wparam) != hwnd {
                    FUN_1110_0b0c(h, hwnd);
                    h.call_1058_01a0(0);
                    h.display_1088_148b(0);
                }
            }
            claimed = true;
        }
        _ => {
            // default tail (asm 0x1311-0x1328)
            if msg == st.msg_id_2016 {
                h.call_10e0_09be(wparam);
                result = 1;
                claimed = true;
            }
        }
    }
    h.exc_clear_0105(frame);
    if defcall && !claimed {
        result = h.def_window_proc_107(hwnd, msg, wparam, lparam);
    }
    result
}

fn far32(f: Far) -> u32 {
    f.off as u32 | ((f.seg as u32) << 16)
}

fn nxt(_: &mut i32) {}

/// `FUN_1110_139c` — palette claim/release (hh16_raw.c:38380-38411 /
/// unlock_raw.c:38120-38151; asm 1110:0x139c-0x1400 / 0x1354-0x13b8).
/// `GETDC(NULL)` (0x13b2); claim (show != 0): `GETSYSTEMPALETTEUSE`
/// == 1 → `SETSYSTEMPALETTEUSE(hdc, 2)` + palette_claimed_3424 = 1 (asm
/// 0x13bf-0x13d7); release (show == 0 && claimed): `SETSYSTEMPALETTEUSE(
/// hdc, 1)` + clear (asm 0x13d9-0x13ec). RELEASEDC (asm 0x13f1-0x13f9).
/// FUN_1110_1354 == FUN_1110_139c (twin, 3 DGROUP words; UN asm 0x1354..0x13b7).
pub fn FUN_1110_139c(h: &mut dyn Seg1110Host, st: &mut DgroupState, show: u16) {
    let hdc = h.get_dc_66(0);
    if show != 0 && h.get_system_palette_use_374(hdc) == 1 {
        h.set_system_palette_use_373(hdc, 2);
        st.palette_claimed_3424 = 1;
    } else if show == 0 && st.palette_claimed_3424 != 0 {
        h.set_system_palette_use_373(hdc, 1);
        st.palette_claimed_3424 = 0;
    }
    h.release_dc_68(0, hdc);
}

/// `FUN_1110_1400` — begin capture (hh16_raw.c:38412-38433 /
/// unlock_raw.c:38152-38173; asm 1110:0x1400-0x143b / 0x13b8-0x13f3):
/// cap_a = 1; if !capturing: cap_b = 1, `SETCAPTURE(hwnd)`, capturing =
/// 1, return 1; else return 0 (asm 0x1412-0x1439).
/// FUN_1110_13b8 == FUN_1110_1400 (twin, 4 DGROUP words; UN asm 0x13b8..0x13f2).
pub fn FUN_1110_1400(h: &mut dyn Seg1110Host, st: &mut DgroupState, hwnd: u16) -> bool {
    st.cap_a_8c54 = 1;
    if st.capturing_8c56 == 0 {
        st.cap_b_8c55 = 1;
        h.set_capture_18(hwnd);
        st.capturing_8c56 = 1;
        true
    } else {
        false
    }
}

/// `FUN_1110_143b` — end capture (hh16_raw.c:38434-38450 /
/// unlock_raw.c:38174-38190; asm 1110:0x143b-0x145a / 0x13f3-0x1412).
/// FUN_1110_13f3 == FUN_1110_143b (twin, 1 DGROUP word; UN asm 0x13f3..0x1411).
pub fn FUN_1110_143b(h: &mut dyn Seg1110Host, st: &mut DgroupState) {
    st.capturing_8c56 = 0;
    h.release_capture_19();
}

/// `FUN_1110_145a` — clear capture flags (hh16_raw.c:38451-38467 /
/// unlock_raw.c:38191-38207; asm 1110:0x145a-0x1479 / 0x1412-0x1431).
/// FUN_1110_1412 == FUN_1110_145a (twin, 2 DGROUP words; UN asm 0x1412..0x1430).
pub fn FUN_1110_145a(st: &mut DgroupState) {
    st.cap_b_8c55 = 0;
    st.cap_a_8c54 = 0;
}

/// `FUN_1110_1479` — install the event hook (hh16_raw.c:38468-38487 /
/// unlock_raw.c:38208-38227; asm 1110:0x1479-0x14a8 / 0x1431-0x1460):
/// swap event_hook_377e with the far arg (asm 0x148b-0x149e), return
/// the old.
/// FUN_1110_1431 == FUN_1110_1479 (twin, 2 DGROUP words; UN asm 0x1431..0x145f).
pub fn FUN_1110_1479(_h: &mut dyn Seg1110Host, st: &mut DgroupState, hook: Far) -> Far {
    let old = st.event_hook_377e;
    st.event_hook_377e = hook;
    old
}

/// The event pump at 1110:0x14a8 (Ghidra unemitted; asm 0x14a8-0x1523 /
/// 0x1460-0x14db). `PEEKMESSAGE(msg, NULL, 0, 0, PM_REMOVE)`; got:
/// messages in 0x100..=0x108 except 0x101 are swallowed → false (asm
/// 0x14d0-0x14e5); else dispatch through event_hook_377e when installed
/// (`lcall [0x377e](msg)`, asm 0x14ef-0x14f8 — the port routes the hook
/// through the same 08e3 seam) or TRANSLATE+DISPATCH (asm
/// 0x14fd-0x1510); returns true.
pub fn event_pump_14a8(h: &mut dyn Seg1110Host, st: &mut DgroupState) -> bool {
    let msg = lp(-0x14);
    if !h.peek_message_109(msg, 0, 0, 0, 1) {
        return false;
    }
    let m = u16::from_le_bytes(h.mem_read(msg.disp(2), 2).try_into().unwrap());
    if (0x100..=0x108).contains(&m) && m != 0x101 {
        return false;
    }
    if st.event_hook_377e != Far::NULL {
        FUN_1110_08e3(h, st, msg);
    } else {
        h.translate_message_113(msg);
        h.dispatch_message_114(msg);
    }
    true
}

/// The capture pump at 1110:0x1523 (Ghidra unemitted; asm 0x1523-0x1549
/// / 0x14db-0x1501): while capturing run [`event_pump_14a8`], else false.
pub fn capture_pump_1523(h: &mut dyn Seg1110Host, st: &mut DgroupState) -> bool {
    if st.capturing_8c56 != 0 {
        event_pump_14a8(h, st)
    } else {
        false
    }
}

/// The mouse-peek helper at 1110:0x1549 (Ghidra unemitted; asm
/// 0x1549-0x15ad / 0x1501-0x1565; ← 10b8:1373). `PEEKMESSAGE(msg, NULL,
/// 0x201, 0x201, PM_NOYIELD)`; got → `rec+2 = msg word 6` (wParam high)
/// and `rec+0 = msg word 8` (lParam low) — the split stores at asm
/// 0x157b-0x1590 — else zeros; returns got.
pub fn peek_mouse_1549(h: &mut dyn Seg1110Host, rec: Far) -> bool {
    let msg = lp(-0x16);
    if h.peek_message_109(msg, 0, 0x201, 0x201, 2) {
        let m = h.mem_read(msg, 10);
        h.mem_write(rec.disp(2), &m[6..8]);
        h.mem_write(rec, &m[8..10]);
        true
    } else {
        h.mem_write(rec, &[0, 0, 0, 0]);
        false
    }
}

/// The flush helper at 1110:0x15ad (Ghidra unemitted; asm 0x15ad-0x15da
/// / 0x1565-0x1592; ← 10b8:13c6): `PEEKMESSAGE(msg, NULL, 0x201, 0x201, 0)`.
pub fn flush_mouse_15ad(h: &mut dyn Seg1110Host) {
    let msg = lp(-0x14);
    h.peek_message_109(msg, 0, 0x201, 0x201, 0);
}

/// The flush-remove helper at 1110:0x15da (Ghidra unemitted; asm
/// 0x15da-0x1607 / 0x1592-0x15bf; ← 10b8:13b2): same shape, remove=1.
pub fn flush_mouse_remove_15da(h: &mut dyn Seg1110Host) {
    let msg = lp(-0x14);
    h.peek_message_109(msg, 0, 0x201, 0x201, 1);
}

/// `FUN_1110_1607` — FlushEvents mask (hh16_raw.c:38488-38515 /
/// unlock_raw.c:38228-38255; asm 1110:0x1607-0x16c4 / 0x15bf-0x167c).
/// `(mask word [bp+6], stop word [bp+8])`; stop != 0 → the
/// "stopMask not implemented" trace (asm 0x1625-0x1633). Per mask bit —
/// 2 → 0x201, 4 → 0x202, 8 → 0x204, 0x10 → 0x205 — a
/// `PEEKMESSAGE(…, PM_REMOVE|PM_NOYIELD=3)` drain loop (asm
/// 0x163c-0x16a6): loop while any masked range still has messages.
pub fn FUN_1110_1607(h: &mut dyn Seg1110Host, mask: u16, stop: u16) {
    if stop != 0 {
        h.trace_19ba(lit(dgroup_lit::STOP_MASK), lit(dgroup_lit::FLUSH_EVENTS), stop);
    }
    loop {
        let mut pending = false;
        for (bit, code) in [(2u16, 0x201u16), (4, 0x202), (8, 0x204), (0x10, 0x205)] {
            if mask & bit != 0 {
                let msg = lp(-0x14);
                if h.peek_message_109(msg, 0, code, code, 3) {
                    pending = true;
                }
            }
        }
        if !pending {
            break;
        }
    }
}

/// `FUN_1110_16c4` — screen→client map (hh16_raw.c:38516-38550 /
/// unlock_raw.c:38256-38290; asm 1110:0x16c4-0x1744 / 0x167c-0x16fc).
/// When thing_1498 != NULL: `1098:0c3f(thing)` → non-0 →
/// `SCREENTOCLIENT(that, pt)` (asm 0x16ea-0x1713); store back, then
/// `1098:1192(thing, pt)` (asm 0x1726-0x1734).
/// FUN_1110_167c == FUN_1110_16c4 (twin, 5 DGROUP words; UN asm 0x167c..0x16fb).
pub fn FUN_1110_16c4(h: &mut dyn Seg1110Host, st: &mut DgroupState, pt: Far) {
    if st.thing_1498 != Far::NULL {
        let t = h.thing_1098_0c3f(st.thing_1498.off);
        if t != 0 {
            h.screen_to_client_29(t, pt);
        }
    }
    h.map_1098_1192(far32(st.thing_1498), pt);
}

/// The client-delta helper at 1110:0x1744 (Ghidra unemitted; asm
/// 0x1744-0x1784 / 0x16fc-0x173c; ← 1100:0df2/0dff): `pt = {0,0}`;
/// [`FUN_1110_16c4`]; `rec.x -= pt.lo; rec.y -= pt.hi` (asm
/// 0x176a-0x177c).
pub fn client_delta_1744(h: &mut dyn Seg1110Host, st: &mut DgroupState, rec: Far) {
    let pt = lp(-0x6);
    h.mem_write(pt, &[0, 0, 0, 0]);
    FUN_1110_16c4(h, st, pt);
    let d = h.mem_read(pt, 4);
    let x = u16::from_le_bytes([d[0], d[1]]);
    let y = u16::from_le_bytes([d[2], d[3]]);
    let sub = |h: &mut dyn Seg1110Host, at: Far, v: u16| {
        let cur = u16::from_le_bytes(h.mem_read(at, 2).try_into().unwrap());
        h.mem_write(at, &cur.wrapping_sub(v).to_le_bytes());
    };
    sub(h, rec, x);
    sub(h, rec.disp(2), y);
}

/// The client-mouse helper at 1110:0x1784 (Ghidra unemitted; asm
/// 0x1784-0x17cb / 0x173c-0x1783; the 1020/1050/1058/1078/1088 cursor
/// plumbing): run [`capture_pump_1523`], `GetCursorPos(&pt)` (USER!17),
/// `rec+2 = pt word 0; rec+0 = pt word 2` (the split stores, asm
/// 0x17a4-0x17b4), then [`FUN_1110_16c4`] (asm 0x17b7-0x17c1).
pub fn client_mouse_1784(h: &mut dyn Seg1110Host, st: &mut DgroupState, rec: Far) {
    capture_pump_1523(h, st);
    let pt = lp(-0x6);
    h.get_cursor_pos_17(pt);
    let v = h.mem_read(pt, 4);
    h.mem_write(rec.disp(2), &v[0..2]);
    h.mem_write(rec, &v[2..4]);
    FUN_1110_16c4(h, st, rec);
}

/// The capture-byte helper at 1110:0x17cb (Ghidra unemitted; asm
/// 0x17cb-0x17e7 / 0x1783-0x179f): run [`capture_pump_1523`], return
/// cap_b_8c55 (al, asm 0x17e0).
pub fn capture_byte_17cb(h: &mut dyn Seg1110Host, st: &mut DgroupState) -> u8 {
    capture_pump_1523(h, st);
    st.cap_b_8c55
}

/// The tail-call twin at 1110:0x17e7 (Ghidra unemitted; asm
/// 0x17e7-0x1800 / 0x179f-0x17b8): `jmp capture_byte_17cb`.
pub fn capture_byte_tail_17e7(h: &mut dyn Seg1110Host, st: &mut DgroupState) -> u8 {
    capture_byte_17cb(h, st)
}

/// The button-down helper at 1110:0x1800 (Ghidra unemitted; asm
/// 0x1800-0x1850 / 0x17b8-0x1808): capturing → pump then `1c0d(0)`;
/// else `1c0d(1)`; returns `(mask & 0x80) == 0` (asm 0x1826-0x184f).
pub fn button_down_1800(h: &mut dyn Seg1110Host, st: &mut DgroupState) -> bool {
    let mask = if st.capturing_8c56 != 0 {
        capture_pump_1523(h, st);
        FUN_1110_1c0d(h, st, 0)
    } else {
        FUN_1110_1c0d(h, st, 1)
    };
    mask & 0x80 == 0
}

/// `FUN_1110_1850` — integrator wrapper (hh16_raw.c:38551-38565 /
/// unlock_raw.c:38291-38305; asm 1110:0x1850-0x187d / 0x1808-0x1835):
/// `FUN_1110_187d(now, 0xbbd, 50000)` (asm 0x1861-0x1876).
/// FUN_1110_1808 == FUN_1110_1850 (exact; UN asm 0x1808..0x1834).
pub fn FUN_1110_1850(h: &mut dyn Seg1110Host, st: &mut DgroupState, now: u32) -> u32 {
    FUN_1110_187d(h, st, now as i32, 0xbbd, 50000)
}

/// `FUN_1110_187d` — the remainder-carried rate integrator
/// (hh16_raw.c:38566-38587 / unlock_raw.c:38306-38326; asm
/// 1110:0x187d-0x18e5 / 0x1835-0x189d):
/// ```text
/// prev = now_3786; now_3786 = now;                      (asm 0x188f-0x18a3)
/// carry_378a += (now - prev) * scale;                   (0x18a4-0x18b1)
/// q = carry_378a / div;                                 (0x18b2-0x18bf)
/// integral_3782 += q; carry_378a -= q * div;            (0x18c0-0x18d6)
/// return dx:ax of integral_3782 (0x3784:0x3782)         (0x18d7-0x18dd)
/// ```
/// All i32 wrapping (the asm is 386 `imul`/`idiv`); the 16-bit return
/// wraps likewise.
/// FUN_1110_1835 == FUN_1110_187d (twin, 8 DGROUP words; UN asm 0x1835..0x189c).
pub fn FUN_1110_187d(
    _h: &mut dyn Seg1110Host,
    st: &mut DgroupState,
    now: i32,
    scale: i32,
    div: i32,
) -> u32 {
    let prev = st.now_3786;
    st.now_3786 = now;
    let delta = now.wrapping_sub(prev);
    st.carry_378a = st.carry_378a.wrapping_add(delta.wrapping_mul(scale));
    let q = st.carry_378a.wrapping_div(div);
    st.integral_3782 = st.integral_3782.wrapping_add(q as u32);
    st.carry_378a = st.carry_378a.wrapping_sub(q.wrapping_mul(div));
    st.integral_3782
}

/// `FUN_1110_18e5` — the `now` source (hh16_raw.c:38588-38646 /
/// unlock_raw.c:38328-38386; asm 1110:0x18e5-0x1938 / 0x189d-0x18f0).
/// palette_mode_8834 != 0: `10e0:27fc(3, 0x32) -> dx:ax` (asm
/// 0x18fe-0x1909) then `FUN_1110_187d(dx:ax, 3, 0x32)` — the scale/div
/// args are the pushed dword constants 3 and 0x32 (asm 0x1909-0x190f).
/// Else `GETTICKCOUNT()` (USER!13, asm 0x191b) and
/// `FUN_1110_1850(tick)` (asm 0x1926-0x192e); returns dx:ax.
/// FUN_1110_189d == FUN_1110_18e5 (twin, 1 DGROUP word; UN asm 0x189d..0x18ef).
pub fn FUN_1110_18e5(h: &mut dyn Seg1110Host, st: &mut DgroupState) -> u32 {
    if st.palette_mode_8834 != 0 {
        let v = h.call_10e0_27fc(3, 0x32);
        FUN_1110_187d(h, st, v as i32, 3, 0x32);
        v
    } else {
        let t = h.get_tick_count_13();
        FUN_1110_1850(h, st, t);
        t
    }
}

/// The capability-mask helper at 1110:0x1938 (Ghidra unemitted; asm
/// 0x1938-0x1952 / 0x18f0-0x190a; ← 1060:4efe/50b5): `xor dx,dx;
/// mov ax,0xf` — returns 0x0000000f.
pub fn capability_mask_1938() -> u32 {
    0xf
}

/// The mask→record writer at 1110:0x1952 (Ghidra unemitted; asm
/// 0x1952-0x19ca / 0x190a-0x1982; ← 1100:076a). `get_mask_1c3e()` (asm
/// 0x1963-0x1969); zero rec[0x00..0x10] (four dword stores, asm
/// 0x196b-0x198d); bit tests: 0x100 → rec+6 |= 0x80; 0x200 → rec+7 |= 1;
/// 0x400 → rec+7 |= 2; 0x800 → rec+7 |= 4 (asm 0x198d-0x19c5).
pub fn mask_to_record_1952(h: &mut dyn Seg1110Host, st: &mut DgroupState, rec: Far) {
    let si = get_mask_1c3e(h, st);
    h.mem_write(rec, &[0u8; 16]);
    if si & 0x100 != 0 {
        let b = h.mem_read(rec.disp(6), 1);
        h.mem_write(rec.disp(6), &[b[0] | 0x80]);
    }
    if si & 0x200 != 0 {
        let b = h.mem_read(rec.disp(7), 1);
        h.mem_write(rec.disp(7), &[b[0] | 1]);
    }
    if si & 0x400 != 0 {
        let b = h.mem_read(rec.disp(7), 1);
        h.mem_write(rec.disp(7), &[b[0] | 2]);
    }
    if si & 0x800 != 0 {
        let b = h.mem_read(rec.disp(7), 1);
        h.mem_write(rec.disp(7), &[b[0] | 4]);
    }
}

/// `FUN_1110_19ca` — async key state (hh16_raw.c:38647-38695 /
/// unlock_raw.c:38387-38435; asm 1110:0x19ca-0x1a7d / 0x1982-0x1a35).
/// `(vk [bp+6], use_fresh [bp+8], allow_swap [bp+0xa])`. di =
/// `GETASYNCKEYSTATE(vk)` (asm 0x19e1); swap arm (allow_swap && vk∈{1,2},
/// asm 0x19e9-0x1a1f): `SWAPMOUSEBUTTON(0)` — swapped →
/// `SWAPMOUSEBUTTON(1)` and 1↔2. For vk < 0x100: the DGROUP cache at
/// 0x73a9+vk (asm 0x1a2c): bit 1 clear → cache = `GETKEYSTATE(vk)` | 2
/// and bp4 = the raw GETKEYSTATE ax (asm 0x1a33-0x1a45); else toggle bit
/// 0 on async&1, bp4 = cache&1 | (0x8000 when async&0x8080) (asm
/// 0x1a47-0x1a64). use_fresh picks bp4 over the async value (asm
/// 0x1a69-0x1a6f).
/// FUN_1110_1982 == FUN_1110_19ca (twin, 4 DGROUP words; UN asm 0x1982..0x1a34).
pub fn FUN_1110_19ca(
    h: &mut dyn Seg1110Host,
    st: &mut DgroupState,
    vk: u16,
    use_fresh: u8,
    allow_swap: u8,
) -> u16 {
    let async_ks = h.get_async_key_state_249(vk); // di, original vk
    let mut vk_eff = vk;
    if allow_swap != 0 && (vk == 1 || vk == 2) && h.swap_mouse_button_186(0) != 0 {
        h.swap_mouse_button_186(1);
        vk_eff = if vk == 1 { 2 } else { 1 }; // si, cache index only
    }
    let mut fresh: u16 = async_ks;
    if vk_eff < 0x100 {
        let cache = st.key_cache_get(vk_eff);
        if cache & 2 == 0 {
            let ks = h.get_key_state_106(vk_eff);
            st.key_cache_set(vk_eff, (ks as u8) | 2);
            fresh = ks;
        } else {
            if async_ks & 1 != 0 {
                st.key_cache_set(vk_eff, cache ^ 1);
            }
            let mut r = st.key_cache_get(vk_eff) & 1;
            if async_ks & 0x8080 != 0 {
                r |= 0x80;
            }
            fresh = r as u16;
        }
    }
    if use_fresh != 0 {
        fresh
    } else {
        async_ks
    }
}

/// `FUN_1110_1a7d` — the modifier mask (hh16_raw.c:38696-38808 /
/// unlock_raw.c:38436-38548; asm 1110:0x1a7d-0x1ba5 / 0x1a35-0x1b5d).
/// mode == 0: `GETKEYBOARDSTATE(ss:buf)` (asm 0x1b30) and the key bytes
/// at buf+0x10, +0x11, +0x01, +0x04, +0x02, +0x12 build bits
/// 4/8/1/0x10/2/0x100 (`test ax,0x8080` after `mov ah,0`), and
/// `(buf[0x14] & 1) → 0x200` (asm 0x1b3b-0x1b97). mode != 0: seven
/// [`FUN_1110_19ca`] calls — vk order 0x10, 0x11, 1, 4, 2, 0x12 with
/// use_fresh=0/allow_swap=0, then 0x14 with use_fresh=1 testing `al&1`
/// (asm 0x1a9a-0x1b2e).
/// FUN_1110_1a35 == FUN_1110_1a7d (exact; UN asm 0x1a35..0x1b5c).
pub fn FUN_1110_1a7d(h: &mut dyn Seg1110Host, st: &mut DgroupState, mode: u8) -> u16 {
    let mut mask: u16 = 0;
    if mode == 0 {
        let buf = lp(-0x102);
        h.get_keyboard_state_222(buf);
        let kb = h.mem_read(buf, 0x100);
        let byte = |i: usize| -> bool { kb.get(i).copied().unwrap_or(0) & 0x80 != 0 };
        if byte(0x10) {
            mask |= 4;
        }
        if byte(0x11) {
            mask |= 8;
        }
        if byte(0x01) {
            mask |= 1;
        }
        if byte(0x04) {
            mask |= 0x10;
        }
        if byte(0x02) {
            mask |= 2;
        }
        if byte(0x12) {
            mask |= 0x100;
        }
        if kb.get(0x14).copied().unwrap_or(0) & 1 != 0 {
            mask |= 0x200;
        }
    } else {
        for (vk, bit) in [(0x10u16, 4u16), (0x11, 8), (0x01, 1), (0x04, 0x10), (0x02, 2), (0x12, 0x100)] {
            if FUN_1110_19ca(h, st, vk, 0, 0) & 0x8080 != 0 {
                mask |= bit;
            }
        }
        if FUN_1110_19ca(h, st, 0x14, 1, 0) & 1 != 0 {
            mask |= 0x200;
        }
    }
    mask
}

/// The async-mask twin at 1110:0x1ba5 (Ghidra unemitted; asm
/// 0x1ba5-0x1bc3 / 0x1b5d-0x1b7b): `FUN_1110_1a7d(1)`.
pub fn async_mask_1ba5(h: &mut dyn Seg1110Host, st: &mut DgroupState) -> u16 {
    FUN_1110_1a7d(h, st, 1)
}

/// `FUN_1110_1bc3` — mask convert (hh16_raw.c:38809-38839 /
/// unlock_raw.c:38549-38579; asm 1110:0x1bc3-0x1c0d / 0x1b7b-0x1bc5):
/// dx = 0x80; mask&4 → |0x200; mask&8 → |0x800; mask&1 → &0xff7f;
/// mask&2 → |0x100; mask&0x200 → |0x400 (asm 0x1bd4-0x1c07).
/// FUN_1110_1b7b == FUN_1110_1bc3 (exact; UN asm 0x1b7b..0x1bc4).
pub fn FUN_1110_1bc3(mask: u16) -> u16 {
    let mut dx: u16 = 0x80;
    if mask & 4 != 0 {
        dx |= 0x200;
    }
    if mask & 8 != 0 {
        dx |= 0x800;
    }
    if mask & 1 != 0 {
        dx &= 0xff7f;
    }
    if mask & 2 != 0 {
        dx |= 0x100;
    }
    if mask & 0x200 != 0 {
        dx |= 0x400;
    }
    dx
}

/// `FUN_1110_1c0d` — mask pipeline (hh16_raw.c:38840-38857 /
/// unlock_raw.c:38580-38597; asm 1110:0x1c0d-0x1c3e / 0x1bc5-0x1bf6):
/// `FUN_1110_1bc3(FUN_1110_1a7d(mode))` (asm 0x1c1f-0x1c34).
/// FUN_1110_1bc5 == FUN_1110_1c0d (exact; UN asm 0x1bc5..0x1bf5).
pub fn FUN_1110_1c0d(h: &mut dyn Seg1110Host, st: &mut DgroupState, mode: u8) -> u16 {
    FUN_1110_1bc3(FUN_1110_1a7d(h, st, mode))
}

/// The mode-1 mask getter at 1110:0x1c3e (Ghidra unemitted; asm
/// 0x1c3e-0x1c5c / 0x1bf6-0x1c14; ← mask_to_record): `FUN_1110_1c0d(1)`
/// (asm 0x1c4f-0x1c55).
pub fn get_mask_1c3e(h: &mut dyn Seg1110Host, st: &mut DgroupState) -> u16 {
    FUN_1110_1c0d(h, st, 1)
}

/// `FUN_1110_1c5c` — (hh16_raw.c:38858-38873 / unlock_raw.c:38598-38612;
/// asm 1110:0x1c5c-0x1c7a / 0x1c14-0x1c32): `FUN_1110_1c0d(0)` (asm
/// 0x1c4f-0x1c55).
/// FUN_1110_1c14 == FUN_1110_1c5c (exact; UN asm 0x1c14..0x1c31).
pub fn FUN_1110_1c5c(h: &mut dyn Seg1110Host, st: &mut DgroupState) -> u16 {
    FUN_1110_1c0d(h, st, 0)
}

// =====================================================================
// Tests — recording host + hand-computed fixtures
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    /// Recording host: far-memory map + formatted call log + return
    /// queues. Every trait method logs `name(args..)` in call order.
    /// `new()` preloads both binaries' DGROUP string literals.
    #[derive(Default)]
    struct Fake {
        mem: BTreeMap<(u16, u16), u8>,
        log: Vec<String>,
        // queues / scripted returns
        dde_init: Vec<u16>,
        dde_chs: Vec<u32>,
        dde_free: Vec<u16>,
        dde_data: Option<Vec<u8>>,
        getdc: Vec<u16>,
        caps: Vec<(u16, u16, u16)>, // (hdc, idx, value)
        free_space: Vec<u32>,
        find_window: Vec<u16>,
        translate_accel: Vec<u16>,
        is_dialog: Vec<bool>,
        check_b9: Vec<bool>,
        peek: Vec<Option<(u16, [u8; 10])>>, // Some((remove, msg record))
        peek_default: bool,
        async_keys: BTreeMap<u16, u16>,
        key_states: Vec<u16>,
        swap: Vec<u16>,
        kbd: Option<[u8; 0x100]>,
        config: Vec<(String, Option<Vec<u8>>, u16)>, // (key text, payload, ret)
        tick13: Vec<u32>,
        tick_1fc: Vec<u8>,
        signal: Vec<(u16, u16)>,
        msgq: Vec<u16>,
        gww: Vec<u16>,
        sysmetrics: Vec<u16>,
        cursor: Option<[u8; 4]>,
        f01: Vec<u16>,
        fdb: Vec<u32>,
        res_1bd2: Vec<(u16, u16, Vec<u8>)>, // (off, seg, table bytes)
        load_10a0: Vec<u16>,
        sound: Vec<u16>,
        init: Vec<bool>,
        forward: Vec<bool>,
        f32: Vec<u16>,
        modfile: Vec<(Vec<u8>, u16)>, // (path bytes, returned len)
        acquire: Vec<u32>,
        s2c: Option<[u8; 4]>,
        defwp: Vec<u32>,
        sendmsg: Vec<u32>,
        getmenu: Vec<u16>,
        setfocus: Vec<u16>,
        getparent: Vec<u16>,
    }

    fn fp(f: Far) -> String {
        format!("{:04x}:{:04x}", f.seg, f.off)
    }

    impl Fake {
        fn new() -> Self {
            let mut f = Self::default();
            for l in [
                dgroup_lit::SORRY, dgroup_lit::CLICK_OK, dgroup_lit::OPEN,
                dgroup_lit::QUOTE_OPEN, dgroup_lit::QUOTE_CLOSE, dgroup_lit::SYSTEM,
                dgroup_lit::RESOURCES_USED, dgroup_lit::ONLY_256, dgroup_lit::ONLY_256_PLANE,
                dgroup_lit::MIN_MEMORY, dgroup_lit::RUN_WITH, dgroup_lit::OR_MORE_BYTES,
                dgroup_lit::EXE_EXT, dgroup_lit::FPE_TEXT, dgroup_lit::FPE_TAG,
                dgroup_lit::FPE_FAIL, dgroup_lit::QUEUE_FAIL, dgroup_lit::WINMAIN,
                dgroup_lit::MENUBAR_ACCEL, dgroup_lit::NAME_KEY, dgroup_lit::ERROR_TEXT,
                dgroup_lit::PREFS_MISSING, dgroup_lit::CANT_ACCESS, dgroup_lit::CD_PLEASE,
                dgroup_lit::NEEDS_16BIT, dgroup_lit::ALLOC_BEFORE, dgroup_lit::ALLOC_AFTER,
                dgroup_lit::QUITTING, dgroup_lit::STOP_MASK, dgroup_lit::FLUSH_EVENTS,
                dgroup_lit::UNMAIN, dgroup_lit::MAC_WINDOW,
            ] {
                if l.1 != 0 {
                    f.put(dg(l.1), l.0.as_bytes());
                }
                if l.2 != 0 {
                    f.put(dg(l.2), l.0.as_bytes());
                }
            }
            f
        }
        fn put(&mut self, at: Far, data: &[u8]) {
            for (i, b) in data.iter().enumerate() {
                self.mem.insert((at.seg, at.off.wrapping_add(i as u16)), *b);
            }
        }
        fn get(&self, at: Far, len: u16) -> Vec<u8> {
            (0..len)
                .map(|i| self.mem.get(&(at.seg, at.off.wrapping_add(i))).copied().unwrap_or(0))
                .collect()
        }
        fn s(&mut self, what: String) {
            self.log.push(what);
        }
        fn cstr_at(&self, at: Far) -> String {
            let mut out = Vec::new();
            let mut i = 0u16;
            loop {
                let b = self.mem.get(&(at.seg, at.off.wrapping_add(i))).copied().unwrap_or(0);
                if b == 0 {
                    break;
                }
                out.push(b);
                i += 1;
            }
            String::from_utf8_lossy(&out).into_owned()
        }
    }

    macro_rules! passthrough_mem {
        ($($mn:ident => $tag:literal, $($an:ident:$ty:ty),*;)*) => {
            impl Seg1110Host for Fake {
                fn mem_read(&mut self, at: Far, len: u16) -> Vec<u8> { self.get(at, len) }
                fn mem_write(&mut self, at: Far, data: &[u8]) { self.put(at, data) }
                $(fn $mn(&mut self, $($an: $ty),*) {
                    self.s(format!(concat!($tag, " ", $(stringify!($an), "={:?}", " "),*), $($an),*));
                    let _ = ($( $an ),*);
                })*
            }
        };
    }

    // The macro above cannot express non-void returns, so the trait is
    // implemented explicitly below (each method: log + scripted return).
    impl Seg1110Host for Fake {
        fn mem_read(&mut self, at: Far, len: u16) -> Vec<u8> {
            self.get(at, len)
        }
        fn mem_write(&mut self, at: Far, data: &[u8]) {
            self.put(at, data);
        }
        fn trace_19ba(&mut self, fmt: Far, arg: Far, n: u16) {
            self.s(format!("19ba {:?} {:?} n={:#x}", self.cstr_at(fmt), self.cstr_at(arg), n));
        }
        fn exc_install_4a6b(&mut self, _frame: Far) -> u16 {
            0
        }
        fn exc_check_00d0(&mut self, _prev: u16, _frame: Far) -> bool {
            false
        }
        fn exc_clear_0105(&mut self, _frame: Far) {
            self.s("1038_0105".into());
        }
        fn idle_poll_10c5(&mut self, _frame: Far) {
            self.s("10a8_10c5".into());
        }
        fn signal_install_4b6f(&mut self, sig: u16, handler: Far) -> (u16, u16) {
            self.s(format!("4b6f sig={sig} handler={}", fp(handler)));
            self.signal.pop().unwrap_or((0, 0))
        }
        fn config_get_0afc(&mut self, key: Far, buf: Far, len: u16) -> u16 {
            let k = self.cstr_at(key);
            self.s(format!("0afc key={k:?} buf={} len={len:#x}", fp(buf)));
            for (want, payload, ret) in self.config.clone() {
                if want == k {
                    if let Some(p) = payload {
                        self.put(buf, &p[..(p.len().min(len as usize))]);
                    }
                    return ret;
                }
            }
            0
        }
        fn prerender_0ede(&mut self, buf: Far, text: Far) {
            self.s(format!("0ede buf={} text={}", fp(buf), fp(text)));
        }
        fn rope_render_00d6(&mut self, dst: Far, src: Far, q: u32, n: u16) -> u16 {
            self.s(format!("00d6 dst={} src={} q={q:#x} n={n:#x}", fp(dst), fp(src)));
            0
        }
        fn shell_text_00c0(&mut self, text: Far, n: u16) {
            self.s(format!("00c0 text={} n={n:#x}", fp(text)));
        }
        fn set_message_queue_266(&mut self, n: u16) -> u16 {
            self.s(format!("msgq n={n}"));
            self.msgq.pop().unwrap_or(1)
        }
        fn message_box_1(&mut self, hwnd: u16, text: Far, caption: Far, style: u16) -> i16 {
            self.s(format!(
                "msgbox hwnd={hwnd} text={:?} caption={:?} style={style}",
                self.cstr_at(text),
                self.cstr_at(caption)
            ));
            0
        }
        fn get_dc_66(&mut self, hwnd: u16) -> u16 {
            self.s(format!("getdc hwnd={hwnd}"));
            self.getdc.pop().unwrap_or(0)
        }
        fn release_dc_68(&mut self, hwnd: u16, hdc: u16) -> u16 {
            self.s(format!("releasedc hwnd={hwnd} hdc={hdc}"));
            1
        }
        fn find_window_50(&mut self, class: Far, title: Far) -> u16 {
            self.s(format!(
                "findwindow class={:?} title={:?}",
                if class == Far::NULL { "NULL".to_string() } else { self.cstr_at(class) },
                self.cstr_at(title)
            ));
            self.find_window.pop().unwrap_or(0)
        }
        fn show_window_42(&mut self, hwnd: u16, cmd: u16) {
            self.s(format!("showwindow hwnd={hwnd} cmd={cmd}"));
        }
        fn bring_window_to_top_45(&mut self, hwnd: u16) {
            self.s(format!("bringtotop hwnd={hwnd}"));
        }
        fn set_active_window_59(&mut self, hwnd: u16) {
            self.s(format!("setactive hwnd={hwnd}"));
        }
        fn load_accelerators_177(&mut self, inst: u16, name: Far) -> u16 {
            self.s(format!("loadaccel inst={inst:#x} name={:?}", self.cstr_at(name)));
            0x1234
        }
        fn translate_accelerator_178(&mut self, msg: Far, accel: u16, hwnd: u16) -> u16 {
            self.s(format!("translateaccel msg={} accel={accel:#x} hwnd={hwnd}", fp(msg)));
            self.translate_accel.pop().unwrap_or(0)
        }
        fn is_dialog_message_90(&mut self, dlg: u16, msg: Far) -> bool {
            self.s(format!("isdialog dlg={dlg} msg={}", fp(msg)));
            self.is_dialog.pop().unwrap_or(false)
        }
        fn translate_message_113(&mut self, msg: Far) {
            self.s(format!("translatemsg msg={}", fp(msg)));
        }
        fn dispatch_message_114(&mut self, msg: Far) {
            self.s(format!("dispatchmsg msg={}", fp(msg)));
        }
        fn peek_message_109(&mut self, msg: Far, hwnd: u16, lo: u16, hi: u16, remove: u16) -> bool {
            self.s(format!("peekmsg msg={} hwnd={hwnd} lo={lo:#x} hi={hi:#x} remove={remove}", fp(msg)));
            match self.peek.pop() {
                Some(Some((want_remove, rec))) => {
                    if want_remove == remove {
                        self.put(msg, &rec);
                        true
                    } else {
                        self.peek_default
                    }
                }
                _ => self.peek_default,
            }
        }
        fn post_quit_message_6(&mut self, n: i16) {
            self.s(format!("postquit n={n}"));
        }
        fn set_capture_18(&mut self, hwnd: u16) {
            self.s(format!("setcapture hwnd={hwnd}"));
        }
        fn release_capture_19(&mut self) {
            self.s("releasecapture".into());
        }
        fn def_window_proc_107(&mut self, hwnd: u16, msg: u16, wparam: u16, lparam: u32) -> u32 {
            self.s(format!("defwndproc hwnd={hwnd} msg={msg:#x} wp={wparam:#x} lp={lparam:#x}"));
            self.defwp.pop().unwrap_or(0)
        }
        fn get_parent_46(&mut self, hwnd: u16) -> u16 {
            self.s(format!("getparent hwnd={hwnd}"));
            self.getparent.pop().unwrap_or(0)
        }
        fn set_window_pos_22(&mut self, hwnd: u16, after: u16, flags: u16) {
            self.s(format!("setwindowpos hwnd={hwnd} after={after} flags={flags:#x}"));
        }
        fn get_menu_157(&mut self, hwnd: u16) -> u16 {
            self.s(format!("getmenu hwnd={hwnd}"));
            self.getmenu.pop().unwrap_or(0)
        }
        fn set_focus(&mut self, hwnd: u16) -> u16 {
            self.s(format!("setfocus hwnd={hwnd}"));
            self.setfocus.pop().unwrap_or(0)
        }
        fn send_message_111(&mut self, hwnd: u16, msg: u16, wparam: u16, lparam: u32) -> u32 {
            self.s(format!("sendmsg hwnd={hwnd} msg={msg:#x} wp={wparam:#x} lp={lparam:#x}"));
            self.sendmsg.pop().unwrap_or(0)
        }
        fn begin_paint_39(&mut self, hwnd: u16, ps: Far) -> u16 {
            self.s(format!("beginpaint hwnd={hwnd} ps={}", fp(ps)));
            0x50
        }
        fn end_paint_40(&mut self, hwnd: u16, ps: Far) {
            self.s(format!("endpaint hwnd={hwnd} ps={}", fp(ps)));
        }
        fn get_message_pos_119(&mut self) -> u32 {
            self.s("getmsgpos".into());
            0x0041_0042 // x=0x0042, y=0x0041
        }
        fn get_message_time_120(&mut self) -> u32 {
            self.s("getmsgtime".into());
            0x1_0000
        }
        fn get_window_word_133(&mut self, hwnd: u16, index: i16) -> u16 {
            self.s(format!("getwindowword hwnd={hwnd} index={index}"));
            self.gww.pop().unwrap_or(0x777)
        }
        fn get_system_metrics_179(&mut self, idx: u16) -> u16 {
            self.s(format!("getsysmetrics idx={idx}"));
            self.sysmetrics.pop().unwrap_or(9)
        }
        fn get_cursor_pos_17(&mut self, point: Far) {
            self.s(format!("getcursorpos pt={}", fp(point)));
            if let Some(v) = self.cursor {
                self.put(point, &v);
            }
        }
        fn screen_to_client_29(&mut self, hwnd: u16, point: Far) {
            self.s(format!("screentoclient hwnd={hwnd} pt={}", fp(point)));
            if let Some(v) = self.s2c {
                self.put(point, &v);
            }
        }
        fn get_tick_count_13(&mut self) -> u32 {
            self.s("gettickcount".into());
            if self.tick13.is_empty() {
                return 0;
            }
            self.tick13.remove(0)
        }
        fn get_async_key_state_249(&mut self, vk: u16) -> u16 {
            self.s(format!("asynckeystate vk={vk:#x}"));
            self.async_keys.get(&vk).copied().unwrap_or(0)
        }
        fn swap_mouse_button_186(&mut self, flag: u16) -> u16 {
            self.s(format!("swapmouse flag={flag}"));
            self.swap.pop().unwrap_or(0)
        }
        fn get_key_state_106(&mut self, vk: u16) -> u16 {
            self.s(format!("getkeystate vk={vk:#x}"));
            if self.key_states.is_empty() {
                0
            } else {
                self.key_states.remove(0)
            }
        }
        fn get_keyboard_state_222(&mut self, buf: Far) {
            self.s(format!("getkeyboardstate buf={}", fp(buf)));
            if let Some(kb) = self.kbd.take() {
                self.put(buf, &kb);
                self.kbd = Some(kb);
            }
        }
        fn get_free_space_169(&mut self, n: u16) -> u32 {
            self.s(format!("getfreespace n={n}"));
            self.free_space.pop().unwrap_or(u32::MAX)
        }
        fn fatal_app_exit_137(&mut self, action: u16, text: Far) {
            self.s(format!("fatalappexit action={action} text={:?}", self.cstr_at(text)));
        }
        fn set_handle_count_199(&mut self, n: u16) -> u16 {
            self.s(format!("sethandlecount n={n}"));
            n
        }
        fn get_module_filename_49(&mut self, inst: u16, buf: Far, len: u16) -> u16 {
            self.s(format!("getmodfilename inst={inst:#x} buf={} len={len:#x}", fp(buf)));
            match self.modfile.pop() {
                Some((path, ret)) => {
                    self.put(buf, &path[..(path.len().min(len as usize))]);
                    ret
                }
                None => 0,
            }
        }
        fn get_device_caps_80(&mut self, hdc: u16, idx: u16) -> u16 {
            self.s(format!("getdevicecaps hdc={hdc} idx={idx}"));
            for (h, i, v) in &self.caps {
                if *h == hdc && *i == idx {
                    return *v;
                }
            }
            0
        }
        fn get_system_palette_use_374(&mut self, hdc: u16) -> u16 {
            self.s(format!("getpaletteuse hdc={hdc}"));
            1
        }
        fn set_system_palette_use_373(&mut self, hdc: u16, use_: u16) -> u16 {
            self.s(format!("setpaletteuse hdc={hdc} use={use_}"));
            0
        }
        fn dde_initialize_2(&mut self, res: u32, afcmd: u32, callback: Far, pid_inst: Far) -> u16 {
            self.s(format!(
                "ddeinit res={res} afcmd={afcmd:#x} cb={} pidinst={}",
                fp(callback),
                fp(pid_inst)
            ));
            let r = self.dde_init.pop().unwrap_or(0);
            if r == 0 {
                self.put(pid_inst, &0x5432_1u32.to_le_bytes()); // instance id
            }
            r
        }
        fn dde_uninitialize_3(&mut self, id_inst: u32) {
            self.s(format!("ddeuninit inst={id_inst:#x}"));
        }
        fn dde_get_data_16(&mut self, hdata: u32, dst: Far, cbmax: u32, cboff: u32) {
            self.s(format!("ddegetdata h={hdata:#x} dst={} cb={cbmax} off={cboff}", fp(dst)));
            if let Some(p) = self.dde_data.clone() {
                self.put(dst, &p[..(p.len().min(cbmax as usize))]);
            }
        }
        fn dde_create_string_handle_21(&mut self, id_inst: u32, psz: Far, codepage: u16) -> u32 {
            self.s(format!(
                "ddecrestr inst={id_inst:#x} psz={:?} cp={codepage:#x}",
                self.cstr_at(psz)
            ));
            self.dde_chs.pop().unwrap_or(0)
        }
        fn dde_free_string_handle_22(&mut self, id_inst: u32, hsz: u32) -> u16 {
            self.s(format!("ddefreestr inst={id_inst:#x} hsz={hsz:#x}"));
            self.dde_free.pop().unwrap_or(1)
        }
        fn dde_name_service_27(&mut self, id_inst: u32, hsz1: u32, hsz2: u32, afcmd: u32) {
            self.s(format!("ddenamesvc inst={id_inst:#x} h1={hsz1:#x} h2={hsz2:#x} af={afcmd:#x}"));
        }
        fn query_1128_0f01(&mut self, p: Far) -> u16 {
            self.s(format!("1128_0f01 p={}", fp(p)));
            self.f01.pop().unwrap_or(0)
        }
        fn display_1088_148b(&mut self, arg: u32) {
            self.s(format!("1088_148b arg={arg:#x}"));
        }
        fn display_delete_155a(&mut self, handle: u32) {
            self.s(format!("1088_155a h={handle:#x}"));
        }
        fn display_cmd_159b(&mut self, handle: u32, cmd: Far) {
            self.s(format!("1088_159b h={handle:#x} cmd={}", fp(cmd)));
        }
        fn release_1090_003a(&mut self, p: Far) {
            self.s(format!("1090_003a p={}", fp(p)));
        }
        fn acquire_1128_0f40(&mut self, arg: u16) -> u32 {
            self.s(format!("1128_0f40 arg={arg}"));
            self.acquire.pop().unwrap_or(0)
        }
        fn query_1128_0fdb(&mut self, handle: u32) -> u32 {
            self.s(format!("1128_0fdb h={handle:#x}"));
            self.fdb.pop().unwrap_or(0)
        }
        fn cleanup_1018_177a(&mut self) {
            self.s("1018_177a".into());
        }
        fn call_10e0_0db1(&mut self, arg: u32) {
            self.s(format!("10e0_0db1 arg={arg:#x}"));
        }
        fn call_10e0_0938(&mut self) {
            self.s("10e0_0938".into());
        }
        fn call_10a0_1ce1(&mut self) {
            self.s("10a0_1ce1".into());
        }
        fn cleanup_1120_012f(&mut self) {
            self.s("1120_012f".into());
        }
        fn res_10a0_1bd2(&mut self, id: u16) -> u32 {
            self.s(format!("10a0_1bd2 id={id:#x}"));
            match self.res_1bd2.pop() {
                Some((off, seg, table)) => {
                    self.put(Far { off, seg }, &table);
                    ((seg as u32) << 16) | off as u32
                }
                None => 0,
            }
        }
        fn fill_1120_103c(&mut self, n: u32, buf: Far, table: Far) {
            self.s(format!("1120_103c n={n} buf={} table={}", fp(buf), fp(table)));
        }
        fn draw_1058_0056(&mut self, buf: Far, a: u16, b: u16) {
            self.s(format!("1058_0056 buf={} a={a} b={b}", fp(buf)));
        }
        fn event_1128_09da(&mut self, lparam: u32, hwnd: u16) {
            self.s(format!("1128_09da lp={lparam:#x} hwnd={hwnd}"));
        }
        fn event_1128_0eb2(&mut self, wparam: u16, hwnd: u16) {
            self.s(format!("1128_0eb2 wp={wparam} hwnd={hwnd}"));
        }
        fn call_1128_07be(&mut self, cmdshow: u16, cmdline_seg: u16, wndproc: Far) {
            self.s(format!(
                "1128_07be cmdshow={cmdshow} seg={cmdline_seg} wndproc={}",
                fp(wndproc)
            ));
        }
        fn call_10c0_0f32(&mut self) -> u16 {
            self.s("10c0_0f32".into());
            self.f32.pop().unwrap_or(0)
        }
        fn call_10a8_0080(&mut self, h: u16) {
            self.s(format!("10a8_0080 h={h:#x}"));
        }
        fn call_10a8_014e(&mut self, h: u16, name: Far) {
            self.s(format!("10a8_014e h={h:#x} name={:?}", self.cstr_at(name)));
        }
        fn call_10a8_0885(&mut self, cmd: u32) {
            self.s(format!("10a8_0885 cmd={cmd:#x}"));
        }
        fn call_10a8_0855(&mut self, menu: Far) {
            self.s(format!("10a8_0855 menu={}", fp(menu)));
        }
        fn load_10a0_14ec(&mut self) -> u16 {
            self.s("10a0_14ec".into());
            self.load_10a0.pop().unwrap_or(0)
        }
        fn sound_10e0_08ae(&mut self) -> u16 {
            self.s("10e0_08ae".into());
            self.sound.pop().unwrap_or(1)
        }
        fn init_1120_0000(&mut self) -> bool {
            self.s("1120_0000".into());
            self.init.pop().unwrap_or(true)
        }
        fn check_1028_00b9(&mut self, msg: Far) -> bool {
            self.s(format!("1028_00b9 msg={}", fp(msg)));
            self.check_b9.pop().unwrap_or(false)
        }
        fn forward_1130_0832(&mut self, lparam: u16, wparam: u16, msg: u16, hwnd: u32) -> bool {
            self.s(format!("1130_0832 lp={lparam:#x} wp={wparam:#x} msg={msg:#x} hwnd={hwnd:#x}"));
            self.forward.pop().unwrap_or(true)
        }
        fn tick_1058_01fc(&mut self) -> u8 {
            self.s("1058_01fc".into());
            if self.tick_1fc.is_empty() {
                0
            } else {
                self.tick_1fc.remove(0)
            }
        }
        fn call_1058_00aa(&mut self, pt: u32) {
            self.s(format!("1058_00aa pt={pt:#x}"));
        }
        fn record_1058_00e8(&mut self, lparam: u32, time: u32, mask: u16, clicks: u16) {
            self.s(format!(
                "1058_00e8 lp={lparam:#x} time={time:#x} mask={mask:#x} clicks={clicks}"
            ));
        }
        fn size_1058_0134(&mut self, msg: u16, key: u16, flag: u16) {
            self.s(format!("1058_0134 msg={msg} key={key} flag={flag}"));
        }
        fn rect_1058_016e(&mut self, r: Far) {
            self.s(format!("1058_016e r={}", fp(r)));
        }
        fn call_1058_01a0(&mut self, a: u16) {
            self.s(format!("1058_01a0 a={a}"));
        }
        fn call_1058_01d0(&mut self) {
            self.s("1058_01d0".into());
        }
        fn call_1058_025b(&mut self) {
            self.s("1058_025b".into());
        }
        fn call_1058_0283(&mut self) {
            self.s("1058_0283".into());
        }
        fn sheet_1098_0f54(&mut self, out: Far) {
            self.s(format!("1098_0f54 out={}", fp(out)));
        }
        fn sheet_1098_05cf(&mut self, a: u16, b: u16) {
            self.s(format!("1098_05cf a={a:#x} b={b:#x}"));
        }
        fn thing_1098_0c3f(&mut self, p: u16) -> u16 {
            self.s(format!("1098_0c3f p={p:#x}"));
            if p != 0 {
                0x30
            } else {
                0
            }
        }
        fn map_1098_1192(&mut self, thing: u32, pt: Far) {
            self.s(format!("1098_1192 thing={thing:#x} pt={}", fp(pt)));
        }
        fn call_10e0_09be(&mut self, arg: u16) {
            self.s(format!("10e0_09be arg={arg}"));
        }
        fn call_10e0_0e8c(&mut self) -> u16 {
            self.s("10e0_0e8c".into());
            0x51
        }
        fn call_10e0_1157(&mut self) -> u16 {
            self.s("10e0_1157".into());
            0x52
        }
        fn call_10e0_0f9b(&mut self, wparam: u16, lparam_lo: u16, lparam_hi: u16) -> u16 {
            self.s(format!("10e0_0f9b wp={wparam} ll={lparam_lo} lh={lparam_hi}"));
            0x53
        }
        fn call_10e0_27fc(&mut self, a: u32, b: u32) -> u32 {
            self.s(format!("10e0_27fc a={a} b={b:#x}"));
            0x300
        }
        fn call_1080_106e(&mut self, id: u16) {
            self.s(format!("1080_106e id={id:#x}"));
        }
        fn call_1080_1b62(&mut self, base: u16, v: u32, b: u16, a: u16) {
            self.s(format!("1080_1b62 base={base:#x} v={v:#x} b={b} a={a}"));
        }
    }

    // -- 0000: the message assembly + MessageBox frame -------------------

    #[test]
    fn message_box_0000_assembles_and_frames() {
        let mut h = Fake::new();
        let a1 = lp(-0x300);
        h.put(a1, b"path/x.txt");
        let a2 = lp(-0x320);
        h.put(a2, b" boom");
        FUN_1110_0000(&mut h, &[a1, a2]);
        // "Sorry, " + a1 + a2 + "  Click OK to return to Windows."
        assert_eq!(
            h.cstr_at(lp(-0x102)),
            "Sorry, path/x.txt boom  Click OK to return to Windows."
        );
        // exact MessageBox frame: hwnd=0, text=local, caption=ds:0x8a4c, style=0
        assert_eq!(h.log.last().unwrap(), &format!(
            "msgbox hwnd=0 text={:?} caption={:?} style=0",
            "Sorry, path/x.txt boom  Click OK to return to Windows.",
            ""
        ));
        // NULL slots are skipped entirely (variadic call sites pass fewer)
        let mut h = Fake::new();
        FUN_1110_0000(&mut h, &[]);
        assert_eq!(h.cstr_at(lp(-0x102)), "Sorry,   Click OK to return to Windows.");
    }

    // -- DDE callback dispatch -------------------------------------------

    #[test]
    fn dde_callback_connect_and_register() {
        let mut st = DgroupState::default();
        st.hsz_service_8a44 = 0x1111_1111;
        st.hsz_system_8a48 = 0x2222_2222;
        let mut h = Fake::new();
        assert_eq!(dde_callback_013f(&mut h, &mut st, 0x1062, 0, 0, 0, 0x1111_1111, 0x2222_2222), 1);
        assert_eq!(dde_callback_013f(&mut h, &mut st, 0x1062, 0, 0, 0, 0x1111_1111, 0xdead), 0);
        assert_eq!(dde_callback_013f(&mut h, &mut st, 0x8002, 0, 0, 0, 0, 0), 0);
        assert_eq!(dde_callback_013f(&mut h, &mut st, 0x80c2, 0, 0, 0, 0, 0), 0);
    }

    #[test]
    fn dde_callback_execute_extracts_quoted_text() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.dde_data = Some(b"xx open(\"SHOW1\") yy".to_vec());
        assert_eq!(dde_callback_013f(&mut h, &mut st, 0x4050, 0, 7, 0x99, 0, 0), 0);
        // the extracted "SHOW1" lands in the ds:0x8b4e command buffer
        assert_eq!(h.cstr_at(dg(0x8b4e)), "SHOW1");
        // the DdeGetData frame is (hdata, buf, 0x50, 0)
        assert!(h.log.iter().any(|l| l.starts_with("ddegetdata h=0x99") && l.contains("cb=80 off=0")));
        // without "open" the body returns before touching 0x8b4e
        let mut h = Fake::new();
        h.dde_data = Some(b"close(\"x\")".to_vec());
        assert_eq!(dde_callback_013f(&mut h, &mut st, 0x4050, 0, 7, 0x99, 0, 0), 0);
        assert_eq!(h.cstr_at(dg(0x8b4e)), "");
        // unterminated quote → 0, nothing copied
        let mut h = Fake::new();
        h.dde_data = Some(b"open(\"x".to_vec());
        assert_eq!(dde_callback_013f(&mut h, &mut st, 0x4050, 0, 7, 0x99, 0, 0), 0);
        assert_eq!(h.cstr_at(dg(0x8b4e)), "");
    }

    // -- 0265 / 02fe: DDE lifecycle --------------------------------------

    #[test]
    fn dde_register_0265_shapes() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.dde_chs = vec![0x2222, 0x1111]; // pops: "System" first, then name
        FUN_1110_0265(&mut h, &mut st, lp(-0x40));
        assert!(h.log[0].starts_with("ddeinit res=0 afcmd=0x20 cb=1110:013f pidinst=1150:8a40"));
        // instance id written by the fake at 1150:8a40
        assert_eq!(st.dde_inst_8a40, 0x5432_1);
        assert_eq!(st.hsz_service_8a44, 0x1111);
        assert_eq!(st.hsz_system_8a48, 0x2222);
        // create order: the name arg first, then "System"
        let ch: Vec<&String> = h.log.iter().filter(|l| l.starts_with("ddecrestr")).collect();
        assert!(ch[0].contains("cp=0x3ec") && ch[0].contains("psz=\"\""));
        assert!(ch[1].contains("psz=\"System\""));
        assert_eq!(h.log.last().unwrap(), "ddenamesvc inst=0x54321 h1=0x1111 h2=0x0 af=0x1");
    }

    #[test]
    fn dde_teardown_02fe_order_and_guards() {
        let mut st = DgroupState::default();
        st.dde_inst_8a40 = 0x5432_1;
        st.hsz_service_8a44 = 0x1111;
        st.hsz_system_8a48 = 0x2222;
        let mut h = Fake::new();
        FUN_1110_02fe(&mut h, &mut st);
        // free(service), free(system), uninit, instance zeroed
        assert_eq!(
            h.log.iter().filter(|l| l.starts_with("ddefreestr")).count(),
            2
        );
        assert_eq!(h.log.last().unwrap(), "ddeuninit inst=0x54321");
        assert_eq!(st.dde_inst_8a40, 0);
        // a failing free bails BEFORE DdeUninitialize
        st.dde_inst_8a40 = 0x5432_1;
        let mut h = Fake::new();
        h.dde_free = vec![0]; // service free returns 0
        FUN_1110_02fe(&mut h, &mut st);
        assert!(!h.log.iter().any(|l| l.starts_with("ddeuninit")));
        assert_eq!(st.dde_inst_8a40, 0x5432_1);
        // NULL service HSZ skips straight to the system free
        let mut h = Fake::new();
        st.hsz_service_8a44 = 0;
        FUN_1110_02fe(&mut h, &mut st);
        assert_eq!(h.log.iter().filter(|l| l.starts_with("ddefreestr")).count(), 1);
    }

    // -- 0362: the display gate ------------------------------------------

    #[test]
    fn display_gate_0362_outcomes() {
        // pass: caps 8 planes 1
        let mut h = Fake::new();
        h.getdc = vec![5];
        h.caps = vec![(5, 0xe, 1), (5, 0xc, 8)];
        assert!(FUN_1110_0362(&mut h));
        assert!(h.log.iter().any(|l| l == "getdevicecaps hdc=5 idx=12"));
        assert!(h.log.iter().any(|l| l == "getdevicecaps hdc=5 idx=14"));
        assert!(h.log.iter().any(|l| l == "releasedc hwnd=0 hdc=5"));
        // depth failure names the 256-color text with the title slot
        let mut h = Fake::new();
        h.getdc = vec![3];
        h.caps = vec![(3, 0xe, 1), (3, 0xc, 4)];
        assert!(!FUN_1110_0362(&mut h));
        assert!(h.log.iter().any(|l| l.contains(
            "text=\"Sorry,  can only run with a 256-color display driver.  Click OK"
        )));
        // plane failure
        let mut h = Fake::new();
        h.getdc = vec![3];
        h.caps = vec![(3, 0xe, 2), (3, 0xc, 8)];
        assert!(!FUN_1110_0362(&mut h));
        assert!(h.log.iter().any(|l| l.contains("single-color-plane")));
        // GetDC failure
        let mut h = Fake::new();
        h.getdc = vec![0];
        assert!(!FUN_1110_0362(&mut h));
        assert!(h.log.iter().any(|l| l.contains("system resources have been used up.")));
    }

    // -- 041b: the memory gate (both flavors) ----------------------------

    #[test]
    fn memory_gate_041b_hh16_config_then_atoi() {
        // config supplies "100000" via the fetched buffer, free space below → box
        let mut h = Fake::new();
        h.config = vec![("Min Memory".into(), Some(b"60000".to_vec()), 0)];
        h.free_space = vec![59_999];
        assert!(!FUN_1110_041b(&mut h));
        let text = h.log.iter().find(|l| l.starts_with("msgbox")).unwrap();
        assert!(text.contains("can only run with "));
        assert!(text.contains("60000"));
        assert!(text.contains(" or more bytes of available memory."));
        // exactly at the requirement passes
        let mut h = Fake::new();
        h.config = vec![("Min Memory".into(), Some(b"60000".to_vec()), 0)];
        h.free_space = vec![60_000];
        assert!(FUN_1110_041b(&mut h));
        // a zero requirement (empty parse) short-circuits without GetFreeSpace
        let mut h = Fake::new();
        h.config = vec![("Min Memory".into(), Some(b"".to_vec()), 0)];
        assert!(FUN_1110_041b(&mut h));
        assert!(!h.log.iter().any(|l| l.starts_with("getfreespace")));
    }

    #[test]
    fn memory_gate_041b_unlock_fixed_2500000() {
        let mut h = Fake::new();
        h.free_space = vec![2_499_999];
        assert!(!FUN_1110_041b_unlock(&mut h));
        let text = h.log.iter().find(|l| l.starts_with("msgbox")).unwrap();
        assert!(text.contains("2500000"));
        let mut h = Fake::new();
        h.free_space = vec![2_500_000];
        assert!(FUN_1110_041b_unlock(&mut h));
        // no configuration read at all (the UNLOCK body hard-codes the count)
        let mut h = Fake::new();
        h.free_space = vec![2_500_000];
        FUN_1110_041b_unlock(&mut h);
        assert!(!h.log.iter().any(|l| l.starts_with("0afc")));
    }

    // -- FPE handler ------------------------------------------------------

    #[test]
    fn fpe_handler_traces_and_rearms() {
        let mut h = Fake::new();
        h.signal = vec![(0xffff, 0xffff)];
        fpe_handler_04b1(&mut h, 8, Far { off: 0x04b1, seg: 0x1110 });
        assert_eq!(h.log[0], "19ba \"Floating point exception.\" \"fpeSignal\" n=0x8");
        assert_eq!(h.log[1], "4b6f sig=8 handler=1110:04b1");
    }

    // -- 052f: the exe-stem title rewrite ---------------------------------

    #[test]
    fn title_rewrite_052f_stem() {
        let mut h = Fake::new();
        h.modfile = vec![(b"C:\\HH\\HWOOD.EXE".to_vec(), 15)];
        FUN_1110_052f(&mut h, 0x4321);
        // the walk copies from len-5 (dot NUL'd, one `dec si`), so the
        // asm's copy is the LAST stem character ("D"); strncpy_1600 only
        // overwrites n bytes, so the rest of the "Mac Window" default
        // survives: the title reads "Dac Window"
        assert_eq!(h.cstr_at(dg(0x3c1e)), "Dac Window");
        // ".EXE" mismatch leaves the default title untouched
        let mut h = Fake::new();
        h.modfile = vec![(b"C:\\HH\\HWOOD.BIN".to_vec(), 15)];
        FUN_1110_052f(&mut h, 0x4321);
        assert_eq!(h.cstr_at(dg(0x3c1e)), "Mac Window");
        // spaces before the dot: the walk stops at the 'D' and strlen counts
        // the three spaces (the dot cell was NUL'd) — strncpy_1600 overwrites
        // "Mac" with three spaces, leaving "    Window"
        let mut h = Fake::new();
        h.modfile = vec![(b"C:\\HH\\HWOOD   .EXE".to_vec(), 18)];
        FUN_1110_052f(&mut h, 0x4321);
        assert_eq!(h.cstr_at(dg(0x3c1e)), "    Window");
        // spaces adjacent to the dot: the walk (asm 0x0578-0x0589, checking
        // buf[si-1] after the unconditional dec) rides back over them and
        // strlen copies the two spaces over "Ma", leaving "  c Window"
        let mut h = Fake::new();
        h.modfile = vec![(b"AB  .EXE".to_vec(), 8)];
        FUN_1110_052f(&mut h, 0x4321);
        assert_eq!(h.cstr_at(dg(0x3c1e)), "  c Window");
    }

    // -- WinMain (both flavors) -------------------------------------------

    fn winmain_ready(h: &mut Fake) {
        h.msgq = vec![1]; // SetMessageQueue(0x40) succeeds
        h.signal = vec![(0, 0)]; // FPE install succeeds
        h.find_window = vec![0]; // no previous instance
        h.getdc = vec![9];
        h.caps = vec![(9, 0xe, 1), (9, 0xc, 8)];
        h.free_space = vec![u32::MAX];
        h.init = vec![true];
        h.load_10a0 = vec![0x1234];
        h.sound = vec![1];
        h.f32 = vec![42];
    }

    #[test]
    fn winmain_hh16_success_chain() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        winmain_ready(&mut h);
        // prefs "Name" missing → proceed; "Min Memory" → atoi path
        h.config = vec![
            ("Name".into(), None, 0),
            ("Min Memory".into(), Some(b"200000".to_vec()), 0),
        ];
        let r = FUN_1110_05be_hh16(&mut h, &mut st, 0x4321, lp(-0x80), 7);
        assert_eq!(r, 42); // the 10c0_0f32 result
        // the exact ordered prefix of the chain
        let heads: Vec<&str> = h.log.iter().map(|s| s.split(' ').next().unwrap()).collect();
        let want = [
            "getmodfilename", "findwindow", "msgq", "sethandlecount",
            "4b6f", "loadaccel", "10a8_0080", "0afc", "getdc",
        ];
        for (got, want) in heads.iter().zip(want.iter()) {
            assert_eq!(got, want);
        }
        // HH16-only: SetHandleCount(0x28)
        assert!(h.log.iter().any(|l| l == "sethandlecount n=40"));
        // the title path: 0x341c latched from cmdshow
        assert_eq!(st.cmd_show_341c, 7);
        // window registration carries the WndProc far pointer
        assert!(
            h.log.iter().any(|l| l == "1128_07be cmdshow=7 seg=0 wndproc=1110:0c19"),
            "log: {:#?}",
            h.log
        );
        // cleanup ran after the init chain
        assert!(h.log.iter().any(|l| l == "1120_012f"));
        // command line copied into the command buffer
        assert_eq!(h.cstr_at(dg(0x8b4e)), "");
    }

    #[test]
    fn winmain_hh16_prefs_missing_fatal() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        winmain_ready(&mut h);
        h.config = vec![("Name".into(), Some(b"bob".to_vec()), 5)];
        let r = FUN_1110_05be_hh16(&mut h, &mut st, 0x4321, lp(-0x80), 7);
        assert_eq!(r, 1); // [bp-4] untouched
        // "Error" copied over the title buffer + the prefs-missing box
        assert_eq!(h.cstr_at(dg(0x8a4c)), "Error");
        assert!(h
            .log
            .iter()
            .any(|l| l.contains("could not find the \\\"prefs.ini\\\" file")));
        // and the chain stopped before the display gate
        assert!(!h.log.iter().any(|l| l.starts_with("getdevicecaps")));
    }

    #[test]
    fn winmain_hh16_cd_and_sound_failures() {
        // CD load returns -1 → the CD-missing box with the path slot
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        winmain_ready(&mut h);
        h.config = vec![("Name".into(), None, 0), ("Min Memory".into(), None, 0)];
        h.load_10a0 = vec![0xffff];
        st.cd_path_6c60 = lp(-0x60);
        h.put(lp(-0x60), b"D:\\SHOW.HHI");
        assert_eq!(FUN_1110_05be_hh16(&mut h, &mut st, 1, lp(-0x80), 3), 1);
        assert!(h.log.iter().any(|l| l.contains("is unable to access the file \\\"")));
        assert!(h.log.iter().any(|l| l.contains("D:\\\\SHOW.HHI")));
        assert!(h.log.iter().any(|l| l.contains("Please make sure that the CD is in")));
        // 16-bit sound check returns 0 → the sound box
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        winmain_ready(&mut h);
        h.config = vec![("Name".into(), None, 0), ("Min Memory".into(), None, 0)];
        h.sound = vec![0];
        assert_eq!(FUN_1110_05be_hh16(&mut h, &mut st, 1, lp(-0x80), 3), 1);
        assert!(h.log.iter().any(|l| l.contains("requires 16 bit sound.")));
    }

    #[test]
    fn winmain_unlock_unmain_copy_and_no_handlecount() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        winmain_ready(&mut h);
        h.free_space = vec![u32::MAX];
        let r = FUN_1110_05be_unlock(&mut h, &mut st, 0x4321, lp(-0x80), 5);
        assert_eq!(r, 42);
        // the UNLOCK title buffer is 0x8134 and holds "UnMain"
        assert_eq!(h.cstr_at(dg(0x8134)), "UnMain");
        // explicit NUL forced at 0x8134+0xff
        assert_eq!(*h.mem.get(&(DGROUP, 0x8233)).unwrap(), 0);
        // no prefs read, no SetHandleCount
        assert!(!h.log.iter().any(|l| l.starts_with("0afc")));
        assert!(!h.log.iter().any(|l| l.starts_with("sethandlecount")));
        assert!(h.log.iter().any(|l| l == "1128_07be cmdshow=5 seg=0 wndproc=1110:0bd1"));
    }

    // -- 0789 / 07ed: cleanup + quit ---------------------------------------

    #[test]
    fn cleanup_sequence_0789_and_quit_07ed() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        FUN_1110_0789(&mut h, &mut st);
        let heads: Vec<&str> = h.log.iter().map(|s| s.split(' ').next().unwrap()).collect();
        assert_eq!(
            heads,
            vec![
                "getdc", "releasedc", "10e0_0db1", "10e0_0938", "10a0_1ce1",
                "1018_177a", "1120_012f",
            ]
        );
        // 139c(0) ran with a clear palette latch
        assert_eq!(st.palette_claimed_3424, 0);
        // 07ed = 0789 + FatalAppExit("Quitting")
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        FUN_1110_07ed(&mut h, &mut st);
        assert_eq!(h.log.last().unwrap(), "fatalappexit action=0 text=\"Quitting\"");
    }

    // -- 0816: the palette/about init ---------------------------------------

    #[test]
    fn about_init_0816_table_walk() {
        let mut st = DgroupState::default();
        st.instance_62ce = Far { off: 0x400, seg: 0x1110 };
        let mut h = Fake::new();
        // 1bd2(0x81) → rec at 1110:0x900; *rec = far 1110:0xa00; table[0]=3
        h.res_1bd2 = vec![(0x900, 0x1110, {
            let mut t = vec![0xa00u16.to_le_bytes().to_vec(), 0x1110u16.to_le_bytes().to_vec()].concat();
            t
        })];
        h.put(Far { off: 0xa00, seg: 0x1110 }, &[3]);
        FUN_1110_0816(&mut h, &st);
        // count = table[0] + 1 = 4, cwde'd
        assert!(h.log.iter().any(|l| l.starts_with("1120_103c n=4 ")));
        assert!(h.log.iter().any(|l| l == "1088_148b arg=0x11100400"));
        assert!(h.log.iter().any(|l| l.starts_with("1058_0056 buf=")));
    }

    // -- 088a / 08e3: dispatch ----------------------------------------------

    #[test]
    fn accelerator_check_088a_guards() {
        let mut st = DgroupState::default();
        st.accel_8b4c = 0x99;
        st.instance_62ce = Far { off: 0x10, seg: 0x1110 };
        let mut h = Fake::new();
        h.f01 = vec![0x30];
        h.translate_accel = vec![1];
        assert!(FUN_1110_088a(&mut h, &st, lp(-0x40)));
        assert!(h.log.iter().any(|l| l.starts_with("translateaccel msg=7f00:ffc0 accel=0x99 hwnd=48")));
        // accel latch zero → false without any query
        let mut h = Fake::new();
        st.accel_8b4c = 0;
        assert!(!FUN_1110_088a(&mut h, &st, lp(-0x40)));
        assert!(h.log.is_empty());
    }

    #[test]
    fn message_dispatch_08e3_modes() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        let msg = lp(-0x30);
        h.put(msg, &[0, 0, 0x12, 0]); // message word = 0x12 → quit latch
        FUN_1110_08e3(&mut h, &mut st, msg);
        assert_eq!(st.quit_341e, 1);
        // non-0x12, dialog mode off: b9 then accel then translate/dispatch
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.put(msg, &[0, 0, 0x30, 0]);
        FUN_1110_08e3(&mut h, &mut st, msg);
        let heads: Vec<&str> = h.log.iter().map(|s| s.split(' ').next().unwrap()).collect();
        assert_eq!(heads, vec!["1028_00b9", "translatemsg", "dispatchmsg"]);
        // dialog mode routes IsDialogMessage first, then translate/dispatch
        let mut st = DgroupState::default();
        st.dialog_mode_3306 = 1;
        let mut h = Fake::new();
        FUN_1110_08e3(&mut h, &mut st, msg);
        let heads: Vec<&str> = h.log.iter().map(|s| s.split(' ').next().unwrap()).collect();
        assert_eq!(heads, vec!["isdialog", "translatemsg", "dispatchmsg"]);
    }

    // -- 0974: the pump ------------------------------------------------------

    fn quit_msg() -> Option<(u16, [u8; 10])> {
        let mut r = [0u8; 10];
        r[2..4].copy_from_slice(&0x12u16.to_le_bytes()); // 08e3 latches quit
        Some((1, r))
    }

    #[test]
    fn pump_0974_head_only_when_quit_preset() {
        let mut st = DgroupState::default();
        st.quit_341e = 1;
        let mut h = Fake::new();
        h.tick13 = vec![1000];
        let r = FUN_1110_0974(&mut h, &mut st);
        assert_eq!(r, 0); // the initial latch
        // head behavior: hook latch + tick stamp, no loop body
        assert_eq!(st.event_hook_377e, Far { off: 0x08e3, seg: 0x1110 });
        assert_eq!(st.tick_8c4e, 1000);
        assert!(!h.log.iter().any(|l| l == "1058_01fc"));
        assert!(h.log.iter().any(|l| l == "1038_0105"));
    }

    #[test]
    fn pump_0974_idle_clamp_one_iteration() {
        let mut st = DgroupState::default();
        st.idle_limit_62ee = 50;
        let mut h = Fake::new();
        h.tick13 = vec![1000, 2000]; // head stamp, loop stamp
        h.peek = vec![quit_msg()]; // the drain delivers the quit message
        h.tick_1fc = vec![8];
        let r = FUN_1110_0974(&mut h, &mut st);
        assert_eq!(r, 8);
        assert_eq!(st.idle_flag_341f, 8);
        assert_eq!(st.quit_341e, 1);
        // the drain gate re-clamped the stale tick to limit + now
        assert_eq!(st.tick_8c4e, 2050);
        // one in-loop clear/poll plus the exit pair (the head has no clear)
        assert_eq!(h.log.iter().filter(|l| l == &"1038_0105").count(), 2);
    }

    #[test]
    fn pump_0974_paint_flush_uses_cmd_buffer_gate() {
        let mut st = DgroupState::default();
        st.paint_3420 = 1;
        st.cmd_8b4e[0] = b'x';
        let mut h = Fake::new();
        h.tick13 = vec![100, 500];
        h.peek = vec![quit_msg()];
        h.tick_1fc = vec![3];
        assert_eq!(FUN_1110_0974(&mut h, &mut st), 3);
        // the pending paint flushed with ds:0x8b4e (the byte gate was set):
        // 00d7 prerenders FROM the command buffer
        assert!(
            h.log.iter().any(|l| *l == format!("0ede buf={} text={}", fp(lp(-0x208)), fp(dg(0x8b4e)))),
            "log: {:#?}",
            h.log
        );
        assert_eq!(st.paint_3420, 0);
        // with the gate byte clear the paint arg is NULL
        let mut st = DgroupState::default();
        st.paint_3420 = 1;
        let mut h = Fake::new();
        h.tick13 = vec![100, 500];
        h.peek = vec![quit_msg()];
        FUN_1110_0974(&mut h, &mut st);
        assert!(h.log.iter().any(|l| *l == format!("00c0 text={} n=0x0", fp(Far::NULL))));
    }

    // -- 0b0c / 0b79 / 0be0: display plumbing ---------------------------------

    #[test]
    fn display_helpers_0b0c_0b79_0be0() {
        let mut h = Fake::new();
        h.acquire = vec![0x5a5a];
        FUN_1110_0b0c(&mut h, 3);
        assert!(h.log.iter().any(|l| l == "1088_155a h=0x5a5a"));
        assert!(h.log.iter().any(|l| l == "1088_148b arg=0x5a5a"));
        // 0b79: command + the roster dword copy
        let mut st = DgroupState::default();
        st.roster_6350 = Far { off: 0x700, seg: 0x1110 };
        // [roster] = far 1110:0x800; that record's +0x10 dword = 0xaabbccdd
        h.put(st.roster_6350, &{
            let mut v = 0x800u16.to_le_bytes().to_vec();
            v.extend(0x1110u16.to_le_bytes());
            v
        });
        h.put(Far { off: 0x810, seg: 0x1110 }, &[0xdd, 0xcc, 0xbb, 0xaa]);
        h.acquire = vec![0x5a5a];
        let rec = lp(-0x30);
        FUN_1110_0b79(&mut h, &st, rec, 3);
        assert!(h.log.iter().any(|l| l == "1088_159b h=0x5a5a cmd=7f00:ffd4"));
        assert_eq!(h.get(rec, 4), vec![0xdd, 0xcc, 0xbb, 0xaa]);
        assert!(h.log.iter().any(|l| l == "1088_148b arg=0x5a5a"));
        // 0be0: deref + release
        let mut h = Fake::new();
        h.put(rec, &[0x11, 0x22, 0x33, 0x44]);
        FUN_1110_0be0(&mut h, rec);
        assert!(h.log.iter().any(|l| l == "1088_148b arg=0x44332211"));
        assert!(h.log.iter().any(|l| l == "1090_003a p=7f00:ffd4"));
    }

    // -- WndProc arms ------------------------------------------------------

    fn wnd(h: &mut Fake, msg: u16, wparam: u16, lparam: u32) -> u32 {
        let mut st = DgroupState::default();
        wndproc_0c19(h, &mut st, lparam, wparam, msg, 0x11)
    }

    #[test]
    fn wndproc_create_destroy_dde_lifecycle() {
        let mut h = Fake::new();
        h.dde_chs = vec![0x2222, 0x1111];
        assert_eq!(wnd(&mut h, 1, 0, 0x8), 0); // WM_CREATE: claimed → result stays 0
        assert!(h.log.iter().any(|l| l.starts_with("ddeinit")));
        assert!(h.log.iter().any(|l| l.starts_with("1128_09da lp=0x8 hwnd=17")));
        assert!(!h.log.iter().any(|l| l.starts_with("defwndproc"))); // claimed
        let mut h = Fake::new();
        wnd(&mut h, 2, 0, 0);
        assert!(h.log.iter().any(|l| l.starts_with("ddeuninit")));
        assert!(h.log.iter().any(|l| l == "postquit n=0"));
    }

    #[test]
    fn wndproc_keydown_remap_and_char() {
        let mut h = Fake::new();
        h.async_keys.insert(0x10, 0x8000); // shift down
        assert_eq!(wnd(&mut h, 0x100, 0x25, 0x1), 0); // LEFT → remapped 0x102 arm
        // the key arm ran: 1c5c (mask), 0b79, 0134(wparam=0x25), 0be0
        assert!(h.log.iter().any(|l| l.starts_with("1058_0134 msg=37 ")));
        assert!(h.log.iter().any(|l| l.starts_with("1088_159b") || l.starts_with("1128_0f40")));
        // unmapped vk → claimed with no key arm
        let mut h = Fake::new();
        assert_eq!(wnd(&mut h, 0x100, 0x41, 0x1), 0);
        assert!(!h.log.iter().any(|l| l.starts_with("1058_0134")));
        // WM_CHAR with the transition bit set → arm skipped, still claimed
        let mut h = Fake::new();
        assert_eq!(wnd(&mut h, 0x102, 0x41, 0x8000_0001), 0);
        assert!(!h.log.iter().any(|l| l.starts_with("1058_0134")));
    }

    #[test]
    fn wndproc_command_and_focus_arms() {
        // notif 9 → the engine id call with wparam
        let mut h = Fake::new();
        wnd(&mut h, 0x111, 0x77, (9 << 16) | 5);
        assert!(h.log.iter().any(|l| l == "1080_106e id=0x77"));
        // notif 8 → SetFocus(hwnd)
        let mut h = Fake::new();
        wnd(&mut h, 0x111, 0x78, (8 << 16) | 5);
        assert!(h.log.iter().any(|l| l == "setfocus hwnd=17"));
        // notif 7 → modal hwnd latched from lParam low
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        wndproc_0c19(&mut h, &mut st, (7 << 16) | 0x33, 1, 0x111, 0x11);
        assert_eq!(st.modal_hwnd_3422, 0x33);
        // unclaimed default arm → DefWindowProc with the engine frame
        let mut h = Fake::new();
        h.defwp = vec![0x4242];
        assert_eq!(wnd(&mut h, 0x2a, 0, 0), 0x4242);
        assert!(h.log.iter().any(|l| l == "defwndproc hwnd=17 msg=0x2a wp=0x0 lp=0x0"));
    }

    #[test]
    fn wndproc_setfocus_restore_and_killfocus_flush() {
        let mut st = DgroupState::default();
        st.restore_ptr_62da = Far { off: 0x900, seg: 0x1110 };
        st.instance_62ce = Far { off: 0x10, seg: 0x1110 };
        let mut h = Fake::new();
        h.f01 = vec![0x30, 0x40]; // LIFO pops: instance query → 0x40 (after), restore query → 0x30 (hwnd)
        assert_eq!(wndproc_0c19(&mut h, &mut st, 0, 0, 7, 0x11), 0);
        assert!(h.log.iter().any(|l| l == "setwindowpos hwnd=48 after=64 flags=0x13"));
        assert!(h.log.iter().any(|l| l.starts_with("1058_01a0 a=1")));
        // killfocus: parent differs → the flush chain with 148b(0)
        let mut h = Fake::new();
        h.getparent = vec![0x99];
        wndproc_0c19(&mut h, &mut st, 0, 0x22, 8, 0x11);
        assert!(h.log.iter().any(|l| l == "getparent hwnd=34"));
        assert!(h.log.iter().any(|l| l == "1058_01a0 a=0"));
        assert!(h.log.iter().any(|l| l == "1088_148b arg=0x0"));
    }

    #[test]
    fn wndproc_click_records_and_mousemove() {
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        st.thing_1498 = Far { off: 0x50, seg: 0x1110 };
        // lParam = (y<<16)|x with x==1 → passes the gate
        let lparam = (0x20u32 << 16) | 1;
        wndproc_0c19(&mut h, &mut st, lparam, 0x11, 0x201, 0x11);
        assert_eq!(st.clicks_8c52, 1);
        assert!(h.log.iter().any(|l| l.starts_with("setcapture hwnd=17")));
        assert!(h.log.iter().any(|l| l.starts_with("1058_00e8 lp=0x200001 ")));
        assert!(h.log.iter().any(|l| l == "releasecapture"));
        // double click increments a pre-existing count; the capture latch
        // makes 1400 refuse → no record call
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        st.clicks_8c52 = 1;
        st.capturing_8c56 = 1;
        wndproc_0c19(&mut h, &mut st, lparam, 0x11, 0x203, 0x11);
        assert_eq!(st.clicks_8c52, 2);
        assert!(!h.log.iter().any(|l| l.starts_with("1058_00e8")));
        // WM_MOUSEMOVE with wParam == hwnd and x == 1 → the pos pipeline
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        wndproc_0c19(&mut h, &mut st, 1, 0x11, 0x20, 0x11);
        assert!(h.log.iter().any(|l| l == "getmsgpos"));
        assert!(h.log.iter().any(|l| l.starts_with("1058_00aa pt=")));
    }

    #[test]
    fn wndproc_paint_and_minmax() {
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        wndproc_0c19(&mut h, &mut st, far32(lp(-0x30)), 0, 0xf, 0x11);
        assert!(h.log.iter().any(|l| l.starts_with("beginpaint hwnd=17")));
        assert!(h.log.iter().any(|l| l.starts_with("1058_016e")));
        assert!(h.log.iter().any(|l| l.starts_with("endpaint hwnd=17")));
        // gate non-zero skips the rect call
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        st.paint_gate_b5c = 1;
        wndproc_0c19(&mut h, &mut st, 0, 0, 0xf, 0x11);
        assert!(!h.log.iter().any(|l| l.starts_with("1058_016e")));
        // WM_GETMINMAXINFO: DefWindowProc then metrics add at lp+0x12
        let mut h = Fake::new();
        h.defwp = vec![0];
        h.sysmetrics = vec![7];
        let mm = Far { seg: LOCAL_SEG, off: 0x3000 };
        h.put(mm, &{
            let mut v = vec![0u8; 0x14];
            v[0x12..0x14].copy_from_slice(&100u16.to_le_bytes());
            v
        });
        let mut st = DgroupState::default();
        wndproc_0c19(&mut h, &mut st, far32(mm), 0, 0x24, 0x11);
        assert_eq!(u16::from_le_bytes(h.get(mm.disp(0x12), 2).try_into().unwrap()), 107);
    }

    // -- the unemitted helper bodies ---------------------------------------

    #[test]
    fn event_pump_14a8_key_swallow_and_dispatch() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        // a WM_KEYDOWN-range message is swallowed (false, no dispatch)
        h.peek = vec![Some((1, {
            let mut r = [0u8; 10];
            r[2..4].copy_from_slice(&0x100u16.to_le_bytes());
            r
        }))];
        assert!(!event_pump_14a8(&mut h, &mut st));
        assert!(!h.log.iter().any(|l| l.starts_with("translatemsg")));
        // WM_CHAR (0x101) passes through to translate/dispatch
        h.peek = vec![Some((1, {
            let mut r = [0u8; 10];
            r[2..4].copy_from_slice(&0x101u16.to_le_bytes());
            r
        }))];
        assert!(event_pump_14a8(&mut h, &mut st));
        assert!(h.log.iter().any(|l| l.starts_with("translatemsg")));
        // with a hook installed the same message routes through 08e3
        st.event_hook_377e = Far { off: 0x1234, seg: 0x1110 };
        h.peek = vec![Some((1, {
            let mut r = [0u8; 10];
            r[2..4].copy_from_slice(&0x202u16.to_le_bytes());
            r
        }))];
        h.log.clear();
        assert!(event_pump_14a8(&mut h, &mut st));
        assert!(h.log.iter().any(|l| l.starts_with("1028_00b9")));
    }

    #[test]
    fn peek_mouse_1549_split_stores() {
        let mut h = Fake::new();
        let mut rec = [0u8; 4];
        let mut msg = [0u8; 10];
        msg[2..4].copy_from_slice(&0x201u16.to_le_bytes());
        msg[4..8].copy_from_slice(&0x5566_7788u32.to_le_bytes()); // wParam
        msg[8..10].copy_from_slice(&0x1234u16.to_le_bytes()); // lParam lo
        h.peek = vec![Some((2, msg))];
        let rec_far = lp(-0x40);
        h.put(rec_far, &rec);
        assert!(peek_mouse_1549(&mut h, rec_far));
        // rec+2 = word 6..8 (wParam high = 0x5566), rec+0 = word 8..10 (0x1234)
        assert_eq!(h.get(rec_far, 4), vec![0x34, 0x12, 0x66, 0x55]);
        // no pending mouse → zeroed record, false
        let mut h = Fake::new();
        h.peek_default = false;
        assert!(!peek_mouse_1549(&mut h, rec_far));
        assert_eq!(h.get(rec_far, 4), vec![0, 0, 0, 0]);
    }

    #[test]
    fn flush_helpers_15ad_15da_shapes() {
        let mut h = Fake::new();
        flush_mouse_15ad(&mut h);
        assert!(h.log.last().unwrap().contains("remove=0"));
        flush_mouse_remove_15da(&mut h);
        assert!(h.log.last().unwrap().contains("remove=1"));
        // both use the 0x201..0x201 range
        assert!(h.log.iter().filter(|l| l.starts_with("peekmsg")).all(|l| l.contains("lo=0x201 hi=0x201")));
    }

    #[test]
    fn capability_and_mask_helpers() {
        assert_eq!(capability_mask_1938(), 0xf);
        // 1bc3 hand-computed conversions
        assert_eq!(FUN_1110_1bc3(0), 0x80);
        assert_eq!(FUN_1110_1bc3(4), 0x280);
        assert_eq!(FUN_1110_1bc3(8), 0x880);
        assert_eq!(FUN_1110_1bc3(1), 0x0000); // 0x80 & 0xff7f
        assert_eq!(FUN_1110_1bc3(2), 0x180);
        assert_eq!(FUN_1110_1bc3(0x200), 0x480);
        assert_eq!(FUN_1110_1bc3(0x20b), 0xd00); // all arms together (0xb = 8|2|1)
    }

    #[test]
    fn modifier_mask_1a7d_both_modes() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        let mut kb = [0u8; 0x100];
        kb[0x10] = 0x81; // shift down
        kb[0x02] = 0x80; // rbutton down
        kb[0x14] = 0x01; // toggle bit
        h.kbd = Some(kb);
        assert_eq!(FUN_1110_1a7d(&mut h, &mut st, 0), 4 | 2 | 0x200);
        // async mode: shift (0x10) and rbutton (0x02) report 0x8000
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.async_keys.insert(0x10, 0x8000);
        h.async_keys.insert(0x02, 0x8000);
        h.key_states = vec![0xff80, 0x8000, 0, 0, 0xff80, 0x8000];
        assert_eq!(FUN_1110_1a7d(&mut h, &mut st, 1), 4 | 2);
    }

    #[test]
    fn key_state_19ca_cache_and_swap() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.key_states = vec![0x8000]; // GetKeyState reports down
        // first call primes the cache, use_fresh picks the raw GetKeyState
        assert_eq!(FUN_1110_19ca(&mut h, &mut st, 0x10, 1, 0), 0x8000);
        // the cache cell takes the LOW byte of GetKeyState (asm `mov al,[bp-4]`)
        assert_eq!(st.key_cache_get(0x10), 2);
        // second call uses the cache: async idle → result = cache bit 0 (0)
        let r = FUN_1110_19ca(&mut h, &mut st, 0x10, 0, 0);
        assert_eq!(r, 0);
        // async now reports down+toggle → cache bit 0 toggles, 0x8000 OR'd
        h.async_keys.insert(0x10, 0x8001);
        assert_eq!(FUN_1110_19ca(&mut h, &mut st, 0x10, 0, 0), 0x8001);
        // vk outside 0..0x100 bypasses the cache entirely
        h.async_keys.insert(0x1234, 0xC000);
        assert_eq!(FUN_1110_19ca(&mut h, &mut st, 0x1234, 0, 0), 0xC000);
        // the mouse swap arm: button 1 swapped to 2 in the returned value
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.swap = vec![1]; // SwapMouseButton(0) reports already-swapped
        h.async_keys.insert(1, 0x0000);
        assert_eq!(FUN_1110_19ca(&mut h, &mut st, 1, 0, 1), 0); // vk now 2, async 0
        assert!(h.log.iter().any(|l| l == "swapmouse flag=1"));
    }

    #[test]
    fn mask_to_record_1952_writes_bits() {
        // shift down → async mask 4 → 1bc3 → 0x280 → the 0x200 test sets
        // rec+7 bit 0 (asm 0x19a1-0x19a4)
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.async_keys.insert(0x10, 0x8000);
        let rec = lp(-0x30);
        h.put(rec, &[0u8; 16]);
        mask_to_record_1952(&mut h, &mut st, rec);
        assert_eq!(h.get(rec, 8), vec![0, 0, 0, 0, 0, 0, 0, 1]);
        // control down → mask 8 → 0x880 → the 0x800 test sets rec+7 bit 2
        // (asm 0x19bd-0x19c0)
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.async_keys.insert(0x11, 0x8000);
        h.put(rec, &[0u8; 16]);
        mask_to_record_1952(&mut h, &mut st, rec);
        assert_eq!(h.get(rec, 8), vec![0, 0, 0, 0, 0, 0, 0, 4]);
    }

    #[test]
    fn integrator_187d_hand_computed() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        st.now_3786 = 1000;
        // delta 1000 × 2 = 2000; 2000/4 = 500 → integral 500, carry 0
        assert_eq!(FUN_1110_187d(&mut h, &mut st, 2000, 2, 4), 500);
        assert_eq!(st.now_3786, 2000);
        assert_eq!(st.carry_378a, 0);
        // delta 500 × 2 = 1000; /4 = 250 → 750
        assert_eq!(FUN_1110_187d(&mut h, &mut st, 2500, 2, 4), 750);
        // fractional remainder: delta 100 × 1 = 100; 100/3 = 33, carry 1
        assert_eq!(FUN_1110_187d(&mut h, &mut st, 2600, 1, 3), 783);
        assert_eq!(st.carry_378a, 1);
        // the remainder rides the next step: delta 2 × 3 = 6, +1 = 7; 7/3 = 2
        assert_eq!(FUN_1110_187d(&mut h, &mut st, 2602, 3, 3), 785);
        assert_eq!(st.carry_378a, 1);
        // negative delta subtracts: delta -100×3 = -300; carry 1-300 = -299;
        // q = -299/3 = -99 (idiv truncs toward 0) → integral 785-99
        assert_eq!(FUN_1110_187d(&mut h, &mut st, 2502, 3, 3), 686);
    }

    #[test]
    fn now_source_18e5_palette_gate() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.tick13 = vec![900];
        assert_eq!(FUN_1110_18e5(&mut h, &mut st), 900);
        assert!(h.log.iter().any(|l| l == "gettickcount"));
        // palette mode: 27fc result feeds the integrator with (3, 0x32)
        st.palette_mode_8834 = 1;
        st.now_3786 = 0;
        st.carry_378a = 0;
        st.integral_3782 = 0;
        h.log.clear();
        assert_eq!(FUN_1110_18e5(&mut h, &mut st), 0x300);
        assert!(h.log.iter().any(|l| l == "10e0_27fc a=3 b=0x32"));
        assert_eq!(st.now_3786, 0x300);
        assert_eq!(st.carry_378a, 0x300 * 3 - (0x300 * 3 / 50) * 50);
    }

    #[test]
    fn event_hook_1479_swap() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        let old = FUN_1110_1479(&mut h, &mut st, Far { off: 0x08e3, seg: 0x1110 });
        assert_eq!(old, Far::NULL);
        let newer = FUN_1110_1479(&mut h, &mut st, Far { off: 7, seg: 8 });
        assert_eq!(newer, Far { off: 0x08e3, seg: 0x1110 });
        assert_eq!(st.event_hook_377e, Far { off: 7, seg: 8 });
    }

    #[test]
    fn flush_mask_1607_drains_each_bit() {
        let mut h = Fake::new();
        h.peek = vec![None, None, Some((3, [0; 10])), Some((3, [0; 10]))];
        FUN_1110_1607(&mut h, 2 | 8, 0);
        let peeks: Vec<&String> = h.log.iter().filter(|l| l.starts_with("peekmsg")).collect();
        // the mask-2 range drained (2 peeks) then the mask-8 range (peek false)
        assert_eq!(peeks.len(), 4);
        assert!(peeks[0].contains("lo=0x201 hi=0x201 remove=3"));
        // each pass scans bits 2,4,8,0x10 in order; the pass repeats while
        // any masked range still reports a message
        assert!(peeks[2].contains("lo=0x201 hi=0x201 remove=3"));
        // stop mask non-zero → the documented trace fires
        let mut h = Fake::new();
        FUN_1110_1607(&mut h, 0, 5);
        assert_eq!(h.log[0], "19ba \"stopMask not implemented\" \"FlushEvents\" n=0x5");
    }

    #[test]
    fn screen_map_16c4_and_delta_1744() {
        let mut st = DgroupState::default();
        st.thing_1498 = Far { off: 0x50, seg: 0x1110 };
        let mut h = Fake::new();
        let pt = lp(-0x20);
        h.put(pt, &10u16.to_le_bytes().iter().chain(20u16.to_le_bytes().iter()).copied().collect::<Vec<u8>>());
        FUN_1110_16c4(&mut h, &mut st, pt);
        // thing resolves (0c3f non-zero) → ScreenToClient + 1192 with the far thing
        assert!(h.log.iter().any(|l| l == "screentoclient hwnd=48 pt=7f00:ffe0"));
        assert!(h.log.iter().any(|l| l == "1098_1192 thing=0x11100050 pt=7f00:ffe0"));
        // client delta: the record's thing routes ScreenToClient, which
        // lands {3,4} in the zeroed local
        let mut st = DgroupState::default();
        st.thing_1498 = Far { off: 0x50, seg: 0x1110 };
        let mut h = Fake::new();
        let rec = lp(-0x30);
        h.put(rec, &100u16.to_le_bytes().iter().chain(200u16.to_le_bytes().iter()).copied().collect::<Vec<u8>>());
        h.s2c = Some([3, 0, 4, 0]);
        client_delta_1744(&mut h, &mut st, rec);
        assert_eq!(h.get(rec, 4), 97u16.to_le_bytes().iter().chain(196u16.to_le_bytes().iter()).copied().collect::<Vec<u8>>());
    }

    #[test]
    fn client_mouse_1784_split_and_map() {
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.cursor = Some([0x64, 0x00, 0xc8, 0x00]); // (100, 200)
        let rec = lp(-0x30);
        client_mouse_1784(&mut h, &mut st, rec);
        // rec+2 = pt word 0 (100), rec+0 = pt word 2 (200)
        assert_eq!(h.get(rec, 4), vec![0xc8, 0x00, 0x64, 0x00]);
        assert!(h.log.iter().any(|l| l.starts_with("getcursorpos")));
    }

    #[test]
    fn button_down_1800_mask_bit() {
        let mut st = DgroupState::default();
        st.capturing_8c56 = 0;
        let mut h = Fake::new();
        h.async_keys.insert(0x02, 0x8000); // mask 2 → 1bc3 → 0x180 → bit 0x80 still set
        // (0x180 & 0x80 != 0 → false)
        assert!(!button_down_1800(&mut h, &mut st));
        // shift only → 0x280 → 0x80 still set → also "not down"
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.async_keys.insert(0x10, 0x8000);
        assert!(!button_down_1800(&mut h, &mut st));
        // left button down → mask 1 → 1bc3 &0xff7f clears 0x80 → "down"
        let mut st = DgroupState::default();
        let mut h = Fake::new();
        h.async_keys.insert(0x01, 0x8000);
        assert_eq!(FUN_1110_1c0d(&mut h, &mut st, 1), 0x0000);
        assert!(button_down_1800(&mut h, &mut st));
    }
}

