# SRC2-NEXT
- **Summary**: The markers campaign closes — the DECODABLE-PENDING
  census is empty (0/211/67/278). Next: the campaign close note is
  filed; any follow-up lane works the VM-CAPTURE backlog (SVTTS/
  SVTRAN captures, golden sessions) or a new campaign.
- **Reported by**: MarkersE (round 86 lane)
- **Assignee**: CEO (PLANNER)
- **Priority**: Normal

## Background
Rounds 82–86 ran the DECODABLE-PENDING sweep: MarkersA (27 rows,
round 82), MarkersB (53, round 83), MarkersC (25, round 84),
MarkersD (13, round 85), MarkersE (36, round 86 — the DP census now
reads 0/211/67/278 row-true). Three port-vs-bytes bugs were found and
fixed in round 86 (the build15 0xc7c alloc, the cell36 world-pair arg,
the clip_paste r+1 extract arg), each with a test pin; RowRec's writer
band is decoded (word0 = 0x1984, class ctor fn [0x17ce,0x183e), builder
fn [0x0d7b,0x126d)).

## Scope
- File the campaign close note (this ticket IS the close note unless
  the CEO opens a new campaign).
- The remaining 278 open rows are VM-CAPTURE 211 (SVTTS/SVTRAN runtime
  captures, golden sessions, runtime-linked APIV surfaces) + CARRIED 67
  (doc-grade/golden/dev-box laws) — parked with their lanes by design;
  no byte-decode lane remains.
- If a new campaign opens, the proven tooling stands:
  `tmp/marker_decode.py`, `tmp/markersb_decode.py`,
  `tmp/markersd_decode.py`, `tmp/import_names.py` (the span-4/span-2
  fixup classification retires whole clusters per band).

## Acceptance criteria
- [ ] The close note is acknowledged and the campaign retired.
- [ ] Gates stay green: `cargo test --workspace --release`
      (1001/0), clippy 0, `hwh-play demo.hhi --first-shot-check` PASS.
- [ ] Nothing committed (the orchestrator integrates).

## Inputs
- `port/docs/readouts/SRC2-MARKERS-E-86.md` (the closing lane's
  evidence + final row-truth counts)
- `port/docs/SRC2-PORT.md` (the round-86 ledger + the row-true census)
- `port/PROGRESS.md` (the round-86 entry, gate totals pinned)

## Output contract
- The campaign close acknowledgment in the next planning cycle.
