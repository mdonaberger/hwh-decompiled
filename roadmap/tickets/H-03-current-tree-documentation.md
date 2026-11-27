# H-03 — Make repository guidance describe the current recomp tree

**Depends on:** H-01

## Why

The root showcase and several development documents describe deliberately swept implementations, while `.claude/CLAUDE.md` has a stale State section saying that no build exists. New work must start from `PLAN.md`, `HANDOFF.md`, and the actual `recomp/`/`work/recomp/` tree, not resurrect deleted architecture.

## Background the implementer needs

Project law binds the hard rules in `.claude/CLAUDE.md` even though its State section is stale. `PLAN.md` is the single source of truth; `HANDOFF.md` is current operational truth. The swept `decomp/`, `src2/`, and removed `port/` crates are archive-only and must never be restored, read, or rebuilt. Only `port/crates/hwh-tts` and `rustvoicetts` survive from the old port tree.

## Do

Update the State section of `.claude/CLAUDE.md` and the stale development guidance in `README.md`, `AGENTS.md`, `RUN.md`, and `CHANGELOG.md` so they identify the static Win16 NE lift, current arm64 build/lift inputs, retained TTS sidecar, and current acceptance path. Clearly label old-port performance numbers, baseline values, and historical commands as historical. Keep `README.md` useful as a showcase by linking to current developer guidance rather than turning it into a second plan. Leave `HANDOFF.md` ownership and any explicitly excluded handoff backup under the protocol in `H-01`. Do not restore any swept source to resolve a stale reference.

## Done when

No current-facing instruction sends an implementer to a swept tree; every document names `PLAN.md` as authoritative; current commands match checked-in scripts; and old-port goldendiff values cannot be mistaken for recomp measurements. Binding rules about determinism, error strings, generated files, baselines, and evidence remain verbatim where required.

## Verify

Perform a static link-and-path audit of every edited document and compare its state claims with `HANDOFF.md`, `PLAN.md`, `work/build_arm64_sp.sh`, and the actual retained directories. Search only for stale path references in current documentation; do not inspect deleted implementations through git history.

## Risks / unknowns

Historical documents may intentionally describe prior milestones. Label those sections instead of silently rewriting history. Any command not exercised in the current tree must be marked `[VERIFY]`, not advertised as freshly validated.
