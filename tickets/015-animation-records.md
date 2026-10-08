# TICKET-015 — animation records (RE-SCOPED: decomp mis-recovery)

Status: done 2026-10-08 (stand-in director PASS on re-verify; report: .taskloom/CHANGELOG.md)
Depends on: 014

## AMENDMENT NOTE (evidence-driven re-scope, 2026-10-08)

The original ticket text assumed seg 1068 is a clean port source ("No_room_for_
animation_record" exhaustion, mode flags, FUN_1068_3cdd deserialize). Working the
raw (`decomp/hh16_raw.c` 1068/10c0 sections) shows this segment is MIS-RECOVERED:

- `FUN_1068_0290` ("advance frame" per the annotation) is balanced-tree node
  splice code: parent `+0x8`, children `+0x10/+0x14`, color byte `+0x18`, key
  `+0x19`, subtree sums `+0x1d/+0x21` (summed across children in the split) —
  a 2-3/RB container split, not frame advancement.
- The `s_AnimateIdle_____a_>things` string ref appears as the FIRST argument of
  the stack-check prologue (`FUN_1000_41cb`) in EVERY function of the binary —
  a Ghidra artifact, not a per-function debug string.
- The `s_No_room_for_animation_record` references (hh16_raw.c:6850/6983/7009/
  7458/7905/14837) are stack-garbage pushes: 7905 sits in a qwave sound
  callback; 14837 builds a string-pointer table. No enforceable pool-limit
  check is recoverable.
- `FUN_1068_3cdd` ("deserialize") is contaminated with SV* speech strings and
  tree walks; not a parse routine in any recoverable form.
- Ticket-cited `FUN_10c0_0667` does not exist; real neighbors are `0657/068d`
  (flag toggles) and `08a0` reads prefs.ini — the seg-10c0 map is shifted.

Per tickets/README.md rule 2 ("the evidence wins — note it"), this ticket is
re-scoped to a BEHAVIORAL port with the evidence that does exist. The full
finding is in .taskloom/LEARNINGS.md.

## Goal

The animation/movement machinery the plays actually drive, implemented with
exact-integer tick arithmetic and verified against the original recording:

1. `AnimRecord` — sprite-pose cycling for an actor (walk/talk cycles) with
   modes distilled from observed op-15 `mode` payloads; frame index advances
   every `ticks_per_frame` ticks; loop / one-shot / ping-pong wrap semantics
   as behaviorally pinned (exact integer, no float).
2. `MoveAnim` — interpolation of actor position from current to target over
   ticks, covering op-3 (MoveTo, absolute VIEW coords) and op-15 (Animate,
   delta + mode). Rate = measured from the original-bioclass recording
   (punk's op-15 walk: delta (-88,+50), mode 1).
3. Record pool: exhaustion yields the verbatim string
   `No_room_for_animation_record` (pool SIZE is not decomp-recoverable —
   documented choice, non-limiting; see LEARNINGS).
4. Wire into `Player`: op-3/op-15 start movement records; `step()` advances
   them; render selects the walking actor's cycle frame from its sprite
   family (`{body}{pose}{frame}` ids).

## Scope

- Touch: `recomp/crates/hwh-host/src/anim.rs` (new), `player.rs` (op-3/op-15
  + tick advance + sprite-frame selection), `hwh-logic/dispatch.rs` only if
  the Animate command shape needs the mode value (it already carries it).
- Out of scope: full seg-10d0 state machine (talking/expressing precedence —
  ticket 016), QD-region mask clip (parked), camera sub-pixel.

## Acceptance criteria (amended per re-scope — see AMENDMENT NOTE)

1. Mode matrix test: loop wraps at last+1→first; one-shot holds last frame.
   (Ping-pong is explicitly DROPPED by the re-scope: only modes 0 and 1
   exist in any play on disk, and the mis-recovered raw cannot pin a
   ping-pong encoding — inventing one would be unfalsifiable.)
   `cargo test -p hwh-host` green.
2. Pool exhaustion test: allocating past the limit returns the verbatim
   error string; freed records are reusable.
3. Round-trip THROUGH THE SHIPPED PATH: the hwh-logic dispatcher tests
   assert the real payloads as dispatched — demo `animate 3 237 54 0`
   (adjacent `move 3 115 50`), bioclass `animate 1 -88 50 1` paired with
   `move 1 51 36` per act — not via a test-local parser.
4. Movement test: a MovePath lands exactly on target with exact-integer
   sampling (no float); endpoint snapping is the player's guarantee.
5. Player-level: the shipped HostDispatch path drives a Player through the
   bioclass op-15→op-3 sequence — actor lands on the op-3 endpoint (view-y
   flipped via bg height), and the event log records both calls exactly.
   (Interpolated positions across ticks were DROPPED: the recording shows
   placements snap; interpolation machinery exists in MovePath, unwired
   pending an oracle.)
6. Goldendiff no-regress: judged by an A/B render identity proof (see
   Evidence) — strictly stronger than an MAE number for a behaviorally
   neutral change, given the baseline-drift finding (ticket 030).

## Test plan

```bash
cd recomp && cargo test -p hwh-host -- --nocapture   # anim unit tests
cargo test --workspace                                # regression
# goldendiff (after re-rendering the bioclass session with anim):
target/debug/goldendiff ../golden/macos9/sessions/original-bioclass /tmp/bio-recomp
```

## Evidence

- 2026-10-08 — `cargo test --workspace` → 75 passed, 0 failed (65 baseline
  + 6 anim tests + 2 dispatcher movement tests + 3 player_moves tests +
  misc). `animate` wired: op-15 delta applies in one tick (snap — the
  recording shows no interpolated motion), dy-sign caveat documented.
- 2026-10-08 — A/B no-regress proof (re-run after the working-tree loss,
  commands + observed output):
  - `git stash` → `cargo run --release -p hwh-app --bin play_hhi -- ../bioclass.hhi /tmp/ab-pre --fps 30 --bg 600 --camera 89:12:459:197 --font ../golden/.../font.bin --lut ../golden/.../durations.json` → "session: 1689 frames, 1689 ticks (56.3s), 182 events"
  - `git stash pop` → same command to `/tmp/ab-post` → identical session line
  - pixel compare (PIL, grayscale, per-frame): "compared 1689 frame pairs; differing: 0; max abs luminance delta: 0"
  - `diff /tmp/ab-pre/events.jsonl /tmp/ab-post/events.jsonl` → no differences
- 2026-10-08 — director fixes landed: dispatcher-level payload asserts
  (demo + bioclass incl. per-act counts), player-level snap/anchor test
  with view-y conversion, criteria text amended to match the re-scope.
- NOTE for successor: the walk-cycle mode mapping (0→OneShot, 1→Loop) is
  INERT at the wiring site — the player logs `mode` but constructs no
  Cycle yet (frame selection unpinned without an oracle). Wire it in
  ticket 016/017 once a demo capture exists.


## Director verdicts

- 2026-10-08 — STAND-IN DIRECTOR FAIL (taskloom:director model unavailable;
  general-purpose stand-in with the director role definition) — 3 blockers,
  all evidence gaps: (1) goldendiff criterion was an unfilled placeholder
  cited as recorded proof elsewhere; (2) criterion 3 proved only by a
  test-local parser, not the shipped dispatch path; (3) zero player-level
  coverage of the snap wiring. Rework: A/B re-run with commands+output
  recorded (1689/1689 pairs, max delta 0, events identical); dispatcher
  asserts added (demo + bioclass per-act counts); player_moves.rs added
  (3 tests). Criteria text amended to match the re-scope (ping-pong
  dropped; interpolation dropped in favor of snap; A/B substitution
  rationale). Suite after rework: 75 passed / 0 failed.

- 2026-10-08 — STAND-IN DIRECTOR PASS on re-verify (supersedes the FAIL
  above): all 3 blockers closed with independently reproduced evidence —
  the director re-ran the PIL A/B compare itself (1689/1689 identical,
  max delta 0, events identical, two distinct runs), verified the
  dispatcher counts against the play text, and confirmed player_moves.rs
  pins the real fork path. Suite: 75 passed / 0 failed. Ready-to-flip
  notes: board counts 71→75; A/B artifacts volatile in /tmp (ticket 030
  to carry a compare script + checksums if cited again); goldencap .py
  hardening lands as its own commit in the human sweep.
