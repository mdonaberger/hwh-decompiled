# SRC2-FORMS-2
- **Summary**: Close the five form bands' GAP rows — port the unrendered census bodies over the settled `forms` seam.
- **Reported by**: FormBands
- **Assignee**: FormBands-2
- **Priority**: Normal

## Background
Round 59 landed `hwh-logic::forms` (1242 ln) for gids 0x1010/0x1018/0x1020/0x1028/0x1038: every RENDERED function of the seven modules (DB0000, PDP09C1, DE0000, DF0000, DG0000, DI0000, SCN0035) is ported fn-for-fn, 26 gates in `tests/forms.rs`, workspace green at 744/0/29 + clippy 0 + first-shot PASS. The coverage table (Round 59 in docs/SRC2-PORT.md) leaves 17 GAP rows: census spans whose bytes were decomp-skipped. They are now closable with REA decompiles (open_binary on the HH16.EXE NE, segment-relative offsets from the module header census tables — the DE0000/DF0000/DI0000 headers carry walk-corrected TRUE spans incl. the three ARTIFACT fixes).

## Scope
- DF0000: the 11 dispatcher case bodies (0x2a5d, 0x2acd — the segment giant, 0x346c, 0x35d6, the 241-B fx4 quartet 0x364c/0x373d/0x382d/0x391d, 0x3a0e, 0x3a96, 0x3ba7) — each becomes a `forms::` fn the `ord5_dispatch` arms call by name.
- DE0000: the head band (0x0000..0x06b6, 10 fns) + the mid conversation fns (0x0bf0..0x11a4) + the tail band (0x12ed..0x1f3e, incl. the fn0x0717 TRUE span [0x0717,0x0b0f) 1016 B with the 450-B fx27 continuation).
- DI0000: the window fn band 0x00a9..0x1317, incl. the fx62 pointer-table run [0x0aa1,0x0bd9) as the vtable/descriptor data it is (compare roll 60's RUN treatment).
- DB0000: the frameless FPU-helper run [0x26ed,0x2817) (the 9 WIN87EM sites) + runs [0x2677,0x2680), [0x2b8b,0x2bb9).
- Extend `FormsSys` for any new extern targets (doc-cite each site); keep `FormsDgroup` fields as the DGROUP law; `[VERIFY]` implicit semantics.

## Acceptance criteria
- [ ] Round 63+ appended with a coverage table converting every GAP row to ported/gap-noted-with-cite
- [ ] New gates in `tests/forms.rs` (or a `tests/forms2.rs` if the file's live-lane pressure warrants) pinning each new fn's observable law
- [ ] `cargo test --workspace --release` green (report totals), `cargo clippy --workspace --all-targets --release` 0, `cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi --first-shot-check` PASS
- [ ] No commits

## Inputs
- port/docs/SRC2-PORT.md (Round 59 coverage table = the GAP inventory; style law at top)
- port/docs/readouts/SRC2-FORMS.md (handoff)
- src2/app/{DB0000,PDP09C1,DE0000,DF0000,DG0000,DI0000,SCN0035}.CPP (census span tables + ARTIFACT fixes)
- port/crates/hwh-logic/src/forms.rs + tests/forms.rs (the settled seam — extend, don't reshape)

## Output contract
- readout: port/docs/readouts/SRC2-FORMS-2.md
- next ticket: port/docs/tickets/SRC2-FORMS-3.md
