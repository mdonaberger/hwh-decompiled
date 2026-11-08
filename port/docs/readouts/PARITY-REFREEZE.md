# Readout — PARITY-REFREEZE (bioclass re-measure at HEAD + the caption marquee decoded, round 81)

## Summary

Re-measured bioclass parity at HEAD with the frozen chain (goldendiff @
2b0987ef rebuilt standalone; the frozen sips recipe from
`bioclass.meta.json`), wrote `golden/baselines/bioclass.perframe.head2.{txt,json}`
(pre-fix: **9.2227**, byte-identical to the round-78 parity1 table — the
settled three-fix number, reproducibility confirmed), then decoded the
flagged "caption marquee" from the golden frames and fixed it. The marquee
is NOT a scroll: the golden pages are ONE PAGE PER CHOPPED SPEECH SPAN
(the MAIN16 chopper `FUN_1158_3c10`, 76-byte span cap, tier order \r /
sentence / clause / word), flipping DIRECTLY between pages — pixel-probed
(bioclass seg 11's two pages, golden flip 1308) — with the caption stream
HOLDING across a bound run's transcription slack (golden idx 940 probed
held) and CLEARING at every caption-stream end (para tails ×3: 826, 1062,
1516; and the op-13 beat inside para 4: 1634 — all end+2). Restored the
freeze engine's `paginate_segment` law (chop + byte-proportional tiles +
hold), restricted the hold to the walk's bound runs (`bind_run_rows` →
`state.lut_runs`) so tails clear golden-exact, and split runs at op-13
beats. **Final: 9.1991** (head2 9.2227 → −0.0236; freeze pin 8.5206):
231 rows better, **0 worse**, 1458 unchanged vs head2 — the re-freeze law
(all plays improve or hold) holds per row.

## Evidence

### The head2 measurement (step 1)

- Render: `hwh-play bioclass.hhi --video … --video-end 1688 --lut
  durations.json`, pruned to exactly f00000..f01688 (1689 frames); diff:
  frozen tool, `--start 396 --crop-golden 16,48,1296,964 --cache
  port/target/gd-cache`. **9.2227** — `cmp`-identical to
  `bioclass.perframe.parity1.txt` (the round-78 settled chain; walk
  arrivals 968/1122/1536 intact in `walk.tsv`).
- Span map vs the freeze pin (the ticket's step 2): intro +0.58,
  820-1220 +0.55, 1221-1392 +0.21, So-Susan +0.48, 1457-1515 **−0.95**,
  Gus span +1.24. Note 1457-1515 (ticks 1061-1119, the post-seg9 gap):
  head2 BEAT the pin there because the port draws gaps bare while the
  pin's engine held stale text — the first pixel-parallel hint that the
  pin engine's hold law was itself wrong at stream ends.

### The marquee decode (step 2 — golden pixel probes, original-bioclass frames)

- Caption band located: rows 674-698, x 336-973 in the 1308×978 capture
  (diff caption-frame vs action-gap frame; the bottom rows are the stage
  front edge, not the band).
- **No horizontal scroll, no fade**: frame-to-frame best-alignment shift
  is 0 px across seg 11's whole window; every observed transition is an
  instant swap (ink counts drop in one frame at constant max luma).
- **Seg 11 (the 113-byte Susan line) shows TWO pages** (crops read
  verbatim): "Not only do I think its wrong to kill these innocent
  animals just so I can" (golden 1567-1703) then "get a real-live look
  at their insides," (1704-1765) — flip at **golden tick 1308**. The
  freeze engine's own doc records the same flip (its proportional model
  1305; the restored law lands 1304 — inside the ±4 pairing band).
- **Holds across transcription slack**: golden idx 940 (tick 544, inside
  the seg5→seg6 JSON gap 528..559) still shows seg 5's text
  ("participate. Not only that, but she faints at the first sight of
  blood!") — crops at golden 920/950 identical; flip at 557 ≈ seg 6's
  onset. The slack gaps inside para 1 (2/3/10/7 ticks) hold likewise.
- **Clears at caption-stream ends** (band bare, pixel-verified at 834,
  1522, 1639): 826 (= seg 7 end 824 +2, the action gap), 1062 (= seg 9
  end +2), 1516 (= seg 12 end +2), 1634 (= seg 13 end +2 — INSIDE bound
  para 4; the HHI carries `<< 13 1 >>`, an op-13 BEAT, between the two
  sentences: Gary's line ends the stream, Mr. Sternwell's starts the
  next). seg 14's caption appears at golden 1664 ≈ its LUT onset 1670
  (6-tick phase — pairing absorbs).
- The audio.wav sidecar is ALL-ZERO (silent extract) — no speech-timing
  evidence there; the pixel probes above are the decodable ground truth.

### The fix (step 3)

- **`speech.rs` restored** (new module, 14 tests): the decoded chopper
  verbatim from the freeze engine's `hwh-logic::speech` @ 2b0987ef
  (`MAX_SPAN = 0x4c`, `Tier` ×4, `find_boundary`, `chop`; asm-cited
  docs). The synth-side laws (voice map, pacing, normalize, cues) stay
  unrestored — nothing in the caption channel reads them.
- **`captions.rs`**: `pages_of_row` = the freeze `paginate_segment` law —
  chop spans, byte-proportional tiling (round-half-up
  `(2·window·cum + total)/(2·total)`), display window extending to the
  next row's onset ONLY while the row continues inside its bound run
  (the hold), tail rows ending at their own `end` (the clear). The
  uniform word split + even-window division is gone (it produced wrong
  page texts for seg 11: a 12-word split instead of the chopper's
  75+38 bytes, flip 1269 instead of 1304).
- **`paras.rs`**: `bind_run_rows` (bind_run delegates) returns the row
  range. **`dispatch.rs`**: the walk records `state.lut_runs` (walk-order
  run ranges) at the pre-begin resolve, splits a run at an op-13 beat
  whose text offset lands on a row boundary (`beat_split_row` — the
  exact `para_texts` coordinates), and the draw passes the runs to
  `runtime_page_at`. Exact-bound paras record nothing → 005/demo paths
  byte-identical (005's rows are single-row streams; its reverse-stored
  LUT never extended under the freeze law either — `lut.get(i+1)`).
- **Tests**: captions.rs — the bioclass probes re-pinned to the decoded
  law (tick 544 holds seg 5; 900/1520 bare at stream ends; 1300/1310 the
  verbatim two pages; 1790 bare), `runtime_paging_is_the_uniform_
  capacity_law` → `runtime_paging_is_the_chop_pagination_law` (005 seg
  23 chops into 7 speech spans, exact boundaries pinned; its gaps stay
  bare — reverse-stored rows never extend). speech.rs carries the
  chopper's own tests + the seg-11 two-pager pin.

### The re-measure (step 3 continued) — `bioclass.perframe.refreeze.{txt,json}`

| span (golden idx) | freeze pin | head2 | refreeze final | Δ vs head2 | Δ vs pin |
|---|---|---|---|---|---|
| 396-819 (ticks 0-419 intro) | 8.6536 | 9.2342 | 9.2337 | −0.0006 | +0.5801 |
| 820-1220 (ticks 420-820) | 8.6909 | 9.2422 | 9.2272 | −0.0150 | +0.5363 |
| 1221-1392 (ticks 821-992) | 8.4884 | 8.6984 | 8.6984 | +0.0000 | +0.2100 |
| 1393-1456 (So Susan) | 8.5697 | 9.0494 | 9.0494 | +0.0000 | +0.4797 |
| 1457-1515 (ticks 1057-1115) | 9.7880 | 8.8404 | 8.8404 | +0.0000 | −0.9476 |
| 1516-2084 (Gus span) | 8.1743 | 9.4179 | 9.3588 | −0.0591 | +1.1845 |
| **total (1689 rows)** | **8.5206** | **9.2227** | **9.1991** | **−0.0236** | **+0.6785** |

- Per-row vs head2: **231 better / 0 worse / 1458 equal.** Biggest gains:
  golden 929-950 (the 528..557 hold, −0.254/row); the seg-11 page fix +
  the op-13 beat split recovered every row the intermediate hold-
  everywhere variant had regressed (its 30 rows at +0.291 — golden
  2030-2060 — are back to 0).
- Band byte probes on the final render: tick 544 ink 1100 px (held seg
  5), 830 ink 0 (stream-end clear), 1300 x∈(122,519) (page 1 wide),
  1310 x∈(225,415) (page 2 narrow), 1650 x∈(232,407) (seg 13; clears
  at its end+2 under the split).

### Remaining delta vs the pin (+0.68) — triage

The caption channel is now content-correct everywhere the LUT can see
(the pin's engine itself carried stale gap text at the stream ends the
port now clears — that is why 1457-1515 stays −0.95 FOR the pin). The
+0.68 residual is NOT captions: per the freeze-era floor decomposition
(`analysis/biofloor2`: tone T_A 3.81 render-side, capture chain T_B
1.09, redraw remainder T_C 2.63 — "NOT capture-floor-dominated … redraw
divergence (sub-pixel raster/texture)") plus PARITY-3's approximate
visemes and the Gus-span staging deltas (walk tail rows floor past 1780;
golden idx 2063-2084 still carries +2.5 — the port's tail-window staging
over golden's seated class). None of these are caption-lane work.

## Files changed

- `port/crates/hwh-logic/src/speech.rs` — NEW: the restored chopper
  (decoded MAIN16 law) + 14 tests.
- `port/crates/hwh-logic/src/captions.rs` — the chop pagination law
  (run-restricted hold, byte-proportional tiles, stream-end clears);
  uniform split removed; docs re-pinned to the pixel evidence.
- `port/crates/hwh-logic/src/paras.rs` — `bind_run_rows`.
- `port/crates/hwh-logic/src/dispatch.rs` — run recording + op-13 beat
  split at the pre-begin resolve; draw passes `state.lut_runs`.
- `port/crates/hwh-logic/src/state.rs` — `lut_runs` field (+ docs).
- `port/crates/hwh-logic/src/lib.rs` — `pub mod speech`.
- `port/crates/hwh-logic/tests/captions.rs` — the re-pinned probes
  (bioclass run law + marquee pages; 005 chop law).
- `golden/baselines/bioclass.perframe.head2.{txt,json}` — the pre-fix
  HEAD measurement (this round's step-1 deliverable).
- `golden/baselines/bioclass.perframe.refreeze.{txt,json}` — the final
  post-fix measurement.

NOTE: the user committed the caption law mid-round in their own commits
(01cb7a0a "adding a recent video…" swept the working tree; 035fbc5a the
beat split) — HEAD 035fbc5a carries the code; nothing was committed by
this lane.

## Gates (run once each, post-final-code)

- `cargo test --workspace --release` — **1001 passed / 0 failed / 29
  ignored** (baseline 987 + this lane's 14 chopper tests).
- `cargo clippy --workspace --all-targets --release` — **0 warnings**.
- `hwh-play demo.hhi --first-shot-check` — **PASS**.

## Issues / risks

- The 005/jjfood/philned pins were struck by LATER recomp engines
  (005's current pin = wave-58 @ 3d326120) — those engines also carry
  `paginate_segment` + chop (verified at 3d326120), so the port's
  caption channel converges to the pin engines' law; exact-bound rows
  (005) behave byte-identically. jjfood/philned re-measurement after a
  caption-law round is the CEO's follow-up if their pins move.
- The op-13 beat split generalizes only to beats on row boundaries
  (mid-row beats keep the single stream — undecodable at row
  granularity). Other mid-para commands do NOT split (the transcription
  page-join law keeps them as one space); bioclass para 4's break is
  provably the beat (pixel 1634).
- `golden/…/audio.wav` is a silent all-zero extract — any future
  speech-timing decode needs a re-extract from the original .mov (not
  in-tree).
- The frozen goldendiff still lives only as the /tmp rebuild
  (`/tmp/gd-frozen/recomp/tools/goldendiff`; source `git show
  2b0987ef:recomp/tools/goldendiff/src/main.rs`) — restoring it as a
  mode of `port/tools/goldendiff` remains the parked decision from
  PARITY-BIOCLASS.
- The `--video` output dir must pre-exist (pre-existing cosmetic tool
  bug, worked around, still unfixed).

## Handoff to CEO / PROGRESS round 82

The residual +0.68 vs the pin is non-caption (redraw texture floor +
mouth approximation + Gus-span staging). Candidate follow-ups, in
impact order: (1) the Gus-span tail staging (golden 2063-2084 at +2.5 —
the largest per-row residual in the table); (2) PARITY-4 candidate —
none for captions (the marquee is closed; the beat split landed), but
the 005/jjfood/philned pins could be re-verified against the restored
law; (3) the tone-LUT render-side re-apply the freeze used (biofloor2's
T_A) if the pin-chase continues.

## Suggested decision

**accept** — the marquee suspect is decoded to ground truth (chop
pagination + stream holds/clears, pixel-probed), fixed end-to-end with
tests, and the re-measure improves 231 rows with zero regressions;
gates green. The remaining pin delta is triaged to non-caption lanes
with the freeze-era floor decomposition as the map.
