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
