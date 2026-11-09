# Readout — PARITY-8 / MIRROR-INIT (the v110 `mirror_init` reconciliation: the 1c97 membership law decoded and landed law-for-law with probes; the bioclass 33e pose-family binding consumption landed, measured, and REFUTED on the port's chain (+1.11) — the consumption gated closed, the honest VM-CAPTURE-class verdict documented; all six tables hold byte-stable)

## Summary

The PARITY-7 open lead: bioclass's 33e pose-family bindings
((20,8),(15,−1),(16,−1),(20,0),((20,2),(15,3),(15,2),(16,1),(16,4),(13,1)…))
wait on a v110 `mirror_init` reconciliation. This round decoded the law
from the VM-verified recomp (`git show 3d326120`), landed it law-for-law
with probes, landed the v110 consumption paths it gates, measured the
whole slice on the port's golden chains, and — because the consumption
REGRESSED bioclass-vm (+1.11, 368/392 rows worse) — gated the consumption
back closed per the PARITY-7 falsifier discipline and documented the
verdict. The decode is complete; the transfer is refuted.

## The decoded law (recomp `hwh-host/src/player.rs` + `play_hhi.rs`, verbatim)

1. **THE FIELD** (`mirror_init`, player.rs:223-236): per-instance initial
   facing — `true` = the pre-mirrored idle twin (`..52`), `false` = facing
   right (`..02`). Defaults TRUE (the corpus-constant projection: bioclass
   Gary 16152 / Susan 15152 whole-timeline pixel fits; demo Matt 13152).
2. **THE MEMBERSHIP REWRITES** (the FUN_1170_1c97 law): op-8 opening
   placements set in-list → false ("starts on-stage, facing right",
   `opening_place` :3012-3034; v110 plays carry no op-8); op-18 shot
   restages rewrite the WHOLE cast by placement-list membership (listed →
   false, everyone else re-takes the mirrored initial, `shot`
   :2906-2919) — gated on `opening_staged`, so a v110 play's FIRST
   (pre-Speak) shot stages the cast without a facing rewrite and the
   mirrored initial stands. Unlisted actors leave the port's actor table
   (the restage convention); their later re-creation re-takes the
   mirrored default — value-equivalent to the recomp's out-list arm.
3. **THE EXPRESSION** (`v110_mirrored`, select_actor_art :669-674 /
   `actor_mirrored` :736-738): `speaking || (body ∈ {13,15,16} &&
   mirror_init)` — the FUN_1060_0563 own-speak window (token+0x14) plus
   the bodies 13/15/16 (Matt/Susan/Gary) instrument exception: their
   initial-facing values are stack-garbled in the decomp (1060:1c97), so
   they render the pre-mirrored twins the whole timeline while
   `mirror_init` stands. The op-12 applied latch (PARITY-7) outranks it;
   the ring law and the latch never read the field.
4. **THE CONSUMPTION SURFACE** (what mirror_init gates): the recomp
   select_actor_art tier chain's fallbacks — TALKING consults the
   talk-state binding `(design, −1)`, a silent never-spoken actor the
   listening-initial binding `(design, 0)` (its `has_spoken` tier IS the
   port's landed record-pose law — recomp `shot_pose`), with the
   DB-residue `family_binding` table as the stop-condition rows; plus the
   fired-schedule arming for v110 (`derived_state = fields[0] >= 110`,
   play_hhi.rs:2393, per-para scoped by `speech_clock_para_snapable`
   :2463 = interior boundaries ≥ 3) and the immediate mood commit
   (engine-wide in the recomp). The census profiles
   (`talkcel::profile_for`, talkcel.rs:334-349) cover jjfood/philned/demo
   by script NAME — profile-less plays (bioclass/005) are the only ones
   whose bodies reach the tiers.
5. **HOW IT INTERACTS WITH THE LANDED LAWS**: the op-12 latch overrides
   the mirror at every consumer; the ring law is orthogonal (stage-entry
   order, never the facing); the 33e commit tier keeps its
   `op12_mirrored().unwrap_or(armed())` mirror on the landed build.

## What landed (with probes)

- `port/crates/hwh-logic/src/state.rs` — `ActorState.mirror_init`
  (default true), `ActorState.has_spoken` (the speak-span completion
  stamp: the armed mouth's window end crossing, `expire_due_actions`),
  `ActorState::v110_mirrored(speaking)` (the expression, verbatim),
  `EngineState.opening_staged`; the op-18 `restage` membership rewrite
  (listed → false once `opening_staged`, then the flag set — the first
  shot skips); the op-8 `restage_opener` in-list → false + flag; both
  rebuilds preserve `has_spoken` across restages (the `Persisted` tuple).
- 4 new unit tests (`mirror_init_tests`): the first-shot/later-shot
  rewrite law, the opener form, the expression (including the
  post-listing silencing and the speak window), the `has_spoken` stamp.

## The measured refutation (the consumption, landed then gated closed)

The full v110 consumption (fired arming with the snapable predicate +
immediate mood commit + the binding tiers + the v110 commit-mirror
fallback) was built, measured on the round-93/96 chain, and measured
**bioclass-vm 392 pairs @ 9.0087 vs prior 7.8938 (+1.1152; 368/392 rows
worse, sum +437.0)**. The per-class decomposition (delta transitions):

| ticks | Δ | class |
|---|---|---|
| 0..390 | +1.66 | the (20,0)/(15,0) portrait swap (Stella 20702 / Susan 15452 from tick 0) |
| 390..977 | +1.99 | the same class + Gary's staged pose 2 interplay |
| 977..1125 | +3.33 | Gary's talk span: the (16,−1)→6 talk tier (16652, mirror ON) |
| 1125..1531 | +1.96 | Susan's span: the (15,−1)→4 tier / her fired (15,3)→3 commit (15352) |
| 1545..1785 | 0.00 | all reverted (the landed law) |
| 1785..1800 | **−0.51** | the ONLY improving class: the fired (20,2)→3 commit sliver (20352+20354) |
| 1935..end | +0.23..+0.88 | the (20,8)→3 immediate commit "held to capture end" and friends |

demo — the named falsifier — held **byte-stable (181 @ 3.3464, Δ 0.0000)
even with the consumption fully ON** (the demo commit/mirror classes are
convergent: Matt's (13,1)→2 draws the art the port's armed law already
draws; Gary's moods bind nothing; Lilly unbound). The harm is entirely
the bioclass slice.

**Why the recomp census's positive gates do not transfer**: the
DB-residue rows were gated on the RECOMP's own renderer ((15,0) "clean
gate −0.142", (20,0) "the cel match, best of all 20", (16,−1) "the
strongest of the sweep") — cel-id template fits measured on its chain
and its staging. On the port's chain the same swaps lose: the port's
landed art (20002/15002/16202-class + the armed +50 arm) beats every
swap class except a 2-row fired-commit sliver. The recomp's own census
did the same self-correction on its chain — it REVERTED (20,−1)→8 and
the (16,0)/(11,0)/(15,0) sweep rows when its render worsened; this round
runs the identical loop on the port's chain and reverts the surviving
rows' consumption here.

## The verdict

**VM-CAPTURE-CLASS (honest closure, no forced fix).** The v110
mirror-init law is decoded and landed law-for-law (field + membership
rewrites + expression + probes; render-inert without consumers — every
table byte-stable). The bioclass 33e binding consumption — the open
item's payload — is measured and refuted on the port's chain; the
consumption gates stay closed exactly as PARITY-7's v100 gate closed the
fired commits for v110. Ruled out:

1. the (design, 0)/(design, −1) family-binding fallback tiers for the
   profile-less v110 plays (bioclass/005) — the +1.66/+1.99/+3.33/+1.96
   classes;
2. the v110 fired-schedule arming (the recomp `fields[0] >= 110` +
   `speech_clock_para_snapable` predicate) feeding those commits;
3. the v110 immediate mood commit admission ((20,8)/(16,4)/(15,3)
   immediate forms — the +0.85..0.88 back-half classes);
4. the v110 mirror expression as the commit-tier fallback (mirror alone
   moves no landed row; with the bindings it rides the regression).

Not ruled out (kept open for a future lane): the fired-commit sliver
(ticks 1785-1800, −0.51, the (20,2)→3 Stella commit) is the one class
the port's chain confirms — a fired-commit-only gate scoped to that
class would need a per-binding admission law the recomp does not carry
(its census reverted rows by hand on its own chain), i.e. new measured
data, not a decode. The 33e bioclass slice stays CARRIED under the v100
gate.

## Files changed

- `port/crates/hwh-logic/src/state.rs` — `mirror_init`/`has_spoken`
  fields, `v110_mirrored`, `opening_staged`, the restage/opener
  membership rewrites + preservation, the `has_spoken` stamp, 4 tests.
- `port/crates/hwh-logic/src/dispatch.rs` — the verdict comments at the
  gated sites (the fire-sched v100 gate, the commit mirror, the base
  path) citing this readout.
- No golden tables changed: all six sessions hold byte-stable on the
  landed build, so no `*.perframe.head6.*` files are required (the
  round's verification numbers below are reproduced in-work
  `port/target/gd-p8-*`; the prior head3/head4/head5 tables stand).

## Gates

- `cargo test --workspace --release` — **1011 passed / 0 failed / 29
  ignored** (1007 + 4 new mirror_init oracles).
- `cargo clippy --workspace --all-targets --release` — **0 warnings**.
- `hwh-play demo.hhi --first-shot-check` — **PASS** (rc 0).

## The six tables (round-93/96 chain re-run, landed build)

| session | pairs | prior | PARITY-8 | Δ | verdict |
|---|---|---|---|---|---|
| demo | 181 | 3.3464 (PARITY-7) | **3.3464** | 0.0000 | byte-stable (goldendiff cache 181/181 hits) |
| 005 | 281 | 3.8626 (head3) | **3.8626** | 0.0000 | byte-stable (cache 281/281 hits) |
| jjfood | 435 | 10.7409 (head5) | **10.7409** | 0.0000 | byte-stable (cache 435/435 hits) |
| philned | 506 | 6.9157 (head5) | **6.9157** | 0.0000 | byte-stable (cache 506/506 hits) |
| bioclass-vm | 392 | 7.8938 (head4) | **7.8938** | 0.0000 | byte-stable (cache 392/392 hits; consumption gated closed) |
| theater-idle | 34 | 3.2685 (head4) | **3.2685** | 0.0000 | byte-stable (cache 34/34 hits; the chain floor) |

(The experimental build's bioclass 9.0087 and demo 3.3464 numbers above
are the measuring trail — recorded, then gated closed.)

## Issues / risks

- The 33e bioclass slice is now TRIPLY documented as carried: PARITY-7
  (the v100 gate), this round (the consumption refuted on the port's
  chain), and the census's own reverted rows. A future lane needs NEW
  measured data (a port-chain per-binding gate census), not more decode.
- `has_spoken`/`v110_mirrored`/`mirror_init` are lawful record surface
  with probes but no render consumer — the deliberate landing per this
  verdict; the next lane that re-opens the slice consumes them as-is.

## Suggested decision

**accept** — the decode complete and landed law-for-law with probes; the
consumption measured and honestly gated closed; all six tables hold
byte-stable; gates green. The PARITY-7 open lead closes with a verdict,
not a forced fix.
