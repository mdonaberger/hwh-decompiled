# CHANGELOG.md — confirmed-working changes only

(Append-only. An entry is written only after its tests/smoke checks ran green
in-session; paste the observed tail. Intentions do not get entries.)

## 2026-10-08 — loop bootstrap
- No code changes: baseline verified `cargo test --workspace` → 65 passed, 0 failed.

## 2026-10-08 (session 2) — TICKET-015 DONE (stand-in director PASS)
- Working-tree loss (stash cycle + partial manual commit) RECOVERED: stash
  ebe4ffe8 restored lib/player/ticket; anim.rs + tickets/030 rewritten from
  session context. Verified: cargo test --workspace 75 passed / 0 failed.
- Director gate round 1: FAIL (3 evidence gaps — placeholder A/B proof,
  test-local parser, no player-level coverage). All fixed: A/B re-run with
  commands+output recorded (1689/1689 pairs, max luminance delta 0, events
  identical); dispatcher asserts through the shipped parse path (demo
  animate 3 237 54 0 + adjacent move 3 115 50; bioclass animate 1 -88 50 1
  + move 1 51 36 per act x2); player_moves.rs (3 tests, real fork, view-y
  conversion 250-36=214, log-line asserts).
- Director gate round 2: PASS (stand-in; taskloom:director model
  unavailable on this account — fallback per taskloom SS5, recorded).
- goldendiff: disk-backed luma cache (--cache, u8, name+len+mtime keyed) +
  in-process memo — kills the per-frame sips respawn in the slide loop.
  baseline.sh written (pinned flags; procedure freeze). Baseline runs in
  progress; artifacts -> golden/baselines/.
- Commit policy: agent commits are hook-blocked; all work staged for
  Mitch's manual sweep (015 code+tests, 030 tooling, goldencap hardening —
  land the last one as its own commit).

## 2026-10-08 (session 2, cont.) — 030 baseline + 016 slice 1
- goldendiff --cache: u8 luma memo (disk + in-process); kills the slide-loop
  sips respawns. EVIDENCE: cached rerun 51.8s (was 12-16 min raw).
- baseline.sh: frozen procedure; bit-stability run1==run2=54.4996 @1689
  pairs. CANONICAL bioclass baseline = 54.4996 (meta.json + perframe.txt
  committed under golden/baselines/, force-added past gitignore).
- OBJECTIVE AMENDMENT 1: 39.6 superseded; progress = MAE decreases under
  the frozen procedure.
- play_hhi --force-body char:body (probe flag); Susan probe: 9=54.4996,
  21=53.95, 20=53.67, 12=53.67. 20/12 tie → seat-crop tie-break queued.
- Ticket 015 flipped done (stand-in director PASS on re-verify).

## 2026-10-08 (session 3) — TICKET-031 font fix (user-reported bug)
- USER: the 013 atlas is "super duper garbled" in the player; provided pixel
  fonts recomp/fonts/helvetica-12{,-bold,-italic}.otf.
- ROOT CAUSE: per-glyph tight() crop + top-aligned draw = no baseline
  (descenders floating). FIXED: rebuilt font.bin from helvetica-12-bold@12
  (95 glyphs, uniform 15-row ascent..descent band, x-tight); old atlas kept
  as font-editor-specimen.bin. text.rs advance w+1 -> w (+1 assumed baked
  side-bearings; line was ~16% too wide). player.rs caption color target
  (205,205,110) -> (190,195,80) (measured (184,193,80) on p01394 bright
  pixels). EVIDENCE: caption crop legible, correct weight/color; suite
  75/0; re-baseline 54.2436 @1689 (51.5s).
- TICKET-016 slice 2: probe reframe — body 9 is a DIFFERENT CHARACTER
  (large standing), video shows a SEATED girl: next = sitting pose
  (Char pose_group suspected), position double-flip fix, scale ramp input.

## 2026-10-08 (session 3, cont.) — font size+wrap; cast mechanism decoded
- USER REPORT: characters all wrong; one at top of screen (feet only);
  original frame uses Gary (red sweater), floppy-hat Susan, ballcap blonde.
- FONT: atlas re-rendered at PIL 14 (18-row band); caption word-wrap at
  stage margins (centered, 20px line pitch, from y=330). EVIDENCE:
  3-line wrapped caption legible/correct color; suite 0 FAILED.
- CAST DECODED (ticket 016 slice 3): bg600 has 4 kids BAKED IN
  (--no-actors render); the engine draws the play's cast over it —
  Gary=family 16, floppy-hat=20, ballcap=15 (confirmed visually against
  user's cast IDs). Per-fork name rosters found (ACTORS2=Jenny/Susan/
  Lilly/Matt, ACTORS3=Gary/Ruth/Glenn, ACTORS4=Baby/Anna) with global
  family ids = fork base + local index. Char-line design digits = designer
  parameters (match roster fields, e.g. Baby 27,26,12); body_type matches
  visible designs where checkable (Gus 11 punk, Matt 20 floppy-hat,
  Anna 15 ballcap). Shot-op 21-field form = per-slot placements:
  (1,6,-102,43)=Gary offscreen-left, (10,5,326,30)=Susan center.

## 2026-10-08 (session 3, end) — 016 slice 4: view-convention fix LANDED
- move_to stores op-3 targets as-is (view coords); render flip now correct;
  depth ramp gets true view depth (0.43 at y=9 ✓ measured). animate dy
  subtracts. Cast spawns offstage+hidden; move_to/animate materialize.
  Shot-op placement application tried + REVERTED (57.50, Gary-offscreen
  contradiction) — semantics undecoded, hypothesis in shot() comment.
- MEASURED: hidden-cast variant 54.22 (best); +materialized cast 56.14
  (drawn at approximate seats — named next target). Suite 0 FAILED.

## 2026-10-08 (session 5) — 016 slices 9-11 (pure RE reads)
- op-18 = entrance/exit EventToken family (string-table adjacency); event
  chain 1829→196e→1b16 structurally mapped (pos from char +0x28/+0x2a);
  template↔op arity table verified on 6 ops; proof-by-oracle: over-arity
  cues CONTINUE parsing (bare continuation templates), excess is not
  dropped. Ledger rows flipped to porting. Suite 75/0 unchanged.

## 2026-10-08 (session 6) — 016 slice 12: shot-op layout DECODED
- Demo cross-cue alignment: SHORT FORM = (op, scene, 1, charId, X, Y,
  enterDir, F, G); charId matches the cue speaker in all four cues; X,Y
  are scene positions. Long form = head + 2×6 PlaceAt: Gary (6,-102,43)
  offstage-LEFT (negative x), Susan (5,326,30).
- Placement re-applied under camera mapping: 57.48 — actor pixels land
  BELOW the viewport (y 332-362): the camera rect is a brute-force-fit
  artifact and is the actual blocker. Reverted (56.32 current tree);
  placement semantics retained in the ticket. Slice 13 = decode the
  scene→screen transform from HH16 seg 10a0 (the sprite layer's draw).

## 2026-10-08 (session 10) — 016 slices 15-17
- Y-CONVENTION: FUN_1058_1176 screen_y = stored_y + 64 (annotation-
  sourced; op y values land on the video girl's top ±6px). Seat side-
  by-side: PLACEMENT SOLVED (x exact); delta = pose/sprite choice.
- Dispatch-table seam traced: DAT_11c0_4f0c = host-written vtable
  (BSS, runtime-filled via _SCRIPTMAIN) — render dispatches through it.
- SPRITE-REQUEST CONTRACT: "%ld %ld %hd %hd" via dispatch+0x230
  (ResProxy); cache at char +0x15/+0x17. Suite 75/0; baseline 46.7934.

## 2026-10-08 (session 17) — 016 slice 24: overlay 1:1, 44.4337
- fg overlay (601 front desk) mapped 1:1 into the viewport (was raw
  scene coords): MAE 46.7934 → 44.4337; re-baselined; visual parity at
  the viewport (desk over cast, matching the recording's compositing).
- FUN_1020_0aa1 = RefArray remove-at (4th mislabel logged; error
  strings are CALLER-context markers).

## 2026-10-08 (session 18) — 016 slices 24-25 + director PASS
- SLICE 24: fg overlay 1:1 → canonical **44.4337** (re-baselined).
- SLICE 25: caption model decoded (single centered line at x=320; the
  'marquee' was switch artifacts); implemented; oracle font ~10-11px vs
  user-requested 14px recorded as a cert-pass item.
- STAND-IN DIRECTOR PASS on slices 13c-25 (independent reproduction of
  44.43 from scratch; broader-survey confirmation of the no-camera
  negative result). Doc fixes applied (LEARNINGS 4th mislabel, baseline
  chain, PROGRESS row). Suite 75/0.

## 2026-10-08 (session 19) — 016 slice 26: oracle font size
- 10px/11px atlases built; measured 43.91/43.68 vs 44.43@14px;
  adopted 10px as match canonical → baseline **43.6823** re-frozen.
  14px viewer size stays available (--font + ticket-031 generator).
  Suite 75/0.

## 2026-10-08 (sessions 20-22) — 016 slices 27-29a + director PASS
- SLICE 27: cast probe 5→20/6→16 = 41.91 (user's ID confirmed; probe
  only). SLICE 28: rosters decoded (stock designs; demo==stock for 6
  chars per director cross-check; bioclass overrides Susan/Gary/Lilly).
  SLICE 29a: op-4 states {0,1,2} observed (candidate, unproven).
- STAND-IN DIRECTOR PASS (26-29a): both numbers reproduced exactly;
  Ruth transcription fixed; 14px atlas regenerated; docs caught up.
  Suite 75/0; canonical 43.6823.

## 2026-10-08 (session 27) — 016 slices 29d+29e + director PASS
- 29d: shot-op count-grouped decode LANDED (shot_placements in
  hwh_logic; opcode-stripped layout (scene, COUNT, COUNT×6); +3 tests).
  Canonical 43.36; probe 41.59.
- 29e: actor geometry FIXED — Im08 anchor is NOT a draw-time
  registration (ACTORS3/4 anchors lie OUTSIDE their bitmaps); placement
  point = sprite top-left + depth scale y/(y+12) restored. Canonical
  **41.1814** (was 43.6823); noactors floor 40.10 discovered (the
  anchor bug made actor rendering net-negative). Re-baselined via frozen
  procedure; suite 78/0.
- STAND-IN DIRECTOR PASS (29d-29e): all claims reproduced; 4
  best-practice notes applied (baseline chain comment, shot.rs doc
  supersede note, dirty-rect alignment, mimosa noise noted).
- OPEN: y-convention (raw best-measured; view/feet maps worse);
  picker→family design mapping = slice 30.

## 2026-10-08 (session 27, cont.) — 016 slice 30: roster + picker table
- Roster layout CORRECTED (two fork dialects, raw-hex verified):
  ACTORS2 [u16 plen] records at 0x15d0; ACTORS3/4 [u32 plen] at 0x100.
  Gus's 6-byte name was the fixed-stride poison.
- Global picker table complete: 9→11, 6→12, 11→13, 23→14, 20→15,
  8→16, 1→17, 14→18, 27→19, 15→20, 3→21, 4→22. Demo PROVEN stock
  (all 12 bodies match); bioclass overrides Susan→Jenny picker,
  Gary→Lilly picker; Lilly 21/Stella 18/Sternwell 26 = ACTORS1 customs.
- Metric floor reached: global MAE cannot rank actor designs (picker
  reading 40.45 vs user combo 40.43 = noise). Per-region instrument =
  slice 31.

## 2026-10-08 (session 27, iteration 23) — 016 slice 31: ACTR roster + name→family WIRED
- ACTR resources found in all forks (type 'ACTR'; ids = sprite
  families: ACTORS1 1-10 customs, ACTORS2 11-15, ACTORS3 16-18,
  ACTORS4 19-22, MAIN id 0 Narrator). ACTR id keyed by character NAME:
  Susan 15, Gary 16, Stella 20, Gus 11 — aligns palettes, user's video
  reading, and all 12 demo bodies == same-named ACTR f0.
- Wired ResourceLibrary::actr_by_name + name→ACTR cast spawn (body
  fallback); new test asserts all 12 + Sternwell=None. Suite 79/0.
- Base **40.7438** (was 41.1814); re-baselined.
- Region instrument verdict (31b): frames aligned ≤2px; y-convention
  NOT MAE-rankable — residual = title/caption bands + softness. Pin
  must come from code (FUN_1058_1176 +64) or fresh capture.
- STAND-IN DIRECTOR PASS (31/31b): claims reproduced; 2 notes applied —
  baseline.sh CHAIN extended with the 40.74 entry; ticket 31b now flags
  the Susan-15 (name-keyed canonical) vs Susan-20 (earlier visual
  reading) tension as an OPEN question rather than claiming alignment.

## 2026-10-09 (session 28, iteration 23) — 016 slice 32: y-convention CLOSED, pose negative test, reproducibility incident ROOT-CAUSED
- 32a (code read): draw consumes STORED token y raw (FUN_1060_0381/046c/
  04f1/0563 + FUN_1058_1ea6 pass token+8/+10 to the blit vtable);
  FUN_1058_1176's +64 is a balloon/UI anchor accessor (single consumer,
  mouth @0x37 / eye @0x35 siblings), NOT a draw offset. "+64 model"
  retired everywhere; recomp already correct (raw y, slice 29e).
- 32b: pose wiring (tuple pose → a.pose → render loop) = negative test
  PASSED, 40.74→40.89 WORSE → reverted; actor_sprite() kept for the
  future sub-animation slice (steady-state frame resets to 1 after each
  draw, FUN_1058_1ea6).
- INCIDENT: baseline read 40.8902 vs staged canonical 40.7438 after the
  revert. Root-caused via luma-cache forensics (append-only, mtime-keyed
  = time machine: pinned both reports to their render eras, probes match
  EXACTLY at g=1898) + pixel forensics (different ART at IDENTICAL
  positions, ±230 luma, dx=dy=0). Cause: incomplete revert — render loop
  still read a.pose while the op-1 Pose handler still stores it (decomp-
  correct), so "pose 1 9" @tick 690 leaked non-idle art.
- FIX verified BIT-EXACT: render loop back to idle_sprite(body);
  idle_sprite delegates to actor_sprite(body,1). Observed:
    pairs: 1689  mean MAE: 40.74  median MAE: 40.67  (<20: 0/1689)
    fixed head: pairs 1689 mean 40.7438
    perframe lines differing vs canonical: 0
  (canonical = `git show :golden/baselines/bioclass.perframe.txt`)
- Suite: cargo test --release → 79 passed, 0 failed (18+4+4+1+5+29+3+15).
- Baseline artifacts regenerated via baseline.sh (meta: date-only diff).
- Side finding: captions render ~4 rows higher than golden at 125-scale
  (render y31-33 vs golden y35-39) — future slice.

## 2026-10-09 (session 29, iteration 24) — 016 slice 32c: overlay GEOMETRY SOLVED, canonical 40.7438 → 36.1746
- Golden stage rect measured from the raw captures: stage = 2×
  (153,89)..(1159,594) = our 502×252 at 1:1; scene = ((fx−153)/2,(fy−89)/2).
  Prior VLM "missing desks/torsos" reading invalidated (crop-origin artifact).
- Actor +64/dy hypothesis KILLED empirically: HWH_ACTOR_DY sweep
  {16,32,48,64,96,128} vs the HWH_FG_OFF=1 37.04 baseline — no offset wins
  (best dy=64 median −0.14 = dither noise). Actor y correct as stored.
- Template-NCC of realized 601 art in golden (p00500/p00800/p01000): true
  position scene (0,160)±1; anchor-as-position scores 0.185 vs 0.43 — anchors
  are gworld coords. bg 600 NCC peak (2,2) corroborates overlay−bg=(0,158).
- MAE grid (overlay ON): 11,165:40.74 | 0,157:35.94 | 0,158:36.17 |
  0,160:37.22 | 1,158:36.32 … → pinned model fg pos = fg.anchor − bg.anchor
  (=0,158 for 601); generalizes, no constants.
- LANDED: player.rs fg_scene_pos set in set_bg_id, used by the overlay
  None-camera branch (default path, no env vars). Stale comment replaced.
- INCIDENT: goldendiff f64::MAX sentinel mean — sbs.py .bmp sidecars had
  polluted both frames dirs (frame-index shift). Cleaned; 1689/3691 + 37.04
  reproduced. Lesson: conversion sidecars never go into dataset dirs.
- Re-baseline observed:
    pairs: 1689  mean MAE: 36.17  median MAE: 36.08  (<20: 0/1689)
    baseline written: golden/baselines/bioclass.meta.json (pairs=1689, mean=36.1746)
  Suite: cargo test --release → 79 passed, 0 failed.
  baseline.sh CHAIN updated (…40.74 → 36.1746 slice 32c).
- Residual re-map: remaining clusters = outside-stage chrome (frozen floor),
  Susan/Gus sprite regions (pose art, queued), caption band (queued), dither.
