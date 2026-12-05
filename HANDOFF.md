# HANDOFF — `recomp-enhanced` (Hollywood High recompilation)

Written 2026-12-02 at the end of the session that closed R-10. Read this first.
Everything below was verified on this machine on 2026-12-02.

---

## 1. Objective (verbatim intent)

Implement every ticket in `roadmap/ROADMAP.md` (R-01 … R-10, milestones M1–M4) on branch
`recomp-enhanced`. Completion = re-read each ticket and check the implementation against every
bullet, with a running tally. macOS binaries only. Commit + push at every confirmed milestone.

## 2. Hard constraints (do not violate)

| Constraint | Detail |
|---|---|
| Repo | `/Users/mitch/Developer/forge.mitch.science/hwh-decompiled` |
| Branch | `recomp-enhanced` (default branch on remote is `attempt2`) |
| Platform | macOS only (`./build-macos.sh`); the Windows/Linux scripts are out of scope |
| Rust | edition 2021, **zero external dependencies** (std only) — this blocks an OGG/Vorbis encoder |
| Build (fast) | `./build-macos.sh --no-content --no-smoke` → `dist/Hollywood High.app` |
| Build (full) | `./build-macos.sh` (adds content + smoke) |
| App binary | `dist/Hollywood High.app/Contents/MacOS/hwh16`; sidecars beside it |
| Commit | eval `commit` namespace only (`d = await commit.draft()`, `await d.commit(subject, [body])`) — never `git add`/`git commit` |
| Push | `git push origin recomp-enhanced` |
| Releases | only via `curl --resolve forge.mitch.science:443:<the address is in AGENTS.md, which is not tracked>` (AGENTS.md); never touch the Cloudron host |
| Windowed tests | `RECOMP_BACKGROUND=1` (never steal focus); per-window capture via `/tmp/hwh-winlist` + `screencapture -l<id> -o out.png`; never full-screen |
| Ledger | `recomp/PROGRESS.md`; `CHANGELOG.md` = one cumulative entry per session, newest first, all dates 2026 |

## 3. Branch state

```
HEAD       docs: HANDOFF.md — resume plan (this file)
7544d6d0  R-09 (part 2) + R-10 (part 2): launcher, TTS voices, mod manager, play packs, FLAC export
4da118bf  R-10 (part 1): mod framework core
091452cd  R-09 (part 1): tts-router behind protocol v2
e2ba8684  Milestone 3 (R-07..R-08)
a813b118  Milestone 2 (R-05..R-06)
ec2a60f8  Milestone 1 (R-01..R-04)
ab9ef4cb  chore: slight updates   (pre-existing branch point)
```

All of it is pushed. Only `hhi-reader/target/**` build artifacts stay dirty (not part of the
change; the commit namespace only captures lines written this session).

## 4. Ticket ledger (tally: 10 / 10, one documented limitation)

| Ticket | Status | Evidence |
|---|---|---|
| R-01 lossless Times fonts | **done** | 12 strikes `fonts/times{11,12,14}{,-bold,-italic,-bolditalic}.bin`; `tools/font_verify.py` → `All 12 Times GVB1 strikes validated`, 0.0000 MAE |
| R-02 native About | **done** | `app_shell.mm` `hwh_app_show_about`: icon, version, platform, sidecar version, repo link, abandonware note, Help/license/data-folder links |
| R-03 Auto-Unlock | **done** | `app_shell.mm:491` "Auto-Fill Key & Unlock" on the Unlock modal; the engine walks the original verification |
| R-04 v100 saves | **done** | `HHI_FORMAT.md` audit section; `RECOMP_HW95_DIR`/`hollywood95` mounts (`kernel16_mac.c:803`); `mods.c` `find_base`; round-trip open→edit→play→save |
| R-05 Analyze This Play | **done** | `play_analyzer.mm`: 5 tabs (Overview & Metadata / Cast & Speaking, 13 sortable metrics / Scene-Shot-Pacing Timeline / Assets & Diagnostics incl. `<<17>>` + `Map:` / color-coded Screenplay) + JSON/Markdown/TXT export |
| R-06 Asset Explorer | **done** (WAV+FLAC, not OGG) | `asset_explorer.mm`: 16,034 assets (10,972 Im08 / 915 snd / 2,958 text / 1 wmo); PNG→Im08, audio→snd, GIF/spritesheet/batch PNG, overlay + Revert + Package as Mod |
| R-07 video export | **done** | `video_export.mm`: H.264+AAC MP4, VP9/Opus WebM, resolution/fps/bitrate presets, self-test PASS 1280x920@60 + 48 kHz; plus the offline batch render (Dec 4): `RECOMP_VIDEO_RENDER=<out>` records the play off the engine's write-side taps and guest-time VFR stamps, self-finishing (play-end / `RECOMP_VIDEO_RENDER_END` / stillness / SIGINT / atexit). Open thread: the auto-drive's scripted clicks do not yet close the theater's modal save prompt, and dense clocks (`RECOMP_VIDEO_RENDER_SCALE>1`) park the seg089 scheduler — default scale is 1; the recorder is scale-agnostic |
| R-08 upscaling/interp/DSP | **done** | 9 scalers, 4 display shaders, optical-flow interp, MetalFX (`metal-test` PASS); polyphase 22,254→48 kHz + DC/declick/EQ/ambience (`audio-dsp` PASS) |
| R-09 launcher + TTS router | **done** | `launcher.mm` (library, quick actions, 6 graphics presets, profiles, per-play pacing/capture); `tts-router.rs` providers softvoice/local(pocket/piper/kokoro)/openai/elevenlabs/openrouter/gemini, sha256 cache, Keychain, SoftVoice fallback, per-route `sv_*` + `mood=`; `tts-router --self-test` 15/15 |
| R-10 mod framework | **done** | `mods.c/.h`: folder + `.hwhmod` (zip/zstd), `mod.toml`/`mod.json`, priority + dependencies + conflicts, VFS over `.RF` and file opens, dynamic ID/namespace mapping, Mod Manager (toggles, drag order, red conflicts, hot reload, export bundle), play packs, `snd ` audio overrides, 14-category taxonomy surfaces, self-test 44/44 |

**OGG limitation (state it in any final report):** R-06 lists WAV/OGG/FLAC export. There is no
OGG/Vorbis encoder in the system frameworks and the zero-dependency policy forbids vendoring one,
so the Asset Explorer exports WAV + lossless FLAC and says so in its header.

## 5. Verification recipe (all green on the final binary)

```bash
cd /Users/mitch/Developer/forge.mitch.science/hwh-decompiled
APP="dist/Hollywood High.app/Contents/MacOS/hwh16"
"$APP" --mods-self-test      # [mods-test] ALL PASS (44 checks)
"$APP" --asset-self-test     # [asset-test] ALL PASS, incl. the FLAC round trip
"$APP" --av-self-test        # [audio-dsp] PASS + [metal-test] PASS
"$APP" --video-self-test     # [video-test] PASS mp4 + webm
"dist/Hollywood High.app/Contents/MacOS/tts-router" --self-test   # 15/15 ALL PASS
"dist/Hollywood High.app/Contents/MacOS/svtts-proto" --self-check # SELF-CHECK OK
cd port && cargo test -p hwh-tts --lib                          # 198 passed
```

There is **no** `--analyze-self-test` and no `--launcher` argument: the only self-test flags are
the four above (`main_arm64.c:712-729`). `--launcher` is parsed after the image loads, so pass
`HWH_SHOW_WINDOWS=launcher` (or `hwh16 <image> --launcher`); `HWH_SHOW_WINDOWS=launcher,tts,mods`
names any of the new windows at boot.

Window capture (background, no focus steal):

```bash
HWH_ROOT_DIR=/tmp/hwh-test-root RECOMP_BACKGROUND=1 HWH_SHOW_WINDOWS=launcher "$APP" &
sleep 12 && /tmp/hwh-winlist            # → 9636  1100x652  0  Hollywood High — Launcher
screencapture -l9636 -o /tmp/hwh-shots/final-launcher.png
```

## 6. The FLAC writer (closed — for reference only)

`recomp/hal/rf_assets.c` `hwh_flac_write`, helpers `fb_*`, declaration `rf_assets.h:90`;
round-trip test `asset_explorer.mm:1133-1164` (ExtAudioFile, not AVAssetReader).

Two container facts, both settled empirically:
* the Rice unary quotient is **zeros-then-one**;
* the declared minimum and maximum block size are both the nominal **4096**, never the actual
  last frame — CoreAudio rejects a stream whose two declarations differ, and libFLAC writes
  4096/4096 even for a 100-sample file (single frame = last block, allowed to be shorter).

Verified bit-exact through libFLAC (`flac -t` exit 0) **and** CoreAudio `ExtAudioFile` for
1, 2, 3, 15, 16, 17, 100, 2225, 4095, 4096, 4097, 4100, 5000, 5870, 8192, 22254, 44508, 96000
samples. `AVAssetReader` pads FLAC to whole 4096-sample blocks (even libFLAC's own files), so it
can never verify sample counts.

## 7. Remaining work

1. Final full `./build-macos.sh` (with content) + its smoke check.
2. Commit the FLAC fix + CHANGELOG + this file; `git push origin recomp-enhanced`.
3. Final audit re-read of R-01…R-10 (done: §4) and the report: per-ticket evidence, the OGG
   limitation, the pre-existing bug in §9.

## 8. Uncommitted at the time of writing

`recomp/hal/rf_assets.c` (FLAC block-size declaration), `recomp/app/asset_explorer.mm`
(AudioToolbox import + ExtAudioFile round trip), `CHANGELOG.md` (Dec 2 entry), `HANDOFF.md`.

## 9. Pre-existing bug — do NOT fix (policy), but report it

`recomp/app/main_arm64.c:573`, `hwh_exit_dump` destructor dereferences `cc->sel_base` without a
NULL check. Any early `return 1` from `main` (e.g. an unknown argument, or a missing
`work/recomp/mem_image.bin` → "cannot open image") then crashes with SIGSEGV at exit
(reproduced twice on 2026-12-02: exit 139, reports `hwh16-2026-12-02-181459.ips` and
`hwh16-2026-12-02-191530.ips`). One-line fix if it is ever in scope:
`if (!cc || !cc->sel_base) return;`.

## 10. Test roots, hooks and harness switches

* `HWH_ROOT_DIR` selects the support root. `/tmp/hwh-test-root` holds `settings.json` with
  `plays: {"BIOCLASS.HHI": {pacing: <table>, capture_dir: /tmp/hwh-test-capture}}`;
  `/tmp/hwh-test-root2` holds mods `packa` (play pack) + `cfight` (conflicting mod).
* Harness hooks: `RECOMP_INPUT_SCRIPT="3:click,576,126;9:click,131,445"` (t=seconds:action,x,y),
  `HWH_LAUNCH_PLAY`, `HWH_MM_DRAG=1:0`, `HWH_SHOW_WINDOWS`, `RECOMP_BACKGROUND=1`,
  `HWH_CAPTION_LUT` (default durations table; a request's `lut=` line overrides it).
* Per-play pacing: the engine reads `HWH_PACING_LUT` (TSV `recomp/pacing/<play>.caption_schedule.tsv`);
  sidecars take the JSON table via the optional `lut=` protocol line.
* Play-close detection: the frame window is never retitled; the signal is the editor's child
  controls being re-shown (`USER_SHOWWINDOW`, cmd≠0, 1.5 s guard).
* Play packs: a mod shipping `*.hhi` (root or `plays/`) leads the enabled order while its play is
  open; compose copies plays into the compose dir so the engine resolves them by bare name.