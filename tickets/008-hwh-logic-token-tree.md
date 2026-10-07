# Ticket 008 — hwh-logic: token tree

- **Phase:** 2 — Play files
- **Depends on:** 007
- **Extends:** `recomp/crates/hwh-logic/`
- **Original:** `src/scene/scene_manager.cpp`; decomp `main16_raw.c` segs 1148/1158

## Background

The engine doesn't interpret `<< >>` commands directly — it compiles the parsed play
into an internal token tree, mirroring the original's structures:

- **SceneToken** (ctor `FUN_1148_02f8`, ~880 lines) — top-level scene state compiled
  from Header + Chars + Chunks.
- **EventToken** (ctor `FUN_1148_1b16`, ~300 lines; creation `FUN_1148_196e`) —
  enter/exit/speech/movement events. Strings in the decomp name the semantics:
  `_enters_from_offstage_left/right`, `_exits_right`, `_faces`,
  `_becomes_visible/invisible`.
- **ParaToken** (ctor `FUN_1158_02ea`, ~540 lines) — a paragraph of script text with
  `SubString` ranges marking which slice of text belongs to which speaker/action —
  these ranges drive TTS timing and word highlighting.
- **ActionSet** (processor `FUN_1148_24cb`) — instruction lists per event.

## Tasks

- [ ] Define the Rust types `SceneToken`, `EventToken`, `ParaToken`, `ActionSet`,
      `SubString` mirroring the originals' fields as evidenced by the ctors
      (fields the ctors never read may be documented-but-omitted; note each omission).
- [ ] Port the compile path: parsed `Play` → token tree, with construction **order**
      matching the ctors (order is observable via allocation-sensitive error paths and
      Map byte offsets — preserve it).
- [ ] Keep `SubString` ranges exact — ticket 013 (text highlighting) and 023 (duration
      LUT) key on them.
- [ ] Dump tooling: `hwh-logic` exposes a `debug_dump(&SceneToken) -> String` used by
      tests; the dump format is stable and committed as a golden text fixture for
      `demo.hhi` + `bioclass.hhi` (regenerate deliberately; diff-checked in CI).
- [ ] Tests: compile both sample plays; assert fixture equality; hand-verify 3
      nontrivial ParaToken SubString ranges against the script text (checker will
      spot-check the same ones).

## Acceptance criteria

1. `cargo test -p hwh-logic` passes with committed dump fixtures.
2. Every field/behavior from the ctors is either ported or documented as omitted.
3. Construction order documented in code where the original's order is observable.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-logic -- --nocapture
```
Checker: open `src/scene/scene_manager.cpp` next to the Rust ctors and confirm the
field sets correspond; confirm dump fixtures exist under
`crates/hwh-logic/tests/fixtures/`.
