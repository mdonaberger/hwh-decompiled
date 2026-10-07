# Ticket 011 — hwh-host: layers, z-sort, dirty rects

- **Phase:** 3 — Rendering
- **Depends on:** 010, 004
- **Extends:** `recomp/crates/hwh-host/`
- **Original:** render pass `FUN_1020_0eb7`; layer init `FUN_1020_10c9` — **three layers
  (background, actor, text), each with its own offscreen buffer**; painter's-algorithm
  z-sort `FUN_1020_1412` (~250 lines); dirty-rect tracking **capped at 100** rects
  (`"Too_many_rects_in_one_time_slice"`); fade functions live in seg 1028 (ticket 012).

## Background

Composition is: clear/repaint dirty regions of each layer's buffer in z-order, then
flatten layers onto `gDressed`/`gFinal`. Actor z-order comes from the z field on actor
state (see `ActorToken` fields in `src/sprite/actor_manager.cpp`). The 100-rect cap is
behavior: on exhaustion the original errors — replicate the cap and the error path, not
just the fast path.

## Tasks

- [ ] `Layer` type with its own `Vec<u8>` index buffer + dirty-rect list; the three
      canonical layers (background, actor, text) with the original's flatten order.
- [ ] Z-sort port: study `FUN_1020_1412` in `decomp/hh16_raw.c` and reproduce its sort
      (stability matters — equal-z actors must keep the original's relative order; note
      the sort's direction and stability in code).
- [ ] Dirty-rect system with cap = 100 and the original's overflow behavior (error
      string routed to the events sink verbatim).
- [ ] Composite: `gDressed` = flatten(layers, dirty) ; `gFinal` promote per ticket 010.
- [ ] Tests: static scene (background + 3 synthetic actor rects with tied z values)
      composites deterministically; dirty-rect merge rules match whatever `FUN_1020_*`
      does (intersect/union — read the raw and document); overflow at rect 101 errors.

## Acceptance criteria

1. `cargo test -p hwh-host` passes; composition is pure (same inputs → same bytes).
2. Z-sort stability/tie-break behavior documented with a decomp citation.
3. No allocation-order-dependent output (all buffers preallocated at scene size).

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-host -- --nocapture
```
Checker: read `FUN_1020_1412` in `decomp/hh16_raw.c` and confirm the Rust sort's
comparator and tie-breaking match; confirm the 100-rect cap constant and the verbatim
error string.
