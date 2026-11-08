# PARITY-2-NEXT
- **Summary**: PARITY-3 — golden mouths animate inside LUT windows; port frames are byte-static (mouth tables exist only for injected paras)
- **Reported by**: engine/timeline lane (PARITY-2 close)
- **Assignee**: mouth/sidecar lane
- **Priority**: Normal

## Background

PARITY-1 (LUT binding) and PARITY-2 (play-open poster title law) have both
landed in the workspace (uncommitted; readout `port/docs/readouts/PARITY-2.md`,
re-measure total 9.9539 → 9.1324, span A 10.0223 → 9.2342). The remaining
span-A residual over the freeze pin (8.6536 → 9.2342) is dominated by
PARITY-3: during golden speech windows the mouths animate (diff bbox
x228-257 y310-323 during "So Susan", golden idx 1393-1456 span Δ+0.847
WORSE) while the port renders byte-static frames (f00995 vs f01005
zero-diff). Mouth tables are built only for injected paras since the
sidecar doctrine landed; LUT-bound paras get none.

## Scope

- Build mouth tables for LUT-bound (non-injected) paras from the same
  per-phoneme viseme path the injected arm uses (window from the bound
  `LineRec` window, not the injection).
- Keep the demo zero-delta gate: the demo's injected tables must stay
  byte-identical (the standing no-regression test).
- Re-run the span probes: golden idx 1393-1456 ("So Susan" window) and
  1516-2084 (Gus/restage span — PARITY-1's residual may hide here too;
  attribute before claiming).

## Acceptance criteria

- [ ] Port frames inside a golden speech window show mouth-region diffs
      (no byte-static runs across a bound para's window).
- [ ] demo walk byte-identical (mouth table dump cmp) — zero-delta gate.
- [ ] `cargo test --workspace --release` 983+/0/29; clippy 0 (also clears
      the two in-flight warnings at dispatch.rs:752 and paras.rs:656 left
      by PARITY-1's landing).
- [ ] Re-measure recorded against `golden/baselines/bioclass.perframe.txt`.

## Inputs

- `port/docs/tickets/PARITY-3-mouth-idle-static-holds.md` (original triage)
- `port/docs/readouts/PARITY-BIOCLASS.md` (spans + method)
- `port/docs/readouts/PARITY-2.md` (current head state, measurement recipe)

## Output contract

- Readout: `port/docs/readouts/PARITY-3.md`
- Next ticket: `port/docs/tickets/PARITY-3-NEXT.md`
