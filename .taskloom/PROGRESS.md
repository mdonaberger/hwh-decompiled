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
| 015 | animation records | **review (BLOCKED: commit gate)** | re-scoped behavioral port; 71 tests green; A/B render pixel-identical; staged, commit blocked by security hook (see BLOCKED) |
| 016 | movement + actor state | todo | cast→sprite mapping (Susan family) = the MAE-mover; walk rate UNPINNED (no oracle) |
| 030 | goldendiff frozen baseline | todo | NEW (015 finding): baseline procedure unreproducible; pin crop+cache+committed MAE |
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

**Next action:** TICKET-015 — port FUN_1068_0290/0ea7/2499/3cdd/4e4e (seg 1068
animation records) into `recomp/crates/hwh-host/`, with mode-flag matrix, pool
exhaustion, sound-at-frame, and op-15 deserialize tests.

Counts: done 16 · doing 1 · todo 8 · blocked/external 4 (002, demo-capture, 020–022
engines) · partial 3.
