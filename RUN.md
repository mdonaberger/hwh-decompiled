# How to Run
> **STALE (pre-`attempt2`) — kept for history.** The Electron app was
> deleted; the shipped products are the `port/` workspace binaries
> (`./port/hwh.sh` launches the editor GUI or any workspace bin).
> Authoritative: `port/README.md`.


## Electron App (TypeScript reimplementation)

```bash
cd app
npm install    # first time only
npm run dev    # build + launch
```

### Other commands

| Command | What it does |
|---------|-------------|
| `npm run dev` | Build everything and launch the app |
| `npm run build` | Compile TypeScript + bundle renderer |
| `npm run typecheck` | Type-check without emitting |
| `npm run dist` | Build + package as distributable |

## Asset Extraction

If you need to re-extract assets from the `.RF` files:

```bash
cd /tmp && python3 /Users/mitch/Developer/forge.mitch.science/hwh-decompiled/scripts/unpack_rf.py
```

Output goes to `extracted/`. Requires `pip install Pillow`.

## Keygen

```bash
python3 scripts/keygen.py "6 K 7 B"
# or just open keygen.html in a browser
```

## Ghidra Re-decompilation

If you need to re-run decompilation (Ghidra must be installed):

```bash
/Applications/Ghidra.app/Contents/Resources/ghidra/support/analyzeHeadless \
  /tmp/ghidra_project HollywoodHigh \
  -import iso_extract/HH16.EXE \
  -scriptPath ~/.ghidra/.ghidra_11.0.3_PUBLIC/ghidra_scripts \
  -postScript ExportAllToC.py decomp/hh16_raw.c
```

## Project Layout

```
decomp/          Raw Ghidra spaghetti C (4 files, ~173K lines)
src/             Annotated C++ decompilations (15 files, ~10K lines)
app/             Electron + TypeScript reimplementation
  src/
    main.ts          Electron main process
    preload.ts       Context bridge
    asset-loader.ts  Reads extracted/ assets
    types.ts         Shared TypeScript types
    renderer/
      app.ts         Main UI logic
      scene-engine.ts   Scene playback engine
      sound-system.ts   Web Audio API playback
      index.html     Win95-style layout
      styles.css     Retro Win95 aesthetic
extracted/       Game assets (10,972 PNG, 915 WAV, 2,910 TXT)
iso_extract/     Original binaries + .RF files
scripts/         unpack_rf.py, keygen.py
```
