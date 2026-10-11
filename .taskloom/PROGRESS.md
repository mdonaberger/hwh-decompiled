# PROGRESS.md — loop ticket board

Canonical ticket definitions: `tickets/NNN-*.md` (repo root). This board mirrors
their status; the loop works them in dependency order. Statuses:
`todo | doing | review | blocked | done`.

| # | Title | Status | Evidence / notes |
|---|-------|--------|------------------|
| 001 | workspace-scaffold | done | REVIEW.md: PASS (34→now 65 tests, build clean) |
| 002 | golden-capture-harness (Win98) | blocked | no Win98 SE image on machine; demo capture = external dep |
| 003 | golden-diff tool | done | tools/goldendiff implemented; first full BioClass run 2026-10-07 (1648 pairs) |
| 004 | hwh-assets .RF+Im08+PackBits | done | REVIEW.md: PASS (byte-exact fixture 39,780 B) |
| 005 | hwh-assets palette/audio/text | done | REVIEW.md: PASS (palette oracle 4/4; 915/915 WAVs) |
| 006 | unmain16 annotation | todo | reference-artifact ticket (src/ edits allowed) |
| 007 | hwh-hhi parser | done | REVIEW: 6/6 tests; Map semantics resolved |
| 008 | hwh-logic token tree | done | REVIEW: acts/paras verified demo+bioclass; keygen oracle 4/4 |
| 009 | hwh-logic opcodes | done | REVIEW: dispatcher tests green |
| 010 | hwh-host framebuffer | done | DoubleBuffer+TickClock+png round-trip |
| 011 | hwh-host layers | done | 3 layers, z-sort, dirty rects |
| 012 | hwh-host sprites/fades | done | blit_masked, spots, transitions |
| 013 | font/text engine | done | 94-glyph atlas from editor specimen |
| 014 | tick queue | done | seg-1120 semantics, 6 tests |
| 015 | animation records | **done** | stand-in director PASS: 78 tests green; anim.rs Cycle/MovePath/RecordPool + dispatcher asserts |
| 016 | movement + actor state | doing | slices 1-32c: no-camera, shot placement (29d/e), name→ACTR cast mapping (31), y-convention CLOSED (32a: draw = raw stored y; dy sweep + NCC confirm), pose-wiring negative test + incident root-caused (32b), overlay GEOMETRY SOLVED (32c: fg pos = fg.anchor − bg.anchor in gworld space; template-NCC + MAE grid; canonical **36.1746** @1689, suite 79/0). NEXT slice 33: pose sub-animation loop → caption ~4-row offset → op-4/16 facing+visibility |
| 030 | goldendiff frozen baseline | **done** | baseline.sh frozen; canonical chain …→43.36→41.18→40.74→**36.1746** (32c); pairs 1689 |
| 017 | MATCH: demo+bioclass | partial | bioclass oracle exists (user recording); demo capture missing |
| 018 | audio engine | todo | |
| 019 | TTS trait | todo | |
| 020 | TTS piper | todo | engine not installed |
| 021 | TTS espeak-ng | todo | engine not installed |
| 022 | TTS kokoro | todo | engine not installed |
| 023 | duration LUT | partial | --lut landed in play_hhi (bioclass durations) |
| 024 | settings window | todo | |
| 025 | dialog manager | todo | |
| 026 | select dialogs | todo | |
| 027 | registration UI | todo | keygen math already matched |
| 028 | macos9 reference | partial | QEMU VM exists; capture via user recordings |
| 029 | certification | todo | gates in OBJECTIVE.md #5 |

**Next action:** TICKET-016 slice 33 — (a) pose sub-animation loop: per-placement
pose ids must advance inside FUN_1058_1ea6's reset-to-1 cycle (actor_sprite()
is on disk; wire the per-actor frame counter), (b) caption ~4-row vertical
offset (render y31-33 vs golden y35-39 at 125-scale), (c) op-4 facing +
op-16 visibility decomp verification (log-only stub today). Canonical 36.1746;
work uncommitted for Mitch.

Counts: done 19 · doing 1 · todo 6 · blocked/external 4 (002, demo-capture, 020–022
engines) · partial 3.
