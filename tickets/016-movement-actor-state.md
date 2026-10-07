# Ticket 016 — Movement interpolation + actor state machine

- **Phase:** 4 — Time & animation
- **Depends on:** 014, 015, 012
- **Extends:** `recomp/crates/hwh-host/`
- **Original:** movement interpolation `FUN_10c0_0667`, walk `FUN_10c0_134c` (seg 10c0,
  annotated `src/engine/scene_composition.cpp`); actor state machine idle/walking/
  talking/expressing (seg 10d0); expressions neutral/happy/sad/angry/surprised via
  `FUN_10d0_1968` (~340 lines); pose list `FUN_10d0_18b2`, sprite lookup
  `FUN_10d0_1ae2`; `ActorToken` fields (annotated `src/sprite/actor_manager.cpp`):
  mouth offset `+0x37`, eye offset `+0x35`, talking flag `+0x3E`,
  screen Y = `*(+0x41)+0x40`.

## Background

Actors interpolate positions along MoveTo targets while walking (walk-cycle animation
driven by ticket 015's records), transition through the idle/walking/talking/expressing
machine, and render with expression-selected sprites. Seg 10c0 contains **floating-point
interpolation** — one of the two FP touchpoints. The original computed it with Borland's
x87 math; we pin exact `f32`/`f64` op sequences chosen by comparing the raw's operation
order, and boundary-test against the raw's constants. If the raw reveals the math is
actually fixed-point integer, follow the raw — the raw is the spec.

## Tasks

- [ ] Read `FUN_10c0_0667`/`FUN_10c0_134c` in `decomp/hh16_raw.c`; document the exact
      interpolation math (FP or fixed-point; operation order; constants) and port it.
- [ ] Actor state machine (seg 10d0): states, transition triggers (MoveTo start/end,
      speak start/stop, expression fire), per-state sprite selection (pose + expression
      via `FUN_10d0_1ae2` lookup with the `{characterIndex}{poseGroup}{frame}` ID scheme).
- [ ] Port `ActorToken` field semantics (mouth/eye offsets, talking flag, screen-Y
      adjustment `+0x40`) — these feed text placement (013) and sprite anchors.
- [ ] Walk-cycle coupling: movement speed ↔ ticks/frame from the animation record
      (verify how `FUN_10c0_134c` paces steps).
- [ ] FP pinning tests: boundary coordinates (offstage edges, spot centers) produce
      exact frame indices/positions per a table derived from the raw.
- [ ] Tests: full walk to a spot with turning (`_faces`), expression flash during idle,
      talk loop while moving blocked (state machine precedence — read the raw for the
      actual precedence and encode it).

## Acceptance criteria

1. `cargo test -p hwh-host` passes; interpolation documented with raw citations.
2. State-machine precedence encoded in tests (not just reachable).
3. All actor placement flows through spot/anchor math proven in tickets 012/013.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-host -- --nocapture
```
Checker: confirm the interpolation port matches the raw's op order (diff the arithmetic
line by line), and that the state machine treats talking as non-preemptible or
preemptible exactly as seg 10d0 does.
