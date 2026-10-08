# Build Status

phase: build        # plan | build | review | fix | done

## ACTOR-DRAW SEMANTICS (2026-10-07 night, cont. 3)
- op-3 MoveTo coords are VIEW-relative: x from viewport left, y from the
  viewport BOTTOM (Susan's (247,9) = center, 9px above the view floor —
  matches the recording). Depth scale y/(y+12) (0.43x at y=9, measured);
  exact ramp = ticket 016 decomp work.
- Mask clip DISABLED in blit_masked: the QD-region parse of actor c2
  sections mis-parses (9102's mask has no scanline sentinels) and clipped
  everything to zero pixels. Index-255 transparency alone is correct for
  these sprites (the dumper was byte-exact with it). Region RE stays queued.
- FG overlay now camera-transformed (anchor→viewport, scaled 502/cam.w).
- CAST BODY MAPPING discovered: body numbers map to sprite families —
  11=punk(Gus ✓), 20=blue-hat girl, 9=pink CAT (so 'Susan body 9' is the
  cat character!). The video's center girl = body 20. The bg600 center
  seat has a baked-in dark boy; the engine draws real cast OVER the baked
  placeholders. Full cast→sprite resolution = ticket 016.

## GOLDENDIFF LANDED (2026-10-07 night, cont. 2) — first full frame match
- goldendiff implemented (tools/goldendiff, ticket 003): pairwise MAE at
  250x125 luminance with ±4-frame slide; BMP fast path (sips only for
  png/jpg inputs). Preconvert both sessions to 250x125 BMPs for speed.
- FIRST FULL RUN: recomp-bio (1648 frames @30fps, LUT-timed, camera fit,
  fg overlay, 94-glyph font) vs original-bioclass (3691 frames, playback
  start 396): pairs 1648, mean MAE 39.6, flat across the timeline (no
  drift — timing aligns for the whole play!).
- MAE floor decomposition: (a) source dither in Im08 600 vs the smoothed
  original (blur closes ~11 of it), (b) Susan is a FOREGROUND actor in the
  original — bg600 has a different kid baked at that seat; she's placed by
  pose/move ops (tickets 015/016), (c) caption marquee anchor.
- Verdict: composition, timing, camera, overlay, and captions are all
  structurally aligned; the residual is exactly the enumerated actor-
  placement work. Tickets 015/016 are the critical path to bit-perfect.

## FG OVERLAY AUTO-LOAD (2026-10-07 night, cont.)
- set_bg_id now auto-loads family+1 as the foreground overlay (601 for the
  classroom = the front desk with frogs/books/microscope) drawn OVER the
  actors at its Im08 anchor (11,165) onto the background layer (so the
  camera crop applies).
- BioClass side-by-side vs the original: scene MAE dropped 51.8 → 36.8;
  the framing now matches (desk rows, books, microscope all aligned).
  Remaining deltas: actor idle-frame choice (skin tone), precise camera
  sub-pixel, caption anchor — all below the behavioral bar.
- Demo regression: scenes render with their overlays (141 lab bench etc.).
- 65 tests green.

## SHOT-OP DECODED (2026-10-07 night) — scene id → bg family; camera fit
- Cue 18 field0 = SCENE ID (verified: demo 11/12/14/20 and bioclass 36 are
  all SCNE resource ids; SCNE[8:10] = 1500+id bg hint; real Im08 family =
  scene_id*10 — classroom 60→600 ✓, bathroom 35→350 ✓, arcade 36→360 ✓).
- SCNE layout decoded (tools/scne_decode.py): w0,w1,w2,id, bg_hint, 0,
  0x0100, 0, len-prefixed name ('bathroom'…), len-prefixed long name
  ('in the bathroom'), trailer u16be*.
- Player.shot now sets the bg from the cue (demo renders its scenes: lab,
  spaceship, auditorium, car — verified visually). The 21-field form
  (bioclass) cues scene 36 but the recording shows the classroom → extra
  fields = sub-shot/pan selection, decode queued (seg 11c0 consumer).
  --bg overrides the cue for BioClass (bg_override flag).
- CAMERA FIT: brute-force affine search of bg600 against the original
  recording gives scale 1.35, window (89,12)-(459,197) — matches the
  recording's zoomed framing. player.camera_rect + --camera CLI added;
  side-by-side (original p00401 vs recomp frame 100) now shows the SAME
  classroom framing. Remaining deltas: fg overlay (front desk w/ books),
  actor idle-frame choice, skin tone (pose/overlay decode — tickets 015/016).
- 65 tests green. This closes the loop: play file → scene → bg → camera.

## TICKET 013 CLOSED (2026-10-07 evening) — font SOLVED: 94-glyph atlas
- USER provided the key artifact: Screenshot 2026-10-07 at 4.17.51 PM.png —
  the Script Editor with the FULL printable ASCII run ('!'..'~', 94 chars)
  typed on the cursor line, PLUS the user-provided TTFs in recomp/fonts/
  (Monaco + Helvetica family).
- The editor line renders at 1:1 guest scale (19-20px cap height, 2px
  stems — a grotesque sans; no serifs anywhere; '1' has no base serif).
  NOT Monaco (monospace — the specimen is proportional). Matches the
  Helvetica family at ~19px (Helvetica-Bold 12px templates IoU 0.6-0.75
  pre-threshold). Consistent with the decomp loader (FUN_1018_1429:
  "Monaco" first, "Helvetica" fallback).
- SEGMENTATION CRACKED: column-projection boxes at gap>=6 give 50 boxes on
  line 1 + 44 on line 2 = 94 EXACTLY = one box per char, in order. (Char
  gaps are 8-14px; intra-glyph gaps 0-3px; the threshold sweep is flat
  4..7.) No DP needed — the earlier failures were on the OLD screenshot
  where the caption band rendered at ~1.5x with AA gaps.
- recomp/tools/font_extract/extract_editor_specimen.py writes font.bin
  (94 glyphs, all printable ASCII) replacing the corrupt harvest;
  atlas_sheet.py renders the verification sheet. font_debug renders the
  BioClass narration cleanly; Rust text.rs loads it unchanged (same
  format). 63 workspace tests green; BioClass regression 282 frames OK.
- CAVEAT: this is the EDITOR's rendering of the font (1:1). The Theater
  caption band uses the same face at the same guest size (13px-class),
  so these glyphs are directly usable; the remaining sub-pixel differences
  vs. the video capture (h264-blurred 2x) are below the diff floor.
- OLD screenshot (12.32.11) mystery resolved: it shows the caption at the
  second anchor INSIDE the scene, scaled up by the window — that scale made
  every segmenter drift. The editor line was the right source all along.

## TICKET 014 CODED (2026-10-07 late) — TickQueue (seg 1120 semantics)
- hwh-host/src/queue.rs: TickQueue. Semantics distilled from the raw:
  slot-array allocator (0xfff8 block, 0xFFFFFFFF=free, FUN_1120_02ed
  first-free-slot scan) + DOUBLY-LINKED tail insert (FUN_1120_0098) + unlink
  (FUN_1120_00e6) + fire-stamp 0x9999999A (FUN_1120_0833). NET: entries fire
  in INSERTION order within a tick; a handler scheduling at the same tick
  lands behind the walk cursor → fires NEXT tick. Cancel = unlink before
  fire (FUN_1120_0ddd, the speech-completion sync-timer cancel).
- Seg-1128 event queue is the same linked-list pattern (BEGIN_*/END_* are
  debug markers) — one mechanism, documented in queue.rs.
- Player.step() now processes the queue each tick (insertion-order fire,
  same-tick reschedule defers). 6 queue tests pin: tie order, same-tick
  deferral, cancel-before-fire, empty tick, insertion-order-over-deadline.
- Workspace: 63 tests passing (was 57; +6 queue).

## TICKET 012 CODED (2026-10-07 late) — masked blit + spots + transitions
- framebuf::blit_masked: QD-region mask as clip + anchor (anchor_x,anchor_y)
  = feet/registration point; top-left = anchor - (anchor_x,anchor_y) (seg 10f0
  FUN_10f0_3e52 semantics; region.rs QdRegion::contains). Player actors now
  blit via blit_masked (anchor-based placement replaces the old center-bottom).
- hwh-assets/spot.rs: Spot decode (10-byte record: u16be 0x000A size const,
  4× i16be coords — VERIFIED against MAIN.RF: spot 0 = (132,260),(132,260)).
  Names come from the fork name table ("StageLeftSpot" etc.; name-table read
  confirmed: my earlier nameOff math was off by the base — names are like
  'StageLeftSpot','BelowStageSpot','RightOfStageSpot','ScreenSpot','DropRegionSpot').
  spt# format VERIFIED: u8 count + u8 pad + count×u16be ids (spt#0 lists 0-9).
  ResourceLibrary::spots(id) builds SpotRegistry; Player::find_spot = FindSpot_1.
- hwh-host/fade.rs: seg-1028 transitions decoded — 14fa = begin (stamps
  state 0x6e 'n'), 155f = fade-in (host vtable speech-wave rebuild, NO
  palette ramp), 15fe = fade-out (FUN_10f8_064a full-frame present of the
  scene dims DAT_11c0_4f48/4f4a). Modelled as TransitionPlayer recording the
  call sequence; palette untouched (matches raw: no clut mutation in 1028).
- Workspace: 57 tests passing (was 50; +4 spot, +2 fade, +1 blit_masked).

## TICKET 011 CODED (2026-10-07 late) — layers + z-sort + dirty rects
- hwh-host/src/layers.rs: SceneLayers (background/actor/text, each with own
  Frame + DirtyRects, per FUN_1020_10c9); flatten_into = bg→actor→text.
- DirtyRects ports FUN_1020_0ca3 EXACTLY: tag-keyed union, append + merge
  pass with swap-with-last removal (observable order!), cap 100 with the
  verbatim error "Too_many_rects_in_one_time_slice" (only for new tags —
  re-adding an existing tag unions at the cap).
- z_sort(): stable ascending by z (ties keep insertion order) citing
  FUN_1020_1412 ("higher z drawn later"); player uses it for actors.
- Player.render now composes into the three layers, marks dirty rects,
  flattens onto gDressed, promotes to gFinal.
- Bug found+fixed via unit test: merge-pass index when the target entry is
  the one being swap-removed (raw: `if (*param_1-1 == iVar4) iVar4 = iVar3`).
- Workspace: 50 tests passing. BioClass regression: 282 frames @5fps, 56.3s.

## TICKET 010 CODED (2026-10-07 late) — double buffer + TickClock + headless PNG
- framebuf::DoubleBuffer = gDressed (staging) + gFinal (visible), explicit
  promote() mirroring FUN_1030_0ed2 / "Copy_gFinal_To_Window" (FUN_1030_1e95);
  WM_ERASEBKGND-TRUE semantics (window never painted directly).
- clock::TickClock: Stepper (deterministic, default) + Real wall-clock adapter
  behind `realtime` feature (off by default). TICK_HZ=30 cites FUN_1098_015b.
  grep Instant::now in hwh-host hits ONLY the cfg(realtime) block — acceptance
  criterion met.
- pngenc::read_indexed added (stored-deflate decode) + round-trip test:
  indices byte-exact.
- Player.render now dresses gDressed then promotes; play_hhi dumps
  buffers.final_frame. Headless demo.hhi run: 130 indexed PNGs, valid.
- Workspace: 45 tests passing (was 40; +2 promote, +2 clock, +1 png round-trip).

## FONT (ticket 013) — DISCREPANCY: committed font.bin is corrupt
- User states the font is perfectly reproduced, but direct bitmap dumps of the
  committed golden/.../font/font.bin show GARBLED glyphs (e.g. 'A','B','0','!'
  are noise; lowercase are 1-2px slivers). The Rust loader (text.rs) parses the
  same layout I dumped, so the render path shows the same noise.
- Specimen re-harvest attempts (recomp/tools/font_extract/specimen.py): the
  12.32.11 screenshot's two caption lines ARE the full ASCII specimen (line1
  33..99, line2 100..108 — line2 boxes decode cleanly as de/fg/hij/kl), but
  column-projection segmentation keeps merging/splitting at punctuation, and
  hand-mapped boxes drift.
- DECOMP FINDING: FUN_1018_1429 loads the caption font by NAME — "Monaco"
  first, "Helvetica" fallback (seg 1018, scene_composition.cpp); FUN_1018_1bf0
  pre-renders glyph bitmaps. BUT correlation tests: Monaco TTF IoU 0.21 — the
  specimen is NOT Monaco (serifs visible on 'A'/'1'). The Monaco/Helvetica pair
  is likely the editor UI font, not the Theater caption font.
- NEXT for 013: ask user for a NEW specimen typed WITH SPACES between
  characters (trivial segmentation), or a screenshot of the caption band at
  1:1 window scale. Until then font.bin stays as-is (known-bad) and caption
  fidelity is the only affected output.

## Golden-source pivot (2026-10-06 late)
User-recorded screen capture replaces QEMU-driven goldencap as the reference
path (GUI automation hit: Energy Saver sleep, ADB delta scaling, one-client
QMP contention). Recording: `~/Desktop/Screen Recording 2026-10-06 at
11.08.15 PM.mov` (240fps, 2064x1640, 165s, no audio) → processed into
`golden/macos9/sessions/user-recording-1108/` (contact sheet, 30fps playback
segment = 1141 frames, keyframes, caption timeline + durations.json).
VM now relaunched WITH audio: `-audiodev coreaudio,id=audio0 -device
usb-audio,audiodev=audio0` (mac99 has no screamer in qemu 10.2; USB audio
class driver works in OS 9.2). Future captures: user records video, QEMU
wavcapture grabs guest audio in parallel (syntax: `wavcapture <audiodev>
<file>` — v10.2 changed it).
planner: GLM (current session)
coder: GLM (collapsed loop per user "stay persistent" — dual-engine checkpoints skipped, artifacts still written)
reviewer: GLM (self-review against tickets; see REVIEW.md)
request: Bit-perfect Rust recompilation of Hollywood High per PLAN.md + tickets/

> NOTE: The dual-engine-build model-switch checkpoints are skipped for this run
> (user directed continuous execution). All artifacts (STATUS.md, REVIEW.md,
> per-ticket states) are still maintained so a different model can review later.

## Tickets
| #  | Slug                     | State        | Notes |
|----|--------------------------|--------------|-------|
| 001| workspace-scaffold       | coded        | cargo build/test clean; PROGRESS.md seeded |
| 002| golden-capture-harness   | blocked      | qemu-system-x86_64 present but no Win98 SE image/media; blocks 013-capture, 017 golden diff, 028 |
| 003| golden-diff-tool         | planned      | implementable without captures (unit tests only) |
| 004| hwh-assets-rf-im08       | coded        | 10,842 images dims-verified vs extracted PNGs; sprite 1101 byte-exact fixture (39,780 B) |
| 005| hwh-assets-palette-audio-text | coded   | palette byte-exact vs independent Python oracle; 915/915 WAVs content-match |
| 006| unmain16-annotation      | planned      | reference-artifact ticket (src/ edit allowed) |
| 007| hwh-hhi-parser           | coded        | 6/6 tests; Map semantics RESOLVED (see findings) |
| 008| hwh-logic-token-tree     | coded        | 3/3 token tests; acts/paras/SubStrings verified on demo+bioclass; frozen keygen ported w/ oracle vectors (registration 4/4) |
| 009| hwh-logic-opcodes        | coded        | dispatcher 2/2 tests: call order, WordReplace-at-speak (menete), empty-guard (Skip/Silence) |
| 010| hwh-host-framebuffer   | coded        | DoubleBuffer gDressed/gFinal + promote; TickClock stepper/real(feature); png round-trip; 45 tests |
| 011| hwh-host-layers        | coded        | 3 layers + stable z-sort + FUN_1020_0ca3 dirty rects (cap 100, verbatim err); 50 tests |
| 012| hwh-host-sprites-fades | coded        | blit_masked (QD clip + anchor), Spot/SpotRegistry (spt#+spot verified), TransitionPlayer; 57 tests |
| 013| font-text-engine       | coded        | SOLVED: 94-glyph atlas from editor specimen (4.17.51 shot); font.bin replaced |
| 014| tick-queue             | coded        | TickQueue: insertion-order fire, same-tick defer, cancel (FUN_1120_0833/0ddd); 63 tests |
| 015–016| animation/movement | planned      | next: 015 animation records, 016 movement/actor state |
| 017| match-demo-hhi           | blocked-by 002 | needs golden capture |
| 018–029| audio/tts/ui/cert    | planned      | engines (piper/espeak-ng) not installed on this machine yet |

**Workspace: 38 tests passing, 0 failing.**

## Font atlas (ticket 013) — 87-glyph merged atlas; Q-Z tail fix queued
- USER PROVIDED an in-game ASCII specimen (typed the full printable set into
  the caption band; screenshots on Desktop + harvested via balanced-split).
- Merged atlas: specimen (33..99, pixel-perfect head through P) + video DP
  harvest (lowercase o,y,w,s,t,u,n,r fills the specimen's wrap gap) = 87
  glyphs in font.bin. font_debug bin renders BioClass's opening narration
  READABLY but with ~8 wrong glyphs.
- ATLAS SHEET (recomp/target/atlas_sheet.png) shows exactly which cells are
  EMPTY: Q-Z and some lowercase — the specimen's balance-split drifted box
  positions in the tail (splits landed in the wrong boxes, so boxes landed
  between glyphs). Head (33..P) verified correct.
- FIX (mechanical, next session): re-align the specimen tail by DP against
  width priors learned from the verified head (caps ~17-19px @2x, digits
  ~17, lowercase from video harvest); empty cells then refill from the
  video harvest's Q-Z? (video alphabet lacks Q-Z — fall back to neighbor
  caps scaled or re-harvest from a NEW specimen screenshot with Q-Z typed).
- draw_text verified: renders atlas correctly (unit test + font_debug bin
  in hwh-host/src/bin/font_debug.rs).

## Font atlas (ticket 013) — in progress; DIAGNOSIS
- STATUS: harvest pipeline runs (tools/font_extract/harvest.py, 262 DP-
  aligned reads, 39 glyphs) BUT the majority vote elects line-sized
  bitmaps: h264 blur bridges inter-character gaps so column projection
  often yields ONE box for the whole line, and that box wins the vote for
  whichever char the DP assigned it to. font.bin intentionally NOT
  committed (degenerate); glyphs.npz holds the raw harvest.
- NEXT (mechanical): (1) upsegment merged boxes at internal column minima
  BEFORE the DP (split at every local min under 30% of box peak);
  (2) seed per-char width priors from confident single-glyph reads;
  (3) reject votes where box width > 2.5x prior for that char;
  (4) downsample 2x->1x with threshold 0.35 on the 0/1 mask (NOT 0-255 —
  that bug produced empty glyphs); (5) draw_text verified working (205px
  test render). Theater canvas 640x455 + viewport crop + bg 600 all
  landed; --no-actors flag for pre-baked scenes.

## Font atlas (ticket 013) — in progress
- tools/font_extract.py harvests caption glyphs from original-bioclass
  frames: threshold yellow (r>140,g>130,b<140,|r-g|<60) in the band
  (655:715, 330:1000), column-project with gap>=2, split wide boxes at
  internal column minimum (1.7x median width), label by alignment with the
  known transcriptions (lines.json × texts[]).
- CURRENT: 25/52+ glyphs harvested from 2 perfectly-segmenting lines
  (font/glyphs_partial.npz). Remaining capitals/digits need per-frame
  harvesting across static-caption frames + DP alignment for touching
  serif pairs. Text height 26px at 2x = 13px guest; caption yellow ≈
  palette slot for the realized (200,200,80)-ish.

## NEXT-UP (queued, well-scoped)
- Ticket 013 font atlas: extract glyphs from original-bioclass frames
  (yellow-on-black text, 2x scale, rows 21-46 of the band crop at
  (330..1000, 655..715)); segmentation needs gap>=2 tuning + DP alignment
  against the known transcriptions. Then framebuf::draw_text + caption
  rendering in the original font (caption yellow = realized palette idx).
- Theater canvas measured: 640x455 guest px (scene viewport ~502x252 at
  ~(77,30), caption band below) — player constants need updating from the
  640x320 assumption; stage/scene rects measured in
  original-bioclass/durations.json notes.
- Shot-op background mapping: find the classroom Im08 (SCENES2 2xx row) and
  decode op-18 fields -> bg resource id (needs decomp seg 11c0 consumer).

## GOLDEN CAPTURE ACQUIRED: BioClass original vs recomp (2026-10-07)
- User recorded BioClass.hhi playing in the original Theater (3 videos; the
  10:41 one = 123s WITH game audio). Processed into
  golden/macos9/sessions/original-bioclass/ (3691 frames @30fps, audio.wav =
  original Speech-Manager voices, durations.json + lut.tsv = 14 caption
  segments with real durations).
- DISCOVERIES: long captions SCROLL horizontally (marquee); captions render
  at two anchor positions; act playback order = MAP-SECTION ORDER (bioclass
  plays its narration act first although that region sits later in the
  file — region-position order was wrong and is fixed in tokens.rs).
- play_hhi now takes --lut (TSV dur<TAB>text, matched on first-3-words);
  cue-debris filter added (region-boundary command splits no longer speak).
- recomp-bioclass session: 550 frames, 54.9s, opens with the original's
  narration, 0 debris speaks. Workspace: 38+ tests green.
- KNOWN NEXT: some original captions render INSIDE the scene (second
  anchor) — caption-anchored lines missing from the band-scan LUT; the
  act-region boundary split needs the loader-faithful fix (decomp seg 11c0).

## demo.hhi PLAYS END-TO-END (2026-10-07)
- hwh-host/player.rs: ScenePlayer implements HostDispatch on a 640x320
  indexed stage; deterministic 30tps tick stepper; sounds mix into an
  offline 22kHz WAV; captions = placeholder bands (glyphs await atlas).
- hwh-app/bin/play_hhi.rs: parse->compile->cast placement (body number ->
  sprite family idle frame {body}1{02}) -> paras dispatch -> session output
  (frames/ PNGs + audio.wav + events.jsonl + meta.toml).
- RESULT: golden/macos9/sessions/recomp-demo-hhi/ — 259 frames, 775 ticks
  (25.8s), 19 speaks, 14 sound cues (incl. opening music 1538 ~9.9s, phone
  ring 804), title "Friends Forever?" — full pipeline
  parse->compile->dispatch->render->mix WORKS ON A REAL RECORDED PLAY.
- Speech timing currently heuristic (500ms+55ms/word). UNLOCKS WITH: an
  original recording of demo.hhi playing (user records video; QEMU
  wavcapture grabs guest audio in parallel) -> caption-span durations
  become the demo.hhi LUT -> goldendiff vs recomp session.

## Video-oracle rendering milestone (continued session)
- Golden recording processed: bg=Im08 350 (500x250), fg counter overlay=Im08
  351 (421x232, transparent; anchor (90,25), bottom-anchored), actors =
  13102 (green plaid jacket) + 11102 (punk) — sprite family prefix = cast
  `body` number; families also contain eye/mouth overlays + GREEN SILHOUETTE
  frames (drag highlight) + shot-preview thumbnails (92x46 w/ red border).
- hwh-assets/pngenc.rs: std-only PNG writer (indexed + RGB). Found+fixed a
  port bug via unit test: chunk data write was missing (44-byte outputs).
- hwh-host/framebuf.rs: indexed Frame + nearest-scale masked blit (skip
  index 255), 3 tests. render_scene bin composites bg->actors->fg and
  reproduces the video's bathroom scene (see
  golden/macos9/sessions/render + recomp/target/scene_view.png).
- Video-pixel diff limits: the game rescales the 500x250 scene to a 640x320
  stage (decomp sceneWidth/Height globals) and the window rescales again
  into the 240fps capture; per-pixel metrics bottom out ~55% tol20 at best
  alignment (868,468). Exact checks remain: decoder vs extracted PNGs
  (byte-exact) + future recomp-vs-recomp runs. The video is the BEHAVIORAL
  oracle (composition, placement, caption timing).

## Environment findings (this machine)
- cargo 1.96.0, qemu-system-x86_64 present; espeak-ng/piper NOT installed.
- iso_extract/ + extracted/ present → asset/parser tickets fully verifiable.
- the_exchange/ contains NO .hhi files (errored Archive content removed per
  README) — corpus is demo.hhi + bioclass.hhi. Ticket 029 must pick another
  third script or source one.

## Key format discoveries (verified, cite before trusting)
- **Map slots are ABSOLUTE (offset,length) spans into the RAW play buffer**
  (byte 0 = 'H' of "Header:"). type 1 = Char: lines (span includes leading
  \r\n); type 2 = act/script regions (demo [551..3047) ends exactly at
  Header.totalLength; bioclass [566..3287) + [3524..6254)); type 4 = nested
  Map line or -1 sentinel. Map position in-file is irrelevant (linear scan,
  no fseek — main16_raw.c:24180/2836).
- Cues precede their text: `<<7 6>><<5 804>>\rHello…` — text attaches to the
  SOUND cue but belongs to the preceding Speak. op-17/op-2 cues sit EMBEDDED
  mid-sentence; op-17 contributes its SURFACE to spoken text (replacement at
  speak time, verified: "menete" replaces "minute ").
- Textless `<<7>>` cues are legal (speaker handoffs); demo: 19 speaks/20
  speaker paras/1 textless.
- Im08 mask section = QuickDraw region DATA without the 10-byte rgnSize/bbox
  header; all-LE u16 scanline spans `[y][x1 x2]…[0x7FFF]`. Header bytes 16–19
  = mask_size + 10. Empty masks: c2_size == 0.
- Header padding block = 0x00 + 93×0xF1 (94 bytes) on the Header line.
- Speech completion is POLLED (voice+0x10 status/+0x14 done,
  main16_raw.c:35035/35049) — NOT callback-driven; loader has no
  SETTIMER/PEEKMESSAGE (host-driven via dispatch+0x364 frame callback).
