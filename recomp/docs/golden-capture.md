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
