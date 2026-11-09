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
