# NE census — the named HAL TODO list (Stage 0, from-scratch lift)

> Generated 2026-11-23 with [pcrecomp](https://github.com/sp00nznet/pcrecomp)
> `tools/ne/` — vendored at `../pcrecomp`, pinned at upstream `7c07a0b`
> **plus** the LP64 CRC + selector-helper + CS-read patches carried at
> `tools/pcrecomp-patches/0001–0003`
> (`git am` after checkout; guard: `tools/check-pcrecomp-pin.sh`). MIT.
> Ordinal names resolved from Wine's 16-bit `.spec` files via
> `wine_spec_to_json.py`; the generated map is committed at
> `analysis/win16_imports.json` (26 modules / 2,494 ordinals). Raw tool
> outputs: `work/ne/*.parse.txt`, `work/ne/*.imports.txt` (gitignored
> scratch — regeneration commands at the bottom). Targets:
> `iso_extract/{HH16.EXE, MAIN16.DLL, UNMAIN16.DLL, UNLOCK.EXE}`.

## Module summary

| Module | Bytes | Segments | Code bytes | Relocs | Entry | Exports (resident) |
|---|---|---|---|---|---|---|
| HH16.EXE | 507,904 | 43 (41 CODE, 2 DATA) | 374,398 | 9,117 | seg 1:0x0000 | `HH16`, `WINNETSETUPDIALOGPROC`, `SDLOGWINPROC`, `@WNDPROC$QPX6HWND__UIUIL`, `@DDECALLBACK$QUIUINX7HCONV__NX5HSZ__T4NX10HDDEDATA__ULUL` |
| MAIN16.DLL | 595,408 | 57 (56 CODE, 1 DATA) | 416,399 | 17,294 | seg 1:0x0000 | `MAIN16`, `WEP`, **`_SCRIPTMAIN`** |
| UNMAIN16.DLL | 26,530 | 3 (2 CODE, 1 DATA) | 18,321 | 259 | seg 1:0x0000 | `UNMAIN16`, `WEP`, **`_SCRIPTMAIN`** |
| UNLOCK.EXE | 500,736 | 43 (41 CODE, 2 DATA) | 368,360 | 8,909 | seg 1:0x0000 | `UNLOCK`, `SDLOGWINPROC`, `@WNDPROC…`, `@DDECALLBACK…` |

Findings:

- **`_SCRIPTMAIN` is exported by both MAIN16.DLL and UNMAIN16.DLL** (confirmed
  from the resident-name tables). **Mechanism `[VERIFY]`:** HH16's import
  table contains no MAIN16/UNMAIN16 entry — both DLLs are loaded at runtime
  through `KERNEL.95 LOADLIBRARY` (9 sites) / `KERNEL.50 GETPROCADDRESS`
  (31 sites) / `KERNEL.96 FREELIBRARY` (11 sites). That is pcrecomp's
  `GetProcAddress`-hook path (`RecompGame` hook → §6 sidecar seam), not the
  `RECOMP_MODULES[]` auto-run, which applies only to DLLs linked into the
  `ne_link` tree.
- **HH16.EXE and UNLOCK.EXE are near-twins**: same 43-segment layout (seg 1 =
  21,366 B in both; seg 31 = 27,522 vs 27,282; seg 23 = 4,315 vs 4,307);
  imports differ by ~11 ordinals. Whether both hosts can come out of one
  `ne_link.py` run is **`[VERIFY]`** — pcrecomp's documented shape is DLLs
  first, ONE host last.
- **MMSYSTEM is imported** (ordinals 404–408, 411, 412, 607 — `waveOut*` plus
  `607 timeGetTime`). **WinG: absent. VBRUN: absent.** (PLAN §9.2 resolved.)
- **Wall-clock reads exist** — this nuances the old "no wall-clock reads"
  law: `MMSYSTEM.607 timeGetTime` (8 sites), `MMSYSTEM.412
  waveOutGetPosition` (2 sites), and `USER.13 GetTickCount` (10 sites), all
  concentrated in segment 29 (the audio module). The HAL must service them
  **deterministically from the tick counter** (timeGetTime = tick×33 ms;
  waveOutGetPosition = samples played), never from the host clock.
- **HH16 drives `waveOut*` directly** (open → prepareHeader → write → reset,
  seg 29): playback is the HAL's business, not only the SVTTS sidecar's —
  the sidecar feeds `SVNarrate`, the engine plays through its own `waveOut`
  calls.
- `.RF` containers on the disc: **16** (ACTORS1–4, SCENES1–3, SOUND1–5,
  MAIN, ENGINE, UNMAIN, HOLLYWD).

## Import census — the named HAL surface (finite, enumerated)

**249 distinct (module, ordinal) imports** across the tree. This table IS
the HAL TODO list: each row is a function the macOS HAL must implement (or,
for `__AHSHIFT`, a constant it must supply).

Names are **not cosmetic**: pcrecomp's PASCAL purge table is keyed by
`(MODULE, API name)` and `gen_win16_stubs.py` refuses to emit glue for an
import whose purge it cannot derive — so this Wine-spec name map
(`analysis/win16_imports.json`) is a **prerequisite** for the `ne_link`
glue, not decoration. Names resolved from Wine's 16-bit `.spec` files;
`Call sites` = total references across all four modules.

| # | Import | Ord | Name (Wine spec) | Sites |
|---|---|---|---|---|
| 1 | COMMDLG | 1 | GETOPENFILENAME | 3 |
| 2 | COMMDLG | 2 | GETSAVEFILENAME | 2 |
| 3 | COMMDLG | 20 | PRINTDLG | 6 |
| 4 | COMMDLG | 26 | COMMDLGEXTENDEDERROR | 4 |
| 5 | DDEML | 2 | DDEINITIALIZE | 2 |
| 6 | DDEML | 3 | DDEUNINITIALIZE | 2 |
| 7 | DDEML | 16 | DDEGETDATA | 2 |
| 8 | DDEML | 21 | DDECREATESTRINGHANDLE | 4 |
| 9 | DDEML | 22 | DDEFREESTRINGHANDLE | 4 |
| 10 | DDEML | 27 | DDENAMESERVICE | 2 |
| 11 | GDI | 1 | SETBKCOLOR | 6 |
| 12 | GDI | 2 | SETBKMODE | 6 |
| 13 | GDI | 7 | SETSTRETCHBLTMODE | 6 |
| 14 | GDI | 9 | SETTEXTCOLOR | 4 |
| 15 | GDI | 22 | INTERSECTCLIPRECT | 2 |
| 16 | GDI | 28 | ROUNDRECT | 2 |
| 17 | GDI | 32 | OFFSETCLIPRGN | 2 |
| 18 | GDI | 33 | TEXTOUT | 2 |
| 19 | GDI | 34 | BITBLT | 22 |
| 20 | GDI | 35 | STRETCHBLT | 4 |
| 21 | GDI | 38 | ESCAPE | 6 |
| 22 | GDI | 40 | FILLRGN | 2 |
| 23 | GDI | 41 | FRAMERGN | 2 |
| 24 | GDI | 44 | SELECTCLIPRGN | 10 |
| 25 | GDI | 45 | SELECTOBJECT | 58 |
| 26 | GDI | 47 | COMBINERGN | 2 |
| 27 | GDI | 48 | CREATEBITMAP | 24 |
| 28 | GDI | 51 | CREATECOMPATIBLEBITMAP | 8 |
| 29 | GDI | 52 | CREATECOMPATIBLEDC | 18 |
| 30 | GDI | 53 | CREATEDC | 4 |
| 31 | GDI | 57 | CREATEFONTINDIRECT | 6 |
| 32 | GDI | 61 | CREATEPEN | 2 |
| 33 | GDI | 63 | CREATEPOLYGONRGN | 2 |
| 34 | GDI | 64 | CREATERECTRGN | 2 |
| 35 | GDI | 65 | CREATERECTRGNINDIRECT | 4 |
| 36 | GDI | 66 | CREATESOLIDBRUSH | 6 |
| 37 | GDI | 68 | DELETEDC | 12 |
| 38 | GDI | 69 | DELETEOBJECT | 78 |
| 39 | GDI | 72 | EQUALRGN | 2 |
| 40 | GDI | 74 | GETBITMAPBITS | 8 |
| 41 | GDI | 77 | GETCLIPBOX | 2 |
| 42 | GDI | 80 | GETDEVICECAPS | 60 |
| 43 | GDI | 82 | GETOBJECT | 8 |
| 44 | GDI | 87 | GETSTOCKOBJECT | 18 |
| 45 | GDI | 91 | GETTEXTEXTENT | 2 |
| 46 | GDI | 93 | GETTEXTMETRICS | 4 |
| 47 | GDI | 101 | OFFSETRGN | 2 |
| 48 | GDI | 134 | GETRGNBOX | 2 |
| 49 | GDI | 150 | UNREALIZEOBJECT | 2 |
| 50 | GDI | 153 | CREATEIC | 2 |
| 51 | GDI | 161 | PTINREGION | 2 |
| 52 | GDI | 181 | RECTINREGIONOLD | 2 |
| 53 | GDI | 360 | CREATEPALETTE | 10 |
| 54 | GDI | 373 | SETSYSTEMPALETTEUSE | 4 |
| 55 | GDI | 374 | GETSYSTEMPALETTEUSE | 2 |
| 56 | GDI | 375 | GETSYSTEMPALETTEENTRIES | 4 |
| 57 | GDI | 377 | STARTDOC | 2 |
| 58 | GDI | 378 | ENDDOC | 2 |
| 59 | GDI | 379 | STARTPAGE | 2 |
| 60 | GDI | 380 | ENDPAGE | 2 |
| 61 | GDI | 381 | SETABORTPROC | 2 |
| 62 | GDI | 439 | STRETCHDIBITS | 8 |
| 63 | GDI | 440 | SETDIBITS | 2 |
| 64 | GDI | 441 | GETDIBITS | 10 |
| 65 | GDI | 442 | CREATEDIBITMAP | 2 |
| 66 | GDI | 443 | SETDIBITSTODEVICE | 2 |
| 67 | GDI | 473 | GETVIEWPORTORGEX | 8 |
| 68 | GDI | 475 | GETWINDOWORGEX | 6 |
| 69 | GDI | 480 | SETVIEWPORTORGEX | 18 |
| 70 | GDI | 482 | SETWINDOWORGEX | 2 |
| 71 | KERNEL | 4 | LOCALINIT | 2 |
| 72 | KERNEL | 15 | GLOBALALLOC | 28 |
| 73 | KERNEL | 16 | GLOBALREALLOC | 14 |
| 74 | KERNEL | 17 | GLOBALFREE | 39 |
| 75 | KERNEL | 18 | GLOBALLOCK | 65 |
| 76 | KERNEL | 19 | GLOBALUNLOCK | 84 |
| 77 | KERNEL | 20 | GLOBALSIZE | 7 |
| 78 | KERNEL | 21 | GLOBALHANDLE | 18 |
| 79 | KERNEL | 24 | UNLOCKSEGMENT | 2 |
| 80 | KERNEL | 30 | WAITEVENT | 2 |
| 81 | KERNEL | 36 | GETCURRENTTASK | 6 |
| 82 | KERNEL | 47 | GETMODULEHANDLE | 5 |
| 83 | KERNEL | 48 | GETMODULEUSAGE | 4 |
| 84 | KERNEL | 49 | GETMODULEFILENAME | 8 |
| 85 | KERNEL | 50 | GETPROCADDRESS | 31 |
| 86 | KERNEL | 51 | MAKEPROCINSTANCE | 3 |
| 87 | KERNEL | 52 | FREEPROCINSTANCE | 3 |
| 88 | KERNEL | 55 | CATCH | 2 |
| 89 | KERNEL | 56 | THROW | 2 |
| 90 | KERNEL | 58 | GETPROFILESTRING | 4 |
| 91 | KERNEL | 60 | FINDRESOURCE | 2 |
| 92 | KERNEL | 61 | LOADRESOURCE | 2 |
| 93 | KERNEL | 62 | LOCKRESOURCE | 2 |
| 94 | KERNEL | 63 | FREERESOURCE | 2 |
| 95 | KERNEL | 65 | SIZEOFRESOURCE | 2 |
| 96 | KERNEL | 74 | OPENFILE | 12 |
| 97 | KERNEL | 81 | _LCLOSE | 8 |
| 98 | KERNEL | 82 | _LREAD | 8 |
| 99 | KERNEL | 83 | _LCREAT | 2 |
| 100 | KERNEL | 84 | _LLSEEK | 18 |
| 101 | KERNEL | 85 | _LOPEN | 2 |
| 102 | KERNEL | 86 | _LWRITE | 6 |
| 103 | KERNEL | 88 | LSTRCPY | 6 |
| 104 | KERNEL | 91 | INITTASK | 2 |
| 105 | KERNEL | 95 | LOADLIBRARY | 9 |
| 106 | KERNEL | 96 | FREELIBRARY | 11 |
| 107 | KERNEL | 97 | GETTEMPFILENAME | 2 |
| 108 | KERNEL | 107 | SETERRORMODE | 8 |
| 109 | KERNEL | 113 | __AHSHIFT (data) | 250 |
| 110 | KERNEL | 127 | GETPRIVATEPROFILEINT | 2 |
| 111 | KERNEL | 128 | GETPRIVATEPROFILESTRING | 7 |
| 112 | KERNEL | 129 | WRITEPRIVATEPROFILESTRING | 5 |
| 113 | KERNEL | 131 | GETDOSENVIRONMENT | 2 |
| 114 | KERNEL | 132 | GETWINFLAGS | 4 |
| 115 | KERNEL | 137 | FATALAPPEXIT | 9 |
| 116 | KERNEL | 166 | WINEXEC | 2 |
| 117 | KERNEL | 169 | GETFREESPACE | 6 |
| 118 | KERNEL | 199 | SETHANDLECOUNT | 1 |
| 119 | KERNEL | 203 | DEBUGBREAK | 2 |
| 120 | KERNEL | 335 | ISBADWRITEPTR | 4 |
| 121 | KERNEL | 346 | ISBADHUGEREADPTR | 4 |
| 122 | KERNEL | 348 | HMEMCPY | 6 |
| 123 | KERNEL | 349 | _HREAD | 2 |
| 124 | KERNEL | 350 | _HWRITE | 2 |
| 125 | MMSYSTEM | 404 | WAVEOUTOPEN | 4 |
| 126 | MMSYSTEM | 405 | WAVEOUTCLOSE | 4 |
| 127 | MMSYSTEM | 406 | WAVEOUTPREPAREHEADER | 4 |
| 128 | MMSYSTEM | 407 | WAVEOUTUNPREPAREHEADER | 8 |
| 129 | MMSYSTEM | 408 | WAVEOUTWRITE | 4 |
| 130 | MMSYSTEM | 411 | WAVEOUTRESET | 4 |
| 131 | MMSYSTEM | 412 | WAVEOUTGETPOSITION | 2 |
| 132 | MMSYSTEM | 607 | TIMEGETTIME | 8 |
| 133 | USER | 1 | MESSAGEBOX | 33 |
| 134 | USER | 5 | INITAPP | 2 |
| 135 | USER | 6 | POSTQUITMESSAGE | 2 |
| 136 | USER | 10 | SETTIMER | 5 |
| 137 | USER | 12 | KILLTIMER | 6 |
| 138 | USER | 13 | GETTICKCOUNT | 10 |
| 139 | USER | 17 | GETCURSORPOS | 2 |
| 140 | USER | 18 | SETCAPTURE | 2 |
| 141 | USER | 19 | RELEASECAPTURE | 4 |
| 142 | USER | 22 | SETFOCUS | 8 |
| 143 | USER | 23 | GETFOCUS | 2 |
| 144 | USER | 28 | CLIENTTOSCREEN | 12 |
| 145 | USER | 29 | SCREENTOCLIENT | 4 |
| 146 | USER | 32 | GETWINDOWRECT | 12 |
| 147 | USER | 33 | GETCLIENTRECT | 6 |
| 148 | USER | 34 | ENABLEWINDOW | 14 |
| 149 | USER | 35 | ISWINDOWENABLED | 4 |
| 150 | USER | 36 | GETWINDOWTEXT | 2 |
| 151 | USER | 37 | SETWINDOWTEXT | 10 |
| 152 | USER | 39 | BEGINPAINT | 4 |
| 153 | USER | 40 | ENDPAINT | 4 |
| 154 | USER | 41 | CREATEWINDOW | 23 |
| 155 | USER | 42 | SHOWWINDOW | 40 |
| 156 | USER | 45 | BRINGWINDOWTOTOP | 2 |
| 157 | USER | 46 | GETPARENT | 4 |
| 158 | USER | 47 | ISWINDOW | 1 |
| 159 | USER | 50 | FINDWINDOW | 8 |
| 160 | USER | 53 | DESTROYWINDOW | 17 |
| 161 | USER | 56 | MOVEWINDOW | 2 |
| 162 | USER | 57 | REGISTERCLASS | 5 |
| 163 | USER | 59 | SETACTIVEWINDOW | 4 |
| 164 | USER | 60 | GETACTIVEWINDOW | 14 |
| 165 | USER | 62 | SETSCROLLPOS | 2 |
| 166 | USER | 63 | GETSCROLLPOS | 2 |
| 167 | USER | 64 | SETSCROLLRANGE | 2 |
| 168 | USER | 65 | GETSCROLLRANGE | 2 |
| 169 | USER | 66 | GETDC | 32 |
| 170 | USER | 68 | RELEASEDC | 36 |
| 171 | USER | 69 | SETCURSOR | 26 |
| 172 | USER | 71 | SHOWCURSOR | 4 |
| 173 | USER | 72 | SETRECT | 4 |
| 174 | USER | 75 | ISRECTEMPTY | 6 |
| 175 | USER | 79 | INTERSECTRECT | 2 |
| 176 | USER | 81 | FILLRECT | 2 |
| 177 | USER | 82 | INVERTRECT | 2 |
| 178 | USER | 87 | DIALOGBOX | 1 |
| 179 | USER | 88 | ENDDIALOG | 2 |
| 180 | USER | 89 | CREATEDIALOG | 2 |
| 181 | USER | 90 | ISDIALOGMESSAGE | 6 |
| 182 | USER | 91 | GETDLGITEM | 2 |
| 183 | USER | 92 | SETDLGITEMTEXT | 15 |
| 184 | USER | 93 | GETDLGITEMTEXT | 2 |
| 185 | USER | 104 | MESSAGEBEEP | 2 |
| 186 | USER | 106 | GETKEYSTATE | 2 |
| 187 | USER | 107 | DEFWINDOWPROC | 9 |
| 188 | USER | 108 | GETMESSAGE | 2 |
| 189 | USER | 109 | PEEKMESSAGE | 27 |
| 190 | USER | 110 | POSTMESSAGE | 12 |
| 191 | USER | 111 | SENDMESSAGE | 101 |
| 192 | USER | 112 | WAITMESSAGE | 2 |
| 193 | USER | 113 | TRANSLATEMESSAGE | 16 |
| 194 | USER | 114 | DISPATCHMESSAGE | 17 |
| 195 | USER | 116 | POSTAPPMESSAGE | 2 |
| 196 | USER | 118 | REGISTERWINDOWMESSAGE | 6 |
| 197 | USER | 119 | GETMESSAGEPOS | 2 |
| 198 | USER | 120 | GETMESSAGETIME | 2 |
| 199 | USER | 124 | UPDATEWINDOW | 6 |
| 200 | USER | 125 | INVALIDATERECT | 6 |
| 201 | USER | 127 | VALIDATERECT | 2 |
| 202 | USER | 133 | GETWINDOWWORD | 4 |
| 203 | USER | 135 | GETWINDOWLONG | 6 |
| 204 | USER | 136 | SETWINDOWLONG | 4 |
| 205 | USER | 137 | OPENCLIPBOARD | 7 |
| 206 | USER | 138 | CLOSECLIPBOARD | 9 |
| 207 | USER | 139 | EMPTYCLIPBOARD | 3 |
| 208 | USER | 140 | GETCLIPBOARDOWNER | 2 |
| 209 | USER | 141 | SETCLIPBOARDDATA | 4 |
| 210 | USER | 142 | GETCLIPBOARDDATA | 4 |
| 211 | USER | 150 | LOADMENU | 2 |
| 212 | USER | 151 | CREATEMENU | 2 |
| 213 | USER | 152 | DESTROYMENU | 2 |
| 214 | USER | 154 | CHECKMENUITEM | 2 |
| 215 | USER | 155 | ENABLEMENUITEM | 2 |
| 216 | USER | 157 | GETMENU | 16 |
| 217 | USER | 158 | SETMENU | 2 |
| 218 | USER | 159 | GETSUBMENU | 6 |
| 219 | USER | 160 | DRAWMENUBAR | 3 |
| 220 | USER | 171 | WINHELP | 1 |
| 221 | USER | 173 | LOADCURSOR | 30 |
| 222 | USER | 174 | LOADICON | 2 |
| 223 | USER | 177 | LOADACCELERATORS | 2 |
| 224 | USER | 178 | TRANSLATEACCELERATOR | 2 |
| 225 | USER | 179 | GETSYSTEMMETRICS | 46 |
| 226 | USER | 186 | SWAPMOUSEBUTTON | 4 |
| 227 | USER | 193 | ISCLIPBOARDFORMATAVAILABLE | 2 |
| 228 | USER | 221 | SCROLLDC | 2 |
| 229 | USER | 222 | GETKEYBOARDSTATE | 2 |
| 230 | USER | 225 | ENUMTASKWINDOWS | 4 |
| 231 | USER | 232 | SETWINDOWPOS | 10 |
| 232 | USER | 249 | GETASYNCKEYSTATE | 2 |
| 233 | USER | 262 | GETWINDOW | 2 |
| 234 | USER | 263 | GETMENUITEMCOUNT | 8 |
| 235 | USER | 266 | SETMESSAGEQUEUE | 2 |
| 236 | USER | 268 | GLOBALADDATOM | 3 |
| 237 | USER | 269 | GLOBALDELETEATOM | 5 |
| 238 | USER | 271 | GLOBALGETATOMNAME | 3 |
| 239 | USER | 282 | SELECTPALETTE | 52 |
| 240 | USER | 283 | REALIZEPALETTE | 40 |
| 241 | USER | 286 | GETDESKTOPWINDOW | 2 |
| 242 | USER | 371 | SETWINDOWPLACEMENT | 2 |
| 243 | USER | 403 | UNREGISTERCLASS | 1 |
| 244 | USER | 410 | INSERTMENU | 2 |
| 245 | USER | 411 | APPENDMENU | 2 |
| 246 | USER | 420 | _WSPRINTF | 21 |
| 247 | USER | 452 | CREATEWINDOWEX | 2 |
| 248 | USER | 466 | DRAWFOCUSRECT | 2 |
| 249 | WIN87EM | 1 | __FPMATH | 18 |

### Reading the table (what the HAL actually is)

- **`KERNEL.113 __AHSHIFT` (250 sites)** is not a function: it is a data
  equate the Borland RTL reads for huge-pointer normalization (pcrecomp's
  `win16.py` special-cases it and `gen_win16_stubs.py` treats `__AHSHIFT`/
  `__AHINCR` as OFFSET16-relocation-only data). The runtime supplies the
  constant; nothing to shim.
- **The dynamic-load seam is name-verified**: `KERNEL.50 GETPROCADDRESS`
  (31) + `KERNEL.95 LOADLIBRARY` (9) + `KERNEL.96 FREELIBRARY` (11) — this
  is how the engine loads `SVTTS`/`SVTRAN` at runtime (they are absent from
  every import table), and it is exactly pcrecomp's `RecompGame`
  `GetProcAddress` hook → the §6 RustVoiceTTS sidecar.
- **INI mapping**: `KERNEL.127/128/129 GetPrivateProfileInt/String/
  WritePrivateProfileString` → `prefs.ini` / `engine.ini` (the `softvoice`,
  `maxdelay`, `SVSyncMessages` keys) need a native INI reader in the HAL.
- **Palette law confirmed at the import level**: `USER.282 SELECTPALETTE`
  (52) + `USER.283 REALIZEPALETTE` (40) + `GDI.360 CREATEPALETTE` (10) +
  `GDI.375 GETSYSTEMPALETTEENTRIES` (4) — the `clut 999` realization path.
- **Playback**: `MMSYSTEM.404–412 waveOut*` driven directly by HH16 seg 29 —
  HAL implements `waveOut` → CoreAudio.
- **`USER.111 SENDMESSAGE` (101) + `USER.109 PEEKMESSAGE` (27) +
  `USER.114 DISPATCHMESSAGE` (17)** — the message loop/dialog manager is the
  biggest single USER cluster, as the risk register predicts.
- `WIN87EM` (`__FPMATH`) is imported by **three of the four modules** (not
  UNMAIN16). With a host FPU, `ne_lift`'s x87 handling should make it a
  no-op relay. `[VERIFY]` at Stage 2.

## Reproduce

```sh
PC=/Users/mitch/Developer/forge.mitch.science/pcrecomp   # pinned fork
for m in HH16.EXE MAIN16.DLL UNMAIN16.DLL UNLOCK.EXE; do
  python3 $PC/tools/ne/ne_parse.py  "iso_extract/$m" > work/ne/$m.parse.txt
  python3 $PC/tools/ne/ne_xref.py   "iso_extract/$m" --imports > work/ne/$m.imports.txt
  python3 $PC/tools/ne/ne_codemap.py "iso_extract/$m" work/ne/$m.codemap.json
done
# ordinal-name map (committed at analysis/win16_imports.json):
python3 $PC/tools/ne/wine_spec_to_json.py -o work/win16_imports_wine.json
cp work/win16_imports_wine.json analysis/win16_imports.json
```
