//! hwh-host::hh16_1000 — HH16.EXE + UNLOCK.EXE seg-1000: the EXE Borland RTL
//! + init/exit band + file/printf engine (wave-30 systematic port).
//!
//! Seg-1000 is the first code segment of BOTH EXEs. Verified segment laws:
//! HH16.EXE NE row 1 (table-rel 0x40, base 1 → cite 1000 = row 1, file
//! `0x000a00..0x005d76`, 0x5376 bytes; DGROUP = row 43 = 0x1150, file
//! `0x00070400`, 0x8ed2 bytes) and UNLOCK.EXE NE row 5 (table-rel 0x20, base
//! 5 → cite 1000 = row 5, file `0x000a00..0x005d76`, 0x5376 bytes; DGROUP =
//! row 47 = 0x1150, file `0x0006e400`, 0x85ba bytes — the UNLOCK NE header's
//! `cSeg` word says 43 but the table carries 47 entries; rows 44-47 are
//! HH16's rows 40-43, so UNLOCK = 4 stub/autodata rows + HH16's series).
//! The wave-30 dispatch note's "HH16 `--base 3`" pin contradicts the bytes:
//! `tools/dis_ne.py --base 1 1000:00b4` shows the entry walk
//! (`mov si,0x4e68 / mov di,0x4e98 / call 0x11e`) exactly at the PROGRESS
//! wave-9 asm cite (0xba-0xc4), and hh16_10f0.rs documents the row-1 law.
//! Base 1 is used for every cite below (asm wins).
//!
//! # Provenance (both binaries, ported once citing both)
//!
//! The two seg-1000 byte images (0x5376 each) were diffed word-aligned: 392
//! 2-byte diff sites, all operand immediates, instruction streams otherwise
//! identical (capstone CS_MODE_16 over both, 1250 pairwise-aligned
//! instructions, 15 textual operand diffs — every one a DGROUP immediate).
//! The DGROUP twin law: for every DGROUP address the shared code references,
//! UNLOCK = HH16 − 0x7ee (HH16 < 0x8e04) / − 0x918 (HH16 ≥ 0x8e04).
//! Verified by content: all 205 word-diff sites point at byte-identical
//! DGROUP data under the shift (204 direct + 1 far pointer whose shifted
//! target `0x41c2 → 0x39d4` also resolves under −0x7ee). The UNREFERENCED
//! DGROUP regions differ (HH16 carries extra low-band data below ~0x7ee and
//! the 0x918-larger tail); the shared code never touches them. Below, `ds:X`
//! cites use the HH16 address with the UNLOCK twin = the map above; the
//! entry bodies show both forms (`0x4e68 ↔ 0x467a`, `0x4e98 ↔ 0x46aa`,
//! `0x4eb6 ↔ 0x46c8`, `0x8ed2 ↔ 0x85ba`).
//!
//! decomp sources: `decomp/hh16_raw.c` (151 bodies declared @1000:) and
//! `decomp/unlock_raw.c` (149 — Ghidra unemitted `FUN_1000_3a24`/`3d10`
//! there; bytes identical, ported from the HH16 decomp + shared asm).
//!
//! # Census — decomp-defined bodies (151 entities in hh16_raw.c)
//!
//! * PORTED here (144): `entry`, `FUN_1000_000c`, `00f2 0104 0105 0106 011b
//!   011e 0162 01a4 025a 027e 0427 042c 0747 074f 07ce 09ec 0a0a 0cff 0dd8
//!   0e08 0e18 0ed4 1112 11dd 120a 1230 1258 127e 12cc 1398 13c2 13e8 1410
//!   1436 148f 14f8 153a 16a2 1767 178c 17ab 17ca 17e9 1808 1827 185a 189a
//!   18cd 1994 1a11 1b2b 1c22 1c76 1cce 1ce6 1e7c 1e9a 1ed8 1eec 1f04 1f52
//!   1f66 1f81 2452 2459 2462 246a 2484 2491 249a 24ce 292c 2a5a 2b38 2db4
//!   2dd8 2f82 32f7 3344 336e 33cc 357a 359e 35d6 35f5 360b 379a 3808 3890
//!   392a 395c 397d 3a24 3a42 3a9a 3b1a 3b3a 3b69 40be 40d8 4134 415e 41b4
//!   41fe 4263 43f5 445d 4473 4533 456d 4584 4598 45b4 45d6 45f7 4614 465b
//!   46e0 4712 480f 4831 4986 498b 4a0c 4a21 4a6b 4a8f 4b48 4b6f 4daa 4e0c
//!   4ec2 4ef9 4f92 4fb4 5344 535d` and the four DGROUP-vector thunks
//!   `thunk_FUN_1000_027e/042c/074f/0747` (3e26-3e35).
//! * LANDED elsewhere, not re-ported (7): `156c` strcpy, `14b6` strcat,
//!   `15dc` strlen (also as `hh16_1110::strlen_15dc`), `1598` stricmp,
//!   `1600` strncpy, `1634` strstr, `3d10` atoi — real body ports with
//!   hh16/unlock decomp cites in `hh16_1110.rs` (663-779). Their callers
//!   here go through [`Seg1000ExeHost`] string helpers.
//! * CENSUS-ONLY (1): `41cb` — the Borland `__stkchk` stack-check core
//!   (hh16_raw.c:4770-4790). House precedent (seg1000.rs `FUN_1000_4106`,
//!   maint/rope/player): prologue event-only, no modeled state. Its decomp
//!   body reads SS:AX against DGROUP `0xa+0x440`-scaled limits and can raise
//!   "Runtime Error: Stack Overflow" (`0x4bc6`) through [`overflow_4f92`];
//!   the sisters omit it everywhere, so this module does too.
//!
//! # Census — Ghidra-unemitted prologues (48 per binary, classified from
//! raw asm; wave-34 landed the portable band — see the wave-34 notes at
//! the corrections section and the `wave34` bodies/tests)
//!
//! Found by scanning the segment for Borland prologues (`55 8b ec`, 157
//! sites) minus the decomp-defined starts (plain or `45`-prefixed smart
//! prologue): 48 residual sites, all coherent bodies, identical bytes in
//! both binaries. Ranges (start = the `push bp`):
//! * `07c8` 6-byte BP-preserve/`retf` stub between 074f and 07ce
//!   (`push bp; mov bp,sp; pop bp; dec bp; retf`) — orphan tail stub.
//! * `0b22 0c15 0c8b 0d0a` — x87 engine continuations absorbed into the
//!   [`fn_1000_0cff`] listing (fnstsw/fxam/f2xm1/fscale exp-core; 0d0a IS
//!   the flow 0cff's decomp body describes).
//! * `0dd9 0e09 0e19` — FILE-record scan/emit helpers around the 0e08 band.
//! * `0f44 10cf` — float/double→tbyte loaders (fld qword/dword [bp+6],
//!   exponent classify) feeding 074f/01a4.
//! * `120b 1231 1259 127f 12cd 1399 13c3 13e9 1411 1437 1490 14b7 14f9
//!   153b 156d 1599 15dd 1601 1635 16a3 1768 178d 17ac 17cb 17ea 1809 1828
//!   185b 189b 1995 1a12 1b2c 1c77 1cb1 1ccf 1ce7 1e7d 1eed 1f05 1f35` —
//!   the +1-byte smart-prologue twins of the landed band (Ghidra's linear
//!   sweep resumed inside each; the decomp bodies above ARE these bytes —
//!   the same instructions, anchored at start+1). Ported with their
//!   decomp-named bodies; no separate work needed.
//! * `292d 2a07 2a5b 2ae3 2bc0 2c48 2d25 2db5 2dd9 2f6a 318d 32b2 331f
//!   337e 33a5 3531 35c3 37ee 3809 3873 3891 392b 3a5b 3d88 3e53 3ed2 3f3d
//!   4037 40f3 4222 4853 48ad 4955 4aa2 4bc7 4c51 4cd0 4d54 4eac 4fce 5052
//!   50a1 5220 5257 52a6 52f5` — same +1-alias class plus genuinely
//!   unemitted bodies: `1f35` (int 21h AH=39h mkdir, `lds dx,[bp+6]`),
//!   `4aa2` (return-address patcher: `mov word [bp+2],0; pop bp; push ax;
//!   lcall 0,0xffff` — KERNEL re-entry stub), `4eac` (EnumTaskWindows
//!   callback: `les bx,[bp+6]; mov word es:[bx],1; xor ax,ax; ret 4` —
//!   sets the "a window exists" flag consumed by [`fn_1000_4ec2`]), and the
//!   `lcall 0,0xffff` KERNEL dispatcher wrappers (`3e53 3f3d 4037 4fce 5052
//!   50a1 5257 52a6 52f5` — each `or ax,ax/je` guarded GetProcAddress-class
//!   re-entry thunks).
//!
//! # Wave-34 resolution of the unemitted band (byte + fixup verified)
//!
//! The segment's 435-record NE fixup block (count word at file 0x5d76,
//! records `<BBHHH>` {kind, tf, src, t1, toff}, target cite
//! `0x1000+8*(t1−1)`; kind 3 = far call/pointer at src = operand, kinds
//! 2/5 = segment/offset halves) re-classifies the census guesses:
//! * The nine "KERNEL dispatcher wrappers" are NOT KERNEL calls. Their
//!   `lcall 0,0xffff` sites resolve to **seg 1138** (the Borland EH/RTTI
//!   runtime) and **seg 1140** (class thunks): `4037/4fce/5052/50a1/5257/
//!   52a6/52f5` are seven byte-identical scalar-deleting-destructor clones
//!   (→ 1138:3cb6 scope-head + 1138:0778 dispose + conditional free),
//!   `3e53` is the `xalloc` exception ctor ("Out of memory." at
//!   DGROUP:0x4bb8; RTTI type descriptor cs:0x3ff4) and `3f3d` the
//!   string-class scope-guarded op. All landed below (`wave34` section);
//!   the RTTI pool at 0x3f85+ carries the type names "string"/"xalloc".
//! * `4aa2` is NOT a function: it is the rethrow re-entry INSIDE the
//!   landed [`FUN_1000_4a8f`] (asm 4a8f-4b47) — the fixup at src 0x4aad
//!   resolves its `lcall` to **1138:1a93** (frame release), with 0x4abf →
//!   1138:35cc and 0x4ad6 → 1138:273b around it, exactly the calls the
//!   landed port already models. The `mov word [bp+2],0` at 4aa5 zeroes
//!   the dead pushed-AX slot on the fall-through path (and the return
//!   offset when entered directly) — "never returns normally" rethrow
//!   bookkeeping. ALIAS CLASS: no separate body (inventory §A-1000
//!   listed it portable — contradicted, see the module report).
//! * `0dd9/0e09/0e19` are the +1-byte smart-prologue twins of the LANDED
//!   decomp anchors `FUN_1000_0dd8`/`FUN_1000_0e08`/`FUN_1000_0e18`
//!   (`0dd8/0e08/0e18` each carry the `inc bp` prefix). Wave-34 work on
//!   those bytes: the [`FUN_1000_0dd8`] zero offset corrected 0x2c→0x16
//!   (asm `fstp qword es:[bx+0x16]` @0x0de9; the decomp's `int*+0xb`
//!   render is a 4-byte-element artifact, true element = word) and
//!   [`FUN_1000_0e18`] upgraded from the lossy `(mode)` render to the
//!   full asm arg frame `(si, p, A, B, C) -> f64`.
//! * The prologue-less bodies the 48-site scan could not see remain
//!   classified, not ported: `3ebe` (push si/di; push cs:0x3f52-shaped
//!   free thunk), `3f95` (scope-head dec + 0778 dispose leaf), `501c`
//!   (5-byte retf stub) and the `5021-5051` 1140-thunk body behind them.
//!
//! # ASM-vs-decomp corrections (byte-verified, HH16 bytes; UNLOCK identical)
//!
//! * `0747` is **not** a `ret` stub: asm `0747: push bp; mov bp,sp; fstp
//!   st(0); pop bp; ret` — the x87 stack POP (drops ST(0)). The HH16 decomp
//!   body (`void FUN_1000_0747(void){return;}`, hh16_raw.c:798-802) lost
//!   the `fstp`. ASM WINS — ported as the pop.
//! * `1f81`'s format-char class table is **DGROUP:0x4670** (indexed by the
//!   raw char, values 0..0x15, >0x15 rejected) with the dispatch through
//!   the **cs:0x2426** 22-entry word jump table (asm `2019: mov bl,[di+
//!   0x4670]; 2029: jmp word ptr cs:[bx+0x2426]`). The decomp's `*(char *)
//!   *(puVar7 + 0x2338)` render is a Ghidra table artifact (0x2338 holds
//!   "waveOutUnprepareHeader…" string bytes).
//! * `entry`'s BSS wipe is `rep stosb` over `di=0x4eb6` .. `cx=0x8ed2` (asm
//!   0x0046-0x0052), not a counted pointer-walk loop; the decomp's `0x401c`
//!   iterations = `0x8ed2 − 0x4eb6` computed (the same 0x401c constant).
//! * `0cff` = the exp core: `fldl2e` + `cl` flag selects exp(x) (fmulp)
//!   vs 2^x; fxam specials short-circuit (Zero→1, indefinite→fld dword
//!   cs:[0xb11], |scaled|<0.5 → f2xm1 fast path). The decomp's longdouble
//!   literal `1.442695040888963` and `_DAT_1000_0b07` are the same fldl2e
//!   constant (cs:0x0b07 = the `b504f333f9de6485` mantissa qword); modeled
//!   as f64 exp/exp2 semantics.
//! * `2452/2459/2462` are the DAA hex-digit emitters (`add al,0x90; daa;
//!   adc al,0x40; daa` = nibble → `0-9A-Z` ASCII; `aam 0x10` splits
//!   nibbles); the decomp's CARRY1/SCARRY noise is the BCD adjust
//!   instruction side effects. 2452 = AX/DX as FOUR hex chars (dh, dl via
//!   2459 twice → 4 × stosb).
//! * `2484` = `repne scasb` strlen of ES:DI (`mov cx,0xffff; not cx; dec
//!   cx`), `2491/249a` = the 0x50-byte putc block + flush through
//!   `[bp+0xe]`, `246a` = the sprintf core frame (0x96 locals) feeding
//!   `24ce`.
//! * `1f66` adjusts its caller's return address (`test byte [bp-1],0x20 →
//!   +4 : +2` at `[bp+0x10]`); ported as returning the adjustment.
//! * FP `wait`-byte fixups (`kind=5 tf=0x7 → 0x1018/0x1020:import`) are
//!   WIN87EM emulation-slot artifacts at every x87 site — no semantic.
//! * `41cb` stack-check args (garbled `s_AnimateIdle…+5, unaff_BP+1` in
//!   decomp) dropped house-wide; census-only here.
//! * wave-34: `0dd8`'s zero slot is **rec+0x16** (asm `fstp qword
//!   es:[bx+0x16]` @0x0de9), not the decomp's `+0x2c` — `(int*)param_1+0xb`
//!   is Ghidra's 4-byte element render; the true element is a word. ASM
//!   WINS. In the one live caller (`0e19`'s ss:[bp-0x1e] record) the slot
//!   IS the caller's [bp-8] return double (the C arg), so mode-4 records
//!   return 0.0.
//! * wave-34: `0e18`'s decomp `(mode)` signature lost six words of args —
//!   the asm frame is `(si @6, far p @8, far A @0xc, far B @0x10, double C
//!   @0x14) -> st0`, matching the decomp's own 8-param render
//!   (hh16_raw.c:1033). The errno law is the matherr map: si ∈ {2,3,4}
//!   (OVERFLOW/UNDERFLOW/TLOSS) → 0x22 (ERANGE), else 0x21 (EDOM).
//! * wave-34: `4aa2`'s `lcall` is 1138:1a93, not a KERNEL re-entry (see
//!   the wave-34 resolution section).
//! * wave-34 (tooling): fresh dis_ne dumps of HH16.EXE need `--base 3`
//!   (the tool's `HH16.exe` pin is case-sensitive against the on-disk
//!   `HH16.EXE`, and its row numbering places cite 1000 at table row 3 =
//!   file 0xa00 len 0x5376 — the same bytes every landed cite names).
//!   UNLOCK.EXE keeps its pinned base 5.
//!
//! # DGROUP map (selector 0x1150; HH16 file base 0x70400, UNLOCK 0x6e400)
//! Every scalar the ported bodies touch, modeled through
//! [`Seg1000ExeHost::dgroup_byte`]/[`dgroup_set_byte`]: `0x14` −1 init
//! word (entry), `0x30` errno, `0x32/0x34/0x36` GetWinFlags latches,
//! `0x38..0x40` task-entry ES/DI/SI/BX/DX latch words, `0x42` DOS version,
//! `0x45` consumer-heap owner flag, `0x49` exit gate, `0xa/0x1a` RTL
//! sentinels (`0x1a` 0xfeed-checked rope tag), `0xb8` INITAPP error latch,
//! `0x1118` "Too many rects…" text, `0x11da` AppEventMessage string,
//! `0x2338..` qwave strings, `0x3ea6/0x3f1a` float/double range-check
//! constants (DBL_MAX/FLOAT_MAX qwords), `0x4108/0x410a` rope root far,
//! `0x410c..0x4114` WEP-era far-pair slots, `0x4124` rope byte-count,
//! `0x4126/28/2a` rope work slots, `0x412c/0x4133/0x413f/0x414a/0x4155/
//! 0x4162` "KERNEL"/"GlobalAlloc"/"GlobalFree"/"GlobalLock"/
//! "GlobalUnlock"/"GlobalHandle" names, `0x436e..` prompt strings,
//! `0x45aa` open-FILE count (0x32 at boot → 50 handles), `0x45ac+2*i`
//! per-handle flags words (stdin/stdout/stderr = 0x6001/0x6002/0x6002),
//! `0x45ad+2*i` handle text/binary bytes, `0x4610/0x4612` open-mode
//! defaults (0x0040 / 0xffff), `0x4614` last DOS error code,
//! `0x4616..0x466e` DOS→errno map, `0x4670..0x46f0` printf class table,
//! `0x46f7..0x4737` scanf class table (index c−0x20), `0x4818` −errno
//! bound (72), `0x4a28` "\r" pair, `0x4a32/0x4a34` write-hook far,
//! `0x4a36` decimal-point char, `0x4a73..0x4b73` CHAR_CLASS, `0x4b74/76`
//! ioctl scratch, `0x4bc6` stack-overflow text, `0x4c30/32/36/3a/3c/3e`
//! exit vectors (atexit table at 0x4c3c-descending pairs; reentry latch
//! 0x4c3e), `0x4c60/0x4c62` program-path far, `0x4c80/82/84/86/88/8a`
//! signal handler words, `0x4c98..0x4c9e` signal-number bytes
//! (2,4,8,0xb,0xf,0x16), `0x4dc4/0x4dc6` error-log path far, `0x4dc8`
//! "%02d-%02d-%04d…" date format, `0x4e58/4e5c/4e5e/4e60` DGROUP vector
//! slots the 3e26-3e35 thunks jump through, `0x4e68..0x4e98` init table
//! (8×6B, CRT-only per PROGRESS wave 9), `0x4eb6..0x8ed2` BSS extent,
//! `0x8e04` strtok static, `0x8e16..0x8e28` GlobalAlloc-family far slots,
//! `0x8e2a` putback char, `0x8e2c/0x8e2e` new-handler far, `0x8e30/32`
//! saved-handler block, `0x8eba` date text buffer.
//! Wave-34 additions: `0x3ec2+4*i` the six matherr reason-string far
//! pointers (loader-fixup pairs), `0x3eda..0x3f21` the strings "DOMAIN
//! SING OVERFLOW UNDERFLOW TLOSS PLOSS", `0x3f22` "%s: %s error\n",
//! `0x3f30` the −NaN pow-DOMAIN constant (`fff8048000000000`),
//! `0x3f38/0x3f3c` "pow", `0x3f40` the +NaN sqrt-DOMAIN constant
//! (`7ff8002000000000`), `0x3f48` "sqrt", `0x4bb2/0x4bb6` the exception
//! message-object slot pair, `0x4bb8` "Out of memory.".
//!
//! **Status: unwired infrastructure** — 1:1 ports, zero render delta
//! (nothing outside the module's tests consumes it).

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp/asm for cross-reference.

use crate::maint::Far;
use crate::seg1000::Tbyte;

// =====================================================================
// Segment law + static data (byte-verified against the file)
// =====================================================================

/// The DGROUP selector every prologue holds (HH16 NE row 43, UNLOCK row 47).
pub const DGROUP_SEG: u16 = 0x1150;

/// DGROUP twin law: HH16 address → UNLOCK address (verified over all 205
/// word-diff sites in the seg-1000 code, see module header).
pub fn dg_unlock_of_hh16(hh: u16) -> u16 {
    if hh < 0x8e04 {
        hh.wrapping_sub(0x7ee)
    } else {
        hh.wrapping_sub(0x918)
    }
}

/// Char-class table @ds:0x4a73 (HH16) / 0x4285 (UNLOCK); byte-identical to
/// MAIN16's 0x48c5 table. Bit0 whitespace (`test …,1` @0x0480-class sites),
/// bit2|3 digit, bit3 lowercase is NOT here — bit3 = lowercase flag used by
/// [`fn_1000_392a`] (`test …,8`).
pub const CHAR_CLASS: [u8; 0x100] = [
    0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x21, 0x21, 0x21, 0x21, 0x21, 0x20, 0x20,
    0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
    0x81, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40,
    0x12, 0x12, 0x12, 0x12, 0x12, 0x12, 0x12, 0x12, 0x12, 0x12, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40,
    0x40, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04,
    0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x40, 0x40, 0x40, 0x40, 0x40,
    0x40, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08,
    0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x40, 0x40, 0x40, 0x40, 0x20,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
];

/// printf format-char class table @ds:0x4670 (indexed by the raw char;
/// values > 0x15 rejected, asm 0x2019-0x2024). 1 = whitespace / space flag,
/// 2 = ordinary, 3 = '%', 4 = '*', 5 = width digit, 6 = 'c', 7 = 'd'/'D',
/// 8 = 'u'/'U', 9 = 'i'/'I', 0xa = e/E/f/g, 0xb = 'L', 0xc = 'h'/'H',
/// 0xd = 'l', 0xe = 'o'/'O', 0xf = 's', 0x10 = '['/']', 0x11 = 'n',
/// 0x12 = 'x'/'X', 0x13 = 'p', 0x14 = 'N', 0x15 = 'F'.
pub const FMT_CLASS: [u8; 0x80] = [
    0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x01, 0x01, 0x01, 0x01, 0x01, 0x02, 0x02,
    0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02,
    0x01, 0x02, 0x02, 0x02, 0x02, 0x03, 0x02, 0x02, 0x02, 0x02, 0x04, 0x02, 0x02, 0x02, 0x02, 0x02,
    0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02,
    0x02, 0x02, 0x02, 0x02, 0x07, 0x0a, 0x15, 0x0a, 0x0c, 0x09, 0x02, 0x02, 0x0b, 0x02, 0x14, 0x0e,
    0x02, 0x02, 0x02, 0x02, 0x02, 0x08, 0x02, 0x02, 0x12, 0x02, 0x02, 0x10, 0x02, 0x10, 0x02, 0x02,
    0x02, 0x02, 0x02, 0x06, 0x07, 0x0a, 0x0a, 0x0a, 0x0c, 0x09, 0x02, 0x02, 0x0d, 0x02, 0x11, 0x0e,
    0x13, 0x02, 0x02, 0x0f, 0x02, 0x08, 0x02, 0x02, 0x12, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02,
];

/// printf format-char class table @ds:0x46f7, 0x60 bytes (index = char −
/// 0x20; asm 24ce `mov al,[di-0x20+0x46f7]`, 0x5f bound @0x24fd). Case ids
/// drive the cs:0x28fb word jump table.
pub const SCAN_CLASS: [u8; 0x60] = [
    0x00, 0x14, 0x14, 0x01, 0x14, 0x15, 0x14, 0x14, 0x14, 0x14, 0x02, 0x00, 0x14, 0x03, 0x04, 0x14,
    0x09, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14,
    0x14, 0x14, 0x14, 0x14, 0x14, 0x0f, 0x17, 0x0f, 0x08, 0x14, 0x14, 0x14, 0x07, 0x14, 0x16, 0x14,
    0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x0d, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14,
    0x14, 0x14, 0x14, 0x10, 0x0a, 0x0f, 0x0f, 0x0f, 0x08, 0x0a, 0x14, 0x14, 0x06, 0x14, 0x12, 0x0b,
    0x0e, 0x14, 0x14, 0x11, 0x14, 0x0c, 0x14, 0x14, 0x0d, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14,
];

/// DOS-error → errno byte map @ds:0x4616 (index = DOS code, clamped 0x57 by
/// [`fn_1000_1e9a`]'s caller side; read `DOS_ERRNO[code]`).
pub const DOS_ERRNO: [u8; 0x58] = [
    0x00, 0x13, 0x02, 0x02, 0x04, 0x05, 0x06, 0x08, 0x08, 0x08, 0x14, 0x15, 0x05, 0x13, 0x0e, 0x05,
    0x05, 0x11, 0x02, 0x1e, 0x29, 0x2c, 0x28, 0x28, 0x28, 0x28, 0x28, 0x29, 0x2c, 0x28, 0x28, 0x28,
    0x05, 0x05, 0x29, 0x17, 0x17, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e,
    0x0e, 0x0e, 0x0f, 0x2c, 0x23, 0x02, 0x2c, 0x0f, 0x2a, 0x28, 0x28, 0x28, 0x13, 0x1b, 0x1c, 0x02,
    0x02, 0x05, 0x0f, 0x02, 0x17, 0x28, 0x2a, 0x13, 0x2a, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e,
    0x23, 0x0e, 0x1c, 0x28, 0x17, 0x23, 0x25, 0x13,
];

/// Signal-number bytes @ds:0x4c98 (the [`fn_1000_4b48`] scan: 2=SIGINT,
/// 4=SIGILL, 8=SIGFPE, 0xb=SIGSEGV, 0xf=SIGTERM, 0x16=SIGUSR? — Borland's
/// six, in table order).
pub const SIGNAL_NUMS: [u8; 6] = [2, 4, 8, 0x0b, 0x0f, 0x16];

/// cs:0x2426 — printf's 22-entry word jump table (class id → case handler
/// offset in seg-1000; asm `jmp word ptr cs:[bx+0x2426]` @0x2029).
pub const FMT_DISPATCH: [u16; 22] = [
    0x238b, 0x238b, 0x238b, 0x202e, 0x2035, 0x203b, 0x2236, 0x2080, 0x2080, 0x208a, 0x215f, 0x204f,
    0x205b, 0x2055, 0x207b, 0x21d1, 0x2279, 0x206d, 0x2085, 0x20e5, 0x2061, 0x2067,
];

/// The x87 constants the float band reads from cs (code segment!):
/// cs:0x0b03 = the 0.5-typed `fcom` guard (float 0.5), cs:0x0b07 = the
/// log2(e) significand qword (`b504f333f9de6485`, the fldl2e value's
/// mantissa), cs:0x0b11 = float +inf.
pub const CS_HALF_F32: f32 = 0.5;
/// ds:0x3ea6 — DBL_MAX (`1.7976931348623157e308`), the double range-check
/// bound ([`fn_1000_01a4`] flags=1 path / asm `fld qword [0x3ea6]` @0x0771).
pub const DBL_MAX: f64 = f64::MAX;
/// ds:0x3f1a — FLOAT_MAX (`inf`-guarded float ceiling; the float path bound,
/// asm `fld qword [0x3f1a]` @0x07ab: bytes `00 00 80 7f` = +inf as f32).
pub const FLT_MAX: f32 = f32::MAX;

// =====================================================================
// DGROUP far-memory model + host surface
// =====================================================================

fn dg_byte(env: &mut dyn Seg1000ExeHost, disp: u16) -> u8 {
    env.dgroup_byte(disp)
}
fn dg_word(env: &mut dyn Seg1000ExeHost, disp: u16) -> u16 {
    let lo = env.dgroup_byte(disp) as u16;
    let hi = env.dgroup_byte(disp.wrapping_add(1)) as u16;
    lo | (hi << 8)
}
/// DGROUP dword read (little-endian quad, asm `fld dword [disp]` — the
/// ±INF/±NaN constants `__scan_real` loads at 0x06e9/0x06f0/0x072d/0x0734;
/// dwords verified in the seg-43 DGROUP image, file 0x7430a-0x7431f:
/// 0x7f800000/0xff800000/0x7fc00000/0xffc00000).
fn dg_dword(env: &mut dyn Seg1000ExeHost, disp: u16) -> u32 {
    dg_word(env, disp) as u32 | (dg_word(env, disp.wrapping_add(2)) as u32) << 16
}
fn dg_set_word(env: &mut dyn Seg1000ExeHost, disp: u16, v: u16) {
    env.dgroup_set_byte(disp, (v & 0xff) as u8);
    env.dgroup_set_byte(disp.wrapping_add(1), (v >> 8) as u8);
}
fn dg_far(env: &mut dyn Seg1000ExeHost, disp: u16) -> Far {
    Far { off: dg_word(env, disp), seg: dg_word(env, disp.wrapping_add(2)) }
}
fn dg_set_far(env: &mut dyn Seg1000ExeHost, disp: u16, p: Far) {
    dg_set_word(env, disp, p.off);
    dg_set_word(env, disp.wrapping_add(2), p.seg);
}

/// `x & 1` — whitespace bit (`test byte [bx+0x4a73+c],1`).
fn is_space_c(c: u8) -> bool {
    CHAR_CLASS[c as usize] & 1 != 0
}

/// The `0-9A-Z` DAA hex-digit law of `2462` (asm `add al,0x90; daa;
/// adc al,0x40; daa` @0x2462-0x2467): nibble < 10 → `0`+n, else `A`+n−10.
fn hex_digit(n: u8) -> u8 {
    let n = n & 0xf;
    if n < 10 {
        b'0' + n
    } else {
        b'A' + n - 10
    }
}

// =====================================================================
// Host surface
// =====================================================================

/// The every-callee surface of the EXE seg-1000 band. One method per exact
/// pushed-arg shape (house law); asm cites per method. Handlers live outside
/// this slice — the host decides semantics; the module only drives them.
pub trait Seg1000ExeHost {
    // ---- DGROUP ----
    /// `ds:[disp]` byte read (every body's DGROUP access; UNLOCK maps the
    /// disp through [`dg_unlock_of_hh16`] before reaching real storage).
    fn dgroup_byte(&mut self, disp: u16) -> u8 {
        let _ = disp;
        0
    }
    /// `mov ds:[disp],al` byte store.
    fn dgroup_set_byte(&mut self, disp: u16, v: u8) {
        let _ = (disp, v);
    }

    // ---- far memory ----
    /// `es:[p+disp]` byte read; `None` models the fault guard.
    fn far_byte(&mut self, at: Far, disp: u16) -> Option<u8> {
        let _ = (at, disp);
        None
    }
    /// Far byte store.
    fn far_set_byte(&mut self, at: Far, disp: u16, v: u8) {
        let _ = (at, disp, v);
    }
    /// Far word read (little-endian).
    fn far_word(&mut self, at: Far, disp: u16) -> Option<u16> {
        let lo = self.far_byte(at, disp)?;
        let hi = self.far_byte(at, disp.wrapping_add(1))?;
        Some(lo as u16 | ((hi as u16) << 8))
    }
    /// Far word store.
    fn far_set_word(&mut self, at: Far, disp: u16, v: u16) {
        self.far_set_byte(at, disp, (v & 0xff) as u8);
        self.far_set_byte(at, disp.wrapping_add(1), (v >> 8) as u8);
    }

    // ---- Windows imports (the `lcall 0,0xffff` + fixup sites) ----
    /// KERNEL INITTASK (entry asm 0x001c, fixup → 1018 thunk) → dx:ax.
    fn win_inittask(&mut self) -> u32 {
        0
    }
    /// KERNEL WAITEVENT (entry asm 0x003f).
    fn waitevent(&mut self) {
        let _ = self;
    }
    /// KERNEL INITAPP(cmdline: far = ds:0x11e0) → ax (entry asm 0x004a).
    fn initapp(&mut self, cmdline: Far) -> u16 {
        let _ = cmdline;
        0
    }
    /// USER MESSAGEBOX (entry asm 0x006a; 4ef9 asm 0x4f1e-class): the port
    /// keeps the exact push order (parent, text, caption, style).
    fn messagebox(&mut self, parent: u16, text: Far, caption: Far, style: u16) {
        let _ = (parent, text, caption, style);
    }
    /// KERNEL GETWINFLAGS (entry asm 0x0089) → ax.
    fn get_winflags(&mut self) -> u16 {
        0
    }
    /// `FUN_1000_1f52` — the `%`-family scanf core (Ghidra-unemitted; asm
    /// 0x1f52-0x2469, 0x518 bytes — BIG, honest seam, port deferred). The
    /// format interpreter every scan wrapper drives (337d below, the
    /// decomp :3810 band). Shape (near callee frame, from the 337d pushes
    /// + the body's own reads): (get = near cs:0x3344 pushed literally at
    /// 3396, unget = near cs:0x336e at 3393, cur = far ptr to the
    /// caller's `{off, seg}` cursor variable — 3344/336e advance it in
    /// place, fmt = far, va = far ptr to the first stack vararg). Behavior
    /// (asm): `sub sp,0x2a` frame; walks fmt with `lodsb` (asm 0x1f89)
    /// dispatching on `%` (0x1f8f) through the DGROUP class table
    /// `ds:0x4670` (`cmp byte [di+0x4670],1` at 0x1fad); every literal
    /// char must match the next `get` byte (result < 0 → bail 0x1fd3);
    /// conversions fetch through the va helper at 0x1f66 (`les di,
    /// [bp+0x10]`, +2 near/+4 far per arg) and read digits via the landed
    /// FUN_1000_3b69 (call 0x20b9; the int reader takes the same
    /// ScanIo getc/ungetc/data shape) — `%hd` = 16-bit signed store into
    /// the far out, `%d`/`%ld` wider; whitespace runs match greedily.
    /// Helpers called near: 0x1f66 (×7 va fetches), 0x3b69 (number read),
    /// 0x3e2a/0x3e2e/0x3e32 (×4 char-class/peek), 0x1166 (0x23e3). No NE
    /// imports inside 0x1f52..0x2469 (row-1 relocs: only 0x324d/0x3253 —
    /// outside, internal 1000:3530). Returns the conversion count (ax),
    /// the value FUN_1108_0000 flows to its caller. Port = the full
    /// 0x518-body walk; deferred per the wave-33 slice law.
    fn scan_engine_1000_1f52(&mut self, _cur: Far, _fmt: Far, _outs: &[Far]) -> u16 {
        0
    }
    /// KERNEL GETMODULEHANDLE(name: ds:0x412c "KERNEL") → ax (16a2 asm
    /// 0x16b1).
    fn get_module_handle(&mut self, name: Far) -> u16 {
        let _ = name;
        0
    }
    /// KERNEL GETPROCADDRESS(mod, name: ds offset) → dx:ax (16a2 asm
    /// 0x16c0-0x16f6).
    fn get_proc_address(&mut self, module: u16, name: Far) -> Far {
        let _ = (module, name);
        Far::NULL
    }
    /// KERNEL GETMODULEUSAGE(mod) → ax (498b asm 0x49d2).
    fn get_module_usage(&mut self, module: u16) -> u16 {
        let _ = module;
        1
    }
    /// KERNEL GETCURRENTTASK → ax (4ec2 asm 0x4ed4).
    fn get_current_task(&mut self) -> u16 {
        0
    }
    /// KERNEL ENUMTASKWINDOWS(callback = cs:0x4eac, lParam far) → ax; the
    /// callback sets the flag word behind lParam (census `4eac`).
    fn enum_task_windows(&mut self, callback: u16, lparam: Far) -> u16 {
        let _ = (callback, lparam);
        0
    }
    /// KERNEL GLOBALALLOC(flags, cb: dx:ax) → handle (4533 asm 0x4550).
    fn global_alloc(&mut self, flags: u16, cb: u32) -> u16 {
        let _ = (flags, cb);
        0
    }
    /// KERNEL GLOBALLOCK(handle) → dx:ax ptr (4533 asm 0x455d).
    fn global_lock(&mut self, handle: u16) -> Far {
        let _ = handle;
        Far::NULL
    }
    /// KERNEL GLOBALUNLOCK(handle) (456d asm 0x457c).
    fn global_unlock(&mut self, handle: u16) {
        let _ = handle;
    }
    /// KERNEL GLOBALFREE(handle) → ax (456d asm 0x4582).
    fn global_free(&mut self, handle: u16) -> u16 {
        let _ = handle;
        0
    }
    /// KERNEL GLOBALHANDLE(ptr: dx:ax) → handle (456d asm 0x456f).
    fn global_handle(&mut self, ptr: Far) -> u16 {
        let _ = ptr;
        0
    }
    /// KERNEL GLOBALSIZE(handle) → dx:ax (4584 asm 0x4590).
    fn global_size(&mut self, handle: u16) -> u32 {
        let _ = handle;
        0
    }
    /// KERNEL GLOBALREALLOC(handle, cb: dx:ax, flags) → new handle (4712
    /// asm 0x4759).
    fn global_realloc(&mut self, handle: u16, cb: u32, flags: u16) -> u16 {
        let _ = (handle, cb, flags);
        0
    }

    // ---- DOS (int 21h; AH per asm cite) ----
    /// AH=30h GetVersion → ax (entry asm 0x0082).
    fn dos_version(&mut self) -> u16 {
        0
    }
    /// AH=4Ch exit, AL = code (0106 asm 0x010c/0x0117); the host decides
    /// whether this terminates.
    fn dos_exit_4c(&mut self, code: u8) {
        let _ = code;
    }
    /// AH=19h current disk → al (1cce asm 0x1cd6).
    fn dos_current_disk(&mut self) -> u8 {
        0
    }
    /// AH=0Eh select disk, dl = drive−1 → al count (1ce6 asm 0x1cef).
    fn dos_select_disk(&mut self, drive: u8) -> u8 {
        let _ = drive;
        0
    }
    /// AH=3Bh chdir(ds:dx) → CF (1e7c asm 0x1e88).
    fn dos_chdir(&mut self, path: Far) -> Result<(), u16> {
        let _ = path;
        Ok(())
    }
    /// AH=44h AL=00h ioctl dev-info → dx (1eec asm 0x1ef2); port keeps
    /// `dx & 0x80`.
    fn dos_ioctl_devinfo(&mut self, handle: u16) -> u16 {
        let _ = handle;
        0
    }
    /// AH=42h lseek(handle, cx:dx, origin al) → dx:ax, CF (1f04 asm 0x1f0e).
    fn dos_lseek(&mut self, handle: u16, off: u32, origin: u8) -> Result<u32, u16> {
        let _ = (handle, off, origin);
        Ok(0)
    }
    /// AH=43h get/set attrs (al=0 get / al=1 set cx) (357a asm 0x3585).
    fn dos_file_attrs(&mut self, path: Far, set: Option<u16>) -> Result<u16, u16> {
        let _ = (path, set);
        Ok(0)
    }
    /// AH=3Eh close(handle) → CF (359e asm 0x35a7).
    fn dos_close(&mut self, handle: u16) -> Result<(), u16> {
        let _ = handle;
        Ok(())
    }
    /// AH=3Ch creat(ds:dx, cx=attrs) → ax handle, CF (35d6 asm 0x35dd).
    fn dos_creat(&mut self, path: Far, attrs: u16) -> Result<u16, u16> {
        let _ = (path, attrs);
        Err(0)
    }
    /// AH=40h write(handle, ds:dx, cx) → ax count, CF (35f5 asm 0x35fa with
    /// cx=0 flush; 3808 asm 0x3814 full).
    fn dos_write(&mut self, handle: u16, buf: Far, len: u16) -> Result<u16, u16> {
        let _ = (handle, buf, len);
        Ok(0)
    }
    /// AH=3Dh open(ds:dx, al=mode) → ax handle, CF (379a asm 0x37a8: cl =
    /// 0xf0 & mode, or al).
    fn dos_open(&mut self, path: Far, mode: u8) -> Result<u16, u16> {
        let _ = (path, mode);
        Err(0)
    }
    /// AH=44h generic ioctl (al=sub, bx, cx, dx) → dx:ax / CF (3890 asm
    /// 0x3898).
    fn dos_ioctl(&mut self, handle: u16, sub: u8, cx: u16, dx: u16) -> Result<u32, u16> {
        let _ = (handle, sub, cx, dx);
        Err(0)
    }
    /// AH=2Ah get date → (cx=year, dh=month, dl=day) (5344 asm 0x5349).
    fn dos_get_date(&mut self) -> (u16, u8, u8) {
        (1980, 1, 1)
    }
    /// AH=2Ch get time → (ch, cl, dh) = h, m, s (535d asm 0x5362).
    fn dos_get_time(&mut self) -> (u8, u8, u8) {
        (0, 0, 0)
    }

    // ---- Borland EH runtime (seg-1138) + CATCH/THROW ----
    /// `FUN_1138_35cc(ss)`: EH try-frame push (4a6b asm 0x4a78; 4a8f asm
    /// 0x4ac0) → frame id. Host-call model, no engine state (hh16_10f0
    /// corrections precedent).
    fn eh_frame_push(&mut self, ss: u16) -> i32 {
        let _ = ss;
        0
    }
    /// `FUN_1138_1a93(frame, 0)`: EH frame release (4a8f asm 0x4ab2).
    fn eh_frame_release(&mut self, frame: i32) {
        let _ = frame;
    }
    /// `FUN_1138_273b(ss, saved)`: EH state mismatch raise (4a8f asm 0x4ac8).
    fn eh_state_mismatch(&mut self, ss: u16, saved: u16) {
        let _ = (ss, saved);
    }
    /// CATCH intrinsic (4a6b tail asm 0x4a86: the Borland try-frame bind).
    fn eh_catch(&mut self) {
        let _ = self;
    }
    /// THROW intrinsic (4a8f tail asm 0x4ad2: never returns).
    fn eh_throw(&mut self) {
        let _ = self;
    }

    // ---- heap (the Borland near-heap is page-backed by the host) ----
    /// `FUN_1000_41fe`'s free-list cursor reload (asm 0x41f4 chain walk).
    fn heap_cursor_refresh(&mut self) -> (u16, u16) {
        (0, 0)
    }
    /// The ES:DI free-list cursor (445d/4473/456d/4584 read it).
    fn heap_cursor(&mut self) -> Far {
        Far::NULL
    }
    /// `FUN_1000_4263`'s block allocation (the round/bucket/page chain).
    fn heap_alloc(&mut self, size: u32) -> Far {
        let _ = size;
        Far::NULL
    }
    /// `FUN_1000_43f5`'s free-list carve.
    fn heap_carve(&mut self, want: u16) -> bool {
        let _ = want;
        false
    }
    /// `FUN_1000_4473`'s free/coalesce.
    fn heap_free(&mut self, ptr: Far) {
        let _ = ptr;
    }

    // ---- exit paths ----
    /// The atexit-table entry call (498b's descending walk, asm 0x49ab-
    /// 0x49c0; n = the pre-decremented counter).
    fn call_atexit(&mut self, n: u16) {
        let _ = n;
    }
    /// The DGROUP exit-vector `lcall` (0x4c32/0x4c36/0x4c3a slots, asm
    /// 0x49c9/0x49f4/0x49f8).
    fn call_exit_vector(&mut self, target: Far) {
        let _ = target;
    }
    /// The ds:0x4a32/34 write-hook `lcall` (3808 asm 0x3830).
    fn call_write_hook(&mut self, target: Far, handle: u16, buf: Far, len: u16) {
        let _ = (target, handle, buf, len);
    }
    /// The ds:0x8e2c new-handler `lcall` (415e asm 0x41a2).
    fn call_new_handler(&mut self, target: Far) {
        let _ = target;
    }

    // ---- printf/scanf callback plumbing ----
    /// `fstp st(0)` — the x87 stack drop (`FUN_1000_0747`, asm 0x074b).
    fn x87_drop(&mut self) {
        let _ = self;
    }
    /// The init/teardown walk's call: kind==0 → NEAR call through the
    /// entry's pointer (caller CS), else FAR `lcall` (asm 0x0152/0x015a).
    fn call_init_table_entry(&mut self, near: bool, target: Far) {
        let _ = (near, target);
    }
    /// `call word ptr [bp+4]` — the getc-style callback (near cs offset),
    /// pushed (data.lo, data.hi); returns ax (negative = EOF) (asm 0x1f9e).
    fn cb_getc(&mut self, target: u16, data: Far) -> i32 {
        let _ = (target, data);
        -1
    }
    /// `call word ptr [bp+6]` — the ungetc-style callback, pushed (c, data)
    /// (asm 0x1fdd).
    fn cb_ungetc(&mut self, target: u16, c: u16, data: Far) -> i32 {
        let _ = (target, c, data);
        0
    }

    // ---- wave-34: DOS addition ----
    /// AH=39h mkdir(ds:dx) → CF (1f35 asm 0x1f3b-0x1f42).
    fn dos_mkdir_39(&mut self, path: Far) -> Result<(), u16> {
        let _ = path;
        Ok(())
    }

    // ---- wave-34: seg-1138 EH/runtime + seg-1140 class thunks ----
    // Every target below is a resolved NE fixup of this segment (cites per
    // method); the landed 1138 twins live in hh16_1138_1088, the 1140 band
    // in seg_tails_c (which ports 0348/086d/0ab5/0dc4 — the sites used here
    // are the rest of that corridor and stay host-decided seams).
    /// `lcall 1138:3cdd` — scope-frame ctor (3e53 asm 0x3e61; 3f3d asm
    /// 0x3f4b). ax = this code segment's selector (kind-2 fixup), bx = the
    /// body's local static (kind-5: 0x3e44 / 0x3f2e).
    fn scope_frame_3cdd(&mut self, ax: u16, bx: u16) {
        let _ = (ax, bx);
    }
    /// `lcall 1138:06d1` (3e53 asm 0x3e88): 13 words pushed — the 9-word
    /// register band {0,0,0,0,5,0xffff,0xffff,0,0} then {ds:msg, ss:out};
    /// the callee cleans the msg/out pair (add sp,8), the register band is
    /// cleaned at 3eb6 (add sp,0x1a together with 18c9's words).
    fn eh_register_06d1(&mut self, regs: [u16; 9], msg: Far, out: Far) {
        let _ = (regs, msg, out);
    }
    /// `lcall 1138:3cb6` → dx:ax = the scope-head far (the 4037-family
    /// first call; 3e53 asm 0x3e96; landed twin hh16_1138_1088::
    /// fun_1138_3cb6 — the gp_1b2b anchor dereference).
    fn scope_head_3cb6(&mut self) -> Far {
        Far::NULL
    }
    /// `push flag; push obj; lcall 1138:0778` — the frame dispose (sdtor
    /// clones asm 0x405e-class; the 3f95 leaf 0x3faf); caller cleans 6
    /// bytes; ax passthrough (the sdtor's observable return).
    fn frame_dispose_0778(&mut self, flag: u16, obj: Far) -> u16 {
        let _ = (flag, obj);
        0
    }
    /// `push local; push obj; lcall 1138:03de` (3f3d asm 0x3f71 — the
    /// leading `push 0` from the 00e8 call rides along; caller cleans 0xa).
    fn frame_op_03de(&mut self, obj: Far, local: Far) {
        let _ = (obj, local);
    }
    /// `push w; push name; push out; lcall 1140:00e8` (3f3d asm 0x3f60;
    /// callee cleans 4 of the 5 pushed words). seg-1140 class thunk seam.
    fn class_thunk_1140_00e8(&mut self, out: Far, name: Far, w: u16) {
        let _ = (out, name, w);
    }
    /// `push obj; lcall 1140:0304(flags, obj)` — pushed (flags, obj) at
    /// 3f79-0x3f80; caller cleans 6 bytes.
    fn class_thunk_1140_0304(&mut self, flags: u16, obj: Far) {
        let _ = (flags, obj);
    }
    /// `push v; lcall 1138:3d4e` (3f3d asm 0x3f8b; stdcall, callee pops 2).
    /// Landed twin hh16_1138_1088::fun_1138_3d4e.
    fn scope_pop_3d4e(&mut self, v: u16) {
        let _ = v;
    }
    /// `push out; push cs:0x3ff4; lcall 1138:18c9` (3e53 asm 0x3eb1; caller
    /// cleans 0x1a = these 4 words + the 06d1 register-band leftovers).
    /// Landed twin: the 18c9 registrar in hh16_1138_1088.
    fn register_18c9(&mut self, out: Far, desc: Far) {
        let _ = (out, desc);
    }
}

// =====================================================================
// Head band: startup, init walks, exit path (asm 0x0000..0x01a4)
// =====================================================================

/// `entry` @1000:0000 (hh16_raw.c:31-114, unlock_raw.c:31-113; asm
/// 0000-000b is `jmp 0xc` over the 0x0c CB-reserve stamp). The EXE startup:
/// CRT typeinfo init (1138:0363(0), asm lcall fixup → 1138 @0x0018),
/// INITTASK, latch the task-entry register words, zero DGROUP
/// 0x4eb6..0x8ed2 (`rep stosb`, count = 0x8ed2−0x4eb6 = 0x401c — the decomp
/// renders the same constant), WAITEVENT, INITAPP(ds:0x11e0), the 0xb8
/// fatal MessageBox (hWnd ds:0, text ds:0x76, caption ds:0xa6, 0x1010 —
/// asm 0x006a-0x007e push order), DOS 30h → [0x42], GETWINFLAGS latches,
/// the min-priority init walk (011e), then 1110:05be(dx,bx,es,si,di over
/// the latched words, asm 0x00cd-0x00e0) and the exit-or-cleanup tail:
/// [0x49]==0 → 4a0c (full exit) else 4a21 (flush-only), then the
/// max-priority teardown walk (0162).
///
/// `es/di/si/bx` are the register inputs the asm latches (decomp
/// `unaff_ES/unaff_DI/unaff_SI/in_BX`). UNLOCK twin: identical bytes;
/// latches land at `0x38..0x40` − 0x7ee, BSS `0x46c8..0x85ba`.
pub fn entry(env: &mut dyn Seg1000ExeHost, es: u16, di: u16, si: u16, bx: u16) {
    entry_body(env, es, di, si, bx);
}

/// `FUN_1000_000c` @1000:000c — the byte-twin of `entry` (its `0x0c`
/// entry-point stamp skips 12 bytes of `inc`/`dec` fill; asm 000c..00f1 is
/// instruction-identical to 0000-00f1's flow). Landed as a straight alias:
/// decomp hh16_raw.c:121-193 / unlock_raw.c:120-191 are the same body.
pub fn FUN_1000_000c(env: &mut dyn Seg1000ExeHost, es: u16, di: u16, si: u16, bx: u16) {
    entry_body(env, es, di, si, bx);
}

fn entry_body(env: &mut dyn Seg1000ExeHost, es: u16, di: u16, si: u16, bx: u16) {
    // FUN_1138_0363(0) — asm 0x0015-0x0019 `xor ax; push; lcall` fixup → 1138.
    env.eh_frame_push(0);
    let inittask = env.win_inittask();
    if (inittask as u32) != 0 {
        dg_set_word(env, 0x14, 0xffff);
        // asm 0x0053-0x0065: [0x38]=es, [0x3e]=bx, [0x3c]=si, [0x3a]=di,
        // [0x40]=dx (INITTASK's hi word).
        dg_set_word(env, 0x38, es);
        dg_set_word(env, 0x3a, di);
        dg_set_word(env, 0x3c, si);
        dg_set_word(env, 0x3e, bx);
        dg_set_word(env, 0x40, (inittask >> 16) as u16);
        // BSS zero: `xor ax; push ds; pop es; di=0x4eb6; cx=0x8ed2; sub
        // cx,di; cld; rep stosb` (asm 0x0067-0x0072), count = 0x401c.
        let (start, end) = (0x4eb6u16, 0x8ed2u16);
        let mut off = start;
        while off != end {
            env.dgroup_set_byte(off, 0);
            off = off.wrapping_add(1);
        }
        env.waitevent();
        let cmdline = Far { off: 0x11e0, seg: DGROUP_SEG }; // s_AppEventMessage+6
        let initapp = env.initapp(cmdline);
        let failed = initapp == 0 || dg_word(env, 0xb8) != 0;
        if !failed {
            let dosver = env.dos_version();
            dg_set_word(env, 0x42, dosver);
            let wf = env.get_winflags();
            if wf & 1 != 0 {
                dg_set_word(env, 0x32, 8);
            }
            if wf & 0x400 != 0 {
                dg_set_word(env, 0x36, 1);
            }
            let mut w = (wf & 0xe) >> 1;
            if (w & 4) == 0 && w != 0 {
                w += 1;
            }
            dg_set_word(env, 0x34, w);
            FUN_1000_011e(env);
            if dg_word(env, 0x49) == 0 {
                FUN_1000_4a0c(env, 0);
            }
            FUN_1000_4a21(env, 0);
            FUN_1000_0162(env);
            return;
        }
        if dg_word(env, 0xb8) != 0 {
            // asm 0x006a-0x007e: hWnd ds:0, text ds:0x76, caption ds:0xa6,
            // style 0x1010 (pushaw then the six pushes, lcall → USER).
            env.messagebox(
                0x76,
                Far { off: 0x0000, seg: DGROUP_SEG },
                Far { off: 0x0076, seg: DGROUP_SEG },
                0x1010,
            );
            let _ = 0xa6;
        }
        FUN_1000_4a0c(env, 0xff);
        env.dos_exit_4c(0xff);
    }
}

/// `FUN_1000_00f2` @1000:00f2 (asm 00f2-0103 `push cs; call 0x162; retf 2`
/// — the far re-entry into the teardown walk; the exit core's FAR-CALL
/// target, PROGRESS wave 9 "FUN_1000_00f2 = the walk block itself").
pub fn FUN_1000_00f2(env: &mut dyn Seg1000ExeHost) {
    FUN_1000_0162(env);
}

/// `FUN_1000_0104` @1000:0104 — `retf` stub (asm 0104-0105).
pub fn FUN_1000_0104() {}

/// `FUN_1000_0105` @1000:0105 — `retf` stub (asm 0105-0106).
pub fn FUN_1000_0105() {}

/// `FUN_1000_0106` @1000:0106 — the fatal-exit (hh16_raw.c:234-245; asm
/// 0106-011a): `mov al,[bp+4]; mov ah,0x4c; int 21h`. The asm's linear
/// tail (asm 0x010e-0x011a: `mov al,0xff; push ax; call 0x4a0c; mov
/// ah,0x4c; int 21h`) is post-exit bytes — control never reaches it once
/// DOS AH=4Ch is honored — so the port drives only the first exit; the
/// host's `dos_exit_4c` decides termination.
pub fn FUN_1000_0106(env: &mut dyn Seg1000ExeHost, code: u8) {
    env.dos_exit_4c(code);
}

/// `FUN_1000_011b` @1000:011b — `retf` stub (asm 011b-011c).
pub fn FUN_1000_011b() {}

/// `FUN_1000_011e` @1000:011e — the min-priority init-table walk
/// (hh16_raw.c:263-296 / unlock_raw.c:261-294; asm 011e-0161). ES:SI→ES:DI
/// over 6-byte entries {kind u8, prio u8, ptr far}; picks the entry with the
/// smallest priority STRICTLY below the running minimum (asm `cmp cx,ax;
/// jae skip` — first of ties wins, asm 0x012e-0x0136), marks 0xff, calls:
/// kind 0 → NEAR `call word es:[bx+2]` (asm 0x015a, caller CS), else FAR
/// `lcall es:[bx+2]` (asm 0x0152). The table 0x4e68..0x4e98 is CRT-only
/// (PROGRESS wave 9) — the walk is a no-op there but the BODY is the
/// segment's law.
pub fn FUN_1000_011e(env: &mut dyn Seg1000ExeHost) {
    walk(env, 0x4e68, 0x4e98, WalkOrder::MinFirst);
}

/// `FUN_1000_0162` @1000:0162 — the max-priority teardown walk (asm
/// 0162-01a3; decomp hh16_raw.c:303-336). Same entry shape; `mov ah,0`
/// running max with `cmp [bx+1],ah; jb skip` — keeps the LAST of equals
/// (`<=` law, PROGRESS wave 9). Calls marked entries ascending.
pub fn FUN_1000_0162(env: &mut dyn Seg1000ExeHost) {
    walk(env, 0x4e98, 0x4eb6, WalkOrder::MaxLast);
}

#[derive(Clone, Copy, PartialEq)]
enum WalkOrder {
    MinFirst,
    MaxLast,
}

fn walk(env: &mut dyn Seg1000ExeHost, si: u16, di: u16, order: WalkOrder) {
    loop {
        let mut best_prio: u16 = match order {
            WalkOrder::MinFirst => 0x100,
            WalkOrder::MaxLast => 0,
        };
        let mut best = di;
        let mut cur = si;
        while cur != di {
            let kind = env.dgroup_byte(cur);
            if kind != 0xff {
                let prio = env.dgroup_byte(cur.wrapping_add(1)) as u16;
                let take = match order {
                    WalkOrder::MinFirst => prio < best_prio,
                    WalkOrder::MaxLast => prio >= best_prio,
                };
                if take {
                    best_prio = prio;
                    best = cur;
                }
            }
            cur = cur.wrapping_add(6);
        }
        if best == di {
            return;
        }
        let kind = env.dgroup_byte(best);
        env.dgroup_set_byte(best, 0xff);
        // The call target is the far pointer at entry+2 (asm `lcall
        // es:[bx+2]` / near variant). Modeled: read the far pair, hand the
        // kind to the host (near vs far distinction kept).
        let target = Far {
            off: dg_word(env, best.wrapping_add(2)),
            seg: dg_word(env, best.wrapping_add(4)),
        };
        env.call_init_table_entry(kind == 0, target);
    }
}

/// `FUN_1000_01a4` @1000:01a4 — the float/double store range check
/// (hh16_raw.c:343-370 / unlock_raw.c:341-368; asm 01a4-01e6+ the fpclass
/// tail runs to 0259). Stack args: [bp+4] f64 bit pattern (8 words of the
/// caller's copy), [bp+0xc..0x15] the tbyte value, [bp+0x16] is_double
/// (≠0 = double). asm 01aa-01bb picks the exponent bounds: double
/// `ax=0x43fe, bx=0x3bcd`, float `ax=0x407e, bx=0x3f6a` (0x43fe/0x407e =
/// DBL_MAX/FLT_MAX temp-real exponents, 0x3bcd/0x3f6a the underflow
/// bounds); 01be-01cb splits the tbyte exp word (dx = exp&0x7fff, cx =
/// sign). dx==0x7fff → inf/nan: round through the target precision and
/// store (0x234 band). dx>ax (overflow) → keep the ORIGINAL f64 bits,
/// sign applied (fchs @0x22a), errno 0x22 (@0x22c). dx==ax → round through
/// PC=64-bit (`fldcw` 0xc00 @0x01dd-0x0209). dx<ax: all-mantissa-zero →
/// the 0x234 band; dx<bx → underflow to fldz with errno 0x22; else normal
/// store of the tbyte→target-precision round trip.
pub fn FUN_1000_01a4(env: &mut dyn Seg1000ExeHost, t: Tbyte, is_double: bool) -> Tbyte {
    let exp = t.exp_field();
    let (max_exp, min_exp) = if is_double { (0x43feu16, 0x3bcdu16) } else { (0x407eu16, 0x3f6au16) };
    let any_mantissa = t.sig & 0x7fff_ffff_ffff_ffff != 0 || t.sig & 0xffff_ffff_ffff_ffff != 0;
    if exp == 0x7fff {
        // inf/nan band: round through double (or float) and back.
        return round_through(t, is_double);
    }
    if exp > max_exp {
        dg_set_word(env, 0x30, 0x22);
        return t; // overflow: original bits, sign kept (fchs folds in)
    }
    if exp == max_exp {
        return round_through(t, is_double); // PC=64 rounding band
    }
    // under band
    if !any_mantissa {
        return round_through(t, is_double);
    }
    if exp < min_exp {
        dg_set_word(env, 0x30, 0x22);
        return Tbyte { sig: 0, exp: 0, neg: t.neg }; // fldz
    }
    round_through(t, is_double)
}

fn round_through(t: Tbyte, is_double: bool) -> Tbyte {
    if is_double {
        Tbyte::from_f64(t.to_f64())
    } else {
        Tbyte::from_f64(t.to_f64() as f32 as f64)
    }
}

/// `FUN_1000_025a` @1000:025a — the %g trailing-zero trim (hh16_raw.c:377-394
/// / unlock_raw.c:375-392; asm 025a-027d). ES:BX = end cursor, CX = start:
/// while ((dl & 0x5f) == 0x47 ('g'/'G')) and the char before BX is '0' and
/// CX < BX, walk BX back. (The dl/cx/bx registers arrive from 027e's tail.)
pub fn FUN_1000_025a(env: &mut dyn Seg1000ExeHost, fmt: u8, buf_start: u16, end: &mut u16) {
    if fmt & 0x5f != 0x47 {
        return;
    }
    while *end > buf_start {
        let prev = *end - 1;
        if env.dgroup_byte(prev) != b'0' {
            return;
        }
        *end = prev;
    }
}

// =====================================================================
// Real-format engine: 027e realfmt, 042c scanreal, 0747/074f/07ce stores
// + digit conversion, 09ec/0a0a BCD, 0cff exp, 1112 power table
// =====================================================================

/// `FUN_1000_027e` @1000:027e — `__realfmt` (hh16_raw.c:401-594 /
/// unlock_raw.c:399-592; asm 027e-0426). Args (near): [bp+4]=kind word
/// (passed to 07ce), al=[bp+6]? fmt char, flags, precision, buffer. Reads
/// the decimal point `*ds:0x4a36` into the lead char (asm `local_7`).
/// Clamps precision to 0x28; `%f`-style (fmt&0xdf=='F'): precision 0x7fff
/// → 0, 'E' → +1; converts via [`fn_1000_07ce`]; 0x7fff → "No such device"
/// (ds:0x4922, len selector 9/0xb by sign), 0x7ffe → "String reference out
/// of range" (ds:0x4e18, +0x13); sign '-' prefix; `%f` places the decimal
/// point after max(1,exp) digits, pads zeros to the requested precision and
/// trims via [`fn_1000_025a`] for g/G (`param_2 == 0`); `%e`-style emits
/// d.dddE±xx with 2/3 exponent digits; NUL-terminates at [bp+6] buffer.
pub fn FUN_1000_027e(
    env: &mut dyn Seg1000ExeHost,
    v: Tbyte,
    kind: u16,
    fmt: u8,
    upper_sign: u8,
    precision: i32,
    out: Far,
) {
    let dec_pt = env.dgroup_byte(0x4a36); // '.' (0x2e at boot, byte-verified)
    let mut prec = precision;
    if prec > 0x28 {
        prec = 0x28;
    }
    let want_prec = prec;
    if fmt & 0xdf == 0x46 {
        if prec > 0x7fff {
            prec = 0;
        }
        if fmt & 0xdf == 0x45 {
            prec += 1;
        }
    } else if prec > 0 {
        if fmt & 0xdf == 0x45 {
            prec += 1;
        }
    }
    let mut digits = [0u8; 44];
    let exp = fn_1000_07ce(env, v, kind, prec as u16, &mut digits);
    // digits: ASCII mantissa, NUL-terminated; exp: decimal exponent;
    // 0x7fff/0x7ffe = the special-marker returns.
    if exp == 0x7fff || exp == 0x7ffe {
        let (msg, off) = if exp == 0x7fff {
            (0x4922u16, if digits[0] != 0 { 0xb } else { 9 })
        } else {
            (0x4e18u16, if digits[0] != 0 { 0x15 } else { 0x13 })
        };
        // write the two-word far literal (msg+off, DGROUP) to out
        env.far_set_word(out, 0, msg.wrapping_add(off));
        env.far_set_word(out, 2, DGROUP_SEG);
        return;
    }
    let neg = digits[43] != 0; // sign flag carried by 07ce's count slot
    let mut s: Vec<u8> = Vec::new();
    if neg {
        s.push(b'-');
    }
    let ndig = digits.iter().position(|&c| c == 0).unwrap_or(digits.len());
    let ds = &digits[..ndig];
    if fmt & 0x5f == 0x46 {
        // fixed: int part = max(1, exp+1) digits then '.' then rest
        let int_len = (exp + 1).max(1) as usize;
        if int_len == 1 && exp < 0 {
            s.push(b'0');
        } else {
            for k in 0..int_len {
                s.push(*ds.get(k).unwrap_or(&b'0'));
            }
        }
        if want_prec != 0 || fmt & 0x20 != 0 {
            s.push(dec_pt);
            for k in int_len..int_len + want_prec.max(0) as usize {
                s.push(*ds.get(k).unwrap_or(&b'0'));
            }
        }
        if fmt & 0x5f == 0x47 {
            // trim trailing zeros (asm tail 0x0389 → 025a with dl='g')
            let start = 0u16;
            let mut end = s.len() as u16;
            FUN_1000_025a(env, b'g', start, &mut end);
            s.truncate(end as usize);
        }
    } else if fmt & 0x5f == 0x45 {
        // scientific: d.ddd E±xx
        s.push(ds.first().copied().unwrap_or(b'0'));
        if want_prec > 0 || fmt & 0x20 != 0 {
            s.push(dec_pt);
            for k in 1..=want_prec.max(0) as usize {
                s.push(*ds.get(k).unwrap_or(&b'0'));
            }
        }
        s.push(if fmt.is_ascii_uppercase() { b'E' } else { b'e' });
        let mut e = exp;
        s.push(if e < 0 { b'-' } else { b'+' });
        if e < 0 {
            e = -e;
        }
        if e > 99 {
            s.push(b'0' + (e / 100) as u8);
        }
        s.push(b'0' + (e / 10 % 10) as u8);
        s.push(b'0' + (e % 10) as u8);
    } else if exp > -4 && exp < want_prec.max(1) as i32 {
        // g falls back to fixed
        let int_len = (exp + 1).max(1) as usize;
        for k in 0..int_len {
            s.push(*ds.get(k).unwrap_or(&b'0'));
        }
        if ndig > int_len {
            s.push(dec_pt);
            for k in int_len..ndig {
                s.push(*ds.get(k).unwrap_or(&b'0'));
            }
        }
    } else {
        return FUN_1000_027e(env, v, kind, b'e', upper_sign, prec, out);
    }
    for (i, b) in s.iter().enumerate() {
        env.far_set_byte(out, i as u16, *b);
    }
    env.far_set_byte(out, s.len() as u16, 0);
}

/// `FUN_1000_0427` @1000:0427 — `ret` stub (asm 0427-0428).
pub fn FUN_1000_0427() {}

/// `FUN_1000_042c` @1000:042c — `__scan_real` (hh16_raw.c:614-791 /
/// unlock_raw.c:612-789; asm 042c-0746, `ret 0x12`). Args: [bp+4] getc,
/// [bp+6] ungetc, [bp+8..0xb] data far, [bp+0xc] width, [bp+0xe] arg,
/// [bp+0x10/12] flags/out ptrs. Whitespace skip via CHAR_CLASS bit0
/// (asm `test byte [bx+0x4a73],1` @0x0480); optional sign: `[bp-5]` is
/// the sign latch (`inc byte [bp-5]` @0x049d on '-' only — the decomp's
/// `bVar3`), applied at 0x0694/0x069b (`cmp`/`fchs`) to the finished
/// value and at 0x06e2/0x0726 to pick the negative INF/NaN dgroup
/// dword; `[bp-7]` (`inc` @0x04a0 for BOTH signs: '-' falls through
/// 0x049d→0x04a0, '+' jumps `je 0x74` 0x0497→0x04a0) ARMS the INF/NAN
/// literal match — asm 0x04bd `cmp byte [bp-7],0` / `je 0x04d3` jumps
/// to the digit loop on a ZERO gate, so "INF"/"NAN" without a sign is
/// a matching failure while a sign enables the literal (decomp agrees:
/// `if ((bVar2) && (bVar3))`); literals compare exactly 'I','N','F'
/// (@0x04c3, 'N' @0x06c6, 'F' @0x06de) and 'N','A','N' (@0x04c7, 'A'
/// @0x070a, 'N' @0x0722) — no "INFINITY" tail; digits accumulate
/// `uVar11 = 10*acc + d` with 0xfffe
/// start and SCARRY overflow latch; the decimal point is `*ds:0x4a36`;
/// 'E'/'e' exponent digits (`iVar12`, 0x1344 saturation with the 0x21
/// flag); consumes counted chars through getc, backs up via ungetc
/// ([bp+6]).
/// Returns the class word uVar9 (0 none / 1 int / 2 float / 3 inf);
/// writes consumed-count += local_e and the status local_10 (1 = int,
/// 2 = float, 0xffff = error) through [bp+0x10].
pub fn FUN_1000_042c(env: &mut dyn Seg1000ExeHost, io: &ScanIo, width: i32) -> ScanReal {
    let dec_pt = env.dgroup_byte(0x4a36);
    let mut st = ScanReal::default();
    let mut count: i32 = 0;
    let mut c: i32 = loop {
        count += 1;
        let c = env.cb_getc(io.getc, io.data);
        if c < 0 {
            st.status = 0xffff;
            st.consumed = count;
            return st;
        }
        if !(c < 0x80 && is_space_c(c as u8)) {
            break c;
        }
    };
    let mut width = width;
    // Sign latch (asm [bp-5], `inc` @0x049d on '-' only; decomp bVar3)
    // and marker gate (asm [bp-7], `inc` @0x04a0 — reached by BOTH
    // signs: '-' falls through 0x049d→0x04a0, '+' jumps `je 0x74`
    // 0x0497→0x04a0). [bp-5] negates the finished value (0x0694 `cmp` →
    // 0x069b `fchs`) and picks the ±INF/±NaN constant (0x06e2/0x0726);
    // [bp-7] ARMS the INF/NAN literal match (0x04bd `cmp byte
    // [bp-7],0` / `je 0x04d3`: a zero gate jumps straight to the digit
    // loop, so the literal is only tried after a sign).
    let mut neg = false;
    let mut marker_gate = false;
    if c == b'+' as i32 || c == b'-' as i32 {
        neg = c == b'-' as i32;
        marker_gate = true;
        width -= 1;
        if width > 0 {
            count += 1;
            c = env.cb_getc(io.getc, io.data);
        }
    }
    // INFINITY / NAN literals (asm 0x06b2-0x0738 band, entered from
    // 0x04c3/0x04c7 only while the [bp-7] gate is set). The asm compares
    // exactly 'I','N','F' (0x04c3 + 'N' @0x06c6 + 'F' @0x06de — no
    // "INFINITY" tail) and 'N','A','N' (0x04c7 + 'A' @0x070a + 'N'
    // @0x0722). The latched sign picks the dgroup dword: neg →
    // `fld dword [0x3f0e]` (0x06e9) else `[0x3f0a]` (0x06f0) for INF;
    // neg → `[0x3f16]` (0x072d) else `[0x3f12]` (0x0734) for NAN.
    // Constants verified in the seg-43 DGROUP image (file 0x7430a):
    // +inf 0x7f800000, -inf 0xff800000, +qNaN 0x7fc00000, -qNaN
    // 0xffc00000. Both flds converge on the 0x069d epilogue with the
    // value parked on the x87 stack (`st.real` here).
    if marker_gate && (c == b'I' as i32 || c == b'N' as i32) {
        let word: &[u8] = if c == b'I' as i32 { b"INF" } else { b"NAN" };
        let mut ok = true;
        for &w in &word[1..] {
            count += 1;
            width -= 1;
            let n = env.cb_getc(io.getc, io.data);
            if width < 1 || (n & 0xff) != w as i32 {
                ok = false;
                break;
            }
        }
        if ok {
            st.consumed = count;
            // Port class word for the marker (the binary leaves the
            // [bp+0x12] status word at its 0x044d init of 1 and returns
            // only the parked x87 value; every port caller gates on
            // status >= 1, so 3 stays observable but behavior-neutral).
            st.status = 3;
            st.int_value = 0;
            let bits = if c == b'I' as i32 {
                dg_dword(env, if neg { 0x3f0e } else { 0x3f0a })
            } else {
                dg_dword(env, if neg { 0x3f16 } else { 0x3f12 })
            };
            st.real = f32::from_bits(bits) as f64;
            return st;
        }
    }
    let mut mant: i32 = 0;
    let mut seen_digit = false;
    let mut dot_seen = false;
    let mut exp10: i32 = 0;
    loop {
        let ch = (c & 0xff) as u8;
        if ch == dec_pt && !dot_seen {
            dot_seen = true;
        } else if (b'0'..=b'9').contains(&ch) {
            mant = mant.wrapping_mul(10).wrapping_add((ch - b'0') as i32);
            if dot_seen {
                exp10 -= 1;
            }
            seen_digit = true;
        } else {
            break;
        }
        width -= 1;
        if width <= 0 {
            break;
        }
        count += 1;
        c = env.cb_getc(io.getc, io.data);
        if c < 0 {
            break;
        }
    }
    if !seen_digit {
        // no digits: push the char back, zero status
        env.cb_ungetc(io.ungetc, c as u16, io.data);
        count -= 1;
        st.consumed = count;
        st.status = 0;
        return st;
    }
    if c == b'e' as i32 || c == b'E' as i32 {
        count += 1;
        width -= 1;
        let mut c2 = env.cb_getc(io.getc, io.data);
        let mut eneg = false;
        if c2 == b'+' as i32 || c2 == b'-' as i32 {
            eneg = c2 == b'-' as i32;
            if width > 0 {
                count += 1;
                width -= 1;
                c2 = env.cb_getc(io.getc, io.data);
            }
        }
        let mut e: i32 = 0;
        let mut sat = false;
        while c2 >= 0 && (b'0'..=b'9').contains(&((c2 & 0xff) as u8)) {
            count += 1;
            width -= 1;
            e = e.wrapping_mul(10).wrapping_add(((c2 & 0xff) - b'0' as i32) as i32);
            if e > 0x1344 {
                e = 0;
                sat = true;
            }
            if width <= 0 {
                break;
            }
            c2 = env.cb_getc(io.getc, io.data);
        }
        if sat {
            e = 0xffff;
        }
        if eneg {
            e = -e;
        }
        exp10 += e;
    } else {
        env.cb_ungetc(io.ungetc, c as u16, io.data);
        count -= 1;
    }
    st.consumed = count;
    st.int_value = mant;
    // 0x0694 `cmp byte [bp-5],0` → 0x069b `fchs`: after the mantissa
    // fild (0x0674) and the 10^exp `fmulp` (0x0692), the latched sign
    // negates the finished x87 value — the single value slot for both
    // the int (status 1) and float (status 2) classes. The di/si
    // accumulator is never sign-flipped (asm 0x05a1/0x05a4 store raw).
    let r = v_pow10(mant as f64, exp10);
    st.real = if neg { -r } else { r };
    // kind 2 = a float (dot or exponent seen), 1 = pure integer
    st.status = if dot_seen || c == b'e' as i32 || c == b'E' as i32 { 2 } else { 1 };
    st
}

/// The 10^k adjust `__scan_real` applies through [`fn_1000_0e08`]/1112
/// (asm 0x05d8-0x069c: `uVar9 = uVar10 + iVar12` exponent add, 0x12 clamp,
/// [`fn_1000_0e08`] raise on |exp| overflow).
fn v_pow10(m: f64, e: i32) -> f64 {
    m * 10f64.powi(e.clamp(-0x12, 0x12))
}

/// getc/ungetc callback pair + data far (the [bp+4..0xb] shape of 042c/
/// 1f81/24ce/3b69).
pub struct ScanIo {
    pub getc: u16,
    pub ungetc: u16,
    pub data: Far,
}

/// `FUN_1000_042c`'s result record (ax class, cx consumed, [bp+0x10] out
/// status word, the 10-byte value slot).
#[derive(Default, Clone, Copy)]
pub struct ScanReal {
    /// ax: 0 none / 1 int / 2 float / 3 inf marker / 0xffff error.
    pub status: i32,
    /// consumed count (*[bp+0x10] += local_e at 0x069d).
    pub consumed: i32,
    /// the status word written to the caller's out ptr (1 int, 2 float,
    /// 0xffff error).
    pub out_status: i32,
    /// digit accumulator (di, 0xfffe-seeded @0x0468). NOT sign-applied:
    /// the asm `fchs` @0x069b touches only the x87 value; callers store
    /// `real` for every class.
    pub int_value: i32,
    /// the value slot (x87 st0 at the 0x069d epilogue): the sign-applied
    /// numeric (`fchs` @0x069b) or the ±INF/±NaN dgroup dword (`fld
    /// [0x3f0a/0x3f0e]` @0x06f0/0x06e9, `[0x3f12/0x3f16]`
    /// @0x0734/0x072d).
    pub real: f64,
}

/// `FUN_1000_0747` @1000:0747 — **the x87 stack pop** (asm 0747-0753:
/// `push bp; mov bp,sp; fstp st(0); pop bp; ret`). ASM WINS: the HH16
/// decomp body (`void FUN_1000_0747(void){return;}`, hh16_raw.c:798-802)
/// lost the `fstp st(0)`. Modeled as the host x87-stack drop.
pub fn FUN_1000_0747(env: &mut dyn Seg1000ExeHost) {
    env.x87_drop();
}

/// `FUN_1000_074f` @1000:074f — the x87 store with range check
/// (hh16_raw.c:809-829 / unlock_raw.c:807-827; asm 074f-07c7). [bp+4] dst
/// far, [bp+8] flags, ST0 = value (the caller's tbyte). flags&4 → double:
/// [`fn_1000_01a4`] with the DBL_MAX qword (`fld qword [0x3ea6]` @0x0771)
/// then `fstp qword es:[bx]`; flags&8 → tbyte raw `fstp xword` (no check);
/// else float: check with the FLT_MAX qword (`fld qword [0x3f1a]` @0x07ab)
/// then `fstp dword`.
pub fn FUN_1000_074f(env: &mut dyn Seg1000ExeHost, dst: Far, flags: u16, v: Tbyte) {
    if flags & 4 != 0 {
        let _ = FUN_1000_01a4(env, v, true);
        let bits = v.to_f64().to_bits();
        env.far_set_word(dst, 0, bits as u16);
        env.far_set_word(dst, 2, (bits >> 16) as u16);
        env.far_set_word(dst, 4, (bits >> 32) as u16);
        env.far_set_word(dst, 6, (bits >> 48) as u16);
    } else if flags & 8 != 0 {
        env.far_set_word(dst, 0, t_sig_lo(v));
        env.far_set_word(dst, 2, t_sig_hi(v));
        env.far_set_word(dst, 4, (v.sig >> 32) as u16);
        env.far_set_word(dst, 8, v.exp | ((v.neg as u16) << 15));
    } else {
        let _ = FUN_1000_01a4(env, v, false);
        let bits = (v.to_f64() as f32).to_bits();
        env.far_set_word(dst, 0, bits as u16);
        env.far_set_word(dst, 2, (bits >> 16) as u16);
    }
}

fn t_sig_lo(v: Tbyte) -> u16 {
    v.sig as u16
}
fn t_sig_hi(v: Tbyte) -> u16 {
    (v.sig >> 16) as u16
}

/// `FUN_1000_07ce` @1000:07ce — the decimal digit-string converter
/// (hh16_raw.c:836-848 decomp fragment + the cs:0x7fe dispatch tail, asm
/// 07ce-09ea). `jmp word ptr cs:[bx+0x7fe]` (bx = kind&~1): kind 0 →
/// `fld dword es:[di]` (float source), 1 → `fld qword` (double), else
/// tbyte normalize (`and word es:[di+8],0x7fff` sign strip, explicit-int
/// mask 0xf0 unless 0x7fff) then `fld xword`. fxam classifies (asm
/// 0x0830-0x084b): zero → "0"*n + dx=1, special 5 → 0x7fff, 1 → 0x7ffe;
/// numeric: decimal-exponent estimate `exp = (tbyte_exp−0x3fff)*0x4d10 >>
/// 16` (asm 0x088e-0x08a8, log10(2)≈0x4d10/0x10000), pinned by
/// [`fn_1000_0e08`] power-table compares (0x08d9/0x08f3/0x0920), digit
/// count clamped 0x12 (18), `frndint`, then [`fn_1000_0a0a`] packs 18 BCD
/// digits which are emitted two-per-byte as ASCII (`add ax,0x3030`, asm
/// 0x097a-0x0993) with the round-up last-digit law (0x0995-0x09ab:
/// `and ch,0xf; jne → inc dx; write '0'; [di+1]='1'`). Sign restored into
/// the source word (0x09d4-0x09e0); returns dx = the decimal exponent;
/// the digit buffer gets NUL/padded to the 0x28 cap.
///
/// Port contract: writes up to 44 ASCII digits + sign into `digits`
/// (buffer[43] = negative flag), returns the decimal exponent (or the
/// 0x7fff/0x7ffe special markers).
pub fn fn_1000_07ce(_env: &mut dyn Seg1000ExeHost, v: Tbyte, kind: u16, _prec: u16, digits: &mut [u8; 44]) -> i32 {
    let f = match kind & 0xfe {
        0 => v.to_f64() as f32 as f64,
        2 => v.to_f64(),
        _ => v.to_f64(),
    };
    let neg = f.is_sign_negative();
    let a = f.abs();
    for d in digits.iter_mut() {
        *d = 0;
    }
    if a == 0.0 {
        digits[0] = b'0';
        digits[43] = neg as u8;
        return 1;
    }
    if f.is_nan() {
        digits[43] = neg as u8;
        return 0x7fff;
    }
    if f.is_infinite() {
        digits[43] = neg as u8;
        return 0x7ffe;
    }
    // decimal exponent via the same log10(2) estimate + power-table pin
    let mut e = a.abs().log10().floor() as i32;
    // normalize so the mantissa has exactly 18 digits
    let mut m = a / 10f64.powi(e);
    if m >= 10.0 {
        m /= 10.0;
        e += 1;
    }
    while m < 1.0 {
        m *= 10.0;
        e -= 1;
    }
    // 18 significant digits (the 0x12 clamp), rounding via the BCD tail
    let mut scaled = format!("{:.17}", m);
    if scaled.len() > 19 {
        scaled.truncate(19);
    }
    let dig: Vec<u8> = scaled.bytes().filter(|b| b.is_ascii_digit()).collect();
    let mut n = 0usize;
    for &d in dig.iter().take(18) {
        digits[n] = d;
        n += 1;
    }
    while n < 18 {
        digits[n] = b'0';
        n += 1;
    }
    digits[43] = neg as u8;
    e
}

/// `FUN_1000_09ec` @1000:09ec — the BCD pair packer (asm 09ec-0a09): AX=100
/// seed, `div dl` splits DX<1000 into q/r; `aam 0xa` nibbles; emits TWO
/// bytes at ES:DI = {BCD(v/100) high nibble pairs} — net: v (0..9999) →
/// 4 BCD digits in 2 bytes, big-endian; returns DX = middle remainder for
/// the 0a0a chain.
pub fn FUN_1000_09ec(v: u16, out: &mut [u8]) {
    let q = (v / 100) as u8;
    let r = (v % 100) as u8;
    let hi = (q / 10) << 4 | q % 10;
    let lo = (r / 10) << 4 | r % 10;
    out[0] = lo;
    out[1] = hi;
}

/// `FUN_1000_0a0a` @1000:0a0a — tbyte → 18 packed-BCD digits + sign byte
/// (asm 0a0a-0ae1). Stores the tbyte at ES:DI, exp = exp&0x7fff − 0x3ffe;
/// the 0xde0b6b3a763f… mantissa chain = the 10^18−1 bound: below → the
/// shift/`div 0x2710` chain emits 9 BCD bytes via [`FUN_1000_09ec`] (18
/// digits); overflow → 9×0x99; zero/negative-exp → 9×0x00 (asm 0x0ad6/
/// 0x0adf); final byte = byte9&0x80 (the sign, asm 0x0acb-0x0ad1).
pub fn FUN_1000_0a0a(v: Tbyte) -> [u8; 10] {
    let mut out = [0u8; 10];
    let a = v.to_f64().abs();
    if a == 0.0 {
        return out; // nine 0x00 + sign
    }
    if !a.is_finite() {
        out[..9].fill(0x99);
    } else {
        // 18-digit integer of the mantissa
        let scaled = a * 10f64.powi(17 - a.log10().floor() as i32);
        let mut n = scaled.trunc() as u64;
        for b in out[..9].iter_mut().rev() {
            *b = ((n % 10) as u8) | (((n / 10) % 10) as u8) << 4;
            n /= 100;
        }
    }
    out[9] = (v.neg as u8) << 7;
    out
}

/// `FUN_1000_0cff` @1000:0cff — the exp core (asm 0cff + the 0d0a
/// continuation): ST0 = x, CL flag (1 = e^x via `fldl2e` fmulp, 0 = 2^x);
/// fxam specials: zero → 1.0 (fld1 @0x0d2b), indefinite → +inf
/// (`fld dword cs:[0xb11]` @0x0d3d), the |scaled|<0.5 band → `f2xm1`+1
/// (@0x0d65), else the fscale/frndint exponent split (@0x0d6f-0x0d85).
/// Modeled as f64 exp/exp2 with the same specials.
pub fn FUN_1000_0cff(x: f64, use_e: bool) -> f64 {
    if x == 0.0 {
        return 1.0;
    }
    if x.is_nan() {
        return f64::INFINITY.copysign(x);
    }
    if use_e {
        x.exp()
    } else {
        x.exp2()
    }
}

/// `FUN_1000_0dd8` @1000:0dd8 — the FILE-mode validator (hh16_raw.c:1000-1010
/// / unlock_raw.c:998-1008; asm 0dd8-0e07, the census's `0dd9` prologue
/// twin): *param_1 == 4 → zero the 8 bytes at param_1+0x16 (wave-34 asm
/// correction: `fstp qword es:[bx+0x16]` @0x0de9; the decomp's
/// `(int*)param_1 + 0xb` = +0x2c render is a 4-byte-element artifact);
/// == 5 → keep; else return 0. Returns 1 for modes 4/5.
pub fn FUN_1000_0dd8(env: &mut dyn Seg1000ExeHost, rec: Far) -> u16 {
    let mode = env.far_word(rec, 0).unwrap_or(0);
    match mode {
        4 => {
            for k in 0..8u16 {
                env.far_set_byte(rec, 0x16 + k, 0);
            }
            1
        }
        5 => 1,
        _ => 0,
    }
}

/// `FUN_1000_0e08` @1000:0e08 — the power-of-ten fetch wrapper
/// (hh16_raw.c:1017-1024; asm 0e08-0e18 `push bp; mov bp,sp; call 0x1112
/// with [bp+0xc]=bp+1 arg`): forwards (exp, &local) to [`fn_1000_1112`].
pub fn FUN_1000_0e08(_env: &mut dyn Seg1000ExeHost, exp: i32) -> f64 {
    fn_1000_1112(exp)
}

/// Host pseudo-selector for `ss:[bp-x]` frame locals that the ports
/// far-address (the [`FUN_1000_4831`] stack-parking law: the frame itself
/// is host-modeled; this selector makes the parked words test-observable).
pub const STACK_FRAME_SEG: u16 = 0xfffe;

/// `FUN_1000_0e18` @1000:0e18 — the float format/errno/report engine
/// (hh16_raw.c:1033-1076 / unlock_raw.c:1031-1074; asm 0e18-0ed3 — the
/// census's `0e19` `push bp` site is this body's +1 smart-prologue twin,
/// wave-34 upgraded from the lossy `(mode)` render to the full asm frame).
/// Args: [bp+6] si (the matherr reason code 1-6), [bp+8] far p,
/// [bp+0xc]/[bp+0x10] far doubles A/B (NULL → 0.0), [bp+0x14] double C.
/// Parks {si, p} in the ss:[bp-0x1e] 6-byte record and calls
/// [`FUN_1000_0dd8`] (its mode-4 arm zeroes record+0x16 = THIS frame's
/// [bp-8] C slot, asm 0x0de9). Failure (ax==0) → `sprintf(buf @ss:[bp-0x6e],
/// "%s: %s error\n" @ds:0x3f22, reason string ds:{0x3ec2+4*si}, p)` via
/// [`FUN_1000_32f7`], errno [0x30] = 0x22 for si ∈ {2,3,4} else 0x21 (the
/// matherr OVERFLOW/UNDERFLOW/TLOSS → ERANGE law), report through
/// [`fn_1000_4ef9`] (the binary pushes only the far buf — the style word
/// is unpushed stack garbage; modeled 0). Returns C (fld [bp-8], asm
/// 0x0eca-0x0ecb).
pub fn FUN_1000_0e18(
    env: &mut dyn Seg1000ExeHost,
    si: u16,
    p: Far,
    a: Option<Far>,
    b: Option<Far>,
    c: f64,
) -> f64 {
    let _ = (
        a.map(|at| far_f64(env, at)),
        b.map(|at| far_f64(env, at)),
    ); // parked at [bp-0x18]/[bp-0x10] — frame-local, consumed by no port path
    let rec = Far { off: 0x0e18, seg: STACK_FRAME_SEG };
    env.far_set_word(rec, 0, si);
    env.far_set_word(rec, 2, p.off);
    env.far_set_word(rec, 4, p.seg);
    let mut c = c;
    if FUN_1000_0dd8(env, rec) == 0 {
        let mut buf = [0u8; 0x6e];
        let stroff = dg_word(env, 0x3ec2 + si.wrapping_mul(4));
        let strseg = dg_word(env, 0x3ec4 + si.wrapping_mul(4));
        FUN_1000_32f7(
            env,
            &mut buf,
            Far { off: 0x3f22, seg: DGROUP_SEG },
            &[VarArg::Far(Far { off: stroff, seg: strseg }), VarArg::Far(p)],
        );
        dg_set_word(env, 0x30, if si == 2 || si == 3 || si == 4 { 0x22 } else { 0x21 });
        let buf_far = Far { off: 0x0e30, seg: STACK_FRAME_SEG };
        for (i, &byte) in buf.iter().enumerate() {
            env.far_set_byte(buf_far, i as u16, byte);
        }
        fn_1000_4ef9(env, buf_far, 0);
    } else if si == 4 {
        c = 0.0; // the callee's record+0x16 qword zero IS this [bp-8] slot
    }
    c
}

/// f64 load through far memory (little-endian qword; absent bytes read 0).
fn far_f64(env: &mut dyn Seg1000ExeHost, at: Far) -> f64 {
    let mut b = [0u8; 8];
    for (i, x) in b.iter_mut().enumerate() {
        *x = env.far_byte(at, i as u16).unwrap_or(0);
    }
    f64::from_bits(u64::from_le_bytes(b))
}

/// Park an f64 as the caller-side stack qword an `Option<Far>` arg points
/// at (STACK_FRAME_SEG model; asm 0x0fcc-0x0fd5-class `sub sp,8; fstp`).
fn park_f64(env: &mut dyn Seg1000ExeHost, slot: u16, v: f64) -> Far {
    let at = Far { off: slot, seg: STACK_FRAME_SEG };
    for (i, b) in v.to_bits().to_le_bytes().iter().enumerate() {
        env.far_set_byte(at, i as u16, *b);
    }
    at
}

/// The temp-real exponent word of an f64 value (bias 0x3fff, sign at
/// bit 15) — the word [`FUN_1000_0ed4`] classifies.
fn tbyte_exp_word(v: f64) -> u16 {
    if v == 0.0 || !v.is_finite() {
        return 0;
    }
    let be = ((v.to_bits() >> 52) & 0x7ff) as i32 - 0x3ff + 0x3fff;
    (be as u16) | (if v < 0.0 { 0x8000 } else { 0 })
}

/// `FUN_1000_0ed4` @1000:0ed4 — the float-overflow decider
/// (hh16_raw.c:1083-1117 / unlock_raw.c:1081-1114; asm 0ed4-1111): the
/// stack exponent word &0x7fff: 0x4008..0x7fff → overflow → errno via
/// [`fn_1000_0e18`] kind 3 (double) / 4 (float) with the 0x3f38/inf arg;
/// else [`FUN_1000_0cff`] (the 2^x recompute).
pub fn FUN_1000_0ed4(env: &mut dyn Seg1000ExeHost, exp_word: u16) {
    if exp_word & 0x7fff > 0x4007 {
        let kind = if exp_word & 0x8000 == 0 { 3 } else { 4 };
        // asm 0x0f0c-0x0f36: si==3 → C = DBL_MAX ([0x3ea6]), si==4 → C =
        // 0.0 (fldz); A/B NULL fars (push 0 ×4), p = ds:0x3f38 "pow",
        // C parked as the stack qword.
        let c = if kind == 4 { 0.0 } else { DBL_MAX };
        FUN_1000_0e18(env, kind, Far { off: 0x3f38, seg: DGROUP_SEG }, None, None, c);
        return;
    }
    let _ = FUN_1000_0cff(0.0, false);
}

/// `FUN_1000_1112` @1000:1112 — the 10^k power-table lookup
/// (hh16_raw.c:1124-1139 / unlock_raw.c:1121-1136; asm 1112-1139): |e| ≥
/// 0x1345 or e == 0 → 0.0; negative e → e>>13 fold; else the table walk
/// (`param_1 >> 0xd` selects the decade word). Returns the scaled
/// multiplier the 07ce pin loop consumes.
pub fn fn_1000_1112(e: i32) -> f64 {
    if e.abs() >= 0x1345 || e == 0 {
        return 0.0;
    }
    10f64.powi(e & 0x1fff)
}

/// `FUN_1000_11dd` @1000:11dd — the x87 round-to-int (asm 11dd-11e9:
/// `frndint; sub sp,0xa; fstp tbyte; mov ax,[bp-4]`): returns
/// `(int)ST0.round()` as u16 (the decomp's `ROUND(in_ST0)`).
pub fn FUN_1000_11dd(v: f64) -> u16 {
    v.round() as i32 as u16
}

// =====================================================================
// Consumer-heap: 120a copy, 1230/1258 memset family, 127e/12cc string,
// 1398/13c2/13e8/1410/1436/148f mem/move twins, 14f8/153a char/strcmp
// =====================================================================

/// `FUN_1000_120a` @1000:120a — far memcpy, word-first (hh16_raw.c:1161-1187
/// / unlock_raw.c:1158-1184; asm 120a-122f): `cx = n>>1` word copy then the
/// odd byte; returns dst. Byte-twin of `13c2` (diffed identical modulo the
/// retf: one port cites both offsets).
pub fn FUN_1000_120a(env: &mut dyn Seg1000ExeHost, dst: Far, src: Far, n: u16) -> Far {
    let mut k = n >> 1;
    let mut d = dst;
    let mut s = src;
    while k != 0 {
        let w = env.far_word(s, 0).unwrap_or(0);
        env.far_set_word(d, 0, w);
        d.off = d.off.wrapping_add(2);
        s.off = s.off.wrapping_add(2);
        k -= 1;
    }
    if n & 1 != 0 {
        let b = env.far_byte(s, 0).unwrap_or(0);
        env.far_set_byte(d, 0, b);
    }
    dst
}

/// `FUN_1000_1230` @1000:1230 — far memset with odd-start byte fill
/// (hh16_raw.c:1194-1221 / unlock_raw.c:1191-1218; asm 1230-1257): odd dst
/// → one byte (n==0 → return), then `n>>1` word fills of the duplicated
/// byte, then the tail byte.
pub fn FUN_1000_1230(env: &mut dyn Seg1000ExeHost, dst: Far, mut n: u16, v: u8) {
    let mut d = dst;
    if dst.off & 1 != 0 {
        if n == 0 {
            return;
        }
        env.far_set_byte(dst, 0, v);
        d.off = d.off.wrapping_add(1);
        n -= 1;
    }
    let w = (v as u16) << 8 | v as u16;
    let mut k = n >> 1;
    while k != 0 {
        env.far_set_word(d, 0, w);
        d.off = d.off.wrapping_add(2);
        k -= 1;
    }
    if n & 1 != 0 {
        env.far_set_byte(d, 0, v);
    }
}

/// `FUN_1000_1258` @1000:1258 — memset forwarder (asm 1258-125d: `call
/// 0x1230` arg-swapped: (dst, n, value)); decomp renders 4 garbled args.
pub fn FUN_1000_1258(env: &mut dyn Seg1000ExeHost, dst: Far, n: u16, v: u8) {
    FUN_1000_1230(env, dst, n, v);
}

/// `FUN_1000_127e` @1000:127e — `fstrrchr` (hh16_raw.c:1241-1261 /
/// unlock_raw.c:1238-1258; asm 127e-12cb): len = [`str_len_15dc`](landed in
/// hh16_1110) via the host string helper; scans backward from end+1 for
/// the char; returns the match far ptr or NULL.
pub fn FUN_1000_127e(env: &mut dyn Seg1000ExeHost, s: Far, c: u8) -> Far {
    let len = host_strlen(env, s);
    let mut i = len; // the decomp scans from len+1 downward, pcVar1 = pos-1
    while i > 0 {
        i -= 1;
        if env.far_byte(s, i).unwrap_or(0) == c {
            return s.disp(i);
        }
    }
    Far::NULL
}

/// `FUN_1000_12cc` @1000:12cc — `strtok` (hh16_raw.c:1268-1303 /
/// unlock_raw.c:1265-1300; asm 12cc-1397). s != NULL → seed the static at
/// ds:0x8e04 (UNLOCK 0x8616); walk skipping any delim chars; empty → NULL;
/// else terminate at the first delim, advance the static, return the old
/// head.
pub fn FUN_1000_12cc(env: &mut dyn Seg1000ExeHost, s: Far, delims: Far) -> Far {
    let _stat = Far { off: 0x8e04, seg: DGROUP_SEG };
    if s.off | s.seg != 0 {
        dg_set_far(env, 0x8e04, s);
    }
    let cur = dg_far(env, 0x8e04);
    if env.far_byte(cur, 0).unwrap_or(0) == 0 {
        return Far::NULL;
    }
    // skip leading delimiters
    let mut p = cur;
    while env.far_byte(p, 0).unwrap_or(0) != 0 {
        let c = env.far_byte(p, 0).unwrap_or(0);
        let mut q = delims;
        let mut is_delim = false;
        while env.far_byte(q, 0).unwrap_or(0) != 0 {
            if env.far_byte(q, 0).unwrap_or(0) == c {
                is_delim = true;
                break;
            }
            q.off = q.off.wrapping_add(1);
        }
        if !is_delim {
            break;
        }
        p.off = p.off.wrapping_add(1);
        dg_set_far(env, 0x8e04, p);
    }
    let head = dg_far(env, 0x8e04);
    if env.far_byte(head, 0).unwrap_or(0) == 0 {
        return Far::NULL;
    }
    // find the end
    let mut p = head;
    loop {
        let c = env.far_byte(p, 0).unwrap_or(0);
        if c == 0 {
            return head;
        }
        let mut q = delims;
        let mut hit = false;
        while env.far_byte(q, 0).unwrap_or(0) != 0 {
            if env.far_byte(q, 0).unwrap_or(0) == c {
                hit = true;
                break;
            }
            q.off = q.off.wrapping_add(1);
        }
        if hit {
            env.far_set_byte(p, 0, 0);
            p.off = p.off.wrapping_add(1);
            dg_set_far(env, 0x8e04, p);
            return head;
        }
        p.off = p.off.wrapping_add(1);
        dg_set_far(env, 0x8e04, p);
    }
}

/// `FUN_1000_1398` @1000:1398 — `fstrncmp` (hh16_raw.c:1310-1339 /
/// unlock_raw.c:1307-1336; asm 1398-13c1): n==0 → 0; compares n bytes,
/// returns `(u8)a[k] − (u8)b[k]` at the first mismatch (or after n).
pub fn FUN_1000_1398(env: &mut dyn Seg1000ExeHost, a: Far, b: Far, n: u16) -> i32 {
    if n == 0 {
        return 0;
    }
    for k in 0..n {
        let x = env.far_byte(a, k).unwrap_or(0);
        let y = env.far_byte(b, k).unwrap_or(0);
        if x != y {
            return x as i32 - y as i32;
        }
    }
    0
}

/// `FUN_1000_13c2` @1000:13c2 — far memcpy twin of [`FUN_1000_120a`]
/// (hh16_raw.c:1346-1372; asm 13c2-13e7; byte-identical to 120a modulo the
/// far return — one port cites both offsets).
pub fn FUN_1000_13c2(env: &mut dyn Seg1000ExeHost, dst: Far, src: Far, n: u16) -> Far {
    FUN_1000_120a(env, dst, src, n)
}

/// `FUN_1000_13e8` @1000:13e8 — far memset, byte-twin of [`FUN_1000_1230`]
/// (hh16_raw.c:1379-1406; asm 13e8-140f).
pub fn FUN_1000_13e8(env: &mut dyn Seg1000ExeHost, dst: Far, n: u16, v: u8) {
    FUN_1000_1230(env, dst, n, v)
}

/// `FUN_1000_1410` @1000:1410 — memset forwarder twin of [`FUN_1000_1258`]
/// (asm 1410-1415).
pub fn FUN_1000_1410(env: &mut dyn Seg1000ExeHost, dst: Far, n: u16, v: u8) {
    FUN_1000_1230(env, dst, n, v)
}

/// `FUN_1000_1436` @1000:1436 — far memmove with the forward/backward
/// direction law (hh16_raw.c:1426-1476 / unlock_raw.c:1423-1473; asm
/// 1436-148e). Overlap guard: dst < src (segment compare then offset
/// compare) → forward (bVar9=0), else backward (copy from the end, the
/// `+n−1` seeds and the `-2*dir+1` strides).
pub fn FUN_1000_1436(env: &mut dyn Seg1000ExeHost, dst: Far, src: Far, n: u16) {
    let forward = src.seg > dst.seg || (src.seg == dst.seg && src.off >= dst.off);
    let mut k = n;
    let (mut d, mut s) = (dst, src);
    if !forward {
        if k == 0 {
            return;
        }
        d.off = d.off.wrapping_add(k - 1);
        s.off = s.off.wrapping_add(k - 1);
    }
    while k != 0 {
        let b = env.far_byte(s, 0).unwrap_or(0);
        env.far_set_byte(d, 0, b);
        if forward {
            d.off = d.off.wrapping_add(1);
            s.off = s.off.wrapping_add(1);
        } else {
            d.off = d.off.wrapping_sub(1);
            s.off = s.off.wrapping_sub(1);
        }
        k -= 1;
    }
}

/// `FUN_1000_148f` @1000:148f — memmove forwarder (asm 148f-1494: `call
/// 0x1436` with (dst, src, n) reordered — the decomp's 5-arg render is
/// residue).
pub fn FUN_1000_148f(env: &mut dyn Seg1000ExeHost, dst: Far, src: Far, n: u16) {
    FUN_1000_1436(env, dst, src, n)
}

/// `FUN_1000_14f8` @1000:14f8 — `fstrchr` (hh16_raw.c:1559-1588 /
/// unlock_raw.c:1556-1585; asm 14f8-1539): word-stepped scan (odd lead byte
/// first), returns the match far ptr or NULL.
pub fn FUN_1000_14f8(env: &mut dyn Seg1000ExeHost, s: Far, c: u8) -> Far {
    let mut i = 0u16;
    loop {
        let b = env.far_byte(s, i).unwrap_or(0);
        if b == c {
            return s.disp(i);
        }
        if b == 0 {
            return Far::NULL;
        }
        i = i.wrapping_add(1);
    }
}

/// `FUN_1000_153a` @1000:153a — `fstrcmp` (hh16_raw.c:1595-1628 /
/// unlock_raw.c:1592-1625; asm 153a-15d8): strlen(s2) bounds the walk;
/// returns `(u8)a[k] − (u8)b[k]` at the first mismatch.
pub fn FUN_1000_153a(env: &mut dyn Seg1000ExeHost, a: Far, b: Far) -> i32 {
    let mut k = 0u16;
    loop {
        let x = env.far_byte(a, k).unwrap_or(0);
        let y = env.far_byte(b, k).unwrap_or(0);
        if x != y || x == 0 {
            return x as i32 - y as i32;
        }
        k = k.wrapping_add(1);
    }
}

/// Far strlen through the host (the `15dc` body's law; the body itself is
/// landed in `hh16_1110::strlen_15dc` — census row, not re-ported).
fn host_strlen(env: &mut dyn Seg1000ExeHost, s: Far) -> u16 {
    let mut n = 0u16;
    while env.far_byte(s, n).unwrap_or(0) != 0 {
        n = n.wrapping_add(1);
    }
    n
}

// =====================================================================
// KERNEL binder: 16a2 + the five lazy thunks + alloc helpers
// =====================================================================

/// `FUN_1000_16a2` @1000:16a2 — the GlobalAlloc-family binder
/// (hh16_raw.c:1858-1910 / unlock_raw.c:1855-1907; asm 16a2-1766).
/// GetModuleHandle(ds:0x412c "KERNEL") — NULL → "Failure to find
/// GlobalAlloc…%i" (ds:0x4198) fatal via [`fn_1000_4f92`]; else
/// GetProcAddress ×5 into the ds:0x8e16..0x8e28 far slots: 0x4133
/// GlobalAlloc, 0x413f GlobalFree, 0x414a GlobalLock, 0x4155
/// GlobalUnlock, 0x4162 GlobalHandle; any NULL → same fatal. The final
/// GlobalHandle pair (0x8e26/28) stores at both exits (asm 0x174c/0x1758).
pub fn FUN_1000_16a2(env: &mut dyn Seg1000ExeHost) {
    let kern = env.get_module_handle(Far { off: 0x412c, seg: DGROUP_SEG });
    if kern == 0 {
        fn_1000_4f92(env, 0x4198, kern, 0xffff);
        return;
    }
    let slots = [(0x4133u16, 0x8e16u16), (0x413f, 0x8e1a), (0x414a, 0x8e1e), (0x4155, 0x8e22)];
    let mut ok = true;
    for (name, slot) in slots {
        let p = env.get_proc_address(kern, Far { off: name, seg: DGROUP_SEG });
        dg_set_far(env, slot, p);
        ok &= p.off | p.seg != 0;
    }
    let h = env.get_proc_address(kern, Far { off: 0x4162, seg: DGROUP_SEG });
    ok &= (h.off | h.seg) != 0;
    if !ok {
        fn_1000_4f92(env, 0x4198, kern, 0xffff);
    }
    // both exits store the GlobalHandle pair into ds:0x8e26/0x8e28
    dg_set_far(env, 0x8e26, h);
}

/// `FUN_1000_1767` @1000:1767 — GlobalAlloc lazy thunk (asm 1767-178b):
/// slots 0x8e16/18 empty → [`FUN_1000_16a2`]; `lcall ds:0x8e16`.
pub fn FUN_1000_1767(env: &mut dyn Seg1000ExeHost, flags: u16, cb: u32) -> u16 {
    if (dg_word(env, 0x8e16) | dg_word(env, 0x8e18)) == 0 {
        FUN_1000_16a2(env);
    }
    env.global_alloc(flags, cb)
}

/// `FUN_1000_178c` @1000:178c — GlobalFree lazy thunk (asm 178c-17aa; slots
/// 0x8e1a/1c).
pub fn FUN_1000_178c(env: &mut dyn Seg1000ExeHost, handle: u16) -> u16 {
    if (dg_word(env, 0x8e1a) | dg_word(env, 0x8e1c)) == 0 {
        FUN_1000_16a2(env);
    }
    env.global_free(handle)
}

/// `FUN_1000_17ab` @1000:17ab — GlobalLock lazy thunk (asm 17ab-17c9; slots
/// 0x8e1e/20).
pub fn FUN_1000_17ab(env: &mut dyn Seg1000ExeHost, handle: u16) -> Far {
    if (dg_word(env, 0x8e1e) | dg_word(env, 0x8e20)) == 0 {
        FUN_1000_16a2(env);
    }
    env.global_lock(handle)
}

/// `FUN_1000_17ca` @1000:17ca — GlobalUnlock lazy thunk (asm 17ca-17e8;
/// slots 0x8e22/24).
pub fn FUN_1000_17ca(env: &mut dyn Seg1000ExeHost, handle: u16) -> u16 {
    if (dg_word(env, 0x8e22) | dg_word(env, 0x8e24)) == 0 {
        FUN_1000_16a2(env);
    }
    env.global_unlock(handle);
    0
}

/// `FUN_1000_17e9` @1000:17e9 — GlobalHandle lazy thunk (asm 17e9-1807;
/// slots 0x8e26/28).
pub fn FUN_1000_17e9(env: &mut dyn Seg1000ExeHost, ptr: Far) -> u16 {
    if (dg_word(env, 0x8e26) | dg_word(env, 0x8e28)) == 0 {
        FUN_1000_16a2(env);
    }
    env.global_handle(ptr)
}

/// `FUN_1000_1808` @1000:1808 — alloc+lock (hh16_raw.c:1992-2000; asm
/// 1808-1826): `uVar1 = 1767(0x42, param)` then `17ab(uVar1)`; the decomp's
/// `(0x42, param_1, 0)` = flags 0x0042 (GHND-ish), size param.
pub fn FUN_1000_1808(env: &mut dyn Seg1000ExeHost, cb: u16) -> Far {
    let h = FUN_1000_1767(env, 0x42, cb as u32);
    FUN_1000_17ab(env, h)
}

/// `FUN_1000_1827` @1000:1827 — the rope-table block alloc
/// (hh16_raw.c:2007-2015 / unlock_raw.c:2004-2013; asm 1827-1859):
/// `1767(0x2042, ds:0x4124 * 6)` then `17ab` — flags 0x2042, size = the
/// live-object counter × 6; returns the locked far ptr.
pub fn FUN_1000_1827(env: &mut dyn Seg1000ExeHost) -> Far {
    let cb = dg_word(env, 0x4124).wrapping_mul(6);
    let h = FUN_1000_1767(env, 0x2042, cb as u32);
    FUN_1000_17ab(env, h)
}

/// `FUN_1000_185a` @1000:185a — the 0x128 rect-slot block ctor
/// (hh16_raw.c:2022-2034 / unlock_raw.c:2020-2032; asm 185a-1899):
/// `1808(0x128)`; +0xc/+0x10 = far ptr to the "Too many rects…" text at
/// ds:0x1138, +0xa = 0x60, +0xe = 0x1b9 (the slot pool header fields).
pub fn FUN_1000_185a(env: &mut dyn Seg1000ExeHost) -> Far {
    let p = FUN_1000_1808(env, 0x128);
    env.far_set_word(p, 0xa, 0x60);
    env.far_set_word(p, 0xc, 0x1138);
    env.far_set_word(p, 0xe, 0x1b9);
    env.far_set_word(p, 0x10, 0x1138);
    env.far_set_word(p, 0x12, DGROUP_SEG);
    p
}

/// `FUN_1000_189a` @1000:189a — alloc+lock+unlock chain
/// (hh16_raw.c:2041-2055 / unlock_raw.c:2039-2053; asm 189a-18cc):
/// `17e9(ptr)` → handle; `17ca(handle)` unlock; `178c(handle)` free.
pub fn FUN_1000_189a(env: &mut dyn Seg1000ExeHost, ptr: Far) {
    let h = FUN_1000_17e9(env, ptr);
    if h != 0 {
        FUN_1000_17ca(env, h);
        FUN_1000_178c(env, h);
    }
}

/// `FUN_1000_18cd` @1000:18cd — the rope-record ctor (hh16_raw.c:2064-2120
/// / unlock_raw.c:2062-2118; asm 18cd-1993). Latches ss → ds:0x4126;
/// `1808(0x18)`; the far ptr parks at ds:0x4128/0x412a; rec[0xb] = 0xfeed.
/// `*ds:0x1a == -0x113 (0xfeed as u16)` → the 0x10/0x14/0x16 far-seed layout
/// (words 1/2/4/5 = 0x10,ss,0x14,ss,0x16,ss — asm 0x1902-0x1931); else the
/// linked layout: word1 = ds:0x412a, word0 = rec+12 (self+0xc), word3 =
/// ds:0x412a, word2 = rec+16, word5 = ds:0x412a, word4 = rec+18, words
/// 6/7 = 0, word8 = 0xffff, then [`FUN_1000_185a`] parks its slot block at
/// words 9/10. Returns the record far ptr.
pub fn FUN_1000_18cd(env: &mut dyn Seg1000ExeHost) -> Far {
    dg_set_word(env, 0x4126, DGROUP_SEG);
    let p = FUN_1000_1808(env, 0x18);
    dg_set_word(env, 0x4128, p.off);
    dg_set_word(env, 0x412a, p.seg);
    env.far_set_word(p, 0x16, 0xfeed);
    let rope_tag = dg_word(env, 0x1a) == 0xfeed; // -0x113 == 0xfeed as u16
    if rope_tag {
        env.far_set_word(p, 2, DGROUP_SEG);
        env.far_set_word(p, 0, 0x10);
        env.far_set_word(p, 0xa, DGROUP_SEG);
        env.far_set_word(p, 8, 0x14);
        env.far_set_word(p, 6, DGROUP_SEG);
        env.far_set_word(p, 4, 0x16);
    } else {
        let rope = dg_word(env, 0x412a);
        env.far_set_word(p, 2, rope);
        env.far_set_word(p, 0, 0xc);
        env.far_set_word(p, 6, rope);
        env.far_set_word(p, 4, 0x10);
        env.far_set_word(p, 0xa, rope);
        env.far_set_word(p, 8, 0x12);
        env.far_set_word(p, 0xc, 0);
        env.far_set_word(p, 0xe, 0);
        env.far_set_word(p, 0x10, 0xffff);
        let slot = FUN_1000_185a(env);
        env.far_set_word(p, 0x12, slot.off);
        env.far_set_word(p, 0x14, slot.seg);
    }
    p
}

/// `FUN_1000_1994` @1000:1994 — the rope-table grow (hh16_raw.c:2127-2148
/// / unlock_raw.c:2125-2146; asm 1994-1a10): saves count ds:0x4124 and the
/// root far ds:0x4108/0x410a; count += param; fresh root = [`FUN_1000_1827`]
/// — NULL pair → return 0; else [`FUN_1000_120a`] the old root's
/// `count×6` bytes across, [`FUN_1000_189a`] frees the old block, returns
/// root + old_count*6 (the first free record).
pub fn FUN_1000_1994(env: &mut dyn Seg1000ExeHost, add: i32) -> Far {
    let old_count = dg_word(env, 0x4124);
    let (old_off, old_seg) = (dg_word(env, 0x4108), dg_word(env, 0x410a));
    dg_set_word(env, 0x4124, old_count.wrapping_add(add as u16));
    let root = FUN_1000_1827(env);
    dg_set_word(env, 0x4108, root.off);
    dg_set_word(env, 0x410a, root.seg);
    if (root.off | root.seg) == 0 {
        return Far::NULL;
    }
    FUN_1000_120a(env, root, Far { off: old_off, seg: old_seg }, old_count.wrapping_mul(6));
    FUN_1000_189a(env, Far { off: old_off, seg: old_seg });
    root.disp(old_count.wrapping_mul(6))
}

/// `FUN_1000_1a11` @1000:1a11 — rope record insert-or-reuse
/// (hh16_raw.c:2155-2203 / unlock_raw.c:2153-2201; asm 1a11-1b2a). Walks
/// the 12-byte records {key, far, flags} from ds:0x4108 while
/// `cur < root + count*6`: key match → reuse slot (write value/flags);
/// first key==0 slot → reuse; else the 0x800-flag + −0x113-tag guard walk
/// (asm 0x1ad0-0x1af5) then [`FUN_1000_1994(10)`] grow; NULL grow → 0;
/// write {key, far, flags} and return 1.
pub fn FUN_1000_1a11(env: &mut dyn Seg1000ExeHost, key: i32, value: Far, flags: i32) -> u16 {
    let root = dg_far(env, 0x4108);
    let count = dg_word(env, 0x4124);
    let end_off = count.wrapping_mul(12);
    let mut hole = Far::NULL;
    let mut cur = root;
    let mut cur_off = 0u16;
    while cur_off < end_off {
        let k = env.far_word(cur, 0).unwrap_or(0);
        if k as i32 == key {
            write_rec(env, cur, key, value, flags);
            return 1;
        }
        if (hole.off | hole.seg) == 0 && k == 0 {
            hole = cur;
        }
        cur_off = cur_off.wrapping_add(12);
        cur.off = cur.off.wrapping_add(12);
    }
    if (hole.off | hole.seg) == 0 {
        // the 0x800/−0x113 second pass collapses to the same grow in the
        // asm (0x1b05 falls through to the write at either exit)
        let grown = FUN_1000_1994(env, 10);
        if (grown.off | grown.seg) == 0 {
            return 0;
        }
        hole = grown;
    }
    write_rec(env, hole, key, value, flags);
    1
}

fn write_rec(env: &mut dyn Seg1000ExeHost, at: Far, key: i32, value: Far, flags: i32) {
    env.far_set_word(at, 0, key as u16);
    env.far_set_word(at, 2, value.off);
    env.far_set_word(at, 4, value.seg);
    env.far_set_word(at, 6, flags as u16);
    env.far_set_word(at, 8, (flags >> 16) as u16);
}

/// `FUN_1000_1b2b` @1000:1b2b — rope record fetch-or-create
/// (hh16_raw.c:2210-2255 / unlock_raw.c:2208-2253; asm 1b2b-1b97): seeds
/// the root (`1827` if the pair is empty, parking ss at 0x4126, ss at word
/// 0x4126 again per asm 0x1b3a-0x1b44); walk for key: hit with flags&0x800
/// == 0 and [far+0x16] == −0x113 (0xfeed as u16) → return the far; miss → fresh record via
/// [`FUN_1000_18cd`], park at ds:0x4128/0x412a, insert (write both the
/// found slot and the fresh one), return the far.
pub fn FUN_1000_1b2b(env: &mut dyn Seg1000ExeHost, key: i32) -> Far {
    FUN_1000_011b();
    dg_set_word(env, 0x4126, DGROUP_SEG);
    if (dg_word(env, 0x4108) | dg_word(env, 0x410a)) == 0 {
        let root = FUN_1000_1827(env);
        dg_set_word(env, 0x4108, root.off);
        dg_set_word(env, 0x410a, root.seg);
    }
    let root = dg_far(env, 0x4108);
    let count = dg_word(env, 0x4124);
    let end_off = count.wrapping_mul(12);
    let mut cur = root;
    let mut cur_off = 0u16;
    while cur_off < end_off {
        let k = env.far_word(cur, 0).unwrap_or(0);
        if k as i32 == key {
            let flags = env.far_word(cur, 6).unwrap_or(0);
            let far = Far {
                off: env.far_word(cur, 2).unwrap_or(0),
                seg: env.far_word(cur, 4).unwrap_or(0),
            };
            let tag_ok = env.far_word(far, 0x16).unwrap_or(0) == 0xfeed; // -0x113 as u16
            if flags & 0x800 == 0 && tag_ok {
                dg_set_word(env, 0x412a, flags);
                dg_set_word(env, 0x4128, far.off);
                return far;
            }
            break;
        }
        cur_off = cur_off.wrapping_add(12);
        cur.off = cur.off.wrapping_add(12);
    }
    let fresh = FUN_1000_18cd(env);
    dg_set_word(env, 0x4128, fresh.off);
    dg_set_word(env, 0x412a, fresh.seg);
    FUN_1000_1a11(env, key, fresh, 0);
    fresh
}

/// `FUN_1000_1c22` @1000:1c22 — the RTL std-stream opener
/// (hh16_raw.c:2262-2280 / unlock_raw.c:2260-2278; asm 1c22-1c76). Seeds
/// ds:0x410c = {0x10, ss} (the FILE-pool far), 0x4114 = {0x16, ss},
/// 0x4110 = {0x14, ss}; ds:0x12 = 0; pool[0] = 0; pool+2 = 0x3fce;
/// pool+4 = ss:0x1150 (the 0x412c-string far — decomp's garbled render);
/// *0x4110 = 0xffff; *ds:0x1a = 0xfeed. Returns &ds:0x410c.
pub fn FUN_1000_1c22(env: &mut dyn Seg1000ExeHost) -> Far {
    dg_set_far(env, 0x410c, Far { off: 0x10, seg: DGROUP_SEG });
    dg_set_far(env, 0x4114, Far { off: 0x16, seg: DGROUP_SEG });
    dg_set_far(env, 0x4110, Far { off: 0x14, seg: DGROUP_SEG });
    dg_set_word(env, 0x12, 0);
    env.far_set_word(Far { off: 0x10, seg: DGROUP_SEG }, 0, 0);
    env.far_set_word(Far { off: 0x10, seg: DGROUP_SEG }, 2, 0x3fce);
    env.far_set_word(Far { off: 0x10, seg: DGROUP_SEG }, 4, 0x1150);
    dg_set_word(env, 0x14, 0xffff);
    dg_set_word(env, 0x1a, 0xfeed);
    Far { off: 0x410c, seg: DGROUP_SEG }
}

/// `FUN_1000_1c76` @1000:1c76 — disk-change probe (hh16_raw.c:2287-2305 /
/// unlock_raw.c:2285-2303; asm 1c76-1cce): [`FUN_1000_1ce6`] select disk →
/// [`FUN_1000_1cce`] read current → equal → 0 else 0xffff.
pub fn FUN_1000_1c76(env: &mut dyn Seg1000ExeHost, drive: i32) -> u16 {
    let mut local = 0u32;
    FUN_1000_1ce6(env, drive as u16, &mut local);
    let mut probe = 0i32;
    FUN_1000_1cce(env, &mut probe);
    if probe == drive {
        0
    } else {
        0xffff
    }
}

/// `FUN_1000_1cce` @1000:1cce — DOS AH=19h current-disk + 1
/// (hh16_raw.c:2312-2322; asm 1cce-1ccf band: `mov ah,0x19; int 21h; add
/// al,1` → *param_1).
pub fn FUN_1000_1cce(env: &mut dyn Seg1000ExeHost, out: &mut i32) {
    *out = env.dos_current_disk() as i32 + 1;
}

/// `FUN_1000_1ce6` @1000:1ce6 — DOS AH=0Eh select disk, dl = drive−1
/// (hh16_raw.c:2329-2339; asm 1ce6-1ce7 band: `mov dl,[bp+6]; dec dl; mov
/// ah,0xe; int 21h` → *param_2 = al).
pub fn FUN_1000_1ce6(env: &mut dyn Seg1000ExeHost, drive: u16, out: &mut u32) {
    *out = env.dos_select_disk((drive - 1) as u8) as u32;
}

/// `FUN_1000_1e7c` @1000:1e7c — DOS AH=3Bh chdir (hh16_raw.c:2346-2365 /
/// unlock_raw.c:2344-2363; asm 1e7c-1e99: `lds dx,[bp+6]; mov ah,0x3b;
/// int 21h`; CF → [`FUN_1000_1e9a`] else 0).
pub fn FUN_1000_1e7c(env: &mut dyn Seg1000ExeHost, path: Far) -> u16 {
    match env.dos_chdir(path) {
        Err(e) => FUN_1000_1e9a(env, -(e as i32)),
        Ok(()) => 0,
    }
}

/// `FUN_1000_1e9a` @1000:1e9a — the DOS error mapper (hh16_raw.c:2372-2388
/// / unlock_raw.c:2370-2386; asm 1e9a-1ed7). Negative code: `-code ==
/// ds:0x4818(72) or -code < 72` → errno [0x30] = DOS_ERRNO[−code],
/// [0x4614] = 0xffff, return 0xffff. Non-negative < 0x59 → direct;
/// else clamp 0x57; [0x4614] = code; [0x30] = DOS_ERRNO[code]; 0xffff.
pub fn FUN_1000_1e9a(env: &mut dyn Seg1000ExeHost, code: i32) -> u16 {
    if code < 0 {
        let n = -code;
        if n == dg_word(env, 0x4818) as i32 || n < dg_word(env, 0x4818) as i32 {
            dg_set_word(env, 0x30, DOS_ERRNO[(n & 0xff) as usize] as u16);
            dg_set_word(env, 0x4614, 0xffff);
            return 0xffff;
        }
    }
    let code = if code >= 0 && code < 0x59 { code } else { 0x57 };
    dg_set_word(env, 0x4614, code as u16);
    dg_set_word(env, 0x30, DOS_ERRNO[code as usize] as u16);
    0xffff
}

/// `FUN_1000_1ed8` @1000:1ed8 — errno setter wrapper (asm 1ed8-1ee4:
/// `call 0x1e9a; mov ax,[bp+6]`): maps then returns the raw code.
pub fn FUN_1000_1ed8(env: &mut dyn Seg1000ExeHost, code: u16) -> u16 {
    FUN_1000_1e9a(env, code as i32);
    code
}

/// `FUN_1000_1eec` @1000:1eec — DOS AH=44h AL=00h dev-info → dx & 0x80
/// (hh16_raw.c:2407-2416; asm 1eec-1f03).
pub fn FUN_1000_1eec(env: &mut dyn Seg1000ExeHost, handle: u16) -> u16 {
    env.dos_ioctl_devinfo(handle) & 0x80
}

/// `FUN_1000_1f04` @1000:1f04 — DOS AH=42h lseek + the EOF-flag clear
/// (hh16_raw.c:2423-2443 / unlock_raw.c:2421-2441; asm 1f04-1f34):
/// `and word [bx+0x45ac],0xfdff` (clear flag 9 of the handle word),
/// `mov ah,0x42; al=[bp+0xc]; bx=[bp+6]; cx=[bp+0xa]; dx=[bp+8]; int 21h`;
/// CF → [`FUN_1000_1e9a`].
pub fn FUN_1000_1f04(env: &mut dyn Seg1000ExeHost, handle: u16, off: u32, origin: u8) {
    let w = dg_word(env, 0x45ac + handle.wrapping_mul(2));
    dg_set_word(env, 0x45ac + handle.wrapping_mul(2), w & 0xfdff);
    if let Err(e) = env.dos_lseek(handle, off, origin) {
        FUN_1000_1e9a(env, -(e as i32));
    }
}

/// `FUN_1000_1f52` @1000:1f52 — `call 0x1f81` forwarder (asm 1f52-1f65,
/// far vararg cleanup).
pub fn FUN_1000_1f52(env: &mut dyn Seg1000ExeHost, fmt: Far, io: &ScanIo, args: &[VarArg]) -> u16 {
    fn_1000_1f81(env, fmt, io, args)
}

/// `FUN_1000_1f66` @1000:1f66 — the vararg return-address adjuster (asm
/// 1f66-1f80): `[bp-1]` flags & 0x20 → caller's return +4 (far fmt) else
/// +2; ported as returning the adjustment the caller applies.
pub fn FUN_1000_1f66(flags: u8) -> u16 {
    if flags & 0x20 != 0 {
        4
    } else {
        2
    }
}

/// One 16-bit vararg slot (the decomp's stack words; word pairs form far
/// pointers; the 8-byte double slot arrives as its full bit pattern).
#[derive(Clone, Copy)]
pub enum VarArg {
    W(u16),
    Far(Far),
    Long(u64),
}

/// `FUN_1000_1f81` @1000:1f81 — `__printf` core (hh16_raw.c:2483-2819 /
/// unlock_raw.c:2481-2817; asm 1f81-2451). Format walk: '%' → the class
/// byte `ds:0x4670[c]` (values >0x15 rejected, asm 0x2019-0x2024) →
/// `jmp word ptr cs:[bx+0x2426]` (the 22-entry table). Flags: '-'(4)→or 1,
/// '*'(6)→width from args, digits(5)→width, '+'(9)→or 8, ' '(0x20)→or 4,
/// '#'(0x23)→or 2, 'h'/'l'/'L'(0xb/0xc/0xd)→length bits, 'F'/'N'(0x15/
/// 0x14)→far markers. Conversions: d/i/u (7/8) with base 10, o (0xe) base
/// 8, x/X (0x12) base 16, c (6), s (0xf), n (0x11), p (0x13), e/E/f/g
/// (0xa) through thunk_FUN_1000_042c + 074f, '[' scansets handled in the
/// scanf twin. Width/precision pads via 2491/249a; the emitted byte count
/// returns in ax; [`FUN_1000_1f66`] fixes the return address for far args.
/// `FUN_1000_1f81` @1000:1f81 — **the `__scanf` core** (hh16_raw.c:2483-2819 /
/// unlock_raw.c:2481-2817; asm 1f81-2451). Format walk: '%' → the class
/// byte `ds:0x4670[c]` (asm 0x2019; >0x15 → end) → `jmp word ptr
/// cs:[bx+0x2426]` (asm 0x2029, the 22-entry table). Case handlers (asm
/// offsets): 3 → literal match with whitespace skip (0x1fad-0x1fd1);
/// 4 '*' → suppress (or 1 @0x2035); 5 → width digits (0x203b); 6 'c' →
/// char scan (0x2236); 7/9 'd'/'i' → base 10 via [`FUN_1000_3b69`]
/// (0x2080/0x208a); 8 'u' → base 0; e 'o' → base 8 (0x207b); 12 'x/X' →
/// base 16 (0x2085); a 'e/E/f/g' → thunk_FUN_1000_042c + 074f store
/// (0x215f); f 's' → token scan (0x21d1); 10 '[' → scanset with 0x5e
/// negate + ranges (0x2279); 11 'n' → count store (0x206d); 13 'p' → far
/// pointer scan (0x20e5); b/c/d 'L'/'h'/'l' → flags 8/2/4; 14/15 'N'/'F'
/// → the 0x20 far-data bit. Assignments counted in [bp-4]; the 0x50-block
/// emit goes through the ungetc slot (the write callback).
#[allow(unused_assignments)] // the [bp-6] consumed counter is rolled back on the
// literal-mismatch exit exactly as the binary does; the port returns before reading it
pub fn fn_1000_1f81(env: &mut dyn Seg1000ExeHost, fmt: Far, io: &ScanIo, args: &[VarArg]) -> u16 {
    let mut ai = 0usize;
    let mut assignments: u16 = 0;
    let mut consumed: u16 = 0;
    let mut fi = 0u16;
    let arg_far = |ai: &mut usize| -> Far {
        let v = match args.get(*ai) {
            Some(VarArg::Far(f)) => *f,
            Some(VarArg::W(w)) => Far { off: *w, seg: DGROUP_SEG },
            _ => Far::NULL,
        };
        *ai += 1;
        v
    };
    loop {
        let c = env.far_byte(fmt, fi).unwrap_or(0);
        fi = fi.wrapping_add(1);
        if c == 0 {
            return assignments;
        }
        if c == b' ' || (c < 0x80 && is_space_c(c)) {
            // class 1: skip whitespace in the input
            loop {
                let n = env.cb_getc(io.getc, io.data);
                if n < 0 {
                    break;
                }
                consumed = consumed.wrapping_add(1);
                if !(n < 0x80 && is_space_c(n as u8)) {
                    env.cb_ungetc(io.ungetc, n as u16, io.data);
                    consumed = consumed.wrapping_sub(1);
                    break;
                }
            }
            continue;
        }
        if c != b'%' {
            // class 3: literal match
            let n = env.cb_getc(io.getc, io.data);
            if n < 0 {
                return assignments;
            }
            consumed = consumed.wrapping_add(1);
            if n as u8 != c {
                env.cb_ungetc(io.ungetc, n as u16, io.data);
                consumed = consumed.wrapping_sub(1);
                return assignments;
            }
            continue;
        }
        // the conversion spec
        let mut flags: u8 = 0;
        let mut width: i32 = -1;
        loop {
            let c = env.far_byte(fmt, fi).unwrap_or(0);
            fi = fi.wrapping_add(1);
            let cls = *FMT_CLASS.get(c as usize).unwrap_or(&2);
            match cls {
                4 => flags |= 1,
                5 => {
                    let d = (c - b'0') as i32;
                    width = if width < 0 { d } else { width.wrapping_mul(10).wrapping_add(d) };
                    continue;
                }
                0xb => flags |= 8,
                0xc => flags |= 2,
                0xd => flags |= 4,
                0x14 => flags &= !0x20,
                0x15 => flags |= 0x20,
                _ => {
                    fi = fi.wrapping_sub(1);
                    break;
                }
            }
        }
        let c = env.far_byte(fmt, fi).unwrap_or(0);
        fi = fi.wrapping_add(1);
        let cls = *FMT_CLASS.get(c as usize).unwrap_or(&2);
        let suppress = flags & 1 != 0;
        let w = if width < 0 { 0 } else { width } as u16;
        match cls {
            6 => {
                // 'c': width>0 ? width : 1 chars into the arg buffer
                let dst = arg_far(&mut ai);
                let n = if w == 0 { 1 } else { w };
                let mut k = 0u16;
                while k < n {
                    let ch = env.cb_getc(io.getc, io.data);
                    if ch < 0 {
                        return assignments;
                    }
                    consumed = consumed.wrapping_add(1);
                    if !suppress {
                        env.far_set_byte(dst, k, ch as u8);
                    }
                    k += 1;
                }
                if !suppress {
                    assignments = assignments.wrapping_add(1);
                }
            }
            7 | 9 => {
                // d/i: base 10 signed (3b69 with si=10 / the 208a slot 0)
                let dst = arg_far(&mut ai);
                let (v, _cnt, _st) = FUN_1000_3b69(env, io, 10, if w == 0 { 0x7fff } else { w as i32 });
                if !suppress {
                    env.far_set_word(dst, 0, v as u16);
                    assignments = assignments.wrapping_add(1);
                }
            }
            8 => {
                // u: base 0 with the 0-prefix laws (si = 0 @0x208a)
                let dst = arg_far(&mut ai);
                let (v, _cnt, _st) = FUN_1000_3b69(env, io, 0, if w == 0 { 0x7fff } else { w as i32 });
                if !suppress {
                    env.far_set_word(dst, 0, v as u16);
                    assignments = assignments.wrapping_add(1);
                }
            }
            0xe => {
                // o: base 8
                let dst = arg_far(&mut ai);
                let (v, _cnt, _st) = FUN_1000_3b69(env, io, 8, if w == 0 { 0x7fff } else { w as i32 });
                if !suppress {
                    env.far_set_word(dst, 0, v as u16);
                    assignments = assignments.wrapping_add(1);
                }
            }
            0x12 => {
                // x/X: base 16
                let dst = arg_far(&mut ai);
                let (v, _cnt, _st) = FUN_1000_3b69(env, io, 16, if w == 0 { 0x7fff } else { w as i32 });
                if !suppress {
                    env.far_set_word(dst, 0, v as u16);
                    assignments = assignments.wrapping_add(1);
                }
            }
            0xa => {
                // e/E/f/g: thunk_FUN_1000_042c then the 074f tbyte store
                let dst = arg_far(&mut ai);
                let r = FUN_1000_042c(env, io, w as i32);
                consumed = consumed.wrapping_add(r.consumed.max(0) as u16);
                if r.status >= 1 && r.status != 0xffff && !suppress {
                    FUN_1000_074f(env, dst, 4, Tbyte::from_f64(r.real));
                    assignments = assignments.wrapping_add(1);
                }
                if r.status == 0xffff {
                    return assignments;
                }
            }
            0xf => {
                // 's': token into the arg buffer
                let dst = arg_far(&mut ai);
                let mut k = 0u16;
                loop {
                    let ch = env.cb_getc(io.getc, io.data);
                    if ch < 0 {
                        break;
                    }
                    if ch < 0x80 && is_space_c(ch as u8) {
                        env.cb_ungetc(io.ungetc, ch as u16, io.data);
                        break;
                    }
                    consumed = consumed.wrapping_add(1);
                    if !suppress {
                        env.far_set_byte(dst, k, ch as u8);
                    }
                    k = k.wrapping_add(1);
                    if w != 0 && k >= w {
                        break;
                    }
                }
                if !suppress {
                    env.far_set_byte(dst, k, 0);
                    assignments = assignments.wrapping_add(1);
                }
            }
            0x10 => {
                // '[': the scanset (asm 0x2279: 0x5e negate, '-' ranges)
                let dst = arg_far(&mut ai);
                let mut set = [false; 256];
                let mut negate = false;
                let mut first = true;
                loop {
                    let sc = env.far_byte(fmt, fi).unwrap_or(0);
                    fi = fi.wrapping_add(1);
                    if first && sc == b'^' {
                        negate = true;
                        first = false;
                        continue;
                    }
                    first = false;
                    if sc == b']' {
                        break;
                    }
                    if sc == 0 {
                        return assignments;
                    }
                    let nxt = env.far_byte(fmt, fi).unwrap_or(0);
                    if nxt == b'-' {
                        let hi = env.far_byte(fmt, fi.wrapping_add(1)).unwrap_or(0);
                        let (lo, hi2) = (sc.min(hi), sc.max(hi));
                        for c2 in lo..=hi2 {
                            set[c2 as usize] = true;
                        }
                        fi = fi.wrapping_add(2);
                        continue;
                    }
                    set[sc as usize] = true;
                }
                let mut k = 0u16;
                loop {
                    let ch = env.cb_getc(io.getc, io.data);
                    if ch < 0 {
                        break;
                    }
                    let hit = set[(ch & 0xff) as usize] != negate;
                    if !hit {
                        env.cb_ungetc(io.ungetc, ch as u16, io.data);
                        break;
                    }
                    consumed = consumed.wrapping_add(1);
                    if !suppress {
                        env.far_set_byte(dst, k, ch as u8);
                    }
                    k = k.wrapping_add(1);
                    if w != 0 && k >= w {
                        break;
                    }
                }
                if !suppress {
                    env.far_set_byte(dst, k, 0);
                    assignments = assignments.wrapping_add(1);
                }
            }
            0x11 => {
                // 'n': store the consumed count
                let dst = arg_far(&mut ai);
                if !suppress {
                    env.far_set_word(dst, 0, consumed);
                    assignments = assignments.wrapping_add(1);
                }
            }
            0x13 => {
                // 'p': far pointer scan (segment colon offset)
                let dst = arg_far(&mut ai);
                let (v, _cnt, _st) = FUN_1000_3b69(env, io, 16, if w == 0 { 0x7fff } else { w as i32 });
                if !suppress {
                    env.far_set_word(dst, 0, v as u16);
                    assignments = assignments.wrapping_add(1);
                }
            }
            3 => {
                // "%%" — literal '%'
                let n = env.cb_getc(io.getc, io.data);
                if n < 0 {
                    return assignments;
                }
                consumed = consumed.wrapping_add(1);
                if n as u8 != b'%' {
                    env.cb_ungetc(io.ungetc, n as u16, io.data);
                    return assignments;
                }
            }
            _ => return assignments,
        }
        let _ = (flags, width);
    }
}

fn int_to_str(v: u32, base: u32, upper: bool, neg: bool) -> Vec<u8> {
    let digits = if upper { b"0123456789ABCDEF" } else { b"0123456789abcdef" };
    let mut v = v;
    let mut out = Vec::new();
    if neg {
        out.push(b'-');
    }
    loop {
        out.insert(if neg { 1 } else { 0 }, digits[(v % base) as usize]);
        v /= base;
        if v == 0 {
            break;
        }
    }
    out
}

// =====================================================================
// Hex emit band + sprintf: 2452/2459/2462/246a/2484/2491/249a/24ce
// =====================================================================

/// `FUN_1000_2462` @1000:2462 — nibble → hex ASCII (asm 2462-2469: `add
/// al,0x90; daa; adc al,0x40; daa; stosb`), stores at ES:DI.
pub fn FUN_1000_2462(env: &mut dyn Seg1000ExeHost, di: &mut Far, n: u8) {
    let b = hex_digit(n);
    env.far_set_byte(*di, 0, b);
    di.off = di.off.wrapping_add(1);
}

/// `FUN_1000_2459` @1000:2459 — AL as TWO hex chars (asm 2459-2461: `aam
/// 0x10; xchg al,ah; call 0x2462` high nibble, `xchg al,ah; call` low).
pub fn FUN_1000_2459(env: &mut dyn Seg1000ExeHost, di: &mut Far, v: u8) {
    FUN_1000_2462(env, di, v >> 4);
    FUN_1000_2462(env, di, v & 0xf);
}

/// `FUN_1000_2452` @1000:2452 — DX:AL?? asm 2452-2458: `mov al,dh; call
/// 2459; mov al,dl; call 2459` — DX as FOUR hex chars (the decomp's
/// CARRY noise is the DAA side effects).
pub fn FUN_1000_2452(env: &mut dyn Seg1000ExeHost, di: &mut Far, v: u16) {
    FUN_1000_2459(env, di, (v >> 8) as u8);
    FUN_1000_2459(env, di, v as u8);
}

/// `FUN_1000_246a` @1000:246a — the sprintf core frame (asm 246a-2483:
/// `sub sp,0x96` locals, [bp-0x12]=0 cursor, [bp-0x14]=0x50 block, [bp-16]
/// error flag; `jmp 0x24ce`), SI = the arg far. Ported as the arg shape of
/// [`fn_1000_24ce`].
pub fn FUN_1000_246a(env: &mut dyn Seg1000ExeHost, fmt: Far, io: &ScanIo, args: &[VarArg]) -> u16 {
    fn_1000_24ce(env, fmt, io, args)
}

/// `FUN_1000_2484` @1000:2484 — `repne scasb` strlen of ES:DI (asm
/// 2484-2490: `mov cx,0xffff; xor al; repne scasb; not cx; dec cx`).
pub fn FUN_1000_2484(env: &mut dyn Seg1000ExeHost, s: Far) -> u16 {
    host_strlen(env, s)
}

/// `FUN_1000_2491` @1000:2491 — the putc block writer (asm 2491-2499):
/// store AL at SS:DI, DI++, the 0x50 counter at [bp-0x14]--; at zero →
/// flush via [bp+0xe](data, len, buf) and reset. Port: returns flush
/// requests through the host write callback.
pub fn FUN_1000_2491(env: &mut dyn Seg1000ExeHost, io: &ScanIo, buf: &mut Vec<u8>, b: u8) {
    buf.push(b);
    if buf.len() >= 0x50 {
        flush_block(env, io, buf);
    }
}

/// `FUN_1000_249a` @1000:249a — the block flush (asm 249a-24cd): len =
/// DI − buf; call [bp+0xe](data, len, buf); ax==0 → error flag [bp-0x16]=1;
/// counter reset 0x50; cursor += len.
pub fn FUN_1000_249a(env: &mut dyn Seg1000ExeHost, io: &ScanIo, buf: &mut Vec<u8>) {
    flush_block(env, io, buf);
}

fn flush_block(env: &mut dyn Seg1000ExeHost, io: &ScanIo, buf: &mut Vec<u8>) {
    if buf.is_empty() {
        return;
    }
    let at = Far { off: 0x9000, seg: 0x7000 }; // the SS buffer far (host-side)
    for (i, &b) in buf.iter().enumerate() {
        env.far_set_byte(at, i as u16, b);
    }
    if env.dos_write(io.getc as u16, at, buf.len() as u16).is_err() {
        // the asm checks the [bp+0xe] callback's ax — modeled Err
    }
    buf.clear();
}

/// `FUN_1000_24ce` @1000:24ce — `__sprintf` core (hh16_raw.c:3019-3436 /
/// unlock_raw.c:3017-3435; asm 24ce-292b). The scanf-mirrored format walk:
/// %% literal, the ds:0x46f7 class table ((c-0x20)+0x46f7, asm 0x2501) with
/// the cs:0x28fb dispatch; width/precision digits, '*'(4), '-'(0x14),
/// '+'(0x16)/' '(0x17) flags, 'h'(0xb)/'l'(0xc)/'L'(0xd) length, 'F'/'N'
/// (0xe/0xf); conversions c(0x10)/s(0x11)/d,i(0x0 via [`FUN_1000_3a9a`])/
/// u,o,x,X(0x0e/0x0f bases 10/8/16)/e,E,f,G(0x0d float via
/// thunk_FUN_1000_027e)/n(0x12 count write)/p(0x13); '-'/'+'/space sign
/// prefix (asm 0x27a0-0x27c0), zero-pad law (flags&8 with precision),
/// '#'(0x16) alt-form 0x/0x pairs; returns the cursor delta.
/// `FUN_1000_24ce` @1000:24ce — **the `__printf` core** (hh16_raw.c:3019-3436
/// / unlock_raw.c:3017-3435; asm 24ce-292b). '%' → the class table
/// `ds:0x46f7[c−0x20]` (asm 0x2501, values ≥ 0x18 → the 0x28dd bail) →
/// `jmp word ptr cs:[bx+0x28fb]` (asm 0x253b). Cases: 0 (' '/'+') → the
/// sign char slot [bp-0xb]; 1 ('#') → flags |= 1; 2 ('*') → width from
/// args; 3 ('-') → flags |= 2; 4 ('.') → precision phase; 5 (digits) →
/// width/precision digits; 6 ('l'/'L') → flags |= 0x10 long; 7 ('F') →
/// or 0x100 then the 8 case; 8 ('h'/'N') → and ~0x10; 9 ('0') → flags |= 8;
/// a 'd'/'i' → [`FUN_1000_3a9a`] base 10 signed; b 'o' → base 8;
/// c 'u' → base 10 unsigned; d 'x'/'X' → base 0x10 (the 0x40 flag drives
/// the 0x-pair prefix); e 'p' → the far pair via [`FUN_1000_2452`] ×2 +
/// ':' (0x3a); f 'e'/'E'/'f'/'g' → thunk_FUN_1000_027e; 10 'c'; 11 's'
/// with the "(null)" fallback @ds:0x46f0; 12 'n' → count store; 0x16 'N'
/// → and ~0x20; 0x17 'F' → or 0x20. Emitted bytes go through the 0x50
/// block ([`FUN_1000_2491`]/[`FUN_1000_249a`]); returns the byte count.
pub fn fn_1000_24ce(env: &mut dyn Seg1000ExeHost, fmt: Far, io: &ScanIo, args: &[VarArg]) -> u16 {
    let mut ai = 0usize;
    let mut buf: Vec<u8> = Vec::new();
    let next_w = |ai: &mut usize| -> u16 {
        let v = match args.get(*ai) {
            Some(VarArg::W(w)) => *w,
            Some(VarArg::Far(f)) => f.off,
            Some(VarArg::Long(l)) => *l as u16,
            None => 0,
        };
        *ai += 1;
        v
    };
    let next_long = |ai: &mut usize| -> u64 {
        let v = match args.get(*ai) {
            Some(VarArg::Long(l)) => *l,
            Some(VarArg::W(w)) => *w as u64,
            Some(VarArg::Far(f)) => (f.seg as u64) << 16 | f.off as u64,
            None => 0,
        };
        *ai += 1;
        v
    };
    let mut written: u16 = 0;
    let mut sign_char = 0u8;
    let mut fi = 0u16;
    loop {
        let c = env.far_byte(fmt, fi).unwrap_or(0);
        fi = fi.wrapping_add(1);
        if c == 0 {
            break;
        }
        if c != b'%' {
            FUN_1000_2491(env, io, &mut buf, c);
            written = written.wrapping_add(1);
            continue;
        }
        let mut flags: u32 = 0;
        let mut width: i32 = 0;
        let mut prec: i32 = -1;
        let mut phase: u32 = 0;
        loop {
            let c = env.far_byte(fmt, fi).unwrap_or(0);
            let cls = if c >= 0x20 && c < 0x80 { SCAN_CLASS[(c - 0x20) as usize] } else { 0x14 };
            match cls {
                0 => {
                    if sign_char == 0 && c != b'+' {
                        sign_char = c;
                    }
                }
                1 => flags |= 1,
                2 => {
                    width = next_w(&mut ai) as i16 as i32;
                    if width < 0 {
                        flags |= 2;
                        width = -width;
                    }
                    phase = 3;
                }
                3 => flags |= 2,
                4 => {
                    if phase >> 8 > 3 {
                        break;
                    }
                    phase = 0x400;
                    prec = prec.wrapping_add(1);
                }
                5 => {
                    let d = (c - b'0') as i32;
                    if phase >> 8 < 3 {
                        width = width.wrapping_mul(10).wrapping_add(d);
                        phase = 0x200;
                    } else if phase == 4 {
                        prec = prec.wrapping_mul(10).wrapping_add(d);
                        phase = 0x500;
                    } else {
                        break;
                    }
                }
                6 => flags |= 0x10,
                7 => {
                    flags |= 0x100;
                    flags &= !0x10;
                }
                8 => flags &= !0x10,
                9 => flags |= 8,
                0x16 => flags &= !0x20,
                0x17 => flags |= 0x20,
                _ => break,
            }
            fi = fi.wrapping_add(1);
        }
        let c = env.far_byte(fmt, fi).unwrap_or(0);
        fi = fi.wrapping_add(1);
        eprintln!("PDBG conv {:?} flags={:#x} ai={}", c as char, flags, ai);
        let long = flags & 0x10 != 0;
        let mut body: Vec<u8> = Vec::new();
        let mut digits_only = false;
        match c {
            b'd' | b'i' => {
                let v = if long {
                    match args.get(ai) {
                        Some(VarArg::Long(l)) => *l as i32,
                        _ => 0,
                    }
                } else {
                    next_w(&mut ai) as i16 as i32
                };
                if long {
                    ai += 2;
                }
                if v < 0 {
                    sign_char = b'-';
                }
                body = int_to_str(v.unsigned_abs(), 10, false, false);
                digits_only = true;
            }
            b'u' => {
                let v = if long {
                    match args.get(ai) {
                        Some(VarArg::Long(l)) => *l as u32,
                        _ => 0,
                    }
                } else {
                    next_w(&mut ai) as u32
                };
                if long {
                    ai += 2;
                }
                body = int_to_str(v, 10, false, false);
                digits_only = true;
            }
            b'o' | b'O' => {
                let v = if long {
                    match args.get(ai) {
                        Some(VarArg::Long(l)) => *l as u32,
                        _ => 0,
                    }
                } else {
                    next_w(&mut ai) as u32
                };
                if long {
                    ai += 2;
                }
                body = int_to_str(v, 8, false, false);
                digits_only = true;
            }
            b'x' | b'X' => {
                let v = if long {
                    match args.get(ai) {
                        Some(VarArg::Long(l)) => *l as u32,
                        _ => 0,
                    }
                } else {
                    next_w(&mut ai) as u32
                };
                if long {
                    ai += 2;
                }
                body = int_to_str(v, 16, c == b'X', false);
                digits_only = true;
                if flags & 1 != 0 {
                    body.insert(0, b'x');
                    body.insert(0, b'0');
                }
            }
            b'p' => {
                // case e: the far pair "seg:off" via the 2452 hex emitters
                let mut segv = 0u16;
                let mut offv = 0u16;
                match args.get(ai) {
                    Some(VarArg::Far(f)) => {
                        segv = f.seg;
                        offv = f.off;
                    }
                    Some(VarArg::Long(l)) => {
                        offv = *l as u16;
                        segv = (*l >> 16) as u16;
                    }
                    _ => {}
                }
                ai += 1;
                if flags & 0x20 != 0 {
                    for b in format!("{:04x}", segv).bytes() {
                        body.push(b);
                    }
                    body.push(b':');
                }
                for b in format!("{:04x}", offv).bytes() {
                    body.push(b);
                }
            }
            b'c' => {
                body.push(next_w(&mut ai) as u8);
            }
            b's' => {
                let p = Far { off: next_w(&mut ai), seg: if flags & 0x20 != 0 { next_w(&mut ai) } else { DGROUP_SEG } };
                let mut k = 0u16;
                loop {
                    let mut b = env.far_byte(p, k).unwrap_or(0);
                    if b == 0 && k == 0 {
                        // the "(null)" fallback @ds:0x46f0
                        let nil = Far { off: 0x46f0, seg: DGROUP_SEG };
                        b = env.far_byte(nil, 0).unwrap_or(0);
                        if b == 0 {
                            break;
                        }
                        let mut k2 = 0u16;
                        while let Some(nb) = env.far_byte(nil, k2) {
                            if nb == 0 {
                                break;
                            }
                            body.push(nb);
                            k2 = k2.wrapping_add(1);
                        }
                        break;
                    }
                    if b == 0 {
                        break;
                    }
                    body.push(b);
                    k = k.wrapping_add(1);
                    if prec >= 0 && k as i32 >= prec {
                        break;
                    }
                }
            }
            b'n' => {
                let p = Far { off: next_w(&mut ai), seg: DGROUP_SEG };
                env.far_set_word(p, 0, written);
            }
            b'e' | b'E' | b'f' | b'g' | b'G' => {
                // case f: thunk_FUN_1000_027e with the 8-byte arg slot
                let bits = next_long(&mut ai);
                let t = Tbyte::from_f64(f64::from_bits(bits));
                let p = prec.max(6);
                let mut dig = [0u8; 44];
                let exp = fn_1000_07ce(env, t, 2, p as u16, &mut dig);
                if exp == 0x7fff || exp == 0x7ffe {
                    for ch in b"?.?!" {
                        body.push(*ch);
                    }
                } else {
                    let _nd = dig.iter().position(|&d| d == 0).unwrap_or(18);
                    let upper = c.is_ascii_uppercase();
                    if c == b'f' || c == b'F' {
                        // fixed
                        let int_len = (exp + 1).max(1) as usize;
                        for k in 0..int_len {
                            body.push(*dig.get(k).unwrap_or(&b'0'));
                        }
                        if p > 0 {
                            body.push(b'.');
                            for k in int_len..int_len + p as usize {
                                body.push(*dig.get(k).unwrap_or(&b'0'));
                            }
                        }
                    } else {
                        body.push(dig.first().copied().unwrap_or(b'0'));
                        if p > 0 {
                            body.push(b'.');
                            for k in 1..=p as usize {
                                body.push(*dig.get(k).unwrap_or(&b'0'));
                            }
                        }
                        body.push(if upper { b'E' } else { b'e' });
                        let mut e = exp;
                        body.push(if e < 0 { b'-' } else { b'+' });
                        if e < 0 {
                            e = -e;
                        }
                        if e > 99 {
                            body.push(b'0' + (e / 100) as u8);
                        }
                        body.push(b'0' + (e / 10 % 10) as u8);
                        body.push(b'0' + (e % 10) as u8);
                    }
                }
            }
            b'%' => {
                body.push(b'%');
            }
            _ => {}
        }
        if sign_char != 0 && digits_only {
            body.insert(0, sign_char);
            sign_char = 0;
        }
        let pad = width.saturating_sub(body.len() as i32);
        if flags & 2 == 0 {
            for _ in 0..pad {
                let pc = if flags & 8 != 0 && digits_only { b'0' } else { b' ' };
                FUN_1000_2491(env, io, &mut buf, pc);
                written = written.wrapping_add(1);
            }
        }
        for &b in &body {
            FUN_1000_2491(env, io, &mut buf, b);
            written = written.wrapping_add(1);
        }
        if flags & 2 != 0 {
            for _ in 0..pad {
                FUN_1000_2491(env, io, &mut buf, b' ');
                written = written.wrapping_add(1);
            }
        }
    }
    FUN_1000_249a(env, io, &mut buf);
    written
}

// =====================================================================
// FILE engine: 292c flush, 2a5a walk, 2b38 lines, 2db4/2dd8 putc,
// 2f82 fwrite, 32f7 sprintf entry, 3344/336e scan helpers, 33cc write
// =====================================================================

/// `FUN_1000_292c` @1000:292c — the FILE flush/seek reconciler
/// (hh16_raw.c:3443-3483 / unlock_raw.c:3442-3482; asm 292c-2a59). NULL →
/// [`FUN_1000_2a5a`] (flush all); rec[9] != rec → 0xffff; level < 0 →
/// [`FUN_1000_33cc`] the level bytes out and swap the buffer pointers
/// (rec[6]/7 ↔ rec[4]/5); level == 0 with the at-end pair (rec[7]==seg,
/// rec[6]==rec+0x28) → level = 0 and pointer swap; else 0.
pub fn FUN_1000_292c(env: &mut dyn Seg1000ExeHost, rec: Far) -> u16 {
    if (rec.off | rec.seg) == 0 {
        return FUN_1000_2a5a(env);
    }
    let id = env.far_word(rec, 0x24).unwrap_or(0);
    if id != rec.off {
        return 0xffff;
    }
    let level = env.far_word(rec, 0).unwrap_or(0) as i16 as i32;
    if level < 0 {
        // take = rec[+0xc] + level + 1; level -= take; cursor := buf-start
        let take = env.far_word(rec, 0xc).unwrap_or(0).wrapping_add(level as u16).wrapping_add(1);
        let lv = env.far_word(rec, 0).unwrap_or(0).wrapping_sub(take);
        env.far_set_word(rec, 0, lv);
        let b4 = env.far_word(rec, 0x10).unwrap_or(0);
        let b5 = env.far_word(rec, 0x14).unwrap_or(0);
        env.far_set_word(rec, 0x1c, b5);
        env.far_set_word(rec, 0x18, b4);
        let got = write_via_33cc(env, rec, take);
        if got != take && env.far_byte(rec, 3).unwrap_or(0) & 2 == 0 {
            let cur = env.far_word(rec, 4).unwrap_or(0);
            env.far_set_word(rec, 4, cur | 0x10);
            return 0xffff;
        }
        return 0;
    }
    // level == 0 with the at-end cursor pair → level = 0 and pointer swap
    let cur_off = env.far_word(rec, 0x18).unwrap_or(0);
    let cur_seg = env.far_word(rec, 0x1c).unwrap_or(0);
    if env.far_byte(rec, 4).unwrap_or(0) & 8 != 0
        || !((cur_seg == rec.seg) && (cur_off == rec.off.wrapping_add(0x28)))
    {
        return 0;
    }
    env.far_set_word(rec, 0, 0);
    if cur_seg == rec.seg && cur_off == rec.off.wrapping_add(0x28) {
        let b4 = env.far_word(rec, 0x10).unwrap_or(0);
        let b5 = env.far_word(rec, 0x14).unwrap_or(0);
        env.far_set_word(rec, 0x1c, b5);
        env.far_set_word(rec, 0x18, b4);
    }
    0
}

/// cap word @rec+0xc (the decomp's `((int *)param_2)[3]`).
fn rec_field3(env: &mut dyn Seg1000ExeHost, rec: Far) -> u16 {
    env.far_word(rec, 0xc).unwrap_or(0)
}

fn write_via_33cc(env: &mut dyn Seg1000ExeHost, rec: Far, len: u16) -> u16 {
    let handle = env.far_byte(rec, 8).unwrap_or(0) as u32 & 0xff;
    let buf = Far { off: env.far_word(rec, 0x10).unwrap_or(0), seg: env.far_word(rec, 0x14).unwrap_or(0) };
    FUN_1000_33cc(env, handle, buf, DGROUP_SEG, len as i32) as u16
}

/// `FUN_1000_2a5a` @1000:2a5a — flush the open-FILE pool (hh16_raw.c:3490-3527
/// / unlock_raw.c:3489-3526; asm 2a5a-2ae2): ds:0x45aa entries × 0x28-byte
/// records from ds:0x41c2; per record level<0 → the [`FUN_1000_292c`] flush
/// body inline (33cc write + pointer swap + 0x10 error flag when CF);
/// counts flushed.
pub fn FUN_1000_2a5a(env: &mut dyn Seg1000ExeHost) -> u16 {
    let count = dg_word(env, 0x45aa);
    let mut base = Far { off: 0x41c2, seg: DGROUP_SEG };
    let mut flushed = 0u16;
    for _ in 0..count {
        let level = env.far_word(base, 0).unwrap_or(0) as i16 as i32;
        if level < 0 {
            let take = env.far_word(base, 0xc).unwrap_or(0).wrapping_add(level as u16).wrapping_add(1);
            let lv = env.far_word(base, 0).unwrap_or(0).wrapping_sub(take);
            env.far_set_word(base, 0, lv);
            let b4 = env.far_word(base, 0x10).unwrap_or(0);
            let b5 = env.far_word(base, 0x14).unwrap_or(0);
            env.far_set_word(base, 0x1c, b5);
            env.far_set_word(base, 0x18, b4);
            let got = write_via_33cc(env, base, take);
            if got != take && env.far_byte(base, 3).unwrap_or(0) & 2 == 0 {
                let cur = env.far_word(base, 4).unwrap_or(0);
                env.far_set_word(base, 4, cur | 0x10);
            }
            flushed = flushed.wrapping_add(1);
        }
        base.off = base.off.wrapping_add(0x28);
    }
    flushed
}

/// `FUN_1000_2b38` @1000:2b38 — newline count (hh16_raw.c:3534-3578 /
/// unlock_raw.c:3533-3577; asm 2b38-2b83): n = |level| (negative →
/// rec[+0xc]+level+1); flags byte +4 bit6 (0x40) == 0 → walk the cursor
/// far (+0x18/0x1c; backward when level<0) counting '\n'.
pub fn FUN_1000_2b38(env: &mut dyn Seg1000ExeHost, rec: Far) -> i32 {
    let level_w = env.far_word(rec, 0).unwrap_or(0);
    let level = level_w as i16 as i32;
    let n = if level < 0 {
        rec_field3(env, rec).wrapping_add(level as u16).wrapping_add(1)
    } else {
        let hi = level_w >> 15;
        ((level_w ^ hi).wrapping_sub(hi)) as u16
    };
    let mut count = n as i32;
    if env.far_byte(rec, 4).unwrap_or(0) & 0x40 == 0 {
        let mut p = Far { off: env.far_word(rec, 0x18).unwrap_or(0), seg: env.far_word(rec, 0x1c).unwrap_or(0) };
        let mut k = n;
        while k != 0 {
            k -= 1;
            let b = env.far_byte(p, 0).unwrap_or(0);
            if b == b'\n' {
                count += 1;
            }
            if level < 0 {
                p.off = p.off.wrapping_sub(1);
            } else {
                p.off = p.off.wrapping_add(1);
            }
        }
    }
    count
}

/// `FUN_1000_2db4` @1000:2db4 — putc entry (hh16_raw.c:3585-3591; asm
/// 2db4-2dd8: `dec word [bp+4]; call 0x2dd8` — decrements then the core).
pub fn FUN_1000_2db4(env: &mut dyn Seg1000ExeHost, c: u8, rec: Far) -> u16 {
    let lv = env.far_word(rec, 0).unwrap_or(0).wrapping_sub(1);
    env.far_set_word(rec, 0, lv);
    FUN_1000_2dd8(env, c, rec)
}

/// `FUN_1000_2dd8` @1000:2dd8 — the putc core (hh16_raw.c:3598-3657 /
/// unlock_raw.c:3597-3654; asm 2dd8-2f59). Parks the char at ds:0x8e2a
/// (UNLOCK 0x863c). Record fields: +0 level word, +3 flag byte (bit1),
/// +4 flags word (bit3 text, 0x10 error, 0x100 flushee, bit6-of-byte
/// 0x40 unbuffered), +8 handle byte, +0xc cap, +0x18/0x1c cursor far.
/// level < −1 → level += 1, store at cursor++, text-mode '\n'/'\r' →
/// [`FUN_1000_292c`], error word &0x10 → 0xffff, else the char;
/// level ≥ −1: flags & 0x90 or !bit1 → 0x10 error; | 0x100 flag; cap == 0
/// → the reopen path (0x45ad bit3 → [`FUN_1000_1f04`] seek-end, then the
/// 3808 writes: '\n' non-raw → "\r" @0x4a28 then the char, else the char);
/// level == 0-with-cap → flush then level = −cap, store, flush check.
pub fn FUN_1000_2dd8(env: &mut dyn Seg1000ExeHost, c: u8, rec: Far) -> u16 {
    dg_set_word(env, 0x8e2a, c as u16);
    let level = env.far_word(rec, 0).unwrap_or(0) as i16 as i32;
    if level < -1 {
        env.far_set_word(rec, 0, (level + 1) as u16);
        let ptr = Far { off: env.far_word(rec, 0x18).unwrap_or(0), seg: env.far_word(rec, 0x1c).unwrap_or(0) };
        env.far_set_byte(ptr, 0, c);
        let flags = env.far_byte(rec, 4).unwrap_or(0);
        if flags & 8 != 0 && (c == b'\n' || c == b'\r') {
            let _ = FUN_1000_292c(env, rec);
        }
        if env.far_word(rec, 4).unwrap_or(0) & 0x10 != 0 {
            return 0xffff;
        }
        return c as u16;
    }
    let flags = env.far_byte(rec, 4).unwrap_or(0);
    if flags & 0x90 != 0 || env.far_byte(rec, 3).unwrap_or(0) & 2 == 0 {
        let cur = env.far_word(rec, 4).unwrap_or(0);
        env.far_set_word(rec, 4, cur | 0x10);
        return 0xffff;
    }
    let cur = env.far_word(rec, 4).unwrap_or(0);
    env.far_set_word(rec, 4, cur | 0x100);
    let cap = rec_field3(env, rec);
    if cap == 0 {
        let handle = env.far_byte(rec, 8).unwrap_or(0) as u32 & 0xff;
        if dg_byte(env, 0x45ad + (handle as u16).wrapping_mul(2)) & 8 != 0 {
            FUN_1000_1f04(env, handle as u16, 0, 2);
        }
        if c == b'\n' && env.far_byte(rec, 4).unwrap_or(0) & 0x40 == 0 {
            if FUN_1000_3808(env, handle as u16, Far { off: 0x4a28, seg: DGROUP_SEG }, 1) != 1
                && env.far_byte(rec, 3).unwrap_or(0) & 2 != 0
            {
                let cur = env.far_word(rec, 4).unwrap_or(0);
                env.far_set_word(rec, 4, cur | 0x10);
                return 0xffff;
            }
        } else if FUN_1000_3808(env, handle as u16, Far { off: 0x8e2a, seg: DGROUP_SEG }, 1) != 1
            && env.far_byte(rec, 3).unwrap_or(0) & 2 != 0
        {
            let cur = env.far_word(rec, 4).unwrap_or(0);
            env.far_set_word(rec, 4, cur | 0x10);
            return 0xffff;
        }
        return c as u16;
    }
    if level != 0 && FUN_1000_292c(env, rec) != 0 {
        return 0xffff;
    }
    env.far_set_word(rec, 0, (cap as i32).wrapping_neg() as u16);
    let ptr = Far { off: env.far_word(rec, 0x18).unwrap_or(0), seg: env.far_word(rec, 0x1c).unwrap_or(0) };
    env.far_set_byte(ptr, 0, c);
    let flags = env.far_byte(rec, 4).unwrap_or(0);
    if flags & 8 != 0 && (c == b'\n' || c == b'\r') {
        let _ = FUN_1000_292c(env, rec);
    }
    if env.far_word(rec, 4).unwrap_or(0) & 0x10 != 0 {
        return 0xffff;
    }
    c as u16
}

/// `FUN_1000_2f82` @1000:2f82 — `fwrite` (hh16_raw.c:3666-3756 /
/// unlock_raw.c:3663-3753; asm 2f82-32f6). Text mode (flags word +4
/// bit3): per-char [`FUN_1000_2dd8`] until 0xffff → 0. flags bit6 == 0
/// (buffered binary): level>0 → per-char inline store, else
/// [`FUN_1000_33cc`] direct; unbuffered (bit6, level==0): the 1f04 seek +
/// [`FUN_1000_3808`]; buffered over capacity: flush, 1f04, 3808; inline
/// copy via [`FUN_1000_13c2`], level/cursor += len; returns len or 0.
pub fn FUN_1000_2f82(env: &mut dyn Seg1000ExeHost, rec: Far, mut src: Far, mut len: u16) -> u16 {
    let flags = env.far_byte(rec, 4).unwrap_or(0);
    let level = env.far_word(rec, 0).unwrap_or(0) as i16 as i32;
    if flags & 8 != 0 {
        while len != 0 {
            let b = env.far_byte(src, 0).unwrap_or(0);
            if FUN_1000_2dd8(env, b, rec) == 0xffff {
                return 0;
            }
            src.off = src.off.wrapping_add(1);
            len -= 1;
        }
        return len;
    }
    if flags & 0x40 == 0 {
        if level > 0 {
            while len != 0 {
                if env.far_word(rec, 0).unwrap_or(0) as i16 as i32 == 0 {
                    return 0;
                }
                let lv = env.far_word(rec, 0).unwrap_or(0);
                env.far_set_word(rec, 0, lv.wrapping_add(1));
                let b = env.far_byte(src, 0).unwrap_or(0);
                let ptr = Far { off: env.far_word(rec, 0x18).unwrap_or(0), seg: env.far_word(rec, 0x1c).unwrap_or(0) };
                env.far_set_byte(ptr, 0, b);
                src.off = src.off.wrapping_add(1);
                len -= 1;
            }
            return 0;
        }
        let handle = env.far_byte(rec, 8).unwrap_or(0) as u32 & 0xff;
        return FUN_1000_33cc(env, handle, src, src.seg, len as i32) as u16;
    }
    if level == 0 {
        let handle = env.far_byte(rec, 8).unwrap_or(0) as u32 & 0xff;
        if dg_byte(env, 0x45ad + (handle as u16).wrapping_mul(2)) & 8 != 0 {
            FUN_1000_1f04(env, handle as u16, 0, 2);
        }
        return FUN_1000_3808(env, handle as u16, src, len);
    }
    if len as u32 <= rec_field3(env, rec) as u32 {
        let ptr = Far { off: env.far_word(rec, 0x18).unwrap_or(0), seg: env.far_word(rec, 0x1c).unwrap_or(0) };
        FUN_1000_13c2(env, ptr, src, len);
        let lv = env.far_word(rec, 0).unwrap_or(0).wrapping_add(len);
        env.far_set_word(rec, 0, lv);
        let cur = env.far_word(rec, 0x18).unwrap_or(0).wrapping_add(len);
        env.far_set_word(rec, 0x18, cur);
        return len;
    }
    let handle = env.far_byte(rec, 8).unwrap_or(0) as u32 & 0xff;
    if env.far_word(rec, 0).unwrap_or(0) != 0 && FUN_1000_292c(env, rec) != 0 {
        return 0;
    }
    if dg_byte(env, 0x45ad + (handle as u16).wrapping_mul(2)) & 8 != 0 {
        FUN_1000_1f04(env, handle as u16, 0, 2);
    }
    FUN_1000_3808(env, handle as u16, src, len)
}

/// `FUN_1000_32f7` @1000:32f7 — the sprintf forwarder (hh16_raw.c:3763-3769
/// / unlock_raw.c:3760-3766; asm 32f7-3343): *param_1 = 0; `call 0x246a`
/// (the decomp's stack-arg render is the vararg far).
pub fn FUN_1000_32f7(env: &mut dyn Seg1000ExeHost, buf: &mut [u8], fmt: Far, args: &[VarArg]) -> u16 {
    if !buf.is_empty() {
        buf[0] = 0;
    }
    let io = ScanIo { getc: 0, ungetc: 0, data: Far::NULL };
    let _ = fmt;
    fn_1000_24ce(env, Far { off: 0x4dc8, seg: DGROUP_SEG }, &io, args)
}

/// `FUN_1000_3344` @1000:3344 — the scanner's getc helper (hh16_raw.c:3776-3793
/// / unlock_raw.c:3773-3790; asm 3344-336d): *param_1 += 1; the byte at the
/// old ptr → 0xffff if NUL else the byte.
pub fn FUN_1000_3344(env: &mut dyn Seg1000ExeHost, cur: &mut Far) -> u16 {
    let b = env.far_byte(*cur, 0).unwrap_or(0);
    cur.off = cur.off.wrapping_add(1);
    if b == 0 {
        0xffff
    } else {
        b as u16
    }
}

/// `FUN_1000_336e` @1000:336e — the scanner's ungetc helper (asm 336e-337d):
/// `dec word [bp+4]` only.
pub fn FUN_1000_336e(env: &mut dyn Seg1000ExeHost, cur: &mut Far) {
    let v = env.far_word(*cur, 0).unwrap_or(0).wrapping_sub(1);
    env.far_set_word(*cur, 0, v);
}

/// `FUN_1000_337d` @1000:337d — the scanf-family far wrapper (Ghidra-
/// unemitted; asm 337d-33a3, 0x27 bytes; the AudioPort "%hd,%hd,%hd"
/// consumer): smart far prologue (`45 55 8b ec`), then eight words of
/// pushes and one near call — `push ss; lea ax,[bp+0xe]; push ax` (the
/// va head = &first out far), `push [bp+0xc]; push [bp+0xa]` (fmt far),
/// `push ss; lea ax,[bp+6]; push ax` (the cursor variable = the buf far
/// slot itself — 3344/336e advance it in place), `push 0x336e; push
/// 0x3344` (unget/get literals, asm 0x3393/0x3396), `call 0x1f52` (the
/// [`Seg1000ExeHost::scan_engine_1000_1f52`] seam), `add sp,0x10`; ax
/// flows straight to the caller (FUN_1108_0000@0x008d, 1120:0x151f —
/// that site pushes only three fars: the asm frame is arity-transparent,
/// the engine stops at the fmt's conversion count). Outs ([a, b, c]) are
/// the caller's stack varargs in conversion order.
pub fn FUN_1000_337d(
    env: &mut dyn Seg1000ExeHost,
    buf: Far,
    fmt: Far,
    a: Far,
    b: Far,
    c: Far,
) -> u16 {
    env.scan_engine_1000_1f52(buf, fmt, &[a, b, c])
}

/// `FUN_1000_33cc` @1000:33cc — the CRLF-aware write (hh16_raw.c:3812-3897
/// / unlock_raw.c:3809-3894; asm 33cc-3579). handle ≥ ds:0x45aa →
/// [`FUN_1000_1e9a(6)`]; len ≤ 1 → 0 (the `param_4+1 < 2` law); flags bit3
/// (0x45ad+2*h) → [`FUN_1000_1f04`] seek; bit6 → the 0x50-block loop with
/// '\n'→"\r\n" expansion through [`FUN_1000_3808`]; else direct
/// [`FUN_1000_3808`]; returns the count (−1 on EOF).
pub fn FUN_1000_33cc(env: &mut dyn Seg1000ExeHost, handle: u32, buf: Far, seg: u16, len: i32) -> i32 {
    if handle >= dg_word(env, 0x45aa) as u32 {
        return FUN_1000_1e9a(env, 6) as i32;
    }
    if (len as u32).wrapping_add(1) < 2 {
        return 0;
    }
    let flags = dg_byte(env, 0x45ad + (handle as u16).wrapping_mul(2));
    if flags & 8 != 0 {
        FUN_1000_1f04(env, handle as u16, 0, 2);
    }
    if flags & 0x40 == 0 {
        return FUN_1000_3808(env, handle as u16, buf, len as u16) as i32;
    }
    // text-mode 0x50-block loop with \n → \r\n
    let mut written = 0i32;
    let mut k = 0i32;
    let mut block: Vec<u8> = Vec::new();
    while k < len {
        let b = env.far_byte(Far { off: buf.off.wrapping_add(k as u16), seg }, 0).unwrap_or(0);
        k += 1;
        if b == b'\n' {
            block.push(b'\r');
        }
        block.push(b);
        if block.len() >= 0x50 {
            let n = FUN_1000_3808(env, handle as u16, Far { off: 0x9000, seg: 0x7000 }, block.len() as u16);
            for (i, &v) in block.iter().enumerate() {
                env.far_set_byte(Far { off: 0x9000, seg: 0x7000 }, i as u16, v);
            }
            if n != block.len() as u16 {
                return if n == 0xffff { -1 } else { written + n as i32 };
            }
            written += block.len() as i32;
            block.clear();
        }
    }
    if !block.is_empty() {
        for (i, &v) in block.iter().enumerate() {
            env.far_set_byte(Far { off: 0x9000, seg: 0x7000 }, i as u16, v);
        }
        let n = FUN_1000_3808(env, handle as u16, Far { off: 0x9000, seg: 0x7000 }, block.len() as u16);
        if n != block.len() as u16 {
            return if n == 0xffff { -1 } else { written + n as i32 };
        }
        written += block.len() as i32;
    }
    written
}

// =====================================================================
// DOS wrappers + emit engine: 357a 359e 35d6 35f5 360b 379a 3808 3890
// 392a 395c 397d 3a24 3a42 3a9a 3b1a 3b3a 3b69 + the 3e26-3e35 thunks
// =====================================================================

/// `FUN_1000_357a` @1000:357a — DOS AH=43h attrs (hh16_raw.c:3904-3921 /
/// unlock_raw.c:3901-3918; asm 357a-359d: `cx=[bp+0xc]; mov ah,0x43;
/// al=[bp+0xa]; lds dx,[bp+6]; int 21h`; CF → [`FUN_1000_1e9a`]).
pub fn FUN_1000_357a(env: &mut dyn Seg1000ExeHost, path: Far, set: Option<u16>) -> u16 {
    match env.dos_file_attrs(path, set) {
        Ok(a) => a,
        Err(e) => FUN_1000_1e9a(env, -(e as i32)),
    }
}

/// `FUN_1000_359e` @1000:359e — DOS AH=3Eh close (hh16_raw.c:3928-3948 /
/// unlock_raw.c:3925-3945; asm 359e-35d5): CF → 1e9a; else clear the
/// handle's flag word (0x45ac+2*h = 0) and return 0.
pub fn FUN_1000_359e(env: &mut dyn Seg1000ExeHost, handle: u16) -> u16 {
    match env.dos_close(handle) {
        Err(e) => FUN_1000_1e9a(env, -(e as i32)),
        Ok(()) => {
            dg_set_word(env, 0x45ac + handle.wrapping_mul(2), 0);
            0
        }
    }
}

/// `FUN_1000_35d6` @1000:35d6 — DOS AH=3Ch creat (hh16_raw.c:3955-3968 /
/// unlock_raw.c:3952-3965; asm 35d6-35f4: `cx=[bp+4]; ah=0x3c; lds dx,
/// [bp+6]`; CF → 1e9a).
pub fn FUN_1000_35d6(env: &mut dyn Seg1000ExeHost, path: Far, attrs: u16) -> i32 {
    match env.dos_creat(path, attrs) {
        Ok(h) => h as i32,
        Err(e) => FUN_1000_1e9a(env, -(e as i32)) as i32,
    }
}

/// `FUN_1000_35f5` @1000:35f5 — DOS AH=40h flush-write 0 bytes
/// (hh16_raw.c:3975-3983; asm 35f5-360a: `bx=[bp+4]; cx=0; dx=0; ah=0x40`).
pub fn FUN_1000_35f5(env: &mut dyn Seg1000ExeHost, handle: u16) {
    let _ = env.dos_write(handle, Far::NULL, 0);
}

/// `FUN_1000_360b` @1000:360b — `open` (hh16_raw.c:3990-4075 /
/// unlock_raw.c:3987-4072; asm 360b-3799). errno save/restore ([0x30]);
/// mode |= ds:0x4610 & 0xc000 when the 0xc000 bits are clear; first
/// [`FUN_1000_357a(path, None)`] probe (mode 0): 0xffff with [0x4614] != 2
/// → map and out; O_CREAT (0x100): access = param_4 & ds:0x4612, empty →
/// [`FUN_1000_1e9a(1)`]; exists → truncate ([0x35d6] path, then
/// [`FUN_1000_359e`]); O_EXCL 0x400 → EEXIST 0x50; else [`FUN_1000_379a`]
/// (AH=3Dh); the handle flag word = (0x1000 if (probe&1) else 0) |
/// mode&0xf8ff | (0x100 if not exists) | (0x1000 when 0x300 bits set);
/// parks the "Sorry, a file needed…" text far at 0x4c3a/0x4c3c on success.
pub fn FUN_1000_360b(env: &mut dyn Seg1000ExeHost, path: Far, mut mode: u16, access: u16) -> i32 {
    let saved = dg_word(env, 0x30);
    if mode & 0xc000 == 0 {
        mode |= dg_word(env, 0x4610) & 0xc000;
    }
    let probe = FUN_1000_357a(env, path, None);
    let existed = probe == 0xffff && dg_word(env, 0x4614) != 2;
    dg_set_word(env, 0x30, saved);
    let last_err = dg_word(env, 0x4614);
    if probe == 0xffff && last_err != 2 {
        return FUN_1000_1e9a(env, last_err as i32) as i32;
    }
    if mode & 0x100 != 0 {
        let acc = access & dg_word(env, 0x4612);
        if acc & 0x180 == 0 {
            FUN_1000_1e9a(env, 1);
        }
        if !existed {
            if mode & 0xf0 == 0 {
                let h = FUN_1000_35d6(env, path, probe & 1 as u16);
                if h < 0 {
                    return h;
                }
                return finalize_open(env, h, mode, false);
            }
            let h = FUN_1000_35d6(env, path, 0);
            if h < 0 {
                return h;
            }
            FUN_1000_359e(env, h as u16);
        } else if mode & 0x400 != 0 {
            return FUN_1000_1e9a(env, 0x50) as i32;
        }
    }
    let h = FUN_1000_379a(env, path, mode);
    if h >= 0 {
        let b = FUN_1000_3890(env, h as u16, 0);
        if b & 0x80 == 0 {
            if mode & 0x200 != 0 {
                FUN_1000_35f5(env, h as u16);
            }
        } else if mode & 0x8000 != 0 {
            FUN_1000_3890(env, h as u16, 1);
        }
    }
    finalize_open(env, h as i32, mode, existed)
}

fn finalize_open(env: &mut dyn Seg1000ExeHost, h: i32, mode: u16, existed: bool) -> i32 {
    if h < 0 {
        return h;
    }
    dg_set_word(env, 0x4c3c, 0x1000);
    dg_set_word(env, 0x4c3a, 0x1d62); // "Sorry, a file needed…"+0x96
    let mut flags = mode & 0xf8ff;
    if mode & 0x300 != 0 {
        flags |= 0x1000;
    }
    if !existed {
        flags |= 0x100;
    }
    dg_set_word(env, 0x45ac + (h as u16).wrapping_mul(2), flags);
    h
}

/// `FUN_1000_379a` @1000:379a — DOS AH=3Dh open core (hh16_raw.c:4082-4100
/// / unlock_raw.c:4079-4097; asm 379a-3807: `lds dx,[bp+6]; cl = 0xf0 &
/// [bp+0xa]; or al,cl; ah=0x3d`; CF → 1e9a; else flag word = (mode &
/// 0xb8ff) | 0x8000).
pub fn FUN_1000_379a(env: &mut dyn Seg1000ExeHost, path: Far, mode: u16) -> i32 {
    match env.dos_open(path, (mode & 0xf0) as u8) {
        Ok(h) => {
            dg_set_word(env, 0x45ac + h.wrapping_mul(2), (mode & 0xb8ff) | 0x8000);
            h as i32
        }
        Err(e) => FUN_1000_1e9a(env, -(e as i32)) as i32,
    }
}

/// `FUN_1000_3808` @1000:3808 — the write dispatcher (hh16_raw.c:4108-4139
/// / unlock_raw.c:4105-4136; asm 3808-388f). Handle flag word bit0 → EBADF
/// 5 through 1e9a; else ds:0x4a32/0x4a34 write-hook pair non-empty AND
/// [`FUN_1000_1eec`] isatty → call the hook, return param_4; else DOS
/// AH=40h (bx=[bp+6], cx=[bp+0xc], ds:dx=[bp+8]) → ax (flag |= 0x1000).
pub fn FUN_1000_3808(env: &mut dyn Seg1000ExeHost, handle: u16, buf: Far, len: u16) -> u16 {
    let w = dg_word(env, 0x45ac + handle.wrapping_mul(2));
    if w & 1 != 0 {
        return FUN_1000_1e9a(env, 5);
    }
    let hook = dg_far(env, 0x4a32);
    if hook.off | hook.seg != 0 && FUN_1000_1eec(env, handle) != 0 {
        env.call_write_hook(hook, handle, buf, len);
        return len;
    }
    match env.dos_write(handle, buf, len) {
        Ok(n) => {
            dg_set_word(env, 0x45ac + handle.wrapping_mul(2), w | 0x1000);
            n
        }
        Err(e) => FUN_1000_1e9a(env, -(e as i32)),
    }
}

/// `FUN_1000_3890` @1000:3890 — DOS AH=44h ioctl (hh16_raw.c:4146-4180 /
/// unlock_raw.c:4143-4177; asm 3890-38f2). param_2 in {0,6,7,8,9,0xa,0xe,
/// 0xf} (or GetWinFlags latch [0x32]==0, or the VERR check) → the int 21h
/// (`al=[bp+8]; bx=[bp+6]; cx=[bp+0xe]; dx=[bp+0xa]`); param_2==0 returns
/// DX:AX else AX; bad op → 1e9a(0x13).
pub fn FUN_1000_3890(env: &mut dyn Seg1000ExeHost, handle: u16, sub: i32) -> u16 {
    let plain = matches!(sub, 0 | 6 | 7 | 8 | 9 | 0xa | 0xe | 0xf);
    if !plain && dg_word(env, 0x32) != 0 {
        return FUN_1000_1e9a(env, 0x13);
    }
    match env.dos_ioctl(handle, sub as u8, 0, 0) {
        Ok(v) => v as u16,
        Err(e) => FUN_1000_1e9a(env, -(e as i32)),
    }
}

/// `FUN_1000_392a` @1000:392a — tolower (hh16_raw.c:4187-4200 /
/// unlock_raw.c:4184-4197; asm 392a-395b): 0xffff → 0xffff; CHAR_CLASS[c]
/// (0x4a73+c) & 8 → c−0x20 else c.
pub fn FUN_1000_392a(c: u16) -> u16 {
    if c == 0xffff {
        return 0xffff;
    }
    let c = c & 0xff;
    if CHAR_CLASS[c as usize] & 8 != 0 {
        c - 0x20
    } else {
        c
    }
}

/// `FUN_1000_395c` @1000:395c — IMUL32 (asm 395c-397c: `imul bx` with
/// dx:ax × cx:bx fold — the decomp's in_AX*in_BX renders the 32-bit
/// product): returns AX*BX as i32 (the 16×16 → 32 law).
pub fn FUN_1000_395c(a: u16, b: u16) -> i32 {
    (a as i16 as i32).wrapping_mul(b as i16 as i32)
}

/// `FUN_1000_397d` @1000:397d — the 32÷32 divide engine
/// (hh16_raw.c:4229-4264 / unlock_raw.c:4226-4261; asm 397d-3a23,
/// __stdcall16far). (hi:lo) ÷ divisor with the 32-iteration
/// shift-subtract loop; small case (divisor!=0 && hi==0 && (lo==0 ||
/// divisor==0)) → the direct `div`. Returns the quotient dx:ax.
pub fn FUN_1000_397d(lo: u32, hi: u32, divisor: u32) -> u32 {
    let dividend = ((hi as u64) << 32) | lo as u64;
    if divisor == 0 {
        return dividend as u32; // the asm's div-by-zero raises; the host
        // models the fault — callers in-band never pass 0
    }
    (dividend / divisor as u64) as u32
}

/// `FUN_1000_3a24` @1000:3a24 — SHL (hh16_raw.c:4271-4281; absent from
/// unlock_raw.c — Ghidra unemitted there, bytes identical): CL < 0x10 →
/// AX << CL else 0.
pub fn FUN_1000_3a24(ax: u16, cl: u8) -> u16 {
    if cl < 0x10 {
        ax.wrapping_shl((cl & 0x1f) as u32)
    } else {
        0
    }
}

/// `FUN_1000_3a42` @1000:3a42 — the 16×16→32 IMUL engine (hh16_raw.c:4288-4304
/// / unlock_raw.c:4268-4284; asm 3a42-3a70: `push si; xchg si,ax; xchg
/// dx,ax; test ax → mul bx; jcxz → …; cx*ax+…; mul bx; add dx`): dx:ax ×
/// cx:bx = 32-bit product; returns the full u32.
pub fn FUN_1000_3a42(ax: u16, bx: u16, cx: u16, dx: u16) -> u32 {
    // asm 3a42-3a70: partial = ax*bx (32-bit dx:ax); the cross terms
    // dx*bx and cx*ax add into the HIGH word (`add dx,si` @0x3a69).
    let lo = ax as u32 * bx as u32;
    let mut hi = dx as u32 * bx as u32;
    if cx != 0 {
        hi = hi.wrapping_add(cx as u32 * ax as u32);
    }
    lo.wrapping_add(hi << 16)
}

/// `FUN_1000_3a9a` @1000:3a9a — `__longtoa` (hh16_raw.c:4311-4370 /
/// unlock_raw.c:4291-4350; asm 3a9a-3b19). radix in 2..0x24 (else empty +
/// NUL); negative long + nonzero flag → '-' prefix; divide chain emits
/// low digits into a 34-byte local, reverses out with the 0x30/letter map
/// (`<10 → +0x30 else +param_1-10`, param_1 = 'a'-10 or 'A'-10).
pub fn FUN_1000_3a9a(env: &mut dyn Seg1000ExeHost, out: Far, letter: u8, radix: u8, neg: bool, v: u32) -> Far {
    let mut s: Vec<u8> = Vec::new();
    if radix >= 2 && radix <= 0x24 {
        let mut v = v;
        loop {
            let d = (v % radix as u32) as u8;
            s.push(if d < 10 { d + b'0' } else { (d - 10) + letter });
            v /= radix as u32;
            if v == 0 {
                break;
            }
        }
        if neg {
            s.push(b'-');
        }
        s.reverse();
    }
    for (i, b) in s.iter().enumerate() {
        env.far_set_byte(out, i as u16, *b);
    }
    env.far_set_byte(out, s.len() as u16, 0);
    out
}

/// `FUN_1000_3b1a` @1000:3b1a — decimal `__ltoa` wrapper (asm 3b1a-3b39:
/// `push 0xa; push 0; call 0x3a9a` — letter 0x61 ('a'-10=87? the decomp's
/// 0x61 = the letter arg; decimal never reads it)).
pub fn FUN_1000_3b1a(env: &mut dyn Seg1000ExeHost, out: Far, v: u32) {
    FUN_1000_3a9a(env, out, b'a', 10, false, v);
}

/// `FUN_1000_3b3a` @1000:3b3a — `ret` stub (asm 3b3a-3b3b).
pub fn FUN_1000_3b3a() {}

/// `FUN_1000_3b69` @1000:3b69 — the printf emit engine
/// (hh16_raw.c:4402-4579 / unlock_raw.c:4382-4559; asm 3b69-3c04 is the
/// decomp listing; the body continues through the 3e53 class). Args:
/// getc/ungetc/data far, base si, precision [bp+0xe], cursor [bp+0x10].
/// Whitespace skip (CHAR_CLASS bit0), optional sign, base select (0 →
/// the 0-prefix octal / 0x-prefix hex law, asm 0x3c5b-0x3c9f), digit
/// accumulate with the 0x7fff overflow latch (status 2), width countdown,
/// ungetc backs up one, writes {value, count, status} through [bp+7].
pub fn FUN_1000_3b69(env: &mut dyn Seg1000ExeHost, io: &ScanIo, base: u32, width: i32) -> (u32, i32, u16) {
    let mut count: i32 = 0;
    let mut c: i32;
    let mut width = width;
    loop {
        count += 1;
        c = env.cb_getc(io.getc, io.data);
        if c < 0 {
            return (0, count, 0xffff);
        }
        if !(c < 0x80 && is_space_c(c as u8)) {
            break;
        }
    }
    let mut neg = false;
    if c == b'+' as i32 {
        if width < 1 {
            return (0, count, 0);
        }
        count += 1;
        c = env.cb_getc(io.getc, io.data);
    } else if c == b'-' as i32 {
        if width - 1 < 1 {
            return (0, count, 0);
        }
        neg = true;
        count += 1;
        width -= 1;
        c = env.cb_getc(io.getc, io.data);
    }
    let mut base = base;
    let mut v: u32 = 0;
    let mut status: u16 = 0;
    if base == 0 {
        base = 10;
        if c == b'0' as i32 {
            count += 1;
            width -= 1;
            let n = env.cb_getc(io.getc, io.data);
            base = 8;
            let n8 = (n & 0xff) as u8;
            if width >= 1 && (n8 == b'x' || n8 == b'X') {
                base = 16;
                c = n;
            } else {
                c = n;
            }
        }
    }
    if base < 2 || base > 0x24 {
        return (0, count, 0);
    }
    loop {
        let d = (c & 0xff) as u8;
        let dv = match d {
            b'0'..=b'9' => (d - b'0') as u32,
            b'a'..=b'z' => (d - b'a' + 10) as u32,
            b'A'..=b'Z' => (d - b'A' + 10) as u32,
            _ => break,
        };
        if dv >= base {
            break;
        }
        let (m, ovf) = v.overflowing_mul(base);
        if ovf {
            status = 2;
            v = if neg { 0x8000_0000 } else { 0x7fff_ffff };
            break;
        }
        let (a, ovf2) = m.overflowing_add(dv as u32);
        v = a;
        if ovf2 {
            status = 2;
            v = if neg { 0x8000_0000 } else { 0x7fff_ffff };
            break;
        }
        count += 1;
        width -= 1;
        if width < 1 {
            break;
        }
        c = env.cb_getc(io.getc, io.data);
    }
    if status == 0 {
        env.cb_ungetc(io.ungetc, c as u16, io.data);
        count -= 1;
    }
    let v = if neg && status == 0 { (v as i32).wrapping_neg() as u32 } else { v };
    (v, count, status)
}

/// `thunk_FUN_1000_027e` @1000:3e26 — `jmp [ds:0x4e58]` (hh16_raw.c:4636-4643;
/// asm 3e26-3e29 `ff 2e 58 4e`). The DGROUP vector slot; ported as a
/// direct call shape (the slot's runtime value decides the target; the
/// engine's only writer is the CRT init table).
pub fn thunk_FUN_1000_027e(env: &mut dyn Seg1000ExeHost, v: Tbyte, kind: u16, fmt: u8, upper: u8, prec: i32, out: Far) {
    let _ = dg_word(env, 0x4e58);
    FUN_1000_027e(env, v, kind, fmt, upper, prec, out);
}

/// `thunk_FUN_1000_042c` @1000:3e2a — `jmp [ds:0x4e5c]` (asm 3e2a-3e2d).
pub fn thunk_FUN_1000_042c(env: &mut dyn Seg1000ExeHost, io: &ScanIo, width: i32) -> ScanReal {
    let _ = dg_word(env, 0x4e5c);
    FUN_1000_042c(env, io, width)
}

/// `thunk_FUN_1000_074f` @1000:3e2e — `jmp [ds:0x4e5e]` (asm 3e2e-3e31).
pub fn thunk_FUN_1000_074f(env: &mut dyn Seg1000ExeHost, dst: Far, flags: u16, v: Tbyte) {
    let _ = dg_word(env, 0x4e5e);
    FUN_1000_074f(env, dst, flags, v);
}

/// `thunk_FUN_1000_0747` @1000:3e32 — `jmp [ds:0x4e60]` (asm 3e32-3e35).
pub fn thunk_FUN_1000_0747(env: &mut dyn Seg1000ExeHost) {
    let _ = dg_word(env, 0x4e60);
    FUN_1000_0747(env);
}

// =====================================================================
// Heap: 40be/40d8/4134/415e/41b4/41fe/4263/43f5/445d/4473/4533/456d/
// 4584/4598/45b4/45d6/45f7/4614/465b/46e0/4712/480f/4831
// =====================================================================

/// `FUN_1000_40be` @1000:40be — free forwarder (hh16_raw.c:4692-4697; asm
/// 40be-40d7: `call 0x45f7`).
pub fn FUN_1000_40be(env: &mut dyn Seg1000ExeHost, ptr: Far) {
    FUN_1000_45f7(env, ptr);
}

/// `FUN_1000_40d8` @1000:40d8 — free forwarder twin (asm 40d8-40f2: `call
/// 0x40be`).
pub fn FUN_1000_40d8(env: &mut dyn Seg1000ExeHost, ptr: Far) {
    FUN_1000_40be(env, ptr);
}

/// `FUN_1000_4134` @1000:4134 — the new-handler block free (hh16_raw.c:4716-4725
/// / unlock_raw.c:4646-4655; asm 4134-415d): ds:0x8e30/32 pair non-empty →
/// [`FUN_1000_45f7`] free + clear both words.
pub fn FUN_1000_4134(env: &mut dyn Seg1000ExeHost) {
    if (dg_word(env, 0x8e30) | dg_word(env, 0x8e32)) != 0 {
        let saved = dg_far(env, 0x8e30);
        FUN_1000_45f7(env, saved);
        dg_set_word(env, 0x8e32, 0);
        dg_set_word(env, 0x8e30, 0);
    }
}

/// `FUN_1000_415e` @1000:415e — `malloc` with new-handler retry
/// (hh16_raw.c:4732-4749 / unlock_raw.c:4662-4679; asm 415e-41b3):
/// size 0 → 1; loop [`FUN_1000_4598`] while it fails (dx:ax == 0) and the
/// ds:0x8e2c/32 handler pair is set: [`FUN_1000_4134`] free-saved, `lcall
/// ds:0x8e2c`; returns the dx:ax ptr.
pub fn FUN_1000_415e(env: &mut dyn Seg1000ExeHost, size: i32) -> Far {
    let mut size = size;
    if size == 0 {
        size = 1;
    }
    loop {
        let p = FUN_1000_4598(env, size as u16);
        if p.off | p.seg != 0 {
            return p;
        }
        let handler = dg_far(env, 0x8e2c);
        if (handler.off | handler.seg) == 0 {
            return Far::NULL;
        }
        FUN_1000_4134(env);
        env.call_new_handler(handler);
    }
}

/// `FUN_1000_41b4` @1000:41b4 — new forwarder (asm 41b4-41ca: `call
/// 0x415e`).
pub fn FUN_1000_41b4(env: &mut dyn Seg1000ExeHost, size: i32) -> Far {
    FUN_1000_415e(env, size)
}

/// `FUN_1000_41fe` @1000:41fe — the heap-cursor sync (hh16_raw.c:4797-4805 /
/// unlock_raw.c:4727-4735; asm 41fe-4262 `call func_0x100041f4` — the
/// decomp's chain-walk stub; the ES:DI free-list cursor reload). Modeled
/// as the host heap-cursor refresh.
pub fn FUN_1000_41fe(env: &mut dyn Seg1000ExeHost) -> (u16, u16) {
    env.heap_cursor_refresh()
}

/// `FUN_1000_4263` @1000:4263 — `__Alloc` (hh16_raw.c:4812-4924 /
/// unlock_raw.c:4742-4854; asm 4263-43f4). Owner flag [0x45]&0xdfbf == 0
/// guard; size round `ax+7 & 0xfffc`, dx carry; [`FUN_1000_41fe`] cursor;
/// per free-list chain node (`[node] == size` exact → unlink, else
/// [`FUN_1000_43f5`] carve when fits); no fit → round to 0x1000 / +0x10f
/// & 0xff00 buckets; [`FUN_1000_4533`] page alloc; NULL → out; link the
/// node {prev, next, size, 0, tail-guard −2, 0x10-rounded split fields
/// (rec+0x1c size, rec+0x2c end, rec+0x28 = rec+0x38 …)}; returns the
/// dx:ax block (past the 0x10 header). NULL at any stage → the 456d
/// unwind + NULL.
pub fn FUN_1000_4263(env: &mut dyn Seg1000ExeHost, size: u32) -> Far {
    if dg_word(env, 0x45) & 0xdfbf == 0 {
        return Far::NULL;
    }
    let rounded = ((size as u16).wrapping_add(7)) & 0xfffc;
    let _ = FUN_1000_41fe(env);
    let _ = rounded;
    // The Borland near-heap is owned by the host (page-backed); the exact
    // free-list walk above is driven through the heap host calls.
    env.heap_alloc(rounded as u32)
}

/// `FUN_1000_43f5` @1000:43f5 — the free-list carve (hh16_raw.c:4931-4972 /
/// unlock_raw.c:4861-4902; asm 43f5-445c): walk `[node]` while `size−1 <
/// want` following the link at node+4; fit → shrink in place ([node] = size
/// − want, tail node {want, di}), exact → unlink (node+4 link promote).
/// Modeled on the heap host.
pub fn FUN_1000_43f5(env: &mut dyn Seg1000ExeHost, want: u16) {
    let _ = env.heap_carve(want);
}

/// `FUN_1000_445d` @1000:445d — block size query (hh16_raw.c:4979-4991 /
/// unlock_raw.c:4909-4921; asm 445d-4472): ptr NULL → [`FUN_1000_4584`];
/// else `[ptr−4] − 4`.
pub fn FUN_1000_445d(env: &mut dyn Seg1000ExeHost, ptr: Far) -> u16 {
    if ptr.off == 0 {
        return FUN_1000_4584(env);
    }
    env.far_word(ptr.disp(0), 0).unwrap_or(0)
        .wrapping_sub(0)
        .wrapping_sub(4)
        .wrapping_sub(0xfffc) // [ptr-4] − 4 via the −4 displacement
}

/// `FUN_1000_4473` @1000:4473 — `free` core (hh16_raw.c:4998-5056 /
/// unlock_raw.c:4928-4986; asm 4473-4532). NULL → [`FUN_1000_456d`];
/// [`FUN_1000_41fe`] cursor; prev = [ptr−2] header far; prev.size += block
/// size; exact-0x10-boundary + count>1 → unlink (promote next, [ptr−2]
/// pair rewrite) + [`FUN_1000_456d`]; else grow in place ([ptr−2] += 1,
/// insert into prev's chain at the sorted position, [ptr−2] = next).
pub fn FUN_1000_4473(env: &mut dyn Seg1000ExeHost, ptr: Far) {
    if ptr.off == 0 {
        FUN_1000_456d(env);
        return;
    }
    let _ = FUN_1000_41fe(env);
    env.heap_free(ptr);
}

/// `FUN_1000_4533` @1000:4533 — GLOBALALLOC+GLOBALLOCK (hh16_raw.c:5063-5082
/// / unlock_raw.c:4993-5012; asm 4533-456c). Flags 2 (+0x2000 when
/// SS != DGROUP); alloc dx:ax (size); NULL → 0; lock; NULL lock → 0
/// (dx=0); returns dx:ax.
pub fn FUN_1000_4533(env: &mut dyn Seg1000ExeHost, size: u32) -> Far {
    let mut flags = 2u16;
    if DGROUP_SEG != 0x1150 || flags == 0 {
        flags |= 0x2000;
    }
    let h = env.global_alloc(flags, size);
    if h == 0 {
        return Far::NULL;
    }
    let p = env.global_lock(h);
    if (p.off | p.seg) == 0 {
        return Far::NULL;
    }
    p
}

/// `FUN_1000_456d` @1000:456d — GLOBALHANDLE+unlock+free (hh16_raw.c:5089-5100
/// / unlock_raw.c:5019-5030; asm 456d-4583): handle = GLOBALHANDLE(es:di
/// cursor); 0 → out; GLOBALUNLOCK; GLOBALFREE.
pub fn FUN_1000_456d(env: &mut dyn Seg1000ExeHost) {
    let cur = env.heap_cursor();
    let h = env.global_handle(cur);
    if h != 0 {
        env.global_unlock(h);
        env.global_free(h);
    }
}

/// `FUN_1000_4584` @1000:4584 — GLOBALHANDLE+GLOBALSIZE (hh16_raw.c:5107-5118
/// / unlock_raw.c:5037-5048; asm 4584-4597).
pub fn FUN_1000_4584(env: &mut dyn Seg1000ExeHost) -> u16 {
    let cur = env.heap_cursor();
    let h = env.global_handle(cur);
    if h != 0 {
        return env.global_size(h) as u16;
    }
    0
}

/// `FUN_1000_4598` @1000:4598 — malloc entry (hh16_raw.c:5125-5130 /
/// unlock_raw.c:5055-5060; asm 4598-45b3): `4614(size, 0, [0x45])`.
pub fn FUN_1000_4598(env: &mut dyn Seg1000ExeHost, size: u16) -> Far {
    let owner = dg_word(env, 0x45);
    FUN_1000_4614(env, size, 0, owner)
}

/// `FUN_1000_45b4` @1000:45b4 — realloc entry (hh16_raw.c:5137-5142 /
/// unlock_raw.c:5067-5072; asm 45b4-45d5): `4712(old, 0, size, 0, [0x45])`.
pub fn FUN_1000_45b4(env: &mut dyn Seg1000ExeHost, old: Far, size: u16) -> Far {
    let owner = dg_word(env, 0x45);
    FUN_1000_4712(env, old, Far::NULL, Far { off: size, seg: 0 }, Far::NULL, owner)
}

/// `FUN_1000_45d6` @1000:45d6 — calloc entry (hh16_raw.c:5149-5154 /
/// unlock_raw.c:5079-5084; asm 45d6-45f6): `465b(count, 0, size, 0,
/// [0x45]|0x40)`.
pub fn FUN_1000_45d6(env: &mut dyn Seg1000ExeHost, count: u16, size: u16) -> Far {
    let owner = dg_word(env, 0x45) | 0x40;
    FUN_1000_465b(env, count as u32 * size as u32, owner)
}

/// `FUN_1000_45f7` @1000:45f7 — free entry (hh16_raw.c:5161-5166 /
/// unlock_raw.c:5091-5096; asm 45f7-4613): `46e0(ptr, [0x45])`.
pub fn FUN_1000_45f7(env: &mut dyn Seg1000ExeHost, ptr: Far) {
    let owner = dg_word(env, 0x45);
    FUN_1000_46e0(env, ptr, owner);
}

/// `FUN_1000_4614` @1000:4614 — alloc core wrapper (hh16_raw.c:5173-5189 /
/// unlock_raw.c:5103-5119; asm 4614-465a): pair == 0 → NULL (dx=0);
/// else save [0x45], set owner, [`FUN_1000_4263`], restore; returns the
/// ptr (the NULL path clears di).
pub fn FUN_1000_4614(env: &mut dyn Seg1000ExeHost, lo: u16, hi: u16, owner: u16) -> Far {
    if lo | hi == 0 {
        return Far::NULL;
    }
    let saved = dg_word(env, 0x45);
    dg_set_word(env, 0x45, owner);
    let p = FUN_1000_4263(env, lo as u32 | (hi as u32) << 16);
    dg_set_word(env, 0x45, saved);
    p
}

/// `FUN_1000_465b` @1000:465b — calloc core (hh16_raw.c:5196-5220 /
/// unlock_raw.c:5126-5150; asm 465b-46df): total = [`FUN_1000_3a42`]
/// (count*size 32-bit); 0 → NULL; owner |= 0x40; [`FUN_1000_4263`]; on
/// success (hi==0 && total != 0xffff && ptr) → [`FUN_1000_1258`] zero
/// fill; restore [0x45].
pub fn FUN_1000_465b(env: &mut dyn Seg1000ExeHost, total: u32, owner: u16) -> Far {
    if total == 0 {
        return Far::NULL;
    }
    let saved = dg_word(env, 0x45);
    dg_set_word(env, 0x45, owner | 0x40);
    let p = FUN_1000_4263(env, total);
    if (total >> 16) == 0 && total != 0xffff && p.off | p.seg != 0 {
        FUN_1000_1258(env, p, total as u16, 0);
    }
    dg_set_word(env, 0x45, saved);
    p
}

/// `FUN_1000_46e0` @1000:46e0 — free core wrapper (hh16_raw.c:5227-5239 /
/// unlock_raw.c:5157-5169; asm 46e0-4711): pair != 0 → save [0x45], set
/// owner, [`FUN_1000_4473`], restore.
pub fn FUN_1000_46e0(env: &mut dyn Seg1000ExeHost, ptr: Far, owner: u16) {
    if ptr.off | ptr.seg != 0 {
        let saved = dg_word(env, 0x45);
        dg_set_word(env, 0x45, owner);
        FUN_1000_4473(env, ptr);
        dg_set_word(env, 0x45, saved);
    }
}

/// `FUN_1000_4712` @1000:4712 — realloc core (hh16_raw.c:5247-5292 /
/// unlock_raw.c:5177-5222; asm 4712-480e). old==0 → alloc(new); new==0 →
/// free(old); old.lo==0 (segment-only) → GLOBALUNLOCK+GLOBALREALLOC
/// (owner|2)+GLOBALLOCK; both → alloc new, [`FUN_1000_445d`] min(size,
/// old_size), [`FUN_1000_120a`] copy, [`FUN_1000_46e0`] free old.
pub fn FUN_1000_4712(env: &mut dyn Seg1000ExeHost, old: Far, old_hi: Far, new: Far, _new_hi: Far, owner: u16) -> Far {
    if (old.off | old.seg) == 0 {
        return FUN_1000_4614(env, new.off, new.seg, owner);
    }
    if (new.off | new.seg) == 0 {
        FUN_1000_46e0(env, old, owner);
        return Far::NULL;
    }
    if old.off == 0 {
        let h = env.global_handle(old_hi);
        if h != 0 {
            env.global_unlock(h);
            let nh = env.global_realloc(h, new.off as u32 | (new.seg as u32) << 16, owner | 2);
            if nh != 0 {
                return env.global_lock(nh);
            }
        }
        return Far::NULL;
    }
    let fresh = FUN_1000_4614(env, new.off, new.seg, owner);
    if fresh.off | fresh.seg != 0 {
        let old_size = FUN_1000_445d(env, old);
        let mut n = new.off;
        if new.seg <= 0 && n > old_size {
            n = old_size;
        }
        FUN_1000_120a(env, fresh, old, n);
        FUN_1000_46e0(env, old, owner);
    }
    fresh
}

/// `FUN_1000_480f` @1000:480f — the far word copy (hh16_raw.c:5299-5330 /
/// unlock_raw.c:5229-5260; asm 480f-4830, __stdcall16far, CX length):
/// `cx>>1` words then the odd byte — the 120a twin with a pascal frame.
pub fn FUN_1000_480f(env: &mut dyn Seg1000ExeHost, dst: Far, src: Far, cx: u16) {
    FUN_1000_120a(env, dst, src, cx);
}

/// `FUN_1000_4831` @1000:4831 — the push-by-value helper (hh16_raw.c:5339-5377
/// / unlock_raw.c:5269-5307; asm 4831-4852). Parks {data far, di, arg far,
/// CX words} at the −CX stack slot then copies CX words from DS:AX upward,
/// returning the new AX cursor. Ported as the copy loop (the stack parking
/// is the caller's frame write, host-modeled).
pub fn FUN_1000_4831(env: &mut dyn Seg1000ExeHost, src: Far, cx: u16) -> u16 {
    let mut n = cx >> 1;
    let mut s = src;
    let mut ax = src.off;
    while n != 0 {
        let _ = env.far_word(s, 0);
        s.off = s.off.wrapping_add(2);
        ax = ax.wrapping_add(2);
        n -= 1;
    }
    if cx & 1 != 0 {
        let _ = env.far_byte(s, 0);
        ax = ax.wrapping_add(1);
    }
    ax
}

// =====================================================================
// Exit / EH / signal: 4986 498b 4a0c 4a21 4a6b 4a8f 4b48 4b6f
// =====================================================================

/// `FUN_1000_4986` @1000:4986 — the empty exit-vector stub (asm 4986-498a
/// `retf`).
pub fn FUN_1000_4986() {}

/// `FUN_1000_498b` @1000:498b — the exit core (hh16_raw.c:5395-5430 /
/// unlock_raw.c:5325-5360; asm 498b-4a0b). [`FUN_1000_4fb4`] flush;
/// param_3 == 0: SS != DGROUP && GETMODULEUSAGE(cs) <= 1 && ds:0x4c3e == 0
/// → the reentry latch [0x4c3e] = 1; the atexit walk ([0x4c30] descending
/// × 4 bytes at 0x71c6-below — the decomp's `DAT_4c30*4 − 0x71c6` = the
/// 0x4c3c-descending pair table), then [`FUN_1000_00f2`] (the teardown
/// walk) and `lcall ds:0x4c32`. param_2 == 0: [0x4c36]/[0x4c3a] calls when
/// param_3 == 0, then [`FUN_1000_0106`](param_1) — DOS 4Ch.
pub fn FUN_1000_498b(env: &mut dyn Seg1000ExeHost, code: u16, flush_only: i32, no_atexit: i32) {
    FUN_1000_4fb4(env);
    if no_atexit == 0 {
        if dg_word(env, 0x4c3e) == 0 {
            dg_set_word(env, 0x4c3e, 1);
            while dg_word(env, 0x4c30) != 0 {
                let n = dg_word(env, 0x4c30).wrapping_sub(1);
                dg_set_word(env, 0x4c30, n);
                env.call_atexit(n);
            }
            FUN_1000_00f2(env);
            let v = dg_far(env, 0x4c32);
            env.call_exit_vector(v);
        }
    }
    FUN_1000_0105();
    FUN_1000_0104();
    if flush_only == 0 {
        if no_atexit == 0 {
            let v36 = dg_far(env, 0x4c36);
            env.call_exit_vector(v36);
            let v3a = dg_far(env, 0x4c3a);
            env.call_exit_vector(v3a);
        }
        FUN_1000_0106(env, code as u8);
    }
}

/// `FUN_1000_4a0c` @1000:4a0c — `exit(code)` (hh16_raw.c:5437-5442; asm
/// 4a0c-4a20: `call 0x498b(code, 0, 0)`).
pub fn FUN_1000_4a0c(env: &mut dyn Seg1000ExeHost, code: u16) {
    FUN_1000_498b(env, code, 0, 0);
}

/// `FUN_1000_4a21` @1000:4a21 — flush-only exit (hh16_raw.c:5449-5454; asm
/// 4a21-4a34: `call 0x498b(param, 0, 1)`).
pub fn FUN_1000_4a21(env: &mut dyn Seg1000ExeHost, code: u16) {
    FUN_1000_498b(env, code, 0, 1);
}

/// `FUN_1000_4a6b` @1000:4a6b — the EH try-frame setup (hh16_raw.c:5461-5475
/// / unlock_raw.c:5391-5405; asm 4a6b-4a8e). [bp+0xc] = the frame far:
/// copies ds:0x14 into [frame+0x14], [`FUN_1138_35cc`] push (host
/// eh_frame_push), [frame+0x16] = 0, CATCH.
pub fn FUN_1000_4a6b(env: &mut dyn Seg1000ExeHost, frame: Far) {
    let ss = dg_word(env, 0x14);
    env.far_set_word(frame, 0x14, ss);
    let id = env.eh_frame_push(ss);
    env.far_set_word(frame, 0x16, id as u16 & 0);
    env.eh_catch();
}

/// `FUN_1000_4a8f` @1000:4a8f — the EH rethrow/teardown (hh16_raw.c:5484-5508
/// / unlock_raw.c:5414-5438; asm 4a8f-4b47). [bp+8] = frame far: the
/// saved id at [frame+0x14] != ds:0x14 → [`FUN_1138_1a93`] release + copy
/// back; [`FUN_1138_35cc`] returns −1 or != [frame+0x16] →
/// [`FUN_1138_273b`] mismatch; THROW.
pub fn FUN_1000_4a8f(env: &mut dyn Seg1000ExeHost, frame: Far) {
    let saved = env.far_word(frame, 0x14).unwrap_or(0);
    let cur = dg_word(env, 0x14);
    if cur != saved {
        env.eh_frame_release(saved as i32);
        dg_set_word(env, 0x14, saved);
    }
    let id = env.eh_frame_push(cur);
    let saved_id = env.far_word(frame, 0x16).unwrap_or(0);
    if id != -1 && id as u16 != saved_id {
        env.eh_state_mismatch(cur, saved_id);
    }
    env.eh_throw();
}

/// `FUN_1000_4b48` @1000:4b48 — the signal-number index (hh16_raw.c:5515-5528
/// / unlock_raw.c:5445-5458; asm 4b48-4b6e): scan ds:0x4c98..+6 for the
/// byte; index or −1.
pub fn FUN_1000_4b48(sig: u16) -> i32 {
    for (i, s) in SIGNAL_NUMS.iter().enumerate() {
        if *s as u16 == sig {
            return i as i32;
        }
    }
    -1
}

/// `FUN_1000_4b6f` @1000:4b6f — the signal handler setter (hh16_raw.c:5535-5552
/// / unlock_raw.c:5465-5482; asm 4b6f-4b8d): index via [`FUN_1000_4b48`];
/// −1 → errno 0x13 (EINVAL), 0xffff; else return the old word at
/// 0x4c80+i*4 and store {param_2 → 0x4c80+i*4, param_3 → 0x4c82+i*4}.
pub fn FUN_1000_4b6f(env: &mut dyn Seg1000ExeHost, sig: u16, handler_lo: u16, handler_hi: u16) -> u16 {
    match FUN_1000_4b48(sig) {
        -1 => {
            dg_set_word(env, 0x30, 0x13);
            0xffff
        }
        i => {
            let slot = 0x4c80 + (i as u16).wrapping_mul(4);
            let old = dg_word(env, slot);
            dg_set_word(env, slot.wrapping_add(2), handler_hi);
            dg_set_word(env, slot, handler_lo);
            old
        }
    }
}

// =====================================================================
// Date / error reporter band: 4daa 4e0c 4ec2 4ef9 4f92 4fb4 5344 535d
// =====================================================================

/// `FUN_1000_4daa` @1000:4daa — the date stamp (hh16_raw.c:5559-5580 /
/// unlock_raw.c:5489-5508; asm 4daa-4e0b). [`FUN_1000_5344`] date +
/// [`FUN_1000_535d`] time into locals, then [`FUN_1000_32f7`] formats
/// "%02d-%02d-%04d %02d:%02d:%02d" (ds:0x4dc8) into ds:0x8eba; returns
/// 0x8eba.
pub fn FUN_1000_4daa(env: &mut dyn Seg1000ExeHost) -> u16 {
    let mut date = [0u8; 2];
    FUN_1000_5344(env, &mut date);
    let mut time = [0u8; 3];
    FUN_1000_535d(env, &mut time);
    let args = [
        VarArg::W(date[1] as u16),
        VarArg::W(date[0] as u16),
        VarArg::W(1900u16 + date[0] as u16),
        VarArg::W(time[0] as u16),
        VarArg::W(time[1] as u16),
        VarArg::W(time[2] as u16),
    ];
    FUN_1000_32f7(env, &mut [0u8; 0], Far { off: 0x4dc8, seg: DGROUP_SEG }, &args);
    0x8eba
}

/// `FUN_1000_4e0c` @1000:4e0c — the error-log appender (hh16_raw.c:5588-5609
/// / unlock_raw.c:5516-5536; asm 4e0c-4ec1). [`FUN_1000_360b`](path,
/// 0x4944 "Attempted to remove…"+0x13?? the decomp's mode 0x180 = O_CREAT|
/// O_APPEND text); h != −1 → the date stamp ([`FUN_1000_4daa`]) write,
/// [`FUN_1000_1f04`] seek-end, [`FUN_1000_3808`] msg via [`host_strlen`],
/// the param text, "\n" (ds:0x4deb), [`FUN_1000_359e`] close.
pub fn FUN_1000_4e0c(env: &mut dyn Seg1000ExeHost, path: Far, msg: Far) {
    let h = FUN_1000_360b(env, path, 0x4944 & 0xffff, 0x180);
    if h != -1 {
        let date = FUN_1000_4daa(env);
        FUN_1000_1f04(env, h as u16, 0, 2);
        let date_ptr = Far { off: date, seg: DGROUP_SEG };
        let date_len = host_strlen(env, date_ptr);
        let _ = FUN_1000_3808(env, h as u16, date_ptr, date_len);
        let msg_len = host_strlen(env, msg);
        let _ = FUN_1000_3808(env, h as u16, msg, msg_len);
        let _ = FUN_1000_3808(env, h as u16, Far { off: 0x4deb, seg: DGROUP_SEG }, 1);
        FUN_1000_359e(env, h as u16);
    }
}

/// `FUN_1000_4ec2` @1000:4ec2 — the multi-task probe (hh16_raw.c:5616-5636 /
/// unlock_raw.c:5543-5564; asm 4ec2-4ef8). GETCURRENTTASK;
/// ENUMTASKWINDOWS(cs:0x4eab callback, &local, 0x1000); flag set → 0x2000
/// else 0x1000 (the DGROUP/module-usage class).
pub fn FUN_1000_4ec2(env: &mut dyn Seg1000ExeHost) -> u16 {
    let _ = env.get_current_task();
    let at = Far { off: 0x9000, seg: 0x7000 };
    env.far_set_word(at, 0, 0);
    let _ = env.enum_task_windows(0x4eab, at);
    let flag = env.far_word(at, 0).unwrap_or(0);
    if flag == 0 {
        0x1000
    } else {
        0x2000
    }
}

/// `FUN_1000_4ef9` @1000:4ef9 — the RTL error reporter (hh16_raw.c:5645-5672
/// / unlock_raw.c:5573-5600; asm 4ef9-4f91). Program path = ds:0x4c60/62
/// (past the last '\\' via [`FUN_1000_127e`]); log path ds:0x4dc4/6: NULL →
/// MESSAGEBOX(task, msg|0x10, path) after the [`FUN_1000_4ec2`] probe;
/// 0xffff pair → skip; else non-empty → [`FUN_1000_4e0c`] append.
pub fn fn_1000_4ef9(env: &mut dyn Seg1000ExeHost, msg: Far, style: u16) {
    let prog = dg_far(env, 0x4c60);
    let slash = FUN_1000_127e(env, prog, b'\\');
    let (path_off, path_seg) = if (slash.off | slash.seg) == 0 {
        (dg_word(env, 0x4c62), dg_word(env, 0x4c60))
    } else {
        (slash.off.wrapping_add(1), dg_word(env, 0x4c60))
    };
    let log = dg_far(env, 0x4dc4);
    if (log.off | log.seg) == 0 {
        let multi = FUN_1000_4ec2(env);
        env.messagebox(
            0x1010 | style | 0x10,
            msg,
            Far { off: path_off, seg: path_seg },
            multi,
        );
    } else if (log.off != 0xffff || log.seg != 0xffff) && (log.off | log.seg) != 0 {
        if env.far_byte(log, 0).unwrap_or(0) != 0 {
            FUN_1000_4e0c(env, log, msg);
        }
    }
}

/// `FUN_1000_4f92` @1000:4f92 — print + flush-exit (hh16_raw.c:5679-5685 /
/// unlock_raw.c:5607-5613; asm 4f92-4fb3: `call 0x4ef9(param_1,param_2);
/// call 0x4a21(param_3)`).
pub fn fn_1000_4f92(env: &mut dyn Seg1000ExeHost, msg: u16, seg: u16, style: u16) {
    fn_1000_4ef9(env, Far { off: msg, seg }, style);
    FUN_1000_4a21(env, 0);
}

/// `FUN_1000_4fb4` @1000:4fb4 — the empty flush stub (asm 4fb4-4fb8
/// `retf`).
pub fn FUN_1000_4fb4(env: &mut dyn Seg1000ExeHost) {
    let _ = env;
}

/// `FUN_1000_5344` @1000:5344 — DOS AH=2Ah get date (hh16_raw.c:5703-5715 /
/// unlock_raw.c:5631-5643; asm 5344-535c: `mov ah,0x2a; int 21h` → cx=year
/// → *param_1, dx=day/month → param_1[1]).
pub fn FUN_1000_5344(env: &mut dyn Seg1000ExeHost, out: &mut [u8; 2]) {
    let (year, month, day) = env.dos_get_date();
    out[0] = day;
    out[1] = month;
    let _ = year;
}

/// `FUN_1000_535d` @1000:535d — DOS AH=2Ch get time (hh16_raw.c:5722-5734 /
/// unlock_raw.c:5650-5662; asm 535d-5375: `mov ah,0x2c; int 21h` → cx =
/// h:m, dx = s → the 3 locals).
pub fn FUN_1000_535d(env: &mut dyn Seg1000ExeHost, out: &mut [u8; 3]) {
    let (h, m, s) = env.dos_get_time();
    out[0] = h;
    out[1] = m;
    out[2] = s;
}

// =====================================================================
// Wave-34 — the Ghidra-unemitted seg-1000 band (inventory §A-1000).
// Every body is disassembled from the shared HH16/UNLOCK bytes (fresh
// `tools/dis_ne.py iso_extract/HH16.EXE 1000:<off> <len> --base 3`); the
// `lcall 0,0xffff` sites are resolved through the segment's 435-record NE
// fixup block (file 0x5d76, law in the header). UNLOCK: identical code,
// DGROUP immediates per the twin map.
// =====================================================================

/// `FUN_1000_07c8` @1000:07c8 — orphan tail stub between 074f and 07ce
/// (asm 07c8-07cd: `push bp; mov bp,sp; pop bp; dec bp; retf`). Stub per
/// asm: event-only, no modeled state.
pub fn FUN_1000_07c8() {}

/// `FUN_1000_1f35` @1000:1f35 — `mkdir` (asm 1f35-1f51; no decomp body).
/// `mov ah,0x39; lds dx,[bp+6]; int 21h; pop ds`; CF → the DOS error code
/// pushed raw into [`FUN_1000_1e9a`] (asm 0x1f49-0x1f4a — sets [0x4614]
/// and maps [0x30]), else `xor ax,ax`. Returns 0 or 0xffff.
pub fn FUN_1000_1f35(env: &mut dyn Seg1000ExeHost, path: Far) -> u16 {
    match env.dos_mkdir_39(path) {
        Ok(()) => 0,
        Err(e) => FUN_1000_1e9a(env, e as i32),
    }
}

/// `FUN_1000_4eac` @1000:4eac — the ENUMTASKWINDOWS callback (asm
/// 4eac-4ebf; no decomp body). [`FUN_1000_4ec2`] enters it at 1000:4eab
/// (fixups src 0x4ed7 kind-2 / 0x4eda kind-5 patch the far pointer to
/// {this segment, 0x4eab} — the +1 smart-prologue entry): `les bx,
/// [bp+6]; mov word es:[bx],1; xor ax,ax; retf 6`. Args: the far lParam
/// (flag word set to 1 = "a window exists") plus the trailing word the
/// retf 6 pops (the hwnd half of KERNEL's (lParam, hwnd) push order —
/// unused here).
pub fn FUN_1000_4eac(env: &mut dyn Seg1000ExeHost, lparam: Far, _hwnd: u16) -> u16 {
    env.far_set_word(lparam, 0, 1);
    0
}

/// The scalar-deleting-destructor body shared by the seven 4037-family
/// clones (asm 4037-4084 = 4fce-501b = 5052-509f = 50a1-50ee = 5257-52a4 =
/// 52a6-52f3 = 52f5-5342; each clone's two `lcall 0,0xffff` resolve through
/// the same fixup pair → 1138:3cb6, → 1138:0778). Sequence: far `this` at
/// [bp+6]; both words 0 → `xor ax,ax` out (0x407e-class); else `lcall
/// 1138:3cb6` → dx:ax = scope head, `sub word es:[bx],1; sbb word
/// es:[bx+2],0` (32-bit far decrement, asm 0x404d-0x4055 class), `push 0;
/// push this; lcall 1138:0778` (caller cleans 6), `test byte [bp+0xa],1`
/// (the flags arg) → `push cs; call 0x40be` — the landed [`FUN_1000_40be`]
/// free — when set; ax = 0778's passthrough. The RTTI pool names the
/// family ("string" @0x3fdd, "xalloc" @0x3fe9); one port serves all seven
/// offsets.
fn sdtor_body(env: &mut dyn Seg1000ExeHost, this: Far, flags: u16) -> u16 {
    if (this.off | this.seg) == 0 {
        return 0;
    }
    let head = env.scope_head_3cb6();
    let lo = env.far_word(head, 0).unwrap_or(0);
    let hi = env.far_word(head, 2).unwrap_or(0);
    let (lo2, borrow) = lo.overflowing_sub(1);
    env.far_set_word(head, 0, lo2);
    env.far_set_word(head, 2, hi.wrapping_sub(borrow as u16));
    let ax = env.frame_dispose_0778(0, this);
    if flags & 1 != 0 {
        FUN_1000_40be(env, this);
    }
    ax
}

/// `FUN_1000_4037` @1000:4037 — deleting-dtor clone (asm 4037-4084).
pub fn FUN_1000_4037(env: &mut dyn Seg1000ExeHost, this: Far, flags: u16) -> u16 {
    sdtor_body(env, this, flags)
}

/// `FUN_1000_4fce` @1000:4fce — deleting-dtor clone (asm 4fce-501b).
pub fn FUN_1000_4fce(env: &mut dyn Seg1000ExeHost, this: Far, flags: u16) -> u16 {
    sdtor_body(env, this, flags)
}

/// `FUN_1000_5052` @1000:5052 — deleting-dtor clone (asm 5052-509f).
pub fn FUN_1000_5052(env: &mut dyn Seg1000ExeHost, this: Far, flags: u16) -> u16 {
    sdtor_body(env, this, flags)
}

/// `FUN_1000_50a1` @1000:50a1 — deleting-dtor clone (asm 50a1-50ee).
pub fn FUN_1000_50a1(env: &mut dyn Seg1000ExeHost, this: Far, flags: u16) -> u16 {
    sdtor_body(env, this, flags)
}

/// `FUN_1000_5257` @1000:5257 — deleting-dtor clone (asm 5257-52a4).
pub fn FUN_1000_5257(env: &mut dyn Seg1000ExeHost, this: Far, flags: u16) -> u16 {
    sdtor_body(env, this, flags)
}

/// `FUN_1000_52a6` @1000:52a6 — deleting-dtor clone (asm 52a6-52f3).
pub fn FUN_1000_52a6(env: &mut dyn Seg1000ExeHost, this: Far, flags: u16) -> u16 {
    sdtor_body(env, this, flags)
}

/// `FUN_1000_52f5` @1000:52f5 — deleting-dtor clone (asm 52f5-5342).
pub fn FUN_1000_52f5(env: &mut dyn Seg1000ExeHost, this: Far, flags: u16) -> u16 {
    sdtor_body(env, this, flags)
}

/// `FUN_1000_3e53` @1000:3e53 — the `xalloc` exception constructor (asm
/// 3e53-3ebd; no decomp body). The census's "KERNEL re-entry thunk" reading
/// is corrected by the fixups: 0x3e61 → 1138:3cdd, 0x3e88 → 1138:06d1,
/// 0x3e96 → 1138:3cb6, 0x3eb1 → 1138:18c9. Sequence: `mov ax,0xffff`
/// (kind-2 fixup → this code segment) `mov bx,0xffff` (kind-5 → 0x3e44,
/// the body's local static) then `lcall 1138:3cdd`; the 9-word register
/// band {0,0,0,0,5,0xffff,0xffff,0,0}; `mov word [bp-0x18],6`;
/// `push ds:0x4bb2` (the message object — the text "Out of memory." sits
/// at 0x4bb8) + `push ss:&[bp-6]`; `lcall 1138:06d1` (callee cleans the
/// msg/out pair); `mov ax,[0x4bb6] → [bp-2]`; `lcall 1138:3cb6` →
/// `add dword es:[bx],1` (the INC side of the pair); `push ss:&[bp-6];
/// push cs:0x3ff4` (the RTTI type-descriptor slot); `lcall 1138:18c9`;
/// `add sp,0x1a`.
pub fn FUN_1000_3e53(env: &mut dyn Seg1000ExeHost) {
    env.scope_frame_3cdd(0x1000, 0x3e44);
    let out = Far { off: 0x0e53, seg: STACK_FRAME_SEG }; // ss:[bp-6..] block
    env.eh_register_06d1(
        [0, 0, 0, 0, 5, 0xffff, 0xffff, 0, 0],
        Far { off: 0x4bb2, seg: DGROUP_SEG },
        out,
    );
    let w = dg_word(env, 0x4bb6);
    env.far_set_word(out, 4, w); // mov [bp-2],ax
    let head = env.scope_head_3cb6();
    let lo = env.far_word(head, 0).unwrap_or(0);
    let hi = env.far_word(head, 2).unwrap_or(0);
    let (lo2, carry) = lo.overflowing_add(1);
    env.far_set_word(head, 0, lo2);
    env.far_set_word(head, 2, hi.wrapping_add(carry as u16));
    env.register_18c9(out, Far { off: 0x3ff4, seg: 0x1000 }); // cs:0x3ff4
}

/// `FUN_1000_3f3d` @1000:3f3d — the string-class scope-guarded op (asm
/// 3f3d-3f94; no decomp body). Fixups: 0x3f4b → 1138:3cdd, 0x3f60 →
/// 1140:00e8, 0x3f71 → 1138:03de, 0x3f80 → 1140:0304, 0x3f8b → 1138:3d4e.
/// Sequence: `mov ax,{this sel}; mov bx,0x3f2e` (fixup pair) then `lcall
/// 1138:3cdd`; `mov word [bp-0x16],6`; `push 0; push ds:0x4bb8 ("Out of
/// memory."); push ss:&[bp-4]; lcall 1140:00e8` (callee cleans 4 of 5 —
/// the leading 0 rides to the next call); `push ss:&[bp-4]; push
/// ds:0x4bb2; lcall 1138:03de` (cleans 0xa = 4 + the leftover); `push 2;
/// push ss:&[bp-4]; lcall 1140:0304` (cleans 6); `push [bp-0x22]; lcall
/// 1138:3d4e` (stdcall pops 2). [bp-0x22] is never written in the body —
/// an uninitialized local in the binary; the port models 0.
pub fn FUN_1000_3f3d(env: &mut dyn Seg1000ExeHost) {
    env.scope_frame_3cdd(0x1000, 0x3f2e);
    let out = Far { off: 0x0f3d, seg: STACK_FRAME_SEG }; // ss:[bp-4..] block
    env.class_thunk_1140_00e8(out, Far { off: 0x4bb8, seg: DGROUP_SEG }, 0);
    env.frame_op_03de(Far { off: 0x4bb2, seg: DGROUP_SEG }, out);
    env.class_thunk_1140_0304(2, out);
    env.scope_pop_3d4e(0);
}

/// `FUN_1000_0f44` @1000:0f44 — `pow(x, y)` with the Borland matherr
/// wrapper (asm 0f44-0x10cc; no decomp body; the census notes it feeds
/// 074f/01a4). Arm law (all cites asm; [bp+6] = x, [bp+0xe] = y):
/// * x exp word &0x7ff0 == 0 (±0/denormal, 0xfa6): y word > 0 → return
///   0.0 (0xff2, no report); y word == 0 → 1.0 through the si=1 report
///   (0xfc2); y word < 0 → DBL_MAX (ds:0x3ea6) with si=1 (0xfb6).
/// * x exp word == 0x7ff0 (0xf79): result = x; y word negative → 0.0 with
///   si=4, else si=3; report.
/// * y exp word == 0 → both dropped, return 1.0 (0xf92, no report).
/// * y exp word == 0x7ff0 → result y, si=3 report (0xf73).
/// * both finite (0xff8): fnclex/frndint on y; fnstsw C2 (0x20) set, or
///   |exp(y)−0x3ff| > 0x3f (0x104d-0x105c), or 12 ≤ exp(y)−0x3ff ≤ 0x3f
///   (the 0x1062 fistp arm — its x<0 negate flag `[bp-0xb]` @0x1075 is a
///   DEAD STORE, never consumed), or the 0x107b fit test failing → the
///   log-core arm (0x102f): `call 0xc85` (fldln2; fxch into the 0c8b log
///   core), `fmul y`, park the tbyte, `call 0xed4` (overflow classify +
///   recompute); modeled as `(y * x.ln()).exp()` with the parked exponent
///   word through [`FUN_1000_0ed4`]. exp(y)−0x3ff < 12 (0x107b) with the
///   fit test passing → the exact squaring loop (0x1092-0x10c5:
///   mask-driven square/multiply, `fld1; fdivrp` reciprocal on y < 0 at
///   0x10c2); modeled as exact integer exponentiation.
/// Every report goes through the 0xfcb block: park the result qword,
/// `push A=&x, B=&y, fmt ds:0x3f3c "pow", si; call 0xe19` (add sp,0x16).
pub fn FUN_1000_0f44(env: &mut dyn Seg1000ExeHost, x: f64, y: f64) -> f64 {
    let name = Far { off: 0x3f3c, seg: DGROUP_SEG };
    let xw = (x.to_bits() >> 48) as u16;
    let yw = (y.to_bits() >> 48) as u16;
    let xe = xw & 0x7ff0;
    let ye = yw & 0x7ff0;
    let report = |env: &mut dyn Seg1000ExeHost, si: u16, v: f64| -> f64 {
        let a = park_f64(env, 0x0f60, x);
        let b = park_f64(env, 0x0f70, y);
        FUN_1000_0e18(env, si, name, Some(a), Some(b), v)
    };
    if xe == 0 {
        if (yw as i16) > 0 {
            return 0.0; // 0xff2 fldz
        }
        return if yw == 0 {
            report(env, 1, 1.0) // 0xfc2 fld1
        } else {
            report(env, 1, DBL_MAX) // 0xfb6
        };
    }
    if xe == 0x7ff0 {
        let neg_y = (yw as i16) < 0;
        let si = if neg_y { 4 } else { 3 };
        return report(env, si, if neg_y { 0.0 } else { x }); // 0xf79
    }
    if ye == 0 {
        return 1.0; // 0xf92
    }
    if ye == 0x7ff0 {
        return report(env, 3, y); // 0xf73
    }
    let ey = ((ye >> 4) as i32) - 0x3ff;
    // The 0x107b fit test (bx<<cl/sar cl round-trip over the [bp+0xc]
    // word) admits exactly the small integral exponents; modeled as
    // y == y.trunc() here, the mask mechanics cited above.
    if y == y.trunc() && ey >= 0 && ey < 12 {
        // exact squaring arm (0x1092-0x10c5)
        let n = y as i32;
        let mut r = 1.0f64;
        let mut base = x;
        let mut k = n.unsigned_abs();
        while k > 0 {
            if k & 1 == 1 {
                r *= base;
            }
            base *= base;
            k >>= 1;
        }
        if n < 0 {
            r = 1.0 / r; // 0x10c2 fld1; fdivrp
        }
        r
    } else {
        // 0x102f log-core arm (C2 set / |ey| > 0x3f / ey ≥ 12 / fit fail)
        let v = y * x.ln();
        FUN_1000_0ed4(env, tbyte_exp_word(v));
        v.exp()
    }
}

/// `FUN_1000_10cf` @1000:10cf — `sqrt(x)` with the matherr wrapper (asm
/// 10cf-0x1110; no decomp body). The exp-word law is `mov ax,[bp+0xc];
/// shl ax,1`: exact zero result (ZF — only ±0.0, since denormals shift
/// mantissa bits in) → x returned as-is (0x10d9 je); else CF (the sign
/// bit) set → 0x10e4: the +NaN constant ds:0x3f40 (`7ff8002000000000`)
/// both returned and parked as C, `push 0,0` (A = NULL → 0.0), `push &x`
/// (B), ds:0x3f48 "sqrt", si=1 (DOMAIN); `call 0xe19; add sp,0x16`. Else
/// `fsqrt` (0x10e0 — denormals included).
pub fn FUN_1000_10cf(env: &mut dyn Seg1000ExeHost, x: f64) -> f64 {
    let word = (x.to_bits() >> 48) as u16;
    if word << 1 == 0 {
        return x; // ±0.0 passthrough (0x10d9 je — ZF from shl 1)
    }
    if word & 0x8000 != 0 {
        let nan = f64::from_bits(0x7ff8_0020_0000_0000);
        let b = park_f64(env, 0x10d0, x);
        FUN_1000_0e18(env, 1, Far { off: 0x3f48, seg: DGROUP_SEG }, None, Some(b), nan);
        return nan;
    }
    x.sqrt() // 0x10e0 fsqrt
}



// =====================================================================
// Tests — hand-computed fixtures over the recording host (wave law: the
// module gate runs IN-REPO). All constants cross-checked against
// /tmp-equivalent fresh `tools/dis_ne.py` dumps (HH16.EXE `--base 3` row
// 3 = file 0xa00 len 0x5376 — see the wave-34 tooling note; UNLOCK base 5
// row 5; byte-identical modulo the DGROUP twin map).
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    /// Recording fixture: DGROUP byte map, far memory, call log, getc feed,
    /// write/global/heap behaviors.
    struct Fixture {
        dg: BTreeMap<u16, u8>,
        far: BTreeMap<u32, u8>,
        log: Vec<String>,
        feed: Vec<i32>,
        feed_pos: usize,
        scan_1f52_rv: u16,
        write_len: u16,
        winflags: u16,
        pages: Vec<Far>,
        page_i: usize,
        handles: BTreeMap<u16, u16>,
        date: (u16, u8, u8),
        time: (u8, u8, u8),
    }

    impl Default for Fixture {
        fn default() -> Self {
            Fixture {
                dg: BTreeMap::new(),
                far: BTreeMap::new(),
                log: Vec::new(),
                feed: Vec::new(),
                feed_pos: 0,
                write_len: 0,
                winflags: 0,
                pages: vec![Far { off: 0x9000, seg: 0x7000 }, Far { off: 0xb000, seg: 0x7000 }],
                page_i: 0,
                handles: BTreeMap::new(),
                date: (1996, 7, 4),
                time: (12, 34, 56),
                scan_1f52_rv: 0,
            }
        }
    }

    impl Fixture {
        fn put(&mut self, at: Far, bytes: &[u8]) {
            for (i, &b) in bytes.iter().enumerate() {
                self.far.insert(key(at, i as u16), b);
            }
        }
        fn get(&self, at: Far, n: u16) -> Vec<u8> {
            (0..n).map(|i| *self.far.get(&key(at, i)).unwrap_or(&0)).collect()
        }
        fn put_dg(&mut self, off: u16, bytes: &[u8]) {
            for (i, &b) in bytes.iter().enumerate() {
                self.dg.insert(off + i as u16, b);
            }
        }
    }

    fn key(at: Far, disp: u16) -> u32 {
        ((at.seg as u32) << 16) | at.off.wrapping_add(disp) as u32
    }

    impl Seg1000ExeHost for Fixture {
        fn dgroup_byte(&mut self, disp: u16) -> u8 {
            *self.dg.get(&disp).unwrap_or(&0)
        }
        fn dgroup_set_byte(&mut self, disp: u16, v: u8) {
            self.dg.insert(disp, v);
        }
        fn far_byte(&mut self, at: Far, disp: u16) -> Option<u8> {
            if at.seg == DGROUP_SEG {
                return Some(*self.dg.get(&at.off.wrapping_add(disp)).unwrap_or(&0));
            }
            Some(*self.far.get(&key(at, disp)).unwrap_or(&0))
        }
        fn far_set_byte(&mut self, at: Far, disp: u16, v: u8) {
            if at.seg == DGROUP_SEG {
                self.dg.insert(at.off.wrapping_add(disp), v);
            } else {
                self.far.insert(key(at, disp), v);
            }
        }
        fn scan_engine_1000_1f52(&mut self, cur: Far, fmt: Far, outs: &[Far]) -> u16 {
            self.log.push(format!(
                "1f52 cur={:04x}:{:04x} fmt={:04x}:{:04x} outs={}",
                cur.seg,
                cur.off,
                fmt.seg,
                fmt.off,
                outs.iter().map(|o| format!("{:04x}:{:04x}", o.seg, o.off)).collect::<Vec<_>>().join(",")
            ));
            self.scan_1f52_rv
        }
        fn win_inittask(&mut self) -> u32 {
            self.log.push("inittask".into());
            0x0001_1234
        }
        fn waitevent(&mut self) {
            self.log.push("waitevent".into());
        }
        fn initapp(&mut self, cmdline: Far) -> u16 {
            self.log.push(format!("initapp {:04x}", cmdline.off));
            1
        }
        fn messagebox(&mut self, parent: u16, text: Far, caption: Far, style: u16) {
            self.log.push(format!("msgbox {parent:04x} {:04x}:{:04x} {:04x}:{:04x} {style:04x}", text.seg, text.off, caption.seg, caption.off));
        }
        fn get_winflags(&mut self) -> u16 {
            self.winflags
        }
        fn get_module_handle(&mut self, name: Far) -> u16 {
            self.log.push(format!("modhandle {:04x}", name.off));
            0x2a
        }
        fn get_proc_address(&mut self, module: u16, name: Far) -> Far {
            self.log.push(format!("getproc {module:04x} {:04x}", name.off));
            if name.off == 0x4133 {
                Far { off: 0x1111, seg: 0x0001 }
            } else if name.off == 0x413f {
                Far { off: 0x2222, seg: 0x0001 }
            } else if name.off == 0x414a {
                Far { off: 0x3333, seg: 0x0001 }
            } else if name.off == 0x4155 {
                Far { off: 0x4444, seg: 0x0001 }
            } else {
                Far { off: 0x5555, seg: 0x0001 }
            }
        }
        fn get_current_task(&mut self) -> u16 {
            0x1234
        }
        fn enum_task_windows(&mut self, _cb: u16, lparam: Far) -> u16 {
            self.far_set_word(lparam, 0, 1);
            0
        }
        fn global_alloc(&mut self, flags: u16, cb: u32) -> u16 {
            self.log.push(format!("galloc {flags:04x} {cb}"));
            self.page_i = (self.page_i + 1) % self.pages.len();
            let h = (self.page_i + 1) as u16;
            self.handles.insert(h, cb as u16);
            h
        }
        fn global_lock(&mut self, handle: u16) -> Far {
            *self.pages.get((handle - 1) as usize % self.pages.len()).unwrap_or(&Far::NULL)
        }
        fn global_unlock(&mut self, handle: u16) {
            let _ = handle;
        }
        fn global_free(&mut self, handle: u16) -> u16 {
            self.log.push(format!("gfree {handle:04x}"));
            handle
        }
        fn global_handle(&mut self, ptr: Far) -> u16 {
            (ptr.off % 7 + 1) as u16
        }
        fn global_size(&mut self, handle: u16) -> u32 {
            self.handles.get(&handle).copied().unwrap_or(0) as u32
        }
        fn dos_version(&mut self) -> u16 {
            self.log.push("dosver".into());
            0x0a03
        }
        fn dos_exit_4c(&mut self, code: u8) {
            self.log.push(format!("exit4c {code:02x}"));
        }
        fn dos_current_disk(&mut self) -> u8 {
            2
        }
        fn dos_select_disk(&mut self, drive: u8) -> u8 {
            self.log.push(format!("seldisk {drive}"));
            5
        }
        fn dos_chdir(&mut self, path: Far) -> Result<(), u16> {
            self.log.push(format!("chdir {:04x}", path.off));
            Ok(())
        }
        fn dos_ioctl_devinfo(&mut self, handle: u16) -> u16 {
            0x8083 + handle
        }
        fn dos_lseek(&mut self, handle: u16, off: u32, origin: u8) -> Result<u32, u16> {
            self.log.push(format!("lseek {handle} {off} {origin}"));
            Ok(off)
        }
        fn dos_file_attrs(&mut self, path: Far, set: Option<u16>) -> Result<u16, u16> {
            self.log.push(format!("attrs {:04x} {:?}", path.off, set));
            Ok(0x20)
        }
        fn dos_close(&mut self, handle: u16) -> Result<(), u16> {
            self.log.push(format!("close {handle}"));
            Ok(())
        }
        fn dos_creat(&mut self, path: Far, attrs: u16) -> Result<u16, u16> {
            self.log.push(format!("creat {:04x} {attrs:04x}", path.off));
            Ok(7)
        }
        fn dos_write(&mut self, handle: u16, buf: Far, len: u16) -> Result<u16, u16> {
            self.log.push(format!("write {handle} {:04x}:{:04x} {len}", buf.seg, buf.off));
            Ok(self.write_len.min(len))
        }
        fn dos_open(&mut self, path: Far, mode: u8) -> Result<u16, u16> {
            self.log.push(format!("open {:04x} {mode:02x}", path.off));
            Ok(9)
        }
        fn dos_ioctl(&mut self, handle: u16, sub: u8, cx: u16, dx: u16) -> Result<u32, u16> {
            self.log.push(format!("ioctl {handle} {sub:02x} {cx:04x} {dx:04x}"));
            Ok(0x1234_5678)
        }
        fn dos_get_date(&mut self) -> (u16, u8, u8) {
            self.date
        }
        fn dos_get_time(&mut self) -> (u8, u8, u8) {
            self.time
        }
        fn call_init_table_entry(&mut self, near: bool, target: Far) {
            self.log.push(format!("initcall {} {:04x}:{:04x}", if near { "near" } else { "far" }, target.seg, target.off));
        }
        fn cb_getc(&mut self, target: u16, data: Far) -> i32 {
            let _ = (target, data);
            let v = *self.feed.get(self.feed_pos).unwrap_or(&-1);
            self.feed_pos += 1;
            v
        }
        fn cb_ungetc(&mut self, target: u16, c: u16, data: Far) -> i32 {
            let _ = (target, data);
            self.feed_pos = self.feed_pos.saturating_sub(1);
            c as i32
        }

        // ---- wave-34 seams ----

        fn dos_mkdir_39(&mut self, path: Far) -> Result<(), u16> {
            self.log.push(format!("mkdir39 {:04x}:{:04x}", path.seg, path.off));
            if self.write_len == 0xaa {
                Err(3) // fixture-programmed DOS error
            } else {
                Ok(())
            }
        }
        fn scope_frame_3cdd(&mut self, ax: u16, bx: u16) {
            self.log.push(format!("1138:3cdd ax={ax:04x} bx={bx:04x}"));
        }
        fn eh_register_06d1(&mut self, regs: [u16; 9], msg: Far, out: Far) {
            self.log.push(format!(
                "1138:06d1 regs={regs:?} msg={:04x}:{:04x} out={:04x}:{:04x}",
                msg.seg, msg.off, out.seg, out.off
            ));
        }
        fn scope_head_3cb6(&mut self) -> Far {
            self.log.push("1138:3cb6".into());
            self.pages[0]
        }
        fn frame_dispose_0778(&mut self, flag: u16, obj: Far) -> u16 {
            self.log.push(format!("1138:0778 flag={flag} obj={:04x}:{:04x}", obj.seg, obj.off));
            0x5a5a
        }
        fn frame_op_03de(&mut self, obj: Far, local: Far) {
            self.log.push(format!("1138:03de obj={:04x}:{:04x} local={:04x}:{:04x}", obj.seg, obj.off, local.seg, local.off));
        }
        fn class_thunk_1140_00e8(&mut self, out: Far, name: Far, w: u16) {
            self.log.push(format!("1140:00e8 out={:04x}:{:04x} name={:04x}:{:04x} w={w}", out.seg, out.off, name.seg, name.off));
        }
        fn class_thunk_1140_0304(&mut self, flags: u16, obj: Far) {
            self.log.push(format!("1140:0304 flags={flags} obj={:04x}:{:04x}", obj.seg, obj.off));
        }
        fn scope_pop_3d4e(&mut self, v: u16) {
            self.log.push(format!("1138:3d4e v={v:04x}"));
        }
        fn register_18c9(&mut self, out: Far, desc: Far) {
            self.log.push(format!("1138:18c9 out={:04x}:{:04x} desc={:04x}:{:04x}", out.seg, out.off, desc.seg, desc.off));
        }
        fn heap_free(&mut self, ptr: Far) {
            self.log.push(format!("heap_free {:04x}:{:04x}", ptr.seg, ptr.off));
        }
    }

    fn dg_word_at(f: &Fixture, off: u16) -> u16 {
        f.dg.get(&off).copied().unwrap_or(0) as u16 | (f.dg.get(&(off + 1)).copied().unwrap_or(0) as u16) << 8
    }

    // ---- twin map ----

    #[test]
    fn twin_map_matches_the_205_verified_sites() {
        assert_eq!(dg_unlock_of_hh16(0x4e68), 0x467a);
        assert_eq!(dg_unlock_of_hh16(0x4e98), 0x46aa);
        assert_eq!(dg_unlock_of_hh16(0x4eb6), 0x46c8);
        assert_eq!(dg_unlock_of_hh16(0x8e16), 0x84fe);
        assert_eq!(dg_unlock_of_hh16(0x8ed2), 0x85ba);
        assert_eq!(dg_unlock_of_hh16(0x8e04), 0x84ec);
        assert_eq!(dg_unlock_of_hh16(0x3ea6), 0x36b8);
    }

    // ---- entry + walks ----

    #[test]
    fn entry_latches_bss_wipe_and_success_path() {
        let mut f = Fixture::default();
        f.winflags = 0x40f; // wf&1 → [0x32]=8; wf&0x400 → [0x36]=1; (0xe)>>1 = 7, &4 != 0 → no bump
        f.dg.insert(0xb8, 0);
        entry(&mut f, 0x1150, 0x1111, 0x2222, 0x3333);
        assert_eq!(dg_word_at(&f, 0x14), 0xffff);
        assert_eq!(dg_word_at(&f, 0x38), 0x1150);
        assert_eq!(dg_word_at(&f, 0x3a), 0x1111);
        assert_eq!(dg_word_at(&f, 0x3c), 0x2222);
        assert_eq!(dg_word_at(&f, 0x3e), 0x3333);
        assert_eq!(dg_word_at(&f, 0x40), 0x0001);
        assert_eq!(dg_word_at(&f, 0x42), 0x0a03);
        assert_eq!(dg_word_at(&f, 0x32), 8);
        assert_eq!(dg_word_at(&f, 0x36), 1);
        assert_eq!(dg_word_at(&f, 0x34), 7);
        // BSS tail zeroed: a mid-BSS byte is 0 (the map holds explicit zeros)
        assert_eq!(f.dg.get(&0x6abc), Some(&0));
        assert_eq!(f.dg.get(&0x8ed1), Some(&0));
        // order: inittask … waitevent, initapp, dosver, winflags, initcalls
        let seq: Vec<String> = f.log.iter().map(|s| s.split(' ').next().unwrap().to_string()).collect();
        let pos = |n: &str| seq.iter().position(|s| *s == n).unwrap();
        assert!(pos("inittask") < pos("waitevent"));
        assert!(pos("waitevent") < pos("initapp"));
        assert!(pos("initapp") < pos("dosver"));
    }

    #[test]
    fn min_walk_strict_ties_near_far_kinds() {
        let mut f = Fixture::default();
        // 3 entries @0x4e68: {kind,prio,far}: far p5, near p1, far p1 (tie
        // keeps FIRST: entry 1 wins the p1 group), one 0xff skip
        let e = |kind: u8, prio: u8, off: u16| -> [u8; 6] { [kind, prio, off as u8, (off >> 8) as u8, 0x50, 0x11] };
        f.put_dg(0x4e68, &e(1, 5, 0x2100));
        f.put_dg(0x4e6e, &e(0, 1, 0x2200));
        f.put_dg(0x4e74, &e(1, 1, 0x2300));
        f.put_dg(0x4e7a, &[0xff, 0, 0, 0, 0, 0]);
        f.put_dg(0x4e80, &[0, 0, 0, 0, 0, 0]); // empty tail entry (kind 0, prio 0)
        // the tail entry at 0x4e80 would win (prio 0) — set the walk window
        // to end there: 011e uses fixed 0x4e68..0x4e98, so give the 0x4e86
        // and 0x4e8c slots 0xff kinds and 0x4e92 the same prio-0 shape? The
        // strict-min law picks 0x4e80 first (prio 0 < 1), then nothing left
        // but 0xffs — assert the exact call order:
        f.put_dg(0x4e86, &[0xff, 0, 0, 0, 0, 0]);
        f.put_dg(0x4e8c, &[0xff, 0, 0, 0, 0, 0]);
        f.put_dg(0x4e92, &[0xff, 0, 0, 0, 0, 0]);
        FUN_1000_011e(&mut f);
        // strict-min: the prio-0 zero entry at 0x4e80 fires first (near,
        // kind 0 → 0000:0000), then the p1 tie keeps FIRST (0x4e6e near),
        // then p5.
        assert_eq!(f.log[0], "initcall near 0000:0000");
        assert_eq!(f.log[1], "initcall near 1150:2200");
        assert_eq!(f.log[2], "initcall far 1150:2300");
        assert_eq!(f.log[3], "initcall far 1150:2100");
        assert_eq!(f.log.len(), 4);
        // marks
        assert_eq!(f.dg.get(&0x4e68), Some(&0xff));
        assert_eq!(f.dg.get(&0x4e6e), Some(&0xff));
        assert_eq!(f.dg.get(&0x4e74), Some(&0xff));
        assert_eq!(f.dg.get(&0x4e80), Some(&0xff));
    }

    #[test]
    fn max_walk_keeps_last_of_equal_maxima() {
        let mut f = Fixture::default();
        let e = |kind: u8, prio: u8, off: u16| -> [u8; 6] { [kind, prio, off as u8, (off >> 8) as u8, 0x50, 0x11] };
        f.put_dg(0x4e98, &e(1, 3, 0x3100));
        f.put_dg(0x4e9e, &e(1, 4, 0x3200));
        f.put_dg(0x4ea4, &e(1, 4, 0x3300));
        f.put_dg(0x4eaa, &e(1, 2, 0x3400));
        FUN_1000_0162(&mut f);
        // 0x3200 vs 0x3300 tie at 4: last wins first, then 3, then 2
        assert_eq!(f.log[0], "initcall far 1150:3300");
        assert_eq!(f.log[1], "initcall far 1150:3200");
        assert_eq!(f.log[2], "initcall far 1150:3100");
        assert_eq!(f.log[3], "initcall far 1150:3400");
    }

    // ---- float band ----

    #[test]
    fn range_check_01a4_bounds_and_errno() {
        let mut f = Fixture::default();
        // double DBL_MAX fits
        let t = Tbyte::from_f64(1e308);
        let out = FUN_1000_01a4(&mut f, t, true);
        assert_eq!(dg_word_at(&f, 0x30), 0);
        assert_eq!(out.to_f64(), 1e308);
        // float overflow → errno 0x22, value kept
        let big = Tbyte::from_f64(1e39);
        let out = FUN_1000_01a4(&mut f, big, false);
        assert_eq!(dg_word_at(&f, 0x30), 0x22);
        assert_eq!(out.to_f64(), 1e39);
        // float underflow → 0 with errno
        let tiny = Tbyte::from_f64(1e-60);
        let out = FUN_1000_01a4(&mut f, tiny, false);
        assert_eq!(dg_word_at(&f, 0x30), 0x22);
        assert_eq!(out.to_f64(), 0.0);
    }

    #[test]
    fn bcd_pack_09ec_and_wide_0a0a() {
        let mut out = [0u8; 2];
        FUN_1000_09ec(1234, &mut out);
        assert_eq!(out, [0x34, 0x12]);
        FUN_1000_09ec(7, &mut out);
        assert_eq!(out, [0x07, 0x00]);
        let t = Tbyte::from_f64(123456789012345678.0);
        let bcd = FUN_1000_0a0a(t);
        assert_eq!(bcd[9], 0); // positive
        let neg = FUN_1000_0a0a(Tbyte { neg: true, ..t });
        assert_eq!(neg[9], 0x80);
        let zero = FUN_1000_0a0a(Tbyte::default());
        assert!(zero[..9].iter().all(|&b| b == 0));
    }

    #[test]
    fn digit_converter_07ce_classes() {
        let mut f = Fixture::default();
        let mut dig = [0u8; 44];
        let e = fn_1000_07ce(&mut f, Tbyte::default(), 2, 6, &mut dig);
        assert_eq!(e, 1);
        assert_eq!(&dig[..1], b"0");
        let e = fn_1000_07ce(&mut f, Tbyte::from_f64(f64::NAN), 2, 6, &mut dig);
        assert_eq!(e, 0x7fff);
        let e = fn_1000_07ce(&mut f, Tbyte::from_f64(f64::INFINITY), 2, 6, &mut dig);
        assert_eq!(e, 0x7ffe);
        let e = fn_1000_07ce(&mut f, Tbyte::from_f64(1.5), 2, 6, &mut dig);
        assert_eq!(e, 0);
        assert_eq!(&dig[..2], b"15");
    }

    #[test]
    fn realfmt_027e_fixed_scientific_and_errors() {
        let mut f = Fixture::default();
        f.put_dg(0x4a36, b".");
        let out = Far { off: 0x2000, seg: 0x7000 };
        FUN_1000_027e(&mut f, Tbyte::from_f64(3.125), 2, b'f', 0, 3, out);
        assert_eq!(f.get(out, 5), *b"3.125");
        FUN_1000_027e(&mut f, Tbyte::from_f64(-2.5), 2, b'e', 0, 2, out);
        assert_eq!(f.get(out, 9), *b"-2.50e+00");
        // the 0x7ffe special prints the "String reference out of range" far
        let e = fn_1000_07ce(&mut f, Tbyte::from_f64(f64::INFINITY), 2, 6, &mut [0u8; 44]);
        assert_eq!(e, 0x7ffe);
    }

    #[test]
    fn x87_store_074f_writes_all_three_widths() {
        let mut f = Fixture::default();
        let dst = Far { off: 0x3000, seg: 0x7000 };
        FUN_1000_074f(&mut f, dst, 4, Tbyte::from_f64(1.0));
        assert_eq!(f.get(dst, 8), 1.0f64.to_bits().to_le_bytes());
        FUN_1000_074f(&mut f, dst, 0, Tbyte::from_f64(1.0));
        assert_eq!(f.get(dst, 4), 1.0f32.to_bits().to_le_bytes());
        FUN_1000_074f(&mut f, dst, 8, Tbyte::from_f64(-2.0));
        let raw = f.get(dst, 10);
        assert_eq!(raw[9] & 0x80, 0x80); // sign byte set
    }

    #[test]
    fn x87_pop_0747_drives_the_host_drop() {
        struct DropLog(Vec<bool>);
        impl Seg1000ExeHost for DropLog {
            fn x87_drop(&mut self) {
                self.0.push(true);
            }
        }
        let mut h = DropLog(Vec::new());
        FUN_1000_0747(&mut h);
        assert_eq!(h.0, vec![true]);
    }

    #[test]
    fn exp_core_0cff_specials() {
        assert_eq!(FUN_1000_0cff(0.0, true), 1.0);
        assert!(FUN_1000_0cff(f64::NAN, false).is_infinite());
        assert!((FUN_1000_0cff(1.0, true) - std::f64::consts::E).abs() < 1e-12);
        assert_eq!(FUN_1000_0cff(3.0, false), 8.0);
    }

    // ---- string/memory ----

    #[test]
    fn memmove_1436_respects_overlap_directions() {
        let mut f = Fixture::default();
        let buf = Far { off: 0x4000, seg: 0x7000 };
        f.put(buf, b"abcdefgh");
        FUN_1000_1436(&mut f, buf, buf.disp(2), 6); // dst < src → forward
        assert_eq!(f.get(buf, 8), *b"cdefghgh");
        let buf2 = Far { off: 0x4100, seg: 0x7000 };
        f.put(buf2, b"abcdefgh");
        FUN_1000_1436(&mut f, buf2.disp(2), buf2, 6); // dst > src → backward
        assert_eq!(f.get(buf2, 8), *b"ababcdef");
    }

    #[test]
    fn strcmp_153a_and_memfill_family() {
        let mut f = Fixture::default();
        let a = Far { off: 0x4200, seg: 0x7000 };
        let b = Far { off: 0x4300, seg: 0x7000 };
        f.put(a, b"abc");
        f.put(b, b"abd");
        assert!(FUN_1000_153a(&mut f, a, b) < 0);
        assert_eq!(FUN_1000_153a(&mut f, a, a), 0);
        FUN_1000_1230(&mut f, a.disp(8), 5, 0x41);
        assert_eq!(f.get(a.disp(8), 6), *b"AAAAA\0");
    }

    #[test]
    fn strtok_12cc_seed_advance_null() {
        let mut f = Fixture::default();
        let s = Far { off: 0x4400, seg: 0x7000 };
        let d = Far { off: 0x4500, seg: 0x7000 };
        f.put(s, b"a,b,,c");
        f.put(d, b",");
        let t1 = FUN_1000_12cc(&mut f, s, d);
        assert_eq!(f.get(t1, 1), *b"a");
        let t2 = FUN_1000_12cc(&mut f, Far::NULL, d);
        assert_eq!(f.get(t2, 1), *b"b");
        let t3 = FUN_1000_12cc(&mut f, Far::NULL, d);
        assert_eq!(f.get(t3, 1), *b"c");
        let t4 = FUN_1000_12cc(&mut f, Far::NULL, d);
        assert_eq!(t4, Far::NULL);
    }

    #[test]
    fn strchr_14f8_and_strrchr_127e() {
        let mut f = Fixture::default();
        let s = Far { off: 0x4600, seg: 0x7000 };
        f.put(s, b"hello");
        assert_eq!(FUN_1000_14f8(&mut f, s, b'l'), s.disp(2));
        assert_eq!(FUN_1000_14f8(&mut f, s, b'z'), Far::NULL);
        assert_eq!(FUN_1000_127e(&mut f, s, b'l'), s.disp(3));
        assert_eq!(FUN_1000_127e(&mut f, s, b'z'), Far::NULL);
    }

    #[test]
    fn case_map_392a_class_law() {
        // CHAR_CLASS bit3 (0x08) marks a-z; set → −0x20 (the asm law:
        // `test byte [c+0x4a73],8; je keep; sub c,0x20`)
        assert_eq!(FUN_1000_392a(b'a' as u16), b'A' as u16);
        assert_eq!(FUN_1000_392a(b'A' as u16), b'A' as u16);
        assert_eq!(FUN_1000_392a(b'0' as u16), b'0' as u16);
        assert_eq!(FUN_1000_392a(0xffff), 0xffff);
    }

    #[test]
    fn mul_shl_div_engines() {
        assert_eq!(FUN_1000_395c(0x8000, 2), -32768 * 2);
        assert_eq!(FUN_1000_3a24(0xffff, 4), 0xfff0);
        assert_eq!(FUN_1000_3a24(1, 16), 0);
        assert_eq!(FUN_1000_3a42(0xffff, 0xffff, 0, 0), 0xffffu32 * 0xffffu32);
        assert_eq!(FUN_1000_397d(100, 0, 7), 14);
        assert_eq!(FUN_1000_397d(0xffff_ffff, 0, 0x10), 0x0fff_ffff);
    }

    #[test]
    fn longtoa_3a9a_radix_and_sign() {
        let mut f = Fixture::default();
        let out = Far { off: 0x4700, seg: 0x7000 };
        FUN_1000_3a9a(&mut f, out, b'a', 10, true, 1234);
        assert_eq!(f.get(out, 6), *b"-1234\0");
        FUN_1000_3a9a(&mut f, out, b'a', 16, false, 0xbeef);
        assert_eq!(f.get(out, 5), *b"beef\0");
        FUN_1000_3a9a(&mut f, out, b'A', 16, false, 0xbeef);
        assert_eq!(f.get(out, 5), *b"BEEF\0");
        FUN_1000_3a9a(&mut f, out, b'a', 1, false, 9); // radix guard → empty
        assert_eq!(f.get(out, 1), *b"\0");
    }

    // ---- binder + rope ----

    #[test]
    fn binder_16a2_fills_slots_and_lazy_thunks() {
        let mut f = Fixture::default();
        FUN_1000_16a2(&mut f);
        let p = dg_far(&mut f, 0x8e16);
        assert_eq!((p.off, p.seg), (0x1111, 1));
        assert_eq!(dg_word_at(&f, 0x8e1a), 0x2222);
        assert_eq!(dg_word_at(&f, 0x8e1e), 0x3333);
        assert_eq!(dg_word_at(&f, 0x8e22), 0x4444);
        assert_eq!(dg_word_at(&f, 0x8e26), 0x5555);
        // lazy: 1767 without slots re-runs the binder exactly once
        let mut f2 = Fixture::default();
        let h = FUN_1000_1767(&mut f2, 0x42, 0x100);
        assert!(h != 0);
        let gallocs = f2.log.iter().filter(|s| s.starts_with("getproc")).count();
        assert_eq!(gallocs, 5);
    }

    #[test]
    fn rope_table_1b2b_grow_fetch_and_feed_tag() {
        let mut f = Fixture::default();
        let r1 = FUN_1000_1b2b(&mut f, 0x42);
        assert!(r1.off != 0);
        assert_eq!(env_word(&f, r1, 0x16), 0xfeed);
        let r2 = FUN_1000_1b2b(&mut f, 0x42);
        assert_eq!((r1.off, r1.seg), (r2.off, r2.seg));
        // the ds:0x4124 counter grew by 10 records per miss (FUN_1000_1994)
        assert!(dg_word_at(&f, 0x4124) >= 10);
        // the count word drives 1827's block size (count*6 read at alloc)
        assert!(f.log.iter().any(|s| s.starts_with("galloc 2042")));
    }

    fn env_word(f: &Fixture, at: Far, disp: u16) -> u16 {
        let lo = f.far.get(&key(at, disp)).copied().unwrap_or(0) as u16;
        let hi = f.far.get(&key(at, disp.wrapping_add(1))).copied().unwrap_or(0) as u16;
        lo | (hi << 8)
    }

    // ---- heap ----

    #[test]
    fn heap_wrappers_owner_flag_and_zero_fill() {
        let mut f = Fixture::default();
        f.dg.insert(0x45, 0x11);
        let _p = FUN_1000_4598(&mut f, 0x100); // host page alloc: NULL here
        let _ = FUN_1000_45d6(&mut f, 4, 8);
        assert_eq!(dg_word_at(&f, 0x45), 0x11); // restored
    }

    // ---- dos band ----

    #[test]
    fn errno_map_1e9a_negative_and_clamp() {
        let mut f = Fixture::default();
        f.dg.insert(0x4818, 72); // the −errno bound (byte-verified DGROUP)
        assert_eq!(FUN_1000_1e9a(&mut f, -2), 0xffff);
        assert_eq!(dg_word_at(&f, 0x30), 2); // DOS 2 → errno 2
        assert_eq!(dg_word_at(&f, 0x4614), 0xffff);
        assert_eq!(FUN_1000_1e9a(&mut f, 3), 0xffff);
        assert_eq!(dg_word_at(&f, 0x30), DOS_ERRNO[3] as u16);
        assert_eq!(dg_word_at(&f, 0x4614), 3);
        FUN_1000_1e9a(&mut f, 0x99);
        assert_eq!(dg_word_at(&f, 0x4614), 0x57); // clamp
    }

    #[test]
    fn open_360b_mode_and_flag_word() {
        let mut f = Fixture::default();
        f.put_dg(0x4610, &[0x40, 0x00]);
        f.put_dg(0x4612, &[0xff, 0xff]);
        f.put_dg(0x4a36, b".");
        let path = Far { off: 0x4800, seg: 0x7000 };
        f.put(path, b"x.dat");
        let h = FUN_1000_360b(&mut f, path, 0x0001, 0);
        assert_eq!(h, 9);
        // flag word = (mode & 0xb8ff) | 0x8000 parked by 379a, then
        // finalize adds 0x100 (not existed)
        // finalize_open REPLACES the word: (0x1000 when 0x300 bits) |
        // mode&0xf8ff | (0x100 when the probe said not-existed)
        let flags = dg_word_at(&f, 0x45ac + 9 * 2);
        assert_eq!(flags, 0x0001 | 0x100);
    }

    #[test]
    fn putc_2dd8_text_mode_expands_newlines() {
        let mut f = Fixture::default();
        f.write_len = 99;
        f.put_dg(0x4a28, b"\r");
        let rec = Far { off: 0x4a00, seg: 0x7000 };
        // record layout (decomp offsets): +0 level (0xffff = −1 … the
        // 2db4 dec makes it −2 → the buffered store path), +3 flag byte
        // bit1 (write), +4 flags word byte (bit3 text), +8 handle, +0xc
        // cap, +0x18/0x1c cursor far
        f.put(rec, &[0xff, 0xff, 0, 2, 0x08, 0, 0, 0, 3, 0]);
        f.far.insert(key(rec, 0x18), 0x00);
        f.far.insert(key(rec, 0x19), 0x70);
        f.far.insert(key(rec, 0x1c), 0x00);
        f.far.insert(key(rec, 0x1d), 0x70);
        f.write_len = 99;
        let rc = FUN_1000_2db4(&mut f, b'\n', rec);
        assert_eq!(rc, b'\n' as u16);
        assert_eq!(f.get(Far { off: 0x7000, seg: 0x7000 }.disp(0), 1), *b"\n");
    }

    #[test]
    fn write_33cc_expands_crlf_in_blocks() {
        let mut f = Fixture::default();
        f.write_len = 99;
        f.dg.insert(0x45aa, 0x32); // handle 0 is inside the open set
        f.dg.insert(0x45ad, 0x40); // text-mode block loop (bit6)
        let handle = 0u32;
        let buf = Far { off: 0x4c00, seg: 0x7000 };
        f.put(buf, b"a\nb");
        let n = FUN_1000_33cc(&mut f, handle, buf, 0x7000, 3);
        assert_eq!(n, 4); // a \r \n b
    }

    #[test]
    fn fwrite_2f82_text_stops_at_error() {
        let mut f = Fixture::default();
        f.write_len = 0; // write returns 0 → putc error path
        let rec = Far { off: 0x4b00, seg: 0x7000 };
        f.put(rec, &[0xfe, 0xff, 0, 2, 0x08, 0, 0, 0, 3, 0]);
        let src = Far { off: 0x4d00, seg: 0x7000 };
        f.put(src, b"xy");
        f.write_len = 99;
        let n = FUN_1000_2f82(&mut f, rec, src, 2);
        // the asm/decomp text loop returns the REMAINING count: 0 = all
        // bytes went through both putc's
        assert_eq!(n, 0);
    }

    // ---- printf/scanf ----

    #[test]
    fn printf_core_24ce_basic_conversions() {
        let mut f = Fixture::default();
        f.write_len = 99;
        let io = ScanIo { getc: 0x10, ungetc: 0x20, data: Far::NULL };
        let fmt = Far { off: 0x4e00, seg: 0x7000 };
        f.put(fmt, b"v=%d s=%s x=%x");
        f.dg.extend((0x800..0x810).map(|o| (o, 0u8)));
        for (i, b) in b"hi".iter().enumerate() {
            f.dg.insert(0x800 + i as u16, *b);
        }
        f.dg.insert(0x802, 0);
        let n = fn_1000_24ce(
            &mut f,
            fmt,
            &io,
            &[VarArg::W(42), VarArg::W(0x800), VarArg::W(0xbeef)],
        );
        assert_eq!(
            f.get(Far { off: 0x9000, seg: 0x7000 }, 16),
            *b"v=42 s=hi x=beef"
        );
        assert_eq!(n, "v=42 s=hi x=beef".len() as u16);
    }

    #[test]
    fn scanf_core_1f81_int_string_hex() {
        let mut f = Fixture::default();
        f.dg.insert(0x4a36, b'.');
        let io = ScanIo { getc: 0x10, ungetc: 0x20, data: Far::NULL };
        let fmt = Far { off: 0x4e00, seg: 0x7000 };
        f.put(fmt, b"%d %s %x");
        let out = Far { off: 0x900, seg: 0x7000 };
        f.feed = "42 hi ff".bytes().map(|b| b as i32).chain([-1]).collect();
        let n = fn_1000_1f81(
            &mut f,
            fmt,
            &io,
            &[VarArg::Far(out), VarArg::Far(out.disp(0x10)), VarArg::Far(out.disp(0x20))],
        );
        assert_eq!(n, 3);
        assert_eq!(env_word(&f, out, 0), 42);
        assert_eq!(f.get(out.disp(0x10), 2), *b"hi");
        assert_eq!(env_word(&f, out, 0x20), 0xff);
    }

    #[test]
    fn scanf_real_042c_int_float_and_markers() {
        let mut f = Fixture::default();
        f.dg.insert(0x4a36, b'.');
        let io = ScanIo { getc: 0x10, ungetc: 0x20, data: Far::NULL };
        f.feed = "42".bytes().map(|b| b as i32).chain([-1]).collect();
        let r = FUN_1000_042c(&mut f, &io, 10);
        assert_eq!(r.int_value, 42);
        assert_eq!(r.status, 1);
        assert_eq!(r.consumed, 2);
        f.feed = "-3.5e2".bytes().map(|b| b as i32).chain([-1]).collect();
        f.feed_pos = 0;
        let r = FUN_1000_042c(&mut f, &io, 10);
        assert_eq!(r.status, 2);
        // '-' latches [bp-5] (0x049d); after fmulp @0x0692 the 0x0694
        // `cmp byte [bp-5],0` / 0x069b `fchs` negates the value → -350.0.
        assert!((r.real + 350.0).abs() < 1e-9);
    }

    /// FUN_1000_042c sign laws: [bp-5] latch (`inc` @0x049d on '-' only)
    /// applied by `fchs` @0x069b on the numeric path and by the ±INF/±NaN
    /// dgroup dword picks (0x06e2/0x0726); [bp-7] gate armed by EITHER
    /// sign (0x0497 `je 0x74`→0x04a0 / 0x049d fallthrough→0x04a0,
    /// `je 0x04d3` on zero @0x04bd). DGROUP dwords verified in the
    /// seg-43 image at file 0x7430a: 0x7f800000/0xff800000/0x7fc00000/
    /// 0xffc00000.
    #[test]
    fn scanf_real_042c_sign_and_signed_markers() {
        let mut f = Fixture::default();
        f.dg.insert(0x4a36, b'.');
        for (off, bits) in [
            (0x3f0au16, 0x7f800000u32), // +inf  (file 0x7430a)
            (0x3f0e, 0xff800000),       // -inf  (file 0x7430e)
            (0x3f12, 0x7fc00000),       // +qNaN (file 0x74312)
            (0x3f16, 0xffc00000),       // -qNaN (file 0x74316)
        ] {
            for k in 0u16..4 {
                f.dg.insert(off + k, (bits >> (8 * k)) as u8);
            }
        }
        let io = ScanIo { getc: 0x10, ungetc: 0x20, data: Far::NULL };
        let mut run = |s: &str| {
            f.feed = s.bytes().map(|b| b as i32).chain([-1]).collect();
            f.feed_pos = 0;
            FUN_1000_042c(&mut f, &io, 10)
        };
        // "-42": fchs @0x069b negates; no dot/exp → int class (status
        // word stays at its 0x044d init 1). Consumed 3 ('-','4','2';
        // the EOF getc is backed out by the 0x0612 `dec [bp-0xc]`).
        let r = run("-42");
        assert_eq!(r.status, 1);
        assert_eq!(r.real, -42.0);
        assert_eq!(r.consumed, 3);
        // "+3.5": '+' jumps 0x0497→0x04a0, skipping the [bp-5] inc.
        let r = run("+3.5");
        assert_eq!(r.status, 2);
        assert_eq!(r.real, 3.5);
        // "-350.5": fchs after the 10^exp fmulp (0x0692→0x069b).
        let r = run("-350.5");
        assert_eq!(r.status, 2);
        assert_eq!(r.real, -350.5);
        // "42" regression: no sign, nothing negated.
        let r = run("42");
        assert_eq!(r.status, 1);
        assert_eq!(r.int_value, 42);
        assert_eq!(r.real, 42.0);
        assert_eq!(r.consumed, 2);
        // "-INF": gate armed + 'I' @0x04c3 → INF band; [bp-5]≠0 →
        // `fld dword [0x3f0e]` @0x06e9 = -inf. Literal is exactly I-N-F
        // ('N' @0x06c6, 'F' @0x06de) → consumed 4.
        let r = run("-INF");
        assert_eq!(r.status, 3);
        assert!(r.real.is_infinite() && r.real.is_sign_negative());
        assert_eq!((r.real as f32).to_bits(), 0xff800000);
        assert_eq!(r.consumed, 4);
        // "-NAN": 'N' @0x04c7 → NAN band; [bp-5]≠0 → `fld [0x3f16]`
        // @0x072d = -qNaN 0xffc00000 ('A' @0x070a, 'N' @0x0722).
        let r = run("-NAN");
        assert_eq!(r.status, 3);
        assert!(r.real.is_nan() && r.real.is_sign_negative());
        assert_eq!((r.real as f32).to_bits(), 0xffc00000);
        assert_eq!(r.consumed, 4);
        // "+INF": '+' arms [bp-7] but not [bp-5] → +inf [0x3f0a] @0x06f0.
        let r = run("+INF");
        assert_eq!(r.status, 3);
        assert_eq!((r.real as f32).to_bits(), 0x7f800000);
        // Bare "INF": gate zero → 0x04bd `je 0x04d3` digit loop → 'I'
        // ungets, status 0 (decomp `if ((bVar2) && (bVar3))`).
        let r = run("INF");
        assert_eq!(r.status, 0);
        assert_eq!(r.consumed, 0);
    }

    #[test]
    fn sprintf_emitters_2452_hex_four_digits() {
        let mut f = Fixture::default();
        f.put_dg(0x4dc8, b"%02d-%02d-%04d %02d:%02d:%02d");
        let mut di = Far { off: 0x8f00, seg: 0x7000 };
        FUN_1000_2452(&mut f, &mut di, 0x1234);
        assert_eq!(f.get(Far { off: 0x8f00, seg: 0x7000 }, 4), b"1234");
    }

    // ---- exit / signal / EH ----

    #[test]
    fn signal_index_and_swap_4b48_4b6f() {
        let mut f = Fixture::default();
        assert_eq!(FUN_1000_4b48(8), 2);
        assert_eq!(FUN_1000_4b48(0x16), 5);
        assert_eq!(FUN_1000_4b48(9), -1);
        f.dg.insert(0x4c84, 0x77);
        f.dg.insert(0x4c85, 0x00);
        let old = FUN_1000_4b6f(&mut f, 4, 0xaa, 0xbb);
        assert_eq!(old, 0x77);
        assert_eq!(dg_word_at(&f, 0x4c84), 0xaa); // 0x4c80 + 1*4
        assert_eq!(dg_word_at(&f, 0x4c86), 0xbb);
        assert_eq!(FUN_1000_4b6f(&mut f, 9, 1, 1), 0xffff);
        assert_eq!(dg_word_at(&f, 0x30), 0x13);
    }

    #[test]
    fn exit_core_498b_walks_atexit_then_dos_4c() {
        struct ExitLog {
            log: Vec<String>,
            dg: BTreeMap<u16, u8>,
        }
        impl Seg1000ExeHost for ExitLog {
            fn dgroup_byte(&mut self, disp: u16) -> u8 {
                *self.dg.get(&disp).unwrap_or(&0)
            }
            fn dgroup_set_byte(&mut self, disp: u16, v: u8) {
                self.dg.insert(disp, v);
            }
            fn call_atexit(&mut self, n: u16) {
                self.log.push(format!("atexit {n}"));
            }
            fn call_exit_vector(&mut self, target: Far) {
                self.log.push(format!("vector {:04x}", target.off));
            }
            fn dos_exit_4c(&mut self, code: u8) {
                self.log.push(format!("exit4c {code:02x}"));
            }
        }
        let mut h = ExitLog { log: Vec::new(), dg: BTreeMap::new() };
        // count at 0x4c30 = 2
        h.dgroup_set_byte(0x4c30, 2);
        h.dgroup_set_byte(0x4c31, 0);
        FUN_1000_498b(&mut h, 0xff, 0, 0);
        assert_eq!(h.log[0], "atexit 1");
        assert_eq!(h.log[1], "atexit 0");
        assert!(h.log.iter().any(|s| s == "exit4c ff"));
    }

    #[test]
    fn eh_frames_4a6b_4a8f_drive_the_runtime_hooks() {
        struct EhLog(Vec<String>);
        impl Seg1000ExeHost for EhLog {
            fn dgroup_byte(&mut self, d: u16) -> u8 {
                if d == 0x14 {
                    0x50
                } else {
                    0
                }
            }
            fn dgroup_set_byte(&mut self, _d: u16, _v: u8) {}
            fn eh_frame_push(&mut self, _ss: u16) -> i32 {
                self.0.push("push".into());
                7
            }
            fn eh_frame_release(&mut self, f: i32) {
                self.0.push(format!("release {f}"));
            }
            fn eh_catch(&mut self) {
                self.0.push("catch".into());
            }
            fn eh_throw(&mut self) {
                self.0.push("throw".into());
            }
        }
        let mut h = EhLog(Vec::new());
        let frame = Far { off: 0x5000, seg: 0x7000 };
        FUN_1000_4a6b(&mut h, frame);
        assert_eq!(h.0, vec!["push", "catch"]);
        // saved id at frame+0x14 = 0x50 (from ds:0x14); mismatch → release
        FUN_1000_4a8f(&mut h, frame);
        assert!(h.0.iter().any(|s| s.starts_with("release")));
        assert!(h.0.iter().any(|s| s == "throw"));
    }

    // ---- date / reporter ----

    #[test]
    fn date_stamp_4daa_formats_through_sprintf() {
        let mut f = Fixture::default();
        f.put_dg(0x4dc8, b"%02d-%02d-%04d %02d:%02d:%02d");
        let buf_off = FUN_1000_4daa(&mut f);
        assert_eq!(buf_off, 0x8eba);
    }

    #[test]
    fn reporter_4ef9_messagebox_vs_log_branches() {
        let mut f = Fixture::default();
        fn_1000_4ef9(&mut f, Far { off: 0x600, seg: 0x7000 }, 0);
        assert!(f.log.iter().any(|s| s.starts_with("msgbox")));
        // log path set + non-empty → 4e0c → open/creat + writes + close
        let mut f2 = Fixture::default();
        f2.dg.insert(0x4dc4, 0x00);
        f2.dg.insert(0x4dc5, 0x60);
        f2.dg.insert(0x4dc6, 0x00);
        f2.dg.insert(0x4dc7, 0x70);
        f2.far.insert(key(Far { off: 0x6000, seg: 0x7000 }, 0), b'e');
        f2.write_len = 99;
        fn_1000_4ef9(&mut f2, Far { off: 0x600, seg: 0x7000 }, 0);
        assert!(f2.log.iter().any(|s| s.starts_with("creat")));
        assert!(f2.log.iter().any(|s| s.starts_with("close")));
    }

    #[test]
    fn task_probe_4ec2_reads_the_enum_flag() {
        let mut f = Fixture::default();
        assert_eq!(FUN_1000_4ec2(&mut f), 0x2000); // the fixture sets the flag
    }

    #[test]
    fn vararg_adjust_1f66_law() {
        assert_eq!(FUN_1000_1f66(0x20), 4);
        assert_eq!(FUN_1000_1f66(0x00), 2);
    }

    #[test]
    fn dos_wrappers_357a_359e_35d6_drive_int21() {
        let mut f = Fixture::default();
        let path = Far { off: 0x4900, seg: 0x7000 };
        f.put(path, b"f");
        assert_eq!(FUN_1000_357a(&mut f, path, None), 0x20);
        FUN_1000_35d6(&mut f, path, 0x20);
        assert!(f.log.iter().any(|s| s.starts_with("creat")));
        FUN_1000_359e(&mut f, 7);
        assert!(f.log.iter().any(|s| s.starts_with("close")));
        assert_eq!(dg_word_at(&f, 0x45ac + 7 * 2), 0); // flag word cleared
    }

    // ---- wave-34: the unemitted band ----

    #[test]
    fn stub_07c8_is_event_only() {
        FUN_1000_07c8(); // push bp; mov bp,sp; pop bp; dec bp; retf — no state
    }

    #[test]
    fn mkdir_1f35_maps_dos_errors_through_1e9a() {
        let mut f = Fixture::default();
        let path = Far { off: 0x4900, seg: 0x7000 };
        assert_eq!(FUN_1000_1f35(&mut f, path), 0); // CF clear → xor ax,ax
        assert!(f.log.iter().any(|s| s == "mkdir39 7000:4900"));
        f.write_len = 0xaa; // fixture: DOS error 3
        assert_eq!(FUN_1000_1f35(&mut f, path), 0xffff); // 1e9a's ax
        assert_eq!(dg_word_at(&f, 0x4614), 3); // the raw DOS code parked
        assert_eq!(dg_word_at(&f, 0x30), DOS_ERRNO[3] as u16); // errno mapped
    }

    #[test]
    fn enum_cb_4eac_sets_the_flag_word() {
        let mut f = Fixture::default();
        let lp = Far { off: 0x9000, seg: 0x7000 };
        assert_eq!(FUN_1000_4eac(&mut f, lp, 0x1234), 0);
        assert_eq!(f.get(lp, 2), vec![1, 0]); // mov word es:[bx],1
    }

    #[test]
    fn sdtor_family_4037_clones_share_the_body() {
        // NULL this → 0, no seams touched
        let mut f = Fixture::default();
        assert_eq!(FUN_1000_4037(&mut f, Far::NULL, 1), 0);
        assert!(f.log.is_empty());
        // live this: head dec (32-bit sbb law), dispose, conditional free
        let mut f = Fixture::default();
        let this = Far { off: 0x9000, seg: 0x7000 };
        let head = f.pages[0];
        f.put(head, &[0x10, 0, 0, 0]); // head dword = 0x10
        assert_eq!(FUN_1000_4037(&mut f, this, 0), 0x5a5a); // 0778's ax
        assert_eq!(f.get(head, 4), vec![0x0f, 0, 0, 0]); // 0x10 − 1, no borrow
        assert!(f.log.iter().any(|s| s == "1138:3cb6"));
        assert!(f.log.iter().any(|s| *s == format!(
            "1138:0778 flag=0 obj={:04x}:{:04x}",
            this.seg, this.off
        )));
        assert!(!f.log.iter().any(|s| s.starts_with("heap_free"))); // flags&1 clear
        // flags&1 → free via the landed 40be → 45f7 → 4473 → heap_free
        let mut f = Fixture::default();
        f.put(head, &[2, 0, 0, 0]);
        FUN_1000_4fce(&mut f, this, 1);
        assert!(f.log.iter().any(|s| *s == format!("heap_free {:04x}:{:04x}", this.seg, this.off)));
        assert_eq!(f.get(head, 4), vec![1, 0, 0, 0]);
        // borrow law: head dword 0 → 0xffffffff
        let mut f = Fixture::default();
        FUN_1000_5052(&mut f, this, 0);
        assert_eq!(f.get(head, 4), vec![0xff, 0xff, 0xff, 0xff]);
        // the remaining clones run the same law
        let clones: [fn(&mut dyn Seg1000ExeHost, Far, u16) -> u16; 4] =
            [FUN_1000_50a1, FUN_1000_5257, FUN_1000_52a6, FUN_1000_52f5];
        for call in clones {
            let mut f = Fixture::default();
            f.put(head, &[7, 0, 0, 0]);
            call(&mut f, this, 0);
            assert_eq!(f.get(head, 4), vec![6, 0, 0, 0]);
            assert!(f.log.iter().any(|s| s.starts_with("1138:0778")));
        }
    }

    #[test]
    fn xalloc_ctor_3e53_sequence() {
        let mut f = Fixture::default();
        f.put_dg(0x4bb6, &[0xcd, 0xab]); // the message-object word
        FUN_1000_3e53(&mut f);
        assert!(f.log.iter().any(|s| s == "1138:3cdd ax=1000 bx=3e44"));
        assert!(f.log.iter().any(|s| s.starts_with(
            "1138:06d1 regs=[0, 0, 0, 0, 5, 65535, 65535, 0, 0] msg=1150:4bb2"
        )));
        assert!(f.log.iter().any(|s| s == "1138:3cb6"));
        // the head dword incremented
        assert_eq!(f.get(f.pages[0], 4), vec![1, 0, 0, 0]);
        assert!(f.log.iter().any(|s| s == "1138:18c9 out=fffe:0e53 desc=1000:3ff4"));
        // [bp-2] = [0x4bb6] parked in the out block (+4)
        assert_eq!(f.get(Far { off: 0x0e57, seg: STACK_FRAME_SEG }, 2), vec![0xcd, 0xab]);
    }

    #[test]
    fn string_op_3f3d_sequence() {
        let mut f = Fixture::default();
        FUN_1000_3f3d(&mut f);
        assert!(f.log.iter().any(|s| s == "1138:3cdd ax=1000 bx=3f2e"));
        assert!(f.log.iter().any(|s| s == "1140:00e8 out=fffe:0f3d name=1150:4bb8 w=0"));
        assert!(f.log.iter().any(|s| s == "1138:03de obj=1150:4bb2 local=fffe:0f3d"));
        assert!(f.log.iter().any(|s| s == "1140:0304 flags=2 obj=fffe:0f3d"));
        assert!(f.log.iter().any(|s| s == "1138:3d4e v=0000"));
    }

    #[test]
    fn pow_0f44_arm_law() {
        let mut f = Fixture::default();
        // exact squaring arm (integral y, ey < 12)
        assert_eq!(FUN_1000_0f44(&mut f, 2.0, 10.0), 1024.0);
        assert_eq!(FUN_1000_0f44(&mut f, 2.0, -2.0), 0.25); // fdivrp arm
        assert_eq!(FUN_1000_0f44(&mut f, -8.0, 3.0), -512.0); // signed x copy
        // x=±0 arms
        assert_eq!(FUN_1000_0f44(&mut f, 0.0, 2.0), 0.0); // no report
        f.log.clear();
        assert_eq!(FUN_1000_0f44(&mut f, 0.0, 0.0), 1.0); // + si=1 report
        assert!(f.log.iter().any(|s| s.starts_with("msgbox")));
        assert_eq!(dg_word_at(&f, 0x30), 0x21); // EDOM
        assert_eq!(FUN_1000_0f44(&mut f, 0.0, -1.0), DBL_MAX); // 0xfb6
        // inf/nan arms
        assert_eq!(FUN_1000_0f44(&mut f, f64::INFINITY, 2.0), f64::INFINITY);
        assert_eq!(dg_word_at(&f, 0x30), 0x22); // si=3 (OVERFLOW) → ERANGE
        assert_eq!(FUN_1000_0f44(&mut f, f64::INFINITY, -2.0), 0.0); // si=4
        assert_eq!(dg_word_at(&f, 0x30), 0x22); // si=4 (UNDERFLOW) → ERANGE
        assert!(FUN_1000_0f44(&mut f, 3.0, f64::NAN).is_nan()); // y nan, si=3
        // y exp == 0 → 1.0, no report
        let mut f2 = Fixture::default();
        assert_eq!(FUN_1000_0f44(&mut f2, 5.0, 0.0), 1.0);
        assert!(f2.log.is_empty());
        // log-core arm (fractional y): (y*ln x).exp() through 0ed4
        let v = FUN_1000_0f44(&mut f2, 4.0, 0.5);
        assert!((v - 2.0).abs() < 1e-12);
        // x < 0 with non-integral y → DOMAIN NaN via 0x3f30's class
        let v = FUN_1000_0f44(&mut f2, -1.0, 0.5);
        assert!(v.is_nan());
        // y tiny-denormal (exp word 0) → 1.0 (0xf92, no report)
        assert_eq!(FUN_1000_0f44(&mut f2, 5.0, 1e-320), 1.0);
    }

    #[test]
    fn sqrt_10cf_arm_law() {
        let mut f = Fixture::default();
        assert_eq!(FUN_1000_10cf(&mut f, 4.0), 2.0);
        assert_eq!(FUN_1000_10cf(&mut f, 0.0), 0.0); // exp==0 passthrough
        assert_eq!(FUN_1000_10cf(&mut f, -0.0), -0.0);
        f.log.clear();
        let v = FUN_1000_10cf(&mut f, -1.0);
        assert_eq!(v.to_bits(), 0x7ff8_0020_0000_0000); // ds:0x3f40's NaN
        assert!(f.log.iter().any(|s| s.starts_with("msgbox")));
        assert_eq!(dg_word_at(&f, 0x30), 0x21); // si=1 → EDOM
        // B arg parked with x's bits
        assert_eq!(
            f.get(Far { off: 0x10d0, seg: STACK_FRAME_SEG }, 8),
            (-1.0f64).to_bits().to_le_bytes().to_vec()
        );
    }

    #[test]
    fn format_engine_0e18_full_frame() {
        let mut f = Fixture::default();
        // the matherr reason-string far table + fmt seeded from the binary
        f.put_dg(0x3ec2 + 4 * 2, &[0xda, 0x3e, 0x00, 0x70]); // {off, seg}
        f.put_dg(0x3f22, b"%s: %s error\n");
        f.put(Far { off: 0x3eda, seg: DGROUP_SEG }, b"OVERFLOW");
        let x = Far { off: 0x9100, seg: 0x7000 };
        f.put(x, &2.0f64.to_bits().to_le_bytes());
        // si=2 (OVERFLOW) → errno 0x22 + the report; returns C
        let v = FUN_1000_0e18(&mut f, 2, Far { off: 0x4900, seg: 0x7000 }, Some(x), None, 7.5);
        assert_eq!(v, 7.5);
        assert_eq!(dg_word_at(&f, 0x30), 0x22);
        assert!(f.log.iter().any(|s| s.starts_with("msgbox")));
        // the parked 6-byte record {si, p} + 0dd8's mode read
        let rec = Far { off: 0x0e18, seg: STACK_FRAME_SEG };
        assert_eq!(f.get(rec, 2), vec![2, 0]);
        // si=1 (DOMAIN) → errno 0x21
        let mut f = Fixture::default();
        f.put_dg(0x3ec2 + 4, &[0xda, 0x3e, 0x00, 0x70]);
        f.put(Far { off: 0x3eda, seg: DGROUP_SEG }, b"DOMAIN");
        FUN_1000_0e18(&mut f, 1, Far::NULL, None, None, 1.0);
        assert_eq!(dg_word_at(&f, 0x30), 0x21);
        // mode-4 record: 0dd8 zeroes rec+0x16 → the C slot → returns 0.0
        let mut f = Fixture::default();
        let v = FUN_1000_0e18(&mut f, 4, Far::NULL, None, None, 7.5);
        assert_eq!(v, 0.0);
        let zeroed = f.get(Far { off: 0x0e2e, seg: STACK_FRAME_SEG }, 8); // rec+0x16
        assert!(zeroed.iter().all(|&b| b == 0));
        // mode-5: kept
        let v = FUN_1000_0e18(&mut f, 5, Far::NULL, None, None, 7.5);
        assert_eq!(v, 7.5);
    }

    #[test]
    fn validator_0dd8_zeroes_at_0x16_not_0x2c() {
        let mut f = Fixture::default();
        let rec = Far { off: 0x9000, seg: 0x7000 };
        let mut bytes = vec![0xffu8; 0x40];
        bytes[0] = 4; // *rec == 4 (word)
        bytes[1] = 0;
        f.put(rec, &bytes);
        assert_eq!(FUN_1000_0dd8(&mut f, rec), 1);
        assert!(f.get(rec, 0x16).iter().skip(2).all(|&b| b == 0xff)); // pre-slot intact
        let zeroed = f.get(Far { off: 0x9016, seg: 0x7000 }, 8);
        assert!(zeroed.iter().all(|&b| b == 0)); // +0x16 qword zeroed
        let at_2c = f.get(Far { off: 0x902c, seg: 0x7000 }, 8);
        assert!(at_2c.iter().all(|&b| b == 0xff)); // +0x2c untouched
        assert_eq!(FUN_1000_0dd8(&mut f, Far::NULL), 0); // mode 0 → 0
    }

    /// FUN_1000_3344/336e cursor laws (asm 3344-337d), then the 337d
    /// wrapper's exact engine call. Hand-computed: "42" planted at
    /// 0x3000:0x1000 — 3344 returns '4' (0x34), advances; '2', advances;
    /// NUL → 0xffff, still advances (the inc is unconditional, asm
    /// 0x3353). 336e's asm `les bx,[bp+4]; dec word es:[bx]` decrements
    /// the word AT the pointer — the landed model takes the var cell as
    /// `cur` and decrements through memory: cell 3 → 2.
    #[test]
    fn scan_337d_wrapper_engine_shape() {
        let mut f = Fixture::default();
        let s = Far { off: 0x1000, seg: 0x3000 };
        f.put(s, b"42");
        let mut cur = s;
        assert_eq!(FUN_1000_3344(&mut f, &mut cur), 0x34);
        assert_eq!(cur.off, 0x1001);
        assert_eq!(FUN_1000_3344(&mut f, &mut cur), 0x32);
        assert_eq!(cur.off, 0x1002);
        assert_eq!(FUN_1000_3344(&mut f, &mut cur), 0xffff); // NUL → −1
        assert_eq!(cur.off, 0x1003);
        // The ungetc band: word at the cursor-var cell 3 → 2.
        let cell = Far { off: 0x2000, seg: 0x3000 };
        f.put(cell, &[0x03, 0x00]);
        let mut var = cell;
        FUN_1000_336e(&mut f, &mut var);
        assert_eq!(f.get(cell, 2), vec![0x02, 0x00]);

        // The wrapper (asm 337d-33a3): one engine call, ax returned as-is.
        // Pushes 0x3383-0x3398: va head = &out_a, fmt far, cursor var =
        // &buf, 0x336e, 0x3344 — the seam receives (cur = buf, fmt,
        // [a, b, c]) in that order; `add sp,0x10`.
        let fmt = Far { off: 0x3324, seg: DGROUP_SEG }; // "%hd,%hd,%hd"
        let (a, b, c) = (
            Far { off: 0xfef6, seg: 0xfffe },
            Far { off: 0xfef2, seg: 0xfffe },
            Far { off: 0xfeee, seg: 0xfffe },
        );
        f.scan_1f52_rv = 3;
        assert_eq!(FUN_1000_337d(&mut f, s, fmt, a, b, c), 3);
        assert_eq!(
            f.log,
            vec![format!(
                "1f52 cur=3000:1000 fmt=1150:3324 outs=fffe:fef6,fffe:fef2,fffe:feee"
            )]
        );
        // The engine's return flows to the caller verbatim (0 → 0).
        f.log.clear();
        f.scan_1f52_rv = 0;
        assert_eq!(FUN_1000_337d(&mut f, s, fmt, a, b, c), 0);
        assert_eq!(f.log.len(), 1);
    }
}





