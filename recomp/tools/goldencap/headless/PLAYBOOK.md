# PLAYBOOK — headless Mac OS 9 VM → launch Hollywood High → capture BIOCLASS playback

Mission: find the Mac player app in the guest, launch it, open `BIOCLASS.HHI`
(from the mounted HWOODHIGH volume), press play, and capture the playback as a
goldencap session (frames + audio). You control the VM entirely through files
and sockets — all commands run from bash. Verify EVERY step with a screenshot.

## Infrastructure (all live, running since 21:20)
- QEMU: supervised job `mac9-vm` (pid visible via `pgrep -fl qemu`), args:
  `-M mac99 -m 512 -hda /Users/mitch/myimage.img -snapshot` ← SNAPSHOT MODE:
  guest writes are ephemeral; the user's image is safe. Do NOT kill/reboot
  casually; if the VM dies, relaunch command is at the bottom.
- QMP socket: `/tmp/mac9/qmp.sock` · HMP via QMP human-monitor-command.
- Screendumps: PNG via QMP (`screendump` with `"format":"png"`).
- Audio: `-audiodev wav,id=audio1,path=/tmp/mac9/guest.wav` records ALL guest
  audio since boot → the TTS/playback audio lands there; trim later.
- Scripts: `/tmp/mac9/qmp.py` (status|shot|key|type|mouse|click|raw|dblclick),
  `/tmp/mac9/adb.py` (closed-loop moveabs/click/dblclick over the ADB relative
  mouse; SOCK patched to /tmp/mac9/qmp.sock), `/tmp/mac9/drive2.py`
  (diff-tracking; pins to origin), `cursor_tpl.png` (copied alongside).
- FIRST ACTION: preserve the harness — copy
  `/tmp/mac9/{qmp.py,adb.py,drive2.py,cursor_tpl.png}` into
  `recomp/tools/goldencap/headless/` (repo) so it survives /tmp cleanup. Also
  copy `/tmp/hh/WALK_STEPPER_SPEC.md` and `/tmp/hh/w016/WALK_CADENCE_0624.md`
  into `recomp/docs/` if present.

## Mouse control (the hard-won rules)
- `usb-tablet` does NOT work (no Mac OS 9 driver). Input device is the ADB
  relative mouse. `adb.py mouse_move` sends HMP `mouse_move dx dy` deltas.
- GAIN IS NONLINEAR: chunked ≤10-unit steps run ≈0.55 px/raw; big raw jumps
  accelerate (≈1.4-1.5×) and get clamped/dropped. NEVER send a single raw
  delta >60.
- RELIABLE PATTERN (verified): `pin()` = 3× `mouse_move -300 -300` (clamps
  cursor to 0,0) → `goto(tx,ty)` = chunked ≤10-unit steps at 0.55 px/raw →
  verify with a SCREENSHOT (cursor position) → click
  (`mouse_button 1` … `0`).
- For paths >300px the drift accumulates: split into hops with a screenshot
  after each, or use Finder TYPE-SELECT (click desktop background to focus
  Finder, type a name prefix — Finder selects the matching desktop icon;
  Cmd+Down opens it).
- `cursor_tpl.png` template matching is UNRELIABLE this boot (high err).
  Trust screenshots you take, not the template matcher.

## Known guest state (verified by screenshots, session 2026-10-11 21:20+)
- Boot completed; desktop: right icon column x≈1226 top→bottom: MacOS9 Lives
  (y64), Classilla (y127), 02-Ben Folds mp3 (y187), SimAntl Color.dsk (y287),
  "Hollywood High (1996)(TH..." ISO file (y382), "Hollywood High" installed
  folder (y444), "Virtual CD/DVD-ROM Uti..." (y505), HWOODHIGH mounted volume
  (y566), Trash (y700).
- The Hollywood High ISO IS MOUNTED (we did it): HWOODHIGH volume window shows
  10 items including **BIOCLASS.HHI** and **DEMO.HHI** (the plays!) and
  HHT6.EXE / HOTSHOT.EXE (Windows builds). 6 more items are off-view (scroll
  up/left) — the Mac player may be among them.
- The GAME IS RUNNING: editor window "Untitled" (stage viewport, Script/Edit
  Scenes/Theater buttons, Character/Narrator row, setting+character pickers)
  with the game menu bar **File Edit Online Help**. It launched once already
  (256-colors OK dialog handled with Return).
- ⚠️ "Could not find the application program that created the document
  named 'BIOCLASS.HHI'" appeared when opening the .hhi from Finder — the Mac
  player is NOT the Finder association. The player must be INSIDE the game
  folder (installed "Hollywood High" desktop item) or on the CD's hidden
  items. theater1.png (golden/macos9/sessions/) shows the Oct 7 session had a
  window with "Hollywood High™" + "Hollywood High Installer" + Read Me.

## THE LAUNCH PROCEDURE (user's words, verified working)
1. Double-click "Virtual CD/DVD-ROM Utility" (desktop item or its window).
2. Click "Mount Image..." button.
3. In the file dialog, select the Hollywood High ISO on the Desktop → Open.
4. When mounted, double-click the resulting volume icon (HWOODHIGH).
5. Double-click the game application in the window that pops up.
6. Handle the "runs best with 256 colors" OK (Return works).
DONE ALREADY this session — the ISO is mounted and the game launched once
(then we got distracted by Finder). The game app lives in the installed
"Hollywood High" folder (desktop, y444) and/or the CD. The File menu of the
game has "Open…" (⌘O) — that's the route to load BIOCLASS.HHI IN-GAME
(the game's own Open dialog, not Finder).

## Capture procedure (tools/goldencap/capture_session.py is the reference)
- Audio: `q.hmp("wavcapture /tmp/mac9/capture.wav 22050 1 1")` starts a
  bounded capture (HMP); `q.hmp("info capture")` lists; stop by
  `q.hmp("stopcapture")`-style command (check `info capture` output id) — or
  just use the continuous guest.wav.
- Frames: loop `screendump` as fast as it goes (~2-4 fps realistic); log
  timestamps per frame. The recomp anchors captures by CONTENT (frame
  differences), so sub-30fps capture is still useful for walk verification —
  walk steps are visible across consecutive frames.
- Session layout: golden/macos9/sessions/<name>/{frames/*.jpg, audio.wav}.
  Frames: convert PPM→JPG with sips or PIL. Write a small meta.txt with the
  frame timestamps (the original session had no meta.toml).

## The goal chain
1. Find + launch the Mac player ("Hollywood High™" — installed folder and/or
   CD hidden items; check BOTH: open the installed "Hollywood High" folder
   window, scroll the HWOODHIGH window up/left, list all 10 items).
2. In the player: File → Open… → navigate to BIOCLASS.HHI (Desktop →
   HWOODHIGH volume → BIOCLASS.HHI) → Open.
3. Press PLAY in the player (the theater view; the play = the bioclass
   classroom scene with narrator + characters).
4. Start frame capture BEFORE pressing play; keep capturing until the play
   ends (~2 min) → save session to
   `golden/macos9/sessions/bioclass-vm-capture/` (NEW dir; do NOT touch
   original-bioclass/).
5. Report: session path, frame count, wav path/duration, what the frames show
   (first/last), any dialogs/errors hit.

## Recovery procedures
- VM dead? Relaunch (from /tmp/mac9):
  `qemu-system-ppc -M mac99 -m 512 -hda /Users/mitch/myimage.img -snapshot
  -boot c -g 1024x768x32 -device usb-kbd -device usb-mouse -prom-env
  'auto-boot?=true' -prom-env 'vga-ndrv?=true' -prom-env 'boot-args=-v'
  -no-reboot -display none -qmp unix:/tmp/mac9/qmp.sock,server=on,wait=off
  -monitor unix:/tmp/mac9/mon.sock,server=on,wait=off -audiodev
  wav,id=audio1,path=/tmp/mac9/guest.wav -name goldencap-headless`
  Then wait ~90s, screendump, dismiss the Disk First Aid dialog (Done button
  ~694,321 — cursor control per rules above), wait for desktop.
- Lost the mount? Re-run THE LAUNCH PROCEDURE steps 1-3.
- Stuck dialog? Esc often cancels; default button usually responds to Return.

## Hard rules
- NEVER write to the host repo except: recomp/tools/goldencap/headless/ (the
  script copies) and golden/macos9/sessions/bioclass-vm-capture/ (the session).
- NEVER kill the VM without capturing its final screenshot first; report if
  you had to restart it.
- Every non-trivial GUI action = screenshot before + after. If an action's
  effect is unverifiable, do it again with a different approach.
- The play files and the original session are FROZEN — read-only.
