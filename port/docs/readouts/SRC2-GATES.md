# Readout — SRC2-GATES

## Summary

Wave-1's ports now have behavioural locks. Two test files landed:
`hwh-logic/tests/src2_models.rs` (24 gates) and `hwh-host/tests/chrome_models.rs`
(6 gates). Both drive the real ports through recording mock hosts emitted
mechanically from each trait's signatures: every extern pushes one canonical
`name(args)` record and hands out a scripted FIFO return, so gates assert the
C's call ORDER, argument literals and counter arithmetic — not "it didn't
throw". No port code changed. The generator that produced the mocks
(/tmp/gen_mocks.py) is deleted; the generated form is what is in the tree.

## Evidence

- `cargo test --workspace --release` → **603 passed / 0 failed / 29 ignored**
  (wave-1 baseline 547 + these 30 + the roster/GUI lanes' tests).
- `cargo clippy --workspace --all-targets --release` → **0 warnings**.
- `cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi
  --first-shot-check` → **P1 DISPATCH SELF-CHECK PASS**.
- `cargo test -p hwh-logic --test src2_models --release` → 24/0;
  `cargo test -p hwh-host --test chrome_models --release` → 6/0.
- Representative pins (the mock's recorded vectors became the expectations, so
  each is machine-checked against the ported C):
  - `actor_create`: gInstCount net −33 (1 − 1 − 0x19 − 8), and the ctor's
    16-extern order with `api_slot138(0x295a, …)` →
    `op2_0dba(0xffffffff, 0x0, <…, 0xe, …>, 0x2)` — the record's +0x0a/+0x0c
    words 14/2 are visible in the call the C makes next.
  - `actor_destroy`: `--gInstCount` before the null test; the three refunds in
    the +0x66 → +0x6a → +0x2c order as `eh_tally55 → vt0(3) → field cleared`;
    flag&1 frees the slot, flag 0 leaves the object in place with the fields
    cleared and the stamps re-written.
  - `actor_spawn`: the eleven-call order Find5 → OrdPut5(key) → Load12 → Get12
    → Count12 → Poly14 → Bond12 → three far reads → OrdPut5(elem), and the
    0xa-byte `SpawnElem { w0: src+0x39, w2: src+0x3b, w4: Load12, w6: Poly14
    offset, w8: (bond+8) }`.
  - `sprite_join`: the mock sees `text_list_init(…, Some(FarPtr(src+0x2c)))` —
    the dead FD_FMT_E2 middle argument never reaches the extern surface.
  - `clip_paste` ARM A/B: tally `100 + 1 − 4` (the −4 quirk lands past the
    init), ARM B inserts `a\rb\r` (LF dropped, CR kept, len re-derived).
  - `prop_free`: `Tally = 0x1_0002` — `release33 −1` in the low word,
    `add_tally +1` in the +0x02 word.
  - `script_arm`: the C's `gExpr = [[0x4f50]] → [0x6a]` handle 0x4f50006a
    threads `arm_count`/`arm_item`/`step_count`; `put4(0xc7, sym)` per item,
    `set4(cursor)`, double `step_use` around `step_stage(0x2956)`,
    `finish5(5)`, then the unconditional `step_dispose2(2)`.
  - `chrome::MenuItem*`: the base ctor's `News(0x14) → MenuBaseInit18d →
    vt stamp → gInstCount +1`, DtorEx's refund + `delete_obj(cell, 3)`, and the
    ctor/dtor round trip netting the instance counter.

## Files changed

- `port/crates/hwh-logic/tests/src2_models.rs` (new)
- `port/crates/hwh-host/tests/chrome_models.rs` (new)
- `port/PROGRESS.md` (round 52 entry)
- `port/docs/SRC2-PORT.md` (round-52 coverage table)

## Issues / risks

- The recorder collapses a struct-reference argument to its leading tag field
  (`Script { vt: 0…}`), which is what a far-pointer argument meant in the C.
  Gates that care about a struct's *payload* assert on the port's own field
  values, not the record.
- `MockSys`'s `text_list_init`/`entry_*` slots are the actor band's own trio
  cells; `MockTextApi` models the band 0x1148/0x1160 surface. They are distinct
  seams by design (two different src2 modules), and the gates label which is
  which in the record name.
- `Ord33Host` is a one-method trait; its mock exists so the `ord33_build`
  record is available to future textlist gates.
- Scope note: the ticket listed "mock Sys for hwh-logic::actor + script_exec +
  textlist" and "mock ChromeHost"; `roster`'s `RosterSys` and the GUI pane
  hosts are wave-2 gates and are NOT in these files (see the next ticket).

## Handoff to CEO / next lane

The wave-1 models (actor, script_exec, textlist, chrome) are gate-locked at
603/0/29 with clippy 0 and first-shot PASS. Open threads for the next role:
1. Wave-2 gate coverage: `hwh-logic::roster` (`RosterSys` + the shared `Tally`)
   and the GUI script pane's host seams — same recorder idiom, mechanical.
2. Wave 3 (the ledger's list): engine core 0x10d0, command 0x1188,
   world/thing 0x1120/0x10f0/0x1180 — the coverage table is closed only when
   those map.
3. Constraints for whoever continues: keep gates clippy-clean (the mock impls
   carry `#[allow(dead_code, clippy::type_complexity, clippy::too_many_arguments)]`
   at the file level); the shared `Tally` is a packed LONG (low = count,
   +0x02 word = the refund word) — several laws look wrong until read that way.

## Suggested decision

**Accept.** The wave-1 ports are locked against the C's semantics; proceed to
wave 3 (engine core 0x10d0 + command 0x1188 + world/thing) with the wave-2
roster/GUI gates as a parallel ticket.
