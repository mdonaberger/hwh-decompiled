![Hollywood High Decompilation Experiment](https://m1s5.c20.e2-5.dev/files/images/hwhde.png)

# Hollywood High (1996) — Reverse Engineering & Preservation

An attempt at decompiling and preserving Hollywood High, a 1996 educational CD-ROM title by Theatrix Interactive. Originally released for Windows 95 and Mac OS, the game allowed students to write scripts and animate scenes with a cast of talking characters — a product of the mid-90s multimedia boom and a fascinating example of early interactive storytelling technology.

This project is an effort to ensure that the logic, assets, and functionality of Hollywood High remain accessible for educational and historical study.

## What's Inside

| Path | Description |
|------|-------------|
| `iso_extract/` | Original binaries and Mac HFS resource forks (.RF) extracted from the CD-ROM ISO |
| `src/` | Ghidra decompilations of all four executables (C source) |
| `unlock-rs/` | Modern Rust reimplementation of the UNLOCK.EXE registration utility (macOS ARM64) |
| `scripts/` | Python tools for asset extraction and key generation |
| `extracted/` | Recovered game assets — 10,972 images, 915 sounds, 2,910 text files |
| `keygen.html` | Self-contained HTML keygen with chiptune music and demoscene effects |
| `KEYGEN.md` | Detailed writeup of how the unlock algorithm was discovered and reversed |

## Keygen — Fully Reversed

The registration system has been completely reverse-engineered and verified on real Windows XP hardware. The algorithm was found in segment 51 of `MAIN16.DLL`, hidden behind unresolved far calls that required manual parsing of NE relocation records in the gaps between segments.

See **KEYGEN.md** for the full story, including the x86 assembly, the lookup table, and the real-hardware verification.

- `scripts/keygen.py` — Command-line Python3 keygen
- `keygen.html` — Portable HTML keygen with Win95 aesthetic, chiptune, and demoscene effects

## Asset Extraction

The `scripts/unpack_rf.py` tool extracts all media from the 16 Mac HFS resource fork (.RF) files on the disc.

### Results

| Type | Count | Format | Source |
|------|-------|--------|--------|
| Images | 10,972 | PNG | `Im08` resources (8-bit indexed, PackBits compressed) |
| Sounds | 915 | WAV (16-bit, 22kHz mono) | `snd ` resources |
| Text | 2,910 | TXT | `TEXT`, `STR#`, `STR ` resources |
| PICT | 1 | PCT | `PICT` resources |

### Image extraction by file

| Resource File | Images | Sounds |
|---------------|--------|--------|
| ACTORS1.RF | 3,823 | 83 |
| ACTORS2.RF | 2,550 | 87 |
| ACTORS3.RF | 1,744 | 56 |
| ACTORS4.RF | 2,506 | 72 |
| MAIN.RF | 139 | — |
| SCENES1.RF | 76 | 20 |
| SCENES2.RF | 72 | 19 |
| SCENES3.RF | 52 | 10 |
| SOUND1–5.RF | — | 568 total |
| UNMAIN.RF | 10 | — |

### Usage

```bash
cd /tmp && python3 /path/to/scripts/unpack_rf.py
```

Requires Python 3 with Pillow (`pip install Pillow`). Output goes to `extracted/`.

## Technical Discoveries

### The Im08 Image Format

The game stores all sprites and backgrounds as `Im08` resources — a proprietary format that no existing Mac resource extraction tool supports. After significant reverse engineering, the format was fully decoded:

**44-byte header (mixed endianness):**
- Bytes 0–7: `anchor_y`, `anchor_x`, `height`, `width` (big-endian int16) — dimensions stored directly, NOT as a Mac Rect
- Bytes 8–11: constant `0x00000101`
- Byte 12–15: pixel data offset (little-endian uint32, usually 44)
- Bytes 32–35: compressed pixel data size (little-endian uint32)
- Bytes 36–39: mask data offset (little-endian uint32)
- Bytes 40–43: mask data size (little-endian uint32)

**Pixel data:** PackBits compressed with 4-byte row padding (`rowBytes = (width + 3) & ~3`). The mask section contains Mac QuickDraw Region data for sprite transparency.

**Color palette:** The master 256-color palette comes from `MAIN.RF` clut resource ID 999, shared across all .RF files.

### The Registration Algorithm

Custom base-26 alphabet (`2BCD3FGH4JKLMN5PQRST67W8YZ`, excluding vowels and ambiguous characters) with a table-driven hash using signed 32-bit x86 arithmetic (`imul`/`idiv`). See KEYGEN.md for full details.

### Binary Architecture

| File | Format | Size | Functions |
|------|--------|------|-----------|
| UNLOCK.EXE | Win16 NE, Borland C++ 4.x | 500 KB | DDE launcher only |
| HH16.EXE | Win16 NE | 507 KB | 1,271 functions — main engine |
| MAIN16.DLL | Win16 NE, 57 segments | 595 KB | 4,824 functions — game logic + keygen |
| UNMAIN16.DLL | Win16 NE | 26 KB | Resource manager |

## Ghidra Decompilations

The `src/` directory contains complete decompilations:

- `hh16_decompiled.c` — Main engine loop (40,644 lines)
- `main16_forced_decompiled.c` — Game logic and keygen (146,283 lines, 4,824 functions)
- `unmain16_decompiled.c` — Resource management (2,663 lines)
- `ghidra_raw_decompiled.c` — UNLOCK.EXE (40,278 lines)

## Running the Extraction

```bash
# Prerequisites
pip install Pillow

# Extract all assets from the .RF files
cd /tmp && python3 scripts/unpack_rf.py

# Run the Python keygen
python3 scripts/keygen.py "6 K 7 B"

# Or just open keygen.html in a browser
```

## Credits & Disclaimer

This project is a tribute to Theatrix Interactive and the original developers of Hollywood High. All reverse engineering was conducted for the purposes of preservation, interoperability, and education. No ownership is claimed over the original assets or trademarks.
