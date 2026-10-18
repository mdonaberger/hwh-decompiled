# HANDOFF — Hollywood High byte-identical recomp (written 2026-10-18, post-wave-55)

Entry point for a fresh session. Written at HEAD `85d58248` after the
16-wave autonomous run (waves 40–55, 2026-10-17→18). If history looks
corrupted, NEVER trust it — re-derive from the workspace: `git log`,
`recomp/PROGRESS.md`, `recomp/PLAN.md` (the LIVE ROADMAP).

## Read order (sources of truth)

1. `PLAN.md` (repo root) — mission + architecture + **the LIVE ROADMAP**
   (2026-10-18, post-wave-55): the phase structure (PHASE 0 owner
   rulings → 1 data lanes → 2 PR-B → 3 the absent-DLL doctrine → 4 the
   editor lane → 5 the shell last), the O/S/B/D/F frontier taxonomy, and
   the 4-law standing doctrine. Start here.
2. `recomp/PROGRESS.md` — **the** ledger. Header = current state (pins,
   gate matrix, verification rules); dated addenda at the bottom = one
   per wave, 40–55. Header pins are law; re-sync after any re-freeze.
3. `recomp/target/w50-brief/MORNING-BRIEF.md` — the running summary
   (built to be further summarizable; updated through wave 55).
4. `recomp/report-2026-10-18.html` — the independent agent's mission
   report (wave-54-era snapshot; its framing is internalized into
   PLAN.md with the deltas noted — don't reconcile from it directly).
5. `.taskloom/tickets/face-asm/FINDINGS.md` — the face/editor-lane law
   base (some entries now superseded by the w41+ selector/overlay laws —
   PROGRESS.md wins on conflict).
6. `recomp/docs/golden-capture.md` + `ticket-029-certification.md` +
   `unemitted-inventory.md` — capture recipe, cert report, the ~508
   asm-only bodies.

**Stale, do not resume from:** `.taskloom/{STATUS,OBJECTIVE,PROGRESS,
LOOP_ACTIVE}.md` (the old loop era), `RUN.md` + `app/` (the superseded
Electron recomp), the pre-w40 `target/w26`-style refs (gate.sh was
purged with the pre-w36 tools — see Environment).

## Environment (mandatory)

- Toolchain (homebrew rust 1.96 is dyld-broken): from `recomp/`,
  ```
  env -u RUSTC PATH="/Users/mitch/.cargo/bin:/usr/bin:/bin" /Users/mitch/.cargo/bin/cargo +stable test --workspace
  ```
  Suite floor: **35 suites, 1767/0**. Zero TODO/FIXME/unimplemented.
- **The five-play gate** (run before AND after any landing; the pins are
  law, `golden/baselines/*.meta.json` carries each play's frozen
  `render_flags` + provenance):
  - bioclass: `tools/goldendiff/baseline.sh bioclass` (the only play
    baseline.sh pins; gate mode = render+diff+cmp, exit 1 on any diff).
  - The four corpus plays: manual replication with flags verbatim from
    each meta's `render_flags` — see the executable pattern in
    `target/w55-gate/` history or `git log -p` on any wave-51+ commit.
    **philned needs `--render-clamp-tick 9182`** (the chain default 1688
    predates the fox). Diff crop for corpus plays: `316,84,957,539`.
  - Engine gate: every render's log MUST contain
    `SVTTS speech engine up` (the svtts-sidecar binary must sit next to
    `play_hhi` — `--bin`-scoped builds drop it; rebuild `-p hwh-app`).
- **Disk discipline**: renders are ~7 GB each in frames. Private
  `TMPDIR=$(mktemp -d)` per render; STRIP frame trees after probing
  (keep perframes/logs/events); the disk hit 100% twice during the run.
- House gotchas: concurrent renders need private TMPDIRs (span wavs
  collide); `target/` pre-w36 artifacts + `tools/dis_ne.py` +
  `tools/ne_relocs.py` were purged (laws survive in PROGRESS.md +
  `target/w40-selector/`; re-derive via `exports_ne.py` or capstone);
  verified MAIN16 anchors: seg 1050 file base 0x1AE00, 10b0 = 0x39200,
  DGROUP = 0x8c000 (string-proven).
- Z.ai subagents: use `org-task` (the fleet pattern); 5-hour lifetime;
  on admission errors, work parent-direct.

## Current state (2026-10-18)

- HEAD `85d58248`, tree clean. Pins (all re-frozen with provenance):
  **bioclass 8.5206 @1689 (0/1689 > 20 — the hard gate, NEVER moved by
  a landing) · demo 3.4463 @181 (181/181 < 20) · 005 5.2729 @281 ·
  philned 4.9335 @506 (2 capture-floor rows t5/t20) · jjfood 7.8723
  @435.**
- Ledger 71/71 landed; decomp census 1,957/1,957 + ~508 asm-only bodies;
  byte-exact .hhi save round-trip proven (open→record→save→reparse→
  rewrite fixpoint byte-identical).
- The 16-wave run's totals: jjfood 9.68→7.87 · demo 4.70→3.45 · philned
  6.04→4.93; bioclass + 005 byte-held throughout; suite 1725→1767.
  Landed law highlights: the mouth selector (1050:0762, api+0x0c
  SET_CEL), op-16 deferral, talk-cel twin/fam, THE OVERLAY REMOVAL
  (−0.91, the record), the ring order + extent law, the act page-clock,
  draw-then-hide, fox SPEC B, the walk defers + Lucille's corrected
  anchor (+442, not −47), the span arms, op-14 VISIBILITY (a wave-19
  doctrine corrected), the t0 hoist, the JJ fam rows. Three landings
  were falsified by their own gates and reverted clean (the Tiffanie
  exit, PR-A's first form, the exit-ride park rows) — each revert
  produced the correct law on re-adjudication.
- Mitch committed mid-run once (`46cc7788` "adding all the work from
  oct 17" — the philned mouth files + his report HTML); everything since
  is committed on top.

## What to do next (the queue, classified O/S/B/D/F)

**PHASE 0 — owner rulings first** (both packets prepared; nothing was
changed unilaterally):
1. **O — the metric-chain ruling**: the frozen chain's golden-side
   641→640 squeeze mis-samples demo; PR-A's engine truth is decoded and
   golden-verified on all 8 overlays (`fg_canvas = (59+ax, 14+ay)`).
   Fix the chain (all five pins re-freeze) or play-gate. Evidence:
   `target/w48-fg/` + `target/w48-doorway/`. **PR-B (jjfood −1.55
   estimate, seed tables measured ×5 plays, `target/w49-prb/`) waits.**
2. **O — the first-bioclass-refreeze ruling**: Gary's laugh ACTN 1605 at
   τ=1 vs the golden's τ=5 (the wave-26 jjfood precedent). GO packet +
   protocol at `target/w54-captionband/DECISION.md` (expected ≈8.477).

**PHASE 1 — data lanes, no ruling needed**:
- **S — THE TITLE LANE** (the next big one, fully censused:
  `target/w55-title/`): 8 cards × 5 plays; one placement law (canvas
  x=320 centered, top y=172, pitch 45, leading `\r` = blank line, face
  (216,222,87)+shadow, z over actors); op-9 style = hold seconds
  (CONFIRMED vs MAIN.RF BLTd 208's own dialog; the port's
  trailing_fire_ticks already implements the hold). Renderer = a
  harvested 40-glyph atlas (the caption-atlas precedent) or per-card
  ink masks. Bounds: **005 −0.197 (the headline) · philned −0.109 ·
  demo −0.022 · jjfood −0.021 · bioclass 0.000 byte-flat**. Falsifier:
  005's act-2 reprise card never displays in the golden.
- **S — the `delivery_fam_at` gap ticket** (the JJ walk-boundary pocket,
  ≈−0.005; one payload cannot restate both the base and strip consumers).
- **D — walk bounded-opens** (documented in `walk.rs`; the ctor speed
  literal 20 vs corpus-fit 8; 2fps captures cannot arbitrate N).

**Blocked:** B — ticket-003 audio (needs a play-anchored full-play
capture; the phantom-cue prediction stands); B — CloudMounter offline
(005 geometry FIX-SPEC + the Matt/Gus body byte-lock).

**Editor lane remains (D):** the popup system (law unmapped), recorder
census depth, seg-1000 scan engine, 1108_0bbd pump exit. **Shell (last,
D):** tickets 024–027 (all four DlgProcs already ported 1:1).

## Never-touch list (floor / falsified — do not "fix")

- **Never model the recorder** (the CEO ruling): 46.8% recorder tone +
  13.7% capture chain + ~39% era-encoder = 0% code-addressable (the
  r1750 certified floor). philned's t5/t20 click-latency pair is floor.
- **The frozen goldendiff chain is the comparison spine** — changing it
  (crops, resampler, the 641→640 squeeze) is the PHASE 0 owner ruling,
  never a side effect of a landing.
- Chrome961 well band = registration floor (draw byte-exact; the offset
  is chain geometry). NO code change.
- Registration law frozen (keygen oracle; judge-approved crop A/B).
- op-14 **sel≠0 = actor visibility** (landed w54); the **sel-0 class**
  remains the SUND audio host call, log-only — no fade rendering exists
  anywhere in seg 1028.
- The mood-head overlay law is DEAD (w44: crop-of-body art, not a head
  swap) — do not resurrect. The z-sort painter is DEAD (ring order,
  w45/46/47). The "exit suppression" for Tiffanie is FALSIFIED (she
  parks on the block-3 counter stack, w48). The walk-bank "triple" ids
  at JJ's exit window were anchor illusions (w53).
- Mouth pieces follow the DECODED selector arithmetic (w41:
  `id = base + 30 + v20·5 + class`); the per-body-measured-offset model
  is dead. Data streams (mouth/talkcel/delivery/face/exitride/staged_
  stack/WalkProfile) are the sanctioned carries for SVTTS-absent data —
  print provenance, validate on reproduction %, never fit row-by-row.

## Working agreements (from Mitch, standing)

- **1994 Borland C++ hat**: the ASM holds ALL answers; when asm admits
  both a byte-accurate-but-inhuman and a natural Borland-era reading,
  prefer the latter.
- **No stubs without a decoded contract** (the 33f/q/r/t purges are the
  precedent). Every landed claim carries a command, a number, and a
  file:line anchor.
- **Census first, always** — one probe is an anecdote; the sweeps are
  the law. **The whole-render gate outranks the spec** (three landings
  died on their own gates and were reverted clean the same night).
- **Byte pins are the regression anchor**: bioclass's 0/1689 row-exact
  gate held through 24 consecutive landings. A law-backed improvement
  re-freezes ONLY if ALL plays improve or hold (improve-or-hold law);
  every re-freeze restamps the meta (commit, engine, bin sha, note).
- **One render-affecting code lane per wave** (or sequenced steps inside
  one lane with a gate per step); read-only census/spec lanes fan out
  freely (~5 subagents on `org-task`); the parent session is the
  director, ticket-writer, and work-checker.
- **Loop protocol per turn**: verify env → suite/gate spot-check → read
  the PROGRESS.md tail → pick the top O/S item → dispatch (or land
  parent-direct if tiny) → five-play gate → recount/re-freeze → dated
  addendum in PROGRESS.md → refresh `progress.html`
  (`./update-progress-page.sh`) → commit. Cite hashes, not wave numbers
  (wave labels are session-scoped and collide across runs).
