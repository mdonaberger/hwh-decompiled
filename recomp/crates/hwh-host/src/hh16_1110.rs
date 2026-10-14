//! hwh-host::hh16_1110 — HH16.EXE + UNLOCK.EXE seg-1110: the application
//! shell (WinMain, the main WndProc, the DDE server, the message pump,
//! the idle integrator, the modifier-key masks and the cleanup/quit
//! path) plus the nine engine-facing helper bodies Ghidra never emitted.
//!
//! # Census (46 bodies per binary)
//!
//! Both binaries carry the same 46 bodies; 44 are instruction-identical
//! modulo link layout (verified by a full capstone 16-bit disassembly of
//! both segments with NE-fixup resolution, branch targets normalized
//! through the function map and every DGROUP operand correlated
//! positionally — zero conflicts; WndProc's three `jmp cs:[bx+table]`
//! tables compare entry-by-entry with the uniform −0x48 drift). The two
//! real divergences are [`FUN_1110_041b`] and [`FUN_1110_05be`], which
//! are ported as separate `_hh16` / `_unlock` flavors.
//!
//! | body | HH16 | UNLOCK | decomp (hh16_raw.c / unlock_raw.c) | notes |
//! |---|---|---|---|---|
//! | `FUN_1110_0000` | 0000 | 0000 | 36009-36049 / 35802-35842 | MessageBox helper |
//! | `FUN_1110_00d7` | 00d7 | 00d7 | 36050-36123 / 35843-35916 | show-text |
//! | DDE callback | 013f | 013f | 36124-37441 region / 35917-36258 | `@DDECALLBACK…`, `retf 0x1c` |
//! | `FUN_1110_0265` | 0265 | 0265 | 36235-36319 / 36029-36113 | DDE register |
//! | `FUN_1110_02fe` | 02fe | 02fe | 36320-36353 / 36114-36148 | DDE teardown |
//! | `FUN_1110_0362` | 0362 | 0362 | 36354-36463 / 36149-36258 | display gate |
//! | `FUN_1110_041b` | 041b | 041b | 36464-36558 / 36259-36331 | **divergent** (below) |
//! | FPE handler | 04b1 | 04a1 | — (unemitted; called from 05be +52f-realm installs, re-arms itself) |
//! | `FUN_1110_04e9` | 04e9 | 04d9 | 36559-36619 / 36332-36392 | Mac Window focus |
//! | `FUN_1110_052f` | 052f | 051f | 36620-36658 / 36393-36431 | window-title rewrite |
//! | `FUN_1110_05be` | 05be | 05ae | 36659-36935 / 36432-36677 | WinMain, **divergent** |
//! | `FUN_1110_0774` | 0774 | 072c | 36936-36949 / 36678-36691 | trace stub |
//! | `FUN_1110_0789` | 0789 | 0741 | 36950-37032 / 36692-36774 | CleanUpMemoryManager |
//! | `FUN_1110_07ed` | 07ed | 07a5 | 37033-37049 / 36775-36791 | Quit |
//! | `FUN_1110_0816` | 0816 | 07ce | 37050-37083 / 36792-36825 | palette/about init |
//! | `FUN_1110_088a` | 088a | 0842 | 37084-37110 / 36826-36850 | accelerator check |
//! | `FUN_1110_08e3` | 08e3 | 089b | 37111-37146 / 36851-36886 | message dispatch |
//! | `FUN_1110_0974` | 0974 | 092c | 37147-37357 / 36887-37097 | the pump |
//! | `FUN_1110_0af2` | 0af2 | 0aaa | 37358-37373 / 37098-37113 | quit flag |
//! | `FUN_1110_0b0c` | 0b0c | 0ac4 | 37374-37397 / 37114-37137 | display flush |
//! | display-clear | 0b59 | 0b11 | — (unemitted) | `148b(NULL)` |
//! | `FUN_1110_0b79` | 0b79 | 0b31 | 37398-37423 / 37138-37163 | display command |
//! | `FUN_1110_0be0` | 0be0 | 0b98 | 37424-37440 / 37164-37179 | display flush 2 |
//! | WndProc | 0c19 | 0bd1 | 37442-38379 / 37182-38119 | `@WNDPROC…`, `retf 0xa` |
//! | `FUN_1110_139c` | 139c | 1354 | 38380-38411 / 38120-38151 | palette claim |
//! | `FUN_1110_1400` | 1400 | 13b8 | 38412-38433 / 38152-38173 | SetCapture |
//! | `FUN_1110_143b` | 143b | 13f3 | 38434-38450 / 38174-38190 | ReleaseCapture |
//! | `FUN_1110_145a` | 145a | 1412 | 38451-38467 / 38191-38207 | clear capture flags |
//! | `FUN_1110_1479` | 1479 | 1431 | 38468-38487 / 38208-38227 | event-hook setter |
//! | event pump | 14a8 | 1460 | — (unemitted) | PeekMessage + hook |
//! | capture pump | 1523 | 14db | — (unemitted) | pump while capturing |
//! | peek mouse | 1549 | 1501 | — (unemitted; ← 10b8:1373) | wParam reader |
//! | flush mouse | 15ad | 1565 | — (unemitted; ← 10b8:13c6) | |
//! | flush mouse (remove) | 15da | 1592 | — (unemitted; ← 10b8:13b2) | |
//! | `FUN_1110_1607` | 1607 | 15bf | 38488-38515 / 38228-38255 | FlushEvents mask |
//! | `FUN_1110_16c4` | 16c4 | 167c | 38516-38550 / 38256-38290 | screen→client |
//! | client delta | 1744 | 16fc | — (unemitted; ← 1100:0df2/0dff) | |
//! | client mouse pos | 1784 | 173c | — (unemitted; heavy: 1020/1050/1058/1078/1088) | |
//! | capture byte | 17cb | 1783 | — (unemitted; same callers) | |
//! | capture byte tail | 17e7 | 179f | — (unemitted) | tail-call of above |
//! | button-down? | 1800 | 17b8 | — (unemitted; same callers) | mask bit 0x80 |
//! | `FUN_1110_1850` | 1850 | 1808 | 38551-38565 / 38291-38305 | integrator wrapper |
//! | `FUN_1110_187d` | 187d | 1835 | 38566-38587 / 38306-38326 | idle integrator |
//! | `FUN_1110_18e5` | 18e5 | 189d | 38588-38646 / 38328-38386 | `now` source |
//! | capability mask 0xf | 1938 | 18f0 | — (unemitted; ← 1060:4efe/50b5) | |
//! | mask→record | 1952 | 190a | — (unemitted; ← 1100:076a) | |
//! | `FUN_1110_19ca` | 19ca | 1982 | 38647-38695 / 38387-38435 | key state |
//! | `FUN_1110_1a7d` | 1a7d | 1a35 | 38696-38808 / 38436-38548 | modifier mask |
//! | async mask | 1ba5 | 1b5d | — (unemitted) | `1a7d(1)` |
//! | `FUN_1110_1bc3` | 1bc3 | 1b7b | 38809-38839 / 38549-38579 | mask convert |
//! | `FUN_1110_1c0d` | 1c0d | 1bc5 | 38840-38857 / 38580-38597 | |
//! | get mask (mode 1) | 1c3e | 1bf6 | — (unemitted; ← 1952-body) | |
//! | `FUN_1110_1c5c` | 1c5c | 1c14 | 38858-38873 / 38598-38612 | |
//!
//! Bodies with a decomp citation are ported from the decomp text
//! cross-checked instruction-by-instruction against the capstone dump of
//! `iso_extract/HH16.exe` seg 1110 (entry 35, file 0x62200, len 0x1c7a)
//! and `iso_extract/UNLOCK.EXE` seg 1110 (entry 35, file 0x60400, len
//! 0x1c32). Bodies marked "(unemitted)" have no decomp text — they were
//! recovered from the raw asm and located via the NE fixup/xref sweep
//! (both binaries' fixup tables parsed directly; see the cite lines).
//!
//! # ASM-vs-decomp corrections
//!
//! * The Borland `__stkchk` prologue (`xor ax,ax; lcall 1000:41cb` /
//!   `mov ax,N; lcall 1000:41cb` at every body head) and the never-read
//!   trace-tag pushes (`s_AnimateIdle…+5`, `bp+1`) are the stack-check
//!   prologue (maint.rs decode); Ghidra renders them as
//!   `FUN_1000_41cb(tag, line)` calls. Skipped — no modeled state.
//! * `FUN_1000_156c`/`14b6`/`15dc`/`1598`/`1600`/`1634` are the Borland
//!   RTL `strcpy`/`strcat`/`strlen`(capped 0xffff)/`stricmp`/`strncpy`
//!   (NUL-padded, returns dst)/`strstr` (unlock_raw.c:1632/1494/1711 and
//!   the 1668-1830 bodies); `FUN_1000_3d10` is `atoi`. The port runs
//!   their exact byte semantics over the host far-memory prims
//!   ([`Seg1110Host::mem_read`]/[`Seg1110Host::mem_write`]).
//! * DDEML is imported **by ordinal directly from seg-1110** (fixup
//!   records `tf&3 == 1`): DdeInitialize(2), DdeUninitialize(3),
//!   DdeGetData(16), DdeCreateStringHandle(21), DdeFreeStringHandle(22),
//!   DdeNameService(27). Ordinal-to-name for 16/22 is shape-matched
//!   ((hData, buf, cbMax, cbOff) and (idInst, hsz)→BOOL); the others are
//!   shape-exact documented signatures. The transaction codes in the
//!   callback dispatch are the documented DDEML XTYP_* constants:
//!   0x8002 XTYP_REGISTER, 0x1062 XTYP_CONNECT, 0x4050 XTYP_EXECUTE,
//!   0x80c2 XTYP_CONNECT_CONFIRM.
//! * FUN_1110_041b divergence: HH16 reads the required-byte count from
//!   the configuration file (`10c0:0afc("Min Memory", buf, 0x14)`; the
//!   `0x14` is the format length), falls back to `atoi` of the fetched
//!   buffer when the getter returns 0, and formats the fatal message
//!   through the profile text; UNLOCK hard-codes **2500000** (asm
//!   `mov dword [bp-8], 0x2625a0`, UNLOCK 1110:0x433-0x438) and renders
//!   it with `_WSPRINTF(buf, "%ld", …)` (UNLOCK 1110:0x445-0x456).
//! * FUN_1110_05be divergence: HH16 (a) requests 4 KB of stack-check
//!   frame (UNLOCK 2 KB), (b) issues `SETHANDLECOUNT(0x28)`
//!   (KERNEL!199, HH16 1110:0x621-0x627 — absent in UNLOCK), and (c)
//!   fetches the prefs.ini `Name` entry into the title buffer
//!   (`10c0:0afc("Name"@0x35b5, 0x8a4c, 0x100)`) treating a non-empty
//!   result as a fatal "could not find prefs.ini" error, while UNLOCK
//!   bounded-copies the literal `UnMain` (UNLOCK 1110:0x665-0x678,
//!   `1000:1600(0x8134 ← 0x2e96, 0x100)` + explicit NUL at 0x8233) and
//!   always proceeds.
//! * `FUN_1110_052f`'s extension test compares at `len−4` against
//!   DGROUP 0x355c `".EXE"` (HH16; 0x2e3d in UNLOCK, byte-identical).
//! * WndProc `msg == *(word ds:0x2016)` dispatch arm (decomp
//!   `switchD_1110_0ca0_caseD_4`): the compare word is DGROUP 0x2016
//!   (HH16) / 0x1902 (UNLOCK) — a runtime-initialized config word, so
//!   the port takes it from [`DgroupState::msg_id_2016`].
//!
//! # DGROUP state map (HH16 ↔ UNLOCK offsets, positional correlation)
//!
//! 1498/149a↔0d8c/0d8e (thing far ptr) · 2016↔1902 (dispatch word) ·
//! 3306↔2bee (dialog-mode) · 341c↔2d04 (cmd-show) · 341e↔2d06 (quit) ·
//! 341f↔2d07 · 3420↔2d08 (paint pending) · 3421↔2d09 (modal up) ·
//! 3422↔2d0a (modal hwnd) · 3424↔2d0c (palette claimed) · 3782↔2f94 /
//! 3784↔2f96 / 3786↔2f98 / 378a↔2f9c (integrator dwords) · 377e↔2f90
//! (event-hook far ptr) · 62ce/62d0↔59b6/59b8 (instance far ptr) ·
//! 62da/62dc↔59c2/59c4 (restore pos) · 62ee↔59d6 (idle-limit word) ·
//! 6350↔5a38 (roster far ptr) · 6c60/6c62↔6348/634a (CD path far ptr) ·
//! 8a40↔8128 (DDE instance) · 8a44/8a46↔812c/812e (service HSZ) ·
//! 8a48/8a4a↔8130/8132 ("System" HSZ) · 8a4c↔8134 (0x100 title buffer) ·
//! 8b4c↔8234 (accelerator) · 8b4e↔8236 (command buffer) · 8c4e/8c50↔
//! 8336/8338 (tick dword) · 8c52↔833a (click counter) · 8c54↔833c ·
//! 8c55↔833d · 8c56↔833e (capture latches) · 8834↔7f1c (palette-mode
//! gate) · b5c↔44a (WM_PAINT gate) · key-state cache byte[vk] at
//! 0x73a9+vk ↔ 0x7cc1+vk (256-byte DGROUP table, same table the RTL
//! ctype reader touches at 0x4a73↔0x4285).
//!
//! Unwired infrastructure: nothing outside this module consumes it;
//! zero render delta. Host-facing effects flow through
//! [`Seg1110Host`]; the RTL string/number helpers run over
//! [`Seg1110Host::mem_read`]/[`mem_write`].

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp for cross-reference.

use crate::maint::Far;

/// DGROUP selector for both binaries (the decomp `_1150_` label suffixes).
pub const DGROUP: u16 = 0x1150;

/// Scratch selector for ss:[bp-N] locals; every ported body mirrors its
/// frame with `lp(off)` (`Far { seg: LOCAL_SEG, off }`, wrapping). The
/// fake far-memory of a test host keys on (seg, off), so locals and
/// DGROUP coexist without collision.
pub const LOCAL_SEG: u16 = 0x7f00;

/// ss:[bp+`off`] mirror (16-bit wrap, e.g. `lp(-0x102)`).
pub fn lp(off: i16) -> Far {
    Far { seg: LOCAL_SEG, off: off as u16 }
}

// =====================================================================
// DGROUP state
// =====================================================================

/// Every DGROUP cell the seg-1110 bodies read or write. Field names carry
/// the HH16 offset; the UNLOCK equivalent is in the doc comment (from the
/// positional correlation, module doc).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct DgroupState {
    /// 0x1498/0x149a ↔ 0d8c/0d8e — the far ptr the mouse paths map
    /// through (16c4) and the click recorder passes on (WndProc 0x201 arm).
    pub thing_1498: Far,
    /// 0x2016 ↔ 0x1902 — the runtime dispatch word the unlisted-message
    /// arm compares `wParam`... `lParam` against (WndProc tail).
    pub msg_id_2016: u16,
    /// 0x3306 ↔ 0x2bee — nonzero routes 08e3 through IsDialogMessage.
    pub dialog_mode_3306: u16,
    /// 0x341c ↔ 0x2d04 — nCmdShow latch (05be).
    pub cmd_show_341c: u16,
    /// 0x341e ↔ 0x2d06 — the quit flag (0af2 sets, 0974 polls).
    pub quit_341e: u8,
    /// 0x341f ↔ 0x2d07 — the 1058_01fc latch feeding the idle-clamp skip.
    pub idle_flag_341f: u8,
    /// 0x3420 ↔ 0x2d08 — paint-pending flag (drives 00d7 + reset).
    pub paint_3420: u8,
    /// 0x3421 ↔ 0x2d09 — modal-is-up flag.
    pub modal_up_3421: u8,
    /// 0x3422 ↔ 0x2d0a — the modal dialog hwnd.
    pub modal_hwnd_3422: u16,
    /// 0x3424 ↔ 0x2d0c — palette-claimed latch (139c).
    pub palette_claimed_3424: u8,
    /// 0x3782..0x3785 ↔ 0x2f94 — idle integral (187d).
    pub integral_3782: i32,
    /// 0x3784..0x3785 is the high half of `integral_3782`; kept explicit
    /// because 187d returns the dx:ax pair split from 0x3782/0x3784.
    pub integral_hi_3784: i32,
    /// 0x3786 ↔ 0x2f98 — last `now` (187d).
    pub now_3786: i32,
    /// 0x378a ↔ 0x2f9c — carry accumulator (187d).
    pub carry_378a: i32,
    /// 0x377e ↔ 0x2f90 — the installed event-hook far ptr (1479/14a8).
    pub event_hook_377e: Far,
    /// 0x62ce/0x62d0 ↔ 0x59b6/0x59b8 — instance far ptr (088a/0816/WndProc 7).
    pub instance_62ce: Far,
    /// 0x62da/0x62dc ↔ 0x59c2/0x59c4 — restore position (WndProc case 7/8).
    pub restore_pos_62da: u32,
    /// 0x62ee ↔ 0x59d6 — idle clamp (0974).
    pub idle_limit_62ee: u16,
    /// 0x6350 ↔ 0x5a38 — roster far ptr (0b79).
    pub roster_6350: Far,
    /// 0x6c60/0x6c62 ↔ 0x6348/0x634a — CD path far ptr (05be failure text).
    pub cd_path_6c60: Far,
    /// 0x8a40 ↔ 0x8128 — DDEML instance id (0265/02fe).
    pub dde_inst_8a40: u32,
    /// 0x8a44/0x8a46 ↔ 0x812c/0x812e — the service-name HSZ (lo/hi).
    pub hsz_service_8a44: u32,
    /// 0x8a48/0x8a4a ↔ 0x8130/0x8132 — the "System" HSZ (lo/hi).
    pub hsz_system_8a48: u32,
    /// 0x8a4c ↔ 0x8134 — the 0x100-byte title/caption buffer (0000/052f/05be).
    pub title_8a4c: [u8; 0x100],
    /// 0x8b4c ↔ 0x8234 — accelerator table (05be/088a).
    pub accel_8b4c: u16,
    /// 0x8b4e ↔ 0x8236 — command buffer (DDE `open("…")` target / 05be cmd line).
    pub cmd_8b4e: [u8; 0x50],
    /// 0x8c4e/0x8c50 ↔ 0x8336/0x8338 — tick dword (0974).
    pub tick_8c4e: u32,
    /// 0x8c52 ↔ 0x833a — click counter (WndProc 0x201/0x203, 0x1028 arm).
    pub clicks_8c52: u16,
    /// 0x8c54 ↔ 0x833c — 1400 latch.
    pub cap_a_8c54: u8,
    /// 0x8c55 ↔ 0x833d — 1400/17cb latch.
    pub cap_b_8c55: u8,
    /// 0x8c56 ↔ 0x833e — capture-active latch.
    pub capturing_8c56: u8,
    /// 0x8834 ↔ 0x7f1c — palette-mode gate (18e5).
    pub palette_mode_8834: u16,
    /// 0xb5c ↔ 0x44a — WM_PAINT gate (WndProc case 0xf).
    pub paint_gate_b5c: u16,
    /// The 256-byte async-key cache at DGROUP 0x73a9+vk ↔ 0x7cc1+vk.
    pub key_cache: [u8; 256],
}

impl DgroupState {
    /// `byte ds:[0x73a9 + vk]` (UNLOCK `0x7cc1 + vk`).
    pub fn key_cache_get(&self, vk: u16) -> u8 {
        if vk < 256 {
            self.key_cache[vk as usize]
        } else {
            0
        }
    }
    /// Store into the same cache cell.
    pub fn key_cache_set(&mut self, vk: u16, v: u8) {
        if vk < 256 {
            self.key_cache[vk as usize] = v;
        }
    }
}

/// DGROUP literals used verbatim by the bodies (byte-verified in both
/// binaries; offsets HH16 / UNLOCK from the correlation map).
pub mod dgroup_lit {
    pub const SORRY: (&str, u16, u16) = ("Sorry, ", 0x3425, 0x2d0d);
    pub const CLICK_OK: (&str, u16, u16) = ("  Click OK to return to Windows.", 0x342d, 0x2d15);
    pub const OPEN: (&str, u16, u16) = ("open", 0x344e, 0x2d36);
    pub const QUOTE_OPEN: (&str, u16, u16) = ("(\"", 0x3453, 0x2d3b);
    pub const QUOTE_CLOSE: (&str, u16, u16) = ("\")", 0x3456, 0x2d3e);
    pub const SYSTEM: (&str, u16, u16) = ("System", 0x3459, 0x2d41);
    pub const RESOURCES_USED: (&str, u16, u16) =
        ("system resources have been used up.", 0x3460, 0x2d48);
    pub const ONLY_256: (&str, u16, u16) =
        (" can only run with a 256-color display driver.", 0x3484, 0x2d6c);
    pub const ONLY_256_PLANE: (&str, u16, u16) =
        (" can only run with a 256-color single-color-plane display driver.", 0x34b3, 0x2d9b);
    pub const RUN_WITH: (&str, u16, u16) = (" can only run with ", 0x3500, 0x2de1);
    pub const OR_MORE_BYTES: (&str, u16, u16) = (" or more bytes of available memory.", 0x3514, 0x2df5);
    pub const MIN_MEMORY: (&str, u16, u16) = ("Min Memory", 0x34f5, 0x2dcd);
    pub const QUEUE_FAIL: (&str, u16, u16) = ("Unable to allocate message queue!", 0x3561, 0x2e42);
    pub const WINMAIN: (&str, u16, u16) = ("WinMain", 0x35a0, 0x2e81);
    pub const FPE_FAIL: (&str, u16, u16) = ("Unable to install FPE signal", 0x3583, 0x2e64);
    pub const MENUBAR_ACCEL: (&str, u16, u16) = ("MenuBarAccel", 0x35a8, 0x2e89);
    pub const NAME_KEY: (&str, u16, u16) = ("Name", 0x35b5, 0); // HH16 only
    pub const ERROR_TEXT: (&str, u16, u16) = ("Error", 0x35ba, 0); // HH16 only
    pub const PREFS_MISSING: (&str, u16, u16) = ("this application could not find the \"prefs.ini\" file, or the \"Name\" entry in the \"prefs.ini\" file is", 0x35c0, 0);
    pub const CD_PLEASE: (&str, u16, u16) =
        ("\".  Please make sure that the CD is in the CD-ROM drive.", 0x36ac, 0x2ebd);
    pub const CANT_ACCESS: (&str, u16, u16) = (" is unable to access the file \"", 0x368c, 0x2e9d);
    pub const NEEDS_16BIT: (&str, u16, u16) =
        (" requires 16 bit sound. Your system does not support 16 bit sound.", 0x36e5, 0x2ef6);
    pub const ALLOC_BEFORE: (&str, u16, u16) =
        ("Allocation before CleanUpMemoryManager", 0x3728, 0x2f39);
    pub const ALLOC_AFTER: (&str, u16, u16) =
        ("Allocation after CleanUpMemoryManager", 0x374f, 0x2f60);
    pub const QUITTING: (&str, u16, u16) = ("Quitting", 0x3775, 0x2f86);
    pub const STOP_MASK: (&str, u16, u16) = ("stopMask not implemented", 0x378e, 0x2fa0);
    pub const FLUSH_EVENTS: (&str, u16, u16) = ("FlushEvents", 0x37a7, 0x2fb9);
    pub const MAC_WINDOW: (&str, u16, u16) = ("Mac Window", 0x3c1e, 0x3430);
    pub const EXE_EXT: (&str, u16, u16) = (".EXE", 0x355c, 0x2e3d);
    pub const FPE_TEXT: (&str, u16, u16) = ("Floating point exception.", 0x3538, 0x2e19);
    pub const FPE_TAG: (&str, u16, u16) = ("fpeSignal", 0x3552, 0x2e33);
    pub const UNMAIN: (&str, u16, u16) = ("UnMain", 0, 0x2e96); // UNLOCK only
    pub const PCT_LD: (&str, u16, u16) = ("%ld", 0, 0x2ddd); // UNLOCK only
}

// =====================================================================
// Host seam
// =====================================================================

/// Every host-visible effect of the seg-1110 bodies: one method per
/// exact pushed-argument frame (callee view; asm cite per method). RTL
/// string/number helpers are NOT here — they run over `mem_read`/
/// `mem_write` with their decoded semantics (module doc).
pub trait Seg1110Host {
    // ---- far memory (backing the RTL helpers and local frames) ----
    /// Read `len` bytes at `at` (missing cells read as 0).
    fn mem_read(&mut self, at: Far, len: u16) -> Vec<u8>;
    /// Write `data` at `at`.
    fn mem_write(&mut self, at: Far, data: &[u8]);

    // ---- Borland RTL (seg 1000), decomp-cited in the module doc ----
    /// `FUN_1050_19ba(fmt, arg, n)` — the 3-arg diagnostic trace
    /// (pushes `fmt_seg fmt_off arg_seg arg_off n`; `add sp,0xa`:
    /// asm 04b1:0x04b2-0x04d2, 05be:0x0654-0x0663, 1607:0x1625-0x1633).
    fn trace_19ba(&mut self, fmt: Far, arg: Far, n: u16);
    /// `FUN_1000_4a6b(&frame) -> ax` — Borland try-frame install
    /// (asm 0974:0x0986-0x098b, WndProc:0x0c63-0x0c68; hh16_raw.c:5458).
    fn exc_install_4a6b(&mut self, frame: Far) -> u16;
    /// `FUN_1038_00d0(prev_ax, &frame) -> al` — exception-pending check
    /// (asm 0974:0x0990-0x099b, `add sp,6`).
    fn exc_check_00d0(&mut self, prev: u16, frame: Far) -> bool;
    /// `FUN_1038_0105(&frame)` — frame clear (asm 0974:0x0aaa/0xacd).
    fn exc_clear_0105(&mut self, frame: Far);
    /// `FUN_10a8_10c5(&frame)` — the seg-10a8 idle poll after each frame
    /// clear (asm 0974:0x0ab7/0x0ada).
    fn idle_poll_10c5(&mut self, frame: Far);
    /// `FUN_1000_4b6f(sig, handler far) -> dx:ax` — signal install;
    /// `-1:-1` = failure (asm 05be:0x063a-0x0647; hh16_raw.c:5532).
    fn signal_install_4b6f(&mut self, sig: u16, handler: Far) -> (u16, u16);
    /// `FUN_10c0_0afc(key far, buf far, len) -> ax` — the
    /// configuration-file getter (asm 041b:0x0438-0x0449, 05be:0x067c-0x068f;
    /// hh16_raw.c:26212: forwards to FUN_1050_18ec(…, "configuration")).
    fn config_get_0afc(&mut self, key: Far, buf: Far, len: u16) -> u16;
    /// `FUN_10c0_0ede(buf far, text far)` — the rope pre-render
    /// (asm 00d7:0x00f0-0x0101, `add sp,8`).
    fn prerender_0ede(&mut self, buf: Far, text: Far);
    /// `FUN_1118_00d6(dst far, src far, q dword, n word) -> ax` — the
    /// seg-1118 rope render + OpenFile probe (asm 00d7:0x0104-0x011a,
    /// `add sp,0xe`).
    fn rope_render_00d6(&mut self, dst: Far, src: Far, q: u32, n: u16) -> u16;
    /// `FUN_1080_00c0(text far, n word) -> ax` — the seg-1080 text show
    /// (asm 00d7:0x011d-0x0135, `add sp,8`).
    fn shell_text_00c0(&mut self, text: Far, n: u16);

    // ---- USER imports (module!ordinal from the NE fixups) ----
    /// USER!1 MessageBox(hwnd, text far, caption far, style) (asm 0000:0x00bd-0x00d0).
    fn message_box_1(&mut self, hwnd: u16, text: Far, caption: Far, style: u16) -> i16;
    /// USER!66 GetDC(hwnd) (asm 0362:0x0375-0x037c).
    fn get_dc_66(&mut self, hwnd: u16) -> u16;
    /// USER!68 ReleaseDC(hwnd, hdc) (asm 0362:0x03b9-0x03c1).
    fn release_dc_68(&mut self, hwnd: u16, hdc: u16) -> u16;
    /// USER!50 FindWindow(class far, title far) (asm 04e9:0x04fc-0x050a).
    fn find_window_50(&mut self, class: Far, title: Far) -> u16;
    /// USER!42 ShowWindow(hwnd, cmd) (asm 04e9:0x0510-0x0518).
    fn show_window_42(&mut self, hwnd: u16, cmd: u16);
    /// USER!45 BringWindowToTop(hwnd) (asm 04e9:0x0518-0x051e).
    fn bring_window_to_top_45(&mut self, hwnd: u16);
    /// USER!59 SetActiveWindow(hwnd) (asm 04e9:0x051e-0x0524).
    fn set_active_window_59(&mut self, hwnd: u16);
    /// USER!266 LoadAccelerators(inst, name far) (asm 05be:0x0666-0x0670).
    fn load_accelerators_266(&mut self, inst: u16, name: Far) -> u16;
    /// USER!178 TranslateAccelerator — 4-word frame as pushed:
    /// `(msg far, haccel, hwnd)` (asm 088a:0x08c1-0x08d1).
    fn translate_accelerator_178(&mut self, msg: Far, accel: u16, hwnd: u16) -> u16;
    /// USER!90 IsDialogMessage(dlg, msg far) (asm 08e3:0x0956-0x0961).
    fn is_dialog_message_90(&mut self, dlg: u16, msg: Far) -> bool;
    /// USER!113 TranslateMessage(msg far) (asm 08e3:0x0964-0x096c).
    fn translate_message_113(&mut self, msg: Far);
    /// USER!114 DispatchMessage(msg far) (asm 08e3:0x096d-0x0974).
    fn dispatch_message_114(&mut self, msg: Far);
    /// USER!109 PeekMessage(msg far, hwnd, lo, hi, remove) -> ax
    /// (asm 0974:0x0a58-0x0a71, 14a8:0x14ba-0x14cc, 1549/15ad/15da twins,
    /// 1607:0x163c-0x1654…).
    fn peek_message_109(&mut self, msg: Far, hwnd: u16, lo: u16, hi: u16, remove: u16) -> bool;
    /// USER!6 PostQuitMessage(n) (asm WndProc 0x0fcc-0x0fd0).
    fn post_quit_message_6(&mut self, n: i16);
    /// USER!18 SetCapture(hwnd) (asm 1400:0x141f-0x142c).
    fn set_capture_18(&mut self, hwnd: u16);
    /// USER!19 ReleaseCapture() (asm 143b:0x144b-0x1458).
    fn release_capture_19(&mut self);
    /// USER!111 DefWindowProc(hwnd, msg, wparam, lparam dword) -> dx:ax
    /// (asm WndProc 0x0d92-0x0da4 / 0x0f3c-0x0f51 / 0x132f+).
    fn def_window_proc_111(&mut self, hwnd: u16, msg: u16, wparam: u16, lparam: u32) -> u32;
    /// USER!46 GetParent(hwnd) (asm WndProc 0x0dfd-0x0e08).
    fn get_parent_46(&mut self, hwnd: u16) -> u16;
    /// USER!232 SetWindowPos(hwnd, after, x, y, cx, cy, flags)
    /// (asm WndProc 0x0db3-0x0de6).
    fn set_window_pos_232(
        &mut self,
        hwnd: u16,
        after: u16,
        x: i16,
        y: i16,
        cx: i16,
        cy: i16,
        flags: u16,
    );
    /// USER!133 GetMenu(hwnd) (asm WndProc 0x0d3f-0x0d51).
    fn get_menu_133(&mut self, hwnd: u16) -> u16;
    /// USER!179 SetFocus(hwnd) (asm WndProc 0x0f44-0x0f58).
    fn set_focus_179(&mut self, hwnd: u16) -> u16;
    /// USER!107 SendMessage(hwnd, msg, wparam, lparam dword) -> dx:ax
    /// (asm WndProc 0x0e3b-0x0e51 etc.).
    fn send_message_107(&mut self, hwnd: u16, msg: u16, wparam: u16, lparam: u32) -> u32;
    /// USER!39 BeginPaint(hwnd, ps far) (asm WndProc 0x0ec7-0x0ed8).
    fn begin_paint_39(&mut self, hwnd: u16, ps: Far) -> u16;
    /// USER!40 EndPaint(hwnd, ps far) (asm WndProc 0x0f1e-0x0f2b).
    fn end_paint_40(&mut self, hwnd: u16, ps: Far);
    /// USER!119 GetMessageTime() -> dword? (asm WndProc 0x1096-0x10ac;
    /// the dx merge at 0x10a8 matches the dword read).
    fn get_message_time_119(&mut self) -> u32;
    /// USER!120 GetMessagePos() -> dx:ax (asm WndProc 0x0fe7-0x0ff9).
    fn get_message_pos_120(&mut self) -> u32;
    /// USER!22 SetWindowPos sibling used by the WM_0x24 arm? — no: this
    /// is the WM_ACTIVATE `SETWINDOWPOS` shape (hwnd, after, 0,0,0,0,
    /// 0x13) at asm 0x0dc6-0x0de6. Kept as [`set_window_pos_232`]; this
    /// slot is USER!17 `GetCursorPos(point far)` (asm 1784:0x179f-0x17a4;
    /// fills the POINT, returns dx:ax ignored).
    fn get_cursor_pos_17(&mut self, point: Far);
    /// USER!17 GetCapture() -> hwnd (asm 17cb:0x17dc-0x17e0 caller shape
    /// is the direct `lcall`; returns ax).
    fn get_capture_17(&mut self) -> u16;
    /// USER!29 ScreenToClient(hwnd, point far) (asm 16c4:0x1708-0x1713).
    fn screen_to_client_29(&mut self, hwnd: u16, point: Far);
    /// USER!249 GetAsyncKeyState(vk) (asm 19ca:0x19e1-0x19e7).
    fn get_async_key_state_249(&mut self, vk: u16) -> u16;
    /// USER!186 SwapMouseButton(flag) (asm 19ca:0x19f9-0x1a0b).
    fn swap_mouse_button_186(&mut self, flag: u16) -> bool;
    /// USER!106 GetKeyState(vk) (asm 19ca:0x1a33-0x1a39).
    fn get_key_state_106(&mut self, vk: u16) -> u16;
    /// USER!222 GetKeyboardState(buf far) (asm 1a7d:0x1b30-0x1b3b).
    fn get_keyboard_state_222(&mut self, buf: Far);

    // ---- KERNEL imports ----
    /// KERNEL!169 GetFreeSpace(n) -> dx:ax (asm 041b:0x046c-0x0473).
    fn get_free_space_169(&mut self, n: u16) -> u32;
    /// KERNEL!137 FatalAppExit(action, text far) (asm 05be:0x0606-0x060c,
    /// 07ed:0x0807-0x080d).
    fn fatal_app_exit_137(&mut self, action: u16, text: Far);
    /// KERNEL!199 SetHandleCount(n) (asm 05be HH16-only 0x0621-0x0627).
    fn set_handle_count_199(&mut self, n: u16) -> u16;
    /// KERNEL!49 GetModuleFilename(inst, buf far, len) (asm 052f:0x0541-0x0553).
    fn get_module_filename_49(&mut self, inst: u16, buf: Far, len: u16) -> u16;

    // ---- GDI imports ----
    /// GDI!80 GetDeviceCaps(hdc, idx) (asm 0362:0x03a3-0x03b6).
    fn get_device_caps_80(&mut self, hdc: u16, idx: u16) -> u16;
    /// GDI!374 GetSystemPaletteUse(hdc) (asm 139c:0x13b9-0x13c6).
    fn get_system_palette_use_374(&mut self, hdc: u16) -> u16;
    /// GDI!373 SetSystemPaletteUse(hdc, use_) (asm 139c:0x13c9-0x13f5).
    fn set_system_palette_use_373(&mut self, hdc: u16, use_: u16) -> u16;

    // ---- DDEML imports (by ordinal, direct from seg-1110) ----
    /// DDEML!2 DdeInitialize(res dword, afcmd dword, callback far,
    /// pidinst far) -> ax (asm 0265:0x0288-0x029e).
    fn dde_initialize_2(
        &mut self,
        res: u32,
        afcmd: u32,
        callback: Far,
        pid_inst: Far,
    ) -> u16;
    /// DDEML!3 DdeUninitialize(idinst dword) (asm 02fe:0x034b-0x0355).
    fn dde_uninitialize_3(&mut self, id_inst: u32);
    /// DDEML!16 DdeGetData(hdata dword, dst far, cbmax dword, cboff dword)
    /// (asm DdeCallback 0x01b6-0x01cc; name is shape-matched).
    fn dde_get_data_16(&mut self, hdata: u32, dst: Far, cbmax: u32, cboff: u32);
    /// DDEML!21 DdeCreateStringHandle(idinst dword, psz far, codepage word)
    /// -> dx:ax (asm 0265:0x02ae-0x02d8).
    fn dde_create_string_handle_21(&mut self, id_inst: u32, psz: Far, codepage: u16) -> u32;
    /// DDEML!22 DdeFreeStringHandle(idinst dword, hsz dword) -> ax
    /// (asm 02fe:0x0317-0x0343; name is shape-matched).
    fn dde_free_string_handle_22(&mut self, id_inst: u32, hsz: u32) -> u16;
    /// DDEML!27 DdeNameService(idinst dword, hsz1 dword, hsz2 dword, afcmd)
    /// (asm 0265:0x02e0-0x02f7, afcmd=1 = DNS_REGISTER).
    fn dde_name_service_27(&mut self, id_inst: u32, hsz1: u32, hsz2: u32, afcmd: u32);

    // ---- engine callees (other HH16/UNLOCK segments; unwired) ----
    /// `FUN_1128_0f01(p far) -> ax` — instance/active-window query
    /// (asm 088a:0x08ab-0x08bb, WndProc 0x0da4-0x0db3 ×2).
    fn query_1128_0f01(&mut self, p: Far) -> u16;
    /// `FUN_1088_148b(arg dword)` — display flush/set (asm 0b59:0x0b6a,
    /// 0816:0x0861-0x086e, 0b0c/0b79 tails, WndProc 0x0e1d…).
    fn display_1088_148b(&mut self, arg: u32);
    /// `FUN_1088_155a(handle dword)` — display delete (asm 0b0c:0x0b36-0x0b41).
    fn display_delete_155a(&mut self, handle: u32);
    /// `FUN_1088_159b(handle dword, cmd far)` — display command
    /// (asm 0b79:0x0ba3-0x0bb8; cmd = rec+4 far).
    fn display_cmd_159b(&mut self, handle: u32, cmd: Far);
    /// `FUN_1090_003a(p far)` — resource release (asm 0be0 tail).
    fn release_1090_003a(&mut self, p: Far);
    /// `FUN_1128_0f40(arg word) -> dx:ax` — display acquire
    /// (asm 0b0c:0x0b1e-0x0b29, 0b79:0x0b8b-0x0b99, WndProc 0x0f86-0x0f8e).
    fn acquire_1128_0f40(&mut self, arg: u16) -> u32;
    /// `FUN_1128_0fdb(arg word) -> dx:ax` (asm WndProc 0x0f90-0x0f9c).
    fn query_1128_0fdb(&mut self, arg: u16) -> u32;
    /// `FUN_1018_177a()` — the seg-1018 cleanup step (asm 0789:0x07b9).
    fn cleanup_1018_177a(&mut self);
    /// `FUN_10e0_0db1(arg dword)` (asm 0789:0x07a4-0x07ac).
    fn call_10e0_0db1(&mut self, arg: u32);
    /// `FUN_10e0_0938()` (asm 0789:0x07af).
    fn call_10e0_0938(&mut self);
    /// `FUN_10a0_1ce1()` (asm 0789:0x07b4).
    fn call_10a0_1ce1(&mut self);
    /// `FUN_1120_012f()` — CleanUpMemoryManager body (asm 0789:0x07d7).
    fn cleanup_1120_012f(&mut self);
    /// `FUN_10a0_1bd2(id word) -> dx:ax` (asm 0816:0x0828-0x0833).
    fn res_10a0_1bd2(&mut self, id: u16) -> u32;
    /// `FUN_1120_103c(n dword, buf far, hi word, lo word)` — the fill
    /// (asm 0816:0x0847-0x085e, `add sp,0xc`).
    fn fill_1120_103c(&mut self, n: u32, buf: Far, hi: u16, lo: u16);
    /// `FUN_1058_0056(buf far, a word, b word)` (asm 0816:0x0871-0x0880).
    fn draw_1058_0056(&mut self, buf: Far, a: u16, b: u16);
    /// `FUN_1128_09da(a word, b word, c word)` — DDE event open
    /// (asm WndProc 0x0d5f-0x0d6e).
    fn event_1128_09da(&mut self, a: u16, b: u16, c: u16);
    /// `FUN_1128_0eb2(a word, b word)` — DDE event close
    /// (asm WndProc 0x0fc0-0x0fcb).
    fn event_1128_0eb2(&mut self, a: u16, b: u16);
    /// `FUN_1128_07be(a word, b word, c word)` (asm 05be:0x0745-0x0757).
    fn call_1128_07be(&mut self, a: u16, b: u16, c: u16);
    /// `FUN_10c0_0f32() -> ax` (asm 05be:0x0759-0x0763).
    fn call_10c0_0f32(&mut self) -> u16;
    /// `FUN_10a8_0080(h word)` (asm 05be:0x0673-0x0679).
    fn call_10a8_0080(&mut self, h: u16);
    /// `FUN_10a8_014e(h word, name far)` (asm 05be:0x06dd-0x06e7).
    fn call_10a8_014e(&mut self, h: u16, name: Far);
    /// `FUN_10a8_0885(cmd dword)` (asm WndProc 0x0118-0x01234 sites).
    fn call_10a8_0885(&mut self, cmd: u32);
    /// `FUN_10a8_0855(menu word)` (asm WndProc 0x0d46-0x0d51).
    fn call_10a8_0855(&mut self, menu: u16);
    /// `FUN_10a0_14ec() -> ax` (asm 05be:0x06f3-0x06f8; -1 = CD missing).
    fn load_10a0_14ec(&mut self) -> u16;
    /// `FUN_10e0_08ae() -> ax` (asm 05be:0x071f-0x0724; 0 = no 16-bit sound).
    fn sound_10e0_08ae(&mut self) -> u16;
    /// `FUN_1120_0000() -> al` (asm 05be:0x06ea-0x06f1).
    fn init_1120_0000(&mut self) -> bool;
    /// `FUN_1028_00b9(msg far) -> al` (asm 08e3:0x0928-0x092f).
    fn check_1028_00b9(&mut self, msg: Far) -> bool;
    /// `FUN_1130_0832(lparam word, wparam word, msg word, hwnd dword) -> al`
    /// — the engine-api forward filter (asm WndProc 0x0c3f-0x0c52).
    fn forward_1130_0832(&mut self, lparam: u16, wparam: u16, msg: u16, hwnd: u32) -> bool;
    /// `FUN_1058_01fc() -> al` (asm 0974:0x0a7a-0x0a86).
    fn tick_1058_01fc(&mut self) -> u8;
    /// `FUN_1058_00aa(a word, b word)` (asm WndProc 0x101c-0x1034).
    fn call_1058_00aa(&mut self, a: u16, b: u16);
    /// `FUN_1058_00e8(dword, dword, dword, word, word)` — click record
    /// (asm WndProc 0x10e2-0x10f2; five-arg frame, `add sp,0x12`? the
    /// site cleans `0x10` — see the port body).
    fn record_1058_00e8(&mut self, a: u32, b: u32, c: u32, d: u16, e: u16);
    /// `FUN_1058_0134(a word, b word, c word, d word)` (asm WndProc 0x1188-0x11a4).
    fn size_1058_0134(&mut self, a: u16, b: u16, c: u16, d: u32);
    /// `FUN_1058_016e(rect far)` (asm WndProc 0x0f0d-0x0f19).
    fn rect_1058_016e(&mut self, r: Far);
    /// `FUN_1058_01a0(a word, b word)` (asm WndProc 0x0df0-0x0df9 ×2, 0x1088…).
    fn call_1058_01a0(&mut self, a: u16, b: u16);
    /// `FUN_1058_01d0(a word, b word)` (asm WndProc 0x0fa1-0x0fac).
    fn call_1058_01d0(&mut self, a: u16, b: u16);
    /// `FUN_1058_025b()` (asm WndProc 0x0e63-0x0e6b).
    fn call_1058_025b(&mut self);
    /// `FUN_1058_0283()` (asm WndProc 0x0ea5-0x0ead).
    fn call_1058_0283(&mut self);
    /// `FUN_1098_0f54(a dword)` (asm WndProc 0x0eb8-0x0ec6, 0x0e88-0x0e93).
    fn sheet_1098_0f54(&mut self, a: u32);
    /// `FUN_1098_05cf(a word, b word)` (asm WndProc 0x0ec6-0x0ecd, 0x0e9d-0x0ea4).
    fn sheet_1098_05cf(&mut self, a: u16, b: u16);
    /// `FUN_1098_0c3f(p word) -> ax` (asm 16c4:0x16f2-0x16ff).
    fn thing_1098_0c3f(&mut self, p: u16) -> u16;
    /// `FUN_1098_1192(p word, p word, pt far)` (asm 16c4:0x1726-0x1734).
    fn map_1098_1192(&mut self, a: u16, b: u16, pt: Far);
    /// `FUN_10e0_09be(arg word) -> ax` (asm WndProc 0x131c-0x1327).
    fn call_10e0_09be(&mut self, arg: u16) -> u16;
    /// `FUN_10e0_0e8c() -> dx:ax` (asm WndProc 0x03bb arm 0x0f66-0x0f76).
    fn call_10e0_0e8c(&mut self) -> u32;
    /// `FUN_10e0_1157() -> dx:ax` (asm WndProc 0x03bc arm).
    fn call_10e0_1157(&mut self) -> u32;
    /// `FUN_10e0_0f9b(a word, b word, c word) -> dx:ax` (asm WndProc 0x03bd arm).
    fn call_10e0_0f9b(&mut self, a: u16, b: u16, c: u16) -> u32;
    /// `FUN_10e0_27fc(a dword, b dword) -> dx:ax` (asm 18e5:0x18fe-0x1909).
    fn call_10e0_27fc(&mut self, a: u32, b: u32) -> u32;
    /// `FUN_1050_19ba` unary variant used by nothing else — kept for the
    /// 1607 stop-mask trace which shares [`trace_19ba`]. (No separate
    /// method; see [`Seg1110Host::trace_19ba`].)
    fn nop(&mut self) {}
}

/// NUL-terminated C-string read over the host memory.
pub fn cstr(h: &mut dyn Seg1110Host, at: Far) -> Vec<u8> {
    let mut out = Vec::new();
    let mut i = 0u16;
    loop {
        let b = h.mem_read(at.disp(i), 1);
        let b = *b.first().unwrap_or(&0);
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

/// `FUN_1000_156c` strcpy (unlock_raw.c:1632-1651): copies through NUL.
pub fn strcpy_156c(h: &mut dyn Seg1110Host, dst: Far, src: Far) {
    let s = cstr(h, src);
    h.mem_write(dst, &s);
}

/// `FUN_1000_14b6` strcat (unlock_raw.c:1494).
pub fn strcat_14b6(h: &mut dyn Seg1110Host, dst: Far, src: Far) {
    let mut d = cstr(h, dst);
    let s = cstr(h, src);
    d.extend_from_slice(&s);
    h.mem_write(dst, &d);
}

/// `FUN_1000_15dc` strlen, capped at 0xffff (unlock_raw.c:1711).
pub fn strlen_15dc(h: &mut dyn Seg1110Host, s: Far) -> u16 {
    cstr(h, s).len().min(0xffff) as u16
}

/// `FUN_1000_1598` stricmp (hh16_raw.c:1668-1740): case-fold A-Z only,
/// compare until difference or NUL; returns `a - b` (unsigned byte math).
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

/// `FUN_1000_1600` strncpy (hh16_raw.c:1741-1783): copies min(n, len(src))
/// bytes then NUL-pads to n; returns dst.
pub fn strncpy_1600(h: &mut dyn Seg1110Host, dst: Far, src: Far, n: u16) -> Far {
    let s = cstr(h, src);
    let mut out = Vec::with_capacity(n as usize);
    for i in 0..n {
        out.push(if (i as usize) < s.len() { s[i as usize] } else { 0 });
    }
    h.mem_write(dst, &out);
    dst
}

/// `FUN_1000_1634` strstr (hh16_raw.c:1784+): returns the far pointer of
/// the first occurrence, or NULL (dx:ax = 0).
pub fn strstr_1634(h: &mut dyn Seg1110Host, hay: Far, needle: &[u8]) -> Option<Far> {
    if needle.is_empty() {
        return None;
    }
    let hay_v = cstr(h, hay);
    if hay_v.is_empty() {
        return None;
    }
    for i in 0..=(hay_v.len().saturating_sub(needle.len())) {
        if &hay_v[i..i + needle.len()] == needle {
            return Some(hay.disp(i as u16));
        }
    }
    None
}

/// `FUN_1000_3d10` atoi (hh16_raw.c:4583-4640): skip isspace, optional
/// +/-, decimal digits with 16-bit overflow watch, negate on '-'.
/// Returns dx:ax as the callee leaves it (dx = the sign-consistent high
/// word; for the overflowed/normal cases the binary keeps dx from the
/// last cdq — modeled as sign-extension of the 16-bit result).
pub fn atoi_3d10(h: &mut dyn Seg1110Host, s: Far) -> u32 {
    let v = cstr(h, s);
    let mut i = 0usize;
    // isspace via the RTL table is host data; the RTL reads [ch + 0x4a73]
    // (HH16 DGROUP) — the port treats space/tab/NL/CR as the standard set
    // (the table bytes are the Borland ctype block; only ' '-class chars
    // precede digits in practice). Documented simplification of the
    // table *location*, not of the control flow.
    while i < v.len() && matches!(v[i], b' ' | b'\t' | b'\n' | b'\r' | 0x0b | 0x0c) {
        i += 1;
    }
    let mut neg = false;
    if i < v.len() && (v[i] == b'+' || v[i] == b'-') {
        neg = v[i] == b'-';
        i += 1;
    }
    let mut acc: u32 = 0;
    let mut overflowed = false;
    while i < v.len() && v[i].is_ascii_digit() {
        let (a, o1) = acc.overflowing_mul(10);
        let (a2, o2) = a.overflowing_add((v[i] - b'0') as u32);
        if o1 || o2 || a2 > 0xffff {
            overflowed = true;
        }
        acc = a2;
        i += 1;
    }
    let _ = overflowed;
    let half = if neg {
        (-(acc as i16)) as u16
    } else {
        acc as u16
    };
    let sign = if neg { -1i32 } else { (half as i16) as i32 };
    ((sign >> 8) as u32 & 0xffff00) | half as u32
}

// =====================================================================
// Bodies — application shell
// =====================================================================

/// `FUN_1110_0000` — the fatal-inform box (hh16_raw.c:36009-36049; asm
/// 1110:0x0000-0x00d7 in BOTH binaries). Builds `Sorry, ` + the up-to-5
/// far-string args + `  Click OK to return to Windows.` into an
/// ss:local, then `MessageBox(NULL, buf, ds:title_8a4c, 0)`
/// (asm 0x0012-0x00d0; the arg probe loop `cmp dword [bp+6+4i],0` runs
/// for i in 0..5 — a variadic call site passes fewer; only non-NULL
/// slots are concatenated, the buffer is a caller-invisible local).
pub fn FUN_1110_0000(h: &mut dyn Seg1110Host, st: &DgroupState, args: &[Far]) {
    let buf = lp(-0x102);
    strcpy_14b6_init(h, dgroup_lit::SORRY, buf);
    for (i, a) in args.iter().take(5).enumerate() {
        // cmp dword [bp+6+4*i], 0 → strcat only non-NULL slots (asm 0x0024-0x00ab).
        if !args.is_empty() && *a != Far::NULL && i < args.len() {
            let nonnull = h.mem_read(*a, 1).first().copied().unwrap_or(0) != 0
                || a.off != 0
                || a.seg != 0;
            if nonnull || *a != Far::NULL {
                strcat_14b6(h, buf, *a);
            }
        }
    }
    strcat_lit(h, buf, dgroup_lit::CLICK_OK);
    let caption = Far { off: 0x8a4c, seg: DGROUP };
    h.message_box_1(0, buf, caption, 0);
    let _ = st;
}

fn strcpy_14b6_init(h: &mut dyn Seg1110Host, lit: (&str, u16, u16), buf: Far) {
    let (s, _, _) = lit;
    h.mem_write(buf, s.as_bytes());
    let _ = h;
}

fn strcat_lit(h: &mut dyn Seg1110Host, buf: Far, lit: (&str, u16, u16)) {
    let (s, _, _) = lit;
    strcat_14b6(h, buf, Far { off: 0, seg: 0 });
    // the literal bytes go through the same strcat shape: write the lit
    // to a scratch cell then strcat (the binary pushes ds:off).
    let scratch = Far { seg: LOCAL_SEG, off: 0x7f00u16.wrapping_sub(0x300) };
    h.mem_write(scratch, s.as_bytes());
    strcat_14b6(h, buf, scratch);
}

/// `FUN_1110_00d7` — the paint/show-text pump step (hh16_raw.c:36050-
/// 36123; asm 1110:0x00d7-0x013f in BOTH binaries). With a non-NULL
/// `text` far arg: pre-render (`10c0:0ede`), rope-render into a second
/// local (`1118:00d6(dst ← src, 0, 1)`), then `1080:00c0(dst, 1)`;
/// with NULL: `1080:00c0(NULL, 0)` (asm 0x00e9-0x0135, the `jmp 0x130`
/// join).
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

/// The DDE callback (`@DDECALLBACK$QUIUINX7HCONV…`, hh16_raw.c:36124+;
/// asm 1110:0x013f-0x0265 in BOTH binaries, `retf 0x1c`).
///
/// * XTYP_REGISTER (0x8002) / XTYP_CONNECT_CONFIRM (0x80c2) → 0.
/// * XTYP_CONNECT (0x1062): 1 iff `hsz1 == st.hsz_service_8a44` and
///   `hsz2 == st.hsz_system_8a48` (asm 0x017f-0x01b3).
/// * XTYP_EXECUTE (0x4050): `DdeGetData(hdata, ss:buf, 0x50, 0)`;
///   `strstr(buf,"open")` (asm 0x01cd-0x01dd); `strstr(buf,"(\"")` /
///   `strstr(buf,"\")")` (asm 0x01e1-0x020c); either NULL → 0; NUL at
///   the closing quote, skip 2, `strcpy(ds:0x8b4e, p)` (asm
///   0x022a-0x0244) — the DDE `open("…")` text lands in the command
///   buffer; returns 0.
///
/// Frame (asm): [bp+6] fmt word, [bp+8] hconv dword, [bp+0xe] hdata
/// dword, [bp+0x12] hsz1 dword, [bp+0x16] hsz2 dword, [bp+0x20] wType
/// word; two unread words ([bp+0x1a], [bp+0x1e]).
pub fn dde_callback_013f(
    h: &mut dyn Seg1110Host,
    st: &mut DgroupState,
    w_type: u16,
    fmt: u16,
    _hconv: u32,
    hdata: u32,
    hsz1: u32,
    hsz2: u32,
) -> u16 {
    let _ = fmt;
    let buf = lp(-0x5a);
    match w_type {
        0x8002 | 0x80c2 => 0,
        0x1062 => {
            // cmp [0x8a46],[bp+0x14]; [0x8a44],[bp+0x12]; [bp+0x18] vs 0x8a4a; [bp+0x16] vs 0x8a48
            if hsz1 == st.hsz_service_8a44 && hsz2 == st.hsz_system_8a48 {
                1
            } else {
                0
            }
        }
        0x4050 => {
            h.dde_get_data_16(hdata, buf, 0x50, 0);
            let open_at = strstr_1634(h, buf, dgroup_lit::OPEN.0.as_bytes());
            let _ = open_at;
            if open_at.is_none() {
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
            h.mem_write(p_close, &[0]); // mov byte es:[bx],0 (asm 0x022a)
            let src = p_open.disp(2); // add word [bp-6],2 (asm 0x0231)
            strcpy_156c(
                h,
                Far { off: 0x8b4e, seg: DGROUP },
                src,
            );
            0
        }
        _ => 0,
    }
}

/// `FUN_1110_0265` — DDE register (hh16_raw.c:36235-36319; asm
/// 1110:0x0265-0x02fe in BOTH binaries). Zeroes the instance dword,
/// `DdeInitialize(0, 0x20, cs:0x013f, &0x8a40)`; nonzero → return. Then
/// `DdeCreateStringHandle(inst, name_arg, 1004)` → hsz_service,
/// `DdeCreateStringHandle(inst, "System", 1004)` → hsz_system, and
/// `DdeNameService(inst, hsz_service, NULL, 1=DNS_REGISTER)`.
pub fn FUN_1110_0265(h: &mut dyn Seg1110Host, st: &mut DgroupState, name: Far) {
    st.dde_inst_8a40 = 0;
    let inst_cell = Far { off: 0x8a40, seg: DGROUP };
    if h.dde_initialize_2(0, 0x20, Far { off: 0x013f, seg: 0x1110 }, inst_cell) != 0 {
        return;
    }
    st.dde_inst_8a40 = {
        let b = h.mem_read(inst_cell, 4);
        u32::from_le_bytes([b[0], b[1], b[2], b[3]])
    };
    let inst = st.dde_inst_8a40;
    st.hsz_service_8a44 = h.dde_create_string_handle_21(inst, name, 0x3ec);
    st.hsz_system_8a48 =
        h.dde_create_string_handle_21(inst, Far { off: dgroup_lit::SYSTEM.1, seg: DGROUP }, 0x3ec);
    h.dde_name_service_27(inst, st.hsz_service_8a44, 0, 1);
}

/// `FUN_1110_02fe` — DDE teardown (hh16_raw.c:36320-36353; asm
/// 1110:0x02fe-0x0362 in BOTH binaries). If the service HSZ exists:
/// free it (0 → return); free the "System" HSZ (0 → return); then
/// `DdeUninitialize(inst)` and zero the instance (asm 0x030f-0x0355).
pub fn FUN_1110_02fe(h: &mut dyn Seg1110Host, st: &mut DgroupState) {
    let inst = st.dde_inst_8a40;
    if st.hsz_service_8a44 != 0 && h.dde_free_string_handle_22(inst, st.hsz_service_8a44) == 0 {
        return;
    }
    if st.hsz_system_8a48 != 0 {
        if h.dde_free_string_handle_22(inst, st.hsz_system_8a48) == 0 {
            return;
        }
    } else if st.hsz_service_8a44 == 0 {
        // asm: when the service HSZ is NULL the first free is skipped and
        // the System free still runs; when both are NULL both frees are
        // skipped and the code falls to 0x0331 with the checks inverted —
        // the `je 0x331` at 0x0315/0x0345 jump OVER the early return.
    }
    if st.hsz_service_8a44 != 0 && h.dde_free_string_handle_22(inst, st.hsz_service_8a44) == 0 {
        return;
    }
    h.dde_uninitialize_3(inst);
    st.dde_inst_8a40 = 0;
}

/// `FUN_1110_0362` — the display gate (hh16_raw.c:36354-36463; asm
/// 1110:0x0362-0x041b in BOTH binaries). `GetDC(NULL)`; NULL →
/// "system resources have been used up." + return 0. `GetDeviceCaps(
/// hdc, 12=BITSPIXEL)` must be 8 ("…256-color display driver.") and
/// `GetDeviceCaps(hdc, 14=PLANES)` must be 1 ("…single-color-plane…").
/// `ReleaseDC(NULL, hdc)`; returns al = 1/0.
pub fn FUN_1110_0362(h: &mut dyn Seg1110Host, st: &DgroupState) -> bool {
    let hdc = h.get_dc_66(0);
    let caption = Far { off: 0x8a4c, seg: DGROUP };
    if hdc == 0 {
        msg2(
            h,
            st,
            &[lit_far(dgroup_lit::RESOURCES_USED)],
        );
        return false;
    }
    let bits = h.get_device_caps_80(hdc, 0xc);
    let planes = h.get_device_caps_80(hdc, 0xe);
    h.release_dc_68(0, hdc);
    if bits != 8 {
        msg2(h, st, &[lit_far(dgroup_lit::ONLY_256)]);
        return false;
    }
    if planes != 1 {
        msg2(h, st, &[lit_far(dgroup_lit::ONLY_256_PLANE)]);
        return false;
    }
    true
}

fn lit_far(l: (&str, u16, u16)) -> Far {
    Far { off: l.1, seg: DGROUP }
}

/// The `FUN_1110_0000(text…)` call shape used by the gates: caption slot
/// = ds:0x8a4c, one text far arg, then a style/zero tail (asm call sites
/// push 2-4 far words + `add sp,0x14` variants; only the non-NULL
/// far-string slots are concatenated).
fn msg2(h: &mut dyn Seg1110Host, st: &DgroupState, args: &[Far]) {
    FUN_1110_0000(h, st, args);
}

/// `FUN_1110_041b` — the memory gate, **HH16 flavor** (hh16_raw.c:
/// 36464-36558; asm 1110:0x041b-0x04b1). Fetches `config_get_0afc("Min
/// Memory", buf, 0x14)`; when the getter returns 0, `atoi(buf)` supplies
/// the required dword (asm 0x044c-0x0462). If required != 0 and
/// `GetFreeSpace(0) < required` → `FUN_1110_0000(title, " can only run
/// with ", buf, " or more bytes of available memory.")` and al=0, else
/// al=1 (asm 0x0465-0x04b0).
pub fn FUN_1110_041b(h: &mut dyn Seg1110Host, st: &DgroupState) -> bool {
    let buf = lp(-0x1a);
    let mut required = 0u32;
    if h.config_get_0afc(lit_far(dgroup_lit::MIN_MEMORY), buf, 0x14) == 0 {
        required = atoi_3d10(h, buf);
    }
    if required == 0 {
        return true;
    }
    let free = h.get_free_space_169(0);
    if free < required {
        FUN_1110_0000(
            h,
            st,
            &[
                lit_far(dgroup_lit::RUN_WITH),
                buf,
                lit_far(dgroup_lit::OR_MORE_BYTES),
            ],
        );
        return false;
    }
    true
}

/// `FUN_1110_041b` — **UNLOCK flavor** (unlock_raw.c:36259-36331; asm
/// UNLOCK 1110:0x041b-0x04a1). Required bytes = the hard-coded 2500000
/// (`0x2625a0`, asm 0x0433-0x0438), rendered into the message local with
/// `_WSPRINTF(buf, "%ld", 2500000)` (asm 0x0439-0x0456) — so the gate
/// always runs (required is never 0) and always names 2500000.
pub fn FUN_1110_041b_unlock(h: &mut dyn Seg1110Host, st: &DgroupState) -> bool {
    let buf = lp(-0x1e);
    let required: u32 = 2_500_000;
    // _WSPRINTF(buf, "%ld", required) — %ld decimal render of the dword.
    let text = format!("{}", required as i32);
    h.mem_write(buf, text.as_bytes());
    let free = h.get_free_space_169(0);
    if free < required {
        FUN_1110_0000(
            h,
            st,
            &[
                lit_far(dgroup_lit::RUN_WITH),
                buf,
                lit_far(dgroup_lit::OR_MORE_BYTES),
            ],
        );
        return false;
    }
    true
}

/// The FPE handler at HH16 1110:0x04b1 / UNLOCK 1110:0x04a1 (Ghidra
/// unemitted; recovered from asm — installed by 05be
/// `signal_install_4b6f(8, cs:here)` and re-arms itself at the tail,
/// asm 0x04d5-0x04e8 / 0x04c5-0x04d8). Traces
/// ("Floating point exception.", "fpeSignal", signal#) and reinstalls.
pub fn fpe_handler_04b1(h: &mut dyn Seg1110Host, sig: u16, self_at: Far) {
    h.trace_19ba(
        lit_far(dgroup_lit::FPE_TEXT),
        lit_far(dgroup_lit::FPE_TAG),
        sig,
    );
    h.signal_install_4b6f(8, self_at);
}

/// `FUN_1110_04e9` — raise the previous instance (hh16_raw.c:36559-36619;
/// asm 1110:0x04e9-0x052f HH16 / 0x04d9-0x051f UNLOCK).
/// `FindWindow(NULL, "Mac Window")`; found → `ShowWindow(hwnd, 9)`,
/// `BringWindowToTop(hwnd)`, `SetActiveWindow(hwnd)`; returns found.
pub fn FUN_1110_04e9(h: &mut dyn Seg1110Host) -> bool {
    let hwnd = h.find_window_50(Far::NULL, lit_far(dgroup_lit::MAC_WINDOW));
    if hwnd != 0 {
        h.show_window_42(hwnd, 9);
        h.bring_window_to_top_45(hwnd);
        h.set_active_window_59(hwnd);
        true
    } else {
        false
    }
}

/// `FUN_1110_052f` — window-title rewrite (hh16_raw.c:36620-36658; asm
/// 1110:0x052f-0x05be HH16 / 0x051f-0x05ae UNLOCK).
/// `GetModuleFilename(inst, ss:buf, 0x100)` → len; at `len-4`
/// case-insensitively compare with `".EXE"` (asm 0x0558-0x056e); match →
/// NUL there, walk back over ctype-0x0e bytes (`test [bx+0x4a73],0xe` —
/// the RTL ctype block; space-class chars) (asm 0x0570-0x0589), then
/// `strlen` of the stem and `strncpy("Mac Window", buf+stem, len)` —
/// the FindWindow title becomes the exe stem (asm 0x058b-0x05b3).
pub fn FUN_1110_052f(h: &mut dyn Seg1110Host, hinst: u16) {
    let buf = lp(-0x102);
    let len = h.get_module_filename_49(hinst, buf, 0x100);
    let mut si = len.wrapping_sub(4);
    if stricmp_1598(h, buf.disp(si), lit_far(dgroup_lit::EXE_EXT)) != 0 {
        return;
    }
    // buf[si] = 0; while (si > 0 && ctype[buf[si-1]] & 0xe) si--;
    let mut v = h.mem_read(buf, 0x100);
    let at = si as usize;
    if at < v.len() {
        v[at] = 0;
    }
    h.mem_write(buf, &v);
    loop {
        if si == 0 || si == 0xffff {
            break;
        }
        let ch = *h.mem_read(buf.disp(si.wrapping_sub(1)), 1).first().unwrap_or(&0);
        // the RTL ctype table: 0x0e = space-class mask (the port models
        // the standard space set — same table the atoi skip uses).
        let is_space = matches!(ch, b' ' | b'\t' | b'\n' | b'\r' | 0x0b | 0x0c);
        if !is_space {
            break;
        }
        si -= 1;
    }
    let n = strlen_15dc(h, buf.disp(si));
    if n != 0 {
        strncpy_1600(h, lit_far(dgroup_lit::MAC_WINDOW), buf.disp(si), n);
    }
}

/// `FUN_1110_05be` — WinMain, **HH16 flavor** (hh16_raw.c:36659-36935;
/// asm 1110:0x05be-0x0774). `(hinst [bp+6], hprev [bp+8], cmdline [bp+0xa]
/// far, cmdshow [bp+0xe])`.
pub fn FUN_1110_05be_hh16(h: &mut dyn Seg1110Host, st: &mut DgroupState, hinst: u16, cmdline: Far) -> u16 {
    // 052f(hInst) + 04e9: a live Mac Window → return 0 (asm 0x05d2-0x05e9).
    FUN_1110_052f(h, hinst);
    if FUN_1110_04e9(h) {
        return 0;
    }
    // SetMessageQueue loop: si=0x40 step −8 until non-zero (asm 0x05f6-0x060f);
    // bail ≤8 → FatalAppExit(0, "Unable to allocate message queue!") (0x0611-0x061c).
    let mut si: i16 = 0x40;
    let mut queued = false;
    loop {
        if si <= 0 {
            break;
        }
        if h.set_message_queue_10a(si as u16) != 0 {
            queued = true;
            break;
        }
        si -= 8;
    }
    if !queued && si < 8 {
        h.fatal_app_exit_137(0, lit_far(dgroup_lit::QUEUE_FAIL));
    }
    h.set_handle_count_199(0x28); // KERNEL!199, HH16-only (asm 0x0621)
    strcpy_156c(
        h,
        Far { off: 0x8b4e, seg: DGROUP },
        cmdline,
    ); // asm 0x0628-0x0632
    let (dx, ax) = h.signal_install_4b6f(8, Far { off: 0x04b1, seg: 0x1110 });
    if dx == 0xffff && ax == 0xffff {
        h.trace_19ba(
            lit_far(dgroup_lit::FPE_FAIL),
            lit_far(dgroup_lit::WINMAIN),
            8,
        );
    }
    st.accel_8b4c = h.load_accelerators_266(hinst, lit_far(dgroup_lit::MENUBAR_ACCEL));
    h.call_10a8_0080(hinst);
    // config fetch: 10c0:0afc("Name", title, 0x100) (asm 0x067c-0x0695);
    // non-empty → "Error" into the title + prefs-missing fatal (0x069b-0x06c2).
    let title = Far { off: 0x8a4c, seg: DGROUP };
    if h.config_get_0afc(lit_far(dgroup_lit::NAME_KEY), title, 0x100) != 0 {
        h.mem_write(title, dgroup_lit::ERROR_TEXT.0.as_bytes());
        FUN_1110_0000(h, st, &[lit_far(dgroup_lit::PREFS_MISSING)]);
        return st.cmd_show_341c_idle();
    }
    if !FUN_1110_0362(h, st) {
        return st.exit_code_5be();
    }
    if !FUN_1110_041b(h, st) {
        return st.exit_code_5be();
    }
    st.cmd_show_341c = cmd_show; // mov word [0x341c], di (asm 0x06d9)
    h.call_10a8_014e(hinst, title);
    if !h.init_1120_0000() {
        return st.exit_code_5be();
    }
    if h.load_10a0_14ec() == 0xffff {
        // CD-missing fatal: FUN_1110_0000("…unable to access the file \"",
        // [0x6c60:0x6c62], "\".  Please make sure…") (asm 0x06fd-0x071b).
        FUN_1110_0000(
            h,
            st,
            &[
                lit_far(dgroup_lit::CANT_ACCESS),
                st.cd_path_6c60,
                lit_far(dgroup_lit::CD_PLEASE),
            ],
        );
        h.call_10e0_08ae_ret();
        h.call_1128_07be(0, 0, 0);
        st.paint_3420 = h.call_10c0_0f32_ret();
        h.cleanup_0789(h);
        return st.exit_code_5be();
    }
    if h.sound_10e0_08ae() == 0 {
        FUN_1110_0000(h, st, &[lit_far(dgroup_lit::NEEDS_16BIT)]);
        h.call_10e0_08ae_ret();
        h.call_1128_07be(0, 0, 0);
        st.paint_3420 = h.call_10c0_0f32_ret();
        h.cleanup_0789(h);
        return st.exit_code_5be();
    }
    h.call_1128_07be(0, 0, 0);
    st.paint_3420 = h.call_10c0_0f32_ret();
    h.cleanup_0789(h);
    st.exit_code_5be()
}
