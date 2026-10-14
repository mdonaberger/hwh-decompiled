![Hollywood High Decompilation Experiment](https://m1s5.c20.e2-5.dev/files/images/hwhde.png)

# Hollywood High (1996) — Reverse Engineering & Preservation

An effort to decompile, understand, and preserve **Hollywood High**, a 1996 educational CD-ROM by Theatrix Interactive. Released for Windows 95 and Mac OS, the game let students write scripts and animate scenes with a cast of talking characters — a product of the mid-90s multimedia boom and a fascinating example of early interactive storytelling.

The goal of this project is to keep the logic, assets, and functionality of Hollywood High accessible for educational and historical study.

> [!NOTE]
> This is a preservation/interoperability project. No ownership is claimed over the original assets or trademarks. See the disclaimer at the bottom.

> [!IMPORTANT]
> **How this project was made.** This decompilation was achieved by a human guiding a single AI code agent running on a local GPU in a basement, powered by solar panels. Ethically, that's not perfect — training and running large models has a real environmental cost, even when the inference itself is solar-powered. But I believe tools like these are important when used correctly: toward preserving important software for future generations. Closed-source software may be essential for building a business, but it should not be closed *forever*. *Hollywood High* was meaningful to me growing up, and the company behind it — Theatrix Interactive — is long gone. This project is an attempt to create both a codebase that compiles to a bit-perfect match of the original binaries, and a subsequent Recomp in Rust for modern systems. The goal is preservation, not piracy.


---

## TL;DR — What's Here

| ✅ | Effort | Status |
|----|--------|--------|
| 🔑 | **Registration keygen** — fully reversed, verified on real hardware, [running live](https://cdn.mitch.science/pages/hwh-keygen/KEYGEN.html) | Done |
| 🖼️ | **Asset extraction** — a from-scratch Rust tool pulls every sprite, sound, text string, and icon out of the game with correct colors | Done |
| 📖 | **Ghidra decompilation** — all four original binaries decompiled to C, ~173K lines of raw output | Done |
| 🏗️ | **Annotated C++ decompilations** — the spaghetti cleaned up into readable, subsystem-organized C++ | Done |
| 🎯 | **Byte-identical recompilation** — 100% of functions matched, ported, or in active porting; targeting bit-perfect binary reproduction | In Progress |

---

## 🔑 The Keygen — Fully Reversed & Live

The registration system has been **completely reverse-engineered and verified on real Windows XP hardware**. The algorithm was found in segment 51 of `MAIN16.DLL`, hidden behind unresolved far calls that required manual parsing of NE relocation records buried in the gaps between segments.

**Try it now:** → **[cdn.mitch.science/pages/hwh-keygen/KEYGEN.html](https://cdn.mitch.science/pages/hwh-keygen/KEYGEN.html)**

The web keygen is a single self-contained HTML file with a Win95 aesthetic, a canvas starfield, CRT scanlines, a procedural chiptune soundtrack (Web Audio), and a live "Algo Trace" panel that walks through the math as you type. The default challenge for every Hollywood High installation is `6 K 7 B`, which yields the response `M C B`.

**Read the full story:** [`keygen/KEYGEN.md`](keygen/KEYGEN.md) — the x86 assembly, the lookup table, the hidden relocation records, and the real-hardware verification.

Implementations in the repo:

- `keygen/KEYGEN.html` — the deployable web keygen (the live page above)
- `keygen/keygen.py` — command-line Python 3 keygen
- `src/auth/registration.cpp` — annotated C++ decompilation of the algorithm

```bash
python3 keygen/keygen.py "6 K 7 B"
# -> "M C B"
```

---

## 🖼️ Asset Extraction

`hollywood-asset-dumper` is a from-scratch, dependency-free Rust tool that extracts every image, sound, text string, and icon from the game. It was written after no existing Mac resource extractor understood the game's proprietary `Im08` sprite format, and it produces sprites with **colors that match the original game pixel-for-pixel**.

### Results

| Type | Count | Format | Source |
|------|-------|--------|--------|
| Images | 10,972 | PNG (8-bit indexed, alpha) | `Im08` resources (PackBits compressed) |
| Sounds | 915 | WAV (PCM, 22 kHz mono) | `snd ` resources |
| Text | 2,910 | TXT (Mac Roman → UTF-8) | `TEXT`, `STR#`, `STR ` resources |
| PICT | 1 | PCT (raw) | `PICT` resources |
| Icons | 9 | BMP + ICO | `HH16.EXE` (app/document icons, cursors) |

The tool runs in ~3 seconds and writes to `extracted/`, mirroring the input filenames with `images/`, `sounds/`, `text/`, `pict/`, and `ICONS/` subdirectories.

### Usage

```bash
cd hollywood-asset-dumper
cargo build --release

# reads ./iso_extract, writes to ./extracted
./target/release/hollywood-asset-dumper

# or with explicit paths
./target/release/hollywood-asset-dumper /path/to/cd_files /path/to/output
```

Requires the Rust toolchain and the raw CD-ROM files in the input directory (see [Requirements](#requirements) below). No Python, no Pillow, no external crates.

### How colors work

Getting actor sprites to render with correct colors was the hardest part. The Mac `.RF` files ship a 256-color lookup table (`clut` resource ID 999), but feeding sprite pixel indices straight into that clut produces wrong colors — outlines render white instead of black, eye whites render dark red, and clothing hues are off.

The Win16 engine does not use the clut directly. At startup it *realizes* the palette the same way every 256-color Windows 3.x application does: it forces the **20 reserved system colors** (palette indices 1–9 and 246–254) into their canonical VGA slots, finding the nearest game color for each and **swapping** palette entries. This displacement cascade fixes everything at once — for example, `clut[80]` (dark red) is the nearest match to the system "dark red" target, so it moves into slot 1 and slot 80 receives the off-white that was there. That's why eye whites (pixel index 80) render correctly.

The exact algorithm — including the 18 reserved target colors, reverse-engineered from `FUN_10f8_05e4` in `HH16.EXE` — lives in [`hollywood-asset-dumper/src/palette.rs`](hollywood-asset-dumper/src/palette.rs). The tool also applies proper PNG `tRNS` transparency to the sprite background (index 255) and maps the outline index (0) to realized slot 255 (black).

### Requirements

The game stores everything on the CD-ROM — it installs only a tiny loader and registration logic to the hard drive. So the input directory must contain the raw disc files (the `iso_extract/` directory in this repo, or a copy direct from an original Hollywood High CD-ROM):

```
MAIN.RF       ← required: holds the master clut 999 palette
ACTORS1–4.RF  ← character sprites
SCENES1–3.RF  ← scene backgrounds
SOUND1–5.RF   ← audio
ENGINE.RF     ← engine data
HOLLYWD.RF     ← UI chrome, dialogs
HH16.EXE      ← optional: app/document icons + cursors
```

---

## 📖 Ghidra Decompilations

All four original binaries were decompiled with Ghidra. Raw output lives in `decomp/` (~173K lines of C); the annotated, subsystem-organized versions live in `src/`.

### Raw output (`decomp/`)

| File | Binary | Approx. lines |
|------|--------|---------------|
| `hh16_raw.c` | HH16.EXE — main engine | ~1.47M chars |
| `main16_raw.c` | MAIN16.DLL — game logic + keygen | ~1.37M chars |
| `unlock_raw.c` | UNLOCK.EXE — DDE launcher | ~1.42M chars |
| `unmain16_raw.c` | UNMAIN16.DLL — resource manager | ~66K chars |

### Annotated decompilations (`src/`)

The spaghetti cleaned up into readable C++ organized by original subsystem:

| Subsystem | Files | Binary of origin |
|-----------|-------|------------------|
| `src/engine/` | entry point, window manager, scene composition, animation, sprite renderer, Borland runtime | HH16.EXE |
| `src/auth/` | registration algorithm, unlock DDE launcher | MAIN16.DLL seg 51, UNLOCK.EXE |
| `src/scene/` | scene manager, dialog handlers | MAIN16.DLL |
| `src/sprite/` | actor manager | MAIN16.DLL |
| `src/text/` | script editor, TTS, text buffers | MAIN16.DLL |
| `src/util/` | resource manager, module utility | UNMAIN16.DLL, MAIN16.DLL |

Each file opens with a header naming the binary, segment, offsets, and key exports.

To re-run decompilation (Ghidra must be installed):

```bash
/Applications/Ghidra.app/Contents/Resources/ghidra/support/analyzeHeadless \
  /tmp/ghidra_project HollywoodHigh \
  -import iso_extract/HH16.EXE \
  -scriptPath ~/.ghidra/.ghidra_11.0.3_PUBLIC/ghidra_scripts \
  -postScript ExportAllToC.py decomp/hh16_raw.c
```

---

## 🎯 Byte-Identical Recompilation — Status

**100% of functions across all four binaries are matched, ported, or in active porting.**

Building on the annotated C++ decompilations, the project has progressed to a true byte-identical recompilation effort — the goal is to produce binaries that assemble to **bit-perfect matches** of the originals, not just functional equivalents. Every function from HH16.EXE, MAIN16.DLL, UNLOCK.EXE, and UNMAIN16.DLL has been accounted for: reversed, ported to modern toolchain, or actively being ported.

This is the hardest phase: matching compiler output byte-for-byte requires preserving exact instruction selection, register allocation, stack frame layout, and Borland C++ 4.x codegen quirks from 1996. The payoff is a verifiable preservation artifact — if the recompiled binary hashes identically to the original, the decompilation is provably complete.

A subsequent **Recomp project** (in Rust) will use this verified codebase as the foundation for a modern, cross-platform client that runs on contemporary systems — preserving Hollywood High not just as bytes, but as a living, playable experience.

> ⚠️ **In progress** — the recompilation toolchain and matching pipeline are under active development. Check back for build instructions and verification scripts.

---

## 📚 Odds & Ends

- **`product info/`** — Original box art and documentation scans.
- **`scripts/`** — ~80 one-off reverse-engineering scratch scripts (disassemblers, NE-format dumpers, `Im08` finders, relocation-record parsers). Useful as archaeological record of how the RE was done; not meant to be run as a suite.
- **`ghidra_export_all.java` / `ExportDecompiled.java`** — Ghidra headless-export scripts used to produce the decompilations.
- **`Hollywood High (1996)(Theatrix)[Mac-PC].iso`** — The source disc (gitignored; not in the repo).

---

## 🔬 Technical Discoveries

### The Im08 Image Format

The game stores all sprites and backgrounds as `Im08` resources — a proprietary format that no existing Mac resource extraction tool supports. After significant reverse engineering, the format was fully decoded:

**44-byte header (mixed endianness):**
- Bytes 0–7: `anchor_y`, `anchor_x`, `height`, `width` (big-endian int16) — dimensions stored directly, NOT as a Mac Rect
- Bytes 8–11: constant `0x00000101`
- Bytes 12–15: pixel data offset (little-endian uint32, usually 44)
- Bytes 32–35: compressed pixel data size (little-endian uint32)
- Bytes 36–39: mask data offset (little-endian uint32)
- Bytes 40–43: mask data size (little-endian uint32)

**Pixel data:** PackBits compressed with 4-byte row padding (`rowBytes = (width + 3) & ~3`). The mask section contains Mac QuickDraw Region data for sprite transparency.

**Color palette:** The master 256-color palette comes from `MAIN.RF` clut resource ID 999, shared across all `.RF` files. However, the Win16 engine does not index sprites directly into this clut — it *realizes* the palette first by swapping the 20 Windows reserved system colors (indices 1–9, 246–254) into their canonical VGA slots. This is why a naive clut lookup produces wrong colors (white outlines, red eye whites); see [How colors work](#how-colors-work) above.

### The Registration Algorithm

Custom base-26 alphabet (`2BCD3FGH4JKLMN5PQRST67W8YZ`, excluding vowels and ambiguous characters) with a table-driven hash using signed 32-bit x86 arithmetic (`imul`/`idiv`). See [`keygen/KEYGEN.md`](keygen/KEYGEN.md) for full details.

### Binary Architecture

| File | Format | Size | Functions |
|------|--------|------|-----------|
| UNLOCK.EXE | Win16 NE, Borland C++ 4.x | 500 KB | DDE launcher only |
| HH16.EXE | Win16 NE | 507 KB | 1,271 functions — main engine |
| MAIN16.DLL | Win16 NE, 57 segments | 595 KB | 4,824 functions — game logic + keygen |
| UNMAIN16.DLL | Win16 NE | 26 KB | Resource manager |

---

## Repository Structure

```
hwh-decompiled/
├── hollywood-asset-dumper/  Rust asset extractor (gitignored; build with cargo)
├── keygen/                  Web keygen (KEYGEN.html), CLI (keygen.py), writeup (KEYGEN.md)
├── scripts/                 ~80 one-off RE scratch scripts (disassemblers, dumpers)
├── extracted/               Recovered assets: 10,972 PNG, 915 WAV, 2,910 TXT
├── iso_extract/             Original binaries + Mac .RF files (gitignored)
├── decomp/                  Raw Ghidra spaghetti-C (~173K lines)
├── src/                     Annotated C++ decompilations by subsystem
├── product info/            Original box art and docs
└── RUN.md                   Quick command reference
```

---

## Credits & Disclaimer

This project is a tribute to Theatrix Interactive and the original developers of Hollywood High. All reverse engineering was conducted for the purposes of preservation, interoperability, and education. No ownership is claimed over the original assets or trademarks.
