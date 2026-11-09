# Readout — PARITY-REMEASURE (the four corpus pins re-measured at HEAD, round 87)

## Summary

Re-measured the four frozen corpus pins (demo, 005, jjfood, philned) at HEAD
(24a6f0aa) with the pins' own instrument and triaged every delta. The pins'
perframe tables were struck by the wave-57/58 recomp engine (meta commits
3d326120, 2026-10-18/19); the round's frozen procedure = the meta
render_flags adapted per the bioclass law (fps/bg/font/capture-start/clamp
internalized at HEAD, only `--lut` passed) + `port/tools/goldendiff` with
`--pairing asof` — whose doc law IS the pin semantics ("emits the frozen
baseline's perframe shape", its header quotes demo's 181/3.4342/6). Render
pruned to the frozen pair set by capping `--video-end` at each pin's last
paired tick — the skipped rows then reproduce the pins EXACTLY (demo 6,
005 72, jjfood/philned 0; verified the pins' skipped rows are precisely the
manifest rows beyond their last paired tick). Deliverables:
`golden/baselines/<play>.perframe.head.{txt,json}` (baselines untouched).
**Verdict: demo IMPROVED (3.4342 → 3.3421); 005 (+12.75), jjfood (+3.54),
philned (+3.64) REGRESSED — one root cause, the corpus cast-art gap →
ticket PARITY-4-corpus-cast-art.**

## Method

1. Per play: `hwh-play <play.hhi> --video <dir> --video-end <pin-last-tick>
   --lut <meta lut> --quiet` (demo 4830, 005 4191, jjfood 6501, philned
   7580; play files demo.hhi, example hhi/{005,jjfood,philned}.hhi).
   Frames f00000.png.. (640×455 indexed), hard-linked into a `scan/` dir as
   `shot00_tickTTTTT.png` (goldendiff's scanner naming).
2. `goldendiff --manifest <session vm_manifest.tsv> --frames <scan> --crop
   316,84,957,539 --pairing asof --cache port/target/gd-cache-corpus --out
   golden/baselines/<play>.perframe.head.txt`. All four sessions' captures
   are 1280×768; the frozen window maps (316,84)+640×455 onto the plane
   (pair.rs compare_window; the demo pin's own convention).
3. Pin vs head joined on golden tick (`port/target/rm_triage.py`), block
   localization (`port/target/rm_probe.py`), cel template matching
   (`port/target/rm_match.py`), walk trace via a throwaway probe on the
   public walk API (005: every op-18/15/3/9 with tick + mirrored restage).

## Before/after (the deliverable table)

| play | rows | pin mean | HEAD mean | Δ | better/worse | verdict |
|---|---|---|---|---|---|---|
| demo | 181 | 3.4342 | **3.3421** | **−0.0921 (−2.7%)** | 134 / 47 | IMPROVED |
| 005 | 281 | 5.0950 | **17.8467** | +12.7517 (+250%) | 36 / 245 | REGRESSED (PARITY-4) |
| jjfood | 435 | 7.8665 | **11.4030** | +3.5365 (+45%) | 33 / 402 | REGRESSED (PARITY-4) |
| philned | 506 | 4.8723 | **8.5077** | +3.6354 (+75%) | 3 / 503 | REGRESSED (PARITY-4) |

Pair/skip structure reproduced exactly on all four (pairs 181/281/435/506,
skipped 6/72/0/0 = the pins' beyond-end manifest rows) — deltas are content,
not pairing artifacts.

Span shape per play (pin → HEAD):

- **demo** (8 spans, 0..4830): −0.86/−0.52/−0.52/−0.16 early, +0.16..+0.37
  mid (2416–3622), −0.16 tail. Best rows: 3135 (−2.72), 300 (−2.13), 3660,
  4830, 0. Residual pocket: **ticks 2880–3075 caption band carries different
  ink** (13 rows +1.15..+1.81, worst 2880 +1.8105; block grid localizes to
  the caption-band blocks) — the caption page-flip class; super-small at
  demo's 3.3 scale, no ticket (net IMPROVED; watch on the next re-measure).
- **005** (8 spans, 0..4191): +0.45 (opener title covers the stage),
  +1.77/+2.48/+1.89/+0.44 as staged actors show, then **+31.1/+43.5/+20.8**
  for 2620–4191 (the confrontation era). Worst +44.94 (3156/3441 band);
  best −2.43 (3936 band), −2.37 (t0).
- **jjfood** (8 spans, 0..6501): **+0.01 FLAT through 0–812** (the op-8
  title card covers the stage), then +2.17/+2.76/+3.46/+4.29/+5.62/+5.58/
  +4.47. Worst +7.22 (4656), +7.03 (4161/4146).
- **philned** (8 spans, 5..7580): +2.77/+2.59/+2.97/+3.45/+3.30/+3.42/
  +4.47/**+6.09** — wrong actors from the opener onward. Worst +7.56
  (5840); only 3 rows better (t5/t20 title era, 4805).

## Triage → root cause

**The timelines are exonerated.** The 005 walk trace's line windows match
the durations.json segments VERBATIM through the whole tail (walk.tsv lines
26–33: 3180..3225, 3360..3390, 3405..3540, 3555..3600, 3690..3720,
3735..3930, 3930..4200 = the LUT's own 106–140 s segments; captions match
golden per-row). The corpus deltas are the STAGED ACTORS' sprites:

- `cel_resolution::resolve_design`'s last-resort law
  `design = body_type` maps corpus Char bodies (13..21) onto the DEMO ACTR
  ROW-ID space: Double O 5/Ned/Billie (body 19) → design 19 = **Baby's
  sprites**; Double O 4 (16) → Gary; John-Luke/Larry (14) → Jenny; Phil
  (17) → Ruth. Pixel-proven: 005 t801 (port = Baby + Gary-class where
  golden stages the real pair), philned t6620 (golden trio croc/fox/woman
  vs port **BABY**/fox/creature; backdrop cel 110 identical both sides),
  jjfood's flat-then-worse span shape = exactly when staged actors appear.
- The no-backdrop fills diverge: golden scene 67 (005's confrontation,
  ticks 2775–3606) = LIT-GRAY stage (crop mean 56.3) with retained actors;
  port = black fill (12.4) + Baby. Golden scene 68 (modem era 2001–2406) IS
  black and both engines agree — the fill law is per-scene, and the port
  paints both black. Backdrop cels 910/920 do not exist anywhere in
  SCENES1/2/3 (inventory tops at 663), so the fill is engine-authored.
- The wave-20..27 recomp engine carried ALL of this VM-verified (roster/DB
  record store + `family_binding`, SCNE-addressed op-8 opener with NCC
  scores over every corpus frame, shot variant digits, close-up law,
  POSE commits) — `git show 3d326120:{recomp/crates/hwh-assets/src/db.rs,
  recomp/crates/hwh-host/src/hh16_*.rs, recomp/crates/hwh-logic/src/
  {shot.rs,dispatch.rs,state_ops.rs}}`. The Oct-31 port rewrite carried
  none of it (`grep -rn family_binding port/crates/` = empty).

→ **Ticket `PARITY-4-corpus-cast-art.md`** (High) with the mechanism table,
pixel evidence, recovery sources, and acceptance probes. Not fixed
in-lane: the fix is the recomp→port migration of the corpus staging lane
(≈ waves 20–27 of work), not a byte-decidable one-liner.

Secondary observations (kept for the record): 005's walk stats flag one
para bound at its LUT floor by a text-identity miss ("Dr ? I thought you
were still in Hawaii?" — the op-17 synonym surface vs the LUT transcription);
the demo residual caption pocket above; the jjfood backdrop rect verified
ALIGNED (content extents plane 0..636 × 20..454 both engines at t501 —
placement is not a delta source there).

## Files changed

- `golden/baselines/{demo,005,jjfood,philned}.perframe.head.txt` — the HEAD
  tables (pin shape; row = `<tick> <port frame> <mae>`)
- `golden/baselines/{demo,005,jjfood,philned}.perframe.head.json` — the
  measurement records (bioclass convention + verdict/triage fields)
- `port/docs/tickets/PARITY-4-corpus-cast-art.md` — the regression ticket
- Baselines `*.perframe.txt` / `*.meta.json` NOT overwritten. No code
  changed (the lane found regressions; the fix is ticketed).

## Gates (run once each)

- `cargo test --workspace --release` — **1004 passed / 0 failed / 29
  ignored** (97 suites; baseline was 1001 — sibling lanes landed +3 tests).
- `cargo clippy --workspace --all-targets --release` — **0 warnings**.
- `hwh-play demo.hhi --first-shot-check` — **PASS** (rc 0; walked 0..4830,
  final scene 20, 0 resolver misses).

## Issues / risks

- **Parallel lane overlap (round 89, PARITY-SESSIONS)**: SessionParity ran a
  complementary sweep concurrently — full-manifest convention (no
  pin-pruning: 005-vm 353 pairs @ 15.76 vs this lane's pin-pair 281 @
  17.85; philned-vm 8.56 vs 8.51; jjfood identical at 11.40), separate
  files `<session>-vm.perframe.head.*` (no overwrites), and its own tickets
  `PARITY-4-005-gray-interlude` (the 005 tail pixel probe — folded into my
  PARITY-4 umbrella as the same symptom), `PARITY-5` (jjfood per-cel
  scale/anchor — the same recovered corpus cel law), `PARITY-6` (static
  floor). It also landed the goldendiff enabler (`scan_port_frames` accepts
  `fTTTTT.png` now — this lane's hard-link farm is no longer needed on
  re-runs). Integrator: PARITY-4-corpus-cast-art is the umbrella ticket;
  the two PARITY-4 files should be read together.

- The corpus pins cannot be re-frozen until PARITY-4 lands; until then the
  wave-58 pins stay the reference and `*.perframe.head.*` stay THIS round's
  HEAD record.
- The pins' meta `play_hhi_sha256_16` fields (a5b355be… ×3) predate the
  current .hhi files (the corpus scripts were edited after the pins); the
  HEAD jsons record the current hashes. Rendering used the repo's canonical
  play files (the same ones every gate walks).
- `port/target/gd-rm-*/` renders + `gd-cache-corpus` + the three probe
  scripts are throwaway instruments under `target/` (gitignored); the
  PARITY-4 ticket cites them. `/tmp/probe5` (the walk-trace probe) is
  disposable.
- The goldendiff `--video` pre-existing-dir quirk (PARITY-BIOCLASS's known
  cosmetic bug) still applies to hwh-play's output dir handling — worked
  around (`mkdir -p`), still unfixed, still out of lane.

## Handoff to the corpus-staging lane

PARITY-4 is written with the recovery map: port the recomp's roster/DB art
law (db.rs family bindings + the hh16 renderer's staging), the SCNE-
addressed op-8 opener, the per-scene no-backdrop fills, and the shot
variant digits; acceptance = the round-87 chain re-run recovering toward
the pins (005/jjfood/philned ≤ pin + 0.5 mean, no span worse than pin +1.0,
demo holds 3.34 ±0.05). The instrument chain is one command per step and
the cache is warm.

## Suggested decision

**accept** — the measurement chain reproduces the pins' pair structure
exactly and demo's improvement is real; the three regressions share one
mechanism (verified from pixels down to the fallback line), ticketed with
recovery sources. Gates green. The corpus lane should land PARITY-4 before
any further bioclass-class polish rounds: three of four corpus plays render
the wrong cast at HEAD, which dwarfs every other open delta.
