# Readout — PARITY-6 (corpus VM static floor decomposed at HEAD; the residual is cel/detail staging, no decodable constant remains)

## Summary

Decomposed the corpus VM sessions' static-hold floor at HEAD (post
PARITY-4) into the ticket's named shares, with a new full-res
decomposition tool (`tools/corpus_vm_floor_decomp.py`, RESID3-format
output). Verdict per share: **palette realize diffs ≈ 0** (a per-span
L1-optimal constant luma offset closes 0.000 MAE on every probed span,
stage dRGB means |≤5| with sign flips across spans — no realize bias);
**caption ink = no share** (VIS-5: the port's slot-61 ink IS the VM
golden ink; the olive is original-bioclass session state); **backdrop
fill ≈ 1-3% of the stage share** (the P4 gray-fill law already landed);
**cel staging/detail = 97-99% of the stage share (80-93% of all |d|)**
— the floor is 1:1-registered art/pose detail realization, the class
PARITY-5 is decoding for jjfood; **resampler bias: none exists on this
chain** (1:1 compare, no resampler) and the chain floor proof stands:
theater-idle re-measured at HEAD = **3.2684** (delta 0.0000 vs round
89), T1 capture self-noise 0.09. bioclass-vm re-measured at HEAD:
**7.8938** (was 7.8935 pre-P4 — holds). No code change lands: the
largest share is not a constant/registry law, and the measuring-tool
law forbids tuning toward it. The tables are installed under
`port/target/corpus-vm-floor/<session>/` (JSON + summary) and inline
below.

## Evidence

### 1. HEAD tables (this round's re-measures; prior head records untouched)

| session | table | pairs | HEAD mean | pre-P4 head | note |
|---|---|---|---|---|---|
| bioclass-vm | `golden/baselines/bioclass-vm.perframe.head4.{txt,json}` | 392 | **7.8938** | 7.8935 | fresh render `port/target/gd-p6-bioclass` (5851 f-frames), goldendiff asof |
| theater-idle | `golden/baselines/theater-idle.perframe.head4.{txt,json}` | 34 | **3.2684** | 3.2684 | identical — the floor proof is stable across the corpus lanes |
| philned-vm | `golden/baselines/philned.perframe.head3.txt` (PARITY-4's own HEAD table) | 506 | **6.9808** | 8.5077 | reused — its render `port/target/gd-p4-philned` IS HEAD state |

jjfood stays out of this decomposition: its elevated holds are the
PARITY-5 per-cel scale/anchor span (sibling lane active; its floor
notes below are the shared-context proof only).

### 2. Static-run census at HEAD (`corpus_vm_floor_decomp.py`, runs ≥3 rows at VM self-MAE ≤ 2.5)

bioclass-vm: 0..2415 (n=162, pf 6.14) · 2445..3570 (n=76, 8.63) ·
3600..4095 (n=34, 9.99) · **4230..4890 (n=45, 10.14 — the ticket's
"mid hold", still the worst band)** · 4935..5850 (n=62, 8.38).
philned-vm: 35..275 (opening, 8.28) · 575..740 (5.43) · … ·
5780..7565 tail holds (6.35-8.56) — the ticket's "philned tail" is now
a ~7.5-mean band (was 10.1-11.1 pre-P4; the cast law already moved it).
The philned pre-play rows (ticks 5/20, MAE 34.6) are excluded from
every floor claim (the documented capture-transient class).

### 3. Region shares (|d| luma, full-res 640×455; all rows / static rows)

| region | bioclass-vm | philned-vm | theater-idle (floor proof) |
|---|---|---|---|
| top_chrome | 0.6% | 0.9% | 1.3% |
| **stage** | **85.0%** (mean \|d\| 16.46) | **~84%** | **67.8%** (5.80) |
| caption_band | 10.5% (text_rows 6.1%) | 7-19% on ink-on spans | 22.0% (text 12.1%) |
| side chrome L+R | 1.6% | 1.8% | 3.6% |
| bottom_chrome | 0.4% | 0.4% | 1.0% |

### 4. The named-share decomposition (span mids)

Per-span rows (bioclass-vm 4230..4890 mid = tick 4560; philned tail =
tick 6950/7295; full tables in the JSONs):

| span (tick) | MAE | stage share | stage dRGB (R,G,B) | L1-opt offset closable | fill (flat-flat) | detail | span self-MAE |
|---|---|---|---|---|---|---|---|
| bioclass 1215 | 4.70 | 0.670 | (−0.25,−0.31,−0.49) | **0.000 MAE** | 0.3% | 99.7% | 0.18 |
| bioclass 3015 | 7.77 | 0.906 | (+3.05,+1.92,+1.85) | **0.000** | 1.3% | 98.7% | 0.33 |
| bioclass 3855 | 10.34 | 0.865 | (+1.52,+0.06,−2.56) | **0.000** | 1.1% | 98.9% | 0.19 |
| **bioclass 4560** | 9.77 | 0.925 | (−0.82,−1.64,−4.66) | **0.000** | 1.1% | 98.9% | 0.38 |
| bioclass 5400 | 7.93 | 0.908 | (+1.25,+0.20,−0.87) | **0.000** | 1.5% | 98.5% | 0.24 |
| philned 170 | 8.28 | 0.914 | (−6.6,−6.6,−0.2) | **0.000** | 1.1% | 98.9% | 0.00 |
| philned 635 | 5.43 | 0.721 | (+0.3,+0.9,−0.3) | **0.000** | 1.9% | 98.1% | 0.12 |
| philned 6950 | 6.35 | 0.889 | (−0.1,+0.2,−0.2) | **0.000** | 1.3% | 98.7% | 1.42 |
| **philned 7295** | 7.72 | 0.908 | (−0.6,−0.2,+0.1) | **0.000** | 2.8% | 97.2% | 0.00 |
| theater-idle 333 | 4.21 | 0.665 | (−0.8,−1.5,−0.8) | **0.000** | 0.2% | 99.8% | 0.09 |

Share verdicts against the ticket's named split:

- **palette realize diffs: ≈ 0.** Every span's stage tone is closable by
  a constant luma offset by exactly 0.000 MAE; dRGB means are |≤5| and
  flip SIGN across spans within one session (+3.05 at t3015 vs −0.82 at
  t4560) — no realize/tone law exists to fix (and VIS-3 §1 already
  oracle-locked the realize law by PLTE byte-equality).
- **caption ink: no share.** The port's band ink is exactly
  (203,217,163); the VM goldens measure (212,217,144)/(213,217,145) —
  the same sage under each chain's smear (VIS-5 §1). The caption_band
  region share (~10%) is band-area smear + 1-px glyph-geometry noise,
  not an ink color error; text_rows carry only ~6% of total |d|.
- **backdrop fill: 1-3% of the stage share.** Stage pixels flat in BOTH
  images carry 0.2-2.8% of the stage's |d| — the SCNE-gray fill law
  (PARITY-4) and the canvas fill hold; nothing left to decode there.
- **cel staging/detail: 97-99% of the stage share = 80-93% of all |d|.**
  The floor is in-place art/pose DETAIL realization at (0,0)
  registration (PARITY-SESSIONS's registration probe already proved
  placement optimum (0,0) at the worst rows). This is the corpus
  cel-staging class: for jjfood it is PARITY-5's per-cel scale/anchor
  law (sibling lane, in flight); for bioclass/philned the same class
  manifests as pose-family/art micro-detail (the recomp `state_ops`
  33e pose-family slice PARITY-4's handoff already flagged). Not a
  constant; not this ticket's to fix.
- **resampler bias: none.** The VM chain compares 1:1 (640×455 plane vs
  the 641×455 crop window clipped to the plane) — no resampler acts.
  The chain floor is capture noise + conventions: theater-idle's own
  decomposition shows the SAME region shape (stage 67.8% detail, fill
  0.2%, T1 0.09) at mean 3.27 — the achievable floor the corpus
  sessions sit 3.5-4.6 above, explained quantitatively by their larger
  stage-detail mass, not by any chain artifact.

### 5. Floor statement

| session | static-span observed MAE | T1 (capture self-noise in spans) | chain floor | systematic (obs − floor, ≈ all in stage detail) |
|---|---|---|---|---|
| bioclass-vm | 7.8222 (n=380) | 0.245 | 3.2684 | ~4.55 |
| philned-vm | 6.7911 (n=459) | 0.253 | 3.2684 | ~3.52 |
| theater-idle | 3.2594 (n=33) | 0.094 | — | ≈ 0 (the proof itself) |

## Files changed

- `port/docs/readouts/PARITY-6.md` (this file) — new.
- `tools/corpus_vm_floor_decomp.py` — new (the full-res RESID-style
  decomposition tool; per-session JSON + summary under
  `port/target/corpus-vm-floor/`).
- `golden/baselines/bioclass-vm.perframe.head4.{txt,json}`,
  `golden/baselines/theater-idle.perframe.head4.{txt,json}` — NEW head
  tables (this round; prior head records untouched).
- `port/crates/hwh-host/src/text.rs` — comment-only (the VIS-5
  adjudication note on `CAPTION_SLOT`; no behavior).
- No engine/law code changed — the decomposition found no
  code-addressable share (measuring-tool law: goldendiff measures, it
  does not tune).

## Issues / risks

- The decomposition classifies stage pixels flat/detailed by a 3×3
  luma-stddev (<2) heuristic; the fill/detail split is a measurement
  convention (stated in the tool), not an engine law. The named-share
  verdicts (tone 0.000 closable; fill ≤3%) are robust to the threshold.
- philned's opening span (tick 170, dRGB −6.6 R/G, self-MAE 0.0) is the
  one span with a visible tone vector; its L1-opt closable is still
  0.000 (distributed detail, not an offset law). Flagged for the
  pose-family lane's attention, not fixed here.
- jjfood's 11.46-vs-7.87-pin gap remains PARITY-5's lane (sibling
  active); its floor context is in the shared theater-idle proof.

## Handoff

- PARITY-6's decomposition acceptance is met (RESID3-format tables at
  HEAD for a philned tail hold + a bioclass-vm mid hold; no code change
  followed, so the re-freeze law is trivially satisfied — and the two
  fresh head4 tables + philned head3 ARE this round's re-measures).
- The corpus floor's remainder is ONE class: 1:1-registered stage
  detail realization (pose-family/art micro-detail). jjfood's slice is
  PARITY-5 (sibling lane, in flight); the bioclass/philned remainder
  is ticketed as **PARITY-7**
  (`port/docs/tickets/PARITY-7-corpus-stage-detail-floor.md`, Low) —
  decode the recomp 33e pose-family slice before any port change.

## Suggested decision

accept — floor decomposed with the named shares adjudicated (tone ≈ 0,
ink none, fill ≤3%, detail ≈ everything, resampler none + 3.27 proof
re-frozen at HEAD); no code change (none is decodable); VIS-5 closed
CARRIED in its own readout the same round.
