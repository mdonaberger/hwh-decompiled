# Readout — SRC2-GATES-2 (round 62, gates lane)

## Summary

Adopted the crashed lane's partial `port/crates/hwh-logic/tests/roster_models.rs`
(1326 ln, 22 gate fns, 2 compile errors, 13 stale expectations) and landed it
green at **22 passed / 0 failed** — no new generator, the recorder idiom from
`tests/src2_models.rs` extended in place. The mock is the mechanical
`RosterSys` recording host (one canonical `name(args)` line per extern, one
scripted FIFO per method, `out_*` knobs staging the C's far out-arg); the fix
set added three record-shape formatters (`fmt_tally` signed, `fmt_sc` for the
seg31 `{vt, sel}` sub-cell reference, plain-literal `HInit1`/`HFree1` lits)
so the log renders the C's own literals, then every expectation was re-pinned
to the port's observable and checked against the ported C's law in
`src/roster.rs`.

Coverage as the ticket scoped it: CastNew (adopt + clamp + `gInstCount` +1 on
ALL paths), CastFree, CastDup (ctor-then-`−0x15` refund, order is the law),
CastFieldSet (source-before-base append order), CastTextLoad (LINE pushed
before NAME into `RecFmt`), CastImport (the two DGROUP templates A-then-B,
the scan, normalize-then-refetch), CacheLoad (the 0xfa tag-run loop, the
17-word `Rec34` build in the scrambled store order, the flags==0 vs else ctor
split with the −0xb/−7 refunds), the fn27/28/29 trio (HAlloc/HInit/assert
ladder, the 16-byte cell stride, `ja` assert polarity), the roster LIST
family (fns 03/04: the five wells, `*(es:bx+8) + idx<<4`), ScriptIdGet/Put,
CastDump (head / per-row END law / tail). The GUI pane seam is a concrete
`App`, so its laws stay on the existing `--nogui` round-trips +
`hwh-editor::doc::write_facing_op` — no abstraction invented.

## Evidence

```
$ cargo test -p hwh-logic --release --test roster_models
test result: ok. 22 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

$ cargo test --workspace --release --no-fail-fast          # live tree
TOTAL: 731 passed / 1 failed / 29 ignored
  fail: ctor_dtor_ginstcount_balance_and_kill_stamps  (tests/core.rs:447 —
        left [] right ["menu_cleanup9"]: the Core lane's in-flight Sys seam)

$ cargo clippy --workspace --all-targets --release
28 warnings + 3 `never_loop` errors, all in the live lanes' files:
  12 forms.rs (FormBands) · 11 core.rs (Src2Core) · 8 command.rs (CmdBand)
  0 in tests/roster_models.rs

$ cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi --first-shot-check
P1 DISPATCH SELF-CHECK PASS
```

Laws the 22 gates pin (all asserted as a value, a call ORDER, or a counter,
each citing its `src2/app/XY####.CPP` + in-span offset):

- `EC1354` fn13 CastNew: 0x1367 `FarAlloc(0x64)` → 0x1388 `CastCount` → 0x139f
  `CastInit(this, 0x11, n)` → 0x13c4/0x13d6 the two `TextListInit`s → 0x13ec
  NAME adopt → the 0x1413 space-skip (the byte at COUNT−1 gates it; the
  count−1 WRAP on an empty list appends) → 0x1491 LINE adopt → the 0x14a5
  clamp as `> 0x1e` (byte 30 = terminator, `DynListPurge` re-derives the
  count; exactly 30 ride over) → +0x41 = 0 → `gInstCount += 1` LAST on ALL
  paths, with the packed-LONG view (the ctor prices 4: 3 inits + the +1) and
  the extern cell seeing one write.
- fn14 CastFree: 0x14f6 decrement BEFORE the 0x14fc null test, `DynListDtor
  (+0x54)` then `(+0x44)`, `CastDrop(p, 0)` (0, not `flag`), bit-1 `FarFree`.
- fn15 CastDup: 0x01630 the slot IS the record (no alloc/ctor/refund) vs
  0x015df the ctor off `this`'s own lists (0x01613) pricing its +1 BEFORE the
  0x01628 `−0x15`; the cell nets +1 (fn13) +1 (ctor) −0x15 = −19; the tail
  `CastBind` + both adopts are the last word.
- fn16 CastFieldSet: 0x01728 appends into the SOURCE's +0x44 before 0x01744
  appends into `this`'s list base; Grow34's `len = Len1(h)` (0x01467)
  re-derives the count, so the ctor's phantom space byte is priced out
  (`Susan` + space ⇒ len 6, `+ "X"` ⇒ 6 with buffer `SusanX`).
- `ED1814` fn17 CastTextLoad: NAME fetched first, THE LINE PUSHED FIRST into
  `RecFmt(ds:0x1e42, 0x11, …)`, `tally += ObjDrop` then the armed `RecDelete`
  per object, and the 0x1a05 pair landing AFTER both release ladders on the
  `fh == −1` arm (the adopt/+4 tail still runs).
- `EG1CA2` fn25 CastImport: template A (`ds:0x1e00`) moved before B
  (`ds:0x1e20`) at 0x01d3d..0x01d5c, then `ScanFields(rec+8, ds:0x1e52, …)`
  at 0x01d84; `nf != 3` → the 0x19d1 pair and the arms CONTINUE; per arm the
  normalize-then-refetch law (the refetch wins); 0x01f6f prices on ALL paths.
- `EB0B10` fn09 CacheLoad: 0x0b77 `RecSeek(&hi,&pos)` → the window ladder
  (`wrapped = 1`, flag 1, `hi = pos + 0x1d`) → 0x0bc4 `RecRead` → 0x0bff
  `RecFind(handle, pos + i)` → the 17-word `Rec34` build (field 12 written
  LAST) → `RecCtor`/`assign14` → the string into `l1` → the FIRST buffer's
  free → `ThingRefAdd` → the line into `l2` (never freed — the 1996 leak) →
  `RecIsEmpty` → the flags split (0x0f20 in-arm −0xb / 0x0ed2 in-arm −7) →
  the gCache dance → the scope-end dtors `l2` THEN `l1` → the return IS
  `gCache`; flag ladder 1/2/4/8 all exercised.
- `HH025C` fns 27/28/29: 0x1a8a `ListInit33` before the 0x1a90 vt store,
  0x1aa8 `HAlloc1(n*16 + 4)`, 0x1ac1 `HInit1(h, 0x10, n, 0x215, ds:0x348)`,
  the 0x1b0f ds:0x2285 arm with its 0x1b1c +1; the dtor's decrement-first +
  `HFree1(h, 6, 0x10, 0, 0x1d, ds:0x235)` + the 0x1b79 free OUTSIDE the null
  test; fn28's `ja` polarity (all five in-range indices assert ds:0x2294, the
  6th asserts nothing) and the `*(es:bx+8) + idx<<4` stride.
- `HH025C` fns 03/04: the five wells nested BETWEEN the row list's clear and
  its init (0x02a4 between 0x0288 and 0x02b9), +0x23 = 0x80, +0x15 = 0, the
  `di < 5` walk releasing each well by its stride address, the four releases
  and the −2 net; `HI03CC` fns 05/06: kind 4 on `[0x4f48]` with the handle
  cell READ FIRST on both arms; `HO0978` fn14: the ds:0x2220 head, one flush
  per row by `end = start + len − 1`, the ds:0x2252 tail, the head/tail pair
  always flushing (verified against `picker_rows`, the same law without the
  flush).

## Files changed

- `port/crates/hwh-logic/tests/roster_models.rs` (adopted + fixed, 1390 ln, 22 gates)
- `port/PROGRESS.md` (round-62 entry)
- `port/docs/SRC2-PORT.md` (round-62 coverage table: gate → law → port symbol,
  plus the GUI-seam note)
- `port/docs/tickets/SRC2-W3-ENGINE.md` (next ticket)
- `port/docs/readouts/SRC2-GATES-2.md` (this file)

## Issues / risks

- **Live-lane churn**: the workspace's 1 failure (`ctor_dtor_ginstcount_
  balance_and_kill_stamps`, `tests/core.rs`) and all 31 clippy items are in
  the live lanes' files (`forms.rs`, `core.rs`, `command.rs`), not in this
  lane's. `tests/roster_models.rs` is clean under clippy.
- `roster.rs` grew under the lane (the anim band's ord7 family, ~700 ln); the
  gates are green against both the pre-growth and the current file — the
  `RosterSys` trait they mock did not change.
- Three expectations the crashed lane wrote from prose were environment bugs,
  not law bugs: a second ctor on the same mock needs its own `far_alloc` +
  `fmt_bytes` FIFO entries (else it takes the null-alloc arm), the untyped
  CacheLoad arm must re-script `ret_rec_type`/`ret_rec_is_empty` (the loader's
  FIFOs queue the typed/`l2`-non-empty values first), and the stride seed needs
  `base + ((i as u32) << 4)` (`+` binds tighter than `<<`). All three are in
  the next ticket's handoff facts.
- Kept on purpose: the encode-don't-fix len law (cap carries `len + 1`, the
  appended byte rides the reserve slack) — the gates assert LENGTH/CONTENT,
  not the slack bytes.

## Handoff to ModelGates (continued) → `SRC2-W3-ENGINE`

The recorder idiom is settled and now has four worked examples
(`src2_models.rs`, `command.rs`, `roll.rs`, `roster_models.rs` — the last is
the one to copy: FIFO-per-method, `out_*` staged after the record, ONE packed
counter cell). Next: `core_models.rs` over `hwh_logic::core::Sys` (gid 0x10d0),
plus `world_models.rs` if round 61's `hwh_logic::world` has landed; the GUI
pane seam is concrete so its laws stay on the `--nogui` round-trips. Expect a
red compile at the start of the run (the live lanes churn `actor.rs`/`core.rs`/
`roster.rs` — `Obj` variants are `Box<…>`-owned, `heap.posenode_mut` returns
`Option<&mut PoseNode>`); run the target against the current signatures and
the workspace gates ONCE at the end.

## Suggested decision

**Accept.** The roster band's tally laws (CastNew +1 all paths, CastFree −1,
CastDup −0x15, CacheLoad −0xb/−7), the cell-stride law and the assert polarity
are all pinned by value/order/counter with module+offset cites, the lane's
target is 22/22 green, and the residual workspace/clippy noise belongs to the
three live lanes. Ship `SRC2-W3-ENGINE` next.
