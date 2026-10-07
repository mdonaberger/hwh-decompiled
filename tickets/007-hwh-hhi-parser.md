# Ticket 007 — hwh-hhi: .hhi text parser

- **Phase:** 2 — Play files
- **Depends on:** 001
- **Creates:** `recomp/crates/hwh-hhi/`
- **Reference code (port):** `hhi-reader/src/main.rs` (669-line complete parser)
- **Original:** seg 11c0 scanf templates; spec in `HHI_FORMAT.md` (authoritative)

## Background

A `.hhi` file is a plain-text screenplay (CRLF): `Header:` (9 numeric fields + 93-byte
`0xF1`-filled padding block), repeated `Char:` lines, `Chunk: N` bodies of free text
with inline `<< opcode args >>` commands, and `Map:` slot indexes. The original parses
with exact scanf-style templates in MAIN16.DLL seg 11c0 — these strings ARE the format
contract:

- `Header: %hd %ld %ld %hd %hd %hd %hd %hd %hd` → version (110), totalLength,
  chunkLength, sceneId, reserved, numChars, flag
- `Char:` via `"%s%s%02d%02d%02d%02d%02d%02d%02d%4d"` → slotIndex, displayId, name
  (null-terminated, `\s` = escaped space), gender (1=m/2=f), bodyType (selects Im08
  sprite range), voiceType (TTS profile 1–10), poseGroup, reserved, costume.
  Character 0 is always the Narrator.
- `Map:` via `"%02d%02d%04d%2d%02d%02d%02d"` → startOffset, length, charId, slotType
  (1=speech, 2=narration, 4=sentinel with offset −1)

`hhi-reader` already parses all of this correctly. Port it into a library crate.

## Tasks

- [ ] Port the parser from `hhi-reader/src/main.rs` into `hwh-hhi` (lib): types
      `Play { header, chars, chunks, maps }`, `CharDef`, `Chunk`, `MapSlot`, and a
      command tokenizer for `<< ... >>` with the documented opcodes
      (1 Pose, 2 Mood, 3 MoveTo, 4 Facing, 5 Sound, 7 Speak, 9 Title, 13 Beat,
      15 Animate, 16 Visibility, 17 WordReplace, 18 Shot, 19 Action).
- [ ] Preserve original parse quirks as behavior, with tests pinning each:
      CRLF mandatory, `\s` space escaping in names/words, the 93-byte padding block
      (must round-trip byte-exact), Map sentinel slot (type 4, offset −1), `scanf`-ish
      numeric field widths (`%02d` etc.).
- [ ] Provide `Play::parse(&[u8]) -> Result<Play, ParseError>` where errors carry byte
      offsets, plus a `write`/serialize path only if needed for round-trip tests
      (serialization exactness is NOT required — parsing is).
- [ ] Tests: parse `demo.hhi` and `bioclass.hhi` from repo root; assert counts and
      spot fields against `hhi-reader` output (run `hhi-reader` once, embed its summary
      as the expected fixture); parse every play under `the_exchange/` without error.
- [ ] Update `recomp/PROGRESS.md` with seg 11c0 template rows → `matched`.

## Acceptance criteria

1. `cargo test -p hwh-hhi` passes (demo + bioclass + all exchange files).
2. Format templates are asserted in tests as constants matching the seg 11c0 strings.
3. Crate is dependency-free; no I/O in the parse path (bytes in, types out).

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-hhi -- --nocapture
../../hhi-reader/target/debug/hhi-reader ../demo.hhi   # compare counts vs test fixture
```

## Checker notes

Confirm the port kept the escaped-space (`\s`) and fixed-width numeric handling — the
easy way to "simplify" this parser (split on whitespace) breaks names like
`Gus\sTheater` and Map offsets. Confirm the padding block isn't discarded (the engine's
byte-offset Map indexes depend on the exact body layout).
