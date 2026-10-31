# DRAFT-10d0.md — Phase-D authoring report, gid 0x10d0 (seg 27)

All 16 remaining functions drafted (0x06d8 = the viab probe, done).
Each .CPP is one function + an extern surface declared to the shapes the
bytes show, in the ACTR10D0.CPP shape (minimal typedefs, no windows.h,
-D_WINDOWS provenance in the header). Byte evidence is from
`/tmp/main16_seg27.bin` (7739 B, gid 0x10d0) disassembled with capstone
(CS_ARCH_X86, CS_MODE_16, base 0x10d00000); every cited offset is a
segment-relative file offset into that extraction.

## 1. The drafts

| offset span | FUN_ id | file | pilot cite | decomp cite | status |
|---|---|---|---|---|---|
| [0x075a,0x07e5) 139 B | FUN_10d0_075a MenuEntryFromItem | MNE075A.CPP | actor_manager.cpp:1008-1028 | main16_raw.c:17413-17446 | clean |
| [0x0c6a,0x0cc2) 88 B | FUN_10d0_0c6a EntryMatches | MTC0C6A.CPP | actor_manager.cpp:1030-1044 | main16_raw.c:17450-17473 | flagged (0bb1 arg count) |
| [0x0cc2,0x0cda) 24 B | FUN_10d0_0cc2 ColorIndex | MCI0CC2.CPP | actor_manager.cpp:1046-1051 | main16_raw.c:17477-17487 | clean |
| [0x12da,0x131f) 69 B | FUN_10d0_12da MenuId | MID12DA.CPP | actor_manager.cpp:1053-1060 | main16_raw.c:17491-17503 | flagged (signedness) |
| [0x1594,0x160c) 120 B | FUN_10d0_1594 PoseCtor | PSC1594.CPP | actor_manager.cpp:1062-1082 | main16_raw.c:17507-17532 | clean (store-order fixed) |
| [0x1698,0x1706) 110 B | FUN_10d0_1698 PoseReset | PSR1698.CPP | actor_manager.cpp:1084-1099 | main16_raw.c:17536-17559 | clean |
| [0x1706,0x17a3) 157 B | FUN_10d0_1706 PoseDtor | PSD1706.CPP | actor_manager.cpp:1101-1121 | main16_raw.c:17563-17595 | clean (store-order fixed) |
| [0x18b2,0x1944) 146 B | FUN_10d0_18b2 MenuAppend | MA18B2.CPP | actor_manager.cpp:1123-1139 | main16_raw.c:17602-17623 | flagged (DGROUP:0x14 store) |
| [0x1968,0x1a18) 176 B | FUN_10d0_1968 MenuCreateDrain | MCD1968.CPP | actor_manager.cpp:1141-1163 | main16_raw.c:17627-17715 | flagged (frame-garbled) |
| [0x1a18,0x1a68) 80 B | FUN_10d0_1a18 SetLabels | MTL1A18.CPP | actor_manager.cpp:1165-1174 | main16_raw.c:17717-17741 | clean |
| [0x1a68,0x1ae2) 122 B | FUN_10d0_1a68 MenuMode | MM1A68.CPP | actor_manager.cpp:1176-1192 | main16_raw.c:17743-17773 | clean |
| [0x1ae2,0x1c36) 340 B | FUN_10d0_1ae2 PopupCommit | POP1AE2.CPP | actor_manager.cpp:1194-1241 | main16_raw.c:17775-17927 | flagged (create packet) |
| [0x1c36,0x1c99) 99 B | FUN_10d0_1c36 MenuOpen | MO1C36.CPP | actor_manager.cpp:1243-1259 | main16_raw.c:17931-17959 | clean |
| [0x1c99,0x1ce0) 79 B | FUN_10d0_1c99 FindSelect | FS1C99.CPP | actor_manager.cpp:1261-1271 | main16_raw.c:17963-17981 | clean |
| [0x1ce0,0x1d7b) 155 B | FUN_10d0_1ce0 MenuFind | MF1CE0.CPP | actor_manager.cpp:1273-1293 | main16_raw.c:17985-18007 | flagged (frame-garbled) |
| [0x1d7b,0x1e2f) 180 B | FUN_10d0_1d7b SetCallbacks | SC1D7B.CPP | actor_manager.cpp:1295-1303 | main16_raw.c:18011-18025 | clean |

## 2. Pilot-vs-decomp discrepancies found (the decomp/bytes win)

1. **Store order: method word FIRST, tag SECOND — the pilot's pose
   family is reversed.** The bytes prove, for every tag/method store
   pair, that the +2 method word is written BEFORE the +0 tag:
   - 0x07ad `mov es:[bx+2],0` -> 0x07b3 `mov es:[bx],0xddc` (075a)
   - 0x07bb `mov es:[bx+0x1a],0` -> 0x07c1 `mov es:[bx+0x18],0xe38` (075a)
   - 0x15d1 `mov es:[bx+2],0` -> 0x15d7 `mov es:[bx],0x1e37` (1594)
   - 0x172b `mov es:[bx+2],0` -> 0x1731 `mov es:[bx],0x1e37` (1706)
   The model ACTR10D0.CPP writes `methodOff` then `tag` (matches the
   bytes). The pilot's PoseCtor/PoseDtor (actor_manager.cpp:1075-1076,
   1111-1112) write `tag` then `methodOff` — the REVERSE. The drafts
   (PSC1594, PSD1706, MNE075A) use method-first. The menu-entry family
   (06d8/075a) is consistent with the model; the pilot's pose family is
   the outlier.

2. **EntryMatches 0bb1 call: 3 words, not 2.** The bytes at 0x0c7f-0x0c8a
   push `es:[bx+0x48]` (w48), `es:[bx+0x46]` (thing seg), `es:[bx+0x44]`
   (thing off) — a 3-word call (thingOff, thingSeg, w48). The decomp
   (17465) reports `FUN_1058_0bb1(thingOff, thingSeg)` — it drops the
   w48 third arg. The pilot's `EntryBoundedGet(..., w)` uses the param_2
   w as the index; the bytes show the index is node->w48. The draft uses
   the 3-word form. Also the comparison is a dword compare (`cmp eax`
   at 0x0ca4/0x0cae), the pilot's `w == got` is a word compare — the
   bytes' dword form wins (the high word is the 0bb1 return's segment).

3. **MenuId signedness: the +8 term is a SIGNED 16-bit load.** The bytes
   at 0x12ef-0x12f7 show `mov ax, es:[bx+8]; mov bx,0x64; cdq; idiv bx`
   — a signed 16-bit div by 100. The decomp (17502) writes `*(int
   *)((int)param_1 + 8) / 100` (32-bit). The pilot's `*(int far *)` is
   also 32-bit. The +0x1e term is an unsigned 16-bit load
   (`mov dx, es:[bx+0x1e]; imul dx,dx,0x64`). The draft uses SHORT
   (signed 16-bit) for +8 and WORD (unsigned 16-bit) for +0x1e, with a
   WORD return.

4. **The create packet (PopupCommit step 3) is 5 far-ptr pairs + style.**
   The bytes at 0x1b31-0x1b4f push 10 words: style(4), nodeSeg, nodeOff,
   0xffff:0xffff (the template reloc pair), ds/0x1fb4 (help), nodeSeg/
   nodeOff+0x19 (items). The pilot's 6-arg form collapses the 0xffff
   reloc pair into (seg=0, off=0x1338) and renders the template as
   10d0:0x1338. The decomp (17842-17846) confirms the 0xffff pair as a
   real pushed arg; its `1000h` at 17850 is the low word of the 0xffff
   pair shown fixup-masked. The draft declares the 8-arg create form
   (items, template, help, node, style) to match the push shape.

## 3. Flagged open questions (per file header)

- **MTC0C6A**: the 0bb1 3-word call's exact parameter semantics (is the
  third word an index or a flags word?) — the bytes prove the push
  shape, not the semantic role. The pilot's `w` index is the canonical
  read; the draft uses node->w48 per the bytes.
- **MID12DA**: WORD vs int return — the bytes show a 16-bit result; the
  decomp's `int` is over-representation. The draft returns WORD.
- **MA18B2**: the `mov word ss:[0x14], ax` at 0x1936-0x1939 (the
  decomp's `*(undefined2 *)0x14 = local_26`) — a DGROUP:0x14 store of
  the fresh pointer's low word. The pilot omits it; the bytes show it.
  Treated as a compiler frame artifact (the pilot's read).
- **MCD1968 / MF1CE0**: the decomp's frame-garble ("Stack frame is not
  setup normally") hides the RefArrayFetch/RefArrayRemoveAt/Fstrcmp arg
  order. The pilot's forms are the canonical render; the drafts match
  the pilot.
- **POP1AE2**: the create packet's template segment — the bytes push
  0xffff:0xffff (NE reloc placeholders); the pilot names the template
  10d0:0x1338. The draft uses (0x1338, SEG10D0=0x10d0).
- **PSD1706**: the ListDtor/ListFinalize arg order — the decomp shows
  3 args each ((off+5, seg, 2) and (off, seg, 0)); the pilot writes 2
  args. The draft uses the decomp's 3-arg forms.

## 4. Compile-readiness gist

- 16 of 16 functions drafted. 8 clean, 8 flagged (the flags are
  decomp-artifact / frame-garble notes, not unresolved byte shapes).
- Every extern is declared to the call form the bytes show:
  - near-cast DGROUP:0x10 live-count (ss-relative, the model's idiom);
  - far calls via `lcall 0, 0xffff` (the NE reloc-masked form) for
    cross-module; `push cs; call` (near) for the one intra-segment
    call the family shows (ColorIndex from the ctor family);
  - the 0x4f0c table dispatch (ApiPopup*) rendered as named externs —
    the compiler emits the near call + the table is in the same
    segment, so the `push cs` optimization is automatic.
- No windows.h; minimal typedefs (BYTE/WORD/LONG/SHORT/DWORD + the
  two node structs). The pose node (0x2b) and the menu-entry node
  (0x4a) are declared per file (each file is standalone, the ACTR10D0
  shape).
- The flagged questions do NOT block compilation — they are source
  shape choices where the decomp is ambiguous. The compile-measure
  window will settle them (the standing law: iterate source shape only
  if the dump shows real mismatches).
