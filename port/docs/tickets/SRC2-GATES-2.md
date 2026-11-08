# SRC2-GATES-2
- **Summary**: Gate-lock the wave-2 ports the same way — a recording `RosterSys`
  mock over `hwh-logic::roster` and a host mock over the GUI script pane's
  seam — with laws cited to `src2/app/…` in each test name/comment.
- **Reported by**: ModelGates (test-gates lane)
- **Assignee**: ModelGates (generalist engineer, continued)
- **Priority**: Normal

## Background

Round 52 (readout `port/docs/readouts/SRC2-GATES.md`) landed the wave-1 gates:
`hwh-logic/tests/src2_models.rs` (24 gates over `actor::Sys`,
`script_exec::ScriptHost`, `textlist::{PaneHost, PropHost, Ord33Host, TextApi}`)
and `hwh-host/tests/chrome_models.rs` (6 gates over `chrome::ChromeHost`).
Workspace is 603 passed / 0 failed / 29 ignored, clippy 0 warnings on all
targets, `hwh-play demo.hhi --first-shot-check` PASS. The same recorder idiom
now applies to the two wave-2 lanes that shipped without gates:
`hwh-logic::roster` (round 50, 1520 ln, `RosterSys` + the shared `Tally`) and
the GUI script pane (round 51, `hwh-editor-gui` + `hwh-editor::doc`'s
`write_facing_op`).

## Scope

- `port/crates/hwh-logic/tests/roster_models.rs`: a recording `RosterSys`
  (mechanical from the trait signatures) + gates over the laws round 50
  ported — CastNew/CastFree/CastDup/CastFieldSet (0x10c8 EC1354), CastTextLoad
  (0x1814, the RecFmt pushes LINE before NAME), CastImport (0x1ca2, the two
  DGROUP templates + the normalize-then-refetch law), CacheLoad (0x0b10, the
  0xfa tag-run loop, the Rec34 17-word build in the C's scrambled store order,
  the flags==0 vs else ctor split), the cast LIST family (0x10f8 HH025C: the
  five wells, the 16-byte cell stride `*(es:bx+8) + idx<<4`), CastDump
  (0x0978, the animation-selection screen's row flushes).
- Assert on the shared `Tally` arithmetic as a packed LONG (low = count,
  +0x02 word = the refund word) — see `prop_free` in `src2_models.rs` for the
  idiom, and note `roster::cast_new`'s "+1 on ALL paths" law.
- A GUI-side gate over the pane seam if it is a trait today; if the GUI's
  seam is concrete, pin the laws through the existing `--nogui` round-trips
  and say so in the readout (no invented abstraction).
- Gates green: `cd port && cargo test --workspace --release` (report exact
  totals over the 603/0/29 baseline), `cargo clippy --workspace --all-targets
  --release` (0 warnings), `cargo run -p hwh-logic --release --bin hwh-play
  --quiet -- demo.hhi --first-shot-check` (PASS).

## Acceptance criteria

- [ ] Every new gate asserts a value, a call ORDER, or a counter — not
      non-throw; each cites the src2 module + in-span offset in the test name
      or its law comment.
- [ ] The roster gate set covers the tally laws (CastNew +1 all paths,
      CastFree −1, CastDup's −0x15 refund, CacheLoad's −0xb/−7 split) and the
      cell-stride law.
- [ ] Workspace totals reported exactly; clippy 0; first-shot PASS.
- [ ] `port/docs/SRC2-PORT.md` gets a round-53 coverage table (gate → law →
      port symbol); `port/PROGRESS.md` gets the round-53 entry.

## Inputs

- `port/docs/readouts/SRC2-GATES.md` (this round's readout: the recorder
  idiom, the collapsed struct-ref record, the Tally packing caveat)
- `port/crates/hwh-logic/tests/src2_models.rs` (style reference)
- `port/crates/hwh-logic/src/roster.rs`, `port/crates/hwh-logic/tests/roster.rs`
- `port/crates/hwh-editor-gui/src/app.rs`, `port/crates/hwh-editor/src/doc.rs`
- `port/docs/SRC2-PORT.md` (round-50/51 coverage tables: the laws to lock)

## Output contract

- Readout: `port/docs/readouts/SRC2-GATES-2.md`
- Next ticket: `port/docs/tickets/SRC2-W3-ENGINE.md` (wave 3: engine core
  0x10d0 + command 0x1188 + world/thing 0x1120/0x10f0/0x1180)
- Ledger appends: `port/PROGRESS.md` round 53, `port/docs/SRC2-PORT.md`
  coverage table. No commits.
