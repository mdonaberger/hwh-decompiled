# Native menu parity (2026-11-29)

## What the stock (DOSBox-X Win16) shows, empty lobby

Captures: `../stock-menus/lobby-file.png`, `lobby-edit.png`,
`lobby-online.png`, `lobby-help.png`.

- Menu bar: **File / Edit / Online / Help**
- File: New, Open..., Close, [sep], Save, Save As..., [sep], Print...,
  Print Setup..., [sep], Exit. Grey: Save, Save As, Print, Print Setup.
- Edit: Undo, [sep], Cut, Copy, Paste, Clear, [sep], Select All.
  Grey: Cut, Copy, Paste, Clear, Select All. Undo enabled.
- Online: Theatrix on the WWW, Setup...
- Help: About Hollywood High..., Hollywood High Help

The engine's RT_MENU template (HH16.EXE resource 0x8004/1) contains only
File/Edit/Help with no grey flags. Online + "Hollywood High Help" are added
at runtime by InsertMenu/AppendMenu (seg082_0CB9, seg082_09DB); the grey
states are set at menu-open time by OWL command enablers driven by
WM_INITMENU (seg095_0D39 -> seg082_0859 -> seg072_02FB).

## Fixes in the port (this session)

`recomp/hal/menu_mac.c`:
- `USER_APPENDMENU` / `USER_INSERTMENU`: the shim read the Pascal frame at
  the wrong offsets, so the runtime-added Online/Help items were discarded.
  Measured frame (seg082_09DB): `off, seg, id, flags, hmenu` -> a16(0..8),
  purge 10. InsertMenu is `hmenu@10, pos@8, flags@6, id@4, seg@2, off@0`,
  purge 12.
- `USER_ENABLEMENUITEM` / `USER_CHECKMENUITEM`: real frame is
  `flags@0, id@2, hMenu@4` (w6 is the saved DS). The old a16(6) read DS as
  hMenu, so every OWL enabler missed its line.
- `find_line`: Win16 MF_BYCOMMAND searches the whole tree; the engine passes
  the top-level HMENU with a submenu item id. Now recurses through popups.
- `hwh_menu_will_open`: delivers WM_INITMENU (0x0116) synchronously through
  the guest wndproc when the native bar opens (Windows uses SendMessage, not
  a queued post — the guest pump's min/max filter would never pop 0x116).
- `g_menu_open` suppression: `refresh_all()` must not replace the whole
  NSApp main menu while a menu is displaying; `hwh_menu_apply_state()` updates
  the existing items' enabled/checked state in place instead.

`recomp/hal/user16_mac.c`: `hal_send_now` exposes the existing synchronous
`send_now` wndproc bridge to the host side.

`recomp/app/app_shell.mm` / `.h`: `menuNeedsUpdate:` calls the HAL hook once
per run-loop turn; `hwh_menu_apply_state` walks the existing bar by command
id and updates enabled/state without rebuilding.

## Verified

Settled lobby (t>=22 s; the engine's document object initializes over the
first ~16 s, so earlier reads show a transient all-grey state):

```
File: New(true) Open(true) Close(true) Save(false) SaveAs(false)
      Print(false) PrintSetup(false) Exit(true)
Edit: Undo(false) Cut(false) Copy(false) Paste(false) Clear(false)
      SelectAll(false)
Online: Theatrix on the WWW(true) Setup...(true)
Help: About Hollywood High...(true) Hollywood High Help(true)
```

Matches the stock except **Edit > Undo**, which the stock enables and the
port's OWL command-enable chain leaves grey in the empty document state.
With a play open the chain is state-dependent (13 MF_ENABLED calls) and
Undo is grey there too, so this is a narrow engine-object divergence, not a
menu-tree or ABI fault. Left as real engine behaviour rather than hardcoded.

`Online > Setup...` now reaches a real `USER_DIALOGBOX`: the "Theatrix
On-Line Setup" RT_DIALOG is parsed (7 items), the guest DLGPROC
(`003E:0289`) receives WM_INITDIALOG/WM_COMMAND through the same
far-pascal bridge as `send_now`, and the panel renders as a native macOS
NSWindow (`hwh_app_dialog_begin/run/end` in app_shell.mm). Verified:
SetDlgItemText fills the static + edit, Cancel (id 2) -> EndDialog -> game
continues, OK (id 1) runs the engine's save-config path and keeps the panel
up, sp balanced (`FE44` in/out), reopenable, no crash. The wider
dialog-template gap remains for Print, About, Character Profile, etc.
Those go through the custom-drawn control path (controls_mac.c), not
USER_DIALOGBOX.

45 s soak: no stack overflow, no stack drift, menu built once (24 `[menu]`
lines), clean exit.

## No rendering regression (verified 2026-11-29)

Menu changes touch only `menu_mac.c` (ABI + init-menu), `user16_mac.c`
(one new export, no logic change), `app_shell.{h,mm}` (new functions +
delegate hook). The play render path is untouched.

Fresh 005 capture on the current binary, unlocked (`ID951=Y 4 C`), stock
click route (`RECOMP_INPUT_SCRIPT=3:click,576,126;9:click,131,445`, no
`RECOMP_INPUT_FROM_BOOT`), 95 s: 2,360 frames, 19 narrations, play open at
t0=15900 ms. `time_warp_score.py` (crops as in PLAN 13481): warped RGB
median **4.88**, 263 of 353 matched, same-clock median 5.66. The play
renders correctly (theatre stage, actors, Exit); the looser score than the
frozen 1.84 / 353-of-353 is the known *pacing* divergence — the port ran
~97 s ahead of the Mac clock in this short uncaptured-pacing run (the
frozen score used the caption-clock/paced route). No picture regression.

45 s lobby soak: clean, no stack overflow, menu built once.

## Full-length 005 parity on the current binary (2026-11-29)

The definitive regression check: **paced, full-length 005** on the current
binary (all menu changes included), unlocked, stock click route,
`HWH_CAPTION_LUT=golden/macos9/sessions/user-corpus-captures/005-lut/durations.json`,
190 s. 5,211 frames, 30 narrations.

`time_warp_score.py` (same crops/args as the frozen baseline):

```
time-warped, full resolution RGB : mean 2.36 median 1.72 p90 5.32 max 5.55
frames matched (warped MAE < 8) : 353 of 353
the port's lead over the Mac    : -3.1 s at Mac tick 0, +1.6 s at tick 5271
```

Frozen baseline (PLAN 13486): median **1.84**, 353/353, p90 5.31.
At parity (1.72 within run-to-run variance). The menu changes did not
regress play rendering. Capture: `/tmp/wk/005-paced`.

## Native (Aqua) look for the runtime-built Win16 controls (2026-11-30)

The engine builds its "Character Profile" dialog at runtime from Win16
child windows (a `STATIC` panel, a `blt db window class` host, and `OK`,
`Cancel`, `Voice` as `BUTTON`/`COMBOBOX`), not from a `USER_DIALOGBOX`
template. Those three controls were drawn into the indexed frame by
`controls_mac.c` as flat white boxes with one-pixel black frames — the
Windows 3.1 look the user called "not macOS adapted" (`work/shots/
cprof-now.png`).

`recomp/hal/controls_mac.c` now renders them in the Aqua appearance the
rest of the port already uses (NSAlert, the RT_DIALOG panel, NSMenu):
rounded shaded push buttons with a blue default, a rounded popup field
with up/down chevrons, and a blue selection highlight in the dropped list.
The rounded-rect/gradient helpers use palette-nearest greys/blues. The
control's messages, hit tests, state and pointer path are unchanged —
this is render only.

One law came with it: a control's picture is composited as whole rows,
so a rounded shape's corners would carry whatever the buffer last held
(the first attempt drew black wedges there). `render()` now seeds the
picture with the frame's own pixels beneath the control before drawing,
and a rounded control is redrawn on every composite, so its corners show
whatever surface it stands on — the dialog's white, the lobby's striped
field — with no assumption about the background. A radius of half the
height makes a chevron, not a capsule; the radius is 4.

Verified visually: `work/shots/cprof-seed.png` (closed) and
`work/shots/cprof-drop.png` (list down, "mellow male" highlighted).

No play regression: paced, full-length 005 on the final binary (the
recipe above), 5,194 frames, 30 narrations — time-warped RGB median
**1.76**, mean 2.36, p90 5.32, **353 of 353** matched, lead −3.1 s →
+1.7 s: the parity run's own numbers (1.72 / 1.84, p90 5.31–5.32).
Plays create no control windows, so no control picture enters a scored
frame. Capture: `/tmp/wk/005-aqua`.

One drive of two on this binary stalled before the lobby's controls
existed (the play request consumed, no window past the frame, 0 frames,
clean exit) — the known intermittent play-open stall of the click route
(PLAN: "One 005 run of two stopped… the click route's known race"). No
rounded control had been made in that run, so the restyle's code had not
run in it; the same binary booted the lobby in two other runs of the
day. The next drive played whole.
