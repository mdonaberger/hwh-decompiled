# Readout — SRC2-WORLD (round 66, the world/thing bands)

## Summary

Landed `hwh-logic::world` (src/world.rs, ~2450 ln) — the band-home port
of the three src2 world/thing segments: gid 0x1120 ord 37 (12 modules,
fns 6-59 + the ZX0048 Z-trio), gid 0x10f0 ord 31 (6 modules: the
thing-tag dispatch + run42, the two tag invokers, the 7-global vtable
construct, the world catalog builder + version gate, the Z-trio's
second placement), gid 0x1180 ord 49 (PM0280/PN1094: the world-info
class, builder, 1311-B loader, node family, throw wrapper, ord44/45
relays, 269-B loader). ABSORBED the command band's `World` type: the
0x100 flat store, `FieldAddr`, the `lo`/`hi` WORD-halves splits and the
dispatched-slot accessors (`world`/`world_ref`) moved verbatim from
command.rs into world.rs; command.rs imports the view and all 23 of its
gates ride unchanged and green. Every fn of the 21 modules is ported or
represented-by-twin; the six header-only spans (PM0280 fns 4-7 CHK/
forwarder/setter-farms, the trio-head rows) are gap-noted with header
cites in the coverage table.

## Evidence

- `grep -l 'gid 0x1120' src2/app/*.CPP` → 12 modules; `0x10f0` → 6;
  `0x1180` → 2. All 21 headers read before porting; all rendered bodies
  ported fn-for-fn (names, arithmetic, fields at C offsets, `[VERIFY]`
  on implicit semantics).
- Gates (run once at lane end; totals include the siblings landed
  concurrently):
  - `cargo test --workspace --release` → **831 passed / 0 failed /
    29 ignored** (rerun confirmed 831/0/29, 0 FAILED lines).
  - `cargo clippy --workspace --all-targets --release` → **0 warnings**.
  - `cargo run -p hwh-logic --release --bin hwh-play --quiet --
    demo.hhi --first-shot-check` → **PASS** (P1 DISPATCH SELF-CHECK;
    69 commands, 38 events, ticks 0..4830, resolver misses []).
- `tests/world.rs`: 39 gates over a recording `WorldSys` mock (the
  src2_models convention) — all green. Highlights:
  - the ctor ladder: order, the stamp pair (+2 = 0x2081 FX FIRST), the
    staged record's three views (apiSlot138 raw → JF0964 re-init →
    sel48's 0xd900/0xe700/0x4100 words), the 23-clone BATCH refund
    (`gInstCount -= 0x19` ×23, +1 LAST), the post-ShowTl flag law.
  - THE +0x96/+0x98 ALIASING LAW: the w word IS the selected-thing
    LONG's high half — only the BYTE-grained `World37` store carries
    it (a word store would corrupt it; the gate proves both orders).
  - the palette switch's -Z- re-read law (five e->[6] pointer reads),
    the assert cells climbing ds:0x27xx-0x28xx, FindBy95's
    hit/miss/zero-key, the imul wrap (44 × 0xffc4 = 0xf5b0), the
    self-segment fn-pointer literals in apiSlot2bc.
  - the 0x10f0 dispatch: the seven run42 globals, the doubled miss
    dispatch, the null-alloc reporter, the helper ret = the global;
    the invoker scalings 0x64/0x3e8/0x1388; the version gate 0xd776 →
    catalog 0x2c (branch A, shared-tail FLAG) vs 0x3f (branch B) — the
    actor band's BUILD_TAG `== 0x2c` law's writer.
  - the 0xb2 world-info: the −1L seeds, the freshobj triple delete, the
    0x8e→0x22 release order, the Xfer34 host stores (the mock `fields`
    law), the movsx fills (the loader fills 0x32..0x44 BEFORE copying).
  - the absorbed-`World` round-trip through `world::world`/`world_ref`
    + the command farm's 41-entry DISPATCH riding the moved type.

## Files changed

- `port/crates/hwh-logic/src/world.rs` (NEW)
- `port/crates/hwh-logic/src/lib.rs` (`pub mod world;` alphabetical)
- `port/crates/hwh-logic/src/command.rs` (the World block moved out; an
  import back in; a doc note — no body changes)
- `port/crates/hwh-logic/src/actor.rs` (three additive `Obj` variants —
  `World37`/`WorldInfo`/`FreshRec` — the typed heap accessors, and the
  `Obj::World` arm re-pointed at `crate::world::World`; AnimNext
  confirmed by IRC they never touch actor.rs)
- `port/crates/hwh-logic/tests/world.rs` (NEW, 39 gates)
- `port/crates/hwh-logic/tests/command.rs` (one import line for the
  moved names)
- `port/docs/SRC2-PORT.md` (Round 66 coverage table appended)
- Not committed (the orchestrator integrates).

## Issues / risks

- The src2 render itself carries a tag-literal variance for 'HBBY'
  (SC025C's switch case `0x59524248` = "HBRY" vs WS0995's dispatch
  literal `0x59424248`). Both are ported verbatim per site
  (`TAG_HBBY_SWITCH` / `TAG_HBBY`) — if the owner wants ONE literal,
  that's an upstream src2 render fix, not a port decision.
- LL1472's fn37/fn40/fn41 renders collapse their header-pinned delta
  arms (the "one-subtractor variance" / "the three-term delta") — the
  port carries the render (law) with the header cites in the docs; if
  the owner ever renders those bodies, the port fns extend in place.
- PN1094 fn29's render continues to Ord12Get on BOTH arms (the linear
  body past the Throw55 call); a real host would longjmp inside
  `Throw55` — the port models the render, the gate pins it.
- The header-only gaps (PM0280 fns 4-7, the trio-head rows 0-2/11-13/
  18-22) are census spans — no bodies exist to port; cites in the
  coverage table.

## Handoff to the next lane (CEO)

- Wave 3 is now fully landed: core (0x10d0) + command (0x1188) +
  roll gids + world/thing (0x1120/0x10f0/0x1180). The world object
  model the command band composes is in-tree; `command::dtor4`'s
  round-58 `[VERIFY]` slot rows can now be checked against
  `World37`'s/`WorldInfo`'s field maps if the owner wants a
  reconciliation pass.
- The remaining unmapped inventory rows are 0x1118, 0x1140, 0x1148,
  0x1150, 0x1168, 0x1170 (the "?" rows) plus the HH16 bands — the
  proposed next ticket enumerates them.
- No commits made, per the campaign law.

## Suggested decision

accept — the wave-3 remainder is complete: all 21 modules represented,
the `World` absorption clean (every caller migrated, no re-export
shims), gates green at 831/0/29 with clippy 0 and the first-shot-check
PASS.
