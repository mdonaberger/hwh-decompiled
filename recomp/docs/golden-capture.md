# golden-capture — headless QEMU Mac OS 9 harness

Ops manual for capturing Hollywood High play playback (`*.hhi`) as goldencap
sessions (frames + audio) from a headless Mac OS 9 QEMU VM. The VM is driven
entirely from bash over two unix sockets; every GUI action is verified with a
screenshot.

- Scripts: `recomp/tools/goldencap/headless/` — `mon.py` (HMP client),
  `adb.py` (raw ADB mouse), `drive3.py` (closed-loop positioning),
  `qmp.py` (QMP client), `drive2.py`, `cursor_tpl.png`; orchestrators in
  `cap/` (`orch6.py`, `orch_demo*.py`, `assemble*.py`).
- Sessions: `golden/macos9/sessions/<name>/`.
- Provenance: overnight runs 2026-10-11/12 (sessions `bioclass-vm-capture`,
  `demo-vm-capture`); `qemu-system-ppc -M mac99`, QEMU 10.2.0 (Homebrew).
- Working area: `/tmp/mac9` (sockets, raw captures). Repo copies under
  `headless/` are the preserved harness.

## 1. VM launch

Run from `/tmp/mac9` (all paths absolute; workdir is convention only):

```
qemu-system-ppc -M mac99 -m 512 -hda /Users/mitch/myimage.img -snapshot \
  -boot c -g 1024x768x32 -device usb-kbd -device usb-mouse \
  -prom-env 'auto-boot?=true' -prom-env 'vga-ndrv?=true' -prom-env 'boot-args=-v' \
  -no-reboot -display none \
  -qmp unix:/tmp/mac9/qmp.sock,server=on,wait=off \
  -monitor unix:/tmp/mac9/mon.sock,server=on,wait=off \
  -audiodev wav,id=audio1,path=/tmp/mac9/guest.wav \
  -name goldencap-headless
```

- `-snapshot`: guest writes are ephemeral; the host image is never modified.
  Do NOT kill or reset the VM casually — an HMP `system_reset` plus the
  launch command's `-no-reboot` exits QEMU (trap T1).
- Sockets: QMP `/tmp/mac9/qmp.sock`, HMP `/tmp/mac9/mon.sock`. Each accepts
  ONE client at a time (trap T5).
- Observed guest desktop is 1280x768 in both recorded boots (screendumps are
  1280x768) — Mac OS 9 picks its own mode; `-g` does not control it.
- Boot: wait ~90 s, screendump, dismiss the Disk First Aid dialog (Done
  button ≈ 694,321), wait for desktop.

## 2. VM control

### Sockets and clients

- HMP via `mon.py` (robust framing: reads until the `(qemu)` prompt or stream
  goes quiet; strips ANSI):

  ```
  mon.py shot <path>          # screendump — writes PPM regardless of extension (T6)
  mon.py mouse <dx> <dy>      # raw relative delta (HMP mouse_move)
  mon.py click                # press + release
  mon.py key <qcode>[+qcode]  # e.g. mon.py key cmd+o
  mon.py type <text>
  mon.py <command...>         # bare HMP passthrough: mon.py info capture,
                              # mon.py wavcapture <file> audio1, mon.py stopcapture 0
  ```

  NEVER `mon.py hmp <cmd>` — the first argument is joined into the command
  and sent literally (trap T9).
- QMP via `qmp.py` (`screendump` accepts `"format":"png"` there). Under load
  QMP connects fail (one-client rule, T5); capture loops run on `mon.sock`.

### ADB relative mouse

- `usb-tablet` does NOT work — no Mac OS 9 driver. Input device is the ADB
  relative mouse; `adb.mouse_move` sends HMP `mouse_move dx dy` deltas.
- GAIN IS NONLINEAR: chunked ≤10-unit steps run ≈0.55 px/raw; big raw jumps
  accelerate (≈1.4–1.5×) and get clamped/dropped. NEVER send a single raw
  delta >60.
- Reliable pattern: pin to origin (`pin()` = 3× `mouse_move -300 -300`,
  clamps cursor to 0,0) → chunked ≤10-unit moves at 0.55 px/raw → verify
  cursor position with a SCREENSHOT → click (`mouse_button 1` … `0`).
- Paths >300 px accumulate drift: split into hops with a screenshot after
  each, or use Finder TYPE-SELECT for small targets — click the desktop
  background to focus Finder, type a name prefix (Finder selects the matching
  desktop icon), arrow to confirm, Cmd+Down to open.
- `drive3.py` automates this closed-loop via screendump diffs
  (`locate(q)`, `goto(q, tx, ty)`, `click(q, tx, ty, dbl=False)`). Caveat:
  its open-loop locate/`unstick` can close a dropped menu (T12).
- `cursor_tpl.png` template matching is unreliable — trust screenshots you
  take, not the template matcher.
- Every non-trivial GUI action = screenshot before + after. If an action's
  effect is unverifiable, redo it with a different approach.

## 3. Game launch procedure

1. Double-click **Virtual CD/DVD-ROM Utility** (desktop item).
2. Click **Mount Image...**
3. In the file dialog, select the Hollywood High ISO on the Desktop → **Open**.
4. Double-click the resulting **HWOODHIGH** volume icon.
5. Double-click the game application (installed "Hollywood High" desktop
   folder and/or the CD window).
6. Handle "runs best with 256 colors" — **Return** dismisses it.

Loading a play: use the game's own **File → Open… (⌘O)**, NOT Finder — the
Finder association for `.hhi` is broken ("Could not find the application
program that created the document named 'BIOCLASS.HHI'"). The volume window
holds `BIOCLASS.HHI` and `DEMO.HHI` (the plays) plus `HHT6.EXE` /
`HOTSHOT.EXE` (Windows builds).

Before any menu work, bring the game forward via the **Application menu**
(bold app name at the menu-bar right; the icon is light-colored — click the
NAME text). Clicking the desktop strip between menu bar and window tops
backgrounds the game, and its File>Open… silently becomes Finder's Open
(T11).

## 4. Capture

### Audio (wavcapture, QEMU 10.2 syntax)

```
mon.py wavcapture /tmp/mac9/capture.wav audio1   # arm
mon.py info capture                              # expect "[0]: Capturing audio(44100,16,2)"
mon.py stopcapture 0                             # stop; finalizes the RIFF header
```

- QEMU 10.2 form is `wavcapture <file> <audiodev>`. The old positional form
  (`wavcapture <file> 22050 1 1`, still encoded in
  `tools/goldencap/capture_session.py`) parses freq/bits/chans as audiodev
  names and errors (T7). The audiodev form is confirmed live: arms,
  registers in `info capture`, `stopcapture <id>` finalizes the header.
- **Sound Manager wedge caveat:** three consecutive boots (2026-10-11/12,
  QEMU 10.2.0) produced ZERO guest samples — capture armed and stopped
  cleanly yet the wav finalized at 44 bytes (header only), and the
  `-audiodev wav` backend never created `guest.wav`. The 2026-10-07 boot
  produced 122.98 s of real audio (`original-bioclass/audio.wav`) under the
  pre-10.2 binary (10.1.2; it accepted the positional syntax). Guest-side
  Sound Manager wedge — not capture syntax. If audio matters, PIN the QEMU
  version (10.1.2 = last audio-good) or debug the wedge. Until then,
  sessions ship frames-only.

### Screendump pacing

- **2 fps flat is the verified-safe rate end-to-end.** Treat anything above
  4 fps as guest-freezing:
  - QMP PNG loops at 6–9 fps starved the guest vCPU (host load 18.9): the
    play crawled 10× (24+ min vs 123 s).
  - HMP PPM loops at ~70 fps (no sleep) FROZE the guest vCPU completely for
    the storm's duration: a 45 s storm froze 45 s of guest progress, and the
    play thread never resumed (8.5 min hang).
- Schedule by ABSOLUTE NEXT-DUE, never sleep-to-next from seq-based elapsed
  math (a fast phase inflates seq and the next sleep becomes minutes —
  attempt 1 slept ~26 min after 3225 frames; T4):

  ```python
  next_due = time.time()
  while running:
      shoot_frame()
      next_due += PERIOD
      delay = next_due - time.time()
      if delay > 0:
          time.sleep(delay)
  ```

- Reference orchestrator `cap/orch_demo3.py` (final form): ONE `mon.sock`
  client for the whole run — arm wavcapture → verify `info capture` → 2
  verification frames → click play at t+4 s (cursor pre-parked) → 2 fps
  (PERIOD = 0.5) to completion → `stopcapture 0` → end shots. Stops on a
  STOP file or MAX_SECONDS.

### Session layout and assembly

```
golden/macos9/sessions/<name>/
  frames/f*.jpg        # PPM -> JPG q85
  frames_map.tsv       # demo wave: session_seq / orig_seq / epoch / note
  timestamps.tsv       # bioclass wave: seq \t epoch
  play_click*.tsv      # play-click wall-clock epoch
  meta.txt             # session facts, incidents, timeline
  audio.wav            # ONLY if the capture contains samples
```

- Assembly: `cap/assemble.py` (bioclass) / `cap/assemble_demo.py` (demo) —
  PPM→JPG q85 via PIL. The demo wave collapses consecutive byte-identical
  hold frames to one JPG and records the 1:1 mapping in `frames_map.tsv`
  (`duplicate-of-N` rows; original 640-frame stream ↔ 188 session frames),
  so dedup is lossless in provenance. `sips` also converts but silently
  no-ops on bad input paths when stderr is redirected (T13).
- Per-frame timestamps are wall-clock epoch (column 2/3 of the TSVs); the
  play-click epoch anchors the timeline (`CLICK` markers).

## 5. Trap table

All documented incidents from the two recorded waves (B = bioclass wave,
D = demo wave), each with its fix.

| # | Wave | Incident | Fix |
|---|------|----------|-----|
| T1 | B | HMP `system_reset` + launch cmd's `-no-reboot` → QEMU exited (VM 1 killed). | Never reset casually; capture a final screenshot before any stop; relaunch per §6. |
| T2 | B | QMP screendump loops at 6–9 fps starved the guest vCPU; play crawled 24+ min vs 123 s. | Cap at 2 fps. |
| T3 | D | HMP screendump loops at ~70 fps froze the guest vCPU completely (45 s storm → 45 s zero progress; play thread wedged, never resumed). | 2 fps flat verified-safe; >4 fps = guest-freezing (§4). |
| T4 | D | Pacing-bug class: `elapsed = t - (seq-1)*PERIOD` sleeps explode once a fast phase inflates seq (slept ~26 min after 3225 frames). | Absolute next-due scheduling (`next_due += PERIOD`), §4. |
| T5 | B | QEMU monitor unix sockets accept ONE client; a persistent capture connection makes every other `connect()` ECONNREFUSED — masqueraded as a "dead qmp.sock listener". | One client owns one socket for the whole run; run capture loops on `mon.sock` (`loop5.py`, `orch_demo3.py`). |
| T6 | B | HMP `screendump <file> png` rejected — trailing `png` parsed as a device name; HMP writes PPM only. | Capture PPM; convert to JPG at assembly. (QMP `screendump` does accept `"format":"png"`.) |
| T7 | B | QEMU 10.2 HMP wavcapture syntax changed; old positional freq/bits/chans parse as audiodev names and error. | `wavcapture <file> <audiodev>`; verify with `info capture`; stop with `stopcapture <id>`. |
| T8 | B+D | Guest audio dead three boots: `-audiodev wav` never created `guest.wav`, wavcapture stayed 0 bytes / 44-byte header during active playback. Oct 7 boot produced 123 s fine. | Guest-side Sound Manager wedge, not syntax. Frames-only fallback; pin QEMU 10.1.2 or debug the wedge (§7). |
| T9 | B | `mon.py hmp <cmd...>` sends literal `hmp <cmd>` (first arg joined into the command). | Call bare: `mon.py wavcapture ...`, `mon.py info capture`. |
| T10 | D | `mon.py cmd()` echoes each keystroke with ANSI padding ("iininfinfo…"); the real response follows after the newline. | Read-until-`(qemu)` framing; parse the tail, never prefix-match. |
| T11 | D | Clicking the desktop strip between menu bar and window tops backgrounds the front app (game → Finder); the game's File>Open… silently opened FINDER's Open. | Bring the app forward via the Application menu (click the bold app NAME text) before any menu work (§3). |
| T12 | D | `drive3.goto`'s open-loop locate/`unstick` can close an open menu (unstick pins the cursor to 0,0). | Select menu items with a hand-rolled chunked move that stays inside the dropped-down panel (`cap/step9.py` pattern). |
| T13 | D | `sips` silently no-ops on bad input paths when stderr is redirected; PPM names are `%05d` (`f00050.ppm`) and shell loops that drop leading zeros produce missing-file no-ops. | Preserve `f%05d` zero-padding in shell loops; verify the output frame count. |

## 6. Recovery

- VM dead: relaunch with the §1 command (from `/tmp/mac9`). Wait ~90 s,
  screendump, dismiss the Disk First Aid dialog (Done ≈ 694,321), wait for
  desktop. Then remount the ISO: §3 steps 1–3.
- NEVER kill the VM without capturing its final screenshot first.
- Stuck dialog: Esc often cancels; the default button usually responds to
  Return.
- Runaway capture: orchestrators stop on their STOP file
  (e.g. `/tmp/mac9/demo-cap/STOP3`) or MAX_SECONDS; otherwise they stop
  themselves at completion (`stopcapture` + end shots).
- Lost the game state: snapshot mode means a relaunch resets the guest disk
  to the host image — remount the ISO and relaunch the app (§3).

## 7. Status

Produced (overnight 2026-10-11/12, QEMU 10.2.0; both frames-only due to T8):

- `golden/macos9/sessions/bioclass-vm-capture/` — BIOCLASS.HHI playback,
  400 frames @ 2 fps (play click epoch 1791778177.021; play ≈ 123 s).
  Classroom scenes are seated; between-scene walking shows as
  consecutive-frame diffs at t0+40..60.
- `golden/macos9/sessions/demo-vm-capture/` — DEMO.HHI playback, 188 unique
  frames (deduped from the 640-frame stream; play click epoch
  1791780677.458; ~165 s of play activity). Attempt 1 was aborted: the
  ~70 fps screendump storm froze the guest (T3).
- **Walk-visibility finding:** the op-15 intel ("Matt walks in from offstage
  in the first ~15 s") does NOT match DEMO.HHI. All 188 unique frames were
  inspected (contact sheets + per-frame diff scans, thresholds down to 0.05
  mean-abs over the stage area): the play is a chain of static dialogue
  vignettes joined by hard scene cuts — no mid-stride walking, no stage-edge
  entries; Matt appears only as a phone voice. bioclass-vm-capture shows
  walking only BETWEEN scenes (t0+40..60 diffs). No captured play displays
  mid-scene walking, so the recomp's snap+pin step rendering is
  recording-faithful.

Remaining:

- Guest audio wedge (T8): pin QEMU 10.1.2 (last audio-good binary) or debug
  the guest Sound Manager wedge on 10.2.0.
- A walk-visible play would need to be recorded in the editor — no shipped
  play contains one on screen.

Sources: `/tmp/mac9/PLAYBOOK.md` (copy preserved at
`recomp/tools/goldencap/headless/PLAYBOOK.md`), session `meta.txt` files,
and the `cap/` orchestrators.

## 8. Demo golden verification (2026-10-12)

Goal: give DEMO.HHI the same per-frame golden metric bioclass has, using the
existing `demo-vm-capture` frames and the existing `recomp-demo-hhi` render.

### Geometry

The VM desktop is 1280x768 at 1x (bioclass was a 1308x978 2x capture, so its
window-content crop 16,48,1296,964 does NOT apply). Measured on
`demo-vm-capture/frames/f00002.jpg`, identical on f00060/f00120/f00188:

- Stage border: 1-px bright lines at rows 105/355 and cols 385/886.
- Scene interior: **(386,106)-(886,355) = 500x249** — the first-metric
  crop rect (superseded by the whole-window crop, end of this section).
- GAME WINDOW (THEATER): **(310,60)-(962,548) = 652x488** — 1-px black
  frame border at row 60/col 310/col 961/row 547 with a 1-px drop-shadow
  line outside it (col 962/row 548, excluded), 4-px bright bevels
  [254,204,204,153] on the inner edges (cols 311..314 and 957..960, rows
  61..64 and 543..546 — the bottom strip was first misread as a separate
  "control-panel window"), title bar rows 61..80, then theater dressing
  rows 81..104, the stage, a caption well rows 356..542, and the bottom
  bevel + border. This whole window is the final metric crop.
- Caption band: black well, cols ~315..956, rows ~356..~542; caption ink
  rows 397..409, dense core 397..409 (yellow RGB ≈ 206,211,147) —
  INSIDE the game window, in the same fixed band below the port where
  bioclass draws its captions (caption-channel refutation at the end of
  this section).

Key discovery (first-metric era): the heuristic recomp render frames were
**640x320**, not 640x455 — the recomp canvas IS the stage (scene 500x250
scaled 1.28 -> 640x320), which motivated the stage-interior golden crop
386,106,886,355: the golden chain maps crop (x0,y0,W,H) -> grid
((sx-x0)*250/W, (sy-y0)*125/H), and the recomp maps source px -> grid
px*125/320; both agree at W=500,H=250, x0=386,y0=106 (H=249 vs 250 costs
0.4% vertical drift). That mapping silently pushed the golden caption
band OUT of the comparison while the recomp's on-canvas captions stayed
IN — the crop artifact behind the refuted caption-channel claim (end of
this section). The LUT render's true canvas is 640x455 and the final
crop is the whole game window.

### `goldendiff --vm-manifest` (new mode)

The VM capture has no timestamps per frame beyond the frames_map epochs, and
the render has its own tick timeline, so the pairing differs from v1/v2:

- `golden/macos9/sessions/demo-vm-capture/vm_manifest.tsv` — 187 rows
  `frames/f%05d.jpg <tick>`; tick = round((epoch - click_epoch) * 30)
  (tick_rate 30). Pre-click frame f00001 (tick < 0) excluded.
- Golden tick T pairs against recomp frame names base-4..=base+4 where
  base = round(T/3)+1 (render frame k is written at tick 3(k-1); 3.0
  ticks/frame from the render's meta.toml fps 10 / tick_rate 30). Empty
  windows are skipped and counted (`no candidate in render coverage`), never
  invented.
- Same frozen resampler chain and u8-luma MAE as v2.

### LUT: `golden/macos9/sessions/demo-original/durations.json`

Caption-band shows were detected on the unique frames (band rows ~382..412,
cols ~390..880; shift-tolerant mask correlation; 35 sub-line "pages" merged
into segments, matching the bioclass marquee convention) and aligned in
order to the recomp render's event stream (title + 19 speak_start). Opening
title 'Friends Forever?' shows on the stage, not in the band, so it is not a
segment. Gap 104.5..122.5 s = school-hallway action. The last caption
(157..160.5 s) has no event-stream text (the heuristic render ends earlier
than the VM play) and carries an empty text. All times carry +/-0.5 s
granularity (2 fps capture). This LUT targets a FUTURE LUT-timed re-render;
`recomp-demo-hhi` used heuristic timing and does not follow it.

### First metric

```
goldendiff --vm-manifest demo-vm-capture/vm_manifest.tsv \
  recomp-demo-hhi/frames --crop-golden 386,106,886,355 \
  --cache target/gd-cache --out golden/baselines/demo.perframe.txt
```

Result: **pairs 6, mean MAE 112.05, 181 skipped (render coverage)**. The
heuristic render covers only the first 775 ticks (~25.8 s of its own
timeline), so 181 of 187 manifest rows have no candidate render frame. The
mean is high by construction: the render is NOT LUT-timed (no demo LUT
existed), its captions are drawn on-canvas while the VM's sit in the band
below the port (then misread as a per-play caption channel — refuted at
the end of this section), and its scene shot mapping is heuristic.
This is a RED baseline by
design — it is what a LUT-timed re-render must drive down. Bioclass v2 was
rerun as a regression gate and stayed byte-identical to
`golden/baselines/bioclass.perframe.txt` (mean 7.9396, 1689 pairs).

Files: `golden/macos9/sessions/demo-vm-capture/meta.txt` (GEOMETRY section),
`golden/macos9/sessions/demo-vm-capture/vm_manifest.tsv`,
`golden/macos9/sessions/demo-original/durations.json`,
`golden/baselines/demo.perframe.txt`, `golden/baselines/demo.meta.json`,
`recomp/tools/goldendiff/src/main.rs` (--vm-manifest + tests), this section.

### LUT-timed render (2026-10-12, later the same day)

`play_hhi` grew two override flags so DEMO.HHI can be rendered with its own
LUT without disturbing the frozen bioclass procedure (defaults are
bioclass-identical): `--capture-start-frame` (default 396; demo passes 0 —
its LUT is click-anchored, `playback_start_s: 0`) and `--render-clamp-tick`
(default 1688; demo passes 8490, the last manifest tick). `meta.toml`'s
stage line now reports the true canvas (`640x455`) instead of a stale
640x320 literal. `cargo test -p hwh-app --bin play_hhi`: 12 passed,
including a new demo-LUT binding test (21 segments; seg 0 → tick 315; last
para binds segs 19..20 → 4380..4815; negative under the default anchor).

```
play_hhi demo.hhi golden/macos9/sessions/recomp-demo-hhi-lut \
  --fps 30 --bg 600 --font original-bioclass/font/font.bin \
  --lut demo-original/durations.json \
  --capture-start-frame 0 --render-clamp-tick 8490
goldendiff --vm-manifest demo-vm-capture/vm_manifest.tsv \
  recomp-demo-hhi-lut/frames --crop-golden 386,106,886,355 \
  --cache target/gd-cache --out golden/baselines/demo.perframe.txt
```

Result: **4815 frames (640x455) ↔ ticks 0..4814; 19/19 speak ops bound,
0 unbound**; seg 11 ("The Next Day At School...") is an op-9 on-stage
title, not a speak para, so it binds nothing; the empty-text seg 20 is
consumed by the last para's containment law (walk ends at its end_tick,
160.5 s). Metric (stage-interior crop — superseded at the end of this
section): **pairs 180, mean MAE 73.4078, median 76.54, <20: 0/180,
skipped 7** — the 7 manifest tail rows (ticks 4830..8490) are beyond the
play's content (the last caption ends at 160.5 s; durations.json itself
notes the band is static 160.5..283 s), so a walk-based render cannot
cover them. RED baseline 112.0517@6 → 73.4078@180. Per-frame MAE is
plateau-structured and scene-locked (~76.4 living room, ~95.3-95.6 phone
close-ups, ~81.1 Matt block, ~54.3-59.0 school scenes) — the signature of
a global scene mismatch, not caption noise.

### Why the floor stays high — engine findings (renderer unchanged)

1. **Background channel.** The pinned `--bg 600` freezes the stage on the
   bioclass classroom-projector image while the demo VM movie cuts between
   cinematic scenes (couch close-up, phone close-ups, school hallway,
   classroom). A diagnostic render with the shot mapping enabled (no
   `--bg 600`; scenes 14/11/12/20 → Im08 140/110/120/200) scored mean
   77.18 / median 67.81 — not better: the demo movie's close-ups are not
   in the Im08 room-backdrop family. Neither channel reproduces the demo's
   cinematic cuts; the school scenes (ticks 3135+) scored best under the
   stage-interior crop because Im08 600 happens to be a classroom (under
   the whole-window crop below they score worst, ~65-66 at ticks
   3135/3180).
2. **Caption channel: the original "per-play channel" finding was a
   comparison-crop artifact — REFUTED.** The stage-interior crop
   386,106,886,355 mapped the stage interior onto the whole 640x455
   canvas, so the golden captions (desktop rows 397..409, yellow
   RGB ≈ 205,209,144) fell OUTSIDE the crop while the recomp's on-canvas
   captions (rows 278..331, yellow RGB ≈ 201,186,109) fell INSIDE — a
   manufactured below-stage vs on-stage divergence. The whole-window
   crop keeps captions inside on BOTH sides, exactly as the bioclass v2
   crop (16,48,1296,964) always had (canvas y0=311 match). Engine law:
   **NO per-play caption channel exists — both plays draw captions in
   the SAME fixed band below the port** (demo stage-relative 291..303;
   bioclass port-relative 293..305). Paired crops at ticks 585/2116
   (captions active) and 3242 (no-caption negative control):
   `golden/macos9/sessions/recomp-demo-hhi-lut/caption-evidence/`
   (`tickN-{band,stage,full}.png`). The renderer is deliberately NOT
   changed.
3. **Pagination phase.** Within a bound segment the recomp pages by chop
   spans while the VM marquee pages differ at the same tick (e.g. tick 585:
   recomp page 2 vs golden page 3 of seg 0) — consistent with the LUT's
   ±0.5 s granularity; second-order.

Files: `golden/macos9/sessions/recomp-demo-hhi-lut/` (frames, events.jsonl,
audio.wav, meta.toml, caption-evidence/), `golden/baselines/demo.perframe.txt`
(rewritten), `golden/baselines/demo.meta.json` (rewritten),
`recomp/crates/hwh-app/src/bin/play_hhi.rs` (the two flags + tests), this
section.

### Whole-window re-crop + caption-channel refutation (2026-10-12, end of wave)

Re-measured the game window on the 1280x768 desktop (row/col mean-luma
profiles over f00002/f00060/f00120/f00188 + corner pixel maps + temporal
max-min over all 188 unique frames): THEATER window
**(310,60)-(962,548) = 652x488** — 1-px black frame border at row 60/col
310/col 961/row 547, a 1-px drop-shadow line OUTSIDE it (col 962/row 548,
excluded), 4-px bright bevels on the inner edges, title bar rows 61..80,
caption well rows 356..542, caption ink rows 397..409 (yellow
RGB ≈ 206,211,147) inside the window. Sanity: the stage interior sits
centered at 76/76-px side margins — the bioclass window (654x489 @1x,
stage 502x252, 76-px margins) is the same app window. Full method + rect:
`demo-vm-capture/meta.txt` (GEOMETRY-V2).

The golden chain therefore now crops the WHOLE window — bioclass v2
semantics, recomp side unchanged:

```
goldendiff --vm-manifest demo-vm-capture/vm_manifest.tsv \
  recomp-demo-hhi-lut/frames --crop-golden 310,60,962,548 \
  --cache target/gd-cache --out golden/baselines/demo.perframe.txt
```

Result (FINAL, op-18 scene law): **pairs 180, mean MAE 37.5645, median
34.35, <20: 0/180, skipped 7** (the same 7 tail rows). The shot law,
VM-proven with NCC ≥ 0.44 over realized-palette Im08 luma: op-18 field0
is the shot's SCENE KEY — scene = field0 + 24, backdrop = Im08 family
scene×10 (demo: 11→35 bathroom 350, 12→36 arcade 360, 14→38 living room
380, 20→44 school locker 440, 36→60 classroom 600; 68 → SCNE 92 absent
→ stage cleared, VM black 3135..3227). The direct mapping (field0 as a
raw SCNE id) is refuted: SCNE 14 = "mad scientist's lab" while the VM
shows the living room, and bioclass 36 → SCNE 36 = "arcade" would break
the byte-identical classroom render. The earlier op-5 SCENE-SOUND cut
law (id≥1500 → scene) is REFUTED as the cut driver — its demo cues
(1538, 1544) co-fire with shot ops that map to the same scenes, so it
looked consistent but cannot express the 68 clear; it stays correct as
the SCNE ambience pairing (SCNE[8:10] = 1500+scene) behind bg_override.
`player.shot()` now tests scene existence against the SCNE table (all
51 SCNE records carry their Im08 family), never against the Im08
family — MAIN.RF's Im08 9xx band is unrelated prop sprites (920 is a
25×35 prop). Progression: 73.4078 (stage-interior crop) → 48.5777
(whole-window crop, old field0→scene bg) → 39.9026 (refuted op-5 sound
law) → **37.5645** (op-18 + 24 law render). Per-VM-window MAE: school
tail 27.28 (n=68, the law's biggest win), arcade 44.74 (floor 33.78
wide-room, max 61.69 zoomed close-ups), bath 43.76/45.65, living
43.30/37.18/42.21, black window 45.69 (n=2). Residual: close-up/zoom
framing channel (phone close-ups are not full-room Im08 backdrops),
actor placement within shots, and the LUT dispatcher collapsing the
68/20 ops to the same tick 2715 so the ~92-tick black window is never
reproduced.
Regression: `cargo test --workspace` 0 failed; the bioclass v2 path is
untouched — a `--start 396` dry run is byte-identical to
`golden/baselines/bioclass.perframe.txt` (7.94, 1689 pairs), re-verified
AFTER the shot-law change (the op-18 36 cut re-sets the pinned 600 via
60 → 600).

History, for honesty: the 73.4078 metric above ran under the
stage-interior crop 386,106,886,355, and its notes[4] plus the earlier
text of this section claimed **DEMO.HHI draws captions BELOW the stage
vs BIOCLASS on-stage — a per-play caption channel**. The whole-window
measurement refutes that claim: it was the crop artifact described in
finding 2 — the engine draws ONE fixed below-port caption band on both
plays, and only the crop decided whether the golden side's band was
inside the comparison.

Files: `golden/macos9/sessions/demo-vm-capture/meta.txt` (GEOMETRY-V2),
`golden/baselines/demo.perframe.txt` + `demo.meta.json` (rewritten under
the window crop), this subsection.

### Floor decomposition: the demo chain floor is ~1 MAE, the residual is realization (2026-10-12, wave 8)

The bioclass chain has a certified floor (7.9396 of its 7.94-level residual:
46.8% recorder tone + 13.7% capture loss + ~39% era-encoder). The demo chain
(QEMU HMP screendump, 1x 1280x768, PPM→JPG q85) never had one — until now.
`tools/demo_floor_analysis.py` replicates the frozen chain byte-exactly
(validation rows 300/4605/4830 reproduce `demo.perframe.txt` at delta 0.0000,
including the metric's hidden u8-luma quantization law: goldendiff rounds
every luma vector to u8 before MAE), then measures each floor term with
identical-truth probes on the VM's own end-hold frames:

| term | method | MAE |
|---|---|---|
| capture self-noise | VM-vs-VM hold pairs through the chain; deep-hold long pairs f00186/f00188 (111 s) and f00187/f00188 (59.5 s) = **0.0000** exactly | 0.45–0.69, idealized 0.0 |
| fresh JPG q85 generation | BMP vs BMP→JPG q85 through the chain | 0.152 |
| chain two-path resample | identical recomp art through 640x455→250x125 vs 652x488→455x640→250x125 | 0.386 |
| **chain floor total** | | **≈ 0.9–1.2 (~3–4% of school-window 27.16)** |

The screendump path is so stable that identical truth encodes to **byte-equal**
chain output minutes apart — QEMU HMP noise is chain-invisible (the 64:1
downsample + u8 quantization destroys it). This is the opposite of the
bioclass h264 2x user recording, where capture loss alone is 13.7% of the
floor.

What the residual actually is: the fully-static blank span (VM ticks
4605–4665, no caption, no animation — verified by caption-ink scan) sits at
observed **26.39** = systematic MAE(R, μ_hold) **26.15** + capture 0.69. At
640x455 display space the systematic difference splits into: **window chrome
14.5 (~54%)** — top title-bar strip 10.87 (mean G−R offset −56: the VM's
Mac OS 9 window furniture vs the render's), side strips 2.05, bottom strip
1.62 (offset −144); **stage art/actor structure 11.39 (~43%)** — placement
and detail, tone offset only +1.6; caption band 0.77 (both blank). The
school-window per-pair spread is TIGHT: mean 27.1562, std 0.394, 68/68 rows
within ±2 — a stable systematic plateau, not noise.

Caption-timeline bonus: the VM ink runs (ON 3675–4590, OFF 4605–4665, ON
4710–4800, OFF 4830+) match the WAVE-7 LUT windows exactly, and REFUTE
`demo-vm-capture/meta.txt`'s "f0163: last caption cleared" (f00163 = tick
4440 still carries 879 ink px). The single elevated row 4605 (26.7477 vs
26.30 neighbors, +0.44) is the end_tick-inclusive caption boundary — the
render still shows "Oh by the way" at 004605 (516 ink px; blank by 004608)
while the VM has cleared — one row of 181, a convention, not a bug.

**Verdict:** demo 31.59 is NOT floor-dominated — the chain floor is ~1 MAE
(~3–4%), and ~96% of even the fully-static residual is named realization
difference: window-chrome rendering (~14.5 MAE, art-addressable) + stage
art/actor placement (~11.4 MAE). Unlike bioclass, there is no meaningful
capture component to chase; closing the demo gap means chrome/art parity,
not better capture. Method, per-term numbers, and the JSON record live in
`golden/baselines/demo.meta.json` (`floor_decomposition` key) and
`tools/demo_floor_analysis.py` (rerunnable; aborts if chain replication
drifts).

### Window-chrome discrimination + content-rect crop fix (2026-10-12, wave 9)

The wave-8 record's largest named term — the 14.5-MAE window-chrome strip
(top 10.87 / side 2.05 / bottom 1.62) — is now decided: **the top strip is
OS chrome, not game art**, and the fix is on the comparison side. The demo
baseline crop moves **310,60,962,548 → 316,84,957,539**; the renderer is
deliberately untouched (`BACKDROP_IDS [961,962]`, the chrome band, and the
scene clip stay exactly as they were). This is bioclass-v2 AMENDMENT 2's own
law ("golden side now content-cropped … removes the OS-chrome penalty,
21.3% of v1 residual") finally applied to the demo chain, whose 652×488
whole-window crop had silently re-introduced that penalty.

Discrimination evidence (pixel + cross-capture):

- The VM title bar (desktop rows 60–80, cols 315–955) is a pixel-exact
  **Mac OS 9 Platinum** bar: y60 black border (luma 1.6), y61 white 254,
  y62–64 flat 204, y65–75 Platinum pinstripes alternating 238/119, y76–79
  204, y80 shadow 153 — G−R ≈ 0 throughout, refuting wave-8's "−56 G−R
  palette-tone offset on chrome colors" (that −56 was the mean recomp-minus-
  golden luma of a bright bar measured against a black canvas region, not a
  palette offset).
- **Both captures title their windows with the opened file name**: the demo
  window reads "DEMO.HHI" (bold, centered, close box left, collapse box
  right); the 2x bioclass capture reads "BioClass.h…" (BIOCLASS.HHI,
  truncated). OS `SetWTitle` furniture varies per play; fixed art cannot.
- No MAIN.RF Im08 candidate is a 650×20 gray pinstripe bar: Theatre top_958
  is a 640×23 dark valance (mean RGB 12.5/4.9/4.6) with an olive stripe,
  959/960 are 70×250 dark side strips, 961/962 are the subtitle/bottom
  strips, and 902/903/938 are 628×48 enter/exit swap strips.
- GEOMETRY-V2's "`[254,204,204,153]` bevel color" was a misread of the 4-px
  luma **profile** (white/gray/gray/shadow etched line) that runs
  horizontally across title-bar rows 61–80 *and* vertically down cols
  311–314/957–960 (the window's etched edge line).

The new crop is the **canvas-registered window-content rect**: title bar,
etched side stripes, and bottom bevel/border are excluded; VM landmarks
register onto the canvas port (scene top border row 105 → canvas 21, well
top row 356 → canvas 272/273) and the y-extent is exactly 455 rows, the
canvas height, so the golden side no longer rescales 488 rows (incl. the
21-row title bar) into 455. The rect came from the landmark derivation and
was confirmed by a 108-rect × 6-tick sweep through the exact frozen chain
(best 4.8802 at (316,84,957,539); surface flat, ±1 px ≈ ±0.3 MAE). The
~1-row stage-border slop is irreducible: the recomp draws no frame row and
hides scene row 249 under the chrome band.

Result (same 181 pairs, skipped 6): **mean MAE 31.5918 → 5.4161** (−26.18,
−82.9%), median 5.17, <20: 179/181. Per-phase (LUT windows): living intro
0..315 47.74 → 30.98 (the true art/actor residual, unchanged class); every
other window 32–36.5 → 4.5–5.9; school window (ticks 3242..4890, n=69)
**27.1562 → 5.2990**. The three chrome terms leave the metric entirely, and
most of wave-8's "stage art/actor structure 11.39" is revealed as golden-
side squeeze misregistration rather than art difference. What remains
structured is renderer-side and belongs to the stage/port lane: both VM
captures draw a 1-px port frame (luma ≈134, RGB ≈ (135,136,105)) at rows
104/355 × cols ≈390..880 plus verticals cols 385/886 × rows 105..354, while
the recomp canvas has no frame rows and is asymmetric (col 570 bright ≈108,
col 69 dark 8–19). Under the old metric, the sibling stage decomposition
(tools/demo_stage_term.py, notes[] in demo.meta.json) independently
measured the interior mapping lever: resampling the render onto the VM
interior rect collapses port mean|d| 29.2 → 9.38 — the same port-geometry
story from the other side of the frame line.

Gates (all green, renderer byte-untouched): a scratch re-render with the
rebuilt `play_hhi` (frozen flags) is byte-identical to
`recomp-demo-hhi-lut/frames` (4830 md5s equal); a bioclass dry run is
`cmp`-identical to `golden/baselines/bioclass.perframe.txt` (7.94, 1689
pairs); `cargo test --workspace` 0 failed. `tools/demo_floor_analysis.py`
stays pinned to wave-8 CROP (310,60,962,548) — it is the wave-8 record and
is expected to abort against the new baseline, not re-run.

### Stage-term decomposition: the port display mapping dominates (2026-10-12, wave 9)

The sibling wave-9 lane decomposed the wave-8 "stage art/actor structure
11.39" term into named, individually testable levers
(`tools/demo_stage_term.py`, JSON record in `demo.meta.json`
`stage_term`). The analysis ran in the wave-8 frozen metric (crop
310,60,962,548, 640×455 mid display space) and its gate is chain-exact
(rows 3242/3990/4590/4620 delta 0.0000; the wave-8 rows are pinned
in-script now that the baseline moved). Raw MAE values below are therefore
old-metric records — the rect constants, deltas, and refutations are the
transferable content, as the crop-fix subsection above already cross-notes.

Region split at static tick 4620 reproduces wave-8 exactly: stage port
11.59 + top chrome 10.87 + side 2.05 + bottom 1.62 + caption band 0.79.
Inside the port term:

| Lever | Share (MAE) | Evidence | Verdict |
|---|---|---|---|
| L1 stage-port display mapping | **~7.8** | render content rect (69,22)+500×249 vs VM-metric interior (74.6,42.9)+490×232 (2.0% too wide, 7.3% too tall, 5.6 px left, 20.9 px up); resampling R onto the VM rect collapses port mean\\|d\\| 29.17/29.69 → 9.38 (fit NCC 0.879/0.917 vs **identity control 0.636**), recovering 7.72/7.93 | CONFIRMED, dominant, one-rect change |
| L2 per-sprite anchor_x placement | ≤1.6 | actor center deltas after the L1 mapping: Gary +16.6, Matt −25.5 mid px horizontal (vertical dy −11.5/−12.0 follows the global mapping exactly); VM effective 2·anchor_x ≈ 2.8 (Gary) / 84.4 (Matt) vs render 18/51 (`player.rs:818` `2*anchor`, `FUN_10f0_3e52`, `ACTOR_K(59,14)`) | CONFIRMED, second |
| L3 actor art realization (cel/palette/resample) | entangled in L2 residual | post-L1 masked actor MAE 23.9/31.5, NCC ≈ 0.5 | OPEN, re-measure after L2 |
| L4 caption text metrics | 0.71 | caption-ON band share 1.505 vs blank 0.791; R ink bbox (166,312)-(470,324) vs G (169,314)-(465,325): +17% ink px, 2–3 px up-left | CONFIRMED, small |
| L5 mirror `FUN_1060_0563` | 0 | mirrored sweep loses for both actors (39.4 vs 29.9; 52.8 vs 38.3) | REFUTED |
| L6 441 overlay position | 0 | wave-5's hot top sliver (+47.8) collapses to 6.55 (left 21.9 → 9.85) once L1 is applied — the `441@(11,7)` wiring was always correct | REFUTED as independent lever |

Actor identity was established by **signed A/B self-diffs** (VM f00114 vs
f00174 differ only by staged cast: A−B>10 px = Gary, B−A>10 = Matt), which
separates the two overlapping render draws that unsigned clustering merged.
The post-L1 residual (port share 3.66) splits into actor boxes ≈1.6
(including the L2 placement error) and bare-backdrop realization ≈2.0–2.4.

**Wave-10 landing order: L1 (draw the port at the VM-metric rect — expect
the old-metric port share 11.59 → ≈3.7), then L2 (per-sprite anchor_x),
then L4 (caption metrics), then re-measure L3.** ChromeLaw's 1-px port
frame finding (rows 104/355 × cols ≈390..880 + verticals, RGB≈(135,136,105),
never drawn by the recomp) is the frame-line face of the same port-geometry
story and lands with L1.

Files: `tools/demo_stage_term.py` (rerunnable; wave-8 gate values pinned
in-script), `recomp/target/demo-stage-term/` (side/heat/heat-aligned PNGs
per tick, actor zooms, `stage_term_summary.json`, `run.log`),
`golden/baselines/demo.meta.json` (`stage_term` key + WAVE-9 note), this
subsection.

### Stage-term re-measure under the live crop: L1 absorbed (2026-10-12, wave 10)

Wave-9's L1/L2/L4 numbers were measured in the OLD 652×488→455 metric, so
every lever was re-measured in the live baseline metric
(`tools/demo_stage_term.py` re-pointed at crop 316,84,957,539 via a
`dfa.CROP` override — the frozen wave-8 record keeps its own crop; gate rows
re-pinned to the live perframe lines `WAVE10_PINNED`). The chain gate is
**delta 0.0000 on 3242/3990/4590/4620** — the wave-9 crop chain is
byte-reproduced — plus two dynamic ticks: 3242 (school-cut onset) and 4605
(caption-clear boundary, row 5.1636; the render holds the caption ~3 ticks).
Deep-hold determinism reconfirmed: ticks 3242 and 3400 (same held frame
f00114 vs 003241/003397) produce identical region splits.

Region split, old metric → live metric (tick 4620, share of full-frame mean
|diff|): stage port **11.59 → 5.27**, top chrome **10.87 → 0.37**, side
2.05 → 0.53, bottom 1.62 → 0.05, caption band 0.79 → 0.81 blank / 1.47
caption-on (3990). Total chrome+dressing residual **14.5 → 0.94 (−93.5%)**;
full-frame mid |R−G| 7.54/9.19/7.66 (3400/3990/4620).

| Lever | Old share | Live share | Evidence | Verdict |
|---|---|---|---|---|
| L1 port display mapping | ~7.8 | 1.40–1.51 | VM port interior is now (70,22)+500×249 vs render code rect (69,21)+502×252 (empirical content (69,22)+501×249); free fit NCC 0.880/0.919 collapses port mean\\|d\\| only 12.05/12.32 → 8.77/8.78. Decomposition probe (`tools/demo_l1_probe.py`): ±1 px translations are FLAT (11.98–12.28); 501w→500 bilinear resample = the whole gain (8.77); 502w→500 = 10.73 | **ABSORBED** by the wave-9 crop fix — the residual is a **~0.4% render-side scale excess** (render port content spans 501–502 canvas cols vs golden 500 content cols), not a rect/mapping law |
| L2 per-sprite anchor_x | ≤1.6 | ≤1.6 | actor center deltas SURVIVE at 1:1 registration: Gary +16.0, Matt −26.0 mid px horizontal, **dy 0/0** (old: +16.6/−25.5 with dy −11.5/−12.0 = squeeze artifact); `HWH_DEBUG_ACTORS=1` dump (tick 3360–3420 / 4560–4620): Gary art 16152 at scene **(116,59)**, Matt art 13102 at scene **(115,50)** — both world x within 1 px yet drawn 46 px apart (render centers 291 vs 337) | CONFIRMED **state-clean, per-cel anchor**: placement/world-x is stable and camera-law-consistent; the split lives in the per-cel anchor decode (`player.rs:818` `2*anchor`) entangled with cel margins (R Matt box 86 w vs VM 70 w) — named for the next wave, renderer untouched |
| L3 actor art realization | entangled | entangled | post-fit masked MAE 19.4/30.8, NCC 0.613/0.519; mirror control loses for both actors | OPEN, re-measure with L2 |
| L4 caption metrics | 0.71 | band 1.47 on / 0.81 blank | ink bboxes now within 1 px: G (166,313)-(470,325) 625 px vs R (166,312)-(470,324) 751 px — **+20.2% ink at the same extents**, R one row up (old 2–3 px up-left was metric squeeze) | CONFIRMED **glyph realization** (stroke/advance in `text.rs`), not placement; no data fix (`font.bin` is original) — named for the text lane |
| L5 mirror | 0 | 0 | mirrored sweep still loses both | stays REFUTED |
| L6 441 overlay | 0 | 0 | post-fit slivers left 8.35 / top 6.56 — flat, no `@(11,7)` signature | stays REFUTED |

**No goldendiff change.** The L1 residual cannot be expressed as a
golden-side crop parameter: translations don't move it, and absorbing the
scale excess requires resampling the RECOMP port (501–502 → 500), i.e. a
two-sided port-interior refinement mode (golden 386,106,886,355 ↔ recomp
69,21,571,273, both → 500×249) — a metric redesign that would also drop the
caption band and dressing from measurement. The renderer face of the 0.4%
law is `SCENE_CLIP` 69..571 (502 cols) vs the golden content 69..569
(500 cols) — bioclass-verified constants, deliberately untouched. Baseline
**unchanged: mean 5.4161, 181 pairs, skipped 6, 179/181 < 20.**

Files: `tools/demo_stage_term.py` (rerunnable; wave-10 gate values pinned
in-script, `ART=recomp/target/demo-stage-term-w10`),
`tools/demo_l1_probe.py` (translation-vs-resample decomposition),
`recomp/target/demo-stage-term-w10/` (side/heat/heat-aligned PNGs per tick,
actor zooms, `stage_term_summary.json`, `l2_actor_dump.log` — the
`HWH_DEBUG_ACTORS` render dump), `golden/baselines/demo.meta.json`
(`stage_term_wave10` key + WAVE-10 note), this subsection.

### Theater-idle capture and the 0f2b strip question (2026-10-12, wave 10)

Session `golden/macos9/sessions/theater-idle-capture/` (62 frames @2 fps,
frames-only) answers where FUN_1018_0f2b's enter/exit chrome strips
(Im08 902/903/938, 628x48) actually appear: **nowhere in the theater**. The
caption well (desktop rows ~356..542) is static theater furniture in all
three captured states — theater idle, playing, post-play: Im08 961
(640x72, wedge + EXIT sign) above Im08 962 (640x117, projector reels +
light beam), re-rendered from `iso_extract/MAIN.RF` PackBits. During play
the only well change is yellow caption ink (RGB ≈ 206,211,147) drawn over
the beam (frames f00042..f00054 = click+13.5..20.1 s). Post-play the
theater idle is byte-identical to pre-play (window mean|d| 0.08).

Flow notes (reusable):
- The wave-10 VM (pid 19296) survived overnight; a black screendump means
  guest display sleep — a mouse wiggle wakes it, no relaunch needed.
- `mon.py key cmd+q` cannot send Cmd chords: the key mode splits argv on
  `+` into SEQUENTIAL keys and QEMU 10.2 HMP has no `cmd`/`meta` key name.
  Working form is bare passthrough `sendkey meta_l-<key>` (meta_l-q quit
  the game; meta_l-o opened the game's Open dialog).
- **Theater button no-ops with no play loaded** (two verified clicks on
  the fresh-launch "Untitled" editor): the theater idle requires
  File→Open of a play first. Yesterday's step12 worked only because
  DEMO.HHI was already open.
- drive3.goto cannot converge while a play is RUNNING (cursor sprite
  hidden/redrawn): a stop-click attempt hung 150 s and never clicked.
  The play ended naturally and returned to the identical idle — the
  exit moment is covered by demo-vm-capture's f00186..f00188 end-hold
  frames instead (same furniture, no strip).
- Interrupted driver cells hold qmp.sock via exception tracebacks (T5
  recurrence): release by resetting the offending interpreter, not by
  waiting.
- Editor bonus: the fresh-launch editor's Character/Narrator row IS a
  3-panel chrome strip structurally matching the 902 variant (label
  panels + star cell + wide panel, no arrows) — the 902/903 family lives
  in the editor UI, not the theater well (structural ID only).

### Caption ink law: golden ink at >140 is chain luma, not renderer boldness (2026-10-12, wave 11)

Wave-10 L4 left demo caption ink at G 625 vs R 751 px (+20.2%, same extents,
tick 3990) and named a threshold sweep as the candidate text.rs lever,
gated on bioclass staying byte-identical and demo improving. Wave 11
measured the same L4 ink law (mid 640x455 display luma, >140, scan rows
300..340 cols 70..570) on BOTH goldens, after replicating every gate row
exactly: demo WAVE-10 pins 3242/3990/4590/4620 at delta 0.0000, bioclass
perframe rows g453/g872/g2066 at delta 0.0000 with identical argmin render
indices. Bioclass pairing law for reuse: goldendifd frame-list rows are
(golden list index, render list index, mae); golden index g <-> tick g-396
(golden file = tick+397), and the +/-4 slide in render indices is render
files [tick-3, tick+5].

**Render ink is bolder than golden on both plays, by an amount that tracks
chain harshness — bioclass R/G 1.433..1.883 (mean 1.711) across 14 caption
pages (ticks 57..1584; pages 15/16 sit past the render clamp at tick 1688),
demo R/G 1.174..1.411 (mean 1.251) across 8 deep-static manifest ticks
(3030..4755; 3990 reproduces L4 at 1.202).** The golden side explains it:
bioclass VM ink lands at luma 140..169 (5454 px) with a 100..139 halo of
4644 px, only 248 px above 170 and none above 200; demo VM ink spreads
140..229 with a 2356 px halo; the render's caption is a flat binary palette
color (all ink in 170..199, zero sub-threshold pixels). A fixed >140
threshold therefore reads the SAME engine captions differently per chain —
bioclass G collapses 5454 -> 248 -> 0 across thresholds 140/170/200 while R
stays 9457/9457/0 — and the bioclass golden stroke run p90 (1.5 px vs the
render's 3.2) shows the 2.8x downsample halving apparent stroke width.
Demo run p90 is 3.1 on BOTH sides: same glyph geometry, so no different
face/size is hiding in the demo captions.

**The renderer has no boldness law to remove: a Python replica of
text.rs draw_text/draw_glyph** (pen law x+((pen+8)>>4), carved i16 advance
table, centering (640-w)/2, y0=311) **blits every displayed bioclass page
string onto the actual render ink mask at IoU 1.000 (14/14 measurable
pages, exact per-pixel equality)**. And the threshold lever is
mathematically dead: the deployed font.bin coverage is binary (13,500 px,
zero non-binary bytes), draw_glyph consumes coverage only through
`cov > threshold`, so blits at thresholds 128/160/192/254 are
byte-identical on all 16 pages and 255 renders nothing. No landing can
make demo improve; text.rs, player.rs and golden/baselines stay untouched.

Verdict for the record: none of the three pre-drawn branches — the correct
statement is that **the caption ink ratio is a golden-side capture-chain
luma artifact of the frozen >140 display-luma threshold, not a renderer
property.** Metric warning going forward: golden caption ink sits on the
steepest luma slope of the threshold (bioclass ink luma 140..169), so any
caption-ink conclusion must quote threshold sensitivity or use a
chain-invariant ink measure.

Files: `tools/ink_law.py` (rerunnable; gates abort on drift),
`recomp/target/ink-law/` (`ink_law.json` full tables + histograms + run
stats + threshold A/B, `ink_law_run.txt`), this subsection.
