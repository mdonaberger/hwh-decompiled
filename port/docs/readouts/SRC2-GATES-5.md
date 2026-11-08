# Readout — SRC2-GATES-5 (round 70, gates lane)

## Summary

Landed the wave-4 gates: **18 new recorder gates** in
`tests/pane_models.rs` over the GUI-side pane seams — the ord45
text-list pane family the editor drives (NT025C fns 3-9: ReleaseAll /
ShowHide / PairSet / PairClear / PairApply / Gate45 / Sync45; NU05A9
fns 10-18: DispId's triple-query + cs-jump table / Relink's
five-refetch law / Reload / the six ord12 forwarders), all green over
the full-`PaneHost` recorder. The `world_models.rs` conditional
resolves to "already gated": `hwh_logic::world` landed in round 66 WITH
its own 39-gate recording-`WorldSys` suite (`tests/world.rs`), so no
separate suite is needed and — after this round — no src2 band carries
value-only tests anymore.

## Evidence

```
$ cargo test -p hwh-logic --release --test pane_models
18 passed / 0 failed / 0 ignored

$ cargo test --workspace --release        # run once, settled workspace
849 passed / 0 failed / 29 ignored        # (round-66 baseline 831 + 18)

$ cargo clippy --workspace --all-targets --release
0 warnings

$ cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi --first-shot-check
P1 DISPATCH SELF-CHECK PASS
```

Law highlights (full gate → law table in SRC2-PORT.md round 70):
- **ReleaseAll45** (NT025C 0x025c fn3): Get+Release per item over the
  movsx SIGN-extended bound — count −1 walks nothing yet still zeroes
  +0x48/+0x4c (unconditional tail).
- **ShowHide45** (fn4): the flag byte gates the release arm; the pinned
  double +0x91 write (0x02f1/0x030c); Ord44Relink LAST.
- **PairApply45** (fn7): the off:seg split law (+2 = bits 16..31 of
  slot->[0]) observed through Ord44Bind's recorded args; slot->[0] == 0
  routes Gate45((LONG)(int)si) with the 0x12 sentinel −2 observed; both
  slot bytes cleared LAST; a quiet slot records nothing.
- **Gate45** (fn8): the SIGNED jge early return (a non-negative gate
  never moves, even for 0x12), the −2 sentinel, the downward-only
  signed min.
- **DispId45** (NU05A9 fn10): di == 3 → exactly three queries with ids
  3/0xf/0x10; bx = di − 2 WORD wrap, ja > 0x11 → Assert29(0x2c3a) with
  no case body (di = 1 wraps to 0xffff); the five rendered heads route
  with the Ord24Get INSIDE each case; an in-range unrendered bx (0x11
  via di = 0x13) queries but records nothing (the 13 DATA-table words).
- **Relink45** (fn11): the FIVE slots 0x1536/0x15c4/0x1646/0x16c8/
  0x174a in order per item; the conditional Reload45.
- **Forwarders** (fns 13-18): the exact slot offsets incl. the 4-word
  Ord12Put slot 0x0b27 and the 0x0b5b/0x0b78 ord27 twins.

## Files changed

- `port/crates/hwh-logic/tests/pane_models.rs` (new, 18 gates)
- `port/PROGRESS.md` (round-70 entry)
- `port/docs/SRC2-PORT.md` (round-70 coverage table)
- `port/docs/tickets/SRC2-GATES-6.md` (next ticket)
- `port/docs/readouts/SRC2-GATES-5.md` (this file)

## Issues / risks

- Ticket prose was stale on two points, resolved per its own rules: the
  "next free round" at write time is 70 (the assignment's number; 65
  FormsFinish and 66 WORLD landed after the ticket was written), and
  the `world_models.rs` conditional resolves via round 66's in-tree
  `tests/world.rs` (39 gates) — no new suite created.
- Round 63's clip_paste gates remain the only coverage for `clip_paste`;
  the pane family had NO gates at lane start — that was the wave-4 gap,
  now closed.

## Handoff to ModelGates → `SRC2-GATES-6`

Every src2 band with a `Sys`/host seam now has recorder-gate coverage
(actor, command, core, forms, roll, roster, script_exec, textlist incl.
the pane family, thing_vm, timeline, world). The remaining gate-lane
work is breadth, not seams: deepen the thin suites (`timeline_models`
5 gates, `thing_vm_models` 14) if the orchestrator wants more pins, or
close the lane — the next ticket names the follow-on.

## Suggested decision

**Accept.** 18 law-cited ORDER/value gates; workspace settled at
849/0/29 with clippy 0 and the P1 check PASS.
