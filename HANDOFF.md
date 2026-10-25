# HANDOFF.md — src2 byte-identical rebuild, end of 2026-10-24 (sessions 41–44)

Resume from this file. Operative manual: `src2/REBUILD.md` (sessions
1–43 addenda; session-44 partial below). Org runs:
`.omc/org/20261024-{1000,1200,1400,1600,1800}/`.

## Standing state (boot-verified at the 17:1x skel27 boot + 16:5x skel43 boot)

- **MAIN16.DLL: 54/57** — seg-57 DGROUP FULLY TIED (135/135 records,
  0 form-mismatches); ord-53 prefix 7,383/7,383 TRUE; image diff =
  ord-1 (+1 B, probe-closed permanent), ord-48 (+18 B, probe-closed
  permanent), ord-53 lot (1,894 B beyond the true prefix). Record
  program CLOSED: residual 119 rows fully attributed (54 st5 + 55
  st2a0 TU-track; 8 Q4 + 2 P2 structurally parked).
- **HH16.EXE: 36/43 · DGUNL.EXE (UNLOCK): 36/43** — unwired
  {1, 2, 5, 31, 39, 42, 43}. W-10a staging is BOOTABLE (predicted
  36/43 was already consumed — the standing build IS the 36/43 boot).
- Census ≈5,5xx records; pads 48/0; `undefined` = {__CG_QUIET}.
- Tree intentionally dirty/uncommitted (owner sweeps; never commit).

## Session-44 state (today's last org run: `.omc/org/20261024-1800/`)

Two lanes wrapped early on the user's end-of-day order, BOTH WITH
ZERO REPO EDITS — the tree is byte-identical to the session-43 close:

1. **001-exe-w10bc** (readout: `readouts/001-exe-w10bc.md`): W-10b
   {5} / W-10c {31} / stretch F1 {42,39} all NOT STARTED (lane was
   mid-Phase-0). Landed: fresh measurements only (twin/fn-count/
   mint-census/fold-law/retirement-precondition — all rc=0, all ==
   spec) + the complete resume kit (generator config for
   `x660b_build.py`, RSP slot positions for A2B/B3A retirements, the
   ord-5 U-block bespoke note, cell-count guidance).
2. **002-m16-tu** (readout: `readouts/002-m16-tu.md`): DECISIVE
   NEGATIVE — no staged corridor route can land the 109 TU-track rows
   (the SEG53C contributors live in the lot, absent from the iso
   zone; TASM twins falsified by the S5/S2A laws). The ONE legal
   route: new BCC -WD corridor TUs per band, byte-matching the owning
   cell band while emitting its rows, retiring the cell range
   same-slot (twin law inverted) — ranked smallest-first
   (O53_025C, 632 B, 4 rows first). Q5 lot: 1,890/1,894 B attributed
   member-by-member; 4-B residue is resume task #1.
3. **CEO-direct landed**: `src2/tools/iso_zone_gate.py` — the P2
   lesson's post-boot gate (every EMITTED marker site adjudicated vs
   iso + NE table: pass / pass-nofold / RESOLUTION MISMATCH / P2 FOLD
   DRIFT; lot-zone sites classified). Current build: rc=0, 41 pass,
   3,692 pass-nofold, 0 drift, 193 lot-zone. RUN THIS after every
   skel27 boot from now on.

## Next session (45) — resume steps in order

1. **Dispatch W-10b/c**: follow `readouts/001-exe-w10bc.md`'s resume
   recipe verbatim (author `x660b_build.py` per its §2 config →
   `ext43_w10b.py` → gate/union → wire → `padord_w10b.py`; ord 5
   first, then 31; stretch F1 {42+39} if room). skel43 lane.
2. **Open the BCC band ladder**: per `readouts/002-m16-tu.md` —
   reconcile the 4-B lot residue, lot public-reference audits, then
   the O53_025C pilot TU with LEDATA+FIXUPP dry-gates BEFORE any
   boot. skel27 lane.
3. **Boot order** (CEO only): skel43 after W-10b/c lands (expect
   38/43 both); skel27 only after a lane lands green edits (the
   standing candidate needs no re-boot). Always run
   `python3 src2/tools/iso_zone_gate.py iso_extract/MAIN16.DLL
   /tmp/s27out/MAIN16.DLL` post-skel27-boot.
4. **Boot commands**: skel27 = `sh src2/skel27/RUNCUT.SH` (poll
   S27-DONE in `.vm/work/SKEL27.LOG`; then cp
   `.vm/work/SKEL27/MAIN16.DLL /tmp/s27out/` + ne_cmp); skel43 =
   `sh src2/skel43/RUN43.SH` (outputs HH16.EXE + DGUNL.EXE).
   Occasional dosbox wedges — kill -9, retry.
5. After W-10b/c: F2 {43} solo → F3 {1} (gated on F2) → F4 {2} →
   the DOS-stub + RC-tail pass (recipe:
   `.omc/org/20261024-1600/readouts/003-bespoke-scope.md` +
   session-40 FileTail).

## Conventions (unchanged)

- CEO owns all VM boots; lanes host-side only; ≤4 lanes, strict file
  ownership (skel43 vs skel27 vs read-only).
- Never hand-edit frozen refs (`decomp/`, `extracted/`, `src/`,
  `iso_extract/`); never byte-patch outputs; no git commits.
- DEF files: printf '\r\n', never the write tool; TASM comments ';'.
- Gates per edit: obj_gate --asm 0-drift, pad_check 48/0, fixdiff
  deltas shrinking, iso_zone_gate post-boot, undefined {__CG_QUIET}.
- Partial-but-green beats complete-but-ungated; every claim needs
  tool-side evidence with commands + rc's in the readout.

## Scoreboard to done

| Binary | Now | Remaining |
|---|---|---|
| MAIN16 | 54/57 | BCC band ladder (109 rows) + lot vacate → file diff = the 2 permanents |
| HH16/UNLOCK | 36/43 each | W-10b {5}, W-10c {31} → 38/43; F1 {42+39} → 40/43; F2 {43}; F3 {1}; F4 {2}; stub+RC tails → 43/43 + full-file |
