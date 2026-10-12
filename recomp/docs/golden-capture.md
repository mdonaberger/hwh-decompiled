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
