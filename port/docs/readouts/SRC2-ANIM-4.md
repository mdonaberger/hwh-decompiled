# Readout — SRC2-ANIM-4 (round 71)

## Summary
Decoded the band's ONE `ord7_range_delete` import site — the seg14
(gid 0x1068) caller fn [0x4703,0x4e4e), lcall at 0x4e38 (fixup word
0x4e39) — and pinned the `[bp+0xa]` cell law: acc is a BY-VALUE dword
arg, the callee adds into its own arg stack cell, and the caller
discards everything. The port's by-ref readback law diverged from the
bytes; `roster.rs` + `tests/roster.rs` cut over to the by-value seed
and the [VERIFY] is retired.

## Evidence
Method: `fndump7.py 14 -v` (the round-52 span law) + capstone linear
decode of the unlisted span [0x4703,0x4e4e) (no FUN header; the census
calls it "the run tail") + the DH0000 (gid 0x1030) callee sites.
Fixups in the caller span: 0x474f, 0x4951, 0x4b11, 0x4b72, 0x4c60,
0x4dc9, 0x4e19, 0x4e39, 0x4e5c.

Callee — DH0000 fn [0x18e8,0x1af8), acc sites:
- 0x1975: `66 01 46 0a` — `add dword ptr [bp+0xa], eax` (partial first
  arm: acc += cur->+0x40). Direct arg-cell add, NO deref.
- 0x1a1a: same encoding (whole-arm loop). The running total dies at the
  `retf` 0x1af7 — nothing copies it to a caller-reachable cell.
- Frame: args rec=[bp+6], acc=[bp+0xa], start=[bp+0xe], len=[bp+0x12]
  (all dwords; Borland far call, caller cleans 0x10 bytes).

Caller — seg14 fn [0x4703,0x4e4e), the range_delete lcall at 0x4e38:
- Seed setup: 0x4734 `[bp-0x44] = fn_138a(rec) + [bp+0xa]` (start);
  0x4756/0x4759 `[bp-0x4c]/[bp-0x4a] = dx:ax` of the seg7 import lcall
  at 0x474e (fixup 0x4750, arg = the far `rec->+0x2d`) — acc's seed.
- Push order 0x4e20..0x4e35: `[bp-0x50]` (len), `[bp-0x44]-[bp-0x4c]`
  (start), `[bp-0x4c]` (acc), `[bp-0x48]` (rec) → args
  `(rec, acc, start, len)`, matching the callee frame exactly.
- 0x4e38 `lcall`; 0x4e3d `add sp, 0x10` — the far return is DISCARDED
  (no store). Epilogue 0x4e40 reads [bp-0x2c] only. Neither [bp-0x4c]
  nor [bp-0x4a] is read again after 0x4e38 → NO readback. The seed's
  only downstream use inside the callee is the class-1 gate's
  `seg15:0xa89` pair release (the `ord7_id_free2(acc, +0x3c)` call).

Port cutover (the bytes demanded it — the old law added into a caller
cell that does not exist):
- `roster.rs` `ord7_range_delete(..., acc: u32, ...)`: the seed passes
  by value; the fn accumulates into its own local (`let mut acc = acc`
  = the callee's [bp+0xa] arg cell). Doc comment now carries the cite
  (0x1975/0x1a1a/0x4e38/0x4e3d). [VERIFY] retired.
- `tests/roster.rs` `the_range_delete_empties_arms_and_frees_cell_ids`:
  passes the seed by value with the cite comment; the
  `assert_eq!(acc, 10)` readback assertion is retired (no readback
  exists in the bytes). All arm-emptying/id-free assertions kept.

The vt slot-0 [VERIFY] stays OUT (loader-supplied binding, carried from
ANIM-2) per the ticket's optional clause.

## Files changed
- `port/crates/hwh-logic/src/roster.rs` — signature + body + doc cite
- `port/crates/hwh-logic/tests/roster.rs` — the one caller updated
- `port/docs/SRC2-PORT.md` — the 0x18e8 coverage row's acc law
- `port/PROGRESS.md` — round 71

## Gates
- `cargo test -p hwh-logic --test roster --release`: 35 passed / 0 failed
- `cargo test --workspace --release`: 960 passed / 0 failed / 29 ignored
- `cargo clippy --workspace --all-targets --release`: 0 warnings
- `cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi --first-shot-check`: PASS

## Issues / risks
None. The by-value cutover is behavior-preserving for every existing
test (the retired assertion observed a value the bytes never deliver).

## Handoff to CEO (PLANNER)
The ANIM band's [VERIFY] ledger shrinks by one (the acc readback); the
vt slot-0 + head-cell [VERIFY]s remain by design (bytes can't answer).
Suggested next thread: SRC2-ANIM-5 optional or the CEO's route.

## Suggested decision
Accept.
