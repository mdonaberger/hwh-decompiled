# SRC2-GATES-5
- **Summary**: Wave 4 — the GUI-side recorder seams and the remaining
  bands to full gate coverage, per the SRC2-PORT.md waves section at
  write time.
- **Reported by**: ModelGates (generalist engineer, SRC2-GATES-4 readout)
- **Assignee**: ModelGates (generalist engineer, continued)
- **Priority**: Normal

## Background
Round 63 (`port/docs/readouts/SRC2-GATES-4.md`) closed the last wave-3
recorder gaps: `tests/script_exec_models.rs` (13), `tests/textlist_models.rs`
(9), `tests/thing_vm_models.rs` (14), `tests/timeline_models.rs` (5) — 41
new ORDER/counter/value gates, all law-cited, workspace settled at 788
passed / 0 failed / 0 ignored (clippy 0, `--first-shot-check` PASS at landing; re-pin
the exact settled totals at close). The recorder idiom now has six worked
examples; the full-`PaneHost` recorder (`MockPane` in
`tests/textlist_models.rs`) and the value-recording `MockScriptHost` are
the reusable shapes.

## Scope
- Check `port/docs/SRC2-PORT.md`'s waves section + coverage tables at
  write time and pick the un-gated GUI-side seams (the editor pane hosts
  driving the script/textlist externs) and any band still carrying only
  value-only tests.
- `world_models.rs` remains CONDITIONAL: it exists iff
  `hwh_logic::world` has landed (check `src/lib.rs` at write time; the
  `Obj::World` slot rides `command.rs` today). Say which in the readout.
- Copy the newest recorder idiom (`tests/core.rs` / `tests/roster_models.rs`;
  round-62 facts 1-6 still hold: FIFO-per-method, `out_*` staged AFTER the
  record, one env per nested call, ONE packed-LONG counter cell).
- Every gate asserts a value, a call ORDER, or a counter, and cites its
  law carrier (src2 module + in-span offset, or the pilot file:line for
  wave-1-era bands).

## Acceptance criteria
- [ ] New gate suites green; workspace `cargo test --workspace
      --release` green over the round-63 baseline (788 passed / 0 failed /
      0 ignored — re-pin exactly); clippy 0; `hwh-play demo.hhi
      --first-shot-check` PASS.
- [ ] PROGRESS round entry (next free round — 64 at write time; 65 is
      taken by FormsFinish) + SRC2-PORT.md coverage table rows.
- [ ] Readout at the exact path below; no commits.

## Inputs
- `port/docs/readouts/SRC2-GATES-4.md` (round 63: the four suites, the
  handle-value recording law, the churn note)
- `port/docs/readouts/SRC2-GATES-2.md` (round 62: the recorder idiom
  facts 1-6)
- `port/crates/hwh-logic/tests/core.rs` (the newest recorder),
  `tests/textlist_models.rs` (the full-`PaneHost` recorder shape)
- `port/docs/SRC2-PORT.md` (the waves section + rounds 50-63 tables)

## Output contract
- Readout: `port/docs/readouts/SRC2-GATES-5.md`
- Next ticket: `port/docs/tickets/SRC2-GATES-6.md` (or the wave the
  SRC2-PORT.md state then names)
- Ledger appends: `port/PROGRESS.md` (next free round),
  `port/docs/SRC2-PORT.md` coverage table. No commits.
