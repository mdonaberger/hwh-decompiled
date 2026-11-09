# PARITY-5 — jjfood corpus cel realization: elevated static holds mid-play (art placement/scale class)

- **Priority**: Normal
- **Found by**: PARITY-SESSIONS round 89 (jjfood-vm head table)
- **Evidence files**: `golden/baselines/jjfood-vm.perframe.head.{txt,json}`, session `analysis/` (RESID2/RESID3, cand_clu*.png), `tools/jjfood_walk_centroids.py` / `tools/jjfood_walk_oracle.py` precedents

## Symptom (tick evidence)

jjfood-vm full-res head table: mean 11.4030, median 11.7514, no run above the
1.5×-median threshold, but a long mid-play stretch of static holds sits
systematically above the rest:

| span (ticks) | rows | port-MAE mean |
|---|---|---|
| 3876..4041 | 12 | 14.87 |
| 4071..4566 | 34 | 14.97 |
| 4596..4671 | 6 | 14.17 |
| 4971..5556 | ~38 | 14.2-14.3 |
| (session rest) | — | 5.5-12.4 |

Worst single row: tick 4656 = 16.0187 (golden self-MAE 2.31 — mildly dynamic;
the static rows around it are 15.4-15.5 at self-MAE ≈ 0.1).

## Pixel evidence (frame pair tick 4161)

- Golden `jjfood/frames/f00287.jpg` vs port `gd-render-jjfood-vm/frames/f04161.png`:
  SAME cafeteria scene, same caption ("Haven't I seen you picketing at the
  annual meat eater's convention?"), stage-region MAE 33.44.
- The port's cafeteria art sits LARGER/higher: the MENU board top is cut by
  the stage frame and a dither band crosses rows ~20..64 where golden shows
  the board inside the stage; golden keeps black stage margin below the
  counter, the port fills to the caption band.
- Registration: best-shift optimum (dy=0, dx=0) over ±36 px; the counter
  tray row-profile peak agrees (golden 262 vs port 260). So this is NOT a
  global shift — it is a per-cel SCALE/anchor difference (the corpus analogue
  of the bioclass VERBATIM-anchor law, ticket 016 33g).
- Caption band diff 0.00 — the pages-LUT caption pagination is exact here.

## Fix-lane question

Decode the jjfood scene-record cel placement under the corpus crop: which
scale/anchor law reproduces the golden's art bounds (menu-board top fully
inside the stage, black margin under the counter). Compare the realized
SCENES cel bytes and the record/anchor values the resolver uses for this
scene (the v100 writer's records may differ from the HH16 plays the anchor
law was derived from).

## Acceptance

- [ ] The jjfood cafeteria scene renders with the golden's art bounds (board top visible inside the stage box).
- [ ] Re-run the round-89 jjfood-vm chain: the 3876..5556 holds drop toward the session median; no other span regresses.

## VERDICT (round 96, lane PARITY-5b) — the ticket's premise is falsified twice over; the board is a MAC-side art variant, the holds band is a staging delta

**The scale/anchor premise** was already falsified by the round-94 probe (FINDINGS.md:
cel 170 at the engine-law dest (70,21) IS the golden optimum 1:1; upper-left wall strip
MAE 4.87). **The round-94 "decisive lead" (`--bg 600`) is now falsified by direct
experiment**, and the board band is adjudicated CARRIED (VIS-5 class):

1. **`--bg 600` decoded and exonerated.** Old chain (`git show 3d326120`):
   `play_hhi.rs:141-146` parses `--bg <i16>`; `play_hhi.rs:321-324` calls
   `player.set_bg_id(600)` once at startup (loads Im08 600 = SCENES3.RF row 60
   "classroom", 489×243 + spots + the family+1 overlay — the DEMO pin's pre-shot
   backdrop, cf. the W54 T0-HOIST comment "the `--bg 600` pin owns demo ticks
   0..314"). jjfood is v100: its opening cluster dispatches at tick 0 and
   `opening_scene(17)` (player.rs:2988-3005) calls `set_bg_id(170)` with NO guard —
   "the cut re-sets the same backdrop under a --bg pin … there is no guard here".
   The rebuilt pin binary's own event stream proves it:
   `events.jsonl` tick 0 = `{"event":"bg","msg":"bg Im08 600 (override)"}` (line 1)
   followed by `{"event":"opening","msg":"opening scene_key 17: bg Im08 170"}`
   (line 13) — the override is applied and overwritten inside the same tick 0, and
   the op-8 title card covers the stage through ~812 anyway (round-87 span 1:
   pin→HEAD +0.01 FLAT). The port has no `--bg` flag at HEAD (hwh-play usage); the
   internalized equivalent is the opener `row×10` / op-18 `feature+24` stage-set law
   (port/crates/hwh-host/src/placement.rs), verified conforming in round 93.
2. **The pin chain's own render carries the SAME dithered board.** The pin-era
   binary was rebuilt (git worktree @ 3d326120) and jjfood rendered with the meta's
   exact render_flags (6501 frames, rc 0). Board-rect MAE (window 193..447 ×
   21..110) pin↔port at the actor-free tick 336 pair = **1.03** — identical; both
   ≈ 51.5/52.0 vs golden. The white board is absent in BOTH engines; the 7.87-pin
   never had it. The "unexplained delta" is explained: nothing.
3. **The golden's board is a DIFFERENT AUTHORING of the board cel** (same layout,
   same strings, re-baked pixels), carried by the MAC CD's RFs, which are not in
   this repo. Byte proof: the Win cel's dither specks + text ink are index 60; the
   port realizes 60 → (0,15,61) navy. The golden renders the SAME cel-60 positions
   NEAR-WHITE (14 samples, cel col 122 = window col 192, rows 21..46: golden
   (236..250, 246..255, 211..250) vs pin (0,15,61)) — while the golden's board TEXT
   renders dark at cel positions whose Win ink = the 80-family, the SAME slot 80
   that renders WHITE in the golden's own actor eye-whites (corpus-matched actors).
   One palette cannot render one slot two ways in one frame; the Win-corpus cel
   cannot produce the golden's panel. The menu strings exist nowhere as data
   (FINDINGS's grep set — re-confirmed), so no engine draw arm can paint them;
   SCNE 17 carries no rect fields. Nothing in this repo's bytes can reproduce the
   golden board: the realization is NOT implementable from ground truth. (Both
   candidate mechanisms — Mac art variant vs Mac-engine per-scene palette patch —
   live in the Mac CD/Mac binary, absent here; verdict identical.)
4. **The real 7.87 → 11.46 residual is the staged-actor band in the holds**, not
   the board (the board contributes equally to both chains). Pin↔port whole-frame
   diff at 4161 = 135,771 px concentrated in rows 65..260 (actor band; blocks
   24-82 MAE; captions ≈ 0, chrome ≈ 0). Actor band (rows 60..180 × cols 64..576)
   at 4161: pin-vs-golden **24.45**, port-vs-golden **60.94**. The pin's per-row
   advantage concentrates exactly in this ticket's own spans 3876..5556 (worst
   +7.0..+7.2 at 3921..4656). Pin trace during the band (`slot_trace.tsv`):
   tick 3915 move slot 0x22 record 18 payload 2; tick 4110 pose job slot 0x18
   record 19 payload 0; tick 4185 move slot 0x22 record 20 payload 1 — and
   visually the golden/pin stage Chuck partially BEHIND the pig (head+sunglasses
   peeking above) while the port stages him fully visible in front, plus pose
   frame differences (pin pig eyes-white variant). This is the RE-MEASURE's
   "waves 20-27 the port never carried" staging class (shot-variant/close-up/pose
   commits), NOT cast identity (round 93: the v100 cast tuples are a no-op here)
   and NOT placement (round 94). Counter band: the port BEATS the pin (14.60 vs
   29.23 vs golden) — the old chain's reverted W46-PAL fg-overlay law is worse;
   nothing to recover there.

### Supersedes

The "Fix-lane question" above (per-cel scale/anchor under the corpus crop) —
answered NEGATIVE by round 94 (placement exact) and this verdict. The acceptance
criteria: criterion 1 is VOID (the golden's art bounds are the Mac variant's, not
the Win corpus cel's — the port already draws the corpus cel faithfully); criterion
2's holds-band probe belongs to the staging thread in §4, which is a
PARITY-4-umbrella-class decode (recomp wave 20-27 pose/ring/restage laws vs the
pin traces above), not a PARITY-5 board law.

### Instruments (throwaway)

`/tmp/recomp-pin` (worktree @ 3d326120, removable), `/tmp/pin-jjfood/` (the pin
render + traces), `/tmp/cel170_idx.raw` (SCENES1 Im08 170 index map dumped through
hwh-assets::im08), `port/target/gd-p5b-jjfood` (the HEAD render for head4).
All gitignored or tmp.
