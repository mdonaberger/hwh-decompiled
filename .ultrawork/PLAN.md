# PLAN.md — Slice 33c (ultrawork run, 2026-10-09)

Objective: move the interim 37.29 tree past the frozen canonical 36.1746 by
fixing actor ART TIMELINE + talk overlays on top of the landed placement model.
Parent: tickets/016-movement-actor-state.md ("NEXT (slice 33c)").

NOTE: ultrawork plugin subagent tier unavailable this session (account config:
"no reasoning level selected" on subagent spawn). Roles below run as
general-purpose stand-ins with the same contracts — the pattern used by every
prior director gate.

## Dependency graph

```
TICKET-33c-1 (art instrument, /tmp only)  ──►  TICKET-33c-2 (wire rule, player.rs)
        │                                            │
        └──────────── VALIDATOR (suite + frozen diff) ┴──► CODE-REVIEWER ──► DIRECTOR gate
                                                                            └─ authorizes 33c-3 re-freeze iff ≤36.17
```

## Tickets

- **33c-1** (worker, pixel forensics, no repo edits): per-tick art instrument.
  Deliverable /tmp/s38_art_timeline.json + printed MAE table; verdicts on
  (a) definitive V (61,23) vs (62,24), (b) mirror rule (5x vs 0x frames),
  (c) Gary pose-5 onset, (d) base-only vs base+overlay during speech
  (test {pose}53/54 and {mood-family}06/07 composites).
- **33c-2** (worker, Rust): replace HWH_ACT_FR/HWH_ACT_SHOTPOSE probe knobs
  with the instrument-derived rule. MUST NOT touch baseline meta / goldendiff /
  placement constants / parsers. Acceptance: 79/0 + frozen diff evidence.
- **33c-3** (gate-conditional): re-freeze canonical via baseline.sh; update
  CHAIN comments. Only if 33c-2 ≤ 36.17 and the director approves.

## Acceptance commands

```bash
cd recomp && cargo test --release            # expect 79/0
./target/release/play_hhi ../bioclass.hhi ../recomp/target/gd-render-33c \
  --fps 30 --bg 600 \
  --font ../golden/macos9/sessions/original-bioclass/font/font.bin \
  --lut ../golden/macos9/sessions/original-bioclass/durations.json
./target/release/goldendiff ../recomp/target/gd-render-33c/frames \
  ../golden/macos9/sessions/original-bioclass/frames --start 396 \
  --cache ../recomp/target/gd-cache          # target: ≤ 36.17
```

## Binding constraints

decomp-first (cite the RE artifacts); agents never commit (Mitch sweeps);
golden/ capture + durations.json immutable; Write tool for file creation
(security hook blocks heredocs); report discrepancies honestly.
