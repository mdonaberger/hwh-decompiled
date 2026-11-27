# C-03 — Re-freeze golden baselines for the recomp under AMENDMENT law
Stage: 5 Convergence (PLAN.md:1061-1064) · Depends on: C-02, M-03 · Blocks: C-04..C-12 freeze steps, D-03 · Size: S

## Why
PLAN.md:1061-1064 requires re-freezing `golden/baselines/*` under the rebuilt goldendiff because the old pins are not comparable. Repo law: baselines move only by AMENDMENT with two identical consecutive runs (PLAN.md:1183, 1393). Without a single procedure, every C ticket will freeze differently.

## Background the implementer needs
- Existing files: `golden/baselines/<play>.meta.json` (keys: play, date, commit, render_flags, diff_start, resampler, pairs, mean_mae, engine, play_hhi_sha256_16) and many `*.perframe.head*.{json,txt}` from the old port.
- The new metric's geometry and pins come from C-02 / ledger.
- Freezing a recomp record is a record of the candidate's current measured state for regression detection; it never relaxes the gate pin from C-02.

## Do
1. Define in `docs/convergence-ledger.md` a "Freeze procedure": two consecutive full runs (same binary SHA, same drive script, same env, deterministic tick) whose per-frame tables are byte-identical; only then write `golden/baselines/<play>.recomp.meta.json` and `<play>.recomp.perframe.txt`. Keep old files untouched (they are history), and add a key `"supersedes": "<old file>"`.
2. Required keys in the new meta: play, date (UTC), binary git SHA, build command, drive script path + hash, env list, goldendiff source hash, crop/geometry, tick mapping, pairs, mean_mae, first_divergence_tick, gate_pin (from C-02), play_hhi_sha256_16.
3. Every freeze appends a PLAN.md entry titled `AMENDMENT <date>: re-freeze <play>` stating old value → new value and the two run IDs. A freeze whose mean_mae is worse than the previous recomp freeze is forbidden unless the entry explains a root-caused law change and the owner signs it.

## Done when
- The procedure section exists; one example freeze (whichever session reaches stability first, likely bioclass via C-04) follows it end to end.

## Verify
`cmp` the two runs' perframe outputs (exit 0), and the new meta's `pairs` ≥ the M-03 first-baseline pairs.

## Risks / unknowns
- If the capture path is not deterministic, two identical runs cannot happen — that blocks here; see P-13.
