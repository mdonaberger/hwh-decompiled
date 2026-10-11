# TICKET-33c-1 — Per-tick actor art instrument (pixel forensics, no repo edits)

- **Role:** worker (pixel forensics)
- **Depends on:** nothing (runs first)
- **Blocks:** TICKET-33c-2

## MUST DO

1. Build a two-phase (coarse→refine) template-matching sweep over golden ticks
   400–2084 (step ≤10) × 3 kids (Stella roster 20 @ stage (287,94), Gary
   roster 16 @ (72,92), Susan roster 15 @ (459,88)) against ALL existing
   `{roster}{pose 1-9}{frame 01-13, 51-63}` dumper PNGs
   (`extracted/ACTORS{2,3,4}/images/{id}_{id}.png`, RGBA, alpha>0 = opaque).
2. Golden geometry: capture is 2×; stage (x,y) → capture (2x+153, 2y+89);
   frame file p0(396+tick).jpg. Report best (id, MAE, dx, dy) per (tick, kid).
3. Validate the instrument: at tick 1517 it must reproduce ≈20152 (Stella)
   and ≈15152 (Susan). If it doesn't, FIX THE INSTRUMENT before reporting.
4. Verdicts with MAE evidence:
   (a) definitive V: per-tick fit_top_left − record_xy − candidate_anchor →
       is the residual constant (61,23) or (62,24)?
   (b) mirror rule: compressed run-length table of 0x-frames vs 5x-frames
       per kid across the timeline.
   (c) Gary pose-5 onset tick (vs the op-1 `<<1 6 5>>` interpolated tick ~1038).
   (d) speech-frame compositing: best single sprite vs best base+overlay
       (candidates: {pose}53→54 stack; {roster}{mood*10}{06/07}) inside each
       speech para (Gary 969-1061, Susan 1123-1515, Stella 1537-1800) AND in
       the listener span (narrator 1-824) — does an overlay beat single by >2 MAE?
5. Write /tmp/s38_art_timeline.json (sweep + verdicts object) via the Write tool.

## MUST NOT

- Edit ANY repository file (scripts and JSON go to /tmp only).
- Touch golden/, durations.json, baselines, or the recomp build.
- Bash heredocs (security hook) — Write tool for every script.

## Acceptance

Sweep covers ≥150 ticks × 3 kids; instrument reproduces both known anchors;
every verdict carries printed MAE numbers; JSON on disk.
