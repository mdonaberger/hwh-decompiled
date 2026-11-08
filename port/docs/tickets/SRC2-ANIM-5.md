# SRC2-ANIM-5
- **Summary**: Optional (CEO may re-route): the ANIM band's remaining
  carried [VERIFY]s — the `+0x10..0x17`/`+0x1c..0x3f`/`+0x40` head cells
  and the vt slot-0 binding — stay OUT unless new byte evidence
  surfaces; the acc-readback thread is CLOSED (round 71).
- **Reported by**: AnimPolish (generalist engineer, ticket SRC2-ANIM-4)
- **Assignee**: CEO (PLANNER) to route
- **Priority**: Low

## Background
SRC2-ANIM-4 decoded the band's only `ord7_range_delete` import site
(seg14 fn [0x4703,0x4e4e) @lcall 0x4e38) and proved acc is a by-value
dword arg: the callee adds into its own `[bp+0xa]` arg stack cell
(`add dword ptr [bp+0xa], eax` at 0x1975/0x1a1a) and the total dies at
the retf; the caller pushes the seed by value (0x4e2e), discards the
far return (`add sp, 0x10` at 0x4e3d), and never re-reads the cell. The
port cut over to `acc: u32` and the [VERIFY] is retired with cite.

## Scope
- CEO decision: route further ANIM-band decode threads, or close the
  band's verification phase (35 roster gates + census gate green).
- The remaining [VERIFY]s (head cells +0x10..0x17/+0x1c..0x3f/+0x40,
  vt slot-0 loader binding) are byte-unanswerable; only runtime or
  loader evidence could retire them.

## Acceptance criteria
- [ ] The band's verification phase is either closed or re-routed with
      a concrete new-evidence source named.

## Inputs
- `port/docs/readouts/SRC2-ANIM-4.md` (the acc decode + cutover)
- `port/docs/readouts/SRC2-ANIM-3.md` (the census)

## Output contract
- The CEO's route (no fixed readout path).
