# s2b/ — the S2B one-boot probe (ticket 004-s2bprobe)

**THROWAWAY SCAFFOLDING.** Nothing here ships in any link byte-compared
against `iso_extract/`. Owns ONLY `src2/probe/s2b/**`; stages ONLY into
`.vm/work/S2BPROBE/**` + `.vm/work/S2BPROBE.BAT`. Link A (S27CUT-A.RSP),
link B (S27CUT-B.RSP), skel43, the W4 links, and every kit cell are
untouched. Teardown after the CEO files the verdict: delete this
directory and `.vm/work/S2BPROBE*`.

## The question (form2b readout §4/§5)

The 37 iso S2B rows — st2 `02 04` OFFSET alg0 **add=1**, image `00 00`
KEPT, all t2≠0 (24 in ord 21 + 13 in ord 33; 30 self-ord + 4 → ord8 +
3 → ord32) — are PROVISIONAL-EMITTABLE through exactly one unmeasured
construct: **#15 `EXTRN p:FAR` + `SEG p`** (base16 fd56 extidx; the D9
family with an extidx target; D9 itself is boot-proven NE-additive).
One boot settles it: if TASM's OBJ-side fd56 survives TLINK as the
additive st2 render, the class converts (form2b §5 recipe); if it
drifts (drop / PTR32 `05 05` / add=0 / rewritten image), S2B closes
TU-ONLY permanently.

## The decision rule (side by side)

```
iso S2B row          02 04 <soff> <t1> <t2 ≠ 0>   img 00 00  KEPT
probe EMITTABLE row  02 04 <site> <RB2TP> 0002    img 00 00  KEPT
                     (st=OFFSET alg=0 add=1; PUB2F = RB2TP+2 ≠ 0)
```

- **EMITTABLE** = gate rows E2/E3/E4 (the iso store/push/mov-imm
  spellings, code position) all render that tuple (target = the
  provider public's (seg, off); any t1/t2 drift, class change — e.g.
  PTR32 `05 05`, the construct-#8 flavor — add=0, dropped record, or
  rewritten image closes that construct).
- **TU-ONLY** = any gate row FAIL. Closes the 37 rows permanently with
  the boot as evidence; the conversion lane never opens.
- **E5 control** is the in-tree anchor form `mov ax, DGROUP` in a
  CODE segment (the C0DG `__GetDGROUP` / CASTTU EMITTED st2-DGROUP ×8
  landing law): must render `(02 04) alg0 add=1 t2=0000 img 00 00`; if
  E5 drifts the run is INVALID and rules nothing.
- **E1 (bare `DW SEG p`, DATA position) is MEASURED, never gating**:
  data-position base16 DROPS — round-2 law, double-proven (RECPRBD.OBJ
  D9 soff 0x18 has no record in RECPRB.DLL; S2BD.E1 likewise in boot
  1) — and the iso census has zero bare-DW sites among the 37 (33
  `26 c7 47` stores + 4 `68` pushes), so its outcome is class-external
  evidence either way.

## Cells (one construct per file — a TASM rejection of one spelling
cannot kill the others' measurement; the control owns its own cell)

| file | construct | expected bytes (site) | serves |
|---|---|---|---|
| `S2BD.ASM` | E1 `DW SEG PUB2F` | `00 00` @RB2DATA+0x0000 | the construct (data twin of the store class) |
| `S2BG.ASM` | E5 `mov ax, DGROUP` | `90 b8 00 00` @RB2TG (site +2) | CONTROL, code position (the anchor landing law) |
| `S2BM.ASM` | E2 `mov ax, SEG PUB2F` | `b8 00 00` @RB2TM+0x0001 | mov-imm variant (12-anchor shape) |
| `S2BS.ASM` | E3 `mov word ptr es:[bx+2], SEG PUB2F` | `26 c7 47 02 00 00` @RB2TS+0x0004 | the 33-row store shape |
| `S2BH.ASM` | E4 `push SEG PUB2F` | `68 00 00` @RB2TH+0x0001 | the 4-row push shape |
| `S2BP.ASM` | provider: `PUBLIC PUB2F` @ RB2TP+2 | `90 90 90 90` head | full additive tuple (t2≠0) |

Link: `S2BLNK.RSP` (RECLNK.RSP pattern: C0DL + the five cells,
IMPORT/CWL/MATHWL, `S2B.DEF` verbatim two-line CRLF) → single pass-1
link, no sacrificial pass (construct #12 lives in RECPRBP, not here).

## The boot (CEO; zero main-link touches)

```
sh src2/probe/s2b/RUN2B.SH                            # CEO boots once
python3 src2/probe/s2b/adjudicate_s2b.py --all        # host-side, static
```

- Expected artifacts: `.vm/work/S2BPROBE/S2B.DLL`, `S2B.MAP`,
  `OBJ/S2BD|S2BM|S2BS|S2BH|S2BP.OBJ`, log `.vm/work/S2BPROBE.LOG`
  (ends `S2B-DONE`; any `FAIL ASM-*` / `FAIL LNK-S2B` line means that
  spelling fatalled — its cell's verdict is then that spelling is not
  assemblable, and the remaining cells still measure).
- **PASS gate (exit 0)**: adjudicator prints `VERDICT: EMITTABLE` —
  E1..E4 PASS + E5 PASS. Composer gates must then expect **+37** on the
  additive census.
- **FAIL gate (exit 1)**: `VERDICT: TU-ONLY` — S2B closes; file the
  per-construct FAIL rows in the readout as the closing evidence.
- **exit 2**: INVALID run (missing artifacts / E5 drift / RB2TP
  missing) — no ruling; re-check the boot log before any re-boot.

## Tools

`adjudicate_s2b.py` (imports permanent `src2/tools/fixdiff.py`; OBJ
gate optionally imports `src2/tools/recprobe/omfrec.py` and SKIPS
itself if the recprobe teardown has removed it — the NE adjudication
is the binding verdict either way). `--iso` cross-checks the 37 rows'
shape in `iso_rows.json` and is runnable pre-boot.

## Teardown

After the CEO files the verdict in a readout, this directory and
`.vm/work/S2BPROBE*` are deletable with no other reference.
