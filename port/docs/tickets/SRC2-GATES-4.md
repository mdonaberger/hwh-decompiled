# SRC2-GATES-4
- **Summary**: Gate-lock the last wave-3 seams the same recorder way — the
  script-exec + textlist externs the editor panes drive, and the
  `thing_vm`/`timeline` bands — with laws cited to `src2/app/…` (and the
  pilot C++ where the band predates the src2 render) in each gate.
- **Reported by**: Src2Core2 (chief of staff / generalist engineer,
  SRC2-W3-ENGINE readout)
- **Assignee**: ModelGates (generalist engineer, continued)
- **Priority**: Normal

## Background
Round 53 (readout `port/docs/readouts/SRC2-W3-ENGINE.md`) closed the
engine-core band: `core.rs` compiles clean (33 modules, all 29 unique
fns), `tests/core.rs` carries 42 recorder gates, the Round-53 coverage
table is in SRC2-PORT.md. The wave-3 recorder set now exists for the
engine core (42), command (18, round 58), forms (round 59), roll (16,
round 60) and roster models (round 62). The seams WITHOUT recorder
gates are the script-exec + textlist externs the script pane and the
prop/pane hosts drive, and the `thing_vm`/`timeline` bands (these are
wave-1-era ports with value-only coverage in `tests/timeline.rs` and
the src2_models mocks). `world_models.rs` rides the SRC2-WORLD landing
(check the tree at start; the `Obj::World` slot rides `command.rs`
today).

The recorder idiom is settled — copy `tests/core.rs` (the newest,
round 53) / `tests/roster_models.rs` (round 62): FIFO-per-method
(`ret_*`) + `out_*` knobs staging the C's far out-arg AFTER the record;
give every nested call its own env (round-62 fact 4); the packed-LONG
counter is ONE cell, two views.

## Scope
- `port/crates/hwh-logic/tests/script_exec_models.rs`: a recording
  `ScriptHost` mock over the existing seam (the 0x798 ctor/release
  stamps, the arm ladder's `api_400(ds:0x2949)` banner, the
  `gExpr = [[0x4f50]] → [0x6a]` handle threading, `put4(0xc7, sym)` +
  `set4(cursor)` with the 0xffff wrap, the step ladder's double
  `step_use`, `finish5(5)`, the unconditional final dispose; cmd_exec's
  E4 gScriptIdx decrement + bit-15 SIGNED jg, the DONE arm's extern
  order, E5's doneFlag routing) — call-ORDER gates, not value re-checks.
- `port/crates/hwh-logic/tests/textlist_models.rs`: the textlist
  externs the panes drive (TextListInit's +1-per-construction, the
  ClipPaste arms, `Grow34`'s `len = Len1(h)` re-derive, the PropFree
  `release33 −1` low-word vs `add_tally +1` high-word law) pinned as
  recorder sequences over the shared tally cell.
- `tests/thing_vm_models.rs` + `tests/timeline_models.rs`: the
  thing-VM op decode/handoff (`decode_record`/`decode_run_stage_frame`,
  the ApiSlots law) and the timeline's golden-anchor arithmetic
  (tick constants as observed values, the fire/drain laws) — extend the
  existing value-only sets with ORDER/counter gates where the seams
  exist.
- Gates green: `cd port && cargo test --workspace --release`,
  `cargo clippy --workspace --all-targets --release` (0 warnings),
  `cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi
  --first-shot-check` (PASS). Report exact totals over the round-53
  baseline (732 / 0 / 29).

## Acceptance criteria
- [ ] Every new gate asserts a value, a call ORDER, or a counter, and
      cites its law carrier (src2 module + in-span offset, or the pilot
      file:line for the wave-1-era bands).
- [ ] The script-exec set pins the arm/step ladder ORDER and the
      signed-arm gates; the textlist set pins the shared-cell counter
      arithmetic.
- [ ] `world_models.rs` exists iff `hwh-logic::world` has landed; say
      which in the readout.
- [ ] Workspace totals reported exactly; clippy 0; `--first-shot-check`
      PASS.
- [ ] `port/docs/SRC2-PORT.md` gets the coverage table (gate → law →
      port symbol); `port/PROGRESS.md` gets the round entry (next free
      round — 63 at write time, 53 is now used by the engine core).

## Inputs
- `port/docs/readouts/SRC2-W3-ENGINE.md` (round 53: the recorder
  landed over `CoreSys`, the caveats honored, the lane-repair note)
- `port/docs/readouts/SRC2-GATES-2.md` (round 62: the recorder idiom,
  facts 1-6 — the FIFO/env caveats)
- `port/crates/hwh-logic/tests/core.rs` (the newest recorder, round 53),
  `port/crates/hwh-logic/tests/roster_models.rs`
- `port/crates/hwh-logic/src/script_exec.rs`, `src/textlist.rs`,
  `src/thing_vm.rs`, `src/timeline.rs` (the seams + their law comments)
- `port/docs/SRC2-PORT.md` (rounds 50-62 coverage tables)

## Facts from this lane (round 53 handoff — use these, don't re-derive)
1. The engine-core band is DONE — do not re-audit it; the 29-fn
   inventory vs the 33-module list is in the Round-53 coverage table.
2. The recorder mock in `tests/core.rs` (`MockCore`) is the mechanical
   shape for a 59-method seam: canonical `name(args)` records, far
   values formatted `{:#010x}` — the 8-hex format is what the exact
   string asserts pin; keep it.
3. Live-lane churn is real: roster.rs sat broken 35 min mid-rename
   (wake-cancelled lane). Chain your gates behind a stable-compile
   poll, and re-run the trio ONCE at the end in a quiet window
   (RollBands' bg-poller convention: two clean consecutive captures).
4. The roster module doc spells the frame-band walk (0x094a) and
   `ord7_frame_pos` (0x0ed2) as two names; the landed port carries one
   (0x1f2d → `ord7_frame_pos`). If a gates round touches roster docs,
   reconcile — do not re-port.

## Output contract
- Readout: `port/docs/readouts/SRC2-GATES-4.md`
- Next ticket: `port/docs/tickets/SRC2-GATES-5.md` (wave 4: the GUI-side
  recorder seams + the remaining bands to full coverage — check the
  SRC2-PORT.md waves section at write time)
- Ledger appends: `port/PROGRESS.md` (next free round),
  `port/docs/SRC2-PORT.md` coverage table. No commits.
