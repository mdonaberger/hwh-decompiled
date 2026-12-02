# Hollywood High Recompilation — Feature Roadmap (v0.9.0 → v1.0+)

> Previous bring-up & port roadmaps (`roadmap/tickets/`, `tickets/`) were archived in `.stash/roadmaps-archive-2026-12-02/` once v0.9.0 shipped native self-contained builds for **macOS (Apple Silicon `.dmg`)**, **Linux (`x86_64` `.AppImage`)**, and **Windows 11 (`AMD64` single `.exe`)**.

This roadmap defines the post-v0.9.0 feature set: fidelity polish, creator/preservation tools, modern A/V enhancement, pluggable TTS, and an exhaustive mod framework.

---

## Overview

| ID | Milestone | Feature | Target Surface |
|---|---|---|---|
| **R-01** | M1: Fidelity & Core UX | Lossless Editor Font Cleanup (`< 0.01 MAE`) | `recomp/hal/font_*`, `fonts/`, `tools/` |
| **R-02** | M1: Fidelity & Core UX | Native 'About Hollywood High Recomp' Screen | `recomp/app/`, `recomp/linux/`, `recomp/win/` |
| **R-03** | M1: Fidelity & Core UX | One-Click Auto-Unlock Button on Unlock Modal | `recomp/hal/dialog_mac.c`, `app_shell_*` |
| **R-04** | M1: Fidelity & Core UX | Complete Original 'Hollywood' (1995) Save Format Support | `recomp/hal/`, `HHI_FORMAT.md` |
| **R-05** | M2: Creator & Inspection Tools | 'Analyze This Play' Native Analytics Modal | `recomp/app/`, `recomp/linux/`, `recomp/win/`, `hhi-reader/` |
| **R-06** | M2: Creator & Inspection Tools | Multi-Media Asset Viewer / Editor / Exporter / Importer Window | Separate OS-native window (File / Edit / Window menu) |
| **R-07** | M3: Media Export & A/V Pipeline | Native Video Recording & Export (MP4 & WebM with Audio) | `recomp/app/`, `recomp/hal/`, muxer/encoder |
| **R-08** | M3: Media Export & A/V Pipeline | Frame Interpolation, Graphic Upscaling & Sound Upscaling | `recomp/present/`, `recomp/linux/`, `recomp/win/`, audio DSP |
| **R-09** | M4: Launcher, TTS Router & Mods | Modern Launcher & Pluggable Local/Cloud TTS Router | Launcher UI + `port/crates/hwh-tts` protocol v2+ |
| **R-10** | M4: Launcher, TTS Router & Mods | Exhaustive Mod Framework | Virtual resource layer + modpack spec + editor integration |

---

## Milestone 1 — Fidelity & Core UX

### R-01: Lossless Editor Font Cleanup (`< 0.01 MAE`)
The chrome bitmap faces (`geneva10.bin`, `geneva12-bold.bin`) match the original Mac build closely, while the Script editor's serif face is still visually "crunchy" and diverges from the original strikes.

- **Method**:
  1. Capture **lossless** PNG golden master screenshots of the Script editor pane and every modal dialog at 1x native resolution (eliminating JPEG q85 compression noise that currently sets a ~4–5 MAE floor).
  2. Diff rendered editor text character-by-character and word-by-word against the lossless goldens to isolate per-glyph advance, kerning, baseline/ascent/descent, bold synthesis, italic shear, and coverage-threshold discrepancies.
  3. Extract or author exact pixel-accurate bitmap strikes (GVB1) and/or tuned FreeType/CoreText/GDI hinting + advance tables for every Script page size/weight/style (regular, bold, italic, 11 px, 14 px).
  4. Verify parity identically across macOS (`font_mac.c`), Linux (`font_linux.c`), and Windows (`font_win.c`) so the Script editor is consistent on all three platforms.
- **Acceptance Gate**: Measured pixel MAE over Script editor text rectangles against lossless golden master screenshots **`< 0.01 MAE`** (near-identical).

### R-02: Native 'About' Screen
Replace the sparse legacy About dialog with a dedicated, OS-native **About Hollywood High Recompilation** screen reachable from the `Help` menu (and macOS Application menu).

- **Content**:
  - Original icon/artwork header + build version (`v0.9.0+`), platform/architecture, and SoftVoice clean-room sidecar version.
  - Summary of the **Hollywood High Recompilation Project** (static binary lifting + native macOS/Linux/Windows HAL + clean-room SoftVoice TTS).
  - Clickable link to the repository: **`https://forge.mitch.science/mitcheffendi/hwh-decompiled`**.
  - Preservation & abandonware note explaining how *Hollywood High* (1996, Theatrix Interactive) is abandonware by every practical measure — out of print for decades, original publisher defunct, inaccessible on modern OSes without emulation — and that this fan preservation project is strictly non-commercial ("share and share alike").
  - Quick links to the Help viewer, license/disclaimer, and local user data / log folder.

### R-03: One-Click Auto-Unlock Button on the 'Unlock' Modal
`hwh16 --unlock` already boots the original *Unlock Hollywood* (`UNMAIN16.DLL`) activity natively and writes real registration entries. Add a convenience button directly inside the native Unlock modal window (`hwh_app_dialog_*`).

- **Behavior**:
  1. Add an **"Auto-Fill Key & Unlock"** (or **"Derive Key"**) button on the Unlock modal whenever the challenge prompt is active.
  2. On click, read the displayed 4-character challenge string directly from the dialog's challenge field (or `theatrix.ini` `ID950`), compute the exact 3-character completion key using the reversed registration algorithm (`src/auth/registration.cpp` / `keygen/keygen.py`), populate the response edit box, and advance the dialog (`OK` / next step).
  3. Let the lifted engine walk through the entire original verification and unlock celebration routine end-to-end — even though the recomp already ships pre-registered and nothing is gated behind it.
- **Cross-Platform**: Implemented in `recomp/hal/dialog_mac.c` + `app_shell.mm`, `app_shell_linux.c`, and `app_shell_win.c`.

### R-04: Complete Original 'Hollywood' (1995) Save File Format Support
Expand version-100 *Hollywood* (1995) save-file handling beyond basic opening into full, reliable support:

- **Scope**:
  - Audit every `.hhi` header/chunk/opcode difference between original *Hollywood* (version `100`, animal cast & original stage set) and *Hollywood High* (version `110`) in `HHI_FORMAT.md` and `MAIN16.DLL`.
  - Support mounting original *Hollywood* (1995) `.RF` asset packs when present (via the mod/content layer) AND graceful actor/scene/voice remapping when running with only *Hollywood High* assets.
  - Ensure round-trip Open → Edit → Play → Save without losing original cues, actor slots, or voice mappings, and without triggering unhandled Borland C++ file-factory exceptions.
  - Add golden regression tests covering real version-100 *Hollywood* save files.

---

## Milestone 2 — Creator & Inspection Tools

### R-05: 'Analyze This Play' Native Modal
Add an **"Analyze This Play..."** command (under `File` / `Tools` / `Window`) that opens a dedicated OS-native modal (AppKit sheet/window on macOS, GTK3 dialog on Linux, Win32 modal window on Windows) providing structured play analytics modeled on and expanding `hhi-reader/hhi-viewer.html` and `hhi-reader/src/main.rs`.

- **Tabs & Analytics Panels**:
  1. **Overview & Metadata**: File path, format version (`100` / `110`), total & chunk byte lengths, initial scene ID, total scenes, shot count, title-card count, beat/pause count, cast size, total spoken lines, total word count, and estimated playback duration (SoftVoice clock).
  2. **Cast & Speaking Breakdown**: Sortable table per character (slot, name, gender, body/actor ID, voice profile, role/hobby, spoken line count, word count, % of dialogue, estimated speaking time, mood distribution, pose/action count, on-stage vs offstage lines).
  3. **Scene, Shot & Pacing Timeline**: Chronological scene-by-scene breakdown showing scene transitions, camera shots & focus targets, title cards, sound/music cues, movement coordinates, animations, visibility toggles, and pacing density.
  4. **Assets & Diagnostics**: Deduplicated inventory of every referenced `snd ` SFX/music resource ID (with usage counts), actor/scene/prop resources, pronunciation dictionary overrides (`<<17>>` surface → replacement pairs), `Map:` byte-offset slot index inspection (speech / narration / sentinel), and warnings for unknown opcodes or missing/modded assets.
  5. **Screenplay View & Export**: Clean formatted screenplay view (color-coded by speaker like `hhi-viewer.html`) with one-click export to **JSON**, **Markdown**, or **formatted TXT**.

### R-06: Multi-Media Asset Viewer / Editor / Exporter / Importer Window
A separate, non-blocking OS-native explorer window reachable from the **File / Edit / Window** menu (`Asset Explorer...`) that lets users browse, preview, edit, export, and import every asset class in the game and active mods without leaving Hollywood High.

- **Supported Asset Categories**:
  1. **Video (`.wmo`)**: Inspect bands (picture + sound), frame-by-frame scrubber & playback, export to PNG sequence / MP4 / WebM, import replacement `.wmo` movies (e.g., custom intro logos).
  2. **Graphics (`Im08` sprites/backgrounds, `PICT`, `clut` palettes, `ICONS`, `RT_CURSOR`)**: Browse all 10,972+ sprites and backgrounds with realized 256-color palette rendering, inspect anchor `(x, y)` and QuickDraw transparency mask, live pixel/anchor/palette editing, batch export to PNG/GIF/spritesheet, and **PNG → `Im08` importer** (automatic palette quantization to realized `clut 999`, PackBits compression, and QuickDraw region mask generation).
  3. **Music & SFX (`snd `)**: Browse all 915 sounds by container (`SOUND1–5.RF`, etc.), waveform preview, play/stop/loop auditioning, export to WAV/OGG/FLAC, and **audio → `snd ` importer** (automatic resampling to 22,254 Hz mono 8/16-bit PCM).
  4. **Text (`TEXT`, `STR#`, `STR `, `ROLE`, `IDEA`, dictionaries)**: Searchable table view of all 2,910+ text resources (Mac Roman ↔ UTF-8), inline editor for strings, roles, Idea Machine entries, and pronunciation entries, with JSON/CSV/TXT export and import.
- **Non-Destructive Workflow**: Edits write into a user overlay / mod pack rather than mutating the bundled base `.RF` containers, with one-click "Revert to Original" and "Package Changes as Mod".

---

## Milestone 3 — Media Export & A/V Enhancement Pipeline

### R-07: Native Play Recording & Video Export (MP4 & WebM with Audio)
Export any `.hhi` play directly from Hollywood High (`File → Export Video...`) as a finished **MP4** or **WebM** movie with synchronized audio — no external screen recorder or post-processing scripts required.

- **Capabilities**:
  - **Containers & Codecs**:
    - **MP4**: H.264 (AVC) + AAC audio (maximum compatibility across browsers, phones, and social platforms).
    - **WebM**: VP9 (or AV1) + Opus audio (royalty-free web-native format).
  - **Audio Mixing**: Sample-accurate offline or real-time mix of the two wave streams (engine SFX/music from `mmsystem` + speech from SoftVoice or the external TTS router), normalized cleanly with zero drift.
  - **Render Modes**:
    - *Fast offline/headless render* (runs faster than real-time directly from the engine's deterministic frame + audio capture seams).
    - *Live theater record toggle* (record button / hotkey during interactive playback).
  - **Export Options**: Target resolution (native `640×460`, `2x`, `1080p`, `4K` via the R-08 scaler), frame rate (`30`, `60`, `90`, `120` fps via R-08 interpolation), quality/bitrate presets, optional crop/letterbox, progress dialog with ETA and cancel.
  - **Backend**: Native platform encoders where available (VideoToolbox on macOS, Media Foundation on Windows, VA-API / bundled `ffmpeg`/libx264/libvpx/libopus fallback across platforms).

### R-08: Frame Interpolation, Graphic Upscaling & Sound Upscaling
Upgrade the presentation and audio pipelines to emulator-class fidelity while keeping the lifted 16-bit engine deterministic underneath.

- **Graphic Upscaling (`640×460` → arbitrary / HiDPI / fullscreen)**:
  - **Classic / Analytical Scalers**: Nearest Neighbor (pixel-exact, optional integer-scale lock), Bilinear, Bicubic, Lanczos, Sharp Bilinear (pixel-crisp non-integer scaling).
  - **Pixel-Art / Retro Scalers**: Scale2x / EPX, HQ2x / HQ3x / HQ4x, xBRZ (2x–6x).
  - **Display Shaders**: CRT aperture grille / shadow mask, configurable scanlines, subtle bloom/halation, LCD subpixel grid, aspect-ratio & overscan framing.
  - **AI / Hardware Upscaling** (optional, hardware-detected): MetalFX / CoreML on macOS, DirectML / ONNX Runtime (Real-ESRGAN / 2x-Anime/Cartoon models) on Windows, Vulkan / ONNX / FSR on Linux.
- **Frame Interpolation (`30 fps` → `60 / 90 / 120 / 144 fps`)**:
  - Engine-level sub-frame interpolation for actor movement paths, smooth scrolling, and fade transitions where deterministic geometry is known, keeping guest logic locked to its 30 Hz clock.
  - Optional GPU optical-flow / motion-compensated frame interpolation (or clean frame-blending / VRR pacing) for sprite cel animations and `.wmo` video playback to match high-refresh displays.
- **Sound Upscaling**:
  - High-precision polyphase resampling (`22,254 Hz` → `48 kHz` / `96 kHz`) eliminating aliasing and sample-rate-conversion grit.
  - DC-offset removal, de-clicking on buffer boundaries, gentle parametric EQ / warmth filter, and optional subtle stereo room ambience for the Theater stage.
  - Optional neural speech super-resolution / denoising pass (toggleable per-profile) to enhance vintage 1996 SoftVoice or 8-bit SFX while preserving character identity.

---

## Milestone 4 — Launcher, Pluggable TTS Router & Exhaustive Mod Framework

### R-09: Modern Launcher & Pluggable Local/Cloud TTS Router
An optional pre-launch / companion launcher (also accessible in-app from Preferences) that manages settings, play library, mod profiles, and modern TTS routing.

- **Launcher Features**:
  - Quick-launch dashboard: recent `.hhi` plays, sample plays, **Unlock Hollywood**, **Asset Explorer**, and mod-profile selector.
  - Graphics, upscaling, frame-interpolation, CRT shader, fullscreen/window-scale, and audio-upscaling presets.
  - Per-play pacing & capture settings (replaces needing environment variables like `RECOMP_VOLUME`, `RECOMP_SKIP_LOGO`, `RECOMP_SPEECH_PACE`).
- **Pluggable TTS Engine Router** (implemented behind the `sv-session` v2 protocol so `SVSyncMessages` mouth-class `1008`, `usync` `1007`, and completion `1001` sync seamlessly):
  - **Authentic SoftVoice (Default)**: Built-in clean-room 1996 SoftVoice engine (zero network, instant, original voices).
  - **Local Neural TTS**:
    - **Pocket-TTS** (local lightweight neural TTS)
    - Local OpenAI-compatible HTTP TTS servers (e.g., Kokoro, Piper, Chatterbox, local speech servers)
  - **Cloud AI TTS APIs**:
    - **ElevenLabs**
    - **OpenAI TTS**
    - **OpenRouter** (audio/TTS-capable models)
    - **Google Gemini** (native audio/TTS generation)
  - **Core TTS Router Capabilities**:
    - Per-character voice mapping (map each of Hollywood High's 20 SoftVoice personalities or custom character slots to specific local/cloud voices, styles, and emotional prompts driven by the script's `mood` opcode!).
    - Real-time phoneme/amplitude-to-viseme alignment so character mouths still animate accurately in sync with neural/cloud audio!
    - Content-addressed local audio cache (`sha256(provider, voice, text, mood, rate, pitch)`) so replaying a play never re-bills or re-synthesizes unchanged lines.
    - OS-native secure API key storage (macOS Keychain, Linux Secret Service, Windows Credential Manager) + automatic graceful fallback to SoftVoice if offline or rate-limited.

### R-10: Exhaustive Mod Framework
A first-class, layered mod architecture allowing creators to override existing game content or add entirely new content without modifying the base game files.

#### Core Architecture
- **Mod Format**: Folder or `.hwhmod` (ZIP/zstd archive) containing a `mod.toml` / `mod.json` manifest (ID, name, author, version, min engine version, dependencies, load priority, content declarations, cover thumbnail).
- **Virtual Resource & Filesystem Layer (VFS)**:
  - Layered resolution order: `Active Play Embedded Mods` → `User Enabled Mods (priority order)` → `Base Game Assets`.
  - Intercepts both `.RF` resource lookups (`Im08`, `snd `, `TEXT`, `STR#`, `ACTR`, `ACTN`, `clut`, `spot`) and file-level opens (`Hob_Logo.wmo`, `fonts/`, `*.ini`, `*.hhi`).
  - Dynamic ID allocation & namespace mapping so multiple mods adding *new* characters, scenes, or sounds never collide on 16-bit resource IDs.
- **Mod Manager UI**: Enable/disable toggles, drag-to-reorder priority, conflict detection (highlighting overlapping overrides), dependency checks, hot-reload during editing, and **export play + required mods as one shareable bundle**.

#### Exhaustive Mod Category Taxonomy
Every moddable surface in Hollywood High, fanned out by category:

| # | Mod Category | What Mods Can Add or Replace |
|---|---|---|
| **1** | **Characters / Actors (`ACTR`)** | Brand-new cast members (expanding beyond the original cast roster) or full replacements of existing actors; custom body/head/eye/brow/hand/clothing sprite layers (`Im08` or RGBA PNG auto-quantized); custom anchor points; gender, default role, hobby, bio, and portrait thumbnails; custom color-swap / outfit / costume variants. |
| **2** | **Poses, Moods, Expressions & Actions (`ACTN`)** | New emotional mood sets (beyond neutral/happy/sad/angry/surprised); custom mouth viseme shapes (full 1:1 phenomizer mouth-class sets); custom idle loops, walk/run cycles, sitting/standing poses, gestures, and multi-frame special actions with custom frame durations and sound triggers. |
| **3** | **Scenes, Backgrounds & Stage Geometry** | Brand-new locations or remastered/HD replacements; **paired Foreground + Background (`FG`/`BG`) occlusion layers** with depth masks so actors walk cleanly behind desks, couches, counters, and doorways; custom depth-scaling planes; walkable floor bounds & stage spots (`spot`); animated background elements (blinking lights, rain, TV screens, clouds); time-of-day / weather scene variants. |
| **4** | **Props & Stage Overlays** | Standalone placeable props (furniture, handheld items, signs, vehicles), animated overlays, foreground framing/vignettes, custom scene transition wipes and fades. |
| **5** | **Sound Effects (`SFX`)** | New or replacement `snd ` effects (WAV/OGG/FLAC auto-converted or played at native high sample rate via R-08); custom SFX bank categories and display names in the Sound Effects picker; pitch/volume randomization and stereo placement metadata. |
| **6** | **Music & Ambient Soundscapes** | New background music tracks, looping scene-bound ambient beds, dramatic stingers, title-card fanfares, lobby/editor music, and theater curtain cues. |
| **7** | **Voices, TTS Presets & Dictionaries** | Custom SoftVoice parameter personalities (rate, pitch, f0 range/perturb, av bias, vowel factor, voicing mode, f0 style); external TTS voice packs (Pocket-TTS / ElevenLabs / OpenAI / OpenRouter / Gemini mappings); custom Pronunciation Dictionary packs (slang, fictional names, regional dialects, foreign-language phonetic rules). |
| **8** | **Idea Machine, Prompts & Templates** | Custom Idea Machine prompt decks (custom genres, settings, character traits, conflicts, plot twists); reusable `.hhi` starter templates; classroom/educational writing prompt packs. |
| **9** | **Titles, Text Cards, Fonts & Typography** | New title-card styles (backgrounds, drop-shadows, outlines, animations); custom caption fonts, sizes, colors, and box styling; custom Script editor fonts (TTF/OTF/GVB1 bitmap packs). |
| **10** | **UI Chrome, Themes, Cursors & Icons** | Full editor skins (Mac Platinum, Windows 95, Dark Mode, HiDPI 2x/vector chrome, custom button art, scrollbars, dialog frames); custom cursor packs (arrow, I-beam, hourglass, drag hand, rotate); custom app & `.hhi` document icons. |
| **11** | **Intro Movies & Cutscenes (`.wmo` / Video)** | Replacement startup splash/intro movies (custom `.wmo` or MP4/WebM cutscenes); custom Theater intro/outro bumpers and intermission cards. |
| **12** | **Play Packs & Total Conversions** | Curated multi-play collections with shared custom cast/scenes/audio, episode ordering, cover art, and self-contained distribution packs (including full *Hollywood* 1995 animal-cast packs or community total conversions). |
| **13** | **Palettes & Visual Filters** | Custom 256-color realized palettes (`clut` overrides), per-scene color grading LUTs, and custom post-processing shader presets (bundled with R-08). |
| **14** | **Scripting & Direction Extensions (Stretch)** | Extended `.hhi` opcodes (backwards-compatible via guarded comments/extensions) for camera pan/zoom keyframes, simultaneous multi-actor animations, custom lighting tints, and conditional triggers. |

---

## Sequencing & Dependencies

```mermaid
flowchart TD
    R01[R-01 Editor Font <0.01 MAE]
    R02[R-02 About Screen]
    R03[R-03 Unlock Auto-Fill]
    R04[R-04 Hollywood 1995 Saves]
    R05[R-05 Analyze This Play Modal]
    R06[R-06 Asset Viewer/Editor/Importer]
    R07[R-07 Native MP4/WebM Export]
    R08[R-08 Frame/Gfx/Sound Upscaling]
    R09[R-09 Launcher & TTS Router]
    R10[R-10 Exhaustive Mod Framework]

    R06 --> R10
    R08 --> R07
    R08 --> R09
    R09 --> R10
    R04 --> R10
```

- **Independent quick wins (can ship incrementally in v0.9.x)**: `R-01`, `R-02`, `R-03`, `R-04`, `R-05`.
- **Foundational creator/media tools**: `R-06` (Asset Explorer + `Im08`/`snd ` importers directly power mod authoring) and `R-08` (upscaling/interpolation directly feeds `R-07` video export and `R-09` launcher presets).
- **Platform capstone (v1.0)**: `R-09` (Launcher + pluggable TTS router) and `R-10` (Exhaustive Mod Framework uniting VFS overrides, custom cast/scenes/audio/voices, and shareable modpacks).
