# ENGINE-VOX-LAW — round 114: the VOX rate/pitch words, engine-proven

The round-109 [VERIFY] retirees ("[VERIFY] against a live engine probe
before treating the conversion below as byte law") retired by the
round-113 rig's successor: `port/tools/vox_probe.py` (rate mode = host
protocol only; pitch mode = bp table dumps), pinned Gcenx wine,
`banana`, 11025 Hz, 2026-11-09. Raw tables:
`/tmp/census/vox_rate_probe.json`, `/tmp/census/vox_pitch_probe.json`.

## E1 — the engine rate law (absolute knob, per-personality anchors)

Duration(r)/duration(own), own = the personality's preset rate:

| rate | p00 Male (own 150) | p12 Fast Fred (own 300) | p19 Choir Boy (own 90) |
|---|---|---|---|
| 75  | 2.003 | 3.997 | 1.213* |
| 150 | 1.000 | 1.961 | 0.599 |
| 230 | 0.659 | 1.293 | 0.393 |
| 300 | 0.516 | 1.000 | 0.302 |
| 400 | 0.397 | 0.779 | 0.231 |

(*p19's clamp floor softens ratios below own×90/75.) The law:
**duration ∝ current_rate/rate** — rate 150 halves Fast Fred exactly as
it leaves Male unchanged. ±4% softness at the ≥400 extreme.

## E2 — THE W1 DISCRIMINATOR (the round-109 conversion REFUTED for own≠150)

Round 109's `vox_rate_engine_units = 15000/w1` assumed a fixed 150
anchor. The game's own casting contains the counterexample: vt10 "fast
talking" = **Fast Fred** (own rate 300) + w1 65. Measured (ratio vs own;
prediction = w1/100):

| case | abs arg (15000/w1) | measured | rel arg (own×100/w1) | measured | predicted |
|---|---|---|---|---|---|
| p12 FF w1=65 | 230 | **1.293** ✗ | 462 | **0.674** ✓ | 0.65 |
| p19 CB w1=65 | 230 | 0.393 ✗ | 138 | **0.651** ✓✓ | 0.65 |
| p02 LM w1=150 | 100 | 1.480 ✓ | 100 (same) | 1.480 ✓ | 1.50 |
| p01 F w1=110 | 136 | 1.093 ✓ | 136 (same) | 1.093 ✓✓ | 1.10 |
| p12 FF w1=180 | 83 | 3.616 ✗ | 167 | **1.794** ✓✓ | 1.80 |

**The law: w1 IS the duration percent (round 109's semantics CONFIRMED),
and the conversion is own-relative: `engine_rate = own_rate × 100 / w1`**
(own_rate = the selected personality's preset w2 — the game's Win16
svtts.dll table). The old fixed 15000/w1 put Ruth (bioclass vt10) at
1.29× Fast Fred's own — SLOWER than the game's "fast talking".

## E3 — the pitch column (w3 = raw SVSetPitch units)

Event-table pitch column (+0x18, first rows) vs P_PITCH param — one
absolute line for every personality, **col = param × 11.887**:

| param | 45 | 90 | 150 | 300 | 480 |
|---|---|---|---|---|---|
| col (p00/p12/p19) | 534 | 1069 | 1783 | 3566 | 5706 |

The presets' own w0 land exactly on the same line (Male 90 → 1069 = its
own column; Fast Fred 135 → 1604; Choir Boy 310 → 3685). No percent
scale, no per-personality anchor: **w3 (corpus 70..300, a subset of the
preset pitch domain 45..480) passes through verbatim** at obj+0x14 →
SVSetPitch.

## What landed

- `vox_rate_engine_units`: **own_rate × 100 / w1** (PRESETS_WIN16 w2 of
  the selected row; truncating division). Changed conversions: vt10
  230→461 (Fast Fred 65 %), vt13 75→70 (Giant Male 200 %), vt23 93→71
  (Old Woman 160 %), vt26 83 (Munchkin 180 % — own-150, unchanged).
- `VOX_PITCH: [u16; 26]` + `vox_pitch_engine_units` (verbatim w3),
  bridge-gated against MAIN.RF (`vox_pitch_words_match_the_vox_records`).
- The adapter applies the pitch override after the personality selection
  (the same reset-rule order as the rate; `voice.pitch == 0` = the play
  path's unset value, an explicit caller pitch wins).
- Word-order corroboration now 4-of-6 by display name (w0 "quivering" 90,
  w2 "robotic" −12, w1 "fast talking" 65, w4 "melodic" 200..250) + the
  w3/w4 ranges fit the engine pitch/F0-range domains exactly.

## Residual (named, not blocking)

WHERE the game computes the w1 transform (the seg48 fn20 object fill vs
the push site) is not byte-located — MAIN16's raw decomp is not in-tree.
The EFFECTIVE rate law (what SVSetRate must receive for the game's
durations) is engine-proven above; the port implements exactly that.
