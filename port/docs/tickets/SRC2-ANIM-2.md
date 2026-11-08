# SRC2-ANIM-2
- **Summary**: Upgrade the animation band's fn 0f3e from the compare law
  to the full consume — one evidence round over MAIN16's arm-object
  layout (seg14/seg40), retiring the three [VERIFY]s the DH0000 finish
  flagged — then gate-lock the ord7 family.
- **Reported by**: AnimFinish (generalist engineer, ticket 003)
- **Assignee**: CEO (PLANNER) to route — natural fit: a MAIN16-evidence
  lane (Src2Core2's successor slot) then a gates round
- **Priority**: Normal

## Background

Ticket 003 closed DH0000 16/16 (readout
`port/docs/readouts/SRC2-ANIM.md`, PROGRESS round 61): every decomp FUN
def of HH16 gid 0x1030 ord 7 has a port, the census is fully classified,
`cargo test -p hwh-logic --test roster` is 30/0 and the workspace test
gate was 744/0/29 at the finish. Three [VERIFY]s remain by design,
each because the bytes alone cannot answer them:

1. fn 0f3e's SECOND half (`DH0000` 0x1121..0x1305): after the seventeen
   word compare the C walks the bound record's arm chain via the
   seg14:0xbf7 seam stamping `arm->+0x2d`, copies the ladder
   (memcpy 0x22), accumulates `st->+0x40 += bound->+0x40`, unlinks the
   bound (fn 08a7) and releases it (the release block). The port's
   `ord7_state_eval` rides the compare law the src2 C renders; the
   consume half needs the MAIN16 arm-object layout (what IS +0x1d / +0x2d
   / +0x3d on an arm) — the fixup targets are seg14:0xbf7 (next),
   0xb6d (seek), 0x138a (pos), 0x14ba (resolve), so the arm heap lives
   in MAIN16, not gid 0x1030.
2. The record vt's slot-0 release: the vt data's fixup target 0x1f7b is
   inside the RTTI run (the descriptor stub), not a FUN — the port
   dispatches to `ord7_anim_free` directly [VERIFY].
3. fn 1378's `right = rec->+8` in the `cur->+0x40 == pos` branch
   (0x14b6) reads the ARG rec, not the walked `cur` — per the bytes;
   reachable-in-theory only when the walk advanced to an exact boundary.

## Scope

- Evidence pass over MAIN16.DLL's arm-object family (the seg14 seams'
  home — census/crosswalk tools in `src2/tools/`, the twin map in
  `src2/target/`): pin the arm struct (the +0x1d size, +0x2d marker,
  +0x3d run-byte, the chain link) with offsets-as-law, and the four
  seams' arg/return contracts (`14:b6d` seek's out-cell, `14:14ba`
  resolve, `14:bf7` next, `14:138a` pos).
- Upgrade `roster::ord7_state_eval` to the full consume (the fn-0f3e
  second half) behind the SAME call sites (fn 1378's re-eval walk, fn
  18e8's `found` re-eval); keep `animation_selected`'s picker law
  untouched.
- Gate-lock: extend `tests/roster.rs`'s ord7 gates to the consume
  semantics (the arm stamping order, the ladder adoption, the +0x40
  accumulate, the unlink+release block) — the recorder idiom Src2Gates3
  documented (their parting note: release_count rides the ONE shared
  packed ss:[0x10] tally cell the cast-band gates also assert).

## Acceptance criteria

- [ ] The three [VERIFY]s above are resolved or re-flagged with a cite
      that names WHY the bytes can't answer (no silent upgrades).
- [ ] `cargo test -p hwh-logic --test roster` green with the new gates;
      workspace tests 0 failed; clippy 0 on every touched file.
- [ ] `port/docs/SRC2-PORT.md` coverage row for fn 0f3e updated (the
      consumption half no longer "beyond the src2 C's render" once
      landed); PROGRESS round entry appended.

## Inputs

- `port/docs/readouts/SRC2-ANIM.md` (the finish's evidence + handoff)
- `port/PROGRESS.md` round 61
- `port/crates/hwh-logic/src/roster.rs` (the ord7 family, the trait
  seams with their fixup cites; `ord7_state_eval` is the seam to grow)
- `src2/app/DH0000.CPP` + `src2/target/hh16-p1-roll1-2026-10-21.{json,md}`
  + `src2/tools/fndump7.py` (the census/walk law)
- `port/docs/tickets/SRC2-GATES-2.md` + `tests/roster_models.rs` (the
  recorder-idiom precedent)

## Output contract

- Readout: `port/docs/readouts/SRC2-ANIM-2.md`
- Next ticket: `port/docs/tickets/SRC2-ANIM-3.md` (or the CEO's route)
