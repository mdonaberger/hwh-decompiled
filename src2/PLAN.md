# src2/PLAN.md — THE BORLAND REBUILD CAMPAIGN v2 (the loop operating manual)

Written 2026-10-20 (agent PlanAuthor); supersedes the 2026-10-19 v1.
Mission unchanged: author a Borland C++ source tree (`src2/`) that, compiled
with the ORIGINAL 1996 toolchain, produces **byte-identical** copies of
`iso_extract/HH16.EXE`, `iso_extract/MAIN16.DLL`, `iso_extract/UNLOCK.EXE`.

**How to use this document:** a fresh session reads THIS file first, then the
REBUILD.md session-log tail, then `src2/target/work-queue.json`, and follows
§5 mechanically. Everything asserted here is grounded in the evidence docs
cited inline. Tool ground truth: `src2/target/harness-audit-2026-10-20.md`
(all 16 tools + the 3 build entries exercised and green on 2026-10-20,
Python 3.14.8).

## 1. Mission & definition of done

> **STATUS 2026-10-31: ALL FOUR CRITERIA MET - CAMPAIGN COMPLETE.**
> (1) MD5 equality x3: HH16.EXE `7c91ab60…a76497`, UNLOCK.EXE
> `05ad1eb9…a0353bc`, MAIN16.DLL `e37efffc…9b7acb7`, all == iso
> (CEO-verified on fresh batteries; see src2/SUMMARY.md). (2) QEMU
> loadgates passed 2026-10-21 for all three targets; with MD5
> equality the gate is subsumed (byte-identical = behavior-identical).
> (3) Cutover done. (4) Ledger closed at the tail addenda; the
> head tables are the historical census record.
1. **MD5 equality.** `md5(src2 build outputs) == md5(iso_extract/HH16.EXE)`,
   `iso_extract/MAIN16.DLL`, `iso_extract/UNLOCK.EXE` — all three, digests
   announced. (`UNMAIN16.DLL`/`*.RF` files in iso_extract/ are payload data,
   not link products — out of scope for the link, in scope only as content.)
2. **QEMU behavioral gate.** Our build boots under QEMU (`qemu-system-i386`
   installed): the unlock handshake passes, `bioclass.hhi` plays, captured
   frames match the golden-frame oracle (reuse the goldendiff pipeline).
3. **Work-tree cutover.** `src2/` is THE source tree; the Rust `recomp/`
   tree is retired to behavioral-oracle duty.
4. `src2/REBUILD.md` ledger rows all `BYTE-EQUAL`; every pad either removed
   or documented under the pad law (§2, the pad-law bullet).

This is a LOOP document: every session picks the top open item, executes,
re-runs the gates, records a dated REBUILD.md addendum. Tedious is the point.

## 2. Verified ground truth & standing laws (the campaign's physics)

Each law is one bullet; the cite is the evidence. Re-derive nothing; violate
these only with a measurement that out-ranks them, recorded in REBUILD.md.

- **The winning tuple + response-file law** (TOOLCHAIN.md §the winning
  tuple): BCC 4.52 with `-ml -WE -Vs -O1 -a- -c -D_WINDOWS -w -w-asm -xc -X
  -zC_TEXT -zR_DATA` (+ `-I<bc45> -I<rtlinc\common16>`), verbatim Borland's
  own WIN16.MAK RTL flags; **always via BCC response file — DOS batch lines
  cap at 126 chars**. Linker: TLINK 7.1.30.1 (TLNK71.EXE, from TASM 5.0).
  `.CAS` sources must be copied to `.C` for BCC. -O1 ≡ -Os is ONLY the
  duplicate-sequence scanner; CSE passes are opt-in with no off-syntax
  (seg1-peephole.txt LEVER 1).
- **RTL-source doctrine** (TOOLCHAIN.md §the RTL-source finding;
  seg1-residual.txt): Theatrix did NOT link prebuilt libs — they recompiled
  Borland's shipped RTL source into the app's own segment. Per-module
  source-generation swaps (6.5 tree `C:\BCRTL` vs 8.0 tree `C:\BCRTL8`) are
  declared in `gen_seg1.py`'s `RTL8_MODS`; Theatrix-variant sources live in
  `src2/rtlvar/` (auto-staged by the RTLVAR hook). BC++ 5.0 = the 8.0 tree
  (proven md5-identical CWL.LIB); the 7.x generation is not publicly
  available (winworld login-gated).
- **The alignment law** (seg1-order.txt; REBUILD.md 2026-10-19 lock 3):
  TLINK word-aligns each _TEXT contribution per its OWN SEGDEF — BCC/CAS
  emit WORD; TASM emits WORD under `__WINDOWS__`, BYTE under `__LARGE__`-only
  (RULES.ASI). The target's odd TASM starts (wintrans 0x0ae3, ftol 0x11dd,
  winmem 0x4533, setjmp 0x4a6b) prove four modules were assembled WITHOUT
  `__WINDOWS__`. **Never hand-plant 1-byte "odd+1" alignment bytes** — TLINK
  emits those itself and you double-pad (cost one full build).
- **The pad law** (hostside-findings §1–2; seg1-order.txt): verbatim pads
  (`db` scaffolds of TARGET bytes) are 100%-target-truth by construction —
  every pad is catalogued in `src2/target/seg1-order.txt`; run
  `python3 src2/tools/pad_check.py` after EVERY `gen_seg1.py` change and
  PARSE ITS OUTPUT (it exits 0 even when seams are inconsistent — harness
  audit finding 1). Standing general fix: derive pad size from the compiled
  module size instead of hand constants (the twice-bitten regression class;
  see §5 recovery rule). Pads are acceptable ONLY in the CRT band, ONLY
  where Borland never shipped source (EH modules: ehinst Z1a/Z1b) or where
  a pad stands in for an identified-but-not-yet-compiled module — each with
  a retirement disposition in seg1-order.txt.
- **Measurement laws** (twin-map.md; seg1-residual.txt anchor law;
  hostside-findings §3):
  - *Positional diffs lie.* In a linked segment the twin shift is
    cumulative — one differently-sized module shifts everything downstream.
    Use `twin_local.py` (piecewise local shift, window 0x100) and
    fixup-masked diffs (`seg_cmp.py`/`seg_test.py`) as the instruments.
  - *Probe the OBJ image; never trust single-anchor placements* (matherr:
    matcher said 0x0dda, M16 probe ground truth 0x0dd8).
  - *Odd-offset EQ-scan "wins" for WORD-SEGDEF modules are fixup-mask
    artifacts* — TLINK cannot place them there (the OP1/FS3/SV3
    double-pad misadventure, 91.8→52.7%).
- **The `__emit__` peephole-defeat technique** (seg1-peephole.txt LEVER 3;
  `src2/rtlvar/OPEN.CAS`, `src2/rtlvar/FSEEK.CAS`): when BCC's UNCONDITIONAL
  peephole blocks a target byte-form, hand-plant the bytes with `__emit__` —
  it references no C variable (register caches survive), adds no `asm`
  statement (jump contraction survives), no label (no flow merge). Every
  inline-asm form failed; flags and compiler generations were tried and
  refuted first. Precondition for a transparent emit: the emitted write must
  re-state a value the compiler already holds (setvbuf violated this —
  reverted, documented).
- **The 1994-developer lens** (PLAN v1 pillar 4, still true): when bytes
  differ, the answer is almost never a hack — write the source the way a
  Borland programmer did (obvious loop, temp local, `register`, `#pragma`,
  cdecl/pascal, struct layout); invert the decomp shape to the source shape.
  Where C genuinely cannot produce the bytes, write a TASM `.ASM` module —
  period-authentic (Theatrix had TASM on the desk).
- **gid-namespace collision** (hostside-findings §4; twin-map.md caveat):
  gids collide across binaries (HH16 and MAIN16 both have 0x1028, 0x1098,
  0x10d0…). Ownership resolves ONLY through the decomp exports (each FUN_ id
  is defined in exactly one binary's `decomp/*_raw.c`). Never attribute by
  bare gid.
- **The app-band compile class** (TOOLCHAIN.md §the app-band compile
  class; phase3-viability.md): application segments do NOT compile with
  the RTL winning tuple — the derived class is the tuple with
  `-WE→-WD, +N, +3, -O1→-O, +Z-` (refined 2026-10-21:
  `-ml -WD -Vs -O -Z- -a- -c -D_WINDOWS -w -w-asm -xc -X
  -zC_TEXT -zR_DATA -N -3`; V1 verbatim places 0/130 B of MenuEntryCtor;
  V7 = 86.11%, `-O1 -Z-` = 94.44%, `-O -Z-` = 94.44% with the si/di
  ring also gone — final). `-WD` CONFIRMED for MAIN16 (gen-bake); the
  `-WD` vs `-WE` variant for HH16/UNLOCK's own app segments is
  UNVERIFIED — first HH16 app-segment compile must A/B it.
- **VM discipline** (REBUILD.md 2026-10-19 hardening): `run_vm.sh` is the
  ONLY VM launcher (kills zombies, refuses regen races, reaps);
  `validate_build.py` MUST pass before every boot; the LINKONLY marker
  silently skips compiles — never leave it set and walk away.
- **No agent commits; owner sweeps.** Agents never run `git commit`.

## 3. Current state snapshot (2026-10-20)

- **Toolchain CLOSED.** BC++ 4.52 + TLINK 7.1.30.1 under headless Win3.1 in
  dosbox-x; winning tuple proven at function granularity (FLAGS-PIN PROOF,
  TOOLCHAIN.md). Builds deterministic (PIF XMS fix @0x1C5).
- **Seg-1 (HH16 ord 1, CRT band, 21,366 B): 96.9% raw** — 19,646/20,268
  non-fixup bytes (91.9% of segment), reproduced host-side by TWO
  independent tools on the 12:52 build `~/.cache/hh-borland/work/CRT.EXE`
  (harness-audit rows 1–2). Provenance: verbatim pads 6,627 B @ 99.7%;
  **compiled-from-source 13,769 B @ 95.6%** (hostside-findings §0).
  Candidate seg-1 is 32,073 B (the dev link carries tail the final link
  trims) — the headline number is the fixup-masked one.
- **Nine compiled zones still <90%** (hostside-findings §0): CTOR3 40.6%,
  SETVBUF 46.1%, RAND 75.0%, ATEXIT 80.0%, PERROR 80.6%, _POW10 83.4%,
  SQRT 88.0%, FSTRTOK 88.2%, SIGNAL 88.5%. Plus: ctor3 in-function 49 B,
  setvbuf reload deltas 43 B + 37 B, the documented DGROUP-immediate class
  (~12 B, c0w).
- **Unidentified/no-source blocks:** Z2 @0x1d95 (231 B) — no candidate in
  any library (zone_scan sweep); Z1a @0x16a6 = ehinst, CWL 91.34%;
  **Z1b @0x18f6 = CRTLDLL.LIB:ehinst 75.83% @T:0x180c — the live lead**
  (hostside-findings §5).
- **Twin truth (twin-map.md):** of 43 HH16↔UNLOCK segments — 16
  byte-identical (ords 7,9,10,13,14,15,19,26,27,32,33,34,38,40,41,42;
  183,073 B), ords 5,23,31,35 are the SAME CODE re-laid-out (e.g. ord 31:
  positional 3.1% vs local-shift 93.4% at a constant −68 B shift), and the
  ONLY genuine variant is **ord 43 (DGROUP DATA): HH16 36,562 B vs UNLOCK
  34,234 B** — string tables, not code. REBUILD.md's table notes carried the
  wrong variant claims; corrected 2026-10-20.
- **Atlas reality (hostside-findings §4):** `src/` is mostly PROSE — 12 of
  14 atlas files have ≤12 code lines vs 176–1,606 comment lines. Only
  `src/sprite/actor_manager.cpp` (wave-65 pilot) holds real C++.
  `src/sound/` and `src/debug/` are EMPTY; `src/util/resource_manager.cpp`
  is an empty file.
- **Work queue (work-queue.md/json, generated):** P0 1 seg (seg-1, in
  flight) · P1 30 segs / 258,684 B (real C++ exists) · P2 103 / 842,351 B
  (prose only) · P3 9 / 128,470 B (no atlas: HH16/UNLOCK ords 3, 28, 41,
  both ord-43 DGROUPs, MAIN16 ord 57 (0x11c0, 20,886 B)). Totals: 143
  segments, 1,250,871 B.
- **Tails (measured):** HH16 11,776 B @0x79200; UNLOCK 15,360 B (partially
  shared structure). MAIN16 carries ~19.7 KB of resident resources.
- **In-flight drift (harness-audit finding 1):** `pad_check.py` currently
  reports 4 inconsistent seams (SQRT 1 B, ATEXIT 16 B MISSING, EXIT 25 B,
  CTOR3 13 B) against the 12:52 build — rtlvar/gen_seg1 edits are newer
  than the last verified build. Reconcile FIRST (Phase A item 0).

## 4. Phase map (remaining work; each phase has a hard gate + the command chain)

### Phase A — seg-1 closure (CRT band)

**Item 0 (first action, before any new work): re-establish the green
baseline.** The 4-seam drift (§3) means tree state ≠ build state. One clean
rebuild, then compare against the 12:52 numbers; if it regresses, diff
against the 12:52 state and suspect stale pads first.

```bash
python3 src2/build/gen_seg1.py
python3 src2/build/validate_build.py
sh src2/build/run_vm.sh CRT.EXE 900
python3 src2/tools/seg_cmp.py ~/.cache/hh-borland/work/CRT.EXE iso_extract/HH16.EXE 1
python3 src2/tools/pad_check.py     # parse output; exit code is always 0
```

Then the open work: the nine sub-90% zones (author from
`seg1-live-ranges.txt` + `zone_dis.py` two-side disasm, per the proven
perror method: zone diff → capstone both sides → derive the source delta →
patch staged source → zone_probe); ctor3 in-function (49 B); setvbuf reload
deltas (43 B + 37 B — the transparent-emit precondition failed once;
re-derive, don't retry blind); Z2 identification (`zone_scan.py` over all
candidate libs); Z1b ehinst via the **CRTLDLL.LIB lead**; the
DGROUP-immediate class.

**GATE: seg-1 BYTE-EQUAL — 100% of non-fixup bytes — in the full link;
pad_check reports 0 seams; repro chain green.** Pads remaining in the CRT
band ONLY where Borland never shipped source (EH modules), each documented
in seg1-order.txt.

### Phase B — the phase-3 viability probe (THE decision gate for Phase D)

**Question:** can THEATRIX'S APPLICATION CODE (not Borland's RTL) be
reproduced byte-for-byte from authored C++? Everything matched so far is
RTL. Source ticket: `src2/target/TICKET-phase3-viability.md` (read it whole
before starting).

**Test case:** MAIN16 seg 27 (gid 0x10d0, 7,739 B; 18 named functions, 16
with real authored C++ in `src/sprite/actor_manager.cpp`; HH16 ord 27 is
byte-identical to UNLOCK ord 27, so one source serves both).

**Discipline (from the ticket, non-negotiable):** author ONE function — the
lowest-offset one — first; NEVER author the whole segment at once. `-Vs` and
`-O1` are load-bearing in the tuple. Use its OWN batch/response files so it
never collides with `gen_seg1.py` state. Coordinate the VM run window with
the director (one DOSBox at a time).

```bash
# extract + per-function cites (host-side, read-only) — see ticket steps 1–2
python3 src2/tools/app_probe.py --target iso_extract/MAIN16.DLL --seg 27 \
    --candidate ~/.cache/hh-borland/work/MAIN16.EXE \
    --atlas src/sprite/actor_manager.cpp
python3 src2/tools/seg_test.py --target iso_extract/MAIN16.DLL --seg 27 \
    --candidate ~/.cache/hh-borland/work/MAIN16.EXE
```

**Verdict ladder (verbatim from TICKET-phase3-viability.md §5), written to
`src2/target/phase3-viability.md`:**

| outcome | verdict |
|---|---|
| a function reaches **100%** from ordinary C++ | **VIABLE** — Phase D is a grind, not a rewrite. Proceed. |
| a function **plateaus at 80–95%** and needs source-shape work | **VIABLE WITH EFFORT** — budget real time per function. |
| a function needs **hand-written inline `asm`** to reach 100% | **VIABLE BUT EXPENSIVE** — plan for ~30–50% of app code as asm. |
| a function **cannot be reproduced at all** | **STOP** — write the owner a ruling packet (methodology change; pivot options include the behavioral/archival objective `recomp/` already serves) and halt Phase D dispatch. |

**App-code law (permanent):** app segments' FINAL state is authored source
(C++ or period TASM), never byte-pads. Any pad in an app segment is
temporary scaffolding with a retirement ticket — the CRT-band pad rules do
NOT extend to app code.

**GATE: `src2/target/phase3-viability.md` written with the verdict, the
function attempted, measured match %, and the build-iteration trail.**
**→ GATE PASSED 2026-10-20 — verdict VIABLE WITH EFFORT, 86.11%
(93/108) on MenuEntryCtor @ 10d0:06d8; app-band compile class
discovered (TOOLCHAIN.md §the app-band compile class). See
`src2/target/phase3-viability.md`.**

### Phase C — skeleton / three-target link (old v1 phase 2; independent of B)

Derive/verify the DEFs (`src2/HH16.DEF`, `src2/MAIN16.DEF`,
`src2/UNLOCK.DEF` exist; `gen_def.py` regenerates from the targets),
import libraries (IMPLIB from the shipped DLLs incl. SVTTS, so import bytes
match), entry points, and the twin makefile (one tree → three targets).
Link skeleton NEs (RTL + stub WinMain/DLL entry) passing the .DEF files
(TLINK's "no module definition file" warning must disappear).

```bash
python3 src2/tools/gen_def.py     # regenerates all three DEFs from iso_extract/
python3 src2/tools/ne_cmp.py iso_extract/HH16.EXE  <candidate> --seg 1
python3 src2/tools/ne_cmp.py iso_extract/MAIN16.DLL <candidate>
python3 src2/tools/ne_cmp.py iso_extract/UNLOCK.EXE <candidate>
```

**GATE: `ne_cmp.py` segment-TABLE equality (count/order/lengths/flags — not
contents) for all three targets, AND each skeleton NE loads in QEMU without
crashing (stub entry returns).**

**STATUS 2026-10-21: preparatory purpose ACHIEVED — three-target pipeline
links end-to-end and the TLINK 7.1 DEF/packing/flag laws are established
(TOOLCHAIN.md §TLINK 7.1 module-definition & packing laws;
src2/target/phasec-skeleton-results.md). Segment-TABLE equality is
structurally unreachable at skeleton time (+scaffold segs from prebuilt
RTL) and CONVERGES during Phase D as the CRT band compiles from source and
real modules claim the ords — the per-segment BYTE-EQUAL gate in Phase D
step 4 is where table equality lands. QEMU load gate deferred until boot
media exists (queued).**

### Phase D — mass authoring (the long tail)

Work module-by-module per `src2/target/work-queue.json` priorities
(P1 → P2), with the **P3 census FIRST** (it gates 9 segments): census
`src/sound/` (the audio/TTS band, e.g. HH16 ord 39), `src/debug/`,
MAIN16 ord 57 (20,886 B, zero atlas), and both DGROUPs. **The unit of work
is the MODULE, not the segment** (twin-map.md §what-this-changes 3) —
segment boundaries are linker artifacts; module size is what the twin build
exposes.

Per-module loop (mechanical):
1. Read the atlas cites for the module's functions (`src/<file>` +
   FUN_ ids) and the decomp body (`decomp/<binary>_raw.c`).
2. Author C++ under the 1994 lens; compile with the app-band compile
   class per TOOLCHAIN.md §the app-band compile class (-WD -N -3; the
   RTL winning tuple is for the RTL band only) (own response files;
   coordinate VM windows).
3. Measure: `seg_test.py` (whole segment) + `app_probe.py` (per-function
   attribution). Iterate source shape — never flags first, never bytes.
4. **Segment gate: byte-equal** (fixup-masked 100%) in a full link.
5. Update the REBUILD.md row (dated addendum; status → `BYTE-EQUAL`).

Order guidance: HH16/UNLOCK `identical` rows are authored ONCE (16 segments
free); `near` rows need only a size-matched twin; the four re-laid-out ords
(5,23,31,35) are size-matching problems, NOT second sources; only ord 43
(DGROUP) has genuinely separate data content.

### Phase E — tables, resources, tails

- Resident/nonresident name tables + entry tables (ordinals; the exported
  `_SCRIPTMAIN`) — structural equality via `ne_cmp.py`.
- MAIN16's ~19.7 KB resource segment: binder path (extract + re-emit; data,
  not code). HH16/UNLOCK's small resource tables likewise.
- DGROUP derivation: HH16 ord 43 = 36,562 B data — the one genuine twin
  variant (UNLOCK ord 43 = 34,234 B; the delta is HH16's own UI text).
- Appended tails: HH16 11,776 B @0x79200; UNLOCK 15,360 B. Identify, then
  reproduce or byte-bind (shipped data, not source).

**GATE: `cmp` clean on all three files** (everything except nothing).

### Phase F — proof

1. **MD5 announcement**: all three digests equal to `iso_extract/`.
2. **QEMU behavioral gate**: unlock handshake, `bioclass.hhi` playback,
   golden-frame oracle match.
3. **Weird-corner loop**: a behavioral diff sends work back to Phase D for
   the implicated FUNCTIONS — never a byte patch, never a binary hex edit.

## 5. The session loop protocol (mechanical; every session, every time)

1. **Env verification (per-turn, before any work):** the tools run and
   `pad_check.py` is green-or-explained:
   `python3 src2/tools/pad_check.py` — PARSE the output (exit code is
   always 0; audit finding 1). Any `!!` seam line must be explained by
   in-flight work or fixed before new measurements are trusted.
2. **Read state:** REBUILD.md session-log TAIL (last 2 entries is usually
   enough) + `src2/target/work-queue.json`.
3. **Pick the top item** per phase order (A → B → C → D → E → F). B and C
   may interleave; **D never starts before B's verdict exists**; P3 census
   is D's first sub-phase.
4. **Dispatch ≤4 flash sub-agents** with tickets (§6 template); one
   workstream each.
5. **Verify every claim tool-side.** Never trust agent prose: re-run
   `seg_cmp.py`/`seg_test.py`/`app_probe.py`/`ne_cmp.py` yourself on the
   produced artifacts.
6. **Re-run the gates** (the repro chain, `pad_check.py`) before recording.
7. **Update REBUILD.md** — a dated addendum in the session log; table rows
   only on gate passes.
8. **Commit sweep is owner-only.** Agents stop at the working tree.

**Interruption-recovery rule:** if any number REGRESSES vs the last green
build, stop; diff the tree against the last green state; **suspect stale
pads first** — this exact failure happened twice on 2026-10-20
(hostside-findings §1: a pad deleted while its comment survived, 95.6→61.4%
in one hour). `pad_check.py` exists because of it. Then suspect: leftover
LINKONLY marker, an rtlvar source newer than the last OBJ set, a sibling
agent's half-finished edit.

## 6. Agent protocol

- **≤4 concurrent flash agents** (GLM-5.3-Flash class), ONE workstream
  each; the parent session is director / ticket-writer / verifier. Agents
  never share `~/.cache/hh-borland/work` state simultaneously — the VM
  window is serialized by the director (`run_vm.sh` refuses races, but do
  not rely on refusal).
- The parent NEVER accepts "looks right"; every acceptance number is
  re-derived tool-side.

**TICKET TEMPLATE (verbatim; fill every blank):**

```
TICKET — <one-line goal>                      date: <YYYY-MM-DD>
TARGET: <binary>/<ord>/<gid>/<bytes>  (e.g. MAIN16.DLL ord 27 gid 0x10d0 7,739B)
EVIDENCE:
  atlas:  <src/<file>.cpp + FUN_ ids + @ gid:off cites>
  decomp: <decomp/<binary>_raw.c FUN_ range>
TOOLS (exact commands):
  <e.g. python3 src2/tools/app_probe.py --target iso_extract/MAIN16.DLL \
        --seg 27 --candidate ~/.cache/hh-borland/work/MAIN16.EXE \
        --atlas src/sprite/actor_manager.cpp>
CONSTRAINTS:
  - no VM without director coordination (run_vm.sh is the only launcher)
  - no git commits; no edits outside: <named files only>
  - never byte-patch output; never hand-plant alignment bytes
ACCEPTANCE (numbers, not prose):
  <e.g. function X 100/100 fixup-masked bytes; or zone residual <= N B>
REPORT FORMAT:
  what landed (files + diff gist) · what's residual (first-diff addresses)
  · repro commands (copy-pasteable, exactly as run)
```

## 7. Tool & command inventory (all paths verified 2026-10-20; audit rows cited)

Invocation cwd = repo root (`/Users/mitch/Developer/forge.mitch.science/hwh-decompiled`).
Build outputs live under `~/.cache/hh-borland/work/` (e.g. `CRT.EXE`,
`WBUILD.BAT`, `OBJ/`, `OBJX/`). Gotchas: `omf_match.py`'s default `--log`
OVERWRITES `src2/target/phase1-rtl-gate.txt` (always pass explicit `--log`
for throwaway runs); `twin_map.py` with no args prints to stdout only
(pass `--md/--json` to write); `ne_cmp.py` exits 2 with usage on no args
(by design); `pad_check.py` exits 0 even on inconsistent seams (parse
output); `work_queue.py`/`ledger_build.py` are verified byte-deterministic
regenerators (safe to re-run; still writes — use deliberately).

| tool | answers | invocation |
|---|---|---|
| `src2/build/gen_seg1.py` | generates `WBUILD.BAT` + RSPs; stages RTL/rtlvar sources; RTL8_MODS + PEEP_BAKES bakes | `python3 src2/build/gen_seg1.py` |
| `src2/build/validate_build.py` | host-side proof every batch path resolves (DOS case-insensitive) BEFORE a boot | `python3 src2/build/validate_build.py` |
| `src2/build/run_vm.sh` | THE ONLY VM launcher: zombie kill, 5 s regen-race guard, marker poll, reap | `sh src2/build/run_vm.sh CRT.EXE 900` |
| `src2/tools/seg_cmp.py` | fixup-masked positional byte diff of ONE NE segment | `python3 src2/tools/seg_cmp.py ~/.cache/hh-borland/work/CRT.EXE iso_extract/HH16.EXE 1` |
| `src2/tools/seg_test.py` | same + per-zone/per-function breakdown, first divergence | `python3 src2/tools/seg_test.py --target iso_extract/HH16.EXE --seg 1 --candidate ~/.cache/hh-borland/work/CRT.EXE` |
| `src2/tools/app_probe.py` | per-FUNCTION match attribution for an app segment (the phase-B instrument) | `python3 src2/tools/app_probe.py --target iso_extract/MAIN16.DLL --seg 27 --candidate <cand> --atlas src/sprite/actor_manager.cpp` |
| `src2/tools/ne_cmp.py` | NE header / segment TABLE / name tables / entry / tail diff | `python3 src2/tools/ne_cmp.py iso_extract/HH16.EXE <candidate> [--seg N]` |
| `src2/tools/pad_check.py` | do the PAD scaffolds still line up with compiled OBJ sizes? (parse output!) | `python3 src2/tools/pad_check.py [--objdir DIR]` |
| `src2/tools/omf_match.py` | OMF .LIB/.OBJ ↔ NE placement matcher (library gates) | `python3 src2/tools/omf_match.py --lib <LIB> --target TAG:PATH:ORD --log <explicit.log>` |
| `src2/tools/rtl_gate.py` | run-coverage gate of candidate vs target seg | `python3 src2/tools/rtl_gate.py TARGET CANDIDATE [--tseg N] [--cseg N] [--minrun 16]` |
| `src2/tools/zone_probe.py` | exact hard/eq counts for ONE OBJ/LIB vs ONE zone (bake arbitration) | `python3 src2/tools/zone_probe.py --obj D:/…/OPEN8.OBJ` · `--objdir ~/.cache/hh-borland/work/OBJX` |
| `src2/tools/zone_scan.py` | fast memory-bounded "does any LIB contain these bytes?" (Z2/Z1 hunts) | `python3 src2/tools/zone_scan.py --lib A.LIB --zone NAME=LO:HI` |
| `src2/tools/zone_dis.py` | two-side fixup-masked capstone disasm of a seg-1 window | `python3 src2/tools/zone_dis.py OPEN 0x3610 0x3720 [--obj PATH] [--at 0x35d6]` |
| `src2/tools/twin_map.py` | HH16↔UNLOCK positional per-segment equality | `python3 src2/tools/twin_map.py --md src2/target/twin-map.md --json src2/target/twin-map.json` |
| `src2/tools/twin_shift.py` | twin equality under a single global shift | `python3 src2/tools/twin_shift.py [--ord N]` |
| `src2/tools/twin_local.py` | twin equality under piecewise local shift (the honest one; window 0x100) | `python3 src2/tools/twin_local.py --window 0x100 [--ord 31]` |
| `src2/tools/ledger_build.py` | regenerates the 143-segment ledger from binaries+atlas | `python3 src2/tools/ledger_build.py --md src2/target/ledger-143.md --json src2/target/ledger-143.json` |
| `src2/tools/work_queue.py` | regenerates the prioritized 143-segment queue | `python3 src2/tools/work_queue.py --md src2/target/work-queue.md --json src2/target/work-queue.json` |
| `src2/tools/gen_def.py` | regenerates the three .DEF files from the targets | `python3 src2/tools/gen_def.py` |

Config/harness: `src2/conf/dosbox-x-winbuild.conf` (build VM), `src2/conf/WBUILD.BAT`
(reference copy). DEFs: `src2/HH16.DEF`, `src2/MAIN16.DEF`, `src2/UNLOCK.DEF`.

## 8. Record-keeping

- `src2/REBUILD.md` = the ledger. Every session appends a **dated addendum**
  to the session log (what landed, numbers, gates, NEXT). Table rows change
  only on gate passes. The generated `src2/target/ledger-143.*` is
  authoritative for ord/gid/bytes/flags; the hand-written HH16 table's twin
  NOTES were corrected 2026-10-20 per twin-map.md.
- `src2/TOOLCHAIN.md` = the toolchain record (tuple, PIF fix, acquisitions,
  refutations). New toolchain facts go there, not into REBUILD.md.
- `src2/target/work-queue.{md,json}` and `ledger-143.{md,json}` are
  DERIVED — regenerate with the tools (§7); **never hand-edit**. They are
  verified byte-deterministic (audit rows 5–6).
- Rulings / blocked items / methodology packets: `src2/target/<name>.md`
  (precedent: TICKET-phase3-viability.md; verdict file phase3-viability.md)
  + a REBUILD.md session-log line pointing at it.
- Disk discipline (2026-10-20: 90% used, 97 GB free; `~/.cache/hh-borland`
  already ~2.6 GB of ISOs): for src2 the risk is cached ISO/OBJ/bake-tree
  accumulation — prune `OBJX`-class bake outputs after a bake is arbitrated;
  never "clean caches" blindly (see §10).

## 9. Risk register (updated 2026-10-20)

| risk | state / mitigation |
|---|---|
| App-code peephole resistance | OPEN — resolved by Phase B's verdict ladder; if VIABLE BUT EXPENSIVE, budget 30–50% asm; if STOP, ruling packet (§4-B) |
| 7.x RTL unavailability | CLOSED-negative: 5.0 retail ships the 8.0 tree (md5-identical CWL); winworld login-gated — residual pins to Theatrix's own RTL build, handled as rtlvar variants |
| EH sources unshipped | Z1a/Z1b stay target-truth pads unless CRTLDLL.LIB lead (75.83%) converts; documented per pad law |
| Z2 @0x1d95 unknown | 231 B; zone_scan found nothing; keep as pad + periodic re-scan after each new lib acquisition |
| DGROUP derivation scale | HH16 ord 43 = 36,562 B + UNLOCK 34,234 B of data to derive/verify; Phase E, binder-assisted |
| Appended tails | measured (11,776 B / 15,360 B); identify → reproduce or byte-bind |
| Disk full | 97 GB free; prune bake trees, watch `~/.cache/hh-borland` growth |
| VM races / zombie DOSBoxes | run_vm.sh only launcher + validate_build.py gate + 5 s regen guard; director serializes windows |
| Atlas prose-ness | 12/14 files are prose; Phase D authoring re-derives source from cites + decomp bodies; P3 census first |
| MAIN16 census gaps | 9 P3 segments incl. MAIN16 ord 57 (20,886 B) and both DGROUPs — census before authoring |
| Pad staleness (twice bitten) | pad_check.py after every gen change; parse output; §5 recovery rule |

## 10. Never-touch list

1. **Never byte-patch final app code.** Pads in app segments are temporary
   scaffolding with retirement tickets; the shipped artifacts are never the
   edit surface.
2. **Never clear/truncate caches blindly** (`~/.cache/hh-borland` holds the
   installed toolchain + Win3.1 tree; a blind wipe costs a full re-install).
3. **Never trust positional twin diffs** — `twin_local.py` is the instrument.
4. **Never hand-plant TLINK alignment bytes** (double-pad law).
5. **Never hand-edit `work-queue.*` / `ledger-143.*`** — regenerate.
6. **No agent commits** — the owner sweeps; agents stop at the working tree.
7. **Never boot a VM except via `run_vm.sh`,** and never before
   `validate_build.py` passes.
8. **Never record a number you did not re-derive tool-side this session**
   (agent prose is not evidence).
