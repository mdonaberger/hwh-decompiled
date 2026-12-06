# HANDOFF — `recomp-enhanced` (Hollywood High recompilation)

Written 2026-12-02 at the end of the session that closed R-10; extended 2026-12-04
(the offline render), 2026-12-05 (§11: it drives itself end to end) and again 2026-12-05
(§12: the play's own view, and the render's speed to x8). Read this first.
Everything below was verified on this machine on the date its section names.

---

## 1. Objective (verbatim intent)

Implement every ticket in `roadmap/ROADMAP.md` (R-01 … R-10, milestones M1–M4) on branch
`recomp-enhanced`. Completion = re-read each ticket and check the implementation against every
bullet, with a running tally. macOS binaries only. Commit + push at every confirmed milestone.

## 2. Hard constraints (do not violate)

| Constraint | Detail |
|---|---|
| Repo | `/Users/mitch/Developer/forge.mitch.science/hwh-decompiled` |
| Branch | `dev` (default on both remotes; renamed from `attempt2`, merged `recomp-enhanced`) |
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
HEAD       (the CHANGELOG's missing Dec 2 entry and the README's v1.0 state — the commit after 5d094e9f)
5d094e9f   work: the gate build links again; both gates pass on the current tree
a763738f   R-07: the play's own view ends a play, and the offline render keeps up at 4x and 8x
1eb19cdd   R-07: the offline render drives itself end to end; the show runs at 2x
3b0fbe68   R-07: the offline render — RECOMP_VIDEO_RENDER records a play unattended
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
| R-03 Auto-Unlock | **done** | `controls_mac.c` "Auto-Fill & Unlock" on the Unlock modal; the engine walks the original verification |
| R-04 v100 saves | **done** | `HHI_FORMAT.md` audit section; `RECOMP_HW95_DIR`/`hollywood95` mounts (`kernel16_mac.c:803`); `mods.c` `find_base`; round-trip open→edit→play→save |
| R-05 Analyze This Play | **done** | `play_analyzer.mm`: 5 tabs (Overview & Metadata / Cast & Speaking, 13 sortable metrics / Scene-Shot-Pacing Timeline / Assets & Diagnostics incl. `<<17>>` + `Map:` / color-coded Screenplay) + JSON/Markdown/TXT export |
| R-06 Asset Explorer | **done** (WAV+FLAC, not OGG) | `asset_explorer.mm`: 16,034 assets (10,972 Im08 / 915 snd / 2,958 text / 1 wmo); PNG→Im08, audio→snd, GIF/spritesheet/batch PNG, overlay + Revert + Package as Mod |
| R-07 video export | **done** | `video_export.mm`: H.264+AAC MP4, VP9/Opus WebM, resolution/fps/bitrate presets, self-test PASS 1280x920@60 + 48 kHz; plus the offline render (§11): `RECOMP_OPEN_FILE=<play> RECOMP_VIDEO_RENDER=<out>` renders a whole play unattended — File > Open on MAIN16's own readiness, the stock's bare-name route, Theater, a save prompt answered at its button, one Play press verified by the projector button's color — and closes on the show's ending; bioclass 84 s of wall time for a 164.0 s movie, the show at 2x (§12: the ladder to x8) |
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

The offline render, end to end (about 84 s; §11, §12):

```bash
RECOMP_BACKGROUND=1 RECOMP_OPEN_FILE="$PWD/bioclass.hhi" \
  RECOMP_VIDEO_RENDER=/tmp/bioclass.mp4 "$APP"
# [drive] File > Open posted (MAIN16's activity ready) … the performance began (1 play click)
# [render] the show runs at x2 … [drive] the performance is over
# [render] the performance ended — closing /tmp/bioclass.mp4      → exit 0
#   … "[render] guest … ; 4626 presents, 583 new pictures, 583 in the movie"
#   on its progress lines (bioclass at 2x)
python3 tools/test_v100_hhi.py "$APP"   # R-04: format 7/7 + live open+save round-trips
python3 tools/font_verify.py            # R-01: All 12 Times GVB1 strikes validated
work/build_arm64_sp.sh        # the binary both gates run — rebuild it first (it had not linked since Dec 2 until 2026-12-05)
for m in sound title pron2 idea cprof script; do work/modal/drive.sh $m /tmp/m-$m; done; work/modal/score.sh   # the popups, ~5 min
work/gate_plays.sh            # the five plays, ~35 min: the owner's acceptance test — the numbers to expect are in §12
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

1. Nothing is open on the roadmap's tickets (§4), and §11's two notes are closed (§12).
   Next candidates: the R-06 OGG limitation (a vendored encoder is a policy decision);
   and the default render speed — 2; 4 halves the wall time for a show 2.5–2.8% long (§12) —
   is a preference to confirm with the owner.
2. The two gates' drivers live only on this machine: `work/gate_plays.sh`,
   `work/rescore_drive.sh`, `work/modal/drive.sh` and `work/modal/score.sh` are
   untracked (`.gitignore`'s `work/`); only their scorers (`tools/time_warp_score.py`,
   `tools/modal_diff.py`) and `work/build_arm64_sp.sh` are in git. Whether the owner's
   acceptance test belongs in the repo is the owner's call.
3. Observations from the gates (§12), none a blocker: three master frames of BIOCLASS
   (139 s) show a gesture the port draws a beat apart (MAE 8.4 against the scorer's 8.0
   cut); DEMO's lead is +0.4 s at its last master frame.
4. A full `./build-macos.sh` (content + smoke) before any release; the development
   builds are `--no-content --no-smoke`.
5. Commit + push after each confirmed step: `git push origin recomp-enhanced`.

## 8. Committed

Dec 4: `3b0fbe68` (the offline render). Dec 5: `1eb19cdd` (the end-to-end drive), then
`a763738f` (the play's own view, the render's speed) and `5d094e9f` (the gate build's fix,
the gates' results). The CHANGELOG's missing Dec 2 entry and the README's v1.0 state, in
the commit that follows `5d094e9f`.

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
* Play-close detection: the frame window is never retitled away from the play; the signal is
  the play's own view — the frame's non-dialog controls showing at the `*.HHI` title and in
  the 3 s after it (`[view]` under `RECOMP_LOG_MSG`). The Theater hides the whole view
  (`hwh_theater_opens()` counts the openings; the drive reads it); any of it shown again
  (cmd≠0, 1.5 s guard) ends the play. Dialogs (class `blt db`) never count, and a control
  destroyed leaves the view. A show that runs out stays in the theater on its last scene:
  nothing is re-shown, and the unattended drive reads that ending off the projector's button.
* Play packs: a mod shipping `*.hhi` (root or `plays/`) leads the enabled order while its play is
  open; compose copies plays into the compose dir so the engine resolves them by bare name.

## 11. The offline render, end to end (2026-12-05)

`RECOMP_OPEN_FILE=<play> RECOMP_VIDEO_RENDER=<out.mp4|out.webm>[,fps]` with the binary in the
background (`RECOMP_BACKGROUND=1`) renders one whole performance and exits 0. The drive
(`user16_mac.c`, `RECOMP_DRIVE=1`, which the render turns on when the caller passes no
`RECOMP_INPUT_SCRIPT`) does, each step on the engine's own signal:

1. waits for MAIN16's opening activity (`ds60:[4F50] != 0` — the Open handler's own first
   check, `seg026_12A0`), then posts WM_INITMENU + File > Open; the dialog's scripted answer
   is the play's bare upper-case name, staged into `work/hostbuild/game/` — the stock's route,
   so the frame's `Hollywood High - NAME.HHI` title arms the play's settings;
2. "loaded" = that command's dispatch returned (`USER_DISPATCHMESSAGE`);
3. presses the Theater button (576,126); "the theater is open" = the play's whole view went
   away (`hwh_theater_opens()`, §10). A press that falls on a frame a modal prompt disabled
   is discarded, so it is pressed again after a wall timeout;
4. answers "Save changes to this document before closing?" by finding the BUTTON whose title
   begins `Don` and pressing it at its own center (`hwh_input_find_button`);
5. presses the play triangle (131,445) ONCE: the verdict compares the projector button's
   presented colors (`hwh_frame_color_sum`, palette + bank) before the press and a frame +
   600 ms after it. The same press pauses the show, and the button's index bytes are the same
   in both states — read colors, never indices;
6. reads the ending the same way: the icon back to the triangle. The render then closes on
   "the performance ended".

Measured on bioclass (this build): 84 s of wall time for a 164.0 s movie (586 frames,
−16.5 dB mean), one play press. The clock: the boot, the load and the theater's opening
run at the stock's pace; the guest clock switches (`hal_clock_scale`) to
`RECOMP_VIDEO_RENDER_SCALE` (default **2**) only once the performance has begun. §12 has
the ladder to x8 and what stretches a scaled show.

Two things a scaled clock from boot breaks, both found this session: `seg084_0990` divides by
the intro's remaining time (`[DIV0] idiv32`), and `RECOMP_SKIP_LOGO`'s stand-in never took
effect because the path mapper preferred `extracted/` — both fixed; the lobby is up in 2.5 s.

The two notes that stood here — a caller-scripted reload ending the render, and the speeds
above x2 — are closed in §12.

Harness additions: `t:push,<title>` in `RECOMP_INPUT_SCRIPT` (waits for the button, presses
its center); `RECOMP_MENU_OPEN=0` is off; `RECOMP_TRACE_CMD=1` traces the Open command's
path (which loop's peek took it, every lifted entry its dispatch ran).

## 12. The play's own view, and the offline render's speed (2026-12-05, later)

**The play-end watch** (the CHANGELOG's "Dec 5, later" entry has the trace): a play's own
view is its frame's non-dialog controls, shown at the `*.HHI` title or in the 3 s after it.
The Theater hides all of it; any of it back ends the play (R-09's settings, and without the
drive the render). The drive's "the theater is open" reads the same count. A save prompt
no longer arms it, so a reload — and any dialog — cannot end a play. Verified both ways:
a caller's script through reload → Theater → Play → EXIT, and the drive through a forced
save prompt.

**Where x8's time went** (`sample`, 8 s during bioclass): the display path (`nextDrawable`
33.7%, the wait after the upscale 15.4%), a blocking native event fetch (17.1%), the
controls composite (23.5%), a bitmap dump rewritten under `/tmp` at every play-surface blit
(6%), `getenv` per pump (2%). All cut (`main_arm64.c`, `metal_present.mm`,
`video_export.mm`, `controls_mac.c`, `gdi16_mac.c`, `user16_mac.c`, `nonlocal_jump.c`).
The encoder is fed as real time (`expectsMediaDataInRealTime = YES`); without it it
declined half the new pictures at x8.

| speed | wall | new pictures / in the movie | narration onsets vs its own 1x (mean, last) |
|---|---|---|---|
| 1x | 162 s | 579 / 579 | — |
| 2x (default) | 84 s | 583 / 583 | +0.78 s, +1.46 s |
| 4x | 45 s | 597 / 597 | +2.25 s, +4.26 s |
| 8x | 26 s | 601 / 601 | +5.59 s, +10.88 s (8.0–12.1 over seven runs) |

A/V is locked in every movie (the sound sits on its own picture changes, median 0.03–0.05 s).

**What stretches a scaled show:** the engine's own work between one narration line and the
next — about 60 ms of wall time a line, N times that in guest time. It is not host blocking
(a clock debt was tried: 5–7 s lifted off the clock at x8, nothing moved) and not the
presents (a gate that caught up its missed slots was tried: nothing moved); both are out of
the tree. [INFERENCE] The next lever is the lifted-code runtime's per-call bookkeeping
(`recomp_jump_push` 5%, `mem_write32` 4% of the thread at x8), which is engine time too.

**Harness:** `RECOMP_BMP_DUMP=1` turns the per-blit `/tmp/hwh_bmp_manifest.txt` + cel dump
back on (it was unconditional). The render's progress line ends
`; N presents, N new pictures, N in the movie`. To measure a speed, compare the
`[svtts] narrate @<guest ms>` lines of its log with a 1x run's.

**The two gates, run 2026-12-05 on the current tree** — the first time since Dec 1: the
gate build had not linked since the app grew its `.mm` files (`work/build_arm64_sp.sh`
is fixed; it compiles every `recomp/app/*.mm` and links what `build-macos.sh` links).

| gate | result |
|---|---|
| popups vs the owner's 2× goldens (capture / sharp) | sound 4.257 / 5.421, titles 5.119 / 6.179, dictionary 7.260 / 8.928, Idea Machine 9.278 / 11.041, Character Profile 8.377 / 9.962, Script page 7.428 / 8.400 — six of six at or better than the Dec 1 table |
| five plays, same clock (median; lead at the master's last frame; frames under 8) | 005 1.49; 0.0 s; 353/353 · JJFOOD 5.47; 0.0 s; 435/435 · PHILNED 4.88; 0.0 s; 503/506 · DEMO 4.58; +0.4 s; 187/187 · BIOCLASS 5.54; +1.1 s; 387/392 — every median under Dec 1's |

The eight master frames not under 8: four fall in a still of the port's, where its capture
holds no frame within the scorer's ±3 ticks (the same-clock frame exists: 6.62); one is the
frame after the click; three are BIOCLASS's gesture at 139 s. The popup gate is
deterministic; on the Dec 1 binary (`work/arm64build.prev`) the Idea Machine and the
Character Profile score identically, and the Script page scores 7.937 / 8.805 — better by
0.5 since (sound, titles and dictionary were not run on it). To score a popup on another
binary, copy `work/modal/drive.sh` beside itself with the binary's path changed (it `cd`s
by its own location) and run `tools/modal_diff.py` as `score.sh` does.