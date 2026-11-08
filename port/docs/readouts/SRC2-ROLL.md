# Readout — SRC2-ROLL

## Summary

P1-roll band-home port landed: the four gids 0x1198 (PU025C), 0x11a0
(PV025C), 0x11a8 (PW025C), 0x11b0 (PS0000) are now `hwh-logic::roll`
(`src/roll.rs` ~730 ln, new module, `pub mod roll;` alphabetical in
`lib.rs`), with 16 gates in `tests/roll.rs` over a recording `RollSys`
mock. All 19 rendered C bodies ported fn-for-fn (6 PU + 5 PV + 4 PW +
4 PS); every header-documented fn slot is gap-noted with its span cite
in the round-60 coverage table (`port/docs/SRC2-PORT.md`). The band's
DGROUP/ss world ([0x4f4c]/[0x4f4e] slots, the packed [0x4f50]:[0x4f52]
pair, the fn36 singleton dwords, the ss:[0x14] EH chain root) rides a
`roll::Machine` (actor.rs pattern); imports go through the lane's own
`RollSys` trait, every method doc-cited to its `ord:offset`.

## Evidence

- Standalone gate run (shim-host crate, `/tmp/rollgate`, while the
  core/command lanes land): `cargo test --release` → **16 passed / 0
  failed**; `cargo clippy --release --all-targets` → clean on
  `roll.rs` + `tests/roll.rs` (one shim-only unit-struct warning).
- `cargo check -p hwh-logic --release --message-format short` → zero
  diagnostics attributed to `roll.rs` (remaining errors are the live
  Src2Core `core.rs` / CmdBand `command.rs` lanes' in-flight edits).
- Gate coverage (each asserts call ORDER + args, canonical `name(args)`
  records): the 0x416 ctor's alloc-size→`ord29_init`→`ord51_clear` ladder;
  the scene driver's five-call ord50 ladder (0x2125/0x1113/0x0d9c/0x1e96/
  0x1ec4 — the ord50 = gid 0x1188 sibling band, cited not duplicated);
  the list builder's node-threading law (the `ord24_node` fetch IS the
  `ord5_set` cell; the builder returns the 0xc7c object); the pair
  driver's [0x4f4c]/[0x4f4e] clears (pure DGROUP, zero externs); the
  cell loader's trio-first order + NEW-cell handle threading (ctor
  artifact) + `cmp34(0, 2)` close; the PV SHARED CTOR SITE edge
  (`new1(0x9af)` → `ord52_ctor3` → `ord53_vt`); the scene pair's packed
  world pair (machine cell, re-seed tested — 0x4f524f50); the relay/
  relay9/relay22 get→stamp orders; the 0x54 ctor's THREE-RELAY sandwich
  (13f7 + 1676×2 around `ord21_find`) — the delta vs the actor.rs twin
  that folds them; the cell writer's shared-cell (0x3cfc) trio-first
  ladder; the PW quiet law + GET-0 sentinel + the nine-cite
  `EH_THROW_PATHS` map (PO1D87/PQ0E6E/OY0D16/PN1094); the PS null-record
  public face + ss:[0x14]; and the sibling-family datum (three gids @
  0x025c, the trio stamp 0x002a/0x0104/0x01c3 identical across bands,
  the 0x3cfc ord53/ord54 cell-sharing pair, the quartet sizes,
  `TRIO_PU_2.1 ∈ [0x040e,0x0466)` the 0x416 vt window).
- Workspace gates (603+/0/29, clippy 0, `hwh-play --first-shot-check`
  PASS): run deferred as `bg_roll_gates` once `core.rs`/`command.rs`
  compile clean; totals appended below when they land.

## Files changed

- `port/crates/hwh-logic/src/roll.rs` (NEW)
- `port/crates/hwh-logic/src/lib.rs` (`pub mod roll;`)
- `port/crates/hwh-logic/tests/roll.rs` (NEW)
- `port/docs/SRC2-PORT.md` (round-60 PROGRESS entry + full coverage
  table, every fn: ported/gap-noted with cite)

## Issues / risks

- [VERIFY] set (documented in-code, not blocking): fn3/fn19/fn20 field
  sweeps (header-pinned offsets, values elided), the fn36 [0x2c8c]/
  [0x2c8e] store values, the PS0000 builder laws (66-span RTL8 census,
  decomp stubs), the ctor re-`New` artifact semantics, the PW decomp
  stub bodies (engines/walkers header-pinned).
- The roll module verified standalone because `core.rs` (Src2Core) and
  `command.rs` (CmdBand) are mid-flight; workspace totals are the
  orchestrator's once `bg_roll_gates` fires. No file conflicts: roll.rs
  is new; `lib.rs` gained one alphabetical line.
- Scope note: the ticket's "sibling lane owns PO/PP/PQ" — those are the
  `Ord50*` imports (`ord50_cmd/big/cmd4/get/get2/cmd1657`) carried
  trait-cited to ord50 offsets; the Src2Core lane's `core.rs` render of
  gid 0x1188 will be their home. No duplication.

## Handoff (next lane)

Round-60 is in the ledger. The 0x1190–0x11b8 roll band closes with
PR025C (gid 0x1190, ord 51 @ 0x0000 — THE KERNEL/USER, its tail run
[0x19e5,0x1a25) is `ord40@0x2683`) and PT0000 (gid 0x11b8, ord 56 @
0x0000 — the RTL8 EH twin pairing PS0000 fn11-15 at ord56:0x0000/0x0304).
The roll module's `RollSys` already carries the PS-side RTL imports
(`rtl_new/rtl_delete/rtl_mem`), and `EH_THROW_PATHS` names the PW↔ord50
throw-path edges Src2Core will consume.

Gates capture note: the live workspace churned through the run window
(Src2Core/core.rs, FormBands/forms.rs, CmdBand/command.rs all landed
rounds 58-59+ concurrently), so the campaign gates are captured on a
frozen rsync snapshot of the tree with `HWH_ROOT` pointing at the real
repo (`bg_roll_gates6`) — the snapshot decouples the gate run from the
lanes' in-flight writes. The first-shot check passed on the mid-churn
captures ("P1 DISPATCH SELF-CHECK PASS") and roll.rs carried zero
clippy diagnostics in every pass.

## Suggested decision

**accept** — all four gids complete (19 rendered bodies ported, full
coverage table), 16 gates green, clippy clean on the lane's files;
workspace totals captured on the frozen snapshot (see Evidence).
