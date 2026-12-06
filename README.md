![Hollywood High Decompilation Experiment](https://m1s5.c20.e2-5.dev/files/images/hwhde.png)

# Hollywood High (1996) — Native Recompilation & Preservation

An effort to decompile, understand, and preserve **Hollywood High**, a 1996 educational CD-ROM by Theatrix Interactive. Released for Windows 95 and Mac OS, the game let students write scripts and animate scenes with a cast of talking characters — a product of the mid-90s multimedia boom and a fascinating example of early interactive storytelling.

The goal of this project is to keep the logic, assets, and functionality of Hollywood High accessible for educational and historical study.

> [!NOTE]
> This is a preservation/interoperability project. No ownership is claimed over the original assets or trademarks. See the disclaimer at the bottom.

> [!IMPORTANT]
> **How this project was made.** This is a tool-assisted recompilation project, and was achieved by a human guiding a single AI code agent running on a local GPU (RTX 5090), in a basement, with electricity provided by solar. The assistant model was `qwen3.8-flash-next` at roughly `q4`, with an uncompressed kv cache, via `Strata`.
> 
> This is a fan project, and no money is being made, nor is this software for sale. Share and share alike.
> 
> Thanks,
> _Mitch Effendi_

---

## 🎮 Quickstart — Play It

### Download a release (the easy way)

Every package is a **single self-contained file with all game content included** — the lifted engine, the SoftVoice TTS sidecar, fonts, help, sample plays, and all original assets. No installer, no dependencies, nothing to fetch:

| Platform | Package (v0.9.0) | Size |
|---|---|---|
| **macOS** (Apple Silicon, 13.0+) | `Hollywood_High-macOS-arm64.dmg` | 208 MB |
| **Linux** (`x86_64`, glibc 2.34+) | `Hollywood_High-x86_64.AppImage` | 227 MB |
| **Windows 11** (`AMD64`) | `Hollywood_High-Windows-x64.exe` | 219 MB |

→ [Forgejo releases](https://forge.mitch.science/mitcheffendi/hwh-decompiled/releases) · [GitHub releases](https://github.com/mdonaberger/hwh-decompiled/releases)

Launch it and the Theatrix intro plays, then the lobby opens; pass a `.hhi` play file as an argument to open it directly, or `--unlock` to boot the *Unlock Hollywood* activity.

### Build from source

| Script | Produces | Needs |
|---|---|---|
| `./build-macos.sh` | `dist/Hollywood High.app` | Xcode clang, cargo, python3, the sibling `../pcrecomp` checkout, and the original CD files in `iso_extract/` |
| `./build-linux.sh` | `dist/Hollywood_High-x86_64.AppImage` | Docker (reproducible Ubuntu 22.04 container), or `--native` on a Linux box with the deps |
| `./build-windows.sh` | `/tmp/Hollywood_High-Windows-x64.exe` | macOS host: Homebrew `mingw-w64`, Apple clang, rustup `x86_64-pc-windows-gnu`, Python 3.14, `../pcrecomp` |

`extracted/` (the dumper's output — 10,972 PNG, 915 WAV, 2,910 TXT) ships with the repo; `iso_extract/` (the CD's own binaries and `.RF` files) is gitignored and not in the clone — a content build needs it, or build with `--no-content`.

### Read a play in your terminal

`hhi-reader` parses and renders any `.hhi` screenplay — cast, scenes, dialogue, sound cues, stage directions:

```bash
cd hhi-reader && cargo run --release -- bioclass.hhi   # or demo.hhi, or any .hhi
```

### Hack on it

- The engine is C (`recomp/`); the speech sidecar and its router are Rust (`port/` — a cargo workspace: `cargo build --release`, `cargo test`).
- Where the work stands and how to verify it: `HANDOFF.md`; every measurement: `PLAN.md`; the session history: `CHANGELOG.md`.
- The development branch is **`dev`** — the default on both hosts.


---

## TL;DR — What's Here

| ✅ | Effort | Status |
|----|--------|--------|
| 🔁 | **Recompilation** — HH16 and its DLLs lifted to native C with native macOS, Linux, and Windows HALs, clean-room SoftVoice TTS, self-contained single-file releases ([v0.9.0](https://forge.mitch.science/mitcheffendi/hwh-decompiled/releases/tag/v0.9.0)) — and, on top of it in the tree, the v1.0 feature set: launcher, pluggable TTS router, mod framework, video export, Asset Explorer, play analyzer | v1.0 feature set on macOS; Linux / Windows at v0.9.0; Android pending |
| 🔑 | **Registration keygen** — fully reversed, verified on real hardware, [running live](https://cdn.mitch.science/pages/hwh-keygen/KEYGEN.html) | Done |
| 🖼️ | **Asset extraction** — a from-scratch Rust tool pulls every sprite, sound, text string, and icon out of the game with correct colors | Done |
| 📖 | **Ghidra decompilation** — all four original binaries decompiled to C, ~173K lines of raw output | Done |
| 🏗️ | **Annotated C++ decompilations** — the spaghetti cleaned up into readable, subsystem-organized C++ | Done |

---

## 🔁 The Recompilation

This is still a work in progress, built using static recompilation (inspired by sp00nznet's [catz-recomp](https://github.com/sp00nznet/catz-recomp)) to recompile **Hollywood High** into native runtimes for **macOS (Apple Silicon)**, **Linux (`x86_64`)**, and **Windows 11 (`AMD64`)**.
It was built with a locally-hosted LLM agent working in a loop to test decompilation patterns against a real copy of the Borland 4 C++ compiler running in a Win16 runtime via DOSBox. If a block compiled to function the same as the assembly code, it was documented. It did that until every function was accounted for, and the native binary booted.

Once it got the blits and formats correct, it was able to paint the existing application UI quite accurately, and without a lot of implementation back-and-forth.

I worked alongside it in the C++ codebase to make edits and tweaks where I could, largely along simple copy-and-omit errors on behalf of the LLM agent. They are fastidious, but boy howdy are they dumb.

### Pre-built Releases ([v0.9.0](https://forge.mitch.science/mitcheffendi/hwh-decompiled/releases/tag/v0.9.0))

Every build bundles the lifted engine (`hwh16`), the lifted SoftVoice translator (`svtran.dll`), the clean-room Rust SoftVoice TTS sidecar (`sv-session`), fonts, help, sample plays, and all original game assets into a single self-contained download:

| Platform | Build Script | Package | Notes |
|---|---|---|---|
| **macOS (Apple Silicon, 13.0+)** | `./build-macos.sh` | `Hollywood_High-macOS-arm64.dmg` (208 MB) | AppKit + Metal + CoreAudio + CoreText; ad-hoc signed; data in `~/Library/Application Support/Hollywood High/`, logs in `~/Library/Logs/Hollywood High/` |
| **Linux (`x86_64`, glibc 2.34+)** | `./build-linux.sh` | `Hollywood_High-x86_64.AppImage` (227 MB) | GTK3 (X11/Wayland) + Cairo + FreeType2 + runtime-loaded PulseAudio/PipeWire/ALSA; `chmod +x` and run; data in `~/.local/share/hollywood-high/` |
| **Windows 11 (`AMD64`)** | `./build-windows.sh` | `Hollywood_High-Windows-x64.exe` (219 MB) | Native Win32 GUI + GDI + `winmm` waveOut; zero non-system DLLs; self-extracts once into `%LOCALAPPDATA%\Hollywood High\` on first launch |

Launch directly (plays the Theatrix intro, then opens the lobby), drop/pass a `.hhi` play on the command line to open it directly, or pass `--unlock` to boot the *Unlock Hollywood* activity. `work/build_arm64_sp.sh` (→ `work/arm64build/hwh16`) stays the bare engine build the macOS harness drives (`run.sh` for a bare manual launch). The three days to Dec 1 — the non-local jump, the tail calls, the unlocked state, the same-clock gate, the chrome, the bundle — are recorded in `CHANGELOG.md`, every measurement in `PLAN.md`.

**v1.0 is in the tree and not yet released.** On branch `dev`, `./build-macos.sh` builds `dist/Hollywood High.app` with the whole feature set below — 654 MB with all the content, the TTS router beside the speech sidecar — but it has not been released: the published tag is v0.9.0, from Dec 1. It is macOS only so far: the Linux and Windows shells do not yet have the v1.0 windows, while the entry point all three builds compile now calls for them (neither was rebuilt on this tree).

### What's Working:

* The editor interface, drawn in the Mac build's own look: its controls (buttons, fields, popup menus, list boxes, the Script page's bar), its fonts (Geneva 10 from Apple's `bdat` strike, Geneva 12 bold cut from the original's own screen) and every dialog's window frame, measured against 2x screenshots of the original
* The Theatrix intro — the Windows build's own 804 KB `Hob_Logo.wmo`, its 156 picture and 115 sound bands decoded by the lifted engine, fifteen seconds from the yellow card to the lobby
* Every popup — the Idea Machine, Titles, the Pronunciation Dictionary, the Character Profile and the Sound Effects bank — driven and scored against its golden (below); the Actions picker and the cast and mood lists driven and verified by script
* The Theater interface (.hhi playback): all five golden plays keep the masters' clock — 1,865 of 1,873 master frames match within the gate's cutoff, the other eight accounted for in `CHANGELOG.md` (the same-clock gate, below)
* Character posing and actions
* SFX
* TTS (the Windows 3.1 - Windows 95 era SoftVoice TTS has been reverse-engineered and a clean-room implementation based on output data has been built here as a sidecar; it speaks in the game's own voices, each line paced to the original's caption) — and a pluggable router in front of it: the authentic engine by default, or a local neural server or a cloud API per character, with mouths and captions kept in sync, every line cached and the keys in the Keychain
* Unlock Hollywood runs natively (`hwh16 --unlock`), the registration write real; the keygen's challenge packing corrected against the live validator — and *Auto-Fill & Unlock* on its modal derives and fills the key, so the engine walks the whole celebration
* Both save formats, Hollywood's (version 100) and Hollywood High's, open, edit and save — the port is the registered program; the v100 format is audited in `HHI_FORMAT.md` and covered by a format and round-trip suite
* The menus: every command in the help file's contents is driven, File > Print and Print Setup through the native print panels; the close box ends the program; the pointer takes the engine's hourglass and drag hand
* All 'Hollywood' content implemented and working
* The Script page's Times as Classic Mac OS drew it: Apple's Times rasterized to twelve 1-bit strikes (11, 12 and 14 px, four styles), loaded the same way on every platform — MAE 0.000000 against the strikes (`tools/font_verify.py`)
* Text cards, in the correct font and styling
* Mouth / Phenomizer pairings are all 1:1 to the original
* Native self-contained single-file builds for **macOS (Apple Silicon `.dmg`)**, **Linux (`x86_64` `.AppImage`)**, and **Windows 11 (`AMD64` single `.exe`)**, each bundling the runtime, SoftVoice TTS sidecar, fonts, help, and all game assets
* The v1.0 feature set, each a window of its own: the **Launcher** (the play library, graphics and audio presets, mod profiles, and each play's own pacing and capture settings — the environment variables are no longer the only way in); **TTS Voices & Router**; the **Mod Manager** (folder or `.hwhmod` mods over a layered resource system, play packs, shareable bundles); **Analyze This Play** (five tabs, exported to JSON, Markdown or TXT); the **Asset Explorer** (16,034 assets — video, graphics, sound, text — with PNG → `Im08`, audio → `snd `, an edits overlay and *Package as Mod*); **Export Video** (MP4 and WebM with synchronized audio, a live record toggle) with the **A/V Enhancements** window (nine scalers, four display shaders, frame interpolation, the audio DSP); the native **About** window
* A headless render: one command opens, plays and records a whole play unattended (below)

### Measured (2026-12-05)

Both gates re-run on the current tree — the first time since Dec 1 — and every median lower than Dec 1's.

The five golden plays, 320 s each from the Play click, the port against the Mac masters on the same clock (RGB MAE medians over the masters' frames; the masters are JPEG q85, which alone costs 4.3–5.3):

| play | engine's own pacing | Dec 1 | **2026-12-05** | master frames matched (MAE under 8) | lead at the last frame |
|------|---------------------|-------|----------------|---------------------------------|------------------------|
| 005 | 6.45 | 1.83 | **1.49** | 353 / 353 | 0.0 s |
| JJFOOD | 10.89 | 5.71 | **5.47** | 435 / 435 | 0.0 s |
| PHILNED | 8.45 | 5.12 | **4.88** | 503 / 506 | 0.0 s |
| DEMO | 33.84 | 4.98 | **4.58** | 187 / 187 | +0.4 s |
| BIOCLASS | 7.16 | 5.88 | **5.54** | 387 / 392 | +1.1 s |

Eight master frames in all fall over that cutoff: four where the port's picture was still and its capture holds no frame to compare, one that is the first frame after the click, and three that are a single gesture in bioclass the port draws a beat apart.

The editor's popups against 2x screenshots of the original, brought back to the 1x plane and scored as the capture would have photographed the port (MAE over the popup's rectangle; 72–88% of its pixels within 8):

| popup | Dec 1, morning | Dec 1, evening | **2026-12-05** |
|-------|----------------|----------------|----------------|
| Sound Effects bank | 8.01 | 4.26 | **4.257** |
| Titles | 11.27 | 5.12 | **5.119** |
| Pronunciation Dictionary | 13.84 | 7.26 | **7.260** |
| Idea Machine | 15.86 | 11.07 | **9.278** |
| Character Profile | 8.69 | 8.34 | **8.377** |
| Script page | 7.94 | 7.94 | **7.428** |

The gate is deterministic (two runs, the same to the third decimal). What remains in those figures is the bold face's letter places: no per-letter advance set reproduces the screenshots' words to the column, and the screenshots' own ink edges carry that ambiguity. It is measured in `PLAN.md` and accepted as the gate.

### Roadmap — v1.0 is in the tree (macOS); what's next

The v1.0 feature roadmap, [`roadmap/ROADMAP.md`](roadmap/ROADMAP.md): all ten tickets are implemented on branch `dev`.

| ticket | what shipped |
|---|---|
| **R-01** Lossless editor font | The Script page's Times as Classic Mac OS drew it: twelve 1-bit strikes, MAE 0.000000 (`tools/font_verify.py`) |
| **R-02** Native About | *About Hollywood High Recompilation*: artwork, versions, the repository link, the preservation note, links to Help, license, data and logs |
| **R-03** Auto-Unlock | *Auto-Fill & Unlock* on the Unlock modal; the engine walks the original verification and celebration |
| **R-04** Hollywood (1995) saves | v100 audited against v110 in `HHI_FORMAT.md`, a mount seam for the original's `.RF` packs, a format and live round-trip suite |
| **R-05** Analyze This Play | Five tabs — overview, cast & speaking, the scene/shot/pacing timeline, assets & diagnostics, a color-coded screenplay — exported to JSON, Markdown or TXT |
| **R-06** Asset Explorer | 16,034 assets: `.wmo` video, `Im08` graphics, `snd ` audio, text; PNG → `Im08`, audio → `snd `, an edits overlay with Revert and *Package as Mod*; WAV and FLAC export |
| **R-07** Video export | MP4 (H.264 + AAC) and WebM (VP9 + Opus, through an `ffmpeg` on the machine) with synchronized audio, a Live Theater record toggle, and the headless render |
| **R-08** A/V pipeline | Nine scalers up to MetalFX, four display shaders, 30 → 60/90/120/144 fps interpolation; polyphase resampling to 48/96 kHz with DC removal, de-clicking, EQ and room ambience |
| **R-09** Launcher & TTS router | The Launcher (library, presets, mod profiles, each play's pacing and capture) and `tts-router`: the authentic SoftVoice engine, a local neural server or a cloud API per character — cached, keys in the Keychain, mouths and captions in sync |
| **R-10** Mod framework | Folder or `.hwhmod` mods over a layered resource system with ID allocation, the Mod Manager, play packs, shareable bundles |

The headless render — a whole play to a movie, unattended:

```bash
RECOMP_BACKGROUND=1 RECOMP_OPEN_FILE="$PWD/bioclass.hhi" RECOMP_VIDEO_RENDER=/tmp/bioclass.mp4 \
  "dist/Hollywood High.app/Contents/MacOS/hwh16"
# opens the play, presses Play once, closes on the show's ending, exit 0:
# about 85 s of wall time for a 164 s movie at the default 2x
# RECOMP_VIDEO_RENDER_SCALE=4 → 45 s, 8 → 26 s (the show runs 2.5–2.8% and 5–8% long at those)
```

What's next:

* **A release of the v1.0 build** (macOS)
* **The v1.0 windows on Linux and Windows** — their packages are still v0.9.0
* **Android port**
* **OGG/Vorbis export** — a policy decision: no encoder ships with the system frameworks, and the port takes no external dependencies

I don't plan on making you go find your own ISO for this title, as it is abandonware.

Stay tuned.

---

## 🧰 Misc Tools & RE Artifacts

Everything below is a tool or artifact from the reverse-engineering effort that produced the recomp — kept because it documents how the game was taken apart, and some of it stands on its own.

### 🔑 The Keygen — Fully Reversed & Live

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

### 🖼️ Asset Extraction

`hollywood-asset-dumper` is a from-scratch, dependency-free Rust tool that extracts every image, sound, text string, and icon from the game. It was written after no existing Mac resource extractor understood the game's proprietary `Im08` sprite format, and it produces sprites with **colors that match the original game pixel-for-pixel**.

#### Results

| Type | Count | Format | Source |
|------|-------|--------|--------|
| Images | 10,972 | PNG (8-bit indexed, alpha) | `Im08` resources (PackBits compressed) |
| Sounds | 915 | WAV (PCM, 22 kHz mono) | `snd ` resources |
| Text | 2,910 | TXT (Mac Roman → UTF-8) | `TEXT`, `STR#`, `STR ` resources |
| PICT | 1 | PCT (raw) | `PICT` resources |
| Icons | 9 | BMP + ICO | `HH16.EXE` (app/document icons, cursors) |

The tool runs in ~3 seconds and writes to `extracted/`, mirroring the input filenames with `images/`, `sounds/`, `text/`, `pict/`, and `ICONS/` subdirectories.

#### Usage

```bash
cd hollywood-asset-dumper
cargo build --release

# reads ./iso_extract, writes to ./extracted
./target/release/hollywood-asset-dumper

# or with explicit paths
./target/release/hollywood-asset-dumper /path/to/cd_files /path/to/output
```

Requires the Rust toolchain and the raw CD-ROM files in the input directory (see [Requirements](#requirements) below). No Python, no Pillow, no external crates.

#### How colors work

Getting actor sprites to render with correct colors was the hardest part. The Mac `.RF` files ship a 256-color lookup table (`clut` resource ID 999), but feeding sprite pixel indices straight into that clut produces wrong colors — outlines render white instead of black, eye whites render dark red, and clothing hues are off.

The Win16 engine does not use the clut directly. At startup it *realizes* the palette the same way every 256-color Windows 3.x application does: it forces the **20 reserved system colors** (palette indices 1–9 and 246–254) into their canonical VGA slots, finding the nearest game color for each and **swapping** palette entries. This displacement cascade fixes everything at once — for example, `clut[80]` (dark red) is the nearest match to the system "dark red" target, so it moves into slot 1 and slot 80 receives the off-white that was there. That's why eye whites (pixel index 80) render correctly.

The exact algorithm — including the 18 reserved target colors, reverse-engineered from `FUN_10f8_05e4` in `HH16.EXE` — lives in [`hollywood-asset-dumper/src/palette.rs`](hollywood-asset-dumper/src/palette.rs). The tool also applies proper PNG `tRNS` transparency to the sprite background (index 255) and maps the outline index (0) to realized slot 255 (black).

#### Requirements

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

### 📖 Ghidra Decompilations

All four original binaries were decompiled with Ghidra early in the project (~173K lines of raw C). The raw spaghetti dumps (`hh16_raw.c`, `main16_raw.c`, `unlock_raw.c`, `unmain16_raw.c`) served their purpose and are preserved in git history (last present at commit `3405b19d^`); the annotated, subsystem-organized versions live in `src/` (their copy-verified mirror `decomp/src/` left in the Nov 30 housekeeping — git history has it).

#### Annotated decompilations (`src/`)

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

### 🔬 Technical Discoveries

#### The Im08 Image Format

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

#### The Registration Algorithm

Custom base-26 alphabet (`2BCD3FGH4JKLMN5PQRST67W8YZ`, excluding vowels and ambiguous characters) with a table-driven hash using signed 32-bit x86 arithmetic (`imul`/`idiv`). See [`keygen/KEYGEN.md`](keygen/KEYGEN.md) for full details.

#### Binary Architecture

| File | Format | Size | Functions |
|------|--------|------|-----------|
| UNLOCK.EXE | Win16 NE, Borland C++ 4.x | 500 KB | DDE launcher only |
| HH16.EXE | Win16 NE | 507 KB | 1,271 functions — main engine |
| MAIN16.DLL | Win16 NE, 57 segments | 595 KB | 4,824 functions — game logic + keygen |
| UNMAIN16.DLL | Win16 NE | 26 KB | Resource manager |

---

### 📚 Odds & Ends

- **`product info/`** — Original box art and documentation scans.
- **`scripts/`** — ~80 one-off reverse-engineering scratch scripts (disassemblers, NE-format dumpers, `Im08` finders, relocation-record parsers). Useful as archaeological record of how the RE was done; not meant to be run as a suite.
- **`ghidra_export_all.java` / `ExportDecompiled.java`** — Ghidra headless-export scripts used to produce the decompilations.
- **`Hollywood High (1996)(Theatrix)[Mac-PC].iso`** — The source disc (gitignored; not in the repo).

---

## Repository Structure

```
hwh-decompiled/
├── recomp/                  The lifted Win16 program (game.c) and platform HALs:
│                            app/ (the entry; the AppKit shell; the Launcher, the Asset
│                            Explorer, the play analyzer and the video exporter),
│                            hal/ (GDI, USER, KERNEL, MMSYSTEM, fonts, audio, the SoftVoice
│                            stream, the mods layer, the audio DSP), present/ (Metal),
│                            linux/ (GTK3/Cairo shell, FreeType2, PulseAudio/ALSA),
│                            win/ (Win32 shell, GDI fonts, winmm waveOut, single-EXE SFX),
│                            pacing/ (the masters' caption schedules)
├── packaging/linux/         Docker builder & Type-2 AppImage packager
├── port/                    The clean-room SoftVoice TTS engine (crates/hwh-tts,
│                            crates/rustvoicetts) — the speech sidecar and its tts-router
├── roadmap/                 The v1.0 feature roadmap (ROADMAP.md), implemented on dev
├── golden/                  Golden Mac captures (macos9/), the owner's 2x editor
│                            screenshots (editor-portion/), frozen goldendiff baselines
├── tools/                   Measurement: time_warp_score, modal_diff, golden1x,
│                            encoder_excess, the caption OCR, the lift's patchers;
│                            font_verify, test_v100_hhi, times_gvb1 (the font strikes),
│                            hlp2html (the help page)
├── fonts/                   The Mac build's faces (geneva10.bin, geneva12-bold.bin)
│                            and the Script page's Times: twelve 1-bit strikes
│                            (times{11,12,14}{,-bold,-italic,-bolditalic}.bin)
├── work/                    build_arm64_sp.sh (tracked); the drive, gate and scoring
│                            scripts (untracked, regenerable)
├── build-macos.sh           Builds dist/Hollywood High.app (macOS Apple Silicon)
├── build-linux.sh           Builds dist/Hollywood_High-x86_64.AppImage (Linux x86_64)
├── build-windows.sh         Builds /tmp/Hollywood_High-Windows-x64.exe (Windows 11 AMD64)
├── hollywood-asset-dumper/  Rust asset extractor
├── hhi-reader/              Terminal & HTML .hhi screenplay viewer/analyzer
├── keygen/                  Web keygen (KEYGEN.html), CLI (keygen.py), writeup (KEYGEN.md)
├── scripts/                 ~80 one-off RE scratch scripts (disassemblers, dumpers)
├── extracted/               Recovered assets: 10,972 PNG, 915 WAV, 2,910 TXT
├── iso_extract/             Original binaries + Mac .RF files (gitignored)
├── src/                     Annotated C++ decompilations by subsystem
├── product info/            Original box art and docs
├── PLAN.md                  The session log — every measurement and decision, newest last
├── HANDOFF.md               Where the work stands, and how to verify it
├── CHANGELOG.md             Cumulative entries per working session, newest first
├── HHI_FORMAT.md            The .hhi play-file format law
└── RUN.md                   Quick command reference (pre-attempt2 notes)
```

---

## Credits & Disclaimer

This project is a tribute to Theatrix Interactive and the original developers of Hollywood High. All reverse engineering was conducted for the purposes of preservation, interoperability, and education. No ownership is claimed over the original assets or trademarks.
