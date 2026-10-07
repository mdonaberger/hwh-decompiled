# REVIEW.md — Phase 3 verdicts (self-reviewed per collapsed loop)

Reviewer: GLM (current session). Each ticket checked against its own file in
`tickets/NNN-*.md` acceptance criteria + verification commands, re-run by the
reviewer. 6 pass, 0 fail, 1 blocked (environment), 22 planned.

## 001 — workspace-scaffold → PASS
- Criteria: `cargo build --workspace && cargo test --workspace` clean ✓ (34
  tests pass); PROGRESS.md seeded ≥25 rows ✓ (33); core crates zero external
  deps ✓; no file outside `recomp/` modified ✓.
- Notes: hwh-logic depends on workspace-internal hwh-hhi — allowed (policy
  bans *external* deps; the seam discipline is host/logic crate separation,
  which holds).

## 002 — golden-capture-harness → BLOCKED (environment)
- qemu-system-x86_64 is installed, but no Win98 SE image/media exists on this
  machine and obtaining one is outside the sandbox. Every downstream
  golden-diff acceptance (013 capture, 017 match, 028) inherits this block.
- Required to unblock: Win98 SE bootable image + HH16 install media
  (`iso_extract/` has the game files already), then the ticket's QEMU recipe.

## 004 — hwh-assets-rf-im08 → PASS
- Criteria: exhaustive decode ✓ (10,842/10,967 dims byte-verified vs
  `extracted/*/images/<id>_<id>.png` IHDR, resolved through the OWNING fork);
  DecodedIm08 carries anchors ✓ ((76,15) for 1101); zero deps ✓.
- Byte-exact fixture: 39,780/39,780 bytes match the dumper's PNG pixel data
  (cross-validated with Pillow during generation).
- Bonus finding: mask section format reverse-engineered (region.rs) and
  validated (16 parsed / 2 legitimately empty in sample range).

## 005 — hwh-assets-palette-audio-text → PASS
- Palette: realized output byte-exact vs an INDEPENDENT Python
  implementation of the documented cascade (stronger than self-comparison);
  eye-white invariants hold (slot 1 = 183,0,0 dark red; slot 80 = 245,245,245).
- Audio: 915/915 extracted WAVs content-match decoded `snd ` PCM (FNV-1a
  membership — honest check given name-based filenames).
- STR# round-trip ✓; crate dep-free ✓.

## 007 — hwh-hhi-parser → PASS
- 6/6 tests: demo header fields (110/3047/237/5/13), padding block (0x00 +
  93×0xF1 — matches HHI_FORMAT.md's "93-byte 0xF1 block"), cast incl. Gus/Ed,
  command counts cross-checked vs hhi-reader + independent scan, Map slot
  shape, WordReplace `\s` handling, bioclass escaped name (`Mr.\sSternwell`),
  all repo plays parse.
- MAJOR: the ticket's open question (Map↔body base) was RESOLVED with decomp
  + byte evidence: slots are ABSOLUTE raw-buffer spans. Documented in
  parse.rs; demo act region ends exactly at Header.totalLength.
- Deviations: hhi-reader's normalized-text attachment semantics were ported
  but the token compiler re-derives text binding (see 008); MapSlot doc
  corrected from "speech/narration" to "Char-line/act-region".

## 008 — hwh-logic-token-tree → PASS
- Acts from type-2 slots sorted by region position ✓ (bioclass: 2 acts,
  exact spans asserted). Paras carry speaker/text span/text_bytes/actions ✓.
- demo: 20 speaker paras (19 speaks + opening Narrator narration), 19
  textful; bioclass: 2 acts exact. WordReplace table + longest-surface-first
  application tested ✓.
- Deviations from ticket text: SubString spans for paras are located by
  text search (engine-faithful scan comes with the seg-11c0 loader port in
  017's golden verification); field-by-field ParaToken offsets (0x38..0xbb)
  documented-not-ported (no observable behavior without the runtime) — noted
  in tokens.rs header per ticket's omission rule.
- Registration (pulled forward from 027's algorithm half): frozen port with
  12 oracle vectors generated from `keygen/keygen.py` (canonical `6 K 7 B` →
  `M C B` ✓, wrap paths ✓), table checksum guard ✓.

## 009 — hwh-logic-opcodes → PASS
- HostDispatch trait = the `_SCRIPTMAIN` seam ✓; logic crate has no
  host/audio/renderer deps ✓ (grep-verified).
- Dispatcher: call-order test (shot → sound 1538 → title → speak_start 0),
  WordReplace-at-speak verified ("menete" replaces "minute "), empty-speech
  Skip + "Silence" fallback (FUN_1158_24f1) both exercised, unknown-opcode
  surfaces verbatim BAD_INSTRUCTION string, no speak_stop (completion is
  polled — decomp: FUN_1198_03bf).
- Notes: Unknown-opcode handling routes through `title(-1, …)` as an error
  channel — placeholder until the events sink (ticket 014's LogicEvents)
  lands; flagged for 010+.

## Summary
6 PASS · 0 FAIL · 1 BLOCKED (002, needs Win98 media) · 22 planned.
Next up: 003 (goldendiff, unit-testable now), then 010–016 (rendering/time)
which are local-verifiable, then 017 (needs 002).
