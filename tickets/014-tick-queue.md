# Ticket 014 — hwh-host: tick queue + timers

- **Phase:** 4 — Time & animation
- **Depends on:** 010 (TickClock)
- **Extends:** `recomp/crates/hwh-host/`
- **Original:** timer-queue tick processing `FUN_1120_0833`; schedule with delay-in-ticks
  `FUN_1120_0fe6` (seg 1120, annotated in `src/engine/animation.cpp`); speech-completion
  sync timer cancel at shutdown (`FUN_1120_0ddd` via `FUN_1130_0449`); event queue seg
  1128 (`FlushEvents`, strings `BEGIN_NEW`/`END_NEW`, `BEGIN_SHOW`/`HIDE`/`DISPOSE`).

## Background

Everything in the game runs off an integer tick queue: schedule X after N ticks, process
due entries each tick in order. Bit-perfect playback requires the queue's **ordering
semantics**: what happens to equal-deadline entries (FIFO? LIFO? sorted insert?), and
whether processing continues mid-tick when a handler schedules new work (same-tick vs
next-tick execution). Read `FUN_1120_0833`/`FUN_1120_0fe6` and document the answers;
they're the difference between matching and drifting.

## Tasks

- [ ] `TickQueue` with schedule(deadline_tick, entry), process(current_tick) semantics
      ported from the raw (ordering, same-tick rescheduling behavior, cancellation).
- [ ] Hook `TickClock` (ticket 010) to drive the queue each tick.
- [ ] The speech-completion timer path (`FUN_1120_0ddd` cancellation) modeled — TTS
      completion lands here in ticket 023.
- [ ] Event queue (seg 1128) semantics if distinct from the timer queue — port or
      document as same-mechanism based on the raw.
- [ ] Tests: deterministic schedule scripts — A after 10, B after 10 (order pinned by
      the raw), handler-schedules-handler same-tick behavior, cancel-before-fire,
      process-empty-tick.

## Acceptance criteria

1. `cargo test -p hwh-host` passes; queue ordering tests encode the raw's exact
   semantics with citations.
2. No wall-clock anywhere in the queue path (deterministic stepper only).

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-host -- --nocapture
```
Checker: read `FUN_1120_0833` + `FUN_1120_0fe6` in `decomp/hh16_raw.c` and verify the
documented equal-deadline and same-tick-reschedule semantics match the implementation.
