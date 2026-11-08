# SRC2-ANIM-4
- **Summary**: Retire `ord7_range_delete`'s acc-readback [VERIFY] —
  decode the caller at seg14 @0x4e39 (the band's ONE range_delete
  import site) and pin the `[bp+0xa]` cell law the acc caller reads
  back.
- **Reported by**: AnimNext (generalist engineer, ticket SRC2-ANIM-3)
- **Assignee**: CEO (PLANNER) to route — evidence + port-verify lane
  (the ANIM band's decode method, `fndump7.py -v` + census cites)
- **Priority**: Normal

## Background

SRC2-ANIM-3 closed the census thread: HH16.EXE's NE entry table exports
FOUR named ordinals (ord1 `WINNETSETUPDIALOGPROC` → seg2@0x0289, ord2
`SDLOGWINPROC` → seg34@0x0c02, ord3/4 mangled → seg35), none targeting
seg 7 — the wave-2 GAP row's "ordinals 1-6, 8-13" is retired with cite.
The band's real inbound surface is 152 far-fixup sites (self 51, seg13
39, seg14 36, seg15 13, seg19 10, seg31 3), external fn entries 23
offsets / 95 sites + 6 data sites; the census gate
`the_ord7_importer_census_is_pinned` (tests/roster.rs, 35/0) pins it.
No new FUN defs surfaced — the 26/26 span classification stands. The
readout is `port/docs/readouts/SRC2-ANIM-3.md`, PROGRESS round 69.

## Scope

- Decode seg14 (gid 0x1068) fn containing the range_delete call site
  0x4e39 (the run [0x4703,0x4e4e) tail per the census) with the
  round-52 method: span + fixups + the acc-readback argument flow.
- Pin the `[bp+0xa]` cell law `ord7_range_delete`'s [VERIFY] names
  (what the caller passes as acc, what it reads back, and whether the
  port's `[VERIFY]` cite can be retired or must split).
- If the decode shows the port's law diverges from the bytes: fix
  `roster.rs` fn-for-fn with the decode cites; otherwise retire the
  [VERIFY] with the cite only.
- Optionally (same method, if budget allows): the vt slot-0 [VERIFY]
  stays OUT (loader-supplied binding — carried from ANIM-2).

## Acceptance criteria

- [ ] The seg14 caller decoded cite-named (span, the call site, the acc
      argument cell, the readback use) in the readout + the coverage
      row's cite updated.
- [ ] `ord7_range_delete`'s [VERIFY] retired or re-flagged with the
      caller cite; roster.rs/tests touched only if the bytes demand it.
- [ ] `cargo test -p hwh-logic --test roster` keeps 35+/0; clippy 0 on
      every touched file; workspace tests 0 failed.
- [ ] PROGRESS round entry appended; the readout written.

## Inputs

- `port/docs/readouts/SRC2-ANIM-3.md` (the census: the seg14 @0x4e39
  site is range_delete's ONLY external caller)
- `port/docs/readouts/SRC2-ANIM-2.md` (the consume-era method + the
  [VERIFY] ledger)
- `src2/tools/fndump7.py 14 -v` + `census7.py` (the walk/fixup law)
- `port/crates/hwh-logic/src/roster.rs` (`ord7_range_delete` + the
  RosterSys seam docs)

## Output contract

- Readout: `port/docs/readouts/SRC2-ANIM-4.md`
- Next ticket: `port/docs/tickets/SRC2-ANIM-5.md` (or the CEO's route)
