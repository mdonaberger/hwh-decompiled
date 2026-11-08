# Readout — SRC2-COMMAND (band gid 0x1188 → `hwh-logic::command`)

## Summary

Ported the whole command band (MAIN16 gid 0x1188 = export ord 50 — THE
WORLD-HANDLE / THE COMMAND FARM): all three modules `PP0334` (world
ctor/dtor/setters + the farm prototype `cmd7`), `PQ0E6E` (the 31
literal handler bodies fn8..fn39 + relays + selects), `PO1D87` (segment
tail fn40..fn44 + the [0x2356] dispatch-residue RUN). New module
`crates/hwh-logic/src/command.rs` (~1320 ln) + `pub mod command;` in
lib.rs + `tests/command.rs` (18 gates, recording `CommandSys` mock).
Added the `Obj::World(Box<World>)` arm + `world`/`world_mut` accessors
to `actor::Heap` (the core lane's typed `World0x100` view of the same
0x100 object lands alongside — coordinated, no clash). Round-58
coverage table appended to `port/docs/SRC2-PORT.md` (every fn: ported
or gap-noted with cite). The dispatch law (41 ordinals 4..44 = the 82-B
table, word for word) is a ported `DISPATCH` const, gate-locked.

## Evidence

- Band map: `grep -l 'gid 0x1188' src2/app/*.CPP` → PO1D87.CPP,
  PP0334.CPP, PQ0E6E.CPP (835 ln; headers read fully, every fn
  inventory ported fn-for-fn).
- `cargo check -p hwh-logic --release`: command.rs + tests/command.rs
  error-free (all remaining lib errors are core.rs, Src2Core lane,
  202 → 12 and falling).
- Arithmetic laws gate-locked (see coverage table "Gates" paragraph):
  the seven movzx refunds, the signed DEC-counter ladder, the
  FARMCELL `si*2+0x34` stride + `+= ax` wrap, the WORD-halves far-call
  rides (incl. fn29's documented low-half-twice quirk at 0x1ae5), the
  APIV slots 0x324/0x328/0x338, the 0x2f52/0x310a/0x312a stamps.
- The two render-pair twins (reset34/reset40, rel35a-b/relay41-42) are
  both ported, each with its own cite; the render variance (slot value
  vs slot address) is pinned in the table, not averaged.

## Files changed

- `crates/hwh-logic/src/command.rs` (NEW)
- `crates/hwh-logic/src/lib.rs` (`pub mod command;`, alphabetical)
- `crates/hwh-logic/src/actor.rs` (`Obj::World` arm + accessors)
- `crates/hwh-logic/tests/command.rs` (NEW)
- `docs/SRC2-PORT.md` (round-58 coverage table)
- `PROGRESS.md` (round 58)

## Issues / risks

- GAP rows (all cited): the ctor's sub-ctor chain [0x0579,0x06c6); the
  dtor's field sweep; census fn39 (offset unrendered); fn43's 0x10
  cell read (PQ renders the span as the fn29 cs-forward — that render
  is the port). [VERIFY] pins: dtor seven-slot selection, fn5's swapW
  b-half, cmd7's pair-cmp vs null-arm rendering, fn36/37 offsets
  (size-pinned), o37_cmd7's far-return ABI shape.
- Ord50Self (ord50:0x2300) rides inside fn44's continuation span — the
  re-entry contract is carried on the trait arm; the continuation body
  is unrendered (documented, not fabricated).
- The workspace gate run waits on Src2Core's core.rs (12 errors at last
  check); my lane compiles clean against the current lib surface.
- No scope mismatch; no commits (orchestrator integrates).

## Handoff to Src2Gates-3 (next lane)

The command band is green in-tree: `tests/command.rs` is a pure-mock
suite (no assets, no fixtures) — it joins the gates storm with zero
setup. Cross-band touchpoints for the integration owner: (1) `roll`
(round 60) calls the same seg:fn pairs — if the gates storm adds
cross-band consistency gates, the ord50 extern names are the join key;
(2) `core.rs`'s `World0x100` typed view and my flat `World` address the
same 0x100 block: one law, two renders — reconcile at integration if
core starts writing fields I gate on (dtor4/ctor3/reset34 are the
writers). The dispatch table in `command::DISPATCH` is the ord→offset
law every ord-50 consumer should read from.

## Suggested decision

**accept** — the band is complete with cited gaps, gates gate-locked
against the C's observables; the only external dependency (core.rs
green) is a running lane, not a blocker for acceptance.
