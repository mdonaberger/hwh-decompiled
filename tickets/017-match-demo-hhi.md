# Ticket 017 — MATCH POINT: demo.hhi frame-identical playback

- **Phase:** 4 — Time & animation (integration)
- **Depends on:** 002, 003, 007–016 (all rendering/time tickets)
- **Produces:** the project's first certifiable match: `golden/match-reports/demo-hhi.md`

## Background

Everything so far is unit-verified; this ticket is the integration gate. The recomp
plays `demo.hhi` end-to-end in headless match mode — TTS stubbed with the golden
duration LUT from ticket 002's capture (per-line durations from `events.jsonl`; if the
LUT needs richer keys — e.g. (char, line-index) — build the minimal version here and
generalize in ticket 023) — and `goldendiff` compares it byte-for-byte against
`golden/demo-hhi-win98/`.

Expect a debugging phase: first diffs will cluster in (a) tick-rate assumption, (b)
anchor sign conventions, (c) z-order ties, (d) text wrap edges, (e) palette usage in
fades. The discipline: **fix the port, never special-case the diff** — if a frame can't
be matched, the decomp is the spec; find the line.

## Tasks

- [ ] `hwh-app --match --script demo.hhi --lut golden/demo-hhi-win98/events.jsonl
      --out golden/recomp-demo-hhi/` produces a capture session in the goldencap format.
- [ ] Wire a minimal TTS stub engine implementing `duration_of` from the LUT and
      emitting the same event stream shape (speech_start/stop at the LUT's ticks).
- [ ] Run `goldendiff golden/demo-hhi-win98 golden/recomp-demo-hhi`; iterate to zero.
- [ ] Record the debugging ledger in the match report: each divergence class found,
      root cause in the decomp, fix applied. This ledger is part of the deliverable —
      it's how later tickets avoid re-treading.
- [ ] Same pipeline for `bioclass.hhi` (second script exercises different opcodes; if
      it surfaces new divergences, they're in scope here).
- [ ] Update `recomp/PROGRESS.md`: flip all ported-function rows involved to `matched`.

## Acceptance criteria

1. `goldendiff` reports **0 divergent frames, 0 audio diffs (sfx segments), 0 event
   diffs** for `demo.hhi` **and** `bioclass.hhi` in LUT mode.
2. Match report committed at `golden/match-reports/demo-hhi.md` with the divergence
   ledger and the exact commands to reproduce.
3. No diff-special-casing anywhere in `recomp/` (checker greps for script-name
   conditionals, frame-number hacks).

## Verification (for checker)

```bash
cd recomp
cargo run -p hwh-app -- --match --script demo.hhi --lut ../golden/demo-hhi-win98/events.jsonl --out ../golden/recomp-demo-hhi
./target/debug/goldendiff ../golden/demo-hhi-win98 ../golden/recomp-demo-hhi   # exit 0
grep -rn "demo\|bioclass" crates/*/src/   # expect no script-name special cases
```

## Checker notes

Re-run the diff independently; inspect the match report's ledger entries against the
decomp citations; spot-check that LUT durations are consumed via the tick queue (not by
freezing frames). If any category is waived, the ticket is NOT done — a waived diff
must be explicitly re-scoped into a new ticket with a decomp-backed reason.
