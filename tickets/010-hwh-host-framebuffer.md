# Ticket 010 — hwh-host: window + 256-color double buffer

- **Phase:** 3 — Rendering
- **Depends on:** 001, 005 (realized palette)
- **Extends:** `recomp/crates/hwh-host/`
- **Original:** main window class `"blt_db_window_class"` (`FUN_1030_0be4`); double-buffer
  init `FUN_1030_0ed2` — two full-frame offscreen buffers **gFinal** (visible) +
  **gDressed** (staging); `BitBlt` `FUN_10f0_1651`; refresh
  (`"Refresh_gFinal___Causes_Refresh_Window"`); 8-bit color depth from
  `GETWINFLAGS` bit 0; scene dimensions in globals `0x11c0:0x4f48/0x4f4a`.

## Background

The original renders into two 8-bit 256-color surfaces and blits. We reproduce this
exactly: an indexed framebuffer (not RGB compositing), the realized palette from
`hwh-assets`, double buffering, and a presentation loop. Windowing via `winit` (the one
allowed dependency in this crate), presentation via a software blit into the window
surface. A **headless mode** (no window; render to in-memory buffer) is mandatory —
golden diffing runs headless.

## Tasks

- [ ] `Frame` type: width/height + `Vec<u8>` palette indices + realized palette handle;
      `gDressed` (staging) and `gFinal` (output) instances with explicit
      promote/copy ops mirroring the original's flow.
- [ ] winit window at the original scene size (from `0x11c0:0x4f48/0x4f4a`; default
      640×480 unless the globals say otherwise — check `src/util/module_utility.cpp`),
      integer-scaled if needed; blit gFinal each tick.
- [ ] Deterministic tick source replacing WM_TIMER (~30fps `FUN_1098_015b`) and the
      100 ms dialog timer (ID 99): a `TickClock` driven by fixed-step accumulation in
      real mode and by an explicit `step_tick()` in headless/match mode. Tick rate
      constant documented with its decomp evidence.
- [ ] Headless render target for `goldencap`-style output (indexed PNG dump per tick).
- [ ] Test: two-step promote produces identical bytes to a single composite in the
      static case; PNG dump round-trips palette indices exactly.

## Acceptance criteria

1. `cargo test -p hwh-host` passes; `cargo run -p hwh-app -- --headless --ticks 10`
   emits 10 indexed PNGs.
2. All pixels flow as palette indices until the final OS blit.
3. Tick source is injectable (real clock vs deterministic stepper) — no `Instant::now()`
   outside the real-mode adapter.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-host
grep -rn "Instant::now\|SystemTime" crates/hwh-host/src/ | grep -v "real" # expect no gameplay-path hits
```

## Checker notes

Confirm headless mode produces the same bytes as windowed mode for the same ticks
(a test proving this removes an entire class of match failures later). Confirm the
palette applied at blit time is the realized palette, not raw clut 999.
