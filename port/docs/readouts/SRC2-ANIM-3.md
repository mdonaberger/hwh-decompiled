# Readout — SRC2-ANIM-3 (ticket: the gid-0x1030 importer census)

## Summary

The census lane is closed with a CORRECTION: the wave-2 GAP row's
"ordinals 1-6, 8-13 (12 members)" phrasing has no basis in the binary.
HH16.EXE's NE entry table exports exactly FOUR named ordinals (ord1
`WINNETSETUPDIALOGPROC` → seg2@0x0289, ord2 `SDLOGWINPROC` →
seg34@0x0c02, ord3/4 mangled C++ names → seg35@0x0c19/0x013f; entry
bytes at NE+0x5bb quoted in the cite; ordinals 5+ the UNUSED bundle),
and NONE targets seg 7. The band's real "exports" in the census sense
are its inbound far fixups — enumerated by the fixup-table method
(census7 `fix_targets`) over all 43 segments: **152 sites** (self 51,
seg13 39, seg14 36, seg15 13, seg19 10, seg31 3). The external
fn-entry surface is 23 offsets / 95 sites (heaviest `anim_pos_get`
0x0ed2 ×21) plus 6 data sites (0x1f64 ×2, 0x1f7b the AttrListEl RTTI
descriptor ×3, 0x1fd9 ×1); internal-only spans: anim_dup 0x0557,
insert_after 0x084a, chain_unlink 0x08a7. **No NEW FUN defs** — the
band was already 26/26 classified (round 61), every def rides a
coverage row, so no ports routed (the ticket's port clause is vacuous
by evidence, not skipped). The census is pinned by the new gate
`the_ord7_importer_census_is_pinned`. Gates: `cargo test -p hwh-logic
--test roster` **35/0** (34 + the census gate), clippy 0 warnings on
roster.rs + tests/roster.rs. PROGRESS round 69 appended.

## Evidence

- **Entry table** (the corrected count; the ticket's "1-32" estimate
  was also off): raw bytes at NE+0x5bb, 28 B — `04ff 01cd3f 028902
  01cd3f 220c02 01cd3f 23190c 01cd3f 233f01 0000` = one 4-entry
  movable bundle (flg 0x01 = exported) + the terminal unused bundle.
  Resident-name walk from NE+0x26 gives the four names; ord1/ord2
  targets match census7's fn starts (seg2@0x0289 is a walk start).
- **Inbound scan**: `fix_targets` over segments 1..43, filter target
  ord == 7. Per-importer site counts: seg13 (gid 0x1060, the
  scene/act band, 27621 B) 39; seg14 (gid 0x1068, the arm band) 36;
  seg15 (gid 0x1070) 13; seg19 (gid 0x1090) 10; seg31 (gid 0x10f0,
  world/stage-prop) 3; self 51. Segments 1-6 and 8-12 import ZERO —
  the GAP row's guessed importer range contains exactly ONE true
  importer (13); the real ones (14/15/19/31) sit OUTSIDE it.
- **Per-target external histogram** (fn sites): list_dtor 0x0000 ×1,
  list_new 0x007a ×1, list_free 0x00d0 ×1, list_insert 0x0126 ×8,
  list_unlink 0x0177 ×4, list_move 0x0225 ×6, anim_new 0x0260 ×1,
  anim_new_copy 0x03cb ×3, anim_new_cell 0x064d ×1, anim_free 0x07b7
  ×3, bounds_set 0x081d ×12, frame_band 0x094a ×6, arm_new 0x0a34 ×4,
  anim_split 0x0be4 ×3, **anim_pos_get 0x0ed2 ×21**, state_eval
  0x0f3e ×1 (seg13@0x208c), splice 0x1378 ×1 (seg14@0x31d3),
  range_delete 0x18e8 ×1 (seg14@0x4e39), range_extract 0x1b58 ×4,
  anchor_map 0x1df3 ×3, track_set 0x1e95 ×2, track_free 0x1ee7 ×1,
  stub 0x1f4f ×7 (seg13 — the notification hook; the round-61
  [VERIFY]'s caller identity is now named).
- **Arithmetic check**: 95 fn sites + 6 data sites = 101 external;
  + 51 self = 152 = the measured total.
- **Gates**: `cargo test -p hwh-logic --test roster --release` →
  **35 passed / 0 failed**; `cargo clippy -p hwh-logic --all-targets
  --release` → 0 warnings.

## Files changed

- `port/crates/hwh-logic/src/roster.rs` — the IMPORTER CENSUS block
  appended to the band-0x1030 header docs (decode-cited).
- `port/crates/hwh-logic/tests/roster.rs` — the census gate
  `the_ord7_importer_census_is_pinned` (constants only).
- `port/docs/SRC2-PORT.md` — the census row inserted after the
  ord7-stub row.
- `port/PROGRESS.md` — round 69.
- `port/docs/readouts/SRC2-ANIM-3.md` — this file.

## Issues / risks

- The ticket's "32 ordinal slots" estimate is retired with cite: the
  NE entry table has FOUR ordinal slots (1-4), none in seg 7; the
  census's per-fn span classification (26/26) stands unchanged.
- Carried from ANIM-2 (out of scope here): the vt slot-0 [VERIFY], fn
  1378's `right = rec->+8` [VERIFY], the seam-model divergence, the
  seek/resolve signature round (would touch tests/roster_models.rs —
  the gates lane's file).
- One [VERIFY] sharpened to a fact: the stub's caller identity — seg13
  is the ×7 notification-hook rider.

## Handoff to CEO (PLANNER)

The census thread (b) is CLOSED. Remaining open threads: (a) the
seek/resolve seam signature round (route with a gates ticket — touches
`tests/roster_models.rs`); (c) `ord7_range_delete`'s acc-readback
[VERIFY] — the callers' decode (seg14's callers at 0x4e39, one site)
would retire it. The census gate pins the band's caller surface — any
future HH16 byte drop that shifts gid-0x1030's importers trips it.

## Suggested decision

**accept** — every acceptance criterion is met or corrected-with-cite:
the ordinal table enumerated (count corrected: 4 named exports, none
in seg 7); no newly-found FUN defs (all 26 spans already rowed —
nothing silent); gates green 35/0 + clippy 0; PROGRESS round appended;
readout written.
