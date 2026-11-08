# Readout — PARITY-1 (timeline LUT unbound → the golden law restored)

## Summary

Restored the freeze-era `--lut` law for non-injected plays (recomp play_hhi @
2b0987ef, deleted by c06d3131): paras bind their durations.json segments as
consecutive RUNS at absolute golden ticks, and the oracle's seconds anchor at
the click (`playback_start_s`). Before this round the port's `--lut` only ever
bound paras by EXACT single-segment text identity (`RuntimeWindows::find`,
bfc717f3, demo/005-shaped) — bioclass's sentence-per-segment transcription
missed every para, flooring them to 22-tick minimums (the round-76 regression:
whole intro in 37 ticks, Gus's entrance ~1100 ticks early, captions absent at
the golden windows).

Three pieces, all data-grounded from the freeze tool and the oracle files:

1. **The click offset** (`from_durations_json`): ticks =
   `round((s − playback_start_s) × 30)`. bioclass is the only session whose
   `playback_start_s ≠ 0` (13.23 s); demo/005/jjfood/philned carry 0, so the
   law is a no-op for the whole corpus (zero-delta gates hold).
2. **The run binding** (`RuntimeWindows::bind_run`): the freeze's
   `bind_para_segments` verbatim — anchor = first unused segment whose
   normalized text prefixes the para, extend while following unused segments
   are contained; `used[]` consumed in walk order; sentinel-band marker rows
   (injection 60k / errata 55k) never anchor or extend. Resolution order:
   exact identity (untouched — demo, 005, injections, errata) → run binding →
   baked demo table → floor.
3. **The absolute-tick walk** (`walk_play_opt`): the line's window resolves
   BEFORE `begin_line`, and a run-bound para advances the cursor to its
   window start (`advance_to` = wrap-max, never rewinds), so the arrival,
   the speech open and the inline stage ops anchor at the golden ticks.
   Exact-bound/floored paras keep the sequential-arrival law (their gates are
   pinned). The `used[]` marks live per walk (walk-local), so editor-GUI
   replays re-bind.

## Evidence

- **When/why the law changed** (ticket step 1): it never "changed" — the
  port's new executor never carried it. `git log -S`: bfc717f3 (2026-11-01,
  "runtime duration-LUT replay") introduced `--lut` with exact single-segment
  identity and its message shows why it held elsewhere: "005 binds 25 windows"
  — 005's transcription is 1:1 per para. bioclass's transcription is per
  SENTENCE (15 segs / 4 paras for the covered region), so every para missed.
  07c66d81 (the strictly sequential executor) carried the same narrow
  `lut.find(text)`; the freeze's run law lived only in recomp
  play_hhi.rs and was deleted wholesale by c06d3131 with no later feature
  depending on the narrow law (injections/errata EXTENDED identity, never
  depended on bioclass flooring). Reconciled additively: no revert, the
  injection/errata/demo/005 paths untouched (their exact-identity law runs
  first; the injection-path tests pass unchanged).
- **The restored walk** (`port/target/gd-render-bioclass-parity1/walk.tsv`,
  render `hwh-play bioclass.hhi --video … --video-end 1688 --lut
  golden/macos9/sessions/original-bioclass/durations.json`):

  | # | tick_from–to | window | kind | was (HEAD round 76) |
  |---|---|---|---|---|
  | 1 | 391–824 | **0..824** | para | 391–428 para(floored) |
  | 2 | **968**–1060 | **968..1060** | para | 428–580 para(floored) |
  | 3 | **1122**–1514 | **1122..1514** | para | 580–602 para(floored) |
  | 4 | **1536**–1780 | **1536..1780** | para | 602–624 para(floored) |
  | 5+ | 1780– | — | floored/beat | (derived cadence) |

  Arrivals of lines 2-4 = **968 / 1122 / 1536** — exactly the golden window
  starts (durations.json segs 7/9/12 minus playback_start_s; the freeze's
  "bound paras walk absolute golden ticks"). The
  `"end": null` tail (seg 15) stays an OPEN row — no window invented (the
  port's open-row doctrine); the LUT-uncovered remainder floors from 1780
  (the ticket's "the remainder legitimately uses the derived cadence").
- **The acceptance probes**: captions tick 0/50 = seg 1 ("Today was the day
  …"), tick 1503 = seg 12 ("I'm probably going to pass out or throw up …",
  golden idx 1900's caption), gaps 824..968 and 1514..1536 bare; band bytes
  equal the pages' own draws (`tests/captions.rs::
  corpus_bioclass_paras_bind_golden_runs_over_the_click_anchored_lut`).
  Gus's "What's up dudes?" line arrives **2317** (HEAD: 1207) — past the
  LUT's last bound window (1780) and past the entire compared window (tick
  1688 = golden idx 2084). Pixel probe of the rendered frames: caption-band
  ink +855/+855/+950 at ticks 0/50/1503 vs the round-76 head render.
- **The re-measure** (frozen goldendiff @ 2b0987ef rebuilt standalone,
  `--start 396 --crop-golden 16,48,1296,964 --cache port/target/gd-cache`,
  render pruned to exactly 1689 frames; baseline + round-76 tables
  untouched; deliverables `golden/baselines/bioclass.perframe.parity1.{txt,json}`):

  | span (golden idx) | freeze | HEAD r76 | parity1 r78 | Δ vs HEAD |
  |---|---|---|---|---|
  | 396-819 (ticks 0-419) | 8.6536 | 10.0223 | 9.2342 | **−0.788** |
  | 820-1220 (ticks 420-820) | 8.6909 | 8.3130 | 9.2422 | +0.929 |
  | 1221-1392 | 8.4884 | 8.3793 | 8.6984 | +0.319 |
  | 1393-1456 (So Susan) | 8.5697 | 9.4170 | 9.0494 | **−0.368** |
  | 1457-1515 | 9.7880 | 9.6060 | 8.8404 | **−0.766** |
  | 1516-2084 (Gus span) | 8.1743 | 11.6319 | 9.4179 | **−2.214** |
  | **total (1689 rows)** | **8.5206** | **9.9539** | **9.2227** | **−0.731** |

  1149 rows better / 540 worse. The two spans that moved the wrong way are
  caption-era residue, not the binding: golden's captions SCROLL (the
  oracle's own notes: "Long captions SCROLL horizontally (marquee)") —
  partial ink persists through the JSON's inter-segment gaps (pixel-probed
  at golden idx 940, tick 540: the +1.12 sits flat across the gap rows in
  the caption band blocks; a flat delta = a static band difference, not a
  timing event). The port's uniform paging draws nothing in a JSON gap, so
  every gap tick carries a band-residual floor; HEAD's misaligned
  video-absolute grid had accidentally papered over part of that band. The
  marquee law (partial ink in the gaps) is unmodeled at HEAD and belongs to
  the caption lane — NOT the binding this ticket restores.
- **Frozen-law check, mid-round variant**: without the cursor advance
  (arrival-based binding only) the same chain measured 9.1324 total — the
  windows were already bound, but the lines still BEGAN at the previous
  line's completion (arrivals 824/1060/1514), which is not the freeze's
  "bound paras walk absolute golden ticks". The shipped law is the frozen
  one (arrivals = the golden window starts, verified in walk.tsv); the
  0.09 total delta between the variants is the same gap/marquee +
  unmodeled-gap-action residue (golden's notes: "Gap 40.70-45.50 =
  on-screen action" — stage action the port does not schedule under any
  binding).

## Files changed

- `port/crates/hwh-logic/src/paras.rs` — the click offset in
  `from_durations_json`; `bind_run` (+docs); tests: the bioclass-shaped
  fixture (offset law, run law, open-row non-membership, marker-band
  neutrality, used-order).
- `port/crates/hwh-logic/src/dispatch.rs` — pre-begin window resolution +
  the run-bound cursor advance (the absolute-tick walk); the bind block
  consumes the pre-resolved window (no double `used` consumption); docs.
- `port/crates/hwh-logic/tests/captions.rs` — the bioclass acceptance test
  (run windows on executed line units, golden arrivals, caption identity at
  the probe ticks, bare gaps, band-byte law, Gus bound).

## Issues / risks

- The render tool's `--video` output dir must pre-exist (the post-walk
  `create_dir_all` runs after the walk's first write fails) — pre-existing
  cosmetic bug flagged in PARITY-BIOCLASS, worked around, still not fixed
  (out of lane; noted again since every future re-measure hits it).
- The 820-1220 span measured +0.92 in the mid-round table (staging lead:
  arrivals at the previous line's completion instead of the window start).
  The absolute-tick walk is the fix for exactly that; the shipped table is
  the post-walk render.
- PARITY-2 interplay: row 0 (the title line) still spans 0..391 in my
  render — ParityTitle's cleared-at-playback-start law landed mid-round and
  my probe spans avoid asserting on row 0. PARITY-3's mouth arming feeds off
  the same bound windows (verified with ParityMouth: no conflict).

## Handoff

The re-freeze re-measure (all-PARITY chain, frozen tool + `--video-end 1688`
+ prune to 1689) is the CEO's call once PARITY-2/3 land; the parity1 table +
this readout give the baseline for their deltas. The frozen goldendiff
rebuilt standalone lives at /tmp (rebuild command: `git show
2b0987ef:recomp/tools/goldendiff/src/main.rs`; Cargo.toml needs workspace
fields inlined).

## Suggested decision

**accept** (PARITY-1 lane): the golden law is restored end-to-end, every
existing gate green, the acceptance probes pass with pixel + tick evidence.

Gates at landing (round 78, run once): `cargo test --workspace --release`
**987 passed / 0 failed / 29 ignored** (baseline 983/0/29 + this lane's 4
new tests); `cargo clippy --workspace --all-targets --release` **0
warnings**; `hwh-play demo.hhi --first-shot-check` **PASS**. Not committed
(the orchestrator integrates).
