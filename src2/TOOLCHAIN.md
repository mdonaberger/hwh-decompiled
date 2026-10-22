# src2/TOOLCHAIN.md — the rebuild toolchain record

## The TLINK 7.1 correction (ToolchainScout, 2026-10-19)

The PLAN's phase-1 assumption ("TLINK 7.1 = BC++ 4.0x-4.5x") was WRONG:

- All three targets carry NE linker stamp **7.1** (`4E 45 07 01`).
- BC++ 4.0/4.02/4.5/4.52 shipped TLINK 6.00/7.0 that stamps **6.1**.
- TLINK **7.1.30.1 shipped with TASM 5.0 (1996)**; **7.1.32.2 with
  BC++ 5.0/5.02 (1997)** — per the VOGONS TLINK build table (primary
  source, cited in TOOLCHAIN-CANDIDATES.md).

Hollywood High shipped 1996 → the final link was most plausibly
TLINK 7.1.30.1 (TASM 5.0 era). The NE header records only major.minor,
so 7.1.30.1 vs 7.1.32.2 is indistinguishable by stamp — the MD5 gate
arbitrates. The compiler that produced the app code may still be a
4.5x BCC (or 5.x); mixed "BCC 4.52 compile + TASM 5.0 TLINK link" is a
period-normal setup.

## Acquisition state

| candidate | source | status |
|---|---|---|
| BC++ 4.52 EN retail ISO (281 MB, md5 3e320c61d9fb8c1222e7ec1117258f78) | archive.org/details/borland-c-4-5 | downloaded + verified + extracted |
| TASM 5.0 (DOS TASM + the 1996 Win16 TLINK 7.1) | trimtab.ca tasm.zip | downloaded + extracted |
| Windows 3.1 pre-installed tree (6.3 MB) | archive.org/details/windows-3.1_20250322 | downloaded + tooled (C:\BORLAND) |
| BC++ 5.02 (TLINK 7.1.32.2 + 5.x RTL) | archive.org/details/BorlandC5.02 | queued fallback |

## The Windows-hosted pipeline (2026-10-19, runner discovery)

Binary-format classification of the acquired tools:

| tool | format | runs under |
|---|---|---|
| BCC.EXE (BC45 + needed for compile) | **NE (Win16)** | Windows 3.1 only |
| TLINK.EXE (BC45 7.00 AND TASM5 7.1-era) | **NE (Win16)** | Windows 3.1 only |
| BRC/BRCC | NE (Win16) | Windows 3.1 only |
| TASM 5.0, TLIB, IMPLIB, MAKE, RLINK | DOS exe | plain DOS |

⇒ the authentic build pipeline is WINDOWS-HOSTED (Borland moved the
command-line tools to Win16 at 4.x). The build runner is therefore a
headless Windows 3.1 under dosbox-x: pre-installed Win3.1 tree
(archive.org `windows-3.1_20250322/Win.zip`, boots on DOSBox's built-in
DOS) + the toolchain at C:\BORLAND\{BIN,LIB,INCLUDE} + build entry
`WIN.COM D:\WBUILD.BAT` (Windows exits when the initial app exits).
The same machine doubles as the phase-5 behavioral testbed.

Runtime: dosbox-x (brew) for headless deterministic builds; QEMU
(already installed) reserved for the phase-5 behavioral gate.

## The RTL-source finding (2026-10-19, phase-1 probe)

Byte-probing the known `__scan_real` x87 window (HH16 seg-1000, the
`0x674` block, also at file 0x1074 in BOTH twins) against the candidate
libraries: **no contiguous match in any CWL.LIB — but the flanks match
BC452's MATHWL.LIB exactly** with a single divergence at the one
far-call site (LIB: `9a 00000000` fixup-site far call; TARGET: `90 0e
e8 rel16` = push cs; near call to a helper INSIDE segment 1000 at
0x968). Same source, different compilation: the target's CRT was
**recompiled from Borland's shipped RTL SOURCE into the app's own
segment** (near-resolved helper), not linked from the prebuilt .LIB.

The BC++ 4.52 ISO ships the full RTL source tree
(`SOURCE/RTL/SOURCE/`, banner "C/C++ Run Time Library — Version 6.5,
1994"): `MATH/WIN16/SCANTOD.ASM` (the scantod/scanrslt/scanpop vector
family our FUN_1000_042c belongs to), `MATH/WIN16/CVTFAK.ASM` (the
float-conversion helper = the 0x968 target), `IO/COMMON16/SCANNER.CAS`
(the table-driven `_scanner`), per-function .C/.ASM for the whole CRT.
1007 source files now installed in the machine at `C:\BCRTL\`.

⇒ Phase-1 strategy upgrade: RTL bytes come from **recompiling
Borland's own RTL source** with our BCC/TASM (flags to be pinned by the
gate), exactly what Theatrix did. The prebuilt LIBs stay as cross-check
references. This also explains seg-1000's coherent single-segment
layout with near helpers.

## The runner fix (2026-10-19, RunnerFix)

**Blocker:** TLINK 7.1.30.1 printed its banner then `Fatal: Out of memory`
inside the Win3.1 DOS box (winoldap session), while BCC + TLIB ran fine.

**Root cause:** the DOS box session's memory came from
`C:\WINDOWS\_DEFAULT.PIF`, whose 386-enhanced record caps the DOS box's
XMS at 1024 KB. TLINK's engine needs more than 1 MB XMS in that session.
Conventional/EMS/priority fields are irrelevant to this failure.

**PIF format (established empirically; Microsoft never published it).**
A Win3.1 PIF = classic header (title @0x01, program path @0x24, dir
@0x64, params @0xA4, header memory copy @0x20) + a chain of extension
records starting at 0x170 (`\0MICROSOFT PIFEX`, sig is 16 bytes with a
LEADING NUL). Each record after it: `[16-byte sig, NUL-padded][WORD
next_record_offset, 0xFFFF=end][WORD data_offset][WORD data_len][data]`.
The `WINDOWS 386 3.0` record's data (104 bytes here) is word pairs in
`[desired][required]` order:

| data off | file off | default | field |
|---|---|---|---|
| +0x00 | 0x1B9 | 640 | conventional desired (KB, 0xFFFF=all) |
| +0x02 | 0x1BB | 128 | conventional required |
| +0x04 | 0x1BD | 100 | foreground priority |
| +0x06 | 0x1BF | 50 | background priority |
| +0x08 | 0x1C1 | 1024 | **EMS desired** (KB, 0xFFFF=all) |
| +0x0A | 0x1C3 | 0 | EMS required |
| +0x0C | 0x1C5 | 1024 | **XMS desired** (KB, 0xFFFF=all) ← THE FIX |
| +0x0E | 0x1C7 | 0 | XMS required |
| +0x10 | 0x1C9 | 0x1008 | flags |

Layout proven against three independent samples: our `_DEFAULT.PIF`,
`DOSPRMPT.PIF` (Microsoft's own MS-DOS Prompt PIF = `FFFF,FFFF` conv,
identical everything else), and an XP-era PIFMGR-generated PIF
(`-1,0` EMS/XMS = desired-all/required-0 — same convention). The earlier
hex-patch attempt failed because it guessed wrong offsets (0x2d is
program-path string data).

**Bisect (each = one full VM run):**

| attempt | 386-record words patched | result |
|---|---|---|
| baseline | none — `[640,128,100,50,1024,0,1024,0]` | OOM |
| A | conv des/req → FFFF,FFFF | OOM (conventional not the blocker) |
| C | EMS des + XMS des → FFFF,FFFF | **LINK OK** |
| D | EMS des → FFFF only | OOM |
| E | XMS des → FFFF only | **LINK OK** (minimal fix = word @0x1C5) |

**Deployed state:** all four desired words = 0xFFFF (conventional,
EMS, XMS — DOSPRMPT.PIF's own convention; margin for the big campaign
links). `WINDOWS\_DEFAULT.BAK` keeps the pristine original; restore +
re-apply recipe:

```python
import struct
p = '.../Win/WINDOWS/_DEFAULT.PIF'   # restore _DEFAULT.BAK first
d = bytearray(open(p, 'rb').read())
for off in (0x1b9, 0x1bb, 0x1c1, 0x1c5):          # conv des/req, EMS des, XMS des
    d[off:off+2] = struct.pack('<H', 0xFFFF)
open(p, 'wb').write(bytes(d))
```

Failed side-paths from earlier sessions (kept for the record): patching
PIF offset 0x2d (string data — wrong offsets), `shell=winoldap.mod /c
d:\wbuild.bat SYSTEM.INI` (batch never ran; SYSTEM.INI restored from
SYSTEM.ORIG — verified byte-equal).

**Verified result:** `WIN.COM D:\WBUILD.BAT` (conf:
`src2/conf/dosbox-x-winbuild.conf`) → BCC 4.52 compiles HELLO.C,
TLNK71.EXE 7.1.30.1 links
`/Tw /c /L C:\BORLAND\LIB\C0WL D:\HELLO.OBJ, D:\HELLO.EXE, D:\HELLO.MAP,
C:\BORLAND\LIB\CWL.LIB C:\BORLAND\LIB\IMPORT.LIB` → D:\HELLO.EXE
(37,208 bytes), NE linker stamp **7.1** (`4E 45 07 01` at NE+2/3).
MD5 `9ce3472c55cb96bd6d0798023cf81c68` — identical across every
successful run and every working PIF variant (linker output is
deterministic and memory-config-independent). Noted: TLINK warns
"No module definition file specified: using defaults" — the real
targets will pass their .DEF files, per PLAN phase 2.

## The winning tuple (filled by the phase-1 RTL gate, 2026-10-19)

- compiler: **Borland C++ 4.52** via response file (DOS batch lines cap
  at 126 chars): `-ml -WE -Vs -O1 -a- -c -D_WINDOWS -w -w-asm -xc -X
  -zC_TEXT -zR_DATA -I<bc45> -I<rtlinc\common16>` — verbatim Borland's
  own WIN16.MAK RTL flags; TASM 4.1 spawns internally for `#pragma
  inline` (.CAS) sources (BCC rejects the .CAS extension — copy to .C)
- linker: **TLINK 7.1.30.1** (TLNK71.EXE; deterministic, PIF fix above)
- memory model: **large**, RTL **recompiled from the ISO's SOURCE/RTL
  tree** (the RTL-source finding), not the prebuilt libs
- result: `82.4% HH16 seg-1 / 82.4% UNLOCK seg-1 / 81.1% MAIN16 seg-1
  library-gate coverage` + the FLAGS-PIN PROOF below

**FLAGS-PIN PROOF (phase 1 closed):** compiling
`MATHLIB/SCANTOD2.CAS` with the tuple above yields a module that
omf_match.py places EXACTLY at the target float-scanner (HH16 seg-1
T:0x042c←M:0x0000, T:0x045f←M:0x0033, T:0x04d2←M:0x00a6; 721B placed,
gaps = fixup clusters). The ONLY deltas anywhere are the fixup-call
sites: OBJ `9a 00000000` → target `90 0e e8 rel16` = TLINK 7.1's
same-segment far-call rewrite (nop; push cs; call near — same 5 bytes;
explains every near-call in seg 1000). Deep-tail 37-byte probe:
32/37 identical, the other 5 = exactly that call site. **Source → BCC
→ OBJ reproduces the target's code bytes; TLINK's rewrite produces the
linked form. The pipeline is proven at function granularity.**

**VERDICT: PASS — 'BC++ 4.52 RTL = the targets' RTL family'.**

Evidence (tool: `src2/tools/omf_match.py`; full run log:
`src2/target/phase1-rtl-gate.txt`; all offsets = target seg-1 = NE ordinal 1):

- Matcher parses the OMF libs directly (no linker needed). Borland OMF laws
  established by byte-level validation during the gate: record length INCLUDES
  the checksum byte (advance 3+len); modules = raw THEADR..MODEND streams with
  zero-pad between modules, F0 header pseudo-record at file start; LEDATA/LIDATA
  carry a 1-BYTE segment index + WORD offset (biosequ: SEGDEF seglen 39 ==
  LEDATA dlen 39 only under this law); FIXUPP subrecord = [b0: bit0=1 thread
  (1B), loc=bits5-2][mpo BYTE][fixdata: F=7, frame=6-4, T=3, targ=2-0][datum:
  1B if frame-meth==5 else 2B]; loc spans {0:1,1:2,2:2,3:4,4:1,5:4}
  (validated: 702/717 FIXUPP records walk to exact tail; 7153/7158 mpo in range).
- Target NE side: each segment's fixup table sits directly AFTER the segment
  image: WORD count + count*8B records `[flags][flags2][soff WORD][tgtA][tgtB]`;
  soff=WORD@2 (all 435 in-range in HH16; the `9A FF FF 00 00` far-call operand
  sites appear as POINTER fixups at operand+1); span = {0:1,1:2,2:2,3:4}[flags&3].
- Exact-module proof (hard = byte-equal, non-reloc bytes): cwl:scantol 467/469B
  at 0x3b3a; cwl:h_ldiv 174/174 at 0x3973; cwl:longtoa 159/159 at 0x3a9a;
  cwl:scanner 0x1f52..0x2434 at 97-100% of every placed span; cwl:signal
  178/178 at 0x4b48; plus vprinter/asmmem/new/ehinst/fheap/putc/fseek/...
  40 identical-class placements (>=64B, <3% delta) covering 7213B in HH16 alone.
- CALIBRATION (task item 5): the float-scanner at 0x42c..0x746 (atlas
  `__scan_real @1000:0424`) is **mathwl:scantod2** — 769/794B covered, main
  span 0x045f..0x0682 hard 545/549. It is NOT cwl:scanner: aligned byte-diff
  target-vs-CWL-scanner = 2.8% same (first divergence +0x005: 1a vs 2a), and
  cwl:scanner itself lands at 0x1f52..0x2434 (97-100% hard). The float package
  is MATHWL: __realfmt @0x276 = mathwl:realcvt2 (span hard 289), x87 helpers =
  mathwl:xcvt (0x7ce..) and mathwl:wintrans (0xae3..). EXE startup = c0wl:c0w.asm
  at 0x26..0x112 (hard 46+88+28).
- Residual uncovered (17.6% HH16/UNLOCK, 18.9% MAIN16): (a) cross-module
  near-call target drift — self-relative call operands are link-order-sensitive
  and are NOT NE load-time relocs, so they legitimately mismatch while the
  surrounding object is identical (split placements leave 1-20B islands);
  (b) MAIN16 DLL init 0x006c..0x0114 (c0wl:c0w.asm is the EXE variant);
  (c) four function-sized blocks absent from CWL+MATHWL+C0WL in all three
  targets: 248B (HH16 0x4db3..0x4eab, flanked by atlas raise@0x4d6d and
  date-stamp sprintf@0x4e48), 231B (0x1d95..0x1e7c), 217B (0x16a6..0x177f),
  211B (0x18f6..0x19c9) — source these from sibling libs (CRTLDLL.LIB /
  NOEHL.LIB) during phase 2 if the linker needs them.

Next candidate NOT needed: the 4.5x family verdict is exact-object-level; do
not reach for BC++ 5.02 / TASM-era RTL.

## The app-band compile class (2026-10-20, agent viability-prep, director-verified)

The winning tuple above is the **RTL band** tuple (Borland's own WIN16.MAK,
an EXE/RTL build). Theatrix's **application** segments were compiled with a
different class. Derived law (**refined 2026-10-21, gen-bake — final
94.44% with ring closed via -O**):

    app segments: -ml -WD -Vs -O -Z- -a- -c -D_WINDOWS -w -w-asm -xc -X
                  -zC_TEXT -zR_DATA -N -3
    (the RTL winning tuple with -WE→-WD, +N, +3, -O1→-O, +Z-;
     -O1 -Z- also scores 94.44% but reserves a si/di scratch ring —
     4 mine-only bytes the target does not have — see gen-bake
     2026-10-21.md addendum)

Evidence (probe: MenuEntryCtor @ MAIN16 10d0:06d8, 130 B; full trail in
`src2/target/phase3-viability.md`):

- V1 (verbatim RTL tuple) places **ZERO** bytes of the function — not one
  run of 8 clean matching bytes in the whole 130 B span.
- V7 (`-WD -N -3`) = **93/108 in-zone hard bytes = 86.11%**, ON-TARGET
  prologue, verdict VIABLE WITH EFFORT.
- Ground truth: HH16 seg 1 (tuple-matched RTL band) has **0**
  `inc bp;push bp;mov bp,sp;push ds;mov ds,ax` far-prologues and 0
  distinctive 386 multi-byte forms; HH16 seg 27 (byte-identical twin of
  MAIN16 seg 27) has **27** far-prologues + full `6a`/`66`-prefix 386
  forms. `-WD` emits the byte-exact DLL prologue; `-N`'s ax argument is
  the local-byte count (target `xor ax,ax` = zero locals); `-3` is
  proven by `6a` push-imm8 / `66`-prefix dword ops / `cwde` / `push eax`.
- `-O1` stays: V8 (same build minus `-O1`) scores WORSE (long range
  0x0704..0x074b = 31/71 = 43.66%). `-Fs` is a measured no-op here.
  **[CORRECTED 2026-10-21, gen-bake: 43.66% was a linear-window
  artifact — V8 aligned = 94.44%. The score-moving component is `-Z`
  (redundant-load suppression), not `-O1`; the refined law adds `-Z-`,
  closing class D (word pushes) and E (les reloads) → 102/108.]**
- **BCC 4.02 ≡ 4.52 byte-for-byte** for this TU (-WD and -WE cells,
  `_TEXT` images identical) — the generation lever for residual classes
  B/D/A is dead (gen-bake G2/G4).
- **`-Vs` is an md5-level no-op** for string-free TUs (gen-bake G5 OBJ
  ≡ G1); the si/di scratch ring (class A) is not `-Vs`-gated.
- **The si/di ring (class A) is an `-O1` behavior**: H3 (`-O` + `-Z-`,
  no `-O1`) removes it entirely — 133 B module, ring gone, same aligned
  94.44%. `-k-`, `-d`, `-y` are code-inert (HJK1/2/4 images ≡ G6).

**OPEN CHECK CLOSED (2026-10-20, app-window2 — first HH16 compile):**
`-WD` is **CONFIRMED for MAIN16** — the probe target's own bytes carry
the DGROUP-setup prologue (`mov ax,DGROUP` + `push ds/mov ds,ax`), which
`-WE` omits entirely (-WE cells lose the ON-TARGET anchor and score
88/108 = 81.48% vs 86.11%). **HH16/UNLOCK app segments (gids 10d8/1010)
are ALSO the `-WD` class**: their target prologue = SS-head
(`8c d0 90` = mov ax,SS; nop) + the FULL -WD machinery (`45 55 8b ec` +
`1e 8e d8` + `-N` xor ax/chkstk) — the -WD cell is byte-identical from
byte 3 of the prologue on, while -WE cells omit the ax-load and the
ds-setup entirely and cannot place 3/7 draft functions. The residual
divergence is the **SS-head variant class** (1 comparable byte per
function head — the DGROUP operand is fixup-masked; BCC 4.52 has NO
flag for it, usage captured). Per-segment carve-out: **1140-class
segments are NOT the app band — they are the RTL band** (`-WE`, NO -N;
GSP4DEE under the RTL tuple 34.07→96.15%). Method/cells:
src2/target/app-window2-2026-10-20.md.

**SS-HEAD CLASS CLOSED (2026-10-21, ws-probe — director-verified;
src2/target/ws-probe-2026-10-21.md): the lever EXISTS — `-WS` UPPERCASE,
a case-sensitive switch** (the "no flag lever" datum above probed
lowercase `-Ws` only; 4.52's usage output hides it). Cell A met the
acceptance bytes exactly: 18/18 heads `8c d0 90` with ZERO FIXUPP at
offsets 0-2 (the -WD DGROUP fixup record gone) and every other byte of
the 921 B module identical to the -WD control (54 diffs = exactly
18×3); linked-side head region 52/52 comparable vs HH16 ord 12.
`-WSE` is the omit-DS spelling (`45 55 8b ec 33 c0 9a…`, no
`1e 8e d8`) — REJECTED as the head emitter. **The app-band law is
BINARY-KIND-DEPENDENT: `-WS` HH16/UNLOCK app (EXE) · `-WD`
MAIN16/UNMAIN16 app (DLL) · `-WE` RTL band · EH TUs `-Vf`/no-`-Vs`.**
HH16 app tuple: `-ml -WS -Vs -O -Z- -a- -c -D_WINDOWS -w -w-asm -xc
-X -zC_TEXT -zR_DATA -N -3`. Marshal verdict (cell D/D0): `-WS` does
NOT flip long-arg marshaling (modules differ by exactly the 3 head
bytes) — the word-pair class stays generation-bound. F-class verdict:
NOT `-WS`-reachable in probed TUs (0 lone-`36` override sites, incl.
ACTR10D0's gLiveObjects inc on 4.02 and 3.1) — stays its own open
class. Re-runs under `-WS`: LSD10D8 92.54 ON-target, GSP4DEE RTL
control 96.15 = recorded, M0 12/18 rows lifted (Tick/D4c rows are the
documented wrong-instance picks).

## TLINK 7.1 module-definition & packing laws (2026-10-21, agent skel-prep)

Established by a 25-probe bisect across eleven dosbox-x windows against
TLINK 7.1.30.1 (TLNK71) invoked through RSP 5th-group DEF files; full
evidence matrix in `src2/target/phasec-skeleton-results.md` §1–§3, probe
corpus `src2/skel/PROBE/P1–P25`.

- **ONE module-definition section per link.** Any second top-level
  statement in a DEF → `Fatal: <def> (1) : Syntax error` (the reported
  line is the file's first statement line — one behind the offender).
  Of multiple DEF files in the 5th group, only the FIRST is processed
  (P22–P25).
- **Accepted alone**: NAME, LIBRARY, STACKSIZE, SEGMENTS, CODE, DATA
  (untested alone), EXPORTS, STUB. **Rejected**: DESCRIPTION, EXETYPE,
  HEAPSIZE, DATA-in-combination. `/S:xxxx` (stack) is 32-bit-only —
  `Fatal: Unknown option->S` on the 16-bit linker.
- **BCC 4.52 does NOT forward .DEF files** — command-line BCC compiles
  them as C++ (`Declaration syntax error`). The RSP 5th group is the
  only DEF path.
- **DEF SEGMENTS entries do NOT materialize without an object** defining
  the segment (P2: DEF-only segment absent from the NE).
- **TLINK 7 PACKS small code segments by default** — 41 one-byte stubs
  collapsed into one 79-byte physical segment. `/P-` on every RSP is
  mandatory for physical segment separation. (C:\BORLAND\BIN\TLINK.CFG
  holds only a stale `-LD:\BC45\LIB`; packing is the linker's default.)
- **Segment order = OBJ encounter order** (use ordered stub objects, not
  DEF SEGMENTS, to force NE order). The auto DGROUP is placed last;
  SS = auto-seg ordinal; entry CS:IP = 1:0 with the C0 startup first.
- **Resident module name = output filename** (P22.EXE→'P22',
  HH16.EXE→'HH16', MAIN16.DLL→'MAIN16'); nonresident name likewise.
- **WEP is CRT-side and auto-exported**: C0DL ships WEP and /Twd links
  export it with no EXPORTS statement (MAIN16 skeleton resident names
  `['MAIN16','WEP']`). The source-WEP fallback axis is retired.
- **Flag round-trip** (single-section `CODE PRELOAD MOVEABLE DISCARDABLE`):
  BCC/CWL code segs → **0x1d50 exactly** (target); TASM-emitted stub segs →
  0x1c50 (the 0x0100 bit arrives with BCC-produced OBJs — expected to
  self-resolve as Phase D's real modules claim the ords); DGROUP 0x0d51 is
  reachable via `DATA PRELOAD MOVEABLE MULTIPLE` (proven P19) but blocked
  by the single-section limit; MAIN16 ord-57 0x0d61 likewise open.
  With a DEF present, unlisted attributes go strict (code 0x0d00,
  DGROUP 0x0d01) — the no-DEF defaults (PRELOAD MOVEABLE DISCARDABLE) do
  not survive a DEF's presence.
- **`__LockDLL` hole**: c0d.asm references `__LockDLL`, which exists in NO
  shipped library (CWL/CRTLDLL/MATHWL/IMPORT scanned). TLINK reports
  `Error: Undefined symbol` NON-fatally and still writes the DLL; the
  skeleton defines a scaffold (retires with the real CRT band).
- **Stack floor**: TLINK warns `Stack size is less than 1400h … reset` —
  16-bit stack cannot go below 0x1400 via DEF when it applies.
- Working skeleton recipe: `/Tw[d] /c /m /P- /LC:\BORLAND\LIB+` + objects
  (C0WL|C0DL, stub, segstubs) + `IMPORT.LIB CWL.LIB MATHWL.LIB` (EXE) /
  `IMPORT.LIB CRTLDLL.LIB MATHWL.LIB CWL.LIB` (DLL) + the one-section DEF.

## Compiler-generation & C++-EH laws (2026-10-20, agent vm-windows)

- **BCC 4.02 ≡ BCC 4.52 for CTOR3.CPP — the compiler-generation lever is
  DEAD.** `C:\BCC40\BIN\BCC.EXE` (banner "Borland C++ Version 4.02") +
  6.02 INCLUDE + the CRT FLAGS_CPP tuple produced a **byte-identical
  object** to BCC 4.52's (seg1 _TEXT 199B identical, seg4 526B identical;
  EXTDEF sets identical). Both prologue cells were already proven
  equal (phase-4 peephole); this closes the EH-bookkeeping cell too —
  the ctor3 twin/DGROUP-static leader form is emitted by BOTH compiler
  generations for that source, and the ctor3-derivation §7.4 family
  probe (APPEND1/COPY1/INSERT1/INSERT2/STRINGS/NEW) is mooted: the
  cleanest twin module shows zero generation delta. Evidence:
  `work/CT40/CTOR3.OBJ` vs `work/OBJ/CTOR3.OBJ`;
  src2/target/vm-windows-2026-10-20.md §PART B.
- **The NEW-3 law: BCC 4.52's C++ EH machinery is a pure SOURCE shape.**
  The per-function registration (`mov ax,off / mov bx,seg / lcall
  ___InitExceptBlock(S)`), the `{6,0xe}` state stores (`c7 46 e8 0e 00`
  arm / `c7 46 e8 06 00` disarm), and the park-restore tail
  (`mov ax,[bp-0x24] / mov word ss:[0x14],ax` inline form) are emitted
  by a **local dtor-carrying class driven through new/delete under
  `-xc`** — no flag exists or is needed (`-xc` is already EH-enabled;
  INSERT1.OBJ under the same tuple is the proof). DGROUP:0x14 = the
  except-frame chain head the park slot restores; DGROUP:0x10/0x12 = the
  32-bit live-count long the family tallies. The old drafts' explicit
  `*(WORD near *)0x14` store was the EH park restore misread as source.
  Two more unnamed EH functions identified at 0x1380 (states
  {6,14,0x16,14}, frame 0x2e, [bp-0x24]) and 0x17c7 (armed region spans
  a fetch + ctor + −4 tally) take the same class shape when drafted.
  Cite: src2/target/eh-shape-2026-10-20.md. Tuple note: the APP tuple
  (-WD) resolves the S-family entries `___InitExceptBlocks` /
  `___ExitExceptBlocks` and emits the call-form tail (INSERT1's -WDE
  CRT tuple emits the no-S `___InitExceptBlock` + inline tail) —
  correlation from two data points [INFERENCE on -WD/-WDE as the
  cause]; the S/no-S split itself is fixup-masked in all diffs.
- **The EH-tuple refinements (cell-proven, vm-windows round-2):**
  (a) **`-Vs` is the RTTI/type-string emitter for vtable-bearing TUs**
  — with -Vs, BCC writes the `MenuEntry *`-class descriptors, the
  vtable name chunk and the typeinfo tables into _TEXT (82B in the
  seg-27 MA module); without it they vanish. -Vs stays an md5-level
  no-op for the placed string-free app files (G5), so EH-bearing TUs
  compile `-Vs`-free at zero family cost. `-RT-` does NOT remove the
  blobs (measured — not the emitter).
  (b) **`-Vf` = far vtables** — vptr 2→4 bytes (alloc push 0x0e→0x10)
  and the virtual-dtor call becomes the target's double-les chain
  `les bx,[bp-x] / les bx,es:[bx] / call far es:[bx]` (near view emits
  `mov bx,es:[bx] / call [bx]`). The seg-27 target bytes prove the
  original build used FAR vtables. `-Vv` measured no-op for this
  shape; `-Vm` is not a 4.52 option ("Incorrect command line option").
  EH-bearing-TU tuple refinement: `-ml -WD -Vf -O -Z- -a- -c
  -D_WINDOWS -w -w-asm -xc -X -zC_TEXT -zR_DATA -N -3` (no -Vs, + -Vf);
  the 15 placed app files are untouched by both deltas (-Vs per G5,
  -Vf per no-virtual classes).
  (c) **NEW-5 named residual** (BCC 4.52's own polymorphic
  bookkeeping, still standing after the shape landed): a
  new-expression of a dtor-carrying class emits
  `lcall @__RefDestructorCount$qv / mov bx,ax / mov es,dx / dec dword
  es:[bx]` immediately after the ctor (occupying the slot where the
  seg-27 target has the app's static in-arm tally), and `delete` of a
  same-class polymorphic pointer emits a direct-dtor(flag 0) +
  `@__GetPolymorphicDTC` count-adjust block BESIDE the armed vtable
  deleting-call (the target has the vtable call alone); the -WD tail
  is `push [bp-0x24] / lcall ___ExitExceptBlocks` vs the target's inline
  `mov ax,[bp-0x24] / mov word ss:[0x14],ax`.
- **NEW-5 closed as codegen constants (2026-10-20, app-window2; 4
  boots).** The three residuals above are BCC 4.52 constants for the
  dtor-carrying-class shape — every ranked source lever measured
  byte-inert or refuted: operator-new PRIVATE (+friend), a declared
  class `operator delete`, PRIVATE dtor — all byte-identical modules;
  base-scoped `delete (Base far*)p` AND derived-pointer-delete with the
  vdtor hoisted to a base — byte-identical 248B (the DTC pre-arm block
  is emitted regardless of base scoping or derivation view); the
  nested-guard-object form (tally in an inlined dtor) — REFUTED (77B,
  machinery lost); `-O1` — REFUTED (the si/di ring returns +4B, no EH
  delta). **The S-family-vs-no-S flag correlation [INFERENCE] above is
  REFUTED**: `-WE` and `-WDE` diagnostic cells are byte-identical to
  each other and BOTH still emit the `___ExitExceptBlocks` call-form
  tail — the inline park-restore (target, INSERT1) is not reachable by
  the prologue flag cell (INSERT1's CRT tuple differs in -O1/in-TU
  class definitions/throw sites; those remain the only untested
  axes). Evidence: src2/target/app-window2-2026-10-20.md; ledgers in
  src2/app/MA18B2.CPP + MCD1968.CPP.
- **NEW-1 law — TU-GLOBAL frame-release mode (2026-10-20,
  seg27-finish).** The `lea sp,[bp-2]`-form epilogue with per-return
  INLINE epilogues is a UNIT-wide mode: once ANY function of a
  compilation unit has >8B locals (corpus threshold 4 < T ≤ 12), the
  small functions of the same unit INHERIT the frame-release form.
  Resolution lever = TU merging, not per-file flags (MEI1380.CPP
  includes MID12DA.CPP; MTC0C6A deliberately pairs unmerged with its
  own ?fn0cda run — link order).
- **NEW-2 finding — the `-O` epilogue-subsumption pass (2026-10-20,
  seg27-finish).** BCC's shared-tail merge is an `-O`-family pass the
  target did NOT run: the target inlines epilogues per return
  (POP1AE2×4, MO1C36×2, FS1C99×2, MF1CE0×2) while keeping MTC0C6A's
  natural if/else join — the contrast pins the mechanism. No source
  lever; a flag-granularity candidate (-O suboption off) is recorded
  for a future A/B.
- **NEW-4 law — register far pointer = dx:ax passthrough (2026-10-20,
  seg27-finish).**
  `register void far *` keeps the far pointer in dx:ax across the
  producing call (the POP1AE2 render); the earlier register-LONG
  refutation is explained — BCC assigns `register long` to SI:DI, not
  dx:ax.
- **PADNW operator-delete head CORRECTED to 0x40BE (2026-10-20,
  padnw-ticket).** Strict e8+3+rel derivation; five independent
  decodes concur — supersedes the ctor3-derivation record's 0x40bd
  row-start reading (the straddle conclusion stands). Region
  re-delineated [0x3e36,0x41c8) 914B; 10/13 functions + all data
  blocks sourced in the CWL new/xalloc/xmsg/del/delarray family
  (93-100%), F9/F9b/F11 (6.02-gen context manager, xxa/xxas never
  shipped) stay verbatim pad.
- **NEW-1 CORRECTION — the TU-global frame-release law is FALSIFIED
  (2026-10-20, app-compile3).** Direct compile inside the MEI1380 unit
  (Z1/Z2/Z3 lea-form, dtor declared, machinery landing): MenuId still
  closes `mov ax,[bp-6]; pop cx; pop cx` (+0x25a `59 59`) — the
  release mode is PER-FUNCTION, not TU-global; small functions do NOT
  inherit from >8B unit-mates. Supersedes the seg27-finish NEW-1 law
  above (and its TU-merging resolution lever). The true discriminator
  is still open (leading candidate: an older codegen generation for
  the target TU — the Z-run shows zero 386 forms and the add/adc
  word-pair tally where same-segment MA/MCD carry 66-prefix forms and
  the direct `66 36 83 2e 10 00 04` tally). Evidence:
  src2/target/app-compile3-2026-10-20.md; ledger in MEI1380.CPP.
- **NEW-2 re-root — baseline-C++ shared-tail (2026-10-20,
  app-compile3).** The -O/-O1/-O- A/B on MO1C36's two tail-merge sites:
  ALL THREE cells share one tail (92.13% / 71.11% / 86.52%; -O1 merely
  adds the di/si ring, -O- merely keeps the 2-byte `eb 00` region
  stub). The merge survives -O-, so it is BCC 4.52 C++'s BASELINE
  return codegen (structured `return` → `jmp` to the common epilogue),
  NOT the -O subsumption pass — there is no -O-family flag lever, and
  the earlier "flag-granularity candidate" above is closed. The
  target's per-return inline epilogues come from a different
  front-end generation. Class renamed "baseline-C++ shared-tail".
- **THE C++-vs-C MARSHAL LAW (2026-10-20, app-compile3).** BCC 4.52's
  C++ front-end pushes a long argument as a 386 `66 ff /7` push-dword
  with cross-argument `les` commoning in EVERY spelling tried:
  prototyped, pointer-cast (`*(long far *)&f`), LONG struct member,
  unprototyped `()` (C++ rejects the extra args: "Extra parameter in
  call"), and `(...)` varargs (byte-identical to prototyped). The
  target's `les; push [x+2]; push [x]` word pairs with per-argument
  les (MO1C36 0x1c7b-0x1c85, MM1A68 0x1a94/0x1abd, POP1AE2 ×4,
  MTC0C6A 0x0c7c-0x0c8e) are the **C front-end** marshal — the target
  app code MIXES C and C++ TUs. Marshal-class residuals close by
  compiling those TUs as .C with FULL prototypes (empty-paren `()`
  struct fields and `(...)` both mis-parse in C mode). Note: C++ has
  no dx:ax forwarding for named locals either (register far pointers
  spill; the NEW-4 dx:ax form above is reachable only as a direct
  LONG-member store of the producing call).
- **Declared dtor = the EH trigger (2026-10-20, app-compile3).** A
  class whose dtor is not declared emits NO EH machinery at all (no
  registration, no state stores, no tables, no park) even with a
  tracked external ctor — MEI1380's dtor-less W2 view (walk 24.59)
  vs the dtor-declared W3+ (registration trio, `6`→`0xe` ladder,
  [bp-0x12] obj slot, park, module-head shared block). Complements
  the MA18B2 INSERT1 proof.
- **BCC emits per-function EH descriptor tables BEFORE the function in
  module _TEXT (2026-10-20, app-compile3).** MAA17C7's module: the
  36-B table at offset 0, the function at +0x24 — consistent with the
  MA18B2 extended-extent walk.
- **MF1CE0 materialization law (2026-10-20, app-compile3).** `if
  ((x == 0) != 0)` keeps the 0/1 materialization as an rvalue in AX
  (`or ax,ax; jne; mov ax,1; jmp; xor ax,ax; or al,al; je` — the
  target run 0x1d48-0x1d55, 96.55%) with no frame slot; `!x` and the
  plain `x == 0` fold to a bare or/jne (93.60); a named `int match`
  materializes but spills (5th local, chkstk 0x12, 92.24).
- **PADNW/NEW40 — the 6.02 RTLINC headers are a REAL codegen lever for
  NEW.CPP-class TUs (2026-10-20, seg1-padnw branch B), unlike the
  byte-dead 4.02 compiler binary (the CTOR3 A/B): 722 vs 725 B, 215
  bytes differ — but not this target's vintage (NEW.CPP fails both
  tuples vs the 648-B target; M-A stays PADNW pad).
- **The −2 DEL call-operand class (2026-10-20, seg1-padnw).** Seg-1 =
  19,896/20,272 = 98.1% byte-maximal; the sole delta is DEL's
  `90 0e e8` rewritten operand: our free = the CWL backfill at 0x5e8c
  vs the target's in-band free ~0x45f6. Reverting DEL measures WORSE
  (unwinds DELARRAY); the closure path is link-layout (source free
  from the farheap pad span [0x45eb,0x4614) and wire in-band).

## Recovery-window laws (2026-10-21, agent RecoveryWindow — the free-wiring
## chain + the BC 3.1 A/B)

- **THE ODD-PLACEMENT LAW — TLINK 7.1 word-aligns every _TEXT
  contribution per its OWN SEGDEF; BCC emits WORD.** An in-band entry
  point at an ODD target offset can therefore never be a BCC-kind OBJ:
  the 29 B FARFREE .CPP render was byte-perfect yet TLINK placed it at
  0x45f8 (+1), shifting FHEAP +2 and the entire back half (seg-1
  19,896→16,985 in one boot). Fix = a hand TASM module with
  `SEGMENT BYTE PUBLIC 'CODE'` (src2/rtlvar/FARFREE.ASM) — placed
  exactly at 0x45f7. Corollary: any module whose target placement is
  odd MUST be TASM-kind (BYTE SEGDEF); check the parity of the slot
  BEFORE choosing the source kind.
- **THE FREE-BINDING LAW — DEL's `free()` call binds the public
  `_free`, not `_farfree`.** The free-wiring ticket's span read
  ("farfree at 0x45f7") is byte-true but the symbol is `_free`: under
  LDATA heap.c's `free(void *block) { _farfreef(block,
  _WinAllocFlag); }` compiles to the SAME 29 bytes as farfree, so the
  target's `_free` = 0x45f7. Wiring the in-band module as `_farfree`
  left DEL's operand at the tail (0x5e8d); renaming the public `_free`
  (and removing `free()` from the tail heap copy — src2/rtlvar/HEAP.CPP,
  the 6.5 source minus free, no duplicate public) closes it:
  **DEL 25/25, operand `28 05` = 0x45f7−0x40cf.** SETVBUF's and
  DELARRAY's free-calls bind in-band identically (verified clean).
- **THE DOS 8.3 WALL — BCC/TASM inside the box cannot open names >8.3.**
  The 9-char module name FARHEAPFB failed its own compile AND link
  lines ("Could not find file") while 5-6 char names never had. Rule:
  every module/source/RSP name in the VM pipeline stays ≤8.3 (the
  campaign's OPEN8/SETVBUF convention was already compliant).
- **BC 3.1 A/B — FALSIFIED for the SS-head; flag map recorded.**
  bc31 (cache; DOS DPMI extender, runs under plain DOS in the box,
  banner "Borland C++ Version 3.1") accepts `-ml -W -WD -WE -Ws -O -O1
  -a- -c -D_WINDOWS -w -w-asm -X -N -3 -Vs -Z- -zC_TEXT -zR_DATA` and
  REJECTS `-xc`. Prologues: `-WD` → `b8 <DGROUP-fixup>` (4.52-class);
  `-Ws` smart callbacks OMIT the DS setup entirely (`55 8b ec`, no
  `1e 8e d8`) — no `mov ax,ss` form exists. Probes: ACTR10D0 83.33 vs
  4.52's 94.44; MTC0C6A 61.43 vs 81.94; M0 interiors worse. **The
  HH16-owned `8c d0 90` SS-head is emitted by NEITHER 4.52 NOR 3.1** —
  the generation question stays OPEN on byte evidence (future
  candidates: BC 3.0, BWCC-era patches, a Theatrix-internal flag).
  Also: 3.1's C++ front-end rejects typedef'd-scalar parameter
  declarations in function definitions (`'LONG' cannot start a
  parameter declaration`) — 3.1-legal sources need different render
  shapes than 4.52's. **RECORD CORRECTED 2026-10-21 (ws-probe cells
  E31W/E31E): the refutation was LOWERCASE-ONLY.** 3.1's smart-callback
  switch is case-sensitive: uppercase `-WS` emits the EXACT head
  (`8c d0 90 45 55 8b ec 1e 8e d8 33 c0 9a…`, fixup-free, 135 B);
  `-WSE` is the omit-DS form (`45 55 8b ec 33 c0 9a…`, 128 B). The
  head is NOT a 4.5x-only emitter — it is the uppercase smart-callback
  spelling shared across 3.1→4.02→4.52 (4.02 E40W cell identical,
  133 B). "Future candidates: BC 3.0, BWCC patches, Theatrix flag"
  — MOOT; no acquisition warranted.
- **QEMU media note — the phase-F/phase-2 load-gate testbed EXISTS:**
  FreeDOS 1.3 + the full Win3.1 tree at
  `~/.cache/hh-borland/qemu/hwh-dos-win31.qcow2`; boots headless to
  `C:\>` on serial AND launches Win3.1 standard mode (Program Manager on
  screendump); `D:\GATE` carries the skeleton NEs; EQA-MARK-* serial
  gate protocol. Caveats: WIN386 enhanced mode is blocked by the OEM
  check (standard mode only); serial INPUT is dead on FreeDOS 2043 —
  drive the guest via sendkey. (Details:
  src2/target/qemu-media-2026-10-20.md.)
- **Final chain state (the free-wiring closure):** seg-1 =
  **19,900/20,272 = 98.2%** (md5 47fc7f57e990eebfe79ec505de5250ab),
  DEL 25/25, `_free` 0x45F7, `__farfreef` 0x46E0, FHEAP start 0x4614
  unmoved, pad_check 48 pads 0 seams. +2 beyond the 19,898 prediction =
  the SETVBUF/DELARRAY-class free-call operands binding byte-true
  in-band on top of DEL's closure.
- **2026-10-21 — L1 QUOTED-INCLUDE LAW (boot-proven, seg-27 link):**
  BCC resolves `#include "file"` from the CURRENT DIRECTORY and `-I`
  paths only — NEVER the including source file's own directory. A
  text-include payload staged next to its host is invisible unless the
  host's directory is on `-I`. Fix in force: the seg-27 compile RSPs
  carry `-IC:\BORLAND\INCLUDE;D:\SKEL27\SRC`.
- **2026-10-21 — L2 CWL-FIRST LIB-ORDER LAW (the generation-coherence
  constraint):** the TOOLCHAIN DLL law `IMPORT CRTLDLL MATHWL CWL` (the
  phase-C skeleton order) is FALSIFIED for any link whose demand set
  touches the C++/EH family. CWL searched last lets CRTLDLL win every
  dual-provided symbol, and CRTLDLL's copies are the newer
  host-DLL-model generation that a static link cannot satisfy:
  `xxasstub` defines only `___InitExceptBlocks` and demands
  `___InitExceptBlocksX`; `new`/`del` demand the new-generation
  `string`/`xmsg` members; `ioerror` demands `___getDOSErrno`/
  `___get_sys_nerr`/`___getErrno` — ALL nowhere-defined in the shipped
  libs. CWL is generation-coherent: `xxas` defines the coherent
  `___InitExceptBlocks`+`___ExitExceptBlocks` pair (+ RefDestructorCount),
  `del`/`new`/`xmsg`/`xalloc`/`xx`/`xxv` match, and CWL has its own
  `ioerror` (with `__doserrno`). Working DLL order:
  `IMPORT.LIB CWL.LIB MATHWL.LIB CRTLDLL.LIB` — LINK-OK pass 1
  (seg-27 boot 3, zero undefineds).
- **2026-10-21 — L3 PULL-SEGMENTS-APPEND-POST-BAND LAW:** TLINK appends
  every library-pulled module's segments AFTER all explicit-OBJ
  segments (library search runs post-pass), regardless of when the
  demand arises. The seg-27 pre-band model ("lib pulls materialize
  pre-band") is falsified: pre-band physicals = explicit-OBJ segments
  ONLY. Corollary: an ordinal layout that needs N pre-band physicals
  must place them as explicit OBJs (TASM stub TUs), and any lib pull
  inflates the TAIL before DGROUP (observed: CWL `_TEXTB` 0x36D0H +
  `_TEXTC` 0x0C38H at ords 57-58). To keep a lib-free tail, the band's
  demands must be stubbed into an explicit `-zC_TEXT` TU.
- **2026-10-21 — the -WS/-WSE SMART-CALLBACK FINDING (RANK-1 — CLOSED
  AS LAW SAME DAY, ws-probe; see the app-band section above):** the
  HH16-owned SS-head (`8c d0 90`) is
  Borland 4.5x smart callbacks — `-WS`/`-WSE` UPPERCASE. Never probed
  because the campaign tried lowercase -Ws only (4.52's command line is
  case-sensitive here). Proven from Borland's own retail 4.52 ISO:
  OWL/OCF libs built with -WS carry 639-1,302 of the exact heads
  PRE-LINK, and the shipped XX.OBJ disassembles the byte-identical
  prologue with the 36-prefixed DGROUP access (= the gen-bake F-class
  residual). Corpus (genhead_scan.py): 6,548 app-band far heads, ZERO
  mixing — HH16/UNLOCK 100% SS fixup-free, MAIN16/UNMAIN16 100%
  DGROUP-relocated, -N on 6,548/6,548, head and marshal axes
  INDEPENDENT; the 90 = 3-byte slot padding (third variant `1e 58 90`
  live at MAIN16 ord1 + every C0D*.OBJ); house-artifact and
  post-link-tool hypotheses REFUTED mechanically. Flag table:
  HH16/UNLOCK app=-WS (never probed), MAIN16 app=-WD (proven),
  RTL=-WE (proven), c0d=hand asm. Probe staged (gen-question §4 cells
  A-E: M0 under -WS/-WSE with -WD control, MTC0C6A marshal cell,
  3.1/4.02 acceptance cells; acceptance = module offset 0 = `8c d0 90`,
  offsets 3+ = the control verbatim, NO fixup at 0-2; fallback ladder:
  4.02 in-box → BCW IDE-driven → acquire 4.0/4.01 or 3.0). If the
  probe passes, the app-band tuple becomes BINARY-KIND-DEPENDENT
  (-WS EXE / -WD DLL), the 3B/function head class closes (54B/band in
  seg 12 alone), M0's head-capped rows lift, and the F-class may fall
  with it. (Supersedes the 2026-10-20 "no 4.52 flag lever exists /
  -Ws invalid" note — that probe used the wrong case.) (CLOSED
  2026-10-21: cell A met the acceptance bytes exactly — 18/18 heads,
  no fixup at 0-2, 54 diffs = the head cells only; `-WSE` REJECTED as
  omit-DS; 3.1/4.02 acceptance cells all accepted, 3.1 uppercase -WS
  emits the head too; fallback ladder MOOT. Evidence:
  src2/target/ws-probe-2026-10-21.md.)
- **2026-10-21 — QEMU LOAD-GATE HARNESS:** the Phase C load gate runs
  one-command at `~/.cache/hh-borland/qemu/src/loadgate.sh` (10-20s/run
  under HVF; fresh clones per run — base image untouched). Mechanism =
  `SYSTEM.INI shell=` — the guest boots straight into the NE under
  test as the Win3.1 standard-mode shell and returns rc on serial
  (LAUNCHING→RC-0→RETURNED→C:\>). PREMISE CORRECTION: the earlier
  `win <exe>` sketch does NOT exit Windows and is not the gate path.
  Controls validate the harness: notepad hangs→timeout,
  missing-EXE→FAIL/exit-1. MAIN16.DLL stays ungated until the Phase E
  loader-EXE shell exists. (Details:
  src2/target/qemu-loadgate-2026-10-21.md.)

## Loop close-out laws (2026-10-21, director-verified — agents
## CloserCompile/PhaseEInstruments; ledger REBUILD.md same day)

- **THE BCC FRONT-END BUILTIN WALLS (closer-compile window, 4 boots;
  src2/target/closer-compile-2026-10-21.md):** the six seg-27 lib-pull
  stubs CANNOT be rendered as C++ — three laws, each hit live:
  1. `__RefDestructorCount` is a BCC front-end BUILTIN — no C++
     redeclaration exists that binds it;
  2. `extern "C"` gains the cdecl `_` prefix — it cannot spell the
     compiler's own internal names;
  3. the 2-underscore builtins (`__GetPolymorphicDTCfar` et al.) REJECT
     `extern "C"` linkage, and `__GetPolymorphicDTCfar` RETURNS
     `unsigned`, not a pointer (the `$qnvui` mangle) — pointer-typed
     renders mis-type the call.
  **REMEDY: TASM publics** — `EXT27A.ASM` (TASM `/ml /t`) defines the
  six literal publics as raw machine bytes; all four verified
  byte-exact host-side; the §7 closer is ONE link-only boot from its
  gate with them staged.
- **ne_cmp §3 IMPLEMENTED (Phase E instruments;
  src2/target/phasee-instruments-2026-10-21.md):** NE
  resident/nonresident name tables, modref/entry tables now compared
  with byte-derived grammars; ground truth = the prep's §1 tables
  exactly; 5/5 standing-gate regressions byte-clean pre/post
  (backward-compat verified). The MAIN16 loader-shell is staged
  (`src2/skel/loader/LOADSHELL.C`, 32 lines + recipe;
  `loadgate.sh --dll` mode) — the MAIN16 QEMU gate is one staged VM
  link away.

## Gate-window laws (2026-10-21, director-verified — agents
## GateWindow/OwnerShapes/P1Roll2/LastClasses; ledger REBUILD.md same day)

- **THE -w-par STUB-TU LAW (gate-window, boot-2 finding):** BCC 4.52
  ABORTS at 100 diagnostics ("Too many error or warning messages") —
  the EXT27 stub TU's inert definitions emit one unused-parameter
  warning PER PARAMETER (~115 after the 28 gap-stub additions), which
  trips the abort and kills the compile (FAIL CC-EXT27). Every RSP
  that compiles EXT27-class stub TUs MUST carry `-w-par`
  (diagnostics-only, zero codegen — the flag is boot-proven on the
  box: work/GAP boot 3 compiled the same file clean). `S27STB.RSP`
  carries it now; any future window recompiling this TU through a
  different RSP must too.
- **THE DOS 8.3 WALL — THIRD STRIKE, now a standing pre-boot check
  (gate-window, boot-1 finding):** the phasee-staged loader never
  booted because `D:\LOADSHELL\LOADSHELL.RSP` (9-char name) was
  invisible to the guest's `IF NOT EXIST` — the wall takes directory
  names too, not just module names, and a `NO-STAGE`-style marker is
  its only symptom. All VM-pipeline names are now ≤8.3 (loader =
  `D:\LDSHELL\LDSHELL.*`, gate shell = `D:\GATE\LDSHELL.EXE`; repo
  keeps canonical `LOADSHELL.*` names, STAGE.SH renames at staging).
  Rule hardened: verify every staged path (dirs included) is 8.3-safe
  BEFORE any boot.
- **THE F-CLASS CORPUS + THE IN-BOX EMITTER (last-classes +
  f36_scan.py):** the 36-prefix forms are a MODE, not a residual —
  2,864 corpus sites, and our own -WDE-compiled CTOR3.OBJ carries
  them (the emitter is in-box). The direct16 sites hit the compiler
  anchor block exactly (MAIN16 disps 0x10×613/0x14×51…; zero ds:-
  twins). Retail differential: -WDE-built XX.OBJ 102 sites vs
  -WS-built OWLWI 19-regidx-only — rank-1 hypothesis = the omit-DS
  smart-callback data convention, one 2×2 cell open (probe F1).
  **ws-probe §5 CORRECTED:** its 0-site cells were substrate-free.
- **THE MARSHAL SPLIT LAW (last-classes):** the long-arg marshal
  class splits in two — the word-pair form is a SHAPE-SELECTIVE
  PEEPHOLE in the -3 band (POP1AE2 mixes both forms inside ONE
  function, so no whole-TU flag explains it), while the Z-run is a
  true no-386 band. The prior BC 3.1 marshal cell is CORRECTED (it
  ran no -W spelling at all); the probe lattice re-ranks to the
  -Z/-O peephole axis (cells M1-M6).
- **OWNER-SHAPE LAWS, tuple-level pending their A/B cells
  (owner-shapes-2026-10-21.md):** (a) the PUSH-ORDER LAW — first-
  pushed = LAST C argument (~25 sites; tokenTableFetch's KEY =
  param-1); (b) the POP-FUSION CELL — the target has ZERO pop-cx in
  seg-12's 6,693 B vs our 19 (a tuple-level cell; the priced −2
  residual on Swap/Commit/Dispose/Drop rides it); (c) the -r-/-rd
  REGISTER LAW — explains every si/di divergence while keeping
  Eval/Commit's real ones. All three staged in MC3A0.CPP R4 and
  resolved by the owner-shapes compile window's A/B cells.

## Session-7 laws (2026-10-21/22, org run 20261021-2219 — agents
## LaneABand/LaneAFix/LaneCExt27a; director-verified)

- **THE ADDITIVE-STAMP SIZE LAW (correction to method-table §4(d)):**
  the address-constant stamp conversion (`= (void far *)&Table;` vs a
  literal immediate) is NOT zero-size on BCC 4.52 — measured GB07E5
  +6 / PSC1594 −3 / GE160C +3 / PSD1706 −3 (CMPWIN3, md5-proven the
  only 4 TUs differing). The four conversions were REVERTED to the
  last-green sources; the +5 additive OFFSET records they bought are
  re-booked onto the eh-td packet's M3 cell (in-gate TASM additive
  stamps). Same-encoding claim ("same c7 encoding") was wrong.
- **THE TLINK 7.1 TD/THUNK-BANK LAW:** at DLL segment landings TLINK
  7.1.30.1 SYNTHESIZES EH TypeDescriptors + plain-form dtor thunks for
  a landing's local classes — bytes present in NO input OBJ and NO lib
  (byte-proven), and ABSENT from the target (0 hits). Naive landing:
  SEG26C 976→1114 (+138), SEG28C 988→1208 (+220). Preemptable in-set:
  declare the classes with virtual dtors (stub-class form) so BCC
  emits the near forms, + EXT27A plain-form aliases (the MenuEntry
  pattern) → SEG26C lands 976 EXACT. Residual class: the synthesized
  `__tpdsc__[<class> far*]` (22 B on SEG28C) has NO in-set emitter
  (even MenuEntry's far* form is synthesized) — retirement = the
  compiler-side @$xt$ TD pool at cutover (eh-td-decision (b)).
- **THE NAMED-LOCAL TEMP-SLOT LAW:** a named local argument copy
  (`key2`) forces BCC's temp-slot arg-store pattern; an anonymous
  expression argument lets BCC compute register-direct (−11 B on
  FD07BA fn23). When a render is short by ~5–15 B at an arg-setup
  window, check for a missing named-local slot copy first (LEDETA
  diff locates it in one pass).
- **KIT HYGIENE:** RUNCMPWIN3.SH shipped polling CMPWIN2.LOG /
  inventoring CMPWIN2/OBJ while its BAT wrote CMPWIN3.* — the copier
  defect class. Rule: any new RUNCMPWINn.SH must be grep-audited for
  the predecessor's names before first boot (fix landed pre-boot this
  time; the CMPWIN4 kit was authored against the FIXED template).

## Session-8 laws (2026-10-22, org run 20261022-0104 — agents
## LaneAG1/LaneBCollapse/LaneCTtT4; director-verified)

- **BC5-IN-DOS CAPABILITY + THE M1 REFUTATION:** BC 5.02's 16-bit
  BCC.EXE (PE32 console, 32rtm DOS extender) runs under dosbox-x PLAIN
  DOS (not Win3.1) once 32RTM.EXE (+DPMI32VM) is staged beside it from
  the TASM 5.0 BIN tree; it accepts the full 4.52 app-band flag map
  verbatim. Its EH codegen is the SAME CLASS as 4.5x -Vs (per-fn
  ___Init/ExitExceptBlocks lcalls, in-band 60-B TD, zero @$xt$ EXTDEFs,
  no aggregated 3-record form, no trio bytes; GA0048 691 vs 604 target)
  — the aggregated-form lever does NOT exist in any acquired compiler;
  the TASM ladder owns the class. Full proof: g1-chain-2026-10-22.md.
- **THE UN-FOLD LAW (B1):** a "missing" module already folded inside a
  band TU lands by CUT (duplicate-public law) + re-render — the band
  TOTAL moves by (render − fold-fragment), not +module: T1 moved the
  band 7,590 → 7,586 while GA04C4 dropped 1,726 → 1,593 and the new
  G27B row read 128/130. Check folds before booking band arithmetic.
- **THE G27B −2 = POP-CX CLASS, byte-pinned:** cand `9a…59 / 75 12` vs
  target `9a…83 c4 02 / 75 14` — the 11th mirrored site of the standing
  codegen class; the ColorIndex near-call rewrite (`90 0e e8 rel16`)
  and the `66 36 ff 06 10 00` __ss counter render correctly.
- **M4 LANDED:** the BCRTL8 H_CHKSTK.ASM in-gate swap closes the chkstk
  52↔52 pair to a single-t2 row (the real body at 0x0bc1); the EXT27A
  stub public drops 44→43; __errorExitBox resolves from CWL.LIB.
- **SHIM HYGIENE:** /tmp/hhshim is session-transient and its dos.h lacks
  `__ss` — parse gates fail spuriously across sessions. The canonical
  shim (with __ss/__emit__/segment keyword nulls) belongs in the repo
  (e.g. src2/viab/shim/) — queued for the next session's kit pass.

## Session-9 laws (org run 20261022-0212; M3/CMPWIN5 + the ladder boot)

- **M3 — THE st5/PTR32 IMPOSSIBILITY:** TASM (5.0, every switch
  spelling tried, CMPWIN5 probe set) cannot emit a FIXUPP location
  type 5 record: every `DD`-family spelling renders loc=3; `DD OFFSET
  farExt` produces a FIXUPP32 (0x9D) record that TLINK /Twd fatally
  rejects. Corollary: TLINK /Twd also REQUIRES a program entry point.
  st5/off16-additive cells are therefore authored as raw bytes — and
  that is EXACT: the target's file image carries the placeholder
  values (FF FF / FF FF 00 00) at those sites; the loader patches over
  identical bytes (verified in the GA48T boot: 10 st5 cells raw-exact).
- **THE LADDER BOOT LAW (GA48T, proven):** a whole BCC-TU zone lands
  as ONE TASM module: blocks as DB runs (placeholder bytes = the
  target's own image bytes), fns instruction-level, `mov ax, DGROUP`
  (group symbol; C0DG __GetDGROUP form) and `mov ax, SEG label` for
  the sel cells, `call FAR PTR` for ptr32; `push cs; call NEAR PTR`
  for the intra-TU edges (rel16 resolves at link; no NE record on
  either side — matches the target). Realized vs parked-image
  difference is confined to the DGROUP selector cells: TLINK writes
  its own DGROUP ordinal where the original parked FF FF — masked
  both sides by seg_cmp, byte-diff 6/604.
- **THE SEL-HEAD MAP (ord 26):** sel-class records targeting the
  module's own segment enumerate the class-TD heads: ord-26 heads at
  0x0000 (registrants 0x5b/0x12d/0x1ec/0x449/0x5d7/0x6d8/0xb25 = TU-1)
  and the shared cluster [0x10c0,0x1138) (heads 0x10c0 + 0x10dc;
  0x10dc registrants 0x1137..0x1cb7 = TU-2). Registration crosses TU
  spans by CLASS, not by module file — the head cluster lands as its
  own contribution (H26HEAD law, ZUM27 seam-stub class).
- **CMPWIN5 NUMBERS (accept):** 14/14 OBJs, ord37 externs exact; the
  M3 probe set rides the CMPWIN5 kit (dosbox-x-cmpwin5.conf +
  CMPW5A1/E1.RSP).
- **PACKET REFRAME:** cmpwin4's per-FN pricing undercounts the ladder
  authoring unit — EB0B10/ED1814/EG1CA2 are members of two ~4-KB
  TU-zones (ladder-batch2-2026-10-22.md §0); near-call edges
  (`push cs; call near`) are the TU-membership proof.

## Session-10 laws (org run 20261022-0438; MEI1380T + GC0CDAT)

- **THE .386/USE16 LADDER LAW (GC0CDAT, proven):** 386-form zones
  assemble under `.386` + an explicit `SEGMENT WORD USE16` (a bare
  .386 defaults USE32 and would fork the segdef merge). Under it the
  66-prefix forms (`cwde`, `push eax`, `cmp dword ptr [bp+6],0`,
  `mov eax,es:[bx+8]`, `inc dword ptr ss:[10h]`), `push dword ptr 0`
  (66 6a 00), and the long conditional (0f 84 rel16, auto-chosen
  when disp>127) all render target-exact. TASM SHORTENS what BCC
  left long: imm16 pushes that fit imm8 (68 00 00 / 68 ff ff) must
  be DB runs.
- **THE DGROUP-CELL RESIDUE:** after every ladder boot, each zone's
  only raw diffs vs the parked target image are the `mov ax, DGROUP`
  selector cells (3 in GA48T/MEI1380T, 2 in GC0CDAT) — TLINK writes
  its own DGROUP value where the original parked FF FF. Masked both
  sides by seg_cmp; expected and closed.
- **SCAFFOLD-PUBLIC EXTENSION LAW:** a ladder callee into an
  unlanded segment with no existing scaffold public (ErrBox2 =
  seg55:0x18c9) gains an inert retf stub in EXT27A (the
  ___InitExceptBlocks precedent) rather than a literal 9a — keeps
  the record class AND resolution; ord-1 physical +1 B per stub,
  recorded in the stub-public count.
- **FIXUP-CENSUS LADDER ARITHMETIC:** zone swap moves cand_fixups by
  (emitted − old-render-realized); realized counts come from the
  pre-boot cand DLL zone spans, never from OBJ FIXUPP parsing
  (TLINK's record selection differs — e.g. GA48T zone 37→20,
  MEI-B+GC0CDA 46→30).

## Session-11 laws (org run 20261022-0500; the four stragglers)

- **THE -3 FUSED-DWORD CLASS:** BCC -3 fuses adjacent far-pair pushes
  and vt word-stores into 66-prefixed dword ops (66 26 ff 77 44 /
  66 26 c7 07) where the target uses two word forms; it also drops
  the ss: prefix on inc/dec dword [0x10] and re-derives null tests
  (66 83 cmp vs or ax,dx). These classes are author-side (ladder),
  not flag-side — no switch combination reverts them.
- **THE PREDICTOR-SOURCE LAW:** a predictor whose encoding table
  hand-copies immediates can mask source typos (GE160CT's 0E37h/
  1E37h — caught only by the post-boot raw-zone diff). Parse
  immediates from the ASM text, or ALWAYS run the raw-zone diff
  after boot (it is the mandatory second gate either way).
- **RECORD-NEUTRAL SWAPS EXIST:** a straggler cell can be byte-exact
  while fix_census stays flat (old renders often carried the records
  with wrong bytes) — the census delta must be derived per zone, not
  assumed.
