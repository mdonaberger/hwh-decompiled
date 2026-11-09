# SRC2-MARKERS-E-NEXT
- **Summary**: Close out the markers campaign: land the remaining lane's rows, reconcile the census count cells to row-truth, and run the final shared gate.
- **Reported by**: MarkersD (round 85 lane)
- **Assignee**: MarkersC (or the next markers lane the CEO names)
- **Priority**: High

## Background
Rounds 82–85 ran the DECODABLE-PENDING sweep in parallel lanes: MarkersA
(27 rows, round 82), MarkersB (53 rows, round 83), MarkersC (roster.rs +
roll.rs, in flight), MarkersD (13 rows resolved: 11 retired + 2
reclassified + 1 moved to CARRIED, round 85). After MarkersC's 25 rows
land, every lane has touched the shared census, so the count cells and
the shared gate need one final, single-owner pass.

## Scope
- Land the roster.rs/roll.rs rows (MarkersC's in-flight lane) with byte
  cites, fixing any port-vs-bytes finds the same way (code + test pin +
  cite).
- Reconcile the SRC2-PORT.md verdict-count cells to ROW-TRUTH with a row
  counter (not arithmetic from a stale baseline): the cells currently read
  DECODABLE-PENDING 61 / VM-CAPTURE 205 / CARRIED 63 / total 329 and
  ALREADY include MarkersD's −13 DP / +2 VM / +1 CARRIED deltas — subtract
  only the roster/roll lane's deltas on top, then verify every cell equals
  the actual number of `| \`` rows in its section.
- Re-run the shared gate trio ONCE after all lanes have landed:
  `cargo test --workspace --release` (expect ≥1001/0/29),
  `cargo clippy --workspace --all-targets --release` (0),
  `cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi
  --first-shot-check` (PASS). Retry once after ~10 min if a sibling's
  half-finished edit trips the build.
- Sweep for any DECODABLE-PENDING rows still left in the census that no
  lane claimed; either decode them or explicitly re-domicile them
  (VM-CAPTURE/CARRIED) with the reason — no silent deletion.

## Acceptance criteria
- [ ] Every census section's row count equals its header number and the
      summary table cell.
- [ ] No `DECODABLE-PENDING` row remains without either a byte/data cite
      in its source comment or an explicit re-domicile note in the ledger.
- [ ] Gate trio green at the final totals; totals recorded in
      PROGRESS.md and the closing readout.
- [ ] Nothing committed (orchestrator integrates).

## Inputs
- `port/docs/SRC2-PORT.md` (census + round-82/83/85 ledgers)
- `port/docs/readouts/SRC2-MARKERS-D-85.md` (this lane's evidence + the
  count-cell state MarkersC needs)
- `port/PROGRESS.md` (round-85 entry, gate totals pinned)
- `tmp/markersd_decode.py`, `tmp/markersb_decode.py`,
  `tmp/marker_decode.py`, `tmp/import_names.py` (proven tooling)

## Output contract
- `port/docs/readouts/SRC2-MARKERS-C-84.md` (or the closing round readout
  the CEO names) — must state the final row-truth counts and gate totals.
- `port/docs/tickets/SRC2-NEXT.md` — updated next ticket, or the campaign
  close note if nothing remains.
