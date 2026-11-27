# The `.hhi` Play File Format

> Reverse-engineered from `demo.hhi` and `bioclass.hhi` (the two sample plays
> shipped with Hollywood High), cross-referenced against the decompiled engine
> in `decomp/main16_raw.c` (segment 1148 ActionSet editor recorders, 1158
> ParaToken; the playback applier is the `Token*Instruction` class family — see
> "Engine references") and
> the annotated C++ in `src/scene/scene_manager.cpp`.

## Overview

A `.hhi` file is a **plain-text screenplay**. It is not a binary blob — it's
human-readable ASCII with CRLF (`\r\n`) line endings and a simple section-based
grammar. Hollywood and Hollywood High load it directly into their scene engine,
which interprets the embedded `<<opcode args>>` commands to drive actors, speech,
sounds, and scene transitions.

The format was designed for round-trip fidelity: the engine serializes its
internal token structures (EventToken, ParaToken, ActionSet instructions) back to
this text form, and reads them back with matching `scanf`-style format strings
in segment `11c0` of `MAIN16.DLL`.

## File layout

```
┌─────────────────────────────────────────────┐
│ Header:  <9 numeric fields> <padding>       │  ← play metadata + version
├─────────────────────────────────────────────┤
│ Char:    <character definition>             │  ← repeated, one per actor
│ Char:    ...                                │
├─────────────────────────────────────────────┤
│ Chunk: 0 <script text + embedded commands>  │  ← the screenplay body
│ ...                                         │
│ Map: <<slot>> <<slot>> ... <<sentinel>>     │  ← byte-offset index into Chunk
├─────────────────────────────────────────────┤
│ Chunk: 1 ...  Map: ...                      │  ← (optional additional chunks)
└─────────────────────────────────────────────┘
```

Each section is introduced by a keyword followed by a space.

---

## 1. Header

```
Header: 110 3047 237 5 0 13 1 0 0 <padding>
```

Parsed with the format string `"Header: %hd %ld %ld %hd %hd %hd %hd %hd %hd"`
(symbol `s_Header___hd__ld__ld__hd__hd__hd___11c0_127c` in the engine).

| Position | Field | Example (demo) | Meaning |
|----------|-------|----------------|---------|
| 0 | version | `110` | File format version (always 110 in known files) |
| 1 | totalLength | `3047` | Total byte length of the chunk text section(s) |
| 2 | chunkLength | `237` | Length of the first chunk's text |
| 3 | sceneId | `5` | Scene/background resource index |
| 4 | reserved | `0` | Always 0 |
| 5 | numChars | `13` | Number of character definitions that follow |
| 6 | flag | `1` | Unknown flag (always 1) |
| 7 | reserved | `0` | Always 0 |
| 8 | reserved | `0` | Always 0 |

After the 9th field, the line contains a **reserved padding block** filled with
`0xF1` bytes (93 bytes in observed files), terminated by CRLF. This is a
fixed-size metadata buffer the engine reads into but does not populate in
user-authored plays.

---

## 2. Character definitions

```
Char: 1 1 Gus\0 1 11 8 7 0 9
```

Parsed with `"%s%s%02d%02d%02d%02d%02d%02d%02d%4d"` (symbol
`s__s__s__02d__02d__02d__02d__02d__02d__02d__4d_11c0_4e3f`).

| Position | Field | Example | Meaning |
|----------|-------|---------|---------|
| 0 | slotIndex | `1` | Character slot index (0-based) |
| 1 | displayId | `1` | Display ID (usually equals slotIndex) |
| 2 | name | `Gus\0` | Character name (null-terminated, `\s` = escaped space) |
| 3 | gender | `1` | `1` = male, `2` = female |
| 4 | bodyType | `11` | Actor body/face resource index → determines sprite set |
| 5 | voiceType | `8` | Voice profile for TTS |
| 6 | poseGroup | `7` | Default pose group |
| 7 | reserved | `0` | Always 0 |
| 8 | role | `9` | **ROLE id** (1..=27 over MAIN.RF's ROLE table; 0 = none) — round 42: jjfood/hippie Larry = 11 = "slacker" (the editor's golden-observed role), Gus = 9 "student", Tiffanie = 15 "whiz kid". The old "costume" name was wrong — the ACTR row carries no role, and no per-character hobby exists in `Char:` (the editor's hobby display comes from the ACTR default). |

Character `0` is always **Narrator** (gender 2, used for descriptive text that
isn't spoken by any on-stage actor).

The `bodyType` field selects which Im08 sprite resources the actor uses. Per the
resource-ID scheme `{characterIndex}{poseGroup}{frame}`, an actor with bodyType
`N` loads sprites with IDs in the `N`-th actor's range (e.g. bodyType 1 → Gus's
sprites `1101`–`11xx`).

---

## 3. Chunk — the screenplay body

```
Chunk: 0 <text and commands>
```

The chunk is the heart of the play. It contains the **spoken dialogue,
narration, and stage directions** as free text, interleaved with **embedded
commands** wrapped in double angle brackets: `<< opcode args >>`.

Line breaks (`\r\n`) in the chunk text are preserved as paragraph breaks in the
rendered output. The `\s` sequence is an escaped space (used in names and titles
that contain spaces). The `\0` is a null-terminator for embedded C strings.

### Command syntax

```
<< opcode arg1 arg2 ... >>
```

Commands are **not** separated from text by newlines — they can appear inline,
mid-sentence, between sentences, or on their own lines. The engine scans for
`<<` to find the next command, reads until `>>`, then resumes reading text.

---

## 4. Command opcodes

The opcodes are the serialized forms of three token families:
**EventToken** (scene/shot events), **ParaToken** (speech and word-spotting),
and **ActionSet instructions** (actor movement and state changes).

> **Verification note (2026-10-09):** the opcode serializer table below and the
> Map slot layout (section 5) were verified **byte-exact** against MAIN16.DLL
> by disassembling the engine's own `scanf`-style format strings (capstone).
> Opcodes 2, 9 and 17 are not covered by that pass and keep their original
> derivation (marked [VERIFY] below).

### Scene & shot commands (EventToken family)

| Opcode | Format | Example | Meaning |
|--------|--------|---------|---------|
| `18` | `<< 18 sceneId count (slot x y z pose mood)×count >>` | `<< 18 14 1 6 57 42 1 3 7 >>` | **Scene change / shot header** — switches to scene `sceneId` and stages `count` characters, each as a 6-field record: `slot x y z pose mood` — **field order corrected per readout 002 (2026-10-31, golden-proven: the former `pose mood` names for fields 4/5 mis-selected every pose; scene-20 Gary pose 0 → cel 16102 fits 19.8 vs 39.9 for the old parse's 16402)**. The example reads: scene 14, one character — slot 6 at (57, 42), z 1, pose 3, mood 7. The short form `<< 18 68 0 >>` is scene 68 with no characters staged. Serializer: MAIN16.DLL file offset `0x5561d` pushes `(18, sceneId, count)` with format `<< %2hd %2hd %2hd`, then per record the slot with ` %2hd` and the five fields with ` %3hd %3hd %2hd %2hd %2hd`, then ` >>`. Records carry **no** entry/exit-direction fields — see the note under the ActionSet table. |
| `9` | `<< 9 style \rTitle\0 alignment >>` | `<< 9 4 \rFriends\sForever?\0 0 >>` | **Title card / chapter caption** — displays a title overlay. The `\r` prefix and trailing alignment/style byte control rendering. [VERIFY] — not in the verified serializer table. |
| `5` | `<< 5 soundId >>` | `<< 5 1538 >>` | **Sound cue** — plays a sound effect or background ambience. Serializer: `<< %hd %hd >>` pushed as (5, soundId); the ID indexes the `snd ` resources (maps to WAV files like `1538.wav`). |

### Speech commands (ParaToken family)

| Opcode | Format | Example | Meaning |
|--------|--------|---------|---------|
| `7` | `<< 7 charId >>` | `<< 7 6 >>` | **Speak** — the text following this command (until the next command or newline) is spoken by character `charId`. All text after `>>` and before the next `<<` belongs to this speech. Serializer: `<< %hd %hd >>` pushed as (7, charId). |
| `17` | `<< 17 surface\0 replacement\0 >>` | `<< 17 minute\s\0 menete\0 >>` | **Word replacement / pronunciation spotting** — replaces the surface word ("minute") with a phonetic replacement ("menete") for the TTS engine. Used for words the synthesizer would mispronounce. [VERIFY] — not in the verified serializer table. |

### ActionSet instructions (actor movement & state)

These commands control an actor's pose, position, mood, visibility, and
entrances/exits. The formats below come from the engine's serializers (all
verified in raw asm, 2026-10-09). Note that the `FUN_1148_*` functions that
emit these opcodes are **editor command recorders**, not the playback
processor (the recorders were previously misidentified as the processors).
The playback applier is the engine's `Token*Instruction` class family — see
"Engine references".

| Opcode | Format | Example | Meaning |
|--------|--------|---------|---------|
| `1` | `<< 1 slot pose >>` | `<< 1 6 5 >>` | **Set pose** — changes character's pose/expression to `poseId`. Serializer: `<< %hd %hd %hd >>` pushed as (1, slot, pose). |
| `2` | `<< 2 charId moodId >>` | `<< 2 6 4 >>` | **Set mood** — changes character's emotional expression to `moodId`. [VERIFY] — op 2 is not in the verified serializer table. |
| `3` | `<< 3 slot x y >>` | `<< 3 3 115 50 >>` | **Move to position** — places character at raw scene-stage pixel coordinates (x, y) — see coordinate note below. Serializer: `<< %hd %hd %hd %hd >>` pushed as (3, slot, x, y). |
| `4` | `<< 4 slot facing >>` | `<< 4 6 2 >>` | **Set facing/orientation** — `0` = front, `1` = left, `2` = right, `3` = back (approx). Serializer pushes (4, slot, facing). |
| `13` | `<< 13 n >>` | `<< 13 1 >>` | **Action/beat** — triggers a character action or timing beat. Serializer pushes (13, n). |
| `15` | `<< 15 slot x y pose >>` | `<< 15 3 237 54 0 >>` | **Walk start** — `(x, y)` is the ABSOLUTE walk START (not a delta: golden glide (237,54) → (115,50), readout 002 §1), and the 4th field is the walk's POSE entry (readout 002 §2 re-key; the former `dx dy mode` naming was wrong). Serializer: `<< %hd %hd %hd %hd %hd >>` pushed as (15, slot, x, y, pose). |
| `16` | `<< 16 slot state >>` | `<< 16 8 0 >>` | **Set visibility** — `state` `0` = becomes invisible, `1` = becomes visible, applied to `slot`. Argument order is **(slot, state)** — proven from all 6 corpus instances (w41-visjj; the earlier "(16, state, slot)" note here was backwards, as was the example). A para-TAIL cast in/out stage direction: the engine applies it at the para's SPEECH COMPLETION (FUN_1158_2daa +0x92 "becomes visible/invisible", main16_raw.c:30228-30242), not at dispatch. |
| `19` | `<< 19 slot state >>` | `<< 19 3 2 >>` | **Set actor state** — records `state` for actor `slot` (serializer pushes (19, slot, state); recorded by editor recorder `FUN_1148_2dee`). Previously mis-documented as an action-sequence count. |

**Coordinate space:** op-18 and op-3 `x`,`y` values are raw signed
scene-stage pixels against a ~500×250 backdrop; negative values (e.g.
`x = -102`) are offstage positions **authored directly in the play text**.
There is no scaling between the text form and the engine's token stores
anywhere in MAIN16.DLL.

---


### Opaque ops 8 / 12 / 14 — grammar + semantics (round 39, binary-pinned)

| Opcode | Format | Example | Meaning |
|--------|--------|---------|---------|
| `8` | `<< 8 style count title\0 (slot x y)×count >>` | `<<  8 11  1 Phil\sand\sNed's…\0  2  4  72  88  1 213  65 >>` | **Opening shot + title card** — one per play (the example plays only). Grammar per the writer lane's `decode_opener`. |
| `12` | `<< 12 slot state >>` | `<< 12 4 1 >>` | **Talk-state toggle** — binary-pinned (MAIN16 seg-8 parser arm `1038:0b3b`, reader `1090:1219`): `if field+0x48 == 2 → 1 else → 2`, a flip per occurrence; the serializer writes the NEW state, hence `state ∈ {1, 2}`. Corpus: rides the SPEECH boundaries of the speaking slot (state 1 right after `<< 7 slot >>`, state 2 at para close) — jjfood 17, hippie 4, Brndead 7, philned 60. Redundant with the talking-pose cel arm (`pose+50 ⇔ field37≠field35`). |
| `14` | `<< 14 1 flag >>` | `<< 14 1 0 >>` | **Action-band flag record** — 0x49 B record, class vtable @seg49 fixup-zone `0x1a2e` → `1180:132a` (the segment after the ActionSequence band); args `(1, 0|1)`. Corpus: philned-only ×6. Consumer not yet derived. |

The serializer band (MAIN16 seg 57 @file `0x8c400..0x8f000`) also carries the
direction-word vocabulary of the editor's recorders, each beside its format:
`enter right/left`, `exit right/left`, `become visible/invisible` (3-arg
visibility family), `pause` (the ParaToken 2-arg pause), `' moves'` (4-arg =
op 3), `' looks '` (3-arg = op 2's look/mood), `enters from offstage
left/right` (5-arg = op 18), and the `MX:` / `SFX:` channel pair.

## 5. Map — the byte-offset index

After each chunk's text, a `Map:` line provides an index that maps byte ranges
in the chunk text to characters and content types.

```
Map: <<128 35 0 1>> <<163 30 1 1>> ... <<-1 235 0 4>>
```

Each slot is parsed with `"%02d%02d%04d%2d%02d%02d%02d"` (symbol
`s__02d__02d__04d__2d__02d__02d__02_11c0_4c0e`) and logged by the engine as
`"Slot no. %d start %d end %d %s"`.

| Position | Field | Example | Meaning |
|----------|-------|---------|---------|
| 0 | startOffset | `128` | Byte offset into the chunk text where this slot begins |
| 1 | length | `35` | Number of bytes in this slot |
| 2 | charId | `0` | Which character this text belongs to |
| 3 | slotType | `1` | Content type (see below) |

### Slot types

| Type | Meaning |
|------|---------|
| `1` | Character speech (text spoken by the named actor) |
| `2` | Narration / scene description (charId 0) |
| `4` | Sentinel / end marker (startOffset = `-1`) |

The final slot is always `<< -1 length 0 4 >>` — a sentinel marking the end of
the index. The `length` here is the remaining unparsed bytes.

The first character-definition slots (type 1) typically map one per actor,
establishing their initial text block. The large type-2 slot covers the main
narration/script body. The Map enables the engine to quickly locate which
character "owns" any given position in the text for cursor highlighting and
playback.

---

## Encoding notes

- **Line endings:** CRLF (`\r\n`) throughout.
- **String escaping:** `\s` = literal space, `\0` = null terminator (within
  embedded C strings), `\r` = carriage return (title prefix).
- **Null bytes:** the padding block in the Header uses `0xF1` fill. Character
  names and title strings contain literal null bytes as C-string terminators.
- **Numbers:** all decimal, space-separated. Some fields are fixed-width
  zero-padded (`%02d`, `%04d`) in the format strings but the files use plain
  integers with space delimiters.

## How the engine loads a play

1. Read the `Header:` line → extract version, lengths, character count, scene ID.
2. Read `numChars` `Char:` lines → build the character table (name → bodyType →
   sprite set + voice).
3. Read `Chunk: N` → store the raw text in a text buffer.
4. Scan the chunk for `<< ... >>` commands, building an ordered instruction list
   of EventToken / ParaToken / ActionSet objects.
5. Read the `Map:` line → build the byte-offset index for character-to-text
   mapping.
6. During playback, the scene engine walks the instruction list, executing each
   command (enter actors, set poses, play sounds, speak text) in sequence.

## Engine references

Roles corrected 2026-10-09 after assembly-level verification: the
`FUN_1148_2xxx` functions below are **editor command recorders** — each
validates its arguments (assertion strings like "Trying to ... offstage
character" belong here) and then funnels through `FUN_1148_1829` to write
the opcode into the play text. The **playback applier is the
`Token*Instruction` class family** (located 2026-11-26 from the lifted image;
row below): it sits behind vtable dispatch and was previously misidentified
as `FUN_1148_24cb`.

| Function | Location | Role |
|----------|----------|------|
| `FUN_1148_1b16` | `main16_raw.c:24911` | EventToken constructor — parses `<< %hd ... >>` shot headers |
| `FUN_1148_1829` | `main16_raw.c:24681` | Editor command record funnel — all recorders below call this |
| `FUN_1148_22ee` | `main16_raw.c:25437` | Editor recorder — opcode 7 (speak assignment) |
| `FUN_1148_24cb` | `main16_raw.c:25635` | Editor command recorder — validates then records via `FUN_1148_1829`; NOT the playback ActionSet processor |
| `FUN_1148_27d6` | `main16_raw.c:25806` | Editor command recorder (same funnel) |
| `FUN_1148_2b64` | `main16_raw.c:25962` | Editor recorder — opcode 4 (facing) |
| `FUN_1148_2dee` | `main16_raw.c:26234` | Editor recorder — opcode 19 (actor state); NOT an instruction dispatcher |
| Playback applier | MAIN16.DLL `Token*Instruction` class family | Located 2026-11-26. Each instruction class has a class record (MAIN16 seg 44 `0x4212..0x4430`) and a VMT in its own code segment carrying its apply method: `TokenSpeechInstruction` seg 52 `0x10E0` (phase word at `+0x29`: 1 speaks the text at `+0x19`, 3 calls `0044:2CE3`), `TokenSoundInstruction` seg 53 `0x05CB`, `TokenPauseInstruction` seg 53 `0x06FB`, `TokenMainTitleInstruction` seg 53 `0x0888`, `TokenResetInstruction` seg 52 `0x16BB`, `TokenMaintInstruction` seg 52 `0x15A9`, `TokenPlayInstruction` seg 52 `0x14B6`, `TokenCommandInstruction` seg 53 `0x0349`, `TokenInsertInstruction` seg 52 `0x19B4`, plus `UpdateStageInstruction` / `UpdateCharacterInstruction`. [INFERENCE] each class is one opcode family; the opcode → class map is not pinned. In the lifted app's play only reset/maint/play/command/update instructions are ever built — speech, sound, pause, title and insert are not (`PLAN.md`, 2026-11-26) |
| `FUN_1158_1e01` | `main16_raw.c:29311` | ParaToken start-speaking — `<< %hd%s%s >>` for word-spotting |
| `FUN_1158_24f1` | `main16_raw.c:29506` | Text-buffer management — SubString ranges for speech |
| Format strings | segment `11c0` of MAIN16.DLL | All `scanf` templates for the above |
