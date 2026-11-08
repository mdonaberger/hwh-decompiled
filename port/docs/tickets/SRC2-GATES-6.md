# SRC2-GATES-6
- **Summary**: gate-lane follow-on — deepen the thin suites or close
  the lane, per the SRC2-PORT.md state at write time.
- **Reported by**: ModelGates (generalist engineer, SRC2-GATES-5 readout)
- **Assignee**: ModelGates (generalist engineer, continued)
- **Priority**: Low

## Background

Wave 4 (round 70, `port/docs/readouts/SRC2-GATES-5.md`) closed the last
un-gated seam family: the ord45 pane family (NT025C fns 3-9, NU05A9
fns 10-18) now carries 18 recorder gates in `tests/pane_models.rs`.
Every src2 band with a `Sys`/host seam is gate-covered — actor,
command, core, forms, roll, roster, script_exec, textlist (incl. the
pane family), thing_vm, timeline, world. Workspace settled at 849
passed / 0 failed / 29 ignored, clippy 0, `--first-shot-check` PASS.
`world_models.rs` resolved via round 66's in-tree `tests/world.rs`.

## Scope

Pick ONE, in priority order, and say which in the readout:
- **Deepen the thin suites**: `tests/timeline_models.rs` (5 gates) and
  `tests/thing_vm_models.rs` (14) ride pilot evidence (no src2 C
  render) — add gates only for laws the pilot readouts actually pin
  (the timeline op table's untested ops, the thing_vm ACTN runner's
  untested frame-op arms). NO invented laws.
- **Close the lane**: if the orchestrator's waves section shows no
  remaining gate debt, write a closing readout stating the gate matrix
  (band → suite → gate count) and stop.

## Acceptance criteria
- [ ] Either N new law-cited gates green (with the workspace re-pinned:
      `cargo test --workspace --release` totals, clippy 0,
      `hwh-play demo.hhi --first-shot-check` PASS), or the closing
      readout with the complete gate matrix.
- [ ] PROGRESS round entry (next free round at write time — 70 is the
      latest landed) + SRC2-PORT.md coverage rows if gates landed.
- [ ] Readout at the exact path below; no commits.

## Inputs
- `port/docs/readouts/SRC2-GATES-5.md` (round 70: the pane family, the
  settled totals)
- `port/docs/readouts/SRC2-GATES-4.md` (round 63: the recorder idiom's
  sixth/seventh worked examples)
- `port/docs/SRC2-PORT.md` (the waves section + rounds 50-70 tables)
- `port/crates/hwh-logic/tests/pane_models.rs` (the newest recorder)

## Output contract
- Readout: `port/docs/readouts/SRC2-GATES-6.md`
- Next ticket: `port/docs/tickets/SRC2-GATES-7.md` (or a lane-close
  note in the readout if the matrix is complete)
- Ledger appends: `port/PROGRESS.md` (next free round),
  `port/docs/SRC2-PORT.md` coverage table (only if gates landed).
  No commits.
