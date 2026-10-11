# Ticket 009 — hwh-logic: opcode dispatch + instruction semantics

- **Phase:** 2 — Play files
- **Depends on:** 008
- **Extends:** `recomp/crates/hwh-logic/`
- **Original:** ActionSet processor `FUN_1148_24cb`, movement `FUN_1148_27d6`,
  animation `FUN_1148_2b64`, instruction dispatch `FUN_1148_2dee` (`"%2hd%2hd%2hd%s"`),
  get-instruction `FUN_1148_33a6` (~190 lines, errors
  `"Bad_instruction_type_in_ActionSe"`), speech orchestration `PrepareToSpeakText`
  `FUN_1158_1c24` (emits `"Silence"` on failure; guard
  `"Attempt_to_speak_an_empty_string"`), stop `FUN_1158_1eba`
  (`"Trouble_with_StopSpeech"`), text buffer `FUN_1158_24f1` (~640 lines — largest
  function in the scene code).

## Background

Opcodes (per `HHI_FORMAT.md`, confirmed in decomp):

| Op | Meaning |
|---|---|
| 1 | Pose(charId, poseId) |
| 2 | Mood/expression |
| 3 | MoveTo(x, y) |
| 4 | Facing(direction) |
| 5 | Sound(resourceId) → `snd ` resource (e.g. `<< 5 1538 >>` → 1538.wav) |
| 7 | Speak(charId) — following text belongs to this speaker |
| 9 | Title(style, text, alignment) |
| 13 | Beat(pauseId) |
| 15 | Animate(charId, dx, dy, mode) |
| 16 | Visibility(charId, state) |
| 17 | WordReplace(surface, replacement) — pronunciation override (e.g. `<< 17 minute\s\0 menete\0 >>`) |
| 18 | Shot(shot header: central char, background, camera x/y, viewport w/h, entry/exit direction; short form `<< 18 68 0 >>`) |
| 19 | Action(charId, count) |

This ticket turns ActionSets into executable intents the host can perform, through the
host/logic trait seam — logic never touches pixels or audio directly.

## Tasks

- [ ] Define the `HostDispatch` trait (the `_SCRIPTMAIN` function-pointer table as a
      Rust trait): the intents observed at the seam — pose change, mood, move, face,
      play/stop sound (HHI-command seam — NOT `FUN_1008_0ef8/100d/103c`, which are
      thing-engine field get/set forwarders, 33u), speak/start/stop with text +
      SubString, title, beat, animate, visibility, shot change, action list — plus
      query side (scene width/height globals `0x11c0:0x4f48/0x4f4a`).
- [ ] Port the dispatcher: walk ActionSets in order, translate each instruction to a
      `HostDispatch` call; preserve evaluation order and the failure paths (pool
      exhaustion / "bad instruction" errors are behavior — route them through a
      `LogicEvents` sink with the original message text).
- [ ] Port WordReplace (op 17) preprocessing: replacements apply to speech text before
      it reaches TTS (`SVTextToPhon` in the original); keep the substitution table
      per-ParaToken scoped exactly as the original does.
- [ ] Port the empty-string guard and "Silence" fallback verbatim (message text included).
- [ ] Unit tests: for each opcode, a synthetic ActionSet → expected `HostDispatch` call
      sequence (mock host in tests); WordReplace table scoping; empty-string guard.

## Acceptance criteria

1. `cargo test -p hwh-logic` passes with per-opcode dispatch tests.
2. `HostDispatch` is the ONLY way logic affects the world (no renderer/audio types in
   `hwh-logic`).
3. Original error strings preserved verbatim in an errors module.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-logic -- --nocapture
grep -rn "winit\|cpal\|hwh-host" crates/hwh-logic/src/   # expect no hits (trait seam only, hwh-host not a dependency)
```

## Checker notes

The checker should verify the dispatch tests assert **call order**, not just call sets,
and that op 17's replacement is applied to TTS input but NOT to displayed caption text
if the original distinguishes them (check `FUN_1158_1c24` vs text buffer `FUN_1158_24f1`
in `main16_raw.c` around lines 26488/29615 — document the finding either way).
