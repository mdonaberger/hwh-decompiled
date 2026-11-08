# Readout — SRC2-GATES-4 (round 63, gates lane)

## Summary

Landed the wave-3 recorder gates for the last unmocked seams: the
script-exec band (0x1130) and the textlist/prop/pane externs
(0x1108/0x1160), plus ORDER/counter gates over the wave-1-era
`thing_vm`/`timeline` bands — **41 new gates** in four new suites, all
green. `world_models.rs` does NOT exist: `hwh_logic::world` has not
landed (the `Obj::World` slot still rides `command.rs`), per the
ticket's "iff" criterion.

## Evidence

New suites (each gate asserts a value, a call ORDER, or a counter, with
its law carrier cited — src2 module + in-span offset, or the pilot
readout/raw-C cite for the wave-1-era bands):

```
$ cargo test -p hwh-logic --release --test script_exec_models --test textlist_models \
    --test thing_vm_models --test timeline_models
script_exec_models: 13 passed / 0 failed
textlist_models:     9 passed / 0 failed
thing_vm_models:    14 passed / 0 failed
timeline_models:     5 passed / 0 failed

$ cargo test --workspace --release --no-fail-fast     # THREE consecutive clean captures
788 passed / 0 failed / 0 ignored (92 suites)

$ cargo clippy --workspace --all-targets --release    # 0 warnings in this lane's files

$ cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi --first-shot-check
P1 DISPATCH SELF-CHECK PASS
```

The pinned laws (full gate → law → symbol table in SRC2-PORT.md round 63):
- **script-exec**: stop's `api_400(h12, h14, 3, ds:0x2944)` + post-clear;
  ctor Help6→stamps(0x798/0xf/0xd)→tally+1; release −1 BEFORE the null
  check; cmd_exec's two silent tail arms, the e==3 DONE arm's extern
  order (2d4 → stop → 0x294e banner → 2bc(1,1,0,ffff,ffff,cursor) →
  sel5 → **SIGNED jg** → sel3), the e==4 gScriptIdx decrement feeding
  the optimizer, the e==5 doneFlag routing; ScriptArm's ladder with the
  gExpr `[[0x4f50]]->[0x6a]` threading, `put4(0xc7, sym)`, the set4
  0xffff WORD wrap, and the unchecked-null gExpr fault; ScriptOptimize's
  DOUBLE `step_use` per item, `finish5(5)`, the UNCONDITIONAL final
  dispose, and the bit-15 jl body skip.
- **textlist**: TextListInit +1 per construction (both arms);
  TextAlloc2/TextOf +1 with the ord33 dup BEFORE the tick; Grow34's
  `len = Len1(h)` re-derive (cap = n+1 but "Susan" stays len 5);
  PropFree's −1-first + `(LONG)(WORD)PushFree55` zero-extended add on
  the ONE packed cell (net 0 with ret 1, +1 with ret 2); PropLoad's
  success-path −1 quirk in its stitch order; ClipPaste45's arms —
  A (0x3a19 → the ARM C single-tail insert, +1/−4/+1 = −2 net),
  B (CF_TEXT, CR kept / LF skipped, "ab\rcd"), and the null-si
  epilogue with the tally untouched.
- **thing_vm** (pilot evidence, no src2 C render): all 11 ops decoded in
  jump-table order with the full appender field split, op 9 = the error
  arm, off-table → Invalid; `DEFAULT_SPEED_TICKS = 6`; the ACTN runner's
  5-way frame-op table order.
- **timeline** (pilot evidence): the ten golden constants as observed
  values; the op-1 fire law's word counter + span clamp + wrap
  polarity; the cursor pump's never-rewind law.


## Files changed

- `port/crates/hwh-logic/tests/script_exec_models.rs` (new, 13 gates)
- `port/crates/hwh-logic/tests/textlist_models.rs` (new, 9 gates)
- `port/crates/hwh-logic/tests/thing_vm_models.rs` (new, 14 gates)
- `port/crates/hwh-logic/tests/timeline_models.rs` (new, 5 gates)
- `port/PROGRESS.md` (round-63 entry)
- `port/docs/SRC2-PORT.md` (round-63 coverage table)
- `port/docs/tickets/SRC2-GATES-5.md` (next ticket)
- `port/docs/readouts/SRC2-GATES-4.md` (this file)

## Issues / risks

- **Live-lane churn**: at lane start `forms.rs` was red (the DF0000 case
  bodies mid-landing); per ticket fact 3 the gates were chained behind a
  stable compile and the trio run in the settled window. One residual
  `unused variable: s` clippy warning in `forms.rs` belongs to the
  forms lane, not this lane.
- Two test-only fixed during bring-up: recorder handles record handle
  VALUES (not stack pointers — they cross frames), and `TICKS_PER_SECOND`
  is 30 (hwh_host law), not 60.
- `world_models.rs` deferred until the SRC2-WORLD landing — the next
  ticket keeps the conditional.
- thing_vm has NO host seam (pure decode), so its "ORDER" gates are the
  jump-table slot laws themselves; the ticket's "where the seams exist"
  caveat is honored.

## Handoff to ModelGates → `SRC2-GATES-5`

The recorder idiom now has six worked examples; the GUI-side seams and
the remaining bands are the wave-4 scope — check SRC2-PORT.md's waves
section at write time. The script-exec/textlist mocks in this lane are
reusable shapes (`MockScriptHost` records handle values; `MockPane` is
the full-`PaneHost` recorder). Expect live-lane churn; chain behind a
stable compile.

## Suggested decision

**Accept.** 41 new ORDER/counter/value gates over the four suites, all
law-cited; the workspace totals, clippy and P1 evidence are in
PROGRESS round 63.
