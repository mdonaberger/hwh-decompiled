# Op-15 WALK pipeline — findings for ticket 016 (Hollywood High recomp)

Date: 2026-10-09. All offsets verified by disassembly (capstone) against
`iso_extract/MAIN16.DLL` and `iso_extract/HH16.EXE`. Tooling written for this
session lives in `/tmp/hh/` (`fixparse2.py` = Borland-NE fixup decoder — the
NE table offsets in these Borland files are **NE-relative** (add e_lfanew),
fixup region = `[seg_base+len] {WORD count} {count x 8-byte records}`, record =
`{type,flags,src_off:WORD,tseg:WORD,toff:WORD}`).

## 0. Architecture (established this session)

- HH16.EXE dynamically loads MAIN16.DLL: strings `LoadLibrary`/`GetProcAddress`
  at HH16 data-seg file offsets 0x71de0-0x71e09, `_SCRIPTMAIN` at 0x71dfe
  (decomp hh16_raw.c:25083,25102,25049 `s_LoadScript__LoadLibraryUsingPath`,
  `s__SCRIPTMAIN_1150_19fd`, `s_GetProcAddress_failed`).
- MAIN16's only real exports: `WEP` (1000:00d1) and `_SCRIPTMAIN` (1008:1e00)
  (NE entry table, ordinals 1/2). `_SCRIPTMAIN(msgstruct, w, l)`:
  - stores caller-supplied `{dword0, dword1}` (two HH16-built API tables) into
    MAIN16 globals `DAT_11c0_4f0c` / `DAT_11c0_4f10`;
  - answers the version handshake: if `msg->id(+8) == -0x7c` dispatches, then
    writes `{0x6a, 0x5c4, 0x7c, ...}` back (checked by HH16 `CheckScriptApi`,
    FUN_10b0_0401 hh16_raw.c:25142-25249; caller chain FUN_10b0_08ab
    "OpenScript" -> FUN_10b0_05e4 -> FUN_10b0_0529 -> FUN_10b0_04d9).
- Neither binary statically imports the other (MAIN16 modrefs = KERNEL, USER,
  WIN87EM; HH16 modrefs = GDI, KERNEL, MMSYSTEM, USER).

## 1. The HH16 "thing" engine API (the missing bridge)

Table builder: HH16 `FUN_1078_036d` (hh16_raw.c:14738-15463). It fills a caller
array with far pointers `{off, seg=0x1020}`; MAIN16 indexes it by BYTE offset
(even `char**` index = offset word, odd = segment word). MAIN16 reads it via
`DAT_11c0_4f0c`/`DAT_11c0_4f10` (which entry-set belongs to which global is
immaterial: MAIN16 call sites match these byte offsets). Extracted to
`/tmp/hh/engine_api_table.json`. Key entries:

| api+off | HH16 target   | Semantics (from disassembly) |
|---------|---------------|------------------------------|
| +0x0c   | 1020:1b35     | (misc) |
| +0x34   | 1020:07bc     | SetImage(thing, image) -> forwards to SetCel with thing's cur seq/frame |
| +0x38   | 1020:07f0     | **SetImageAndMoveBy**(thing, image, dx, dy): sets cel, `thing+0x1a += dy; thing+0x18 += dx` |
| +0x3c   | 1020:083c     | SetCel(thing, image, seq, frame) (skips work if same image+seq+frame) |
| +0x40   | 1020:08ae     | **DeltaMove**(thing, dy, dx): `thing+0x1a += dy; thing+0x18 += dx` |
| +0x44   | 1020:08e4     | AbsMove |
| +0x54   | 1020:0a32     | SetThingU16(thing, v) -> `thing+0x34 = v` |
| +0x58   | 1020:0a51     | SetThingU16(thing, **-1**) (wraps +0x54) |
| +0x5c   | 1020:0a75     | SetThingU16(thing, **-2**) (wraps +0x54) |
| +0x60   | 1020:0a11     | SetThingTime(thing, long t) -> `thing+0x40 = t` |
| +0x68   | 1020:0a99     | AddThing: insert into circular thing list @ HH16 global 0x5648 |
| +0x6c   | 1020:0b01     | RemoveThing |
| +0x74   | 1020:0bf6     | SetThingSync(thing, w) -> `thing+0x32 = w` |
| +0x8c   | 1020:1e11     | GetRecordCount -> `thing+0x1e` |
| +0x90   | 1020:013b     | HitTest(thing, x, y) (cel rect @ +0x14/+0x16 vs pos +0x18/+0x1a) |
| +0x94/98| 1020:026b/0583| draw variants |

MAIN16 wrapper layer = seg 0x1008 (FUN_1008_0b88..FUN_1008_1165; each is
`les bx,[0x4f0c|0x4f10]; lcall es:[bx+off]`). Scene-level wrappers: seg 0x1148
(`FUN_1148_3b9d` -> api+0x5c, `FUN_1148_3be5` -> api+0x58, `FUN_1148_3b4b` ->
api+0x8c), where scene+0x66/+0x68 = the thing (EventToken) far pointer.

## 2. HH16 thing layout + 13-byte animate records

Thing class: 0x59 (89) bytes, vtable 1030:1fc9, ctors FUN_1030_03cb (fresh) /
FUN_1030_0557 (from proto) hh16_raw.c:8138/8198. Fields:
`+0x14/+0x16` cel size; `+0x18/+0x1a` position x,y; `+0x1c` record idx (word);
`+0x1e` record count (word); `+0x20` records far ptr; `+0x32` sync; `+0x34`
u16 field; `+0x36` timescale (long); `+0x3a` sync-defer accumulator (long);
`+0x40` end-time (long). The records pointer comes from **proto+0x40**
(hh16_raw.c:8220) — i.e. pre-built resource data, not runtime-compiled.

Interpreter = AnimateIdle `FUN_1020_1412` (hh16_raw.c:7187-7580), driven by
`FUN_1020_13f3` in a loop from `FUN_10b0_07b5` (hh16_raw.c:25486). Per tick it
walks the thing list at global 0x5648 and executes 13-byte records
(stride `*0xd` at 7322/7332/7353):
- op 1: SetImage (word@rec+1)
- op 2: DeltaMove (dy=word@rec+1, dx=word@rec+3)
- op 3: timing (long@rec+1; negative values scaled by thing+0x36; defers via
  thing+0x3a/+0x31/+0x32 sync logic)
- op 5: stop (`thing+0x1c = 0xffff`)
- op 6: AbsMove; op 4/7/8/10/0xb: sound/other hooks; default asserts
  `thing->what is bad` (s_thing_>what_is_bad__1150_1166).
When idx reaches count, records buffer is freed (`FUN_10a8_03b1`), idx/count
zeroed (hh16_raw.c:7533-7562).

## 3. MAIN16 op-15 pipeline (corrects/extends the prior agent's map)

- Recorder (editor path): `FUN_1148_27d6` main16_raw.c:25806.
  - mode byte == 0 -> `FUN_1120_152a` (1120:152a), else -> `FUN_1120_1472`
    (1120:1472). Both are anchor calculators: fetch pose-def far ptr, look up
    entry (`FUN_1120_1814` = find-by-id over array at +0x18 count +0x1c),
    subtract rect/origin from base `+0x42` — they produce the token's draw
    anchor, confirmed by disassembly (decomp of 152a/1472 is garbage; use asm).
  - Builds walk job via `FUN_10a8_081e` (10a8:081e; ctor really at 10a8:025c):
    0x28-byte object, +0x00 vtable 10a8:09b0 (22 slots), +0x18 aux ptr
    10a8:0a0c, +0x21 state=1, +0x24 EventToken far ptr, +0x26 mode byte,
    +0x44 thing far ptr, +0x48/+0x4a x,y, +0x4c "enters from offstage side"
    byte.
  - Records instruction text: job vt[21] = 10a8:0320 sprintf `"<< %hd %hd %hd
    %hd %hd >>"` (fmt string @ 11c0:1b7f) plus `" enters from offstage
    left/right"` (11c0:1b48/1b63) chosen by +0x4c. vt[20] = 10a8:045e similar.
  - Enqueue: `FUN_1158_11fa` -> `FUN_1158_0eec`.
- **scene+0x6e container** (was "consumer unknown"): dynamic array class
  (ctor `FUN_1020_06cc` main16_raw.c:8012, vtable 1020:0d92):
  `+0x00` vtable {1020:07e8 dtor, 10b8:0e62 ForEach}, `+0x04`(=scene+0x72)
  count, `+0x08`(=scene+0x76) data ptr, `+0x0c`(=scene+0x7a) capacity; items
  are 4-byte far ptrs to job objects. Append = FUN_1020_090e/095b/09c9.
- **Consumers of scene+0x6e**:
  1. `FUN_1138_0bf1` (main16_raw.c:22043) = "count != 0" predicate.
  2. `FUN_1158_24f1` (main16_raw.c:29506+) = THE APPLY PASS: GetAt loop over
     the array; per job dispatches via job IsA-style virtuals
     (FUN_1198_039f/03bf/03db) and applies with the assert-documented ops:
     "set position/orientation/pose/mood of an (offstage) character",
     "put an onstage character onstage" (calls api+0x5c wrapper
     `FUN_1008_0ef8` at 29700/29877/30053), "take an offstage character
     offstage".
  3. Container vt[1] = `10b8:0e62` ForEach = **discard flush**: calls
     `FUN_1000_3f8a` (= operator delete, forwards to 1000:45b1) on every
     element, then zeroes count (10b8:0eb1). Used at scene teardown /
     re-apply boundaries in FUN_1158_02ea (28100-28114, 28731-28762) and
     FUN_1158_24f1 — i.e. pending jobs are CANCELLED, not resumed.
  4. Destructor paths: FUN_1170_0d16/0e01 (main16_raw.c:32523/32558).
- Flush triggers: `FUN_1158_025c` (sets scene+0x92, calls
  `FUN_1158_2401(scene,1)`); FUN_1158_2401 (29478) marks scene+0x80/+0x81,
  optionally freezes drawing (api 4f0c+0x294), posts internal command jobs
  types 8,1 (FUN_1158_1e01) and 9,2 (FUN_1158_2004), then runs the apply pass.
- Timing accumulator: `FUN_1160_047c` (main16_raw.c:32044) merges per-op
  durations into scene+0x88 (min/merge semantics, sentinel 0x12=18 = one
  18.2 Hz tick-second constant); `FUN_1160_03d1` (32005) drains the pending
  slot (+0x22 region of the play state) into jobs via `FUN_1158_10a0` and
  books the duration; `FUN_1160_0536` registers the token in the scene's
  second container at +0x38 (unique-add via FUN_1020_0b5b Find).

## 4. The actual per-tick WALK advance — status

What is PROVEN:
- There is **no MAIN16->HH16 record compiler**: `*0xd` (13) appears only in
  AnimateIdle; thing+0x20 record pointers originate from proto+0x40
  (resource-loaded); the API table exposes no "append records" entry. So the
  prior agent's assumption "something compiles MAIN16 jobs into 13-byte
  scripts" is FALSE for playback walks — AnimateIdle's records belong to
  resource-driven animations (actors' canned anims), executed verbatim.
- Walking is MAIN16-driven through the api surface: the only movement
  primitives available are instant DeltaMove (+0x40), AbsMove (+0x44),
  SetImageAndMoveBy (+0x38) and SetCel (+0x3c). Editor-mode slide
  enter/exit uses fixed deltas: FUN_1120_1ccc calls FUN_1120_0c34 with
  (0xffc5,0xfff0)=(-59,-16) and (0x3b,0x10)=(59,16) (main16_raw.c:21084/21089)
  — a 2-step slide, NOT the op-15 walk.
- demo.hhi contains exactly one op-15: `<<15 3 237 54 0>>` (Matt walks in,
  mode 0), immediately followed by `<<3 3 115 50>>` (absolute place at
  115,50). bioclass.hhi: `<<15 1 -88 50 1>>` x2 (mode 1). Mode selects the
  recorder's anchor calculator (152a vs 1472) and the "enters from offstage
  left/right" text; both plays pair op-15 with a following op-3, consistent
  with "op-15 animates toward (cur+dx, cur+dy), then op-3 pins the absolute
  final position".

What is NOT recovered statically (the precise remaining gap):
- The per-tick interpolation loop for op-15 (steps = f(|dx|,|dy|)?, step size,
  ticks-per-frame flip, walk-frame id sequence). It must live in MAIN16's
  playback tick path — the _SCRIPTMAIN message dispatcher chain in seg 0x1158
  (`FUN_1158_0b96/0bc9/0c11/0cc6` -> `FUN_1158_2401` -> `FUN_1158_24f1`, plus
  the duration bookkeeping `FUN_1160_047c`/`FUN_1160_03d1`) — but the
  instruction-level math (N steps, dx/N rounding, frame ids per step) is
  spread across that ~3KB FUN_1158_02ea/24f1 pair whose Ghidra output is
  stack-pointer-mangled. Recommended next step for ticket 016: disassemble
  1158:02ea..0eec and 1158:24f1..2a00 linearly with the fixup-aware tool
  (/tmp/hh/ne3.py) looking for `idiv`/`sar` by a step count and api+0x40
  wrapper calls; the walk job's +0x48/+0x4a (x,y) +0x44 (thing) fields are
  the state.
- Whether walking flips frames through api+0x38 (SetImageAndMoveBy — the
  natural fit: one call per step = new walk frame + delta) vs api+0x40+0x34.
  The 10 call sites of the +0x38 wrapper (FUN_1008_0d71) sit in the MAIN16
  character class (seg 0x1018: FUN_1018_0ded/0f2b/16b2/17bc) — enter/exit
  stage paths are confirmed there; the walk-step caller is expected in the
  same class.

## 5. Practical guidance for the recomp acceptance test

For `<<15 slot dx dy mode>>` the mechanism-faithful model consistent with all
static evidence: actor token walks from current position by (dx,dy) over
multiple ticks with walk-frame flips, then the following op-3 pins the final
position; mode != 0 marks "enters from offstage" (side byte in the job at
+0x4c) and selects the anchor calculator. Exact cadence/frame constants are
the one unrecovered piece (see section 4) — do not freeze numbers for them
without the 1158:24f1 disassembly pass.
## 6. RESOLVED (2026-10-10): walk cadence law = MAIN16 1178:0624 (full cites: /tmp/hh/w016/WALK_CADENCE_0624.md)
