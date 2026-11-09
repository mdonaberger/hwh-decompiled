# PARITY-6 — corpus VM-session static floor at HEAD (~8-11 full-res): decompose before touching code

- **Priority**: Low
- **Found by**: PARITY-SESSIONS round 89 (philned-vm + bioclass-vm head tables)
- **Evidence files**: `golden/baselines/{philned-vm,bioclass-vm,theater-idle}.perframe.head.{txt,json}`, `tools/corpus_residual_decomp*.py` precedents

## Symptom (tick evidence)

Outside the two ticketed divergences (PARITY-4/PARITY-5), every measured VM
session shows a flat static-hold floor in the 4-11 full-res MAE band:

| session | span | rows | port-MAE mean | note |
|---|---|---|---|---|
| philned-vm | 6515..6890 | 26 | 11.13 | the philned fades tail (RESID: "R-side black spans") |
| philned-vm | 6980..7565 | 40 | 10.13 | tail hold |
| bioclass-vm | 4215..4755 | 35 | 9.9-10.3 | mid-play holds |
| bioclass-vm | 2355..2790 | 23 | 9.7-10.6 | holds |
| philned-vm | 35..275 | 17 | 10.36 | opening hold |
| theater-idle | all | 34 | 3.0-4.2 | demo opening — the FLOOR PROOF: the chain can reach ~3-4 |

Registration optimum is (0,0) at every probed worst row (philned 6650, bioclass-vm
4650) — the floor is in-place content realization (cel/tone/actor-pose detail),
not placement. VM self-MAE quartiles are 0.0-0.3 (capture noise is NOT the
driver; the demo demo.floor decomposition's "capture_self_noise ~0.69 of
27.16" analogue is far smaller here).

## Why a ticket and not a fix

The demo chain decomposed its floor into named, code-addressable shares
(window chrome / stage-art structure / boundary conventions — demo.meta.json
`floor_decomposition`). The corpus sessions have RESID2/RESID3 decompositions
at the wave-58 chain but nothing at HEAD on this full-res chain. theater-idle
proves the achievable floor on THIS chain is ~3-4 (its crop is the same
desktop rect; its content is the demo opening the port already matches
closely).

## Fix-lane path

1. Re-run `tools/session_span_census.py` on any chain change (it emits the
   static-run means + worst rows the decomposition needs).
2. Decompose one philned tail hold and one bioclass-vm hold into region
   shares (stage vs caption band vs chrome) with the corpus tools' region
   split, then chase the largest share ONLY if it is code-addressable
   (art/cel/tone), per the measuring-tool law: goldendiff measures, it does
   not tune.
3. The pre-play rows philned tick 5/20 (34.05/34.03, self-MAE 36.74 between
   them) are the documented capture-transient class (VM pre-play stage vs
   render tick-0 stage) — excluded from any floor claim, never tuned toward.

## Acceptance

- [ ] A decomposition table (region shares) exists for philned tail + bioclass-vm mid holds, in the RESID3 format, at HEAD.
- [ ] Any code change that follows must move the named share and hold (not regress) the other four head tables (re-freeze law across sessions).
