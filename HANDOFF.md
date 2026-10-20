# HANDOFF — Hollywood High byte-identical recomp (written 2026-10-19, post-wave-62 — w62 close parent-verified, 5/5 gates)

Entry point for a fresh session. Written at HEAD `3d326120` — **tree
DIRTY**: the waves 56–62 night (landings, verdicts, the w62 hardening)
exist only as working-tree state (see Current state; the docket's §1
commit sweep is item one). If history looks corrupted, NEVER trust it —
re-derive from the workspace: `git log`, `recomp/PROGRESS.md`,
`recomp/PLAN.md` (the LIVE ROADMAP).


## Read order (sources of truth)

1. `PLAN.md` (repo root) — mission + architecture + **the LIVE ROADMAP**
   (2026-10-19, post-wave-56): the phase structure (PHASE 0 owner
   rulings → 1 data lanes → 2 PR-B → 3 the absent-DLL doctrine → 4 the
   editor lane → 5 the shell last), the O/S/B/D/F frontier taxonomy, and
   the 4-law standing doctrine. Start here.
2. `recomp/PROGRESS.md` — **the** ledger. Header = current state (pins,
   gate matrix, verification rules); dated addenda at the bottom = one
   per wave, 40–59. Header pins are law; re-sync after any re-freeze.
3. `recomp/target/w59-docket/DOCKET.md` — **the owner's morning docket**
   (the ruling queue): seven items compiled decision-ready, each with
   numbers, options, and a recommendation, plus a suggested order. The
   standing queue below just points at it.
4. `recomp/target/w50-brief/MORNING-BRIEF.md` — the running summary
   (built to be further summarizable; updated through wave 55 — for
   decisions the docket supersedes it).
5. `recomp/target/w59-geom/FINDINGS.md` — the wave-60 lane's executable
   preflight: the 005 geometry retry's trace-gated no-mount recipe (§4;
   improve-or-hold branches, needs no owner ruling).
6. `recomp/report-2026-10-18.html` — the independent agent's mission
   report (wave-54-era snapshot; its framing is internalized into
   PLAN.md with the deltas noted — don't reconcile from it directly).
7. `.taskloom/tickets/face-asm/FINDINGS.md` — the face/editor-lane law
   base (some entries now superseded by the w41+ selector/overlay laws —
   PROGRESS.md wins on conflict).
8. `recomp/docs/golden-capture.md` + `ticket-029-certification.md` +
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
- Suite floor: **35 suites, 1806/0** (chain 1767→1779→1795→1799→1806
  diff-verified; wave 58 added the scan engine's 14 + the shadow law's
  2; w62 re-measured count-neutral). Zero TODO/FIXME/unimplemented.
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
    All four corpus pins re-frozen w56–w58 (each meta carries its
    re-freeze's commit + bin sha; jjfood's meta bin sha bd138690 is the
    pocket-stage sha — audit-verified current, w59).
  - Engine gate: every render's log MUST contain
    `SVTTS speech engine up` (the svtts-sidecar binary must sit next to
    `play_hhi` — `--bin`-scoped builds drop it; rebuild `-p hwh-app`).
- **gd-cache law** (w58 census; docket §2): the bioclass HARD gate's
  byte-reproducibility currently rides warm `recomp/target/gd-cache`
  entries whose content is a parse-fix-era v1 (flipped) chain; a cold
  recompute reproduces only to Δ≈5e-4 and would FAIL the byte CMP. The
  cache is **append-only — NEVER clear or truncate it** — until the
  deliberate cold re-freeze lands (docket folds it into the τ-band
  landing; §2 option B).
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

## Current state (2026-10-19)

- HEAD `3d326120`; **the tree is DIRTY** — the whole waves 56–62 night
  is uncommitted (docket §1 lists the groups; the four untracked paths
  are the missable part: `title.rs`, `seg1000_scan.rs`,
  `assets/title-atlas.bin`, `tools/title_extract/`). Sweep the commit
  before anything else touches the tree.
- Pins (re-frozen through w58; bioclass NEVER moved — 0/1689 row-exact
  through every landing): **bioclass 8.5206 @1689 (0/1689 > 20 — the
  hard gate) · demo 3.4342 @181 (181/181 < 20) · 005 5.0950 @281 ·
  philned 4.8723 @506 (2 capture-floor rows t5/t20) · jjfood 7.8665
  @435.** Suite **1806/0**.
- Ledger closed: 100% (70/70 `FUN_`/`—` rows + 2 wrapper-band rows per
  the PROGRESS header recount — the w56 title-channel row is the newest
  `ported`); decomp census 1,957/1,957 + ~508 asm-only bodies;
  byte-exact .hhi save round-trip proven (open→record→save→reparse→
  rewrite fixpoint byte-identical).
- The night's landed surfaces (w56–58): **the title channel** (runtime
  card renderer `title.rs` + the harvest → carve-v2 40-glyph atlas + the
  op-9 hold law + the placement/beat-at-op-fire clear laws + measured
  onset/clear rows), **the delivery-fam gap sentinel** (the fam-0 GAP
  row blanks the unresolvable walk bridge; jjfood's 6 pocket rows
  −0.4185 each), **carve v2** (the sips-exact offline evaluator; every
  realized delta matched the offline prediction to the 4th decimal),
  **the shadow law** (the text layer's transparent index 255 IS black —
  `nearest_palette_weighted_excluding` + measured per-play shadow rows),
  **the seg-1000 scan engine** (FUN_1000_1f52 ported asm-exact,
  14 tests). One landing was gate-falsified and reverted clean: jjfood's
  title-card unclosure (w57; +0.1208/row — the h264 ink-density class;
  the card stays closed pending that lane).
- Wave-59 verdicts (read-only wave, no code changed): **the "title-bar
  stripe" is NOT chrome** — it is each play's own backdrop top rows;
  jjfood's 13.59 outlier is the cafeteria's painted MENU BOARD (backdrop
  Im08 170, SCENES1.RF) → the stripe-atlas lane is SUPERSEDED and its
  −0.3..−0.7 is owned by the ink-fidelity lane. Waves 57–58 re-audited
  ALL-PASS (5/5 gates byte-identical; one provenance erratum recorded:
  jjfood's meta bin sha bd138690 is the pocket-stage sha —
  audit-verified current). The pacing claims verdict-ed: philned k_vt
  4228 STALE (RATELAND stage-1 landed k23 0.897; the current pin fires
  4215); 005's walker E6 mass 0.00 confirmed; the sip 3150/3151
  quantization real but sub-resolution; E5's RATELAND deferral is DEAD →
  accept/decline.
- Waves 60–62 (closed; all parent-verified): **w60** — the 005 geometry
  retry A/B'd and HELD (`target/w60-blast/RULING.md`); the w60-review
  slop findings filed. **w61** — the slop cleanup landed
  behavior-neutral; the 10d0 quartet ported 1:1 asm-exact (18b2/1968
  ledger rows flip matched→ported; 70/70 {19,48,3}); the night audited
  end-to-end (`target/w61-audit/`, 4/4 PASS, 5/5 gates byte-identical);
  mission report `report-2026-10-19.html`. **w62** — the hardening wave
  (zero-render-delta law held): S1S4 title/talkcel hardening, N8
  renames in seg1000_scan.rs, the cold-refreeze runbook
  (`docs/cold-refreeze-runbook.md`), the warning sweep parent-verified
  (one test-cfg breakage found+fixed: seg1108 `fn key` restored
  cfg-gated); PopupGapPort 429'd with NOTHING landed (honest
  disposition; re-ticket pending); closed by the FULL FIVE-GATE SWEEP
  `target/w62-verify/` — GATE-BYTE-IDENTICAL ×5, corpus means matching
  pins to the 4th decimal. w62 review queue for the owner: the `neg`
  float-scan sign flag (hh16_1000.rs:1191/1193, possible dropped-sign
  porting gap) + the FUN_1060_023e a/b zero-store ambiguity — both
  REPORTED, untouched.
- The 16-wave run (waves 40–55) totals: jjfood 9.68→7.87 · demo
  4.70→3.45 · philned 6.04→4.93; bioclass + 005 byte-held; suite
  1725→1767; three gate-falsified reverts, each producing the correct
  law (the Tiffanie exit, PR-A's first form, the exit-ride park rows).
  The w40–55 law highlights live in PROGRESS's dated addenda — not
  repeated here.
- Mitch committed mid-run once (`46cc7788` "adding all the work from
  oct 17"); `3d326120` is the last commit — waves 56–62 sit uncommitted
  on top of it (docket §1).

## What to do next (the standing queue: the owner docket first)

**FIRST — `recomp/target/w59-docket/DOCKET.md` rules everything below
it.** All seven items are decision-ready (numbers, options, a
recommendation each); its suggested order:
1. **The commit sweep** (§1) — protect the night's seven waves of work; add the
   four untracked paths explicitly; never commit anything under
   `target/` render dirs.
2. **The gd-cache hazard** (§2) — keep the cache warm; fold the
   deliberate cold re-freeze into the τ-band landing.
3. **O — the metric ruling + PR-B** (§3): fix the golden-side 641→640
   chain squeeze (all five pins re-freeze) vs play-gating PR-A's
   engine-correct x-base (demo knowingly 1 px off); then PR-B's
   per-play realization LUT (jjfood −1.55 at its measurement render —
   re-measure at today's 7.8665; bioclass-keyed arm-A only). Evidence:
   `target/w48-fg/`, `target/w48-doorway/`, `target/w49-prb/SPEC.md`.
4. **O — the bioclass τ-band** (§4): Gary's para-end laugh ACTN 1605,
   port τ=1 vs golden τ=5 (the wave-26 jjfood precedent); two hunks;
   pin 8.5206 → ≈8.477; the FIRST bioclass re-freeze protocol is
   written end-to-end (`target/w54-captionband/DECISION.md`). GO
   recommended, inside the chain-fix cycle (the bioclass pin moves at
   most once per freeze cycle).
5. **O — the E5 laugh** (§5): one key (`ACT_LAW_PLAYS += "005"`); 13
   rows heal, row 666 disclosed-worsens (+0.8..+1.5) — NOT 0-worsen,
   so it is the owner's call (`target/w58-laugh/`). The deferral option
   is dead (w59 KvVerify; accept/decline only).
6. **Ink fidelity** (§6): the per-capture ink-density row for the
   h264/q85 capture family — the w57-falsified lane. It gates jjfood's
   card window AND the menu-board top-band slice; schedule it as the
   next code lane, before either.
7. **UI shell Q1–Q5** (§7): native toolkit + ported objects as logic;
   in-process Player; theatrix.ini + engines.toml; S1 first
   (`.ultrawork/TICKET-w58-ui-shell.md` — S1's toolkit-agnostic core
   can start the same day).

**WAVE 60 — RESOLVED: HELD** (A/B'd w60; `target/w60-blast/RULING.md`).
The original ticket, kept for the recipe:
the 005 geometry retry, `target/w59-geom/FINDINGS.md` §4 — the one
landable lane that needed NO owner ruling: play-keyed
`corpus_entry_x`/`corpus_staged_pos` + the 005 WalkProfile entry
(char 3: start (−72,69) → (257,68), N=41, arrival 3401, τ=2; no bank
pin — the walk cels are the Matt/Gus art class); the trace-equality
gate (the emitted `walk_trace.tsv` arm row + exactly 41 step rows);
one-render A/B vs **5.0950** with the w35-precedent branches —
improve/hold → land + re-freeze; worsen (the w35 +0.016 reappears) →
file an E5-style ruling packet, do NOT land. Honest expectation ≈
−0.02: the value is retiring the w36 "unblocked" promise with a
measurement. CloudMounter gates ONLY the Matt/Gus body-art byte-lock;
**the QEMU VM image is absent** — the blocker for ANY new capture
(ticket-003 included).

**Also queued (post-docket, D):** the measured_fire_page pacing lane
(unlocks jjfood's card window + the walk-open residuals); the pacing
epochs' remaining law work (`target/w57-pacing`); the UI shell S1–S5
as filed; the editor lane's remnants (the popup system, recorder
census depth, 1108_0bbd pump exit — the seg-1000 scan engine REMAIN
landed w58).
- Also new from w62: the PopupGapPort re-ticket (the popup-gap static
  port, unwired — the 429-killed lane) and the two WarnSweep review
  items above (report-only, no code).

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
- **`recomp/target/gd-cache` is append-only** — NEVER cleared or
  truncated (the bioclass pin's byte-reproducibility rides its warm v1
  entries until the deliberate cold re-freeze; docket §2).
- **The stripe-atlas lane is SUPERSEDED** (w59): the "title-bar stripe"
  is each play's own backdrop top band; jjfood's outlier is the
  cafeteria MENU BOARD (Im08 170, decoded in-census). No chrome-stripe
  atlas — the mass belongs to the ink-fidelity lane;
  `set_window_text_user_37` is a canvas-external no-op
  (hh16_tails.rs:680-683; no title-string surface exists anywhere).
- **jjfood's title-card unclosure is FALSIFIED** (w57: +0.1208/row on
  its 7 window rows — the h264 ink-density class) — do not re-attempt
  the card or the board slice before the ink-fidelity lane lands.
- **005's act-2 hazards are retired by LAW, not suppression** (w56): the
  reprise card never dispatches (the act law plays the first Map slot
  only) and THE END fires past the last scored row — no suppression
  knob may be added for either.
- **The w57-E4 "philned k_vt 4228" datum is STALE** (w59): RATELAND
  stage-1 landed k23 0.897; the current pin fires 4215 — cite
  PROGRESS:1417-1425, not the w57 sentence.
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
  gate held byte-identical through every landing since its freeze
  (w56–58 included; re-audited w59). A law-backed improvement
  re-freezes ONLY if ALL plays improve or hold (improve-or-hold law);
  every re-freeze restamps the meta (commit, engine, bin sha, note).
  Non-zero-worsen landings are OWNER material (the E5/RATELAND
  precedents; the w57 jjfood card revert is the enforcement).
- **One render-affecting code lane per wave** (or sequenced steps inside
  one lane with a gate per step); read-only census/spec lanes fan out
  freely (~5 subagents on `org-task`); the parent session is the
  director, ticket-writer, and work-checker.
- **Loop protocol per turn**: verify env → suite/gate spot-check → read
  the PROGRESS.md tail + `target/w59-docket/DOCKET.md` → pick the top
  item (docket rulings first; the `target/w59-geom` recipe is the
  no-ruling default lane) → dispatch (or land parent-direct if tiny) →
  five-play gate → recount/re-freeze → dated addendum in PROGRESS.md →
  refresh `progress.html` (`./update-progress-page.sh`) → commit. Cite
  hashes, not wave numbers (wave labels are session-scoped and collide
  across runs).
