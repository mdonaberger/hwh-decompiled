# Ticket 015 — hwh-host: animation records

- **Phase:** 4 — Time & animation
- **Depends on:** 014
- **Extends:** `recomp/crates/hwh-host/`
- **Original:** seg 1068 — advance `FUN_1068_0290`, tick `FUN_1068_0ea7`,
  sound-at-frame `FUN_1068_2499` (~150 lines), deserialize `FUN_1068_3cdd` (~280 lines),
  deep copy `FUN_1068_4e4e`; allocation-failure path
  `"No_room_for_animation_record"`; linked-list timer records with frame index +
  ticks/frame + one-shot/loop/ping-pong flags (annotated `src/engine/animation.cpp`).

## Background

An actor's walk cycle, talk loop, and expression flashes are animation records:
current frame index, ticks-per-frame (lower = faster), and mode flags. The pool of
records is fixed-size; exhaustion is an observable error path. Deserialize (`3cdd`)
matters because plays embed animation state in chunks (op 15 Animate) — the byte layout
it parses must match for op-15 semantics to land right.

## Tasks

- [ ] `AnimationRecord` port: fields, flags, linked-list/pool structure with the
      original's pool size (find the constant in the raw; replicate — exhaustion is
      behavior, error string verbatim).
- [ ] Tick/advance semantics from `FUN_1068_0290`/`FUN_1068_0ea7`: when does the frame
      index wrap for each mode; what happens at one-shot end (record freed? flagged?).
- [ ] Sound-at-frame (`FUN_1068_2499`): frames can trigger sounds — port the trigger
      wiring into the tick queue (fires once per loop pass? per record lifetime?
      read the raw).
- [ ] Port deserialize `FUN_1068_3cdd` (op 15 payload) and deep copy `FUN_1068_4e4e`
      (used when records are duplicated per actor).
- [ ] Tests: mode-flag matrix (one-shot/loop/ping-pong × wrap edges), pool exhaustion,
      sound-at-frame firing count, deserialize round-trip on a real op-15 payload from
      `demo.hhi`.

## Acceptance criteria

1. `cargo test -p hwh-host` passes including the mode matrix and exhaustion tests.
2. Pool size constant documented with decomp evidence.
3. Frame-index arithmetic is exact-integer (no float).

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-host -- --nocapture
```
Checker: verify ping-pong direction reversal matches the raw (classic off-by-one at
both ends), and that the pool constant in the test matches the raw's allocation size.
