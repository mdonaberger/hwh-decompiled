# HANDOFF — `recomp-enhanced` (Hollywood High recompilation)

Written 2026-12-02 at the end of a working session. Read this first; it is the resume plan.
Everything below was verified on this machine on 2026-12-02 unless marked otherwise.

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
| Platform | macOS only (`./build-macos.sh`); Windows/Linux scripts exist but are out of scope |
| Rust | edition 2021, **zero external dependencies** (std only) — this blocks an OGG/Vorbis encoder |
| Build (fast) | `./build-macos.sh --no-content --no-smoke` → `dist/Hollywood High.app` |
| Build (full) | `./build-macos.sh` (adds content + smoke) |
| App binary | `dist/Hollywood High.app/Contents/MacOS/hwh16` |
| Commit | eval `commit` namespace only (`d = await commit.draft()`, `await d.commit(subject, [body])`) — never `git add`/`git commit` |
| Push | `git push origin recomp-enhanced` |
| Releases | only via `curl --resolve forge.mitch.science:443:<the address is in AGENTS.md, which is not tracked>` (AGENTS.md); never touch the Cloudron host |
| Windowed tests | `RECOMP_BACKGROUND=1` (never steal focus); per-window capture via `/tmp/hwh-winlist` + `screencapture -l<id> -o out.png`; never full-screen |
| Ledger | `recomp/PROGRESS.md`; `CHANGELOG.md` = one cumulative entry per session, newest first, all dates 2026 |

## 3. Branch state

```
HEAD       docs: HANDOFF.md — resume plan for the next session (this file)
7544d6d0  R-09 (part 2) + R-10 (part 2): launcher, TTS voices, mod manager, play packs, FLAC export
4da118bf  R-10 (part 1): mod framework core — manifests, .hwhmod install, checks, RF composition, VFS mount
091452cd  R-09 (part 1): tts-router — pluggable local/cloud TTS engine router behind protocol v2
e2ba8684  Milestone 3 (R-07..R-08): GPU upscaling/shaders/interpolation, polyphase audio DSP, MP4/WebM export
a813b118  Milestone 2 (R-05..R-06): Play Analyzer modal and Multi-Media Asset Explorer
ec2a60f8  Milestone 1 (R-01..R-04): lossless Times GVB1 fonts, native About, Auto-Unlock, v100 saves
ab9ef4cb  chore: slight updates   (pre-existing, branch point)
```

Everything through `7544d6d0` is pushed. The R-09 part 2 + R-10 part 2 work is **committed**
(§7 lists what it touched); only `hhi-reader/target/**` build artifacts stay dirty.

## 4. Ticket ledger (tally: 9.5 / 10 done)

| Ticket | Status | Evidence |
|---|---|---|
| R-01 lossless Times fonts | **done** | 12 strikes `fonts/times{11,12,14}{,-bold,-italic,-bolditalic}.bin`; `tools/font_verify.py` → `All 12 Times GVB1 strikes validated`, 0.0000 MAE vs lossless reference |
| R-02 native About | **done** | `recomp/app/app_shell.mm` `hwh_app_show_about` (repo link + abandonware note), window capture verified |
| R-03 Auto-Unlock | **done** | `app_shell.mm:491` "Auto-Fill Key & Unlock" on the Unlock dialog |
| R-04 v100 saves | **done** | `HHI_FORMAT.md` audit section; `RECOMP_HW95_DIR`/`hollywood95` mounts in `kernel16_mac.c:803`; `mods.c` `find_base` |
| R-05 Play Analyzer | **done** | `recomp/app/play_analyzer.mm`, 5 tabs + JSON/MD/TXT export (BIOCLASS: JSON v110, 13 cast, 23 lines, 358 words) |
| R-06 Asset Explorer | **done except FLAC export** | `recomp/app/asset_explorer.mm`; 16,034 assets indexed (10,972 Im08 / 915 snd / 2,958 text / 1 wmo); PNG→Im08, audio→snd, overlay, Revert, Package as Mod. **FLAC round-trip self-test still fails (exit 40)** — §5 |
| R-07 video export | **done** | `recomp/app/video_export.mm` AVAssetWriter/VideoToolbox H.264+AAC MP4 + VP9/Opus WebM; self-test PASS 1280x920@60 + 48 kHz |
| R-08 upscaling/interp/DSP | **done** | 9 scalers, 4 display shaders, optical-flow interp, MetalFX (`metal-test` PASS); polyphase 22,254→48 kHz with DC/declick/EQ/ambience (`audio-dsp` PASS) |
| R-09 launcher + TTS router | **done** | `recomp/app/launcher.mm`; `port/crates/hwh-tts/src/bin/tts-router.rs` (softvoice/local/openai/elevenlabs/openrouter/gemini, sha256 cache, Keychain, SV fallback); `cargo test -p hwh-tts --lib` 198 pass; `tts-router --self-test` 15 PASS |
| R-10 mod framework | **done except the FLAC sub-item** | `recomp/hal/mods.c/.h`: manifests, `.hwhmod`, conflict/dependency checks, RF composition, VFS mount, play packs, audio `snd ` overrides, structured status, hot reload; extended self-test 44/44 PASS |

**OGG limitation (must appear in the final report):** R-06 asks for OGG export; there is no
system OGG/Vorbis encoder and the zero-dependency policy forbids vendoring one. The Asset
Explorer header states WAV + lossless FLAC instead. This is a deliberate, documented scope
reduction, not an oversight.

## 5. In-flight work: the FLAC writer (the only blocker)

Code: `recomp/hal/rf_assets.c` `hwh_flac_write` (~lines 699–886), helpers `fb_*`, declaration
`recomp/hal/rf_assets.h:90`. Test: `recomp/app/asset_explorer.mm:1132-1168`.

### 5.1 What is already proven (do not re-litigate)

* Unary coding is **zeros-then-one** (quotient zeros, terminated by a 1). Settled empirically:
  8/8 probes bit-exact through libFLAC after the flip; the spec's own example (`k=3 => 001`) agrees.
* Header codes: block size `0111` (16-bit size−1 at header end), sample rate `1101` (16-bit Hz),
  channel assignment = channels−1 (mono `0000`), sample size `100` (16-bit).
* All-zero residual partition = param `1111` + 5-bit `0`.
* CRCs: CRC-8 poly `0x07`, CRC-16 poly `0x8005`, init 0, MSB-first.
* Zero MD5 in STREAMINFO is accepted by CoreAudio (verified with a `flac --no-md5` reference file).
* `flac -t` exits 0 with no errors on every file the writer produces.
* A single full 4096-sample frame decodes **bit-exactly** through CoreAudio.
* Two full 4096-sample frames decode bit-exactly.
* `AVAssetReader` is **not** a valid verification path: it pads FLAC to whole 4096-sample blocks
  even for libFLAC's own files (49,152 bytes for 22,254 samples; 8,192 for 2,225). Use
  `ExtAudioFile` (CoreAudio file API) — it decodes libFLAC and my files bit-exactly.

### 5.2 The one remaining defect

Any stream whose last frame is shorter than the nominal block size is rejected by CoreAudio
(`ExtAudioFileRead` → `-50`; `4097/4100` samples → status `1650549857`), while libFLAC accepts
them. Bisected to the container, not the frame: the last-frame headers of my file and libFLAC's
are identical in shape (`ff f8 7d 08 <frame#> 06 ed 56 ee <crc8> 18 …`, block size `0x06ed+1`).

The only difference left is STREAMINFO:

```
libFLAC:  min blocksize 4096, max blocksize 4096   (last frame is 1774 — allowed by the spec)
mine:     min blocksize 1774, max blocksize 4096
```

CoreAudio requires **min == max**. Fix = declare the nominal block size in both fields, and pick
a block size that leaves the final frame ≥ 16 samples instead of merging frames.

### 5.3 The edit to make

Replace `recomp/hal/rf_assets.c:847-853`

```c
    /* the frames: 4096 samples each; a last one under 16 samples joins the one before it */
    const uint64_t B = 4096;
    uint64_t nframes = (total + B - 1) / B;
    if (nframes >= 2 && total - (nframes - 1) * B < 16) nframes--;
    uint64_t last = total - (nframes - 1) * B;
    uint32_t minbs = (uint32_t)(nframes > 1 ? last : B), maxbs = (uint32_t)B;
    if (minbs > maxbs) { uint32_t t = minbs; minbs = maxbs; maxbs = t; }
```

with

```c
    /* the frames: B samples each, the last one the remainder; B shrinks until that remainder is
     * 0 or at least 16 samples, so no frame is degenerate. CoreAudio requires the declared
     * minimum and maximum block size to be equal, so both carry the nominal B (the spec allows
     * a smaller final block); libFLAC writes 4096/4096 the same way. */
    uint64_t B = 4096;
    if (total > 16)
        while (total % B != 0 && total % B < 16) B -= 16;
    uint64_t nframes = (total + B - 1) / B;
    uint64_t last = total - (nframes - 1) * B;
    uint32_t minbs = (uint32_t)(nframes > 1 ? B : last), maxbs = minbs;
```

(`B ≥ 16` always holds for `total > 16`; the loop is bounded by 256 iterations.)

### 5.4 The test edit

`recomp/app/asset_explorer.mm:1137-1162`: keep `hwh_flac_write`, but decode with
`ExtAudioFile` instead of `AVAssetReader`:

* `ExtAudioFileOpenURL` → `kExtAudioFileProperty_FileDataFormat` (source rate/channels),
* `ExtAudioFileSetProperty(kExtAudioFileProperty_ClientDataFormat, …)` with
  `{ rate, kAudioFormatLinearPCM, kAudioFormatFlagIsSignedInteger|kAudioFormatFlagIsPacked,
  2*ch, 1, 2*ch, ch, 16, 0 }` (field order matters — a wrong order gives `-50`),
* `ExtAudioFileRead` in a loop until it returns 0 or an error,
* compare `pcm.length != out_s.pcm_len` → keep the existing message, and keep the bit-exact
  `memcmp` against `out_s.pcm`.

Working reference implementation of that decoder: `/tmp/hwh_extaf.m` (built as `/tmp/hwh_extaf`,
`clang -fobjc-arc -w -framework Foundation -framework AudioToolbox`). It prints
`rate … ch … frames … read-status …` and writes raw PCM.

### 5.5 Verification for the fix

```bash
cd /Users/mitch/Developer/forge.mitch.science/hwh-decompiled
# probes: 4096 / 4097 / 5000 / 5870 / 22254 samples
clang -O1 -w -I. -o /tmp/hwh_flac_probe6 /tmp/hwh_flac_probe6.c recomp/hal/rf_assets.c -lz
for n in 4096 4097 5000 5870 22254; do /tmp/hwh_flac_probe6 $n >/dev/null
  /tmp/hwh_extaf /tmp/hwh_p6_$n.flac /tmp/hwh_p6_$n.pcm; done   # every one: read-status 0
flac -t /tmp/hwh_p6_22254.flac                                   # exit 0, no "Got error code"
./build-macos.sh --no-content --no-smoke
"dist/Hollywood High.app/Contents/MacOS/hwh16" --asset-self-test   # expect ALL PASS, exit 0
```

Expected PASS line:
`[asset-test] PASS FLAC export: CoreAudio decodes the file back to the same 2225 samples`

Current failing output (before the fix):
`[asset-test] FLAC came back as 8192 bytes for 4450 (reader status 2)` → `FAIL … (4)` → `exit=40`.

## 6. Remaining checklist (in order)

1. Apply §5.3 + §5.4, verify per §5.5 (`--asset-self-test` exit 0).
2. Full self-test sweep on the final binary: `--mods-self-test`, `--asset-self-test`,
   `--av-self-test`, `--video-self-test`, `--analyze-self-test`, `--tts-router --self-test`,
   plus `cargo test -p hwh-tts --lib` (expect 198 pass).
3. Window captures in background mode (`RECOMP_BACKGROUND=1`): launcher, TTS Voices, Mod Manager,
   About, AV, Analyze.
4. `CHANGELOG.md`: add the Dec 2 entry (newest first, repo style).
5. Full `./build-macos.sh` (with content) + its smoke check.
6. Commit via eval `commit` namespace, `git push origin recomp-enhanced`.
7. Final audit: re-read R-01…R-10 in `roadmap/ROADMAP.md`, check each bullet, report the tally,
   the OGG limitation, and the pre-existing bug in §8.

## 7. What `7544d6d0` touched (committed; build artifacts excepted)

New: `recomp/app/launcher.mm`

Modified: `build-macos.sh`, `recomp/app/app_shell.h`, `recomp/app/app_shell.mm`,
`recomp/app/asset_explorer.h`, `recomp/app/asset_explorer.mm`, `recomp/app/main_arm64.c`,
`recomp/hal/mods.c`, `recomp/hal/mods.h`, `recomp/hal/rf_assets.c`, `recomp/hal/rf_assets.h`,
`recomp/hal/svtts_mac.c`, `recomp/hal/svtts_mac.h`, `recomp/hal/user16_mac.c`,
`port/crates/hwh-tts/src/protocol.rs`, `port/crates/hwh-tts/src/sv/caption_clock.rs`,
`port/crates/hwh-tts/src/bin/sv-session.rs`, `port/crates/hwh-tts/src/bin/tts-router.rs`,
`port/crates/hwh-tts/src/bin/svtts-proto.rs`.

Also dirty but **not** part of the change: `hhi-reader/target/**` build artifacts (leave them;
the commit namespace only captures lines written this session).

## 8. Pre-existing bug — do NOT fix (policy), but report it

`recomp/app/main_arm64.c:573`, `hwh_exit_dump` destructor dereferences `cc->sel_base` without a
NULL check. Any early `return 1` from `main` (e.g. missing `work/recomp/mem_image.bin` →
"cannot open image") then crashes with SIGSEGV at exit (reproduced: exit 139; crash report
`hwh16-2026-12-02-181459.ips`). One-line fix if it is ever in scope:
`if (!cc || !cc->sel_base) return;`.

## 9. Test roots, hooks and harness switches

* `HWH_ROOT_DIR` selects the support root. `/tmp/hwh-test-root` holds `settings.json` with
  `plays: {"BIOCLASS.HHI": {pacing: <table>, capture_dir: /tmp/hwh-test-capture}}`;
  `/tmp/hwh-test-root2` holds mods `packa` (play pack) + `cfight` (conflicting mod).
* Harness hooks: `RECOMP_INPUT_SCRIPT="3:click,576,126;9:click,131,445"` (t=seconds:action,x,y),
  `HWH_LAUNCH_PLAY`, `HWH_MM_DRAG=1:0`, `HWH_SHOW_WINDOWS`, `RECOMP_BACKGROUND=1`,
  `HWH_CAPTION_LUT` (default durations table; per-request `lut=` overrides it).
* Per-play pacing: engine reads `HWH_PACING_LUT` (TSV `recomp/pacing/<play>.caption_schedule.tsv`);
  sidecars take the JSON table via the optional `lut=` protocol line.
* Play-close detection: the frame window is never retitled; the signal is the editor's child
  controls being re-shown (`USER_SHOWWINDOW`, cmd≠0, 1.5 s guard).
* Play packs: a mod shipping `*.hhi` (root or `plays/`) leads the enabled order while its play is
  open; compose copies plays into the compose dir so the engine resolves them by bare name.