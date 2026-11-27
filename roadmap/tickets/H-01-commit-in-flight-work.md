# H-01 — Commit the uncommitted 2026-11-26 work as logical commits
Stage: Hygiene (pre-measurement) · Depends on: none · Blocks: H-02..H-09, and every ticket that edits a file listed below · Size: M

## Why
All of the 2026-11-26 speech/HAL session is uncommitted (HANDOFF.md:82). `git status --short` on HEAD `0c480c04` shows 24 modified tracked files and 13 untracked new paths. Until it is committed, every later ticket edits files on top of an unrecorded diff of 2,800 insertions / 877 deletions (`git diff --stat`), and a single bad checkout or stash loses the whole session (protocol v2, the sidecar, the speech HAL, the font module, the protocol law doc).

## Background the implementer needs
- The work was written in an EARLIER session, so the eval `commit` namespace sees all of it as "Unrecorded": `commit.draft()` preselects NOTHING. You must select by path with `take(...)` / `only(...)`. Read `help://eval/commit` once before starting.
- NEVER use `git add`, `git commit`, `git stash`, `git reset`, `git checkout --`, `git restore` (repo rule + commit-namespace rule).
- Changed paths, grouped by concern (from `git status --short` / `git diff --stat`):
  - Speech engine crate: `port/crates/hwh-tts/src/{bin/svtts-proto.rs,lib.rs,protocol.rs,surface.rs,voice.rs}`, `port/crates/hwh-tts/src/sv/{engine.rs,engine_tables.rs,mod.rs,param.rs}` (modified); `port/crates/hwh-tts/src/bin/sv-session.rs`, `port/crates/hwh-tts/src/sv/sync.rs` (new). Content summary: HANDOFF.md:57-61.
  - Speech HAL: `recomp/hal/svtts_mac.c`, `recomp/hal/svtts_mac.h` (new), `recomp/game.c` (comment-only diff naming svtts_mac.c). Its integration hunks live inside `recomp/hal/kernel16_mac.c` (17 name resolutions → `FFF0:0200..0210`), `recomp/hal/user16_mac.c` (`svtts_pump()` in `hal_pump_timers`), `recomp/hal/missing_stubs.c` (window-message id law) — HANDOFF.md:64-65. Those three files ALSO carry unrelated bring-up hunks.
  - Fonts: `recomp/hal/font_mac.c`, `recomp/hal/font_mac.h` (new, CoreText rasterizer; face map at font_mac.c:4-14), `fonts/TimesLTStd-{Bold,ExtraBold,Roman,Semibold,SemiboldItalic}.otf` (new, binary). `recomp/hal/gdi16_mac.c` (963-line diff) calls it but also carries other changes. `work/build_arm64_sp.sh` adds `-framework CoreText` (needed by font_mac.c) plus the safe swap-in build logic.
  - Other HAL/app bring-up: `recomp/app/{app_shell.mm,main.c,main_arm64.c,splash.c}`, `recomp/hal/{cpu_platform.c,mmsystem_mac.c}`, `recomp/present/{metal_present.h,metal_present.mm}` (includes the framebuffer height change 455 → 460, e.g. `git diff recomp/app/splash.c`).
  - Docs: `docs/speech-protocol.md` (new, 323 lines), `PLAN.md` (+128 lines: the `## 2026-11-26: the SoftVoice surface is wired; the play still does not speak` entry at PLAN.md:11186).
- Must NOT be committed: `HANDOFF.round138.md.bak` (untracked stash; keep it on disk, do not delete) and `HANDOFF.md` (gitignored at `.gitignore:534`; keep on disk). `fonts/.DS_Store` is ignored by `.gitignore:126` — leave it.
- Licensing [VERIFY / OWNER DECISION]: `TimesLTStd-*.otf` are commercial Linotype/Adobe "Times LT Std" font files [INFERENCE from the file names]. The repo already tracks `fonts/Marker Felt.ttf` and `fonts/comic-sans-10px.otf`, but that does not establish permission for these. Ask the owner before committing the five `.otf` files. If the owner declines, commit `font_mac.c/.h` without them and add one line to the commit body stating the files are required locally in `fonts/` and are not redistributed.

## Do
1. Pre-check (read-only): run `git status --short` and confirm the path list matches the Background list exactly. If any extra modified path appears, it belongs to someone else: leave it out of every commit and mention it in your report.
2. Run the gates once on the CURRENT worktree before committing anything: `cd port && cargo test -p hwh-tts --release`, then `work/build_arm64_sp.sh`. If either fails, STOP and report; do not commit a broken HEAD.
3. Ask the owner the font licensing question (Background). Record the answer in your report.
4. In eval Python, open one draft with `d = await commit.draft()` and make the commits below in this order, each by `only(...)` + `take(...)` on exactly the listed paths, then `await d.diff()` to eyeball the candidate, then `await d.commit(subject, body_lines)`:
   a. "hwh-tts: protocol v2, sv::sync notifications, sv-session sidecar" — `port/crates/hwh-tts/**`. Body: one line per HANDOFF.md:57-61 item, plus "190 lib tests pass".
   b. "recomp/hal: SVTTS/SVTRAN speech HAL (17 exports, sv-session client)" — `recomp/hal/svtts_mac.c`, `recomp/hal/svtts_mac.h`, `recomp/game.c`. For `kernel16_mac.c`, `user16_mac.c`, `missing_stubs.c`: run `await d.show("<path>")`; take ONLY units whose every changed line is speech wiring (mentions svtts, SVSync, `FFF0:02xx`, `hal_register_window_message`, `svtts_pump`). If a unit mixes speech and non-speech lines, do not split it — leave the whole file for commit d.
   c. "recomp/hal: CoreText font module + fonts/" — `recomp/hal/font_mac.c`, `recomp/hal/font_mac.h`, and the five `.otf` files only if step 3 allowed it.
   d. "recomp: HAL/app/present bring-up (460-row framebuffer, build swap-in, CoreText link)" — every remaining path under `recomp/**` plus `work/build_arm64_sp.sh`. Body lists the concerns per file in one line each (read `git diff --stat` for the list; describe, do not paste diffs).
   e. "docs: speech protocol law; PLAN.md 2026-11-26 session entry" — `docs/speech-protocol.md`, `PLAN.md`.
5. After the last commit, `print(d)` must show nothing selected and nothing remaining except paths you deliberately left out (owner-declined fonts, foreign paths). `git status --short` must list only `?? HANDOFF.round138.md.bak` (plus any declined fonts / foreign paths).
6. Do NOT amend, rebase, squash, or push. Do NOT edit any file content in this ticket.

## Done when
- `git log --oneline 0c480c04..HEAD` shows 4 or 5 new commits with the subjects above (c absent only if nothing remains for it).
- `git status --short` lists only `?? HANDOFF.round138.md.bak` (plus explicitly reported exceptions).
- `HANDOFF.round138.md.bak` and `HANDOFF.md` still exist on disk (`ls -la` shows both).
- `git show --stat HEAD~N` for each commit lists only that commit's paths.

## Verify
`git status --short` — one line, `?? HANDOFF.round138.md.bak`. Then `work/build_arm64_sp.sh` on the committed HEAD prints `work/arm64build/hwh16: Mach-O 64-bit executable arm64`.

## Risks / unknowns
- Intermediate commits b and c may not build in isolation (commit d holds the build-script CoreText link and shared HAL hunks) [INFERENCE]. Acceptable; only the final HEAD must build. Say so in commit b's body.
- Hunk-level selection is easy to get wrong; when in doubt put a whole file in commit d. A wrong grouping is cosmetic; a lost hunk is not — step 5's empty-remainder check guards it.
- Rollback: the commits are local only; nothing is pushed.
