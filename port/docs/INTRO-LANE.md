# INTRO-LANE.md — the startup/activity architecture + the scene-record law

Session 2026-11-07 (round 37). Direct NE disassembly of `iso_extract/HH16.EXE`
and `iso_extract/MAIN16.DLL` (capstone 16-bit via `scripts/ne_disasm.py`;
segment-id law `segid = 0x1000 + 8·(segnum−1)`, verified against the
`1178:0564` frame-op table and the `11a8:03fb` chrome loader). Every claim
below carries its byte address.

## §1 Activities are SCRIPT DLLs (the host↔activity seam)

HH16.EXE strings @file `0x71d54..0x721cc` name the whole mechanism:

- `OpenActivityResFile: OpenResFileUsingPath failed:` (@0x71d54)
- `PlayScript`, `LoadScript: LoadLibraryUsingPath failed:`, `_SCRIPTMAIN`,
  `GetProcAddress failed`, `GetScriptMainProc` (@0x71dc9..0x71e31)
- `CheckScriptApi` + the three ABI-size errors (@0x71e31..0x71f51):
  `attempt to use script "%s" having apiVersion %ld with engine apiVersion %ld`
  (plus engineApiSize / scriptApiSize variants)
- `Main Activity` (@0x71f8d), read from prefs.ini (`configuration`
  @0x7219f..0x721bb); the failure string (@0x721cc): *"Sorry, a file needed
  for the opening activity is missing, or the "Main Activity" entry in the
  "prefs.ini" file is missing or incorrect."*
- `Play function returned kStatusError -- substituting kStatusNoError`
  (@0x71d86), `DeferredScriptUnload` (@0x71f51), `Engine has no active
  script.  Quitting.` (@0x71f9b)

`prefs.ini` `Main Activity=main` therefore loads **MAIN16.DLL AS THE OPENING
ACTIVITY** — not as "the engine's game-logic half" only. Both DLLs export the
same entry pair (resident-name tables, both ordinal 2):

- MAIN16.DLL: `WEP`=1, `_SCRIPTMAIN`=2 → seg 2 : 0x1e00
- UNMAIN16.DLL: `WEP`=1, `_SCRIPTMAIN`=2 → seg 2 : 0x0056 (UNLOCK.EXE's own
  activity — the same host architecture)

`_SCRIPTMAIN` (MAIN16 seg2:1e00) is the ABI handshake stub: it checks the
caller's `apiVersion` field against `-0x7c` (124), stores the 8-byte engine
API pointer at DGROUP `0x4f0c`/`0x4f10` (the `[0x4f0c]` vtable every engine
call indirects through — e.g. `lcall es:[bx+0x34]` in the ACTN runner), and
writes its own ABI block: `apiVersion 0x6a`, `engineApiSize 0x5c4`,
`scriptApiSize 0x7c`, slots +0x28/+0x2a = 0xffff. The function-pointer table
that follows (@0x1e77+) is the script-side API the host may call.

**Port consequence:** the PLAN.md "HH16 hosts MAIN16 through a registered
function-pointer table" note is exactly this seam, now address-complete. The
intro (splash + credits roll) is drawn by the *activity's own startup code*
inside MAIN16, with MAIN.RF as the activity's resource file.

## §2 MAIN.RF is the activity's own scene ("nowhere")

MAIN.RF census (resource map): `SCNE 9` (ONE record), `ACTR 0` ("Narrator",
voiceType 2), `spot 0..9` + `spt# 0/1` (hotspots), `sndF 0..13` (sound-family
tables), `VOX 26`, `ROLE 27`, `HBBY 29`, `MOOD 20`, `Im08 5..13, 20..75`,
`STR# 1010..5224`, `TEXT`, `BLTd`, dialog resources.

`SCNE 9` decodes (see §4) to grid 34×28, scene number 9, ambience field 5,
names **"nowhere" / "nowhere"**, all-zero geometry tail — a static full-screen
scene whose art is `Im08 9`: **the 640×463 splash cel IS scene 9's backdrop.**
The credits cels `20..75` are the Im08 row-decades 2..7 of the same file (see
§4's decade law) — and they also sit inside the Narrator's design-0 cel band
(0..999, `charId×1000` law). No ACTN record walks them (MAIN.RF has none; the
ACTN corpus is ACTORS1..4 ids 101..1006 = designs 1..10 only).

## §3 The boot sequence (MAIN16 seg 31 @0x8bd..0xe8a) and the registries

Three resource registries are built at activity boot (all byte-cited):

1. **Type registry** (MAIN16 seg24 @0x2e5..0x47d): the resource-type table
   `1=ACTR 2=AMBT 3=SCNE 4='VOX ' 5=ROLE 6=HBBY 7=ACTN 8=POSE 9=MOOD
   10=EXPR 11=Im08 12='snd ' 14='sndF'` — the same 12-fourcc chain the port
   already carries (rf.rs header; ResProxyLoad FUN_10c0_0667).

2. **Row/file registrations** (seg31 @0xc16..0x0ce6): the helper @seg31+0x827
   registers named row bands — (5, 1..11), (8, 6..16), (12, 9..19),
   (28, 11..35), (42, 29..53) — interleaved with `snd ` preloads.

3. **Preloads** (seg31 @0xbb5..): singles `snd` 1017, 1018, 1130, 1131;
   families 1530..1534, 15999.., 16000.., 19000/19001, 22999/23000, 1535..,
   1552.., 1533.., 1566..; `SCNE` **9** (@0xc97: `push 9; push 0; push 9;
   push 9; push 'SCNE'`); `ROLE` 1; `HBBY` 1. **The high sound ids
   (10999..15999, 19000/19001, 22999/23000) do not exist in any shipped
   SOUND1..5 RF (corpus ids 101..1465)** — engine-reserved bands whose
   payloads never shipped on this CD (installer-delivered or stripped,
   consistent with the CD carrying no .hhi).

A mode branch at @0xd46 (`cmp eax, 0xd776`) switches registration sets.

## §4 The SCNE record + the row↔art decade law (corpus-locked)

Decoder: `hwh-assets/src/scene.rs` (gates: `tests/scene.rs`, 52/52 exact —
MAIN 1 + SCENES1 19 + SCENES2 18 + SCENES3 14). Wire law:

- head 8×u16BE: `grid_w, grid_h, field2, scene_number, ambience_snd,
  field5, field6, field7` — `field6` = 256 ⟺ the row has `spot` resources
  (0 for the four special SCENES3 rows 63..66: eye of the storm, comic
  strip, time tunnel, silent movie — which also carry ambience 0);
  `ambience_snd` ∈ 1511..1562 for every other row.
- two string blocks under the **+2 length law** (`len = pad_even(str+NUL)+2`,
  the same law as the ACTN verb blocks, actn.rs), with the **overlap
  quirk**: block1's LAST 2 bytes are block2's length word (block2 has no
  prefix of its own). The "standalone len2" reading fails on all 52 records.
- tail: 3×u16BE geometry, raw ([VERIFY]).

**The id ↔ art law** (binary: the loader @MAIN16 `10f0:04c1` pushes `SCNE si`
then `Im08 si×10 .. si×10+9` with the SAME si): every SCENES row's art is the
Im08 decade `row×10 + {0,1,2,3}` **in the same file** (SCENES1 110..293,
SCENES2 350..523, SCENES3 530..663; rows 63..66 miss +1). The port's
`(scene_id+24)×10` backdrop law (hwh-host placement.rs) reads as row =
scene_id+24 over this id space — now **name-corroborated corpus-wide**:
bioclass op-18 scene 36 → row 60 = "classroom" (a biology class!), demo 14 →
38 "living room", 11 → 35 "bathroom", 12 → 36 "arcade", 20 → 44 "school
locker". Scenes 67/68 address rows 91/92 — absent by construction (the
port's no-backdrop special cases). The gaps 30..34 hold no SCNE.

**The one override:** SCENES1 resource 15 ("jungle") carries scene_number
**30** — the corpus's only mismatch. No SCNE/cels exist at 30, so 30 is data,
not an address (possibly the original-Hollywood import number, [VERIFY]);
jungle's art stays at 150..153 under the loader's same-si law.

The design loader twin (@`10f0:03c0`) confirms the actor-side bands:
`ACTR design`, `ACTN/EXPR/POSE design×100 + 0..99`, `Im08 design×1000 +
0..999`, `STR# row×10 + 5000..5009` — binary-side confirmation of the port's
cel-resolution laws.

## §5 The op-record builder dispatch (MAIN16 seg 8)

The .hhi command parser dispatches opcodes through a 19-entry intra-segment
jump table @`1038:0f7c` (`dec bx; cmp bx,0x12; ja default; jmp cs:[bx*2+0xf7c]`
@0x80d) — one arm per op 1..19, ops 6/8/10/11 sharing a generic arm @0xf0a.
Each arm allocates its token record (alloc size = the record class):

| op | 1 | 2 | 3 | 4 | 5 | 7 | 9 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 |
|----|---|---|---|---|---|---|---|----|----|----|----|----|----|----|----|
| B  | 74| 74| 76| 74| 86| 73| 87| 74 | 70 | 73 | 77 | 73 | 100| 104| 74 |

(70 B ≈ the base token record; op-17's +30 and op-18's +34 are their payload
fields.) This is the PARSE-side dispatch — distinct from the ACTN runner the
port already carries (`1178:03c8`) — and it supersedes the "applier located"
reading for the record-shape question: the record sizes above are the
engine's own token allocations.

## §6 What this settles and what stays open

**Settled:**
- The intro's home: MAIN16 = the "main" activity; MAIN.RF = its resfile;
  scene 9 "nowhere" = the splash; cels 20..75 = the credits band (decades
  2..7 of MAIN.RF's own Im08 rows, inside the Narrator's design-0 band).
- The scene-row law, corpus-wide, with names.
- The host↔activity ABI (`_SCRIPTMAIN`, apiVersion 0x6a, DGROUP 0x4f0c).
- No shipped data drives the roll: no ACTN walks cels 20..75, no code
  immediate or table references the band (exhaustive scans: pair scans for
  20/56/75, id-run tables, fourcc push sites in both binaries).

- The roll's pacing (owner ruling 2026-11-07, §7): 5 ticks/cel.

## §7 Pacing ruling (owner, 2026-11-07)

"Trust the 6 fps reading": the roll advances every **5 ticks** under the
30 Hz law (56 cels × 5 = 280 ticks = 9.33 s; the whole intro incl. the
2.4 s splash [VERIFY] = 352 ticks). `hwh-app --example intro` now renders
one frame per tick at a 30 fps mux under this law. The ACTN 6-tick hold
(`1020:1b35`) remains the law for ACTOR ACTIONS — the credits walk uses
a path whose constant the owner's video pins at 5.
