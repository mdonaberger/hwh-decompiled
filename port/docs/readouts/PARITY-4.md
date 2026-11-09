# Readout — PARITY-4 (the corpus cast-art law lands: recomp wave-35 CASTLAW + the SCNE-missing gray stage fill)

## Summary

Ported the two VM-verified corpus staging laws from the wave-58 pin engine
(`git show 3d326120`) into `port/`, law-for-law:

1. **THE CAST LAW** (`cast_body`, recomp `hwh-host/src/player.rs` — decomp
   MAIN16 `FUN_1170_2010` @33278 + `FUN_1170_1e55` @33213 +
   `FUN_1068_0dfc` @12287), split by play header version:
   - **v110** (demo/bioclass/005): design = `base(9) + slot + 1` — PURE
     SLOT ARITHMETIC; the Char tuple/body/name fields are designer-picker
     junk, never consulted. Out-of-range key draws the engine's raw 7/8
     pair; slot 0 (narrator) draws nothing.
   - **v100** (philned/jjfood/…): the Char castId column IS the sprite
     family (ACTR 0 + ACTR 1-10 customs: Phil 4 → Alligator 4106, Sid 2 →
     2106, Ned 1 → Hippie Rat 1106 — recomp golden-verified 2026-10-13).
   The port's former `resolve_design` cascade — whose last-resort arm
   `body ∈ 1..=22 → body` mapped corpus body VALUES onto the demo ACTR
   ROW-ID space (Double O 5 body 19 → design 19 = **Baby**, Double O 4 16
   → Gary, John-Luke 14 → Jenny, Phil 17 → Ruth) — is deleted.
2. **THE STAGE-FILL LAW** (recomp `player.rs::stage_fill`): an op-18 with
   a REAL feature (≠ the `<<18 68 0>>` explicit clear, SCNE 92 never
   exists BY DESIGN → BLACK) whose SCNE record (scene = feature + 24) is
   absent from the RF corpus arms the engine's flat placeholder GRAY —
   the realized nearest palette entry to the 005-VM-measured
   (113,111,111). The port now inventories SCNE ids once at resolver
   construction (MAIN + SCENES1/2/3) and composes over the gray fill
   (`compose` gained an explicit fill-index parameter; default stays the
   near-black `CANVAS_FILL` 241, so every direct-apply caller is
   byte-identical).

Already conforming, verified against the recomp seams (no change):
op-8 opener addresses SCNE rows directly, `row×10`, NO +24
(`opener_backdrop_cel`; philned A=11 → Im08 110); op-18 scene = feature+24
(`shot_scene`); the +0 backdrop selection (recomp shot.rs wave-5: no
camera law exists to implement).

## Evidence

Re-measure with the round-87 chain (hwh-play `--video --video-end <pin
last> --lut <meta lut>`; goldendiff `--pairing asof --crop
316,84,957,539`; records in `golden/baselines/<play>.perframe.head3.*`,
baselines untouched):

| play | pairs | pin mean | pre-P4 HEAD | **PARITY-4** | Δ vs HEAD |
|---|---|---|---|---|---|
| demo | 181 | 3.4342 | 3.3421 | **3.3429** | +0.0008 (HOLDS ±0.05) |
| 005 | 281 | 5.0950 | 17.8467 | **3.8626** | −13.98 (BEATS the pin) |
| jjfood | 435 | 7.8665 | 11.4030 | **11.4558** | +0.05 (see below) |
| philned | 506 | 4.8723 | 8.5077 | **6.9808** | −1.53 (440/506 rows better) |

- **005 probes**: t801 = 5.91 (port stages slot 1 → design 11 Gus /
  slot 3 → design 13 Matt — the CASTLAW's own 005 verdict: renamed slots
  still draw Gus/Matt/Gary/Ed, golden head cel 13104 zNCC 0.865); the
  confrontation gray interlude: t3156 = **0.58**, t3441 = 3.31 (the old
  worst band was +44.94 — the SCNE-91 gray fill + cast law erase it).
  Per-row: 258 better / 0 worse / 23 hold.
- **philned t6620** = 8.02 — left slot is Ned design 1 (Hippie Rat 1106),
  NOT Baby (19). Worst remaining rows +2..+3 (5735..5810) — the
  op-driven pose-family staging (recomp state_ops 33e), not the cast.
- **jjfood**: 21 better / 99 worse (≤0.7 each) / 315 hold — the cast law
  is a near no-op there: jjfood is v100 and its Char tuples already
  matched ACTR rows exactly under the old cascade, so HEAD's 11.40 gap to
  the 7.87 pin is the **PARITY-5** per-cel scale/anchor span staging
  (explicitly a separate cel-scale ticket; per this lane's charter it may
  stay imperfect).

## Files changed

- `port/crates/hwh-logic/src/cel_resolution.rs` — `resolve_design` → the
  version-split CASTLAW (+ play version through `resolve_cast`);
  `CelResolver.scne_ids` + `scne_exists` + `missing_fill_index`.
- `port/crates/hwh-logic/src/state.rs` — `EngineState::stage_fill_gray`.
- `port/crates/hwh-logic/src/dispatch.rs` — op-18 arm sets the fill arm;
  `recompose` passes the gray/canvas fill to compose.
- `port/crates/hwh-host/src/compositor.rs` — `compose(fill, …)`.
- callers updated: `hwh-editor/src/stage.rs`,
  `hwh-host/src/bin/hwh-host-check.rs`, host tests (compositor/text).
- tests updated to the landed law: `tests/cast_database.rs` (bioclass =
  slot arithmetic, Sternwell slot 12 → ACTR 22 the roster top; narrator
  slot 0 the only miss), `tests/animation.rs` (synthetic headers pinned
  to 110; 005 slot 2 → design 12).
- `golden/baselines/{demo,005,jjfood,philned}.perframe.head3.{txt,json}`
  — NEW files (this round's tables; pins + prior head records untouched).

## Gates

- `cargo test --workspace --release` (HWH_ROOT=<repo>) — **1004 passed /
  0 failed / 29 ignored**.
- `cargo clippy --workspace --all-targets --release` — **0 warnings**.
- `hwh-play demo.hhi --first-shot-check` — **PASS** (rc 0; scene 14
  backdrop 380 at (70,21), cel ACTORS3#16402 at (245,77), P1 PASS).
- Demo zero-delta held: 3.3429 vs 3.3421 (the v110 slot law is
  byte-identical on demo rows 11..22; residual ±0.03 per-row noise).

## Issues / risks

- jjfood stays at 11.46 vs pin 7.87 — the remainder is PARITY-5's
  per-cel scale/anchor law, deliberately not attempted here.
- philned/005 still sit 0.5–2.1 above/below pin; the leftover philned
  band is the op-driven pose-family commit (recomp
  `state_ops.rs::committed_pose_states` / `pose_list_family`, the 33e
  slice) — a candidate follow-up only if a re-measure shows it dominates.
- bioclass slot 12 (renamed Mr. Sternwell) now resolves ACTR 22 and
  stages Ed's art under the slot law — the recomp VM law's own verdict
  (key 22 is the roster top, in range); bioclass is not a pinned play.
- The compose signature change touches 3 non-test callers; all pass the
  default `CANVAS_FILL` except recompose.

## Handoff

Corpus cast law landed; re-freeze owner can re-pin 005 (now BELOW its
pin) and philned on the next round; jjfood waits for PARITY-5.

## Suggested decision

**accept** — the VM-verified law landed law-for-law with the ticket's
pixel probes all passing; demo holds; gates green.
