# Readout — VIS-88 (visual sweep: port render vs golden captures)
## Summary
Tick-aligned visual comparison of the port's `demo.hhi` render against the golden VM captures (`demo-vm-capture`, tick-anchored via `frames_map.tsv`, epoch 1791780677.467 = tick 0). Compared play-open, mid-dialog (ticks ≈600, ≈3990), late-scene, and end states plus the theater-idle stills and OS9 UI stills. Rendered fresh port frames via `hwh-play --video /tmp/vs_demo` (5235 frames @ 30 fps). Measured geometry, caption metrics, glyph shapes, and colors numerically (PIL/numpy), not just by eye. Produced 4 actionable tickets (VIS-1..VIS-4); everything else checked out as parity or capture-artifact.

## Evidence
Method: port tick N ↔ golden frame at epoch offset N/30 s; golden window content 642×462 (x 315–956, y 81–542 capture-abs) ≈ port 640×455 canvas (aspect 0.712 vs 0.711) so window-relative comparisons are ~1:1. Composites at `/tmp/comp_t0.png`, `/tmp/comp_tick600.png`, `/tmp/comp_133s.png`, `/tmp/comp_end.png`; caption/EXIT zooms `/tmp/*_line2.png`, `/tmp/apos_*.png`, `/tmp/exit_*.png`.

**Confirmed parity (no ticket):**
- Caption typography and anchor: line width 302 px vs 303 px, glyph height 13 both, line start 0.188 vs 0.187 of frame width, caption top 0.688 vs 0.684 of frame height.
- Caption text content: identical (wording, spacing, double-space after sentences).
- Scene staging, actor placement, palette, beam/projector art, EXIT sign art, film-reel: visually indistinguishable per composite.
- Golden desktop wallpaper / OS9 menu bar / Finder windows in captures = capture context, not port scope (classified artifact).

**Actionable diffs → tickets:**
- **VIS-1 (High, engine)**: apostrophe glyph wrong — port renders a curly hook, original a straight vertical tick. Golden f00136 vs port f03990 caption zooms.
- **VIS-2 (Normal, engine)**: play-screen rect ~2.6% wider / ~6.8% taller window-relative; screen bottom 0.657 vs 0.621 of frame height (~16 px of 455). Screen-rect static across scenes in golden.
- **VIS-3 (Low, engine)**: caption fill flat RGB(203,217,163) vs golden core (220,222,168) — warm/shift + flat fill vs AA halo.
- **VIS-4 (Normal, GUI facade)**: OS9 window furniture (title bar "DEMO.HHI", close/zoom, grow bar) metrics pinned for the editor GUI facade decision.

## Files changed
none (read-only lane) — plus 4 new tickets `port/docs/tickets/VIS-{1,2,3,4}-*.md` and this readout.

## Issues / risks
- Golden captures are JPEG with VM-capture gamma/blur; my color numbers carry that bias (flagged inside VIS-3; the fix lane should re-derive from palette bytes where possible).
- Window-content bounds (642×462) measured from outline rows/cols ±2 px; VIS-2's ~3–7% rect deltas exceed that noise but a fix lane should confirm against a second capture (f00006 agrees today).
- Port `/tmp/vs_demo` frames are uncommitted artifacts; regenerate via the documented `hwh-play --video` command (needs `mkdir -p` first — the binary doesn't create the dir).

## Handoff to GUI/executor fix lanes
Pick up VIS-1 → VIS-2 → VIS-3 (engine) and VIS-4 (GUI) from the tickets; each ticket carries its own frame refs, regions, and acceptance criteria. VIS-4 must coordinate with the existing theater-idle Im08 chrome-strip lane. Analysis lane has no edits in flight; no shared-file conflicts.

## Suggested decision
accept — 4 tickets, priorities ordered, parity elsewhere verified numerically; proceed with VIS-1 first (cheapest, user-visible every captioned frame).
