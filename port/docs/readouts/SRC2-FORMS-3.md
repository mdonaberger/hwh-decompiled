# Readout — SRC2-FORMS-3 (FormsNext, round 65)

## Summary
Closed the round-59 forms gap rows. Ported fn-for-fn into `forms.rs`:
DF0000's 11 dispatcher case bodies (0x2a5d, 0x2acd, 0x346c, 0x35d6,
the 241-B literal quartet 0x364c/0x373d/0x382d/0x391d, 0x3a0e,
0x3a96, 0x3ba7), DF0000's head/mid fn band (66 fns, 0x0021…0x2271),
DE0000's head/mid/tail bands (48 fns + the 202-B fx1 run
[0x18bd,0x1987)), DI0000's window band (49 fns, 0x00a9…0x1343) and
THE fx62 POINTER-TABLE RUN (its own `ptr_table_run` seam at census
slot [0x0aa1,0x0bd9)). Each census span routes through a per-segment
`FormsSys` seam (`case_body`/`df_span`/`dde_span`/`win_span`) with
its own site; the quartet cites ONE shared shape on `ord5_fn364c`
with per-arm byte-count diffs (the RP0667 law); SIB families cite one
port each (`ord8_stub` for the 21-B stubs, the 97-B/75-B DF pairs,
four DI literal pairs, the DE stub/forwarder farms). `dispatch_case`
was replaced (clean cutover) — case 0 now provably targets fn 0x2a5d,
NOT the 0x2271 relay (the C render's relay-shape naming superseded,
[VERIFY-0x2a5d] recorded). Coverage table rows replaced; Round 65
appended to SRC2-PORT.md. Nothing committed (repo law).

## Evidence
- `cargo test --workspace --release` → **788 passed / 0 failed / 29 ignored**
  (baseline 744; +44 across lanes landing this round; this lane added
  3 gates to `tests/forms.rs` → **29 forms gates, 0 failed**).
- `cargo clippy --workspace --all-targets --release` → **0 warnings**
  (one `unused variable: s` on the new `ord8_stub` found and fixed).
- `cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi
  --first-shot-check` → **P1 DISPATCH SELF-CHECK PASS**.
- New walk gates assert the FULL segment-order site sequence against
  the exported band tables (`DF0000_CASE_BODY_BAND`,
  `DF0000_HEAD_MID_BAND`, `DE0000_BANDS`, `DI0000_WINDOW_BAND`),
  including the fx62 run at DI0000 slot 27 and Ord4Transact's
  find/release arms `ord4_fn13a3`/`ord4_fn1406`.

## Files changed
- `port/crates/hwh-logic/src/forms.rs` (~+740 ln): 5 seam changes +
  ~175 port fns + 4 band tables; `dispatch_case` seam removed.
- `port/crates/hwh-logic/tests/forms.rs`: mock seams updated; dispatch
  gate rewired to the case-body sites; 3 new band-walk gates.
- `port/docs/SRC2-PORT.md`: 6 GAP rows → ported rows; Round 65 added.

## Issues / risks
- The case bodies and band fns are census spans (bytes unrendered):
  the ports carry spans/fx as cited facts through the span seams;
  per-fn semantics remain the phase level (the ticket's decode-cited
  scope — nothing invented).
- The ticket's quartet citation ("0x382d/0x391d/0x3a0e/0x3a96")
  conflicts with the DF0000.CPP header law ("0x364c/0x373d/0x382d/
  0x391d"); the CPP (byte evidence) wins — 0x3a0e/0x3a96 are the
  136/137-B fx3 pair.
- DF0000 head/mid band (old row 581) was not in the ticket's
  enumeration but is required for "gap rows closed"; ported it too.

## Handoff to Main (CEO)
All forms gap rows closed; no open threads in this lane. Remaining
[VERIFY] markers: 0x2a5d semantics, quartet per-arm diffs, fx62 slot
semantics, DI0000 window-band span semantics.

## Suggested decision
accept — gates green (788/0/29, clippy 0, first-shot PASS).
