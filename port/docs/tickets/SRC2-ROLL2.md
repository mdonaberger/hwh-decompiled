# SRC2-ROLL2
- **Summary**: Port the band-closing gids 0x1190 (PR025C) + 0x11b8 (PT0000) to `hwh-logic::roll` — closes the MAIN16 0x1190–0x11b8 "sprite-class + tails" band.
- **Reported by**: RollBands (SRC2-ROLL, round 60)
- **Assignee**: Src2Roll2
- **Priority**: Normal

## Background
Round 60 landed the band's four middle rolls as `hwh-logic::roll`
(`src/roll.rs` + `tests/roll.rs` + the round-60 coverage table in
`port/docs/SRC2-PORT.md`): gid 0x1198 PU025C, 0x11a0 PV025C, 0x11a8
PW025C, 0x11b0 PS0000 — all 19 rendered bodies ported fn-for-fn over the
`RollSys` trait, 16 gates green (standalone; the workspace run fires via
`bg_roll_gates`). The inventory row "0x1190–0x11b8 | MAIN16 | 5 modules |
708 ln | sprite-class + tails" closes with the two remaining rolls:
`PR025C` (gid 0x1190, ord 51 @ 0x0000 — THE KERNEL/USER) and `PT0000`
(gid 0x11b8, ord 56 @ 0x0000 — THE RTL8 EH twin).

## Scope
- Port `src2/app/PR025C.CPP` + `src2/app/PT0000.CPP` fn-for-fn into the
  EXISTING module `hwh-logic/src/roll.rs` (append the two band sections;
  do not re-shape the landed PU/PV/PW/PS sections) + gates appended to
  `tests/roll.rs` on the same recording `MockRoll`.
- The cross-band edges round 60 pre-carried, now to be cited from the
  PR/PT side: PU025C's header closes with the 64-B run [0x19e5,0x1a25)
  (038f6d84, 12 fx) "= ord40@0x2683"; PS0000's fn11-15 "all five pair
  with ord56:0x0000/0x0304 — the virtual-unwind pair" (PT0000 is the
  PS0000 twin — the roll-6 ord43/44 shared-TU law applies); PR025C is
  the ord-51 def site the PU025C scene driver cites `Ord51Clear`
  (ord51:0x1dfe) INTO (already a `RollSys::ord51_clear` import).
- Style law unchanged (port/docs/SRC2-PORT.md top + round 60's section):
  same decomposition/names/arithmetic, imports → `RollSys` (extend it,
  doc-cite every new method), [VERIFY] on implicit semantics, EH trio
  cells/constants as the family-shape data (PR/PT headers carry their
  trio rows — check whether PT shares PS's cells; PR @ 0x0000 like PS —
  the two RTL/kernel rolls close the 6-gid band's def-site table).

## Acceptance criteria
- [ ] Both gids complete: every rendered body ported; every header fn
      slot ported/gap-noted with cite in a round-61 coverage table.
- [ ] `tests/roll.rs` extended: observable laws for PR + PT (counters,
      the EH pair, the trio stamps).
- [ ] Workspace gates green once, totals reported: `cargo test
      --workspace --release`, `cargo clippy --workspace --all-targets
      --release` (0), `hwh-play demo.hhi --first-shot-check` (PASS).
- [ ] PROGRESS round 61 + coverage table appended to SRC2-PORT.md. Do
      NOT commit.

## Inputs
- `src2/app/PR025C.CPP`, `src2/app/PT0000.CPP` (headers = fn inventory +
  byte evidence: census6 rows, `/tmp/p1r7/main16_ord51.bin` /
  `main16_ord56.bin`).
- `port/crates/hwh-logic/src/roll.rs` (the landed four bands + `RollSys`
  — extend, don't fork).
- `port/crates/hwh-logic/tests/roll.rs` (the recording `MockRoll`).
- `port/docs/readouts/SRC2-ROLL.md` (round-60 readout) + the round-60
  coverage table in `port/docs/SRC2-PORT.md`.
- Live lanes to respect: Src2Core (`core.rs`), Src2Gates2 (gates file),
  Src2AnimBand (`roster.rs`) — message before touching shared files.

## Output contract
- Readout: `port/docs/readouts/SRC2-ROLL2.md`
- Next ticket: `port/docs/tickets/SRC2-ROLL3.md` (candidates: the
  remaining wave-3 bands after Src2Core's 0x10d0/0x1188 land, per the
  ledger's wave plan)
