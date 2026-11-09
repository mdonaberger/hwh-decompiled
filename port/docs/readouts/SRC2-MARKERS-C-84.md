# Readout — round 84, MarkersC census lane (roster.rs / roll.rs)

## Summary
Closed all 25 DECODABLE-PENDING rows in my two files: 24 retired with
byte cites, 1 moved to CARRIED (the 0x14b6 splice read — its bytes are
verbatim but the C's intent is not byte-decidable). Four port-vs-bytes
BUGS fixed with test cites — the decomp's alloc-size glosses were the
+0x00 vt-table words the class bodies store (PU fn3 0x19 not 0x416, PV
fn3 0x1b not 0x9af, PV fn20 0x57 not 0x54, PU fn19 0x2b not 0x1187).
Nine phantom `RollSys` vt/relay imports removed (span-4 fixup census:
never called); the `Buf54`→`Buf57` doc mentions at roll.rs:62/:174
landed on the corrected `SZ_BUF57` const. Gates green at landing.

## Evidence
- Decode tooling: `tmp/marker_decode.py` + `tmp/markersb_decode.py`
  (span-4 fixup records = far-call operands; span-2 = immediates — the
  classification drives every vt-stamp verdict below). Key decodes:
  - MAIN16 0x1198 fn3 [0x025c,0x0325): `push 0x19` @0x0274; vt word
    0x416 @0x02a1 (+2 patched to 0x040e @0x029f); 5-arg ABI
    (`add sp,0x14` at all four PV callers 0x02a0/0x052c/0x065b/0x0792);
    conditional Ord51Clear @0x02f4 ([+0xc]≠0 → far result → +0x10, else
    +0x10 = 3 @0x030c).
  - MAIN16 0x11a0 fn3: `push 0x1b` @0x0274; vt 0x9af @0x02b0 (+2 →
    0x09a7); fn20: `push 0x57` @0x0c2c; fn21: the same four vt stores
    + cmp34(p+0x44, 2) + Ord21Rel(p,0) + flag-gated Delete1 — no relay
    calls anywhere.
  - MAIN16 0x1198 fn19 [0x0f1c,0x105e): `push 0x2b` @0x0f49; cs-near
    call INTO fn3 @0x0f85; concat34=seg34:0x0e42 @0x0fa6; Ord52Set's
    WORD arg @0x0fbc; xfer34=seg34:0x10a6 @0x0fde; the +0x29 switch
    gating Ord52Chk @0x1016 / cmp34 @0x103b; fn20 PU = the dtor twin.
  - MAIN16 0x11a8: fn24 THE GET = `lcall seg34:0x043f(this+0x72,
    *(arg2+8..0xc))` @0x0cc3, dx:ax passthrough (PORT FIX — was a 0
    stub); fn30/31/32 = three New(1) ctor wrappers (helpers 0x0cff/
    0x0d1c/0x0cff); fn3 engine = New(0xaf) + six seg12:0x1c58 members
    (+0x18..+0x63, stride 0xf) + five `[0x4f0c]`+0x34 msgsends
    (0x3be-0x3c2 tags) + the 0x38-B message struct + two +0x138 calls.
  - MAIN16 0x11b0 fixup census: fn32 = ten ord1:0x14db (0x153a..0x186b)
    + fn25/fn28 imm patches @0x1522/0x1525; fn48 = five (0x2895..0x299a);
    fn0's record: +0xc = the fn48-unwind loader patch (fixup 0x0034),
    the seg1:0x0113 call (0x001e), the ss:[0x14] chain push @0x0052.
  - MAIN16 0x10c8/0x10f8/0x1100 + HH16 0x1030: the fmt literal
    `<< %hd %s %s >>` inline at ds:0x1e42 (seg 57 dump); CastNew
    (HH025C = MAIN16 0x10f8, byte-true: `push 0x37` @0x0274, vt pair
    {0x1990 raw, 0x1988 patched}, +0x23 = 0x80, +0x15 = 0); the base-0x17
    ctor seg19:0x1518 (the p+4 string member); CastDump reads RowRec
    +4/+8 @0x09cb/0x09d3; the ThingRefObj ctor seg26:0x025c adopts the
    lists' [+8..+0xc] pointers via seg34:0x10a6; the space-skip
    `dec eax` + vtable-slot-+4 fetch @0x1413-0x1443; CastCellGet's
    `ja` @0x1ac8 `77 0c` + assert @0x1acf (seg29:0x1a6d); HH16 vt
    tables: slot +0 = descriptors (0x1fc1→0x1f7b / 0x1fcd→0x1fd9,
    "AttrListEl *" bytes at 0x1f6c/0x1fa1), slot +8 = fns (0x1fc9→
    seg7:0x7b7 / 0x1fd5→seg7:0xd0) — the polymorphic-twin law closes.
- Gates (run once, landed green):
  - `cargo test --workspace --release` → **1001 passed / 0 failed /
    29 ignored**
  - `cargo clippy --workspace --all-targets --release` → **0**
  - `cargo run -p hwh-logic --release --bin hwh-play --quiet --
    demo.hhi --first-shot-check` → **P1 DISPATCH SELF-CHECK PASS**
  - `tests/roll.rs` 16 + `tests/roster.rs` 35 (the ctor20/loader/get24/
    vt gates re-pinned to the byte streams; four roll tests renamed/
    re-cited).
- Census: DECODABLE-PENDING table −25 rows; round-84 ledger inserted
  (between the 83 and 85 ledgers); verdict cells re-counted from row
  truth (counter script): **36 DP / 205 VM / 64 CARRIED / 305 total**.

## Files changed
- `port/crates/hwh-logic/src/roll.rs` (sizes, phantom-import removal,
  byte-law docs, get24 render, EH_THROW_PATHS rows, Buf57 mentions)
- `port/crates/hwh-logic/tests/roll.rs` (mock impls + 5 gates re-pinned)
- `port/crates/hwh-logic/src/roster.rs` (10 marker docs retired with
  cites; no behavior change — roster's port was byte-true)
- `port/docs/SRC2-PORT.md` (DP table −25, ledger, count cells 36/205/64/305)
- `port/PROGRESS.md` (round-84 entry)

## Issues / risks
- FLAGGED, NOT TOUCHED (no marker on them): the same decomp size-gloss
  class almost certainly applies to `SZ_C7C` (fn15 "New(0xc7c)"),
  `SZ_C9C`/`SZ_C8C`/`SZ_8DF` and the QUARTET "New 0x1a1d/0x1a0d/0x19f5/
  0x19ed" rows — my four fixes prove the pattern; a follow-up lane
  should re-decode those alloc sites before trusting the sizes.
- The fn15/fn36 call-site offsets in the `concat34`/`xfer34`/
  `ord53_cell36` doc cites are ~14 bytes off vs the fixup census
  (targets themselves are byte-true: 0x0e42/0x10a6/0x3df9).
- RowRec +0x00: no reader/writer exists in any decoded span of MAIN16
  0x10f8 — the port's placeholder is honest but the WRITER band (the
  picker that builds the row records) was not located; if a later round
  finds it, the word0 story may upgrade from "unobserved".
- MarkersD landed round-85 census edits concurrently; I re-based my
  count cells on their post-edit state (61/205/63/329 → 36/205/64/305)
  and verified with a row counter (36+205+64 = 305 = the cells).

## Handoff to CEO (PLANNER)
- The markers campaign's DECODABLE-PENDING backlog is now **36 rows**
  (script_exec 5, textlist 7, thing_vm 4, gridclass 8, overlay 4,
  selector 3, scene/tables 4, tests 1... all outside my two files).
  The proven play: span-4/span-2 fixup classification + the ctor
  prologue scan retires whole clusters per band.
- The flagged size-gloss cluster (SZ_C7C/C9C/C8C/8DF/QUARTET + the
  fn15/fn36 doc offsets) is a ready-made round-85 ticket in roll.rs's
  own band — same tooling, ~1 hour.
- RowRec's writer band (the animation-picker row builder) is the one
  open thread I could not close with in-band bytes.

## Suggested decision
accept — gates green (1001/0/29, clippy 0, demo PASS), 25/25 target
rows closed with byte evidence, census row-true.
