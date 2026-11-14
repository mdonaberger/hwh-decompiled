# Hollywood High — clean Rust port (P0)

A fresh port of Hollywood High (Theatrix Interactive, 1996) authored from
`decomp/` + repo docs only. This workspace is the *only* non-frozen tree;
`decomp/`, `extracted/`, `iso_extract/`, `golden/`, `keygen/`, `scripts/`
and `hollywood-asset-dumper/` are read-only inputs.

## Layout

```
port/
├── Cargo.toml               # workspace, resolver = "2"
├── PROGRESS.md              # per-function ledger (root PLAN.md:49 convention)
├── docs/                    # evidence docs: FONT-LAW.md (the face law:
│   │                        #   Times-14 captions / Comic Sans title /
│   │                        #   MarkerFeltThin overlay, owner-confirmed),
│   │                        #   INTRO-LANE.md (activities are script DLLs;
│   │                        #   MAIN16.DLL is the "main" activity via
│   │                        #   _SCRIPTMAIN; scene 9 "nowhere"; the SCNE
│   │                        #   law; 5 ticks/cel pacing), UNLOCK-HANDSHAKE.md
├── crates/
│   ├── hwh-assets/          # P0 asset-law crate: .RF, Im08/PackBits, clut 999 +
│   │                        #   palette realization, snd→WAV, indexed-PNG oracle
│   │                        #   codec; + scene.rs (SCNE records; the op-18
│   │                        #   scene→row+24 mapping), tables.rs (ROLE/HBBY/
│   │                        #   MOOD/VOX — the 1-based voiceType casting law),
│   │                        #   faces.rs (embedded font corpus: the Times-14
│   │                        #   caption face font-times14.bin per FONT-LAW §5
│   │                        #   v4, the MarkerFelt overlay atlas, the Comic
│   │                        #   Sans title face). ZERO external deps.
│   ├── hwh-hhi/             # P1 play-format crate: .hhi parse (Header/Char/
│   │                        #   Chunk/Map per the seg-11c0 scanf law), opcode
│   │                        #   scan, byte-exact re-serialization. ZERO
│   │                        #   external deps.
│   ├── hwh-logic/           # P1 dispatch crate: the MAIN16 game-logic band —
│   │                        #   engine state, opcode dispatch (ops 5/7/9/18
│   │                        #   events+shots, 1/2/3/4/13/15/16/19 actionset,
│   │                        #   8/12/14 opaque passthrough), frame-verified
│   │                        #   character→cel resolution, golden-anchored
│   │                        #   tick timeline, headless `hwh-play` player.
│   │                        #   ZERO external deps (workspace siblings only).
│   ├── hwh-host/            # P1 engine-host crate: 640×455 index framebuffer
│   │                        #   + realized palette, FUN_10f0 blit family,
│   │                        #   op-18/3/15 placement, z-order compositor,
│   │                        #   WM_TIMER 30 Hz integer pump, cap-100 rect
│   │                        #   pool, HeadlessHost + frame sink. ZERO
│   │                        #   external deps (workspace siblings only).
│   ├── hwh-tts/             # the SVTTS surface (see below): the Win16
│   │                        #   SoftVoice contract as data + protocol + the
│   │                        #   pure-Rust SvEngine. ZERO deps, std only.
│   ├── hwh-editor/          # the PlayDoc document model (title/scene_row/
│   │                        #   cast/script), import from hwh-hhi::Play +
│   │                        #   byte-exact export back (roundtrip gates), the
│   │                        #   stage renderer feed, and the VOX casting law
│   │                        #   (voice.rs — rounds 40-41). Siblings only,
│   │                        #   std only.
│   ├── hwh-editor-gui/      # the editor application — THE CHROME-ONLY
│   │                        #   SHELL (round 216): the viewport is the
│   │                        #   original's screen slice (the chrome's
│   │                        #   menu-bar strip + the OS9 window facade
│   │                        #   + the 640×455 census chrome plane at 1:1);
│   │                        #   stage click/drag, cast/setting strips, VOX
│   │                        #   voice picker, .hhi open/save through the
│   │                        #   chrome popups, the theater with audio;
│   │                        #   --nogui gate, --screen-probe headless
│   │                        #   screen compose. eframe dep (input + raster).
│   ├── rustvoicetts/        # RustVoiceTTS — the SVTTS playground GUI (bin
│   │                        #   rustvoicetts): text box + Speak/Stop driving
│   │                        #   hwh_tts::sv::SvEngine through cpal (one
│   │                        #   utterance at a time), the 20 Win16
│   │                        #   personalities, rate/pitch sliders, waveform
│   │                        #   +spectrum painter, Save WAV, --nogui smoke
│   │                        #   gate; the HH cast row recast through
│   │                        #   hwh-editor::voice — the 26-voice VOX casting
│   │                        #   table (rounds 40-41): the voiceType resolves
│   │                        #   its VOX display name and only the resulting
│   │                        #   personality ROW drives playback, never the
│   │                        #   raw vt. eframe + cpal confined here.
│   └── hwh-app/             # P0 window demo (bin hwh-scene) + evidence
│                            #   examples: intro (the startup lane at the
│                            #   5-tick law, one PNG per tick, 30 fps mux),
│                            #   caption_ab + fontsheet, unlock/unsheet/
│                            #   bltd/sndscan/intro_audio. winit/softbuffer/
│                            #   cpal confined to this manifest.
├── tools/goldendiff/        # P2 parity harness: port frames vs the golden
│                            #   VM-capture session, per-frame MAE in BT.601
│                            #   luma; MEASURES, never tunes (ticket 010 §3).
├── tools/audio_parity_measure.py  # per-utterance port acoustics to json
│                            #   (round 109; numpy-only, tables A/B/C)
├── tools/dump_engine_events.py    # regenerate /tmp/b7 engine event dumps
│                            #   from the REAL SVTTS engine under the pinned
│                            #   wine (round 113; validates every utterance
│                            #   against svref/svwin/manifest.json)
├── tools/dump_mix_trace.py     # round 118: the engine's per-sample
│                            #   emitted words at the output-stage bp —
│                            #   the CONSUMPTION proof instrument
├── tools/vox_probe.py       # rounds 114-117: the VOX w1/w3 laws +
│                            #   the staged/bisect arena probes on the
│                            #   REAL engine
```

## The provenance law

Every ported module opens with:

```rust
// law: <carrier path>:<lines> (FUN_<seg>_<off> if known)
```

- Carriers are `hollywood-asset-dumper/src/*.rs` (the repo's own verified
  implementation, `README.md:55,90`) and `decomp/src/**` (behavioral law,
  MD5-proven per `decomp/README.md:9-17`).
- FUN ids are per-binary: `FUN_10f0_*`/`FUN_10f8_*` live in HH16.EXE,
  `FUN_10c0_0667` (ResProxyLoad) in MAIN16.DLL, `FUN_1098_015b` (WmTimer)
  in HH16.EXE. Where the decomp annotation is missing or empty, the module
  header says so explicitly (see `rf.rs`, `palette.rs`, `snd.rs`).
- The Borland RTL band is linked-not-authored (`decomp/src/BCPP-STYLE.md:15-20`)
  and is deliberately NOT ported.

## The evidence docs (`docs/`)

- `FONT-LAW.md` — the face law, owner-confirmed 2026-11-07: CAPTIONS/
  TEXT = Times New Roman 14 (the embedded `font-times14.bin` under the
  natural `tnr14_adv` pen — "that's the exact font!"); TITLE = Comic
  Sans (the round-5 ruling); TEXT OVERLAY = MarkerFeltThin-Plain
  (MAIN16.DLL @0x8f64c; `fonts/Marker Felt.ttf` rasterized at the
  strip-measured size 14, hmtx advances). The frozen `font.bin` stays
  untouched — a casual glyph plane despite the times14 filename (§5 v4).
- `INTRO-LANE.md` — byte-cited: `_SCRIPTMAIN` (MAIN16 ordinal 2) is the
  ABI handshake (apiVersion 0x6a); MAIN.RF is the activity's resfile;
  scene 9 "nowhere" IS the splash (cel 9); the credits cels 20..75 are
  Im08 row-decades 2..7; the roll advances every 5 ticks under the 30 Hz
  law (owner ruling; the ACTN 6-tick hold still governs actor actions).
  Also the SCNE record law (52/52 corpus-exact) and the row↔art decade
  law: op-18 scene S → row S+24 (bioclass 36 → "classroom"),
  name-corroborated corpus-wide.

## The SVTTS surface (`hwh-tts`)

The Win16 SoftVoice engine contract, reconstructed as data + protocol —
the drop-in specification any voice engine satisfies. Built 2026-11-01
(org run 20261101-1852, lane L5; readout:
`.omc/org/20261101-1852/readouts/L5-task-svtts-surface.md`).

**Grounded in the real binaries** (repo-root `svtts.dll` + `svtran.dll`,
read-only NE analysis; every row cited in the crate):

- svtts.dll: 30 entry-table ordinals; 27 SV* names (SVNARRATE=2 …
  SVTTS=28), resident WEP/___EXPORTEDSTUB/NARRATORWNDPROC. Provenance:
  "SoftVoice TTS evaluation system for use by CREATIVE LABS", version
  stamp "Theatrix Interactive / October 21, 1995" — an evaluation build
  delivered to the game's own developer. svtran.dll: SVTEXTTOPHON=2 +
  SVLOAD/UNLOADUSERDICTIONARY=3/4.
- HH16.EXE seg 1150 @0x740de: the 17 decorated names the game resolves
  (`SVOpenSpeech@20` … `SVSetF0Style@8`). PLAN's "+5 unnamed" were SIX
  (SVAbort/SVPause/SVResume@4, SVSetF0Range/SVSetAVBias@8,
  SVSetF0Style@8) — all named; SVTextToPhon@24 is SVTRAN's, not SVTTS'.
- The voice model: 20 personality records (72 B each, svtts.dll 0x16380),
  names `Male` … `Choir Boy`, 35 parameter words each — carried verbatim
  (golden-diffed in tests; the VOX-bridge rows byte-corrected in
  round 41). [VERIFY] markers stay honest: personality-word semantics,
  SVTIMERCALLBACK/SVWARP/SVTTS call sites.

**Version delta**: HH16 resolves DECORATED names; the root DLLs export
UNDECORATED ones (setters `retf 4` vs the game's `@8`; OpenSpeech/Narrate
`retf 16` vs `@20`). Win16 `GetProcAddress` matches exactly (no `@nn`
stripping), so a faithful DLL clone must export the decorated names; a
protocol engine ignores the question entirely.

**How an engine slots in** (`svtts-proto --exports` prints the table):
*protocol engines* (macOS `say`, piper…) speak
`voice=<v>\nvt=<n>\ntext=<...>\n` on stdin and answer
`duration_ticks=<n>\nwav_len=<m>\n` + m bytes of canonical PCM WAV on
stdout (`hwh_tts::protocol`; `svtts-proto.rs` is the working reference —
honest silence: it proves the protocol, not the voice). *a real DLL
clone* implements the 30 ordinals of `surface.rs`'s `SVTTS_EXPORTS` (+
svtran's 5), decorated names per `GAME_RESOLVE_ORDER`. *the in-repo
reimplementation*, `hwh_tts::sv::SvEngine`, drives the playground GUI
and hwh-app. Durations obey `floor(frames × 30 / rate)`
(`hwh_tts::duration`); cache keys are `sha256(text|voice)`
(`hwh_tts::protocol::cache_key`, matches `<target>/tts-cache/`).

## Build / test / run

```sh
cd port
cargo build --workspace --release
cargo test -p hwh-assets --release          # oracle gates vs extracted/ fixtures
cargo run -p hwh-assets --release --bin hwh-assets-verify   # full-corpus sweep
cargo test -p hwh-hhi --release             # parse-law + round-trip gates
cargo run -p hwh-hhi --release --bin hwh-hhi-verify         # 7-fixture round-trip sweep
cargo test -p hwh-host --release            # blit/placement/compositor/pump/pool gates
cargo run -p hwh-host --release --bin hwh-host-check        # P1 oracle self-check (demo.hhi op-18)
cargo run -p hwh-host --release --bin hwh-host-check -- --screenshot /tmp/p1-host-frame.png
cargo test -p hwh-logic --release           # dispatch/timeline/pool/corpus gates
cargo run -p hwh-logic --release --bin hwh-play -- demo.hhi --first-shot-check
cargo run -p hwh-logic --release --bin hwh-play -- demo.hhi --frames /tmp/p1-frames
cargo test -p hwh-editor --release          # PlayDoc roundtrip + VOX bridge gates
cargo test -p hwh-tts --release             # SVTTS surface/voice/protocol/duration gates
cargo run -p hwh-editor-gui --release                       # the editor GUI (the boot intro plays first; the chrome screen after)
cargo run -p hwh-editor-gui --release -- --screen-probe /tmp/screen.ppm  # the headless screen compose (bar + File popup + facade)
cargo run -p hwh-editor-gui --release -- --intro-probe 100 /tmp/intro.ppm  # the boot lane's plane at a tick (splash 0..71, credits 72..351)
cargo run -p hwh-editor-gui --release -- --theater-smoke PLAY.hhi  # the theater pipeline, headless
cargo run -p hwh-app --release --bin hwh-scene              # window demo
cargo run -p hwh-app --release --bin hwh-scene -- --self-check
cargo run -p hwh-app --release --bin hwh-scene -- --screenshot /tmp/p0.png
cargo run -p hwh-app --release --example intro -- --out DIR # the intro at the tick law (30 fps mux)
cargo run -p hwh-app --release --example caption_ab         # the caption-face A/B evidence
cargo run -p rustvoicetts --release                         # RustVoiceTTS playground GUI
cargo run -p rustvoicetts --release -- --nogui "Hello, is this Lilly? This is Gary."  # headless smoke gate
```

Tests and binaries locate the decompiled repo root through `HWH_ROOT`
(defaults to the cargo workspace's grandparent layout).

## Dependency policy

`hwh-assets`, `hwh-hhi`, `hwh-logic`, `hwh-host`, `hwh-tts` are
dependency-free; `hwh-editor` adds workspace siblings only (std only).
The GUI/audio tier stays confined: `hwh-app` takes `winit`/`softbuffer`/
`cpal`, `rustvoicetts` takes `eframe` + `cpal`, `hwh-editor-gui` takes
`eframe` — the reserved GUI-tier dep (root PLAN.md §Architecture). No
PRNG, no wall-clock in gameplay paths (`PLAN.md:25-31`); the 30 Hz pump
is the `FUN_1098_015b` WM_TIMER analogue.
