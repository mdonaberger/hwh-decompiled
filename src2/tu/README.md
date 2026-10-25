# TU48 — the ord-48 +18 in-frame-temp A/B probe (003-tuscope)

Standalone mini-link, the `src2/probe/s2b/` harness pattern (RECPRB
composition; S2BProbe tri-state discipline). Owner: the follow-up probe
lane stages and the CEO boots; this dir stages OUT of the main links —
nothing here is referenced by `S27CUT-A.RSP`/`S27CUT.BAT`/`STAGECUT.SH`.

## What one boot measures

`TU48P.C` = six source shapes (P0 control … P5 single-use) × four flag
rows (TU48P main tuple / TU48Z `-Z` / TU48O `-O-` / TU48G `-G`),
suffix-renamed via `-DTUV*` so all four OBJs link side by side in ONE
pass-1 link. The O48Iterate round-1 (`-Z`, predicted floor +9) and
round-2 (in-frame-temp investigation) both resolve in the same boot.

## Staging spec (follow-up lane authors STAGETU.SH + adjudicate_tu48.py)

Mirror `STAGE2B.SH` (cp → CRLF-convert BAT/DEF → md5 manifest):

| repo | staged |
|---|---|
| `src2/tu/TU48P.C` | `.vm/work/TU48/SRC/TU48P.C` |
| `src2/tu/TU48{P,Z,O,G}.RSP` | `.vm/work/TU48/*.RSP` |
| `src2/tu/TU48LNK.RSP` | `.vm/work/TU48/TU48LNK.RSP` |
| `src2/tu/TU48.BAT` | `.vm/work/TU48.BAT` (CRLF) |
| `src2/tu/TU48.DEF` | `.vm/work/TU48/DEF/TU48.DEF` (CRLF) |

## CEO boot command (deliverable; do not run from a lane)

```
sh src2/tu/RUNTU.SH                              # staging + one dosbox boot
python3 src2/tu/adjudicate_tu48.py --all         # host-side verdict
```

Expected artifacts: `.vm/work/TU48/{TU48.DLL,TU48.MAP,OBJ/TU48[PZOG].OBJ}`,
log `.vm/work/TU48.LOG` ending `TU48-DONE`. A `FAIL CC-*` row means that
flag row is not compilable as spelled (e.g. `-G` rejected) — the other
rows still measure; the adjudicator rules the run INVALID, never a
verdict from a missing row.

## Adjudication predicates (host-side, static)

OBJ-side per OBJ (the binding gate), using `src2/tools/o48_objhints.py`
(single-file mode) + a LEDATA/segment-byte walk:

1. `segs == 1` per OBJ (TUCODA SEGDEF only) — the S27CUT seg_test law.
2. **Hint emission law**: FI\*RQQ hint count + t1 multiset IDENTICAL
   across all 24 fns (per-shape across the four OBJs). Any loss =
   INVALID (a hint-dropping lever is law-refused, never a verdict).
3. Spill census per P-class fn (patterns over the segment bytes):
   `SPILL3` = `8b 46 ??  89 46 ??  9b df 46 ??` (the +18 triple);
   `SPILL2` = `89 46 ??  9b df 46 ??` (the -Z floor form);
   `DIRECT` = `9b df 46 ??` with SPILL3=SPILL2=0 (the elision).
   Expected: P/Z/O/G-control triples = (3,0,0)/(0,3,0) per SPILL3/SPILL2
   class for main/-Z; -O-/-G OPEN.
4. **The ord-1 rider (free)**: LNAMES/SEGDEF sweep of TU48P.OBJ — does
   the `-zC`-routed OBJ still declare a zero-contribution `_TEXT`
   (WORD)?  YES = the corridor-trio declaration is BCC-unavoidable →
   ord-1's +1 closes on NO reachable lever (re-ledger, all tracks);
   NO (suppressible) = a corridor-member recompile route opens.

NE-side (secondary, `src2/tools/fixdiff.py`): record census over
TU48.DLL — st3 = 24 chkstk + 4 ftol + hint rows, st2/st5 = 0 expected;
any st2/st5 = anomaly (the probe contains no address constants).

## Verdicts (tri-state, the S2BProbe discipline)

- **exit 0 CLOSE-FOUND**: any row renders DIRECT filds with hints
  intact and segs=1 → the named (shape × flag) lever graduates to a
  full-TW9 A/B (a second probe carrying the real TW9 band + parks),
  then the main-link swap lane. ord-48's +18 is closable.
- **exit 1 NO-LEVER**: every row keeps its spill triples → O48Iterate
  round-2 closes NEGATIVE with boot evidence; ord-48's +18 re-ledgers
  permanent-with-new-evidence; the 325-row atlas track continues
  independent of ord-48 (different mechanisms).
- **exit 2 INVALID**: missing OBJs, hint loss, segs≠1, control drift
  (main-tuple control must replicate SPILL3×3) — read the FAIL rows
  first; no REBUILD.md law updates from an INVALID run.

Teardown after the verdict is filed: delete `src2/tu/` + `.vm/work/TU48*`
(this README carries the same note; the S2BProbe precedent).
