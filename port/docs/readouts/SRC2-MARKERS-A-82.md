# Readout — round 82, MarkersA census lane (actor.rs / cel_resolution.rs / editor-gui app.rs)

## Summary
Decoded the round-77 census's DECODABLE-PENDING rows for my lane from the
in-tree bytes: 27 rows resolved (25 retired with byte cites, 2 honestly
re-classified to VM-CAPTURE), out of the 35 named. Three of the decodes
proved the PORT wrong and the port + its mocks were fixed (KX1B5B's
OrdPut row-cell destinations and key word, CastRow's census-word offset,
PV025C's 0x57 alloc → Buf54→Buf57 rename). The editor's profile role —
the ticket's high-value item — is wired to the pinned Char-role law
(round-42 golden pin, round-43 ACTR defaultRole fallback), replacing the
"slacker" placeholder. Census: DECODABLE-PENDING 154 → 127, VM-CAPTURE
203 → 205, total open 419 → 394; round-82 law section + PROGRESS entry
written. scene.rs / tables.rs / tests-scene.rs (5 rows) were NOT reached.

## Evidence
- Gates (run once, after the sibling's lane landed):
  - `cargo test --workspace --release` → **1001 passed / 0 failed / 29
    ignored** (baseline held).
  - `cargo clippy --workspace --all-targets --release` → **2 warnings,
    both in forms.rs (MarkersB's file)**: empty-line-after-doc-comment
    at 545, unused `w6` at 940 — flagged to MarkersB via agent message.
  - `cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi
    --first-shot-check` → **P1 DISPATCH SELF-CHECK PASS** (69 commands,
    2 staged actors, no resolver misses).
- Byte law highlights (all cites in the code + SRC2-PORT round-82 section):
  - BUILD_TAG: MAIN16 DGROUP 0x2106 inits to 1; sole writer WS0995
    (gid 0x10f0) version gate 0x0d46-0x0d4e → 0x2c (shipped) / 0x3f.
  - Scanner family (seg1:0x2c65): the "extra word arg" [bp-0x4e]/[bp-0xa]
    rows are the base far ptr's high halves (dword stores KX1B5B 0x1bf7,
    HE1629 0x1770); five far args exactly.
  - KX1B5B fn28 row loop (0x1d33-0x204d): key word parsed by ScanRow
    (Find12 consumes it at 0x2009), rec = FarAlloc(0xa) + 5 field scans
    (fmts 0x268f/0x2694/0x2699/0x269e/0x26a3 → rec+2/+0/local/+6/+8),
    OrdPut([bp-0x22], find) + OrdPut([bp-0x12], rec) → tail lands
    +0x54 ← finds, +0x44 ← record pointers (port had both swapped).
  - LS0DB2 BuildCast: census scan reads the WORD at +0x17 (0x0ef6);
    CastRow struct moved +0x16 → +0x17 (total 0x59 exact).
  - PV025C fn20/fn22: `push 0x57` (0x0c2c/0x0d76) — Buf54→Buf57.
  - FD07BA fn28 = alloca(0) + `mov ax,2` → returns 2; Sys seam deleted.
  - KV174A fn25: [bp-0x40] = alloca(0xbc) residue (0x17d4); port keeps 0.
  - RF censuses: SCENES1/2/3 Im08 sets exactly 110-293/350-523/530-663;
    ACTR runs 1-10/11-15/16-18/19-22; ACTN ids = design×100+n, n from 1.
  - Editor role: demo.hhi Char rows byte-checked (Gus 9 student, Gary 7
    rock star, Larry 11 slacker = the round-8 golden pin preserved).

## Files changed
- port/crates/hwh-logic/src/actor.rs (16 markers retired; port fixes:
  scan_row→RowScan, new scan_far + SZ_ROWREC/LIT_FIELD consts, build_tag
  0x2c staging, world_pair/BUILD_TAG docs, CastRow/Sel/Buf57 structs,
  frame_tick/fetch_cast/sextet docs, sprite_class_id ported)
- port/crates/hwh-logic/tests/src2_models.rs (mock updated for the trait
  changes; Buf57/RowScan imports)
- port/crates/hwh-logic/src/cel_resolution.rs (6 retired, 2 re-classified)
- port/crates/hwh-editor-gui/src/app.rs (role wiring + pose-quartet doc)
- port/docs/SRC2-PORT.md (round-82 law section + census rows moved,
  counts updated)
- port/PROGRESS.md (round-82 entry)
- tmp/marker_decode.py (new sweep tool: gid:span disasm + resolved fixups)
- NOTE for MarkersB: roll.rs:62/174 doc comments still say
  `Buf54`/`actor::SZ_BUF54` (stale names after my rename — text-only,
  left to that lane).

## Issues / risks
- Clippy is NOT at 0 yet — the 2 warnings are in forms.rs (MarkersB's
  lane); that peer was messaged. Everything else is green.
- The scene_script field scans pass the loop's `base` by value (the
  port's +9 row-shunt model absorbs the C's SpaceSkip walks); the mocks
  are the only observers, so behavior is mock-grade by construction.
- scene.rs (3), tables.rs (3), tests/scene.rs (2) markers remain
  DECODABLE-PENDING — they need an RF/HH16 loader-side decode pass I did
  not get to within this run.

## Handoff to Main
The lane is at a clean checkpoint: all edits compile, the workspace test
gate reproduces the 1001/0/29 baseline, and the first-shot check passes.
For the final refreeze: (1) have MarkersB fix the two forms.rs clippy
warnings, then re-run `cargo clippy --workspace --all-targets
--release` (expect 0); (2) the remaining 127 DECODABLE-PENDING rows
include my 5 un-reached scene/tables rows — fold them into the next
markers round (the decode tool tmp/marker_decode.py is ready to use);
(3) the two re-classified cel_resolution rows now live under VM-CAPTURE
in the census table.

## Suggested decision
accept — 27/35 named rows resolved with byte evidence, 3 real port fixes
landed, gates green on my lane; the 5-row remainder is scoped work for
the next markers round, not a defect.
