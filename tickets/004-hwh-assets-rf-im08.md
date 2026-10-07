# Ticket 004 — hwh-assets: .RF container + Im08 + PackBits

- **Phase:** 1 — Assets
- **Depends on:** 001
- **Creates:** `recomp/crates/hwh-assets/` (resource-fork + sprite decode)
- **Reference code (port, do not reinvent):** `hollywood-asset-dumper/src/{rsrc,im08,packbits,byter}.rs`
- **Original:** `decomp/unmain16_raw.c` (resource manager), `src/util/resource_manager.cpp` (stub — semantics land in ticket 006)

## Background

The game stores all art as Mac HFS `.RF` resource forks: `MAIN.RF` (master palette,
clut 999), `ACTORS1–4.RF` (sprites), `SCENES1–3.RF` (backgrounds), `SOUND1–5.RF`,
`ENGINE.RF`, `HOLLYWD.RF` (UI). Sprites/backgrounds are `Im08` resources: 44-byte
mixed-endian header (bytes 0–7 `anchor_y,anchor_x,height,width` as BE i16 — dimensions
stored directly, NOT a Mac Rect; bytes 12–15 pixel offset LE u32; 32–35 compressed size;
36–39 mask offset; 40–43 mask size), PackBits-compressed pixels with 4-byte row padding
(`rowBytes = (width + 3) & ~3`), and a mask section holding **QuickDraw Region** data
for transparency.

Actor sprite IDs follow `{characterIndex}{poseGroup}{frame}` (Gus pose 1 = `11101`–
`11113`). The dumper already decodes all of this correctly (10,972 images verified
pixel-for-pixel against the original palette) — **port it, don't redesign it**. The
engine needs decoded pixel indices + mask + anchor/width/height, not PNG output.

## Tasks

- [ ] Port `rsrc.rs` (`.RF` map parse, `read_resource_data`), `byter.rs` (reader helper),
      `packbits.rs`, `im08.rs` into `hwh-assets` as a library. Keep function shapes and
      names close to the dumper; add rustdoc citing the Im08 field layout above.
- [ ] API shape (at minimum):
      ```rust
      pub struct ResourceLibrary { /* loaded .RF maps */ }
      impl ResourceLibrary {
          pub fn load_dir(path: &Path) -> Result<Self>;
          pub fn resource(&self, type_: &[u8; 4], id: u16) -> Option<&[u8]>;
          pub fn im08(&self, type_: &[u8; 4], id: u16) -> Result<DecodedIm08>;
      }
      pub struct DecodedIm08 { pub width: i16, pub height: i16,
          pub anchor_x: i16, pub anchor_y: i16,
          pub pixels: Vec<u8> /* rowBytes-padded indices */, pub mask: QdRegion }
      ```
- [ ] Implement enough QuickDraw Region parsing for the masks actually present
      (rect + region ops); document any region opcode not encountered.
- [ ] Tests: decode every `Im08` in every `.RF` under `iso_extract/` and byte-compare
      the decoded pixels against the dumper's PNG output in `extracted/images/`
      (re-encode with the dumper's `png.rs` logic or compare checksums via a test-only
      PNG encoder). At minimum: exhaustive pass over ACTORS1 + SCENES1, sampled pass
      over the rest, plus a golden fixture for one known sprite (e.g. 11101).

## Acceptance criteria

1. `cargo test -p hwh-assets` passes, including the exhaustive decode-vs-extracted check.
2. `DecodedIm08` carries anchor/width/height (the dumper's PNG pipeline drops them for
   output, but the values are in the header and the engine needs them for placement).
3. Crate has zero dependencies.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-assets -- --nocapture
grep -A3 '\[dependencies\]' crates/hwh-assets/Cargo.toml   # empty
```

## Checker notes

Spot-check the port against the original dumper source: PackBits row padding (4-byte),
mixed endianness in the header (BE dims, LE offsets), and that mask parsing doesn't
silently skip unknown QuickDraw opcodes (it should error or log). Confirm tests actually
compare against `extracted/images/` content, not just "decodes without error".
