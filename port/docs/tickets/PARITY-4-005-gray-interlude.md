# PARITY-4 — 005 gray-interlude divergence: golden holds the empty-stage hold ticks 2781..3921, the port plays the next scene's art there

- **Priority**: High
- **Found by**: PARITY-SESSIONS round 89 (first full-res VM-capture measurement of the corpus sessions)
- **Evidence files**: `golden/baselines/005-vm.perframe.head.{txt,json}`, `port/target/gd-render-005-vm/` (regenerable), session `analysis/` precedent `tools/005_firelag_probe.py`

## Symptom (tick evidence)

The 005-vm head table (`--manifest 005-lut/vm_manifest.tsv --crop-golden
316,84,957,539 --pairing asof`, full-res) is flat ~4-10 everywhere EXCEPT one
contiguous run:

| span (ticks) | rows | MAE mean | max | verdict |
|---|---|---|---|---|
| 2781..3921 | 77 | **46.54** | 47.30 | port plays different content |
| elsewhere | 276 | ~7.13 (derived) | — | healthy |

The run sits inside capture-STATIC spans (golden self-MAE ≈ 0) — a stable,
ticket-able behavioral divergence, not capture noise. The run's edges are the
wave-14 fire-lag probe's op fires: 2745 (4th) and 3930 (5th, the Dr X caption
onset).

## Pixel evidence

- Golden tick 3306 (`005/frames/f00230.jpg`): gray empty-stage backdrop
  (whole-frame luma 56.3) with one slacker actor standing center-left — the
  inter-scene theater hold.
- Port tick 3306 (`gd-render-005-vm/frames/f03306.png`): black stage (luma
  14.3) with the baby/high-chair scene's actor at right — the port has cut to
  the next scene's art ~38 s early.
- Stage-region MAE 108.7; caption band diff 0.00 both sides (no caption in
  either); registration optimum at (dy=0, dx=0) — this is CONTENT, not
  placement.
- Both sides agree again at tick 3966 (whole MAE 1.12) after the Dr X onset.

## Root-cause question for the fix lane

Decode 005.hhi's scene sequence around the 2745 fire: the original shows a
gray-backdrop inter-scene hold (actor standing, stage otherwise cleared) for
~1140 ticks; the port's timeline cuts the next scene in at ~2781 instead of
~3921. The same class as PARITY-1's timeline divergence but on the corpus
chain — check whether the op-16/op-18 sequence (or an op the port floors to a
minimum window) should HOLD the cleared stage across the interlude, and what
the golden's cut tick law is (the fire-lag probe's "lead" question).

## Acceptance

- [ ] The port renders the gray empty-stage hold (actor standing, no next-scene art) through golden ticks 2781..3921.
- [ ] Re-run the round-89 005-vm chain; the 2781..3921 run's mean drops below the session median; no other run regresses (re-freeze law).
