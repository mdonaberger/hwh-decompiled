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

## SLICE 29c (2026-10-08, session 26): push verified; xref hunt; port gap identified

- PUSH VERIFIED: 3ff696ed landed all work (fonts incl. 14px, baselines,
  crates, tickets; 220 mimosa-noise files alongside). Stale
  .taskloom/BLOCKED removed. Suite 75/0 confirmed post-merge.
- XREF HUNT (re-toolkit 0.5.2 manual-xref technique): Char template at
  seg-11c0 offset 0x6e9 (Header at 0x127c) — the offset constant
  appears NOWHERE in the raw (Ghidra never resolved the reference;
  likely pointer-table-indirect). Manual binary xref dead-ends at the
  same vtable wall.
- PORT GAP IDENTIFIED (important): our recomp's cast path (Char
  body_type → StageActor.body → idle_sprite) is SCAFFOLDING invented
  in play_hhi, not a port — the original's real path (roster defaults
  + settings-token overrides, per slices 28-29b) was never in our
  ported surface. The 20/16 source remains the token apply (mode-3
  vtable creation). This is now a KNOWN-GAP, TODO(re)-class, tracked
  here.
- NEXT unchanged: the token-apply read (STATUS pointer).

## SLICE 29d (2026-10-08, session 27): count-grouped shot placement LANDED — 43.36 canonical

- FIXED THE OFF-BY-ONE: the dispatcher receives shot fields with the
  OPCODE STRIPPED (hwh-hhi parse.rs match 18 => args.to_vec()), so the
  layout is (scene, COUNT, COUNT × (slot,x,y,pose,mood,z)) — count is
  fields[1], tuples start at fields[2]. My first 29d edit read
  fields[2]=10 as count (Stella's slot) and matched nothing; the
  events log showed the real values and the raw-file grep settled it.
- DECODE MOVED INTO hwh_logic::shot::shot_placements (+3 tests:
  demo form, bioclass form, truncated-tuple drop). Suite 78/0.
- VERIFIED AT RUNTIME: bioclass places Stella(10) (50,8) z=1,
  Gary(6) (-102,43) z=10 (offstage left — never visible), Susan(5)
  (326,30) z=7; demo places Gary(6) (57,42) z=7. Placement fires at
  tick 0 and again at tick 913 (the second shot cue).
- MEASURED (frozen goldendiff): canonical **43.36** (was 43.6823;
  −0.32 — only Susan's placement is visible: Stella is occluded by
  the fg desk and Gary is offstage, exactly as the 29d theory
  predicted). Probe (5:20 + 6:16): **41.59** (was 41.91).
- CHAIN: … → 43.6823 → **43.36** canonical; probe 41.91 → **41.59**.
- NEXT unchanged: the settings-token APPLY path (slot 5→20, 6→16
  design source) — slice 29 proper.

## SLICE 29e (2026-10-08, session 27): actor geometry LANDED — 43.36 → 41.18 canonical

- THE GEOMETRY BUG WAS THE ANCHOR: measured a no-actors floor of 40.10
  (drawing NO actors ≈ the best actor probe 40.12) — our actor rendering
  was net-negative because `blit_masked` internally subtracts the Im08
  anchor, displacing every ACTORS3/4 sprite far from its shot position.
- ANCHOR FIELD IS NOT A REGISTRATION POINT (data proof): Gary 16102 stores
  anchor (129,11) in a 98-wide bitmap; Anna 20102 (177,62) in 84-wide; Ruth
  (129,25) in 117-wide — while ACTORS2 sprites (Jenny 39, Susan 68, ballcap
  71) are all in-bitmap. Art fills the bitmap in all forks. A draw-time
  registration can't sit outside the art, so the field's semantics differ
  per fork and the render chain (FUN_1058_1c58 → vtable) never reads it.
- LANDED: placement point = sprite TOP-LEFT (cancel the internal anchor
  subtraction: pass anchor + sprite anchor). Canonical base 42.35 → **41.18**.
- ALSO LANDED: depth scale y/(y+12) restored to the None branch (the
  camera branch's verified ramp; dropped when the camera was removed).
  Depth alone: 43.36 → 42.35.
- Y-CONVENTION STILL OPEN (honest): measured raw 40.43 probe vs view-map
  43.09 vs feet-map 42.22 vs identity-camera 41.67 — raw wins on the probe
  but the maps flip sign on base configs (identity-base 44.44 vs raw-base
  41.18). The viewport band + bg anchor (11,7) interaction is unpinned;
  next slice needs the per-cell hurt map on a clean offstage config.
- RE-BASELINED (frozen procedure): golden/baselines/bioclass.meta.json
  mean_mae 41.1814, pairs 1689. Suite 78/0.
- CHAIN: 54.4996 → 54.2436 → 46.7934 → 44.4337 → 43.6823 → 43.36 (29d) →
  **41.18** (29e canonical); best probe 40.12–40.43 (bodies 1:16/1:20,
  5:20, 6:16, 10:18 — still probe-only, the picker→family mapping is the
  next design slice).
- DESIGN PROBE RANKING (geometry-corrected, --force-body): Stella→18
  clearly (s10f11/12 ≈ +1.5 worse), Susan→20 (s5f15/12/11 ≈ 0.1–0.3
  worse), Gus→16 slightly over 20 (0.25 spread — within noise). The
  picker→family read (ACTORS roster reader) stays the next slice.

## Director verdicts (cont.)

- 2026-10-08 — STAND-IN DIRECTOR **PASS** (slices 29d-29e): every claim
  independently reproduced — 78/0 suite; shot_placements decode + 3 unit
  tests assert the exact 21-field bioclass form and opcode-stripping at
  parse.rs:337; anchor_probe run fresh (Gary 16102 = (129,11) on 98x231
  art, ACTORS3/4-outside vs ACTORS2-inside split confirmed); no leftover
  env-knobs; blit anchor-cancel construction verified against
  framebuf.rs:56's internal subtraction; frozen baseline re-run hit
  41.1814 matching the committed meta exactly; runtime placements
  (Stella/Gary/Susan, tick 0 + 913) seen in the director's own event log.
  4 best-practice notes applied: baseline.sh chain comment extended
  (43.36 → 41.18); shot.rs hypothesis marked SUPERSEDED; dirty-rect
  (dx,dy) aligned to top-left; .mimosa staging noise noted for Mitch's
  sweep.

## SLICE 30 (2026-10-08, session 27): roster layout CORRECTED; picker table complete; MAE at actor-discrimination floor

- ROSTER LAYOUT CORRECTED (supersedes slice 28's fixed-0x24 read).
  TWO fork dialects, both verified against raw hex:
  * ACTORS2: records at 0x15d0, `[u16 plen][u16 name_len][name][fields]`,
    stride 4+plen — Jenny/Susan (plen 0x20), Gus (plen 0x1e, name_len
    6!), Lilly/Matt (0x20). The fixed-stride walk garbled Lilly/Matt.
  * ACTORS3/4: records at 0x100, `[u32 plen][u16 name_len][name][fields]`,
    stride 4+plen — ACTORS4 Stella plen 0x22 nn 10, Ed plen 0x1e nn 6.
- GLOBAL PICKER TABLE (picker = f0 → family = fork_base + record index):
  9→11 Jenny, 6→12 Susan, 11→13 Gus, 23→14 Lilly, 20→15 Matt,
  8→16 Gary, 1→17 Ruth, 14→18 Glenn, 27→19 Baby, 15→20 Anna,
  3→21 Stella, 4→22 Ed.
- DEMO IS STOCK, PROVEN EXACTLY: all 12 demo Char bodies match the
  table (Gus 11→13 ✓ Lilly 23→14 ✓ Matt 20→15 ✓ Gary 8→16 ✓ Stella
  3→21 ✓ …). The slice-27 "bodies aren't picker ids" reading is
  REVISED: bodies ARE global picker ids; demo uses stock pickers.
- bioclass PICKER READ: Gus/Matt/Jenny/Ruth/Glenn/Baby/Anna stock;
  overrides = Susan 9 (Jenny's picker), Gary 23 (Lilly's picker),
  Lilly 21, Stella 18, Sternwell 26 (the last three = ACTORS1 customs,
  families 1-10 — ACTORS1's roster records not yet located; its design
  NAME strings sit at 0xf2c…).
- HONEST METRIC FINDING: under the 29e geometry, single-slot design
  swaps spread only 40.54–41.38 (Susan 12=40.54 / 20=40.79 / 11=40.77;
  Gus 16=40.82 / 20=41.10 / 11=41.18; Stella 15=41.17 / 18=41.18 /
  21=41.38) — the whole-frame MAE is AT ITS DISCRIMINATION FLOOR for
  actor-scale changes. The two cast theories TIE: picker-table reading
  (5:12 Susan, 6:14 Lilly, 1:13 Gus, 10:18) = 40.45 vs the
  user-identified combo (5:20, 6:16, 1:16, 10:18) = 40.43 — a 0.02
  difference, pure noise. Design choice can no longer be ranked by
  global MAE — needs the per-region instrument (actor-bbox MAE vs
  golden) or the user's visual read.
- NEXT (slice 31): (a) the ACTORS1 roster hunt (custom pickers 1-10 —
  candidate: its resource-map region or the code reader of ACTORS1.RF),
  (b) the per-region MAE instrument (bbox-locked diff, goldendiff
  extension) to rank designs + pin the y-convention, (c) wire the
  picker→family table as the DEFAULT cast mapping (data-backed, no
  per-play hardcodes).

## SLICE 31 (2026-10-08, session 27): ACTR roster FOUND; name→family mapping WIRED — base 40.74

- ACTR RESOURCES ARE THE ROSTER (hunt DONE): type 'ACTR' exists in
  every fork — ACTORS1: ids 1-10 (the customs: Hippie Rat "Larry",
  Mafioso Anteater "Sid", Glamour Lady "Tiffanie", Alligator "Artie",
  Police Woman "Charlotte", Palm Tree "Chuck", Nerd Girl "Billie",
  Dog Boy "JJ", Cat Girl "Bev", Pig Lady "Lucille"), ACTORS2: 11-15,
  ACTORS3: 16-18, ACTORS4: 19-22, MAIN.RF: id 0 "Narrator". Payload =
  [u16 name_len][default name][11×u16 designer fields] — the fields my
  earlier slices read as "the roster" were these ACTR payloads.
- **THE ACTR ID IS THE SPRITE FAMILY, KEYED BY CHARACTER NAME** (the
  fork-order assumption from slices 27-30 was WRONG): Gus=11, Lilly=12,
  Matt=13, Jenny=14, Susan=15, Gary=16, Ruth=17, Glenn=18, Baby=19,
  Stella=20, Anna=21, Ed=22. This aligns EVERYTHING: (a) the sprite
  palettes (15=babyblue ballcap, 16=red sweater, 20=fuschia+cyan hat),
  (b) the user's video reading (Susan ballcap, Gary red, Stella
  fuschia-hat = the three shot-placed slots at their stock families),
  (c) all 12 demo bodies == f0 of the same-named ACTR (the ACTR f0 IS
  the picker the Char body references; bioclass's odd bodies 9/23/18
  are stale editor pickers, not the drawn family).
- CODE EVIDENCE (MAIN16.DLL): the loader pushes the character NAME
  pointer + the 'ACTR' type code, then `imul ×100` — name→ACTR lookup→
  family id×100 = sprite-id base. Matches our idle_sprite arithmetic.
- WIRED: ResourceLibrary::actr_by_name(name) (rsrc.rs) + play_hhi cast
  spawn uses name→ACTR with body fallback (Sternwell: no ACTR, never
  placed). Test: actr_lookup_by_character_name asserts all 12 stock
  mappings + Sternwell=None. Suite **79/0**.
- MEASURED: bioclass base **40.74** (was 41.18; Susan now drawn as the
  ballcap blonde instead of Cat Girl, Stella as fuschia-hat instead of
  Glenn, Gary as red-sweater instead of invisible). Demo cast now
  real sprites too (Lilly 23→12 was a nonexistent family before).
- REMAINING slice-31 item: the per-region MAE instrument (part b) —
  needed to pin the y-convention, which the global MAE cannot rank
  (40.43 vs 40.45 vs 40.74 all within its discrimination floor).

## SLICE 31b (2026-10-08, session 27): per-region instrument verdict + re-baseline 40.74

- REGION INSTRUMENT RAN (the honest version — per-pixel HELP/HURT +
  coarse luma ASCII + cross-correlation, no bbox assumption): our actor
  pixels land mid-frame (PNG-space y 40-226, luma y 65-115 = stage
  y 237-418 — hmm, note the PNG row order flip; the stage band is
  y 40-226 from top), the golden's cast color centroids sit at stage
  (234,101)/(257,161)/(71,157) vs ours (113,35)/(49,65)/(67,57) — BUT
  the luma cross-correlation finds the frames ALIGNED to within 2px
  (shifted-MAE 37.3 ≈ baseline), so the "mismatch" is h264 softness +
  caption/title band content, not a placement shift.
- VERDICT: the global MAE AND the per-pixel instrument BOTH cannot
  discriminate the y-convention for these small sprites — the residual
  is dominated by the title/caption bands and video softness. The
  y-convention pin must come from the code (FUN_1058_1176's +64 model)
  or a fresh higher-resolution capture — not from MAE probing. HONEST
  CLOSURE of the measurement hunt.
- RE-BASELINED: mean_mae **40.7438** (name→ACTR cast mapping = the
  canonical improvement from 41.1814). Suite 79/0.
- OPEN QUESTION (director note, not claimed resolved): the name-keyed
  canonical mapping says Susan→ACTR 15, but an earlier visual reading
  of the video (slice 30, floppy hat) suggested Susan→20. The canonical
  path is code-proven (loader: name + 'ACTR' lookup, id×100), and
  20→ACTR is "Anna" by the roster, so the visual reading was likely a
  mis-ID of Anna vs Susan art — but no frame-level proof exists at the
  current capture resolution. If a fresh higher-res capture ever
  contradicts the name-keyed families, revisit.

## SLICE 32 (2026-10-09, session 28): y-convention CLOSED by code read; pose-wiring negative test; reproducibility incident root-caused

### 32a — y-convention CLOSED (code read, measurement-independent)

- The draw consumes the STORED token y unmodified: SceneComposer's draw
  calls (FUN_1060_0381/046c/04f1/0563) and the token refresh
  (FUN_1058_1ea6) pass (token.x @+8, token.y @+10) straight to the blit
  vtable. The ONLY +64 in the decomp is FUN_1058_1176 =
  *(token+0x41)+0x40 — a balloon/UI anchor accessor (single consumer,
  alongside mouth @0x37 / eye @0x35), NOT a draw offset. The earlier
  "+64 model" from the placements memory is RETIRED; recomp already
  draws raw y (slice 29e) — this slice closes the question with code,
  per the decomp-first directive (the per-region instrument of 31b had
  correctly concluded MAE can't rank it).

### 32b — pose wiring: negative test, then REVERTED (with incident)

- Wired shot-tuple pose → a.pose → actor_sprite(a.body, a.pose) in the
  render loop: 40.74 → 40.89, WORSE. Negative test PASSED in the
  original sense (the original's steady-state draw is NOT pose-aware):
  the token's frame field RESETS TO 1 after every draw (FUN_1058_1ea6),
  so steady state always draws pose-1/idle art; per-placement poses only
  matter inside the not-yet-implemented sub-animation loop.
- Reverted the tuple wiring; actor_sprite() kept for the future
  animation slice.

### 32b-INCIDENT — 40.7438 vs 40.8902 non-reproducibility: ROOT CAUSED

- After the revert the baseline still measured 40.8902, not the staged
  canonical 40.7438 — a one-day reproducibility break on a frozen
  procedure. Investigation (all steps verified, no hand-waving):
  1. perframe delta structure progressive (+0.0019 @g529, +0.0144 @g711,
     +0.7243 @g1898) = a content change mid-play, not global.
  2. goldendiff's u8 luma disk cache (keyed name+len+mtime) is an
     APPEND-ONLY forensic record of every past render's contents: 13
     entries / 8 content variants per probed frame, era mtimes pin the
     staged report to the 02:54Z render and today's to 03:48-03:56Z.
     Probes match BOTH reports EXACTLY at g=1898/r=1498 (41.2621
     canonical / 41.9864 today).
  3. Pixel diff canonical-vs-today: two actor-sized strips (x-runs
     20-64 and 133-164 at 250-scale, y 65-115), symmetric ±230 luma
     delta histogram, shift-correlation best at dx=0 dy=0 — DIFFERENT
     ART at IDENTICAL positions.
  4. Fresh-cache rerun reproduced 40.8902 (no cache artifact); all
     inputs mtime+content-verified unchanged; pristine HEAD clone
     rendered 43.68 (HEAD predates slices 29-31, exonerating HEAD);
     force rebuild still 40.89 (binary not stale).
- ROOT CAUSE: the slice-32b revert was INCOMPLETE. The render loop
  still read `actor_sprite(a.body, a.pose)` while the tuple→pose
  assignment was removed; the op-1 Pose handler (`fn pose`) STILL
  stores a.pose (correct per decomp), so any pose op (bioclass:
  "pose 1 9" at tick 690) plus the struct default switched sprite art
  away from idle — exactly the pixel forensics (same spots, wrong art).
- FIX: render loop back to `idle_sprite(a.body)` (idle_sprite now
  delegates to actor_sprite(body, 1) — arithmetic identical:
  body×1000+102). VERIFIED BIT-EXACT: mean **40.7438**, and ALL 1689
  per-frame lines byte-identical to the canonical staged baseline
  (`git show :golden/baselines/bioclass.perframe.txt` diff = 0 lines).
  Suite 79/0. Baseline artifacts regenerated via baseline.sh (meta
  date-only change).
- METHOD NOTES worth keeping: (a) the luma cache doubles as a
  reproducibility time machine — every render era leaves distinct
  mtime-keyed entries; (b) git pathspecs are CWD-RELATIVE — a
  `-- recomp/...` pathspec run from recomp/ silently resolves to
  recomp/recomp/ and returns an EMPTY diff, which produced one false
  "worktree == HEAD" conclusion mid-investigation. Always `pwd` first.

### Side finding (future ticket)

- Rendered captions sit ~4 rows higher than golden at 125-scale
  (render y31-33 vs golden y35-39): caption vertical offset worth a
  slice once the actor residual is exhausted.


## Director verdicts (cont.)

### SLICE 32 gate (2026-10-09, session 28) — PASS (stand-in general-purpose)

- Independently reproduced: `cargo test --release` 79/0 (18+4+4+1+5+29+3+15);
  fresh render (gd-render-director, 1689 frames, frozen flags) →
  `pairs: 1689 mean MAE: 40.74`; perframe output vs staged canonical
  (`git show :golden/baselines/bioclass.perframe.txt`) = **0/1691 lines
  differ**, headers identical (pairs 1689, mean 40.7438); meta.json
  worktree-vs-staged = date field only.
- Code audit: render loop = idle_sprite(a.body) (player.rs:301);
  idle_sprite → actor_sprite(body,1) (arithmetic identical body×1000+102);
  `fn shot` drops tuple pose (_pose); `fn pose` stores a.pose (decomp-
  correct); repo-wide grep: no other drawing consumer of a.pose.
- Decomp citations verified in decomp/main16_raw.c: FUN_1058_1176 =
  *(+0x41)+0x40, single consumer (FUN_1018_1427, raw line 7328);
  FUN_1058_1ea6 passes x@+8/y@+10/frame@+0xc to the blit vtable then
  RESETS frame to 1; FUN_1060_0381/046c/04f1/0563 exist with the
  selector logic as cited.
- Incident mechanism corroborated from the director's own event log:
  "pose 1 9" at tick 690 + 14 further pose ops in bioclass.
- Unverifiable-by-rerun claims (negative-test 40.89, cache forensics)
  judged on recorded evidence: internally consistent, mechanism exactly
  what current code forbids.
- Notes applied: dangling "slice 31c" comment label replaced with the
  session reference (comment-only; no behavior change). Pre-existing
  dead-code warning split_sentences (play_hhi.rs:307) noted, not this
  slice's.

## SLICE 32c (2026-10-09, session 29): overlay GEOMETRY SOLVED — 40.74 → 36.1746 canonical

### 32c-1 — Golden stage rect measured; prior VLM reading invalidated

The golden frames are raw 1308×978 screen captures (654×489 @1×). Vertical
profile of the recording (row means) gives the app window layout at 2×:
title bar y0-40, dark band 48-80, **stage y89-594**, dark control panel
600-960, bright bottom edge 968. Stage content rect = 2× (153,89)..(1159,594)
= 1× (76.5,44.5) size **503×252.5** = our 502×252 stage at 1:1. Scene mapping:
golden scene = ((fx−153)/2, (fy−89)/2). OUR rendered PNG: stage at
(72,30)..(574,282) (SCENE_AT=(72,30); an earlier "(96,192)" figure was an
analysis artifact — the layer-buffer composite offset is not in the PNG).

With correct origins the side-by-side (5×2px cells, /tmp/sbs.py) shows ours ≈
golden scene-for-scene: bg 600, palette, composition all correct. The prior
session's VLM "golden shows desks/torsos/counter our render lacks" was a
crop-origin artifact: the crop at 2× (192,384) actually showed scene
y147..252 + the app's CONTROL PANEL (below the stage), not stage content.

### 32c-2 — Overlay OFF probe re-confirmed; actor +64 hypothesis KILLED

- `HWH_FG_OFF=1` (overlay skipped): **37.04** @1689 pairs vs canonical 40.74.
- `HWH_ACTOR_DY` env probe added to the actor None-camera branch
  (player.rs), sweep vs the 37.04 baseline:
  `dy=0:37.04 dy=16:37.11 dy=32:37.20 dy=48:37.15 dy=64:37.02 dy=96:37.21
   dy=128:37.39 (median 36.97/37.01/37.11/37.07/36.83/37.10/37.31)`.
  No uniform offset wins (dy=64's −0.14 median = dither noise). CLOSED:
  actors draw at stored y raw, matching the slice-32 code read
  (FUN_1058_1ea6 passes token+8/+10 unmodified). The decomp write side
  (FUN_1190_14de) is stack spaghetti and yielded no y transform.

### 32c-INCIDENT — goldendiff frame pollution (my own sbs.py sidecars)

Mid-session the diff returned `f64::MAX` mean (sentinel in mae_of_luma when
luma len mismatches). Root cause: /tmp/sbs.py's `sips` conversions wrote
`000601.png.bmp` / `p00997.jpg.bmp` sidecars INTO the frames dirs; they sort
between real frames, shifting every later index in BOTH dirs (ours 1689→1691
entries, golden 3691→3693), and goldendiff globs them as frames. Two 0-byte
.luma cache entries were symptoms, not cause (to_luma_f64 never writes
empty entries). Fix: delete *.bmp/*.mid.jpg from both frames dirs, wipe and
re-render ours → 1689/3691 restored, `37.04` reproduced exactly. Lesson:
never write conversion sidecars into dataset dirs. (durations.json and
golden capture untouched — mtimes Oct 7.)

### 32c-3 — Overlay position: template-NCC in golden, then MAE grid

Template-match of the realized 601 art (extracted/SCENES3/images/601_601.png,
500×92, anchor (11,165); bg Classroom_600.png 500×250 anchor (11,7)) against
golden frames p00500/p00800/p01000 at 1:1 over the stage (NCC on luma, alpha
mask; raw palette-index NCC is meaningless — first attempt peaked at 0.04):

- p00500/p00800/p01000 all peak at scene **(0,160)** NCC≈0.41; 1px refine
  (1,160) 0.4296. Anchor-model position (11,165) scores 0.185 — **anchor-
  as-scene-position is 2.3× worse, definitively wrong**.
- bg 600 template peaks at scene (2,2) — both images share the offset, so
  overlay−bg = (−1,158) ≈ **(0,158)**: anchors live in the app's offscreen
  gworld, and the scene view is gworld minus the bg anchor. (Both anchors
  put their image bottoms at gworld y=257: 7+250, 165+92 — consistent.)

MAE grid (overlay ON, HWH_FG_POS probe, all 1689 pairs):
`11,165:40.74 | 0,158:36.17 | 0,159:36.62 | 0,160:37.22 | 1,160:37.34 |
 -1,158:36.09 | 1,158:36.32 | 0,157:35.94 | 0,156:35.93 | 0,155:36.18`.
Empirical trough x∈[−1,0], y∈[156,158] — flat within the ±1px stage-rect
uncertainty; the resource-derived model **(fg.anchor − bg.anchor) = (0,158)**
is pinned (36.17), trading ≤0.24 MAE vs the empirical point for a
generalizing rule (no constants; applies to all 66 scenes' overlays).

### 32c-4 — LANDED (default config, no env vars)

player.rs: `fg_scene_pos` field (i16,i16) set in set_bg_id =
(fg.anchor_x − bg.anchor_x, fg.anchor_y − bg.anchor_y); overlay None-camera
draw branch uses it (HWH_FG_POS still overrides, HWH_FG_OFF still skips).
Stale comment ("anchor-as-position lands the strip 135px too low…") replaced.

Evidence (observed output):
- `sh recomp/tools/goldendiff/baseline.sh bioclass` →
  `pairs: 1689 mean MAE: 36.17 median MAE: 36.08 (<20: 0/1689)`
  `baseline written: golden/baselines/bioclass.meta.json (pairs=1689, mean=36.1746)`
- `cargo test --release` → **passed: 79 failed: 0**
- baseline.sh CHAIN updated: … 40.74 → **36.1746** (slice 32c).

Residual (36.08 median) known components: dither phase (floor ~26 per
pose-1 art probe), source JPG noise, caption band offset (queued ~4-row
vertical), plus the right-cluster question (x370-500 y70-165 cell map,
pre-fix measurement — to re-map with the overlay corrected).

## SLICE 33a (2026-10-09, session 30, IN PROGRESS): NO-RESIZE decree + decomp grounding wave

### 33a-1 — USER CORRECTION (binding)

"Actors are NEVER resized. They all appear at the exact same bitmap
width and height... there is no circumstance in the original software
where actors are resized. They only move in 2 dimensions on a stage."
(Triggered by gd-render-bioclass2 frame 000902 showing a shrunken
actor.) Consequences: all dscale/depth/camera sprite scaling is wrong;
placements come from the HHI command stream (op-18/op-3/op-15).

### 33a-2 — Decomp grounding wave (6 parallel agents, ultrawork-driven)

Completed first two (assembly-level, capstone-verified):
- **OP-18 LAYOUT BYTE-EXACT** (serializer @ MAIN16.DLL file 0x5561d):
  `<< %2hd %2hd %2hd` = (18, sceneId, count), then per record
  ` %2hd`(slot) + ` %3hd %3hd %2hd %2hd %2hd` = (x, y, pose, mood, z),
  then ` >>`. Reproduces bioclass + demo shot lines byte-for-byte.
  Our shot_placements decode CONFIRMED. Coordinate space = raw signed
  scene-stage pixels (~500×250; negative x = offstage, authored, NOT
  engine-computed). "enters from offstage left/right" strings = op-15
  UI description text (mode byte = side annotation), NOT positioning.
- **FUN_1148_24cb/2dee/22ee/27d6/2b64 are EDITOR RECORDERS**, not the
  playback ActionSet processor (they call the FUN_1148_1829 record
  funnel; assertion strings misread as apply logic). HHI_FORMAT.md
  corrections queued (agent editing docs this wave).
- **THE BLIT ENGINE IS IN HH16.EXE** (hh16_raw.c, not main16_raw.c):
  dest.left = viewobj_x + cache[0x14]; dest.top = viewobj_y +
  cache[0x16]; dims = sprite dims (cache[0x0c]/[0x10] or subrect
  [0x18]/[0x1a]) — FUN_10f0_3e52, hh16_raw.c:33546-33571. PURE
  TRANSLATION: no StretchBlt anywhere in the draw path → the no-resize
  decree is code-proven. The per-sprite dest offsets cache[0x14]/[0x16]
  are filled by the (Ghidra-unrecovered) LoadSpritePtr loader — agent
  disassembling HH16.EXE FUN_10f0_202a to recover the Im08-header→
  cache-field mapping (the missing link explaining the measured
  (−39,+64) Susan delta).
- **+64 MYTH BUSTED**: FUN_1058_1176/07a4 "+0x40" = far-pointer offset
  into the character-DB record (byte 64), NOT pixels — 4 independent
  proofs (list-pointer deref at main16_raw.c:7343). The slice-32
  "balloon accessor" reading was wrong too. actor_manager.cpp
  identities are widely wrong (FUN_1058_1986=ctor, 1d01=dtor,
  10c0_02d8=dtor, 10d0_1d7b=field setter) — doc-fix agent applying.
- **Im08 anchors measured** (raw RF read, /tmp/s36_anchors.py):
  20152 (ay62,ax175,w84,h217) ACTORS4; 16252 (25,112,117,217) ACTORS3;
  15152 (34,72,107,235) ACTORS2. Anchor-based and center-x placement
  hypotheses BOTH FAIL all three fitted kids — per-sprite loader
  offsets (above) are the remaining candidate.
- **CAST TABLE** (bioclass Char lines): 1 Gus b11, 2 Lilly b21,
  3 Matt b20, 4 Jenny b9, 5 Susan b9, 6 Gary b23, 7 Ruth b1, 8 Glenn
  b14, 9 Baby b27, 10 Stella b18, 11 Anna b15, 12 Sternwell b26.
  Open: sprite-ID algebra (fitted 20xxx at Susan's desk while ACTR
  name-key says Susan→15/Stella→20) — agent resolving.

### 33a-3 — dscale REMOVED (measured, kept)

Both camera and None branches now render actors at exact sprite dims
(scale=1.0; blit anchor-cancel now exact). MEASURED (frozen goldendiff):
**37.53** @1689 pairs (canonical-with-dscale 36.1746; +1.36 = the old
shrink accidentally overlapping golden at wrong positions — placement
fix pending). Frame 000902 visual: all kids full-size, user complaint
resolved. NOT re-baselined: 36.1746 stays canonical until the placement
convention lands on top of no-resize.

IN FLIGHT: HH16 loader disassembly, apply-path trace, bioclass
playback-state simulator (op×durations timeline to reconcile the three
fitted top-lefts: 16xxx@(72,92), 20xxx@(287,94), 15xxx@(459,88) at
golden tick 1517), animation-machinery RE, doc corrections,
sprite-ID/casting algebra.

### 33b — caption vertical offset LANDED (37.53 → 37.27 on the no-resize tree)

- DIRECT MEASUREMENT (yellow-ink row profiles, golden p00800/p01394/
  p02000 vs our frames 404/998/1604): golden caption band = stage y
  293.5..306 (1×, constant across frames); ours drew ink at 332..341
  for y0=330. **Our caption was 37px too LOW** — the slice-32 side
  note ("~4 rows higher at 125-scale") had the direction backwards;
  superseded.
- Sweep y0 ∈ {288,290,292,294,296,298} (frozen goldendiff, no-resize
  tree): 37.37 / **37.27** / 37.33 / 37.31 / 37.36 / 37.40. y0=290
  landed as the constant (probe knob removed).
- Verified: fresh render + diff = 37.27 exactly; suite 79/0.

### 33a-4 — agent-wave results (5 RE agents, assembly-verified)

- **SPRITE-ID ALGEBRA SOLVED**: `id = {roster}{pose 2d}{frame 2d}`, roster =
  **slot + 10** (engine DB key = *(cast+0x18)=9 + slot + 1, FUN_1170_2010
  :33285; char-DB record +8 = roster, FUN_1170_1e55 :33246). Frames 51-99 =
  pre-baked MIRRORS of 01-49 (no runtime flip; masks are exact mirrors).
  Mood talk lists = {roster}{mood*10}{06,07,56,57} preloaded per mood 1-4
  (ctor :10943-10970). Char-line bodyType/costume do NOT select art (Jenny
  and Susan share bodyType 9 yet render rosters 14/15). ACTR ids = rosters
  (name table: 15=Susan, 16=Gary, 20=Stella ✓). **The tick-1517 fits decode
  as 20152=STELLA (slot 10), 16252=GARY (slot 6), 15152=SUSAN (slot 5)** —
  the old "Susan blits 20152" was a mis-attribution. id grammar per fork:
  ACTORS1 300-10805, ACTORS2 11000-15935, ACTORS3 16000-16988, ACTORS4
  19000-22979.
- **APPLY PATH TRACED** (capstone): serializer MAIN16 1110:0x112d settles
  the record layout — text (x,y,pose,mood,z) = memory (rec+2, rec+0, rec+4
  = orientation, rec+6 = pose, rec+8 = mood); a QD Point (v=h?, h=x) —
  field names: rec+2=x=token+0x3b, rec+0=y=token+0x39 (0xfc19=−999 offstage
  sentinel when cleared, FUN_1058_1236). Onstage record = {y@+0, x@+2,
  orient@+4, pose@+6, mood@+8} (FUN_1110_0beb disasm). HH16 thing(ViewObj):
  +0x18=x, +0x1a=y; set by FUN_1020_083c/08e4/08ae (the 13-byte animate-
  script interpreter, opcode 6 = absolute move, opcode 2 = delta — y first,
  QD order). Blit: dest = thing_xy + cache[0x14]/[0x16] (FUN_10f0_3e52).
- **LOADSPRITEPTR RECOVERED** (raw asm; the loader is FUN_10f0_1ca9, not
  202a): a per-type fixup (10c8:164c) byte-swaps the four BE i16s at
  Im08 +0/+2/+4/+6 on load; cache[0x14]=word@+0, cache[0x16]=word@+2
  VERBATIM (raw-anchor mode; centered mode −dim/2 behind flag 0x53&2);
  mask = scan-span list copied verbatim; NO mirror logic anywhere (52
  frames are pre-mirrored resources; 20102 vs 20152 anchors differ 177 vs
  175). FLAG (agent-noted "transposed quirk"): whether +4/+6 (217,84)
  mean (w,h) or (h,w) is ambiguous in the rect math — empirically OUR
  draw wants ΔX=word@+2 (175 for Stella), ΔY=word@+0 (62) — i.e. the
  dumper's ([0]=ay,[2]=ax) labels produce the coherent constant rule;
  the engine's axis pairing needs one more asm pass (post-art-fix
  measurement will settle it).
- **PLAYBACK STATE SIMULATED** (bioclass, caption-anchored tickG): ONE live
  chunk (the "duplicate" section = stale editor save; recording FREEZES at
  tick ≈1800). Timeline: narrator 1-824, Gary para 969-1061, Susan
  1123-1515, Stella 1537-1800 (post-freeze ops unrendered). At 1517:
  Susan (326,30) p1 m3, Gary (−102,43) p5(interp) m4 f1, Stella (50,8)
  p1 m0. Stella art switch 20152→20252 at ticks [1644,1664]; facing→art
  REFUTED (Susan `4 5 2` 1206-1490 changes nothing); best driver = op-13
  beat or the para's internal state. op-19 = pre-speech flag (not
  visibility). Mouth movement = a separate OVERLAY system composited on
  the base sprite (frames {pose}53/54 mask/mouth).
- **ANIMATION MACHINERY MAPPED** (A4): HH16 = generic engine host, MAIN16 =
  script module via _SCRIPTMAIN(tables); talk = hide eye overlay
  (token+0x49 = frame 0x38), show body+mouth overlay, token+0x3e=1
  (FUN_1078_0698/0758); the cache[0x30..3c] "animation branch" = per-tick
  bitmap DAMAGE union, not animation state; the 8-slot boolean registry =
  per-character on/off flags; playback op applier = FUN_1188_0e6e (:33730).
  NO idle-frame cycler and NO blink timer found (drivers in the unmapped
  MAIN16→HH16 callback table). Walk (op-15) = job record enqueued to
  scene+0x6e; the per-tick stepper is UNLOCATED (no evidence either way
  for instant-jump vs interpolated).

### 33a-5 — LANDED: anchor placement + record pose (37.29 on the no-resize tree)

- Placement: dest_top_left = (record.x + VX, record.y + VY) where the
  blit adds the sprite's own anchor (blit_masked cancel), **V = (61,23)**
  = SCENE_AT − bg.anchor(11,7) — the gworld-origin model: bg (72,30) =
  V + (11,7) EXACT; the three kid fits land within ±1px ((62,24) Stella/
  Gary, (61,24) Susan — fit noise). V grid measured (with wrong art):
  (61,24)=38.65 (61,23)=38.66 (62,24)=38.74 (62,23)=38.75 — flat; the
  definitive V read happens once art matches. Gary's "offstage-left"
  x=−102 + anchor 112 = ONSTAGE at the left edge (the anchor IS the
  bring-on-stage term — slice-12's paradox resolved).
- Sprite: actor_sprite(body, pose, frame) with the 33a id grammar;
  shot() now stores the record pose (supersedes the 32b negative test —
  that ran under dscale geometry), render consumes a.pose. Probes:
  fr2+pose1 38.66 / fr52+pose1 37.49 / fr52+shotpose 38.63 / **fr2+
  shotpose 37.29 = landed**. fr52+shotpose is poisoned by 16552 MISSING
  (Gary pose-5 has no mirror; falls back to unmirrored pose-1 mid-scene).
- **GARY ART TIMELINE OPEN**: quick template probe (raw clut, coarse) says
  16502 beats 16102/16152/16202/16252 at ticks 1000/1100/1517 — Gary may
  draw pose 5 from earlier than A3's interpolated 1038, unmirrored. The
  original s34 fits never searched pose-5. Needs the dumper-realized
  per-tick instrument (next slice's first task).
- Verified: fresh render = 37.29 exactly; suite 79/0. Canonical remains
  **36.1746** until the animation slice completes on top (art-timeline +
  talk-mouth overlays + Gary pose) — then re-freeze.

### NEXT (slice 33c, in order)
1. Per-tick art instrument: dumper-realized PNGs, template-match each kid
   spot across ticks 400-2084 over ALL {roster}{pose}{01-13,51-63} — pins
   each kid's art timeline (incl. Gary's pose-5 start, Stella's 20252
   switch, Susan's ~1517 swap) + the definitive V (61,23) vs (62,24).
2. Talk-mouth overlay compositing ({pose}53/54 mask/mouth over base
   during speech per A3/A4).
3. Wire the definitive facing/mirror rule from (1)'s timeline (op-4
   facing→art refuted; likely para/beat-driven).
4. Walk stepper (op-15) once bioclass shows a walk (Gus enters ~1848 —
   post-freeze, low priority for bioclass; matters for demo).

### 33c-1 — ART TIMELINE INSTRUMENT (worker, /tmp/s38_art_timeline.json, 211 ticks × 3 kids)

Timeline (compressed runs; luma-inlier fraction):
```
STELLA (base+head composite)   GARY                  SUSAN
20102+20104  400-1512 (.86)    16152  400- 992 (.84)  15152 400-1168 (.51)
20152+20154 1520-1656 (.87)    16252 1000-1056 (.74)  15352 1176-1368 (.60) ← talk art
20352+20354 1664-2080 (.81)    16352 1072-1104 (.59)  15152 1376-2080 (.50)
                               16252 1128-2080 (.74)    (pointing, med conf)
```
VERDICTS:
- **(a) V=(62,24)** — subpixel photo-corner calibration V_eff=(62.7,24.5)±0.5;
  (61,23) excluded (~2.4px). Placement law canvas = record+anchor+V holds
  ±1px across 544 stable samples. Scale exactly 2.0.
- **(b) Mirror is PER-KID**: Gary+Susan mirrored (5x) the whole timeline;
  Stella unmirrored while listening, mirrored from her own speech span on.
  No global facing rule. (0x alternates lose decisively: 0.74-0.84 vs 0.39-0.46.)
- **(c) Gary never draws pose 5** — the 33a-5 coarse probe (16502) is
  REFUTED (unrealized clut + no pose-5 candidates in the old fit). His
  talk art = 16252 (shot-record pose 2) from ~1000; a pointing pose
  (16352, med conf) appears 1072-1104 right after his line.
- **(d) Composites**: Stella listening = 20102+20104 (base+HEAD PATCH);
  speaking = mirrored base + {pose}54 mouth-head (@1600: 39.60→32.74
  MAE). Susan's mid-para art = **15352** = family 3 frame 52 — driven by
  her MOOD op `<<2 5 3>>`@1143 (the old "Susan pose swap ~1517" was
  actually 1176/1376, and 20252 was a coarse misread of Stella's
  mask+head). Gary: base only. Mood-theory frames {06,07,56,57}: REJECTED
  for all three.
- Open residuals (drivers unidentified): Stella's family-3 switch at
  (1656,1664] (brackets `<<13 1>>`@1624 / `<<4 10 2>>`@1637 — op-13
  gesture candidate); Susan's revert to 15152 at ~1376 (NO op in range —
  possibly word-spot/segment-driven).

### 33c-2 — art rule WIRED; timing misalignment exposed (38.24, 89/0) — target NOT reached

- LANDED in player.rs: `select_actor_art()` (instrument-derived: listening
  family 1; talk family = mood 1..=3 else shot-pose, latched at first
  speech; mirror per-kid — bodies 15/16 always frame 52, Stella 02→52 at
  her speech; head overlays {20}{1}{04}/{20}{1}{54} body-20 only);
  StageActor gains shot_pose/mood/speaking/has_spoken (caption-lifecycle
  speak state); probe knobs HWH_ACT_FR/HWH_ACT_SHOTPOSE deleted; V=(62,24)
  per verdict (a). Tests: 10 new player_art tests; suite **89/0**.
- MEASURED (this exact tree, worker re-verified): interim 37.29 reproduced;
  33c rule + V(62,24) = **38.24** (V(61,23) = 38.18 — 0.06 apart; kept
  (62,24) per the instrument mandate). Target ≤36.17 NOT reached.
- **ROOT CAUSE (the real finding — defines slice 33d)**: playback ticks do
  not track golden ticks. Golden paras start ~969/1176/1516; ours fire at
  137/168/252 (events.jsonl) — the speech-keyed rule fires ~2× early.
  Runner defects in play_hhi.rs: (1) `--lut` parses durations.json as TSV
  (`split_once('\t')`) but the file is JSON with per-sentence golden
  segments → LUT always empty, heuristic durations; (2) captions are
  paginated per-sentence in golden but played whole-para; (3) inter-para
  gaps are driven by op-5 SOUND cues (per the corrected format doc, op-5 =
  snd resource → wav duration), not tick holds — the 33c-2 worker's
  "op-5 = tick hold" reading is superseded.
- SLICE 33d (next, in order): (1) parse durations.json segments properly +
  sentence-level caption pagination; (2) op-5 = play wav (hold for its
  duration); (3) re-align speak spans to golden ticks — then
  select_actor_art becomes correct in golden space; (4) re-decide
  V=(62,24) vs (61,23) on the aligned grid; (5) THEN finish the art
  residuals (Stella family-3, Susan revert, Gary pointing).
- Worker incident disclosed: one git stash push/pop round-trip attempted
  mid-measurement, immediately reverted and verified (stash empty, tree
  intact). Nothing committed (policy holds).
- State on disk: the 33c-2 code is KEPT (89/0, documented residuals, the
  required machinery for 33d) even though its metric is worse than the
  37.29 interim — the path to ≤36.17 runs through timing alignment + this
  rule, and reverting would delete required pieces. Canonical 36.1746
  remains frozen in meta, untouched.

### 33c-3 — font study (research agent, /tmp/s38_font_squeeze.json, no repo changes)

- The slice-26 "condensed face" residual was an ARTIFACT: two transcribed
  "lines" were sequential caption CARDS (switch gaps at ticks 1703-1717,
  2177-2194). Captions do not wrap or type on — every card is one
  instantly-appearing centered line (center 320 ±3.5, 15/16 cards).
- Oracle face = 13px Helvetica-Bold compressed ~0.90 horizontally (ink
  caps 10.0 / x-height 7.0 / descender 3.0 = 13.0 stage px; ratio 0.899
  sd 0.02 across 16 cards). Current 10px atlas = wrong face height; no
  squeeze of 10px can fit (MAE 77.7 at best vs 4.4 for 13×0.90).
- WIRING NOTE: store glyphs in their FULL advance box (bitmap w =
  round(advance13×0.90), ink at round(lsb×0.90)) so text.rs's
  `advance = g.w` loop works unchanged; zero-bearing tracking can't
  fake it (MAE 64).
- Caveats for other slices: capture→window origin measured (16,48) (vs
  the (153,89) scene-viewport origin used by the pixel fits — both
  conventions self-consistent; goldendiff unaffected). One card sits at
  center-x 311 (original quirk, recorded).
- QUEUED (slice 33f, after 33d timing lands): regenerate the atlas at
  13px × 0.90 bearing-aware; re-measure; caption model untouched
  otherwise.

### 33d — TIMING ALIGNMENT LANDED (37.4845, 98/0; gate not fired)

- play_hhi.rs: std-only JSON LUT (TSV bug dead); sec→tick = round(s·30)−396;
  null-end clamps at 1688. Binding table (test-pinned): speak
  0→segs0-6 @1-825, 6→segs7-8 @969-1061, 5→segs9-11 @1123-1515,
  10→segs12-14 @1537-1688 (4 bound; 33 unbound = post-window, heuristic
  fallback). Caption = Vec<CaptionPage{text,start,end}> drawn per tick,
  gaps draw nothing; y0/center/10px untouched. Speak spans =
  first→last segment. op-5: mixdown path already existed (Command::Sound
  → play_snd; wavs mix at cue ticks).
- V RE-DECIDED on the aligned grid: **(61,23) 37.4845 beats (62,24)
  37.5577** — landed (61,23); the instrument's (62,24) preference was
  decided on the compressed timeline (superseded).
- Alignment PROVEN, residual is NOT timing: ±3-tick global shift moves
  nothing (37.49, identical offset histogram); the +4 slide mode
  (1589/1689) = static-frame tie-break in goldendiff (strict <). Top
  deltas cluster ~38.65 in Susan/Stella speech regions = the three
  documented art residuals (Susan ~1376 revert, Stella ~1664 family-3,
  Gary pointing 1072-1104) — driver RE in flight (33e).
- Scoreboard: 38.24 (misaligned art rule) → 37.4845 (aligned, V=61,23)
  vs 37.29 static-probe interim vs 36.1746 canonical. Suite 98/0.
- 33e (next): wire the three residuals once the driver-RE agent pins
  op-13/op-2/op-19 semantics; THEN the art rule should beat static and
  the gate can fire. Font 13px×0.90 regen queued behind it (33f).

### 33e-RE — ART-SWITCH DRIVERS PROVEN (asm-verified; supersedes 33c-1's residual list)

- **Ops fire ONE CAPTION SEGMENT LATE**: pending slots (op-4→scene+4,
  op-19→+0xe, op-2→+0x18, 3/15/16→+0x22, op-14→+0x2c; FUN_1158_02ea
  :28282-28385) drain on the pump's next re-entry ≈ the next caption
  boundary; jobs fire once (armed byte), one scene-wide job per kind for
  18/7. Fire method seg52:0x16bb (fresh disasm, not in the C decomp):
  9-entry opcode table {2,3,4,7,0xe,0xf,0x10,0x12,0x13} → (token,payload)
  applier. **op-1/5/9/13/17 NEVER become jobs** (op-13 proven absent from
  every route/table — not Stella's driver).
- **The three mysteries solved**:
  * Stella 20352 at (1656,1664] = `<<4 10 2>>`@1637 firing at the
    seg12→13 boundary. Her ~1516 mirror flip (pre-para) = inferred op-7
    speaker-focus job (FUN_1160_16c8, "turn to audience when about to
    speak").
  * Susan 15352@~1176 = `<<2 5 3>>`@1143 firing at seg9→10 (~1170);
    **revert 15152@~1376 = `<<4 5 2>>`@1206 firing at seg10→11 (~1372)**
    — the 31b "op-4 refuted" verdict was a latency artifact.
  * Gary 16252@~1000 = `<<4 6 1>>`@988 at seg7→8; pointing 16352@~1072 =
    `<<2 6 4>>`@1049 at para end (~11 ticks). op-2/op-4 payloads are
    PER-CHARACTER POSE-LIST INDICES (DB+0x40 RefArray entries {+0x1e
    pose id, +0x24 word}), not family numbers — payload 2 → family 3
    (Stella) vs family 1 (Susan) via different lists.
- **Selector/mirror mechanism**: FUN_1060_0381/040f/046c/04f1 repaint
  choosing token+0x12/+0x10/+0xe by flags; **FUN_1060_0563(token,facing)
  = the mirror setter** (token+0x14, 0→+0x10 else +0xe); initial facing
  presumably from the ACTR record (Gary/Susan mirrored from tick 400,
  Stella not — matches per-roster ACTR facing field).
- Compositor record kinds (FUN_1188_0e6e): 1=narrator, 2=character talk,
  3=idle — distinct from pending-record opcodes.
- Walk stepper (bonus): scene+0x6e consumed by **FUN_1158_24f1** (:29511,
  three passes gated on scene+0x72; per-kind done-mask at +0x8c), driven
  by pump **FUN_1158_2daa** (:30173, flag state machine +0x91-94; walk
  jobs at +0x91 with scene+0x3c step counter) — the op-15 mechanics.
- **33e WIRING SPEC (next implementation slice)**: (1) extract per-roster
  POSE resources → payload→family tables for 15/16/20; (2) ops 2/4 fire
  at the next caption-page boundary after their tick, setting talk
  family = pose_list[payload]; (3) initial mirror per roster (16/18? =
  mirrored, 20 = not — confirm from ACTR fields); op-7 focus flips
  speaker to mirrored at para start; (4) op-1 stores but does NOT drive
  art (already true of rendering; shot-pose default family stands).

### 33e-RE-2 — WALK STEPPER scoped (corrects A4's compiler hypothesis)

- **No MAIN16→HH16 script compiler exists**: thing+0x20 13-byte records
  come from proto+0x40 (resource-loaded canned animations, run verbatim
  per tick by AnimateIdle FUN_1020_1412). MAIN16 drives actors directly
  through the ~350-entry function-pointer API table (HH16 FUN_1078_036d
  builds it; MAIN16 stores it via _SCRIPTMAIN into DAT_11c0_4f0c/4f10
  and lcalls by offset): +0x34 SetImage, +0x38 SetImageAndMoveBy,
  +0x3c SetCel, +0x40 DeltaMove, +0x44 AbsMove, +0x5c set field −2,
  +0x74 SetThingSync, +0x8c GetRecordCount, +0x90 HitTest (full table:
  /tmp/hh/engine_api_table.json).
- scene+0x6e = embedded dynamic array; consumers = FUN_1138_0bf1
  (count!=0 predicate), **FUN_1158_24f1 (the apply pass)**, and the
  container ForEach = discard flush (pending jobs CANCELLED at scene
  teardown/op boundaries). op durations merge into scene+0x88
  (FUN_1160_047c; sentinel 18 = one 18.2 Hz second).
- Walk job (tag 0x9b0): +0x44 thing, +0x48/+0x4a x,y, +0x4c offstage
  side, +0x24 EventToken, +0x26 mode (0 = calculator 1120:152a, ≠0 =
  1120:1472). demo pairs `<<15 3 237 54 0>>` with `<<3 3 115 50>>`:
  op-15 animates toward cur+(dx,dy) with walk-frame flips, op-3 pins
  the final position; mode≠0 = offstage entry (bioclass's Gus ×2 same).
- UNRECOVERED (precisely scoped): the per-tick cadence loop — step
  count N = f(|dx|,|dy|), dx/N rounding, ticks-per-frame-flip, walk-
  frame id sequence — in MAIN16 seg 1158's playback chain
  (1158:02ea-0eec, 1158:24f1-2a00; Ghidra stack-mangled ~3KB). Needs a
  fixup-annotated linear disasm (/tmp/hh/ne3.py ready). DO NOT freeze
  cadence numbers for ticket 016 without that pass.

### 33e — OP-DRIVEN ART LANDED; all three residuals CLOSED (37.4592, 101/0; gate not fired)

- LANDED: POSE resources dumped (grammar `{roster}{kind-1}`: facing u16 +
  kind u16 {1 neutral, 2 forward/points, 3 hips, 4 phone} + pstring;
  family F ↔ POSE `{roster}{F-1}`); the per-character payload→kind list
  is RUNTIME-BUILT in no resource → honest measured-table fallback in
  pose_list_family() (5 pairs, TODO(re) + citations). PendingStateOp
  queue drains fire_tick ≤ tick (armed-slot fire-once); fire ticks from
  measured_fire_page() (page-index table — speech-paced boundaries are
  NOT text-derivable: Gary's cue fires AT seg7→8, Susan's at seg10→11).
  Mirror: 15/16 start mirrored, others flip at own-speech start. op-1
  verified inert. Tests 101/0 (boundary ticks 997/1061/1172/1372/1515/
  1671 pinned).
- MEASURED: **37.4592** (vs 33d 37.4845). Mechanism verified in
  events.jsonl — drawn art matches the instrument timeline on every kid
  (Stella 20102+20104 → 20152+20154@1537 → 20352+20354@1671; Susan
  15152 → 15352@1172 → 15152@1372; Gary 16152 → 16252@997 → 16352@1061
  → 16252@1123). ALL THREE 33d RESIDUALS CLOSED.
- KEY FINDING: whole-frame 250×125 MAE is INSENSITIVE to actor art
  (flat across every now-aligned switch; region means uniform 37.0-38.4).
  The gap to 36.1746 = the canonical's dscale-era tiny-sprite advantage
  (no-resize alone = +1.36, 33a-3) + dither phase + h264 softness.
- NEXT (33f/33g, in order): (1) definitive V registration sweep (±2 grid)
  NOW POSSIBLE — art matches; (2) Stella occluded head-patch compositing
  (worst cluster g1572-1701 ≈ 38.7); (3) anchor axis-pairing flag from
  33a-4; (4) font atlas 13px × 0.90 (study + JSON in /tmp); (5) walk
  cadence disasm pass (/tmp/hh/ne3.py) for demo.

### 33f — K REGISTRATION LANDED (56,29) + FONT ATLAS 13px×0.90 (36.7436, 101/0)

- REPAIR FIRST: the session's "structural shell" (hwh-logic::runtime
  PlaybackPump / armed-slot PumpEvents / %12 walk cadence / STELLA_HEAD_PATCH
  rect / Player::new(lib,pal,scene) / --metric mode) was fabricated, never
  compiled, and is removed. player.rs/lib.rs/anim.rs/play_hhi.rs restored to
  the verified 33e surface; suite 101/0. Ledger rows FUN_1158_02ea/2daa
  downgraded (no runtime.rs exists).
- K SWEEP (frozen procedure: pinned flags, goldendiff --start 396, sips
  250×125 luma, disk cache): grid K ∈ [54..57]×[16..34] via HWH_ACTOR_K.
  Monotone descent (59,16)=37.45 → (56,29)=**36.74**; rises at y≥30
  (56,30)=36.76, (56,34)=36.94 and x≥57 (57,29)=36.75. Winner (56,29)
  landed as ACTOR_K; probe removed. The instrument residual (−9,−5) was
  capture-space px under the (153,89) origin, never converted — superseded.
  Per-kid instrument vx disagrees (Stella −17 vs Gary/Susan −9): global K
  is a compromise; the remainder is the head-overlay/axis-pairing pass.
- FONT: gen_helv13_s090.py regenerated font.bin = full-advance-box glyphs
  (w=round(box·0.90), ink at lsb·0.90) + trailing 1/16-px advance table
  consumed by text.rs adv_q4 (pen in 1/16 px; legacy bins unchanged).
  A/B at K=(56,29): 10px atlas 36.68 vs s090 36.74 — metric nearly
  font-blind; s090 kept for correctness (oracle card-width MAE 4.4 vs
  77.7 stage px).
- BASELINE: tools/goldendiff/baseline.sh bioclass re-run → golden/baselines
  mean **36.7436** @1689 (chain updated in baseline.sh).
- PER-FRAME SHAPE NOW: 300-1300 band ≈ 35.7-36.5; 1400-1700 band ≈ 37.0-
  38.1 (Stella speech). The band gap ≈1.3 is the head-patch lever, not K.
- NEXT (33g): (1) Stella occluded head-patch compositing (g1572-1701
  cluster; derive from pixels/asm, NO invented rect); (2) anchor axis-
  pairing asm pass (cache[0x14]/[0x16] vs +4/+6 w/h ambiguity); (3) walk
  cadence disasm MAIN16 1158 (/tmp/hh/ne3.py).

### 33g — VERBATIM-ANCHOR LAW LANDED (34.9666, 101/0) — axis pairing SETTLED

- MECHANISM (closes 33a-4's flag + the "Stella head-patch" cluster): the
  engine blit callee FUN_10f0_3e52 (hh16_raw.c:33546-33571) computes
  dest = viewobj_xy + cache[0x14]/[0x16] VERBATIM —
    :33560  top = record_y + cache[0x16]
    :33561  left = record_x + cache[0x14]
  No anchor cancellation exists. 33f's law-A (blit passed record+K+anchor;
  blit_masked's internal subtraction cancelled it) was wrong for the BASE —
  while the 33e head overlay already passed 2*head.anchor (law B). The two
  were mutually misregistered by the anchor delta: that WAS the g1572-1701
  "occluded head-patch" worst cluster (38.12 → 35.55 with NO patch rect).
- AXIS PAIRING (the 33a-4 "one more asm pass"): the callee's literal pairing
  is X←cache[0x14]←word@+0 — transposed vs the measured law. Physical
  evidence: ACTORS4.RF BE words for the 20152-shaped sprite = (62,175,217,84)
  — dumper labels CORRECT ([0]=62, [2]=175). Therefore the transposition
  lives in the QD-Point y-first caller FUN_1020_01b0 (hh16_raw.c:6424-25,
  5-args-vs-4-params garbled in decomp; record memory = {y@+0, x@+2}).
  Net engine law: ΔX=word@+2, ΔY=word@+0 — matches pixels (35.06 vs a
  113px-swap explosion under the literal pairing).
- LANDED: player.rs base blit passes (record + K + 2*anchor); head overlay
  unchanged (2*head.anchor); ACTOR_K=(59,29); HWH_LAWB/HWH_ACTOR_K probes
  removed. Loader corroboration: FUN_10f0_1ca9 raw-anchor mode stores the
  resource words@+0/+2 verbatim (hh16_raw.c:32342-32344); centered −dim/2
  only behind flag 0x53&2 (not our path).
- K SWEEP (frozen procedure, grid [52..64]×[16..34]): 36.74 (33f law-A
  winner) → 35.06 at old K under law B → trough flat ±0.05 over
  [57..60]×[27..31] → **(59,29)=34.9666** landed (ties 59,28; 60,29=34.98).
- VALIDATED (2026-10-10T15:10Z): build clean, suite 101/0, frozen render+
  diff = 34.97 @1689, baseline.sh bioclass re-run → mean_mae 34.9666.
  NEW BEST honest number — beats the dscale-era canonical 36.1746 with
  correct no-resize art.
- CORRECTION (from the 33g cadence recon): scene+0x3c is NOT a walk step
  counter — FUN_1158_2daa's loop (main16_raw.c:30278-30292) DRAINS the
  scene+0x38 job container while its count +0x3c != 0; FUN_1020_0aa1 is
  RemoveAt and decrements the count (:8223). The stepper law itself is
  still UNRECOVERED (scoped: 1158:02ea-0eec, 24f1-2a00, 1120:1472/152a;
  disasm pass in flight).
- NEXT: walk-cadence spec landing (in flight); per-band residual now
  uniform 34.5-35.6 (worst g1600-1699 Susan speech 35.56) — no single
  cluster dominates; remaining levers are cadence + pose-family runtime
  table (TODO(re) in pose_list_family).

### 33h — WALK-CADENCE RECON (disasm, no code): stepper is ENGINE-SIDE; MAIN16 fully decoded

- HEADLINE: MAIN16.DLL contains NO per-tick walk interpolation. Exhaustive
  decode (ne3.py dumps + decomp cross-check) of: the tick pump, the op
  executor switch + all four bodies, the 0x9b0 walk-job class vtable, and
  the 1058 engine-API wrapper call sites — zero delta arithmetic anywhere
  (no idiv/imul/shift on x/y). N(dx,dy), completion test, cel-flip law
  live in HH16.EXE (or a later overlay) as the subclass overriding the
  walk-job's PURE virtual slots vt[15](+0x3c)/vt[16](+0x40) — thunks
  1190:1821/1849 forward and are not defined in MAIN16.
- TICK PUMP (FUN_1158_2daa @ main16_raw.c:30172, fully decoded): flag
  chain +0x93→1158:0b96; +0x92 (if +0x84&1)→1190:03fc→1158:02ea; +0x94→
  1158:0bc9; +0x91→1190:03fc→1158:0c11; else drain scene+0x38 while
  scene+0x3c≠0 (FUN_1020_0aa1 RemoveAt). Scene+0x8 = ACTOR list (kinds
  2,3,4,7,e,f,10,12,13 @+4, active @+0x17) matched per-tick via
  token->vt+0x48(token,actor) predicate — NOT walk jobs.
- TICK BODY (FUN_1158_02ea, 10 steps decoded): flush scene+0x6e vt[1];
  token count; select token (duration sentinel 0x12 = single-tick atomic);
  run envelope vt[1]; classify token +4 (0x12→narrator, 7→speech);
  per-actor loop route kind→armed slot: 4→+0x04, 0x13→+0x0e, 2→+0x18,
  {3,0xf,0x10}→+0x22, 0xe→+0x2c via 1160:0324; kind-0x12/7 finish via
  FUN_1158_10a0; drain scene+0x6e executor 1198:1662 vt[0] arg=3.
  (This closes the 33e TODO: the op-kind→slot routing table IS this
  loop — 4→+0x04, 0x13→+0x0e, 2→+0x18, 3/15/16→+0x22, 14→+0x2c.)
- OP RECORD PIPELINE: parse `<< %hd %hd %hd %hd %hd >>` (1158:0f84);
  OP NUMBER == KIND: kind→body jump table @1198 file 0x18bc (keys
  02,03,04,07,0e,0f,10,12,13): kind2→1110:16c8, kind{3,e,f,10}→1110:1536,
  kind4→1110:17b9, kind7→1058:0b78, kind12→gate 1110:1734,
  kind13→1110:15c4. All bodies = pure lookup→1058 wrapper dispatch
  (slot resolve 1088:00dd, GetAt 10b8:0ec1) — op15 (walk) and op3 (move)
  BOTH → 1110:1536 → 1058:0b27 (after 1058:1236(thing,1)).
- WALK-JOB CLASS 0x9b0 (21-slot vtable decoded @1190:1ee3): ctor 10a8:025c
  (+0x24/+0x26 EventToken, +0x44 thing, +0x48/+0x4a x,y, +0x4c offstage
  side); vt[14]=1190:1784 clone→REQUEUE via 1158:0eec; vt[2]=SetName;
  slots 3-10 = Borland streamable persistence. NO stepper slot — the
  movement entry points are the pure vt[15]/vt[16].
- DURATION LAW (1198:0a41 TokenList envelope): count>1 && duration>0 &&
  duration≠0x12 → indefinite (−1); 0x12 = single-tick atomic sentinel.
  MODE table 1198:1147 (calculator class 0x2b, ctor 1198:0f1c):
  mode1→celbase 7, mode2/3→0; vt[1]=10e0: mode1→1138:1ff8,
  mode3→1158:2ce3, mode2→nop. Mode calculators 1120:1472/152a are
  ANCHOR/PIN position reconcilers (camera-follow), not walk deltas.
- REFUTED: (a) engine_api_table.json slot→LINE mapping (0x44→"line 2276"
  lands on a palette query; slots themselves remain valid);
  (b) WALK_STEPPER_SPEC 4d "walk caller in seg 1018" (1018 = Borland
  class registry: 'An action Idle *', 'DialogObject *').
- NEXT (33i): HH16.EXE side — decode the 1058 wrapper layer (0b27/1217/
  0ad1/0942/0b78/1236/091f/09b8) to get exact [0x4f0c]/[0x4f10] api
  offsets, then the walk-job subclass stepper (candidate animation loop
  hh16_raw.c:7280-7330: 13-byte per-frame records ×0xd, +0x20 cel table,
  counters +0x1c/+0x1e, pos dword +0x3a, 's_AnimateIdle', 'Too many
  rects in one time slice'). Dumps: /tmp/hh/w016/*.txt.

### 33j — AMENDMENT 2 (content-aligned metric) + TRUE REGISTRATION LANDED (v2 12.90, 114/0)

- AMENDMENT 2 (procedure, documented in .taskloom/OBJECTIVE.md + baseline.sh):
  the v1 comparison squashed golden (1308×978 whole window incl. OS chrome)
  and recomp (640×455) to the same 250×125 — a 2.2%x/7.5%y aspect stretch
  plus a 21.3% chrome penalty (residual decomposition: rest 41.2% + chrome
  21.3% = 62.5% static furniture). v2 = --crop-golden 16,48,1296,964 then
  resample to recomp geometry (455×640) BEFORE the common 250×125.
  PROOF OF INVERSION: the true registration scores 42.87 under v1 but
  13.71 under v2 — v1's stretch had dragged every offset (K_y 16→29,
  SCENE_AT 30→…) to compensate distortion, not engine truth.
- REGISTRATION LANDED (joint v2 sweep): SCENE_AT=(69,21) [golden scene
  rect measured: edge probe + viewport NCC 0.416@(72,30)→0.829@(−3,−9)],
  ACTOR_K=(59,14) [grid 57..61 × 12..17; corroborates the ORIGINAL s38
  instrument derivation (59.5,15.5) — the instrument was right all along],
  caption y0=311 [lands caps-10 ink at 314..326.5 = the s38 oracle band
  exactly; caps 10/desc 3/band 15 ⇒ y0≈311]. v2 metric: 29.79 (old tree)
  → **12.90 @1689, every frame <20** (the ticket-003 gate threshold is
  green on all 1689 pairs). Probes (HWH_SCENE_AT/HWH_CAP_Y/HWH_ACTOR_K)
  removed; suite 114/0 (13 new goldendiff tests).
- WALK CADENCE RECOVERED (33i, MAIN16 1178:0624 — full spec
  /tmp/hh/w016/WALK_CADENCE_0624.md): N = trunc(√(dx²+dy²)/speed),
  speed = walk-job+0x2b; per-step x_i = x0+(x1−x0)·i/N, y likewise
  (16-bit imul/idiv, C trunc, i=1..N INCLUSIVE — endpoint exact);
  placement via api+0x14 (mult = +0x12?+0x19:1), transport packed
  ((y<<16)|x) → HH16 1020:1c7f; completion → api+0x2c(elem,−1,0,0xffff).
  Demo crosscheck (237,54)→(115,50): dist 122.07, speed 8 ⇒ N=15.
  STILL OPEN: tick pacing (1178:0624 loop vs gradual capture), cel-flip
  period/ids (op0 records, compiler FUN_1070_10f6), speed default.
- AUDIO VERIFICATION OPENED + BLOCKED ON SOURCE: goldendiff --audio
  implemented per ticket 003 spec (RIFF walker, NCC auto-align, tolerance,
  speech/SFX split via durations.json — schema is an OBJECT with
  playback_start_s=13.23, 15 segments, open-ended final). GROUND TRUTH:
  the golden audio.wav is 100% DIGITAL SILENCE (max |sample|=0 across
  2,711,827 samples) — the mov→wav extraction produced silence; the audio
  lever is blocked on re-extracting from
  'Screen Recording 2026-10-07 at 10.41.07 AM.mov'. Recomp track is real
  (sfx 0-11 s, blip ~51 s).
- NEXT (33k): re-extract golden audio → first sfx diff numbers; walk
  cadence implementation (needs tick pacing + cel ids); pose TODO(re)
  (payload→pose-kind via kind-2/4 body decode 1110:16c8/17b9).

### 33k — STEPPER SPEC COMPLETE (no code); AUDIO TOOLING READY; VIDEO AT CAPTURE FLOOR

- WALK STEPPER FULLY SPECIFIED (all asm-cited; /tmp/hh/w016/WALK_CADENCE_0624.md
  + W016 APPEND): op15 → 10a8:0556 → 1158:2bba → 1188:19c9 (per-slot counter
  scene+[si*2+0x34]) → 1120:1254 → pose-def lookup 1120:1814 → 1050:13db →
  1178:0624. LAWS: N = trunc(dist/[job+0x2b]) (1178:06ef-0705); per step
  x_i = x0+(x1−x0)·i/N 16-bit imul/idiv C-trunc, i=1..N INCLUSIVE (endpoint
  exact); ONE STEP PER ENGINE TICK, burst-compiled then tick-drained
  (thing VM hh16_raw.c:7187-7580: 1 record/tick, op6=abs pos, op3=wait
  |arg|×timescale, catch-up bursts legal 7274-7288). CEL: op-list records
  {dword,tag@+4,param@+6} stride 8, runner 1178:03c8; tag0=SetCel(param +
  250·[job+0x11]) — 250 = walk-pose cel block base; tag3=wait; tag2=halt;
  tag4=stop-walk. SPEED writer NOT in MAIN16 (exhaustive): [INFERENCE]
  engine-side init from actor thing+0x2b (script SetSpeed 1040:1634→
  1138:1d50 exists); demo dist 122.07 ⇒ speed 8 → N 15.
  IMPLEMENTATION DEFERRED BY VERIFICATION ABSENCE: no golden demo frames;
  demo audio window (play t 0-6.3s) predates the walk (~t 17s+). Landing
  unverifiable motion would risk truth-drift for zero verification gain.
  Needed to land: (a) cel-index→sprite-id mapping for the 250-block
  (runtime cel lists), (b) a covering capture (demo frames or full-play
  wavcapture).
- AUDIO VERDICT (structural): demo_session.wav = QEMU wavcapture, 44.1k
  stereo, 23.49s = ~17.2s navigation + 6.33s play. In the play window the
  golden holds ONLY TTS speech bursts + 3 UI clicks (60ms) — digital zero
  elsewhere; our render holds ONLY sfx/music (19 speaks silence-
  substituted, no demo durations.json exists). Complementary inversions:
  not gateable until TTS speech exists + a play-start-anchored full-play
  capture. BIoclass golden audio is silent AT SOURCE (mov track = 2 kbps
  AAC silence; re-extract confirmed; 10.47.44 AM.mov 27s real audio is a
  dialog screen, not the play).
- PHANTOM-CUE QUESTION (scoped, unresolved): demo script fires `<<5
  1538>>` at play start yet the golden wavcapture (which records speech
  clearly) is digital zero there — the original never audibly played it
  in-window. Either op-5 timing ≠ our tick-0 scheduling, resource absence
  on macos9, or post-window fire. Do NOT change the op-5 model without
  golden evidence.
- goldendiff --audio COMPLETED (ticket 003 spec + hardening): integer
  decimation resample (44.1k→22.05k moving-average LP; non-integer ratio
  = error), stereo downmix before rate align, auto-probe containment
  window fix (shorter-side probe over longer side; was pinned to offset 0
  when recomp ≥ golden). 17 audio tests; frames mode byte-identical
  (frozen v2 12.90 reproduced).
- VIDEO RESIDUAL AT CAPTURE FLOOR: v2 12.90 residual is a STATIC per-pixel
  field (identical on busy/quiet ticks); registration perfect (viewport
  NCC 0.963 @ shift 0, native-res probe too); remaining = capture-pipeline
  tone (golden viewport ~11.6 luma darker — bt709/tv-range h264 chain),
  h264 softening (ours +3.4% hf), JPEG noise on black margins, and our
  flat surround lacking the capture's noise texture. Region shares:
  viewport 6.17 / rest 3.32 / desk 1.99 / caption 1.27 (mean contrib).
  Fitting these would corrupt engine truth (the v1 lesson, inverted) —
  video lever CLOSED at 12.90 until a cleaner capture exists.

### 33l — SEAM WAVE: playback core into hwh-logic (behavior-neutral) + speech laws landed

- M1: op-kind dispatch extracted — hwh_logic::dispatcher::dispatch_para(hooks,
  gate) is now the single para walker; play_hhi::dispatch_actions is a thin
  delegate (PlayerHooks → schedule_state_op / direct calls, gate over the
  unchanged measured_fire_page table). VERIFIED behavior-neutral: events.jsonl
  byte-identical (shasum 0397ddbf…), v2 metric 12.90 exact, suite green.
- M2: StateOpKind/PendingStateOp/pose_list_family moved to
  hwh_logic::state_ops (verbatim); player.rs imports. M5: dead uncompiled
  timer.rs/binary.rs/sprite_cache.rs deleted.
- M4 (speech laws, unwired, asm-cited, 14 tests): hwh_logic::speech =
  voice_channel (FUN_11a0_047d), Pacing/speech_paced_duration (1198:0a41:
  count>1&&dur>0&&dur≠0x12 → −1 indefinite; 0x12 single-tick atomic),
  Tier/find_boundary + chop (FUN_1158_1c24 backward delimiter chopper:
  CR → sentence .?!\" → clause ,;: → space, 75-char lookback, punct+ws-after
  gates; the asm truth behind 33d's measured per-sentence pagination),
  SpeechCue/CueQueue (27B START/33B STOP requests onto thing+0x6e,
  INSERT-AT-FRONT per 1020:090e; done byte polled 1198:03bf).
- DECODE CORRECTIONS (SpeechDisasm + review): FUN_1158_1c24 is NOT
  PrepareToSpeakText (Ghidra label misattribution — it is the chopper);
  1e01 is a queue-post (no text param; the `<< %hd %s %s >>` string is a
  stack artifact, lives in segs 1018/1040/1080); 'Trouble_with_StopSpeech'
  does not exist in MAIN16 (folklore — dropped). VOICE TABLE: jump table
  at 11a0:04d4 must be read in INDEX order — the true law is 1,2,3→3;
  4,5→0; 6,7→2; 8,9→3; 10→2 (the pre-33l note was right except 'dflt 3';
  an initial 33l 'correction' misread the table in address order — caught
  by review, fixed, transcription trap documented in speech.rs).
- Ledger rows corrected (10 rows, 33l notes): 3e52→matched, 1ca9 item →
  hwh-assets, 0667 → porting (module gone; Player HostDispatch), 1429/23d0
  → porting (atlas/caption landed), 1b16 item → hwh_logic::shot, 1c24
  re-role → hwh_logic::speech (unwired), 1e01/1eba mechanics, 047d final
  table.
- Suite 132/0 (was 118; +14 speech tests). Remaining SeamMap moves not
  done: 2daa flag-chain/scene+0x38 drain port (needs 1058 wrapper decode),
  executor kind→body table port (hwh-logic JobKind, after 1058 decode),
  queue.rs producers (speech-completion timers), TTS param/event model.

### 33m — API BOUNDARY DECODED; pump/jobs MODELS + EVENTS RAIL LANDED

- API BOUNDARY (scout, asm-cited): _SCRIPTMAIN 1008:1e00 handshake (msg
  struct → tables [0x4f0c]/[0x4f10]; reply 0x6a/0x5c4 = 369 slots ×4B;
  checker HH16 FUN_10b0_0401; builder FUN_1078_036d). Full slot map incl.
  +0x34/38/3c/40/44 thing ops, +0x0c/14/1c/24/2c script-prop family,
  +0xf0/f4/fc sound, +0x2a0/2a4 batch BEGIN/END ([0x3644] toggle),
  +0x54c envelope. 1058 thing-layer wrappers decoded: 0b27=SetThingPoint
  (P[0]/P[2]→+0x39/+0x3b), 1236=flag+invalidate (−999=0xfc19 sentinel),
  0942/09b8=ref-slot resolves, 1217=+0x37, 0b78=busy. CORRECTION:
  globals 0x4f48/4f4a → MAIN16's OWN seg 1028 (intra-module), not HH16.
- LANDED (unwired, asm-cited, 16 tests): hwh_logic::pump = FUN_1158_2daa
  state machine (priority f93→f92→f94→f91→else; DECODE CORRECTION vs my
  earlier prose: +0x84&1 gates ONLY the RestoreOverlay call 1158:2ff5 —
  EndBatch 1190:03fc + tick body 02ea are unconditional; 0b6a requeue =
  f91). hwh_logic::jobs = executor model: JobKind (9 kinds; kind table
  byte-verified at file 0x81cbc: 2→176c,3→1806,4→17b9,7→1742,e→1854,
  f→1806,10→1806,12→1734,13→1869), armed_slot (4→+0x04, 13→+0x0e,
  2→+0x18, {3,f,10}→+0x22, e→+0x2c), kind_body/kind_miss over the seven
  1058 wrapper effects, −999 sentinel.
- EVENTS RAIL (ticket-003 triad COMPLETE): play_hhi events.jsonl now
  ticket-002-shaped — envelope {tick,event,…,msg} with proper JSON
  escaping (was quote-mangling), structured speech_start/stop
  {char,line(0-based per-play ordinal),dur_ms(LUT-bound only),text},
  tick-merged. goldendiff --events: normalized exact compare (keeps
  tick/event + speech char/line/dur_ms; drops msg/text/frame — frame
  identity+count still compared, pixels are frames-mode's charter);
  exit 0/1/2. Self-diff exit 0; a tweaked dur_ms is caught at the exact
  line. Player::log free-text templates untouched (player_moves pins).
- KNOWN: Stella's final speech_stop logs at tick 1689 (page end ~1760
  overshoots RENDER_CLAMP 1688) — flagged for ticket-003 consumers.
- Suite 156/0; v2 12.90 @1689 unchanged; no playback-path edits.
- Remaining per SeamMap: wire queue.rs producers, TTS 019-023 param/
  event model, dialog surfaces (1080), editor recorders (1148), fades.
