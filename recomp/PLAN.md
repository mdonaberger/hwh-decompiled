# PLAN.md — HANDOFF for the next agent (2026-10-09, after slices 33a–33e)

You are picking up a bit-perfect reimplementation of Hollywood High (1996).
This file tells you everything: the mission, the rules, every decoded
contract, the exact commands, the current state, and the prioritized work
queue. Read it fully before touching code. Companion docs: `PROGRESS.md`
(function ledger), `../tickets/016-movement-actor-state.md` (the living RE
log — read sections 29d–33e), `../HHI_FORMAT.md` (corrected play format),
`../src/sprite/actor_manager.cpp` (corrected annotations).

## 0. THE MISSION + BINDING RULES

- **Goal**: reimplement the decompiled engine (HH16.EXE + MAIN16.DLL) in
  Rust under `recomp/` so playback of `.hhi` plays matches a macOS 9
  capture of the original byte-for-byte (frames first; audio mixdown
  exists). After that: modernization layer, pluggable TTS.
- **USER DECREE (binding, 2026-10-09)**: "actors are NEVER resized. They
  all appear at the exact same bitmap width and height... They only move
  in 2 dimensions on a stage." Code-proven since: the HH16 blit is pure
  translation (`FUN_10f0_3e52`, hh16_raw.c:33546 — dest dims = sprite
  dims, no StretchBlt in the draw path). Never re-add scaling.
- **DECOMP-FIRST (standing directive)**: every answer is in the RE
  codebase. Ground every feature in the decomp/asm; never guess constants.
  When measurement and decomp conflict, re-examine both, then report the
  discrepancy honestly with evidence.
- **Report discrepancies honestly.** Never fake a number; paste observed
  command output as evidence. If a target isn't reached, say so and pin
  the root cause (this cycle did that twice; both passes were judged
  acceptable — dishonesty would not be).
- **Agents never commit.** Mitch sweeps commits manually from his
  terminal. Never `git stash` (one round-trip happened, was disclosed;
  don't repeat it). Keep `git stash list` empty.
- **Security hook (Mimosa)**: create/modify ALL files with the Write/Edit
  tools — bash heredocs and `sed -i` are blocked. Use argument-list
  subprocess calls, no shell string concatenation.
- **`goldendiff`'s sips resampler is part of the frozen procedure** — never
  change it. `golden/` capture and `durations.json` are immutable inputs.

## 1. REPO MAP

- `recomp/` — the Rust workspace. Crates: `hwh-hhi` (play parser),
  `hwh-assets` (RF/Im08/clut/spot/palette), `hwh-logic` (tokens, shot
  decode, speech), `hwh-host` (player: framebuffer, layers, sprite blit,
  caption, actor state machine — THE main file is
  `crates/hwh-host/src/player.rs`), `hwh-app` (bin `play_hhi` = the
  runner: LUT binding, event scheduling; also `goldendiff` under
  `tools/goldendiff/`).
- `decomp/main16_raw.c` (MAIN16.DLL, ~39K lines) and `decomp/hh16_raw.c`
  (HH16.EXE) — Ghidra output; OFTEN MANGLED for 16-bit far code. Verify
  anything load-bearing by disassembly: capstone (CS_ARCH_X86,
  CS_MODE_16) + NE segment table; segment naming `gid = 0x1000 +
  8*(ordinal-1)`; NE relocations live AFTER each segment's data
  (8-byte records). Working tooling: `/tmp/hh/ne3.py`, `/tmp/ned.py`,
  `scripts/ne_disasm.py` (⚠ /tmp is volatile — see §6).
- `iso_extract/` — the binaries (MAIN16.DLL, HH16.EXE) + Mac resource
  forks `ACTORS1-4.RF`, `MAIN.RF`, `SCENES1-3.RF`. Python RF-map parser
  pattern: see `hollywood-asset-dumper/src/rsrc.rs` (port exists in old
  /tmp scripts; rewrite from the Rust if lost).
- `extracted/` — dumper output: `ACTORS{1-4}/images/{id}_{id}.png`
  (palette-realized, alpha-keyed), `SOUND*/...wav`, scenes. Do not
  hand-edit (regenerated).
- `golden/macos9/sessions/original-bioclass/` — 3691 captured frames
  `p0NNNN.jpg` (1308×978, 2×; golden tick g ↔ `p0(g+396).jpg`),
  `audio.wav`, `durations.json` (15 caption segments, VIDEO seconds),
  `lut.tsv`. `golden/baselines/bioclass.{meta,perframe}.txt` — the frozen
  canonical **36.1746** @1689 pairs (dscale-era; see §4).
- `tickets/016-movement-actor-state.md` — the actor-path RE log; the
  single most valuable document. Read slices 29d → 33e.
- `.ultrawork/` — PLAN + per-slice tickets from the last cycles.
- `bioclass.hhi`, `demo.hhi` — the whole test corpus (two plays).
- Root `PLAN.md` — the ORIGINAL architecture plan (do not confuse with
  this file).

## 2. HOW TO VERIFY (frozen procedure — memorize)

```bash
cd recomp
cargo build --release
cargo test --release        # expect 101 passed / 0 failed
# render (flags pinned — do not invent):
./target/release/play_hhi ../bioclass.hhi ../recomp/target/gd-render-<name> \
  --fps 30 --bg 600 \
  --font ../golden/macos9/sessions/original-bioclass/font/font.bin \
  --lut ../golden/macos9/sessions/original-bioclass/durations.json
# diff (±4 slide, 250×125 luma MAE; sips resampler FROZEN):
./target/release/goldendiff ../recomp/target/gd-render-<name>/frames \
  ../golden/macos9/sessions/original-bioclass/frames --start 396 \
  --cache ../recomp/target/gd-cache
# → "pairs: 1689  mean MAE: X"
```
- `--cache` = append-only u8-luma disk cache keyed name+len+mtime —
  doubles as a reproducibility time machine (past renders are recoverable
  from it; slice 32b-INCIDENT). ~50s cached, minutes fresh.
- Canonical baseline: `golden/baselines/bioclass.meta.json` mean_mae
  **36.1746** (dscale-era). DO NOT run `baseline.sh` unless a cycle beats
  it AND the director gate authorizes the re-freeze.
- ⚠ Working tree currently measures **37.4592** — see §4 for why that is
  the honest state and why it is NOT a regression to "fix" by reverting.

## 3. STATE OF THE RE: EVERY DECODED CONTRACT

Trust these — each is asm- or byte-exact-verified, with ticket citations.

**Play format / ops**
- op-18 (shot) layout BYTE-EXACT (serializer @ MAIN16.DLL file 0x5561d):
  `<< %2d %2d %2d` = (18, sceneId, count), then per record ` %2d`(slot) +
  ` %3d %3d %2d %2d %2d` = (x, y, pose, mood, z), then ` >>`. In memory:
  rec+2 = x, rec+0 = y (QD Point v/h), rec+4 = orientation, rec+6 = pose,
  rec+8 = mood; record array @token+0x44, actor refs @+0x54 (slot @+0x15).
  Coordinates: raw signed scene-stage pixels (~500×250; negative x =
  offstage, AUTHORED not engine-computed).
- Ops fire ONE CAPTION SEGMENT LATE: pending armed slots (op-4→scene+0x04,
  op-19→+0x0e, op-2→+0x18, ops 3/15/16→+0x22, op-14→+0x2c) drain at the
  pump's next re-entry ≈ next caption boundary; fire-once. op-1, 5, 9, 13,
  17 NEVER become jobs (op-13 proven absent from every route/table).
- **op-2/op-4 payloads = per-character 1-BASED POSE-LIST INDICES** (DB+0x40
  RefArray entries {+0x1e pose id, +0x24 word}), not family numbers —
  payload 2 → family 3 for Stella but family 1 for Susan. The list ORDER
  IS serialized: ACTN resources, `pose_list[p]` = ACTN id
  `roster*100 + p` (ported: hwh-assets::actn; verified 1502 "laugh",
  1503 "get angry", 1601 "open a book", 1604 "growl", 2002 "cry"). The
  family COLUMN is loader-derived (consumed ×100 at decomp:12660/12715/
  12949, built by the undecompiled Borland streamable loader) → recomp
  keeps a 5-pair measured table (`pose_list_family()`,
  hwh-logic::state_ops).
- op-1 = set pose: stored, never drives drawn art. op-5 = SOUND cue
  (snd resource → wav; mixed at cue ticks). op-16 = visibility.
- Composer record kinds (FUN_1188_0e6e, main16:33730): 1 = narrator,
  2 = character talk, 3 = idle. Talk = hide eye overlay (frame 0x38),
  show mouth overlay, token+0x3e = talking (FUN_1078_0698/0758).

**Sprite identity**
- Im08 id = `{roster}{pose 2d}{frame 2d}` (5 digits). **roster = slot +
  10** (DB key = *(cast+0x18)=9 + slot + 1, FUN_1170_2010:33285). Frames
  51–99 are PRE-MIRRORED resources of 01–49 (no runtime flip; masks are
  exact mirrors). Talk mouths = {roster}{mood*10}{06,07,56,57} preloaded
  per mood 1–4; the INSTRUMENT found the visible speech composites are
  {pose-family} head patches 04 (listening) / 54 (speaking) on Stella —
  body 20 only (Susan/Gary draw base-only).
- ACTR resources (ids = rosters 1–22 + 0 Narrator in MAIN.RF) = the
  per-character name/voice/design records. Char-line bodyType/costume do
  NOT select art. POSE resources: `{roster}{kind-1}`, record = facing u16
  (0 front/1 left/2 right) + kind u16 (1 neutral, 2 forward/points,
  3 hips, 4 phone) + pstring; art family F ↔ POSE `{roster}{F-1}`.
- RF census: ACTORS1 300–10805, ACTORS2 11000–15935 (rosters 11–15),
  ACTORS3 16000–16988 (16–18), ACTORS4 19000–22979 (19–22).

**Draw pipeline**
- Im08 header 44B: BE words +0 anchor word A0, +2 anchor word A1, +4 dim1,
  +6 dim2; a per-type fixup (10c8:164c) byte-swaps them to LE on load.
  Loader FUN_10f0_1ca9: cache[0x14]=word@+0, cache[0x16]=word@+2
  VERBATIM (raw-anchor mode; centered mode −dim/2 behind flag 0x53&2);
  mask = scan-span list (LE u16 stream: y, (l,r) pairs, 0x7fff row term,
  final y=0x7fff). Blit: dest.left = x + cache[0x14], dest.top =
  y + cache[0x16], dims = cache[0x0c]/[0x10] (subrect +0x18/+0x1a dead
  for stills). NO SCALING ANYWHERE. FLAG: the +0/+2 ↔ x/y axis pairing
  has a residual ambiguity ("transposed quirk", ticket 33a-4) — our draw
  uses ΔX=word@+2, ΔY=word@+0 (dumper labels) which produces the coherent
  constant rule; one focused asm pass on 3e52's rect field order settles it.
- **Placement law (measured, ±1px over 544 samples)**:
  `dest_top_left = record_xy + sprite_anchor + V`, V = **(61,23)** on the
  aligned timeline (the instrument's (62,24) call was a compressed-timeline
  artifact; re-sweep now that art matches — see §5). bg paste (72,30) =
  V + bg.anchor(11,7). Gary's record x=−102 + anchor 112 = onstage left.
  Recomp: `blit_masked` subtracts the anchor internally, so the player
  passes (a.x + 61, a.y + 23).
- Golden↔stage mapping: capture 2×; stage (x,y) → capture (2x+153,
  2y+89) for the scene viewport (the window CONTENT origin is (16,48) —
  both conventions self-consistent, goldendiff unaffected).

**Timing (slice 33d — now exact)**
- golden tick = `round(video_seconds · 30) − 396`; durations.json is JSON:
  `{play, source, playback_start_s: 13.23, segments: [{text,start,end,dur}
  ×15] (seg 14 end=null → clamp 1688)}`. Binding (first-3-words generalized
  to prefix-anchor + containment): speak 0→segs 0-6 @1–825, 6→7-8
  @969–1061, 5→9-11 @1123–1515, 10→12-14 @1537–1688. Captions render as
  per-sentence pages during their spans (gaps draw nothing).
- Recording FREEZES at tick ≈1800 (display static; post-1800 ops never
  render). bioclass has ONE live chunk — the "duplicated section" is a
  stale editor save.

**Walk (op-15) — architecture proven, cadence NOT**
- No MAIN16→HH16 script compiler exists: thing+0x20 records are proto+0x40
  canned resource animations run by AnimateIdle (FUN_1020_1412). MAIN16
  drives actors per tick through the ~350-entry engine API table (built by
  FUN_1078_036d, stored via _SCRIPTMAIN into DAT_11c0_4f0c/4f10, lcall by
  offset): +0x34 SetImage, +0x38 SetImageAndMoveBy, +0x40 DeltaMove,
  +0x44 AbsMove… (full table was at /tmp/hh/engine_api_table.json).
- scene+0x6e job list consumed by FUN_1158_24f1 (3 passes, kind done-mask
  +0x8c) under pump FUN_1158_2daa (+0x91 walk with scene+0x3c step
  counter). Walk job tag 0x9b0: +0x44 thing, +0x48/+0x4a x,y, +0x4c
  offstage side, +0x26 mode (0 vs ≠0 select anchor calculators).
  demo pairs `<<15 3 237 54 0>>` + `<<3 3 115 50>>`: op-15 animates toward
  cur+(dx,dy) with walk-frame flips, op-3 pins the end. mode≠0 = offstage
  entry. ⚠ DO NOT freeze cadence numbers (step count, dx/N rounding,
  frame-flip rate) without the scoped disasm pass (§5 item 5).

## 4. CURRENT STATE (what you're standing on)

- Suite: **101/0** (`cargo test --release`). Working tree frozen diff:
  **37.4592** @1689 pairs. Canonical baseline (untouched):
  **36.1746**.
- Landed and verified: no-resize blit; placement law; op-driven art
  (PendingStateOp queue fires ops 2/4 at measured page boundaries —
  art switches at ticks 997/1061/1172/1372/1537/1671 matching the pixel
  instrument EXACTLY); per-roster mirror (15/16 always mirrored, Stella
  flips at own speech); Stella base+head composites; caption pagination;
  JSON LUT; op-5 wav mixdown; caption y0=290 (golden ink 293.5–306 — an
  older "~4 rows higher" note had the direction backwards).
- **THE KEY INSIGHT for judging progress**: whole-frame 250×125 MAE is
  INSENSITIVE to actor art (measured flat across every now-correct
  switch; region means 37.0–38.4 uniform). The 36.1746 canonical was set
  in the dscale era when shrunken sprites cost almost nothing (no-resize
  alone = +1.36). So DO NOT chase MAE via actor tweaks — the remaining
  levers are registration (V), the font, and dither-phase, NOT more art
  rules. Also do not "recover" the old number by re-adding dscale — that
  is the one change the user explicitly forbade.
- Instrument data: `/tmp/s38_art_timeline.json` (211 ticks × 3 kids best-
  art table + verdicts) — ⚠ /tmp VOLATILE: regenerate with the method in
  ticket 33c-1 (dumper PNGs, ±window luma match, validate against the
  tick-1517 anchors 20152/15152 first).

## 5. WORK QUEUE (priority order, with acceptance)

1. **V registration sweep (±2 grid, maybe ±3)** — now meaningful since art
   matches. Edit the V constant in player.rs's None branch
   (`(a.x + 61, a.y + 23)`), measure each via the frozen procedure, keep
   the winner, record all numbers in the comment. Expected gain: unknown,
   cheap (each run ~2–3 min fresh, ~50s cached). Note the axis-pairing
   flag: if diagonal neighbors win, investigate the +0/+2 axis question
   from ticket 33a-4 first.
2. **Stella head-patch compositing under occlusion** — worst regional
   cluster g1572–1701 ≈ 38.7. Her head patches (20104/20154) may need
   clipping against the fg desk strip (601 draws OVER actors at
   scene (0,158)); check whether the head lands under the desk edge and
   whether the engine's layer order clips it.
3. **Font atlas 13px × 0.90** (study: /tmp/s38_font_squeeze.json —
   regenerate if lost, method in ticket 33c-3): oracle face = 13px
   Helvetica-Bold compressed 0.90 horizontally, expected caption width
   error 77.7 → 4.4 stage-px. WIRING: store glyphs in their full advance
   box (bitmap w = round(advance13×0.90), ink at round(lsb×0.90)) so
   `text.rs`'s `advance = g.w` works unchanged. Regenerate font.bin via
   the atlas generator (ticket 031 tooling under recomp/fonts|tools),
   re-measure. The old slice-26 "10px canonical" is superseded by this
   study.
4. **`measured_fire_page` hard table** (play_hhi.rs): the remaining
   bioclass-specific measured fallback (pose_list_family's list ORDER is
   now ACTN-backed via hwh-assets::actn — slice 33p; only the family
   column stays measured). Document per-play tables or extract from the
   code path (FUN_1068_0dfc / FUN_10b8_0ec1 consumers). Needed before
   demo.hhi can use the art rule.
5. **Walk cadence disasm pass** (for demo): linear fixup-annotated
   disassembly of MAIN16 seg 1158:02ea–0eec and 24f1–2a00 (tooling
   /tmp/hh/ne3.py — rewrite from the ticket 33e-RE-2 description if /tmp
   was wiped; NE fixup records = 8 bytes after segment data). Deliver:
   step count N = f(|dx|,|dy|), dx/N rounding, ticks-per-frame-flip,
   walk-frame id sequence. Then implement op-15 stepping in the player.
6. **Anchor axis-pairing asm pass** (ticket 33a-4): read FUN_10f0_3e52's
   rect field order at asm level to settle whether cache[0x14] pairs with
   dest.left or dest.top; reconciles the loader-agent's reading with our
   empirical ΔX=word@+2.
7. **HHI_FORMAT.md [VERIFY] rows**: ops 2, 9, 17 serializer formats still
   unverified byte-exact (the others are done). Same capstone method.
8. **demo.hhi end-to-end**: render demo with the same procedure (no golden
   exists — smoke test only: no panics, plausible frames, cast drawn with
   stock rosters). Blocked on item 4 for art, item 5 for walks.
9. **Then**: TTS layer (tickets 011/041+), remaining ledger `todo` rows,
   UNMAIN16 annotations.

## 6. HAZARDS & GOTCHAS (each one has bit someone)

- **zsh does NOT word-split unquoted `$var`** — `set -- $v` and unquoted
  flag variables silently pass one giant argument (burned slices 29b AND
  33a). Use `${pair%%:*}`-style splitting or literal per-run values.
- **git pathspecs are CWD-relative**: `git diff -- recomp/...` run from
  `recomp/` silently diffs `recomp/recomp/` → EMPTY diff → false
  "nothing changed" conclusions. `pwd` first.
- **/tmp is wiped on reboot/crash**: all agent scripts (RF parsers,
  instruments, NE tools) die with it. The METHODS are documented in
  ticket 016 — budget a regeneration step whenever a task cites a /tmp
  artifact.
- **goldendiff frame pollution**: never write sidecar files (`.bmp`,
  converted copies) into the frames dirs — they sort between real frames
  and shift every index (slice 32c-INCIDENT). Delete stray `*.bmp` if a
  diff ever reports `f64::MAX` or wrong pair counts (ours 1689, golden
  3691).
- **Caption/art probe knobs must not ship**: HWH_ACT_FR/HWH_ACT_SHOTPOSE
  were removed in 33e; HWH_FG_POS/HWH_FG_OFF/HWH_DEBUG_ACTORS predate and
  stay. Don't add new env knobs to landed paths — sweep, land a constant.
- **The luma cache is evidence**: before declaring non-reproducibility,
  probe the cache (keyed name+len+mtime; per-frame lines are the record).
- **Annotations lie** (running rule): `src/**` annotations are hints; the
  raw decomp + error strings + disasm are the spec. Confirmed mislabels:
  FUN_1058_1986 (ctor), FUN_1058_1d01 (dtor), FUN_10c0_02d8 (dtor),
  FUN_1158_24f1 ('text buffer'), FUN_1158_02ea ('ParaToken ctor'),
  FUN_1018_0ded ('render'), FUN_1020_0aa1 ('defaultSettingTkn' =
  RefArray remove-at), FUN_1058_1176 '+64 pixels' (far-pointer DB offset).
- **Error strings name the CALLER's context**, not the callee.
- **Timing**: golden tick = round(s·30) − 396; the recording freezes at
  ~1800; goldendiff's slide window tie-breaks +4 on static frames (the
  dominant +4 mode is an artifact, not drift).

## 7. WORKING PROTOCOL (how this project runs)

- **Ultrawork pattern**: architect → parallel workers → validator →
  code-reviewer → director gate. The ultrawork plugin's subagent tier
  fails to spawn ("No reasoning level selected", account config) — use
  `general-purpose` stand-ins with the same contracts (every gate so far
  ran this way). Write `.ultrawork/TICKET-*.md` with MUST DO / MUST NOT /
  acceptance per slice.
- **Agent roles**: heavy pixel work and RE go to background agents (they
  are cheap and parallel — up to ~15); synthesis, ticket/memory writing,
  and gates stay with the lead.
- **Director gate** at cycle end: an independent agent re-runs the suite,
  the frozen diff, and audits claims; PASS requires honest evidence, no
  baseline tampering, green tests. Re-freeze of the canonical requires a
  gate PASS with mean MAE < the current canonical, via
  `recomp/tools/goldendiff/baseline.sh bioclass`.
- **After every slice**: append the slice section to
  `tickets/016-movement-actor-state.md` (numbers, citations, residuals),
  update `PROGRESS.md` rows, update the memory file
  (`~/.zcode/cli/memories/projects/hwh-decompiled-ae1dad87e6c9b7d2/memory/
  recomp-pivot.md`), and leave commits to Mitch.

## 8. TL;DR FIRST ACTIONS FOR A NEW AGENT

1. `cd recomp && cargo test --release` (expect 101/0) → render+diff
   (§2) → confirm ≈37.46 and canonical 36.1746 intact.
2. Read tickets/016 sections 33c-1 → 33e (the last 5 slices) and §3/§4
   above.
3. Start §5 item 1 (V sweep) — smallest experiment, immediate signal.
4. Fan out §5 items 2–4 as background agents (they don't collide: /tmp
   research + player.rs edits are sequential-own).
5. Gate, record, hand the commit list to Mitch.
