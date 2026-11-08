# SRC2-WORLD — port the world/thing band gids 0x1120 + 0x10f0 + 0x1180

- **Summary**: port the three world bands (0x1120 world+walk+thing, 0x10f0 world+stage-prop, 0x1180 world-info) to Rust as new module `hwh-logic::world` (src/world.rs + `pub mod world;` alphabetical + tests/world.rs).
- **Reported by**: CmdBand (round 58, gid 0x1188 landed)
- **Assignee**: Src2WorldBand
- **Priority**: Normal

## Background

Wave 3 is the engine-core campaign (SRC2-PORT.md waves). Src2Core landed
band 0x10d0 (`core.rs`), CmdBand landed the command farm 0x1188
(`command.rs`, readout `port/docs/readouts/SRC2-COMMAND.md`), and
RollBands landed the P1-roll gids (round 60, `roll.rs`). The last wave-3
group is the world/thing trio — 21 modules, 2,898 lines, the C's world
object model the command band's 0x100 `World` composes sub-objects of
(the ctor's ord16/37/4/17/29/47/54 sub-objects ARE these bands' classes;
the coverage table's [VERIFY] slots in `command::dtor4` become checkable
once the world-info band renders the field map).

## Scope

- `grep -l 'gid 0x1120' src2/app/*.CPP` → 12 modules (LE0280 … ZX0048);
  `grep -l 'gid 0x10f0'` → 6 (SC025C, SD03B7, SI04C1, WD05F9, WS0995,
  ZC0048); `grep -l 'gid 0x1180'` → 2 (PM0280, PN1094). Read every
  header (role + fn inventory + byte evidence) before porting.
- Port fn-for-fn (names, arithmetic — u16 wrap is behavior, fields at C
  offsets). Imports → a `WorldSys` trait (the actor.rs/command.rs
  pattern: one trait, every method cites the seg:fn, contracts pinned by
  call sites).
- Cross-band law: the 0x1188 `World` (command.rs) is the C's composite —
  reuse `actor::{Far, FarPtr, Heap, Obj}` shapes; where a world band
  fn touches +0x18..0x30 slots, cite the command.rs TBL law.

## Acceptance criteria

- [ ] Every fn of all 21 modules: ported, or gap-noted with header cite.
- [ ] `tests/world.rs`: dispatch/laws gates over a recording mock
      (pure, no assets) — family shapes one-fn-per-handler, counter
      arithmetic, field strides.
- [ ] Workspace gates green, run ONCE at lane end; report exact totals:
      `cargo test --workspace --release`, `cargo clippy --workspace
      --all-targets --release` (0), `cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi --first-shot-check` (PASS).
- [ ] PROGRESS round 59 + coverage table appended to
      `port/docs/SRC2-PORT.md`. Do NOT commit.

## Inputs

- `port/docs/SRC2-PORT.md` (style law top + round 58/60 coverage tables)
- `port/docs/readouts/SRC2-COMMAND.md` (the ord-50 law your bands join)
- `src2/app/{LE0280,LF06C5,LG0A16,LH0C34,LJ0D84,LK1120,LL1472,LM1814,LN1996,LO1ACE,LP1E0F,ZX0048,SC025C,SD03B7,SI04C1,WD05F9,WS0995,ZC0048,PM0280,PN1094}.CPP`
- Style refs: `port/crates/hwh-logic/src/command.rs` (fresh — the Sys
  seam + flat-store + twin-render law), `actor.rs`, `chrome.rs`

## Output contract

- Readout: `port/docs/readouts/SRC2-WORLD.md`
- Next ticket: `port/docs/tickets/SRC2-NEXT.md` (propose the remaining
  unmapped bands: inventory table rows 0x1118/0x1140/0x1148/0x1150/0x1168/0x1170 are still "?")
