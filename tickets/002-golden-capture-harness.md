# Ticket 002 — QEMU golden-capture harness (goldencap)

- **Phase:** 0 — Foundation
- **Depends on:** 001
- **Creates:** `recomp/tools/goldencap/`, `recomp/docs/golden-capture.md`
- **Reference:** original runs under QEMU + Windows 98 SE (x86-64 host)

## Background

Console recomp projects verify against the original binary. Ours can't byte-diff an NE
binary, so the verification substrate is **golden capture**: recordings of the original
playing a known script, reduced to (a) per-tick 256-color indexed framebuffer PNGs,
(b) mixed PCM audio, (c) an event log (tick numbers, speech start/stop, per-line speech
durations). The game is deterministic (no PRNG, integer ticks — see PLAN.md), so two
clean runs of the original must produce identical captures. That determinism check is
this ticket's match point.

Windows-side capture approach: run HH16.EXE inside QEMU with a fixed VM state, drive the
playback (menu → open `demo.hhi` → Play) via scripted QEMU monitor `sendkey`/VNC input,
and grab frames. Prefer **capture inside the guest** over VNC frame grabs when feasible
(a small guest-side helper that snapshots the primary surface or screenshots the window
on each WM_TIMER tick is more faithful and avoids tearing); fall back to VNC @ fixed fps
if a guest helper is too invasive. Audio: QEMU audio backend dumped to WAV
(`-audiodev ...,out.filename=`) or guest-side WAV recording.

## Tasks

- [ ] Install and document QEMU setup in `recomp/docs/golden-capture.md`: Win98 SE image
      creation, HH16 install from `iso_extract/`, VM snapshot discipline (fresh snapshot
      per run), fixed CPU count (`-smp 1`), no network, RTC baseline — anything that
      could inject nondeterminism must be pinned and documented.
- [ ] Implement `goldencap` (Rust bin, std-only + `png` encoder allowed): orchestrates a
      QEMU run (spawn with monitor socket), streams scripted input, collects frame
      captures + WAV, and emits a session directory:
      ```
      golden/<name>/
        meta.toml          # script file, tick rate, capture mode, date, VM hash
        frames/000001.png  # 8-bit indexed (palette appended as PLTE), one per tick
        audio.wav          # 22kHz mono 16-bit mixdown
        events.jsonl       # {"tick":N,"event":"speech_start","char":k,"line":j,"dur_ms":D} etc.
      ```
- [ ] Capture the first reference: `golden/demo-hhi-win98/` — the original playing
      `demo.hhi` end-to-end.
- [ ] Run the harness **twice** and confirm the two sessions are identical (frames,
      audio, events). Any nondeterminism must be root-caused (usually input timing or
      wall-clock in the launcher, not the game) and pinned before this ticket closes.

## Acceptance criteria

1. `cargo run -p goldencap -- record --vm win98 --script demo.hhi --out golden/demo-hhi-win98`
   completes and produces the session layout above.
2. Two consecutive recordings diff clean (use ticket 003's tool if it lands first, else
   `shasum` over frame files + audio + events).
3. `recomp/docs/golden-capture.md` is complete enough that a fresh machine can reproduce
   the harness (VM creation steps included).

## Verification (for checker)

```bash
ls golden/demo-hhi-win98/frames | head      # sequential 6-digit PNGs
cat golden/demo-hhi-win98/events.jsonl | head
# determinism: compare two sessions
diff <(cd golden/demo-hhi-win98 && shasum -a 256 frames/*.png audio.wav events.jsonl) \
     <(cd golden/demo-hhi-win98-run2 && shasum -a 256 frames/*.png audio.wav events.jsonl)
```

## Checker notes

The events log must contain per-line **speech durations in ms** — ticket 023 (duration
LUT) depends on them; if the capture can't recover durations (no visible cue), flag it
now and propose a guest-side hook into the SV sync message (`SVSyncMessages`, case 999)
as follow-up before 017. Frames must be 8-bit indexed with the realized palette
embedded, not RGB re-encodings — the recomp side diffs indexed buffers directly.
