# Readout — SRC2-W3-ENGINE

## Summary
Finished the half-landed engine-core band (src2 gid 0x10d0, 33 modules):
core.rs's 11 compile errors fixed fn-for-fn against the C (every fix
cites its module law; the existing law comments intact), the coverage
audit run against the band inventory (all 29 unique functions present —
no missing fns to add), and the band's recorder-gate set landed:
`tests/core.rs`, 42 gates on a recording `CoreSys` mock (the
src2_models/roster_models idiom — FIFO-per-method + canonical
`name(args)` records). PROGRESS round 53 (the crashed lane's skipped
entry, title per the ticket) + the Round-53 coverage table in
SRC2-PORT.md. Also landed the stalled roster lane's half-applied rename
to unblock the workspace compile (see Issues).

## Evidence
- `cargo check -p hwh-logic` — clean (11 → 0 errors). Fixes:
  `MenuEntryNode::w8/w1e` pass `self.base/mid .as_slice()` to `rdw`
  (`&Raw<N>` does not chain-coerce to `&[u8]` — verified with a minimal
  repro); the seven heap `put`s box the five `Obj` band variants
  (`Obj::MenuNode(Box<MenuEntryNode>)` etc., actor.rs 270-279); the
  MCD1968 drain's `ref_array_remove_at` takes the typed slot through the
  `Option` (the loop's count test pins the node live; the None arm is
  the C's dead-0:0 read, FarPtr(0)).
- Coverage audit: `grep -l 'gid 0x10d0' src2/app/*.CPP` → 33 files;
  per-module definition extraction (script) → 29 unique C functions;
  every name maps to a `core::` symbol (the Z-triples are the
  byte-identical ×3 renders GA0048/GA04C4/GD0E90; MEI1380 = the census
  monolith of the MEI1380A/B split; ColorIndex/CommitDispatch/MenuOpen
  ride their includer TUs — `push cs; call near`). The four method
  tables ride as the stamp-view constants (`MENU_METHODS` 0x0dd4,
  `POSE_CLASS_METHODS` 7, `ZUNIT_METHODS` 6, `POSE_METHODS` 0x1e2f).
- `cargo test -p hwh-logic --test core` → **42 passed / 0 failed**.
  Gates pin: the `ss:[0x10]` ladder on every ctor/dtor arm (+1 all
  paths, −1-first, the alloc-fall-through bumps, the −4 new-arms, the
  Dup NET −13, the Drain's movzx ADD, the DEAD [bp-0x16] +4 across all
  twelve Z renders); the stamp pairs (method-first, kill-stamps); list
  orders (GA025C flag ladder 1,4,2,8; the Append-All count-re-read walk;
  the Drain pop-and-decrement; SetLabels in-order); chained-expression
  forwardings (Z1 query-dx:ax → Init10; Z2 `this` → src; Z3 key-ctor +
  &obj [bp-0x12] commoning; Build w48-first + newest-first unwind;
  Format double-les + ErrBox arms); the latch/commit machine (MenuMode
  two independent ifs; PopupCommit seven steps + labels[2]/[3] gate;
  MenuOpen DWORD bounds; FindSelect near-call; CommitDispatch
  query-dec-cb; CommitForward second-arg-only); the signed-div MenuId
  formula (3706 + the 0x8032 wrap arm = 786); the five-variant heap
  put/get shapes.
- Workspace (final canonical single run, all lanes settled, after the
  clippy sweep — 16 `Box::new(X::default())` → `Box::default()` in
  core.rs/tests/core.rs, `far_ptr`'s redundant `as u32`, `bp_slot`'s
  dead `0u32 << 16`, the SetLabels loop's redundant `as i16`):
  `cargo test --workspace --release` **744 passed / 0 failed /
  29 ignored**; `cargo clippy --workspace --all-targets --release`
  **0 warnings**; `cargo run -p hwh-logic --release --bin hwh-play
  --quiet -- demo.hhi --first-shot-check` → **P1 DISPATCH SELF-CHECK
  PASS**. (The FormBands lane's 08:22 stable capture reported the same
  trio at 732; peers landed 12 more gates since — the 744 run is the
  final window.)

## Files changed
- `port/crates/hwh-logic/src/core.rs` (11 compile fixes, law comments kept)
- `port/crates/hwh-logic/tests/core.rs` (NEW, 42 recorder gates)
- `port/crates/hwh-logic/src/roster.rs` (lane repair: `refresh_tail`
  single header + `sys` seam param + the (dx:ax) `p` return;
  `ord7_slot_free` 0x1f2d → the landed `ord7_frame_pos`)
- `port/PROGRESS.md` (round 53 inserted between 52 and 54)
- `port/docs/SRC2-PORT.md` (Round-53 coverage table appended)

## Issues / risks
- The stalled roster lane (Src2AnimBand2, wake cancelled) left roster.rs
  mid-rename with an unclosed delimiter for ~35 min; I landed the
  minimal repair (duplicated header, seam param, the 0x1f2d call name).
  The frame-band walk (0x094a) and `ord7_frame_pos` (0x0ed2) are ONE
  seg-1030 entry under two spellings in the band docs — the AnimBand
  lane should reconcile the module doc (line 81 vs 98) when it resumes.
- Round numbering: the ticket's acceptance says "next free round — 63 at
  write time"; the CEO's direct assignment said **round 53** (the
  crashed lane's skipped slot). I landed round 53 per the assignment;
  63 remains free for the ModelGates continuation.
- The ticket names the seam `core::Sys`; the landed trait is
  `CoreSys` — the recorder implements it (no rename needed).
- `tests/world_models.rs` NOT written: `hwh_logic::world` has not landed
  (the src/ tree carries no world.rs; the 0x100 `World` object rides
  `command.rs`'s `Obj::World` variant). Add it when SRC2-WORLD lands.
- GUI script-pane seam: still the concrete `App` (app.rs, no trait) —
  its laws ride the existing `--nogui` round-trips +
  `hwh-editor::doc::write_facing_op` (round 51/62 coverage, unchanged).
- Live-lane churn (CmdBand/FormBands/RollBands) is the only gate risk;
  my band's files are not in their lane lists.

## Handoff to ModelGates (GATES-4)
The engine core is gate-locked (42 recorder gates, `tests/core.rs`); the
recorder idiom copied cleanly (round-62 caveats honored: FIFO-per-method,
records pushed BEFORE out-arg staging, per-nested-call env). Open
threads for the next round: the script-exec + textlist externs the panes
drive, and the `thing_vm`/`timeline` bands (ticket SRC2-GATES-4.md).
`world_models.rs` rides the SRC2-WORLD landing. The roster lane's
doc-spelling reconcile (Issues) is for AnimBand, not gates.

## Suggested decision
ACCEPT — band complete, gates green, ledgers appended; course-correct
only if the CEO wants the PROGRESS entry renumbered to 63.
