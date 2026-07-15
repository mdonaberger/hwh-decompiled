# The `.hhi` Play File Format

> Reverse-engineered from `demo.hhi` and `bioclass.hhi` (the two sample plays
> shipped with Hollywood High), cross-referenced against the decompiled engine
> in `decomp/main16_raw.c` (segments 1148 ActionSet, 1158 ParaToken) and the
> annotated C++ in `src/scene/scene_manager.cpp`.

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
| 8 | costume | `9` | Costume/variant index |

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

### Scene & shot commands (EventToken family)

| Opcode | Format | Example | Meaning |
|--------|--------|---------|---------|
| `18` | `<< 18 charId sceneChange x y w h entryDir exitDir ... >>` | `<< 18 14 1 6 57 42 1 3 7 >>` | **Shot header** — establishes a new shot: which character is central, scene background, camera position (x, y), viewport (w × h), entry direction, exit direction, and additional blocking. The long form carries up to ~20 fields; the short form `<< 18 68 0 >>` is a minimal scene transition. |
| `9` | `<< 9 style \rTitle\0 alignment >>` | `<< 9 4 \rFriends\sForever?\0 0 >>` | **Title card / chapter caption** — displays a title overlay. The `\r` prefix and trailing alignment/style byte control rendering. |
| `5` | `<< 5 resourceId >>` | `<< 5 1538 >>` | **Sound cue** — plays a sound effect or background ambience. The argument is a resource ID into the `snd ` resources (maps to WAV files like `1538.wav`). |

### Speech commands (ParaToken family)

| Opcode | Format | Example | Meaning |
|--------|--------|---------|---------|
| `7` | `<< 7 charId >>` | `<< 7 6 >>` | **Speak** — the text following this command (until the next command or newline) is spoken by character `charId`. All text after `>>` and before the next `<<` belongs to this speech. |
| `17` | `<< 17 surface\0 replacement\0 >>` | `<< 17 minute\s\0 menete\0 >>` | **Word replacement / pronunciation spotting** — replaces the surface word ("minute") with a phonetic replacement ("menete") for the TTS engine. Used for words the synthesizer would mispronounce. |

### ActionSet instructions (actor movement & state)

These commands control an actor's pose, position, mood, visibility, and
entrances/exits. The engine applies them sequentially (per the ActionSet
processor in `FUN_1148_24cb`).

| Opcode | Format | Example | Meaning |
|--------|--------|---------|---------|
| `1` | `<< 1 charId poseId >>` | `<< 1 6 5 >>` | **Set pose** — changes character's pose/expression to `poseId`. |
| `2` | `<< 2 charId moodId >>` | `<< 2 6 4 >>` | **Set mood** — changes character's emotional expression to `moodId`. |
| `3` | `<< 3 charId x y >>` | `<< 3 3 115 50 >>` | **Move to position** — moves character to screen coordinates (x, y). |
| `4` | `<< 4 charId facing >>` | `<< 4 6 2 >>` | **Set facing/orientation** — `0` = front, `1` = left, `2` = right, `3` = back (approx). |
| `13` | `<< 13 pauseId >>` | `<< 13 1 >>` | **Action/beat** — triggers a character action or timing beat. |
| `15` | `<< 15 charId dx dy mode >>` | `<< 15 3 237 54 0 >>` | **Animate movement** — moves character by delta (dx, dy) with animation mode. |
| `16` | `<< 16 charId state >>` | `<< 16 6 0 >>` | **Set visibility** — `0` = becomes invisible, `1` = becomes visible. |
| `19` | `<< 19 charId count >>` | `<< 19 3 2 >>` | **Perform action sequence** — triggers a multi-step action (e.g. gesture, reaction) of `count` frames on character. |

---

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

| Function | Location | Role |
|----------|----------|------|
| `FUN_1148_1b16` | `main16_raw.c:24911` | EventToken constructor — parses `<< %hd ... >>` shot headers |
| `FUN_1148_24cb` | `main16_raw.c:25635` | ActionSet processor — applies position/orientation/pose/mood/on-offstage |
| `FUN_1148_2dee` | `main16_raw.c:26234` | ActionSet instruction dispatch — `%2hd%2hd%2hd%s`, visibility |
| `FUN_1158_1e01` | `main16_raw.c:29311` | ParaToken start-speaking — `<< %hd%s%s >>` for word-spotting |
| `FUN_1158_24f1` | `main16_raw.c:29506` | Text-buffer management — SubString ranges for speech |
| Format strings | segment `11c0` of MAIN16.DLL | All `scanf` templates for the above |
