# Readout — MOUTH-DRAW (the W42 census mouth record's draw consumer wired law-for-law from the recomp at 3d326120 — the round-99 REMEASURE-WAVES readout's named seam: the per-tick event drain landing the streams' V20/Class events into the staged v20/class state, and the selector patch drawing at the overlay seam for staged covered bodies, preempting the viseme band — jjfood's holds band down 12.38 → 11.88 toward the pin's ~8.5, philned net improved, the demo falsifier byte-stable, all six session tables measured)

## Summary

Wired the consumer the round-99 readout landed the contract for
(`ActorState.{mouth_v20, mouth_class, mouth_fam}` restage-persisted +
`EngineState.mouth_census` play-keyed + `mouth::selector_id` — all live
and render-inert since round 99). Two pieces, both cited to the recomp:

1. **THE EVENT DRAIN** (`state.rs::tick_mouth_census`, called next to
   `tick_walk_bank` at the three pump crossings — the in-loop surface
   arm, the apply stamp, the post-loop surface; recomp
   `MouthProfile::advance` :150-167, driven by `apply_mouth_updates`
   play_hhi.rs:3068-3087 "after the step INTO the tick and before the
   render that shows it — the frame at tick carries the state"): per
   covered actor the event prefix ≤ now folds in stream order — a V20
   event writes the per-utterance openness and resets the cached class
   to 0 (the lawfit §3 rest law); a Class event is the change-cache
   write (`cb2+0x99`, 1050:07ab — a draw happens only on a class CHANGE;
   the cache is NEVER reset by a close, the census's 99.1% silent-hold
   law). Port adaptation (evidence-cited): the recomp pumps
   tick-by-tick and consumes exact-tick events; the port's snapshot
   surface jumps between crossings, so the drain consumes the whole
   ≤-now prefix — the fold is prefix-idempotent (piecewise-constant
   hold), so every rendered tick reads exactly the state the recomp's
   pump would hold there.
2. **THE DRAW SEAM** (`dispatch.rs::push_overlays` census branch +
   `cel_resolution.rs::census_mouth_cel`; recomp player.rs :2257-2322,
   the `law.draws_for(body, mouth_class.is_some())` branch): for a
   STAGED covered body the selector patch
   `selector_id(design, fam, mirror, v20, class)` REPLACES the viseme
   band (the census law owns the mouth lane — the round-99 mouth.rs
   scoping); the face piece + EXPR eye overlays stay the port's landed
   seam. Laws consumed per draw: staged = `mouth_class.is_some()`
   (nothing draws before the stream's first event — the observed first
   census row); fam = the op-4 k+1 record re-read per draw → default 1
   (recomp :2278-2284 — the W50 delivery-fam override leg rides the
   talkcel lane the port does not carry, so the op-4 record is the live
   leg); mirror = the SAME facing probe the body twin drew with (the
   overlay key's arm/mirror — one probe feeds twin + K=50 decade, the
   census locked twin + decade 355/355; recomp :1907-1910); position =
   the overlay seam's own anchor law — `window_offset_of` = anchor − PIN
   ⇒ the patch's net bitmap TL = record origin + own anchor, the G3 law
   (body_TL − body_anchor + mouth_anchor, ±0 on the w40-twin 262/262
   strict rows; recomp `draw_tl` :276-282 — blit_masked cancels the
   piece anchor once, the port convention folds it into the offset);
   RF-absent id → no patch, never a substitute (the recomp
   `mouth_sprite_id` law :753-782, resolved silently — a census patch
   miss must not pollute `action_misses`).

Documented seam differences (each carries the recomp cite and why the
port surface differs — no silent divergence):

- The recomp's body-4 idle-overlay yield (`!idle_overlay`, the W55
  Phil double-snout guard :2297) and the W47 body-5 fox-eye draw
  (:2326-2360) ride carried lanes the port does not carry (the body-4
  overlay law is absent in the port; the fox-eye keys the W43 facing
  record) — structurally inert here, named for the lane that carries
  those census classes.
- The port's walk-cel/action draw precedence (round 99/000 laws:
  overlays never draw during a held bank id or an op-1 action) stands —
  the recomp draws the census patch over held bank art. Inside the
  measured pinned spans (below) the suppression held and the spans
  still improved; the port seam shape is the measured contract.

## Evidence

The round-93/96/99 chain re-run on the wired build (six fresh renders
`port/target/gd-md-*`; `goldendiff --crop-golden 316,84,957,539 --pairing
asof --cache port/target/gd-cache-corpus`). The FALSIFIER first: the
demo render at HEAD is byte-identical to the round-99 build
(`diff -rq gd-rw-demo gd-md-demo` → 0 differing files; 005 and
bioclass-vm likewise 0/0 — the census seam is provably inert off the
census plays). Tables `golden/baselines/*.perframe.head7.{txt,json}`
(git add -f'd; head7 written for the changed plays only):

| session | pairs | REMEASURE-WAVES (head6) | **MOUTH-DRAW** | Δ | verdict |
|---|---|---|---|---|---|
| demo | 181 | 3.3450 | 3.3450 | 0.0000 | BYTE-STABLE (0 differing frames) |
| 005 | 281 | 3.8628 | 3.8628 | 0.0000 | BYTE-STABLE (0 differing frames) |
| jjfood | 435 | 10.5488 | **10.2438** | **−0.3050** | IMPROVED |
| philned | 506 | 6.8312 | **6.7902** | −0.0410 | IMPROVED (net) |
| bioclass-vm | 392 | 7.8934 | 7.8934 | 0.0000 | BYTE-STABLE (0 differing frames) |
| theater-idle | 34 | 3.2684 (head4) | **3.2668** | −0.0016 | IMPROVED (re-rendered at HEAD — see note) |

jjfood detail (the ticket's target): the holds band 3876..5556
12.3777 → **11.8804 (−0.50)** — the census mouth draw is the named
consumer and it moved the band toward the pin's ~8.5 (residual now
11.88; the remaining share is the carried census-art classes: the
talkcel/park-art lanes, the Mac board). Band spans: 3876..4041
13.2247 → 12.9544; 4071..4566 12.9904 → 12.5883; 4596..4671 (the
pinned span) 10.4350 → 10.0464; 4971..5556 12.7002 → 12.0521. Rows:
396 changed — **379 better / 17 worse / 39 hold**; the 17 worse cluster
at Billie's 1911..1986 mouth band at ~+0.1 each (her stream's
1911 (v20 2, class 1) → 1926 class 0 → 1941 class 3 → 1986 class 0 run
draws patch art a hair off the viseme band's there; net band −0.20
across 2700..3500).

philned detail: net −0.0410 but mixed — 280 better / 222 worse / 4
hold. The fox band 5840..6515 improved 8.3487 → 8.1920 (−0.16); the
tail 6515..7565 worsened 7.9470 → 8.0385 (+0.09). The mixed class is
the documented carried-class residual: the port's mouth draws ride the
op-4 fam record + the port mirror probe, while the recomp's tail fam
classes ride the W50 delivery-fam override + the W43 facing records —
those census classes are the talkcel lane's to carry (same share the
round-99 residual already priced).

theater-idle note: the head4/6 number (3.2684) rode the ROUND-89
render (`gd-render-theater-idle`, stale vs HEAD — 383 frames differ
from tick 315 on, the pre-round-99 demo-path builds). The head7 table
is the honest HEAD re-render: 3.2668, the movement the same class as
demo's own round-99 flip-window improvement (−0.0014). The census seam
is inert there (demo.hhi — no census streams).

Gates:

- `cargo test --workspace --release` — **1028 passed / 0 failed / 29
  ignored** (unchanged; the drain/seam added no tests — the law is the
  six-table measurement above).
- `cargo clippy --workspace --all-targets --release` — **0 warnings**.
- `hwh-play demo.hhi --first-shot-check` — **PASS** (P1 DISPATCH
  SELF-CHECK PASS, rc 0).

## Files changed

- `port/crates/hwh-logic/src/state.rs` — `EngineState::tick_mouth_census`
  (the ≤now prefix fold: V20 write + class-0 reset; the change-cache
  hold), called at the three pump crossings.
- `port/crates/hwh-logic/src/cel_resolution.rs` —
  `CelResolver::census_mouth_cel` (the silent absolute-id resolve —
  the RF-absent no-patch law without `action_misses` pollution).
- `port/crates/hwh-logic/src/dispatch.rs` — the census branch in
  `push_overlays` (the selector patch preempting the viseme band for
  staged covered bodies; fam/mirror/class/position per the laws above).
- `golden/baselines/{jjfood,philned,theater-idle}.perframe.head7.{txt,json}`
  — NEW (git add -f'd; the dir is gitignored). demo/005/bioclass-vm:
  no head7 — byte-stable, the head6 tables stand.

## Issues / risks

- jjfood's holds band residual after this round: 11.88 vs the pin's
  ~8.5. The consumer moved its named share (−0.50); the remainder is
  the carried census-art classes the round-99 readout already priced
  (the talkcel/park-art census lanes — the recomp's W43 facing records,
  W50 delivery-fam override, W47 fox-eye, W52 entry anchors, the Mac
  board round-96 verdict). No further decodable mouth-law piece remains
  at 3d326120 for the port's carried surface.
- philned's mixed tail (222 worse rows at ≤+0.25 each, net still
  improved) is the same carried-class share, concentrated where the
  recomp's fam lanes (W50/W43) carry data the port does not. The next
  census lane (talkcel) prices exactly this.
- The 17 worse jjfood rows (Billie 1911..1986, ~+0.1) are the patch's
  art vs the viseme band's at the same ticks — within the class the
  census itself measured (the bar-row locks are the stream's own
  evidence); net band −0.20.

## Handoff

The W42 mouth law is fully consumed: record surface (round 99) +
consumer (this round) measured law-for-law, the falsifiers
byte-stable. The open census threads are the carried classes the
residual names: the talkcel lane (facing records + fam arms — also the
philned tail's lever), the park-art/W52 entry-anchor walks, the W47
fox-eye/W48 demo face things (the demo-pres lane). The walk profile's
dispatch keys remain the port's traced arm ticks (the HWH_PROBE_GLIDE
instrument) for any walk-in re-decode.

## Suggested decision

**accept** — the named consumer wired law-for-law with the port's
seam adaptations evidence-cited; jjfood down −0.3050 (the holds band
−0.50, toward the pin), philned net down, the demo falsifier
byte-stable at the frame level, every table held or improved; gates
green.
