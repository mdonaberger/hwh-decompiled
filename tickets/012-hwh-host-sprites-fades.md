# Ticket 012 — hwh-host: Im08 masked draw + fades

- **Phase:** 3 — Rendering
- **Depends on:** 011
- **Extends:** `recomp/crates/hwh-host/`
- **Original:** draw-with-mask `FUN_10f0_3e52`, load+draw `FUN_10f0_3ef8` (seg 10f0);
  fades `FUN_1028_155f` / `FUN_1028_15fe` (seg 1028); sprite cache
  (`"FreeSpriteCache"`); spots system (seg 1018: `ShowSpriteAtSpot_2`, `FindSpot_1`,
  `"Couldn_t_find_spot_resource"`); backgrounds (seg 10b0,
  `"Too_many_backgrounds__Increase_k"`).

## Background

Im08 sprites draw onto the actor layer at anchor-adjusted positions, clipped by their
QuickDraw Region mask; transparency = palette index 255 (background), outline index 0.
The engine caches decoded sprites (our `hwh-assets::DecodedIm08` is the cache entry).
"Spots" are named anchor points per background (where actors stand); backgrounds are
full-bleed Im08 on the background layer.

## Tasks

- [ ] Port masked blit: source indices → layer buffer, honoring QD Region mask,
      anchor_x/anchor_y placement semantics (verify sign convention against
      `FUN_10f0_3e52`), and clipping at layer bounds.
- [ ] Sprite cache with the original's eviction trigger points (`FreeSpriteCache` call
      sites in the raw — scene change? memory pressure? document and match).
- [ ] Backgrounds: full-bleed draw + spot registry (`FindSpot` by name; error on
      missing); background count cap error path.
- [ ] Fades: port both seg 1028 functions. **PREMISE CORRECTED
      (2026-10-12, decode verified against main16_raw.c — the "palette
      ramps" guess above is refuted; no clut mutation anywhere in seg
      1028):** `FUN_1028_14fa` stamps the begin state 0x6e at
      scene+0x117 and pushes the scene object to the engine element at
      +0x17 (9148-9164); `FUN_1028_155f` drives a scriptmode host call
      and rebuilds the speech-wave headers 0x776f6853/0x444e5553 via the
      vtable `DAT_11c0_4f0c+0x4fc` (9173-9257); `FUN_1028_15fe` loads the
      element-container far ptr at scene+0xa/+0xc and calls
      `FUN_10f8_064a`, which sweeps the five element lists
      (`FUN_10f8_1aab`, indices 0..4) clearing each element target's
      +0x14 facing byte (`*(*(elt+0x16)+0x14) = 0`, 18594-18604) — a
      scene-wide `FUN_1060_0563` facing reset, no blit, no palette. The
      host-level visual transition happens outside seg 1028; model the
      call sequence (see `hwh-host::fades`, unwired).
- [ ] Tests: blit a known sprite over a known background at a known spot → byte-exact
      vs a committed fixture frame; fade ramp unit tests on truncation edges; spot
      miss error.

## Acceptance criteria

1. `cargo test -p hwh-host` passes with committed fixture frames.
2. Fade implementation matches the seg 1028 raw (checker will diff the loop body).
3. Anchor placement reproduces the original's convention (sign + offset) — cite line
   evidence in code.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-host -- --nocapture
```
Checker: compare the masked-blit inner loop against `FUN_10f0_3e52` in
`decomp/hh16_raw.c` — mask polarity (0 = draw or 1 = draw?), outline index 0 handling,
and anchor arithmetic are the classic spots to get wrong.
