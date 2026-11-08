# SRC2-W3-ENGINE
- **Summary**: Gate-lock the wave-3 engine bands the same way — a recording
  mock over `hwh_logic::core::Sys` (engine core, gid 0x10d0) and, the moment
  round 61's `hwh_logic::world` lands, one over its `WorldSys` (gids
  0x1120/0x10f0/0x1180) — with laws cited to `src2/app/…` in each test name.
- **Reported by**: ModelGates (generalist engineer, round 62)
- **Assignee**: ModelGates (generalist engineer, continued)
- **Priority**: Normal

## Background

Round 62 (readout `port/docs/readouts/SRC2-GATES-2.md`) landed
`hwh-logic/tests/roster_models.rs`: a `RosterSys` recorder emitted
mechanically from the trait + 22 gates over round 50's roster band (the
CastNew/CastDup/CastFieldSet/CastTextLoad/CastImport family, the CacheLoad
loader, the fn27/28/29 cell trio, ScriptIdGet/Put, CastDump). Wave 2 also
shipped `command.rs` (round 58, 18 gates in `tests/command.rs`),
`forms.rs` (round 59, `tests/forms.rs`) and `roll.rs` (round 60, 16 gates in
`tests/roll.rs`). The wave-3 bands still without recorder gates are the
ENGINE CORE (`core.rs`, gid 0x10d0 — its `Sys` trait is the widest seam in
the crate and its tests are value-only) and the WORLD/THING trio
(`hwh-logic::world`, the round-61/62 lane of ticket `SRC2-WORLD.md`).

The recorder idiom is settled — copy it, do not reinvent the generator:
`tests/src2_models.rs` (wave 1), `tests/command.rs` (round 58),
`tests/roll.rs` (round 60), `tests/roster_models.rs` (round 62, the newest:
FIFO-per-method + `out_*` knobs staging the C's far out-arg AFTER the record,
so the log shows the argument the C passed; one shared packed-LONG cell so a
gate asserts BOTH the `&mut Tally` view and the `add_tally` ladder).

## Scope

- `port/crates/hwh-logic/tests/core_models.rs`: a recording `core::Sys`
  mock + gates over the 0x10d0 laws round 50/51/54/57 ported — the object
  ladder order, the `Heap`/`Obj` slot arithmetic (the `Box<…>`-owned
  variants: a fresh `Obj::PoseNode(Box::new(…))`/`Obj::World(Box::new(…))`
  is what `heap.put` takes today), the ref-array (`ref_array_*`) index/len
  laws, the composite-realization calls, and the tally/counter arithmetic on
  the shared ss:[0x10] cell. Every gate asserts a VALUE, a CALL ORDER, or a
  COUNTER, and cites `src2/app/XY####.CPP` + the in-span offset in its name
  or law comment.
- If `hwh_logic::world` has landed by the time you start (ticket
  `port/docs/tickets/SRC2-WORLD.md`, gids 0x1120/0x10f0/0x1180): add
  `port/crates/hwh-logic/tests/world_models.rs` with the same idiom over its
  seam — the world object's field-map offsets (offsets as law), the walk/
  stage-prop sub-object composition, and the thing-VM handoff.
- The GUI script-pane seam: it is a CONCRETE `App` today
  (`hwh-editor-gui/src/app.rs`), so pin its laws through the existing
  `--nogui` round-trips + `hwh-editor::doc::write_facing_op` and say so in
  the readout. If a trait has appeared, gate it mechanically.
- Gates green: `cd port && cargo test --workspace --release`,
  `cargo clippy --workspace --all-targets --release` (0 warnings),
  `cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi
  --first-shot-check` (PASS). Report exact totals over the round-62 baseline.

## Acceptance criteria

- [ ] Every new gate asserts a value, a call ORDER, or a counter, and cites
      the src2 module + in-span offset.
- [ ] The engine-core gate set covers the heap-slot law, the ref-array
      index/len laws, and the shared-cell counter arithmetic.
- [ ] `world_models.rs` exists iff `hwh-logic::world` has landed; say which
      in the readout.
- [ ] Workspace totals reported exactly; clippy 0; `--first-shot-check` PASS.
- [ ] `port/docs/SRC2-PORT.md` gets the coverage table (gate → law → port
      symbol); `port/PROGRESS.md` gets the round entry (the next free number
      after the live lanes — 63 at write time).

## Inputs

- `port/docs/readouts/SRC2-GATES-2.md` (round 62: the recorder idiom, the
  packed-LONG/`out_*`-staging caveats, the encode-don't-fix len law)
- `port/crates/hwh-logic/tests/roster_models.rs` (the newest recorder — copy
  its `MockRoster` shape), `port/crates/hwh-logic/tests/src2_models.rs`,
  `port/crates/hwh-logic/tests/command.rs`
- `port/crates/hwh-logic/src/core.rs` (the `Sys` trait + `Heap`/`Obj`),
  `port/crates/hwh-logic/tests/core.rs` (the existing value-only coverage)
- `port/docs/SRC2-PORT.md` (rounds 50/51/54/57/58/60/62 coverage tables)

## Facts from this lane (round 62 handoff — use these, don't re-derive)

1. **A FIFO IS the resource file.** One scripted `VecDeque` per method
   (`ret_*`) falling back to the type default; the `out_*` knobs stage the
   C's far out-arg. The mock pushes its record BEFORE staging, so the log
   shows the argument the C passed (`rec_read(…, )` on a fresh buffer), not
   the value written back — write the expectation from the first run's
   actual, then check the actual against the port's doc-comment law.
2. **The counter is ONE cell, two views.** `&mut Tally` (the port's own
   `TextListInit` prices) and the `add_tally` extern ladder both write the
   packed LONG (low word = instance count, +0x02 = the refund word). A gate
   that runs a ctor nested inside a ctor must expect BOTH prices — e.g. the
   dup arm's `+1 (fn13) +1 (ctor) − 0x15`.
3. **Encode, don't fix.** `cap` carries `len + 1`, so a one-byte append into
   a full list writes the NUL at `buf[len]` and the byte rides the reserve
   slack; `Grow34`'s `len = Len1(h)` (0x01467) then re-derives the count from
   the NUL-terminated buffer, so the ctor's phantom space byte is priced out.
   The gate is the LENGTH/CONTENT law, the byte slack is not.
4. **Give every nested call its own env.** A second `cast_new`/ctor on the
   same mock needs its own `far_alloc`/`fmt_bytes` FIFO entries, or it takes
   the null-allocation arm and the assertion measures the wrong thing. This
   was the single most common stale expectation in the round-62 set.
5. **`cast_cell_get`-style strides**: `base + (idx as u32) << 4` needs the
   parens — `+` binds tighter than `<<` in Rust, so the un-parenthesised seed
   gives `(base + idx) << 4`. Pin the stride law with the parens in the test.
6. The live lanes churn `actor.rs`/`core.rs`/`roster.rs` under you (the
   `Obj` variants are `Box<…>`-owned, `heap.posenode_mut` returns
   `Option<&mut PoseNode>`). Expect a red compile at the start; run your
   target against the current signatures, and re-run ONCE at the end.

## Output contract

- Readout: `port/docs/readouts/SRC2-W3-ENGINE.md`
- Next ticket: `port/docs/tickets/SRC2-GATES-4.md` (the remaining wave-3/4
  seams: the script-exec + textlist externs the panes drive, and the
  `thing_vm`/`timeline` bands)
- Ledger appends: `port/PROGRESS.md` (next free round), `port/docs/SRC2-PORT.md`
  coverage table. No commits.
