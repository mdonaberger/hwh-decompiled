# Ticket 029 — Certification + match report + docs

- **Phase:** 8 — Certification (final)
- **Depends on:** 017 (demo/bioclass match), 018, 023–027 (all features matched or
  explicitly scoped)
- **Produces:** the certification report, updated project docs, release notes

## Background

The project's definition of done: the recomp plays the known play corpus
**byte-clean against the original** across frames, non-speech audio, and events, with
the full modern feature set (TTS engines, settings) working on top, and the whole
pipeline reproducible from the docs. This ticket closes the loop.

## Tasks

- [ ] Full certification runs (Win98 oracle, LUT timing, headless):
      `demo.hhi`, `bioclass.hhi`, and **one fan play from `the_exchange/`** (a script
      neither sample play exercised — expect and fix any residual divergences; if the
      exchange play uses opcodes outside the corpus, extend coverage in this ticket).
- [ ] For each: committed match report in `golden/match-reports/` — commands, diff
      summary (frames/audio/events), LUT coverage %, known waivers (must be empty; a
      non-empty waiver list reopens work, per ticket 017's rule).
- [ ] End-to-end interactive pass (windowed, piper selected, settings round-trip)
      recorded as a manual checklist in the report.
- [ ] Docs: README section for the recomp (what it is, build/run, TTS engines +
      installation, match verification instructions, QEMU recipe pointer);
      `recomp/PROGRESS.md` finalized (every seeded row `matched` or explicitly
      deferred with reason); AGENTS.md touched only if workspace conventions changed.
- [ ] Tag the certifying commit (e.g. `match-demo-bioclass-exchange`) and note it in
      the reports.

## Acceptance criteria

1. `goldendiff` exit 0 on all three scripts (frames/events exact; audio exact outside
   LUT-masked speech ranges, per ticket 023's documented masking).
2. Match reports committed; all three show zero waivers.
3. Docs complete: a new contributor can build, run, install a TTS engine, and re-run
   the match verification from README alone.
4. `recomp/PROGRESS.md` has no rows left in `todo`/`porting` without a documented
   deferral.

## Verification (for checker)

```bash
cd recomp
for s in demo bioclass exchange-pick; do
  cargo run -p hwh-app -- --match --script $s.hhi --lut ../golden/*/$s/durations.toml --out /tmp/cert-$s
  ./target/debug/goldendiff <golden-session> /tmp/cert-$s   # exit 0 each
done
ls golden/match-reports/
```
Checker: independently re-run at least one certification end-to-end from the README
instructions on a clean checkout (no `target/`): if the docs can't get you to a
passing diff, the ticket fails.

## Definition of done for the project

Frame-identical, event-identical, non-speech-audio-identical playback of the corpus on
modern systems, with user-selectable local TTS engines — plus the receipts (reports,
ledger, reproducible harness) that make the claim checkable by anyone.
