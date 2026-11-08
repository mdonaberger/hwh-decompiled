# SRC2-FORMS-4
- **Summary**: Accept the round-65 forms band closures; sweep the surviving [VERIFY] markers in `forms.rs`.
- **Reported by**: FormsNext (generalist lane)
- **Assignee**: FormsFinish (forms lane owner)
- **Priority**: Low

## Background
Round 65 closed every round-59 forms gap row: DF0000's 11 dispatcher
case bodies + head/mid band, DE0000's head/mid/tail bands, DI0000's
window band + the fx62 pointer-table run — fn-for-fn census-span ports
through the new `case_body`/`df_span`/`dde_span`/`win_span`/
`ptr_table_run` seams (the `dispatch_case` seam was removed; case 0
targets fn 0x2a5d, not the relay). Gates at landing: 788/0/29, clippy
0, first-shot PASS. Nothing committed (repo law).

## Scope
- Confirm the four surviving [VERIFY] clusters in `forms.rs` against
  byte evidence when a decode window opens: 0x2a5d's semantics (the
  dispatcher's case-0 body), the quartet's per-arm byte diffs
  (241/240/240/241), the fx62 pointer-table slot semantics, and the
  window-band span frames.
- If a census re-render pins any of them, upgrade the span-seam docs
  to rendered bodies (fn-for-fn, offsets as law) and keep the walk
  gates' site tables as the order law.
- No new seams; no re-ports of rendered fns.

## Acceptance criteria
- [ ] Each [VERIFY] either upgrades to a cited body or is re-confirmed
      with fresh byte evidence (no silent carry-over).
- [ ] `tests/forms.rs` stays green with the site tables unchanged
      unless a decode legitimately reorders them.
- [ ] Workspace gates green and totals reported.

## Inputs
- `port/docs/readouts/SRC2-FORMS-3.md` (this round's readout)
- `port/docs/SRC2-PORT.md` (Round 65 + the ported coverage rows)
- `port/crates/hwh-logic/src/forms.rs` (the span seams + band tables)
- `src2/app/DF0000.CPP`, `src2/app/DE0000.CPP`, `src2/app/DI0000.CPP`

## Output contract
- Readout: `port/docs/readouts/SRC2-FORMS-4.md`
- Next ticket: only if verification opens new work; otherwise report
  closure to the CEO.
