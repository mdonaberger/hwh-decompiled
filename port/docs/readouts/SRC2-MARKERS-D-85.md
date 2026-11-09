# Readout — SRC2-MARKERS-D-85 (MarkersD lane, round 85)

## Summary
Retired/reclassified all 13 DECODABLE-PENDING rows in my lane (selector.rs 4,
hwh-assets scene.rs/tables.rs/tests 8, hwh-play.rs 1) with byte/data evidence;
found and fixed 1 port-vs-bytes BUG (the `ord_find42` render arg order at two
0x1170 sites) plus its test pin; ran the census-label audit (part b) — 26
dot-form `MODULE.N` glosses verified clean, 4 stale pre-round-73 colon-form
coverage-table labels fixed in place; updated the SRC2-PORT.md census tables
+ wrote the round-85 ledger, and the round-85 PROGRESS.md entry. No commits
(per the non-negotiables).

## Evidence
- Decode tooling added: `tmp/markersd_decode.py` (NE entry-table exports,
  per-seg fixup scans incl. cross-seg caller census, aligned capstone disasm
  with import-name resolution, near-call/byte scans). All reads read-only.
- **selector.rs (4 rows retired)**
  - `SZ_43REC` ctor found in-tree: seg35:0x280 = KM0280 fn3 `SceneNew`; the
    null arm news EXACTLY 0x68 (`FarAlloc(0x68)` seg1:0x402a @0x2a4; twins
    KO0850 @0x868, KX1B5B @0x1b81), zero-fills 0x12 words, stamps
    {0x21fa,sel}/{0x225a,sel} @+0/+2/+0x18/+0x1a, ListNews +0x44/+0x54.
    cb 0x68 pinned; +0x64/+0x66 tail words inside it.
  - `OrdFind42` (ord42:0x1db5) ABI decoded: `a` = searched list (Extents
    0x3be5 / Move3 0x3c46 run over it; `[a+0x84]` flag + `[a+0x2c]` fallback
    read unconditionally @0x1de7/0x1e2a), `b` = optional OUT pair ([bp+0xa]
    dword; `*(b) = found-start` when non-zero @0x1e3e/0x1e48). All 15 call
    sites (seg40 0xc8e; seg43 0x3fa/0x490/0x522/0x5b4/0x632/0x746/0x85e;
    seg45 0x82c; seg47 0xaaf/0xbd4/0x10ba/0x16cf/0x1ad1/0x1cd3) push exactly
    (realptr, 0L) 8 bytes + `add sp,8` — the "single-arg form / frame word
    rides" claim is void.
  - **BUG FIXED**: fn8/fn9 rendered `ord_find42(FarPtr::NULL, h)`; the bytes
    pass (h, FarPtr::NULL) at seg47 0xaaf (pushes @0xaa3/0xaa7/0xaaa) and
    0xbd4 (@0xbc8/0xbcb/0xbcf). Since the callee derefs `a` unconditionally,
    a=NULL would fault — decisive. Renders fixed at
    `selector.rs::ord47_world_pair` / `::ord47_scene_assign` and the
    `tests/selector.rs` `ord47_world_pair_pings_when_the_world_matches` pin
    updated to `ord_find42(0x00510050, 0x00000000)` with the cite.
  - Grow52 callee-pops disproven: fn48's grow site 0x197a pushes exactly the
    far `this` (`add sp,4` @0x1985); fn52 reads only [bp+6]/[bp+8]; plain
    `retf` @0x1c35; fn51's wrapper push agrees. No extra n word exists.
- **hwh-assets (7 retired, 2 moved to VM-CAPTURE)**
  - The RF loader (MAIN16 `10f0:0x4c1`) marshals ids only (`imul ax,si,0xa`
    @0x4f2/0x504) and reads NO SCNE words; the SCNE tag has exactly 5
    references in MAIN16 (seg24 registration, seg25 name table, seg31 ×3
    load sites) and none in HH16 ⇒ jungle-30 is inert to loading (retired;
    origin gloss carried as human-gloss), and scene.rs `field2` / `tail[3]`
    have no decoded consumer → reclassified to VM-CAPTURE with their RF-DB
    data laws recorded (field2 5..16 per-file clusters; tail[1]=306 in
    51/52 rows, tail[0]=17 in 44/52, tail[2] 343..507, MAIN#9 all 0).
  - Spot axis law DATA-proven: (w0,w1,w2,w3) = (left,top,right,bottom) —
    spot 1/4 are the left/right x-halves (7..257 / 257..500) over the full
    y band 10..510; spot 3/5 the top/bottom y-bands (−20..10 / 510..660)
    over the full x span; degenerates 0/8/9 = zero-area points.
  - MAIN "nowhere" ambience 5 = dangling id: MAIN.RF carries no `snd `
    resources at all; SCENES snd bands start at 1510 ⇒ the row is silent.
  - SVSet* params: HH16 binds SVTTS dynamically (seg43 name table
    "SVSetRate@8 … SVSetF0Style@8" + SVNarrate@20; no glottal/gender/AH/AF
    binds) into seg39 cells 0x8dc4..0x8e02; apply fn seg39:0x61d wires
    obj+0x10→SetRate, +0x14→SetPitch, +0x1c→SetF0Perturb, +0x1e→SetF0Range,
    +0x20→SetAVBias, +0x22→SetVowelFactor, +0x26→SetPersonality,
    +0x28→SetVoicingMode, +0x2c→SetF0Style. The six VOX words map by range
    onto six of those nine fields (w1 rate %, w3 pitch, w4 F0Range,
    w2 AVBias signed, w0 F0Perturb, w5 vowel factor); the word→field order
    is range-corroborated, not byte-pinned — carried as a marked inference
    in the cite (the copy rides the dynamic dispatch).
- **hwh-play.rs (1 row → CARRIED)**: the timeline string now cites the open
  lanes (paras.rs/captions.rs) instead of carrying its own [VERIFY]; the row
  was a cross-reference, not an independent law.
- **Label audit**: scripted sweep of SRC2-PORT.md + all crate
  sources/docs/tickets for `MODULE.N` (dot) and `MODULE:N` (colon) glosses,
  resolved against `tmp/import_names.py`'s in-tree Win3.1 export tables.
  Dot-form: 26 distinct (module, ord) — zero mismatches. Colon-form: the
  4 stale coverage-table labels fixed in place (Ord4Transact "DDEML:80" →
  seg21:0x1873 INTERNAL vtable-slot +0x50 thunk, fixup @0x1622;
  Ord8ClipOpen "KERNEL:60→:137→:142→:138→:139" → USER.60/.137/.142/.138/
  .139; Ord8GdiAlloc "GDI:15/18/19" → KERNEL.15/.18/.19 + its "KERNEL
  clipboard tail" → USER.*; Ord8Counted "BEGIN-PAINT SANDWICH" →
  seg17:0x0619 INTERNAL + seg1:0x480f CRT copy, cx = copy word count). All
  other colon-form occurrences are marked-retired historical quotes
  (verified accurate as history). Also fixed the find42 coverage row's arg
  order per the decode.
- **Census + PROGRESS**: SRC2-PORT.md verdict table now 61 / 205 / 63 /
  329 (13 DP rows removed; field2+tail3 added to VM-CAPTURE; hwh-play added
  to CARRIED; also corrected the pre-existing stale VM-CAPTURE cell 205 vs
  actual 203 rows); "### Round-85 ledger — 13 rows resolved" inserted;
  round-85 PROGRESS.md entry appended (gate totals pinned).
- **Gates (run once, after MarkersC's roll.rs landed)**:
  - `cargo test --workspace --release` → **1001 passed / 0 failed / 29 ignored**
  - `cargo clippy --workspace --all-targets --release` → **0 warnings**
  - `cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi
    --first-shot-check` → **P1 DISPATCH SELF-CHECK PASS (rc 0)**

## Files changed
- `port/crates/hwh-logic/src/selector.rs` (4 marker cites + 2 render fixes +
  trait doc rewrite)
- `port/crates/hwh-logic/tests/selector.rs` (1 test pin, with cite)
- `port/crates/hwh-logic/src/bin/hwh-play.rs` (timeline string)
- `port/crates/hwh-assets/src/scene.rs` (3 cites)
- `port/crates/hwh-assets/src/tables.rs` (3 cites)
- `port/crates/hwh-assets/tests/scene.rs` (2 cites)
- `port/docs/SRC2-PORT.md` (census tables + round-85 ledger + 5 label fixes)
- `port/PROGRESS.md` (round-85 entry)
- `tmp/markersd_decode.py` (new lane tool)

## Issues / risks
- The workspace gate first tripped on MarkersC's in-flight roll.rs
  (`ord52_vt3` trait method missing mid-edit); per the ticket's flap rule I
  waited, coordinated ownership of the shared docs with MarkersC (they own
  the final count-cell reconciliation and will subtract their lane's deltas
  from the CURRENT 61/205/63/329 cells — they have the exact numbers), and
  gated once their lane compiled.
- scene.rs `field2`/`tail[3]` moved to VM-CAPTURE rather than retired: the
  in-binary consumer path is the [0x4f0c] APIV link-time surface, which the
  byte evidence cannot resolve — reclassification, not retirement, per the
  "never invent" rule.
- The SVSet* word→field ORDER is range-corroborated (6/6 value-range fits,
  census's w1=rate law included) but not byte-pinned; the cite says so
  explicitly. The vocabulary (which SVSet* fns exist, the object-field→
  setter wiring) IS byte-pinned at seg39:0x61d.

## Handoff to MarkersC (next lane: census close-out + shared gate)
- My lane is closed; the shared docs are consistent as of this readout.
- Count cells for your final reconciliation: current 61 / 205 / 63 / 329
  already include my −13 DP, +2 VM, +1 CARRIED. Subtract only your deltas
  and re-verify with a row counter before writing the cells.
- tests/selector.rs line ~1432 and selector.rs fn8/fn9 carry my find42
  fix — your roll/roster rows are independent; no conflicts expected.
- If any further selector-band decode is needed, `tmp/markersd_decode.py`
  has the entry-table + cross-seg caller census your roster rows may want.

## Suggested decision
accept — lane complete, gates green at the baseline totals (1001/0/29,
clippy 0, play PASS), every retired row carries a byte/data cite, the one
port-vs-bytes bug is fixed with its test, and the label audit closed with
zero unexplained mismatches.
