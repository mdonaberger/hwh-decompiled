# Ticket 005 — hwh-assets: clut, palette realization, snd/text decode

- **Phase:** 1 — Assets
- **Depends on:** 004
- **Extends:** `recomp/crates/hwh-assets/`
- **Reference code (port):** `hollywood-asset-dumper/src/{palette,snd,wav,text,mac_roman}.rs`
- **Original:** palette realization = `FUN_10f0_02b6` (HH16.EXE seg 10f0), RE'd from `FUN_10f8_05e4`

## Background

Sprites index into a 256-color palette, but the Win16 engine does **not** use `MAIN.RF`
clut 999 directly. At startup it *realizes* the palette the way every 256-color Windows
3.x app does: it forces the **20 reserved system colors** (indices 1–9 and 246–254) into
their canonical VGA slots by finding the nearest game color for each and **swapping**
palette entries. The displacement cascade is load-bearing: `clut[80]` (dark red) ends up
in slot 1, and slot 80 receives the off-white — which is why eye whites (pixel index 80)
render correctly. A naive clut lookup produces white outlines and red eye whites. The
algorithm (18 reserved target colors + nearest-match swap) is already implemented and
verified in `hollywood-asset-dumper/src/palette.rs`.

Sounds are `snd ` resources → 22 kHz mono 16-bit PCM (915 WAVs in `extracted/sounds/`).
Text resources (`TEXT`, `STR#`, `STR `) are mac_roman encoded (2,910 files in
`extracted/text/`).

## Tasks

- [ ] Port `palette.rs` into `hwh-assets`: `load_clut999(&ResourceLibrary) -> Palette256`
      and `realize(&Palette256) -> Palette256` (the reserved-color swap cascade). Keep
      the constants and ordering exactly as the dumper has them.
- [ ] Port `snd.rs`/`wav.rs` → in-memory `Pcm22k { samples: Vec<i16> }` accessor
      (`resource(type_="snd ", id)` → PCM). No file I/O needed by the engine itself
      beyond the .RF source.
- [ ] Port `text.rs`/`mac_roman.rs` → `StrsResource` (STR# indexed access) and
      mac_roman→UTF-8 conversion helpers used by dialogs and the script editor.
- [ ] Tests:
  - Palette realization output byte-matches a fixture generated from the dumper
    (generate the fixture now via a tiny script into `recomp/crates/hwh-assets/tests/fixtures/`).
  - Eye-white invariant: realized slot 80 ≈ white; slot 1 = dark red (assert actual RGB
    triples from the fixture).
  - `snd ` id 1538 decodes to PCM whose length matches `extracted/sounds/1538.wav` data.
  - One STR# resource round-trips through mac_roman decode.

## Acceptance criteria

1. `cargo test -p hwh-assets` passes including palette fixture comparison.
2. Realized palette is exposed as the single source of palette truth for `hwh-host`
   (later tickets must not re-derive it).
3. Crate remains dependency-free.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-assets -- --nocapture
```

## Checker notes

Verify the port didn't "simplify" the swap cascade (compare against dumper
`palette.rs` — nearest-match search order and swap direction matter). Verify the palette
fixture is committed so the test doesn't depend on regenerating from `iso_extract/`
(which is gitignored and may be absent on other machines).
