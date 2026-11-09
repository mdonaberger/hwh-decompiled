# Readout — TALKCEL (the talkcel lane migrated law-for-law from the VM-verified recomp at 3d326120: the W43 census facing records driving the SPEAKING twin probe, the SPEC B fam arms as the record-fam tier, the W50 band-B delivery fam-band + the W55 JJ fam-pin + the W53 philned lead as the delivery tier, and the W47 fox-eye overlay — jjfood 10.2438 → 8.9031, philned 6.7902 → 5.5606 with the fox band 8.19 → 4.01 and the mixed tail resolved, all four falsifiers byte-stable, all six tables hold or improve)

## Summary

Wired the talkcel lane — MOUTH-DRAW's and REMEASURE-WAVES' named residual
("the talkcel lane (facing records + fam arms — also the philned tail's
lever)" + "the W47 body-5 fox-eye") — as a new play-keyed profile consumed
at three seams, all cited to the recomp:

1. **THE MODULE** (`talkcel.rs` NEW; recomp `hwh-host/src/talkcel.rs` +
   `talkcel/facing_data.rs` + `talkcel/delivery_data.rs` verbatim): the
   G1-gated census facing records (jjfood bodies 3/6/7/8/10 — 22/49/246/
   117/230 bar rows; philned bodies 1/4/5 — 202/52/116 rows incl. the
   SPEC-B finale rows (b1 6165 / b4 6345), the W53 span rows (b4 4890 /
   b1 5160+5315) and the w45-foxmouth fox rows (M @5840, U @6515)); the
   delivery fam-band streams (jjfood body 3 [4341,4590) + the W55 JJ
   fam-pin body 8 [966,4590) with every event comment carried; philned
   body 4 [5030,5145) — the W53 CONDITION-B lead); the fam arms (jjfood
   (0,MAX) talking-gated per body; philned b1 (0,5535), b4 (5145,5145),
   b5 (5835,5835)). `profile_for` keys jjfood/philned only — the
   recomp's demo profile fields (`cel_states`/`actn_gate`, the W48
   demo-pres lane) and the W53 exit rides are NOT this lane; demo stays
   profile-less and byte-frozen.
2. **THE DRAW TIERS** (`dispatch.rs::recompose`; recomp
   `select_actor_art` :524-703): walk-cel > action > **delivery**
   (`delivery_fam_at` fed directly as a (family, frame) band — NOT
   talking-gated: "the golden flips pre-speech — that is the whole
   defect"; uncovered ticks and RF-absent ids fall through byte-frozen) >
   **record-fam** (the arm law verbatim: the SPEAKING leg at
   `talking_from`, the SILENT leg at `silent_from`, consuming
   `ActorState::mouth_fam` only for record-covered bodies — the recomp
   `a.facing_record.and_then(|_| a.mouth_fam)`; the frame = the fired
   commit's frame pin (the recomp `op_frame.unwrap_or(2)` — the port's
   op_frame pairs into `talk_commit`) else the frozen 2) > the landed
   commit/base tiers (untouched). **THE TWIN PROBE** (`twin()`, the
   recomp `actor_mirrored` :733-747 shape): while a covered body SPEAKS
   the record selects the drawn FILE at every tier it draws through
   (commit mirror, base-law arm, RF-absent fallback); silent draws keep
   the port's landed laws (the PARITY-8 refutation of the v110
   expression stands). SPEAK-SPAN = the armed MouthArm window verbatim
   (the recomp `set_speak_state`/`speak_stop` span = the bound para's
   first-page start → last-page end; `speak_pages` :2572-2582, stop at
   play_hhi.rs:1032). One probe also feeds the census mouth patch via
   the OverlayKey (the 355/355 body+decade joint lock).
3. **THE W47 FOX-EYE** (`push_overlays` census branch; recomp
   :2326-2360): under the mouth law's own staging, body 5 draws
   `body*1000 + fam*100 + (mirror?60:10) + 0` — exactly 5160 M / 5110
   U, the STATIC class 0, at the same G3 anchor law as the selector
   patch, pushed after it; the M/U twin rides the body-5 facing record
   via the same probe; fam = the same delivery-override fam (the fox's
   op-4 never fires → 1). The recomp's W55 body-4 idle-overlay yield
   stays structurally inert (the port carries no body-4 overlay law).
4. **THE MOUTH-PATCH FAM OVERRIDE** (recomp band-B consumer 2
   :2272-2282): the census mouth patch's fam = `delivery_fam_at(body,
   tick)` over the op-4 record — read-side/stateless, so the 4488
   `face 3 2` op write is never fought; coverage ends at each terminal
   row so the tails keep their op-record feeds byte-today.

Port adaptations (documented, evidence-cited):

- **The facing record is read-side** (`TalkCelProfile::facing_record_at`
  — the last event ≤ tick, pre-event state false): the recomp stages
  per-actor at play open (`stage_all`) and advances exact-tick events
  (`advance`, play_hhi.rs:3078); the record is piecewise-constant
  between events, so the per-draw read is the prefix fold of that pump
  (the MOUTH-DRAIN idempotence argument) — every rendered tick reads
  the state the recomp's pump would hold there, and restage persistence
  is structural (the series keys on (play, body, tick)).
- **The profile selection** rides `select_play`'s ACTIVE_PROFILE
  (`walk::active_talkcel()`; recomp play_hhi.rs:491-497); `EngineState.
  talk_cel` set once at walk start next to `mouth_census`.
- **The fam arms consume the port's live op-clock state** (`mouth_fam`
  from the port's op-4 fires, the mirror's landed fallbacks from the
  port's op-12 latch) exactly as the recomp consumes its own — the
  recomp's clocks ARE golden, the port's are its own traced timings
  (the REMEASURE-WAVES dispatch-key adaptation class). See Issues.

## Evidence

The round-93/103 chain (renders `port/target/gd-tl-*`; `goldendiff
--crop-golden 316,84,957,539 --pairing asof --cache port/target/
gd-cache-corpus` [theater-idle: gd-cache-vm]; tables
`golden/baselines/{jjfood,philned,theater-idle}.perframe.head8.{txt,json}`
git add -f'd):

| session | pairs | MOUTH-DRAW (head7/6) | **TALKCEL** | Δ | verdict |
|---|---|---|---|---|---|
| demo | 181 | 3.3450 | 3.3450 | 0.0000 | **BYTE-STABLE** (gd-tl-demo vs gd-md-demo: 0/4831 differing files) |
| 005 | 281 | 3.8628 | 3.8628 | 0.0000 | **BYTE-STABLE** (0/4192) |
| bioclass-vm | 392 | 7.8934 | 7.8934 | 0.0000 | **BYTE-STABLE** (0/5851) |
| theater-idle | 34 | 3.2668 | 3.2668 | 0.0000 | **BYTE-STABLE** (0/710 overlapping frames; head8 row-identical to head7) |
| jjfood | 435 | 10.2438 | **8.9031** | **−1.3407** | **IMPROVED** (273 better / 8 worse / 154 hold) |
| philned | 506 | 6.7902 | **5.5606** | **−1.2296** | **IMPROVED** (301 better / 35 worse / 170 hold) |

jjfood detail (the ticket's target — "11.88 toward ~8.5"): the holds
bands 3876..4041 12.9544 → **10.5918**, 4071..4566 12.5883 → **10.7997**,
4971..5556 12.0521 → **10.5528**; the 4596..4671 pinned walk span
row-identical 10.0464 (the body-3 delivery terminal at 4590 ends
coverage per the w50-bandb byte-safety proof — the walk tail runs the
frozen path by design); the W55 fam-pin window (body 8, [966,4590))
moved JJ's mouth strip + body art onto the golden fam timeline. The 8
worsers ≤+0.56 (1101/1116/1131 in the W55 lead span, 4941/4957 at
+0.36, 2196/5436/5451 ≤+0.1).

philned detail: **the fox band 5840..6515 8.1920 → 4.0106 (−4.18)** —
the fox-eye + the record twin (M @5840, U @6515) landed on their census
locks (the ticket's "−0.16 expected to move further" moved 26×);
**the mixed tail RESOLVED: 6515..7565 8.0385 → 7.1886 (−0.85)** — the
ticket's "+0.09 should resolve" did, decisively; Phil's spans
5030..5145 (the W53 lead) 5.5251 → 3.5128, 5595..5730 (his line-30
speech) 8.2155 → **3.5641**, 4895..5145 4.4827 → 3.5357. Philned now
0.69 over its pin's 4.8723 (jjfood 1.03 over the pin's 7.8665).

The falsifiers first: demo/005/bioclass-vm/theater-idle renders at the
lane HEAD are byte-identical to the round-103 renders (`diff -rq`/
frame-wise `cmp`: 0 differing files everywhere) — the lane keys per
play and only jjfood/philned carry profiles.

Gates:

- `cargo test --workspace --release` — **1032 passed / 0 failed / 29
  ignored** (1028 + 4 new talkcel oracles: the recomp
  `profiles_are_play_keyed_like_the_mouth_law` test verbatim (fam arms
  + the W53 delivery probes), the delivery band coverage/release law,
  the facing record piecewise law (incl. the open-on-True stream),
  the fam-arm gating law).
- `cargo clippy --workspace --all-targets --release` — **0 warnings**.
- `hwh-play demo.hhi --first-shot-check` — **PASS** (P1 DISPATCH
  SELF-CHECK PASS, rc 0).

## Files changed

- `port/crates/hwh-logic/src/talkcel.rs` — NEW: the profile module
  (the verbatim data + the tier/accessor laws + 4 tests).
- `port/crates/hwh-logic/src/lib.rs` — the module export.
- `port/crates/hwh-logic/src/walk.rs` — `active_talkcel()` (the
  ACTIVE_PROFILE accessor).
- `port/crates/hwh-logic/src/state.rs` — `EngineState.talk_cel`.
- `port/crates/hwh-logic/src/dispatch.rs` — the talkcel tiers + the
  twin probe in `recompose`; the delivery fam override + the fox-eye
  in `push_overlays`; the walk-start wiring.
- `golden/baselines/{jjfood,philned,theater-idle}.perframe.head8.
  {txt,json}` — NEW (git add -f'd; the dir is gitignored). demo/005/
  bioclass-vm: byte-stable, the head6 tables stand.

## Issues / risks

- **philned's 35 worsers (≤+1.92, net still −1.23) are the port
  op-clock class, documented with their spans**:
  - 3845..3950 (12 rows, ~+1.85): Phil's line-19 speech draws the
    record's mid-play M (from 1055) against golden's U. This is the
    RECOMP'S OWN documented defect class — the W53 span census found
    "golden 4302 silent AND speaking rows alike through 3575–5835"
    while the recomp's record flip only lands at 4890 (CONDITION A);
    the recomp's pin eats the same rows at 4.6–5.3 (vs its 4.06 tail),
    partially compensated by its body-4 idle overlay (4130), which the
    port does not carry (the W55 inert law). Pixel-verified: golden
    Phil = base cel 4302 (LEFT), the port post-lane = 4352 (RIGHT) at
    3845.
  - 6935..7145 (10 rows, ~+1.87) + 4865..4880 (+1.5): the post-LUT
    tail (the caption windows end at 6675) where the port's live
    op-clock state diverges from the recomp's golden clocks — Phil's
    `mouth_fam` flips 3→1 at 6495 (the port's line-35 fire) vs the
    recomp's fam-4 phone span (census 44U @6350, golden 4401), the
    op-12 latch promotion ticks differ, and no speak window arms there.
    The fam arms consume the port's live `mouth_fam`/latch exactly as
    the recomp consumes its own; pixel-verified at 7010: the port drew
    4402 (fam 4 frame 2 mirrored — from mouth_fam=4? no: fam 1 frame 2
    mirror-true family art), golden = 4401. The recomp's own fix for
    its clock divergence was the delivery tables — TIME-KEYED GOLDEN
    DATA decoupling the draw from the op clocks ("exactly the way
    band-B did"). **A philned body-4 tail fam-pin table is the named
    next-lane data** if the CEO wants the last ~1.9: the same
    delivery-stream shape, sourced from the w52-span/w46 censuses,
    keyed (body 4, ticks [6345,7565)) — zero engine moves.
- jjfood's residual after this round: 8.90 vs the pin's 7.87 — the
  remaining share is the carried Mac-board band (round 96 verdict) and
  the census-art microclasses the prior readouts priced. The holds
  bands now sit ~10.5-10.8 over the pin's ~8.2-8.5 spans.
- The theater-idle chain correction (documented in the head8 json):
  the idle chain renders demo.hhi with NO `--lut` (the theater capture
  has no durations LUT) — the head7 record's render_flags omitted it;
  gd-tl-idle2 byte-matches gd-md-idle on all 710 overlapping frames
  with `--video-end 709` and no LUT, and the head8 table is
  row-identical to head7 (3.2668).
- The recomp's demo-pres lane (`cel_states` + `actn_gate`) and the W53
  exit rides remain the port's open recomp-carried classes (both
  demo/jjfood-sided; neither is named by this ticket).

## Handoff

The talkcel lane is fully consumed: record surface (facing + delivery +
fam arms) + the three draw seams, measured law-for-law with four
byte-stable falsifiers. The open threads the residual names: (1) the
philned body-4 tail fam-pin table (the delivery-stream pattern, the
w52-span census data — prices the 6935..7145 class), (2) the W48
demo-pres lane (cel_states + actn_gate — the demo residuals), (3) the
W53 exit rides (demo + jjfood), (4) the W55 body-4 idle overlay law
(the port's missing 4130 draw — prices part of the 3845..3950 class).
The talkcel profiles' data (facing records, fam arms) are the recomp's
verbatim — any later census re-decode updates them in place.

## Suggested decision

**accept** — the lane migrated law-for-law with the falsifiers
byte-stable; jjfood −1.34 (the holds bands to ~10.6-10.8, the pin's
~8.5 nearly priced), philned −1.23 (the fox band −4.18 onto its census
locks, the mixed tail resolved), all six tables hold or improve; gates
green. The philned worsers are the documented port op-clock class with
a named, engine-free next-lane fix (the tail fam-pin table).
