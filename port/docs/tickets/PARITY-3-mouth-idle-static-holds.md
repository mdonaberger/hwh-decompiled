# PARITY-3 — port holds static frames during golden speech: no mouth/idle animation without the tts-dir injection flow

- **Reported by**: GoldenParity (org-mode generalist lane, re-measure round 76)
- **Assignee**: mouth/tts lane (hwh-play mouth tables, mouth.rs, paras injection flow)
- **Priority**: Normal (contributes the persistent actor-band residual across ALL spans; amplifies PARITY-1 spans)
- **Ground truth**: golden/macos9/sessions/original-bioclass/frames (the original animates mouths during its own speech schedule)

## Observed regression

During golden speech windows the golden video shows live mouth/idle cel
activity; the HEAD port writes byte-identical frames (static holds) for the
whole window. The freeze-era render ran the SVTTS sidecar (its engine gate
asserted "SVTTS speech engine up" in the render log) and carried per-phoneme
viseme timing; at HEAD the sidecar flow is gone and mouth tables exist only
for **injected** paras.

## Evidence (pixels + ticks)

- Golden g=1395 → g=1407 (play ticks ~993-1000, LUT "So Susan"/"are you ready
  to cut up Mr. Froggie" 968-1060): full-frame diff concentrates at mouth
  bbox display x 228-257, y 310-323 (169 px above threshold) — a seated
  character's mouth flapping mid-line.
- Port f00995.png vs f01005.png: **zero changed pixels** (full frame, >40
  RGB-sum threshold) — nothing animates. `hwh-play --mouth-table` prints
  "0 armed per-phoneme timeline(s)"-class behavior for bioclass because the
  mouth law is "Injected paras only; the uniform fallback paras carry no
  phoneme stream" (`port/crates/hwh-logic/src/bin/hwh-play.rs`, mouth-table
  section).
- The 250×125 comparison residual shows this as the constant actor-band floor
  (cache rows 74-101 ≈ 12.8 even in the IMPROVED span 820-1220) and as the
  port-vs-golden band step at golden idx 1400 (9.1 → 27.9) where golden's
  speech activity meets a static port frame.

## Root cause

At the freeze, visemes came from the SVTTS sidecar live speech; the HEAD
doctrine ("SVTTS never shipped → LUT replay", PLAN.md Phase 3) dropped the
sidecar but did not replace its VISUAL consequence: golden mouths move, and
the port's non-injected paras carry no phoneme stream at all. This is a
parity gap against the original's observable behavior, not an internal-only
regression.

## Fix direction (parity law)

Ground a non-injected mouth/idle cadence in observable golden behavior:
- minimum parity: idle/mouth cel cadence keyed to the (PARITY-1-fixed) LUT
  windows — golden shows activity exactly inside measured speech windows;
- the viseme identities may remain approximate, but SOMETHING must animate on
  the actor's mouth cel during speech windows, with the freeze-era
  sidecar-driven span-A/B rows as the ceiling reference (8.5-8.7 at freeze
  vs 9.95 head).
- Do not "fix" this by masking golden-side motion (e.g., widening the ±4
  slide or re-pairing); the pairing law is frozen.

## Acceptance

- [ ] During a golden speech window (probe: LUT 968-1060), the port's actor
      region changes across at least some frame pairs (no full-window static
      hold).
- [ ] bioclass head actor-band residual (cache rows 74-101) improves vs the
      9.9539 re-measure; no other span regresses (re-freeze law).
