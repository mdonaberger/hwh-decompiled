# src2/REBUILD.md — per-segment status ledger (the loop's work queue)

Regenerated/updated every session. Statuses: `rtl-by-link` (comes free
from the linked Borland RTL) · `todo` · `authoring` · `cmp-iterate` ·
`BYTE-EQUAL`. The MD5 goal: HH16.EXE / MAIN16.DLL / UNLOCK.EXE vs
`iso_extract/`.

Atlas coverage gaps (fill during phase 3): `src/sound/` and
`src/debug/` are EMPTY directories — the audio/TTS band (segs 1100-1138
class) and any debug surfaces have no census yet; `src/util/
resource_manager.cpp` is an empty file.

## HH16.EXE (43 segments; gid = 0x1000 + 8·(ord−1); ord 43 = DGROUP 1150)

| ord | gid | bytes | atlas source | status | notes |
|---|---|---|---|---|---|
| 1 | 1000 | 21366 | engine/{borland_runtime,engine_main}.cpp + util/module_utility.cpp | rtl-by-link | the CRT band; 20582/21366 match vs UNLOCK twin |
| 2 | 1008 | 6085 | util/module_utility.cpp (MAIN16 1008 band in census) | todo | twin UNLOCK stub 179B |
| 3 | 1010 | 11255 | module_utility (api band) | todo | |
| 4 | 1018 | 7998 | engine/* + maint band | todo | |
| 5 | 1020 | 15689 | scene_composition (RefArray/scene) | todo | twin diverges (15985B) |
| 6 | 1028 | 248 | census 1028 band | todo | |
| 7 | 1030 | 8219 | window_manager (span list) | todo | twin match 8200/8219 |
| 8 | 1038 | 8151 | census | todo | |
| 9 | 1040 | 11903 | census (seg1040) | todo | twin match 11899/11903 |
| 10 | 1048 | 7836 | census (text/ctype family) | todo | twin match 7832/7836 |
| 11 | 1050 | 7680 | census (prefs band) | todo | |
| 12 | 1058 | 6693 | actor_manager (token family) | todo | |
| 13 | 1060 | 27621 | actor_manager (records) | todo | twin match 27603/27621 |
| 14 | 1068 | 26256 | animation.cpp (rope) | todo | twin match 26254/26256 |
| 15 | 1070 | 6605 | census | todo | |
| 16 | 1078 | 7386 | census (api table ctor) | todo | twin 7301B |
| 17 | 1080 | 7474 | window_manager (api-slot/popup registry) | todo | |
| 18 | 1088 | 6628 | census | todo | |
| 19 | 1090 | 6795 | census | todo | |
| 20 | 1098 | 16267 | window_manager (pump/clock) | todo | |
| 21 | 10a0 | 7537 | scene_composition (10a0 map family) | todo | |
| 22 | 10a8 | 4842 | census (walk) | todo | |
| 23 | 10b0 | 4315 | census | todo | twin 4307B |
| 24 | 10b8 | 8103 | actor_manager (RefArrayBase) | todo | |
| 25 | 10c0 | 7999 | actor_manager (list control) | todo | |
| 26 | 10c8 | 7084 | census | todo | |
| 27 | 10d0 | 4011 | actor_manager (menu family) | todo | |
| 28 | 10d8 | 11756 | actor_manager | todo | |
| 29 | 10e0 | 2451 | census | todo | |
| 30 | 10e8 | 27522 | census | todo | twin diverges hard (1488/27282 match) — variant zone |
| 31 | 10f0 | 6315 | sprite_renderer + actor_manager (blit) | todo | |
| 32 | 10f8 | 3660 | census (roster) | todo | twin 3637B |
| 33 | 1100 | 11849 | census | todo | |
| 34 | 1108 | 7290 | census (string class) | todo | twin 7218B, variant zone |
| 35 | 1110 | 4552 | census (WinMain) | todo | |
| 36 | 1118 | 8140 | census | todo | |
| 37 | 1120 | 5748 | animation.cpp (far heap) | todo | |
| 38 | 1128 | 2879 | census | todo | |
| 39 | 1130 | 15716 | census (TTS — src/sound EMPTY) | todo | atlas gap |
| 40 | 1138 | 3128 | borland_runtime (EH/RTTI RTL) | rtl-by-link | |
| 41 | 1140 | 36562 | census | todo | twin 34234B — variant zone |
| 42 | 1148 | — | census | todo | see raw table for len |
| 43 | 1150 | — | DGROUP (data) | todo | derived from .DEF + data segs |

## Session log

- 2026-10-19 (pre-flight): plan written; TLINK 7.1 correction recorded;
  dosbox-x installed; BC++ 4.52 ISO downloading; ne_cmp.py written.
- 2026-10-19 (phase 1, first night): BC++ 4.52 ISO downloaded (md5
  verified) + full toolchain installed at C:\BORLAND; TASM 5.0 acquired
  (its TLINK is exactly 7.1.30.1, 1996 — runs and self-identifies in the
  harness); pre-installed Windows 3.1 under headless dosbox-x boots and
  runs the build batch (BCC.EXE is Win16-hosted — the whole pipeline
  needs Windows); **BCC 4.52 compiles in-harness (HELLO.OBJ produced)**;
  TLINK blocked by the DOS-box PIF memory cap (agent RunnerFix on it);
  the phase-1 RTL gate moved to the LIBRARY level — CWL.LIB manifest
  dumped (2098 lines), the OMF↔target matcher dispatched (agent
  RtlGate); BC++ 5.02 ISO downloading as the fallback RTL source.
  Appended tails measured: HH16 11,776B @0x79200, UNLOCK 15,360B
  (partially shared structure — phase 4).
- 2026-10-19 (phase 1 CLOSED — both gates green): **the runner** (agent
  RunnerFix): TLINK 7.1.30.1 links deterministically — HELLO.EXE built,
  NE stamp 7.1, identical MD5 across 3 reruns; the blocker was the
  _DEFAULT.PIF 386-record XMS-desired cap (file offset 0x1C5 → 0xFFFF;
  full recipe in TOOLCHAIN.md §the runner fix). **The RTL gate** (agent
  RtlGate): PASS — HH16/UNLOCK seg-1 82.4% covered (72.1% hard-equal) by
  CWL+MATHWL+C0WL with no linker involved; the float scanner = mathwl:
  scantod2 (769/794B), cwl:scanner = the 0x1f52 scan engine (97-100%
  hard), exact-object proofs h_ldiv/longtoa/signal at 100%; omf_match.py
  + the OMF/NE reloc laws documented in
  src2/target/phase1-rtl-gate.txt. Residual ~18% = near-call operand
  drift + 4 function-sized blocks (CRTLDLL.LIB/NOEHL.LIB candidates).
  Combined with the RTL-source finding: the working model is Theatrix
  compiling Borland's shipped RTL 6.5 source with their own build —
  phase 3's per-module work will pin each side. NEXT: the TASM flags-pin
  experiment (assemble MATH/WIN16/SCANTOD vs target 042c), then phase 2.
- 2026-10-19 (phase 1 fully CLOSED — the flags-pin proof): compiled
  MATHLIB/SCANTOD2.CAS with Borland's own WIN16.MAK RTL flags
  (`-ml -WE -Vs -O1 -a- -c -D_WINDOWS -w -w-asm -xc -X -zC_TEXT
  -zR_DATA`, via BCC response file — DOS batch lines cap at 126 chars;
  .CAS must be copied to .C); TASM 4.1 spawned internally. omf_match.py
  places our OBJ module EXACTLY at the target float-scanner 0x42c with
  the only deltas at fixup sites — and the linked form there
  (`90 0e e8 rel16`) is TLINK 7.1's same-segment far-call rewrite of
  the OBJ's `9a 00000000`. Source→BCC→OBJ reproduces target code bytes;
  the pipeline is proven at function granularity. Full tuple + proof in
  TOOLCHAIN.md §the winning tuple. NEXT: phase 2 (DEF/import/entry
  derivation + skeleton link) and the RTL-first segment-1 rebuild.
- 2026-10-19 (late night, parent): **the source-version flip** —
  REALCVT2 compiled from the BC++ 5.02 ISO's RTL 8.0 tree places
  462/466 HARD bytes at HH16 seg-1 T:0x025a-0x042c (the 4.52 tree's
  version is fragmented/different) ⇒ the target's CRT is the
  5.x-generation RTL; the 82% that matched 4.52 are the
  unchanged-since-6.5 modules. gen_seg1.py now carries RTL8_MODS
  (per-module source-version swap; C:\BCRTL8 installed, staged at
  D:\RTL8) + MATHLIB's CCSFX flags from Borland's own makefile
  (-D__NO_INTRINSICS__ -Z, NOOPT). **The hardening** (after three VM
  races bit us): src2/build/run_vm.sh (the only launcher — kills
  zombies, refuses regen races, reaps) + src2/build/validate_build.py
  (host-side case-insensitive proof every batch path resolves BEFORE
  any VM boot) + the LINKONLY marker discipline (it silently skipped
  compiles for hours). Healthy builds are FAST (~20-30s full). State:
  our 99 own OBJs place at 78.4% (70.0% hard) of HH16 seg-1; raw
  positional 14.7% (from 5.8%) — REALCVT2's fix re-aligned its
  neighborhood; the rest is LINK ORDER (our seg-1 26,459B vs target
  21,366B). Agent LinkOrder dispatched on the order-convergence
  milestone (target ≥50% raw).
- 2026-10-19 (phase 3 — seg-1 link order CONVERGED, 90.1% raw, agent
  LinkOrder): the target's seg-1 module ORDER was extracted by painting
  omf_match placements of our OBJs onto HH16 seg-1 (owner runs >= 24B) —
  the old order was right through the FSTR band but wrong after (ERREXIT
  belongs after SIGNAL at 0x4eab, the string family + GETDATE end the
  segment at 0x4fba..0x5376, CVTFAK sits at 0x3da1 after ATOL not near
  XCVT, and GETDATE is the LAST module). Raw positional jumped
  14.7% -> **90.1%** (18,215/20,224 non-fixup bytes, 242 divergent
  ranges; EXE 64,542B after the drop-test). The order alone gave only
  ~14% because EVERY size delta de-phases the whole downstream stream:
  per-module size equality is mandatory. The locks, in discovery order:
  (1) the matherr trio overruns +188B (_matherr+_matherrl vs one 188B
  target pair) — replaced by verbatim zone pads, modules kept linked at
  the tail for publics; (2) getc (486B vs 178B), fflush (209 vs 40),
  putc (970 vs 966), new (725 vs 654), heap/farheap (+57/+87), assert,
  errexit, the C++ string family — all DIFFERENT GENERATIONS: the OBJX
  bake rig (28 -O1/-O2/-WE variants compiled to D:\OBJX, never linked)
  ruled flags out, so those zones are verbatim pads too (7,017B total
  scaffolding incl. the 1,492B unidentified EH zone at 0x16a2 — every
  pad byte is target-truth, INITCB standing, all catalogued in
  src2/target/seg1-order.txt); (3) THE ALIGNMENT LAW (the session's key
  discovery, step-4 answered): TLINK word-aligns each _TEXT contribution
  per its OWN SEGDEF — BCC/CAS emit WORD, TASM emits WORD under
  __WINDOWS__ and BYTE under __LARGE__-only (RULES.ASI); the target's
  odd TASM starts (wintrans 0x0ae3, ftol 0x11dd, winmem 0x4533, setjmp
  0x4a6b) prove those four were assembled WITHOUT __WINDOWS__, and our
  TASM_D now matches — no TLINK /A involved. Hand-planting 1-byte
  'odd+1' pads DOUBLE-PADS (TLINK emits those bytes itself) and cost a
  build to learn. Progression: 14.7 open -> 14.4 order-only -> 19.0
  zone pads v1 -> 16.6 (1B-pad misstep) -> 19.3 removed -> 25.7
  (alignment law) -> 82.1 (M16 probe ground truth: matherr = [0x0dd8,
  0x0e08), the matcher's 0x0dda anchor was an artifact — probe the OBJ
  image, never trust single-anchor placements) -> 90.1 (exit/setjmp +1
  zone shift absorbed). DROP-TEST green: MATCH CHECKS XALLOC FULLPATH
  IOMACRO OPRCALL1 ABORT N_LXMUL removed from the link — LINK-OK, 0
  undefineds, EXE 94,242 -> 64,542B, raw unchanged (they were tail-only).
  Remaining 2,009B = content drift inside identified compiled modules
  (open/exit/fheap/signal/vprinter/fseek/perror/setvbuf windows) + the
  documented DGROUP-immediate class — phase-4 source-derivation work,
  NOT order problems. Order table (target-offset | size | hard/zone |
  disposition for all 66 pads + 90 linked modules): 
  src2/target/seg1-order.txt. Repro: gen_seg1.py -> validate_build.py ->
  run_vm.sh CRT.EXE 900 -> seg_cmp (ord 1). NEXT: phase-4 source pinning
  of the replaced-module generations (matherr pair, getc/fflush/flushout,
  new, heap/farheap, assert/errexit, string family) and identification
  of the EH/mystery zones; each pin = swap a pad for the compiled module.
- 2026-10-19 (phase 3 OPENER — seg-1 rebuilt from RTL source and linked,
  agent SegOneRebuild): **our BCC/TASM/TLINK now compile ~100 RTL modules
  from C:\BCRTL source and TLINK links them into D:\CRT.EXE (87,074B, NE
  7.1, 0 undefineds)** with CWL.LIB+MATHWL.LIB backfilling only the
  no-source EH/exception modules (xx/xxa/xxv/ehinst — rules.mak missing
  from the ISO) into separate _TEXTC/_TEXTB segments. Our objects cover
  **75.8% of HH16 seg-1** (16,187/21,366B) with byte-equal-modulo-fixup
  placements (~40 windows at 100% hard: SCANTOD2/FTOL/LDTRUNC/H_LDIV/
  LONGTOA/ASMMEM/FSTR*/FSEEK/PUTC/GETDATE...), the same modules the
  phase-1 gate matched from the prebuilt libs — now reproduced FROM
  SOURCE. c0w zone byte-exact modulo 12 documented bytes after
  replicating (as flagged scaffolding) Theatrix's 29B CGINITCB thunk-init
  insert inside c0w + the 12B CGINITCB header. Raw positional match is
  5.8% ONLY because one per-module flag variant (REALCVT2 prologue
  `55 8b ec` vs our frameless `56 57`, a -Vs/optimizer isolate) shifts
  the tail; next iteration pins that variant and re-measures. Full
  mechanics + residual list with causes in src2/target/seg1-rebuild.txt
  (TLINK RSP '+'-glue grammar, /L no-space, 0-based NE sectors fixed in
  ne_cmp.py, WINDPMI/TLIB dead ends, TASM per-module define pins).
  Build entry: src2/build/gen_seg1.py → D:\WBUILD.BAT (also D:\LINKONLY
  marker for link-only reruns). ne_cmp.py sector-base fix affects ALL
  earlier per-segment byte stats (they compared (sec-1)-shifted data;
  segment TABLE stats unaffected; omf_match.py was already 0-based and
  the phase-1 gate conclusions stand).

## MAIN16.DLL (57 segments — fill at phase 3 start)

## UNLOCK.EXE (43 segments — twin of HH16; inherits its rows; variant
zones: ords 5, 23, 30(10e8), 34(1108), 41(1140) + the identical trio)
