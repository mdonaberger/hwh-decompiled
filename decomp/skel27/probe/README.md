# probe/ — WIN87EM alg=3 FP-patch isolation probe (002-s1-fpprobe)

**THROWAWAY SCAFFOLDING.** Nothing in this directory ships in any link
that is byte-compared against `iso_extract/`. Nothing here is referenced
by STAGECUT.SH / RUNCUT.SH / S27CUT.BAT / S27.DEF / the seg-1 cells.
Once R1 + R6 are resolved from the boot this directory can be deleted
wholesale. It owns `src2/skel27/probe/**` and stages ONLY into
`.vm/work/PROBE/**` + `.vm/work/PROBE.BAT` (distinct from every SKEL27
wire path).

## Question (manifest §4 / risk R1)

The target MAIN16.DLL carries 123 WIN87EM dynamic-80x87 dispatch-patch
fixup records in ord-1 (+20 in ord-48): `st=5 PTR32, f2=0x07` (alg=3,
additive), sites on FWAIT bytes. The cand carries ZERO across all 57
segments. Nothing the kit has ever linked emitted this class. Lane 3
(s1-fp-convert, 2,936 B, all 123 records) must not be mass-authored
before the toolchain is PROVEN to emit it. R6 (same boot): the modref /
imported-name table render when WIN87EM enters the image.

## Files

| file | role |
|---|---|
| `PROBEFP.C` | BCC TU: float/double arithmetic under `-f`, far-float derefs (ES:-override candidates), compare/conversion chains. No runtime calls — every fixup stays attributable. |
| `PROBESTB.ASM` | TASM: the hand-parked byte shapes in a `SHPTEXT` segment ONLY (002-r1: LibEntry/WEP moved out — the link uses vanilla `C:\BORLAND\LIB\C0DL.OBJ`, the large-model /Twd DLL startup, the same interface the kit's own C0D.OBJ cell implements in S27CUT-A.RSP; keeping stub LibEntry would now be a duplicate public). Separate NE ordinal = isolated attribution: records on SHPTEXT are TASM-sourced, records on the merged `_TEXT` ordinal are C0DL-startup/BCC-sourced. Parks `9b d8 c1` (plain), `90 9b d8 c1` (NOP-FWAIT), `9b 26 d8 07` (ES-prefixed), `9b 9b d8 c1` (the manifest §4 `9b 9b` claim), plus `call FAR PTR __FPMATH` (WIN87EM.1 ordinal import for R6). |
| `PROBE.RSP` | BCC: `-ml -WD -c -f -D_WINDOWS -w -w-asm -xc -X` (the RTL8-member /Twd flavor, FILES.RSP family, plus the explicit `-f`). |
| `PROBELNK.RSP` | TLINK 7.1: `/Twd /c /m /P- /LC:\BORLAND\LIB` + `C0DL.OBJ`, PROBESTB, PROBEFP → DLL; libs `IMPORT.LIB CWL.LIB MATHWL.LIB` in the exact house order of S27CUT-A.RSP (002-r1: resolves FIDRQQ/FIERQQ/FIWRQQ = CWL `fpinit.ASM`, F_FTOL@ = MWL `ftol.ASM`). |
| `PROBE.DEF` | verbatim S27.DEF two lines, CRLF (the DEF CRLF law; staging gates it). |
| `PROBE.BAT` | VM-side compile+link, logs to `D:\PROBE.LOG`, ends `PROBE-DONE` (S27CUT.BAT conventions). |
| `STAGEPROBE.SH` | host-side staging into `.vm/work/PROBE/**` + CRLF-converts `PROBE.BAT` → `.vm/work/PROBE.BAT`; md5 manifest; DEF CRLF gate (exit 9). |
| `RUNPROBE.SH` | **CEO-run** boot wrapper (RUNCUT.SH discipline): stage → pkill zombies → dosbox-x `dosbox-x-probe.conf` → poll `PROBE.LOG` → report FAIL lines → print the measure command. |
| `measure_fp_fixups.py` | host-side static measurer (no VM): per-segment fixup walk (fixdiff.py conventions) + R6 modtab/imptab render + t1↔site-shape correlation; `--selftest` builds a synthetic NE in memory and asserts the parse. |

## 002-r1 correction (post round-1 boot, 12:03)

The 12:03 boot linked 3,084 B with `modrefs=['WIN87EM']` but 4
undefined: `FIDRQQ, FIERQQ, FIWRQQ, F_FTOL@` (TLINK then emitted the
DLL with the FP fixups DROPPED — the ord-2/ord-3 `alg3+st5=0` rows
were an artifact of that, not a measurement; the measurer also
crashed on ord-4's fixup page at offset 3084 == exact EOF).

Static resolution (host-side OMF byte-walk of the house libs, no VM):

| symbol | defining member | evidence (PUBDEF record bytes) |
|---|---|---|
| `FIDRQQ` | CWL.LIB `fpinit.ASM` | `90 0f 00 00 00 00 00 06 "FIDRQQ" 32 5c 00` (EMU_PROG off 0x5C) |
| `FIERQQ` | CWL.LIB `fpinit.ASM` | `... "FIERQQ" 32 16 00` (off 0x16) |
| `FIWRQQ` | CWL.LIB `fpinit.ASM` | `... "FIWRQQ" 3d a2 00` (off 0xA2) |
| `F_FTOL@` | MATHWL.LIB `ftol.ASM` | `90 0e 00 00 01 07 "F_FTOL@" 00 00 00` (+ sibling `FTOL@`) |

No smaller set exists at library granularity: TLINK has no
member-level pull switch, EMU.LIB/FP87.LIB also define the RQQ tables
but bundle the whole 8086/8087 emulator (which would define `__FPMATH`
locally and KILL the WIN87EM import = R6), and CRTLDLL.LIB is the
RTL-in-DLL flavor, not house. **Chosen: `C0DL.OBJ` + `IMPORT.LIB +
CWL.LIB + MATHWL.LIB`** — C0DL (large-model /Twd DLL startup, the
vanilla twin of the kit's C0D.OBJ cell) is REQUIRED because the CWL/
MATHWL pull cascade terminates in 10 names (`__hInstance __terminate
__cleanup __checknull __restorezero __GetDGROUP __WinAllocFlag
__FPVector __LockWIN87EM _errno`) that NO library member defines —
in the house link they come from the kit's C0D.OBJ cell. LibEntry/WEP
moved out of PROBESTB.ASM (C0DL PUBDEFines both; keeping them = dup).
Host-side closure simulation: C0DL + 49 members ≈ 23.7 KB, **0
unresolved**; predicted modrefs = the target's own set (see R6 row).
The stub's `SHPTEXT` park is untouched; the merged `_TEXT` ordinal is
now C0DL+BCC (mirrors the target's merged RTL `_TEXT`).

Measurer: fixup pages at/past EOF now render `recs=no table` instead
of `struct.error` (both arms: header at EOF and mid-table cut; proven
on the round-1 truncated DLL and in `--selftest`, now 13 asserts).

## Exact CEO run

```
sh src2/skel27/probe/RUNPROBE.SH          # boots dosbox-x once, ~2-4 min
python3 src2/skel27/probe/measure_fp_fixups.py \
    .vm/work/PROBE/PROBE.DLL              # static; RC 0 always expected
```

PASS for R1 = the measure output shows `TOTAL alg3+st5` > 0, with the
per-site rows naming WHICH ordinal grew which `t1` class: records on
the merged `_TEXT` ordinal are C0DL-startup/BCC-sourced, records on
`SHPTEXT` are TASM-sourced (the P4/P5 HYP-A/HYP-B fork). PASS for R6 =
`modrefs` carries the module SET `[KERNEL, USER, WIN87EM]` (render
order expected `[WIN87EM, KERNEL, USER]` — the stub's `__FPMATH` is
the first import encountered, C0DL's KERNEL imports second, the
`errexit.c` USER `MESSAGEBOX.1` last; order is TLINK-determined, the
SET is the claim) and the imptab raw head keeps TLINK's reserved empty
first entry.

## PREDICTED outcome table

Grounds: RTL8 `SOURCE/EMU/EMUVARS.ASI` §"The Use of Interrupt Vectors"
(the three shape families: `{WAIT ESC n}` ints 34h+n, `{WAIT ES: ESC n}`
ninth int, `{NOP, FWAIT}` tenth int), `SOURCE/EMU/FPINIT.ASM` FIXUP
constants (FIDRQQ plain / FIERQQ ES: / FIWRQQ nop-wait), IMPORT.LIB
COMENT A0 `__FPMATH ← WIN87EM ordinal 1`, and the measured target
census (143 records; t1 correlation `5→9b d8–df` ×110, `6→90 9b` ×20,
`4→9b 26` ×13; cand 0).

| # | source | site bytes | record st5/alg3 f2=07? | expected t1 | note |
|---|---|---|---|---|---|
| P1 | BCC `-f` C, plain ESC | `9b d8..df` | **YES** | 5 | 97 of 123 target ord-1 records are this class, all in BCC-compiled RTL members |
| P2 | BCC `-f` C, ES:-override ESC (far float) | `9b 26 d8..` | **YES** | 4 | 10 of 123 (13 whole-image); large-model `float far *` derefs are the trigger |
| P3 | BCC `-f` C, NOP-FWAIT | `90 9b` | YES **if C emits it** (not forced) | 6 | BCC emits `90` before FWAIT at its own sequence boundaries; all 16 ord-1 / 20 whole-image t1=6 target sites are `90 9b` |
| P4 | TASM DB `9b d8 c1` (SHPTEXT) | `9b d8 c1` | **HYP-A YES / HYP-B no** | 5 | THE lane-3 fork: HYP-A = TLINK /Twd scans every code segment's LEDATA for the EMU patterns → TASM-sourced FWAIT grows records too (lane 3 may hand-author FP bytes); HYP-B = records ride BCC-emitted hints only → lane 3 must compile FP code with BCC `-f` |
| P5 | TASM DB `90 9b`, `9b 26`, `9b 9b` | as parked | same HYP-A/B split as P4 | 6 / 4 / ? | the parked `9b 9b` tests manifest §4's "6 = `9b 9b`" label — measured target says t1=6 is `90 9b`; if TLINK classes `9b 9b` as t1=6 the label survives, else it dies |
| P6 | TASM `call FAR PTR __FPMATH` | `9a …` | no (different class) | — | alg=1 import-by-ordinal, modref=WIN87EM, ordinal 1 — proves the WIN87EM modref enters the image via IMPORT.LIB, not via the FP-patch records (target's t2=0 on all 143 records: they reference no modref) |
| R6 | modtab/imptab render | — | — | — | **corrected prediction vs manifest §1/§6:** measured target raw bytes give modrefs `[KERNEL, USER, WIN87EM]` — the "empty-name modref" does NOT exist; the empty string is TLINK's reserved FIRST IMPORTED-NAME entry (imptab offset 0) that NO modref points at (present on BOTH target and cand). **002-r1 restate:** the probe now predicts the SAME module SET — `KERNEL` ×16 (LOCALINIT.4 GLOBALALLOC.15 GLOBALREALLOC.16 GLOBALFREE.17 GLOBALLOCK.18 GLOBALUNLOCK.19 GLOBALSIZE.20 GLOBALHANDLE.21 LOCKSEGMENT.23 UNLOCKSEGMENT.24 GETCURRENTTASK.36 GETMODULEUSAGE.48 GETMODULEFILENAME.49 LOADLIBRARY.95 FREELIBRARY.96 GETWINFLAGS.132), `USER` ×2 (MESSAGEBOX.1 ENUMTASKWINDOWS.225), `WIN87EM` ×1 (__FPMATH.1) — pulled in by the C0DL/CWL/MATHWL closure (CWL `fpinit.ASM` EXTDEFs LOADLIBRARY; `errexit.c` EXTDEFs MESSAGEBOX/ENUMTASKWINDOWS/GETCURRENTTASK; `fheap`/`winmem` EXTDEF the GLOBAL* set). No BC450RTL modref (the `cwd` import member is never pulled — `__fmemcpy`/`__fmemset` come from real CWL members `memcpy.cas`/`memset.cas`). |

Falsification impact: if P1 fails (no BCC record at all), lane 3
re-plans entirely — the 123 records would be a hand-authored G2-ledger
debt like any other (law L9: image parity outranks record parity, but
here the records ARE the image content, so they would have to be
planted by hand-constructed fixup-bearing cells — significant re-plan).
If only P4/P5 fail (HYP-B), lane 3 compiles its FP bodies with
`BCC -c -f` cells and TASM stays on scaffolding.

## Teardown

After the CEO reports the measurement into the readout, this directory
and `.vm/work/PROBE*` are deletable with no other reference.
