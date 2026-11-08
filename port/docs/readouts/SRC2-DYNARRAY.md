# Readout — round 67 (AuxBandsA): the DynArray family + the event band

## Summary

Ported all 14 src2 modules of gids 0x1118 (KZ0000, LB0279, LC04C2,
LD0536), 0x1140 (GSP4DEE, LX0000, LY0591, LZ0AB5, MA104B) and 0x1148
(MB02F8, MC0F0F, MD133E, NZ1796, ZZ0048) — 1349 render lines — fn-for-fn
into ONE new band-home module `port/crates/hwh-logic/src/dynarray.rs`
(~1300 ln). Module name = the C's own census vocabulary: LX0000's header
names the family "DynArray family instantiation A–D", KZ0000 fn6's twin
cite is "DynArrayAddB", and one 0x10 header shape
`{tag WORD +0, vt WORD +2, count LONG +4, items far* +8, cap LONG +0xc}`
runs the whole group — the list core's FreeAll/ListAssign field law IS
the instantiation heads' ArrNew field law, and the 0x1148 event band is
its find/fetch consumer. The two auxiliary pieces ride the same accessor
shape: LD0536 is a 0x12 `{tag, vt, res, handle, args, state}` record,
GSP4DEE six set-and-return-old DGROUP word shims.

## Evidence

- Every header read before porting; every rendered body carried with its
  byte-cite offsets (P1 roll 6 evidence; GSP4DEE per the phase-3 draft
  capstone decode of /tmp/hh16_1140.bin).
- Seam: ONE trait `DynSys` (36 doc-cited methods — seg1 heap, seg5/24
  list ops, seg22 rsrc ops, the [0x4f0c] 0xac/0xb0/0xb4 APIVTBL slots,
  the foreign far-field read/write seams, the event band's
  seg2/29/44/51/55 faces, the seg34 menu family), per the ticket's
  imports→one-Sys law. Additive `actor::Obj::List10`/`Rsrc12` variants +
  typed `Heap` accessors; grids `ListObj` (0x10) / `RsrcObj` (0x12;
  +0xa = the handle-high word the reload's apiSetB0 arg rides) /
  `Dg1140` (the six consecutive 0x4dee..0x4df8 slots); the shared
  `textlist::Tally` (ss:[0x10] gInstCount).
- Carried laws (each gated): the dtor −1-FIRST + the flag&1 free
  OUTSIDE the null gate; the assign's same-cell skip / LONG cap gate /
  `FarRealloc((WORD)(cap-word)*4)` / `(WORD)(i*2)` WORD-pair copy;
  ObjNew's BOTH-PATHS init + quiet exhaustion; the vt-then-tag stamp
  order everywhere (0x02b6/0x02bc, 0x057d/0x057f); the rsrc reload's
  apiSetB0(key = [+0xc] dword, arg = [+0xa] the handle-high word — the
  byte law verbatim); SetRes's qry→clr→set rebind crossing the OLD
  query result; GSP4DEE's set-and-return-OLD shape (the census's
  "getter/setter" label corrected) with 0x4df6's never-zero clamp
  riding the PRE-clamp old; the ZZ0048 trio's arg-order variance
  (node-targeted query/init/release, unread `src`, the DEAD tally,
  the double release); the register triple's literal siblings; the
  scanner's ONE EhInit55 + four phases; NZ1796's twelve setter siblings
  BY REFERENCE (`SETTER_SPANS_1148`, the RP0667 law) + the two
  walk-artifact TRUE-end fixes (0x1b16→0x1db5 671 B, 0x2a4a→0x2a89).
- Reconciled owners (no duplication): world.rs's `RsrcCtor36`-family
  `WorldSys` methods are the round-66 extern model of the SAME seg36
  fns under the world band's caller convention — the bodies now live
  here, no seam rewiring; core.rs's `menu_entry_init1` family stays the
  GA0048 trio's own view, ZZ0048 ported separately (the ZW0048-sibling
  variance).
- Gates at landing: `tests/dynarray.rs` **44/0**;
  `cargo test --workspace --release` **894 passed / 0 failed /
  29 ignored**; `cargo clippy --workspace --all-targets --release`
  **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS**.

## Files changed

- `port/crates/hwh-logic/src/dynarray.rs` (NEW)
- `port/crates/hwh-logic/tests/dynarray.rs` (NEW, 44 gates)
- `port/crates/hwh-logic/src/lib.rs` (`pub mod dynarray;`, alphabetical)
- `port/crates/hwh-logic/src/actor.rs` (two additive Obj variants +
  four typed accessors)
- `port/docs/SRC2-PORT.md` (round-67 coverage table between rounds 66
  and 70; the three inventory "?" rows closed)
- `port/PROGRESS.md` (round-67 entry, appended)
- `port/docs/readouts/SRC2-DYNARRAY.md` (this file)

## Issues / risks

- The src2 renders themselves stub several bodies (MB02F8's `Phase`,
  MA104B's `FreeAllD`, MD133E's set rows, NZ1796's find/setter/extents/
  move stores): the port carries the renders verbatim with the byte-law
  docs — no bodies were invented (the round-66 gap-row law).
- NZ1796 fns 16-18/21/34-39/41-44 are header-cited only (fndump_42 row
  cites; classified CODE end-to-end) — represented, not fabricated.
- actor.rs edit is additive-only: `Obj::List10`/`Obj::Rsrc12` +
  `Heap::{list10,list10_mut,rsrc12,rsrc12_mut}` (coordinated with
  AuxBandsB, who adds their own variants on top).

## Suggested decision

accept — all 14 modules ported, gates green at the pinned totals.
