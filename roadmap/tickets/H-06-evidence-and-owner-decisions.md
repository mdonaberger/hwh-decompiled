# H-06 — Enforce evidence hygiene and owner-decision records

**Depends on:** H-01

## Why

The project mixes frozen golden facts, current recomp observations, historical old-port numbers, and exploratory hypotheses. Convergence is only meaningful if those classes cannot be silently interchanged.

## Background the implementer needs

Project law requires fresh measurements for gate verdicts, treats “no proof (blocked)” as distinct from “mismatch,” and forbids tuning through goldendiff. Existing `golden/baselines/*.meta.json` values describe the old port, not this recomp. `/tmp/hh/` tooling is volatile and cannot be cited as permanent evidence. Owner decisions remain open for goldendiff recovery, the measured 1.0-second intro lead, TimesLTStd font redistribution, printing, and `UNLOCK.EXE`.

## Do

Define a compact evidence record for observations and changes: date, commit, binary hash, input/play hash, build command, drive and environment hashes, exact command, artifact paths, and whether the result is observed, inferred, blocked, or historical. Establish where durable research notes live and how volatile tool output is promoted into the repository. Add an owner-decision register covering every open decision, the chosen option, date, and affected tickets; an absent answer is blocked, never implicit consent. Require `[INFERENCE]` or `[VERIFY]` on unresolved reverse-engineering claims and preserve exact error strings as behavior. Explain that goldendiff reports evidence and never selects a visual “improvement.”

## Done when

New gate and research entries use one evidence vocabulary; old-port pins are labeled historical; every open owner decision has an accountable record; no permanent citation relies solely on `/tmp/hh/`; and blocked work cannot be recorded as a passing or failing measurement.

## Verify

Audit representative `PLAN.md` entries and ticket artifacts against the record schema. Check that all five owner decisions link to the relevant roadmap tickets. This is a documentation/procedure check until later tickets produce measurements.

## Risks / unknowns

Excessive metadata can become unusable bureaucracy; keep the record limited to fields needed for reproduction and gate adjudication. Never rewrite historical observations to make them agree with newer expectations.
