# Speech protocol law — HH16.EXE ↔ SoftVoice (SVTTS.DLL + SVTRAN.DLL)

Evidence-only record of how the original Windows 95 Hollywood High talks to
the SoftVoice speech DLLs, and what the DLLs post back. Every statement cites
the binary and address it was read from. Nothing here is tuned.

Reading tools (untracked, `work/`): `svdis.py DLL --info --exports`,
`--relocs [SEG]`, `--seg N --start 0x.. --end 0x..` (annotated 16-bit listing,
import names resolved through `analysis/win16_imports.json`), `fnrange.py`
and `fndump.py` (lifted-C block dumps from `work/recomp/src/segNNN.c`).

## 1. Binaries

| file | SHA-256 | NE | role |
|---|---|---|---|
| `svtts.dll` | `7c3d3c3f0a12…4be` | linker 5.3c, 4 segments, autodata seg 4, 30 ordinals | synthesizer, streamer, notifications |
| `svtran.dll` | `d5b4cd3dcb16…8bc` | linker 5.3c, 31 segments, autodata seg 31, 5 ordinals | text → phoneme records |

svtts.dll imports KERNEL, USER, MMSYSTEM, SVTRAN; svtran.dll imports KERNEL
and SVTTS (ordinal 27 only). Module layout in these files (verified against
the bytes, `work/svdis.py` header): segment table at NE+0x22, resident names
+0x24, module-ref table +0x28, imported names +0x2A, non-resident names
+0x2C (DWORD from file start), alignment shift +0x32. Relocation records are
`u16 count` then 8-byte `[src_type, flags, site, module|seg, value]`, chained
through the segment image (word at each site = next site, `0xFFFF` ends) —
the same layout the lifter's `ne_parse.py` reads.

## 2. The 17 exports HH16 resolves — and their true argument sizes

HH16's speech glue is its own segment (lift `seg099`, Ghidra `FUN_1130_*`).
`SpeechInit` (`seg099_022D`) loads `SVTTS.dll` / `SVTRAN.dll`, allocates an
0x2000-byte buffer, and resolves 17 names by `GetProcAddress` into a slot
table at `ds:0x8DC0` (resolver `seg099_00AA` tries SVTTS then SVTRAN).

**The `@N` decoration is `4 × parameter count`, not a stack size.** Proof is
HH16's own call sites: bytes pushed per call, with no caller cleanup after.

| slot | name (as HH16 asks) | HH16 pushes | root DLL `retf` |
|---|---|---|---|
| 0x8DC0 | `SVOpenSpeech@20` | **16** | 16 |
| 0x8DC4 | `SVCloseSpeech@4` | **2** | 2 |
| 0x8DC8 | `SVAbort@4` | **2** | 2 |
| 0x8DCC | `SVPause@4` | **2** | 2 |
| 0x8DD0 | `SVResume@4` | **2** | 2 |
| 0x8DD4 | `SVTextToPhon@24` (SVTRAN.2) | **20** | — |
| 0x8DD8 | `SVNarrate@20` | **16** | 16 (`svtts 1:2574`) |
| 0x8DDC | `SVGetErrorText@12` | **10** | 10 |
| 0x8DE0…0x8E00 | nine `SVSet*@8` | **4** each | 4 each |

So the repo-root DLLs are the same generation HH16 expects. There is no
"version delta": the earlier reading (root footprints smaller than the
game's `@N`) compared a stack size against a parameter count.

Signatures, in HH16's argument order:

```
WORD SVTextToPhon(DWORD 0, DWORD language, LPSTR buf, DWORD 0x2000, LPSTR text)  ; SVTRAN.2
WORD SVNarrate(DWORD 0, DWORD flags, HWND hwnd, LPSTR buf, HANDLE hVoice)  ; HH16 passes flags = 8 or 0x18
WORD SVGetErrorText(DWORD err, LPSTR buf, WORD size)
WORD SVSetX(HANDLE hVoice, WORD value) × 9
WORD SVAbort / SVPause / SVResume / SVCloseSpeech(HANDLE hVoice)
```

Return: 0 = success; non-zero = error code, which HH16 shows through
`SVGetErrorText` in a MessageBox (`"Speech: svOpen"`, `"Speech: svText2Phon"`,
`"Speech: svPlaySpeech"`). Those strings are behavior.

The nine setters and the voice-struct bytes HH16 reads for them
(`seg099_0621`, voice struct `es:bx`):

| export | source field |
|---|---|
| SVSetPersonality | `+0x26` |
| SVSetRate | `+0x10` |
| SVSetPitch | `+0x14` |
| SVSetF0Range | `+0x1C` |
| SVSetF0Perturb | `+0x1E` |
| SVSetAVBias | `+0x20` |
| SVSetVowelFactor | `+0x22` |
| SVSetVoicingMode | `+0x28` |
| SVSetF0Style | `+0x2C` |

The DLL's setter domains and voice slots. Every setter validates its handle
first (`0x1B61`) and answers `0x1B62` without storing when the value is out
of range; HH16 never reads a setter's return value.

| export | domain | voice slot | address |
|---|---|---|---|
| SVSetPersonality | 0..0x13 | loads the parameter block | `svtts 1:cdf4` |
| SVSetRate | 20..500 | `+0xB4` | `1:cb0c` |
| SVSetPitch | 10..2000 | `+0xB2` | `1:cb52` |
| SVSetF0Range | 0..500 | `+0xC0` | `1:cc9a` |
| SVSetF0Perturb | 0..500 | `+0xC2` | `1:cc58` |
| SVSetAVBias | unchecked | `+0xD6` | `1:ccdc` |
| SVSetVowelFactor | unchecked | `+0xD0` | `1:cd7e` |
| SVSetVoicingMode | 0..2 | `+0xBA` | `1:cdb4` |
| SVSetF0Style | 0..4 | `+0xBE` | `1:cc18` |

`SVSetPersonality(i)` loads row `i` (stride 0x48 at DGROUP `0x25B0`) into a
106-byte block at `voice+0xAE` (`1:c580`): block word 0 is a name pointer,
block word 2 is the row's word 1, and from block word 3 on the words line
up. The slots above are therefore row words 1 (pitch), 3 (rate), 5, 6
(voicing), 8 (F0 style), 9 (F0 range), 10 (F0 perturb), 17 (vowel) and 20
(AV bias) — exactly the crate's `params[0]`, `[2]`, `[4]`, `[5]`, `[7]`,
`[8]`, `[9]`, `[16]`, `[20]`. Its row indexing matches the shipped engine.

Error texts (`SVGETERRORTEXT`, `svtts 1:ce90`): `code - 0x1B58` indexes 23
far pointers at DGROUP `0x31EE`. Any other non-zero code reads the last
row and the call itself returns `0x1B62`.

| code | text |
|---|---|
| 0x1B58 | No error |
| 0x1B59 | Phoneme code error |
| 0x1B5A | Can't allocate necessary memory |
| 0x1B5B | Internal Error - Can't allocate COEF memory |
| 0x1B5C | Internal Error - Can't allocate waveform header |
| 0x1B5D | Internal Error - Can't allocate waveform data block |
| 0x1B5E | Internal Error - Can't lock memory block |
| 0x1B5F | Internal Error - waveOutPrepareHeader error |
| 0x1B60 | Internal Error - waveOutWrite error |
| 0x1B61 | Invalid speech engine handle |
| 0x1B62 | Parameter out of range |
| 0x1B63 | No waveOut devices installed |
| 0x1B64 | Audio format not supported |
| 0x1B65 | Can't open waveOut device |
| 0x1B66 | Speech device busy |
| 0x1B67 | Embedded command error |
| 0x1B68 | Override abort failed |
| 0x1B69 | Internal Error - Can't create window |
| 0x1B6A | Can't open user dictionary |
| 0x1B6B | Premature EOF on user dictionary |
| 0x1B6C | Format error in user dictionary |
| 0x1B6D | Evaluation period has expired (demo versions only) |
| any other | Error index out of range |

## 3. The speak path in HH16

HH16's speech driver (lift `seg099`) keeps one translation buffer
(`ds:0x8DB8`, 0x2000 bytes) and never looks inside it:

- `seg099_077D(text, voice)` — translate: stop the game's sound
  (`seg089_0E17`), abort any speech, apply the nine setters
  (`seg099_0621`), then `SVTextToPhon(0, language, 0x2000, buf, text)` with
  `language = voice->[0x2A]`.
- `seg099_06C6()` — play the translation: stop the game's sound, abort any
  speech, apply the nine setters, then
  `SVNarrate(0, voice->[0x2A] == 2 ? 8 : 0x18, narratorHwnd, buf, handle)`.
- `seg099_057B(text, voice)` — both in one: `SVTextToPhon(0, 1, 0x2000,
  buf, text)`, then `SVNarrate(0, 8, narratorHwnd, buf, handle)`.

Bit `0x10` of the narrate flags is never tested by the DLL, so `0x18`
behaves as `8`. `voice->[0x2A]` is the translator's language argument (1 =
English, hard-coded on the third path; the sibling engine's parameter model
calls 2 Spanish). [VERIFY] whether any Hollywood High voice carries 2.

`seg089_0E17` is why speech and the game's own sound never overlap: HH16
frees its sound channels before every line.

`engine.ini` `[softvoice] maxdelay` (default 100) is read into
`ds:[0x3C56]` and re-posted as the `999` lParam; HH16 does not use it to
time anything in this segment.

## 4. The notification protocol (DLL → HH16)

HH16 registers `SVSyncMessages` (`ds:[0x3C4C]`) and receives it in the
narrator window proc (`seg099_0832`). The DLL registers the same name
itself (`svtts USER.118` at `1:254B`, id stored at `ds:[0x6BEE]`), so both
sides agree on the number.

`lParam` is a far pointer to a timed-record body; HH16 reads one word from
it, `struct[8]`.

| `wParam` | posted by the DLL | HH16 reaction |
|---|---|---|
| 1001 | end of utterance (`svtts 1:1C0`, after the last stream buffer completes) | re-posts `999` to itself with the same `lParam` |
| 999 | HH16's own message | clears its counters, calls the engine's `+0x64` handler |
| 1007 | a record whose flag byte has bit `0x08` | engine `+0x6C` handler → `seg043_1E2A(obj, 8)` — the value is ignored |
| 1008 | a record whose mouth attribute differs from the previous record's | `table[value]` with `table = ds:[0x3C5C]`, then engine `+0x5C` handler |
| 1000, 1002–1006, ≥1009 | — | `DefWindowProc` (no effect) |

Engine handlers (lift `seg026`, MAIN16.DLL; thunks `seg077_04E9/0487/0545`):

- `+0x64` (utterance finished): `seg043_1E2A(obj, 0)`, then
  `speaker->method_0x96()` with no argument.
- `+0x6C`: `seg043_1E2A(obj, 8)` only.
- `+0x5C(v)`: `speaker->method_0x96(v)`.

HH16's table at `ds:[0x3C5C]` is static, 11 words:

```
[0, 8, 11, 15, 13, 33, 38, 18, 27, 23, 21]
```

## 5. What the DLL actually does

### 5.1 SVNarrate (`svtts 1:2574`)

Argument 2 is a **flags bitmask**, stored at `queue+0x26/+0x28`:

- bit `0x20`: abort the speech already in progress; without it a second call
  while busy returns `0x1B66`.
- bit `0x40`: no timed notifications at all (the timer is not started).
- bits `0x01`, `0x02`, `0x04`, `0x08`: enable notification classes (below).

`queue+0x10` ← the registered message id; `queue+2` ← the window handle.

### 5.2 Start (`svtts 1:2676`)

1. Run the record pipeline over SVTRAN's output (§5.4), producing one
   **32-byte record per synthesis frame**.
2. Synthesize the first 0x2000 bytes; prepare two `WAVEHDR`s.
3. `timeBeginPeriod(10)`; `timeSetEvent(50, 10, SVTIMERCALLBACK, voice,
   TIME_PERIODIC)` unless flags bit `0x40` is set.
4. `T0 = timeGetTime()`; `waveOutWrite` both headers.

Streaming then continues in `NARRATORWNDPROC` (`1:0000`) on a private
message `0x3BD` carrying a `WAVEHDR`: each completed buffer is unprepared
and, while data remains, refilled (0x1000 bytes) and rewritten. Three
buffers rotate. When the data is exhausted, a countdown (`queue+0x284`,
starting at 2) tracks the buffers still in the device.

### 5.3 Notifications

A notification is a ring entry (99 slots, stride 0x1E) allocated by
`svtts 1:2461(code, value)`:

```
entry+0x00  voice offset
entry+0x02  due time (dword) = running stream time >> 6   (ms)
entry+0x0A  wParam code
entry+0x0C  the word HH16 reads as struct[8]     (lParam points at entry+4)
```

The running time (`queue+0xC2`) is advanced **after** the record's
notifications are queued, so a notification is due at the start of the
record that raised it. One record lasts `625 / max(rate_param >> 1, 1)` ms
(≈ 8 ms at the default rate).

`SVTIMERCALLBACK` (`1:01F8`) runs every 50 ms and posts every due entry in
order (`timeGetTime() >= T0 + due`), up to one timer period late. Remaining
entries are dropped when the utterance ends.

In the filler (`1:1C1A`), per 32-byte record, gated on the flags:

| condition | code | value |
|---|---|---|
| flags `& 8` and record byte `+0x1A` ≠ previous | **1008** | byte `+0x1A` |
| record flag byte `+0x17` has bit `0x08` (always) | 1007 | byte `+0x1B` |
| record flag byte `+0x17` has bit `0x20` (always) | 1003 | word `+0x1C` |
| flags `& 1` and flag bit `0x02` | 1004 | 0 |
| flags `& 2` and flag bit `0x04` | 1005 | 0 |
| flags `& 4` and flag bit `0x01` | 1006 | byte `+0x0B` |

`1001` is posted from the window proc when the last buffer completes.

### 5.4 Where the record bytes come from (`svtts 1:416C` loop)

SVTRAN emits compact records (stride `0x16`, code at `+8`, `0xFF` = end).
SVTTS expands each into `(duration_ms + 4) >> 3` frame records and is the
only writer of the marker bytes:

- **`+0x1A` = mouth class.** `table_A[code]` from a per-phoneme table at
  DGROUP `0x1A0B`, stride `0x1A`; a zero entry carries the previous
  record's class forward. In the second half of a phoneme whose compact
  flag word has bits `0xC010`, the entry one stride later is used instead
  (`0x1A25 + code·0x1A`, i.e. `table_A[code + 1]`).
- **`+0x17` flags.** Pre-filled for the next record with `1`, `|2` if
  `next.byte[0x13] & 1`, `|4` if `next.byte[0x12] & 0x80`; `|0x10` from
  window state; `|0x20` / `|0x08` when the record's token stream contains
  a token with opcode **820** / **850** at that frame. Token = 6 bytes
  `(opcode, operand, frame)`.

Opcode 850/820 tokens are the "user sync" path. No opcode appears as data
or an immediate in either DLL, and the play files contain no
embedded-command marks (`bioclass.hhi`, `demo.hhi`: 0 matches) — **but
`1007` does fire in normal play.** The marks are MAIN16.DLL's own: it
writes `" {{usync 1}} "` in front of every text chunk it hands to the
shell's PrepareToSpeakText (lift seg053 data `0xFF55`), so every spoken
chunk begins ` {{usync 1}} ` (the BIOCLASS drive's first line: ` {{usync 1}}
Today was the day that Susan had been dreading all year. {{usync 1}}  They…`).
`svtran.dll` keeps the braces through its normalizer (`'{'` / `'}'` are
class `0x10` in its character table, DGROUP `0x643`; `1:1cf4`), and its
first word stage rewrites each such word for the streamer (`1:1fa0`,
reached from `1:1e5d`): copied from the SECOND `{` through the first `}`
(`cx + 2` bytes; the source at `1:1fe0`, the copy at `1:2042`), the body
lower-cased (`1:2061–1:208e`) — so `{{usync 1}}` arrives as `{usync 1}`.
`svtts.dll` reads single braces: the `'{'` tests at `1:3019` / `1:3953`
(gated on `voice[0x26] & 0x80`) and the keyword table at `4:35d6`
(`usync`, after `wordsync` `4:35c6`). The streamer posts 1007 for flag
byte `+0x17` bit `0x08` (`1:213c`) with the byte it reads at `+0x1b`
(`1:2143`). [VERIFY-usync-opcode-slot] the `usync` opcode number and the
builder's store into `+0x1b` were not traced to an instruction; the port
attaches the operand to the first played record after the mark — the beat
the engine's `+0x6C` handler steps on (`seg043_1E2A(obj, 8)`).

So with HH16's `flags = 8`, speech reaches the engine through three
messages: `1008` on each mouth-class change, `1007` on each mark, and
`1001` at the end. `1003` (flag `0x20`) never fires.

**Where the arm64 port stands on this export.** There `SVTextToPhon` is
svtran.dll itself: the DLL is lifted beside the game's modules
(`tools/svtran_lift.sh`, `recomp/hal/svtran_lift.c`) and the speech surface
hands the streamer its buffer. What it writes is phonetic spellings with the
marks as `{usync N}` — numbers and symbols spoken (`20%` → `TWEH5NIY
PERSEH5NT`, `#` → `NAH4MBER`), `!` as `.` — and the sidecar reads that buffer
(`SvEngine::speak_translated`). `tools/svtran_oracle.sh` prints it for any
line of text; `tools/svtran_difftest.py` checks the surface against the
export, byte for byte.

### 5.5 The mouth table (svtts.dll DGROUP `0x1A0B`, stride `0x1A`, byte-exact)

Indexed by phoneme code (the code space is the one the Win32 builder's
spelling→code map uses: `B`=0x4D, `P`=0x51, `M`=0x3C, `F`=0x43, `V`=0x47,
`W`=0x38, `WH`=0x35, …).

```
code:  0  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18 19
class: 0  1  1  1  1  0  0  0  0  7  7  7  7  8  8  8  8  5  6  5
code: 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39
class: 5  4  4  6  6  6  6  1  6  6  9  8  7  8  7  4  7  5  4  4
code: 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59
class: 4  4  2  7  6  8  6  5  2  4  6  1  6  3  6  9  3  7  7  4
code: 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79
class: 1  9  2  9  0  2  2 10  9  2  2  2  2  2  2  0  0  1  9  6
code: 80 81 82 83 84 85 86 87 88 89 90 91 92 93
class: 6  1  9  9  6  6  9  1  6  9  1  6  5  6
```

It reads as articulation: bilabials close the lips (1), labiodentals share
10, rounded consonants share 3, spread and open vowels take 7 and 8.

The table is the crate's `T4_SEL` (extracted from the 1998 Win32 engine) at
every code it covers but one: **T (82) is 9 here — the class D has — and 6
in 1998**. The records also carry the crate's `T4Record.feature` dwords
unchanged (all 94 rows the Win16 table covers; name first, then the
dword, at `0x1A0E + 26·(code − 1)`). The engine Hollywood High shipped
with is the Win16 one, so its column is what lip-sync must use
(`engine_tables::T4_SEL_WIN16_DIFF`). A T frame always carries its own
class — T's feature dword (`0x01040002`) has none of the midpoint bits, and
its value is non-zero so the carry never applies — and the code before it
(P, `0x01040400`) cannot switch to it either, so that one substitution is
the whole difference.

## 6. Corrections made to earlier notes

- `1001` was described as "speech start". It is **speech finished**; the
  engine handler it reaches resets the talking animation.
- `hwh-tts` `lib.rs` "Version delta" and the `surface.rs` rows that say the
  game pushes `@N` bytes: superseded by §2.
- `surface.rs` ordinal 30 described `NARRATORWNDPROC` as "decomp:
  `FUN_1130_0832`". That function is HH16's own receiving proc
  (lift `seg099_0832`); the DLL's export is `svtts.dll 1:0000`.
