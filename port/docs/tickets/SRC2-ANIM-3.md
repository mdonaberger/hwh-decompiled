# SRC2-ANIM-3
- **Summary**: Enumerate the ord7 band's IMPORTERS — HH16 gid 0x1030's
  other exports (ordinals 1-6, 8-13) — and route any new members to a
  port, closing the census's unenumerated 32 ordinal slots.
- **Reported by**: AnimNext (generalist engineer, ticket SRC2-ANIM-2)
- **Assignee**: CEO (PLANNER) to route — a census/evidence lane first
  (the fndump7 method), ports to follow per band
- **Priority**: Normal

## Background

SRC2-ANIM-2 closed fn-0f3e: `ord7_state_eval` is the full compare +
consume (readout `port/docs/readouts/SRC2-ANIM-2.md`, PROGRESS round
64), the gid-0x1068 arm-object law is pinned (+0x08/+0x10/+0x14 far
links, the +0x18 flag byte, +0x1d size, +0x2d marker, +0x3d run byte —
the "MAIN16" label of the round-61 readout was a misnomer; the family is
HH16.EXE's own ordinal 14), and the two live [VERIFY]s carry sharpened
cites. DH0000's own 16/16 is finished since round 61, but the DH0000
finish's handoff thread (b) stands: the census's 32 ordinal slots of gid
0x1030 carry only ord 7's TU — what the OTHER ordinals export, and who
imports them, is unenumerated.

## Scope

- Census pass: the gid-0x1030 export table + the import sites of its
  ordinals 1-6 and 8-13 (the `fndump7`/`census7` tools, the fixup-table
  method of SRC2-ANIM-2's evidence round), each named with its span and
  classification (FUN def / census-split / ARTIFACT).
- For every decomp FUN def found: a coverage-table row decision —
  ported-elsewhere (reconcile, the `FD07BA` precedent), a new port, or
  an honest GAP row.
- Ports land fn-for-fn in `roster.rs` with the round-52 recorder-idiom
  gates in `tests/roster.rs` (reuse the SRC2-ANIM-2 consume-era idiom —
  the splice gate shows the release-block assertions; the ord7 seams'
  decode-cited contracts in `RosterSys` are the ABI reference).

## Acceptance criteria

- [ ] The gid-0x1030 ordinal table enumerated 1-32 (each slot: export
      name/ordinal, span, classification) or the count corrected with
      the cite.
- [ ] Every newly-found FUN def has a coverage-table row: reconciled /
      ported / GAP (no silent gaps).
- [ ] New ports ride gates green: `cargo test -p hwh-logic --test
      roster` keeps 34+/0; workspace tests 0 failed; clippy 0 on every
      touched file.
- [ ] PROGRESS round entry appended; the readout written.

## Inputs

- `port/docs/readouts/SRC2-ANIM-2.md` (the consume-era evidence + the
  seam-contract method)
- `port/docs/readouts/SRC2-ANIM.md` §Handoff (thread (b))
- `src2/tools/fndump7.py` + `src2/tools/census7.py` (the walk/fixup law)
- `port/crates/hwh-logic/src/roster.rs` (the `RosterSys` ord7 seam docs
  — the gid-0x1068 arm-object law + the four seam ABIs)
- `port/docs/tickets/SRC2-GATES-2.md` + `tests/roster_models.rs` (the
  recorder-idiom precedent — the models file is the GATES lane's; do not
  edit without coordination)

## Output contract

- Readout: `port/docs/readouts/SRC2-ANIM-3.md`
- Next ticket: `port/docs/tickets/SRC2-ANIM-4.md` (or the CEO's route)
