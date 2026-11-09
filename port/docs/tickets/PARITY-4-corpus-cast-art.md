# PARITY-4: the corpus cast-art law is unported (005/jjfood/philned sprites come from the wrong families)

- **Summary**: the Oct-31 `port/` rewrite renders corpus plays' staged actors
  through `cel_resolution::resolve_design`, whose last-resort law
  `design = body_type` maps the corpus plays' Char bodies onto the DEMO ACTR
  row-id space — so corpus characters draw demo-kid sprites (Baby/Gary/Jenny/
  Ruth) instead of their own art. The wave-20..27 recomp engine carried the
  VM-verified law (roster/DB record store + SCNE-addressed opener + shot
  variant digits + no-backdrop fills); none of it landed in `port/`.
- **Reported by**: ReMeasure (PARITY-REMEASURE round 87)
- **Assignee**: corpus-staging lane (executor, model=opus)
- **Priority**: High

## Background

Round 87 re-measured the four user-corpus pins at HEAD with the frozen
methodology (`port/tools/goldendiff`, `--pairing asof`, crop 316,84,957,539,
render pruned to the frozen pair set). Results: demo IMPROVED
3.4342 → 3.3421 (134/47 rows); 005 REGRESSED 5.0950 → 17.8467 (245/281
worse), jjfood 7.8665 → 11.4030 (402/435), philned 4.8723 → 8.5077 (503/506).
The timelines are NOT the cause — the port's walk windows match the
durations.json segments verbatim through 005's whole tail (walk.tsv lines
26–33 = LUT segments 3180..3225/3360..3390/…/3930..4200 exactly). The
deltas are the STAGED ACTORS' sprites.

## Root cause (mechanism, pixel-proven)

`port/crates/hwh-logic/src/cel_resolution.rs::resolve_design` cascade:
exact `(body,voice,pose_group)` → `(body,voice)` → name → **fallback
`(1..=22).contains(&body).then_some(body)`** — the body VALUE interpreted
as an ACTR row id (the demo kids' design space). Corpus Char records carry
bodies 13..21 that are NOT ACTR bodies (the ACTR bodies are
1,3,4,6,8,9,11,14,15,20,23,27 + the corpus set 29..46), so the fallback
lands on arbitrary demo designs:

| play | slot (Char) | body | port draws | golden draws |
|---|---|---|---|---|
| 005 | 3 Double O 5 | 19 | **design 19 = Baby** | (pix below) |
| 005 | 1 Double O 4 | 16 | **design 16 = Gary** | |
| 005 | 6 John-Luke | 14 | **design 14 = Jenny** | |
| philned | 1 Ned | 19 | **design 19 = Baby** | Larry-croc / fox / woman trio |
| philned | 4 Phil | 17 | **design 17 = Ruth** | |
| jjfood | 7 Billie | 19 | **design 19 = Baby** | |
| jjfood | 1 Larry | 14 | **design 14 = Jenny** | |

(The ACTR row-id collisions are mechanical: design 19's row IS "Baby",
16 = "Gary", 14 = "Jenny", 17 = "Ruth".)

Pixel evidence (all frames in `port/target/gd-rm-{005,philned,jjfood}/scan`,
paired goldens per the vm_manifest):

- **005 t801** (cafe, slots 1@(276,96)+3@(121,94)): golden = two corpus
  characters; port = Baby (high-chair) + Gary-class. Golden crop mean luma
  46.9 vs port 37.0.
- **philned t6620** (spaceship): golden trio = green croc (Larry family) +
  fox-captain + red-haired woman; port trio = **BABY (left)** + fox + orange
  creature. Backdrop cel 110 identical both sides (the fox is a staged
  actor, not backdrop — cel 110 has no fox).
- **005 t2775..4191** (the confrontation): golden = LIT-GRAY stage
  (crop mean 56.3) with retained actors; port = the BLACK no-backdrop fill
  (12.4) with Baby. Worst rows +44.9 MAE (3156/3441 band). Scene 67/68 have
  no backdrop cels (910/920 missing; the cel inventory tops out at 663) —
  the original draws scene 67 as the lit gray screen and scene 68 black
  (golden 2001–2406 black ✓ both engines agree there); the port draws BOTH
  black. The recomp's shot.rs documents the close-up/wide variant digits
  (`scene*10, variant digit 0..3`) the port does not implement.
- **jjfood**: span 0–812 FLAT (+0.01) while the opener title covers the
  stage — the deltas start exactly when staged actors show.

## Where the real law lives (recovery source)

The pin-era engine is intact in git @ **3d326120** (the wave-58 pin commit):

- `recomp/crates/hwh-assets/src/db.rs` — the cast-DB record model
  (wave-22 PoseDataPort; ACTR/SCNE/ROLE/HBBY/ACTN/POSE/MOOD/EXPR record
  registry, byte-cited DB constructor) + `family_binding` /
  `op_frame_binding` (the golden-verified 15 pose-family pairs, NCC ≥ 0.88
  wave-20 jjfood sweep_c cel locks).
- `recomp/crates/hwh-host/src/hh16_*.rs` — the MAIN16 segment
  transcriptions (the VM-verified renderer the corpus pins were struck
  with).
- `recomp/crates/hwh-logic/src/dispatch.rs` — the HostDispatch seam docs:
  op-8 `opening_scene` addresses SCNE **directly, NO +24** (VM-proven:
  philned A=11 → Im08 110 NCC 0.66–0.82 over all 515 frames; jjfood A=17 →
  170 NCC 0.53–0.67 over all 443; the (A+24) candidates score ≈ 0),
  `opening_place` records start on-stage, op-12 two-state toggle.
- `recomp/crates/hwh-logic/src/shot.rs` — the op-18 shot law: field 0 =
  scene key, backdrop = `SCNE field0+24` Im08 family, `scene*10` with
  variant digit 0..3 (+0 = the 500×250 backdrop anchor at (11,7)), close-up
  = wide 1:1 plus…, `68/0` = the stage clear (SCNE 92 does not exist).
- `recomp/crates/hwh-logic/src/state_ops.rs` — `committed_pose_states` /
  `pose_list_family` (the POSE commit law the port's op-driven pose
  staging needs).

The port carries NONE of these (no `db.rs`, no family bindings — verified
`grep -rn family_binding port/crates/` = empty).

## Scope

- [ ] Port the corpus cast-art law: Char record → roster/DB resolution
      (recomp `db.rs` record store + family bindings), replacing
      `resolve_design`'s demo-row-id fallback for corpus records (demo's
      exact-match path stays byte-identical — demo's Char tuples ARE ACTR
      rows verbatim, 12/12).
- [ ] Op-8 opener: SCNE-addressed scene (no +24), `opening_place` records
      start on-stage, opener title law (the port's `restage_opener` uses
      `row*10` — verify against the recomp seam docs and the golden
      philned/jjfood frames).
- [ ] No-backdrop fills: scene 67 = lit-gray screen, scene 68 = black (or
      the recomp's exact law — recover from `hh16_10d0.rs`/`shot.rs`).
- [ ] Shot variant digits (close-up law) if the corpus pins need it.
- [ ] POSE commit/family staging for op-driven poses (recomp
      `state_ops.rs`).
- [ ] Re-run the round-87 chain after landing: per-play means must recover
      toward the pins (re-freeze law: all plays improve or hold vs HEAD;
      demo must hold 3.3421).

## Acceptance criteria

- [ ] 005 t801: port draws the golden pair (template match MAE < 25 vs the
      golden actor rects; the port's own drawn cel ids cited).
- [ ] philned t6620: port trio = croc/fox/woman classes (left slot NOT
      Baby).
- [ ] 005 ticks 2775–3606: stage fill = the golden gray class (crop mean
      luma within ~10 of golden's 56.3, not black).
- [ ] Re-measure with the round-87 chain: 005/jjfood/philned mean MAE
      ≤ pin + 0.5 with no span worse than pin + 1.0; demo holds 3.34 ±0.05;
      gates green (tests 1001+/0, clippy 0, first-shot PASS).

## Inputs

- `port/docs/readouts/PARITY-REMEASURE.md` (this round's tables + method)
- **Companion finding** (parallel lane, round 89): `PARITY-4-005-gray-interlude.md`
  pixel-probes the same 005 tail divergence (golden gray empty-stage
  interlude ticks 2781..3921, luma 56.3, vs the port's baby/high-chair
  scene, luma 14.3, 77 rows @ 46.54) under the full-manifest convention
  (`005-vm.perframe.head.*`, 353 pairs); this ticket is the umbrella — the
  interlude IS the scene-67/68 fill + cast-art symptom, and its "slacker
  standing" actor is the same wrong-family class. `PARITY-5-jjfood-corpus-
  cel-class.md` (per-cel scale/anchor) likely lands in the same recovered
  corpus cel law. Their tables: `golden/baselines/<session>-vm.perframe.head.*`.
- `golden/baselines/{005,jjfood,philned}.perframe.head.{txt,json}` +
  the pins `*.perframe.txt` / `*.meta.json`
- renders: `port/target/gd-rm-{005,jjfood,philned,demo}/` (frames + scan
  dirs), trace probes `port/target/rm_triage.py`, `port/target/rm_probe.py`,
  `port/target/rm_match.py`
- git @ 3d326120: the recomp sources listed above (recover with
  `git show 3d326120:<path>`)
- walk trace: `port/target/gd-rm-005/walk.tsv` (LUT windows = pin truth —
  the timeline is NOT the bug)

## Output contract

- Readout: `port/docs/readouts/PARITY-4-CORPUS-CAST-ART.md`
- Next ticket: `port/docs/tickets/PARITY-5-*.md` (or the re-freeze readout
  if the owner re-pins first)
