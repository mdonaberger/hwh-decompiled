# PROGRESS — 2026-10-24 — Byte-Accurate Recomp Assessment

Objective (src2/PLAN.md §1): author `src2/` so the original 1996 Borland
toolchain produces **MD5-identical** `HH16.EXE`, `MAIN16.DLL`,
`UNLOCK.EXE` vs `iso_extract/`. `UNMAIN16.DLL` and `*.RF` are payload
data, out of scope for the link. The Rust `recomp/` tree is a separate
objective (behavioral parity via goldendiff, mean MAE 12.90) and is
**not** measured here.

## Headline

| Lens | Result |
|---|---|
| Whole-file MD5 equality (the goal) | **0 of 3 binaries (0%)** |
| Original bytes already reproduced, whole file, strict positional | **≈69%** (1,105,631 / 1,604,048) |
| Segment tie-out, campaign unit (`ne_cmp` "BYTE-EQUAL") | **126/143 = 88.1%** (MAIN16 54/57 · HH16 36/43 · UNLOCK 36/43) |
1. **"BYTE-EQUAL" in the ledger is data-plane only.** `ne_cmp.py`
   compares `d[off:off+len]` per segment (`src2/tools/ne_cmp.py:47`);
   NE relocation tables following each segment's data are a **separate,
   less-complete plane**. MAIN16's data is essentially done while only
   13.8% positional / 20.6% aligned (32,427/157,099) of its post-segment
   plane matches. This is the single largest byte deficit (135 KB of
   MAIN16's 141 KB remaining) and the doc's 69% headline is dominated
   by it.

Measured 2026-10-24 on the standing session-43 builds (session 44 made
zero edits): `.vm/work/SKEL27/MAIN16.DLL` (13:03 boot),
`.vm/work/SKEL43/HH16.EXE` + `DGUNL.EXE` (12:34 boot).

## Per-binary detail

| Binary | Target bytes | Segments tied | Seg-data match (pos.) | Post-seg bytes matched¹ | Whole file (pos.) | Remaining bytes | MD5 |
|---|---|---|---|---|---|---|---|
| MAIN16.DLL | 595,408 | 54/57 | 431,858/437,285 = 98.8%² | 21,719/157,099 = 13.8% | **76.3%** | 140,894 | ✗ |
| HH16.EXE | 507,904 | 36/43 | 301,237/410,976 = 73.3% | 23,762/94,368 = 25.2% | **64.1%** | 182,380 | ✗ |
| UNLOCK.EXE | 500,736 | 36/43 | 300,972/402,610 = 74.8% | 24,035/95,566 = 25.2% | **65.0%** | 175,143 | ✗ |

¹ Post-segment plane = NE relocation (fixup) tables + inter-segment
alignment + DOS-stub/RC/file tail — everything in the file that is not
segment data.

² Positional undercounts insertions; aligned (difflib) accounting:
seg-1 is a verified **pure +1 B insertion** at +0x6005 and seg-53 a
**pure +1,894 B insertion** at +0x1cd7 — 100% of target bytes present
in both; seg-48 = +18 B with 13 target bytes substituted (7,653/7,666
present). MAIN16 aligned seg-data = 437,272/437,285 = **99.997%**.

## The honest caveats

1. **"BYTE-EQUAL" in the ledger is data-plane only.** `ne_cmp.py`
   compares `d[off:off+len]` per segment (`src2/tools/ne_cmp.py:47`);
   NE relocation tables following each segment's data are a **separate,
   less-complete plane**. MAIN16's data is essentially done while only
   ~21% (positional; ~21% aligned: 32,427/157,099) of its post-segment
   plane matches. This is the single largest byte deficit (135 KB of
   MAIN16's 141 KB remaining) and the doc's 69% headline is dominated
   by it.
2. **Two residuals are ledgered PERMANENT** (probe-closed 2026-10-24,
   session 41): MAIN16 ord-1 **+1 B** (BCC empty-WORD declaration
   emission is unconditional) and ord-48 **+18 B** (BCC below-frame
   int→double re-spills; shape×flag matrix exhausted). Unless a
   non-BCC escape (e.g. TASM hand-authoring à la XEXIT27/XSAV027)
   lands, MAIN16's ceiling is 595,389/595,408 = **99.997%**, not MD5.
3. **EXE tails/tables not yet built**: DOS-stub preloader (0x250 vs
   0x90), RC tails (HH16 11.2 KB, UNLOCK 14.8 KB — cand has 120/30 B
   stubs), resident name tables (missing exports WINNETSETUPDIALOGPROC,
   SDLOGWINPROC, 2 mangled WndProcs), 5 missing modrefs (COMMDLG, DDEML,
   GDI, MMSYSTEM, WIN87EM), entry tables (4/3 exports missing). The RC
   Gate E dry-run is green (target-exact) per session 40 — authored but
   not yet wired into the standing link.
4. **MAIN16 file tail**: 976/976 B length matches, 747/976 bytes equal
   (229 differ, in a regular +2/+4-byte cadence at the head — an
   untied table).
5. Cand builds carry 2 extra segments (ords 44/45, the CWL band
   trajectory) and a 14,032 B ord-42 island — known W-10/F1 re-homing
   work, excluded from target-anchored scoring above.

## What remains, by queue (from HANDOFF.md / REBUILD.md sessions 42–44)

- **MAIN16**: BCC band ladder (109 TU-track rows; O53_025C pilot first),
  lot vacate (1,894 B), 4-B lot residue, 119 residual reloc rows
  (54 st5 + 55 st2a0 + 8 Q4 + 2 P2), then the +1/+18 permanents are the
  only known blockers to MD5.
- **HH16/UNLOCK**: W-10b {5} and W-10c {31} → 38/43; F1 {42, 39} →
  40/43; F2 {43} DGROUP; F3 {1} CRT corridor; F4 {2}; DOS-stub + RC-tail
  pass → 43/43 + name/entry/modref tables.
- **UNMAIN16.DLL**: out of scope by plan (payload, not a link product).

## Reproduce

```
python3 src2/tools/ne_cmp.py iso_extract/MAIN16.DLL .vm/work/SKEL27/MAIN16.DLL   # 54/57, rc=0
python3 src2/tools/ne_cmp.py iso_extract/HH16.EXE     .vm/work/SKEL43/HH16.EXE   # 36/43, rc=0
python3 src2/tools/ne_cmp.py iso_extract/UNLOCK.EXE   .vm/work/SKEL43/DGUNL.EXE  # 36/43, rc=0
```

Byte-weighted coverage computed 2026-10-24 with a throwaway NE parser
(sector-shift correct, ordinal-anchored regions; scripts under /tmp,
not retained). Target MD5s: MAIN16 `e37efffc…acb7`, HH16 `7c91ab60…6497`,
UNLOCK `05ad1eb9…53bc`; none matched.

**Bottom line: ~69% of the goal's 1.6 MB is reproduced byte-for-byte,
88% at the campaign's segment unit, 0/3 at MD5. MAIN16's segment data
is 99.997% present; the relocation-table plane, the EXE tail band, and
7 EXE segments are where the remaining ~498 KB lives.**
