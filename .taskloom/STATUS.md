# STATUS.md — loop resume log

Updated: 2026-10-09 (session 29, iteration 24) — SLICE 32c DONE: overlay
GEOMETRY SOLVED — canonical **40.7438 → 36.1746** (re-baselined; suite
79/0). The chain: (1) golden stage rect measured in the raw 1308×978
captures (stage = 2× (153,89)..(1159,594) = our 502×252 at 1:1; scene =
((fx−153)/2,(fy−89)/2)) — the prior VLM "missing desks/torsos" reading
was a crop-origin artifact; (2) HWH_ACTOR_DY sweep dy∈{16..128} vs the
HWH_FG_OFF=1 37.04 baseline: NO offset wins → actor y is correct as
stored (matches the slice-32 code read; "+64" finally dead empirically);
(3) template-NCC of the realized 601 art in golden frames: true position
scene (0,160)±1, anchor-as-position scores 2.3× worse — anchors live in
the app's gworld; (4) MAE grid → pinned model **fg pos = fg.anchor −
bg.anchor** = (0,158) for 601 (36.17; empirical flat trough 156-157 =
stage-rect ±1 uncertainty; beats OFF 37.04). Landed as fg_scene_pos in
player.rs (default path, no env vars). INCIDENT fixed en route: my
sbs.py had written .bmp sidecars INTO both frames dirs → goldendiff
frame-index shift (f64::MAX sentinel mean); cleaned, 1689/3691 + 37.04
reproduced. Lesson: never write conversion sidecars into dataset dirs.
Residual re-mapped: all remaining clusters classified — outside-stage
chrome mismatch (frozen-procedure floor), Susan/Gus sprite regions (pose
art — queued slice), caption band (queued), dither phase (floor).

NEXT ACTION (slice 33): POSE sub-animation loop first (per-placement
poses only act inside FUN_1058_1ea6's reset-to-1 loop; actor_sprite()
is on disk), then caption ~4-row offset (render y31-33 vs golden
y35-39 at 125-scale), then op-4/16 facing + visibility states (log-only
stub today). Canonical 36.1746, work uncommitted for Mitch.

Previous: (session 28, iteration 23) — SLICE 32 DONE +
REPRODUCIBILITY INCIDENT ROOT-CAUSED: the 40.7438→40.8902 baseline break
was an INCOMPLETE slice-32b revert (render loop still read `a.pose` while
the tuple→pose wiring was removed; the op-1 Pose handler still stores
a.pose per decomp, so pose ops — bioclass "pose 1 9" @tick 690 — leaked
non-idle art into the steady state; pixel forensics: same positions,
different art, ±230 luma, dx=dy=0). Fixed: render loop back to
`idle_sprite(a.body)`; idle_sprite delegates to the new actor_sprite
(kept for the future animation slice). VERIFIED BIT-EXACT: mean
**40.7438**, ALL 1689 per-frame lines byte-identical to the canonical
staged baseline. Suite 79/0. Baseline artifacts regenerated (meta
date-only diff). Also CLOSED this slice: (a) y-convention by CODE read —
draw consumes stored y raw; FUN_1058_1176's +64 is a balloon/UI anchor
accessor, NOT a draw offset (the "+64 model" is retired everywhere);
(b) the luma-cache forensics method (append-only, mtime-keyed = a
reproducibility time machine); (c) the CWD-relative git pathspec trap
(`-- recomp/...` from recomp/ silently diffs nothing — always `pwd`).

Previous: (session 27, iteration 23) — SLICE 31 DONE (part a+c):
ACTR resources ARE the roster (all forks + MAIN.RF id 0 Narrator; payload
[u16 name_len][default name][11×u16 fields]); **ACTR id = sprite family
keyed by character name** (Gus 11, Lilly 12, Matt 13, Jenny 14, Susan 15,
Gary 16, Ruth 17, Glenn 18, Baby 19, Stella 20, Anna 21, Ed 22) — aligns
sprite palettes + user's video reading + all 12 demo bodies == same-named
ACTR f0. Wired ResourceLibrary::actr_by_name + play_hhi name→ACTR cast
spawn (body fallback); test asserts all 12 + Sternwell=None. Suite 79/0.
Base **40.7438** (was 41.1814), re-baselined. Part (b) VERDICT: the
per-pixel instrument + cross-correlation show frames aligned ≤2px — the
y-convention cannot be ranked by MAE (residual = title/caption bands +
video softness); pinned by code instead in slice 32a.
Previous: (session 27, iteration 22) — SLICES 29d+29e LANDED + director
PASS; canonical 41.1814; suite 78/0; y-convention OPEN; slice 30/31
pointers below.

SUPERSEDED NEXT ACTION (slice 31 — DONE this iteration; see header):
three items from ticket 016 slice 30: (a) the ACTORS1 roster hunt —
FOUND: ACTR resources in all forks; ACTR id = sprite family keyed by
character name (slice 31), (b) the per-region MAE instrument — RAN;
verdict: frames aligned ≤2px, y-convention not MAE-rankable (slice
31b), (c) picker→family default — WIRED: actr_by_name + name→ACTR cast
spawn, base 40.7438. The slice-30 picker table below is SUPERSEDED by
the ACTR name mapping (the ACTR id IS the family; the Char body is the
designer picker, matching the same-named ACTR's f0 for demo).
Previous: (session 26) — push 3ff696ed verified (suite 75/0; stale BLOCKED
cleaned); manual xref dead-ends at the vtable wall; PORT GAP logged: our
cast path is scaffolding, the real path = roster+token (slices 28-29b).

SUPERSEDED NEXT ACTION (slice 29 proper — DONE in session 27 via slices
29d/29e + director PASS; the picker→family question remains and is the
new slice-30 pointer at the top of this file): in
decomp/main16_raw.c, FUN_1158_24f1 (play loader, spans ~29506-30143) —
find the `Char: %hd %hd %s %hd %hd %hd %hd %hd %hd` scanf application
(above the defaultCharacter strings at ~30100; look for the template
symbol s_Char__hd_hd_s_hd_*_11c0_* x-refs or the 9-field arg stackup),
then trace WHERE each parsed field lands in the SettingsToken/char
object. QUESTION: bioclass Char bodies for slots 5/6 read 9/23 but the
engine renders designs 20/16 (probe-verified 41.91; slots 5,6 are the
ONLY visible cast). Find the field or transform producing 20/16.
Candidates already excluded: roster defaults (6/8), chunk bodies
(empty), op-4 state (no branch found). The settings-token APPLY
(mode-3 vtable creation, ~30118-30136) is the live suspect.
Previous: (session 24) — SLICE 29b probe matrix: visible cast = slots 5,6 ONLY (Lilly/Stella never placed; forcing them = baseline exactly). Targets slot-exact: 5→20, 6→16. Char(body,voice,pose)=roster f0/1/2 confirmed. Token read = the remaining source question. Canonical 43.6823; probe 41.91; suite 75/0. Previous: (session 23) — director PASS (26-29a); demo==stock / bioclass-overrides corollary (Susan/Gary/Lilly are the override targets; values 20/16/? await the token read = slice 29 proper). Ruth fixed; 14px atlas on disk. Canonical 43.6823; probe 41.91; suite 75/0. Previous: (session 22) — SLICE 29a: op-4 states {0,1,2} observed (Susan/Stella=2; candidate carrier, unproven); chunk bodies carry no cast data. Next = settings-token APPLY read (the design override). Previous: (session 21) — SLICE 28: fork rosters DECODED (stock-cast defaults; Anna 15 ✓ Matt 20 ✓); video cast = PLAY OVERRIDES via the settings-token path (slice 29 target: the design override field; values 5→20, 6→16 known). RE skills adopted (string-coverage + TODO(re)). Previous: (session 20) — SLICE 27: user's cast ID CONFIRMED by measurement (5→20, 6→16: MAE 43.68→**41.91**). Design-id rule hypothesis: fork_base + roster_idx (Gary 1→16 ✓ Ruth 2→17 ✓). Slice 28 = re-parse ACTORS2 roster, wire as default mapping. Previous: (session 19) — SLICE 26: oracle font size adopted (10px; measured 43.91@11 / 43.68@10 vs 44.43@14); canonical **43.6823** re-frozen. Condensation residual noted. Suite 75/0. Previous: (session 18) — SLICE 25: caption model decoded (single centered line at x=320; NO marquee — switch artifacts). Oracle font ≈10-11px vs our user-requested 14px (cert-pass item). MAE 44.4337; suite 75/0. Previous: (session 17) — SLICE 24: fg overlay mapped 1:1 → **44.4337** canonical (re-baselined); viewport visually mirrors the recording (desk composited over cast). Remaining: caption marquee, seat details. Suite 75/0. Previous: (session 16) — SLICE 23: characters built from SettingsTokens (FUN_1020_0aa1; mode-3 vtable creation; defaultCharacter fallbacks). Pose fill = settings-token consumer (slice 24: read 1020_0aa1). Suite 75/0; baseline 46.7934. Previous: (session 15) — SLICE 22: Char consumer localized to FUN_1158_24f1's char-load path (defaultCharacter strings, ~line 30100-30200). Slice 23 = read that branch for the pose-array fill. Suite 75/0; baseline 46.7934. Previous: (session 14) — SLICE 21: 10b8_0f0e = RefArray getter (annotation mislabel, LEARNINGS); poses come from a RefArray built at char setup. Slice 22 = the Char-consumer that fills it (pose_group field ↔ family ids). Suite 75/0; baseline 46.7934. Previous: (session 13) — SLICE 20: actor setup decoded; poses DESERIALIZED from the stream (FUN_10b8_0f0e loop → 18b2 append); sprite selection = deserialize FORMAT question. Slice 21 = read 10b8_0f0e's record layout. Suite 75/0; baseline 46.7934. Previous: (session 12) — SLICE 19: pose-list fns are wrappers (array-append); id arithmetic is in 18b2's caller = slice 20's read. Suite 75/0; baseline 46.7934. Previous: (session 11) — SLICE 18: proxy = GENERIC ResProxy (disp,id,type,addr — named by its own debug string); pose-id construction is in the pose-list fns (FUN_10d0_18b2 next; our idle_sprite {design}{pose}{frame} models the same scheme). Previous: (session 10) — SLICE 17: sprite-request contract = "%ld %ld %hd %hd" via dispatch+0x230 (ResProxy; error string 'Can t_get_popup_from_engine'); sprite cached at char +0x15/+0x17. Next: decode the 4 request fields vs ACTORS*.RF ids → pose selection. Previous: (session 9 end) — SLICE 16 seat side-by-side: PLACEMENT SOLVED (x exact, y within ±6 family); remaining delta = pose/sprite selection (standing idle vs desk-occluded seated) + fg-overlay ordering. Next: FUN_10d0_18b2/1968/1ae2 pose-expression lookup (the critical read). Previous: (session 9) — SLICE 15: y-convention code reference found (FUN_1058_1176: screen_y = stored_y + 64; op y values land on the video girl's top ±6px). Global MAE ties at this granularity (46.79/46.85/47.21) — seat-region side-by-side = slice 16's discriminator. Dispatch-table seam traced (host-written vtable). Previous: (session 8) — BREAKTHROUGH: decomp proves NO camera (zero scene-dim arithmetic in both binaries); fitted rect removed → MAE 56.14 → **46.30** (new best; canonical baseline 54.2436 superseded pending re-baseline). Placements: x verified (323 = video girl center-x); y-convention = the open question. Suite 75/0. Previous: (session 7) — SLICE 13b: draw path traced (14fb dispatcher; 66f0 render-list walk draws pre-computed rects — NO draw-time transform). The camera = the scene→screen math at RENDER-LIST INSERTION (next entry: insertion site / SceneObject::draw seg 1020). Fitted crop 370×185 = 2:1 = scene aspect (zoom window). Previous: (session 6) — SLICE 12: shot-op SHORT FORM decoded via cross-cue alignment: (op, scene, 1, charId, X, Y, enterDir, F, G); long form = head + 2×6 PlaceAt (Gary offstage-left -102, Susan 326,30). DIAGNOSTIC: Susan's x lands IN the video girl's range; the CAMERA (brute-force fit 89:12:459:197) is the blocker — decode scene→screen from HH16 seg 10a0 draw path = slice 13. Reverted to 56.14-era state (measured 56.32 under camera-mapped render). Previous: (session 5b) — SLICE 11: template↔op arity table verified (ops 5/16/3/15/9/17 all exact); PROOF BY ORACLE: excess fields are NOT dropped (else bioclass would show arcade) → continuation-loop confirmed as the mechanism; group semantics = slice 12. Previous: (session 5) — USER: RE-grounded method = DEFAULT. SLICE 9: op-18 = entrance/exit EventToken family; 5-field template + BARE CONTINUATION forms (`%hd %hd %hd %hd %hd`) = multi-token cue reads. Next: EventToken scan loop (seg 10a8/1148 around FUN_10a0_1884 callers) → implement entrance semantics. Previous: (session 4b) — slice 8: ParaToken ctor inconclusive (vtable indirection); ISO gone from disk; next lead = seg-11b0 scanner functions. Previous: (session 4) — USER DIRECTIVE: decomp-first, never brute-force (memory saved). SLICE 7: complete scanf-template inventory extracted from MAIN16.DLL (max 5 fields/cue); PlaceAt chain = pure field writes (no transform); next = FUN_1158_02ea scanner read (applies templates, defines skip). Previous: (session 3, end) — font 14px+wrap shipped; cast mechanism decoded (ticket 016 slice 3)

- TICKET-031 DONE (user bug): font rebuilt from helvetica-12-bold.otf@12
  (uniform baseline band — the garble was per-glyph tight-crop + top-aligned
  draw), advance w+1→w, caption color target (190,195,80). Re-baseline:
  54.2436 @1689 (procedure unchanged). Suite 75/0.
- TICKET-016 slice 2: probe REFRAMED — body 9 is a different character;
  video girl is SEATED. Next: sitting pose via Char pose_group?, position
  double-flip (move_to stores screen-y, render re-flips), scale ramp input
  (view depth not screen y). See ticket for the ordered list.

## Commit policy (resolved)

The Mimosa security hook gates THIS agent's shell calls (commit-block on the
pre-existing goldencap/font_extract findings; even fully-literal rewrites of
`extract_editor_specimen.py` are write-blocked — the scanner rejects any
`open(<variable>, ...)`). Mitch commits from his own terminal, where the hook
does not exist (proven: his `0eef8279 "oct 7 work"` push). POLICY: the loop
keeps all work staged in the working tree; Mitch sweeps commits periodically.
BLOCKED file removed — the loop is NOT blocked, it just doesn't own git commits.

Note: 0eef8279 captured only .taskloom + .mimosa; the ticket-015 work was
lost from the tree (stash cycle) and was RECOVERED this session: stash
ebe4ffe8 (unreachable commit) restored lib.rs/player.rs/tickets-015; anim.rs
and tickets/030 were rewritten from session context. Verification:
`cargo test --workspace` → 71 passed / 0 failed (post-recovery, observed).

## State (end of session 2)

- **TICKET-015 DONE**: stand-in director PASS on re-verify (FAIL→fix→PASS;
  both verdicts recorded in the ticket). 75 tests / 0 failed. Board counts
  updated.
- **TICKET-030 done pending gate**: goldendiff --cache (u8 luma, disk,
  name+len+mtime keyed) + baseline.sh (pinned flags). Bit-stability PROVEN:
  run1 = run2 = 54.4996 @1689 pairs; cached run 51.8s (< 60s AC). Artifacts
  committed (force-added past the golden/ gitignore). OBJECTIVE AMENDMENT 1
  records the supersession of the unreproducible 39.6.
- **TICKET-016 slice 1**: Char body_type ≠ sprite family (proven); contact
  sheet built; --force-body char:body shipped; probe: Susan 9→54.50,
  21→53.95, 20→53.67, 12→53.67 (tie). Next: aligned seat-crop tie-break.
- Director fallback in force: taskloom:director model unavailable →
  general-purpose stand-in with the role definition (per taskloom SS5);
  030's gate + 016's gates still to be dispatched the same way.

## State (superseded detail)

- Ticket 015 (animation records, re-scoped) — code on disk, 71 tests green,
  evidence complete in tickets/015-animation-records.md (incl. A/B
  pixel-identity proof vs the stash render). Status: review → director gate.
- Ticket 030 (goldendifd frozen baseline) — ticket written; not started.
- Next: 030, then 016 (Susan sprite-family probe = the MAE-mover).
- Baseline-drift suspects recorded in tickets/030 (camera 102:2:458:250 vs
  89:12:459:197; lost 1648-frame session; ad-hoc preconvert).

## Build/test commands (verified this session)

```bash
cd recomp && cargo test --workspace        # 71 passed, 0 failed
cd recomp && cargo run --release -p hwh-app --bin play_hhi -- \
  ../bioclass.hhi /tmp/bio-recomp --fps 30 --bg 600 --camera 89:12:459:197 \
  --font ../golden/macos9/sessions/original-bioclass/font/font.bin \
  --lut ../golden/macos9/sessions/original-bioclass/durations.json
#  -> 1689 frames; goldendiff raw path (~6 min, sips/jpg):
./recomp/target/release/goldendiff /tmp/bio-recomp/frames \
  golden/macos9/sessions/original-bioclass/frames --start 396
```

## Loop mechanics reminder

Director gate per ticket (taskloom:director subagent). Evidence into the
ticket + CHANGELOG only after commands run green. STATUS updated at every
transition so a cold successor can continue.
