# Hollywood High — Reimplementation Progress

## What This Is

A from-scratch reimplementation of **Hollywood High** (1996, Theatrix Interactive) — a multimedia authoring tool where kids write scripts and animate scenes with talking characters. The original was a Win16 NE binary compiled with Borland C++ 4.x. This is a modern Electron + TypeScript desktop app that loads the original extracted game assets.

## Quick Start

```bash
cd app
npm install
npm run dev
```

---

## Architecture Map: Original → Reimplementation

The original game had 4 binaries. Here's how each subsystem maps to the new code:

| Original Binary | Original Role | New Location | Status |
|---|---|---|---|
| **UNMAIN16.DLL** | Resource manager — file handles, buffered I/O, `.RF` parsing | `scripts/unpack_rf.py` (extractor) + `src/asset-loader.ts` | ✅ Replaced — Python extracts assets at build time, TS loads them |
| **UNLOCK.EXE** | DDE launcher — finds running instance, delegates to MAIN16 | Not reimplemented — single-instance not needed for desktop | ⏭ Skipped |
| **HH16.EXE** | Main engine — event loop, window mgmt, GDI rendering, animation timers | `src/renderer/scene-engine.ts` + `src/renderer/app.ts` | 🟡 Partial — canvas rendering works, no real animation system yet |
| **MAIN16.DLL** | Game logic — scenes, actors, sprites, script engine, TTS, registration | `src/renderer/app.ts` (script editor) + `src/renderer/sound-system.ts` | 🟡 Partial — basic script editing works, no TTS |

---

## File Map

```
app/
├── package.json              Electron v35, Vite 6, TypeScript 5.8
├── tsconfig.json             ES2020/CommonJS, strict, out to dist/
├── vite.config.ts            Bundles renderer from src/renderer/
│
└── src/
    ├── main.ts               Electron main process — 1024×768 window, 9 IPC handlers
    ├── preload.ts             contextBridge — exposes window.hollywoodHigh.* APIs
    ├── types.ts               Shared types: Scene, Actor, Sprite, DialogLine, ScriptEntry, etc.
    │
    ├── asset-loader.ts        Main process — reads extracted/ directory
    │   ├── loadSceneList()      Discovers scene PNGs from SCENES1-3
    │   ├── loadActors()         Returns flat list of all actor PNGs
    │   ├── loadActorGroups()    Groups sprites by character using resource ID scheme
    │   ├── loadSounds()         Discovers WAVs from SOUND1-5 + ACTORS1-4
    │   ├── loadSoundCategories()  Groups sounds: ambient / character-voices / scene / ui
    │   ├── parseTextContent()   Extracts character names, moods, scene descriptions from MAIN text
    │   └── buildAssetIndex()    Returns everything
    │
    └── renderer/
        ├── index.html          Win95-style layout — toolbar, 3-panel, script editor
        ├── styles.css          Full retro Win95 aesthetic (663 lines)
        ├── app.ts              Main renderer — UI state, drag-drop, scene nav, palette tabs
        │   ├── init()            Loads scenes, actors, sounds on startup
        │   ├── placeActorOnStage()  Loads PNG as Image, places on canvas
        │   ├── renderScript()    Renders script entries (dialog + action lines)
        │   ├── exportProject()   Serializes state to .hwh JSON
        │   ├── importProject()   Deserializes .hwh JSON back to state
        │   └── wireToolbar()     Play/pause/stop/step/scene-nav/export buttons
        │
        ├── scene-engine.ts     Canvas-based scene playback engine
        │   ├── play()            requestAnimationFrame loop, auto-advances dialog lines
        │   ├── pause/stop()      Transport controls
        │   ├── stepForward/Back()  Manual stepping
        │   ├── seekTo()          Jump to line (timeline scrubber)
        │   ├── drawSpeechBubble()  White rounded rect with tail, bold name, word-wrapped text
        │   ├── drawHighlight()    Gold glow around speaking actor
        │   └── executeAction()    enter/exit/changeMood/moveTo
        │
        └── sound-system.ts     Web Audio API wrapper
            ├── loadSoundFromBase64()  Decodes WAV via AudioContext
            ├── play()                 Creates BufferSource + GainNode
            ├── stop()                 Linear ramp fade-out
            └── stopAll()              Fade all playing sounds
```

---

## What Works

- **App launches** and shows a window with Win95 styling
- **Scene backgrounds** load from SCENES1-3 PNGs (click scene tabs to switch)
- **Actor palette** populates from ACTORS1-4 — click a character to place it on stage
- **Drag-and-drop** actors around the canvas
- **Sound browser** (Actors | Sounds tab) — click any sound to preview via Web Audio
- **Script editor** — add dialog lines and stage directions (enter/exit/changeMood/moveTo)
- **Double-click** any script line to edit it
- **Scene playback** — Play button runs through dialog lines with speech bubbles and actor highlighting
- **Transport controls** — step forward/back, pause, stop
- **Timeline scrubber** — drag to jump to any line during playback
- **Properties panel** — mood/pose/facing dropdowns for selected actor
- **Export/Import** — saves project as `.hwh` JSON (actors, positions, script)
- **Sound extraction** — 915 WAVs extracted from SOUND1-5 and ACTORS1-4

---

## What Needs Work

### Critical Missing Pieces

| Area | What's Missing | Why It Matters | Difficulty |
|---|---|---|---|
| **Character animation** | Only the first sprite frame loads per character. The original has 7-22 frames per pose, 4-6 poses per character (~300 frames total per character) | Characters are static images — no idle animation, no talking animation, no walking | Hard — need a sprite animation system that cycles frames on a timer, selects the right pose set per action |
| **Pose-aware sprite loading** | `placeActorOnStage()` picks one PNG per actor name. Need to load ALL frames for the selected character and swap them based on mood/action | Properties panel mood/pose dropdowns change state but don't update the sprite | Medium — `loadActorGroups()` already groups sprites by character and pose. Need to use `poses` map in the renderer |
| **Im08 metadata** | `Sprite.width`, `Sprite.height`, `Sprite.anchorX`, `Sprite.anchorY` are all 0 | Sprites have wrong positioning — anchor points determine where feet meet the floor | Medium — the 44-byte Im08 header has this data in the original `.RF` files but the extraction script throws it away. Either re-parse the PNGs or re-extract with metadata |
| **TTS / lip sync** | The original had a full text-to-speech engine with phoneme-to-mouth-shape mapping for animated talking | Characters just stand still during speech bubbles | Hard — this is a major subsystem. Could use Web Speech API as a modern substitute, but mapping to mouth sprite frames is custom |

### Important But Non-Blocking

| Area | What's Missing | Notes |
|---|---|---|
| **Multiple actors per character** | Currently clicking an actor name replaces it. Need to support placing the same character multiple times with independent state | Low effort — just need to not deduplicate |
| **Actor z-ordering** | No depth sorting. Later-placed actors always on top | Need to sort `placedActors` by y-position (lower = in front) |
| **Scene background scaling** | Canvas is fixed 512×342. Original scenes varied in size | Need to detect actual image dimensions and scale canvas |
| **Script reordering** | Can't drag script lines to reorder | Medium — drag-and-drop list |
| **Keyboard shortcuts** | No hotkeys for play/pause/save | Low effort — add keydown handlers |
| **Undo/redo** | No undo for any action | Medium — command pattern |
| **Scene creation** | "Add Scene" button is wired but doesn't create new scenes | Need a scene creation flow |

### Polish

| Area | What's Missing |
|---|---|
| **Title bar buttons** | Minimize/maximize/close are styled but non-functional |
| **Sound playback during scene** | SceneEngine doesn't trigger sounds during playback — only the sound browser plays sounds |
| **Actor entry/exit animation** | SceneEngine sets opacity 0/1 instantly. Should fade in/out |
| **Script line reordering** | No drag to reorder |
| **Character voice assignment** | No way to assign a sound to a character's dialogue line |
| **Menu bar** | No File/Edit/View menus (the original had them) |

---

## Resource ID Scheme (Critical for Actor Grouping)

The original game uses a numeric resource ID scheme to identify characters and poses:

```
Resource ID structure: {characterIndex}{poseGroup}{frameNumber}

Characters 1-10   (ACTORS1) — special/non-human
  1 = Hippie Rat      IDs 1xxx
  2 = Anteater        IDs 2xxx
  3 = Lady            IDs 3xxx
  4 = Alligator       IDs 4xxx
  5 = Police Woman    IDs 5xxx
  6 = Palm Tree       IDs 6xxx
  7 = Girl Dog        IDs 7xxx
  8 = Dog Boy         IDs 8xxx
  9 = Cat Girl        IDs 9xxx
  10 = Piggy          IDs 10xxx

Characters 11-22  (ACTORS2-4) — human characters
  11 = Gus            IDs 11xxx
  12 = Lilly          IDs 12xxx
  13 = Matt           IDs 13xxx
  14 = Jenny          IDs 14xxx
  15 = Susan          IDs 15xxx
  16 = Gary           IDs 16xxx
  17 = Ruthie         IDs 17xxx
  18 = Glenn          IDs 18xxx
  19 = Baby           IDs 19xxx
  20 = Stella         IDs 20xxx
  21 = Anna           IDs 21xxx
  22 = Ed             IDs 22xxx
```

Within each character, sprites are grouped into pose sets by the hundreds digit. Each pose set has sequential frames. For example, Character 11 (Gus) might have:
- Pose 0: IDs 11001-11007 (idle, 7 frames)
- Pose 1: IDs 11101-11113 (talking, 13 frames)
- Pose 3: IDs 11301-11310 (walking, 10 frames)
- Pose 5: IDs 11501-11520 (acting, 20 frames)

The character name mapping is built from:
1. Named button files in ACTORS1 (`"Hippie Rat btn down_1001.png"`)
2. MAIN text files (`"Gus character verb_5111.txt"`)

---

## Asset Inventory

| Type | Count | Location | Notes |
|---|---|---|---|
| Scene backgrounds | ~200 | `extracted/SCENES{1-3}/images/` | PNG, 512×342 approx |
| Actor sprites | 10,623 | `extracted/ACTORS{1-4}/images/` | PNG, various sizes, per-frame |
| Sound effects | 915 | `extracted/SOUND{1-5}/sounds/` + `extracted/ACTORS{1-4}/sounds/` | WAV, 22kHz 16-bit mono |
| Text resources | 2,910 | `extracted/MAIN/text/` etc. | TXT, mac_roman encoded |
| Mood definitions | 17 | `extracted/MAIN/text/Happy (01)___3010.txt` etc. | Happy, Sad, Angry, Cool, Flirtatious, Shy, Embarrassed, Surprised, Frightened, Mischievous, Guilty, Paranoid, Confused, Bored, Silly, Panicked, Pompous |
| Scene descriptions | ~25 | `extracted/MAIN/text/{SceneName}_{id}.txt` | Alien Planet, Alley, Art Gallery, Bedroom, etc. |
| Dialogue prompts | ~100 | `extracted/MAIN/text/` | Character-specific dialogue starters |

---

## Annotated Decompilations (Reference)

The `src/` directory (project root, not `app/src/`) contains annotated C++ decompilations of all 4 original binaries. These are the reference for understanding how the original worked:

| File | Binary | Lines | Key Subsystems |
|---|---|---|---|
| `src/util/resource_manager.cpp` | UNMAIN16.DLL | 1,444 | File handle mgmt, buffered I/O, DLL init |
| `src/auth/unlock_launcher.cpp` | UNLOCK.EXE | 1,028 | DDE initialization, OWL WinMain |
| `src/auth/registration.cpp` | MAIN16.DLL seg 51 | 1,081 | Challenge-response keygen (base-26 hash) |
| `src/scene/scene_manager.cpp` | MAIN16.DLL | 602 | Scene token operations, character placement |
| `src/scene/dialog_handlers.cpp` | MAIN16.DLL | 256 | Dialog box procedures |
| `src/sprite/actor_manager.cpp` | MAIN16.DLL | 224 | Actor construction, pose/mood/orientation |
| `src/text/script_editor.cpp` | MAIN16.DLL | 660 | Script editing, TTS, text buffer management |
| `src/util/module_utility.cpp` | MAIN16.DLL | 1,017 | DLL init, text rendering, file I/O |
| `src/engine/engine_main.cpp` | HH16.EXE | 806 | Entry point, startup, C runtime |
| `src/engine/window_manager.cpp` | HH16.EXE | 381 | Window creation, message handling |
| `src/engine/scene_composition.cpp` | HH16.EXE | 322 | Scene rendering, background layering |
| `src/engine/animation.cpp` | HH16.EXE | 197 | Timer-based animation callbacks |
| `src/engine/sprite_renderer.cpp` | HH16.EXE | 149 | GDI drawing, bitmap ops |
| `src/engine/borland_runtime.cpp` | HH16.EXE | 296 | Borland C++ runtime, OWL thunks |

Raw Ghidra output is in `decomp/` if you need to dig deeper.

---

## Recommended Next Steps (Priority Order)

1. **Pose-aware sprite loading** — Use `loadActorGroups()` → `poses` map to load all frames per character and swap based on mood/pose. This is the single biggest visual improvement.

2. **Frame animation system** — Add a timer-based animation loop to `SceneEngine` that cycles through frames for the active pose (idle → subtle breathing, talking → mouth frames).

3. **Im08 anchor point extraction** — Either re-run `unpack_rf.py` with metadata export, or parse the PNG filenames' original resource IDs to look up anchor data from the `.RF` headers.

4. **Sound during playback** — Wire `SceneEngine.onLineStart` to play the actor's voice sound via `SoundSystem`.

5. **Actor z-sorting** — Sort `placedActors` by y-position before rendering (simple but high visual impact).

6. **Multiple actor instances** — Allow placing the same character multiple times.
