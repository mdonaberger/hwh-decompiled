# Readout — VIS-2 (play-screen rect)
## Summary
Investigated the reported ~16 px screen-bottom offset between the port theater and golden captures. Verdict: **no port bug — the VIS-88 diff numbers are a measurement artifact.** The port's play-screen rect is already exactly the original's law. Pixel-probed the chrome frame-line rect (slot-108 color 139,143,49) across three golden scenes/ticks (f00006, f00050=tick600, f00136=tick3990) and the corresponding port renders (f00000, f00600, f03990): both draw a **502×252** line rect at identical columns; rows differ by exactly the documented −2 registration shift (readout 000 §5). The editor composes through the same `hwh_host::compose`/`STAGE_ORIGIN` path — no divergent rect exists, no code change needed anywhere.

## Evidence
Decoded law (already pinned in `port/crates/hwh-host/src/compositor.rs`, EXE-cited): five MAIN.RF chrome strips 640×23 / 70×250 / 70×250 / 640×72 / 640×117 with anchors (0,0) (0,23) (570,23) (0,273) (0,344) (`MAIN16 11a8:03fb..04bb`, blit law `HH16 10f0:3e52`) → stage gap 500×250 at engine (70,23), frame line rows 22/273, cols 69/570 (engine 640×462 plane, raw capture registration (316,82)); port canvas = engine shifted up 2 rows → line rows 20/271, cols 69/570, interior (70,21)–(569,270).

Golden pixel probe (crop (315,81), line-color match |Δ|<90):
- f00006 / f00050 / f00136: line rows **23..274**, cols **70..571** — identical across scenes (static law confirmed; = engine rows 22..273, cols 69..570 under the (316,82) registration).
- Screen bottom fraction: golden 274/462 = **0.593**; port f00600/f03990/f00000 line rows 20..271 → 271/455 = **0.596** — 1.2 px-equivalent apart, well within the ticket's ±3 px acceptance. Width identical (502 px both).
- Composites: `/tmp/vis2_full.png`, `/tmp/vis2_lowerband.png` — screen bottom edge, caption band and EXIT sign align visually.

Artifact root cause: VIS-88's numbers (screen x→0.916/0.936, y→0.621/0.657) came from a low-threshold bright-pixel bbox that swept in the projector-beam glow, the EXIT sign art, and the bottom film-reel/projector art; those contents extend differently relative to the two different frame heights (462 vs 455), fabricating a ~16 px "offset". E.g. a luma>150 bbox over the lower band reaches y 460 (golden) vs 454 (port) — bottom-edge art, not the screen.

Gates (run once, end of round):
- `cargo test --workspace --release` → **1002 passed, 0 failed, 29 ignored** (97 suites, all "0 failed").
- `cargo clippy --workspace --all-targets --release` → 0 warnings.
- `hwh-play demo.hhi --first-shot-check` → **P1 DISPATCH SELF-CHECK PASS**.

## Files changed
none — investigation-only lane; the rect law was already correct and EXE-cited in compositor.rs.

## Issues / risks
- The test total moved 1001→1002 (a sibling lane added a passing test this round); no failures.
- VIS-88-style bbox measurements of bright art across different frame heights are unreliable for rect work; future visual tickets should probe the chrome line color or registration-shifted coordinates directly.

## Handoff to CEO (PLANNER)
VIS-2 can be closed as won't-fix/already-parity. The remaining visual tickets (VIS-1 apostrophe glyph, VIS-3 caption fill, VIS-4 OS9 facade) are untouched by this finding.

## Suggested decision
accept — close VIS-2 as measurement artifact; port theater rect parity confirmed numerically at three ticks with gates green.
