# Readout — SRC2-GATES-6 (round 72, gates lane)

## Summary

Took the ticket's **priority-1 option: deepen the thin suites**, scoped to
laws the pilot evidence actually pins, and closed the lane after it. 4 new
gates in `tests/timeline_models.rs` (5 → 9) over the REAL RF clock: the
STRICT AUDIO QUEUE serialization (parallel one-shots 1122+1123@3135 run
back-to-back — cues at 3135/3180, queue 3135..3219 — while the VISUAL gate
stays the max 3180, never the sum 3219), the rider arms (857+1111@4830 are
visually free but queue serialized at the first free tick), the surface
riders 8/12/13/14/17 (zero cost AND zero cues), and the owner ruling
2026-11-05 (`stamp_for_action` held at the REAL queue end past the
word-law position). The ticket's thing_vm half resolves to **already
gated**: `run_stage_frame_table_order` pins all 5 ACTN frame-op slots PLUS
the >4 error arm — no untested arm remains, and deeper pins for the
corpus-empty slots (Stop/ChildSpan beyond the decode) would violate the
no-invented-laws rule. With these landed, no pilot-pinned law in either
thin suite is left untested — **the lane closes here**.

## Evidence

```
$ cargo test -p hwh-logic --release --test timeline_models
9 passed / 0 failed / 0 ignored   (was 5)

$ cargo test --workspace --release        # run once, settled workspace
960 passed / 0 failed / 29 ignored

$ cargo clippy --workspace --all-targets --release
0 warnings   (after AnimPolish fixed the one round-71 stragglers — see Issues)

$ cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi --first-shot-check
P1 DISPATCH SELF-CHECK PASS
```

Law highlights (coverage rows appended to SRC2-PORT.md):
- **op5_parallel_one_shots_serialize_back_to_back** — ticket 002's owner
  interjection as ORDER: the second cue enters at the FIRST cue's end
  (never a parallel start), the visual line gate reads the max
  (3135 + max(45, 39) = 3180 EXACT), audio_until = 3219.
- **op5_riders_are_visually_free_but_queue_serialized** — readout 000
  §1.4/§2: cursor never moves, cues back-to-back, "a rider is never
  simultaneous with the speech it rides".
- **surface_riders_cost_nothing_and_enter_no_queue** — readout 000 §2
  (13/17/8/12/14): verbatim retention, and the queue law is op-5's alone.
- **stamp_for_action_queues_behind_the_real_audio** — owner ruling
  2026-11-05: the fire is `wrap_max(word-law position, real_audio_until)`;
  a queued one-shot holds it past the cursor.

## Gate matrix (band → suite → gates, at lane close)

| src2 band (Sys/host seam) | recorder suite | gates |
|---|---|---|
| core | `tests/core.rs` | 42 |
| command | `tests/command.rs` | 23 |
| dispatch | `tests/dispatch.rs` | 9 |
| actor | `tests/actor_realization.rs` | 13 |
| animation/captions | `tests/animation.rs` / `tests/captions.rs` | 12 / 13 |
| corpus reconciliation | `tests/reconciliation.rs` | 1 |
| forms | `tests/forms.rs` | 29 |
| roll | `tests/roll.rs` | 16 |
| roster | `tests/roster.rs` + `tests/roster_models.rs` | 35 + 22 |
| script_exec | `tests/script_exec_models.rs` | 13 |
| textlist | `tests/textlist_models.rs` | 9 |
| textlist — the ord45 pane family | `tests/pane_models.rs` | 18 |
| thing_vm | `tests/thing_vm_models.rs` | 14 (now incl. the ACTN runner's full 5-slot + error table) |
| timeline | `tests/timeline_models.rs` | 9 (was 5) |
| world | `tests/world.rs` (round 66) | 39 |
| selector (0x1150/0x1168/0x1170) | `tests/selector.rs` (round 68) | 62 |
| cross-band models | `tests/src2_models.rs` | 24 |

Every src2 band with a `Sys`/host seam carries recorder gates; the two
pilot-evidence suites (timeline, thing_vm) now pin every law their pilot
readouts actually pin.

## Files changed

- `port/crates/hwh-logic/tests/timeline_models.rs` (5 → 9 gates)
- `port/PROGRESS.md` (round-72 entry)
- `port/docs/SRC2-PORT.md` (4 coverage rows)
- `port/docs/readouts/SRC2-GATES-6.md` (this file)

## Issues / risks

- **Cross-lane clippy straggler, resolved live**: workspace clippy carried
  one warning from round 71 in ANIM's file (`roster.rs:2687`
  `unused_assignments`, the `acc` readback in `ord7_range_delete`). I did
  NOT touch it (lane rule); flagged to `AnimPolish`, who fixed it in place
  (`let _ = acc.wrapping_add(cs); // 0x1975`, dead store — the whole-arm
  loop that reads acc never runs when start > 0). Workspace clippy re-run:
  0 warnings.
- The pilot readouts 000/002 (`.omc/org/20261101-1010/`) no longer exist
  on disk; gates cite the laws via `src/timeline.rs`'s module header,
  which pins each law to its readout section verbatim.

## Lane close

**The gates lane is DONE.** The matrix above is complete: every band
gated, both thin suites deepened to their pinned-law limit, no invented
laws. No `SRC2-GATES-7` ticket is issued (the ticket's output contract
allows a lane-close note in place of a next ticket). Future gate work
belongs to whichever lane lands new src2 bands — each new seam lands with
its recorder suite, as rounds 66/68/70 did.

## Suggested decision

**Accept and close the lane.** 4 law-cited gates; workspace settled at
960/0/29 with clippy 0 and the P1 check PASS.
