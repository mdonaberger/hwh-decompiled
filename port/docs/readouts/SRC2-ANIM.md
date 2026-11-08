# Readout — SRC2-ANIM (ticket 003: DH0000 finishes, the animation band)

## Summary

`DH0000` (HH16 gid 0x1030 ord 7, 8219 B, md5 de90fd56, 130 fixups) is
fn-for-fn complete in `hwh-logic::roster`: the band's **16 decomp FUN
defs** all have ports (3 were landed in round 50; the 13 remaining —
including the four ARTIFACT fns — landed this round), plus the
census-split spans their FUNs call (0x00d0/0x0126/0x0177/0x0225/0x064d/
0x07b7/0x18e8/0x1b58/0x1df3 and fn 0ed2's [0x0ef6,0x0f3e) run tail).
The whole 26-span census is classified; the old "census spans carry NO
src2 C body" gap note is gone. Evidence base: the census walk (fndump7
`--verbose`, 26 spans with the 4 verified ARTIFACT true ends), the EXE
fixup table (ord7's 51 rows — every `lcall 0,0xffff` seam resolved to
its real target: ord1 CRT Chk1/FarAlloc/FarFree/memcpy, MAIN16 seg14
0xb6d/0xbf7/0x138a/0x14ba arm seams, seg15:0xa89/0xb21/0xb49 id seams,
seg40:0x30b release-count, and the intra-band cs-near calls), and the
tail run's bytes (the BCC RTTI: the record's class is **AttrListEl** —
name string @0x1f6b, the size word 0x59 in the descriptor @0x1f7b, the
vt pair 0x1fc1/0x1fcd with the dtor slots at +8 → 0x7b7/0xd0).

`AnimRec` now carries the FULL 89-byte layout (the doc's "[VERIFY] total
≥ 0x3c" is resolved): the +8/+0xc record chain, the +0x12/+0x16
arm-anchor pair, the +0x1d ARM-SIZE dword (byte-packed over
w1c.hi..w20.lo — `AnimRec::arm_size`/`set_arm_size`), the +0x3c cell id,
the +0x40 slice, the +0x44/+0x48/+0x4c tracks, the nine-word +0x50 tail,
the +0x58 dirty byte. `RosterSys` gains twelve fixup-resolved ord7 seams
(arm_next/seek/resolve/pos/size/mark/marker/reset, release_count,
id_free2/id_free/id_dup) with DEFAULT bodies so the sibling lanes'
`tests/roster_models.rs` mock compiles unchanged (Src2Gates3 confirmed
their 22 gates still green); `tests/roster.rs`'s Host scripts them.

The three prior members are UNTOUCHED in behavior (`ord7_list_dtor`'s
`Ord7Node.w1b` field renamed to `prev` — the doc now names the PREV law
fn 0126 writes; `ord7_state_cmp`; `ord7_stub`); the consumer
`animation_selected` is unchanged. The **producer→consumer gate** is
pinned by `the_producer_feeds_animation_selected_on_the_same_bytes`:
fn 0260 (`ord7_anim_new`) builds the bytes, the picker law reads them
(staged.bound = the candidate → selected; a different w3a → not).

## Evidence

- `cargo test -p hwh-logic --test roster`: **30 passed / 0 failed** (18
  prior gates kept green + 12 new ord7 gates).
- New gates (each asserts the C's observable, the round-52 recording
  idiom): the producer→consumer gate; the producers' field ladders (the
  seventeen-word defaults in fn 0260's store order, the cell ctor's
  +0x3c/+0x40=1/+0x10=1, the dup's slice/class ride, the copy ctor's
  tail zeroes, the alloc-failure tally-on-all-paths); the +0x1d aliasing
  law; the list family (insert/unlink/move node threading, the flag-1
  FarFree arm); the chain laws; the bounds/track/position laws (the
  +0x12==0 zero arm; `arm_pos(anchor) + arm_off`); the frame band's
  release order (the class-1 id free, ONE fn-0000 node release — the
  stolen head zeroed in the record — and the 2×(4−2) tally cells); the
  arm builder's delta-vs-budget slicing (both paths + the entry gate);
  the split law (pos ≠ 0 / pos = 0's nine-word tail ride); the splice
  law (the split + right-carrier @0x143e, the whole-arm consume, the
  leftover-chain head detach @0x1866); the range delete (the in-place
  empty `+0x40 = 0` + `+0x32 &= 0xfeff`, the class-1 id frees, the acc);
  the range extract (the −1 sentinel, the seg15:0xb49 id dup); the
  anchor map (the in-place arg-cell update).
- Workspace gates (run once at the end; siblings' lanes were landing
  concurrently): `cargo test --workspace --release` — **88 suites,
  744 passed / 0 failed / 29 ignored**; `cargo run -p hwh-logic
  --release --bin hwh-play --quiet -- demo.hhi --first-shot-check` →
  **P1 DISPATCH SELF-CHECK PASS**. `cargo clippy --workspace
  --all-targets --release`: zero warnings attributed to roster.rs /
  tests/roster.rs, verified twice after sibling settle windows; the
  final residue is Src2Core2's in-flight core.rs/tests/core.rs (19
  warnings in their live files — their lane owns them and was still
  editing at report time). One transient `hwh-app` doctest abort during
  a concurrent-landing window did not reproduce (the crate is untouched
  by this wave; `--doc` passes in isolation).
- Byte-law spot checks (the [VERIFY]s the decode RESOLVED): fn 064d
  writes +0x3c = the arg BEFORE the word ladder (the ladder never
  touches +0x3c in 064d — the port mirrors); the split's tail memcpy is
  the pos == 0 branch only; fn 1378's right = the CARRIER (0x143e), so
  the splice chains cur → piece → carrier; the detach (+0xc = 0) fires
  through [bp+0xe] only when a chain is left over.

## Files changed

- `port/crates/hwh-logic/src/roster.rs` — the 13 members + the census
  split helpers, the AnimRec reshape, the twelve trait seams, the
  constants (ANIMREC_CB 0x59, ORD7_VT_LIST 0x1fcd, ORD7_VT_REC 0x1fc1,
  ORD7_FLAG_RUN 0x0100), the header's DH0000 block rewritten to the
  finished state.
- `port/crates/hwh-logic/tests/roster.rs` — Host's new seam impls, the
  field rename, 12 new gates.
- `port/docs/SRC2-PORT.md` — the DH0000 coverage rows: the GAP row
  replaced by the per-fn rows (16/16, every ARTIFACT named with its
  swallowed-operand class); the state-cmp row rewritten to the decode's
  gates (+0x40 gate, the class-1 exits, the C's compare order) with the
  consumption half flagged [VERIFY].
- `port/PROGRESS.md` — round 61 section.
- `port/docs/readouts/SRC2-ANIM.md` — this file.

## Issues / risks

- **Ticket-path mismatch**: the assigned ticket file
  `port/.omc/org/20261104-2119/tickets/003-task-animation-band-close.md`
  does not exist (no `.omc` dir under port/); the assignment message's
  inline summary was used as the ticket. The readout/next-ticket
  convention of the org dir is therefore approximated by the repo's
  `docs/readouts` + this file.
- **Crashed-lane salvage was a no-op**: `git diff roster.rs` was EMPTY
  (the crashed lane's partial work — the 8 E0425 names — never landed
  and left no trace); the workspace already compiled. Everything was
  ported fresh from the decode, citing the C. The one E0308 mentioned
  had no surviving artifact either.
- **[VERIFY] flags carried honestly**: fn 0f3e's consumption half
  (0x1121..0x1305) is beyond the src2 C's phase-level render — the
  coverage row documents it and the fn-1378/18e8 call sites ride the
  compare law via `ord7_state_eval`; the vt slot-0 release dispatches to
  the ported fn 07b7 directly (the slot fixup targets the descriptor
  stub 0x1f7b — the polymorphic twin law unresolvable from bytes alone);
  fn 1378's `right = rec->+8` in the walk-advanced `==pos` case is the
  bytes' word (reached only when the walk never advanced); the arm
  builder's table-end/non-positive-delta guards replace the C's
  read-past-table / budget-grow spins (unreachable for real budgets).
- **Workspace clippy is not yet 0**: zero warnings from my files; the
  residual ones live in core.rs/command.rs/forms.rs — the siblings'
  live lanes at gate time (their tickets own those files).

## Handoff to CEO (PLANNER)

DH0000 is closed 16/16. Open threads for the next ticket: (a) the
consumption half of fn 0f3e — one round of MAIN16 evidence (the
seg14/seg40 arm-object layout) would upgrade `ord7_state_eval` from the
compare law to the full consume and retire three [VERIFY]s; (b) the
band's IMPORTERS — the coverage table's "ordinals 1-6, 8-13" phrasing
in the old GAP row meant HH16 gid 0x1030's other exports; the census's
32 ordinal slots with only ord 7 carrying this TU remain unenumerated
(census cite: `src2/target/hh16-p1-roll1-2026-10-21.md` §ord 7);
(c) `tests/roster.rs`'s Host now scripts twelve ord7 seams — a gates
round over the ord7 family should reuse the recorder idiom
(Src2Gates3's parting note: release_count rides the ONE shared packed
ss:[0x10] tally cell the cast-band gates also assert).

## Suggested decision

**accept** — the ticket's acceptance criteria are met: DH0000 16/16
members (all decomp FUN defs ported, census fully classified), the
producer→consumer gate pinned by a named test, the roster gate 30/0,
workspace tests green, the play self-check PASS, clippy clean on every
file this ticket touched.
