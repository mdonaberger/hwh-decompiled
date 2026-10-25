# recprobe/ — the record-debt probe harness (ticket 004-record-probe)

**THROWAWAY SCAFFOLDING.** Nothing here ships in any link byte-compared
against `iso_extract/`. Owns ONLY `src2/tools/recprobe/**`; stages ONLY
into `.vm/work/RECPRB/**` + `.vm/work/RECPRB.BAT`. Link A (S27CUT-A.RSP)
and link B (S27CUT-B.RSP) are untouched. Teardown after the CEO reports
the measurement: delete this directory and `.vm/work/RECPRB*`.

## The question

Can any parked G2 record be emitted without image drift, and which
emission form does it? The G2 ledger's st2/st5 classes (the armed
`b8/bb/68 ff ff` rows) were "do not author blind" (fixpar §5 class B);
L8/L9/FOLD/M3 had closed the TASM spellings tried so far.

## What this harness found BEFORE any boot (host-side, all re-runnable)

1. **`proven_forms.md`** (session-26 method, `proven_forms.py`): 407
   cached kit OBJs walked, 16 distinct proven OMF forms, zero parse
   errors. Key rows:
   - `offset16 fd 0x56` ×147 (ATOL) — DW OFFSET of EXTDEF is proven
     grammar;
   - `offset16 fd 0x54` ×22 (C0D, TASM) with **resolved content**
     (`17 00` @C0D+0x88) — local refs carry the real offset AND the
     fixup;
   - `pointer32 fd 0x54` ×101 (DG1F8BT, TASM) with resolved offset
     half — boot-green through the ord-26 byte gate, so TLINK rewrote
     those images to ff ff 00 00 regardless of LEDATA content (L2
     generalizes over fixdata);
   - **`offset32 (loc=5) fd 0x56` ×2 (S1FPINIT.OBJ, TASM)** — the M3
     law's "TASM cannot emit st5" is FALSE for the `mov word ptr
     __FPVector, offset __FPMATH` form (RTL8 MATH/WIN16/FPINIT.ASM
     line 91): the OFFSET-of-FAR-EXT immediate renders OMF loc=5 with
     00 00 content. The DD spellings render loc=3 / FIXUPP32; the
     mov-imm spelling renders loc=5. Grammar-proven in-kit.
2. **The session-25 probe DLL re-read** (`measure_recforms.py --dll
   .vm/work/PROBE/PROBE.DLL`): TLINK 7.1's own output already carries
   non-additive `st=5 PTR32 add=0` rows with image `ff ff` + REAL
   following bytes (the span-4 overlap flavor — exactly the target's
   armed-row image), plus `st=OFFSET add=1` rows with image `00 00`
   (the img-0000 stamp flavor). The L9 drift and the placeholder write
   are two flavors of one mechanism, coupled to the NE **add bit**:
   add=0 -> TLINK writes placeholders; add=1 -> image keeps LEDATA
   content. Which OBJ-side property drives the add bit is THE open
   question (candidates: fd family 0x14/0x16 vs 0x46/0x54/0x56;
   internal-vs-ext target; alg) — the probe settles it.

## Files

| file | role |
|---|---|
| `omfrec.py` | full-fidelity OMF OBJ walker (Borland 1-byte-index dialect, proven zero-error over 407 kit modules) |
| `proven_forms.py` -> `proven_forms.md` | the proven-form inventory (the session-26 method) |
| `predictions.json` | the predicted-OBJ table: per-row (loc, fixdata, ext, content, offset) expectations |
| `RECPRBA.ASM` | code-forms cell: A1-A8 + D2 (L8 controls, thread-exhaustion, armed-row form, same-seg DD-in-code) |
| `RECPRBB.ASM` | provider publics + the st5 rows (S1b = the fpinit form, S1c = mov ax,OFFSET) |
| `RECPRBD.ASM` | data-forms cell: D1-D9 (cross-seg DD/OFFSET, FOLD row, local DD/DW, DW SEG) |
| `RECPRBP.ASM` | SACRIFICIAL cell: P1-P4 (the M3 FIXUPP32 row, DW OFFSET of FAR ext, local-dst st5, group-qualified DD); compiled every pass, linked only in pass 2 |
| `RECPRBC.C` | BCC A/B cell: C1 (FP_OFF content flavor), C2 (far-ptr init class), C3 (FP-hint control) |
| `RECPRB.RSP` / `RECLNK.RSP` / `RECLNK2.RSP` | BCC + TLINK responses (pass 2 = the sacrificial link, expected M3 fatal) |
| `RECPRB.DEF` | verbatim two-line DEF, CRLF (the DEF CRLF law) |
| `RECPRB.BAT` | VM compile+link, logs to `D:\RECPRB.LOG`, ends `RECPRB-DONE` |
| `STAGEPRB.SH` / `RUNPRB.SH` | staging + CEO boot wrapper (STAGEPROBE/RUNPROBE discipline) |
| `dosbox-x-recprb.conf` | dosbox conf (probe pattern, runs `D:\RECPRB.BAT`) |
| `measure_recforms.py` | `--obj` gate (pre-boot, proves FOLD + P1 + every predicted encoding), `--dll` NE measurement (fixdiff conventions + control assertions), `--map` parser, `--all` |

## The boot probe (scratch link; link A/B untouched)

```
sh src2/tools/recprobe/RUNPRB.SH                      # CEO boots once (~2-4 min)
python3 src2/tools/recprobe/measure_recforms.py --all # host-side, static
```

Two links in one boot: pass 1 links RECPRB.DLL (forms cells only);
pass 2 links RECPRB2.DLL adding RECPRBP.OBJ — pass 2 is EXPECTED to
fatal (the M3 FIXUPP32 row); either way pass 1's outputs are on disk.

PASS = every CONTROL row behaves per its law:
A1 st3/img ff-ff-00-00/no rewrite; A2+A3 rewritten `90 0e e8`, records
dropped (L8); A5 st3 alg1; A6 st3 no rewrite; A7 rewritten `90 90 e9`;
D1 st3 img ff-ff-00-00; D5 no record (FOLD, provable pre-boot by
`--obj`); P1 pass-2 fatal (M3, `--obj` proves the 0x9D row pre-boot).

MEASURED rows (the experiment's answers, never fail the run):
A8/D3/D4 (st2 image flavor vs the add bit), S1b/S1c (st5 translation +
image flavor), D2 (same-seg DD-in-code tuple), D6/D8/D9 (local-DW /
SEG flavors), C1/C2 (BCC content flavors), A4 (THREAD encoding note).

## Falsification impact

- If the st2/st5 add=0 rows render img `ff ff` (+ span-4 overlap) from
  TASM cells: the armed st2/st5 G2 classes become EMITTABLE — a ledger
  collapse of several hundred rows (ord-26/27 class B = 115 rows, the
  armed b8-anchored rows across ords 1/24/28/55/56, EHINST's st5 pair).
- If they render img `00 00` (add=1 from TASM too): the classes split
  into target-00 00-flavor (convertible, the img-0000 stamp sites) and
  target-ff ff-flavor (permanent debt — TASM cannot write ff ff content
  under a fixup; the L9 law generalizes to all TASM loc1/loc5).
- If S1b fatals or renders st3: the st5 class closes via BCC only
  (the WIN87EM law stands alone) — permanent debt under the TASM ladder.

## Teardown

After the CEO reports the measurement into the readout, this directory
and `.vm/work/RECPRB*` are deletable with no other reference.
