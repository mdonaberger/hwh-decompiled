# Ticket 028 — Mac OS 9 golden reference (optional / parallel)

- **Phase:** 8 — Certification
- **Depends on:** 002 (harness patterns); independent of 017–027
- **Produces:** `golden/demo-hhi-macos9/` + a cross-reference note

## Background

Hollywood High shipped for Mac OS as well; the repo holds the Mac `.RF` resource forks
that the Win16 engine reads through UNMAIN16.DLL. A Mac OS 9 golden capture (QEMU PPC +
Mac OS 9, or SheepShaver) is a *second reference oracle*: it validates that our
engine-port decisions aren't accidentally Win98-VM-specific (palette, timing) and
gives a second script set if the Mac build's plays differ. The core recomp targets the
Win16 build's behavior; this ticket establishes how much the Mac build agrees with it.

## Tasks

- [ ] QEMU (or SheepShaver) Mac OS 9 VM recipe in `recomp/docs/golden-capture.md`
      (extension of the Win98 doc): install, capture method (screen recording at fixed
      cadence is likely the practical path), audio capture.
- [ ] Capture `demo.hhi` playback on the Mac build → `golden/demo-hhi-macos9/`.
- [ ] Cross-reference analysis: diff Mac vs Win98 captures; classify differences as
      (a) VM/timing artifacts, (b) build differences, (c) palette/audio differences.
      Document which recomp behaviors are shared vs build-specific.
- [ ] If the Mac build is behaviorally identical for playback: note it as a second
      certification oracle for ticket 029. If not: document the deltas and keep 029
      scoped to the Win98 oracle.

## Acceptance criteria

1. Mac capture exists and is reproducible per the doc.
2. Cross-reference note committed: expected-diff classification with evidence.
3. No recomp code changes unless a genuine port bug falls out (if one does, file it
   against the relevant ticket, don't fix inline here).

## Verification (for checker)

```bash
ls golden/demo-hhi-macos9/frames | head
cat golden/match-reports/macos9-crossref.md
```
Checker: confirm differences are classified with evidence, not hand-waved; confirm any
filed port bugs reference decomp lines.
