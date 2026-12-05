# Changelog

Cumulative entries per working session; newest first. All dates 2026.
The live trees are `recomp/` (the lifted Win16 program, its Mac HAL, the
Linux and Windows shells, and the app's own windows; the gates run
`work/arm64build/hwh16`, which `work/build_arm64_sp.sh` builds — rebuild it
first) and `port/crates/hwh-tts` (the clean-room SoftVoice engine and the
TTS router). Gates: the five plays' same-clock gate (`work/gate_plays.sh`,
`tools/time_warp_score.py`), the editor chrome against the owner's 2x goldens
(`work/modal/score.sh`, `tools/modal_diff.py`), the app's own checks
(`--mods-self-test`, `--asset-self-test`, `--av-self-test`,
`--video-self-test`, `tts-router --self-test`, `tools/test_v100_hhi.py`,
`tools/font_verify.py`), and `cargo test -p hwh-tts`. The numbers to expect
are in the entry of Dec 5, later.

## Dec 5, later — the play's own view, and the offline render up to x8

### The play-end watch (`USER_SHOWWINDOW`, `USER_SETWINDOWTEXT`, `USER_DESTROYWINDOW`)
- The watch that ends a play — R-09's per-play settings and, without the
  drive, the offline render — took any child of the frame hiding for the
  theater's opening. A save prompt is a child of the frame too, so its
  close armed it and the next control the reload showed read as the end:
  with a scripted File > Open over a loaded play the render closed at the
  reload, before any show.
- The signal is now the play's own view: the frame's non-dialog controls
  showing at the `*.HHI` title and those appearing in the 3 s after it
  (`[view] hwnd N came with the play, 41 ms after its title`, on both
  routes — File > Open and the launcher's request). The theater's opening
  is the whole view going away — a count, `hwh_theater_opens()`, which the
  drive's "the theater is open" reads instead of any hide — and the play is
  over when any of the view comes back (the 1.5 s guard stays). A control
  destroyed leaves the view: the prompt's STATIC backdrop is one. Traced:
  the Theater hides hwnd 8 and 7 back to back; EXIT shows them.
- Removed the play-open stamp `hwh_request_play` had been given: that
  route does take the `.HHI` frame title itself, so the stamp only ended
  and began the settings twice.
- Verified. (1) A caller's script, no drive —
  `1:cmd,0x3266;3:push,Don;7:click,576,126;14:click,131,445;40:click,610,311`:
  the reload keeps the render and the settings (`guest 50548 ms in 50.3 s
  wall` after it), and the EXIT press at (610,311) is what ends both.
  (2) `RECOMP_DRIVE=1` with a File > Open forced at 1 s: the prompt is
  answered at its button, the play reloads, "the Theater button again
  (2)", the theater is open on the real opening, one play click, x2.

### The offline render's speed — profiled, then cut
- At x8 the engine's thread was the host's (`sample`, 8 s during bioclass):
  33.7% in `[CAMetalLayer nextDrawable]`, 15.4% in `waitUntilCompleted`
  after the display's upscale, 17.1% in the native event fetch (a blocking
  0.8 ms a pump call), 23.5% in the controls composite, 6% in a bitmap dump
  rewritten under `/tmp` at every play-surface blit, 2% in `getenv` a pump.
  The show starved: 713 s.
- The cuts, each exact in what reaches the movie:
  - `hwh_metal_present_offscreen`: the offline render presents to no one;
    its frame is palette-expanded for the recorder's pass, queued behind on
    the serial queue — no drawable, no upscale, no wait. 713 s → 175 s at x8
    from this alone.
  - The event fetch waits one pump call in sixteen (a run loop that never
    waits fires no timer, and the launcher's `performSelector:afterDelay:`
    needs one).
  - `chrome_smooth` reads the dither's grays and channel sums from a
    256-entry table rebuilt when the palette changes: the composite went
    from 33% to 3% of the thread.
  - A present whose frame, bank and palettes equal the picture the recorder
    last took is not expanded, read back or encoded — the VFR track already
    holds it; the audio still advances to the moment. The append reports
    whether it took the frame, and a declined picture is offered again.
  - `hwh_metal_render_scaled` keeps its render target between calls.
  - The per-blit bitmap dump is `RECOMP_BMP_DUMP=1` only; the pump's env
    reads are read once; the jump runtime reads its thread id once per
    thread (`pthread_self` was 6%); the drive polls every 8 ms of wall
    instead of every engine iteration (its button checksum was 17.5%).
- The encoder: `expectsMediaDataInRealTime = YES` on both `AVAssetWriterInput`s.
  Without it the session took at most ~25–30 frames per wall-second however
  little it was loaded, and at x8 declined about half of what it was
  offered (452 taken of 953 offers, re-offers included). With it: 598
  offered, 598 in the movie. Raising `AVVideoExpectedSourceFrameRate` to
  120 did nothing (485 of 855).
- The progress line now counts:
  `[render] guest … ; 4043 presents, 601 new pictures, 601 in the movie`.

### The ladder, against the render's own 1x run (bioclass, 24 lines, 154 s)

| speed | wall time | new pictures / in the movie | narration onsets vs 1x (mean, last) |
|---|---|---|---|
| 1x | 162 s | 579 / 579 | — |
| 2x (default) | 84 s | 583 / 583 | +0.78 s, +1.46 s |
| 4x | 45 s | 597 / 597 | +2.25 s, +4.26 s |
| 8x | 26 s | 601 / 601 | +5.59 s, +10.88 s |

One play press each. x8 varies run to run (+8.0 … +12.1 s over seven
runs). In every movie the sound sits on its own picture changes (median
0.03–0.05 s): A/V is locked. The 2x movie: 586 frames, 164.0 s, −16.5 dB
mean.
- What the stretch is: per narration line and proportional to the scale —
  about 60 ms of wall time a line that the clock cannot accelerate, the
  engine's own work between one line and the next.
- What it is not, both tried and taken back out: host blocking (a clock
  debt that lifted 5–7 s of sidecar waits and recorder passes off the
  guest clock at x8 moved nothing) and presents (a gate that caught up its
  missed slots restored the 1x count, 4881, and moved nothing).
- The old reference was itself stretched. The previous entry's "x2 = 1x
  within 0.1 s" compared against a 2x run carrying 3 s of the host's
  stalls; against the 1x run above, the earlier build's 2x ended +3.09 s,
  and this one's ends +1.46 s.
- **2 stays the default** (0.9% long). 4 halves the wall time again for
  2.5–2.8%; 8 is the caller's call.
- Corrected: "above x2 the speech sidecar's wall-bound synthesis starts to
  lag the guest clock" (the previous entry) was a guess. No line was ever
  lost or late for the sidecar's sake — 24 narrations and 0 failures in
  every log — and the sidecar's wait is not what stretches a scaled show.

### The two gates, run for the first time since Dec 1
- `work/build_arm64_sp.sh`, which builds the binary both gates run, had
  stopped linking: it compiled `app_shell.mm` alone, and the app had gained
  its launcher, explorer, analyzer and video exporter. `work/arm64build/hwh16`
  was still Dec 1's, so neither gate had covered any of the roadmap's work.
  It now compiles every `recomp/app/*.mm` and links what `build-macos.sh`
  links.
- The editor's popups against the owner's 2× goldens (`work/modal/score.sh`;
  capture / sharp over the popup's own rect; the Dec 1 table in
  parentheses): sound **4.257 / 5.421** (4.26 / 5.42), titles **5.119 /
  6.179** (5.12 / 6.18), dictionary **7.260 / 8.928** (7.26 / 8.93), Idea
  Machine **9.278 / 11.041** (11.07 / 12.95), Character Profile **8.377 /
  9.962** (8.34 / 9.86), the Script page **7.428 / 8.400** (7.94 / 8.81).
  Six of six at or better than the acceptance table, and the gate is
  deterministic (a second run: the same to the third decimal). The Dec 1
  binary (`work/arm64build.prev`) on the same captures gives the Idea
  Machine's and the Character Profile's scores identically (9.278 / 11.041,
  8.377 / 9.962) and the Script page at 7.937 / 8.805 — so those two
  distances from the table are Dec 1's own (the table was written before
  that day's last build), and the Script page got better since. Sound,
  titles and dictionary were not run on it; on today's they equal the table
  to the third decimal. Today's chrome pass is exact.
- The five plays against their masters (`work/gate_plays.sh`, the owner's
  acceptance test — same-clock median, the lead at the master's last frame,
  master frames under 8; Dec 1 in parentheses):

  | play | median | lead | frames |
  |---|---|---|---|
  | 005 | 1.49 (1.83) | 0.0 s (0.0) | 353 / 353 |
  | JJFOOD | 5.47 (5.71) | 0.0 s (0.0) | 435 / 435 |
  | PHILNED | 4.88 (5.12) | 0.0 s (0.0) | 503 / 506 |
  | DEMO | 4.58 (4.98) | +0.4 s (0.0) | 187 / 187 |
  | BIOCLASS | 5.54 (5.88) | +1.1 s (+1.2) | 387 / 392 |

  Every median is under Dec 1's. Of the eight master frames not under 8:
  four (PHILNED 5570, 5585; BIOCLASS 5431, 5445) fall in a still of the
  port's, where its capture holds no frame within the scorer's ±3 ticks —
  the same-clock frame exists and scores 6.62 (BIOCLASS 5431); one is the
  frame after the click (PHILNED 20, 35.25); three (BIOCLASS 4170–4200,
  8.37–8.48) are a gesture the master draws at 139 s that the port draws a
  beat apart. DEMO's lead is within its own band-to-band spread (−0.4 …
  +0.4 s).
- The gates' drivers are not in git: `work/gate_plays.sh`,
  `work/rescore_drive.sh`, `work/modal/drive.sh` and `work/modal/score.sh`
  are untracked (`.gitignore`'s `work/`); only the two scorers under
  `tools/` and `work/build_arm64_sp.sh` are.

## Dec 5 — the offline render drives itself end to end, and runs the show at 2x

### The unattended drive (`RECOMP_DRIVE=1`, `user16_mac.c`)
- `RECOMP_OPEN_FILE=<play> RECOMP_VIDEO_RENDER=<out.mp4>` renders a whole
  play unattended, start to finish, and closes on the show's own ending:
  bioclass in **85 s of wall time for a 164.8 s movie** (run three times:
  85, 86, 85 s; one play press each time; −16.5 dB mean, A/V within 0.1 s).
- Each step waits for the engine's own signal instead of a time:
  - File > Open is posted — WM_INITMENU first (the enabler pass), then the
    command, both queued — only once MAIN16's opening activity holds a
    document: `ds60:[4F50] != 0`, the Open handler's own first check
    (`seg026_12A0`: `cmp dword ds:[4F50], 0 → return`). Posted earlier, the
    handler runs 87 lifted entries and answers nothing.
  - "Loaded" is the Open's own dispatch returning (stamped in
    `USER_DISPATCHMESSAGE`).
  - The play is staged into the engine's game folder and opened by bare
    name — the stock's route. The frame then takes the title
    `Hollywood High - NAME.HHI`, which stamps the play's own settings and
    the play-end watch; a host path in `RECOMP_OPEN_FILE` gave the frame
    `… - C:\HWH\<host path>.hhi`, which stamps nothing.
  - "The theater is open" is the editor's own controls going away (a count
    in `USER_SHOWWINDOW`), not the click's dispatch returning: a press that
    falls on a frame a modal prompt disabled is discarded outright, so the
    Theater press also carries a wall timeout and is pressed again.
  - The play triangle is pressed once. The verdict reads the projector
    button's presented COLOR — a checksum of the rectangle with the palette
    and the bank applied — before the press and a frame after it: the same
    press pauses the show; the button's index bytes are identical in both
    its states (only the realized color differs); and the engine does
    heavy work as the show starts, so the verdict waits for a frame
    presented after the press and 600 ms. A show that runs out stays in the
    theater on its last scene with the icon back to the triangle — that is
    the ending the drive reads.
- The modal "Save changes to this document before closing?" is answered at
  the button itself: `hwh_input_find_button("Don", …)` finds the topmost
  visible BUTTON whose title begins so, and the press lands on that window
  at its own center (hwnd 14, local 42,11 = 204,176 in the frame) — the
  Dec 4 press was aimed at (195,146), the dialog's body. Exercised with a
  forced second Open: prompt answered, theater open, one play click, the
  show at x2. The input harness gets the same tool: `t:push,<title>` waits
  up to a minute for its button and presses it.
- With the drive at work the older "controls came back = play over" watch
  yields: a prompt's answer reloads the play, and the controls come back
  before any show.

### The dense clock
- `RECOMP_SKIP_LOGO` had been silently ineffective. The stand-in 54-byte
  movie is written into the game folder, but the path mapper resolved
  `C:\HHW\Hob_Logo.wmo` from `extracted/` first, so the real 804 KB intro
  played at every launch — and at a scaled clock its CPU-bound decode
  runs eight times longer in guest time. The stand-in now outranks the
  data root; the lobby is up in 2.5 s.
- Scaled from boot, the opening activity never completes: the movie player
  (`seg084_0990`) divides by the intro's remaining time, which the fast
  clock has already emptied — a guest divide by zero (`[DIV0] idiv32`,
  registers left unchanged; the HAL now dumps the ring for the first one,
  as the stock host does). So the scale is no longer applied at boot:
  `hal_clock_scale()` changes the guest clock against the wall mid-run,
  without a jump. The render boots, loads and opens the theater at the
  stock's own pace, then runs the show at `RECOMP_VIDEO_RENDER_SCALE` once
  the performance has begun.
- Measured on bioclass — the movie's length is the keep-up tell, 1x being
  162.7 s: x2 164.6 s, with the same 93 sound onsets (mean +0.08 s), the
  same presents and the same longest held frame as 1x, in 86 s of wall
  time; x4 170.7 s in 48 s; x8 713 s — starved, and slower in wall time
  than x4 (94 s). **2 is the default**; 4 is the caller's call.
- Removed: Dec 4's PeekMessage yield (an empty answer after 48 filtered
  pulls) — the main loop's unfiltered peek comes first in every iteration.
  The queue's overflow discipline and the guest-clock anchors stay.
- `RECOMP_MENU_OPEN` is off for "0"; on, it fires 15 guest-s after the
  frame's title through the same posting helper. `RECOMP_TRACE_CMD=1`
  traces the Open command: which loop's peek handed it over (the far
  return on the stack) and every lifted entry its dispatch ran.
- Still open at the time, both closed in the entry above: in a
  caller-scripted session (no drive) the older watch ended the render when
  a forced reload brought the editor's controls back; and the speeds
  above x2.

## Dec 4 — the offline render (R-07's headless mode), and the roads into it

### The offline render (`RECOMP_VIDEO_RENDER=<out.mp4|out.webm>[,fps]`)
- A batch render of a play, straight off the engine's own seams: the audio
  devices stay off (their write paths push the recorder's taps at write
  time, on the guest clock — the room is silent while the movie records),
  the recorder stamps every present at its own guest millisecond (a VFR
  track — the engine does not pump every tick, and the player holds each
  frame to the next stamp), and the audio track fills to the same guest
  moment (48 samples per guest-ms at 48 kHz), so picture and sound stay
  locked no matter how sparse the pump was.
- Ends by itself: the play's own close (the editor's controls come back),
  `RECOMP_VIDEO_RENDER_END=<guest-ms>`, 30 s of a still picture after a
  play opened (120 s before one does), SIGINT (which leaves through the
  normal exit path and still closes the file), or any other exit — an
  atexit hook closes the writer, so a killed render still yields its file.
- The tail flush is bounded by the video track's own sample budget (the
  old unbounded tail could run the audio past the picture), and an append
  against a busy encoder is skipped, not raised (VideoToolbox raises
  NSInternalInconsistencyException for `readyForMoreMediaData == NO`).
- The drive as first shipped (clicks scripted at boot-absolute times)
  stalled before any show. The Dec 5 entry replaces it, and corrects two
  of this entry's readings: there was no "seg089 audio scheduler park" —
  the Open handler was answering a command that arrived before MAIN16's
  opening activity held a document — and the modal press was not ignored,
  it was aimed at the dialog's body instead of at the Don't Save button.
- Fixed on the way, all pre-existing: the offline taps read the wave
  stream's format before `au_open`'s audio-off early return (they read a
  zero rate before, and the resampler emitted nothing — every audio-off
  recording was silent); the message ring had no capacity discipline (at
  a scaled clock the timer flood silently overwrote queued commands —
  oldest-non-paint now drops); the `RECOMP_MENU_OPEN`/`RECOMP_PLAY_REQUEST`
  gates compared a wall-clock anchor against the guest clock (a guest-time
  anchor now); the video export's Stop & Save flush now bounds itself.

## Dec 2, earlier — Milestones 1–3 (R-01…R-08): the v1.0 feature set's first eight tickets

`roadmap/ROADMAP.md`'s first three milestones, in three commits the same
evening (`ec2a60f8`, `a813b118`, `e2ba8684`). The day's second half — the
Launcher, the TTS router, the Mod Manager and the FLAC writer — is the entry
below. This entry had been missing; it was written on 2026-12-05 from the
commits and re-measured on that day's binary.

### R-01 — the Script page's Times, lossless
- Classic Mac OS drew the Script editor with Apple's TrueType Times
  rasterized to 1 bit, unantialiased (QuickDraw's mono mode). Those strikes
  are baked into `GVB1` bitmap files by `tools/times_gvb1.c` (FreeType, from
  `Times.ttc`): 11, 12 and 14 px in plain, bold, italic and bold italic —
  `fonts/times{11,12,14}{,-bold,-italic,-bolditalic}.bin`, twelve in all —
  and loaded first for every serif request at those sizes, in `font_mac.c`,
  `font_linux.c` and `font_win.c` alike (a signed bx/by fix in the glyph
  reader; smoothing off). Other sizes take the system's Times, else the
  tracked family.
- Verified: `tools/font_verify.py` → "All 12 Times GVB1 strikes validated",
  MAE 0.000000 against the strikes (the ticket's gate: < 0.01). The Script
  page's popup gate: 7.937 / 8.805 → **7.428 / 8.400** (capture / sharp; the
  Dec 1 binary against today's, both measured 2026-12-05).

### R-02 — the About screen
- `hwh_app_show_about` (`app_shell.mm`): *About Hollywood High
  Recompilation*, from Help and the macOS Application menu — the artwork, the
  version with its architecture and sidecar versions, the project's summary,
  a clickable link to the repository, the preservation and abandonware note,
  and quick links to the Help viewer, the license, the data folder and the
  logs.

### R-03 — Auto-Unlock
- *Auto-Fill & Unlock* on the Unlock modal (`controls_mac.c`,
  `input_mac.c`, `app_shell.mm`): it reads the challenge the dialog shows,
  derives the key with `hwh_keygen_derive()` — the registration algorithm
  reversed in `keygen/` — fills the response and presses OK, and the lifted
  engine walks the original verification, writes ID951 to `theatrix.ini` and
  shows the celebration.

### R-04 — the original Hollywood's saves (v100)
- `HHI_FORMAT.md` audits version 100 (Hollywood, 1995) against 110
  (Hollywood High): header, chunks, opcodes and the active `Map:` allocator.
  `hhi-reader` reads both.
- A mount seam in `kernel16_mac.c` (`RECOMP_HW95_DIR`, `hollywood95`), so
  the original's `.RF` packs can be mounted when they are present.
- `tools/test_v100_hhi.py`: the format audit over the corpus — four v100
  plays (`jjfood`, `Brndead`, `hippie`, `philned`) and three v110 (`demo`,
  `bioclass`, `005`), not one unknown opcode — and the live open → edit →
  save round trips on `jjfood` and `philned` (rc 0, 128 and 143 ops, 11
  characters kept). 9 of 9 PASS on 2026-12-05.

### R-05 — Analyze This Play
- `play_analyzer.mm`: *Analyze This Play…* (Tools, ⌘I) in five tabs —
  Overview & Metadata; a sortable thirteen-column Cast & Speaking Breakdown;
  the Scene, Shot & Pacing Timeline; Assets & Diagnostics (the `snd `
  resources deduplicated with their counts, the `<<17>>` pronunciation
  overrides, the `Map:` slots, warnings); and a color-coded Screenplay view —
  exported to JSON, Markdown or TXT.
- Headless as well: `hwh16 --analyze <play.hhi> <out> <json|md|txt>`.

### R-06 — the Asset Explorer
- `rf_assets.c`, a C library for what the game ships: the Mac resource forks,
  `Im08`, `snd `, PackBits, Mac Roman, `.wmo`.
- `asset_explorer.mm`: *Asset Explorer…* (Tools, ⇧⌘A), a window of its own
  over 16,034 assets (10,972 `Im08`, 915 `snd `, 2,958 text, one `.wmo`):
  - Video: the `.wmo` scrubbed and played, exported and replaced.
  - Graphics: every `Im08` in the realized palette, with its anchor and
    mask; PNG and GIF batch export; PNG → `Im08`.
  - Music & SFX: waveforms, audition, WAV export, audio → `snd ` at
    22,254 Hz.
  - Text: the resources, with an inline editor.
  - Edits land in an overlay, never in the bundled `.RF`s — with Revert to
    Original and Package as `.hwhmod`.
- `--asset-self-test` on 2026-12-05: the census above; the intro movie
  decoded whole (156 frames, 115 WAVE chunks, 329,804 samples at 22,254 Hz);
  the FLAC round trip ("CoreAudio decodes the file back to the same 2225
  samples") — ALL PASS. The FLAC writer itself is in the entry below.

### R-08 — the A/V pipeline
- `metal_present.mm`: nine scalers — nearest (with an integer-scale lock),
  bilinear, bicubic (Catmull-Rom), Lanczos-3, sharp bilinear, Scale2x/EPX,
  HQx, xBRZ, and Apple Silicon's MetalFX Spatial Scaler, weak-linked; four
  composable display shaders — none, CRT aperture grille, CRT shadow mask,
  LCD subpixel — with scanlines, bloom, overscan and aspect; and
  interpolation from 30 to 60/90/120/144 fps by a GPU temporal blend and
  optical flow. The main window is resizable and full-screen capable.
- `audio_dsp.c`: a 16-tap Blackman-windowed sinc polyphase resampler
  (22,254 → 48 or 96 kHz), DC-offset removal, de-clicking at buffer
  boundaries, a warmth EQ, the Theater's stereo room ambience, and speech
  super-resolution/denoising — wired into `mmsystem_mac.c` (the engine's
  sounds) and `svtts_mac.c` (speech), with a two-stream 48 kHz stereo
  recording tap.
- `--av-self-test` on 2026-12-05: `[audio-dsp] PASS` (22,254 → 48,000 Hz)
  and `[metal-test] PASS: all 9 scalers, 4 display shaders, optical-flow
  interp, MetalFX=YES`.

### R-07 — Export Video
- `video_export.mm`: *Export Video (MP4 / WebM)…* — MP4 (H.264 + AAC)
  through VideoToolbox, and WebM (VP9 + Opus) by transcoding a staged MP4
  through an `ffmpeg` found on the machine (without one, the staged MP4 is
  kept); a Live Theater record toggle; and the *A/V Enhancements (Upscaling
  & DSP)…* window for the settings.
- `--video-self-test` on 2026-12-05: PASS in both containers, 1280×920 at
  60 fps with 48 kHz audio.
- The headless render — a whole play to a movie, unattended — is the Dec 4
  and Dec 5 entries.

### Alongside
- Linux and Windows: R-01 is wired into `font_linux.c` and `font_win.c`, but
  the new windows exist in the Mac shell alone. Both builds compile the
  shared entry (`recomp/app/main_arm64.c`), which now calls for them.
- `build-macos.sh` gained a lifted-object cache (the fast incremental
  build).

## Dec 2 — the Launcher, the TTS router's own window, the Mod Manager, and a FLAC writer CoreAudio accepts

### The Launcher (`7544d6d0`)
- A dashboard window of the app's own, opened from the menu or at boot
  (`HWH_SHOW_WINDOWS=launcher`): the play library (recent, sample and
  game-folder plays, and the plays a play pack ships), the quick actions
  (Unlock Hollywood, Asset Explorer, Analyze, Mod Manager, TTS Voices,
  A/V, Export Video, About), six graphics presets, the audio preset, the
  mod profiles, the window scale and fullscreen, and each play's own
  pacing table and capture folder in `settings.json` — the environment
  variables are no longer the only way in.
### The router behind the protocol's v2 (`091452cd`, `7544d6d0`)
- `tts-router` speaks the `sv-session` protocol and routes a line, by its
  one-based cast slot, to the authentic SoftVoice engine, a local neural
  server (Pocket-TTS, Kokoro, Piper, Chatterbox), or a cloud API
  (ElevenLabs, OpenAI, OpenRouter, Gemini); a line's `mood=` reaches the
  provider as a style prompt, and the nine `sv_*` parameters still ride
  along. Synthesis is cached by
  `sha256(provider, voice, text, mood, rate, pitch)`, so a replay never
  re-bills; the keys sit in the Keychain; an offline or rate-limited
  provider falls back to the engine's own voice for that slot.
- A request may carry a `lut=` line, so a play's durations table reaches
  the sidecars per request instead of through the environment; the
  caption clock accepts a caption the recording cut off (`end: null` with
  a duration, and both null → skipped).
### The Mod Manager (`7544d6d0`)
- Enable/disable, drag to reorder (the order is the VFS's), conflicts
  highlighted in red, dependency checks, and a hot-reload watcher that
  recomposes when a mod's files change; a play plus its mods export as one
  shareable `.hwhmod`.
- Mods gained audio: an `snd ` override is imported (WAV, or the host
  decoder's output) and mounted; a mod shipping `*.hhi` leads the order
  while its play is open (the play pack, the "Active Play Embedded Mods"
  layer); the status report is structured (MISSING / DEPENDENCY /
  CONFLICT / LOSES); a stale compose dir is wiped; a bundle installs the
  mods it names.
### The FLAC writer (`rf_assets.c`, `7544d6d0`)
- The Asset Explorer's lossless export writes FLAC itself (std-only): fixed
  predictors, Rice residuals, CRC-8/CRC-16, a zero MD5. Two container
  details cost the day: the unary quotient is zeros-then-one, and the
  declared minimum and maximum block size must both be the nominal 4096 —
  CoreAudio refuses a stream that declares the last frame's own size, where
  libFLAC writes 4096/4096 even for a 100-sample file. With that, every
  length from 1 to 96,000 samples decodes bit-exactly through both libFLAC
  and CoreAudio's ExtAudioFile (AVAssetReader pads FLAC to whole 4096-sample
  blocks and cannot be used to compare).
### Gates
- `--mods-self-test` 44/44 (42 check lines on 2026-12-05's binary; ALL
  PASS), `--asset-self-test` ALL PASS (16,034 assets; the FLAC round trip
  included), `--av-self-test` (DSP + Metal) PASS, `--video-self-test` PASS
  (MP4 + WebM, 1280x920 @ 60 fps + 48 kHz), `tts-router --self-test` 15/15
  (14 check lines on 2026-12-05's binary; ALL PASS), `svtts-proto
  --self-check` OK, `cargo test -p hwh-tts --lib` 198 passed.
- The Launcher window captured from the final binary (background mode, no
  focus steal).
- Still open: OGG export (no encoder in the system frameworks and the
  zero-dependency policy forbids vendoring one; the header says WAV +
  FLAC), and the pre-existing `hwh_exit_dump` NULL dereference at exit
  (`main_arm64.c:573`) that turns any early `return 1` into SIGSEGV.

## Dec 1 — the Mac build's own chrome, measured; the same-clock gate; Unlock Hollywood native

### The editor's chrome in the Mac build's own look (`1541a5dd`, `35910b57`)
- The Mac build drew the editor with the Mac's own art; the port drew the
  engine's rectangles with the Win16 look. The controls are the Mac's
  now: push buttons with the cut corners and the default ring, fields
  with the disclosure triangle and the shadow, popup menus (every item,
  the check mark, the purple bar and its white text, the cast list's
  divider), list boxes two columns wider with the Mac's scroll bar (the
  lavender end cap), the edit's yellow selection reaching the field's
  end, and the Script page's own Mac bar. A second palette — the
  controls' — is chosen per pixel; the window frame is golden 03's.
- Geneva 12 bold is a hand-tuned screen bitmap Apple's `Geneva.ttf`
  lacks: `tools/geneva_bold_extract.py` cuts 41 glyphs from the owner's
  goldens (the rest the plain strike smeared); `fonts/geneva12-bold.bin`
  and `fonts/geneva10.bin` (Apple's `bdat` strike) load as GVB1 bitmaps
  in `font_mac.c`.
- The Mac dialog layout: the top dialogs at +5,+5, the Character Profile
  one column left, a list box two columns wider, the default ring's
  room; a dialog takes the keyboard into its first edit (the Win16
  SetFocus to the default button turned back); the stripes are the
  goldens' own baked rectangles (`tools/dialog_bands.py` →
  `dialog_bands.h`, 17 rects).
- Each dialog sits in the Mac window's own frame: the top band of four
  rows (90, 52, 52, 20) above the black line, the left band of five
  columns, the white margin, the (156, 82) line and the black one at the
  bottom; the Idea Machine, opened so low it would end under the
  Character bar, takes the Mac window's own place (golden 07). The white
  panel under a dialog is clipped to its frame (`user16_mac.c`), so the
  engine's white at the rectangle it laid before the Mac moved it never
  shows beside it.
- Measured (`tools/modal_diff.py`, capture / sharp over the popup's own
  rect): sound **4.26 / 5.42**, titles **5.12 / 6.18**, dictionary
  **7.26 / 8.93**, Idea Machine **11.07 / 12.95** (its story text carries
  the drive's own cast), Character Profile **8.34 / 9.86**, the Script
  page's lower half **7.94 / 8.81** — from 8.01 / 11.27 / 13.84 / 15.86 /
  8.69 / 7.94.
- The remainder is the text: the Sound dialog's 4.26 is 3.72 on its text
  pixels (31.6% of them, 11.35 on their own) and 0.54 on the flat chrome.
  No integer advance-and-bearing per letter reproduces the goldens'
  words — over the thirty-eight whose letters stand apart (241 letter
  places) the face is a column off on 146, a least squares on 113, in
  1/16 px the same 113 — and the goldens' ink edges after the halving's
  deconvolution carry that column of ambiguity themselves. Three fitted
  faces were rendered and measured, none better on the whole; the face
  is as it was. **Owner's acceptance (2026-12-01):** the dialogs' gate
  is the table above, not 0.2.

### The same-clock gate — the port keeps the masters' clock (`9760723a` and the measure commits)
- The owner's acceptance test for "1:1" is the same clock. Tick 0 is the
  Play click on both sides (`RECOMP_CAPTURE_AT_SCRIPT_CLICK=N`,
  `RECOMP_PACING_ANCHOR=N`); the masters' caption bands are read frame
  by frame with Vision (`tools/caption_ocr.py`) and paired with the
  run's captions by text (`tools/caption_schedule_ocr.py`) —
  `recomp/pacing/<play>.captions.tsv` and `.caption_schedule.tsv` for
  005, JJFOOD, PHILNED, DEMO and BIOCLASS, every line paired.
- Same-clock medians, the engine's pacing → the masters' clock: 005
  6.45 → **1.83**, JJFOOD 10.89 → **5.71**, PHILNED 8.45 → **5.12**,
  DEMO 33.84 → **4.98**, BIOCLASS 7.16 → **5.88**; the lead at the
  master's last frame +28..+94 s → **0.0 s** (BIOCLASS +1.2 s).
  goldendiff means 19.67 / 10.41 / 8.94 / 26.14 / 7.71 → 3.21 / 5.99 /
  5.36 / 6.41 / 5.92.
- All 1,873 master frames have a twin (005 353, JJFOOD 435, PHILNED 506,
  DEMO 187, BIOCLASS 392; 005 whole from its title stamp — the gate's
  capture had begun 22 s late, on the cut into the cafe). The raw gate
  calibrated: the masters are JPEG q85 4:2:0, and that compression alone
  costs 4.3–5.3 raw MAE (1.2 on 005); the port's excess over the
  encoder's cost is 0.27–0.53 median, p90 ≤ 1.07
  (`tools/encoder_excess.py`, `--same-clock`).
- The one-shot pump kick (`RECOMP_KICK_PUMP`) ended 3 of 10 click-route
  runs in the RTL's Stack Overflow box — the forced pump re-entering
  the message loop (`seg072_0000 → seg061_41E5 → seg061_4F2E`); the
  drivers leave it unset. `work/gate_plays.sh` and `tools/rescore_drive.sh`
  are the gate's drivers.

### The shell in Windows 3.1's own shape (`acbe5f18`, `8d2d6887`, `1327ad07`, `21635619`)
- `SetCursor`/`LoadCursor` are real: the engine's hourglass (690 calls
  in a play), the hand over a dragged figure and the arrow reach the
  Mac's pointer; `WM_SETCURSOR` is queued before every pointer message;
  Windows 3.1's hourglass bitmap (SVGA256.DRV's cursor table, embedded)
  and the program's two cursors as 2x monochrome images.
- Control notifications carry USER.EXE's shape (the id in `wParam`,
  `MAKELONG(hwnd, code)` in `lParam`) — the list's, picker's and edit's
  notifications reach their handlers; measured: the Sound dialog's
  preview plays (`waveOutOpen/Write`).
- The close box ends the program (`WM_CLOSE` answered with File > Exit;
  Alt+F4 and post,10,0 at the click). `LoadAccelerators` reads
  HH16.EXE's table (dormant in the stock too). The native menu's
  drop-downs get `WM_INITMENU` / `WM_INITMENUPOPUP`, so the engine's
  per-popup enablers run before the items show.
- File > Print and Print Setup shown from a driven run
  (`RECOMP_PANEL_TEST`, `RECOMP_PANEL_KIND=print|setup`): the Print panel
  and the Page Setup sheet on the port's own window; the print view is
  y-down (every page had printed upside down); `RECOMP_PRINT_PRINTER`
  sends a scripted job to a named queue — three pages, in order, upright.
- Edit > Undo is grey in the stock too: the capture's black/band
  checkerboard is Windows 3.1's disabled-on-highlight rendering; the
  port was right.

### Unlock Hollywood runs natively — `hwh16 --unlock` (`ed7ba94e`)
- `LoadLibrary` answered with the module's dgroup selector (0x0003 for
  UNMAIN16 — a handle under 32 is `HINSTANCE_ERROR`); `hmod_of()` lifts
  it. `WritePrivateProfileString` is real (NULL key removes the section,
  NULL string the key; the file the reads map to).
- `hwh16 --unlock` (`RECOMP_MAIN_ACTIVITY`) boots the unlock activity as
  the main one: Welcome → What is Unlock? → secret code / key; the
  oracle's key, OK, and the engine writes ID951 to `theatrix.ini` and
  shows Congratulations. Registered: the single already-unlocked page.

### Housekeeping
- `.ultrawork/` and the old session logs out of the repo (222 files,
  162k lines).

### The macOS app bundle — `build-macos.sh` → `dist/Hollywood High.app`
- One double-clickable bundle: the program (`hwh16`, the gates' flags), the sidecar's four bins, `fonts/`, the help, the icon (the program's own 32×32 from the dumper's output), and all the content — `extracted/` (275 MB), `iso_extract/` (154 MB), the staged game directory with the registration and the test plays (153 MB) — as APFS clones; 650 MB on no disk space. Ad-hoc signed and verified.
- The engine reads every path from its working directory (the repo's layout), so the launcher — `Contents/MacOS/Hollywood High`, a shell script — makes the working directory `~/Library/Application Support/Hollywood High/`: the game directory and `extracted/` (the engine's data root — it writes prefs.ini, theatrix.ini, saved plays and its scratch file into them) are copied there once and never overwritten; `iso_extract/` (the stock's read-only CD), `fonts/` and the image are linked from the bundle; the sidecar is the bundle's `sv-session`. A `.hhi` on the command line, or double-clicked, opens through File > Open's scripted answer; `--unlock` passes through. The log goes to `~/Library/Logs/Hollywood High/` (the last ten kept).
- The build scrubs the shell's cargo environment (`CARGO_TARGET_DIR`, `RUSTC`, `RUSTUP_HOME`…) before building the sidecar — the first bundle took whatever sat in `port/target` — and ends with a launch check on the real boot (the intro movie's path, ten seconds in the background): the window, the image, the fonts, the sidecar's own first line (the engine's start line is gated on `RECOMP_LOG_TTS`), the movie opened, no parked dispatch.
- Measured: the Sound Effects drive through the bundle reproduces the dev binary's frame pixel for pixel (0 of 294,400 pixels); a LaunchServices launch (`open`) opens the window, initializes Metal, loads the image and starts the bundle's sidecar. A run had written the engine's scratch file into the bundle through the `extracted/` link and broken the seal — hence `extracted/` as a copy.
- **The white window.** The first bundle opened to a white window that never proceeded: the launcher set none of the boot's recipe, and without `RECOMP_SEND_CREATE=1` (WM_CREATE delivered to the engine's own windows) the opening activity parks before the intro movie is even opened — the owner's launch read `open1A48 ret ax=0000 → dispatch far MISS 0000:001F`, then the pump idle forever. The launcher now exports what `run.sh` always has (`RECOMP_TICK_FIX`, `RECOMP_BAND_COMPOSITE`, `RECOMP_SEND_CREATE`, set if unset), and the Theatrix intro plays as on a manual launch: the real 804 KB `Hob_Logo.wmo` (`extracted/`), 156 BMAP and 115 WAVE bands decoded by the lifted engine, the logo animation on its yellow card for fifteen seconds, then the lobby. Measured through the bundle with a clean environment under LaunchServices: the movie opened, the lobby's pickers created, no parked dispatch.

## Nov 30 — the editor's defects found by measurement; the dialogs drive true; both save formats

### The editor's own defects
- The editor drag: the cause was the port's — a bring-up shortcut
  (`dc_is_screen`) made device context 3 the frame's own surface, and
  the engine's third DC is a memory DC, the editor's offscreen canvas
  (`RECOMP_INPUT_SCRIPT`, `RECOMP_LOG_BLIT`; the drag smear reproduced).
  The alias stays: with it off, a region repaint no longer presents
  itself (`RECOMP_LOG_PRESENT=1`).
- The white upper stage: `GlobalReAlloc` emptied every block past the
  512th allocation — a setting's wall was painted into an empty
  rectangle. The red lobby: palettes were one global; now objects,
  realized by the display DC only. The parked boot: a key typed before
  the window existed, posted to window 0 — the intermittent 26–52 s
  hang at the lobby, closed.
- The two palette anchors — the arcade's green wall, the Character bar's
  yellow outline: DEMO's arcade scene had no twin (14% of its Mac
  frames) until they were read off the goldens.

### Dialogs and lists
- The runtime-built dialog controls drawn in the Aqua look (render only;
  a control's picture composited as whole rows had carried black
  wedges in a rounded corner — `render()` seeds the picture with the
  frame's own pixels beneath). Redrawn in the Mac build's own look on
  Dec 1.
- The Actions picker — a list box the port did not have: the `LISTBOX`
  dialog the engine builds, in the script editor view only, once a
  character is in the scene.
- The Idea Machine, the Pronunciation Dictionary and Titles drive true
  (`SetWindowText` on a static re-laid only the panels above it — the
  changed panel is laid first now, `hwh_controls_panel_relay`).
- The pickers' lists scroll, and open over their field when the screen
  ends under them (`hal_win_shift`; `CB_GETDROPPEDCONTROLRECT` answers
  the list's true rectangle; the first standing row, the bar).
- File > Print and Print Setup: the stock's path (`PrintDlg`, `CreateDC`
  from the `DEVNAMES`, `SetAbortProc`, `StartDoc`, `StartPage` …)
  driven.

### The registered program
- **Owner's decision:** the port supports both save formats, Hollywood's
  (version 100) and Hollywood High's — the stock's refusal of a
  version-100 play is the *unregistered* program's, and the port is the
  registered one. File > Open is the stock's command-line open
  (`RECOMP_OPEN_FILE`): the editor shows the Windows 3.1 picture
  `jjfood-unlocked-editor.png`.
- All five plays re-scored, time-warped: 005 **1.84** (353/353), JJFOOD
  5.61 (435/435), PHILNED 5.08 (505/506), DEMO 5.09 (187/187), BIOCLASS
  5.89 (392/392); the lead at the end +17.9 / +54.0 / +128.1 / +31.5 s
  — the clock, closed on Dec 1.

### Harness laws
- The test loops had `pkill -9 -x hwh16` before each launch — every
  `hwh16`, the owner's own instance included. Loops launch in the
  foreground and let the instance exit on its own
  (`RECOMP_EXIT_AFTER_MS`); every scripted run sets
  `RECOMP_BACKGROUND=1` (with `RECOMP_MESSAGEBOX=auto`); no loop signals
  a process it did not start.

## Nov 29 — the non-local jump; guest jumps are tail calls; the unlocked state plays

### The lift (`5f879d07`, `cd52c793`)
- Borland EH's transfer into a catch block (stack switch + RETF) lands
  in the lifted frame that owns the frame base BP: `recomp/hal/
  nonlocal_jump.[ch]` — jump points with frame-chain + token liveness,
  the assembly-saved host context, the handoff across tail jumps; every
  lifted function takes a host jump point at entry (a C `setjmp`
  spilled every callee-saved register and overflowed the stack). Locked
  version-100 plays show the original's "Whoops! This show was created
  using the orig…" instead of aborting: 34/34 jumps with owners.
- `tools/lift/patch_tail_jumps.py`: 10,752 guest jumps were nested C
  calls — one host frame per loop iteration (a paint loop measured
  840k frames, 75 MB); they are musttail calls now, peak host stack use
  2.9 MB. The port links with a 512 MB main stack.

### The keygen correction (`c3a06e58`)
- The validator packs the challenge as `0x10000 | (decode & 0xFFFF)`
  before the hash (measured live: "M P 4" → input 0x116B2 → accepted
  "M 2 J"; the old "Y 4 C" is refused). The unlocked editor opens.

### The unlocked open's hang (`796059e4`)
- `LoadLibrary` restored the whole CPU struct after MAIN16's init,
  rolling back the heap cursor and the selector counter; every later
  `GlobalAlloc` reused a live block's selector, the far heap's arena
  aliased the runtime's near heap, and the free-run list closed into a
  cycle. Fixed: 005, DEMO and BIOCLASS open and play unlocked; 005
  against its Mac master 1.86 time-warped, 308 of 353 frames (the
  locked run before: 7.34, 214 of 353).

### Audio (`eb17bb7a`)
- The game's own voice rows drove the SoftVoice engine past its output
  word-wrap (six voices, Child among them; 340 wraps in a JJFOOD
  session). The engine stays engine-true; the sidecar session rebuilds
  the true signal (8 × mix, taken before the shift) through a
  look-ahead limiter (ceiling −6 dBFS): 0 wraps, peak 50.1%, active
  RMS −11.3 → −14.5 dBFS (`HWH_TTS_ENGINE_TRUE` restores the raw
  stream; `cargo test -p hwh-tts`: 192 passed).
- `recomp/hal/svtts_mac.c`: the voice device read each utterance from
  the start of its WAV buffer — a click per sentence (44 bytes of
  header as 22 samples) and the last 22 samples lost; fixed.
  `RECOMP_VOLUME` sets both wave devices' volume;
  `RECOMP_AUDIO_CAPTURE` / `_VOICE` record what each device is handed.

### Scoring along time (`de779a4b`, `273e805c`, `31138c75`)
- `tools/time_warp_score.py`: each Mac frame matched to the port frame
  showing the same picture, scored at full resolution — JJFOOD 5.68
  (434/435), PHILNED 5.08 (506/506), DEMO 5.15 (187/187). Every play's
  lead over the Mac grows through the performance with the same picture
  at the matched tick: the holds are the voices' time (speech 1.3–1.5×
  faster than the Mac's), not a scripted wait.
- `HWH_CAPTION_LUT`: each utterance matched to the Mac caption on
  phonemes (an LCS over the engine's codes) and re-synthesized to last
  the caption's window — JJFOOD same-clock 9.80 → 6.76; the same-clock
  gate follows on Dec 1.

> The entry below describes the egui-era `port/` editor (rounds 216–227),
> retired since; the live tree is `recomp/`. Kept for history.

## Nov 13 — the chrome-only editor shell (rounds 216–226)

**The hwh-editor GUI presents only the reproduced program** — the egui
era's toolbar/panels/windows are stripped; every visible pixel is
chrome-drawn from MAIN.RF/ENGINE.RF censuses or capture-baked bands
(`hwh-host::editor_ui`, census-locked), with egui surviving purely as
the input/raster substrate.

### The screen (216)
- The viewport = the original's screen slice: the chrome's menu-bar
  strip (MBAR 128 law, pub `draw_menu_bar`/`draw_popup_menu`) above the
  OS9 document-window facade (`os9::facade`, 652×488 golden class) around
  the 640×455 chrome plane, golden 1:1 zoom (`shell_inner_size`).
- The in-canvas menu-bar fold retired (`with_menu_bar`, `EditorHit::
  MenuBar` deleted; the sidebar bake runs from row 0); the bar's popups
  drop over the facade top with the open title inverted (System 7,
  `ChromeMenu.bar_col`).
- Errors surface as the runtime-filled BLTd 207 alert (`fail`); statuses
  stay written, log-only (the original has no status strip).

### The boot lane (217, `intro.rs`)
- Every launch plays the main activity's intro before the editor: the
  splash (MAIN.RF Im08 9, 72 ticks [VERIFY]) + the 56-cel credits roll
  (5 ticks/cel, the owner's 6 fps ruling) — 352 ticks, silent (the
  boot's `snd` bands never shipped), fullscreen, wall-clock anchored.
  `HWH_EDITOR_NO_INTRO=1` skips (a port dev seam). Law test pins the
  352-tick walk.
- A fresh play's facade title reads "untitled" (the default path was a
  file that doesn't exist).

### The theater (218–219)
- Presentation verified against the theater-idle goldens: the golden
  `compose` screen (black field, letterboxed movie, projector, EXIT
  sign) — the streamed frames already carried it (`recompose` →
  `compose` with the chrome).
- The pre-Ready placeholder carries the theater chrome (`TheaterChrome`
  blitted over the stage compose — the session-static surround law).
- The EXIT sign's click leaves the theater (the pink census bbox in
  strip 961 → the frame rect (581,286)–(636,334)).
- The projector play/pause control is live: both arts carried
  (`projector_play` = Im08 931), the drawn state follows the pause, and
  clicking toggles through one law with SPACE (`toggle_theater_pause`).

### The dialogs' wells (221–222, 223)
- The Titles duration well opens BLTd 208's kind-26 menu (2/4/6/8/10
  Seconds verbatim); a select updates the dropdown (the op-17 token
  write stays [VERIFY]).
- The SFX list's rows select (the editor-04 golden's highlight state)
  and the scroller is real: `sfx_thumb_rect`/`sfx_thumb_top_to_scroll`
  (the script pane's proportional arithmetic), trough page + thumb drag
  + arrows; the scrollbar-inside-the-list-box census overlap pinned.
- The Pronounce field's typing zone (the third invisible zone; the
  `pron_text` borrow hack died).
- The invisible edit zones' selection band is a neutral translucent
  highlight (egui's theme blue no longer bleeds over the chrome).

### The SFX dialog's real data model (223)
- MAIN.RF sndF 0..13 decoded — FOURTEEN category tables (`sfx::
  sfx_categories`; Animals 58 … Weather 6). The Category well opens the
  categories popup; a select switches the list (scroll resets,
  selection clears); the scroller's total is the category's own. The
  invented `SFX_CATEGORIES` placeholder deleted (clean cutover).
- `ChromeMenu`'s flag creep retired into `MenuPayload`
  (Rows/Durations/Categories/Poses).

### The strips' paging arrows (224)
- Cel 953's baked ↑/↓ boxes beside each strip (measured off the
  editor-01 A/B render) are wired as the keyboard laws' mouse twins:
  the setting pair runs the block-jump body (⇧[ / ⇧], round 181), the
  character pair the strip-window body (⇧← / ⇧→, round 182).

### The idea generator + mood speech grammar (225–226)
- The corpus located and decoded (`hwh_assets::idea`): MAIN.RF's
  per-role STR# bands (roles 1..30, sub-tables 1/2/3/4/8) whose speech
  pool self-classifies by edge tokens (leading `MoodStatementIntro{k}`/
  `MoodQuestionIntro{k}`, trailing `MoodStatementTag{k}`/
  `MoodQuestionTag{k}`, unmarked = plain dialogue).
- The substitution grammar (`compose` + `IdeaSubs`): `Name1..4`,
  `RoleVerb/RoleVerbing/RoleAbility/RoleAbilitying/
  RoleSingularNoun/RoleSingularObject/RolePluralNoun{k}` (the band's
  rows, the number suffix picking distinct rows), `RoleTitle{}`/
  `RoleTitlePlural{}`, `HobbyVerbing{}/HobbyPluralNoun{}`, `Mood{}`,
  `Setting{}` (the SCNE name), `SheHe{}` [VERIFY]. Classifier tokens
  strip.
- LANE 1: the Idea Machine's three buttons compose real corpus
  sentences (the selected member's role band; each button cycles its
  own pick — no PRNG; the golden's seed line at open). The button→table
  stride rides [VERIFY].
- LANE 2: the mood-speech pools land gated (`mood_speech_rows` — the
  rock star's 10 rows); the THEATER wiring awaits the trigger/timing
  decode (every playback walk carries a runtime oracle — the caption
  surface is the play's own para text).

### The strips are palette browsers (227)
- The strips' ↑/↓ arrows now PAGE — the original's palette-browser law
  (the round-224 wiring no-op'd: the character arrows gated on cast > 7,
  the setting arrows jumped the doc's row instead of the palette).
- The setting carousel: 51 scene rows (35..66, then 11..29), 6 per page,
  9 pages; page 0 = the golden's 35..40. A thumb click selects its
  palette row; the round-186 "current block" law + the
  DEFAULT_SCENE_PICKER fallback die (the palette rows all resolve — the
  demo's page 0 is golden-exact, no fallback).
- The character carousel: the 22 designs rotated to the golden's page 0
  (designs 11..17 — Gus..Ruth); the arrows page unconditionally; a thumb
  click SELECTS the staged member with that design or STAGES the
  unstaged design (the CastBtn path).
- The keyboard remaps: ⇧← / ⇧→ = the page keys; ← / → and the type-ahead
  walk the staged cast with the palette page following; ⇧[ / ⇧] keep the
  doc-row block jump with the page following. The thumbs rebuild stamps
  on the pages alone (the constant-palette law, now literal).

### The palette laws hardened (228)
- The lit frame is PAGE-AWARE: paging away from the doc's row drops the
  red frame (a frame on a row the landed page doesn't hold would lie
  about the doc's state). The fix rode a carousel-math correction: the
  setting palette is two contiguous runs (35..66, then 11..29), not a
  rotation — the old mod formula lied at the seam (row 11 read pos 27,
  its true pos is 32) — and rows outside the runs (the fresh doc's row
  0, the 30..34 gap, 67+) hold no position and never light a well.
- Corpus gates: every setting row 35..=66 resolves a thumb and all 22
  designs resolve portraits — the browsable universe has real art, no
  blank wells. Page-law test: the arrows page with both end clamps, the
  character page resets the lit frame, the setting page keeps it only
  page-aware, both carousels round-trip.

### Retired / cleaned
- `preview.rs` (the frozen-frame lane — the Theater oval and Play
  button enter the theater directly), the design grid + its machinery
  (the staging surface = the captured name popup), the Actions egui
  window (a chrome popup now), the title-dot lane, the scene-row
  DragValue, `stance_icon_rgba`, `cast_thumbnails`.

### Gates
- Workspace 1270/0; clippy --workspace --all-targets 0; `--nogui`,
  `--theater-smoke` (4823 frames cover 0..=4822), `--screen-probe`,
  `--intro-probe` visual passes; live boot/theater smokes panic-free;
  the editor_ab A/B harness re-rendered all eight states with no
  chrome regression.

## Nov 12 and earlier
See `port/PROGRESS.md` (the per-function ledger, rounds 1–215) and the
git history ("updates cumulative to Nov 12, 2026" and earlier).
