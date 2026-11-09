# Readout — TALKCEL-2 (the philned body-4 tail fam-pin: the delivery stream
extended with the tail rows — the golden's fam-4 phone art pinned
[6345,6480), the A/B moving the pin rows 6350–6425 −2.04 with 0 worsers;
the 6935..7145 tail class GATED-CLOSED engine-free — past 6480 the golden's
tail draw is a commit composite that no plain-art delivery pin can restate,
((4,1) +0.97, (5,1) worse still); philned 5.5606 → **5.5364**, all six
tables hold or improve, the four falsifiers + jjfood byte-stable)

## Summary

Landed the TALKCEL-2 tail fam-pin: `PHILNED_DELIVERY`'s body-4 stream
extended from the W53 lead ([5030,5145)) with the tail rows — the
census-cited fam-4 phone pin `(6345,4,1)` held to a NEW terminal at the
golden's own art change (~6480). Two full A/B iterations ran at the lane
HEAD (renders gd-t2/gd-t3/gd-t4) before the landing shape was chosen; the
final table is 6 better / 0 worse / 500 hold.

The sourcing correction the CEO must know: **the w52-span/w46 census
sources named by the ticket no longer exist in the repo** — `recomp/` was
removed from the tree at c06d3131 and `recomp/target/*` census dirs were
never committed (`git show 3d326120:recomp/target/w52-span/FINDINGS.md`
→ path not found; `git ls-tree -r 3d326120` carries only
`talkcel/delivery_data.rs`, whose PHILNED stream stops at the 5145
terminal). The tail rows were therefore re-derived from ground truth
directly: the golden capture (`golden/macos9/sessions/user-corpus-captures/
philned/`, tick-named 2fps JPGs), the body-4 art family
(`extracted/ACTORS1/images/4*.png`), and the census rows already carried in
the port (`PHILNED_FACING` b4 (6345,false) + its cite "census f433 t6350
44U:4401@0.580"; the round-104 readout's 7010 pixel-verification). Each
landed row cites its evidence below.

## Evidence

1. **The golden tail timeline (change-point census, this round)** —
   luma-MAE between consecutive golden frames in actor boxes:
   - fox box (content 232..330 × 60..255): static 6660..7580 to <0.3 MAE;
   - **croc box (body 4, content 350..470 × 55..260): the art change at
     6480 (34.28) / 6495 (29.40)**, wobble to ~6810, then STATIC
     6810..7580 (nothing >0.3). The tail is one held golden pose.
2. **The pin span is (4,1) in both engines** — census f433 t6350
   44U:4401@0.580 (the PHILNED_FACING cite); the port's own `mouth_fam`=4
   there (the round-104 readout's "the pin's span 6345..6435 rides
   mouth_fam=4 in BOTH engines" — verified tick-exact: the A/B shows the
   pin rows byte-improve onto (4,1), i.e. the port's record arm drew the
   wrong FRAME pin there, fam 4 both sides).
3. **A/B iteration 1 — tail-wide (4,1) pin [6345,7595)** (gd-t2,
   5.6080 vs head8 5.5606): pin rows 6350–6425 **−2.04**; 6450–6475
   byte-today; BUT 6500..6920 and 7415..7580 regress a flat **+0.97**
   (the port's frozen commit-tier draw was closer to golden than the
   plain 4401 delivery art), with thin −0.03 strip-only wins interleaved
   in 6935..7145 and −0.44/−1.30 wins in the 7190..7400 fade.
4. **A/B iteration 2 — fam-5 notes pin from 6480** (gd-t3, 5.6724): worse
   everywhere — (5,1) refuted as the tail pose.
5. **The verdict: the tail draw is a COMMIT COMPOSITE.** With the golden
   croc box static 6810..7580, a plain-art pin can only be right or
   uniformly wrong; the measured pattern (flat +0.97 regression against a
   static golden, both fams, worse for (5,1), while the frozen commit-tier
   draw sits closer) is the signature of golden drawing base art + face/
   mouth overlay pieces — the port's commit tier — which the delivery
   tier's plain `(family, frame)` draw structurally cannot restate. This
   is the same unshieldable-composite finding as the jjfood body-8
   terminal cite ("one (fam,frame) payload cannot restate BOTH consumers"
   — w50-bandb SPEC §2). Single-art template matching corroborates
   independently: at golden 7010 every one of the 122 big body-4 arts
   (both mirrors, tone-calibrated) floors at MAE ≈ 38, while the same
   sweep on the port's own render hits its known composite draw.
6. **The landing** (gd-t4): rows `(6345,4,1)` + TERMINAL `(6480,4,1)` —
   coverage [5030,6480), the 5145 row becomes a byte-today restater of the
   fam arm's (3,2). The 4 falsifiers re-rendered at HEAD and `diff -rq`
   vs the round-104 renders: **demo 0 / 005 0 / bioclass-vm 0 /
   theater-idle 0 differing files**; jjfood re-rendered likewise **0**.

| session | pairs | head8 | **TALKCEL-2** | Δ | verdict |
|---|---|---|---|---|---|
| demo | 181 | 3.3450 | 3.3450 | 0.0000 | BYTE-STABLE (0 differing files) |
| 005 | 281 | 3.8628 | 3.8628 | 0.0000 | BYTE-STABLE (0 differing files) |
| bioclass-vm | 392 | 7.8934 | 7.8934 | 0.0000 | BYTE-STABLE (0 differing files) |
| theater-idle | 34 | 3.2668 | 3.2668 | 0.0000 | BYTE-STABLE (0 differing files) |
| jjfood | 435 | 8.9031 | 8.9031 | 0.0000 | BYTE-STABLE (0 differing files; profile data untouched) |
| philned | 506 | 5.5606 | **5.5364** | **−0.0242** | IMPROVED (6 better / 0 worse / 500 hold; the pin rows land 5.21→3.17) |

Gates:

- `cargo test --workspace --release` — **1032 passed / 0 failed / 29
  ignored** (the talkcel oracle updated: the lead restater at 5145, the
  pin arming at 6345, the 6475 hold, the 6480 terminal release).
- `cargo clippy --workspace --all-targets --release` — **0 warnings**.
- `hwh-play demo.hhi --first-shot-check` — **PASS** (P1 DISPATCH
  SELF-CHECK PASS, rc 0).

## Files changed

- `port/crates/hwh-logic/src/talkcel.rs` — the body-4 stream's tail rows
  + terminal (with per-row cites incl. the refuted (4,1)/(5,1) tail-wide
  variants) + the oracle updates.
- `golden/baselines/philned.perframe.head9.{txt,json}` — NEW (git add
  -f'd; the dir is gitignored). All other tables stand (byte-stable).

## Issues / risks

- **The 6935..7145 class is gated-closed, not moved** (acceptance allows
  either): the ~1.9 residual is the commit-composite class — closing it
  engine-free is refuted by measurement (gd-t2/gd-t3), and a
  composite-expressing delivery law is an engine move (another lane's,
  like the jjfood body-8 pocket cite). Additionally the w52-span/w46
  census artifacts are gone from the repo — any later run at the
  composite class needs the census re-decoded from the VM captures first.
- The round-104 readout's "pixel-verified at 7010: golden = 4401" is
  **corrected** by this round's A/B: golden 7010 is not plain 4401 (the
  (4,1) pin regresses +0.97 there); it is the fam-4-era composite whose
  base the commit tier already approximates. The census's own
  "44U:4401@0.580" at 6350 stands (ncc 0.58, pre-composite span).
- Renders/instruments: gd-t2/gd-t3 (refuted variants), gd-t4-f* (the
  falsifier re-renders) are throwaway in `port/target/` — not committed.

## Handoff

The talkcel lane is fully priced engine-free: every delivery/facing/arm
class with census-expressible golden data is landed; the two residual
classes (the philned tail composite draw, the jjfood body-8 pocket ticks)
share the same shape — a composite-expressing or gap-expressing delivery
law (engine moves), both blocked on census data that must be re-decoded
from `golden/macos9/sessions/user-corpus-captures/` first. The W48
demo-pres lane and the W53 exit rides remain the other named open lanes
(demo/jjfood-sided, not this ticket).

## Suggested decision

**accept** — the tail fam-pin landed data-cited with 0 worsers (philned
5.5606 → 5.5364; the pin span 5.21 → 3.17, at the census rows), the
6935..7145 class honestly gated-closed with the composite verdict and its
engine-free refutation on record, all six tables hold/improve, the four
falsifiers + jjfood byte-stable, gates green.
