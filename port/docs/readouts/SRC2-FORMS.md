# Readout — SRC2-FORMS

## Summary
The five editor-form gids (0x1010, 0x1018, 0x1020, 0x1028, 0x1038) of
HH16.EXE are ported fn-for-fn as `hwh-logic::forms` (src/forms.rs,
1242 ln) over one `FormsSys` host trait (the C's extern table across
the five segments' imports — every `lcall ODEML/GDI/KERNEL` site is a
doc-cited trait method), with the four packed byte-grid records the
band shares (`PopupNode` 0x24, `DdeNode` 0x14 with the OVERLAPPING
+0x08/+0x0a dwords, `Devmode` 0x34, the 8-word wipe rects) modeled as
`actor::Raw<N>` field grids at C offsets, and the EXE DGROUP block as
`FormsDgroup`. `pub mod forms;` landed alphabetical in lib.rs.
`tests/forms.rs` (1140 ln, 26 gates) runs the observable laws on a
recording mock. Gates green: **744 / 0 / 29**, clippy **0**,
first-shot-check **PASS**. Round 59 + coverage table appended to
docs/SRC2-PORT.md.

## Evidence
- `cargo test --workspace --release` → `passed: 744 failed: 0 ignored: 29`
- `cargo clippy --workspace --all-targets --release` → 0 warnings
- `cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi --first-shot-check` → `P1 DISPATCH SELF-CHECK PASS`
- `tests/forms.rs` in-lane run (HEAD snapshot, lanes' in-flight files
  excluded): `test result: ok. 26 passed; 0 failed`
- Modules read complete: DB0000, PDP09C1, DE0000, DF0000, DG0000,
  DI0000, SCN0035 (1310 ln; headers = role + fn inventory + byte law)

## Files changed
- port/crates/hwh-logic/src/forms.rs (NEW)
- port/crates/hwh-logic/src/lib.rs (`pub mod forms;`)
- port/crates/hwh-logic/tests/forms.rs (NEW, 26 gates)
- port/docs/SRC2-PORT.md (Round 59 + coverage + landing totals)

## Issues / risks
- Shared file: `tests/forms.rs` is also Src2Gates2's gate surface —
  the DDE record-grid gate was reworked there mid-lane; the final
  26-gate file is the merged state, green.
- Unrendered census bodies stay GAP rows (DB0000's FPU-helper runs,
  DE0000's head/mid/tail bands, DF0000's 11 case bodies, DI0000's
  window fn band + the fx62 pointer-table run) — the carriers
  (dispatchers, launchers, clip farm, runners) are ported.
- `[VERIFY-alias]` on the WipeY half-rect frames and `[VERIFY-al]` on
  the WipeX `je loop` single-step render are the two implicit-semantics
  flags the gates pin as measured.

## Handoff to FormBands-2
The carriers are done; what remains in the five bands is the
census-level body mass: DF0000's 11 dispatcher targets (the 241-B
quartet + the 0x2acd segment giant), DE0000's enumerate/conversation
fns, DI0000's 0x00a9..0x1317 window band, and DB0000's FPU-helper run
— all unrendered bytes, so each lands as decompile-driven
(`rea`/fndump cites, per the campaign law). Field grids, the
`FormsSys` seam and `FormsDgroup` are stable; extend, don't reshape.
The roster/anim lanes (Src2AnimBand) ride `forms` only as consumers.

## Suggested decision
accept — all five gids' rendered functions ported, 26 gates, gates
green at 744/0/29 with clippy 0; the GAP rows are byte-availability
work, not design risk.
