# Ticket 016 — Movement interpolation + actor state machine

- **Phase:** 4 — Time & animation
- **Depends on:** 014, 015, 012
- **Status:** doing 2026-10-08 (re-scoped like 015: raw mis-recovered — see
  tickets/015 AMENDMENT + recomp/PROGRESS.md UNVERIFIED rows; work proceeds
  behaviorally. First slice landed: cast→sprite probe.)
- **Extends:** `recomp/crates/hwh-host/`
- **Original:** movement interpolation `FUN_10c0_0667`, walk `FUN_10c0_134c` (seg 10c0,
  annotated `src/engine/scene_composition.cpp`); actor state machine idle/walking/
  talking/expressing (seg 10d0); expressions neutral/happy/sad/angry/surprised via
  `FUN_10d0_1968` (~340 lines); pose list `FUN_10d0_18b2`, sprite lookup
  `FUN_10d0_1ae2`; `ActorToken` fields (annotated `src/sprite/actor_manager.cpp`):
  mouth offset `+0x37`, eye offset `+0x35`, talking flag `+0x3E`,
  screen Y = `*(+0x41)+0x40`.

## Background

Actors interpolate positions along MoveTo targets while walking (walk-cycle animation
driven by ticket 015's records), transition through the idle/walking/talking/expressing
machine, and render with expression-selected sprites. Seg 10c0 contains **floating-point
interpolation** — one of the two FP touchpoints. The original computed it with Borland's
x87 math; we pin exact `f32`/`f64` op sequences chosen by comparing the raw's operation
order, and boundary-test against the raw's constants. If the raw reveals the math is
actually fixed-point integer, follow the raw — the raw is the spec.

## Tasks

- [ ] Read `FUN_10c0_0667`/`FUN_10c0_134c` in `decomp/hh16_raw.c`; document the exact
      interpolation math (FP or fixed-point; operation order; constants) and port it.
- [ ] Actor state machine (seg 10d0): states, transition triggers (MoveTo start/end,
      speak start/stop, expression fire), per-state sprite selection (pose + expression
      via `FUN_10d0_1ae2` lookup with the `{characterIndex}{poseGroup}{frame}` ID scheme).
- [ ] Port `ActorToken` field semantics (mouth/eye offsets, talking flag, screen-Y
      adjustment `+0x40`) — these feed text placement (013) and sprite anchors.
- [ ] Walk-cycle coupling: movement speed ↔ ticks/frame from the animation record
      (verify how `FUN_10c0_134c` paces steps).
- [ ] FP pinning tests: boundary coordinates (offstage edges, spot centers) produce
      exact frame indices/positions per a table derived from the raw.
- [ ] Tests: full walk to a spot with turning (`_faces`), expression flash during idle,
      talk loop while moving blocked (state machine precedence — read the raw for the
      actual precedence and encode it).

## Acceptance criteria

1. `cargo test -p hwh-host` passes; interpolation documented with raw citations.
2. State-machine precedence encoded in tests (not just reachable).
3. All actor placement flows through spot/anchor math proven in tickets 012/013.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-host -- --nocapture
```
Checker: confirm the interpolation port matches the raw's op order (diff the arithmetic
line by line), and that the state machine treats talking as non-preemptible or
preemptible exactly as seg 10d0 does.


## SLICE 1 (2026-10-08): cast→sprite family probe — Susan

FINDINGS:
- `Char:` body_type is NOT the sprite family: bioclass Ruth→1 (male sprite),
  Baby→27 (no such family), demo Matt→20 (female sprite). Per-play values.
- Contact sheet (extracted PNGs, bodies 1-22 idle frames {body}102): body 20
  = blue-hat girl (matches the video's center seat occupant visually);
  body 11 = punk (Gus ✓); body 9 = pink-hair green outfit.
- Probe machinery: play_hhi --force-body char:body (repeatable, shipped
  flag), judged by the FROZEN goldendiff procedure (cached, ~30s/run).
- Results (Susan char 5): baseline body 9 = 54.4996; body 21 = 53.95;
  body 20 = 53.67; body 12 = 53.67. 20 and 12 TIE — the global 250x125
  mean is a weak discriminator for one small actor (~1.6% of pixels).
- DECISION PENDING: 20 is the visual-evidence pick (blue-hat girl on the
  sheet + frame inspection); the tie-break needs an aligned SEAT-REGION
  diff (the full-frame crop showed a ~40px vertical offset between the
  sessions — align before comparing), or a per-pixel seat-crop MAE.

NEXT (in order):
1. Seat-crop aligned diff to break the 20/12 tie; adopt the winner as
   Susan's family (add char→body mapping where it belongs once decoded —
   the SCNE trailer / 21-field shot-op actor fields `10 5 326 30` /
   `6 -102 43` are the suspected real source, see shot-op notes).
2. Remaining cast (Gus 11 verified visually; verify Matt/Lilly/etc. the
   same way when they appear in a capture).
3. Movement/interpolation + state machine stay parked behind the oracle
   (see tickets/015 INERT note).

## SLICE 2 (2026-10-08): probe reframe — the probe was ranking wrong sprites

Wide side-by-side (original vs body-9 vs body-20 renders, stage
150-450 x 20-260): body 9 is a large STANDING character (not Susan at
all — the Char-line body_type maps to a different person), body 20
draws a standing woman at the wrong x/height, while the video shows a
SEATED girl at the center desk. So the 53.67-vs-54.50 MAE deltas were
"which wrong sprite overlaps least", not a family ID.

WHAT THIS MEANS (next work, in order):
1. Sitting pose: kids in the classroom are SEATED. Suspect the Char:
   pose_group field (gn(3); Susan=2, Gus=4) selects the pose sprite
   family {body}{pose}{frame} — verify against the family sheets
   (does 9-family pose 2 exist and look seated? does 20-family?).
2. Position: after the op-3 anchor, render treats a.y as view-from-
   bottom (vy = 30+252-a.y) while move_to STORES bg.height - y
   (screen-from-top) — a suspected double-flip putting actors near
   the view top. Empirically Susan's diff bbox reaches y=0 (cut off
   at top). Fix = pick ONE convention; validate against the video
   bbox (girl stage-bbox ≈ x 274-372, y 85-195).
3. Scale: drawn sprite ≈ full depth-scale at a.y=241 (clamped 64 →
   0.84) vs the video's seated girl ~0.55-0.6 of the standing height.
   The y/(y+12) ramp input must be VIEW depth (9), not screen y.
4. THEN the family probe is meaningful again (repeat it after 1-3).

## SLICE 3 (2026-10-08, session 3): the cast mechanism is now DECODED

USER-ANCHORED FACTS (grid.png of the original + his cast IDs):
- bg600 has FOUR kids BAKED IN (red-hair/green-glasses girl, dark boy in
  red sweater, brown-hair girl, blond spike punk) — render with
  --no-actors proves it.
- The ENGINE draws the play's cast ON TOP: exactly the three the user
  names — Gary (black man, red sweater, glasses = design family 16),
  Susan (fuschia shirt + cyan floppy hat = family 20), sporty blonde
  (ballcap + baby-blue = family 15). Families confirmed by rendering
  design idles 11-22 from the extracted PNGs.
- DESIGN FAMILY = per-fork rosters + sequential global ids: ACTORS1 =
  designs 1-10 (4-digit ids for 1-9), ACTORS2 = 11-15 (roster: Jenny,
  Susan, Lilly, Matt), ACTORS3 = 16-18 (Gary, Ruth, Glenn), ACTORS4 =
  19-22 (Baby, Anna, +2). Roster record (fork offset ~0x100):
  `00 00 00 20 | 00 08 | <name> | u32 local-index | 12×u16be fields`.
  The Char-line design digits (Baby 27,26,12...) MATCH roster fields —
  they are DESIGNER PARAMETERS, not the sprite id.
- bioclass Char body_type values DO match visible designs where
  checkable: Gus 11 (punk ✓), Matt 20 (floppy hat ✓ — the play's name
  is a free-text label; designs are chosen in the editor), Anna 15
  (ballcap ✓). Gary 23 / Baby 27 / Sternwell 26 exceed 22 — those ids
  are NOT family ids (open question: where do the >22 designs come
  from? possibly the >22 roster entries exist in forks we haven't
  fully parsed, or the id is the DESIGN-PICKER index with its own
  order).
- 21-field shot op contains per-slot placements: `(1, 6, -102, 43)` =
  slot 6 (Gary) offscreen-left, `(10, 5, 326, 30)` = slot 5 (Susan)
  center — (A, slot, x, y) semantics, A undecoded. Grid.png scale
  note: the video window is ~2.05x guest; the caption band sits below
  the viewport at guest 1:1.
NEXT (implementation order):
1. Cast placement: draw the play's cast as STANDING designs at the
   front-desk line (the original shows them standing/seated at front
   desks OVER the baked bg; engine-drawn = the 3 named designs at
   view coords ~ (326,30) for Susan; Gary enters from x<0).
2. Then the 20-vs-12 family question is MOOT for Susan: floppy hat =
   20 (visual anchor). Update --force-body probes to confirm 15/16
   similarly.
3. Sitting pose mystery resolved: designs have NO seated frames
   (design 20 poses 1-9 all standing) — the seated kids ARE the baked
   bg art; engine-drawn cast members appear STANDING behind desks.

## SLICE 4 (2026-10-08, session 3): single view-coordinate convention — LANDED

- FIXED the double-flip: `move_to` now stores the op-3 target AS-IS (view
  coords: x from view left, y from view bottom); render's existing
  `vy = SCENE_AT.y + 252 - a.y` is then correct, and the depth ramp
  receives the true view depth (y=9 → 0.43, matching the measured 0.43 —
  the old path clamped screen-y 241→64 → 0.84).
- `animate` dy: `a.y -= dy` (screen-down = view-down).
- Cast spawn: OFFSTAGE (x=-300, y=8, hidden) — evidence: grid.png shows
  exactly 3 engine-drawn kids over the 4 baked into bg600; bioclass ops
  place only slots 5/1.
- `move_to`/`animate` materialize the actor (bioclass has NO op-4; a
  moved actor is on stage).
- Shot-op placement application was implemented then REVERTED: the
  (A, slot, x, y) reading worsened MAE to 57.50 and puts Gary permanently
  offscreen (contradicts grid.png) — semantics undecoded, hypothesis
  recorded in the shot() comment.
- MEASURED (frozen procedure, cached): baseline 54.2436 → view-coords +
  offscreen-hidden 54.22 → +materialize moved cast 56.14. The +1.9 delta
  = the drawn cast at approximate seats (seat/scale semantics undecoded)
  — the next slice's target. The hidden variant (54.22) is recorded as
  proof the delta is purely drawn-cast error.
- Suite: 0 FAILED (75 tests; player_moves updated to the view convention).

## SLICE 5 (2026-10-08, session 3): PlaceAt processor found; placement decode attempted ×3, reverted

- FOUND the consumer semantics: FUN_1148_24cb error strings name
  position/orientation/pose/mood/onstage-offstage (position = object
  +0x28/+0x2a) — the 21-field shot op almost certainly carries per-slot
  PlaceAt entries.
- Three coordinate readings implemented + measured + REVERTED (57.50 /
  57.50 / 57.97 vs 54.2436 baseline). Details in LEARNINGS. The block is
  OFF in shot() with the findings in its comment.
- LANDED in this slice (kept): view-coordinate convention, offstage
  spawn, move/animate materialization — current tree = 56.14
  (materialized cast at approximate seats; hidden variant measured
  54.22). Suite 0 FAILED.

## SLICE 6 (2026-10-08, session 3 cont.): coordinate space PROVEN = scene space

- Traced the PlaceAt chain: FUN_10e8_11aa → FUN_1040_09ac →
  FUN_10a0_1884 passes x/y to the sprite layer with NO transform —
  op fields are ENGINE WORLD = SCENE coordinates. The earlier placement
  attempts failed because the RENDER mapped actor coords 1:1 as view
  coords while the op coords are scene coords (and the camera zoom
  makes those differ by 1.357x).
- LANDED: actors now map through the camera exactly like the fg overlay
  (stage = SCENE_AT + (scene - cam) * 502|252 / cam.w|h); depth =
  (y - cam.y0)/(… +12).
- MEASURED: 56.32 (camera-mapped) vs 56.14 (old 1:1) vs 54.22 (hidden)
  — the mapping change is a wash; the remaining delta is WHICH seat/
  scale the drawn cast needs (op-3/op-placement semantics + pose).
  Kept: camera mapping (decomp-consistent, same transform as fg overlay).
- Suite: 75 passed / 0 failed.
NEXT: (a) re-apply the shot-op placement ON TOP of scene-space mapping
and re-measure (the earlier 57.5/57.97 failures used the WRONG render
mapping — they must be retried now); (b) visual bbox match of Susan
vs original at her op-3 seat.

## SLICE 7 (2026-10-08, session 4): SCANF TEMPLATE INVENTORY extracted from MAIN16.DLL

USER DIRECTIVE (durable): base ALL code on the RE codebase — every answer
is look-up-able; never brute-force. Saved to memory
(decomp-first-methodology).

HARD FACTS this turn (strings read straight from iso_extract/MAIN16.DLL):
- Cue templates (the COMPLETE set): `<< %hd %hd >>`, `<< %hd %hd %hd >>`,
  `<< %hd %hd %hd %hd >>`, `<< %hd %hd %hd %hd %hd >>`,
  `<< %hd %hd %s %hd >>`, `<< %hd %s %s >>`, `<< %d %d %d >>`,
  plus continuation forms `%2hd %2hd %2hd`, `%hd %hd %hd`, `%hd %hd %s %hd`,
  `%ld %ld %hd %hd`. NOTHING larger than 5 numeric fields exists.
- `Char: %hd %hd %s %hd %hd %hd %hd %hd %hd` = 9 fields (our parser
  contract CONFIRMED at byte level). `Header: %hd %ld %ld %hd×6` = 9.
- PlaceAt chain verified deeper: FUN_10e8_11aa → FUN_1040_09ac →
  FUN_10a0_1884 → FUN_1190_14de writes char-object fields ONLY (position
  +0x28/+0x2a; strings "_enters_from_offstage_left/right_" = the
  entrance ops) — NO coordinate transform anywhere: op coords are engine
  world units passed straight to the sprite layer.
- Header field3 = 5 in BOTH demo and bioclass (not the scene selector).

CONSEQUENCE (testable): the "21-field shot op" must be consumed as
TEMPLATE + SKIP (5 fields max per scan; scanner jumps to >>), so the
shot op (18) handler sees only (scene, a, b, c) = bioclass (36,3,10,50),
demo (14,1,6,57)/(11,1,2,122)/(12,1,3,156)/(20,1,6,116) — demo's four
scenes ALL match field1 ✓. The bioclass classroom-vs-arcade contradiction
(field1=36=arcade; video shows classroom-60 bg) means either the skip
reading is wrong or the classroom comes from elsewhere (SCNE 60's
family-600 art). RESOLUTION PATH: read the scanner — FUN_1158_02ea
(ParaToken ctor, ~540 lines, the function that APPLIES these templates).
That is slice 8's first action. No guessing.

## SLICE 8 (2026-10-08, session 4): scanner read INCONCLUSIVE — evidence state

- FUN_1158_02ea (ParaToken ctor) read: the cue-scanning happens behind
  UNRESOLVABLE vtable indirections ((*pcVar3)() C++ method calls); the
  scanf templates cannot be traced to their application loop through the
  Ghidra output. The 5-field ceiling (slice 7) still stands as the hard
  constraint.
- ISO no longer on disk (removed between sessions) — Mac-side SCNE
  comparison impossible. iso_extract per AGENTS.md already contains the
  Mac HFS .RF forks, and bg600 matched the Mac recording's classroom, so
  the shared-data assumption holds: SCNE 36 = arcade in the recording's
  own data. The bioclass classroom-vs-field1 contradiction therefore
  resolves only via the scanner's true semantics.
- NEXT LEAD (named for slice 9): seg 11b0 — the string/scanner segment
  (340 call sites, FUN_11b0_0000 appears in every wrapper); find the
  function that walks para text for `<<`, counts fields, and picks the
  template. Cross-check with demo's 4 shot cues (all consistent with
  scene=field1 under template+skip).
- Standing state: --bg 600 override reproduces the recorded classroom;
  suite 75/0; MAE chain unchanged (54.2436 hidden-era baseline / 56.14
  current with materialized cast).

## SLICE 9 (2026-10-08, session 5): op-18 = ENTRANCE EventToken (5-field template family)

USER DIRECTIVE reaffirmed: RE-grounded method is the DEFAULT from now on.

FINDING (string-table adjacency in MAIN16.DLL @0x8db7f neighborhood —
the compiler emits each class's debug strings next to its parse template):
- ` exits left` / ` exits right` + `<< %hd %hd %hd >>` + `%hd %hd %hd`
- "needed to construct a EventToken..." + ` enters from offstage left` /
  ` enters from offstage right` + `<< %hd %hd %hd %hd %hd >>` +
  `%hd %hd %hd %hd %hd`
- Also paired: `<< %hd %s %s >>`+`%hd %s %s` (WordReplace),
  `%ld %ld %hd %hd` ×2 (ResProxy).
⇒ The 5-field template is the ENTRANCE/EXIT EventToken parser — op 18
(shot cue) IS that family ("shot" = staged entrance with blocking).
This finally explains FUN_10a0_1884's "_enters_from_offstage_right_"
string: it BUILDS the entrance event from the 5-field read.

OPEN (next slice, precisely): the entrance consumes (op + 4 args). For
demo `<< 18 14 1 6 57 42 1 3 7 >>` the 5-field read = (18,14,1,6,57):
field1=14 = SCENE (verified by rendering all four demo scenes) — so the
entrance's remaining args (1,6,57) are blocking/enter-dir data, and the
numbers after 57 (42 1 3 7) are either skipped or a SECOND 5-field
continuation read (`%hd %hd %hd %hd %hd` bare form!). The bare
continuation templates exist precisely for multi-token cues: read 5,
then read 5 more, etc. until `>>`. NEXT: verify by reading the
EventToken ctor's scan loop (the code AROUND FUN_10a0_1884's callers
in seg 10a8/1148) — then implement the entrance semantics (scene +
enter-from + position) as the shot handler.
- Note: bioclass `<< 18 36 3 10 50 8 1 0 1 6 -102 43 2 0 10 5 326 30 1 0 7 >>`
  under 5-field continuation reads = (18,36,3,10,50)+(8,1,0,1,6)+
  (-102,43,2,0,10)+(5,326,30,1,0)+(7): field1=36=arcade STILL contradicts
  the recorded classroom ⇒ scene selection for the long form must come
  from a later group (e.g. the (10,5,326,30) PlaceAt group's slot/xy or
  an interactive-recording artifact). Resolve ONLY via the scan loop.

## SLICE 10 (2026-10-08, session 5): event-creation chain STRUCTURALLY MAPPED

- FUN_1148_1829 (event creation wrapper; also the tail call of the
  PlaceAt processor FUN_1148_24cb) → FUN_1148_196e → FUN_1148_1b16
  (EventToken ctor) receiving (charObj, n, charObj->x [+0x28],
  charObj->y [+0x2a], flag) — decomp/main16_raw.c:24701-15.
- RUNTIME MODEL (now fully coherent): op fields → ActionSet processor
  writes char-object fields (pos/pose/mood/orientation) → event wrapper
  snapshots CURRENT char state into an EventToken → the token drives
  entrance/exit animation ("enters from offstage left/right" = the
  5-field template family).
- recomp model check: Player.StageActor + event log mirrors this
  (fields → state → observe); the missing piece remains WHICH scan
  arity the cue text feeds through (slice 9's open item).
- Ledger rows 1148_196e/1b16 flipped to `porting` with citations.

## SLICE 11 (2026-10-08, session 5): template↔op ARITY TABLE verified (4 ops exact)

Per-op template ownership (each opcode owns the template matching its
arity; all verified against real cues on disk):
- op 5  sound      `<< 5 1538 >>`                    = `<< %hd %hd >>` ✓
- op 16 visibility `<< 16 6 0 >>`                    = `<< %hd %hd %hd >>` ✓
- op 3  move       `<< 3 3 115 50 >>`                = `<< %hd %hd %hd %hd >>` ✓
- op 15 animate    `<< 15 1 -88 50 1 >>`             = `<< %hd %hd %hd %hd %hd >>` ✓
- op 9  title      `<< 9 4 \rText\0 0 >>`           = `<< %hd %hd %s %hd >>` ✓
- op 17 wordrepl   `<< 17 a\s\0 b\0 >>`             = `<< %hd %s %s >>` ✓
⇒ op 18 entrance reads (op, X, a, b, c) with X=scene VERIFIED on demo
(all four rendered scenes = field X).

PROOF BY ORACLE (skip-vs-loop settled): if the scanner read the 5-field
template and simply DROPPED the excess, bioclass's cue would set scene
36 = arcade — but the recording shows the classroom (bg600) throughout.
The naive drop reading is therefore FALSE for over-arity cues: the
scanner must CONTINUE parsing (the bare continuation templates
`%hd %hd %hd %hd %hd` exist exactly for this). Remaining question is
the GROUP semantics of the continuation reads — slice 12 = find the
loop in code (the sscanf implementation is statically linked; hunt via
its strtol-style inner loop or the `>>`-scan in seg 11b0's clean
mid-size functions).

## SLICE 12 (2026-10-08, session 6): short-form layout DECODED; camera identified as the blocker

- Cross-cue analysis of demo's four shot ops (varying fields aligned):
  SHORT FORM = (op, scene, 1, charId, X, Y, enterDir, F, G)
  - charId matches each cue's speaker (6=Gary, 2=Lilly, 3=Matt ✓)
  - X,Y are SCENE positions (57..156 × 37..59 — inside 500x250)
  - enterDir ∈ {1,2} = offstage left/right (string family)
- LONG form (bioclass): 9-field head + 2×6 PlaceAt entries: Gary
  (6, -102, 43) = OFFSTAGE LEFT (negative x = matches "enters from
  offstage left"), Susan (5, 326, 30).
- DIAGNOSTIC (placement applied under the current camera): actor pixels
  land at stage y[332,362] = BELOW the viewport (caption band). Susan's
  scene-y 30 maps outside the camera window (12..197) → the 89:12:459:197
  camera is a BRUTE-FORCE FIT artifact, not engine data. MAE with
  placement: 57.48 (worse) — purely the camera mismatch. REVERTED to
  56.14 state; placement decode retained here.
- Susan's x=326 IS inside the video girl's scene-x range (268-358) ✓ —
  the coordinates are right; the CAMERA is wrong.
- SLICE 13 (next): decode the camera/viewport from the code — the draw
  path in HH16 (seg 10a0, the sprite layer that FUN_1040_09ac feeds)
  holds the scene→screen transform. That, not field semantics, is the
  remaining unknown.

## SLICE 13a (2026-10-08, session 6b): camera hunt — partial

- Decoding key found: stack-pushed u16 constants in wrappers are source
  __LINE__ values (exception frames) — explains the constant noise and
  gives (file, line) grouping for wrapper identification. Recorded in
  LEARNINGS.
- Seg-10a0 (HH16) as Ghidra split it = window/menu helpers + one
  boundary artifact; the sprite scale/draw path was not there. Next
  entry point: the sprite activate/draw region around
  FUN_10a8_03b1 ("ActivateSprite__non_text_sprite") and its vtable —
  the SceneObject 'get/set scale/depth' accessors (src/engine/
  scene_composition.cpp:238) are the same family.
- Placement decode (slice 12) unchanged and waiting on this transform.

## SLICE 13b (2026-10-08, session 7): draw-path trace conclusion

- FUN_10f0_14fb = draw DISPATCHER: dest size == natural size → straight
  masked blit (FUN_10f0_3e52); else → FUN_1118_0c32 (a RECT SETTER, not
  a scaler — scaling is inside 3e52, matching our blit_masked).
- FUN_10f0_66f0 walks the RENDER LIST (linked list at *(0x88a2)) and
  draws each entry at its OWN +0xc/+0xe (x,y) — NO transform at draw
  time. The render list carries PRE-COMPUTED dest rects.
- ⇒ The scene→screen mapping happens at LIST INSERTION (where sprites
  are added with computed rects). Next entry points: the insertion site
  (near FUN_1088_0a8a, called from the same list walk) or the
  SceneObject::draw family in seg 1020 (annotations:
  scene_composition.cpp z-sort/draw). That insertion computation is the
  camera. NOT YET READ — context exhausted this session.
- Also noted: fitted camera crop (89,12)-(459,197) is 370×185 = exactly
  2:1 = the 500×250 scene's aspect — consistent with a zoom window into
  the full scene (500/370 = 1.357 scale to 502 width), i.e. the engine
  likely renders a 370×185 sub-rect of the 500×250 scene scaled ×1.357.
  WHERE that sub-rect comes from = the insertion-site math.

## SLICE 13c+14 (2026-10-08, session 8): NO CAMERA EXISTS — 56.14 → 46.30

- DECOMP NEGATIVE RESULT (decisive): grep for ANY arithmetic on
  500/250/502/252 across BOTH binaries = ZERO hits. The engine has NO
  scene-scaling camera math. The fitted 89:12:459:197 rect was an artifact
  of the old 640x320-era stage model.
- MEASURED (frozen procedure): no-camera 1:1 viewport render =
  **46.30** (vs 56.14 with fitted camera; vs the 54.2436 canonical
  baseline) — a 10-point drop from removing a wrong model. NEW BEST.
- PlaceAt placements re-applied under 1:1: raw-anchor draw = 46.79;
  viewport-offset+y-flip = 53.29 (reverted; raw kept). op-3 x=323
  matches the video center-girl's center-x EXACTLY — x is solid; the
  y-convention (op y=26/30 vs the girl's stage-feet ~195) is the
  remaining precise unknown for placement.
- Suite 75/0. Render path: drop --camera; use 1:1 viewport.

## SLICE 15 (2026-10-08, session 9): y-convention — code reference found, measured

- THE CODE REFERENCE (user was right — it was in the annotations):
  FUN_1058_1176 "ActorToken: get screen Y offset" returns
  *(obj + 0x41) + 0x40 — i.e. screen_y = stored_y + 64.
- Consistency check vs the video: op-3 y=26 → 90; PlaceAt y=30 → 94;
  the video center-girl's TOP ≈ 85 (feet ≈195, height ≈110). The +64
  targets the sprite TOP within a few px.
- MEASURED (frozen procedure): raw-anchor 46.79; +64 straight 47.21;
  +64 top-anchored 46.85 — a statistical tie: global 250x125 MAE
  cannot discriminate ±6px on one ~1.5%-of-frame actor. Raw kept
  (best-measured, simplest); the discriminator must be a SEAT-REGION
  side-by-side (not global MAE) — slice 16.
- Also traced this session: DAT_11c0_4f0c = the HOST-WRITTEN dispatch
  table (BSS, zeroed at DLL entry, filled via the _SCRIPTMAIN seam) —
  the render vtable slots (+0x360/368/36c) are HOST functions in
  HH16.EXE; their addresses are installed at runtime (not statically
  readable). FUN_1058_1986 (render) dispatches through them.

## SLICE 16 (2026-10-08, session 9 end): SEAT SIDE-BY-SIDE — position ✓, sprite/pose = the delta

- /tmp/seat_final.png (video | raw | top+64 at stage 250-420 × 60-230):
  both variants land the actress at the seat's X; the video shows a
  DESK-OCCLUDED seated figure, the recomp draws design-20's STANDING
  idle at full height.
- CONCLUSION: placement decode is DONE to the pixel family that matters
  (x exact; y ∈ {raw, +64-top} — sub-visual at stage scale). The
  remaining seat delta = SPRITE/POSE selection: the entrance cue's pose
  field (head (…,1,0,1) / PlaceAt (…,2,0,…) / (…,1,0,…)) + the fg
  overlay (601 front desk) drawn OVER actors. Both are already-traced
  machinery: pose/mood = FUN_10d0_18b2/1968/1ae2 (marked UNVERIFIED in
  the ledger — now the critical read), overlay = set_bg_id family+1.
- Session metrics: suite 75/0; canonical baseline 46.7934 (no-camera,
  placements applied, raw anchor); chain 54.4996→54.2436→46.7934.

## SLICE 17 (2026-10-08, session 10): sprite-request contract found

- FUN_10d0_1ae2 (sprite lookup) fetches sprites via the dispatch table
  slot +0x230 with a request formatted `"%ld %ld %hd %hd"` — the
  ResProxy template pair seen in the string-table inventory. The guest
  (MAIN16) asks the HOST resource layer for sprites as
  (long, long, short, short) — almost certainly (design-family,
  resource-id, pose/expression, frame) — and caches the popup at
  char-object +0x15/+0x17.
- Error path verbatim: "Can't_get_popup_from_engine_in_P…" (proxy
  failure) — pins this as the engine sprite request path.
- NEXT: decode the four request fields against the ACTORS*.RF resource
  ids (e.g. request for Susan seated → which id?) by instrumenting our
  own proxy model + the design-20 pose groups; then the pose field of
  the entrance/PlaceAt cues selects through THIS contract.

## SLICE 18 (2026-10-08, session 11): proxy contract CLOSED — it is generic

- String-table neighborhood of the "%ld %ld %hd %hd" pair names the
  fields via its debug string: "Proxy: disp=%d, id=%d, type=%d,
  size=%ld, addr=%d" ⇒ the 4-field request = ResProxy LOAD
  (disp, id, type, addr) — GENERIC for all resources ("Bad proxy type
  in ResProxy::load"). NOT a sprite selector.
- ⇒ The pose→resource-ID construction happens BEFORE the proxy, in
  the pose/expression list functions (FUN_10d0_18b2 pose list ~85
  lines, FUN_10d0_1968 expressions) — building ids in the
  {design}{pose}{frame} scheme our Player::idle_sprite already models
  ({body}1{02}).
- NEXT (slice 19): read FUN_10d0_18b2 to pin how the cue pose fields
  (head (…,1,0,1) / PlaceAt (…,2,0,…) / (…,1,0,…)) select pose groups
  and frames — then wire StageActor.pose into the id construction and
  measure the seat.

## SLICE 19 (2026-10-08, session 12): pose-list trace — wrapper level

- FUN_10d0_18b2 = thin wrapper: allocates a 0x10 list, calls
  FUN_1020_095b(this+5, …) = ARRAY APPEND of (param_2, param_3)
  pairs (auto-grow via 0bc3). The pose→resource-id ARITHMETIC is in
  18b2's CALLER (the loop that appends pose entries) — one level up,
  not yet read.
- NEXT (slice 20): find callers of FUN_10d0_18b2 (grep call sites),
  read the loop that constructs pose ids; wire StageActor.pose into
  Player's {design}{pose}{frame} id construction; seat measurement.

## SLICE 20 (2026-10-08, session 13): poses are DESERIALIZED, not computed

- FUN_1018_0ded (actor setup; ledger row 'render' mislabeled) sequence:
  FUN_10d0_1968 (expression list init) → LOOP over count at obj+4:
  each iteration FUN_10b8_0f0e (**ActorBase::deserialize**) reads a pose
  record from the stream, FUN_10d0_18b2 appends it to the pose list →
  FUN_10d0_1c36 (update all actors) → FUN_10d0_1ae2 (sprite lookup via
  ResProxy) → FUN_1008_0d71 (voice sound from char +0x44/+0x46).
- ⇒ POSE/SPRITE DATA IS SERIALIZED IN THE PLAY/RESOURCE STREAM: the
  {design}{pose}{frame} ids arrive via ActorBase::deserialize — the
  pose selection is a FORMAT question, not arithmetic.
- SLICE 21 (next): read FUN_10b8_0f0e (ActorBase::deserialize, ~25
  lines) to pin the pose-record layout; correlate with the Char-line
  pose_group field and the entrance cue pose fields; wire into
  StageActor.pose → idle_sprite id selection.

## SLICE 21 (2026-10-08, session 14): deserialize label WRONG — pose array getter

- FUN_10b8_0f0e = RefArrayBase indexed getter (bounds-check vs
  count@+4; return *(base@+8 + i*4)) — NOT a stream deserializer.
  FUN_1018_0ded's loop therefore iterates an EXISTING RefArray of pose
  objects and appends each to the actor's pose list.
- ⇒ The pose RefArray is built during CHARACTER SETUP (Char-line
  consumer). NEXT (slice 22): find where the char's pose array is
  filled — the Char consumer in the parse path (seg 11c0 scanf
  region / FUN_1148_02f8 SceneToken ctor) — correlating the Char-line
  pose_group field (gn(3)) with the {design}{pose} family ids.

## SLICE 22 (2026-10-08, session 15): Char consumer LOCALIZED

- The play loader = FUN_1158_24f1 (~640 lines; ledger row 'text
  buffer'): its character-load path carries the error strings
  "defaultCharacter … nil in load" (line 30124 region) / "…in demo" /
  "…in getCurrent". This is the Header/Char/Chunk consumer — and where
  the per-character pose RefArray is built.
- SLICE 23 (next): read 24f1's CHAR BRANCH specifically — around the
  defaultCharacter strings (decomp ~30100-30200) — for the pose-array
  fill: correlate Char-line pose_group (gn(3)) with {design}{pose}
  family ids; then wire StageActor.pose → idle_sprite generalization
  → seat measurement.

## SLICE 23 (2026-10-08, session 16): chars built from SettingsTokens

- FUN_1158_24f1's char-load tail (decomp 30060-30140): loads via
  FUN_1020_0aa1 (**defaultSettingTkn**; error "defaultSettingTkn…nil
  in getC…"), then a mode-3 vtable invocation creates/updates the
  character (args: 3, token, …), with defaultCharacter fallbacks
  ("…nil in load/demo/getCurrent"). Also FUN_1198_039f merges a flag
  into play+0x8c.
- ⇒ The Char-line fields flow: play text → SettingsToken → character
  creation (vtable, mode 3) → pose array. The pose fill sits in the
  settings-token consumer.
- SLICE 24 (next): read FUN_1020_0aa1 + its consumer (seg 1020 — the
  SceneObject/settings segment; annotations scene_composition.cpp) for
  the pose-array fill; then wire StageActor.pose.

## SLICE 24 (2026-10-08, session 17): fg overlay 1:1 mapping — 46.79 → 44.43

- FUN_1020_0aa1 = RefArray REMOVE-AT (4th annotation mislabel; the
  'defaultSettingTkn' string names the caller's context — strings are
  CALLER markers, not callee identities; LEARNINGS updated).
- LANDED (code-consistent): the fg overlay (family+1, e.g. 601 front
  desk) maps 1:1 into the viewport like the actors
  (None => SCENE_AT + anchor) — previously it drew at RAW scene coords,
  missing the viewport offset entirely.
- MEASURED (frozen procedure): 46.7934 → **44.4337** (re-baselined,
  meta.json updated). Visual side-by-side (/tmp/overlay_check.png):
  the recomp viewport now MIRRORS the recording — same classroom
  framing, front desk (frogs/books/microscope) composited OVER the
  cast. Remaining deltas: caption band (wrapped vs the video's single
  marquee line), h264 softness, small seat details.
- CHAIN: 54.4996 → 54.2436 → 46.7934 (no camera) → **44.4337**
  (overlay 1:1). Suite 75/0.

## SLICE 25 (2026-10-08, session 18): caption model decoded — single centered line

- MEASURED on the recording (full-timeline scan): captions are STATIC
  single lines, CENTERED at stage x=320 (video x≈655) for their whole
  duration; widths 415-817 video px (203-400 stage px). The earlier
  'marquee scroll' observation = caption-switch artifacts (x jumps at
  switches, constant within a caption — e.g. x=252 fixed for 64 frames).
- LANDED: caption render = single centered line (center 320, y 330),
  wrap only as overflow guard past stage margins. Our output verified
  single-line at center 319 on short captions.
- ORACLE DELTA (recorded for certification): the video's caption
  metrics ≈ 3.9px/char (≈10-11px font); ours is 14px (USER-REQUESTED
  size) ≈ 5.7px/char — long captions wrap where the video stays single.
  The exact-match size is ~10-11px for the cert pass; keeping 14px per
  the user's explicit 'a little bigger' until then.
- MAE 44.4337 unchanged (caption band is a small frame fraction; the
  MODEL is now correct). Suite 75/0.

## Director verdicts

- 2026-10-08 — STAND-IN DIRECTOR **PASS** (slices 13c-25): every material
  claim independently reproduced — 75/0 suite; meta.json 44.4337 no-camera;
  the no-camera negative grep survived a broader constant survey; a
  from-scratch render+diff hit 44.43; caption center measured 319-320
  single-line; player.rs render paths match ticket claims incl. decomp
  citations (verified against raw + DLL strings); re-baseline legitimate;
  font tension honestly documented. One non-blocking doc fix (LEARNINGS
  4th mislabel) + two best-practice notes — ALL APPLIED (LEARNINGS
  completed, baseline.sh chain updated, PROGRESS 1018_0ded row corrected).

## SLICE 26 (2026-10-08, session 19): oracle font size adopted — 44.4337 → 43.6823

- Built 10px and 11px atlases from the same helvetica-12-bold.otf
  (uniform band; same generator as ticket 031). MEASURED (frozen
  procedure): 11px = 43.91; 10px = **43.68** — best. Caption width at
  10px ≈ 257 vs oracle 203 (the original face is slightly condensed vs
  Helvetica-Bold proportions — residual noted; a horizontal squeeze of
  the atlas is a possible refinement).
- ADOPTED: font.bin = 10px as the match-run canonical (baseline
  re-frozen: **43.6823**, meta.json updated). The user's 14px viewer
  size remains reproducible from the OTF via the ticket-031 generator
  and selectable with --font.
- CHAIN: 54.4996 → 54.2436 → 46.7934 → 44.4337 → **43.6823**. Suite 75/0.

## SLICE 27 (2026-10-08, session 20): cast identity CONFIRMED — 43.68 → 41.91

- MEASURED: forcing the user-identified cast (Susan 5→20, Gary 6→16)
  via the shipped --force-body probe: MAE **41.91** (from 43.68; −1.8
  from drawing the right characters). The events log had shown Susan
  still drawn with her Char-line body 9 (the pink cat) — the Char-line
  body_type is NOT the design id (only Anna's 15 coincides).
- ROSTER RE-READ (ACTORS3 hex): Gary idx=1 → family 16, Ruth idx=2 →
  17 — consistent with design_id = fork_base + roster_idx (ACTORS3
  base 15). SLICE 28: re-parse the ACTORS2 roster with the corrected
  record layout and verify Susan→20; wire design = fork_base +
  roster_idx as the DEFAULT cast mapping (no per-play hardcoding).
- CHAIN: … → 43.6823 → **41.91** (probe; not yet canonical — awaiting
  the data-side mapping). Suite 75/0.

## SLICE 28 (2026-10-08, session 21): fork rosters DECODED = stock-cast table

- Record layout (all ACTORS forks): `00 00 00 20 | 00 08 | 8-byte
  name slot | 10×u16be fields`. field0 = the character's DEFAULT
  DESIGN: Jenny 9, Susan 6, Lilly 23, Matt 20, Gary 8, Ruth 2,
  Glenn 14, Baby 27, Anna 15 (Anna 15 = ballcap ✓ matches the video
  cast; Matt 20 = floppy hat ✓ demo renders it).
- CRITICAL INFERENCE: the probe-verified video cast (Susan=20, Gary=16)
  matches NEITHER the roster defaults (6, 8) NOR the Char-line body
  (9, 23) — the PLAY overrides character designs at load. That
  override is the settings-token path already traced (FUN_1158_24f1's
  loader: SettingsToken → mode-3 vtable creation; slice 23).
- SLICE 29: read the settings-token APPLY path for the design field —
  the play must carry per-character design overrides (candidate
  locations: the Chunk body text before each act, or the op-4/16 cue
  family). Target values known: slot5→20, slot6→16.
- Also adopted this session (user-added RE skills): re-toolkit's
  string-coverage discipline (MAIN16.DLL string table as a tracked
  COVERED/UNCOVERED inventory) and TODO(re): markers for unrecovered
  recomp logic; router catalog reviewed (46 modules).

## SLICE 29a (2026-10-08, session 22): op-4 states observed

- bioclass op-4 visibility cues carry state ∈ {0,1,2}: Gary
  `<< 4 6 1 >>`, Susan `<< 4 5 2 >>`, Stella `<< 4 10 2 >>` (2 = a
  third state beyond invisible/visible — CANDIDATE design/costume
  selector, unproven). Chunk bodies carry no cast data before the
  shot cue (checked: the 21-field cue is the first content).
- PER THE NO-NUMEROLOGY RULE: the override source = the
  settings-token APPLY path in code (FUN_1158_24f1's mode-3 creation
  → the token's design field). That read is slice 29 proper.

## Director verdicts (cont.)

- 2026-10-08 — STAND-IN DIRECTOR **PASS** (slices 26-29a): canonical
  43.68 and probe 41.91 reproduced exactly from fresh renders; roster
  decode independently confirmed AND extended (demo.hhi Char body
  values == roster field0 for Jenny/Susan/Lilly/Matt/Gary/Ruth ⇒ demo
  used STOCK designs; bioclass overrode Susan/Gary/Lilly — the
  override target list is now data-backed). Probe correctly NOT
  canonical. Fixes applied: Ruth 1; 14px atlas regenerated to
  font-helv12-bold-14px.bin; baseline.sh chain + CHANGELOG caught up;
  roster scans constrained to base 0x100 + 0x24 stride (avoids the
  adjacent sound-name table 'burp'/'cry' false positives).
- STRATEGIC COROLLARY (from the director's cross-check): the settings-
  token override only fires for characters whose Char body ≠ roster
  field0 — Susan (9≠6), Gary (23≠8), Lilly (21≠23) in bioclass. The
  override VALUES (20, 16, ?) still need the token read (slice 29).

## SLICE 29b (2026-10-08, session 24): probe matrix — visible cast = exactly slots 5, 6

- ALIGNMENT DISCOVERY: the Char line's (body, voice, pose) = roster
  fields 0/1/2 (demo Susan 6,19,3 == roster Susan ✓) — the Char body
  IS a design value, and demo used stock throughout (director's
  cross-check).
- PROBE MATRIX (frozen procedure): 2:20/2:21 (Lilly), 10:15 (Stella)
  all = 43.68 EXACTLY (unforced baseline) — those slots are never
  placed/visible; only 5:20 + 6:16 moves the number (41.91; adding
  2:21 changes nothing). THE VISIBLE CAST = SLOTS 5 (Susan→20 floppy
  hat) AND 6 (Gary→16) — the user's grid.png reading, now slot-exact.
- Remaining unknown unchanged: where the engine sources 20/16 for
  slots 5/6 when their Char bodies read 9/23 = the settings-token
  read (slice 29 proper). Lilly/Stella designs don't matter until a
  cue places them.
- (zsh gotcha logged: unquoted $ARGS doesn't word-split — the first
  matrix run silently passed one giant flag; re-run with literals.)
