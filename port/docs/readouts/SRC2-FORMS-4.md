# Readout — SRC2-FORMS-4 (FormsFinish, round 73)

## Summary
Accepted the round-65 forms band closures and swept the ticket's four
surviving [VERIFY] clusters with fresh HH16.EXE byte decodes (the
decode window opened: a complete NE fixup-record parser over segments
4/5/8 = 0x1018/0x1020/0x1038, its record layout proven against known
facts before use — seg 3 = 359 fixups ✓ census, seg 5 = 274
all-internal ✓ forms.rs). DI0000 and the neighbor gid 0x1040 are
decomp-skipped in hh16_raw.c, so these decodes are first renders.
All four clusters retired with byte citations; the same decode window
also retired the dispatcher-adjacent markers ([VERIFY-arg-map], the
prelude's bare [VERIFY]) and two neighboring wipe markers
([VERIFY-al], [VERIFY-alias]) — the latter two with REAL PORT FIXES
(the wipes loop internally; the dispatcher passes w2 as the step;
wipe_y's paint push order corrected). Band site tables unchanged —
the decode CONFIRMS their order (tests/forms.rs 29 green, untouched
tables). SRC2-PORT.md coverage rows 562-564/581/583 updated; Round 73
appended; PROGRESS.md round 73 appended. Nothing committed (repo law).

## Evidence
Decoder: `tmp/ne_fixups_full.py` + `tmp/forms_decode.py` (fixup
records sit AFTER the segment image per `src2/tools/twin_map.py`'s
proven layout: WORD count + 8-byte records, soff = WORD@+2, target =
WORD@+4/+6).

1. **fn 0x2a5d (the dispatcher's case-0 body), [0x2a5d,0x2acd) 112B
   fx3** — DECODED: a THIRD WIPE MARCH over the DGROUP rect
   [0x0ffc..0x1004): chk(8) (0x2a67; fixup → seg1:0x41cb, the shared
   chk helper); si = [bp+6] (w2) with the 0xa default; the 4-word
   rect copied to [bp-0xa..-4]; while [bp-8] > 0 (0x2abf): [bp-8] -=
   si, [bp-4] += si (0x2a94/0x2a97 — the rect expands vertically);
   the paint pair each step (fixups 0x2aac → gid-0x10a0:0x0e9,
   0x2ab4 bare → gid-0x1110:0x1800) with the bare paint's AL ending
   the march; pop si; retf. NOT the 0x2271 relay ([VERIFY-0x2a5d] /
   [VERIFY-semantics] retired). The dispatcher decode also pinned:
   ALL 13 near-call targets (0x3c62 `e8 f8 ed` → 0x2a5d … 0x3ce7 →
   0x3ba7), the 13-word cs table at 0x3d2f (words = the arm bodies,
   NOT in call-target order), the arg map (0x3c44 `8b 76 08` si =
   [bp+8] = w2, 0x3c47 `8b 7e 0a` di = [bp+0xa] = m1 —
   [VERIFY-arg-map] retired), and the prelude fn [0x10b0,0x10c9) =
   chk(0) + push cs; near call → 0xeb7 (THE TICK-ENGINE TWIN; the
   pushed cs makes its retf land back) (bare [VERIFY] retired).
2. **The quartet 0x364c/0x373d/0x382d/0x391d** — DECODED as THE
   EDGE-EXPAND WIPE: chk(0x20); a 16-word DGROUP quad per arm into
   four interleaved stack rects (A [bp-0xa..-0x2), B [bp-0x12..-0xa),
   D [bp-0x1a..-0x12), C [bp-0x22..-0x1a)), quad source +0x20 per arm
   ([0x1024]/[0x1044]/[0x1064]/[0x1084]); the 4-op march — C's edge
   toward the arm's side (0x364c C w3 += → 0x200; 0x373d C w1 −= → 0;
   0x382d C w0 −= → 0; 0x391d C w2 += → 0x1e0), D recedes, B/A
   converge; TWO paint pairs (B/A with dword [0x62d2], C/D with
   [0x6316]); the B→A 4-word adopt; the bare paint's AL gate.
   BYTE DIFF (difflib over the four arms): the 241/240/240/241 split
   = the ONE-BYTE GATE ENCODING — 0x364c `81 7e e4 00 02`/`7c 96` jl
   (C w3 < 0x200) and 0x391d `81 7e e2 e0 01`/`7c 96` jl (C w2 <
   0x1e0) use the 7-byte imm16 compare, 0x373d `83 7e e0 00`/`7f 97`
   jg and 0x382d `83 7e de 00`/`7f 97` jg the 6-byte zero compare
   (the `eb` spans ride the gate size: 0x63/0x07 vs 0x62/0x06); the
   16×7B copy literals are uniform — the doc's "drop one byte of the
   literal payload" guess is WRONG, retired. Per-arm md5s
   0304c997…/4f76a9c3…/07e88c19…/8e2a1229… ([VERIFY-per-arm-diff]
   retired).
3. **The fx62 pointer-table run [0x0aa1,0x0bd9)** — DECODED: md5
   4e5ed131 ✓ (byte-exact); [0x0aa1,0x0b95) = a 61-cell dword grid —
   60 loader-relocated far fn pointers (26 DI0000 band starts + the
   SIB twins 0x07ce/0x0f94/0x1173 + 0x0c2a + slot 0 → the run's own
   tail 0x0b95; 33 fns of the neighbor segment gid 0x1040, which is
   decomp-skipped with no src2/app render; 0x0bd9 targeted twice) +
   cell 1 the one literal NULL; [0x0b95,0x0bd9) = a 68B data tail
   (dwords {0x011c,3}/0x26/{0x1077,3}/0x3c, word runs, the ASCII run
   "CC" "hn" "RF" "il\0", two stray far ptrs 0x0bb3→0x0bd9 /
   0x0bc5→0x0c2a) — 62 fixups total ✓. THE CONSUMER byte-proven:
   fn 0x0352 (the band's 102B fn) = THE 0x11c-RECORD CTOR — null arg
   → FarAlloc(0x11c) (0x036e fixup → seg1:0x415e, the roster law's
   helper), init lcall → gid-0x1040 fn 0x0000 (0x0386), the record
   stamp word +0 = 0x0aa9 (0x0396, literal) and word +2 = 0x0aa1
   (the 0x0394 2-byte fixup) — BOTH near offsets INTO the grid —
   dword +0x118 = 0 (0x039e), the ss:[0x10] tally +1, dx:ax out;
   fn 0x03b8 sets es:[bx+0x118] = the arg dword
   ([VERIFY-slot-semantics] retired; the full vtable dispatch path
   stays [INFERENCE]).
4. **The window-band span frames** — BYTE-VERIFIED by walking all 49
   band entries with the census spans: every one of the 48 code fns
   decodes from its census start to exactly its census end, tail
   `retf`, uniform prologue `8c d0 90 45 55 8b ec 1e`; the
   [0x00a9,0x00cf) fn leaves its 0x00cf pad byte to the runs ledger
   (fns 7010 + runs 1141 = 8151 OK); the 0x0bd9/0x0cb2 tails are
   byte-equal (`83 c4 04 eb 00 eb 02 33 c0 5e 1f 5d 4d cb`).
5. **Same-window neighbors** (served the sweep's summary line, one
   decode each): [VERIFY-al] — the wipes LOOP internally (0x35c8 gate
   `83 7e f8 00`/`7f ca` jg body; 0x35c2 `or al`/`je 0x35c8`
   continues; 0x35c6 `jmp 0x35ce` exits) — the C render's
   one-step-per-entry collapse SUPERSEDED; port fix: `ord5_wipe_x`/
   `ord5_wipe_y` now loop until the gate exits or the paint's
   AL != 0. The dispatcher's wipe arms pass **w2** as the step (the
   second push lands at [bp+6]) — the hardcoded 0 superseded. Port
   fix: case 3/11 pass w2. [VERIFY-alias] — wipe_y pushes [bp-0x12]
   (words 4..8) FIRST (0x3b75 `8d 46 ee`) and [bp-0xa] (words 0..4)
   second (0x3b7a `8d 46 f6`) — the port's arg order swapped to the
   byte order. Tests updated to the loop + byte-order + AL-break laws
   (`paint_flag = 1` break cases added); 29/29 green; the band site
   tables untouched.

Gates at landing (run once, settled):
- `cargo test --workspace --release` → **960 passed / 0 failed / 29
  ignored**
- `cargo clippy --workspace --all-targets --release` → **0 warnings**
- `cargo run -p hwh-logic --release --bin hwh-play --quiet --
  demo.hhi --first-shot-check` → **P1 DISPATCH SELF-CHECK PASS**

## Files changed
- `port/crates/hwh-logic/src/forms.rs` — doc upgrades (dispatch,
  prelude, case_body seam, fn2a5d, quartet, wipe pair, wipe_paint
  seam, win_span, ptr_table_run ×2, band header); fn fixes:
  `ord5_wipe_x`/`ord5_wipe_y` internal loops + wipe_y paint order;
  dispatch arms 3/11 pass w2.
- `port/crates/hwh-logic/tests/forms.rs` — the two wipe gates + the
  dispatch walk's wipe-arm wording updated to the decoded laws.
- `port/docs/SRC2-PORT.md` — rows 562/563/564/581/583 updated;
  Round 73 appended.
- `port/PROGRESS.md` — round 73 appended.
- `tmp/ne_fixups_full.py`, `tmp/forms_decode.py` — the decode
  tooling (kept: cited in the round entry; tmp/ is the census
  scratch area).

## Issues / risks
- The decode CORRECTED two port behaviors (the wipe loop, the wipe
  step arg) and one paint arg order — behavior-level fixes beyond
  doc polish, all byte-cited. Any downstream consumer of the wipe
  fns' paint counts would see more paints per entry now; the workspace
  gates (incl. the first-shot self-check) stay green, and no other
  suite exercises the wipe fns.
- The full vtable dispatch path (who CALLS through the grid's far
  ptrs at runtime) stays [INFERENCE] — the ctor/setter/field bytes
  are proven, the call path is not statically resolvable without
  following gid 0x1040.
- Out-of-scope residual markers in forms.rs (untouched, not in this
  ticket's four clusters): [VERIFY-alias] on `ord3_devmode`'s memset,
  [VERIFY-case-map] on `ord6_mci`, [VERIFY-arg] ×2 on the clip fns,
  [VERIFY-encoding] on `FarPtr::next`, [VERIFY-cx-encoding], the bare
  [VERIFY] on `mci_open_probe`, and similar — a future decode window
  of the DG0000/DE0000 bands could retire them the same way.
- The neighbor segment gid 0x1040 (33 of the grid's 61 fn targets,
  decomp-skipped, no src2/app render, ~11.9KB) is now CITED by the
  grid decode but remains unported — a CEO-level scope decision (new
  band), flagged here rather than ticketed.

## Handoff to Main (CEO)
Ticket closed: all four clusters retired with byte evidence, no
silent carry-over; gates green (960/0/29, clippy 0, first-shot PASS);
site tables unchanged and decode-confirmed. Open threads are
optional, not blockers: (a) the residual small markers listed above,
(b) the gid-0x1040 band (the grid's other half) as potential future
scope. No next ticket written (the ticket's contract: report closure
unless verification opened new work — it opened only optional scope).

## Suggested decision
accept — the four clusters are retired with decode citations, the two
surfaced port deviations are fixed byte-precisely, and all gates are
green at 960/0/29 with clippy 0 and the first-shot PASS.
