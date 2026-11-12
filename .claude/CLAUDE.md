# Hollywood High (1996) — decompilation & Rust port

Reverse-engineering the 1996 Theatrix CD-ROM (HH16.EXE, MAIN16.DLL, UNMAIN16.DLL, UNLOCK.EXE).
On this branch (`attempt2`) **`port/` is the only non-frozen tree** (Rust workspace);
`decomp/`, `extracted/`, `iso_extract/`, `golden/`, `keygen/`, `scripts/`,
`hollywood-asset-dumper/` are read-only inputs.

## Commands

```bash
cd port
cargo build --workspace --release
cargo test --workspace --release   # 1171 tests, 0 fail (2026-11-12)
./hwh.sh                          # editor GUI (default); ./hwh.sh <bin> [args…] launches any workspace binary
cargo run -p hwh-logic --release --bin hwh-play -- demo.hhi --first-shot-check

python3 keygen/keygen.py "6 K 7 B"   # → "M C B"
```

Binaries/assets locate the repo root via `HWH_ROOT` (or walking up from cwd).

## Key files

- `port/README.md` — **authoritative**: workspace layout, provenance law, full command list
- `port/PROGRESS.md` — per-function porting ledger, single source of truth (row format: root `PLAN.md:49`)
- `port/docs/` — evidence docs: FONT-LAW, INTRO-LANE, OVERLAY-LANE, SRC2-PORT, UNLOCK-HANDSHAKE, readouts/
- `HHI_FORMAT.md` — the `.hhi` play-file format law
- `decomp/*_raw.c` — raw Ghidra output (~173K lines, ground truth); `decomp/src/` — annotated C++ by subsystem
- `golden/baselines/*.meta.json` — frozen goldendiff baselines

## Hard rules

- std-only by policy; GUI/audio deps confined to `hwh-app` (winit/softbuffer/cpal), `hwh-editor-gui`/`rustvoicetts` (eframe/cpal)
- No floats in game/render path; deterministic 30 Hz tick (WM_TIMER analogue); actors never scaled
- Every ported module opens with `// law: <carrier path>:<lines>` citing Ghidra FUN ids; never fabricate RE claims — mark `[INFERENCE]`/`[VERIFY]` or `deferred`
- goldendiff **measures, never tunes**; baseline changes require re-freeze + AMENDMENT
- Error strings are behavior — preserve verbatim (e.g. `"Too_many_rects_in_one_time_slice"`)

## Gotchas

- **`AGENTS.md` and `RUN.md` are stale** (pre-`attempt2`): they say `recomp/` (now `port/`), `app/`/`.taskloom/` (deleted), `play_hhi` (now `hwh-play`/`hwh-scene`), MAE 12.90 (re-frozen to 8.5206 @ 1689 pairs). Trust `port/README.md` + `port/PROGRESS.md`.
- `/tmp/hh/` RE tooling (ne3.py, fixparse2.py, engine_api_table.json) is volatile — regenerable, never cited as permanent evidence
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
