# SRC2-NEXT — port the remaining unmapped MAIN16 bands (the "?" rows) to full coverage

- **Summary**: port the six unmapped MAIN16 segments (0x1118, 0x1140,
  0x1148, 0x1150, 0x1168, 0x1170 — the inventory table's "?" rows) and
  close the leftover gap rows, finishing the "ALL REPRESENTED" mandate
  for MAIN16.
- **Reported by**: Src2WorldBand (round 66, wave 3 closed)
- **Assignee**: Src2TailBands
- **Priority**: Normal

## Background

Wave 3 is complete: the engine core (0x10d0, round 53), the command
farm (0x1188, round 58), the P1-roll gids (round 60), and the
world/thing trio (0x1120/0x10f0/0x1180, round 66 —
`port/docs/readouts/SRC2-WORLD.md`) are all in-tree with the workspace
at 831 passed / 0 failed / 29 ignored, clippy 0, and the first-shot
check PASS. The inventory table in `port/docs/SRC2-PORT.md` still shows
six MAIN16 bands as "?" — 4 + 4 + 5 + 2 + 5 + 9 = 29 modules, 3,742
lines:

| Band | Modules | Lines | What the census says |
|---|---|---|---|
| 0x1118 | 4 | 495 | ? |
| 0x1140 | 4 | 335 | ? |
| 0x1148 | 5 | 402 | ? |
| 0x1150 | 2 | 453 | setter/handler |
| 0x1168 | 5 | 589 | ? |
| 0x1170 | 9 | 1468 | grow pair + select |

The established lane shape (rounds 53-66) ports these cleanly: read
every band header first (`grep -l 'gid 0x1118' src2/app/*.CPP` …),
inventory the fn census, port fn-for-fn with a single `Sys` trait per
module group (the actor.rs/command.rs/world.rs seam), and land the
gates + coverage rows.

## Scope

- For each of the six bands: inventory (`grep -l 'gid 0x<band>'
  src2/app/*.CPP`), read every header, then port fn-for-fn into the
  appropriate home module. Prefer extending an existing module when the
  band's subsystem is one already ported (the roster/textlist/world
  law); open a NEW module (`hwh-logic` gains at most one or two src
  files) when the census shows an unrelated subsystem — name it from
  the band's own class evidence, never from the gid alone.
- The 0x1150 "setter/handler" band is the likely home of a setter the
  editor GUI already stubs against (check `hwh-editor`/`hwh-editor-gui`
  callers before inventing a seam).
- The 0x1170 "grow pair + select" band sounds like the textlist grow
  family (`TextList::grow` cites in textlist.rs) — reconcile, don't
  duplicate (the round-50/62 reconciled-owners law).
- Close the carried gap rows ONLY where a render now exists; never
  fabricate bodies for header-only spans (the round-66 gap-row law).
- Workspace gates at lane end, run ONCE; PROGRESS round 67 + coverage
  table rows appended to `port/docs/SRC2-PORT.md`. Do NOT commit.

## Acceptance criteria

- [ ] Every fn of all six bands ported, represented-by-twin, or
      gap-noted with a header cite.
- [ ] New test gates over a recording mock per landed module (the
      src2_models convention) — one gate per observable law, not per fn.
- [ ] `cargo test --workspace --release` green (report exact totals),
      `cargo clippy --workspace --all-targets --release` 0,
      `hwh-play demo.hhi --first-shot-check` PASS.
- [ ] PROGRESS round 67 + coverage table rows in `port/docs/SRC2-PORT.md`.
- [ ] Readout at `port/docs/readouts/SRC2-NEXT.md`.

## Inputs

- `port/docs/SRC2-PORT.md` (the style law + rounds 53-66 coverage
  tables — especially round 66's WorldSys seam and the reconciled
  owners sections)
- `port/docs/readouts/SRC2-WORLD.md` (the freshest lane example)
- `src2/app/*.CPP` for gids 0x1118/0x1140/0x1148/0x1150/0x1168/0x1170
  (find with `grep -l 'gid 0x1118' src2/app/*.CPP` etc.)
- Style refs: `port/crates/hwh-logic/src/world.rs` (fresh band-home
  seam), `command.rs`, `core.rs`

## Output contract

- Readout: `port/docs/readouts/SRC2-NEXT.md`
- Next ticket: `port/docs/tickets/SRC2-NEXT-2.md` (propose the HH16 EXE
  bands — the inventory's 0x1008-0x1058 rows — or the gap-row closeout,
  whichever the census makes smaller)
