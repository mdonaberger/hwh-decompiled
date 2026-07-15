# hollywood-asset-dumper

A fast, dependency-free resource extractor for **Hollywood High** (1996, Theatrix
Interactive). Written in Rust, it pulls every image, sound, text string, and
icon out of the game's data files and writes them as standard PNG, WAV, TXT,
BMP, and ICO — with colors that match what the original game renders.

This is the successor to the project's Python extraction scripts
(`unpack_rf.py` + `dump_images.py`), folded into a single ~3-second binary.

## What it extracts

| Source | Type | Output | Count |
|--------|------|--------|-------|
| `*.RF` | `Im08` sprites & backgrounds | `.png` (8-bit indexed, alpha) | 10,972 |
| `*.RF` | `snd ` sound effects & speech | `.wav` (PCM) | 915 |
| `*.RF` | `TEXT`, `STR#`, `STR ` | `.txt` (UTF-8, Mac Roman decoded) | 2,910 |
| `*.RF` | `PICT` | `.pct` (raw, for archival) | — |
| `HH16.EXE` | App & document icons, cursors | `.bmp` + `.ico` | 9 |

Actor sprites render with the **correct palette** — black outlines, white eye
whites, proper skin and clothing tones. See [How colors work](#how-colors-work)
for the gnarly reverse-engineering story behind that.

## Requirements

You need the **raw contents of the Hollywood High CD-ROM** in a directory. The
game stores everything on the disc — it installs only a tiny loader and
registration logic to the hard drive, so the CD files *are* the game.

That directory (referred to here as `iso_extract/`) must contain at minimum:

```
MAIN.RF          ← required: holds the master clut 999 palette
ACTORS1.RF       ← character sprites
ACTORS2.RF
ACTORS3.RF
ACTORS4.RF
SCENES1.RF       ← scene backgrounds
SCENES2.RF
SCENES3.RF
SOUND1.RF        ← audio
SOUND2.RF
SOUND3.RF
SOUND4.RF
SOUND5.RF
ENGINE.RF        ← engine data
HOLLYWD.RF        ← UI chrome, dialogs
HH16.EXE         ← optional: app/document icons + cursors
```

(`UNLOCK.EXE`, `UNMAIN.RF`, `MAIN16.DLL`, `UNMAIN16.DLL` are the registration
binaries and may also be present; they aren't read by this tool.)

**Where to get it:** copy the files directly off an original Hollywood High
CD-ROM, or [grab a copy from Archive.org](https://archive.org/details/hollywood-high_). 'Hollywood High' contains the content for both 'Hollywood' AND 'Hollywood High', so there is only need to grab the latter.

## Build

Requires the Rust toolchain (`cargo`, Rust 1.70+):

```bash
cd hollywood-asset-dumper
cargo build --release
```

The binary appears at `target/release/hollywood-asset-dumper`. There are **no external
dependencies** — the PNG encoder, WAV writer, PackBits decoder, and Mac Roman
table are all hand-written in `src/`.

## Usage

```bash
# defaults: reads ./iso_extract, writes to ./extracted
./target/release/hollywood-asset-dumper

# explicit paths
./target/release/hollywood-asset-dumper /path/to/cd_files /path/to/output
```

The output mirrors the input filename (minus `.RF`), with subdirectories per
type:

```
extracted/
├── ACTORS1/
│   ├── images/   1101_1101.png, 1102_1102.png, ...
│   ├── sounds/   2001_2001.wav, ...
│   ├── text/     ...
│   └── pict/
├── ACTORS2/
│   └── ...
├── MAIN/
│   └── ...
├── SCENES1/
│   └── ...
├── SOUND1/
│   └── ...
└── ICONS/
    ├── progicon_32x32_4bpp.bmp
    ├── progicon_16x16_4bpp.bmp
    ├── zdocicon_32x32_4bpp.bmp
    ├── zdocicon_16x16_4bpp.bmp
    ├── dragcursor_32x32_1bpp.bmp
    ├── rotatecursor_32x32_1bpp.bmp
    ├── cursor_mask_32x32_1bpp.bmp
    ├── progicon.ico
    └── zdocicon.ico
```

Filenames follow the pattern `{resource_name}_{resource_id}.{ext}`.

## How colors work

This was the hardest part. The Mac `.RF` files ship a 256-color lookup table
(`clut` resource ID 999), but feeding sprite pixel indices straight into that
clut produces **wrong colors** — outlines render white instead of black, eye
whites render dark red, and clothing hues are subtly off.

The Win16 engine does **not** use the clut directly. At startup it *realizes*
the palette the same way every 256-color Windows 3.x application does: it
forces the **20 reserved system colors** (palette indices 1–9 and 246–254) into
their canonical VGA slots, finding the nearest game color for each and
**swapping** palette entries. This displacement cascade is what fixes the
colors:

- `clut[80]` (`#b70000`, dark red) is the nearest match to the system
  "dark red" target, so it moves into slot 1 — and slot 80 receives whatever
  was at slot 1 (`#f5f5f5`, off-white). That's why eye whites (pixel index 80)
  render white.
- Pixel index 0 (the sprite outline) maps to realized slot 255 (black).
- The transparent background (index 255) gets a proper PNG `tRNS` alpha entry
  instead of a fuchsia fill.

The exact algorithm (including the 18 target colors for the reserved slots) was
reverse-engineered from `FUN_10f8_05e4` and its callees in `HH16.EXE` and lives
in [`src/palette.rs`](src/palette.rs).

### Format notes

- **Im08** is Theatrix's custom 8-bit indexed sprite format. Pixel data is a
  single PackBits stream (repeat runs can span row boundaries), with rows
  padded to 4-byte boundaries. The 44-byte header stores `anchor_y,
  anchor_x, height, width` directly (not as a Mac Rect).
- **snd** resources use the classic Mac sound format — a command list with a
  `bufferCmd` pointing to a sample header. 16-bit samples are byte-swapped
  from big-endian (Mac) to little-endian (WAV).
- Text resources are **Mac Roman** encoded and decoded to UTF-8.

## Project layout

```
hollywood-asset-dumper/
├── Cargo.toml
├── README.md        ← you are here
└── src/
    ├── main.rs      ← CLI + dispatch
    ├── rsrc.rs      ← Mac resource fork (.RF) parser
    ├── palette.rs   ← clut loading + Windows palette realization
    ├── packbits.rs  ← Apple PackBits decompression
    ├── im08.rs      ← Im08 sprite decoder
    ├── snd.rs       ← Mac snd → WAV
    ├── png.rs       ← zero-dep PNG writer (indexed + tRNS)
    ├── wav.rs       ← RIFF/WAV writer
    ├── text.rs      ← TEXT / STR# / STR decoders
    ├── mac_roman.rs ← Mac Roman → UTF-8
    ├── icons.rs     ← NE-executable icon/cursor extractor
    ├── byter.rs     ← big/little-endian byte readers
    └── pict.rs      ← (placeholder; raw PICT only)
```

## Verification

The extracted counts match the original Python tooling exactly (10,972 PNG,
915 WAV, 2,910 TXT) and the color output was confirmed pixel-perfect against a
screenshot of the game running on real hardware.
