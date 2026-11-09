# Readout — PARITY-7 (the recomp's VM-verified pose/ring/restage staging laws migrated: the ring draw order, the op-12 facing latch, the 33e pose-family commits and caption-boundary fires, the walk-end restage — jjfood's holds band down 14.5→12.5, all six session tables hold or improve)

## Summary

Diffed the pin engine's staging laws at `git show 3d326120`
(`recomp/crates/hwh-{logic,host}/src/{state_ops,shot,jobs,player}.rs`,
`hwh-assets/src/db.rs`, `play_hhi.rs`) against the port and migrated every
divergent law law-for-law:

1. **THE RING LAW** (w43-ring/w46-ringprim, recomp `host_player.rs`
   :874-878/:1083-1134/:2973-2905): `ring_seq` per actor stamped `++counter`
   at every stage entry — op-8 opener placements in LIST order
   (`opening_place` :3030-3033), op-3 place / op-15 walk-in materialization
   of an absent-or-hidden actor (`move_to` :2750-2761, `abspos`
   :1085-1099), op-16 re-show (the visibility drain :1516-1535) — and
   re-stamped SLOT-ASC only at boundary-crossing ENTRANCE completions
   (`walk_end_restage(..., entered)`; parks/places/shots never restamp).
   Draw order = `ring_seq` ascending; the op-18 record z is NEVER read
   ("There is NO z in the engine draw path"). The port's
   `ActorLayer.z: i16` sort key became `ring_seq: u64` (compositor);
   the op-18/op-8 rebuilds preserve the record fields the shot never
   rewrites (ring seq, latch, commits).
2. **THE OP-12 FACING LATCH** (wave-21, recomp `slot_state` :3035-3053 +
   `speak_stop` :3084-3102 + `set_speak_state` :2653-2702): `<< 12 slot
   state >>` records `Some(state == 1)` + the dispatch tick at the op's
   arrival; it renders only when PROMOTED — at the first speech stop/start
   strictly after dispatch (strict `<`; the port's promotion sites: the
   op-7 speak-start teardown, the injected crossing arm, the walk's
   close_line, the walk-end restage). The applied latch selects the drawn
   FILE against the authored base side (`base_side_is_right` — recomp
   `state_ops.rs`, verbatim: Billie RIGHT, JJ/Lucille/Tiffanie/Chuck LEFT,
   Ned RIGHT, Phil LEFT, Charlotte RIGHT; unmeasured bodies → the landed
   +50 arm law verbatim).
3. **THE 33e POSE-FAMILY COMMITS** (recomp `db.rs::family_binding`
   :491-556 + `::op_frame_binding` :606-620, `fire_state_op` :1466-1510,
   `player::mood` :2714-2743, `commit_slot_pose` :1289-1313): a fired
   op-2/op-4 whose (design, payload) binds commits `(family,
   op_commit_frame(family) or 2)` — the FIRED form is speech-scoped
   (cleared at every speak span start), the immediate/silent form
   PERSISTENT (Chuck's `<<4 6 2>>` park holds 6354 to capture end). The
   commit draw = `design×1000 + family×100 + (+50 mirror) + frame` with
   the composite overlays keyed on the commit family (the census joint
   law; `CelResolver::actor_commit_cel` + commit face/eye/mouth).
4. **THE CAPTION-BOUNDARY FIRES** (the wave-30 arm-timing law, recomp
   `arm_text_tick` play_hhi.rs:2493-2509 + `snap_state_fire` :2664-2674 +
   the armed-slot cancel/fire-once drain): a page-bound para line's
   op-2/op-4 records arm at dispatch and fire at
   `window_start + round_hu(window_len · offset / text_len)` snapped UP
   to the para's caption-page boundary set (the run rows' first-page
   starts + the window-end clear; the interior chop flips do not drain).
   Offsets/text-length walk the line's segments exactly as the recomp's
   `Para::action_offsets`.
5. **THE WALK-END RESTAGE** (wave-26, recomp `walk_end_restage`
   :1148-1187): the glide's completion drains once at its end tick — the
   stored op-12 latch consumes (strict `<`) and the ring re-stamps
   slot-ASC when the walk JOINED from offstage (`Glide::entered` — the
   actor's absent/hidden state at materialization; the port's equivalent
   of the recomp's `job.x0` offstage test under the landed op-15
   absolute-start law).
6. **THE V100 CORPUS GATE** (the recomp's own falsifier,
   play_hhi.rs:2231-2236 "Paged paras without a measured row keep the
   HEAD no-op for BODY art (demo's Matt band is the falsifier:
   committing there = +33 MAE bands)"): the fired/silent family commits
   and the boundary fires scope to header-version-100 plays
   (`state.corpus_v100`). The v110 plays (demo/bioclass/005) keep the
   landed stamps and art laws byte-identical; the ring law and the op-12
   latch (zero v110 records — dormant) apply engine-wide. An intermediate
   ungated build measured demo at 3.5503 (+0.21, outside the ±0.05 gate —
   the fired commits pinning Gary/Matt school art over the landed facing
   flips); the gate restores it. Port landed laws (cel_resolution's
   pose/face/eye/mouth laws, captions, op-9 poster, the walk stepper)
   untouched.

## Evidence

Re-measure with the round-93/96 chain (`hwh-play --video <dir> --video-end
<last> --lut <session LUT>` + `goldendiff --pairing asof --crop
316,84,957,539`; renders `port/target/gd-p7-*`, tables
`golden/baselines/{jjfood,philned}.perframe.head5.*` — git add -f'd):

| session | rows | prior head | **PARITY-7** | Δ | verdict |
|---|---|---|---|---|---|
| demo | 181 | 3.3429 (head3) | **3.3464** | +0.0035 | HOLDS (±0.05 gate) |
| 005 | 281 | 3.8626 (head3) | **3.8626** | 0.0000 | HOLDS (byte-stable; v110 gate) |
| jjfood | 435 | 11.4043 (head4) | **10.7409** | **−0.6634** | IMPROVED |
| philned | 506 | 6.9808 (head3) | **6.9157** | −0.0651 | IMPROVED |
| bioclass-vm | 392 | 7.8938 (head4) | **7.8938** | 0.0000 | HOLDS (byte-stable; v110 gate + the ring law is a no-op on its rows) |
| theater-idle | 34 | 3.2684 (head4) | **3.2685** | +0.0001 | HOLDS (the chain floor) |

jjfood detail (the ticket's target): the holds band 3876..5556 mean
14.5 → **12.5259** (spans 3876..4041 13.22, 4071..4566 12.99, 4596..4671
12.56, 4971..5556 12.70; worst row 4656 = 16.02 → 14.47). The tick-4161
actor band (rows 60..180 × cols 64..576): **60.94 → 52.55** (pin 24.45).
The landed laws now stage Chuck BEHIND the pig (slot-ASC at his entrance
restage; the parked 6354 twin via `(6,2)→family 3 + `op_commit_frame` +
the op-12 6|1 latch vs base-LEFT), Billie on the 7140 park frames
(`(7,9)/(7,3)→1 + frame 40`), JJ's family timeline on his fired op-4s
((8,3)→3 @3831-class spans, (8,0)→1 at the para clear).

- **Intermediate results recorded** (the measuring trail): the ungated
  build moved jjfood 11.4043 → 10.8045 and demo +0.21 (71 rows worse —
  the fired commits overriding the v110 art laws; the school overlap
  probe `/tmp/demo_school_golden_old_new.png`); the `entered`-predicate
  fix (the glide's materialization state, not the glide `from.x` — the
  port's op-15 absolute start makes corpus walk-ins start onscreen)
  restored the demo school draw order; the v100 gate closed the rest.

## Files changed

- `port/crates/hwh-logic/src/state_ops.rs` — NEW: `family_binding`,
  `op_frame_binding`, `base_side_is_right` (verbatim tables + tests,
  recomp-cited).
- `port/crates/hwh-logic/src/state.rs` — `ActorState` {`ring_seq`,
  `op12_facing`, `op12_at`, `facing_applied`, `pose_commit`,
  `talk_commit`, `op12_mirrored`}; `EngineState` {`ring_counter`,
  `pending_state_ops`, `fire_sched`, `corpus_v100`} + `PendingStateOp`/
  `FireCue`/`Persisted` + `ring_enter`/`ring_restage`/
  `walk_end_restage`/`drain_walk_ends`/`promote_latches`/
  `clear_talk_commits`/`enqueue_state_op`/`drain_due_state_ops`/
  `scheduled_fire`/`take_scheduled_fire`; `restage`/`restage_opener`
  preserve + ring-stamp; `Glide`/`PendingWalk` carry `entered`.
- `port/crates/hwh-logic/src/cel_resolution.rs` — `actor_commit_cel` +
  commit-family face/eye/mouth (the census joint law).
- `port/crates/hwh-logic/src/dispatch.rs` — ring enters (op-3/15/16), the
  op-12 arm, the op-2/op-4 fire split + commits, the 33e fire schedule
  (`arm_text_tick`/`snap_state_fire`/`para_run_boundaries`/
  `para_fire_offsets`), the drains (surface/pre-apply/post-loop), the
  speak-start teardown + close_line stop promotion, the recompose ring
  order + commit tier (`push_overlays`/`OverlayKey`).
- `port/crates/hwh-host/src/compositor.rs` — `ActorLayer.ring_seq: u64`
  draw key (the z field was the record's staging datum, never the engine
  draw key); callers updated (`hwh-editor/src/stage.rs`,
  `hwh-host-check`).
- `golden/baselines/{jjfood,philned}.perframe.head5.{txt,json}` — NEW
  (git add -f'd; gitignored dir).

## Gates

- `cargo test --workspace --release` — **1007 passed / 0 failed / 29
  ignored** (1004 + 3 new state_ops table oracles).
- `cargo clippy --workspace --all-targets --release` — **0 warnings**.
- `hwh-play demo.hhi --first-shot-check` — **PASS** (rc 0).

## Issues / risks

- jjfood's band residual (12.5 vs the pin's ~8.4 rows / the 4161 band
  52.55 vs 24.45) is real but NOT this lane's named class: the pin's
  remaining edge concentrates in its walk-bank pacer cels (the
  WALK_SLOT_HOLD bank art), the TTS-anchored mouth/flip windows, and the
  carried Mac-board band — the first two are RE-MEASURE waves the port
  has never carried (shot-variant/walk-art timelines), the third is
  CARRIED (round 96). No further decodable staging law remains at
  3d326120 for this band.
- The v100 gate is the load-bearing scope decision: without it demo
  regressed +0.21 (the fired commits pinning v110 art over the landed
  facing flips — the recomp's own "demo's Matt band is the falsifier"
  note). If a later lane lands the recomp's whole-timeline
  `mirror_init` law for bodies 13/15/16, the gate can reopen.
- bioclass-vm byte-stability means PARITY-7's static-floor detail share
  is unchanged there (the decomposition's fill/tone/ink shares all hold);
  the 33e slice's bioclass bindings ((20,8),(15,−1),(16,−1),(20,0)…) fire
  only under the v100 gate — landing them for v110 requires the
  mirror_init reconciliation first.

## Handoff

Round 97 measured all six tables; the last decodable parity class's
named laws (ring, op-12, family/frame, boundary fires, restage timing)
are landed and gated. Remaining carries: the jjfood walk-bank art, the
TTS-window flips, the Mac board (round 96 verdict), the bioclass v110
commit reconciliation (needs mirror_init), the re-freeze owner may re-pin
jjfood/philned on the head5 tables.

## Suggested decision

**accept** — the VM-verified laws landed law-for-law with the recomp's
own scope falsifier respected; jjfood improved −0.66 (band −1.9), philned
improved, the other four tables hold byte-stable; gates green.
