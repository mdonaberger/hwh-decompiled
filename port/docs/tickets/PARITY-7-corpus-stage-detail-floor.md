# PARITY-7 — corpus stage-detail floor: the 97-99% stage-detail share behind the VM static floor (bioclass/philned; jjfood's slice stays PARITY-5)

- **Priority**: Low
- **Found by**: PARITY-6 decomposition round 95 (`port/docs/readouts/PARITY-6.md`)
- **Evidence files**: `port/target/corpus-vm-floor/{bioclass-vm,philned-vm,theater-idle}/{*_vmfloor.json,RESID_VM_SUMMARY.txt}`,
  `golden/baselines/{bioclass-vm.perframe.head4,philned.perframe.head3,theater-idle.perframe.head4}.*`

## Symptom (tick evidence)

After PARITY-4, the corpus VM static holds sit at 6.8-7.9 full-res MAE
against the chain floor 3.2684 (theater-idle at HEAD, delta 0.0000 vs
round 89). The PARITY-6 decomposition assigns the residual:

- palette/tone: **0.000 MAE closable** by a per-span constant offset;
  stage dRGB means |≤5| and flip sign across spans — no realize law.
- caption ink: none (VIS-5: port ink = golden ink on every VM chain).
- backdrop fill (stage pixels flat in both images): 0.2-2.8% of stage |d|.
- **cel/detail realization: 97-99% of the stage share = 80-93% of all
  |d|**, at registration optimum (0,0) — in-place art/pose micro-detail
  (edges, dither texture, pose-frame differences), not placement, not
  tone, not fill.

Span probes: bioclass 4560 (MAE 9.77, detail 98.9%, self-MAE 0.38);
philned 7295 (7.72, detail 97.2%, self-MAE 0.00); the one tone-looking
span, philned 170 (dRGB −6.6 R/G), still closes 0.000 by offset —
distributed detail, not an offset law.

## Why a ticket and not a fix

The share is the corpus cel-staging class. For jjfood it has a named,
pixel-evidenced law candidate (per-cel scale/anchor — PARITY-5, sibling
lane in flight). For bioclass/philned the same class manifests as
pose-family/art micro-detail; PARITY-4's handoff already flagged the
recomp `state_ops` 33e pose-family slice (`committed_pose_states` /
`pose_list_family`) as the remaining philned band (+2..+3 rows
5735..5810 then; the tail now reads 6.35-8.56). No constant, registry,
or palette law remains to decode at HEAD — the next lever is the
pose/action frame-selection law, which must be decoded from the recomp
seam before any port change (the measuring-tool law: the decomposition
measures, it does not tune).

## Fix-lane path

1. Re-run `tools/corpus_vm_floor_decomp.py <session>` after any change
   (it reads the session's current head table; JSON + shares are the
   regression probe).
2. Decode the recomp pose-family commit slice (state_ops 33e) against
   the philned tail spans and bioclass mid holds; a landed law must
   move the DETAIL share (the fill/tone/ink shares must stay ≤3%/0.000)
   and hold the other four head tables (re-freeze law).
3. jjfood's scale/anchor slice belongs to PARITY-5; do not duplicate it
   here.

## Acceptance

- [ ] A decoded pose/frame law lowers the bioclass-vm or philned-vm
      static-span mean (currently 7.8222 / 6.7911) toward the 3.27
      chain floor without raising any other head table.
- [ ] The decomposition's fill share stays ≤3% and tone closable stays
      0.000 on every span (the landed law moves DETAIL only).
- [ ] Gates green at the round: workspace tests / clippy 0 /
      `--first-shot-check` PASS; PROGRESS round entry with totals.

## Inputs

- `port/docs/readouts/PARITY-6.md` (round 95) — the decomposition.
- `port/docs/tickets/PARITY-5-jjfood-corpus-cel-class.md` (the sibling
  slice), `port/docs/readouts/PARITY-4.md` (the 33e handoff note).
- `port/target/corpus-vm-floor/*/RESID_VM_SUMMARY.txt` + JSONs.
- recomp pin `git show 3d326120:recomp/...` (state_ops pose-family
  slice references in PARITY-4's readout).

## Output contract

- Readout `port/docs/readouts/PARITY-7.md`; PROGRESS round entry.
