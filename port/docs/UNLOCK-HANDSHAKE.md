# The unlock handshake & the prefs.ini law (evidence round 2026-11-06)

Owner question this round: how do HH16.EXE and UNLOCK.EXE cooperate —
what does "unlocked" mean on disk, and what governs the opening
activity? All citations below are byte addresses in the shipped ISO
binaries or src2 census files; no law here is inferred beyond the
`[INFERENCE]` tags.

## 1. prefs.ini — the CD's entry point (HH16 + UNLOCK both read it)

HH16.EXE refuses to start without it:

- error string `iso_extract/HH16.EXE`: *"this application could not
  find the "prefs.ini" file, or the "Name" entry in the "prefs.ini"
  file is missing…"* (also present in UNLOCK.EXE @ 0x6fa54+).
- a second error: *"Sorry, a file needed for the opening activity is
  missing, or the "Main Activity" entry in the "prefs.ini" file is
  missing or incorrect…"* (UNLOCK.EXE 0x6fab8; same string in HH16).

Keys (byte-cited in src2 census):
- `Name` / `Error` — WM005BE.CPP, DGROUP 0x35B5 / 0x35BA (HH16 ord 35).
- `Main Activity` / `WINR` / `Min Memory` — SCN0035.CPP anchors
  (HH16 ord-43 DGROUP block 2 neighborhood; same strings in UNLOCK).
- `GetPrefId` / "Unable to create or open pref file" (UNLOCK.EXE
  0x6fa81/0x6fa5e) — the prefs accessor creates the file if absent.

`prefs.ini` is NOT on the ISO root (`iso_extract/` census: only RFs +
3 EXEs/DLLs) — the installer writes it [INFERENCE: installer media
not in corpus; both binaries treat absence as fatal].

## 2. The MOVI band parser (documented from strings; no data shipped)

Both HH16.EXE (@0x72004) and UNLOCK.EXE (@0x6f8f0) carry a banded
movie parser:

- state machine token: `HEADWAVEKEYFBMAPSTOP` (HH16 0x71e56-area,
  UNLOCK 0x45d22) — band order HEAD → WAVE → KEYF → BMAP → STOP.
- errors: "Error in MOVIStart: First band is not HEADer." / "Couldn't
  allocate MOVIHdr." / "Couldn't get movi resource." / "Error in
  'MOVI' file: Unknown band type." / "got WAVE|BMAP|KEYF band before
  HEADer" / "MOVI version mismatch" / "MOVI rev mismatch".
- method-ish names near the cluster: `iHEADt`, `iBMAPu`, `iKEYFuL`,
  `fhKEYF`, `fhBMAP`, `fhFlag` (file handles + instance methods).

A full-ISO scan (every resource of every RF, any alignment) found
ZERO payloads containing HEAD+STOP or KEYF+BMAP co-resident: **no
MOVI file ships on this CD**. The intro on this CD is the MAIN.RF cel
sequence (cel 9 splash + cels 20–75 credits roll; see
hwh-app/examples/intro.rs) — the MOVI parser serves a format whose
data arrives another way [INFERENCE: installer/other media].

## 3. What UNLOCK actually unlocks (the BLTd 951 text)

The main dialog's own words (UNMAIN.RF BLTd 951, decoded law in
hwh-app/examples/unlock.rs): unlocking exists to *"integrate
characters and settings from Hollywood, the award-winning original"*
— i.e. the paid key (1-800-918-TRIX) enables importing the ORIGINAL
Hollywood game's actors/scenes into Hollywood High. The typed key is
validated against the displayed "secret code" [INFERENCE: validation
math lives in UNLOCK.EXE's non-twin segments — ords below 95% twin
equality: 2, 4, 5, 6, 16, 17, 21, 23, 24, 29, 31, 35, 39, 43 per
src2/target/twin-map.md — not yet reconstructed].

## 4. Not the unlock marker

HOLLYWD.RF's `Flag` resource (id 1, name "Show Menu Bar", 0 bytes) is
the Mac menu-bar visibility flag, NOT an unlock marker. No `Flag`
resource carries unlock state.

## 5. The MOVI band machine located (disassembly round 2026-11-06)

UNLOCK.EXE's NE parsed directly (43 segments; imports: COMMDLG,
DDEML, GDI, KERNEL, MMSYSTEM, USER, WIN87EM). The band parser lives
in **segment 24** (8,103 B) — the tag compares are 32-bit immediates:

| seg 24 off | instruction |
|---|---|
| +0x1629 | `cmp dword [0x69cc], 'HEAD'` |
| +0x2d3  | `cmp dword [0x69cc], 'KEYF'` |
| +0x2e2/+0x8c8/+0x8dd | `cmp dword [0x69cc], 'BMAP'` |
| +0xaa   | `cmp dword [0x69cc], 'STOP'` |
| +0x6b/+0x149 | `cmp dword [0x69b0], 'BMAP'` |

The KEYF/BMAP handler (disassembled at +0x2d3..+0x32e): a BMAP band
increments a frame counter (`inc word [es:bx]`); the handler reads a
32-bit tick (relocated far call), packs it via `shl eax,16 / shrd`,
subtracts the band-start tick, and tracks the MAX per-band elapsed
at `[0x69e0]` — the movie player measures per-band wall time (a
playback-pacing law, evidence-grade for any future MOVI file).
`[0x69cc]` = the current tag field, `[0x69b0]` = the HEAD record's
tag/size shadow. Segment 39 (2,879 B) = a WNDPROC dispatcher
(WM_CREATE 1 / WM_DESTROY 2 / WM_CLOSE 0x10 / WM_ACTIVATE 0x1c,
with two `push 999` (0x3e7) resource-id sites at +0x8cc/+0xb2d).

The KEY-VALIDATION math itself is NOT yet located: seg 25 (the
fhFlag owner) carries no strings beyond RTTI fragments, and the
dialog flow hides behind relocation-patched far calls
(`9A FF FF 00 00` placeholders — 278 records in seg 5 alone).
Resolving the NE relocation chains to annotate those calls is the
derisked next step.

## 6. The screen-object system & the key field (disassembly round 2, 2026-11-06)

Relocation law cracked (record = `[stype][flags][srcoff u16][tseg][d2][toff u16]`,
placed after each segment's code; srcoff points at the 4-byte far
operand, one past the `9A`). Every far call in UNLOCK.EXE now resolves.

**Seg 39 = the unlock window's WNDPROC** (+0x832): a private message
(`cmp si,[0x345e]`) whose wParam dispatches `sub bx,0x3e7; cmp bx,9;
ja` — **commands 999..1008**: a 10-entry jump table at +0x973.
999 = init (calls seg17+0x4e9); 1001 forwards 999+lParam; 1007/1008
read a struct at lParam+8 and call the seg-17 screen dispatchers.
Message map: WM_CREATE→+0x20e (startup: `CreateWindow` at seg4+0x7f,
fonts at seg4+0x5f, a 0x2000 alloc, then a 20-entry callback table
at [0x84a8..0x84ea]); WM_CLOSE/WM_DESTROY→teardown (+0x449); the
[0x346e+2*n] table at +0x814 is a per-command data map.

**Seg 17 = the screen-object system**: NINE screen objects (index
0..8, `cmp si,8 jl`) in 7-byte records at DGROUP 0x596e —
`{far ptr vtbl(4) | word sel | byte flag72 | byte active73 | byte
visible74}` — dispatched through vtable slots (+0x0c,+0x10,+0x1c,
+0x20,+0x28,+0x2c,+0x38,+0x40,+0x5c,+0x60,+0x64,+0x6c,+0x70,+0x74).
activate/deactivate (+0x16ae/+0x1708) call slot +0x5c/+0x60 and set
the active flag; show/hide (+0x1762/+0x17bb) gate on flag72 and
seg21+0x2a4. **Nine screens = BLTd 1000..1008** (the cel-id screen
templates) — the object table IS the screen list. Custom scroller
classes at the tail: "CNativ(e)Scroll…", "CCustom Scroll…",
"CGeneScro…", "CScroScr…" (scrollbar vtable names).

**The key field law** (seg 17 +0x856): len(key)+len(code) capped at
**8 chars** — overflow truncates the KEY so key+code ≤ 8, NUL-
terminated. The content list at +0x7a6: up to **20 items** × 6 bytes
at DGROUP 0x5850 (count [0xc64], `cmp 0x14`), each compared via
seg11+0x1d9c — the importable Hollywood-content registry.

## 7. The spoken unlock + the .wmo law (disassembly round 3, 2026-11-06)

Two finds from the DGROUP strings:

**UNLOCK.EXE SPEAKS.** The startup path dynamically loads the
Theatrix speech stack: `SVTTS.dll` + `SVTRAN.dll`, resolved by name —
`SVOpenSpeech@20, SVCloseSpeech@4, SVAbort@4, SVTextToPhon@24,
SVNarrate@20, SVGetErrorText@12, SVPause@4, SVResume@4, SVSetRate@8,
SVSetPitch@8, SVSetF0Perturb@8, SVSetF0Range@8, SVSetAVBias@8,
SVSetVowelFactor@8, SVSetPersonality@8, SVSetVoicingMode@8,
SVSetF0Style@8` (DGROUP 0x34f0..0x35de; the "20-entry table" at
[0x84a8..] is these GetProcAddress handles). Config keys read:
`.engine.ini` sections `softvoice` / `maxdelay` (plus `SVSyncMessages`
at 0x34ac). This is the SAME SVTTS the port reimplements in
rustvoicetts — cross-validated end to end, and the unlock dialogs
are voiced.

**The movie extension is `.wmo`.** The extension picker (seg 17
+0x815): type 1 → `.dll`, type 2 → `.rf`, else → `.wmo` (DGROUP
0xc6e/0xc72/0xc7b). The MOVI band parser (§5) therefore loads
`*.wmo` files — which do not exist on this CD (the full-ISO scan
stood): they ship with other Theatrix products [INFERENCE]. Also in
the cluster: 'Alternate Directory', 'GetPopupId returned invalid
id', 'DisposeGamePopup' (the popup manager's strings).

The screen-object table itself is BSS — filled at runtime via
`registerScreen(index, farVtbl, flag, active)` (seg 17 +0x112c:
writes [0x596e]=dx:ax, [0x5972]=flag, [0x5973]=active, then
activate-if-flag); the first free slot scan at +0x10e5. The
registering callers resolve through the runtime vtables, so the
per-screen classes' code addresses are the next chain to pull.

## 8. The screen classes live in segment 16 (disassembly round 4)

Seg 16 (747 relocations — the densest) holds the screen-class layer:
349 PAIRED fixups (stype 2 = offset word + stype 5 = segment word,
e.g. +0xbb2/+0xbb9 → seg17+0x12e7) build far method pointers at
runtime — the vtables the registerScreen factory installs. The 39
seg16→seg17 pointer targets are the screen methods (0x9b9, 0xde4,
0xeaf, 0xf71, 0x11cc, 0x1210 factory, 0x12e7, 0x13ee, 0x1525,
0x161c, 0x1674, 0x1762, 0x17bb, 0x18cf, 0x1928, 0x1986, 0x19e0,
0x1a51, 0x1aa7, 0x1b02). The inbound call graph into seg 17 (13
segments; seg 16 with 39, seg 23 with 13, seg 34 with 11, seg 39
the WNDPROC's three) maps the whole UI spine. The key-validation
method sits one hop out: annotate seg 16 fully, match its vtable
construction order against the BLTd 1000..1008 screen list, and the
OK-click handler for the CODE screen is the arithmetic to read.

## 9. The dispatch table into seg 5 + the ANIM band (disassembly round 5)

Seg 16's "vtable" block (+0x394..+0x61e, 7-byte stride — the same
shape as the screen-object records) builds far pointers into **seg
5** (the 33.57%-twin = most UNLOCK-unique segment) and seg 31: the
UI's dispatch table. Seg 5 opens with list-manager code (14-byte
records: count, id@+2, name@+4, far-ptr@+0xc; max 100 entries with
an error string at DGROUP 0xa06) — the content/window registry
manager. At seg5+0x6a4: `mov dword [es:bx+8],'ANIM'` — seg 5 BUILDS
**ANIM band records**: a sixth band type alongside the MOVI five
(HEAD/WAVE/KEYF/BMAP/STOP). The key-validation method is one of the
seg-5 targets in the seg-16 table (0x13f3, 0x62a, 0x21e2, 0x1c5d,
0x1c9a, 0x1cfb, 0x1d5c, 0x1da7, 0x1df2, 0x1e20, 0x1e5b, 0x1eb5,
0x1ee9, 0x7bc..0x0b71 window, 0x5b8..0x60d window, 0x1f14..0x201d
window); the next pass matches the table's construction order to
the screen ids and reads the CODE screen's OK handler directly.

## 10. The loader-patched method table (disassembly round 6)

Seg 16 +0x36d..+0x41c = the class CONSTRUCTOR: sixteen 4-byte far
method slots initialized `FFFF:0000` (null), then the loader patches
SPECIFIC slot immediates — the stype-2/stype-5 fixup pairs target
the `mov [es:bx+slot], imm` immediates themselves, so the file's
placeholder `0000`s become the seg-5 method offsets at load time.
This is why no static vtable exists in DGROUP: the classes are
entirely runtime-constructed with loader-injected methods.

Seg 5 sampled: +0x62a = the ANIM-band constructor (0x44-byte object,
'ANIM' tag at +8, head-insert into the [0x4d30] list, error strings
DGROUP 0x9da/0x9f7); +0x21e2 = the ACTIVATION dispatcher (singleton
checks against [0x8d0] and [0x4d3a], per-object handlers at +0xb71
and +0x7bc, sets the object's active flag at +0x2d). The OK/key
handler is downstream of the 0xb71/0x7bc pair — the next focused
pass reads those two with the object layout in hand.

## 11. The import map — the original's complete API surface (round 7)

Relocation flags law completed: bit 0 = IMPORT (data1 = module
index, tail = ordinal; tail 0 = by-name). The full import census
across all 43 segments (see the readout): KERNEL by-ordinal — the
local-allocator cluster 15–21, globals 95/96, module 50, file
47–49, and **132 = GetPrivateProfileString** (the prefs.ini read,
API-level confirmation of §1); MMSYSTEM imported overwhelmingly
by-name (244 sites); GDI/USER mixed. The DIALOG LAYER resolves
positionally: **seg 34** (USER!111 field-getter ×50, EndDialog ×12,
GetDlgItemInt/Text-class 135/136) and **seg 38** (USER!179 ×14 =
the text-drawing API, 157/232 text metrics, 32/33 BeginPaint/
EndPaint clusters) — seg 34's OK handler is where the key check
lives, now cleanly scoped as the final read.

## 12. The keygen law — CLOSED (in-repo, VM-verified)

The key-validation arithmetic is NOT in UNLOCK.EXE at all: **UNLOCK
is the DDE launcher** — the registration dialog and the math live in
**MAIN16.DLL segment 51** (dialog handler at 0x0E8C). The complete
law is reversed and end-to-end verified in `keygen/` (keygen.py +
KEYGEN.md; the earlier session's VM run: challenge "C K G 3" → key
"G F G D" → OK → philned.hhi opened with no refusal):

1. Alphabet `2BCD3FGH4JKLMN5PQRST67W8YZ` (no vowels, no 0/1/9);
2. Decode the 4-char challenge (first char = LEAST significant) to
   a 32-bit int (seg51+0x1215);
3. Hash: `i = n % 20; r = (tbl[i].mult * n) / tbl[i].div; r &=
   0xFFFF` — x86 signed imul/idiv semantics (seg51+0x10C2; the 20-
   entry mult/div table at data 0x3674);
4. Encode the 16-bit result as 3 chars (seg51+0x114D).

The rediscovery trail (this doc's §5–§11) independently re-cracked
the same NE relocation technique the keygen work used, and mapped
UNLOCK's screen/dialog/speech systems — the port obligation set
below stands; the keygen itself needs no further work.

## 13. Port obligations (what we should mirror)

- `prefs.ini` with `Name` (owner name shown where the original shows
  it) and `Main Activity` (the .hhi loaded by the intro flow) —
  absence = the original's error dialog, not a crash.
- The intro (splash + credits) is NOT a MOVI on this CD — keep the
  cel-sequence renderer as the law; its pacing stays [VERIFY] until a
  timed capture of the original exists (goldencap sessions all start
  post-intro).
