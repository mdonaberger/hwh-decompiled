# TICKET-33d — Playback timing alignment to golden (runner defects)

- **Role:** worker (implementation, play_hhi.rs + player.rs)
- **Depends on:** 33c-2 (art rule is speech-keyed and waiting on this)
- **Gate:** director authorizes canonical re-freeze iff frozen diff ≤ 36.17

## Context (established, do not re-derive)

- durations.json schema (golden truth): `{play, source, playback_start_s:
  13.23, segments: [{text, start, end, dur} × 15] (VIDEO seconds; segment
  14 dur=null → clamp at the display freeze), notes[]}`.
- golden tick g ↔ capture frame p0(g+396).jpg; golden tick from seconds:
  `g = round(s·30) − 396` (validated: seg 0 start 13.23s → tick 1).
- Segment→para mapping (pixel-verified by the 33c-1 instrument + A3):
  segs 0–6 = narrator para (`<<7 0>>`, ticks ≈1–824), segs 7–8 = Gary
  (≈969–1061), 9–11 = Susan (≈1123–1515), 12–14 = Stella (≈1537–1800).
- op-5 (`<<5 617>>` etc.) = SOUND cue (snd resource → extracted WAV),
  NOT a tick hold — the inter-para gaps come from audio, per the
  corrected HHI_FORMAT.md.

## MUST DO

1. Fix `--lut` in `recomp/crates/hwh-app/src/bin/play_hhi.rs`: parse
   durations.json as JSON segments; keep the existing first-3-words
   matching convention to bind each speak op's text to its segment(s).
2. Paginate captions per segment: each segment renders during its golden
   span `[round(start·30)−396, round(end·30)−396]` — extend the Caption
   lifecycle (set-on-start/clear-on-stop) into a timed segment sequence
   for multi-segment paras.
3. Speak state (drives select_actor_art): spans = first-segment start →
   last-segment end of the bound para. Unmatched speak ops keep the
   current heuristic (report how many failed to bind).
4. op-5: play the WAV into the existing mixdown if the host path exists;
   otherwise record it as a timing no-op with a TODO(re) — do not invent
   an audio stack.
5. Re-decide V on the aligned grid: measure the frozen procedure at
   (62,24) and (61,23); keep the better; update the comment with both
   numbers.
6. Evidence: full suite + frozen render+diff output pasted. Target
   ≤ 36.17. Report the exact number either way — never fake it.

## MUST NOT

- Touch golden/, baselines meta, goldendiff, the parsers (hwh-hhi), or
  placement/sprite-selection logic (except the V constant per #5).
- Bash heredocs; agents never commit.

## Acceptance

`cargo test --release` green (extend tests where the new behavior is
pin-able: segment binding, tick conversion); frozen diff evidence; a
short table: speak-op → bound segments → tick spans.
