# Readout — REMEASURE-WAVES (the two RE-MEASURE wave classes PARITY-7's residual named, migrated law-for-law from the VM-verified recomp: the §1 walk-art bank pacer (WALK_SLOT_HOLD holds + the measured jjfood/philned windows) and the TTS-anchored mouth flip windows — jjfood's holds band down, philned's defers landed, all six session tables measured)

## Summary

Diffed the recomp's RE-MEASURE wave machinery at `git show 3d326120`
(`recomp/crates/hwh-logic/src/walk.rs`, `hwh-host/src/{player,mouth}.rs`,
`hwh-app/src/bin/play_hhi.rs`) against the port and migrated the two wave
classes PARITY-7's residual named as never-carried:

1. **THE §1 WALK-ART BANK PACER** (the walk-v2 scheduling data layer,
   recomp `walk.rs:326-331`/`:334-367`/`:369-425`, `play_hhi.rs`
   :1430-1520/:1613-1688/:1689-1770/:1774-1800): the measured windows are
   pure per-play DATA keyed `(body, dispatch tick)` — the deferred class
   (release > dispatch) pins the actor at the START rec through the
   measured release while the pacer draws the window's census bank in
   place, one id per `WALK_SLOT_HOLD = 45` ticks; the dispatch-anchored
   class pre-advances `floor((dispatch−release)/2)` steps (the golden-past
   steps count toward the schedule, never the drawn stage); a tabled
   window whose translation fully elapsed by dispatch (release + 2N ≤
   dispatch) collapses to the instant delta; the half rate is the τ=2
   profile timescale (one 8.15px step per 2 ticks — the measured golden
   4.07px/t). The held bank id lands on the actor's walk-cel slot drawn
   VERBATIM through select_actor_art's first precedence (recomp
   `player.rs:524-531`/`:1181-1191`); the release crossing drops it once
   (`clear_walk_cel` :1253-1264) and the walk-end restage clears it
   (wave-26b :1152-1155). Frozen default = the port's landed one-step-per-
   tick stepper byte-for-byte; the profiles key on the play FILE NAME
   (recomp `play_hhi.rs:461-472`) — jjfood + philned only.
2. **THE TTS-ANCHORED MOUTH FLIP WINDOWS** (face-asm/FINDINGS.md §2,
   recomp `play_hhi.rs:3016-3063`/`:3087-3130`): the mouth follows the
   AUDIO, whose golden windows are the face-flip windows per speaker —
   NOT the caption windows the text-match binds (the measured windows are
   disjoint: cid 6 → 1366-1447, cid 5 → 1553-1689, cid 10 → 1932-2185).
   The port's armed `MouthArm` takes the speaker's measured window as its
   arm window (the timeline re-anchors proportionally onto it — the
   `reanchor_events` law), while every timing consumer (the para window,
   captions, fires) stays on the timing channel — the recomp Δ3 split
   (`player.rs:299-308`). Unmeasured speakers keep the armed anchor; the
   window-end close is the MouthArm's own disarm (the golden rest law).

## Port adaptations (documented, evidence-cited)

- **Dispatch keys = the port's traced arm ticks** (`WalkMove::dispatch`
  field doc: "the decoded dispatch tick — the walk_trace arm/collapse
  tick"). The recomp pass stamped five jjfood rows and five philned rows
  at ticks its own pass produced; the port's pass stamps the SAME walks
  (identified by from/to/park/N) at its own bindings. Releases, banks and
  the collapse arithmetic are the census data VERBATIM; each re-key cites
  the HWH_PROBE_GLIDE arm trace (slot/from/to/N all matching — e.g. JJ's
  Δ(70,−2) N=8 walk arms at 4640 here, 4590 in the recomp pass; Billie's
  (124,71)→(206,78) at 4690 vs 4590; philned's five keepers 15-100 ticks
  earlier). The two philned defers (4635/4665) and c5@5835 matched BOTH
  passes tick-exact.
- **Untabled walks keep the port's v1 stepper** (the recomp spreads them
  at the profile τ=2 under ITS invariant "every traced dispatch MUST be
  tabled", `walk.rs:395-401`; the port's walk-in stamps arrive earlier
  than the census keys — e.g. JJ's entrance arms at 451, not 675 — so the
  port's untabled walks are its measured-validated v1 staging).
- **Mouth scope keyed by play name** (the recomp's census mouth plays
  jjfood/philned intercept before the generic flip-window path — their
  census streams own the lane; the port carries no census mouth law, so
  the table scopes to every OTHER play, the recomp's effective surface).

## Evidence

The round-93/96 chain re-run on the landed build (five fresh renders
`port/target/gd-rw-*` + `goldendiff --pairing asof --crop
316,84,957,539`; pair/skip structure reproduced exactly — demo skip 6,
005 skip 72, the corpus plays skip 0). Tables
`golden/baselines/*.perframe.head6.{txt,json}` (git add -f'd):

| session | pairs | prior | **REMEASURE-WAVES** | Δ | verdict |
|---|---|---|---|---|---|
| demo | 181 | 3.3464 (head3) | **3.3450** | −0.0014 | IMPROVED (the flip-window law lands on its own data) |
| 005 | 281 | 3.8626 (head3) | **3.8628** | +0.0002 | HOLDS (frozen walk profile; the flip scope's cid 5/6/10 events are inert there) |
| jjfood | 435 | 10.7409 (head5) | **10.5488** | **−0.1921** | IMPROVED |
| philned | 506 | 6.9157 (head5) | **6.8312** | −0.0845 | IMPROVED |
| bioclass-vm | 392 | 7.8938 (head4) | **7.8934** | −0.0004 | HOLDS |
| theater-idle | 34 | 3.2685 (head4) | **3.2685** | 0.0000 | byte-stable (no head6 — the head4 table stands) |

jjfood detail (the ticket's target): the holds band 3876..5556
12.5259 → **12.3777**; the census-pinned 4590-batch window
**4596..4671: 12.5578 → 10.4350 (−2.12)** — JJ pinned at (192,41) with
the census bank art (8519 → 8104 at the 45-tick holds), released 4690,
arrival 4706 (recomp probe "arrival ~4707"); Billie pinned at (124,71)
through 4726, arrival 4746 (census "≈4746"); Tiffanie's start-rec art
3135 pinned through 4616. The entrance/defers/keeps verified on the
probe trace: B7@0 pin 126 (restage 172 = release+2N, the w33 probe's
number), J8 entrance pin 452..631 then the half-rate walk to 677 (census
"golden walk 631→675"), C6@2685/T3@3810 instant collapses (release+2N ≤
dispatch — parked pre-dispatch), L10@2280 ride with the 10330/10304
bank. The band's other spans (3876..4041 13.22, 4071..4566 12.99,
4971..5556 12.70) hold unchanged — their rows ride the carried
census-art classes (see Issues). Worst band row 4656: 16.02 → 13.74
class.

philned detail: the two census defers landed tick-exact — c4@4635 pinned
at (72,88) through 4670 (bank art 4182, the 0.996 lock) then the
half-rate ride to 4730 (census "arrival 4730 = 2N=60"); c1@4665 — Ned's
+145px teleport gated, pinned through 4740 with the 1154 hold art; the
c5@5835 keeper collapses (release 5737+2·32 ≤ 5835); the five
re-keyed keepers became short defers that track their golden ride
windows (6150/6240/6330/6435 + c4@4715 pin-to-4791).

The recomp census pins reproduced verbatim on the port's chain (the
HWH_PROBE_GLIDE trace, extended to slot/from/to/hold/skip/pace2 — the
evidence trail for every dispatch-key adaptation).

## Files changed

- `port/crates/hwh-logic/src/walk.rs` — NEW: `WALK_SLOT_HOLD`,
  `WalkMove`, `WalkProfile` (frozen + jjfood + philned),
  `instant_for`, the play-keyed selection (`select_play`/
  `active_profile`/`active_census_streams`/`mouth_flip_windows_active`),
  `flip_window`, `arm_window` + table oracles.
- `port/crates/hwh-logic/src/state.rs` — `Glide.{hold,skip,pace2}` +
  the paced schedule (`paced_step_index`), `ActorState.{walk_cel,
  mouth_v20, mouth_class, mouth_fam}`, `WalkBank`,
  `EngineState.{walk_profile,walk_banks,mouth_flip_windows,
  mouth_census}`, `tick_walk_bank` (the pacer drain + the release
  clear), `drain_walk_ends` drops the pacer, `walk_end_restage` clears
  the held cel (wave-26b), the census mouth init/persistence in both
  rebuilds + `actor_mut`, the fired op-4 fam write + 5 new
  schedule/pacer oracles.
- `port/crates/hwh-logic/src/mouth.rs` — the W42 census module section:
  `MouthStream`/`MouthEvT`, the JJFOOD/PHILNED stream tables (verbatim),
  `selector_id`, `census_streams`.
- `port/crates/hwh-logic/src/dispatch.rs` — the op-3 walk-v2 arm (window
  lookup, collapse/hold/skip/bank), the pacer + census drains at the
  three tick crossings, the walk-cel draw precedence in `recompose`,
  the mouth-arm flip-window overrides (the op-7 arm + the post-crossing
  arm), the immediate op-4 fam write, the glide probe extended
  (slot/from/to/hold/skip/pace2 — evidence tooling).
- `port/crates/hwh-logic/src/bin/hwh-play.rs` — the per-play selection
  call (the `set_title_band_origin` convention).
- `golden/baselines/{jjfood,philned,demo,005,bioclass-vm}.
  perframe.head6.{txt,json}` — NEW (git add -f'd; the dir is
  gitignored).

## Gates

- `cargo test --workspace --release` — **1028 passed / 0 failed / 29
  ignored** (1022 + 6 new oracles: 4 walk table/schedule tests + 5
  state v2 schedule/pacer tests, net of renames).
- `cargo clippy --workspace --all-targets --release` — **0 warnings**.
- `hwh-play demo.hhi --first-shot-check` — **PASS** (rc 0).

## Issues / risks

- **The W42 census mouth record surface landed render-inert** (the
  PARITY-8 precedent): the streams (jjfood 159 events / 5 bodies,
  philned 127 / 3 — verbatim from `mouth_data.rs`), the per-actor
  v20/class/fam state with restage persistence, the creation-time rest
  staging and the op-4 fam writes are live; the DRAW-SEAM consumption
  (the selector patch `body*1000 + fam*100 + (30|80) + v20*5 + class` at
  the body position, the change-cache hold law, the viseme-band
  preemption for covered bodies) is NOT wired — landing it unmeasured
  would violate the falsifier discipline, and the re-measure chain is a
  full round. The next lane wires the seam + re-measures; the record
  surface is its contract (the PARITY-8 "next lane consumes as-is"
  pattern).
- The flip-window law's demo delta is REAL but tiny (−0.0014): the
  measured audio windows sit mostly outside the 2fps-sampled manifest
  rows' mouth bands. The law is the recomp's verbatim table + scope; a
  fuller demo mouth ledger (the W48 face-thing presence-art) remains the
  recomp's demo-pres lane, not this ticket's class.
- The port's walk GEOMETRY keeps its landed op-data endpoints (e.g.
  Lucille's entry from (395,5) N=6 vs the census's 442-anchor N=11
  shape): the schedule/bank laws now stage those walks at the golden
  ticks with the golden art, but the endpoints are the walk-in decode's
  lane (the recomp `corpus_entry_x` W52 law — a separate wave, not
  migrated here).
- jjfood's band residual after this round (12.38 vs the pin's ~8.5)
  concentrates in the carried classes: the talkcel/park-art census
  lanes, the Mac board (round 96 verdict) and the not-yet-wired census
  mouth draw. No further decodable walk-schedule law remains at
  3d326120.

## Handoff

The W42 census mouth seam is the open thread: state contract
`ActorState.{mouth_v20, mouth_class, mouth_fam}` (restage-persisted,
creation-staged, op-4-fam-fed) + `EngineState.mouth_census` (the
streams, play-keyed) + `mouth::selector_id` — the consumer draws
`selector_id(design, fam, mirror, v20, class)` through the overlay seam
for staged covered bodies and preempts the viseme band, then re-runs the
six-table chain. The walk profile's dispatch keys are the port's traced
arm ticks — any walk-in re-decode (the entry-anchor lane) must re-trace
them (the HWH_PROBE_GLIDE trace is the instrument).

## Suggested decision

**accept** — both named wave classes migrated law-for-law with the
recomp's own scope discipline (the frozen falsifiers byte-stable,
jjfood/philned improved, all six tables hold or improve); gates green;
the census mouth record surface landed honestly render-inert with the
consumer named as the next lane's thread.
