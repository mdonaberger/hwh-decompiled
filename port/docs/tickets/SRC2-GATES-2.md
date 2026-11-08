# SRC2-GATES-2
- **Summary**: Gate-lock the wave-2 ports the same way — a recording `RosterSys`
  mock over `hwh-logic::roster` and a host mock over the GUI script pane's
  seam — with laws cited to `src2/app/…` in each test name/comment.
- **Reported by**: ModelGates (test-gates lane)
- **Assignee**: ModelGates (generalist engineer, continued)
- **Priority**: Normal

## Background

Round 52 (readout `port/docs/readouts/SRC2-GATES.md`) landed the wave-1 gates:
`hwh-logic/tests/src2_models.rs` (24 gates over `actor::Sys`,
`script_exec::ScriptHost`, `textlist::{PaneHost, PropHost, Ord33Host, TextApi}`)
and `hwh-host/tests/chrome_models.rs` (6 gates over `chrome::ChromeHost`).
Workspace is 603 passed / 0 failed / 29 ignored, clippy 0 warnings on all
targets, `hwh-play demo.hhi --first-shot-check` PASS. The same recorder idiom
now applies to the two wave-2 lanes that shipped without gates:
`hwh-logic::roster` (round 50, 1520 ln, `RosterSys` + the shared `Tally`) and
the GUI script pane (round 51, `hwh-editor-gui` + `hwh-editor::doc`'s
`write_facing_op`).

## Scope

- `port/crates/hwh-logic/tests/roster_models.rs`: a recording `RosterSys`
  (mechanical from the trait signatures) + gates over the laws round 50
  ported — CastNew/CastFree/CastDup/CastFieldSet (0x10c8 EC1354), CastTextLoad
  (0x1814, the RecFmt pushes LINE before NAME), CastImport (0x1ca2, the two
  DGROUP templates + the normalize-then-refetch law), CacheLoad (0x0b10, the
  0xfa tag-run loop, the Rec34 17-word build in the C's scrambled store order,
  the flags==0 vs else ctor split), the cast LIST family (0x10f8 HH025C: the
  five wells, the 16-byte cell stride `*(es:bx+8) + idx<<4`), CastDump
  (0x0978, the animation-selection screen's row flushes).
- Assert on the shared `Tally` arithmetic as a packed LONG (low = count,
  +0x02 word = the refund word) — see `prop_free` in `src2_models.rs` for the
  idiom, and note `roster::cast_new`'s "+1 on ALL paths" law.
- A GUI-side gate over the pane seam if it is a trait today; if the GUI's
  seam is concrete, pin the laws through the existing `--nogui` round-trips
  and say so in the readout (no invented abstraction).
- Gates green: `cd port && cargo test --workspace --release` (report exact
  totals over the 603/0/29 baseline), `cargo clippy --workspace --all-targets
  --release` (0 warnings), `cargo run -p hwh-logic --release --bin hwh-play
  --quiet -- demo.hhi --first-shot-check` (PASS).

## Acceptance criteria

- [ ] Every new gate asserts a value, a call ORDER, or a counter — not
      non-throw; each cites the src2 module + in-span offset in the test name
      or its law comment.
- [ ] The roster gate set covers the tally laws (CastNew +1 all paths,
      CastFree −1, CastDup's −0x15 refund, CacheLoad's −0xb/−7 split) and the
      cell-stride law.
- [ ] Workspace totals reported exactly; clippy 0; first-shot PASS.
- [ ] `port/docs/SRC2-PORT.md` gets a round-53 coverage table (gate → law →
      port symbol); `port/PROGRESS.md` gets the round-53 entry.

## Inputs

- `port/docs/readouts/SRC2-GATES.md` (this round's readout: the recorder
  idiom, the collapsed struct-ref record, the Tally packing caveat)
- `port/crates/hwh-logic/tests/src2_models.rs` (style reference)
- `port/crates/hwh-logic/src/roster.rs`, `port/crates/hwh-logic/tests/roster.rs`
- `port/crates/hwh-editor-gui/src/app.rs`, `port/crates/hwh-editor/src/doc.rs`
- `port/docs/SRC2-PORT.md` (round-50/51 coverage tables: the laws to lock)

## Output contract

- Readout: `port/docs/readouts/SRC2-GATES-2.md`
- Next ticket: `port/docs/tickets/SRC2-W3-ENGINE.md` (wave 3: engine core
  0x10d0 + command 0x1188 + world/thing 0x1120/0x10f0/0x1180)
- Ledger appends: `port/PROGRESS.md` round 53, `port/docs/SRC2-PORT.md`
  coverage table. No commits.

## Facts from the roster lane (round 50/52 handoff — use these, don't re-derive)

1. **The seam is one trait**: `hwh_logic::roster::RosterSys` — the C's far-call
   imports, grouped in the file by the C's segment (seg1 far heap, seg2 record
   layer, seg4 ThingRef, seg21 cast family, seg23/29 list ops, seg31 sub-cell,
   seg34 dump flush, plus the script + ord7 slots). Every method carries its
   `src2/app/XY####.CPP` + in-span offset cite in the doc comment, so a mock is
   emitted from the signature mechanically. Steal `Host` in
   `crates/hwh-logic/tests/roster.rs`: a call-log mock (`note(format!(…))`)
   with knobs `alloc_null`, `halloc_null`, `seek: (hi, pos)`,
   `record: [u8; REC_CB]`, `found_type`, `ctor_bytes`/`str_bytes`,
   `drop_value`, `fmt` cell map — gates assert CALL ORDER and field
   arithmetic, not just returns.
2. **Semantics to gate** (the easy-to-get-wrong set): the CacheLoad flag law —
   1 = the +0x1e window fits (and `hi := pos + 0x1d`), 2 = `pos == hi`,
   4 = untyped record, 8 = `!RecIsEmpty(l2)` i.e. l2 EMPTY; the tally
   arithmetic — CastNew +1 on EVERY path (with its three TextListInits priced),
   CastDup's −0x15 refund, the in-arm −7 (SceneObj) / −0xb (ThingRef) split;
   the adopt law — EntryAdopt SHARES the source's buffer, no copy; the `Rec34`
   record build lands in the C's scrambled store order.
3. **Encode, don't fix**: textlist's `cap` carries `len + 1`, so a one-byte
   append into a full list writes the NUL at `buf[len]` and the appended byte
   rides the reserve slack. The gate is the LENGTH law (`p.name.len == 5`);
   the byte contents are slack. The roster gates do this on purpose — keep it.
4. **Corpus gates**: `HWH_ROOT` (default = the cargo manifest's grandparent,
   the repo root) → `hwh_assets::cast::load(&hwh_assets::Assets::open(&root)?)`,
   designs 1..=22, POSE keys `(design, pose)`. The census that must not
   regress: four POSE rows per design (ids 0..3), `x = pose + 1` on all 88
   rows, facing + facing0 = 3 on designs 1-10, and Lilly's pose-3 well as the
   single unmirrored icon (facing0 2).
5. `cast_cell_get` returns `Option<&'a mut FarList>` bound to the `SubCell`
   (the `idx<<4` stride) and asserts on `count > idx` — over-range asserts,
   the walk's last index does NOT. Pin both halves.
6. Recorder idiom note from round 52: a struct-reference argument records as
   its leading tag field (`Script { vt: 0…}`); the `RosterSys` equivalent for
   `&Rec34` / `&RowRec` / the `CacheLoad` frame state is the record's first
   WORD — the C passed those by pointer, so "which record" is the identity
   that matters. Payload laws get asserted on the port's own fields.
