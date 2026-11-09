# Readout — round 86, MarkersE census close-out (the DP sweep final lane)

## Summary
Emptied the DECODABLE-PENDING census: all 36 rows resolved — 27 retired
with byte/data cites, 6 re-domiciled to VM-CAPTURE, 3 to CARRIED. Decoded
the round-84-flagged roll.rs size-gloss cluster (SZ_C7C/SZ_C9C/SZ_C8C/
SZ_8DF/QUARTET — all were vt words, not sizes; the true allocs are the
prologue pushes 0x1d/0x21/0x31/0x4b/0x19-0x19-0x25-0x19, the word =
twin+8 law holding for all eight classes), located and decoded RowRec's
writer band (the +0x00 word is 0x1984, not unobserved), fixed three
port-vs-bytes bugs with test pins, reconciled the census count cells to
row truth with a counter (not arithmetic), and appended the round-86
PROGRESS entry. No commits (per the non-negotiables).

## Evidence
- Tooling: `tmp/marker_decode.py` (NE span decode) + raw-byte scans;
  gid law 0x1000+8·(seg−1). Key decodes (all read-only):
  - MAIN16 seg52 (PU025C) ctors: fn9 `6a 1d` @0x0692, fn12 `6a 21`
    @0x078a, fn15 `6a 31` @0x0a5b, fn27 `6a 19` @0x1404, fn30 `6a 19`
    @0x14ff, fn33 `6a 25` @0x15f2 (stored vt word 0x19fd @0x1629 — the
    decomp glossed the +2 twin target 0x19f5), fn36 `6a 19` @0x190a;
    vt stamps at 0x06c9/0x07ba/0x0aab/0x1440/0x153b/0x1629/0x1946, the
    +2 twins loader-patched via span-2 fixups (0x06c7/0x07b8/0x0aa9/
    0x143e/0x1539/0x1627/0x1944) — every vt word = twin+8.
  - MAIN16 seg53 (PV025C) fn15: `6a 4b` @0x0764, vt word 0x8df @0x07a2,
    twin fixup 0x07a0 → ord53:0x08d7.
  - RowRec: seg32 fn [0x17ce,0x183e) = the 0xc-record class ctor —
    `mov word es:[bx], 0x1984` @0x1811, twin fixup 0x180f → 0x197c,
    New(0xc) @0x17e6, [+4]/[+8] from args @0x181d/0x1829; the builder
    fn [0x0d7b,0x126d) near-calls it @0x0df2 (args (rec, flags23−0x80,
    0x80)) and @0x1018, inserting via Ord5Set(rec, p+0x27) @0x0e22,
    boundary-adjusting +4/+8 @0x0f7b/0x0f8b/0x0fce/0x0fe0.
  - HH16 seg9 (gridclass): all six [VERIFY-decode] spans resolved
    (close_tail tail untouched-ax; plain `add ax,[bp-0xc]`; signed
    `cdq; idiv ebx`; the adc/shl AHSHIFT carry form; the plain
    `add ax,0xe`; NO [bp-4] store in fn [0x24c7,0x26a0); the pool count
    byte `cmp byte es:[bx],0` + vt row cell 0x0aa9+0xd8 = DI0000 0x0b81
    fixup → seg9:0x28a2).
  - MAIN16 seg39 (script_exec): DGROUP 0x2944/0x2949/0x294e/0x2956 read
    "Play"/"Play"/"Silence"/"\\" as plain ASCII, sites raw imms
    @0x026e/0x0387/0x050b/0x065c; the ctor's seg7:0x025c base-ctor call
    writes +0x0a=1/+0x0c=2/+0x0e=0xffff/+0x10=1/+0x12 dword=0; the Z1
    ctor cell @0x05cc lcall fixup @0x05d5 → seg34:0x0e42 = Concat34.
  - MAIN16 seg1: Move1 @0x0f26 = repne scasb + not cx + rep movsb =
    the NUL-inclusive len+1 copy. MAIN16 seg45: no 0xbc alloc exists
    (zero `push 0xbc`/`mov ax,0xbc` in HH16 too); the disp_id 36-B
    cs-jump table [0x07eb,0x080f) enumerated (18 words, 5 distinct
    targets + 0x07d4 ×10). MAIN16 seg27 0x089f-0x08d2: the dup
    fresh-slot store is LIVE (feeds the merge → menu_assign9(0:0)).
  - MAIN16 seg48 0x05d0-0x0601: the SetCel flag setter stamps
    +0xf/+0x11/+0x12/+0x13/+0x17. DGROUP has no 0x55ec (the image is
    0x5196 B) — the VectorCall table is runtime-built.
- **Three port-vs-bytes BUGS fixed (code + test pins + cites)**:
  1. `ord52_build15` allocated `new1(0xc7c)` — re-rendered to the
     byte-true stream (0x31 alloc; guarded ctor-arg Ord24Node fetch;
     in-place shared ctor; Init18(p+0x1d); the Ord24Node/Ord5Set loop);
     `tests/roll.rs` re-pinned.
  2. `ord53_cell36` passed `ord42_put(this_)` — the bytes pass the
     [0x4f50] world pair ([bp+6] never read); call sites corrected to
     0x1a47/0x1a59/0x1a7e/0x1ab2/0x1ae8; trait docs + test updated.
  3. `clip_paste` block 2's Extract34 start arg is **r+1**
     (`mov eax,[bp-0x90]; inc eax`; [bp-0x90] IS r — r2 at [bp-0x94]
     is never read) — the header prose "q+1" was byte-true, the render
     "r2+1" the mis-read; render fixed (unreachable as modeled, test
     still pins the tail law).
- **Census reconciliation (row counter, not arithmetic)**: every verdict
  cell re-counted against its section's actual `| \`` rows — VM-CAPTURE
  declared 211 = 211 actual, CARRIED declared 67 = 67 actual, DP section
  replaced by the closure note; summary table 0/211/67/278.
- **Gates (run once after all edits landed)**:
  - `cargo test --workspace --release` → **1001 passed / 0 failed**
    (29 ignored; 97 result lines, no failures)
  - `cargo clippy --workspace --all-targets --release` → **0 warnings**
  - `cargo run -p hwh-logic --release --bin hwh-play --quiet --
    demo.hhi --first-shot-check` → **P1 DISPATCH SELF-CHECK PASS (rc 0)**

## Files changed
- `port/crates/hwh-logic/src/roll.rs` (size consts renamed to the truth,
  QUARTET_VT, build15 re-render, cell36 world-pair fix, trait doc cites)
- `port/crates/hwh-logic/tests/roll.rs` (build15/cell36/QUARTET pins)
- `port/crates/hwh-logic/src/roster.rs` (RowRec word0 = 0x1984 + writer
  band docs; the picker-row test pins word0)
- `port/crates/hwh-logic/src/gridclass.rs` (10 markers retired with cites)
- `port/crates/hwh-logic/src/script_exec.rs` (5 markers retired)
- `port/crates/hwh-logic/src/textlist.rs` (6 markers retired + the r+1
  render fix + the r2 loop warning fix)
- `port/crates/hwh-logic/src/thing_vm.rs` (1 retired, 3 VM-CAPTURE notes)
- `port/crates/hwh-logic/src/overlay.rs` (1 retired, 3 VM-CAPTURE notes)
- `port/crates/hwh-logic/tests/core.rs`, `tests/forms.rs`,
  `tests/actor_realization.rs`, `tests/animation.rs`,
  `tests/textlist_models.rs` (cites carried/retired in place)
- `port/docs/SRC2-PORT.md` (verdict cells 0/211/67/278; DP section
  closure note; the 6 VM + 3 CARRIED additions; the round-86 ledger)
- `port/PROGRESS.md` (the round-86 entry)

## Issues / risks
- The six VM-CAPTURE moves share one law: the [0x4f0c] APIV cell is
  ZERO in the build image — the font factory / VectorCall table /
  felt arming are runtime-linked surfaces the bytes cannot resolve.
  That is a reclassification (never invented), per the MarkersD
  precedent.
- The three CARRIED moves are golden/capture-authority laws
  (per-actor walk speed, the mouth OPEN-OPEN golden gap, the ACTN
  arg-n capture readout) — doc-grade accepted, not byte-derivable.
- tests/roll.rs:507's census row was STALE (the in-tree [VERIFY] was
  already retired by round 84's byte law; the anchor drifted) — no
  in-tree edit needed; noted in the ledger.
- The block-2 Extract34 render fix is unreachable in the modeled flow
  (test-pinned); its third arg (the far [bp-0x80] pair) is rendered as
  the host's list borrow — the ABI shape (start, end) is preserved by
  the block-1 twin, byte-checked there.

## Handoff to CEO (PLANNER)
- The markers campaign's DECODABLE-PENDING backlog is **0** — the sweep
  is complete. Every retired row carries a byte/data cite; every moved
  row carries its one-line reason in the census sections.
- The campaign's remaining open census is VM-CAPTURE 211 + CARRIED 67
  = 278 rows, parked with their lanes (captures/goldens/doc-grade).
- The roll.rs band is now fully byte-true on sizes, call sites and the
  builder/cell36 streams; the only known open roll thread was RowRec's
  writer band — now closed.
- Gates green at 1001/0, clippy 0, demo PASS — recorded in
  PROGRESS.md round 86.

## Suggested decision
accept — the DP census is empty with byte evidence for every
resolution, three real bugs fixed with test pins, census cells row-true,
gates green at the baseline totals. The markers campaign can close.
