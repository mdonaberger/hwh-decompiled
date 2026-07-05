![Hollywood High Decompilation Experiment](https://m1s5.c20.e2-5.dev/files/images/hwhde.png)

# Hollywood High (1996) — Reverse Engineering & Preservation

An effort to decompile, understand, and preserve **Hollywood High**, a 1996 educational CD-ROM by Theatrix Interactive. Released for Windows 95 and Mac OS, the game let students write scripts and animate scenes with a cast of talking characters — a product of the mid-90s multimedia boom and a fascinating example of early interactive storytelling.

The goal of this project is to keep the logic, assets, and functionality of Hollywood High accessible for educational and historical study.

> [!NOTE]
> This is a preservation/interoperability project. No ownership is claimed over the original assets or trademarks. See the disclaimer at the bottom.

---

## TL;DR — What's Here

| ✅ | Effort | Status |
|----|--------|--------|
| 🔑 | **Registration keygen** — fully reversed, verified on real hardware, [running live](https://cdn.mitch.science/pages/hwh-keygen/KEYGEN.html) | Done |
| 🖼️ | **Asset extraction** — all sprites, sounds, and text pulled out of the Mac `.RF` resource forks | Done (experimental) |
| 📖 | **Ghidra decompilation** — all four original binaries decompiled to C, ~173K lines of raw output | Done |
| 🏗️ | **Annotated C++ decompilations** — the spaghetti cleaned up into readable, subsystem-organized C++ | Done |
| 💻 | **Electron reimplementation** — a from-scratch modern app that loads the original assets | In progress |
| 📚 | **Fan-submitted plays** — archived from theatrix.com (1997), now loadable again thanks to the keygen | Done |

---

## 🔑 The Keygen — Fully Reversed & Live

The registration system has been **completely reverse-engineered and verified on real Windows XP hardware**. The algorithm was found in segment 51 of `MAIN16.DLL`, hidden behind unresolved far calls that required manual parsing of NE relocation records buried in the gaps between segments.

**Try it now:** → **[cdn.mitch.science/pages/hwh-keygen/KEYGEN.html](https://cdn.mitch.science/pages/hwh-keygen/KEYGEN.html)**

The web keygen is a single self-contained HTML file with a Win95 aesthetic, a canvas starfield, CRT scanlines, a procedural chiptune soundtrack (Web Audio), and a live "Algo Trace" panel that walks through the math as you type. The default challenge for every Hollywood High installation is `6 K 7 B`, which yields the response `M C B`.

**Read the full story:** [`KEYGEN.md`](KEYGEN.md) — the x86 assembly, the lookup table, the hidden relocation records, and the real-hardware verification.

Implementations in the repo:

- `hwh-keygen/KEYGEN.html` — the deployable web keygen (the live page above)
- `scripts/keygen.py` — command-line Python 3 keygen
- `src/auth/registration.cpp` — annotated C++ decompilation of the algorithm

```bash
python3 scripts/keygen.py "6 K 7 B"
# -> "M C B"
```

---

## 🖼️ Asset Extraction (Experimental)

The `scripts/unpack_rf.py` tool extracts all media from the 16 Mac HFS resource fork (`.RF`) files on the disc. This was written from scratch after no existing Mac resource extractor understood the game's proprietary `Im08` sprite format.

### Results

| Type | Count | Format | Source |
|------|-------|--------|--------|
| Images | 10,972 | PNG | `Im08` resources (8-bit indexed, PackBits compressed) |
| Sounds | 915 | WAV (16-bit, 22 kHz mono) | `snd ` resources |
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

> ⚠️ **Known limitation:** the current extractor throws away the `Im08` header metadata (anchor point, true dimensions), so sprites lack correct foot positioning. The header data is still in the original `.RF` files — see `app/PROGRESS.md` for the plan to recover it.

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

Each file opens with a header naming the binary, segment, offsets, and key exports. See `app/PROGRESS.md` for a detailed file-by-file map.

To re-run decompilation (Ghidra must be installed):

```bash
/Applications/Ghidra.app/Contents/Resources/ghidra/support/analyzeHeadless \
  /tmp/ghidra_project HollywoodHigh \
  -import iso_extract/HH16.EXE \
  -scriptPath ~/.ghidra/.ghidra_11.0.3_PUBLIC/ghidra_scripts \
  -postScript ExportAllToC.py decomp/hh16_raw.c
```

---

## 💻 Electron Reimplementation (In Progress)

A from-scratch modern reimplementation lives in `app/` — an Electron + TypeScript desktop app that loads the original extracted assets. It's a "silly experiment" that grew legs.

**What works:** Win95-styled window, scene backgrounds, actor palette with drag-and-drop, sound browser, script editor with dialog/stage directions, scene playback with speech bubbles and actor highlighting, transport controls, timeline scrubber, and `.hwh` project export/import.

**What's missing:** character animation (the big one), pose-aware sprite loading, TTS/lip sync, and a number of polish items.

See [`app/PROGRESS.md`](app/PROGRESS.md) for the full original-binary → new-code architecture map, what works, what needs work, and the resource-ID scheme that drives actor grouping.

```bash
cd app
npm install
npm run dev     # build + launch
npm run typecheck
```

---

## 📚 Odds & Ends

- **`the_exchange/`** — Customer-submitted plays backed up on Archive.org in 1997, recovered from [theatrix.com's old features page](https://web.archive.org/web/19970126103428/http://www.theatrix.com/features/features.html). These are now loadable again because the keygen works. (`mac/` and `pc/` subfolders.)
- **`product info/`** — Original box art and documentation scans.
- **`scripts/`** — Beyond the two main tools (`unpack_rf.py`, `keygen.py`), this directory holds ~80 one-off reverse-engineering scratch scripts (disassemblers, NE-format dumpers, `Im08` finders, relocation-record parsers). Useful as archaeological record of how the RE was done; not meant to be run as a suite.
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

**Color palette:** The master 256-color palette comes from `MAIN.RF` clut resource ID 999, shared across all `.RF` files.

### The Registration Algorithm

Custom base-26 alphabet (`2BCD3FGH4JKLMN5PQRST67W8YZ`, excluding vowels and ambiguous characters) with a table-driven hash using signed 32-bit x86 arithmetic (`imul`/`idiv`). See [`KEYGEN.md`](KEYGEN.md) for full details.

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
├── hwh-keygen/KEYGEN.html   Live web keygen (deployed copy)
├── scripts/                 Python tools (unpack_rf.py, keygen.py) + RE scratch
├── extracted/               Recovered assets: 10,972 PNG, 915 WAV, 2,910 TXT
├── iso_extract/             Original binaries + Mac .RF files (gitignored)
├── decomp/                  Raw Ghidra spaghetti-C (~173K lines)
├── src/                     Annotated C++ decompilations by subsystem
├── app/                     Electron + TypeScript reimplementation
├── the_exchange/            Fan-submitted plays from theatrix.com (1997)
├── product info/            Original box art and docs
├── KEYGEN.md                Full keygen writeup
├── RUN.md                   Quick command reference
└── AGENTS.md                Notes for AI coding assistants
```

---

## Credits & Disclaimer

This project is a tribute to Theatrix Interactive and the original developers of Hollywood High. All reverse engineering was conducted for the purposes of preservation, interoperability, and education. No ownership is claimed over the original assets or trademarks.
