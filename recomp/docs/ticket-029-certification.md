# Ticket 029 — Certification report

> FINAL 2026-10-12, as of 23:18 EDT. `[FINAL]` = certified against the cited
> sources as of the 2026-10-12 wave-12 gate plus org-chain 20261012-2015
> lanes 002–004. Gate line: `cargo test --workspace` exit 0, **265 passed /
> 0 failed across 22 suites** = the 263 wave-12-GATE baseline (PROGRESS.md
> wave-12 GATE section) + the op-8/12 sibling's 2 pin tests
> (`v100_opening_token_decode_pins`, hwh-hhi tests/parser.rs;
> `v100_opening_and_slot_state_dispatch`, hwh-logic dispatcher.rs). Counted
> in `/tmp/hh/reglaw/cargo_test_final.log` (003; 22 `test result: ok` lines
> — 003's readout prose said "23 suites", an off-by-one slip, totals
> identical) and in the judge's independent re-run (readout 004 §4);
> re-verified fresh on this tree 2026-10-12 23:18 EDT
> (`/tmp/hh/cert005/cargo_test_cert005.log`, 22 ok lines, 265/0). No number
> in this report is estimated; every number cites a source. AMENDED
> 2026-10-13 (CertFold): the gate is now **294 passed / 0 failed across the
> same 22 suites** — re-verified fresh on this tree 2026-10-13
> (`/tmp/hh/certfold_cargo_test.log`, 22 `test result: ok` lines, 294/0;
> wave-15..18 + V100Scene + WalkGeom tests joined the wave-12 suites); the
> 265/0 stamp above remains the 2026-10-12 FINAL baseline record and the
> corpus numbers were refreshed the same day — see §6. AMENDED 2026-10-13
> (CertFold wave 19): the gate is re-verified fresh on this tree — **299
> passed / 0 failed across the same 22 suites** (22 `test result: ok`
> lines; hwh-logic 72/72, incl. the map-span pin tests); the wave-19
> lanes were measurement-only — no code changed, every frozen gate held
> (bioclass cmp exit 0 from a cold-start fresh render), and §6 gains the
> restamped corpus table plus the cast-fair / philact / ArtieBase
> dispositions. AMENDED 2026-10-16 (post-cert housekeeping; PROGRESS.md
> Roadmap A.4): the gate has since grown to **1688 passed / 0 failed
> across 34 suites** — hwh-host lib 1,427/0, and all 42 wave-34
> `ignored` tests executed + asm-arbitrated at wave 35 (0 ignored since);
> observed green on tree `49496a2c` (PROGRESS.md header + the wave-35
> addendum). §6's corpus headline now stamps the current frozen matrix
> (bioclass 7.7410 @1689 byte-identical · demo 4.7891 @181 · 005 7.4849
> @281 · philned 6.1700 @506 · jjfood 10.1945 @435); the 265/0 and 299/0
> stamps above remain the dated 2026-10-12/13 records. Sources:
> `recomp/PROGRESS.md` (ledger + session addenda),
> `golden/baselines/{bioclass,demo}.meta.json`,
> `recomp/docs/golden-capture.md`, `tools/demo_registration_law.py`.
> Ledger row cites are `PROGRESS.md:<line>` (the row's line in the main
> table).

## 1. Mission + verification methodology [FINAL]

Mission: certify the Rust recomp against shipped-binary behavior via golden
captures of the original Mac playthroughs — bioclass (2× h264 user recording,
1308×978; golden-capture.md §8) and demo (1× QEMU HMP screendump,
1280×768) — with every landed law grounded in decomp or raw-ASM evidence.

Verification chain:

- **goldendiff**: per-frame u8-luma MAE through a frozen resampler — crop →
  `sips` 455×640 → 250×125 (bioclass.meta.json / demo.meta.json
  `resampler`). All pre-AMENDMENT-2 numbers are v1 (whole-window golden incl.
  OS chrome — inverted registration decisions; PROGRESS.md 33j).
- **perplay baselines**: `golden/baselines/bioclass.perframe.txt` re-frozen at
  every landed law (wave-12 gate: fresh render byte-identical, cmp exit 0);
  `demo.perframe.txt` pairs 181 mean 5.4161, untouched at the gate (mtime
  evidence). Standing rule: the PROGRESS.md header is recounted after every
  gate turn, main table only (PROGRESS.md:6-11).
- **demo pairing** (`--vm-manifest`, golden-capture.md §8): golden tick T ↔
  recomp frames base±4, base = round(T/3)+1 (3 ticks/frame); empty windows
  are skipped, never invented; chain replication gates run at delta 0.0000
  (demo.meta.json `floor_decomposition`).
- **ASM-as-truth rule**: decomp/raw disassembly is ground truth — Ghidra
  garbles recovered from NE bytes (Show::insertTokenGeneral, wave-4;
  initial-facing 1170:1c97, wave-11); a law lands and stays even when the
  metric is blind to it (mirror flip-back: 7.9396 → 7.9396 byte-identical,
  kept as ASM truth; PROGRESS.md ledger-push wave); capture-chain artifacts
  are named, never modeled into the render (recorder-tone CEO ruling
  20261011-1750; caption-ink threshold law, golden-capture.md §8 wave 11).
- Audio status: demo golden audio holds only TTS speech, bioclass golden
  audio is silent at source; QEMU 10.2 guest Sound Manager wedge (T8) leaves
  sessions frames-only — audible TTS stays a gated thread (PROGRESS.md 33j;
  golden-capture.md §4/§7).

## 2. Bioclass surface [FINAL]

- Certified number: **mean MAE 7.741 @1689 pairs** (wave-17 BgXFill,
  2026-10-13; was 7.9396), <20: 1689/1689; diff_start 396; commit
  f4837a41 (bioclass.meta.json + bioclass.perframe.txt re-frozen on the
  law-backed improvement; crop 16,48,1296,964 re-verified — the 2× chain
  needed no rect change).
  AMENDMENT (wave-17): the scene bg draws 1:1 — 500 cols at canvas x=70,
  not a 500→502 fill at x=69 — the prior 2-col registration error sat
  INSIDE the 1750 floor decomposition's ≈39% "structure-free era-encoder
  remainder"; that "pending" question was resolved by the wave-18 fresh
  decomposition below (the 46.8% recorder-tone and 13.7% forward-chain
  shares were untouched by the law, as predicted: 49.2% / 14.1% at 7.741).
  Historical: 7.9396 certified at commit fc6a9eed (wave-12 gate
  re-render byte-identical).
- Session arc (all @1689; PROGRESS.md addenda): 36.1746 dscale-era canonical →
  34.9666 (33g verbatim anchor) → 12.90 (33j v2 crop + registration) →
  12.07 (1306 clip) → 12.0279 (1403 pagination) → 11.3658 (1519 stage chrome)
  → 8.0461 (1630 theater backdrop) → 7.9396 (1825 Times-14 atlas) →
  **7.741** (wave-17 BgXFill).
- Certified capture floor decomposition (wave-18 BioFloor refresh
  2026-10-13, tools/biofloor_refresh.py; frozen chain replicated to 4
  decimals — 79/79 pinned rows and the full 1689-row mean at delta 0.0000
  vs the re-frozen perframe; goldendiff luma law = half-up floor(x+0.5)):
  **7.741 = 49.2% recorder tone (3.8122 ± 0.0006; archived wave-8 LUT
  re-applied render-side across all 1689 rows, γ_eff 1.194@128/1.169@192;
  post-law refit on held-out rows agrees — 1.181/1.169, +44.0% explained)
  + 14.1% forward capture chain (1.0917 ± 0.0170; bilinear 1296×964 round
  trip + h264 crf20 + jpeg q94 re-measured on the current render, 13
  sites; demo cross-chain floor 0.9–1.2) + 2.7% caption-band in-band
  excess (0.2075; tone-corrected band rows 85-89 × cols 60-188 on
  caption-ON rows minus the static blank-band floor 0.63 — the 1825 term:
  thin strokes wash out at 250×125) + 34.0% remainder (2.6296, closing
  term)**. The remainder is NOT capture floor: deep-static blank spans
  (n=175 ticks) hold a tone-corrected 3.78 against the 1.09 chain floor →
  static excess 2.69 ≈ the whole remainder (the divergence is there even
  when nothing moves); the 25×25 block scan over all 1689 rows flags two
  CONSTANT structures — rows 75-99 × cols 225-249 (block MAE 11.8 ≈ 0.24
  full-frame; the Exit panel) and rows 100-124 × cols 25-49 (12.6 ≈ 0.25;
  the film-reel art) — with the balance diffuse sub-pixel raster/texture
  divergence (row-band split of the 3.93 post-tone mean: port 2.67, mid
  0.20, band 0.34, below 0.73). Historical (1750, measured against the
  8.0461-era residual): 46.8% recorder tone + 13.7% measured forward
  capture chain + ≈39% structure-free era-encoder remainder (frozen chain
  replicated to 4 decimals on 39/39 sampled frames; registration (0,0)
  optimal in all 8 port bands, ±1 px ≥ +48% MAE; timing flat ≤0.0004; no
  spatial block > mean+2σ after tone removal) — superseded by the wave-17
  BgXFill law, whose removed 2-col registration term sat inside that ≈39%
  bucket. Rejected (1750): linear tone map (worsens every band),
  per-channel LUTs (+24.7% overfit). Tone LUT archived at
  .omc/org/20261011-1750/artifacts/floor/, never enters the render (CEO
  ruling: it is the recorder's treatment of the signal, not the game
  binary's output). Artifacts: golden/macos9/sessions/original-bioclass/
  analysis/biofloor2/ (biofloor2.json + BIOFLOOR2_SUMMARY.txt).
- **Zero code-addressable divergence outside the caption band** (refined
  wave-18): the caption atlas was the last live discrete structural lever
  (landed 8.0461 → 7.9396, 1825, 15/15 pages improved, changed pixels
  confined to rows 312-324; its in-band excess is now measured at 0.21 of
  7.741). Verdict (wave-18): **not capture-floor-dominated** — 66.0% of
  the residual is measured capture terms (tone + chain + caption band);
  the 34.0% remainder is systematic redraw divergence — the two constant
  structures above, named and static, plus diffuse sub-pixel raster/
  texture difference; the two constant structures persist at block MAE
  11.8/12.6 after every landed lever (none of which targeted them).
  Whether the two constant structures are asset-level or placement-level
  is undetermined — 1825 AMENDMENT stands, refreshed by this
  decomposition. **RESOLVED (Chrome961, 2026-10-13): neither — they are
  the well-band registration floor. Full evidence below.**
  - Chrome961 resolution addendum (2026-10-13): the two constant
    structures are drawn exactly and reduced to capture-chain
    registration; no code change (player.rs untouched, baselines uncut).
    (a) Draw replica: a faithful Python replica of the MAIN.RF parse +
    Im08 decode + clut-999 realize reproduces our well band pixel-exactly
    (MAE 0.000 vs the render over the 22-row caption-off static pool,
    render rows 826-847 ↔ golden 1222-1243) — the composition is Im08
    961 (0,273) 640×72 + 962 (0,344) 640×117 at header anchors, black
    fill, realized palette, as landed at 1630. (b) Engine law: byte
    disassembly of MAIN16.DLL seg 54 (file 0x857e0-0x858d0) shows five
    identical SetImage blocks — push imm16 0x3be..0x3c2 (958-962), anchors
    from scene-table fields +0x08/+0x0a (per-id deltas 0x27/0x36/0x45/
    0x54/0x63, stride 15), `call far es:[bx+0x34]` via `les bx,[0x4f0c]` —
    the same DAT_11c0_4f0c+0x34 SetImage slot as the 955/956/957 port
    pushes in FUN_1078_0758; well furniture and port scenery share one
    engine path, so no well-specific engine offset exists. (c)
    Registration (caption-off pool): golden well content sits 2-4 px
    higher than our render, dx=0 (dark-edge golden y=271 vs render 273;
    per-stripe sub-pixel ≈0 port → +3.11 @y316 → +4.00 @y431); at that
    lag the blocks collapse to the chain floor — EXIT canvas tone MAE
    21.68→6.53, NCC 0.460→0.977; REEL 12.25→3.80, NCC 0.799→0.953; whole
    well 3.19→1.50, NCC 0.827→0.941. Certified-chain metric under the
    hypothetical well shift: EXIT 15.01→7.39, REEL 17.61→11.45 raw,
    full-frame 9.53→8.85 — even perfectly registered the blocks stay
    ≈3-4× the frame mean (thin bright-on-dark chrome through 2× h264 plus
    the 916-row crop's ≈0.007·y progressive upward drift; the discrete
    −2 core is the demo well constant, readout 002 §5 bioclass
    cross-check). Cross-chain falsification: same engine binary, demo
    chain measures −2, bioclass −3..−4 — the offset is capture-chain
    geometry, not a renderer constant; a renderer-side well shift would
    regress demo (well −2 → −5) and is barred by the 2015 registration
    ruling (no chain/renderer change) and the 1750 capture-artifact
    ruling. Disposition: FLOOR — named, drawn exactly, at the measured
    registration + chain floor.

## 3. Demo surface [FINAL]

- Current certified number: **mean MAE 4.8894 @181 pairs** (skipped 6,
  median 4.63, <20: 179/181; diff_start 0; crop 316,84,957,539)
  (demo.meta.json; golden-capture.md §8 waves 9→17; was 5.1766 wave-13,
  5.4161 wave-9) — (superseded wave-20 2026-10-13 re-freeze: **mean MAE
  4.7891 @181**, median 4.59, skipped 6, <20: 179/181;
  demo.meta.json restamped, superseded perframe sha256 d3c11148…
  recorded; wave-20 gate).
- Chain floor ≈ **1 MAE** (0.9–1.2, ~3–4% of the school window): capture
  self-noise 0.45–0.69 with identical-truth deep-hold pairs exactly 0.0000,
  fresh JPG q85 0.152, chain two-path resample 0.386 (demo.meta.json
  `floor_decomposition`, tools/demo_floor_analysis.py). Verdict: the
  residual is realization difference, not capture — unlike bioclass there is
  no meaningful capture component to chase.
- Progression (demo.meta.json notes[]; PROGRESS.md wave addenda):
  112.0517@6 RED → 73.4078@180 (LUT-timed, stage-interior crop) → 48.5777
  (whole-window crop) → 39.9026 (op-5 sound law, later refuted as cut
  driver) → 37.5645 (scene +24 law render) → 34.94@180 (op-timing law) →
  31.5918@181 (wave-7 LUT re-bind) → 5.4161@181 (wave-9 chrome crop law) →
  5.1766@181 (wave-13 op-12/facing trio) → **4.8894@181** (wave-17
  BgXFill: the scene bg draws 1:1, 500 cols at canvas x=70).
- Chrome crop law [FINAL]: crop 310,60,962,548 → 316,84,957,539
  (canvas-registered window-content rect; bioclass AMENDMENT-2 applied to
  demo). The top strip is Mac OS 9 Platinum title-bar furniture (SetWTitle;
  both captures title with the opened file name), not game art; −82.9% in
  one step; school window 27.1562 → 5.2990 (golden-capture.md §8 wave 9).
- **Registration law [FINAL — org chain 002/003, approved by judge 004]**:
  there is NO y-dependent registration warp anywhere in the demo chain.
  Under the 1:1 content-rect law raw=(316+x, 84+y) vertical registration is
  PIECEWISE-CONSTANT (dense background-patch template matching, realized
  palette, 40×40 luma patches, SAD ±14 px, 3 frames / 2 scenes / 156
  accepted patches; `tools/demo_registration_law.py`): **port band
  (canvas y ≲ 271) = (+1, 0)** school-shot with per-shot ±1 x (the living
  window reads −1..0; dy ≡ 0 in every scene), **well band (canvas y ≳ 272)
  = (0, −2)** global (sub-pixel −1.96..−2.03; an engine-vs-render layout
  constant — present on the bioclass 2× chain too, readout 002 §5).
  The wave-12 AnchorLaw hand-off numbers (+16.8 px at head height, +2.0 px
  at desk level, "~0.95 effective vertical scale vs the chain's assumed
  1.0725 squeeze") are REFUTED as chain/renderer properties: both sit
  exactly on the placement error of the SUPERSEDED whole-window convention,
  **dy_ww(y) = 24 − (33/455)·y** (+16.80 at y=99.3, +2.00 at y=303.4 —
  exact to 0.01 px, re-derived independently by the judge; 33/455 =
  488/455 − 1 is the 1.0725 differential exactly; 1 − 33/455 = 0.9275 ≈
  "~0.95"). The warp was an analysis-placement artifact of stale
  whole-window geometry (the OS window rect is not a canvas mapping — the
  wave-8 crop 310,60,962,548 it assumed was removed from the live chain by
  the wave-9 crop law).
  **Disposition (three legs, all verified): NO chain, renderer, goldendiff,
  or metric change.** (1) The frozen chain is the measured optimum —
  crop-shift A/B through the exact frozen chain: V0 drift vs frozen
  perframe **0.0000** [gate], every "corrected" variant loses (V1 y−2
  +1.95, V2 x+1 +1.73, V3 both +3.48 mean MAE); (2) renderer-side constants
  (well −2, port +1, SCENE_CLIP 502-vs-500) live in bioclass-guarded shared
  code — ≈0.1–0.3 MAE sub-threshold upside vs the cmp-exit-0 HARD guard;
  (3) the "warp" was stale analysis geometry — nothing to fix. Landed as
  documentation + rerunnable tool + stale-geometry warning:
  golden-capture.md §8 wave-12 subsection (law table, fingerprint
  arithmetic, 1.0725 provenance, arbitration table, bioclass cross-check,
  crop A/B, disposition); `golden/baselines/demo.meta.json`
  `registration_law` key; `golden/macos9/sessions/demo-vm-capture/meta.txt`
  WAVE-12 REGISTRATION-LAW WARNING inside GEOMETRY-V2; PROGRESS.md RegLaw
  addendum (explicitly superseding the wave-12-GATE AnchorLaw note).
  Expected numbers UNCHANGED (5.4161 @181; per-window values unchanged;
  perframe shas hold — see §1 baselines). Cites: readouts 002/003;
  judge approval readout 004.
- Named levers (demo.meta.json `stage_term` + `stage_term_wave10`; wave-12
  gate):
  - **L1** port display mapping — absorbed by the wave-9 crop; residue is a
    ~0.4% render-side scale excess (render port content 501–502 cols vs
    golden 500); a two-sided port-interior refinement could absorb ~1.3–1.4
    share — named, NOT landed.
  - **L2** per-sprite anchor_x — **REAL and stands as a named lever**
    (≤1.6 share): the divergence is horizontal, per-actor, dy 0 — actor A/B
    in raw space under the correct law: Matt VM−render (+16, 0), Gary
    (−12, ~0); the wave-10 live-metric divergence (render places Gary +16
    right, Matt −16..−26 left) survives. What is REFUTED is the y-warp that
    briefly claimed the residual, and AnchorLaw's "L2 collapse / lawTL
    render-side exact" claim — not reproducible under the correct law
    (readout 002 §2; golden-capture.md §8 wave 12). L3 re-measures with L2.
  - **L3** actor art realization — open, re-measure with L2.
  - **L4** caption metrics — placement within 1 px; the +20.2% ink ratio at
    identical extents is a golden-side capture-chain luma artifact of the
    frozen >140 display-luma threshold, not a renderer property; no landing
    can move it (golden-capture.md §8 wave 11 ink law).
  - **L5** mirror 0563 — refuted (mirrored sweep loses for both actors).
  - **L6** 441 overlay position — refuted.

## 4. Law catalog [FINAL as of today]

| Law | Statement (one line) | Row / source |
|---|---|---|
| Placement K | ACTOR_K=(59,14) + SCENE_AT=(69,21) + caption y0=311 from the v2 joint sweep (matches the instrument derivation (59.5,15.5); v1's stretch had dragged K to (59,29)) | PROGRESS.md:31 (33f/33g/33j) |
| Verbatim anchor | blit dest = viewobj_xy + cache[0x14]/[0x16] verbatim (hh16_raw.c:33560-61); net ΔX=word@+2, ΔY=word@+0 via the QD-Point y-first caller; killed the "Stella head-patch" worst cluster | PROGRESS.md:31 (33g) |
| Scene-rect clip law | port-object bounds (FUN_1098_0e39) + stage double-intersect/union (FUN_1020_1f10); per-blit reject-empty else per-edge clamp x/y-independent (FUN_1118_0de0); recomp SCENE_CLIP (69,21,571,273) | PROGRESS.md:32 (1306) |
| Pagination + flips mechanism | one caption page per chopped speech span (FUN_1158_39be WordReplace → FUN_1158_3c10 chop, 76-byte cap), proportional tiling; LUT `flips` binding ships dormant — the ±4-frame best-match slide makes flip phase metric-invisible (bound run 7.9396 == baseline) | PROGRESS.md:76 (1403 + golden-caps Δ3) |
| Caption atlas Times-14 | golden captions = Times-14 strike (TNR-14 == Apple Times-14 metrics); hybrid atlas = TNR-14 glyphs under s090 rules + golden-carved advances (45 trained chars, ridge LSQ); font-times14-carvedadv.bin == pinned font.bin (15214 B, sha 1666b5db…) | PROGRESS.md:60 (1825) |
| Scene +24 law | op-18 field0 = the shot's scene key: scene = field0+24, backdrop = Im08 family scene×10; demo-proven 11→35, 12→36, 14→38, 20→44, 36→60; 68 → SCNE 92 absent → stage clear; direct field0→SCNE refuted for op-18 (SCNE 14 = "mad scientist's lab"); the +24 arithmetic is OP-18-FEATURE-ONLY — op-8's A field carries the SCNE id directly (next row) | demo.meta.json SHOT LAW; PROGRESS.md:69; V100Scene addendum |
| Opening scene-set law (op-8) | op-8's A field = the SCNE id DIRECTLY, no +24: jjfood `<<8 17 0 …>>` → Im08 170, philned `<<8 11 0 …>>` → Im08 110, `opening_scene` issued at tick 0; NCC sweep of all 54 corpus backdrops picks the same backdrop for every play's opening (jjfood→Im08 170 med NCC 0.6674; philned→Im08 110 med 0.661–0.82; the +24 candidates 35/41/43/50 score ≈0) and the SCNE names corroborate (11 "spaceship", 17 "cafeteria / at the food counter", 19 "alien world", 26 "operating room"); act-1 verdict: one op-8, zero op-18, no scene re-set — the opening backdrop persists for the whole play | PROGRESS.md V100Scene addendum |
| Restage law | an op-18 shot's placement list IS the complete onstage cast — every unlisted actor goes offstage; [68,0] rests everyone (engine validation strings, FUN_1158_24f1) | demo.meta.json WAVE-6 (1) |
| Trailing-drain law | after speech completion, deferred stage events pace in stream order: first Op at speech_end, each later sound charges its PCM drain (len/2/SAMPLES_PER_TICK), each Title pushes style×30 hold; demo trio 2913/2958/3018 vs VM 3135/3180/3242 relative-exact, closed by the wave-7 LUT re-bind | demo.meta.json WAVE-6 (2) + WAVE-7 |
| Op-timing law | FUN_1158_02ea pump: a speech token blocks its LUT window until the done-poll, so following stage ops (Shot/Title) release at the para's speech completion; ops before all speech run at the first speech start; sounds/poses/moves stay at the dispatch tick; demo 37.5645 → 34.94 | PROGRESS.md wave-5 OpTiming (play_hhi.rs) |
| Compositor applier | FUN_1188_0e6e: exactly 8 far-call sites by kind (reloc-xref, tools/xref_0e6e.py); order = 1d80 shift → 1190_03fc END-batch → six painter pairs keyed rec+0x14 → prev==1 narrator erase → 1138_1f09; ported as apply_compositor_kind, A/B byte-identical on both plays | PROGRESS.md:35 (wave-4 Compositor) |
| Mirror flip-back | FUN_1170_1b03 (poll chain 1018_2150 → 1170_18f9): 0563(token,1) at own speech start (33040), 0563(token,0) at own speech end (33045); teardown 11a8_085d (35953); fade-out sweep 10f8_064a clears +0x14 scene-wide (18601); initial-facing = 1170:1c97 cast-DB membership boolean, recomp constant = corpus projection | PROGRESS.md:36 (ledger-push + wave-11 LedgerFinal) |
| insertTokenGeneral | FUN_1148_33a6 recovered from raw NE bytes (Ghidra stack-garbled): Show::insertTokenGeneral — nil-token raise (11c0:2b06), vt+0x34 walk ×3, predecessor lookup, api+0x90 record fetch; the 14 call sites pass scene/token/index only | PROGRESS.md:74 (wave-4 GetInstr) |
| Fades + op-14 wiring — SUPERSEDED 2026-10-13 (Op14Truth) | the wave-12 fade read is RETIRED: op-14 is the show/sound-wave "SUND" audio-object host call (api+0x4fc), dispatch LOG-ONLY — no palette/framebuffer mutation exists anywhere in seg 1028, so the fade_out/fade_in frame pass and the FADE_RAMP_TICKS=15 constant are DELETED and no visible fade exists in any corpus capture ("fade" was a misnomer); philned 35.6875 → 35.1957 at the landing; 155f/15fe still decode 064a = scene-wide facing clear, NOT a FadeToBlack; bioclass/demo stay byte-identical | PROGRESS.md:40-41 (wave-12 FadeWire, superseded) + Op14Truth addendum |
| v100 parse law | Chunk index = scanf whitespace-skip + signed digits; remainder on the header line is NOT the index; v100 body offset = first `<<` after the index (parse.rs:184-217) — the 4 version-100 corpus plays now parse unmodified | PROGRESS.md wave-12 GATE ParseGuard; row PROGRESS.md:88 |
| Map-span compile | Act = type-2 Map slot region; SubString = end-exclusive (start,end) raw-buffer span; paragraphs compiled per act in Map-section order (tokens.rs:6-69) — fixes the philned per-act cue re-walk | PROGRESS.md wave-12 GATE CompileActLaw |
| Scene-sound ambience | op-5 sound id ≥1500 → scene ambience (SCNE[8:10] = 1500+scene) — REFUTED as the cut driver (its demo cues 1538/1544 co-fire with shot ops mapping to the same scenes; cannot express the 68 clear); stays correct as the ambience pairing behind bg_override; never fires on the user corpus (all op-5 ids <1500) | golden-capture.md §8; PROGRESS.md wave-11 CorpusSmoke |
| Shot feature-id | player.shot() cuts on the SCNE table (all 51 SCNE records carry their Im08 family): present → set_bg_id(scene×10), absent → stage cleared; never test scene existence against the Im08 family (the 9xx band is prop sprites) | demo.meta.json SHOT LAW note |
| Corpus op-8 / op-12 [LANDED — typed decode + wired runtime consumers (V100Scene)] | op-8 = compound title + staging `<<8 <sceneKey> <open> <Title\0> <count> (<slot> <x> <y>)…>>` (version-100 analog of op-9 with two embedded position records) — Command::Opening, immediate: host.title(open rides the style channel; op-8 has no op-9 style) + opening_place per record in file order (place write x/y/visible, no pose/mood/z, no restage); op-12 = per-slot two-state {1,2} toggle (88 hits corpus-wide at parse level — Brndead 7 / hippie 4 / jjfood 17 / philned 60 — zero in demo/bioclass; dispatch level = 90 events because philned's Map-slot act region includes 2 toggles outside the Chunk body, per the compile caveat) — Command::SlotState, host.slot_state LOG-ONLY (visual law unresolved → log + carry, no StageActor field); mirror invariant: hwh-logic decode_record carries both arms + is_string_op guards a Map-line op-8 (`8 `/`8\t`); pins green: v100_opening_token_decode_pins (4 plays byte-pinned incl. jjfood open=0, x=−67) + v100_opening_and_slot_state_dispatch (Brndead `title 1 "Braindead in the O.R."`, opening_place 9 120 34 / 4 317 46, 7 slot-states, no bad-instruction lines); zero unknown-op lines in all four corpus events.jsonl. Runtime consumers WIRED + visible-output verified (V100Scene): host.title/opening_scene drive the stage — op-8 issues opening_scene at tick 0 with the A-field SCNE id (§4 Opening scene-set law; the corpus post-renders improved 54.7057→12.9807 / 35.6875→9.2232 through this wiring); op-12 slot_state remains dispatch + log-only carry. The decomp-side consumer functions stay unlocated; the variant/seam documentation stands | hwh-hhi/src/{parse,model,lib}.rs + tests/parser.rs; hwh-logic/src/{dispatcher,dispatch,tokens}.rs; wave-11 CorpusSmoke anomalies 2-3; org OpImpl slice 2026-10-12; PROGRESS.md V100Scene addendum |
| Bg x-fill (port interior) [LANDED — BgXFill, wave-17] | the scene bg draws 1:1 — 500 cols at canvas x=70 (port interior [70..570); frame cols 69/570 stay chrome; y already 1:1, 250 rows at y=21) — the prior 500→502 fill at x=69 put bg col 0 on frame col 69 and lagged 1 source col right of canvas col 321 (floor((c−69)·500/502) == c−70 only while the lag < 1 col), so every bg feature right of col ~321 sat +1px right of the VM; supersedes the wave-10 L1 "≈0.4% render-side scale excess" naming (that residual WAS this law — it hid because the old NCC registration check ran at 250×125 where 2 cols/500 is sub-pixel) | player.rs Port-geometry comment; PROGRESS.md wave-17 addendum; demo.meta.json WAVE-17 note |

## 5. Known approximations + refuted folklore [FINAL]

Enumeration per the librarian brief (PROGRESS.md read in full at close) +
the RegLaw chain (org 002/003/004). Each entry: statement — verdict — cite.
Counts: **30 refuted-folklore entries, 18 approximation entries.**

### Refuted folklore (30)

Registration / metric family:

1. AnchorLaw demo-chain y-warp (+16.8 head / +2.0 desk, "~0.95 vs 1.0725")
   — REFUTED: no y-dependence exists anywhere in the chain; both numbers sit
   exactly on the superseded whole-window placement error
   dy_ww(y) = 24 − (33/455)·y (analysis-placement artifact) — the true law
   is piecewise (+1,0)/(0,−2), see §3 — golden-capture.md §8 wave 12;
   PROGRESS.md RegLaw addendum; org readouts 002/003, approved 004.
2. AnchorLaw "L2 collapse / lawTL render-side exact" — NOT REPRODUCIBLE
   under the correct law (raw-space actor A/B stays Matt (+16, 0) / Gary
   (−12, ~0): horizontal, per-actor, dy 0) — golden-capture.md §8 wave 12;
   readout 002 §2.
3. L2 per-sprite anchor_x as the demo residual OWNER — REFUTED as owner
   (the "warp" briefly absorbed the attribution); the divergence itself
   REMAINS REAL as a horizontal lever (§3 L2) — PROGRESS.md wave-12 GATE
   AnchorLaw (superseded in part) + RegLaw addendum; readout 002.
4. v1 whole-window golden incl. OS chrome — REFUTED as methodology (it
   inverted registration decisions); superseded by the AMENDMENT-2 v2 crop
   chain — PROGRESS.md 33j; §1.
5. "DEMO draws captions BELOW the stage vs BIOCLASS on-stage — per-play
   caption channel" — REFUTED: comparison-crop artifact (the stage-interior
   crop pushed golden captions outside the frame); engine law: NO per-play
   caption channel — both plays draw captions in the SAME fixed band below
   the port — golden-caps wave (evidence crops
   recomp-demo-hhi-lut/caption-evidence/); GEOMETRY-V2 sanity note,
   demo-vm-capture/meta.txt.
6. Recorder-tone modeling into the render — REJECTED: linear tone map
   worsens every band, per-channel LUTs +24.7% overfit; the tone LUT is
   archived and never enters the render (it is the recorder's treatment of
   the signal, not the game binary's output) — CEO ruling 20261011-1750;
   PROGRESS.md 20261011-1750; §2.

Demo/corpus law family:

7. op-5 scene-sound ≥1500 as the shot-cut driver — REFUTED as the cut
   driver (demo cues 1538/1544 co-fire with shot ops mapping to the same
   scenes; cannot express the 68 clear); STAYS CORRECT as the ambience
   pairing behind bg_override (never fires on the user corpus) — §4
   Scene-sound row; PROGRESS.md wave-11 CorpusSmoke.
8. Direct field0→SCNE mapping — REFUTED for op-18's field0 (SCNE 14 =
   "mad scientist's lab"); the op-18 law is scene = field0+24; op-8's A
   field maps DIRECTLY (jjfood 17→170, philned 11→110 — the direct map
   survives only as op-8's true behavior) — demo.meta.json SHOT LAW;
   §4 Scene +24 + Opening scene-set rows; V100Scene addendum.
9. L5 mirror 0563 — REFUTED (mirrored sweep loses for both actors) —
   demo.meta.json `stage_term`; §3 levers.
10. L6 441 overlay position — REFUTED — demo.meta.json `stage_term`; §3
    levers.
11. Caption ink "renderer boldness" — REFUTED: golden ink at the frozen
    >140 display-luma threshold is chain luma (golden-side capture
    artifact), not a renderer property; a Python replica of the chain is
    byte-identical on all 16 pages and 255 renders nothing —
    golden-capture.md §8 wave 11 ink law; tools/ink_law.py.

Decomp / cover-doc family (Ghidra garbles + annotation fictions):

12. Wave-5 EyeOverlay "eye overlay frame 0x38 hidden" — REFUTED: pure
    folklore; no id-0x38 cel/frame exists in any show/hide/talk path (the
    0x38 sweep finds only stack slots −0x38, api-table offsets
    DAT_11c0_4f10+0x38 = SetImageAndMoveBy, and the selector address
    FUN_1060_0381); real ids are 0x386/0x387/0x3aa; corollary: NO per-frame
    eye animation exists anywhere in MAIN16 — face/eye/mouth overlays are
    binary event-driven swaps — PROGRESS.md wave-5 EyeOverlay addendum
    (VERDICT at PROGRESS.md:857-861); rows 35/62.
13. window_manager.cpp cover-doc glosses — REFUTED: "Double-buffer
    initialization / allocates gFinal and gDressed" on FUN_1030_0ed2 (row
    25 is a 3-line seg-1068 rope offset getter, wave-10 relabel) and
    "advances animation frames, processes sprite movement" on the WM_TIMER
    row 28 (movement is the thing-VM FUN_1020_1412) — PROGRESS.md wave-10
    relabels (rows 25, 28); 33r/33t addenda.
14. module_utility.cpp "play/stop/set volume" annotations on
    FUN_1008_0ef8/100d/103c — REFUTED: thin api-dispatch forwarders, zero
    arithmetic (rows 64-66) — PROGRESS.md 33u.
15. queue.rs — FABRICATED from a non-existent animation.cpp cover doc;
    DELETED when seg 1120 proved to be the far-heap manager — PROGRESS.md
    33r.
16. Seg-1120 "timer queue" premise — REFUTED: far-heap memory manager (tags
    0x11111111/0x22222222/0x33333333, freed stamp 0x99999999); Player's
    dead TickQueue + timer_fire deleted (rows 42-44) — PROGRESS.md 33r.
17. "Priority ctor tables" on FUN_1138_0363 — REFUTED: the note belonged to
    the init-table walk; all 13 targets are CRT-only (rows 22-23 → no-op,
    native recomp init) — PROGRESS.md wave 9.
18. "op 15 payload" claim on FUN_1068_3cdd — REFUTED: unsupported, dropped
    (row 49) — PROGRESS.md 33r.
19. FUN_1148_33a6 "Bad_instruction_type_in_ActionSe" attribution + six
    scout-caller error strings — REFUTED Ghidra stack garble: the real
    raise is "Attempt to insert a nil token…", and 11c0:2cc8 belongs to
    1178:0x04ec (row 74) — PROGRESS.md wave-4 GetInstr.
20. Speech format "<< %hd %s %s >>" attribution and the
    "Trouble_with_StopSpeech" literal — REFUTED: Ghidra stack artifact;
    the literal does not exist in MAIN16 (rows 77/78) — PROGRESS.md wave-4.
21. FUN_1018_23d0 run-1 "text draw" anchor — REFUTED (pose-list setup;
    1403 relabel, row 61); the "tickets/015" cite was a missing file —
    PROGRESS.md 1403; 33v.
22. ResProxy "movement interpolation" — REFUTED (row 51: MAIN16-only editor
    resource proxy, sole caller = the shell get-or-load FUN_10b8_07a5); the
    "13-entry table @0xb6c" was the SCNE slot mid-table — real shape =
    12-fourcc compare chain @0xb5c + unreachable 0xffff sentinel —
    PROGRESS.md 33v; wave-6/7 corrections.
23. 0f2b "main game loop" label — REFUTED (row 62: token enter/exit
    maintenance); wave-5 "zero xrefs" SUPERSEDED by the pinned caller
    1188:0x141c (wave-8) — PROGRESS.md 33v; wave-8 ledger sweep.
24. Seg-1020 "Objects with higher z-order are drawn later" — REFUTED: the
    engine has NO z and NO sort; draw order = the 0x5648 circular ring walk
    (the recomp's player-side painter sort is golden-validated recomp-side
    policy, no engine counterpart) — PROGRESS.md 33s;
    hwh-host/src/layers.rs:18-22.
25. 33e mirror "never resets" verdict — SUPERSEDED by the flip-back law
    (it modeled the family channel only, row 36); the "1060:1c97" cite was
    garbled → real code is 1170:1c97 (wave-11) — PROGRESS.md ledger-push;
    wave-11 LedgerFinal.
26. SCNE [A,X,A,Y] trailer — REFUTED as runtime-read data: editor-side;
    playback treats SCNE as an opaque acquired resource — PROGRESS.md
    wave-6.
27. Row 75 "executor 1198:1662" — REFUTED mislabel (a destructor read as
    dispatcher; the real dispatcher is the head vt[1]); the "done-mask
    +0x8c interplay" premise is false for the 02ea drain range —
    PROGRESS.md wave-7.
28. Playback applier "lost jump table" — REFUTED: three-pass je-chain, no
    table (rows 70-73) — PROGRESS.md wave-8.
29. FadeOutDims "dims" pair — REFUTED: it is a far pointer (2×u16 carrier
    kept, docs corrected); ticket-012's "palette ramps" REFUTED — no CLUT
    mutation anywhere in seg 1028 — PROGRESS.md ledger-push wave.
30. UNMAIN16 "resource manager" — REFUTED category error: 2 exports, zero
    file I/O (the unlock script-engine DLL; RF loading is static in
    HH16/UNLOCK seg 10a0) (row 90) — PROGRESS.md 33n.

### Approximations (policy constants / model-shaped readings) (18)

1. ~~FADE_RAMP_TICKS=15~~ RETIRED 2026-10-13 (Op14Truth): the constant is
   DELETED together with the fade frame-pass — op-14 is a log-only "SUND"
   audio-object host call, so no transition exists to pace; the wave-12
   policy note is kept only as history — PROGRESS.md Op14Truth addendum;
   §4 Fades row supersession.
2. Initial-facing recomp constant (15/16 mirrored) = corpus projection of
   the 1170:1c97 cast-DB membership boolean — byte-identical on every
   captured state; a general-form divergence (an opening cast without 15/16
   onstage) has no captured surface (row 36) — PROGRESS.md:36; wave-11.
3. Caption atlas is a capture-derived hybrid: TNR-14 glyphs under s090
   rules + golden-carved advances (45 trained chars, ridge LSQ; untrained
   natural q4), generator machine-bound — supersedes BY DESIGN the engine
   GDI font-config chain (row 60) — PROGRESS.md:60 (1825); §4 row.
4. LUT `flips` binding ships dormant: the ±4-frame best-match slide makes
   flip phase metric-invisible (bound run 7.9396 == baseline) —
   PROGRESS.md:76; §4 row.
5. HostHooks act-walk gate = None: the act walk has no caption pages to
   gate state ops on, so every action issues immediately (the arm path
   drains as the matching host call) — hwh-logic/src/dispatcher.rs:78-80
   (verified on the current tree).
6. Demo golden audio = TTS-only; bioclass golden audio silent at source
   (QEMU 10.2 Sound Manager wedge T8); audible TTS stays a gated thread —
   PROGRESS.md 33j; golden-capture.md §4/§7; §1.
7. The op-2/op-4 pose_list_family column is a 5-pair MEASURED table (1502
   laugh, 1503 get angry, 1601 open a book, 1604 growl, 2002 cry):
   list IDENTITY is ACTN-backed, the family mapping is loader-derived (rows
   37, 53-55) — PROGRESS.md 33p.
8. Registration constants are instrument-chosen (ASM-grounded laws):
   ACTOR_K=(59,14), SCENE_AT=(69,21), caption y0=311, SCENE_CLIP=(69,21,
   571,273) (rows 30-32) — PROGRESS.md:30-32 (33g/33j/1306); §4 rows.
9. Pagination tiling for >1-span segments is "match-mode policy,
   round-half-up" proportional by span bytes — PROGRESS.md 1403; §4 row.
10. Row 79 `apply_passes` is a model-shaped reading: in the decomp the
    +0xbb and done-poll(+0x7f) gates guard only the apply body, not
    RemoveAt — PROGRESS.md:79.
11. Row 75 slot drain is a per-thing POSITIONAL mirror recomp-keyed by
    char_id — documented latent divergence (a thing gated OFF is skipped
    without touching its slots; unmeasurable on golden plays, wave-7) —
    PROGRESS.md:75.
12. hwh-hhi parse labels 1=Pose/2=Mood/4=Facing vs the MAIN16 kind table
    2=Pose/4=Mood (rows 70-73 / jobs.rs): numeric dispatch identical, the
    labels disagree — left as-is (wave-8) — PROGRESS.md wave-8.
13. Seg-1198 executor interior (1198:1662) is absent from the decomp: a
    consumed STOP is modeled at the seam as closing active spans;
    SVTextToPhon→SVNarrate ordering is [INFERENCE] (rows 77/78) —
    PROGRESS.md wave-4.
14. Row 74 residuals: HH16 handler semantics for api slots +0x58/+0x8c/
    +0x90 (1020:013b), vt slot-13 identity (1148:02a2 disassembles as
    data), 1190:1e56/1de1 bodies — PROGRESS.md:74 (wave-4).
15. Row 35 painter interiors (FUN_10a0_049a/04f4), slot art fields, four
    sprite families, and 1018_1c8c/1eb6 internals sit behind the
    apply_compositor_kind hook — zero visible-output impact —
    PROGRESS.md:35 (wave-4).
16. Demo LUT caption windows are CLICK-anchored (user read-time baked into
    segment ends; ±0.5 s at 2 fps): mid-play op-timing gaps +87…+480 ticks
    and the P11 trio co-fire are LUT-bound, not engine laws (wave-5) —
    PROGRESS.md wave-5 OpTiming.
17. Corpus-scope report-only divergences (neither fires on demo/bioclass
    shape): compile_act re-walks all chunks per type-2 region (2-act plays
    dispatch the whole op stream twice — philned), and speech binding drops
    dense-handoff paras corpus-wide (locate_text 16-byte probe vs
    version-100 interleave) — PROGRESS.md wave-11 CorpusSmoke; wave-12
    CompileActLaw.
18. Rows 22-23 native recomp init replaces the CRT-only init/exit table
    walk — byte-equivalent for engine state (wave 9) — PROGRESS.md wave 9.

## 6. Remaining surface [FINAL — corpus refresh as of 2026-10-16]

- **Walk-stepper pair — LAW LANDED 2026-10-13 (WalkGeom; the scope note below is the pre-landing record)**: Walk = 0x0f /
  WalkTo = 0x10 job kinds are decoded and landed in
  hwh-logic/src/jobs.rs (`JobKind`, 1110:1536 family; armed slot +0x22
  shared with Move; `kind_body` Walk/WalkTo == Move body is the fork
  point). The walk-cadence law itself is recovered (N = trunc(dist/speed),
  ONE step/engine tick, 16-bit C-trunc interpolation i=1..=N inclusive;
  speed default 8 is [INFERENCE] — engine-side init from actor
  thing+0x2b; `speed` is not written anywhere in MAIN16). jjfood is the
  walk oracle: corpus walk census N=49 walk-INS — 3× op-15 Δ(395,5) →
  N = trunc(395.03/8) = 49 each (≈1.63 s ≈ 3-4 captured frames @2 fps —
  strongly visible) + op-16 JJ exit walk; philned carries a second N=49
  (Charlotte); 005's two op-15 walks are N≈13/14 (marginal at 2 fps);
  hippie has ZERO op-15/16 (not a walk surface). The green
  `tokens::tests::jjfood_binds_every_speak_record_in_its_own_span`
  (tokens.rs:523) pins the play binding. Rows 52 (FUN_10c0_134c,
  PROGRESS.md:52) + 64 (FUN_1008_0ef8, PROGRESS.md:64) are the flip gates:
  they flip deferred→matched/ported when the walk-stepper lands with
  golden visible-walk evidence AND bioclass/demo stay byte-identical AND
  the suite is green — the original unblock condition stands (PROGRESS.md
  wave-11 deferred audit names it verbatim). No shipped play contains a
  walk on screen (golden-capture.md §7; demo walk-in disproven on-screen;
  bioclass-vm-capture between-scene walking named as material) — the
  capture also arbitrates the materialize law (walkers are never staged
  pre-walk).
  - RESOLVED 2026-10-13 (WalkGeom): op-15 walk-INS enter from per-actor
    offstage ENTRY anchors at TARGET = staged + (dx,dy) — arithmetic-exact on
    all four corpus walk-ins (−47+395=348, −67+395=328, −56+395=339,
    −262+395=133; y-law a.y −= dy = the oracle pins 17/16/29); op-3 pins
    retarget from the walk JOB's interpolated position; N = trunc(|Δ|/8)
    unchanged. Landed in hwh-logic/src/walk.rs (corpus_entry_x/
    corpus_staged_pos + tests) and the play_hhi WalkDriver; unlisted slots
    keep frozen behavior.
- **Corpus golden verification — FINAL 2026-10-13 (post-V100Scene CertFold
  refresh; per-play numbers as of the wave-17 LandLevers re-freeze —
  philned since 6.59 → 6.55 at the wave-18 CelBlink overlay, and the whole
  table restamped by the wave-19 cert fold below)**: REFRESHED 2026-10-16 —
  the per-play numbers below are the 2026-10-13 record; the CURRENT
  frozen matrix (wave-20/21 re-freezes, pinned in
  `golden/baselines/*.meta.json`) reads bioclass 7.7410 @1689 · demo
  4.7891 @181 · 005 7.4849 @281 · philned 6.1700 @506 · jjfood 10.1945
  @435, all pairs < 20. The 2026-10-13 record: all three captured
  corpus plays verified end-to-end through
  the LUT chain against the CURRENT re-renders
  (recomp/target/scene8/{play}-x1law + perframe, the wave-17 BgXFill
  re-render, frozen flags/LUTs) — **005 7.4864 @281 pairs, <20: 281/281**
  (6.6899 @353 at full clamp-20000 coverage; skipped 72 = static VM tail
  140.2..175.7 s; crop 316,84,957,539; chain 20.0613 wave-13 → 8.5942
  MissingScene → 7.7082 FireLag → 7.6929 castlaw → 7.4864 BgXFill
  current), **jjfood 10.72 @435 pairs, <20: 435/435** (skipped 0; clamp
  6501; 12.9807@374 clamp-5595 → 11.0182@435 clamp-6501 → 10.72 current),
  **philned 6.59 @506 pairs, <20: 504/506** (skipped 0; 9.2232@506 →
  7.2104 castlaw → 6.59 current; the two >20 rows are ticks 5/20 @
  ~34.7 — the VM's pre-play stage vs the render staged at tick 0). Every
  play improved under the wave-17 bg x-fill law; all five baselines
  re-frozen on the law-backed improvement (CEO ruling 2026-10-13).
  Historical run-delta class: the pre-BgXFill scene8 scratch perframe
  headers read 12.9762/9.2181 vs the then-stamped 12.9807/9.2232 (±0.005 on
  the mean — the same run-noise class the wave-13 refresh flagged at
  0.0061); the frozen-chain Python replica reproduces the on-disk
  perframe rows at delta 0.0000 on all six pinned rows per play
  (tools/corpus_residual_decomp2.py gate), so the delta is render-run
  noise, never chain drift. The jjfood/philned decode is four laws + one
  resolution: (1) the Opening scene-set law (V100Scene): op-8's A field
  carries the SCNE id DIRECTLY — no +24 (+24 stays op-18-feature-only);
  jjfood `<<8 17 0 …>>` → Im08 170, philned `<<8 11 0 …>>` → Im08 110;
  opening_scene at tick 0; NCC sweep of all 54 corpus backdrops picks the
  same backdrop for every opening (jjfood→Im08 170 med 0.6674;
  philned→Im08 110 med 0.661–0.82; the +24 candidates 35/41/43/50 score
  ≈0) with SCNE names corroborating (11 "spaceship", 17 "cafeteria / at
  the food counter"); act-1 verdict: one op-8, zero op-18, no scene
  re-set — the opening backdrop persists for the whole play. (2) The
  MissingScene fill law (005): op-18 absent-SCNE with feature ≠ 68 does
  NOT clear the stage — the engine's flat port placeholder shows through
  (palette 127 ≈ (111,110,113); measured gray window ticks 2745..3929
  46.76 → 6.05); feature 68 stays BLACK by design (SCNE 92 never
  exists). (3) op-14 = the show/sound-wave "SUND" audio-object host call
  (api+0x4fc), dispatch log-only — NO palette or framebuffer mutation in
  seg 1028; the wave-12 fade frame-pass + FADE_RAMP_TICKS are deleted and
  no visible fade exists in any corpus capture ("fade" was a misnomer;
  philned 35.6875 → 35.1957 at the landing). (4) The FireLag op-fire law:
  stage ops fire at the FOLLOWING para's speech start; the four op-firing
  LUT window ends extended into the measured cut windows (data-only; 005
  8.5942 → 7.7082). (5) Walk RESOLVED (WalkGeom): op-15 walk-INS from
  per-actor offstage entry anchors at TARGET = staged + (dx,dy),
  N = trunc(|Δ|/8) — see the walk bullet above. Para-15 onset 94.0
  CONFIRMED 2026-10-13 by the supplemental >30 px scan (the philned
  sub-threshold rule): the 46 px VM-2796 blip is an isolated 1-sample
  flicker — 0 px at 2781/2811, full 251 px at 2826, 8/46 shared px with
  the caption ink — no typing ramp, onset 93.5 refuted, segments
  unchanged. Unlock-gate law unchanged: the four v100 plays refuse
  original-Hollywood shows behind "Unlock Hollywood" pre-unlock (rows
  89/90); wave 14 opened the gate in the golden VM and jjfood/philned were
  captured post-unlock (005 is the only v110 play, captured directly; the
  recomp's headless plays-everything remains a recorded divergence by
  design; runtime op-8/12/14 evidence flows from the post-unlock
  captures, op-14 redecoded per (3)).
  ResidDecomp v2 verdict (2026-10-13, CertFold — the v1 dark-stage-era
  decomposition is superseded for the backdrop channel, its METHOD stands:
  chain replication → static spans → region split → levers; re-run
  against the post-V100Scene renders, tools/corpus_residual_decomp2.py;
  JSON + heat/side PNG artifacts installed in
  user-corpus-captures/{jjfood,philned}/analysis/, v1 artifacts
  untouched): chain gate delta 0.0000 on all pins, both plays. Region
  split (metric 125×250 luma, share of full MAE, all rows): port 82.6%
  (jjfood, mean|d| 25.4) / 77.5% (philned, 16.9); caption band 5.9% /
  8.7%; top chrome 2.2% / 3.0%; sides 3.7% / 5.2%; bottom chrome 0.2% /
  0.2%. Floor statement: T1 capture self-noise within static spans 1.30 /
  1.53; observed recomp-vs-VM static MAE 13.00 / 9.09; systematic
  remainder (render vs span-mean golden) 13.02 / 9.59 — the static
  residual is ~100% systematic, and the v1 finding "no backdrop ever set;
  port luma R−G −124.5/−69.8, Spearman 0.051" is CLOSED (port mean
  offsets now −4.02 / −7.35; static row/col profile NCC 0.73–0.94).
  Lever ranking (residual owner order): (a) actor/cel REALIZATION inside
  the correct backdrop — whole-port free-fit gains nothing (jjfood static
  25.38→25.45; philned 27.29→51.52; no placement offset exists, RegLaw
  dy==0 confirmed) and masked actor sweeps gain ≤1.7 MAE (≤6% of the port
  band: jjfood static best (−1,0) 24.30→23.54 NCC 0.744→0.747; philned
  (+2,0) 32.12→30.41; NCC 0.63–0.75 static, 0.43–0.58 dynamic even
  aligned), with a port tone component (render −4.0/−7.4 luma; chroma
  +6.2 greener jjfood / −5.0 philned); (b) act-loop CONTENT divergence —
  the render replays act-1 (approximation 17 re-walk): philned late rows
  match act-1 content at tick 1475 with R-R MAE 7.39 vs VM-VM 6.26 (the
  VM's post-timeskip content genuinely differs from its act-1 content),
  late statics 11.7 vs mid-play 8.3 (+3.4); jjfood both sides repeat
  act-1 content (R-R 4.16, VM-VM 1.84 at the tick-0 match) — lever small
  (+2.4 late); (c) captions — placement exact (bbox ≤4 px both plays),
  ink +27% jjfood / +16% philned (golden-side chain-luma artifact,
  wave-11 ink law), band share 5.9% / 8.7%; (d) OS chrome — top-bar luma
  −7.99 both plays (2.2–3.0% share), sides 2.4–2.8%; (e) philned
  pre-play transient — 2 rows @ 34.7, +0.09 net on the mean. Pre-dawn
  history unchanged: the GoldenResume/CorpusGolden lanes' 22 h VM was
  T15-wedged, relaunched (traps T14-T18 recorded,
  user-corpus-captures/MISSION.md); the 005 pre-play BLACK stage suspicion
  is MOOT — the black stage is 005's real pre-play state and the game ran
  005 to natural completion on capture.
- **Wave-19 cert fold (2026-10-13) — corpus table restamped, three queue
  items dispositioned; NO code changed this wave, every frozen gate held**:
  - Corpus table (all numbers re-receipted or stamp-cited): **bioclass
    7.7410 @1689** — the byte-identical gate RE-PROVEN from a cold start
    post-reboot: fresh render → goldendiff → cmp vs
    `golden/baselines/bioclass.perframe.txt` exit 0
    ('GATE-BYTE-IDENTICAL'; receipt re-verified on this tree at
    `target/gd-render-bioclass/gate.perframe.txt`); **demo 4.8894 @181**
    (skipped 6; frozen baseline untouched since the wave-17 re-freeze)
    (superseded wave-20 2026-10-13 re-freeze: **demo 4.7891 @181**,
    median 4.59 — golden/baselines/demo.perframe.txt + meta restamped,
    superseded perframe sha256 d3c11148… recorded; wave-20 gate);
    **005 7.6929 @281** (<20: 281/281, median 8.64, skipped 72 = static
    VM tail — the CertRefresh current-tree re-metric stamp,
    `PROGRESS.md` CertRefresh addendum: 7.7082 → 7.6929; the wave-17
    LandLevers row (7.4864 @281 on the like-for-like m4199 window,
    6.6899 @353 full clamp) and its scratch receipts were removed in
    the post-reboot target clean, so the table stamps the
    standard-receipt value — a table-basis change, not a behavior
    change) (superseded wave-20 2026-10-13 re-freeze: **005 7.4849
    @281** — golden/baselines/005.perframe.txt + 005.meta.json written,
    superseded 005-lut perframe sha256 0adfc86e… recorded; wave-20
    gate); **philned 6.55 @506** (mean 6.55, median 6.33, <20:
    504/506) and **jjfood 10.72 @435** (median 10.96, <20: 435/435) —
    both reproduced EXACTLY this wave from fresh frozen-flag renders
    (`recomp/target/castfair/ab.log` STEP-1 calibration vs the
    CelBlink/LandLevers stamps).
    (superseded wave-21 2026-10-13 facing-law landing: **philned
    6.1700 @506**, **jjfood 10.1945 @435** — op-12 = absolute stage
    facing, 46/46 jjfood + 3/3 philned VM events; bioclass/demo/005
    byte-identical, dormancy proven; reviewer APPROVED-SHIP; references
    `recomp/target/facing/{philned,jjfood}-w21.perframe.txt`; see the
    wave-21 fold below and the PROGRESS.md FacingLand addendum);
  - CASTFAIR DISPOSITION (2026-10-13, agent CastAB) — queue item
    'content-fair corpus metrics' CLOSED; premise resolved by the
    V100Cast law: the v100 castId column IS the golden user-selected
    cast (golden-verified, test-pinned), so the frozen corpus MAEs are
    already content-fair. Proof by the existing `--force-body` knob
    (`play_hhi.rs`, repeatable char:body, applied post-placement,
    default-off byte-identical): pinning EVERY placed slot to its own
    castId (philned {1,4,5}, jjfood {7,8,10,6,3} — per the render
    events log; the contract's pre-stated philned 1/2/4 was corrected
    by the log: slot 2 Sid is never a para speaker, so never placed)
    produced BYTE-IDENTICAL frames (diff -rq exit 0; 9182 + 6501
    files), byte-identical perframe (cmp exit 0) and Δ0.0000 means on
    both plays (6.55 @506 / 10.72 @435, both arms) — the 'cast-locked'
    label described only the pre-V100Cast numbers (12.98/9.22).
    goldendiff spatial masking of the cast regions was REJECTED as
    metric surgery on the frozen gate tool. Residual attribution per
    RESID3 (`user-corpus-captures/{philned,jjfood}/analysis/
    RESID3_SUMMARY.txt`): philned top lever = actor cel realization
    7.677 perframe-mean units (the VM Phil base art is undecoded —
    ArtieBase below); jjfood top lever = actor cel realization 12.588
    units (per-box NCC 0.31-0.52 — art CONTENT, not placement: sweeps
    give dx≈0); then chrome window-frame 0.808/1.014, captions
    0.743/0.727 (the wave-11 ink-law artifact); port backdrop tone
    closable 0.000 on both plays.
  - PHILACT1 DISPOSITION (2026-10-13) — queue item 'philned act-1
    content' CLOSED: NO out-of-span content exists. philned's entire
    golden caption sequence lies INSIDE the compiled act [1434,5393) —
    including the post-timeskip beat "Two hours pass." [3569,3585)
    (act para 023) and the final "…excellent space adventure."
    [5272,5361) (para 044); every region outside the span is only
    older drafts — Map B's backward slot [493,1199) and the appended
    story copies [5393,12193) (evidence:
    `recomp/target/philact/textdump.txt` §4/§7, produced by the
    committed example `dump_philned_text`; OCR runs + ink timeline in
    `recomp/target/philact/`). The VM's post-timeskip content
    difference vs the act-1 replay stands as measured (CertFold v2
    lever 2, +2.4 late rows), but there is no hidden third Map region
    and no act-loop re-entry with different state — Map-span law
    UNCHANGED (FIRST type-2 slot, span as written), act-loop re-entry
    refuted. Test pins in `tokens.rs`
    (`philned_compiles_one_act_first_type2_span`) lock the invariant —
    the final caption and the timeskip beat asserted inside
    [1434,5393); hwh-logic 72/72 in the wave-19 gate.
  - ARTIEBASE DISPOSITION (2026-10-13, agent ArtieBase) — FLOOR. The
    Phil pristine-idle base art is UNDECODED after a five-way
    exhausted negative: (A) whole-base sweep, all 372 ACTORS1 cels
    4000-4899 — best Phil-scale margin 1.14× (4302, 40.80 MAE_fg @
    (183,110); the lock standard is 5×); (B) residual-piece sweep
    (eyes/snout footprints excluded, 13808 px) — no lock (best 4302
    34.94, margin 1.16×); (C) cross-family sweep, 1435 dim-eligible
    cels across ACTORS1-4 + MAIN/UNMAIN — no lock; (D1) the
    never-dumped registration binaries MAIN16.DLL / UNMAIN16.DLL /
    UNLOCK.EXE contain ZERO images (NE resource tables empty / 22
    non-bitmap resources; pipeline validated by re-decoding cel 4119
    pixel-exact from ACTORS1.RF); (D2) documented piece stacks score
    WORSE than the single-piece baseline (best 2-piece stack 68.02 vs
    4302's 43.40); (D3) color-blind luma-NCC ranks the documented
    bases #162-#1422 of 1435 and all 13 extracted clut/pltt palettes —
    42 realized variants incl. master, 5 channel permutations, 23 hue
    rotations — give zero locks. Rig validated: the wave-18 anchors
    replicate exactly (eyes 4119 @ (222,114) 23.78, snout 4130 @
    (198,132) 19.71). Evidence + reproduction scripts:
    `recomp/target/artiebase/REPORT.md` (§10-12; scripts s1-s14).
    Remaining forks recorded, not pursued: off-screen engine
    composition, non-Im08 runtime decode, runtime-generated art. The
    landed CelBlink overlays (eyes + snout) stand; philned 6.55 is the
    honest floor with the base art undecoded.
    WAVE-21 AMENDMENT (2026-10-13, agent PhilDraw; evidence
    `recomp/target/phildraw/REPORT.md`) — the FLOOR is now
    DATA-PATH-COMPLETE: the idle cel id is ENGINE-COMPUTED
    {body*1000+pose*100+frame}, not stored (write chain: pose-list
    commit 1ae2 handle bind main16_raw.c:17858-59 → HH16 sprite-table
    id write hh16_raw.c:33139); LOADER SILENT-SKIP LAW: RF-absent id →
    zeroed cel obj → zero-size dest → silent visual skip, retried
    (resNotFound gated out, hh16_raw.c:32238-40); DB id_base =
    rec[+8]*1000, out-of-range → bases 7/8 (main16_raw.c:33240-42);
    ACTN roster 4 = 401-407 (cry/laugh/sneeze/stare/tap/write/yawn)
    referencing exactly 47 ids (4001-4007 faces + 4506-4551 pose-5
    bodies) — 4005-4007 absent from ALL RFs; the strip fork is DEAD
    (4002 = 614×176 fully dense, oracle NCC noise; the KEYF sub-rect
    mechanism has no RF data source); census: 4100/4108/4109/4123-4129
    RF-absent. The base is drawn through an engine-computed id path —
    'outside every measured surface' stands, now with the data path
    mapped end-to-end.
- **Wave-21 cert fold (2026-10-13) — two dispositions recorded; the
  decode fleet mapped the remaining floors; corpus table superseded
  above by the wave-21 facing-law landing (PROGRESS.md FacingLand
  addendum; philned 6.1700 @506, jjfood 10.1945 @435)**:
  - CAPTIONINKTWOCHAIN DISPOSITION (2026-10-13, agents
    ChromeInk+InkLane) — SEALED, no code change: golden corpus caption
    ink measures (213,216,148) vs recomp realized idx 65 (201,186,109),
    BUT bioclass golden ink measures (159,170,73) (core 191,202,82 —
    reproduces the player.rs p01394 provenance): the two capture chains
    (1× QEMU vs 2× h264) realize the pen differently, so each side is
    correct for its calibrated chain (current idx-65 + y0=311 stand).
    An emulated single-law change measured +0.0796 on bioclass (1317
    rows worse / 0 better). No decomp pen literal exists (3
    SETTEXTCOLOR sites = debug-text family). Pagination already
    frame-exact (32/32, 26/26); ink row: corpus −1 (343/343, 239/239),
    bioclass aligned (−0.148). Evidence:
    `recomp/target/{chromeink,inklane}/REPORT.md`.
  - CHROME BAND-ANCHOR LANE (2026-10-13, agents ChromeInk+InkLane) —
    SCOPED, not landed: band anchor −2 + pane rows + the 955/956/957
    scenery ring closes the chrome lever 0.80→0.30 (philned) /
    1.00→0.50 (jjfood); residual floor = named QEMU near-black lift +
    sips halos (chain, sealed). Ceiling from chrome+caption band
    combined (frozen-unit emulation, receipts chromeink s5): philned
    6.55→~5.77, jjfood 10.73→~9.96. IMPLEMENTATION CAVEAT: anchor
    constants must come from decomp/scene-table ground truth, not
    measured constants.
- **Per-y-band chain registration — CLOSED 2026-10-12** (org 002/003,
  approved 004): the item's premise (a y-warp registration law to land +
  re-freeze) was refuted — §3. The law landed as documentation + tool +
  stale-geometry warning; NO re-freeze was needed and none happened
  (baseline untouched: perframe shas unchanged; the tool's crop A/B V0
  drift 0.0000 is direct proof the live chain still reproduces the frozen
  baseline byte-for-byte).

## 7. Per-function ledger [FINAL]

Count basis: the wave-12 gate recount (PROGRESS.md:1673-1676) —
**47/69 landed = 68.1%** (matched 22 · ported 22 · no-op 3 · porting 1 ·
todo 1 · deferred 20; 95.9% of non-deferred rows). RE-VERIFIED on the
CURRENT PROGRESS.md on 2026-10-12 23:14 EDT (machine count over the main
ledger table's status column per the standing rule, PROGRESS.md:6-11):
identical — **no row moved** after the wave-12 recount (the op-8/12 slice
left the ledger untouched; the walk-stepper lane is docs-absent by design),
so the recount rule required no adjustment and none was applied. Residual
todo = UNMAIN16 unlock-shell row (PROGRESS.md:90); residual porting =
FUN_1098_015b WM_TIMER (PROGRESS.md:28).

### Non-landed rows (22 = 20 deferred + 1 porting + 1 todo)

| Row (PROGRESS.md:<line>) | Function | Cluster | Status | Unblock (one line) |
|---|---|---|---|---|
| :24 | FUN_1030_0be4 (window class `blt_db_window_class`) | Win16 window shell | deferred | A Win16 windowing shell surface — out of headless scope by the 33t/wave-8 precedent (hwh-host::window deleted as fabricated) |
| :26 | FUN_1030_1378 (WndProc) | Win16 window shell | deferred | Same shell dependency |
| :27 | FUN_1098_1fa3 (message pump) | Win16 window shell | deferred | Same; its decodable half (TICK_HZ=30 cadence + Real carry) already landed in clock.rs |
| :25 | FUN_1030_0ed2 (rope offset getter) | seg-1068 text piece-tree | deferred | An editor-surface port or a golden capture exercising editor text editing; the rope decode itself is on record (wave-10 relabel) |
| :45 | FUN_1068_0290 (split/rebalance) | seg-1068 text piece-tree | deferred | Same cluster unblock (33r: TEXT rope engine, not animation) |
| :47 | FUN_1068_0ea7 (insert-before) | seg-1068 text piece-tree | deferred | Same cluster unblock |
| :48 | FUN_1068_2499 (line insert + rect alloc) | seg-1068 text piece-tree | deferred | Same cluster unblock |
| :49 | FUN_1068_3cdd (split at byte offset) | seg-1068 text piece-tree | deferred | Same cluster unblock ("op 15 payload" claim dropped, 33r) |
| :50 | FUN_1068_4e4e (char→x,y layout) | seg-1068 text piece-tree | deferred | Same cluster unblock |
| :52 | FUN_10c0_134c (walk: mode + vtable+0x64 (x,y) call) | walk-stepper pair | deferred | A golden capture with a VISIBLE walk (jjfood N=49 census, §6) — the only deferral with a concrete named unblock |
| :64 | FUN_1008_0ef8 (thin forwarder → thing+0x34=−2) | walk-stepper pair | deferred | Same (33u: zero arithmetic; entire reachable behavior is the walk effect) |
| :82 | FUN_1080_1150 (RegistrationDlgProc) | dialog UI shells | deferred | Ticket chain 024 → 025 → 026/027 (no window shell headless); the keygen LAW is matched+frozen+tested in hwh_logic::registration |
| :83 | FUN_1080_2633 (VoiceSelectDlgProc) | dialog UI shells | deferred | Same chain; the voiceType→channel LAW is matched (row 81) |
| :84 | FUN_1080_08af (CharacterSelectDlgProc) | dialog UI shells | deferred | Same chain; the cast LAW is matched (row 37) |
| :85 | FUN_1080_111f (AboutBox) | dialog UI shells | deferred | Same chain; About template = HOLLYWD.RF extraction |
| :86 | FUN_10b0_0321 (LoadLibraryUsingPath) | UNLOCK shell | deferred | A host shell that loads UNLOCK.EXE and models the _SCRIPTMAIN handshake seam |
| :87 | FUN_10b0_0373 (GetProcAddress "_SCRIPTMAIN") | UNLOCK shell | deferred | Same seam (hwh-host::dispatch deleted as fabricated, 33t) |
| :90 | — UNMAIN16 (unlock script-engine DLL) | UNLOCK shell | **todo** | Same seam; 2 exports (WEP teardown; _SCRIPTMAIN handshake + msg dispatchers), NOT a resource manager (33n) |
| :51 | FUN_10c0_0667 (ResProxy registry dispatch) | ResProxy editor resource shell | deferred | The same editor shell dependency; sole caller = the shell get-or-load FUN_10b8_07a5 (33v + wave-6/7 shape) |
| :63 | FUN_1018_0ded (pose/verb menu builder) | dormant player menu builder | deferred | None for playback parity — ZERO decomp callers (dormant, wave-10); rides the UI-shell cluster only if menu chrome is ever built |
| :62 | FUN_1018_0f2b (enter/exit chrome-strip maintenance) | 0f2b chrome strips | deferred | An editor-UI capture state where the strip is visible — wave-10 IdleCapture (62 VM frames) + wave-11 enter/exit band check proved the swap NEVER manifests in the theater (2 fps bound noted) |
| :28 | FUN_1098_015b (WM_TIMER ~30 fps tick) | Win16 timer | **porting** | Interval + catch-up landed (TICK_HZ=30 + Real carry, clock.rs); the callback BODY is a Win16 timer/WndProc surface (rect-batch drain hh16_raw.c:18554-18585, palette halves 18586-18610, Too_many_rects cap 18611) — out of headless scope (33n precedent) |

### Cluster rationale

- **Win16 window shell (24/26/27)** — no window exists in a headless
  recomp; the original hwh-host::window/pump scaffolds were deleted as
  fabricated (33t). Row 27's decodable half already landed in clock.rs.
  Out of headless scope by precedent.
- **seg-1068 text piece-tree (25, 45-50)** — one 33r decode covers all six:
  seg 1068 is the TEXT piece-tree/rope engine (editor path), not animation
  — the thing-VM is seg 1020 (row 46, ported). No playback surface in any
  golden capture; row 25's "double-buffer/gFinal" gloss was cover-doc
  (refuted, §5 #13). The rope decode itself is on record.
- **walk-stepper pair (52+64)** — genuine shared deferral (33u/33j): the
  per-tick walk stepper is engine-side (HH16; AnimateIdle candidate loop
  hh16_raw.c:7280-7330), not MAIN16; the cadence law is recovered (§6
  scope note). Walks are unverifiable without golden frames; jjfood is the
  oracle.
- **dialog UI shells (82-85)** — zero window/dialog/widget surface anywhere
  in recomp crates (wave-8 ledger sweep; hwh-app is a println! scaffold;
  tickets 024-027 all unchecked, 026/027 gated on 024/025; 33t precedent).
  Every LAW these dialogs feed is already matched (keygen, voice channel,
  cast law, About template).
- **UNLOCK shell (86/87 + 90)** — no shell in recomp; hwh-host::dispatch
  deleted as a fabricated wrapper (33t). 33n corrected row 90's premise
  (NOT a resource manager — 2 exports, zero file I/O). The one todo row.
- **ResProxy editor resource shell (51)** — MAIN16-only editor resource
  proxy dispatch (33v), NOT movement interpolation; its sole caller is the
  shell get-or-load (editor-only). Playback acquires resources via the
  seg-10f0 script-registry cache (decoded wave-6; covered by ported script
  ops).
- **dormant player menu builder (63)** — wave-10 rescope: right-click
  pose/verb menu builder with ZERO decomp callers (dormant); playback
  cast law already matched (row 37). Nothing needed for playback parity.
- **0f2b chrome strips (62)** — LedgerFinal settled it deferred with
  layered evidence: wave-8 pinned the caller (seg-1188 dispatcher at
  1188:0x141c) and resolved the art ids (Im08 902/903/938 = 628×48 chrome
  strips); wave-10 IdleCapture + wave-11 enter/exit band check proved the
  strip swap never manifests in the theater (visible well is static Im08
  961/962 furniture; the 902-family lives in the editor UI). Behavior
  unmodeled (visibility/shot booleans) and unmeasurable on captured plays.
- **Win16 timer (28, porting)** — the only standing porting row: interval +
  catch-up landed; the callback body is a Win16 timer/WndProc surface,
  unwired per the 33n precedent (deferred, not modeled headlessly).

### Landed side + row-number conventions

- Landed 47 = matched 22 · ported 22 · no-op 3, per the same machine
  recount; per-row evidence lives in PROGRESS.md itself (each row's Notes
  column carries its flip citation).
- Row numbers here and in the addenda are PROGRESS.md line numbers of the
  main table. Aliases to know when cross-reading addenda: LedgerFinal's
  "45-50" span includes ported row 46 (FUN_1020_1412, the thing-VM); its
  "row 101" alias for the UNMAIN16 row = current line 90; FadeWire's
  "rows 33/34" for the fades = current lines 40/41 under an earlier file
  revision.
- Wave-11 LedgerFinal (supersedes the dispatch-era "19 deferred + 2
  porting" framing): FUN_1018_0f2b moved todo→deferred (row 62) and
  FUN_1060_0563 moved porting→matched (row 36 — the flip-back law +
  initial-facing source 1170:1c97; its residual lives on as the
  corpus-projection caveat, §5 approximations #2).
- The 33e session-addendum table carries two "porting" rows (ops-2/4
  one-caption-boundary-late machinery — ported, measured-column standing;
  talk overlays — settled by wave-5 EyeOverlay, nothing to port). They are
  intentionally EXCLUDED from the 69-row denominator per the header rule
  (main table only; PROGRESS.md:6-11).
