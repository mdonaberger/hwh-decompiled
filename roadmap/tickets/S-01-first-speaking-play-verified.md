# S-01 — Verify the first speaking play end to end (HH16 → svtts shim → sv-session → audio)
Stage: Speech / Converge · Depends on: L-02, M-01 · Blocks: S-05, S-07, S-08, S-09, S-10, S-11, D-01 · Size: M

## Why
The speech path is fully wired but has never been exercised by the game. In the last verified run the sidecar printed `sv-session: served 0 request(s)` and no `[svtts] SVTextToPhon` / `[svtts] narrate` line appeared (HANDOFF.md:70, HANDOFF.md:76). The cause is upstream of speech: `ds:[0xFA6]` (UNMAIN16 task-object pointer) stays 0 because its only writer `seg002_005A` has no caller, so the script machine never reaches dialogue and the only callers of the Speak slot (`seg043_204E`, `seg053_157E` → method-table slot `+0x324` → `seg099_09CD`) never run (HANDOFF.md:76). L-02 fixes that gate; M-01 provides the automated drive. This ticket is the proof that, once both land, a real play actually speaks.

> **Correction 2026-11-26** (`PLAN.md`, "The speech chain — corrected"). The L-02 premise above is withdrawn: `ds:[0xFA6]` and `seg002_005A` belong to UNMAIN16.DLL, the Unlock activity's engine (`_SCRIPTMAIN` at 0002:0056), not to the play's script machine. The measured gate sits in MAIN16 itself, upstream of speech: the `Token*Instruction` playback applier never builds a `TokenSpeechInstruction` (census 0 in both the M-01 drive and the stock editor route), because `ParaToken::start` (`seg047_2254`) and its executor cluster are never entered. L-02 must be re-scoped to "find what starts a paragraph in the stock" before step 1 of "Do" can pass.

## Background the implementer needs
- Host DLL replacement: `recomp/hal/svtts_mac.c` (802 lines). It answers the 17 names HH16 resolves via `GetProcAddress` (`svtts_resolve`, svtts_mac.c:752; table `SV_EXPORTS`, :732). Each SVNarrate spawns nothing new: one `sv-session` process lives per `SVOpenSpeech` (`sv_open`, :422; `sv_spawn`, :312).
- HH16's speak path (docs/speech-protocol.md §3, lines 137-162): `seg099_077D` translate (setters + `SVTextToPhon`), `seg099_06C6` play (setters + `SVNarrate(flags 8 or 0x18)`), `seg099_057B` both in one. All three log through the shim when `RECOMP_LOG_TTS=1`.
- Log lines this ticket must see, all produced by svtts_mac.c:
  - `[svtts] SVOpenSpeech(hwnd=XXXX) -> handle 0001` (:439)
  - `[svtts] SVTextToPhon(language=N, size=8192) "<text>"` (:472)
  - `[svtts] SVNarrate(flags=0008, hwnd=…, handle=0001)` (:585)
  - `[svtts] engine: N samples (M ms), T ticks, K posts` (:566)
  - `[svtts] narrate flags=0008 voice=… rate=… … | "<text>" | M ms, K posts` (:633, printed even without RECOMP_LOG_TTS)
  - at exit the sidecar prints `sv-session: served N request(s)` (port/crates/hwh-tts/src/bin/sv-session.rs:145).
- The sidecar binary must exist: `cd port && cargo build -p hwh-tts --release --bins` → `port/target/release/sv-session`. The shim finds it via `HWH_TTS_SESSION`, else relative roots, else `$HWH_ROOT/port/target/release/sv-session` (`sv_find_session`, svtts_mac.c:276-299). If missing it prints `[svtts] no speech engine: …` (:316).
- Launch: `run.sh` (sets the four RESEARCH flags and execs `work/arm64build/hwh16`). Play selection: `RECOMP_PLAY_REQUEST=BIOCLASS.HHI` (user16_mac.c:745-770, fires ≥6 s after first present). Clean timed exit: `RECOMP_EXIT_AFTER_MS=<ms>` (cpu_platform.c:225). Prefer the M-01 drive command once it exists; it supersedes RECOMP_PLAY_REQUEST.
- Golden text for BIOCLASS (what the first lines should be): `golden/macos9/sessions/original-bioclass/durations.json` — first segment "Today was the day that Susan had been dreading all year." (Mac golden; SoftVoice timing will differ — see S-09).

## Do
1. Confirm L-02 and M-01 are closed (read their tickets' Done-when evidence in PLAN.md). If not, stop: this ticket is "no proof (blocked)", not a failure.
2. Build: `cd port && cargo build -p hwh-tts --release --bins`, then `work/build_arm64_sp.sh` (full; do not rely on build_incr after a pull).
3. Run the M-01 drive on BIOCLASS.HHI with `RECOMP_LOG_TTS=1` and `RECOMP_LOG_MSG=1`, stderr to `/tmp/hh_tts/s01.log`, long enough to cover at least three dialogue lines (≥60 s; the golden first three lines end at 22.0 s after playback start).
4. Extract with `grep '\[svtts\]\|sv-session' /tmp/hh_tts/s01.log` only — never dump the whole log.
5. Listen once with audio on (default) and once note the run with `RECOMP_AUDIO=0` (silent clock mode) to confirm both reach the same log sequence.
6. Take one screenshot of the active window during a spoken line (`work/winshot.sh` or the M-01 per-tick capture) and inspect it with the vision encoder; note whether a caption/dialog line is visible.
7. Append a dated PLAN.md session entry (`### 2026-MM-DD — S-01 first speaking play`) with: the exact command, the grep excerpt (≤30 lines), the served count, and the screenshot path.
8. Do NOT edit `work/recomp/src/segNNN.c`, do NOT add a forced path that calls `seg099_*` directly, and do NOT fake a narrate from the host — the call must come from guest code.

## Done when
- The log contains ≥3 `[svtts] SVTextToPhon … "<text>"` lines whose quoted text is real BIOCLASS dialogue (matches a line in the golden durations.json modulo punctuation/whitespace), each followed by an `[svtts] narrate flags=0008 …` line with non-zero ms and posts.
- `sv-session: served N request(s)` with N ≥ 3 at exit.
- No `[svtts] -> 1B..` failure line and no `the speech engine did not answer` line.
- Audio audibly plays the lines (audio-on run); the silent run shows the same SVTextToPhon text sequence.
- PLAN.md entry written.

## Verify
`grep -c '\[svtts\] SVTextToPhon' /tmp/hh_tts/s01.log` ≥ 3 and `grep 'served' /tmp/hh_tts/s01.log` shows N ≥ 3.

## Risks / unknowns
- If the drive reaches dialogue but SVTextToPhon still never appears, check `ds:[0x4F5C]` (speech-available gate, logged as `[s3] 0526: ds:[4F5C]=01`, HANDOFF.md:71) and that `SpeechInit` ran (`seg099_022D`); report as a new finding, do not patch around it.
- `language=` value in the log answers part of S-04 — record it.
- HH16 may route lines through `seg099_057B` (language hard-coded 1) rather than 077D/06C6; record which (the flags 0x18 vs 8 tell 06C6 from 057B).
