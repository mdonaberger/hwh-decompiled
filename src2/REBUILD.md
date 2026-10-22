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
| 5 | 1020 | 15689 | scene_composition (RefArray/scene) | todo | same code re-laid-out vs twin (twin_local) — size-match problem, NOT a variant |
| 6 | 1028 | 248 | census 1028 band | todo | |
| 7 | 1030 | 8219 | window_manager (span list) | todo | twin match 8200/8219 |
| 8 | 1038 | 8151 | census | todo | |
| 9 | 1040 | 11903 | census (seg1040) | todo | twin match 11899/11903 |
| 10 | 1048 | 7836 | census (text/ctype family) | todo | twin match 7832/7836 |
| 11 | 1050 | 7680 | census (prefs band) | todo | |
| 12 | 1058 | 6693 | actor_manager (token family) | todo | |
| 13 | 1060 | 27621 | actor_manager (records) | todo | twin match 27603/27621 |
| 14 | 1068 | 26256 | animation.cpp (rope) | todo | twin match 26254/26256 |
| 15 | 1070 | 3341 | census | todo | |
| 16 | 1078 | 7386 | census (api table ctor) | todo | twin 7301B |
| 17 | 1080 | 7474 | window_manager (api-slot/popup registry) | todo | |
| 18 | 1088 | 6628 | census | todo | |
| 19 | 1090 | 6795 | census | todo | |
| 20 | 1098 | 16267 | window_manager (pump/clock) | todo | |
| 21 | 10a0 | 7537 | scene_composition (10a0 map family) | todo | |
| 22 | 10a8 | 4842 | census (walk) | todo | |
| 23 | 10b0 | 4315 | census | todo | twin 4307B — same code re-laid-out (twin_local) |
| 24 | 10b8 | 8103 | actor_manager (RefArrayBase) | todo | |
| 25 | 10c0 | 7999 | actor_manager (list control) | todo | |
| 26 | 10c8 | 7084 | census | todo | |
| 27 | 10d0 | 4610 | actor_manager (menu family) | todo | |
| 28 | 10d8 | 4011 | actor_manager | todo | |
| 29 | 10e0 | 11756 | census | todo | |
| 30 | 10e8 | 2451 | census | todo | |
| 31 | 10f0 | 27522 | sprite_renderer + actor_manager (blit) | todo | positional 1488/27282 is the cumulative-shift ARTIFACT — twin_local 93.4% at a constant −68B shift from 0x400: same code, re-laid-out; NOT a variant |
| 32 | 10f8 | 6315 | census (roster) | todo | twin 3637B |
| 33 | 1100 | 3660 | census | todo | |
| 34 | 1108 | 11849 | census (string class) | todo | twin 7218B — measures 98.68% equal; twin_local identical-verdict: NOT a variant |
| 35 | 1110 | 7290 | census (WinMain) | todo | same code re-laid-out vs twin (twin_local: −72B shift, 76.5% local) |
| 36 | 1118 | 4552 | census | todo | |
| 37 | 1120 | 8140 | animation.cpp (far heap) | todo | |
| 38 | 1128 | 5748 | census | todo | |
| 39 | 1130 | 2879 | census (TTS — src/sound EMPTY) | todo | atlas gap |
| 40 | 1138 | 15716 | borland_runtime (EH/RTTI RTL) | rtl-by-link | |
| 41 | 1140 | 3128 | census | todo | |
| 42 | 1148 | 16 | census | todo | |
| 43 | 1150 | 36562 | DGROUP (data) | todo | derived from .DEF + data segs; the ONE genuine twin variant — DATA, not code: HH16 36,562B vs UNLOCK 34,234B string tables |
<!-- drift: row 40 atlas-source "borland_runtime (EH/RTTI RTL)" + status rtl-by-link predate the ledger (ledger notes ord 40 = NO ATLAS); not moved — atlas column is out of scope. Row 1 note "20582/21366 match vs UNLOCK twin" not re-derived from ledger (twin% 96.13 = 19488/20272 fixup-masked comparable); kept verbatim per task rules. Row 42 note "see raw table for len" removed — it referenced the previously-missing bytes cell, now 16 per ledger. -->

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
- 2026-10-20 (phase-4 variant authoring — 93.1% → **93.8%**, agent
  VariantAuth): per-window Theatrix-variant work. LANDED: (1) Z4 pad lo
  0x4aef→0x4aee — SETJMP is 131B byte-identical; the '56' at 0x4aee is
  the Z4 block's first byte (+85B, 93.1→93.5%); (2) AP pad hi 0x500a→
  0x501c / CT [0x50d1,0x50f0)→[0x50e3,0x50f0) — the target's append1
  epilogue runs 18B further (data-anchored: relocated dword `bb 00 00
  00` ↔ 0x502d; prologue M:0x34 ↔ 0x5051), fixing most of the ctor3
  cluster; (3) src2/rtlvar/XFCLOSE.C — level-guard source delta
  (`if (fp->level < 0)` around fclose, +6B = the target's 73B module),
  pad XC 7B→1B; (4) src2/rtlvar/FLUSHALL.C — 8.0 body WITHOUT the
  flushall→_flushall wrapper (83B = the target's module; the 0x00 at
  0x2a59 is stray), pad FO2 → [0x2a59,0x2ad9). gen_seg1.py gained the
  RTLVAR hook (auto-scan of src2/rtlvar/, D:\RTLVAR[8] staging) +
  FLAGS_LEVEL. Tooling: src2/tools/zone_dis.py (two-side fixup-masked
  disasm), src2/build/add_probes.py (probe injector). OPEN WINDOWS
  (open 373B / fseek 242B / setvbuf 131B / ctor3-in-function 93B): the
  target lacks TWO -O1 micro-passes — the high-byte-test peephole
  (open's f7 46 0a 00c0/0080 word tests) and redundant-load elimination
  at pointer-RMW boundaries (fseek/setvbuf `mov bx,[bp+6]` reloads).
  REFUTED by probes: six source idioms, -O2, plain -O, -Z, -B,
  register-removal, -Vs-removal, BC++ 3.1 (wrong codegen generation),
  BC++ 4.5 (BCC.EXE md5-identical to 4.52: a2800f57...). Full both-side
  disasm + hypothesis trail: src2/target/seg1-variants.txt. NEXT:
  asm-test variant of open.cas (VPRINTER-style), 7.x RTL acquisition,
  ctor3 in-function diff. Repro: gen_seg1.py → validate_build.py →
  run_vm.sh → seg_cmp (93.8% reproduced).

- 2026-10-20 (phase-4 peephole class CLOSED — 93.8% → **96.9%**, agent
  PeepholeHunt): the open/fseek/setvbuf windows cracked via the
  __emit__-byte technique, not flags. LEVER 1 (docs): the full granular
  optimizer class extracted from the BC++ 4.0 User's Guide (bitsavers
  PDF, Table 3.1 + Ch.3 — -O/-O1/-Os/-O2/-Ot/-Ox/-G/-Oa/-Ob/-Oc/-Od/
  -Oe/-Og/-Oi/-Ol/-Om/-Op/-Ov/-Ow/-Z + -k/-N/-v/-y/-d); ground truth
  from BCC 4.52: -Ow REJECTED, the whole -Ox- negation class REJECTED
  (granular switches are opt-in only), everything else ACCEPTED and
  baked as 39 cells × 3 modules — the -O1 baseline (238/270 open,
  417/426 fseek, 219/249 setvbuf) beat every cell. KEY doc facts:
  -O1 ≡ -Os is ONLY the duplicate-sequence scanner; CSE passes are
  opt-in and off by default. LEVER 2: archive.org BC++ 4.0 item
  de-raw'd (2352-byte Mode-1 sectors → BORLANDC_402 ISO) and installed
  as C:\BCC40 (BCC.EXE md5 6f98b984, Jun-94, its RTL tree = source
  Version 6.02) — compiles the full tuple in-harness; verdict NEGATIVE:
  4.02's -O1 codegen is byte-identical to 4.52's on all three windows
  (the high-byte-test peephole and pointer-RMW load elimination are
  UNCONDITIONAL in 4.02, 4.5 and 4.52); winworld-4.02-floppy fallback
  moot; no BCC40_MODS wiring. LEVER 3 (the O1-record NEXT LEVER, now
  demonstrated): the target's open() byte-forms 10 of its 12 test sites
  (peephole ACTIVE) but leaves T:3614 (0xc000) and T:3701 (0x8000) as
  word tests → hand-planted bytes, VPRINTER model. src2/rtlvar/
  OPEN.CAS: the two tests as `__emit__` byte sequences (f7 46 0a 00 c0 /
  75 09 and f7 46 0a 00 80 / 74 24) — __emit__ references no C variable
  and adds no asm statement, so 4.52 keeps the devstat ax-cache (no
  reload) and jump contraction (every inline-asm form failed: oflag-
  referencing asm inserts `mov ax,[bp-4]` +3B; [bp+0ah] literal asm
  destroys the frame optimization (+87B); full-asm site 2 byte-exact
  but its asm CALL suppresses contraction (+2B); label/goto placement
  must put the site-2 join after the whole if/else = target's 74 24
  threading). src2/rtlvar/FSEEK.CAS: the T:2c02 fp reload as
  `__emit__(0x8B,0x5E,0x06)` — writes the value already in bx, i.e.
  semantically transparent, exactly the target's +3B (T:2c9c keeps the
  compiler's mov; the target's les is a 1-byte addressing variant).
  SETVBUF emit REVERTED (compiler re-materialises fp before the emit
  point there — double-load + displaced flags AND; documented, zone
  stays the 290B C compile + SV4 4B). Module/pad law learned: target
  spans measured from bytes, not records — open 452B [0x35d6,0x379a)
  (OP2 pad REMOVED — the "2B pad" was open's own 4d cb), fseek 491B
  [0x2b38,0x2d23) (FSK 4B→1B). Campaign: 93.8% → **96.9% raw**
  (19,646/20,268, 202 ranges). Remaining seg-1 residuals: setvbuf
  reload delta (43B+37B, no transparent construction), ctor3
  in-function (49B, O4), the documented DGROUP-immediate class.
  Full trail: src2/target/seg1-peephole.txt. Repro: gen_seg1.py →
  validate_build.py → run_vm.sh CRT.EXE 900 → seg_cmp (96.9%
  reproduced).
- 2026-10-20 (phase-3 residual bake CLOSED — 90.1% → **93.1%**, agent
  ResidualBake): per-module generation arbitration via the new
  src2/tools/zone_probe.py (exact in-zone eq/hard counts over the target
  fixup mask) + GEN_BAKES (both trees compiled to D:\OBJX) + a full
  8.0-tree sweep (1,041 sources → D:\OBJ8, 635 clean). **BC++ 5.0
  acquired and closed negative**: archive.org `borland-c5` BorlandC.ISO
  (634MB, md5 89bbc2a8...) — its CWL.LIB is md5-IDENTICAL to 5.02's and
  its SOURCE/RTL is the same "Version 8.0" tree; the intermediate 7.x
  generation is not publicly available (winworld login-gated). FLIPS
  (RTL8_MODS += EXIT, FHEAP, FLUSHALL; EXTRA_FLAGS -f287 removed from
  SQRT): EXIT8 156 eq @0x4986 vs 142 (adds __CG_QUIET; the module HEAD
  was hiding inside old PADAX — anchor moved, PADAX gone, PADEX now
  [0x4a52,0x4a6b]); FHEAP8 449 vs 345 — old PADFH2 (11B) was exactly the
  507B module's tail (== shipped CWL fheap), pad removed; FLUSHALL8 68 vs
  44 (`&& fp->level`; 92B overlays PADFA, removed); SQRT: -f287 scored
  0/62, the plain-8087-form compile scores 46 @0x10ce (== shipped mathwl
  sqrt 67B), PADSQ 7B→1B. Six modules (open signal vprinter fseek perror
  setvbuf) compile BYTE-IDENTICAL from both trees (banner-only diffs) —
  their ~955B residual + ctor3/setjmp/xfclose windows pin to Theatrix's
  own RTL build, not to any shipped generation. NO-SOURCE BLOCKS
  identified: Z5@0x4db3 = **errexit 8.0** (CWL 5.02 errexit walks
  0x4dc6..0x4fa8 across Z5+PADER+Z6; our 8.0 compile == CWL byte-exact;
  stays a pad — pads are 100% target-truth), Z1a@0x16a6 = **ehinst**
  (99/189; EH sources unshipped); Z2@0x1d95 (xclose 22/26 fragment only)
  and Z1b@0x18f6 unresolved by any lib or the full sweep. LAWS learned
  (three builds sacrificed): odd-offset EQ-scan wins for BCC WORD-segdef
  modules are fixup-mask ARTIFACTS — TLINK cannot place them there
  (OP1/FS3/SV3 double-pad misadventure 91.8→52.7%); hex arithmetic
  discipline (0x4986+0xCC=0x4A52 — two seams lost to mental-hex slips;
  the drift-map locator pins each seam in one run); PADEX hi=0x4a6b beat
  0x4a6c by +18 in two independent A/Bs. Full per-module table + why in
  src2/target/seg1-residual.txt; order-table addendum in
  seg1-order.txt. Repro: gen_seg1.py → validate_build.py → run_vm.sh
  CRT.EXE 900 → seg_cmp (93.1% reproduced). NEXT (phase 4): hand-derive
  the Theatrix-variant windows (open 373B, fseek 242B, setvbuf 122B,
  signal ~120B) from target bytes; Z2/Z1b identification; DGROUP-immediate
  class.
- 2026-10-20 (plan v2 written, agent PlanAuthor): **src2/PLAN.md fully
  rewritten** as the loop operating manual, integrating the current state
  (seg-1 96.9% = pads 6,627B @99.7% + compiled 13,769B @95.6%; the nine
  sub-90% zones; the harness audit — all 16 tools + 3 build entries green,
  pad_check's always-0 exit code, omf_match's default --log overwrite,
  work_queue/ledger_build determinism; the 4-seam in-flight drift → PLAN
  Phase A ITEM 0 = one clean rebuild to re-establish the green baseline
  before any new work) and replacing the stale v1 phase numbering with the
  remaining-work map: **A** seg-1 closure (nine zones + ctor3 49B +
  setvbuf 43B/37B + Z2 + ehinst/CRTLDLL lead + DGROUP-immediate; gate =
  100% non-fixup bytes, pad_check clean) · **B** the phase-3 viability
  probe on MAIN16 seg 27 with the TICKET's verbatim verdict ladder
  (100% → VIABLE; 80–95% plateau → VIABLE WITH EFFORT; inline-asm needed →
  VIABLE BUT EXPENSIVE; unreproducible → STOP + owner ruling packet;
  verdict file src2/target/phase3-viability.md) · **C** skeleton
  three-target link (DEFs/import-libs/entry points; ne_cmp table equality
  + QEMU load) · **D** mass authoring per work-queue.json, unit = MODULE,
  P3 census first · **E** tables/resources/DGROUP/tails · **F** MD5 +
  QEMU behavioral gate. Also codified: the ≤4-flash-agent protocol with
  the fill-in-the-blanks ticket template, the per-turn env check
  (pad_check output parsed, never its exit code), the interruption-recovery
  rule (suspect stale pads first — twice bitten), the full tool/command
  inventory with audit-verified invocations, and the updated risk +
  never-touch registers. **This table's twin notes were corrected** per
  twin-map.md/twin_local: ords 5/23/30/31/34/35 notes no longer claim
  variant zones (same code re-laid-out; ord 30's "diverges hard" was the
  positional artifact), ord 41 is not a code variant, and ord 43 (DGROUP
  DATA) is the only genuine twin variant; the UNLOCK header line updated
  to match. The HH16 table's back-half ord/gid/bytes cells still predate
  the generated ledger — src2/target/ledger-143.{md,json} is authoritative
  (drift noted under UNLOCK). No VM runs; no commits.

- 2026-10-20 PM (loop session: baseline+verdict, agents
  SegOneBaseline/ViabilityProbe/ZoneScout): **Phase A Item 0 CLOSED** —
  the full chain (gen_seg1.py → validate_build.py → run_vm.sh →
  seg_cmp) reproduced the 12:52 build byte-for-byte (CRT.EXE md5
  6fb3c93b… before=after), 96.9% confirmed; the 4 pad seams (SQRT 1 B,
  ATEXIT 16 B, EXIT 25 B, CTOR3 13 B) diagnosed as checker-model
  artifacts, 0 real drift (binary probes EXIT 181/204@0x4986 vs
  12/204@0x4996 etc.); derive-pads law implemented in gen_seg1.py
  (behavior-preserving — WBUILD.BAT md5 unchanged; drift-catching
  verified per synthetic test); seg1-order.txt 3 rows refreshed +
  pad_check.py gained SEGDEF align-up → pad_check now reports 0 seams
  with the negative control passing. **Phase B verdict: VIABLE WITH
  EFFORT** — 86.11% (93/108) on MenuEntryCtor @ 10d0:06d8
  (src2/target/phase3-viability.md); app-band compile class discovered
  (TOOLCHAIN.md §the app-band compile class: RTL tuple with -WE→-WD,
  +N, +3; pending one closure iteration; HH16 -WE variant UNVERIFIED);
  15 residual bytes in named classes B/C/D/E/F/A with levers — BCC 4.02
  generation test = lever #1. **Phase D UNBLOCKED.** Zone digest
  (src2/target/zones-2026-10-20/): RAND/ATEXIT/_POW10/FSTRTOK already
  100% eq/hard (their sub-90 scores were the DGROUP-immediate class =
  link-time DGROUP-base patching, closes systemically at the real
  link); PERROR 96.1%, SQRT 97.9%, SIGNAL 85.4% same class; SETVBUF =
  the 2 documented reload windows (43B/37B); Z2 = xclose tail (CWL 100%
  @0x1e62) + ~205B unidentified head (stays pad); Z1b ehinst CONFIRMED
  (CWL 76.3 / CRTLDLL 75.83); CTOR3 12.2% = hardest, own ticket.
  DIRECTOR CORRECTION (recorded in DIGEST.md): the digest's "near-call
  idiom = one codegen flag" hypothesis is superseded — the
  `90 0e e8 rel16` form is TLINK 7.1's same-segment far-call REWRITE
  (TOOLCHAIN flags-pin proof); those 6 sites close automatically in the
  real three-target link, NOT by flag-hunting; the DGROUP-immediate
  class is link-time base patching likewise. NEXT: (1) BCC 4.02
  generation test on the V7 source (classes B/D/A); (2) SETVBUF reload
  windows via the __emit__ precedent; (3) CTOR3 ticket; (4) Phase C
  skeleton link (also the test-bed for the DGROUP/near-call link
  classes); (5) Phase D start: author seg 27's remaining 16 functions
  under the app-band class. No commits.

- 2026-10-21 (loop session: gen-bake + phase-C window + phase-D drafts,
  agents GenBake/SkelPrep/AppDraft):
  **(i) GEN-BAKE — app-band tuple CLOSED.** BCC 4.02 = dead lever
  (_TEXT byte-identical to 4.52 in both -WD and -WE cells); -Vs is an
  md5 no-op for string-free TUs; -WD CONFIRMED for MAIN16 (the open
  check from 2026-10-20 closes; the HH16/UNLOCK one-cell A/B remains
  open, ~4.7-pt expected separation); -Z- closes classes D+E and -O
  (NOT -O1) closes class A (the si/di ring) ⇒ **final app-band tuple
  `-ml -WD -Vs -O -Z- -a- -c -D_WINDOWS -w -w-asm -xc -X -zC_TEXT
  -zR_DATA -N -3` = 102/108 = 94.44%** (module 133 B vs target 130 B;
  was 86.11%). V8's "43.66% — -O1 stays" corrected as a linear-window
  artifact (aligned comparison: tie). Standing deviations are documented
  per-family constants, not blockers: B 3 B (pop-cx cleanup peephole,
  generation-stable), C 2 B (self-heals), F 1 B (ss: override), 3 B
  extra les. viability §6 / TOOLCHAIN / PLAN updated with dated
  corrections.
  **(ii) PHASE-C WINDOW — TLINK 7.1.30.1 law trove (25-probe bisect).**
  ONE module-definition section per link (any second top-level statement
  = Fatal Syntax; of multiple DEF files only the FIRST is processed);
  DESCRIPTION / EXETYPE / HEAPSIZE rejected, NAME / LIBRARY /
  STACKSIZE / SEGMENTS / CODE / DATA / EXPORTS / STUB accepted alone;
  /S is 32-bit-only; BCC compiles .DEF as C++ (no forwarding); DEF
  SEGMENTS do NOT materialize without objects; TLINK 7 PACKS small code
  segments by default ⇒ /P- mandatory; segment order = OBJ encounter
  order; resident name = output filename; WEP is CRT-side auto-exported
  (C0DL ships it; the source-WEP axis is retired); CODE PRELOAD MOVEABLE
  DISCARDABLE ⇒ exact 0x1d50 on BCC code segs (TASM stubs 0x1c50 — the
  0x0100 bit arrives with BCC modules in Phase D); DGROUP 0x0d51 is
  reachable via DATA PRELOAD MOVEABLE MULTIPLE but blocked by the
  single-section limit; __LockDLL is referenced by c0d.asm and exists in
  NO shipped lib (scaffold until Phase D); stack floor warning <0x1400.
  SYSTEMIC CLASSES: the far-call rewrite `9a→90 0e e8 rel16` CONFIRMED
  link-stage (116 skeleton sites with target-pattern contexts);
  DGROUP-immediate file form = `b8 imm16`+BASE fixup on BOTH sides ⇒ the
  ~12 B c0w delta class is SOURCE-SHAPE, not link-stage. All three
  targets LINK end-to-end (58,712 / 58,712 / 31,012 B, linkver 7.1,
  entry 1:0, SS=auto); HONEST gate: ne_cmp table equality NOT passed —
  structurally unreachable with the prebuilt-RTL scaffold (+3/+3/+1
  segs); retires as Phase D compiles the CRT band from source.
  gen_def.py stack/heap field bug FIXED (NE+0x10/0x12); canonical DEFs
  regenerated, idempotent (md5s 3b7a5205… / a6c3a1d3… / b2d412d8…);
  IMPORTS residue dropped (TLINK satisfies imports from OBJ fixups vs
  IMPORT.LIB; IMPORT.LIB covers all 7/3/7 modrefs; no IMPLIB needed;
  SVTTS/SVTRAN are not imported by any target). QEMU: no boot media
  exists — build queued.
  **(iii) APP-DRAFT — seg 27 fully drafted.** All 16 remaining 10d0
  functions drafted under src2/app/ (8 clean, 8 flagged decomp-ambiguity
  notes; none block compilation). Four byte-evidenced pilot/decomp
  discrepancies: the pilot's pose-family store order is REVERSED vs the
  bytes (method word first); EntryMatches 0bb1 = 3-word call (decomp
  drops w48) + dword compare; the MenuId +8 term is SIGNED 16-bit
  (cdq/idiv); PopupCommit create = 8-arg form (the 0xffff:0xffff
  template pair is real).
  **(iv) NEXT:** (1) compile+measure the 16 drafts under the final tuple
  (Phase D ignition; viab_zone --zone per function) + the first HH16
  app-segment -WE/-WD A/B cell; (2) seg-1 closure: SETVBUF 2 reload
  windows, CTOR3 ticket, c0w ~12 B source-shape; (3) QEMU boot media
  build (DOS+Win3.1 install); (4) P3 census (src/sound, MAIN16 ord 57,
  DGROUPs); (5) Phase E instrument gaps: ne_cmp name/entry tables
  unimplemented, MAIN16 tail via NE+0x2C. No commits.

- 2026-10-21 PM (loop session: Phase D ignition + seg-1 derivations + P3
  census, agents AppCompile/SegOneCtor3/P3Census):
  **(i) APP-COMPILE — Phase D ignition.** 3 VM windows (initial +
  iteration + same-source rerun after an FS1C99 quoted-include staging
  fix; window bound honored thereafter). **4 functions at 100.00% hard**
  (MCI0CC2 sanity, PSR1698, MTL1A18, SC1D7B — plus the probe at 94.44%
  = 5 at ceiling modulo standing classes); 9 anchored ≥84% (MNE075A
  93.28 standing-only, MO1C36 93.48, MID12DA 90.32, PSD1706 89.63,
  FS1C99 88.33, MF1CE0 86.40, MTC0C6A 84.00, MM1A68 84.07, POP1AE2
  unplaced-but-decode-clean); 2 blocked on NEW-3 (MA18B2, MCD1968 —
  BCC EH machinery: registration lcall + state stores; needs
  try/except source-shape reconstruction). NEW classes registered:
  NEW-1 epilogue locals-release (`lea sp,[bp-2]` vs pop-cx pair),
  NEW-2 multi-return tail-merge (BCC shares tails, target inlines
  epilogues), NEW-3 EH machinery (OPEN), NEW-4 long-return spill
  (dx:ax vs FP_SEG/FP_OFF spills). Iterations landed: PoseNode 8-byte
  gap 0x0d..0x14, MID12DA spilled locals, near-cast live count, popup
  APIVTBL 0x4f0c dispatch slots (+0x230..+0x250), MM1A68 latch tree,
  char returns, FS1C99 intra-TU near call (`push cs; call` CONFIRMED),
  MF1CE0 rewrite, POP1AE2 packet reorder, MCD1968 LONG RemoveAt +
  3-word TallyFree. Round-3 staged shapes (PSC1594 far-ptr helpers,
  PSD1706 ListDtor/ListFinalize far-ptr, RefArrayFetch/RemoveAt
  far-ptr+LONG, register LONG id) NOT yet compiled. Span corrections:
  SC1D7B [0x1d7b,0x1da8) 45 B, FS1C99 retf 0x1cdf (70 B). Instrument:
  appc_zone.py (aligned walk-forward, neither-side-masked denominator;
  dis_zone.py capstone side-by-side) promoted to src2/viab/. Full
  trail: src2/target/appc-results-2026-10-20.md.
  **(ii) SEG-1 DERIVATIONS** (src2/target/ctor3-derivation-2026-10-20.md)
  — the digest's CTOR3 "12.2% hardest" row RETIRED (stale Δ0x5009
  alignment artifact; true placement 0x501c scores 47/147 = 32.0%);
  target module is 211 B [0x501c,0x50ef), not 199 B; the +6 B/function
  divergence = the BC4.x EH exception-object cleanup helper from a
  different EH-runtime vintage — fix = BC40 (6.02) recompile of
  STRING/CTOR3.CPP, byte-predicted 211 B module, gen_seg1 diff block
  staged (apply only after probe passes); same probe queued for
  APPEND1/COPY1/INSERT1/INSERT2/STRINGS/NEW (the string-family
  scaffold zones may close in one stroke). SETVBUF resolved to ONE
  planted reload (`8b 5e 06` @T:0x321b; module 290→293 B; PADSV4
  auto-derives 4 B→1 B) with the S1→S2→S3 emit ladder staged (S4
  hand-asm refuted — do not spend). NEW IDENTIFICATION: PADNW+PADZ8
  are ONE module (function head 0x40bd straddles the boundary;
  xmsg/operator-delete/EH support; 'xmsg' literal at 0x40aa) — own
  ticket.
  **(iii) P3 CENSUS** (src2/target/p3-census-2026-10-20.md) — the P3
  class DISSOLVES: all 4 code segments walk-validated at 100% function
  coverage (1010: 51 fns 12e/25m/14h; 10d8: 33 fns 16e/16m/1h; 1140:
  17 fns 14e/1m/2h + 336 B RTTI tail); the decomp defines ZERO
  functions in these gids for HH16/UNLOCK (the atlas cites route via
  MAIN16 twins) — they are authorable NOW; MAIN16 ord 57 (11c0) is a
  DATA segment (flags 0x0d61, 615 strings + BSS — author as data, no
  functions); DGROUP delta = exactly 38 HH16-only Theatrix-Net UI
  strings + 1 UNLOCK-only ('UnMain'); UNLOCK twins 98.7/98.7/98.2%
  identical — author once. Promotion table recorded (firsts: 1140's
  29 B stubs, 10d8's ?ListDtor, 1010's ?PopupDispatch hub).
  **(iv) NEXT:** (1) round-3 compile window (verify staged shapes;
  close the 9 anchored stragglers); (2) NEW-3 EH ticket: reconstruct
  the try/except source shape for MA18B2/MCD1968; (3) CTOR3 BC40 probe
  + SETVBUF ladder window (+ optional string-family 6.02 probes); (4)
  PADNW/PADZ8 one-module ticket; (5) author the P3-promoted firsts +
  the HH16 -WE/-WD one-cell A/B at the first HH16 probe; (6) seg-27
  full-segment link attempt once all 17 place (the option-b
  instrument); (7) QEMU boot media build. No commits.
- 2026-10-20 PM II (loop session, agent vm-windows — round-3 compile +
  CTOR3 probe + SETVBUF ladder + NEW-3 EH window; 6 VM boots): **SEG-1
  96.9% → 97.6% (19,782/20,272), then → 98.2% (19,898/20,272);
  pad_check ZERO seams (46 pads)** — the audit's 4-seam drift is
  reconciled. **(i) SEG-27 ROUND-3 LANDED (W1, 16/16 compiled, zero
  regressions):** PSC1594 68.89→**91.01** (113B; far-pointer helpers +
  one assignment-in-condition), PSD1706 89.63→**96.30** (162B;
  ListDtor/ListFinalize/FarFree far forms), MF1CE0 86.40→**93.60**
  (138B; RefArrayFetch(void far*,LONG)) — ledgers updated in-file.
  POP1AE2 `register LONG id` render REFUTED by measurement (403B vs
  356/340; BCC preserves SI/DI instead of keeping dx:ax across the far
  call — NEW-4 stays open), reverted to the r2 auto; score verified
  back in the r2 class (356B, no placement). **(ii) CTOR3 BC40 probe
  FAIL** — BCC 4.02 compiles STRING/CTOR3.CPP byte-identically to 4.52
  (seg1 199B =, seg4 526B =, EXTDEF sets =): the compiler-generation
  lever is DEAD; §7.4 string-family probes mooted; gen_seg1 CPP40
  block NOT applied; **Option B APPLIED instead** — the [0x501c,0x50ef)
  ctor3 zone retired to PADCT verbatim scaffold [0x501c,0x50f0) 212B
  (derive-pads verified, no literal drift), CTOR3.OBJ tail-linked for
  @string@$bctr$qnxc (replaced-module standing, disposition b) → the
  0x5064–0x50e3 divergences VANISHED (98.2% in the same chain).
  **(iii) SETVBUF S1 ACCEPTED — ladder stopped at S1** (S2/S3 unspent,
  S4 never spent): src2/rtlvar/SETVBUF.C plants `__emit__(0x8B,0x5E,
  0x06)` exactly between the flags-mask and bsize store; module 290→
  **293B**, plant at T:0x321b exact, all later bytes baseline+3, the
  three jmp-displacement shadows self-corrected (+3 at M:0x13/0x1c/
  0x26 = the derivation's predicted-only deltas); PADSV4 auto-derived
  4B→1B; ZERO divergent ranges intersect [0x318c,0x32b2) — the 43B+
  37B reload windows CLOSED. **(iv) NEW-3 EH — shape CONFIRMED, closure
  PENDING (3 boots: linked round-1 + two probe batteries):** the
  eh-shape class compiles: registration {mov ax/mov bx/lcall
  ___InitExceptBlock(S)} + states {0xe,6}@[bp-0x18] + 20-B table + park
  geometry all PRESENT under the app tuple; frame 0x26 landed (MCD);
  MCDV6 refuted non-virtual delete (machinery vanishes — the armed
  deleting dtor NEEDS the virtual view). Two tuple facts DISCOVERED
  (both cell-proven, both no-ops for the 15 placed files): **-Vs emits
  the RTTI/type-string blobs into _TEXT (82B) — dropping it removes
  them** (G5 no-op law covers the placed files); **-Vf = far vtables**
  (alloc 0x0e→0x10, mov-vtable → the target's les-chain
  `26 c4 1f 26 ff 1f`). Best-known shapes: MA 187B / MCD 248B
  (-Vs-off -Vf), no trailing blobs, MA scores 64.49% on the extended
  extent [0x188e,0x1944). REMAINING (NEW-5, named residual): BCC's
  polymorphic bookkeeping — __RefDestructorCount() call+dec occupies
  the target's in-arm static tally slot (tally falls outside the arm),
  MCD carries a direct-dtor(flag 0)+__GetPolymorphicDTC pre-arm block
  beside the target's lone vtable deleting-call, and the -WD tail is
  `push [bp-0x24]; call ___ExitExceptBlocks` vs the target's inline
  `mov ax,[bp-0x24]; mov ss:[0x14],ax`. NEXT: (1) one EH window: link
  the EH pair with the refined EH-tuple (`-ml -WD -Vf -O -Z- -a- -c
  -D_WINDOWS -w -w-asm -xc -X -zC_TEXT -zR_DATA -N -3`, NO -Vs — placed
  15 unaffected per G5/-Vf-no-virtual), re-measure MCD -Vf %, attack
  NEW-5 via the ranked triggers (op-new visibility; base-scoped delete;
  __except-block source forms); (2) P3 drafts + the HH16 -WE/-WD A/B
  cell (appc_zone needs HH16 target wiring); (3) seg-27 stragglers
  (NEW-1/NEW-2) + POP1AE2 0x1338 shared-EH-block check; (4) unnamed EH
  functions 0x1380/0x17c7 take the class shape; (5) PADNW/PADZ8
  one-module ticket; (6) QEMU boot media. No commits.
- 2026-10-20 PM III (loop session: EH closure attempt + HH16 first
  compile + PADNW ticket, agents AppWindow2/Seg27Finish/PadnwTicket):
  **(i) EH WINDOW (AppWindow2, 4 boots).** MA18B2 **187B / 64.49%**
  (89/138, extended extent [0x188e,0x1944) — r2 number reproduced
  exactly under the main16x walk) and MCD1968 **248B / 84.17%**
  (117/139, fresh measure) under the refined EH-tuple (-Vf, no -Vs);
  canonical pair recompiled byte-identical. **NEW-5 RECLASSIFIED as a
  BCC 4.52 codegen-constant class** — zero NEW-5 bytes moved; every
  ranked lever byte-inert or refuted: op-new PRIVATE, operator-delete
  declared, dtor PRIVATE (all byte-identical 187B); base-scoped delete
  AND derived-with-base-vdtor (byte-identical 248B — BCC emits the
  direct-dtor+__GetPolymorphicDTC pre-arm block regardless of base
  scoping/derivation view); guard-object form REFUTED (77B, machinery
  lost, no anchor); -O1 REFUTED (si/di ring +4B, no EH delta); -WE and
  -WDE diagnostic cells byte-identical to EACH OTHER and BOTH keep the
  `push [bp-x]; lcall ___ExitExceptBlocks` tail ⇒ **the S-family-vs-no-S
  flag correlation marked [INFERENCE] in TOOLCHAIN is REFUTED** (the
  inline park-restore remains INSERT1-only: its CRT tuple differs in
  -O1/in-TU class defs/throw sites). Best shapes = the current files
  (ledgers updated in-file). **(ii) HH16 FIRST COMPILE + the -WE/-WD
  A/B.** appc_zone.py extended (hh16 preset: HH16.EXE, per-row ords
  3/28/41; main16x = MA extended extent; workdir arg; pre-anchor lead
  clamp; defaults regression-checked — MNE075A 93.28 exact). **-WD WINS
  the HH16 app band**: target 10d8/1010 prologue = SS-head
  (`8c d0 90` mov ax,SS;nop) + the FULL -WD machinery (`45 55 8b ec`
  + `1e 8e d8` + -N xor ax/chkstk); cell A byte-identical from byte 3;
  -WE cannot produce the ds-setup (no placement in 3/7 rows). Residual
  = the SS-head variant class (1 comparable byte/function — the
  DGROUP operand is fixup-masked; NO 4.52 flag lever exists, usage
  captured in work/BCCHELP.LOG: no smart-callback switch; -Ws invalid).
  **1140 carved OUT of the app band → RTL band**: GSP4DEE under the
  RTL tuple (-WE, NO -N) 34.07→**96.15%** (the stubs carry no -N
  signature at all). Scores (cell A unless noted): LSD10D8 **91.67**,
  LSD00D9 **92.59**, LSD00FA **88.46**, LSD0090 68.42 (honest —
  target keeps node in SI, class not source-reachable), LSD011A
  65.79→**87.50** (switch render: target `3d 03 00/74 07` cmp-AX
  je-forward = BCC's 2-case switch form; +21.7, staging→promoted),
  GSP4DEE 96.15 (RTL cell), PDP09C1 instrument-fragmented (20.55;
  structural match decode-proven modulo SS-head/link-stage call
  rewrite/NEW-2 merge; census `*5` label corrected to the x3
  add-chain; EngineNodeQuery(4) flag stands — mov ax,4/lcall
  unreachable from cdecl). Two first-compile draft defects fixed
  (LSD10D8 LIST_REC_SIZE, LSD00FA illegal `void far * far` deref).
  **(iii) SEG-27 COMPLETION DERIVATIONS (Seg27Finish).** Two new
  drafts: **MEI1380.CPP** (Zone A = a 3-function EH TU:
  MenuEntryInit@0x1380 / InitList@0x1452 / InitWrap@0x1511; the 20-B
  descriptors decoded including the obligation-count word; TU
  membership via Z2/Z3 near-calls to Z1) and **MAA17C7.CPP** (Zone B
  MenuAppendAll@0x17c7, own-TU proven via its self-chaining EH block;
  the `new MenuEntry(fetch(i))` loop confirmed; tally INSIDE the arm).
  **NEW-1 root cause: TU-GLOBAL frame-release mode** — lea sp,[bp-2]
  + inline epilogues once ANY function of the unit has >8B locals
  (corpus threshold 4<T≤12); small functions INHERIT the mode;
  resolution = TU merging (MEI1380 includes MID12DA.CPP; MTC0C6A pairs
  with its own ?fn0cda run, deliberately not merged — link order).
  **NEW-2 root cause: the -O epilogue-subsumption pass** — the target
  ran with it OFF (inlined epilogues: POP1AE2×4, MO1C36×2, FS1C99×2,
  MF1CE0×2; MTC0C6A's natural if/else join kept — the contrast pins
  the mechanism); no source lever; flag-granularity candidate recorded.
  **NEW-4 SOLVED**: `register void far *popupId` (a register FAR
  pointer = dx:ax passthrough; explains the register-LONG refutation —
  BCC assigns register longs to SI:DI); staged in POP1AE2.
  **POP1AE2 verdict: NO EH machinery** — 0x1338 is a create-packet
  TEMPLATE argument whose VALUE is the shared EH block (fixup pair
  0x1b3b/0x1b3e decodes to seg27:0x1338); round-1 render stands. Plus:
  MF1CE0 named match temp staged; popup id = ONE LONG argument
  (APIVTBL prototypes corrected in MO1C36/MM1A68/POP1AE2 — one les
  saved per call). **(iv) PADNW/PADZ8 TICKET (PadnwTicket).** Region
  re-delineated to [0x3e36,0x41c8) 914B (the prior 0x4324 end is
  inconsistent with the order table); 13 functions + 5 typeinfo/data
  blocks walked (checksum exact); **operator-delete head CORRECTED to
  0x40BE** (strict e8+3+rel; five decodes concur; the straddle
  conclusion stands); structure = a run of 4-5 small EH-runtime
  modules (M-A new/xalloc-family 648B, M-del 25B, M-delarray 25B,
  M-ctx 193B, M-wrap 20B); **10/13 functions + all data blocks
  SOURCED-in-family** (CWL.LIB new/xalloc/xmsg/del/delarray at
  93-100% — DEL/DELARRAY 95.24% at exact placements, sole diff the
  `90 0e e8` rewrite operand; F6 EH-dtor thunk = compiler-emitted
  per-module 98.51%); F9/F9b/F11 (the 6.02-gen context manager;
  xxa/xxas sources never shipped) UNSOURCED → stay verbatim pad.
  Next-window recipe: compile NEW/XALLOC/XMSG/DEL/DELARRAY.CPP (BC40
  tuple; A/B the 4.52 tuple), omf_match ≥95%, gen_seg1 link order,
  retire both pad rows — predicted zero residue.
  **NEXT:** (1) the big compile window (all staged shapes: MEI1380/
  MAA17C7, NEW-1 TU merges, NEW-4 register-far, MF1CE0 temp, APIVTBL
  LONG args, the HH16 staging fixes + promoted iterations); (2) the
  PADNW window (~700B compiled, seg-1 → ~99%); (3) NEW-2 subsumption
  flag A/B; (4) seg-27 full-segment link attempt; (5) QEMU boot media;
  (6) P1 authoring roll. No commits.
- 2026-10-20 (loop session: seg-27 push + PADNW closure + P1 seg-12
  roll, agents AppCompile3/Seg1Padnw/P1Draft):
  **(i) SEG-27 PUSH (5 windows).** Landed: MF1CE0 93.60→**96.55** (≥95;
  the `(x==0)!=0` materialization law), FS1C99 88.33→**91.53**,
  MM1A68 84.07→**86.92** (two-if re-test), POP1AE2 pre→**86.29**/317B
  (**NEW-4 LANDED** as LONG-member store `les;mov [0x17],dx;
  mov [0x15],ax` — no spill; gate wraps the body); new EH drafts
  measured: MAA17C7 **69.52**/244B + MEI1380 **70.47**/608B (machinery
  LANDS — registration, states, park, 0e e8 near-calls; residuals
  named: NEW-5 constants, EH tail class, r-spill, Z3 &obj lea); MA/MCD
  byte-exact repros. **NEW-1 FALSIFIED by direct compile** (MenuId
  keeps pop-cx INSIDE the lea-form Z-unit — the mode is per-function,
  not TU-global; the seg27-finish law is superseded). **NEW-2
  re-rooted**: -O/-O1/-O- ALL share one tail (92.13/71.11/86.52) — the
  merge is BCC 4.52 C++ BASELINE return codegen ("baseline-C++
  shared-tail"), no flag lever. **THE C++-vs-C MARSHAL LAW** (the
  session's big structural finding): BCC 4.52 C++ pushes long args as
  dwords (`66 ff /7`) with cross-arg les commoning in EVERY spelling;
  the targets' word-pair + per-arg-les = **the C front-end** — the
  marshal-class residual (MTC0C6A/MID12DA/MM1A68/MO1C36/POP1AE2)
  closes by compiling those TUs as .C (the W5 probe staged it but died
  on (...) syntax — proper C prototypes needed next window). Also:
  declared-dtor = the EH trigger (dtor-less = no machinery, W2→W3
  proof); Z-run generation split (zero 386 forms + add/adc tally vs
  MA/MCD's 66-forms — BC4.0-class hypothesis, untested); BCC emits
  per-function EH tables BEFORE the function; MF1CE0 materialization
  law; MM1A68 two-if; HH16 seven ALL reproduce from repo files (no
  fold errors). **(ii) PADNW CLOSURE (branch B)** — DEL/DELARRAY
  compiled + WIRED at exact slots (96.00% each, 25B exact, 4.52 tuple;
  both tuples seg1-identical); PADZ8 retired in toto; NEW.CPP FAILED
  both tuples (725/722B vs 648B target, ~33%) → M-A stays PADNW pad;
  NEW40 answer: the 6.02-header lever is REAL for NEW.CPP (722 vs 725B,
  215 bytes differ — unlike the byte-dead CTOR3 compiler lever) but
  NOT the target vintage; two-pass law held (PASS1 one expected note;
  PASS2 zero changes; pad_check 48 pads 0 seams; H_CHKSTK unmoved at
  0x41C8); **seg-1 = 19,896/20,272 = 98.1% byte-maximal** (baseline −2
  = DEL's `90 0e e8` operand: our free = the CWL backfill at 0x5e8c vs
  the target's in-band free ~0x45f6; reverting DEL measures WORSE —
  unwinds DELARRAY; closure path = source free from the farheap pad
  span [0x45eb,0x4614) and wire in-band); residual pads named: PADNW
  648B M-A, PADMC 194B M-ctx, PADMW 21B M-wrap, PADDA 1B. **(iii) P1
  ROLL** — HH16 seg 12 (gid 1058, 6,693B) FULLY DRAFTED: M0.CPP (18
  HH16-owned Module* fns, clean 18/18; the decomp defines 15, three
  byte-walked) + MC3A0.CPP (20 crosswalk token-family — the pilot's TU
  copied into HH16; clean 12/20, 8 flagged needing pilot-twin shapes:
  TokenEval 581B/TokenCommit/TokenDispose/TokenRaise/TokenDrop/
  TokenPopup/TokenMenu 2110B/the 0xf2f split tail); two TUs (the 0x039f
  1-byte gap = the boundary); no EH in the segment; ownership law
  verified (pilot defs are MAIN16 crosswalks; ground truth = HH16's
  decomp + bytes); compile-window notes recorded (prologue-stub
  offsets = decomp+4; two OBJs per segment).
  **NEXT:** (1) the .C-marshal window — fix the W5 syntax error with
  proper C prototypes, compile the five marshal-class stragglers as .C,
  measure (expected: the word-pair+per-arg-les forms appear); (2) seg-12
  compile window (M0 + MC3A0 as two OBJs, appc_zone ord-12 wiring per
  the report notes); (3) the 8 flagged crosswalk shapes from the
  pilot's MAIN16 twins; (4) farheap free() sourcing (closes the −2;
  also FHEAP's own zone); (5) seg-27 full-segment link attempt; (6)
  QEMU boot media; (7) continue the P1 roll (next rows: HH16 27-family
  siblings, MAIN16 24/25/31). No commits.

- 2026-10-21 (loop session: orientation + recovery + link-prep + QEMU +
  org-audit, agents RecoveryWindow/Seg27LinkPrep/QemuMedia/OrgAudit; the
  interrupted prior session's lost turn recovered):
  **(i) RECOVERY/SEG-12 — M0 root-caused and fixed (one round):** the
  phantom `moduleTrace()` imports were the decomp's chkstk misread (the
  target's 0x000c/0x0037 masked calls ARE the `-N` signature; no other
  unconditional calls); the DISPATCH render is the DOUBLE les (`26 c4
  5f 01` table-load then `26 ff 5f SLOT`); far-ptr payload params are
  LONGs (the target's 66-dword pushes); byte table params (no `b4 00`
  widening): **16/18 functions size-exact, anchored rows 55-88% (D4
  87.04 / D4c 87.93 / Tick 85.23)**. MC3A0's 15 DGROUP externs →
  near-abs casts (29 literal target cells, 0 masked): **TokenQuery =
  100.00% (263/263) — the first byte-perfect crosswalk function**;
  residuals named (±1 byte-param pushes ×2, Tick's commoned table-les
  −4, the 18 head cells). appc_zone wrong-instance picks on M0's
  identical prologues named (instrument untouched; linked-twin measure
  is the honest next step).
  **(ii) BC 3.1 FALSIFIED (honest STOP):** flag map recorded (-ml -W
  -WD -WE -Ws -O -O1 -a- -c -D_WINDOWS -w -w-asm -X -N -3 -Vs -Z-
  -zC_TEXT -zR_DATA accepted; `-xc` rejected); 3.1's -WD emits the
  b8-DGROUP 4.52-class head and -Ws OMITS the DS setup entirely;
  probes ACTR10D0 83.33 vs 94.44, MTC0C6A 61.43 vs 81.94, M0 interiors
  worse — **the 8c d0 90 SS-head is emitted by NEITHER acquired
  compiler** (generation question OPEN with byte evidence; candidates
  for a future acquisition: BC 3.0, BWCC-era patches, a
  Theatrix-internal compiler flag).
  **(iii) FREE-WIRING — seg-1 CLOSED at 98.2%: 19,900/20,272** (build
  md5 47fc7f57e990eebfe79ec505de5250ab; DEL 25/25; `_free` 0x45F7;
  `__farfreef` 0x46E0; FHEAP 0x4614 unmoved; pad_check 48 pads 0
  seams). Two new laws (TOOLCHAIN.md): the **ODD-PLACEMENT law** (TLINK
  word-aligns BCC SEGDEFs → an odd entry point places +1 and shifts the
  back half; the 29B .CPP render measured 83.9% in its boot; fixed via
  src2/rtlvar/FARFREE.ASM, a hand TASM BYTE-'CODE' render) and the
  **FREE-BINDING law** (DEL binds `_free` not `_farfree`; the target's
  `_free` sits at 0x45f7 = heap.c free ≡ farfree bytes under LDATA;
  tail heap copy now the src2/rtlvar/HEAP.CPP variant minus free). Plus
  the **DOS 8.3 WALL** (9-char rtlvar names break BCC in the box —
  rtlvar files must stay ≤8.3; FARHEAPFB→FARFREE). +2 beyond the
  19,898 prediction = the SETVBUF/DELARRAY-class free-call operands
  binding byte-true in-band on top of DEL's closure.
  **(iv) SEG-27 LINK PREP** (src2/target/seg27-link-prep-2026-10-20.md):
  23 files staged + dry-run green under src2/skel27/ — 17 OBJs
  band-merged via -zCSEG27, ordinal solved (24 leading + 29 trailing
  stubs, ±1 A/B lever), externs fully enumerated (CWL-only
  ___Exit/InitExceptBlocks order preserved; EXT27 stub TU with the
  mangled-name shadows; __LockDLL closed in SKELD27), method tables as
  far statics, expected first attempt ≈83.8% of drafted-module bytes /
  ≈33.4% whole-segment (the unnamed-run gaps score 0 until their
  tickets).
  **(v) QEMU MEDIA CLOSED** (src2/target/qemu-media-2026-10-20.md):
  FreeDOS 1.3 + full Win3.1 tree image at
  ~/.cache/hh-borland/qemu/hwh-dos-win31.qcow2 — boots headless to C:\>
  on serial AND launches Win3.1 standard mode with Program Manager
  rendered on screendump; D:\GATE carries the skeleton NEs; serial
  EQA-MARK-* gate protocol; the deferred load gate is UNBLOCKED (note:
  WIN386 enhanced mode blocked by OEM check → standard mode only;
  serial input dead on FreeDOS 2043 — drive via sendkey).
  **(vi) ORG-AUDIT** (src2/target/org-audit-2026-10-20.md): 27/27
  headline numbers reproduce; THREE defects found — defect-1 (catalog
  drift) FIXED this session: seg1-order.txt rows refreshed to the
  verified build (SQRT 67B [0x10ce,0x1111) 49/55 + PADSQ 1B; FLUSHALL
  RTLVAR 83B [0x2a06,0x2a59) 77/83, PADFA removed, PADFO2 [0x2a59,
  0x2ad9) 128/128; DEL/DELARRAY 25/25; PADCT [0x501c,0x50f0) 212B +
  CTOR3 tail row; ADDENDUM 3 records the md5 and the
  pad_check-blindness caveat); queue re-marked (.C-marshal F, seg-12
  re-measure S→done, free-wiring S→done, seg-27 full-link B on the
  generation question, QEMU closed, P1 roll next).
  **NEXT:** (1) the seg-27 link window (staged — run it); (2) the
  generation question: decide next acquisition/probe for the SS-head
  class (candidates recorded); (3) seg-12 authoring iteration (the
  authored bodies' size-delta table = the input); (4) the unnamed-run
  gap tickets (G27A-F in the link design); (5) the first load-gate run
  on the QEMU image (skeleton NEs already staged in D:\GATE); (6) P1
  roll continues (MAIN16 24/25/31). No commits.
- 2026-10-21 (loop session: first full-segment link + generation answer
  + author roll + QEMU gate, agents
  Seg27LinkRun/GenQuestion/AuthorRoll/QemuLoadGate):
  **(i) SEG-27 FIRST FULL LINK**
  (src2/target/seg27-link-run-2026-10-21.md; 4/4 boots): **LINK-OK both
  variants, ZERO undefineds, ord-27 band FLAGS 0x1d50 clean, DGROUP
  last**; extern reconciliation PASS with zero additions (36 EXTDEFs
  provider-matched); realized band 7,637B vs target 7,739 (−102
  concentrated at MEI1380/FS1C99 — the prep's two span-arithmetic rows
  corrected: FS1C99=161B, MEI1380=608B). THREE LINKAGE LAWS (→
  TOOLCHAIN): **L1** quoted text-includes resolve from CWD+-I only
  (never the source's dir) → `-ID:\SKEL27\SRC`; **L2** the CWL/CRTLDLL
  order constraint is a FIRST-constraint (CWL's xxas family is
  generation-coherent; CRTLDLL's xxasstub/ioerror/new demand
  nowhere-defined host-DLL symbols — lib order IMPORT/CWL/MATHWL/
  CRTLDLL); **L3** TLINK appends library-pull segments POST-band always
  (the prep's pre-band model falsified; pre-band = explicit-OBJ
  segments only). Honest measurement: whole-band 3.16% fixed-offset
  masked (the step-4 gate distance, not a failure): module bytes
  survive the link verbatim (ACTR10D0 116/133, deltas = linkage edits
  exactly); same-seg rewrite applied mechanically but the TARGET keeps
  9a+fixup-masked cells at counterpart sites (our band resolves MORE
  in-band than the target did — extern-resolution strategy affects
  byte-forms; the target's cells stay masked = loadtime BASE fixups);
  DGROUP immediates close by mask (122 vs 429 band relocs — the census
  itself); placement drift −102B is the converging remainder.
  **STEP-4 GATE = ONE BOOT**: the link-run §7 recipe (six lib-pull
  stubs into EXT27 kills _TEXTB/_TEXTC + 25 leading stubs → band
  ord 27, segs 57) — authorize next window.
  **(ii) GENERATION ANSWER**
  (src2/target/gen-question-2026-10-21.md + the new
  src2/tools/genhead_scan.py): the SS-head = **Borland 4.5x smart
  callbacks — `-WS`/`-WSE` UPPERCASE**, never probed because the
  campaign tried lowercase -Ws only (4.52's command line is
  case-sensitive here). Proven from Borland's own retail 4.52 ISO:
  OWL/OCF libs built with -WS carry 639-1,302 of the exact heads
  PRE-LINK + the shipped XX.OBJ disassembles the byte-identical
  prologue with the 36-prefixed DGROUP access (= the gen-bake F-class
  residual). Corpus: 6,548 app-band far heads, ZERO mixing (HH16/UNLOCK
  100% SS fixup-free; MAIN16/UNMAIN16 100% DGROUP-relocated; -N on
  6,548/6,548; head and marshal axes INDEPENDENT); the 90 = 3-byte slot
  padding (third variant `1e 58 90` live at MAIN16 ord1+every
  C0D*.OBJ); house-artifact and post-link-tool hypotheses REFUTED
  mechanically. The complete flag table: HH16/UNLOCK app=-WS (never
  probed), MAIN16 app=-WD (proven), RTL=-WE (proven), c0d=hand asm.
  ONE PROBE WINDOW staged (gen-question §4 cells A-E: M0 under
  -WS/-WSE with -WD control, MTC0C6A marshal cell, 3.1/4.02 acceptance
  cells; acceptance = module offset 0 = `8c d0 90`, offsets 3+ = the
  control verbatim, NO fixup at 0-2; fallback ladder: 4.02 in-box →
  BCW IDE-driven → acquire 4.0/4.01 or 3.0). If it passes: the
  app-band tuple becomes binary-kind-dependent (-WS EXE / -WD DLL), the
  3B/function head class closes (54B/band in seg 12 alone), M0's
  head-capped rows lift, and the F-class may fall with it.
  **(iii) AUTHOR ROLL** (src2/target/author-roll-2026-10-21.md):
  seg-12 re-rendered R3 — M0's ±1-push class decoded (BYTE→WORD table
  params truncate through AL, `8a 46 0a 50` vs `ff 76 0a`; predicted
  58/48B exact, module 923; Tick's −4 = the named commoned-les
  generation constant); MC3A0's 9 diffuse deltas all decoded (the
  master = the point-array/66-form idiom: view/ptr locals as WORD[2]
  arrays, one near-abs dword load, ss:lea decay; + Raise's chained
  store-commoning, Dispose's &outA move2, Menu's param-1 rect proto +
  spX/spY fix + dY/dX parks; the forwarders re-rendered to true
  19/15-slot frames; the sorts as far-pointer les-per-access renders)
  — predicted ALL size-exact, crosswalk span-sum 5,741 = target. P1
  roll: MAIN16 ord 24 (gid 10b8) censused (28 functions walked, 11
  atlas ids verified) + 12 drafted byte-cited (RF0575..RG0F0E; the
  seg-27 RefArrayFetchAt/Append ABIs kept).
  **(iv) QEMU LOAD GATE PASSED**
  (src2/target/qemu-loadgate-2026-10-21.md): the deferred Phase C gate
  green — HH16.EXE and UNLOCK.EXE skeleton NEs load as real
  Win3.1-standard-mode shells and RETURN rc 0 (serial
  LAUNCHING→RC-0→RETURNED→C:\>; controls validate the harness:
  notepad hangs→timeout, missing-EXE→FAIL/exit-1); mechanism =
  SYSTEM.INI shell= (the win <exe> sketch does NOT exit Windows —
  premise corrected); one-command harness at
  ~/.cache/hh-borland/qemu/src/loadgate.sh (10-20s/run under HVF);
  MAIN16.DLL ungated (needs the Phase E loader-EXE shell — recorded);
  base image untouched (fresh clones per run).
  **NEXT:** (1) the -WS probe window (gen-question §4 — the flag
  matrix's last row; then re-run the HH16 app cells under the winning
  tuple); (2) the seg-27 step-4 closer boot (link-run §7 recipe); (3)
  the author-roll compile window (M0/MC3A0 R3 + the ord-24 drafts +
  appc_zone ord-24 wiring); (4) the G27A-F unnamed-run gap tickets (the
  band's −102 and the 4,300B gaps); (5) the modrefs 2-vs-3 structural
  divergence (closes with authored import-bearing code — the APIVTBL
  dispatch ticket); (6) Phase E instruments (ne_cmp name/entry tables;
  the MAIN16 loader-shell for its QEMU gate). No commits.

- 2026-10-21 (loop session: -WS law closed + closer staged + gaps
  drafted + Phase E instruments, agents
  WsProbe/CloserCompile/GapTickets/PhaseEInstruments):
  **(i) THE -WS LAW CLOSED**
  (src2/target/ws-probe-2026-10-21.md; 1 boot, 12 cells): **`-WS`
  uppercase IS the HH16/UNLOCK app-band flag** — cell A met the
  acceptance bytes exactly (18/18 heads `8c d0 90`, zero FIXUPP at
  0-2, every other byte identical to the -WD control = exactly 54
  diffs; linked-side head region 52/52 comparable vs HH16 ord 12).
  `-WSE` REJECTED (omit-DS form). **The flag matrix is COMPLETE and
  binary-kind-dependent: -WS HH16/UNLOCK app · -WD MAIN16/UNMAIN16
  app · -WE RTL · EH TUs -Vf/no-Vs.** Bonus: BC 3.1 uppercase -WS ALSO
  emits the exact head (the recovery-window "3.1 refuted" was
  lowercase-only — record corrected in TOOLCHAIN.md); 4.02 ≡ 4.52
  again; fallback ladder MOOT. Marshal class: NOT -WS-flipped (D/D0
  differ by exactly the 3 head bytes — the word-pair class stays
  generation-bound, now proven by direct A/B). F-class: NOT
  -WS-reachable in probed TUs (0 lone-36 sites anywhere) — stays its
  own open class. Re-runs: LSD10D8 92.54 ON-target (+0.87); GSP4DEE
  RTL control 96.15 = recorded (RTL verdict untouched); M0 12/18 rows
  lifted (several +17-37 pts; Tick/D4c = wrong-instance picks, the
  documented caveat).
  **(ii) CLOSER+COMPILE WINDOW**
  (src2/target/closer-compile-2026-10-21.md; 4/4 boots): the §7 closer
  is ONE link-only boot from its gate — the six lib-pull stubs landed
  via EXT27A.ASM (TASM /ml /t, all four literal publics byte-exact
  machine-verified host-side) after the C++ routes hit builtin walls
  (three laws: __RefDestructorCount is a BCC front-end BUILTIN — no
  C++ redeclaration; extern "C" gains the cdecl _ prefix;
  the 2-underscore builtins reject extern "C"; __GetPolymorphicDTCfar
  returns unsigned not pointer — the $qnvui mangle). Author-roll
  compile: 16/16 OBJs (M0/MC3A0 under -WS primary + -WD control;
  12 ord-24 drafts under -WD); M0 -WS reproduces WsProbe
  deterministically (921 B — the D4/D5 AL-materialization theory
  FALSIFIED twice, module = R2 arithmetic); MC3A0 5894 B vs predicted
  5717 (+177 — the seven point-array/66-form rows did not land;
  recorded for the owner); **RF0575 = 100.00% (634/634 — ord-24's
  first byte-perfect function; the +21 B is the named head-trace
  FLAG)**, LD0D78 87.78, SD0CBA 77.03; the six first-round failures
  fixed via Borland DOS.H's own MK_FP/FP_OFF/FP_SEG spellings;
  appc_zone gained the ord24 preset (extraction verified).
  **(iii) G27 GAP TICKETS CLOSED**
  (src2/target/gap-tickets-2026-10-21.md): the definitive seg-27
  coverage map — **21 drafted (2,682 B) + 31 gap functions (3,773 B)
  + 24 data runs (1,284 B) = 7,739 exactly, ZERO unclassified bytes**;
  all 31 gap functions drafted into 12 new files (GA0048..GF1DCB; none
  has a decomp body — Ghidra skipped the whole prefix; identities:
  three more MenuEntryInit Z-triples, the pose-class family + 29 B
  method table, MenuEntryDtor/Create/Dup/Build/Format, the Z-unit
  record family + table, PoseCreateE, the APIV dispatchers, +0x254
  CommitDispatch); the −102 attributed EXACTLY (−83 module drift +
  +16 DT27 stand-in − 35 alignment residual); upstream correction:
  prep's MF1CE0 span 187→155 (its own hex); TU merges staged
  (GA04C4←MNE075A, GC0CDA←MCI0CC2, ACTR10D0/GD10A4 fold at cutover;
  the NEW-1 MTC0C6A pairing note is VOID — flagged).
  **(iv) PHASE E INSTRUMENTS**
  (src2/target/phasee-instruments-2026-10-21.md): ne_cmp §3
  IMPLEMENTED (resident/nonresident/modref/entry-table comparison;
  grammars byte-derived; ground truth = prep §1 exactly; 5/5
  standing-gate regressions byte-clean pre/post) + the MAIN16
  loader-shell staged (src2/skel/loader/LOADSHELL.C 32 lines + recipe)
  + loadgate.sh --dll mode. The MAIN16 QEMU gate is one staged VM link
  away.
  **NEXT:** (1) the one-boot link-only closer (EXT27A staged) → the
  ne_cmp/seg_test/app_probe gates → the step-4 ordinal gate; (2) the
  gap-draft compile window (GA0048/GA025C/GA04C4 + EXT27 additions
  first — biggest stub chunk closes; the −102's owners MEI1380 −90/
  MCD1968 +36/POP1AE2 −23 are the known open shapes); (3) MC3A0's
  seven point-array rows (owner iteration); (4) the loader-shell link
  + the MAIN16 QEMU gate (wired via --dll); (5) re-stage all HH16 app
  cells under -WS going forward (the matrix is law); (6) the F-class
  and the marshal/Z-run generation thread (the two remaining open
  codegen classes); (7) the P1/P2 roll under the complete matrix. No
  commits.

- 2026-10-21 (loop session: step-4 ordinal gate + QEMU gates complete
  + volume roll, agents GateWindow/OwnerShapes/P1Roll2/LastClasses)
  **(i) THE STEP-4 ORDINAL GATE REACHED**
  (src2/target/gate-window-2026-10-21.md): the closer boot closed
  every prep §8 criterion — LINK-OK both variants, zero undefineds,
  **segs=57, band at ord 27, FLAGS 0x1d50 clean**, EXT 35/35 in-set
  zero additions; variant B (segs 56/band 26) directly confirms the
  pre-band=1 law; the CWL _TEXTB/_TEXTC pulls GONE (47,568B winner).
  The honest band score (2.37% fixed-offset; the zero-drift row 21.70%
  = pure link-stage materialization) awaits the −102 owners + the
  gap-OBJ cutover — recorded as the convergence path, not a failure.
  **THE MAIN16 QEMU GATE PASSED RC-0** (LDSHELL.EXE 37,232B after the
  8.3 wall claimed the staged name — the wall's third victim, now
  renamed in-pipeline; serial LAUNCHING→RC-0→RETURNED; the rc caveat
  + the _SCRIPTMAIN seg-2 dependency recorded) — **ALL THREE TARGETS
  NOW GATED.** The gap-draft compile: 12/12 first-try + the 28-stub
  EXT27 extension (49 EXTDEFs, zero unresolved; 3 future-data tables
  by design); the -w-par LAW (BCC's 100-diagnostic abort on stub TUs —
  every future RSP compiling EXT27 must carry it); first scores:
  **GF1DA8 100.00 + GC0CDA 100.00** (MCI0CC2 via the TU merge),
  PoseReset1 97.10, the APIV dispatchers 95.35/93.75, the Z-triples
  deterministic 71.17/57.14/47.13 across units; the low rows are the
  FLAGged 66-form/word-pair generation class (fresh corpus rows for
  that thread).
  **(ii) OWNER SHAPES**
  (src2/target/owner-shapes-2026-10-21.md): the "+177" was
  cumulative-drift MISALIGNMENT — re-anchored rows are 31-99% hard,
  resolving into SEVEN named delta classes, all staged in MC3A0.CPP R4
  (host-parse clean): explicit-CHK duplication (the -N check already
  emits mov ax,n;lcall — the drafts' chkstk calls doubled it), the
  PUSH-ORDER LAW (first-pushed = LAST C arg; ~25 sites incl.
  tokenTableFetch's KEY=param-1), object sizes 8/36-38B, the rec8
  DOUBLE-LES law, the x=x-y/direct-dword/abs-intrinsic/LONG-halves
  spellings, the SPAN SPLIT-TAIL MERGE (target [0ed7,0f43) is ONE
  108B function — SpanTail deleted). Two PRIOR MEASUREMENTS FALSIFIED
  on the record: the TokenQuery "100% (263/263)" rode a broken cached
  OBJ (the zone walk + arg permutations resynced through it) —
  TokenQuery's true state needs re-measure; and the MCD1968 "+36" is a
  span-convention artifact (module 248 = 248). TWO NEW GENERATION
  LAWS: the POP-FUSION CELL (the target has ZERO pop-cx in 6,693B vs
  our 19 — a tuple-level cell) and the -r-/-rd REGISTER LAW (explains
  every si/di divergence while keeping Eval/Commit's real ones).
  Per-row predictions staged (Fwd3/Eval/Raise/Sort2Far/Sort3Far exact;
  Swap/Commit/Dispose/Drop carry the priced −2 pop-fusion residual;
  Menu ≈2085-2105 with the census named). The −102 decomposed exactly:
  MEI1380 = functions +99 (Z2 priced host-side) + tables −189 (not
  far-static-reachable into _TEXT — disposition stub-covered or
  -zRSEG27 A/B); POP1AE2 −23 = 12 (.C marshal) + 3 + 8.
  **(iii) P1 ROLL 2**
  (src2/target/p1-roll2-2026-10-21.md): ord-24 COMPLETE (16/16
  drafted; census corrections: slots 0-2 = the seg-27 unit-1 Z-trio
  BYTE-IDENTICAL across segments — the GA0048 render applies; RF0575's
  three FLAG cells are the EH class-shape, its owner flagged; the
  "retf 4" doesn't exist); ord-25 censused + drafted (19 functions
  4,770B + 2,018B data classified incl. the 778B 18-name type table —
  ZERO unclassified; the two monsters RP0667 1,269B/PL0FF3 882B
  drafted); 31/31 parse-clean; **the x87 risk REFUTED for MAIN16 (0
  FPU instructions in both segments — the PLAN note re-targets HH16's
  interp copy)**.
  **(iv) THE LAST TWO CODEGEN CLASSES**
  (src2/target/last-classes-2026-10-21.md + f36_scan.py): **the
  F-class emitter is IN-BOX** — our own -WDE-compiled CTOR3.OBJ
  carries the 36-forms; the corpus is 2,864 sites (a mode, not a
  residual); the direct16 sites hit the compiler anchor block EXACTLY
  (MAIN16 disps 0x10×613/0x14×51...; zero ds:-twins); the retail
  differential: -WDE-built XX.OBJ 102 sites vs -WS-built OWLWI
  19-regidx-only — rank-1 = the omit-DS smart-callback data
  convention, one 2×2 cell open (probe F1); ws-probe §5 CORRECTED
  (its 0-site cells were substrate-free). The MARSHAL class SPLITS:
  word-pair = a shape-selective peephole in the -3 band (POP1AE2 mixes
  both forms in one function); the Z-run = a true no-386 band; the
  prior 3.1 cell CORRECTED (it ran no -W spelling); lattice re-ranked
  to the -Z/-O peephole axis. TWELVE probe cells (F1-F6 + M1-M6)
  staged — ONE VM window.
  **NEXT:** (1) the combined probe window (F1-F6 + M1-M6 — one boot);
  (2) the owner-shapes compile window (MC3A0 R4 + MEI1380/POP1AE2
  dispositions + the pop-fusion/-r- A/B cells + TokenQuery re-measure);
  (3) the CUTOVER LINK (gap OBJs + fixed band modules retire the G27
  stubs → the band converges → the step-4 byte gate attempt);
  (4) _SCRIPTMAIN + the APIVTBL +0x254 extension (GF1DCB's render +
  POP1AE2's slot); (5) the ord-24/25 compile windows (the appc_zone
  wiring noted in the report); (6) the P1/P2 roll continues. No commits.

- 2026-10-21 (loop session: both open codegen classes CLOSED + cutover
  staged + P1 roll 3 + ord-43 ticket corrected, agents
  ProbeCompile/CutoverPrep/P1Roll3/DgroupTicket; all four 429-dead
  workstreams re-dispatched and completed)
  **(i) THE COMBINED PROBE WINDOW**
  (src2/target/probecompile-2026-10-21.md; 4 boots, 80 cells, zero
  boot failures): **M5 POSITIVE — the session's law**: 4.52 with `-3`
  dropped renders MEI1380's three Z-run tallies as the exact word-pair
  form `83 46 cc 04 | 83 56 ce 00` (3 sites; director-verified in
  work/OSW/MEI/MEI1380.OBJ) — the seg-27 "mixed generation" collapses
  into ONE compiler with a per-TU instruction-set row; the BC 4.0
  acquisition hypothesis RETIRED. **The F-class re-ranked**: all nine
  spelling cells (4.52 -WDE/-WSE, 3.1 ±WS/-Ws, ±-O1) keep the anchor
  ds:-relative — the spelling axis is REFUTED as emitter; F7B
  (FLAGS_CPP verbatim on ACTR10D0) isolates the discriminator as the
  front end's OWN `__RefDestructorCount`/EH anchor bookkeeping (the
  36 rides compiler-owned anchors, DGROUP 0x10/0x14/0x1a) — priced
  like NEW-5, TASM-stub ladder rung 3 (xx.cpp under FLAGS_CPP stays
  the one open in-box experiment). **Marshal CLOSED as a back-end
  constant** (4.52-C++/.C/4.02 one md5; -Z byte-inert; -O2
  size-hostile; the +1 les = the named source-shape cell).
  **TokenQuery 28.98% (51/176, 223 B)** — the falsified 100% replaced.
  POP1AE2 .C staging REFUTED byte-level (md5-equal) — the −23 fully
  priced (12 marshal + 3 AddItem + 8 NEW-2), zone 86.29%. MEI1380
  disposition A (stub-cover) CONFIRMED at grammar level: `-zR` renames
  only near DATA; far arrays → `<mod>5_DATA`/FAR_DATA under every
  spelling — the ZUnitMethods −25 is TASM-stub territory (now a LAW);
  post-fold _TEXT 1252 B. Pop-fusion and -r-/-rd levers REFUTED and
  priced. MC3A0 R4 = 5880/5765 with FIVE rows 100.00 byte-exact
  (Fwd3/Fwd5/Fwd14b/Sort2Far/Sort3Far); regressions named (Raise +26,
  Menu +10, Popup +10). ord-24/25: 44/44 compiles; RF0575 100.00
  (634/634) held; the Z-trio law a third segment; EN08EA/EN0B12 exact;
  monsters named for re-render: TT025C +333, RP0667 −777 (switch
  collapse), PL0FF3 −532.
  **(ii) THE CUTOVER STAGED**
  (src2/target/cutover-prep-2026-10-21.md): the complete replacement
  map (all six G27 stubs + the ACTR10D0/MNE075A/MCI0CC2/GD10A4 folds
  → 28 in-band OBJs — director cross-verified: STAGECUT's 29 sources +
  EXT27 cover every RSP band OBJ); the TU merges APPLIED to source
  (GA04C4 folded 1666 B; MEI1380 post-fold 1252 B — measured by
  ProbeCompile boot-4 on the exact files); `_SCRIPTMAIN` rendered as a
  real export (src2/app/SM1E00.CPP, `__export` per the DEF
  one-statement law); the APIVTBL +0x254 wired (POP1AE2 slot +
  GF1DCB.CPP real dispatch); ONE-COMMAND cutover staged
  (src2/skel27/RUNCUT.SH → STAGECUT.SH + S27CUT.BAT + S27CUT-{A,B}
  RSPs + PCM27/G27FT.ASM). Band arithmetic: Scenario A (full
  convergence) = **7,714 ± 1 honest** (7,739 needs the ZUM disposition
  ticket — no legal in-band position for the 25-B table between
  MenuId and Z1); Scenario B (boot today) = 7,604 + pads.
  **(iii) P1 ROLL 3**
  (src2/target/p1-roll3-2026-10-21.md): MAIN16 ords 31/38/39 censused
  **ZERO unclassified** (3,763/6,947/1,964 B; 8/70/11 functions; 27/12/3
  decomp defs on prologues); 22 new drafts in src2/app — g++
  -fsyntax-only 0 errors (director re-ran all 22); the Z-trio law a
  5th/6th placement; flags name their classes (14 EH-band rows, the
  66-form pack/dec/push set, 3 F-class blocks, TokenSpanTail, NEW-2
  shared-tail, PL0FF3 FLAG-b); zero x87 in all 89 functions.
  **(iv) THE ORD-43 TICKET (v2, after a director falsification round)**
  (src2/target/dgroup-ticket-2026-10-21.md v2 +
  dgroup-delta-2026-10-21.json rev2): the first draft's offsets were
  systematically −2 (a phantom pre-image relocation count; true base =
  soff<<align, proven by C0W.ASM anchors) and its "tail-word publics
  law" was NUMEROLOGY — both falsified director-side and corrected.
  The verified ticket: 11 delta blocks at shifts
  −1810/−1804/−1812/−2030 (100.00% equality outside); the HH16-only
  1,810-B Theatrix-Net DDE block; init bands 20,148/18,118 B; BSS
  16,414/16,116 B; the past-end 90 00/8c 00 bytes = ord 43's OWN
  post-image NE fixup tables (144/140 records; director-verified field
  order: flags 0x0003 | soff max 0x4EB2 | targets 0x2B DGROUP + seg
  1). S1 (twin tree + ordered explicit-OBJ matrix) recommended;
  near-pointer-initializer law staged; probe recipe PA/PC/P-D ready
  for the next window. LANE NOTE: src2/tools/dgroup_map.py +
  dgroup-map.json carry the same −2 skew (census-owner fix flagged).
  **NEXT:** (1) THE CUTOVER BOOT — one VM window: ProbeCompile's fixed
  old-15 + RUNCUT.SH → Scenario B link → the doc's §6 checks 1–6 →
  ne_cmp ord-27 gate → the step-4 byte-equal attempt on Scenario A;
  (2) the ZUM disposition ticket (the one blocker to 7,739); (3) the
  GF1DCB dispatch-shape pass (+79) + the DT27/POP1AE2 coupled re-home
  scoring; (4) the three ord-25 monsters re-rendered
  (TT025C/RP0667/PL0FF3); (5) the ord-24/25 band modules + the
  DgroupTicket PA/PC/P-D cells ride the next window; (6) the P1/P2
  roll continues (P1Roll4: the next ords under the complete matrix);
  (7) xx.cpp under FLAGS_CPP stays the one open in-box F-class
  experiment. No commits.

- 2026-10-21 (loop session 3: THE CUTOVER BOOT LANDED + the ZUM blocker
  RETIRED + the three monsters re-rendered + P1 roll 4, agents
  CutoverBoot/ZumTicket/BandFixes/P1Roll4)
  **(i) THE CUTOVER BOOT** (src2/target/cutover-boot-2026-10-21.md;
  8 boots): boot 1 caught the kit's own 8.3 bug — S27CUTAPP.RSP is a
  9-char base, COMMAND.COM's `if not exist` no-oped against the
  S27CU~1.RSP alias (renamed S27CA.RSP; every staged name re-audited).
  **Scenario B LINK-OK both variants, zero undefineds: band ord 27 =
  7,574.** ZumTicket's recipe applied in full → **Scenario A LINK-OK:
  7,598**, the ZUM stub in-band byte-exact at its seam with FOUR real
  0x1B-SELF far fixups (the target's stamp mechanism reproduced); the
  split preserves content exactly (652+540 = 1,192 = the monolith).
  **Step-4 byte gate: honest 3.8%** (198/5,250 non-fixup) — the −165
  rendered residual, every module named. The doc's segs=57/56
  prediction refuted (29/28 measured — partial build; ne_cmp reads the
  full build). Ride-alongs: **DGPRB** — DGROUP row flags 0x0D51 exact,
  STACKSIZE 8192, the 59 stype-3 post-image records deterministic and
  order-sensitive, _BSS zero-data-records + offset-only/ptr32 classes.
  **The F-class experiment ANSWERED**: xx.cpp is not in-box (shipped
  XX.OBJ: 70 regidx, 0 direct16) but xmsg.cpp (17 direct16) and
  xalloc.cpp (8) under FLAGS_CPP DO emit the direct-form 36-override
  anchor — the emitter lives in the retail EH-core TUs. **GF1DCB
  landed: 84 B = target span EXACT** (BandFixes' staged patch + the
  GF1DA8 ABI sync after their signature change orphaned its extern —
  boot 7's zero-undefineds gate caught it). **Boot 8 = the standing
  state: band 7,518, pads 31, −221 fully named** (GA04C4 −123 largest,
  the DT27/POP1AE2 couple next).
  **(ii) THE ZUM DISPOSITION — the blocker RETIRED**
  (src2/target/zum-ticket-2026-10-21.md + zum-boot-2026-10-21.md):
  the assignment's HH16 attribution corrected to MAIN16.DLL ord 27.
  **The 0x131f odd-offset law**: under the word-pad law no contribution
  can start at an odd offset — the table was intra-contribution in the
  target's TU; naive interposition, EXT27/SEGMENT, and every TLINK
  trick refuted. **The pad-absorption split WINS**: MEI1380A (635 B,
  odd end) + TLINK's 1-B word-pad at 0x131f (absorbing the table's
  first byte, union-masked by the target's own s14:11ff fixup) +
  ZUM27.ASM (24 B, exact file bytes + 4 real far fixups) + MEI1380B
  (604 B): 635+1+24+604 = 1,264 = the zone exactly; **Scenario A at
  convergence = 7,673 content + 66 pads = 7,739 EXACT**. EXT27's
  ZUnitMethods definition deleted (duplicate-public law). The 60-B
  MEI1380 divergence resolved: MEI2.RSP compiled -Vs, the EH law is
  -Vf (Scenario-B base re-priced 7,599). The split's named price: 2
  reloc-level deltas (entry[0]'s record; stamp records carry 0x1320 vs
  0x131f) + 1 masked byte + &ZUnitMethods[2] = 0x1328 runtime-only.
  Director-verified: band md5 0ef1655d, the span arithmetic, ZERO e8
  crossings of the seam, the stub bytes vs target.
  **(iii) THE NAMED RESIDUALS** (src2/target/band-fixes-2026-10-21.md):
  TT025C's placement law FOUND — the zero-locals param-carrier form
  (the node IS the far-pointer param, reassigned in place; fetch lists
  are pointer-adds; 894 → 561±40 predicted). RP0667: BCC 4.52 emits NO
  cross-branch code factoring — the first shot's caseArm helper deduped
  ~1000 B away; re-rendered as 12 literal inline arms + 12 simultaneous
  live locals (492 → ~880-940; residual = priced EH ladders + the
  111-B cleanup arm + the cs: dispatch class). PL0FF3: three causes —
  the same dedup, errFmt2 was NINE WORDS SHORT (the add sp,0x1a
  13-word ABI decoded), and the EH cleanup arm needs
  destructor-carrying locals (350 → ~480-510). MC3A0 R5: the backfired
  Raise/Menu/Popup renders reverted to the R3 forms (5880 → 5834
  predicted). The DT27/POP1AE2 verdict held for ONE boot (204 = 112
  content + 76 unit-3 EH re-home + 16 template stand-in). Director
  re-ran the parse checks: 4/4 clean, md5s verified, the GF1DCB gate
  held until CutoverBoot's IRC.
  **(iv) P1 ROLL 4** (src2/target/p1-roll4-2026-10-21.md): MAIN16 ords
  26/28/29/30 censused ZERO unclassified (8,191/5,060/6,892/7,351 —
  director verified == the NE slen for every ord); 16/16 decomp defs on
  prologues; zero x87 across 151 spans; **50 new drafts, 50/50
  parse-clean** (director re-ran all 50); the Z-trio law ×11 more
  placements (ord 30 ×4, the densest yet); NEW DATUM: ord 28 fn01's
  vtable → seg27:0x1e1f — a list-class vt lives INSIDE the seg-27 band
  (flagged for the band catalog). New tool: the fixup-target decoder
  (record word@+4 = target segment ordinal, @+6 = offset; all 1,515
  fixups across the four ords are internal — zero imports).
  **Director-lane**: src2/tools/dgroup_map.py's −2 base skew FIXED
  (base = soff<<align, no pre-image block; the post-image table parsed
  per the verified field order) and dgroup-map.json regenerated — the
  DgroupTicket lane note cleared.
  **NEXT:** (1) THE CONVERGENCE LOOP
  (src2/target/convergence-loop-2026-10-21.md): batch 1 GA04C4 −123,
  batch 2 the MEI halves (−64/+17), batch 3 the DT27/POP1AE2 couple,
  batch 4 the EH-band bodies (GD0E90/GA0048/GC0CDA), batch 5 the
  stragglers → band 7,739 → the step-4 re-attempt; (2) the compile
  window for the monster re-renders + MC3A0 R5 + the P1Roll3/4 drafts
  (72 new files; the varargs rows named collapse-risk); (3) P1Roll5 =
  ords 32–35 (the 0x10f8–0x1118 run); (4) the DGROUP authoring per the
  S1 ticket (the DGPRB facts are in); (5) the F-class emitter hunt
  narrows to xmsg/xalloc-class retail EH-core TUs (direct16 anchor
  confirmed). No commits.

- 2026-10-21 (loop session 4: the convergence loop's first passes + the
  76-unit compile window scored + P1 roll 5 + the DGROUP S1 plan,
  agents ConvergeLoop/CompilePrep/P1Roll5/DgroupS1)
  **(i) THE CONVERGENCE LOOP, session 1**
  (src2/target/converge-loop-2026-10-21.md; the loop ticket updated
  incrementally): band 7,518 → **7,410** (Σ 7,378 + 32 pads) — the band
  SHRINKS as over-renders land exact; span-exactness is the metric, and
  at full convergence Σ 7,673 + 66 pads = 7,739. **Batch 2a CLOSED:
  MEI1380A total-exact at 635** — nine cells closed through four ABGC
  probe boots + one honest revert (the named-pointer variants regressed
  635→652→reverted): live dx:ax remainder compare, the DGROUP-static
  Warn29 arg, flags→si hoist, `__ss` tally, the literal (0,0x1327)
  stamp pair, the named-LONG loop-index spill, movsx+jb, xor-order,
  di=ax; FIVE functions byte-exact; Destroy +3/Count −2/MenuId −1
  named open. **THE ZUM WINDOW IS LIVE IN-BAND**: the pad byte (0x00)
  after the odd-ended A, the 24/24 byte-equal table at the realized
  seam (final link 0x11fa), four PTR32 self-fixups → seg 0x1B at the
  realized function offsets — director re-verified all four against
  the realized reloc table. **Batch 3 — the DT27+POP1AE2 couple CLOSED
  in one boot**: DT27 112 B exact, the template re-homed to ZUM27's
  `__ZUMEND` = band 0x1338, the −92 arithmetic-exact. New standing
  data: −Vs ≡ −Vf at code level (the +60 = EH data blocks only);
  `__ss` works but not beside `near`; BCC mangles `extern char far X[]`
  → `__X` (TASM publics must match); zero-undefineds is
  mangled-name-sensitive (two taints hit, both fixed same-boot).
  **Open +360, fully re-named** (GA04C4 −123, MEI1380B −64, GD0E90
  −58, GA0048 −54, GC0CDA −38, MCD1968 −36, GB0BE1 −3, MTC0C6A −4, the
  12 fix-table deltas) → **the EH-machinery ticket**
  (src2/target/eh-mach-2026-10-21.md): the resisting class (ladder
  {0x16,0xe}, inline park, per-function 60-B EH blocks, lea mode);
  first move = the ___InitExceptBlocks block-unit study + pricing
  B-under-−Vs (540+60 = 600 vs 604).
  **(ii) THE 76-UNIT COMPILE WINDOW**
  (src2/target/compile-window-2026-10-21.md): census of all 162 app
  files → 76 uncompiled units (72 drafts + 4 re-renders, staleness
  md5-proven; P1Roll5's live ord-32 slice + the _SCRIPTMAIN lane
  excluded); the kit (CMPWIN.BAT + 5 RSPs: EH -Vf, app -Vs, MC3A0 the
  CC24 -WS tuple; 8.3-audit, 74-char lines, 76 FAIL gates); booted
  between band boots (~18 s, 76/76 OBJs clean). **Scores:
  TT025C 564 vs 561 (+3, was +333 — the placement-law render
  CONVERGED)**; MC3A0 R5 module 5,809 (pred 5,834, target 5,765;
  Raise 377/377, Menu 2,160/2,161, Popup 253/253 exact); WS0995 exact
  1,270; **the varargs collapse CONFIRMED on five modules** (FD07BA
  −327, EB0B10 −252, EC1354 −236, EG1CA2 −140, ED1814 −84) — the named
  next-pass rows; RP0667 969 (−300, inside the priced EH residual);
  PL0FF3 469 (−413, the priced cleanup arm); 13 trio placements all
  exactly 550 (determinism). Director verified the kit files + the
  headline rows from the .json.
  **(iii) P1 ROLL 5** (src2/target/p1-roll5-2026-10-21.md): ords 32–35
  censused ZERO unclassified (7,124/7,496/7,659/8,886 — director
  verified == the NE slen for every ord; 180 fn spans; 0 x87; all
  1,345 fixup records internal). **Two census laws**: the retf-scan
  operand artifact (4 spans corrected by linear disassembly), and
  ROLL4'S IMPORT TEST WAS WRONG (word@+4 bit0 = an odd ordinal, not
  the import bit — the import bit is rflags byte1 bit0; census5.py
  implements the correct law; the no-imports conclusion held). Named:
  ord 34 hosts the Z-trio callee set (real bodies now drafted).
  81 new drafts (HH..HZ, IA..IZ, KA..KY, ZQ..ZW) — director
  parse-checked 79/79 enumerable, all clean. Remainder: 36, 37, 40–56.
  **(iv) DGROUP S1** (src2/target/dgroup-s1-2026-10-21.md +
  dgroup-s1-boot): the discriminator CLOSED host-side off the surviving
  DGPRB probe: **stype 3 = PTR32** — the loader patches offset AND
  segment words (4 B), not 16-bit-offset; the near-pointer law
  mechanized (near initializers = static bytes, no record; far (-ml) =
  the record class); 144/140 = far-pointer site counts; **Δ4 =
  Theatrix's two far pointers** (0x1C2/0x1C6/0x6FA/0x6FE); block 1 =
  [0x00B8,0x07CA) exactly 1,810 B. All 140 shared records pair H↔U
  under the block-anchored shift chain; init Δ = 2,030 exactly; BSS
  16,414/16,116 (Δ298 = the named open cell). Staged: src2/twin/
  {DGDDE,DGDDS,DGDDT,DGREC}.CPP (4/4 parse-clean, director-verified) +
  both DEFs rewritten TLINK-safe (CRLF, STACKSIZE 8192) +
  src2/tools/dgroup_fixups.py (L1–L6 green on both targets — director
  re-ran). Director-lane: dgroup_map.py's stype-3 mask corrected to
  PTR32 (the mask delta = exactly 144×2 B) + dgroup-map.json
  regenerated.
  **NEXT:** (1) the EH-machinery ticket (eh-mach-2026-10-21.md): the
  ___InitExceptBlocks block-unit study, the resisting class, the
  B-under-−Vs pricing, then the +360 work list (GA04C4 −123 first);
  (2) the varargs re-render pass (the five collapsed modules);
  (3) P1Roll6 = ords 36–37 then 40–45; (4) the DGROUP first link per
  dgroup-s1-boot (BSS Δ298 audit, blocks-2–8 owning TUs, the chain-
  order rule); (5) the method-table authoring ticket (DT27's 96
  masked cells). No commits.

- 2026-10-21 (loop session 5: EH machinery identified + the TWIN first
  link BYTE-EXACT — band 7,410 → 7,590, −149 remains). All four lanes
  re-dispatched after the 429 reset; every claim director-verified
  tool-side. **(i) TWIN FIRST LINK CLOSED** (eh-mach-boot, boot 4 of 4;
  DgroupLink kit): block-1 window [0x00B8,0x07CA) **BYTE-EXACT vs
  HH16** (director re-compared directly: 1794 equal / 0 differ / 16
  masked = exactly the 4 PTR32 operands 0x01C2/0x01C6/0x06FA/0x06FE);
  DGREC's five near self-words link-RESOLVED on both twins; **full-DEF
  form links** (DEF cell closed; DGSIMPLE fallbacks L1–L4 as the priced
  control); fixup classes 61 vs 144 (the tail = CWL-6.5 CRT sites).
  **−0x42 ROOT-CAUSED: the target's C0W is the RTL 8.0 (BCRTL8) drop**
  — boot 3 linked BCRTL8's C0W.ASM and its ord-1 _TEXT head came out
  byte-identical to the target's; dgDdeZero corrected 266 →
  [0x00BA,0x01C2) = **264 B** (the staged value double-counted C0W's
  CGFail word). Disk-truth final products (13:33 boots, director
  re-ran dgroup_fixups): DGH16 slen 4452/table 61, DGUNL 2644/57, both
  L1–L4 OK. **(ii) THE EH BLOCK UNIT IDENTIFIED** (probe matrix
  QAA–QAF + work/ehblock.py): unit = the FUNCTION with a tracked
  construction (block immediately before its code, one per function,
  QAD); cell = the tracked construction (2nd same-class object = the
  10-B 0400deff variant, QAB); **−Vs ≡ −Vf code; the +60 tuple delta =
  the in-segment 60-B TypeDescriptor tail** the cells point at (B 600
  vs 540, GA04C4 1726 vs 1666, GD0E90 610 vs 550 — exactly +60 each);
  try/catch emits a DIFFERENT descriptor class (QAC); dtor definition
  neutral (QAF). The target's aggregated 3-cell blocks + entry runs +
  the ord-4 external TD pool (String/String* at 0x2908/0x294a —
  MAIN16 carries NO in-band MenuEntry TD) are
  compiler-machinery-unreachable at BCC 4.52 source level (16 probe
  generations on record) — the same RTL-8.0-generation story as C0W.
  The {0x16} rung, inline-park, and lea-epilogue cells likewise showed
  no new emission: machinery-grade evidence, named resistant.
  **(iii) −Vs RIDES LANDED gate-clean** (zero-undefineds each; tuple
  flips only): MEI1380B 540→600 (tgt 604, −4), GA04C4 1666→1726 (tgt
  1789, −63), GD0E90 550→610 (tgt 608, +2 overshoot accepted);
  MEI1380A 635 total-exact untouched; GA0048 held at −54 (−Vs would
  overshoot +6); GC0CDA unflippable (no tracked class). Band
  **7,590** = Σ 7,558 + 32 pads (director re-read slen 0x1da6 from the
  realized link); remaining **−149**. ZUM 24/24 at the new realized
  seam [0x1272,0x128A) + 4 stype-3 self-fixups. EXT27A.ASM gained the
  plain-form MenuEntry ctor/dtor alias publics (first −Vs boot taint
  caught + fixed on record); GA04C4's pre-existing host-parse defect
  fixed (__BORLANDC__-guarded, BCC bytes unchanged). Step-4 correctly
  not attempted (band < 7,739). **(iv) VARARGS = EH MACHINERY**
  (varargs-fix, host-side zero-VM): the five "collapsed" modules'
  target fns open with the ___InitExceptBlock registration trio
  (`b8 ffff bb ffff 9a ffff0000`) + +8-stepping state ladders + park
  tails + in-_TEXT EH table runs; all five window OBJs measured
  trio-ABSENT; the held controls (FE0B9B/FR19E3) are exactly the non-EH
  fns — the collapse was never a varargs-ABI effect. Five in-repo-
  proven source laws re-landed parse-clean on {FD07BA,EB0B10,EC1354,
  ED1814,EG1CA2} (director re-ran 5× exit 0): INSERT1 dtor-locals,
  MA18B2 new-arms, MCD1968 armed deletes, DGROUP array args (−2/site),
  far-ptr locals. Six flagged cells: **WD05F9 + FT03F9 SAME class**
  (director byte-verified: seg31 trio @0x060b + park
  `8b 46 c4 36 a3 14 00` @0x08af exact; FT03F9 −21 = trio 11 + 2
  ladders 10); FH06E3/FA0039/FM10EC/FC0396 NOT the class (over-render/
  census-accounting, evidence quoted). Staged handoff rows V1–V6/E2 for
  the next compile window (expected spans −327/−252/−236/−140/−84).
  **(v) P1ROLL6** (ords 36/37/40–45): **zero unclassified bytes across
  all eight segments** — 350 spans, every checksum == ledger length
  (e.g. ord45 5104+1684 = 6788), x87 = 0; director re-ran census6.py
  exit 0 and 51/51 parse-clean. **ord 45 = MAIN16's first
  import-bearing segment**: 25 sites, KERNEL 15/18/19/20 + USER
  60/137/138/139/141/142; import-decode law: word4 = 0-BASED modref
  (Borland), word@+6 = import ordinal; modrefs KERNEL/USER/WIN87EM
  (WIN87EM unsited). 6 retf-operand artifacts resolved (ord44 ×5,
  ord45 ×1; one "residue" = fn10's 36-B cs-jump TABLE). **ord43+ord44
  = ONE TU** (shared EH cell 0x2c14); ord43 fn14 reads [0x2106]==0x2c
  — the ZUM27 build-tag's runtime reader. 19 new drafts + NZ1796
  (ord42's 31 tail spans) + 10 inherited parse repairs. MAIN16 segment
  census COMPLETE through ord 45; remainder ords 46–56 (60,325 B).
  **NEXT:** (1) **the RTL 8.0 adoption window** — Director DECISION:
  ADOPT; the byte-identical products require BCRTL8's C0W + lib set
  (DGROUP head + C0W _TEXT are in the product md5s; the 61-vs-144
  fixup tail sits on exactly that); band flow moves to RTL8 next
  session with a regression gate on every landed span. (2) The
  remaining −149: GA0048 −54 on the fresh seam; GC0CDA −38 priced
  behind the TD-pool/entry-run question; small cells + fix-table
  deltas (368 vs 429). (3) The V1–V6/E2 staged probes + the five
  varargs re-renders through the next CMPWIN boot. (4) The DGD* TU
  completion (~298 B Theatrix buffers; closure = MAP _BSS rows = 298)
  then blocks-2–8 owner TUs (ords 8/23/24/33/35). (5) P1Roll7 =
  ords 46–56. (6) The method-table authoring ticket (DT27's 96 masked
  cells) + the fix-table method ticket. No commits.

- 2026-10-21 (loop session 6: RTL 8.0 adopted into the band + Δ298
  closed in source + DT27 landed + THE P1 CENSUS CLOSED — all 57
  MAIN16 segments, zero unclassified). All four lanes
  director-verified tool-side. **(i) RTL8 ADOPTION LANDED GATE-CLEAN**
  (rtl8-adopt, 3 boots): band link C0DL.OBJ (6.5) → in-gate TASM
  product of BCRTL8's C0D.ASM (src2/skel27/C0DG.ASM verbatim, the
  DGDGATE twin law). **DLL-startup finding: MAIN16.DLL carries a C0D
  and it is the RTL 8.0 drop** — 'Borland C++ - Copyright 1995' +
  KERNEL/FREELIBRARY trio at BCRTL8's _DATA offsets (director
  re-compared DGROUP seg57 vs realized: Copyright-1995 both sides at
  0x5c, C0D block 77/81 raw-equal with the 4 diff bytes = one fixup
  dword at 0x88 — masked-identical). **BCRTL8 ships no compiled
  libs** — C0D is the only link-level RTL8 piece; CRT-tail stays on
  CWL/CRTLDLL/IMPORT/MATHWL + the SKELD27.C __LockDLL stub.
  Improvements: ord-1 LibEntry head byte-exact through offset 25
  (first divergence now 26 = BeginBSS DGROUP operand). **Regression
  gate PASS, zero reverts** — all ten rows held (MEI1380A 635,
  MEI1380B 600, GA04C4 1726, GD0E90 610, GA0048 550, GC0CDA 236,
  DT27 112, ZUM 24/24, TT025C 564, MC3A0 5809 — the last two
  record-identical except THEADR/LNAMES path bytes). **(ii) CMPWIN2**
  (one boot, ten cells): FD07BA −327 → **+12 LANDED** (1000 vs 988),
  EC1354 −236 → **−8 LANDED** (968 vs 976); EB0B10 +169 / ED1814
  +208 / EG1CA2 +163 OVERSHOT — the arming fired (trios now present
  in every designed fn; old OBJs had zero); the overshoot is PRICED
  machinery mass (per-object cells + per-function blocks vs the
  target's aggregated 3-cell form), not render residual. Probes: V1
  A-wins +107 (dtor-first refuted), V2 A-wins +105, V3 span-neutral
  (EXTDEF name only), E2 +88 (≈+90 confirmed, A already −8), V5 −91 /
  V5B −66 (the armed-fn prices), V4 trio form measured, V6 closed via
  CWL/CRTLDLL publics. **GA0048 NOT landed**: −Vs = 610 again (+6) —
  the TD-tail arithmetic is compiler-side; link-level RTL8 provably
  cannot touch it. Stays −Vf 550 (−54). **(iii) Δ298 CLOSED IN SOURCE**
  (dgd-author + RTL8Adopt's in-gate DGD-BSS-1 boot): boundary-law
  correction tool-proven via the C0W BSS-clear loop — HH16 ord1
  `bf b6 4e`/`b9 d2 8e` @0x46/0x49, UNLOCK `bf c8 46`/`b9 ba 85` —
  BSS = [0x4EB6,0x8ED2)/[0x46C8,0x85BA), 16,412/16,114, Δ298 EXACT
  (director re-read the bytes); the [0x4EB4,0x4EB6) lead pair is
  _DATA, so **DGDDE.CPP owns the whole Δ298**: dgDdeHead[2] @BSS+0 +
  dgDdeBuf[296] @BSS+2 (director parse-verified). DGD-BSS-1 boot: all
  6 checkpoints green — DGH16 _BSS 009C→01C6 (+298 exact), _BSSEND
  128E, block-1 window 1810/0 HELD, DGH16 slen 4452+298 = **4750**
  table 61 L1–L4 OK (director re-ran), DGUNL control 009C. eh-mach
  §1's DGUNL "2576" was a transcription error (2644 is the boot
  truth). Seven blocks-2–8 owner-TU skeletons drafted parse-clean
  (SCN0035/RU00ABE/RA01367/WN00BCC/WM0041B/WM005BE/WM01479 — gid
  0x1038 = scene_manager per the work-queue pins; blk7 corrected to
  215 B msg@0x35C0; blk5 = char[9] "WINR"). **(iv) DT27 LANDED +
  FIX-TABLE METHOD** (method-table): the 96 masked cells = 24 far-ptr
  sites × 4 B (23 method-table slots + tail; slot [1] @0x0dd8 is a
  raw NULL, no fixup, already exact). 6 intra-band slots + tail landed
  in DT27.ASM as EXTRN :FAR + DD FAR PTR (single POINTER records); 17
  cross-seg slots stay byte-exact placeholders (defer to cutover);
  import thunks measured ZERO both sides. **Boot 3 absorbed it:
  fixups 368 → 375 (Δ61 → Δ54), the prediction EXACT, no SELECTOR
  rows, DT27 112 preserved** (director re-ran fix_census.py: 375/429,
  CRT +171, EHCORE −21, PTR32 SELF −23, OFFSET SELF −13, seg04 −50,
  seg34 −50). New tool src2/tools/fix_census.py (DGROUP auto-pairing
  57/28, EHCORE detect seg55 via 18 trio votes, per-t2 attribution).
  chkstk 52↔52 count-exact pair closes via RTL8; RefDestructorCount
  ×15 = DGROUP-near (EXT27A decision pending). **(v) P1 CENSUS
  CLOSED** (p1-roll7): ords 46–56 = **80,560 B / 613 spans, zero
  unclassified, zero defs-off-prologue** (ledger-143 authoritative —
  the 60,325 figure in roll-6 §5 was wrong; director re-summed
  ledger-143: 80,560 confirmed). New laws: class-3 prologue (ords
  55/56 = the RTL8 EH machine: Throw @0x18c9, 945-B throw, 991-B
  catch, 958-B unwind — rendered from the staged RTL8 COMMON16 set at
  cutover, not hand-authored); **ord48 FP-patch imports (20 records,
  flg 0x0705 — WIN87EM NOW SITED** at the FWAIT bytes of the 490-B
  fpu tween fn); ord51 imports (KERNEL 128×2/129, USER 420×2).
  ord53/54 share EH cell 0x3cfc. 20 retf artifacts registered
  (PJ1160's 1218-B scene-script loader; OV025C's 892-B ctor). 31 new
  drafts OQ…PW — parse 31/31 exit 0 (director sampled + ledger-143
  re-sum). **Coverage 613/613, MAIN16 P1 census COMPLETE: all 57 ords,
  437,285 B total.** src2/app now 327 TUs. **NEXT:** (1) the
  TD-pool/entry-run/aggregated-block machinery decision — the three
  priced overshoots (+169/+208/+163) and EHCORE −21/seg04 −50 sit on
  it; the target's ord-4 TD pool (0x2908/0x294a) and RTL8's ords
  55/56 are the sources of truth; (2) band-span candidates FD07BA +12
  / EC1354 −8 (ords 26/28 modules — the band link's next absorption);
  (3) EXT27A's RefDestructorCount DGROUP-near decision (15 rows) +
  the additive-store 0x04-flag law (15 sites, zero-size) + menu-table
  stamps; (4) the cutover widening: ords 24–45 drafts → compile
  windows per the roll-6/7 presets (TPATH 24..56 complete), then
  HH16/UNLOCK EXE-side; (5) the ord-24 raw-capstone pass DGDAuthor
  flagged; (6) seg-1 CRT spine (19,900/20,272 = 98.2%) after the
  lib-set residual. Band standing: 7,590 (Σ 7,558 + 32 pads; −149),
  fixups 375/429 (Δ54). No commits.

- 2026-10-22 (loop session 7, org run 20261021-2219 — ords-26/28
  absorption + the EH/TD decision + the EXT27A decision + the CMPWIN4
  backlog window; six workers, every acceptance number director-
  re-derived tool-side). **(i) ORDS 26/28 ABSORBED**
  (band-absorb-2026-10-21.md + 001-r1; 5 boots). RUNCMPWIN3.SH's
  copier defect (polling CMPWIN2.LOG/inventoring CMPWIN2/OBJ) fixed
  pre-boot. CMPWIN3 green: FD07BA **986** (the −14 trim + the key2
  named-local temp-slot law — a named local argument copy forces the
  temp-slot store pattern vs register-direct, −11 B, LEDATA-verified),
  EC1354 **968**, TT025C 564. **THE ADDITIVE-STAMP SIZE LAW
  FALSIFIED**: the §4(d) address-constant conversion is NOT zero-size
  on BCC 4.52 (GB07E5 +6/PSC1594 −3/GE160C +3/PSD1706 −3) → the four
  conversions REVERTED (md5 == last-green), the +5 additive records
  re-booked on eh-td M3 (in-gate TASM stamps); method-table §4(c)/(d)
  carry in-file dated corrections. 17 EXT27 stub gaps + 2 FD07BA
  extern syncs closed → **zero undefineds**. **THE TLINK 7.1
  TD/THUNK-BANK LAW** (new): at DLL segment landings TLINK synthesizes
  EH TypeDescriptors + plain-form dtor thunks for the landing's local
  classes — bytes present in NO input OBJ/lib (byte-proven) and ABSENT
  from the target (0 hits); naive landing = SEG26C 1114 (+138) /
  SEG28C 1208 (+220); preempted in-set via virtual-dtor stub classes +
  EXT27A plain aliases (the MenuEntry pattern) → **SEG26C = 976
  TARGET-EXACT**; SEG28C = 1010 = 988+2 pad+**22-B residual**
  (`__tpdsc__[spriteobj far*]` — no in-set emitter exists even for
  MenuEntry's far* form; retirement ticket = eh-td (b) compiler-side
  @$xt$ at the G2 cutover). Standing: SEG27 band **7,590**
  (decomposition re-derived: 7,560 content + 30 appended), fixups
  **375/429**, pads 48/0, ten regression rows hold (635/600/1726/610/
  550/236/112/24/564/5809). **(ii) THE EH/TD MACHINERY DECISION**
  (eh-td-decision-2026-10-21.md, 372 lines + json; zero open verdicts):
  (a) aggregated 3-cell blocks/entry runs = **BC5 codegen, M1-gated**
  (the cache's bc502 BC5/BIN/BCC.EXE, 'Copyright 1995'; RTL8-staged-
  render and −Vf-hybrid REFUTED — BCRTL8 EXCEPT/WIN16 ships
  XXASSTUB.ASM only, host-verified); (b) ord-4 TD pool = **@$xt$
  publics compiler-side**, TASM pool-TU fallback reproduces bytes but
  not consumers; (c) EHCORE −21 / PTR32 SELF −23 / OFFSET SELF −13 /
  seg04 −50 all decomposed to (a)/(b)+2 render rows; (d) chkstk 52↔52
  closes via BCRTL8 H_CHKSTK.ASM in-gate (M4 byte-gate; on-disk
  verified); (e) gate order G1 band → G2 cutover → G3 EXE side.
  Pricing: overshoots **+540 → 0**, band rows net +24, −202 B TD mass
  retires to ord 4, band closes **7,739** at G1. Six measurement cells
  M1–M6 + boot cells B1–B4 with acceptance numbers (M1: GA0048 == 604
  etc.). **(iii) THE EXT27A DECISION** (ext27a-decision-2026-10-21.md):
  RefDestructorCount ×15 = the **RTL8 DGROUP:0x10 anchor** (DTRCOUNT.C
  `_DestructorCount` · C0W.ASM `__DestructorCount EQU 10H` · C0D.ASM
  NULL-seg count slot, all on-disk verified); target = 14 fixup-free
  near dword RMW forms, zero calls; our 15 stub-call fixups trace
  GA04C4 ×9/GD0E90 ×3/MEI1380B ×3; landing arithmetic POINTER CRT
  240→225, net Δ−54→−39. **RC1 tuple route tested DEAD in CMPWIN4**
  (both -Vf and no-V leave the demand standing; S27CUTEH one-tuple
  datum ⇒ source-content discriminator) — the mechanism rides
  eh-td/G1 (RC2 on the next band boot). Stamp coverage 15/15 labeled
  (2 paired, 5 staged, 8 open with owners, 4 seg08 annex at cutover).
  method-table §4(c)'s "48 of 52 align" FALSIFIED (disjoint cells; does
  not absorb the RDC difference). **(iv) CMPWIN4 — THE BACKLOG WINDOW
  CLOSED** (cmpwin4-2026-10-21.md + json; census 178-never/34-stale
  md5-proven; the session-6 backlog line missed the 32 roll-6a
  inherited ord36-42 drafts: 131+32=163): CEO-approved option (b) =
  **172 units** (161 never + 11 stale re-renders), ONE 19 s boot,
  172/172 mass OBJs + 6/6 probes, zero FAILs, 9 class-pure mass cells
  (the 101 EH/-Vf vs 71 app/-Vs split × the ≤23 law). **Scores: HELD
  75 · NEAR 24 · COLLAPSED 55 · OVER 18.** Re-render laws: FD07BA 986
  (key2 confirmed), FH06E3 581 exact, PL0FF3 469 / RP0667 969
  deterministic, the varargs four overshoot as priced (+163..+208),
  FC0396 −203 named. Families: ord51 getters 49/49 exact; PB114C
  zero intra-class delta; PQ0E6E farm renders one shared 163-B body
  (re-render row — the RP0667 literal-arms lesson); ord56 stubs
  unscoreable (RTL8 lane). 10 extern diagnostics on 6 ord37 drafts
  (micro-pass). appc_zone ORD46–56 presets landed (464/464 spans;
  ord24x regression byte-identical). Tree hygiene: two abandoned
  CMPW4V1/V2.RSP probe cells in skel27 stay unreferenced (a duplicate-
  worker incident, resolved + logged in the org run log; kit authored
  fresh). **NEXT:** (1) **M1 — the BC5 form-match boot** (eh-td G1:
  GA0048 == 604, 3-record blocks, @$xt$ EXTDEFs, inline park, trio
  bytes) — the campaign's biggest single lever (+540→0; band → 7,739);
  (2) the collapse-class owner-shape pass (55 rows; worst OK1417
  Scan2061 −2040, OH02EA −1602, PM0280 fn10 −1290); (3) RC2 + the
  ord37 extern micro-pass; (4) seg-1 CRT spine after the lib-set
  residual; (5) the ord-24 raw capstone; (6) then the G1→G2 cutover
  widening (ords 24–56 wiring into the realized link), HH16/UNLOCK
  EXE side last. Band standing: 7,590 (−149 to target 7,739, all
  priced in eh-td); fixups 375/429. No commits.

- 2026-10-22 (loop session 8, org run 20261022-0104 — THE M1 RULING +
  the G27B un-fold + M4 + the collapse batch-1 re-renders; three
  workers, every number director-re-derived). **(i) M1 RAN AND RULED:
  BC5 CODEGEN REFUTED — ALL FIVE CHECKS FAIL** (g1-chain-2026-10-22.md;
  2 boots): BC 5.02's 16-bit BCC.EXE proven runnable under plain-DOS
  dosbox-x (32RTM.EXE staged from the TASM 5.0 BIN; full app-band flag
  map accepted verbatim), but its EH codegen is the SAME CLASS as 4.5x
  -Vs — GA0048 _TEXT **691 ≠ 604** (4.52: 610 -Vs / 550 -Vf), per-fn
  ___Init/ExitExceptBlocks lcalls + in-band 60-B TD + **zero @$xt$
  EXTDEFs** + no aggregated 3-record form + no trio bytes; GA04C4-TU
  1957 ≠ 1659; parser cross-validated on the 4.52 band OBJs. **eh-td
  (a)'s production path is now option (ii), the period-TASM ladder**
  (≈5.5 KB authored, same target numbers by construction) — the packet
  carries dated corrections; B3/B4's boot slots become the ladder's
  cells. **(ii) B1/T1 GREEN ON CORRECTED GATES** (boot 3; t1-t4-
  staging's C1 correction: the G27B ctor was already folded in
  GA04C4.OBJ — T1 is an UN-FOLD + re-render, the packet's ≈7,720 was
  wrong): **band 7,586** (SEG27 0x1DA2) · GA04C4 1,726→**1,593** ·
  new row **G27B06D8 128/130** (the −2 = the pop-cx class, byte-pinned
  `9a…59/75 12` vs `9a…83 c4 02/75 14`; the `66 36 ff 06 10 00` __ss
  counter + the ColorIndex near-call rewrite render) · **fixups 377**
  (Δ−52) · additive 4→**6** (the 2 stamp stores image-0000 + fixup) ·
  OFFSET SELF −13→**−11** · pads 33 (content Σ 7,553) · zero
  undefineds · ten regression rows hold (GA04C4 judged at its re-based
  1,593; TT025C 564 / MC3A0 5809). C2: the unarmed 18th fn is
  MenuEntryDup (eh-mach2 §4 mis-attribution; the staged T4 patch
  targets Dup; parks with the ladder). TDPSTUB.ASM staged (the ladder's
  @$xt$ pool wiring; 6 publics per §2b). **(iii) M4 LANDED** (rode
  boot 3): the BCRTL8 H_CHKSTK.ASM in-gate swap closes chkstk 52↔52 to
  a **single-t2 row** (the real body at 0x0bc1), EXT27A 44→43,
  __errorExitBox from CWL.LIB as priced. **(iv) COLLAPSE BATCH-1
  RE-RENDERED** (collapse-rerenders-2026-10-22.md; host-only): 8 modules
  transcribed from the fndump instruction rows under the band-fixes
  laws — OK1417 (the 2,061-B Scan2061), OH02EA (the 2,176-B walk),
  PM0280 fn8/9/10 (the 1,311-B loader chain), PQ0E6E (~31 literal
  sibling handlers replacing the shared 163-B body), OO2F79 fn47,
  OM22E2 fn26-28, NX133D, OP39BE fn48/49 — parse 14/14 clean, all
  predicted off COLLAPSED onto the NEAR band (|d| ≈ −100..−290, priced
  residuals). The 10 ord37 extern diagnostics resolved (6 TUs; the
  SumBands→SetBand self-TU + Unk17→ThingSetPos migrations); LO1ACE's
  WalkAll `static` dropped (director-applied, parse-clean). CMPWIN5
  candidate list staged. **NEXT (session 9):** (1) **the TASM ladder
  opener** — eh-td (a) option (ii): author the aggregated 3-cell EH
  blocks + entry runs + TD pool wiring per TDPSTUB/T4 (unparked, Dup-
  targeted), land B3's slots with the same target numbers (604/1,659/
  274/604; PTR32 SELF → 57; fill 32→10 parity; the −202 in-band TD
  mass retires); (2) CMPWIN5 (the 8 re-renders + ord37 six + the
  remaining backlog rides); (3) T5/T6 stragglers (GB07E5 −12 · GB0C18
  −6 · GE160C −3 · GB0BE1 −3) + the 13 additive stamps → band content
  7,673 + fill 66 = **7,739** → the ord-27 seg_cmp 100% exit gate; (4)
  the repo shim (parse-gate hygiene, TOOLCHAIN session-8 note); (5) G2
  widening per the corrected packet. Band standing: **7,586** (−153 to
  7,739; the TASM ladder owns −149 of it via the re-based rows);
  fixups **377/429**. No commits.

- 2026-10-22 (loop session 9, org run 20261022-0212 — THE LADDER
  LANDS): **(i) CMPWIN5 ACCEPT** (14/14 OBJs; ord37 externs exact) and
  **the M3 ruling**: TASM cannot emit st5/PTR32 — every DD spelling
  renders loc=3; `DD OFFSET farExt` → FIXUPP32 0x9D which TLINK /Twd
  fatally rejects; TLINK /Twd also demands a program entry point.
  **(ii) LANE A: GA48T.ASM** (org-slow worker, readout lost to the
  model-cap reset — CEO verified everything tool-side instead):
  GA0048's whole 604-B zone [0,0x25c) as ONE period-TASM module;
  CEO per-byte prediction = 0 hard diffs (480/480 unmasked cells
  equal; 39 zone records class-matched site-for-site; target file
  bytes at masked sites ARE the placeholder values — the ladder's raw
  DBs are image-identical). **(iii) WAVE-2 BOOT (RUNCUT ~9 s): band
  7,586→7,640 = 0x1DD8 exact; fixups 377→360/429 (zone 37→20; the
  −69 gap = 10 st5 M3-backlog + 9 seg4-TD defers + 50 unlanded-band);
  pad_check 48/0; zero undefineds both links; zone raw diff = 6
  loader cells (the 3 DGROUP selector halves — TLINK writes its own
  DGROUP value where the target parks FF FF); downstream −54 shift
  closed to 0; ten regression rows hold with GA0048 550→604 (GA48T).
  Evidence: ga0048-ladder-2026-10-22.md. THE LADDER METHOD IS PROVEN.
  **(iv) BATCH-2 PACKETS** (CEO-side, ladder-batch2-2026-10-22.md):
  the reframe — ord-26's armed structure is TWO ~4-KB TU-zones (TU-1
  [0,0xfd3) w/ EB0B10's fn09; TU-2 [0x10dc,0x1f8b) w/ ED1814+EG1CA2
  + fn18 CastCount (near-call proven same-TU)) + a shared TD-head
  cluster [0x10c0,0x1138) — not five independent cells; GC0CDA
  [0xcc2,0xdd4) 274 B standalone trivial; MEI1380B [0x1338,0x1594)
  604 B = GA0048's twin (recommended session-10 opener). Full record
  inventories + interleave answers + estimates per module in the doc.
  **NEXT (session 10):** (1) MEI1380B ladder clone (−4 + retires the
  -Vs tuple); (2) GC0CDA (+38); (3) TU-2 ladder + H26HEAD; (4) TU-1
  ladder; (5) PQ0E6E farm + T5/T6 stragglers + 13 additive stamps →
  **G1 exit (seg_cmp ord-27 100%)**; then G2 cutover. Band standing:
  **7,640** (−99 to 7,739); fixups **360/429**. No commits.

- 2026-10-22 (loop session 10, org run 20261022-0438 — THE LADDER
  ROLLS, CEO-side): model lanes capped to 15:57 EDT → both cells
  CEO-authored/verified. **(i) MEI1380T** — the Z-trio zone
  [0x1338,0x1594) 604 B, byte-layout twin of GA0048's zone (same
  internal offsets); predictor 0 hard diffs, 20 fixups at target
  sites; **the last -Vs tuple retires** (S27EHVS.RSP deleted;
  eh-mach2's 60-B TD-tail special case dead). **(ii) GC0CDAT** — the
  creator TU [0xcc2,0xdd4) 274 B (ColorIndex + MenuEntryCreate,
  EH:NONE), the FIRST .386/USE16 ladder cell (66-prefix forms + long
  je render exact; BCC imm16 push forms as DBs); predictor 0 hard
  diffs, 10 fixups; ErrBox2 (seg55:0x18c9) gains an EXT27A inert
  scaffold public (44th, +1 B ord-1); 5 literal records to the G2
  ledger (sel 27:0xdd4 ×2 + seg-8 literal pairs). **(iii) ONE BOOT
  WINDOW**: band 7,640→**7,682** (0x1E02); MEI-B zone raw-exact mod
  3 DGROUP loader cells (cand 0x12e2, shift −86); GC0CDA zone
  raw-exact mod 2 (cand 0xc6a, −88); GA48T zone unchanged (relink
  idempotent); fixups **344/429** (−46 old +30 new; record debt
  +16); pads 48/0; zero undefineds; rows MEI1380T 604 · GC0CDAT 274,
  others hold. Evidence: ladder-cells-2-3-2026-10-22.md. **NEXT
  (session 11):** (1) TU-2 ladder + H26HEAD (tickets 003, staged);
  (2) TU-1 ladder (004); (3) PQ0E6E farm + T5/T6 stragglers + 13
  additive stamps → **G1 exit**; then G2. Band standing: **7,682**
  (−57 to 7,739); fixups **344/429**. No commits.

- 2026-10-22 (loop session 11, org run 20261022-0500 — THE STRAGGLERS
  CLOSE, CEO-side): model lanes still capped → all host-side.
  **(i) ORD-26 RE-BASELINE** (blocking finding): cand SEG26C 976 B is
  parked content at offset 0 — no positional correctness exists in
  ord-26 (G2-side); EC1354 (fns 13-16, renders 976 exact) sits INSIDE
  the packet's "TU-2" span and is its own TU (calls fn18 FAR) →
  batch-2 §6 errata; session-10 tickets 003/004 rescoped to per-TU
  ord-26 cells (TU-EB = fn09+fn@0x25c by near-call; TU-EG = fn18+
  fn25 by near-call; the trio TU; the 0x1137-zone TU; H26HEAD
  [0x10c0,0x1138)). **(ii) THE FOUR STRAGGLERS → LADDER CELLS
  4-7**: GB07E5T [0x7e5,0x84d) 104 B · GB0BE1T [0xbe1,0xc18) 55 B ·
  GB0C18T [0xc18,0xc6a) 82 B · GE160CT [0x160c,0x1698) 140 B — the
  -3 fused-dword/ss-prefix/si-save/stamped-vt/add-sp classes authored
  (all standalone, EH-less); predictor 0 hard diffs each (4/3/4/7
  fixups; 3 literal sel records to the G2 ledger); S27CA tuple
  18→14; ONE boot window: band 7,682→**7,706** (0x1E1A exact); zones
  raw-exact mod one DGROUP loader cell each; fixups **344/429**
  net-zero (old renders carried the records with wrong bytes); pads
  48/0; zero undefineds. GE160CT vt-immediate typo (0E37h vs 1E37h)
  escaped the hand-table predictor, caught by the post-boot
  raw-zone diff — the predictor-source law recorded (TOOLCHAIN
  session-11). CPP annotations ×4. Evidence:
  ladder-cells-4-7-2026-10-22.md. **NEXT (session 12):** (1) PQ0E6E
  literal-arms farm (the ~31 sibling handlers); (2) the 13 additive
  stamps → **band 7,739 → G1 exit (seg_cmp ord-27 100%)**; (3) then
  the record-debt adjudications (st5/seg4-TD/seg-8 literals) and the
  ord-26 per-TU ladder per the rescoped tickets. Band standing:
  **7,706** (−33 to 7,739); fixups **344/429**. No commits.

- 2026-10-22 (loop session 12, org run 20261022-1030 — THE STAMPS
  CLOSE + THE FARM FINDS ITS TRUE HOME + the 05:18 wiring repaired;
  four workers + CEO, every number director-re-derived). **(i) THE
  ADDITIVE STAMPS LANDED** (stamps-session12-2026-10-22.md): the
  ext27a §7 census re-derived live — stale in rows 2/3/6/7 (GB07E5/
  GC0CDA now TASM literals; the ZUM stamps live in MEI1380A; 7b is
  GE160CT); "13 stamps" reframed = 5 BCC cast edits + 5 TASM-literal
  G2 rows + 4 seg08 cutover riders + 1 cand-extra (popupcommit — a
  different class, POP1AE2's lane). All 5 edits landed (MNE075A
  in-lane; MEI1380A/PSC1594/PSD1706 as CEO-approved fences), and
  boot-proven BYTE-EXACT MAP-anchored (stamp cells 00 00, img-0000
  records, offset-half literals placement-shifted per law):
  fixups **344→349 = +5 exact**; stamp-class 6→11. **(ii) THE PQ0E6E
  RULING — THE G1 LEDGER CORRECTED** (pq0e6e lane): PQ0E6E is an
  **ord-50 TU** (ledger gid 4488/9,128 B; fndump bin main16_ord50),
  NOT a band row — the session-9..11 "PQ0E6E arms" term in the band
  arithmetic was a MISATTRIBUTION (struck; the band −33 re-books to
  render residuals + fill). The CMPWIN5 literal-arms render (5,011 B,
  68 EXTDEFs) LANDED as its own physical **SEG50C** via -zCSEG50C +
  67 EXT27.CPP stubs (machine-verified vs the OBJ EXTDEF set);
  **cseg 29→57** (= target's 57); cand ord-50 = 5,011/9,128 B. **(iii)
  THE 05:18 UNBOOTED WIRING REPAIRED, 3 LADDER CELLS BOOTED**: the
  tree carried never-booted half-wiring from session 11's tail —
  MM1A68T (122 B) / MF1CE0T (155 B) / GF1DCBT (84 B) staged 05:18
  with no assemble cells, dup link lines, FS1C99/GF1DCB.cpp dropped
  from S27CA by block-cascade, and both link RSPs broken (PqFarm's
  lines appended AFTER the exe-name comma + the lost MAP lines →
  TLINK fatals). CEO fix-forward: FS1C99 restored, TASM cells wired
  with FAIL gates, dedup, comma+map-line grammar restored; boot GREEN:
  all three zones **raw-exact mod the DGROUP loader pair** (cand
  0x1a60/0x1cba/0x1dc4); additive 26 = 18 + 5 stamps + 3 ladder
  DGROUP anchors (fully attributed); zero undefineds; pads 48/0. **(iv)
  ORD-26 STAGED** (ladder-ord26-session12-2026-10-22.md): H26HEAD
  [0x10c0,0x1138) 120 B + CASTTU (TU-EG fn18+fn25) 1,482 B, predictor
  0 hard diffs each (immediates parsed from source — caught 1 typo +
  1 encoding law); UNWIRED by design (the EXT27.CPP @CastCount$qv
  stub must retire at wiring). **(v) RECORD-DEBT MAP**
  (record-debt-2026-10-22.md): R1 st5 ×20 = M3-ladder-workaround
  LANDED (census-absent forever — G2 ord-27 census acceptance reads
  429−20); R2 seg4-TD ×18 → G2 cutover + TDPSTUB; R3/R3b literals →
  G2 (additive → 19↔19 at cutover); R4 +16 reconciled pure aggregate;
  R5 OFFSET DGROUP −52 = t1-attribution artifact, closes at G2; repo
  shim = DONE (src2/viab/shim/shim.h; the gate line's -I/tmp/hhshim
  spelling is the one-line residue). **NEXT (session 13):** (1) the
  ord-27 render residuals → content 7,673 + fill 66 = 7,739 (GA025C's
  first-div @0x026d class heads the list; PSD1706's +3 les straggler;
  the −Vs pair's priced deficits); (2) wire H26HEAD + CASTTU (retire
  the EXT27 CastCount stub) + boot; (3) the G2 cutover widening per
  record-debt R2/R3 (TDPSTUB @$xt$ pool, seg-8 literals); (4) the P3
  census segments (MAIN16 ord 57 + the DGROUPs). Band standing:
  **7,704** (−35 to 7,739; stamps −9 + ladder +7); fixups **349/429**;
  cseg 57. No commits.

- 2026-10-22 (loop session 13, org run 20261022-1217 — FIRST-DIV
  MOVED + ORD-26 GOES POSITIONAL + THE P3 CENSUS RESHAPES PHASE D;
  four workers + CEO, boot green FIRST TRY, every number
  director-re-derived). **(i) THE ORD-27 RESIDUALS DECOMPOSED AND TWO
  FAMILIES CLOSED** (ord27-residuals-2026-10-22.md): the −35 = content
  −1 + fill −34 (the fill law holds — eh-td §5.4 arithmetic stands:
  end-state 7,673+66=7,739; fill is derivative, no independent work
  item). The 0x026d class = the si-frame — the 1994 compiler made
  OPPOSITE register choices in PoseCreate vs PoseDestroy (no single
  source shape; ladder cell per the M1/M3 law). Landed: **GA025CT**
  (543 B = 515 code + the 28-B method table folded as ONE
  contribution, retiring PCM27's link slot; predictor 0 hard diffs,
  28/28 records site-exact), **MTC0C6AT** (EntryMatches 88 B, 0 hard
  diffs), PSC1594.CPP's missing head null-test (+7, parse-gated);
  MEI/ZUM's −4 split named (one 660-B contribution vs cand 632+24).
  **(ii) ORD-26 WIRED + BOOTED** (wire-ord26 lane): H26HEAD + CASTTU
  in SEG26C (the plan's head-first group; SEG26PAD 976−968=8 exact);
  the EXT27 @CastCount$qv stub retired; **the 5-EXTRN catch** —
  CASTTU's ScanFields/DynListFetch/ObjDrop/IsAlpha/IsDigit demands had
  NO provider (guaranteed undefined-symbol fatal) — five scaffold
  publics added, mangles byte-proven against cached probe OBJs.
  **(iii) BOOT WINDOW 2 GREEN FIRST TRY**: band SEG27 **7,714** (−25;
  predicted 7,712, inside the ±3 law), **first-div 0x026d → 0x048e**
  (the parked-table wildcard class; everything below raw-exact),
  byte-equal **13.31% → 19.17%**, SEG26C **2,578 B exact-as-predicted**
  (ord-26's first positional structure; 2,578/8,191), fixups **351
  exact**, zero undefineds, pads 48/0, cseg 57; all four new cells
  raw-zone PASS mod DGROUP loader pairs + the documented seam cells.
  **(iv) THREE MORE ORD-26 CELLS STAGED** (ladder-ord26-session13):
  TUEB26 (fn@0x25c + fn09, 1,628 B), TRIO26 (the unit-1 trio 604 B —
  **proven byte-twin of ord-27's GA48T zone**, D26[0:0x25c]==D27's,
  same 39-site layout), TU1137 (190 B, ZUM27 seam byte); predictor 0
  hard diffs each, cross-validated by reproducing the landed cells'
  own counts (GA48T 39=20+16+3 etc.); parked unwired — wiring step 0b:
  CASTTU needs 2 PUBLIC lines (ThingRefAdd/ThingStrCopy) + 10 EXT27
  binding stubs. **(v) THE P3 CENSUS** (p3-census-2026-10-22.md):
  **MAIN16 ord 57 IS THE DLL's DGROUP** (ne_autodata=57, flags
  0x0D61, 3,425 B on disk + BSS; the "~19.7 KB resident resources"
  note dies — resource table EMPTY), taking **2,212 fixups from 54
  segments — it gates every MAIN16 app segment**; the .hhi scanf
  templates are string literals inside it (62 format strings). HH16/
  UNLOCK ords 3/28/41 = same-code re-laid twins (zero genuine-variant
  bytes; the deltas are 2-byte DGROUP-offset immediates — pin the
  DGROUP layout and all three close at once); ord 41 = a BC++
  classlib band (xalloc/xmsg/TStringRef) shared by ALL THREE binaries
  (MAIN16 ord 56 = 99.08% masked-equal → one classlib source serves
  three targets); PLAN §3's "16 byte-identical incl 41" is an erratum
  (positional-identical set = {7,15,27,42}). **Phase-D order now:
  DGROUP layouts first** (ord-43 pair + MAIN16 ord 57), then ord-41
  pilot → ord 28 → ord 3. **NEXT (session 14):** (1) the −25's four
  ladder-scale lanes (GA04C4-family −72 whole-call restructure; POP1AE2
  +FS1C99 −32 function-set re-attribution; PSD/MAA −25; MCD1968 +72 /
  MA18B2 +5 / GD0E90 +2 overshoot shaves) → content 7,673, fill
  follows → **G1 exit**; (2) wire TUEB26/TRIO26/TU1137 (CASTTU 2
  PUBLICs + 10 EXT27 stubs) + boot → SEG26C 5,000+/8,191; (3) the
  DGROUP-layout lane opens (the P3 census's order flip); (4) G2
  cutover per record-debt R2/R3. Band standing: **7,714** (−25);
  fixups **351/429**; SEG26C 2,578/8,191. No commits.

- 2026-10-22 (loop session 14, org run 20261022-1320 — THE G1 ENDGAME
  BOOT: 61.32% + ord-26 at 5,000/8,191; four workers + CEO, boot green
  after 3 fix-forwards, every number director-re-derived). **(i) THE
  −25's FOUR LANES ALL AUTHORED** — 11 new cells, every one predictor
  0 hard diffs: **GA04C4T** (1,948 B — the whole menuEntry family
  [0x47c,0xc18) as ONE cell, absorbing the GB07E5T/GB0BE1T slots; the
  target's intra-family near-calls carry no records ⇒ one 1994
  physical module; the −72 decomposed to zero) + **GD0E90T** (608 B);
  **MEIFUSE** (660 B — the MEI+ZUM one-contribution fold, far-statics
  law; MEI1380T gains the MEIBBLK cross-cell label); **MCD1968T**
  (176 B); **MA18B2T** (182 B); **PSDT** (157 B); **MAAT** (271 B, a
  BYTE-SEGDEF — the PSD/MAA seam is unpadded, a new target fact);
  **POPFST** (340 B — retiring the popupcommit cand-extra via a REAL
  `dw OFFSET __ZUMEND` record); **FS1C99T** (170 B, first zero-debt
  cell) + the ord-26 batch (**TUEB26** 1,628 B wired with CASTTU's 2
  PUBLIC aliases + 12 EXT27 stubs — the doc's zero-stub-work list was
  4-for-12 wrong, fixed by C++ overloading; **TRIO26** 604 B;
  **TU1137** 190 B). **THE POP/FS RE-ATTRIBUTION ANSWERED NEGATIVE**:
  eh-mach2's "POP stretch carries FS's block" was a tiling artifact
  (the physical boundary is 0x1c36 not the 0x1c99 public) — TWO
  contributions exactly matching our slots; the debt was render. **THE
  −Vs/-Vf EH TUPLE RETIRES ENTIRELY** — every ord-27 TU is now either
  BCC-exact or a TASM cell. **(ii) BOOT WINDOW 3 GREEN** after 3 CEO
  fix-forwards (TASM syntax classes the predictors can't see: `0x`
  literals + bare `[hex]` forms → the proven `ds:[0xxxxh]` spelling ×16
  lines; CASTTU PUBLIC-without-definition → LABEL FAR aliases; GA04C4T
  `@FarFree$qv` → the provider's `$qnv` spelling): S27-DONE, zero
  FAIL/Fatal/undefineds. **(iii) THE GATE NUMBERS**: band SEG27
  **7,744** (+5 OVER 7,739 — content converged, a 5-B tail overshoot
  remains), byte-equal **19.17% → 61.32%**, first-div 0x048e →
  **0x0704** (23.2% in), **SEG26C 2,578 → 5,000 EXACT-AS-PREDICTED**
  (61% of ord-26's 8,191), fixups **351 → 261** (the debt records →
  the G2 ledger as designed), pads 48/0, cseg 57. **G1 exit NOT
  reached**: seg_cmp reports 191 divergent ranges — the raw-zone read
  shows they are SHIFT-CLASS: the cand's GF1DCBT epilogue lands ~19 B
  past where the target parks the G27FT tail-fragment data ⇒ one +5
  upstream contribution overshoot cascades; [0x1ce0,0x1e3b) compares
  CLEAN positionally. **NEXT (session 15):** (1) the MAP contribution
  walk to find the +5 (the lanes' stream-walk method; suspect list:
  a pad/parity cell, one cell's SEGDEF alignment, the G27FT fragment
  placement); fix → boot → the 191 ranges should collapse to
  true-residual or zero → **G1 exit (seg_cmp ord-27 100%)**; (2) the
  raw-zone second gate over the 12 new cells once aligned; (3) ord-26
  continues (SEG26C 5,000/8,191 — the EC1354-stays-BCC + remaining
  gaps); (4) the DGROUP-layout lane + G2 cutover per the P3 census
  order. Band standing: **7,744** (+5 over 7,739); fixups **261/429**
  (cand-side; the 168-record delta = the G2 debt ledger); SEG26C
  5,000/8,191. No commits.

## MAIN16.DLL (57 segments — fill at phase 3 start)

## UNLOCK.EXE (43 segments — twin of HH16; inherits its rows. Corrected
per twin_local 2026-10-20: NO code variant zones exist — 16 ords are
byte-identical (7, 9, 10, 13, 14, 15, 19, 26, 27, 32, 33, 34, 38, 40,
41, 42), ords 5, 23, 31, 35 are the SAME CODE re-laid-out (size-match
problems, one source serves both), and ord 43 (DGROUP DATA) is the ONLY
genuine variant. The old "variant zones: 5, 23, 30(10e8), 34(1108),
41(1140)" list was the positional-diff artifact — see twin-map.md.
NOTE: ledger-143.{md,json} is authoritative for ord/gid/bytes; this
table's back-half ord↔gid↔bytes cells predate it.)
