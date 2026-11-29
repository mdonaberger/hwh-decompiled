# Hollywood High (1996) — from-scratch static recompilation

Reverse-engineering the 1996 Theatrix CD-ROM (HH16.EXE, MAIN16.DLL,
UNMAIN16.DLL, UNLOCK.EXE — all Win16 NE, in `iso_extract/`) into a **native
arm64 macOS (Metal) build on the owner's M1 MacBook Pro (2020)**.

**Authoritative plan: `PLAN.md` (repo root) — read it before any work.**
Strategy: static lift of the original NE binaries to C (pcrecomp-style:
`ne_codemap`/`ne_lift`/`difftest16`), a thin Win16 HAL, an ObjC++ Metal
presenter, and the retained RustVoiceTTS sidecar. Verification = per-function
`difftest16 --ne` (Unicorn) + goldendiff against the Mac OS 9 golden masters.

## State (2026-11-23, branch `attempt2`)

- The previous `decomp/`/`src2/` trees and seven `port/` crates were
  **deliberately swept** (`fe0c8e53`) and **stay deleted — never restore,
  read, or rebuild them.** Only `port/crates/hwh-tts` + `rustvoicetts`
  survive (the TTS sidecar).
- No build exists yet; the tree is inputs + `PLAN.md` + the sidecar.

## On-disk inputs (verified)

- `iso_extract/` — the four NE binaries + 16 `.RF` asset containers (recomp
  source of truth)
- `src/` — annotated C++ decompilation by subsystem (read-only reference)
- `golden/macos9/` + `golden/baselines/` — acceptance oracle (frozen pins)
- `extracted/` + `hollywood-asset-dumper/` — assets already decoded (10,972
  sprites, 915 WAVs, 2,910 strings; `clut 999` realization law in
  `hollywood-asset-dumper/src/palette.rs`)
- `port/crates/hwh-tts` — SVTTS engine reimplementation; `protocol.rs` = the
  stdio sidecar contract; `rustvoicetts` = its GUI
- `svtts.dll`/`svtran.dll` + `svtts/bin/` + `svref/svwin/` + engine-capture
  fixtures under `port/crates/hwh-tts/tests/fixtures/` — TTS golden oracles
- `keygen/` (live oracle), `HHI_FORMAT.md` (play-file law), `scripts/`,
  `tools/`, `example hhi/`, `fonts/`

## Commands (currently valid)

```bash
python3 keygen/keygen.py "M P 4"   # → "M 2 J" (the staged challenge's key; unlocks the version-100 plays)
cargo build -p hwh-tts && cargo test -p hwh-tts   # the retained sidecar
```

Binaries/assets locate the repo root via `HWH_ROOT` (or walking up from cwd).

## Hard rules (surviving project law)

- No floats in the game/render path; deterministic 30 Hz integer tick; actors
  never scaled
- Error strings are behavior — preserve verbatim
  (`"Too_many_rects_in_one_time_slice"`)
- goldendiff **measures, never tunes**; baseline changes require two
  identical consecutive runs + AMENDMENT re-freeze
- Gate verdicts = fresh measurements only; **"no proof (blocked)" ≠
  "mismatch"**
- Never fabricate RE claims — mark `[INFERENCE]`/`[VERIFY]` or `deferred`
- Never restore, read, or rebuild the swept trees (`decomp/`, `src2/`, swept
  `port/` crates) — owner directive; git history is archive only
- `.vm/` (gitignored Borland/Win31 VM) is legacy state, not part of the lift
  path

## Gotchas

- `README.md`, `AGENTS.md`, `RUN.md`, `CHANGELOG.md`, `HANDOFF.md` describe
  the swept trees and are stale — **`PLAN.md` is the single source of truth**
- `/tmp/hh/` RE tooling (ne3.py, fixparse2.py, engine_api_table.json) is
  volatile — regenerable, never cited as permanent evidence
- Root `README.md` is a showcase, not a dev guide

<!-- OMC:START -->
<!-- OMC:VERSION:4.13.0 -->

# oh-my-claudecode - Intelligent Multi-Agent Orchestration

You are running with oh-my-claudecode (OMC), a multi-agent orchestration layer for Claude Code.
Coordinate specialized agents, tools, and skills so work is completed accurately and efficiently.

<operating_principles>
- Delegate specialized work to the most appropriate agent.
- Prefer evidence over assumptions: verify outcomes before final claims.
- Choose the lightest-weight path that preserves quality.
- Consult official docs before implementing with SDKs/frameworks/APIs.
</operating_principles>

<delegation_rules>
Delegate for: multi-file changes, refactors, debugging, reviews, planning, research, verification.
Work directly for: trivial ops, small clarifications, single commands.
Route code to `executor` (use `model=opus` for complex work). Uncertain SDK usage → `document-specialist` (repo docs first; Context Hub / `chub` when available, graceful web fallback otherwise).
</delegation_rules>

<model_routing>
`haiku` (quick lookups), `sonnet` (standard), `opus` (architecture, deep analysis).
Direct writes OK for: `~/.claude/**`, `.omc/**`, `.claude/**`, `CLAUDE.md`, `AGENTS.md`.
</model_routing>

<skills>
Invoke via `/oh-my-claudecode:<name>`. Trigger patterns auto-detect keywords.
Tier-0 workflows include `autopilot`, `ultrawork`, `ralph`, `team`, and `ralplan`.
Keyword triggers: `"autopilot"→autopilot`, `"ralph"→ralph`, `"ulw"→ultrawork`, `"ccg"→ccg`, `"ralplan"→ralplan`, `"deep interview"→deep-interview`, `"deslop"`/`"anti-slop"`→ai-slop-cleaner, `"deep-analyze"`→analysis mode, `"tdd"`→TDD mode, `"deepsearch"`→codebase search, `"ultrathink"`→deep reasoning, `"cancelomc"`→cancel.
Team orchestration is explicit via `/team`.
Detailed agent catalog, tools, team pipeline, commit protocol, and full skills registry live in the native `omc-reference` skill when skills are available, including reference for `explore`, `planner`, `architect`, `executor`, `designer`, and `writer`; this file remains sufficient without skill support.
</skills>

<verification>
Verify before claiming completion. Size appropriately: small→haiku, standard→sonnet, large/security→opus.
If verification fails, keep iterating.
</verification>

<execution_protocols>
Broad requests: explore first, then plan. 2+ independent tasks in parallel. `run_in_background` for builds/tests.
Keep authoring and review as separate passes: writer pass creates or revises content, reviewer/verifier pass evaluates it later in a separate lane.
Never self-approve in the same active context; use `code-reviewer` or `verifier` for the approval pass.
Before concluding: zero pending tasks, tests passing, verifier evidence collected.
</execution_protocols>

<hooks_and_context>
Hooks inject `<system-reminder>` tags. Key patterns: `hook success: Success` (proceed), `[MAGIC KEYWORD: ...]` (invoke skill), `The boulder never stops` (ralph/ultrawork active).
Persistence: `<remember>` (7 days), `<remember priority>` (permanent).
Kill switches: `DISABLE_OMC`, `OMC_SKIP_HOOKS` (comma-separated).
</hooks_and_context>

<cancellation>
`/oh-my-claudecode:cancel` ends execution modes. Cancel when done+verified or blocked. Don't cancel if work incomplete.
</cancellation>

<worktree_paths>
State: `.omc/state/`, `.omc/state/sessions/{sessionId}/`, `.omc/notepad.md`, `.omc/project-memory.json`, `.omc/plans/`, `.omc/research/`, `.omc/logs/`
</worktree_paths>

## Setup

Say "setup omc" or run `/oh-my-claudecode:omc-setup`.

<!-- OMC:END -->
