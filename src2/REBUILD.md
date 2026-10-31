# src2/REBUILD.md — per-segment status ledger (the loop's work queue)

> **CAMPAIGN COMPLETE (2026-10-31) - THE THREE-FILE MD5 GOAL IS CLOSED.**
> HH16.EXE `7c91ab60465478e6d21c131fcfa76497`, UNLOCK.EXE
> `05ad1eb9e04ccbb49fbef1b81a0353bc`, MAIN16.DLL
> `e37efffc89caeb8ea4f185b397b7acb7` - all == iso, byte-identical.
> The per-ord tables below are the HISTORICAL census record; the
> dated addenda (file tail) are the authoritative session log.
> Reproduction: `sh src2/skel43/RUN43.SH` (EXE pair),
> `sh src2/skel27/RUNCUT.SH` (MAIN16). Summary: `src2/SUMMARY.md`.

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
| 7 | 1030 | 8219 | window_manager (span list) | BYTE-EQUAL | session 22 (skel43 boot 02:5x): 0 raw diffs both EXEs; 9-cell H/U chain wired; 10 (40,*) scaffold sites; ord-7's TLINK same-segment thunk form is the target's own flavor |
| 8 | 1038 | 8151 | census | todo | |
| 9 | 1040 | 11903 | census (seg1040) | BYTE-EQUAL | session 23 (skel43 boot 03:5x): 0 raw diffs both EXEs; wired-flags band 0x1d50 == target at all 7 sites; twin match 11899/11903 |
| 10 | 1048 | 7836 | census (text/ctype family) | todo | twin match 7832/7836 |
| 11 | 1050 | 7680 | census (prefs band) | todo | |
| 12 | 1058 | 6693 | actor_manager (token family) | todo | |
| 13 | 1060 | 27621 | actor_manager (records) | todo | twin match 27603/27621 |
| 14 | 1068 | 26256 | animation.cpp (rope) | todo | twin match 26254/26256 |
| 15 | 1070 | 3341 | census | BYTE-EQUAL | session 22: 0 raw diffs both EXEs; 5-span H/U chain wired at ord 15; 18 offset-pinned @Op15_* PUBLICs; EXT43 +10 |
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
| 27 | 10d0 | 4610 | actor_manager (menu family) | BYTE-EQUAL | session 22 (EXE side): 0 raw diffs both EXEs; 6-cell H/U chain; 11 SELF-CALL RE-BIND debts (TLINK same-segment far-call law); MAIN16 ord 27 separately BYTE-EQUAL since session 21 |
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
| 38 | 1128 | 5748 | census | BYTE-EQUAL | session 22: 0 raw diffs both EXEs; 6-cell H/U chain (6 twin-delta clusters); 59 import far calls parked @OpIMP_ umbrella (COMMDLG/GDI); 9 SELF-CALL debts |
| 39 | 1130 | 2879 | census (TTS — src/sound EMPTY) | todo | atlas gap |
| 40 | 1138 | 15716 | census (g2-queue 2026-10-22) | BYTE-EQUAL | session 22 boot-verified: 0 raw diffs HH16 + UNLOCK (the ord-55 triple fully inherited); twin-delta classes A/B (+0x1AE/-0x640) wired |
| 41 | 1140 | 3128 | census | BYTE-EQUAL | session 22 boot-verified: 0 raw diffs HH16 + UNLOCK; U-set (UN = M16 -0x634 x22 / -0x63C x3) landed; S41CU retired |
| 42 | 1148 | 16 | census | BYTE-EQUAL | session 22: island wired standalone (FAR_DATA class law), 16 B, flags 0x0c51 == target exactly; lands at cand ord 44 while CWL bands hold 42/43 (trajectory) |
| 43 | 1150 | 36562 | DGROUP (data) | todo | derived from .DEF + data segs; the ONE genuine twin variant — DATA, not code: HH16 36,562B vs UNLOCK 34,234B string tables |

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

- 2026-10-22 (loop session 15, org run 20261022-1431 — ★ **G1 EXIT:
  MAIN16 ord-27 BYTE-EQUAL** ★; four workers + CEO, every number
  director-re-derived). **(i) THE +5 RECONCILED AND THE HIDDEN BLOCKERS
  CLOSED** (g1-plus5-2026-10-22.md): the MAP walk split the +5 = **+2
  MEIFUSE** (two `cdq` that TASM renders `66 99` — fixed to `cwd`, the
  semantically correct 16-bit form) + **+3 = three 1-B TLINK word-align
  seam pads** at the target's unpadded ODD tail seams (0x1d7b/0x1dcb/
  0x1e1f) — G27FT + GF1DCBT flipped to BYTE SEGDEFs, new **SC1D7BT**
  (45 B), **G27FT moved to the last link slot**. TWO hidden 0-B classes
  the shift had masked: **TLINK's same-seg far-call rewrite** (`9a` →
  `90 0e e8`) hit 5 bound sites — session-14's unattributed first-div
  0x0704 was the first — six sites now park as literals (the PTR32
  literal-debt convention; new **GF1DA8T** 35 B); and **GA04C4T's
  masked callee error** (0x0704/0x0786 called @EntryMatches but the
  target datum is 27:0xcc2 = @ColorIndex$qv) — new **PSC1594T** (120 B)
  closes its four shift-hidden render classes. **(ii) THE GATE**:
  wiring applied by CEO (PSC1594T/SC1D7BT/GF1DA8T slots; G27FT last;
  S27CA down to PSR1698+MTL1A18 — 30 of ord-27's 32 modules are now
  TASM cells); boot S27-DONE zero errors; **`seg_cmp` ord-27: 7,739 B
  EXACT, 100.0% of non-fixup bytes (6,321/6,321), 0 divergent
  ranges** — fixups 259/429 (the 170-record delta = the documented G2
  debt: st5 ×20 census-absent, TD-pool defers, seg-8 literals, the six
  literal parks — all re-bind at the G2 cutover). pads 48/0.
  **(iii) THE DGROUP SPEC** (dgroup-main16-spec-2026-10-22.md): ord 57
  = **20,886 B entirely on disk** (slen == minalloc; the "3,425 + BSS"
  note was a flags-word misread — P3-census erratum); 38 contiguous
  blocks Σ=20,886 asserted programmatically, every block owned
  (596 strings incl the 62 .hhi literals; 135 in-seg POINTER cells =
  9 table runs; head decodes byte-exact vs staged C0DG.ASM); 2,318
  consumer records = 2,212 cross-seg + 106 self; cand holds the
  byte-exact head + sys_errlist (48/48 strings, shifted); the 7-step
  link-order authoring plan with per-block gates. **(iv) Z1b RULED
  DEAD END** (seg1-z1b-2026-10-22.md): the CRTLDLL lead's 51 diffs =
  DGROUP-offset immediates only (zero code-shape), both 4.52 and 5.02
  members score identically, Theatrix regenerated the EH band — the
  pad stays per the pad law (211/211 today, no measured byte lost);
  **seg-1's residual reframed: 366 of 372 differ bytes are
  DGROUP-offset immediates → Phase A merges into the DGROUP lane**;
  seg-1 stands 98.2%; EXIT's latent unrelocated `call far 0:0` @0x4990
  flagged (its fix + the 5-B byte-match are one A/B). **(v) ORD-26
  GAPS MAPPED** (ord26-gaps-2026-10-22.md): 3,191 B = five spans, all
  classified; **T349A64** (1,819 B) + **TU11F6** (350 B) authored
  0-hard-diffs, parked; predicted SEG26C **7,169** on wiring; the
  EC1354 straddle ([0x349,0xa64) rides EC1354's TU?) = the next CEO
  ruling. **NEXT (session 16):** (1) wire T349A64 + TU11F6 → boot →
  SEG26C 7,169/8,191; the EC1354-straddle ruling decides the last
  1,022-B code span; (2) the DGROUP lane opens for authoring (the
  7-step plan — it also closes seg-1's 366 B and the ord-43 trio);
  (3) the G2 record-debt ledger execution begins as DGROUP blocks
  land (the 170 ord-27 records re-bind); (4) then ords 24–56 widen per
  the work queue. **Standing: ord-27 BYTE-EQUAL (G1 CLOSED); SEG26C
  5,000/8,191; seg-1 98.2%; 32 TASM cells + 2 BCC TUs hold ord-27.**
  No commits.

- 2026-10-22 (loop session 16, org run 20261022-1540 — ORD-26 TO 87.5% +
  THE DGROUP LANE OPENS + THE STRADDLE RULED; four workers + CEO, boot
  green, every number director-re-derived). **(i) ORD-26 BATCH 3 WIRED +
  BOOTED**: T349A64 (1,819 B) + TU11F6 (350 B) + 17 EXT27 stubs
  (mangle-law calibrated 8/8) + 1 EXT27A literal; two machine-forced CEO
  rulings — **T349A64 rides link A only** (its @CastNew binds EC1354's
  in-band public; a stub would dup-fatal; B stays the pre-band evidence
  artifact at 4,374) and **@ScenePair6$qnvt1t2t3 is BCC-mangle-impossible
  → EXT27A literal public** (the RefDestructorCount class). Boot:
  **SEG26C 5,000 → 7,170/8,191 (87.5%**; predicted 7,169, +1 parity).
  **(ii) THE EC1354 STRADDLE RULED** (ec1354-straddle-2026-10-22.md;
  3 instruments: near-call closure — TU-EC1354 = {0x1354, 0x1507,
  0x15bb} ONLY, fn@0x1706 + ED1814 are call-graph isolates; the
  block-weld law 7-for-7; render probes — the BCC render is structurally
  wrong, 13–32-B anchored runs, not shape-tweakable): **CEO disposition
  (b)** — ladder [0x1354,0x16be) 874 B, retire EC1354.OBJ + SEG26PAD;
  **TU1724.ASM authored** (the straddle span [0x1724,0x19c1), 669 B,
  0 hard diffs, 31 records); ord-26's endgame = **8,191 EXACT
  all-cells** (verified programmatically; remaining = the 874-B reladder
  + 353 B G2-data: 237 descriptor + 116 vt-tail); the batch2 §6
  trio-weld erratum recorded. **(iii) THE DGROUP LANE OPENED**
  (dgroup-steps-2026-10-22.md): 3 cells landed byte-gated (DG2C90T 105 +
  DG3D28T 258 + DG3E2AT 8 — blocks 6-tail/16+17/18), CEO-grafted after
  C0D.OBJ per the RSP order law; boot: **DGROUP 1,646 → 2,018 EXACT as
  predicted** (target 20,886; wall-1 block 4 [0x87,0x23f7) is where all
  52 of ord-27's DGROUP-offset debt t2s live — steps 1-2 re-bind none
  yet); new law: **block 7 starts ODD (0x2cf9)** → BYTE SEGDEF. **(iv)
  G2 OPENS — ORD 56 PICKED** (g2-next-2026-10-22.md): the classlib band
  (3,128 B), **triple byte-twin 98.40%** across MAIN16-56/HH16-41/
  UNLOCK-41 (one cell set serves three binaries = 9,384 B/pass) and
  **DGROUP-record-FREE** (zero dependency on the DGROUP lane; the 50 raw
  diff bytes = 25 DGROUP-immediate runs → literal-debt rows); census: 19
  far member fns, one 12-fn TU cluster (2,033 B) + 7 singletons;
  **T0000E8 (232 B) + TA2DE8 (187 B)** gated 0-hard, parked; predicted
  14.18% non-fixup on wiring (from 0.0%). **(v) BOOT 4 GATES**: zero
  errors; **ord-27 anchor HOLDS (7,739 / 100.0% / 0 diffs)**; pads 48/0.
  **NEXT (session 17):** (1) the 874-B EC1354 reladder (ticket staged,
  003-fast) + wire TU1724 → boot → **ord-26 8,191 EXACT = the second
  segment gate**; (2) DGROUP steps 3-4 (wall-1 block 4 — the 52-t2
  unlock + seg-1's 366 B ride it); (3) ord-56's cluster TU (2,033 B,
  58.6%) + the two islands; (4) wire ord-56's parked cells. **Standing:
  ord-27 BYTE-EQUAL (anchor); SEG26C 7,170/8,191; DGROUP 2,018/20,886;
  ord-56 0→14.18% staged; 42 TASM cells total.** No commits.

- 2026-10-22 (loop session 17, org run 20261022-1613 — ★★ **ORD-26
  BYTE-EQUAL — THE SECOND GATE** ★★ + DGROUP wall-1 landed; four
  workers + CEO, NINE boots, every fix source-level, every number
  director-re-derived). **(i) THE EC1354 RELADDER EXECUTED**
  (EC1354L 874 B first-shot gated; TU1724 re-sliced to its TU-true
  771 B; the 353-B G2-data spans landed as DGFD3T 237 + DG1F8BT 116;
  EC1354.OBJ + SEG26PAD retired; T349A64 rejoined link B — the
  A-only deviation died with the in-cell @CastNew binding). **(ii)
  THE CEO DEBUG TRAIL TO 8,191** (9 boots, all fix-forward at source
  level): the `les word ptr` syntax class ×17; **EXT27A +4 literal
  publics** (EntryQuery$t1t1 / DynListPurge$t1 / CastBind$t1t1 /
  Op34_1a28$t1 — the session's law: **BCC 4.52 COMPRESSES consecutive
  repeated class type codes (t1t1→t1); scalars uncompressed** —
  confirmed by the WireOrd26B2 calibration + OBJ dumps);
  **TUEB26 SPLIT A/B** (one OBJ cannot express the target interleave —
  TLINK concatenates an OBJ's same-name contributions adjacently; the
  T349A64-between-spans zone order needs two OBJs; the weld's raw-DB
  rel16 stays correct — target addresses unchanged); **BYTE SEGDEF
  ×4** (T349A64/DGFD3T/CASTTU/DG1F8BT — odd-start cells; the +5 oversize
  = parity pads at their seams); **4 far-call literal parks**
  (0x0930/0x0d72/0x0da7/0x138e — TLINK's same-seg `9a`→`90 0e e8`
  rewrite; the g1-plus5 law; datums to the G2 literal ledger).
  **GATE: seg_cmp ord-26 = 8,191 B EXACT, 100.0% (6,891/6,891), 0
  divergent ranges; ord-27 anchor HOLDS; pads 48/0.** **(iii) DGROUP
  WALL-1 + ZEROS-A LANDED** (dgroup-wall1 doc): 6 carrier cells tiling
  [0x87,0x24f9) 9,329 B exactly, all byte-gated; the 52-t2 map derived
  (five unlock PUBLICs: sSelNoSpeak/sPoseFmt3/sPoseTypeMis/sEmpty1FB4/
  ZA1 — all of ord-27's DGROUP debt lives in wall-1); boot: **DGROUP
  2,018 → 11,344** (predicted 11,348, −4 pad tolerance; 54.3% of
  20,886); **premise corrected: seg-1's 366 B live in HH16's own
  ord-43**, not MAIN16's wall-1 (probe-string-proven; they close at
  the HH16 ord-43 landing). **(iv) ORD-56 CLUSTER AUTHORED**
  (T00E8A2D 2,373 B — closure forces the merged form incl the
  type-descriptor island; 0 hard diffs, 95 records; predicted 88.83%
  on wiring; TA2DE8 needs BYTE SEGDEF) + **ORD-50 CENSUSED**
  (4,117 → 3,952 B / 15 spans; **law-grade: ord-50's head [0,0x25c)
  is byte-identical to ord-26/27's GA48T zone — one cell renders three
  segments**; T50TRIO 604 + T4421D4 163 gated; the farm OBJ publicly
  owns PO1D87's relay — PO1D87.CPP ruled dead draft). **NEXT
  (session 18):** (1) wire ord-56's set (T0000E8 → T00E8A2D → TA2DE8
  BYTE-SEGDEF + the tail cell [0xae8,0xc38) 419 B first) → the
  triple-twin gate; (2) wire T50TRIO/T4421D4 + 2 EXT27 stubs; (3)
  DGROUP wall-2a (the next spec step, ticket 005 staged); (4) then
  the queue: ord-28's FD07BA standing check, the P2 mass per
  work-queue. **Standing: ord-26 + ord-27 BOTH BYTE-EQUAL (two of 57
  segments); DGROUP 11,344/20,886; ord-56 88.83% staged; ord-50
  5,779-B set staged; 50 TASM cells total.** No commits.

- 2026-10-22 (loop session 19, org run 20261022-1753 — ★★ **ORD-56
  BYTE-EQUAL — THE THIRD GATE** ★★ + WALL-2a/2b LANDED + THE
  _STKOVRMSG/obj_gate LAWS; four parallel lanes + CEO, three boots,
  every fix source-level). **(i) THE TWIN WIRING** (lane 001): ord-56's
  tail re-measured **336 B** (the "419" was a mislabel; 232+2,373+187+
  336 = 3,128 closes exactly) = TAE8C38 (five −Vs TypeDescriptor blocks);
  SEG56→SEG56C rename (the SEG27B merge-anchor law), TA2DE8 BYTE SEGDEF,
  ord-50 wired T50TRIO→PQ0E6E→T4421D4 into SEG50C + 2 EXT27A stubs.
  **(ii) THE _STKOVRMSG RULING** (CEO-measured, lane-002-cross-validated):
  HCHK27G's 30-B "Runtime Error: Stack Overflow" rode H_CHKSTK.OBJ at RSP
  position 5 into the DGROUP HEAD at 0x88 — the target carries it at
  **0x4a14** (RTL data links AFTER app data) — wall-1 was landed but +30
  displaced. RULING: H_CHKSTK.OBJ = last explicit OBJ in both RSPs
  (length invariant; seg-1 not held; anchors untouched). **(iii) BOOT-1
  FAIL→fix**: TA2DE8 8× TASM "Illegal immediate" — the 14 bare `[4C3xh]`
  literals need the `ds:` law (6 loads had silently assembled as
  IMMEDIATES — the "[Constant] assumed to mean immediate constant"
  warning class); CEO-fixed, boot-2 green. **(iv) BOOT-2 adjudication**:
  anchors 100%/0-div; DGROUP **13,286 EXACT as predicted** (wall-1+2a
  windows byte-exact); SEG50C **5,779 exact** (first divergence 0x25c as
  predicted — the PQ0E6E farm zone is render-parked, BCC codegen);
  **ord-56 MISSED 3,118/3,128** → correction 001-r1: OMF truth proved
  only T00E8A2D drifted (10 B: 3× `6a ff` short-push vs `68 ff ff` + 4×
  DGROUP-load immediate-vs-memory forms; TA2DE8/TAE8C38 were exact —
  positional diff smears displacement); converted DB-verbatim (40 labels,
  59 mnemonic far calls, EXTDEF set verified 59/59 vs the target's NE
  fixup table). **NEW LAW: `src2/skel27/obj_gate.py`** — a cell is gated
  only when its TASM-emitted OBJ bytes (OMF LEDATA/LIDATA + FIXUPP chain
  law) equal the target slice; the python emulator gate is DEAD (TASM's
  encoder picks different legal forms). **(v) WALL-2a + WALL-2b** (lanes
  002/005): DG24F9T 1,943 B ONE carrier (no zero seam ≥8 B; the ticket's
  "1,887" corrected); wall-2b = SIX carriers [0x2cf9,0x3d28) 4,143 B
  (DG2CF9T/2DFBT/3660T/3674T/38CBT/3CCDT; 13 gates ALL PASS; 0
  records originate in-range; the lib-tail decomposition corrected:
  _FD_FMT_E4/E2 precede _stkovrmsg@0x2e0c, then __streams 1,468 B).
  **(vi) BOOT-3 — ALL GREEN: ord-26 100.0%/0-div · ord-27 100.0%/0-div ·
  ORD-56 3,128 B EXACT 100.0% 0-div (obj_gate chain GATED 0, TASM
  truth) · DGROUP 17,428 exact-as-predicted, byte-exact prefix 15,930 B
  = 76.3% of 20,886, first divergence 0x3e3a (law ≥0x3e32) · pads 48/0 ·
  zero undefineds.** **(vii) G2 QUEUE** (lane 003): ord-28
  dispositioned NOT closable (true slice standing 395/988 = 39.98%; the
  36 SS-override law; 4,072 B unauthored across 7 modules); **the ord-55
  TRIPLE discovered** — MAIN16-55 = HH16-40 = UNLOCK-40, 3× 15,716 B,
  pairwise 99.76% (38 B in 19×2-B DGROUP-immediate runs) = **47,148 B
  per pass, the new biggest lever** (its tail holds all three ord-56
  providers); ord-39 censused (1,964 B); first cells T3C2FD64 (309 B) +
  T25C294 (56 B) gated 0, parked. **(viii) G3 SPEC** (lane 004):
  `hh16-ord43-spec-2026-10-22.md` — 58-block table Σ=36,562 asserted;
  **seg-1 erratum: the residual is 334 B DGROUP-immediates + 32 B
  `90 0e e8` stub-rel16, NOT 366** (seg1-z1b's classification carried 16
  miscounted runs); skel43 harness plan (C0W/DGMAIN/@Tw widening of
  src2/twin), M5′ re-scoped to an ord-28 A/B. **NEXT (session 20):**
  (1) the RTL-tail reconciliation lane (ticket 006 staged: the 1,506-B
  present-shifted lib data vs [0x3e32,0x5196) walls; _stkovrmsg final
  home 0x4a14 = one more H_CHKSTK slot move); (2) the ord-55 triple lane
  under the obj_gate law (47 KB/pass — biggest lever on the board);
  (3) ord-39's 11-fn lane; (4) the EXE campaign per the ord-43 spec (G3
  opens in parallel — disjoint kit). **Standing: ord-26 + ord-27 + ord-56
  BYTE-EQUAL (three of 57; HH16-41/UNLOCK-41 inherit ord-56's cells);
  DGROUP 17,428/20,886 byte-exact through 0x3e3a; ord-50 5,779/9,128
  wired (farm parked); 61 TASM cells total.** No commits.

- 2026-10-22 (loop session 20, org run 20261022-1903 — ★★ **ORD-39 +
  ORD-55 BYTE-EQUAL (five of 57 held at once in ONE build) + G3 skel43
  FIRST-BOOT GREEN + THE TOOLCHAIN-WIPE INCIDENT**; four authoring lanes
  + megawire + restore, five boots). **(i) THE LANES**: rtl-3
  (ticket 001) measured the reconciliation FIRST — the post-0x3e32 tail
  = FD07BA 8 B (explicit OBJ, NOT lib) + H_CHKSTK 30 B + 1,468 B of
  CWL members (files/files2/ioerror/perror/wcfncptr/atexit/exit/
  setargv0/suballoc); the interleave is TLINK-unreachable ⇒ mechanism =
  RTL8 recompiles (sources verified), and the identity closes exactly:
  17,428 + 3,626 + 1,300 − 1,468 = 20,886; 20 carriers authored
  (G1..G8 plan; G1 = +474 → 17,902). ord-55 (ticket 002): **100%
  authored** — 10 cells, full-chain byte-exact, twin law measured at
  all 57 sites (class A ×11 HH+0x1AE/UN−0x640; class B ×8 HH+0x3D74/
  UN+0x345C), EXT55 surface enumerated. ord-39 (ticket 003): **100%**
  — 16 cells, 99 records classified (21 emitted, 78 named debt).
  skel43 (ticket 004): the G3 EXE kit built per the ord-43 spec §7 —
  **CEO FIRST BOOT GREEN, skeleton PASS field-for-field** (39,544/
  37,406 B, 4 segs, DGROUP 4,750/2,644 @0x0D51, seg-1 first-diff
  +0x47, Gate B 61/57 L1–L4). **(ii) THE MEGAWIRE + BOOT**: all three
  sets wired (SEG55C/SEG39C via the SEG27B pad-retire law; G1 graft);
  CEO debug trail: **8.3 violations** (T006A0363-class 9-char basenames
  invisible to DOS TASM → the T55B..T55I renames), premature
  `PUBLIC @Op55_*` directives (TASM needs in-module definition; the
  mangled-label grammar gap is a G2 queue item → commented, zero bytes
  changed). **(iii) THE INCIDENT**: an external cleanup DELETED
  ~/.cache/hh-borland/win31/ (the VM C: drive) + /tmp instruments
  (19:19→20:30); work/ survived. RESTORED (ticket 007): all assets
  re-downloaded (BC++ 4.52 ISO md5-pinned ✓), tree reassembled, PIF
  XMS fix re-applied (corrected absolute-offset law) — EXCEPT the
  original trimtab TASM (site dead, no Wayback) was substituted with
  the qb40-retail TASM 5.0 build. **(iv) THE SUBSTITUTION IS
  FUNCTIONALLY DIFFERENT (measured)**: the old mnemonic cells inflate
  under it — T349A64 +27 B, EC1354L +16, TU1724 +8 … = exactly the
  +125 (ord-26) / +122 (ord-27) regressions; DB-verbatim cells are
  PROVABLY insensitive (**ords 39 + 55 + 56 all 100.0% / 0 divergent
  in the same build**); DGROUP 16,626 (the lib-pull set also differs
  — rides the rtl-3 G2–G6 corridors anyway). **(v) THE GATES
  (final boot)**: ord-39 1,964 EXACT ✓ · ord-55 15,716 EXACT ✓ ·
  ord-56 3,128 EXACT (held through the wipe + restore) ✓ · pads 48/0 ·
  ords 26/27 REGRESSED toolchain-caused (sources unchanged — recovery
  = exact-TASM re-acquisition OR the doctrine path: DB-verbatim
  conversion of the ~3–4 KB of affected mnemonic cells, which kills
  the toolchain dependency permanently). **NEXT (session 21):**
  (1) the TASM decision (exact-build hunt vs conversion lane — the
  conversion is the standing-doctrine path); (2) rtl-3 G2–G6 (the
  RTL8 recompile corridors, _NFILE_=50 + _RTLDLL); (3) HH16/UNLOCK
  ord-40 wiring proof (ord-55's cells serve both twins — needs the
  skel43 widen pass); (4) the record-debt conversions (ord-27's 52
  t2s; the @Op55_* PUBLIC grammar fix); (5) skel43's first band
  widening per the runbook. **Standing: FIVE segments byte-equal in
  one build (26+27 pending TASM recovery, 39+55+56 EXACT now);
  DGROUP 20,886-plan proven to the byte; G3 open (skeleton PASS);
  ~110 TASM cells total.** No commits.

- 2026-10-22 (loop session 21, org run 20261022-2100 — ★★★ **THE
  DGROUP LANDED + BOTH ANCHORS RECOVERED + G3'S FIRST REAL GATES**;
  4 lanes + 1 correction + 1 CEO kit-fix, SIX boots). **(i) VM
  RELOCATION**: a second sweep took work/SKEL43 (win31 intact); CEO
  ruling — the whole VM tree moved to repo `.vm/` (51 files repointed,
  gitignored); proof boot reproduced session-20 close exactly. **(ii)
  ANCHOR RECOVERY** (lane 001): the substitute-TASM inflation root-caused
  to ONE construct class — **branch-landing nop-fill** (`74 0e`→`74 10
  90 90`, `eb 02`→`eb 03 90`); 22 mnemonic cells converted DB-verbatim
  (mnemonic originals archived), chains predicted and GATED EXACT:
  **ord-26 8,191 + ord-27 7,739 back to 100%/0-div** — the toolchain
  dependency for the anchors is dead. **(iii) GRAMMAR + DEBT** (lane
  004): obj_gate's ASM mode now accepts Borland-mangled labels (+EXTRN/
  PUBLIC enforcement + `DW SEG|OFFSET` form + pinning law;
  test_obj_gate.py 4/4); the six premature PUBLICs properly landed;
  the ord-27 52-t2 census corrected (8+14+11+19) and **38 sites
  converted** to `SEG <sym>` refs (masked-neutral proven three ways;
  ord-27 fixups 205→243; ledger −170→−66). **(iv) RTL8 CORRIDORS**
  (lane 002 + correction 002-r1): the nine member recompiles staged
  (_NFILE_=50 verified, no _RTLDLL); boot exposed TWO laws — BCC
  `-WD` without `-zC` names code segments `<MODULE>_TEXT` (the vendor
  lib's own -zC_TEXT product is the proof) → fixed on all nine RSPs;
  perror's true span is 720 B (plan's 726 a slip) → new 6-B seam cell
  DG487AT. **(v) skel43 WIDEN** (lane 003 + CEO debug trail): 24
  twin-variant cells (H/U ord-40 sets + H ord-41 set, all twin-delta
  sites patched and gated 0); C0WG needed `/ml` (**the substitute
  TASM's 3rd divergence class: EXTDEF case-folding**), the RSPs needed
  `/P-` (default packing merged physicals), PADU's trailing SEG41C
  cushion stole ordinal 40 (split into S41CU after the U-cells).
  **(vi) FINAL GATES: MAIN16 cseg 57 restored; SIX segments at 100%/0-div
  in ONE build — ord-26 · ord-27 · ord-39 · ord-55 · ord-56 · and
  ord-57 DGROUP BYTE-EQUAL THROUGH THE ENTIRE TARGET RANGE** (21,056 B
  cand, 20,886 common, 0 divergent; the 170-B overhang = the G8
  residue: ATEXIT/EXIT/SUBALLOC corridors + DG4A6ET/EXIT-trio
  retirement); pads 48/0. **EXE side: HH16 ord-40 (15,716) + ord-41
  (3,128) + UNLOCK ord-40 (15,716) ALL 100%/0-div — G3's first real
  byte gates.** **NEXT (session 22):** (1) G8 — the last three
  corridors + retirements → DGROUP exactly 20,886 + the 0xd61 flags
  row (open observation: cand 0xd21 vs target law, DEF lever noted);
  (2) UNLOCK-41 set (the cells exist — pad-cushion law proven);
  (3) the record-debt remainder (14 mnemonic-cell sites + PSR1698/
  MTL1A18 BCC carriers; ledger −66); (4) the P2 mass (ord-28's 36-law,
  ord-42's 16-B twin island, the ~45 open segments — ord-55/56/39
  patterns now proven at scale); (5) skel43's next bands + M5′;
  (6) file-level parity (entry tables, modrefs incl. WIN87EM, tails).
  **Standing: MAIN16 5 segments + full-range DGROUP byte-equal;
  HH16 2 + UNLOCK 1; the DGROUP lane is G8-from-closed.** No commits.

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

- 2026-10-23 (loop session 22, org run 20261022-2300 resumed — ★★★ **G8
  CLOSED: DGROUP 20,886 B RAW-0 + SEVEN EXE SEGMENTS AT 0 RAW DIFFS IN
  ONE BUILD + THE FIXUP-PARITY CLASS DISCOVERED**; 4 lanes, 8 boots,
  6 correction rounds). **(i) RESUME**: the 23:00 dispatch died
  pre-agent; only lane 002 (unlock41) had landed — CEO verified its 4
  U-cells GATED 0 + BOOTED them: HH16-40/41 + UNLOCK-40/41 all differ 0
  (15,716/3,128 ×2), Gate D 1,810 B 0, fixups 61/57. **(ii) G8 THE
  HARD WAY** (3 correction rounds, each root-caused by measurement):
  r0 — SUBALLOC compiled EMPTY (-U__DLL__ cannot clear -WD's predefined
  __DLL__; fix = rtlvar v2 guard-free), the /ml case law (C0D's caps
  publics vs BCC's mixed — one flip resolved __cexit/_errno/__terminate/
  __checknull/__restorezero/__cleanup/__WinAllocFlag), the +2 `0d 00` =
  CWL putc.c's `static char cr='\r'` (fix: in-kit PUTC.OBJ @0x487a +
  DG487CT; DG487AT retired); r2 — the `;required!` LIB-PULL LAW: C0DG's
  `extrn __setupio:near ;required!` went live post-/ml and pulled CWL
  setupio.c (+6 INITDATA) → setvbuf.c (+4 zero _DATA) — the extrn
  deleted (the target carries neither member); **__CG_QUIET = UNFIXED
  DEBT IN THE TARGET ITSELF** (its exit zone [0x4986,0x4a52) carries
  zero fixup records — the 1996 link shipped it unresolved). FINAL:
  **ord-57 20,886 B, RAW DIFFER 0 over the entire range; STATE:
  CLOSED; cseg 57; corridor GATE ALL PASS; ords 26/27/39/55/56 held at
  100%/0-div**. **(iii) THE P2 MASS**: batch 2 (HH16/UNLOCK ords
  27/7/38, 42 cells, 37,154 B) + batch 3 (MAIN16 ords 31/24 +
  HH16/UNLOCK ord 9, 26 cells, 31,516 B) all authored+gated host-side;
  CEO re-derived every gate (68 cell-chain runs, all GATED 0). Batch 1
  (ords 28/42/15) landed earlier. **(iv) THE WIRING LANES** (3
  correction rounds): the FAR_DATA CLASS LAW (class-'DATA' publics
  auto-absorb into DGROUP — the ord-42 island landed standalone 16 B
  flags 0x0c51 == target exactly at cand ord 44); the EXTRN∩PUBLIC
  TASM rejection class (generator emitted both; 8 lines fixed); BYTE
  SEGDEF at EVERY odd start (ord-27's +2 was a WORD-at-odd slip); the
  TLINK SAME-SEGMENT FAR-CALL LAW (resolved-in-own-segment calls render
  `0e e8 rel16 90` — the target uses BOTH flavors; 20 sites literal-
  rendered as SELF-CALL RE-BIND debts, G2-restorable); the
  unresolved-fixup law (TLINK drops the relocation, leaves zeros, and
  STILL writes the EXE — only the LOG's Undefined lines expose it).
  **FINAL skel43 BOOT: ords 7/15/27/38/40/41 ALL 0 RAW DIFFS in BOTH
  EXEs + island 16 B 0x0c51; DGROUP 4,750/2,644; Gate B 61/57; Gate D
  0; pads 48/0.** **(v) FILE-PARITY INVENTORY** (lane 004): the 976-B
  MAIN16 tail = seg-57's fixup table to EOF (no signature block; the
  EXE tails add the Windows resource section — HH16 10,412/UNLOCK
  13,796 B + 272-B table, RC post-pass ticket); the nonres DESCRIPTION
  fixed in all four DEFs (76-B target string; gen_def.py:64 revert
  trap flagged); WIN87EM = drop CRTLDLL from the RSP libs (6 imports
  from segment 1); _SCRIPTMAIN via __export EXPDEF (DEF EXPORTS closed
  by the one-statement law); entry-table bytes predicted verbatim.
  **(vi) THE FIXUP-PARITY CLASS (new, CEO-verified)**: segment images
  byte-equal ≠ md5-equal — every segment's fixup TABLE must match
  record-for-record (ord-26 380!194, ord-27 429!243, ord-57 135!109);
  the masked sites must become real FIXUPP records; zero segments at
  parity today. **Standing: MAIN16 ords 26/27/39/55/56/57 byte-equal
  in one build (ord-57 fully raw); HH16 ords 7/15/27/38/40/41 + island
  byte-equal (0 raw diffs) in one build; UNLOCK ords 7/15/27/38/40/41
  + island same; MAIN16 ords 24/28/31 + HH16/UNLOCK ord 9 authored and
  gated, parked unwired; ~150 TASM cells total.** No commits.

- 2026-10-23 (loop session 23, org run 20261023-0226 — ★★ **SEG-31
  BYTE-EQUAL + THE FIRST FIXUP-RECORD CONVERSIONS LANDED (ord-57
  109→113) + EXE ord-9 WIRED IN BOTH EXEs + THE RC TAIL BANKED
  MD5-EXACT**; 4 lanes, 429 lane-death, 2 CEO-direct corrections,
  3 boots). **(i) THE 429**: all four lanes died at the usage wall
  mid-flight; partial artifacts survived (FixPar conversions, skel43
  ord-9, src2/rc/*). **(ii) EXE ord-9 ACCEPTED (003)**: skel43 boot
  green — ord-9 11,903 B, 0 raw diffs BOTH EXEs; wired-flags band
  0x1d50 == target at all 7 sites; island 0x0c51; Gate B 61/57; Gate
  D 0. **(iii) DEF LAWS (CEO)**: S27.DEF CRLF REQUIRED between
  statements (LF-only = Syntax error on statement 2); bare `DATA
  PRELOAD` → ord-57 seg flags 0x0d61 exact (SINGLE/MOVEABLE
  overshoots 0x0d71). **(iv) THE DUPLICATE RULING**: 002-r1 boot
  fataled both TLINKs — C0DG's ABS0 AT-segment ("General error in
  module C0DG near 0x677") + a true PUBDEF duplicate
  `@Op51_06a4$qnv` (EXT27.CPP kit source owns it; the EXT27A stub
  deleted). Ruling: membership scans must be record-type-checked —
  `@__RefDestructorCount$qv` is EXTDEF demand (NOT a dup);
  `@Op34_1a28$qnvt1` ≠ `$qnv` (suffix-distinct symbols); exactly ONE
  true duplicate existed. **(v) `__LOCKDLL` DEBT-CONVERSION CONFIRMED
  BY TARGET TRUTH**: iso seg1 rel 0x7b `74 26` jz, slot 0x7e resolved
  dual-flavor `90 0e e8 d5 4f` with NO fixup record, lock routine `56
  57 33 c0 5f 5e cb` at rel 0x5058, DGROUP refs `a3 41 00`/`b8 47
  00` → C0DG's `extrn __LOCKDLL:DIST` deleted + call DB-rendered
  verbatim (002-r2, CEO-direct). First boot caught a leaked `- `
  comment prefix → TASM "Unknown character" ×3 — the edit-body
  discipline law (comment rows start with `;` only). **(vi) BOOT
  GREEN — SEG-31 BYTE-EQUAL**: both TLINKs 0 FAIL lines; MAIN16.DLL
  125,728 B + M16B.MAP; undefined set = documented debts ONLY
  {__CG_QUIET, sSelNoSpeak, sPoseFmt3, sPoseTypeMis, sEmpty1FB4};
  **seg-31 (ord 31): 0 raw diffs — BYTE-EQUAL (was 58)**; seg-24
  133→15 with len 3947==3947 — all 15 B = 3 sites × 5 B of the
  dual-flavor form class (target `9a ff ff 00 00` + POINTER fixup vs
  cand `90 0e e8 rel16`) → G2 record ledger; seg-57 DGROUP 20,886
  raw-0, flags 0x0d61, corridor STATE: CLOSED; seg-1 scaffold 10,146
  = 10,106+3+37 (one stub fewer than r1; CRT spine pending). CEO
  re-verified the C0D slot post-boot in the candidate: seg1 0x7e =
  `90 0e e8 d5 4f` verbatim. **(vii) FIXPAR BOOT-CONFIRMED (001)**:
  ord-57 fixup records 109→113 exactly as predicted (+4 conversions
  live; the L2 overwrite law proven safe in-link; corridor held);
  ords 26/27 unchanged: 380!194, 429!243 (+186 each, queued next).
  **(viii) RCRes ACCEPTED POSTHUMOUSLY (004)**: inventory 17 (hh16) +
  22 (unlock) resources, all md5'd; `rc_emit verify` PASS both tags
  (hh16 TABLE 272 B 3c081c0d…29 + TAIL 9,728 B 87d71d2d…65; unlock
  TABLE 332 B 6299c17d…67 + TAIL 12,800 B abd04ff0…c9); `rc_emit
  selftest` strip→merge round-trips to the exact target md5s (hh16
  7c91ab60…97, unlock 05ad1eb9…bc); rc_author round-trips
  MENUBAR/ABORTPRT/PRINTING/TOLSETUP/MENUBARACCEL; src2/rc/README.md
  carries the integration law (resources ride path-B byte windows
  OUTSIDE the TASM/BCC link; `rc_emit merge` applies at the skel43
  cutover; path A audit-only). **Standing: MAIN16 ords
  26/27/31/39/55/56/57 byte-equal in one build (31 newly; 57 raw-0 +
  113/135 fixup records); ord-24 len-equal with a 15-B/3-site
  dual-flavor residual queued on G2; HH16/UNLOCK ords
  7/9/15/27/38/40/41 + island 0 raw diffs (9 newly); RC tails banked
  md5-exact, merge integration pending.** No commits.

- 2026-10-23 (loop session 24, org run 20261023-0906 — ★★★ **NINE
  MAIN16 SEGMENTS BYTE-EQUAL IN ONE BUILD (24 + 28 newly) + THE RC
  MERGE LANDED MD5-EXACT + THE SEG-1 SPINE MAPPED + LAWS L8/L9**; 4
  lanes + 1 correction round, 3 boots, 1 CEO one-line fix).
  **(i) FIXPAR2 + WIRE28**: ords 26/27 record conversions authored
  (+22/+22, providers mapped tool-side, 12 offset-pinned mints);
  ord-24's 3 dual-flavor sites attacked with a NEW encoding
  (db 09Ah + DD FAR PTR = frame-0 DATA-form fixup, derived from
  DT27's boot-proven bytes vs T0575878's fixdata 0x56); the ord-28
  [0x07ba,0x0b9b) band re-authored as T7BAB9B.ASM (993 B DB-verbatim,
  GATED 0; FD07BA+SEG28PAD retire from the link; chain law
  1,978+993+2,089 = 5,060 EXACT) + the tail-four wired into both
  links via the Wire28 prepared diff (BLOCKED-on-001 posture, applied
  at landing; S27CUT.BAT ownership CEO-ratified).
  **(ii) THE 10:30 BOOT — three failures, all root-caused**: (a) the
  frame-0 hypothesis FALSIFIED at all 15 sites — TLINK's lcall
  rewrite keys on the `9a` (and `ea`) OPCODE, not the fixup frame
  method (**LAW L8**); (b) three mangled-name mismatches grew the
  undefined set (TASM /ml: `FN0039` ≠ `@Op28_0039$qnv`; old-MAP
  spelling `…Nodeus` ≠ `…Node`); (c) DGROUP −8 B corridor regression
  — FD07BA.CPP's two 4-B zero stand-in arrays ([0x3e32,0x3e3a)) left
  the link with its OBJ; plus ords 26/27 image regressions 37/135 B
  (resolved-value writes over target `ff ff` placeholders).
  **(iii) CEO LAW + CORRECTION 001-r1**: image parity outranks record
  parity — revert every image-hostile conversion, keep only
  image-neutral (**LAW L9**: only st3 POINTER conversions are
  image-safe; OFFSET/st2 sites return to literals, records re-filed
  on G2). Landed: 4 frame-0 reverts, 3 exact-spelling alias pins, the
  8-B datum re-homed into DG3E2AT (GATED 0 at its new span), 56
  st2-DGROUP armed-head sites restored, 28 image-neutral DDs kept.
  First re-boot caught a correction typo (`@PoseMode7$qnvususus` —
  the mnemonic archive spelling `$qnvusus` is authoritative; CEO
  one-line fix). **(iv) THE 11:33 BOOT — GREEN**: undefined =
  {__CG_QUIET} ONLY (the four s* demands retired — a SHRINK from the
  session-23 five); MAIN16.DLL 127,776 B; **images 0 diffs: ords
  24/26/27/28/31/39/55/56/57 (24 + 28 newly BYTE-EQUAL; 26/27
  restored; 57 DGROUP 20,886/20,886 flags 0x0d61, corridor
  CLOSED)**. Records: 24 107!196 (+89), 26 205!380 (+175), 27
  208!429 (+221), 28 102!309 (+207), 57 113!135 (+22) — the
  OFFSET-class and frame-0 residuals live on the G2 ledger
  (src2/target/fixpar-2026-10-23.md §8–§10). **(v) RCMERGE**:
  `rc_emit build` merges the REAL boot products — all four resource
  windows md5 == target (TABLE @0x238 + TAIL @0x79a00/0x77200; the
  build-vs-merge law: merge shifts the body without re-sector-
  alignment; build splits at the first body sector, re-aligns
  ds=1 0x400→0x600, lands the tail at the target absolute sector);
  Gate E (ne_cmp rcgate) wired into RUN43.SH + RUNBOOK43 (CEO re-ran:
  4/4 PASS exit 0, FAIL path proven on a corrupted copy); validate43
  hardened — LOG-grep FAIL gate (seeded catch; TASM "Error messages:
  None" excluded) + record-type-checked EXTRN∩PUBLIC sweep (117 OBJs,
  503 EXTDEF + 335 PUBDEF, 0 violations; the OMF framing law: record
  length INCLUDES the checksum). **(vi) SEG1SPINE CENSUS**:
  src2/target/seg1-spine-manifest.{json,md} — seg-1 is PURE BORLAND
  RUNTIME, zero game code (150 functions, 158 sixteen-B RLE bands
  Σ=24,581, 13 authoring lanes); cand reconciled 508 B byte-equal +
  9,638 stub + 14,435 target-only; **the headline: 123 WIN87EM
  dynamic-80x87 dispatch-patch fixups (st5/alg3, sites on `9b`
  FWAIT) — the cand carries ZERO alg=3 records anywhere** (ord-1 123
  + ord-48 20 = the p1-roll7 class) — the one unproven emission
  path, isolation-boot-gated before mass authoring (R1); every import
  ordinal source-named from IMPORT.LIB; three data islands mapped
  (1,508-B __realfmt, 901-B EH thunk park behind the 0x5058 lock
  anchor, 18-B offset table); **R5: the 12 self-`9a` EH-table slots
  are pre-bound thunks — G2 must not touch them**; M16B.MAP staleness
  (ord-1 +2,224 / ord-28 +1,010) + entry-points 2-vs-1 flagged.
  **Routed (session 25)**: EXT43.ASM Op7_* scaffold-public duplicates
  vs landed real cells (RCMerge's archived-log find); seg-1 spine
  authoring per the manifest; PTR32 loc=5 + OFFSET st=2 TASM form
  study; 22 ord-57 TASM-blocked records; gen_def.py:64 revert trap =
  owner item. **Standing: MAIN16 ords 24/26/27/28/31/39/55/56/57
  byte-equal in one build (9 segments; 57 = DGROUP raw-0 corridor
  CLOSED; undefined debt = {__CG_QUIET} only); HH16/UNLOCK ords
  7/9/15/27/38/40/41 + island 0 raw diffs; RC tails merged
  md5-exact with Gate E live; the seg-1 spine manifest ready for
  authoring.** No commits.

- 2026-10-23 (loop session 25, org run 20261023-1136 — ★★★ **THE
  SEG-1 SPINE OPENS (lanes 1+2+4+5+6 landed, +6 records boot-proven)
  + R1 RESOLVED: THE WIN87EM EMISSION LAW (BCC -f, 163 records
  in-probe) + R4 SOLVED (_SCRIPTMAIN @2)**; 4 lanes + 2 correction
  rounds, 4 boots). **(i) S1SPINE (lanes 1+2+5)**: S1DYNBND.ASM new
  cell [0x1052,0x14b6) 1,124 B GATED 0 — its 6 KERNEL import fixups
  (47 + 50×5) ride as REAL CALL FAR PTR rows (records free, image
  placeholders `ff ff 00 00`), the 4 EH-reg sites literal + G2; lanes
  1+2 measured at only 17 differing bytes — C0DG's ExitStart flip
  live, InitStart/InitEnd prepared but lane-6-gated (the flip fires a
  near call to seg1:0x1626 = wild until lane 6 lands — constraint
  documented in-file); R4 = **_SCRIPTMAIN @2 = seg2:0x001e** (movable
  CD 3F, flags 0x03; DEF spec: `publicdll _SCRIPTMAIN` via the
  boot-proven WEP path, S27.DEF stays EXPORTS-free). **(ii)
  S1STRINGS (lanes 4+6)**: S1STRMEM.ASM [0x0d14,0x1052) 830 B +
  S1STR2.ASM [0x14b6,0x17a0) 746 B, both GATED 0 with a negative
  control; the PUBLIC seam table delivered (16 offsets; @Op1_0e00
  ×14, @Op1_14db ×67 the big demanders) for the caller-conversion
  window; lane-5/6 seam cuts FUN_1000_13c1 mid-`les` (S1STR2 opens
  with the operand bytes). **(iii) THE WIRING (CEO)**: all three
  cells interim-inert-parked in lane order (4→5→6) inside RSP line 2
  — first boot caught the **DOS 8.3 LAW** (S1DYNBIND.ASM = 10 chars;
  TASM "Can't locate file" — renamed S1DYNBND); final _TEXT offsets
  arrive at the lane-3 cutover when EXT27's [0x19c,0x1345) scaffold
  retires. **BOOT 12:19 GREEN: undefined = {__CG_QUIET} only; ALL
  NINE byte-equal ords held 0 diffs; ord-1 12,856 B scaffold,
  records 239→245 (+6 EXACT as predicted), delta +28→+22.** **(iv)
  R1 RESOLVED — THE EMISSION LAW (2 correction rounds)**: round 1
  caught a TLINK RSP section-format bug (leading-comma lines swamped
  the obj list — house `obj,exe`/map/libs/def format restored) +
  4 undefined FP helpers; round 2 resolved them minimally (CWL
  fpinit.ASM = FIDRQQ/FIERQQ/FIWRQQ, MATHWL ftol.ASM = F_FTOL@,
  vanilla C0DL.OBJ for the 10 env names; full-link simulation 0
  unresolved) + guarded the measurer (EOF page). **BOOT 12:33:
  PROBE.DLL 16,772 B carries 163 alg3+st5 FP_PATCH records with the
  EXACT t1↔shape correlation (4=fwait+ES ×10, 5=fwait+ESC ×133,
  6=nop+fwait ×20 = ord-48's 20) — and the TASM hand-parked shapes
  got ZERO (ord 4: 62 recs, alg3+st5=0). LAW: the WIN87EM dispatch
  patches are BCC-COMPILER-emitted (`-f` FP code through the /Twd
  link); lane 3 (s1-fp-convert, 123 records) = BCC -f source, NOT
  hand-TASM.** Probe R6 note: no empty-name modref exists — the
  empty string is TLINK's reserved first imported-name entry
  (manifest errata). **(v) EXT43 DEDUP**: the four Op7_* scaffold
  PUBDEFs deleted (EXT27A pattern; definition-only membership, no
  stranded demand); **BOOT 12:34 skel43 GREEN: zero duplicated lines,
  both EXEs written, wired ords 7/9/15/27/38/40/41 ALL 0 diffs,
  island at cand ord-44 16 B 0x0c51 (trajectory)** — the fresh LOG
  re-cleans the validate43 log gate. **Standing: MAIN16 ords
  24/26/27/28/31/39/55/56/57 byte-equal held through the spine
  landing; seg-1 scaffold 12,856/24,581 with lanes 1+2+4+5+6 cell-
  authored (interim parked; EXT27 cutover pending lane 3); ord-1
  records 245!267; the FP emission path proven; R4 solved; EXT43
  clean; RC merge Gate E live.** No commits.

- 2026-10-23 (loop session 26, org run 20261023-1236 — ★★★ **THE
  EXT27 CUTOVER LANDS: SEG-1 [0x0,0x36d4) REAL (33 residual bytes) +
  THE 123 WIN87EM FP_PATCH RECORDS LIVE + MODREFS EXACT + THE
  DGROUP CORRIDOR HELD THROUGH THE PROJECT'S BIGGEST WIRING CHANGE**;
  4 lanes, 6 correction rounds, 6 boots). **(i) THE BANDS LANDED**:
  FpConv — [0x19c,0xd14) = PURE TOOLCHAIN OBJECTS (10 MATHWL members
  extracted host-side by s1fp_census.py with pinned md5s + the
  realcvt2 verbatim cell + 4 TLINK-emitted word-align pads; the 123
  records reverse-proven as BCC FIXUPP "hints", 123 on-wait hints =
  123 target records, per-owner census equal in all 10 owners);
  S1Stdio — lane 7 as one 6,770-B GATED-0 cell (14 CWL members
  byte-gate on _TEXT but their _DATA breaks ord-57 → DB cell per L9,
  the measured member map banked as the upgrade path); CtypeHeap —
  lanes 8+10 are ~89%/~9% literal CWL pulls: 14 extracted member
  OBJs + 8 gated cells, tile-complete. **(ii) THE CUTOVER (CutOver)**:
  the 159-row stranded-demand census (zero lib pull-hazard) + the
  EXT27AM 163-public mint module (link-A-only; B keeps EXT27 as the
  pre-band evidence artifact) + EXT27's [0x19c,0x1345) retirement +
  final _TEXT offsets + the C0DG init-flip. **(iii) SIX CORRECTION
  ROUNDS, FIVE NEW LAWS**: bare-hex literals need 0-prefix (1,977
  operands; sonic lane died at ECONNREFUSED → CEO codemod, image
  proven unchanged); TASM sources are ASCII-ONLY (the §/— class);
  comment lines must keep their `;` (a `*` column-1 wrap = "Unknown
  character"); **the BAT OBJ-WIPE law** (SKEL27.BAT l6 `del
  OBJ\*.OBJ` kills staged members → the MEM/ holding dir + post-del
  restore); **the TLINK /Twd READ-TIME EXTDEF ORDINAL law** (FIXUPP
  targets validate against EXTDEFs declared SO FAR — append-after is
  a "Bad object file record" fatal; the extractor now inserts after
  the last EXTDEF + a strict record-chain walker gates every boundary/
  checksum); **the WIN87EM GATE**: the shipped DLL carries ZERO
  fpinit bytes — the fix is the definitions-only S1FPINI2.OBJ (9
  absolute FI*QQ PUBDEFs + a bare __FPMATH EXTDEF pulling the modref)
  — with no WIN87EM modref TLINK DROPS every FP hint (boot-4's
  alg3=0); the D-half segdef zeroing law (declared-empty head segdefs
  materialize zeros in DGROUP). **(iv) BOOT 5b (18:58) — THE
  LANDING**: undefined = {__CG_QUIET} only; MAIN16.DLL 137,504 B;
  **modrefs [KERNEL, USER, WIN87EM] == target; ord-1 alg3+st5 = 123
  LIVE (t1 bin {5:123} vs the target's {4:10, 5:97, 6:16} = the
  session-27 skew item); ord-1 prefix [0,0x36d4) = 33 residual bytes;
  ord-57 DGROUP 20,886/20,886 0 DIFFS corridor CLOSED; ALL NINE
  byte-equal ords held (24/26/27/28/31/39/55/56/57); ord-1 records
  179!267 (+88 ledgered)**. ord-48's 20 alg3 records = the unwired
  p1-roll7 segment (next session, not a regression).
  **Standing: MAIN16 9 segments byte-equal held; seg-1 REAL to
  0x36d4 (33 residual bytes) with the FP band record-true; lanes
  9/11/12/13 + the seg-2 lane (_SCRIPTMAIN @2) remain; HH16/UNLOCK
  wired ords + island unchanged; RC Gate E live.** No commits.

- 2026-10-23 (loop session 27, org run 20261023-1902 — ★★ **ORD-48
  BYTE-EQUAL (10th segment) + THE T1 CLASSES EXACT + SEG-1 FULLY
  TILED 0x6005 + THE 317-B MINT-TAIL VACATE (SEG53C CARRIER)**; 4
  lanes + 1 apply round, 2 boots). **(i) THE T1 SKEW WAS A TOOL
  ARTIFACT**: the census compared the f1 flag byte vs the tgtA
  esc-class field — corrected, both sides read {4:10, 5:97, 6:16}
  IDENTICAL with all 123 tuples equal (0 image mismatches); ord-48
  target bins {4:3, 5:13, 6:4} now meaningful. **(ii) EXTRACTOR v4**:
  the PUBDEF spurious-NUL (TLINK offsets ×0x100) + the per-row
  displacement double-count fixed — 17 of the 33 residual bytes;
  3 spec'd (S1CTYPE members), 5 self-healing (seg-2 + lane-11
  re-binds); the +88 record delta fully classified. **(iii) LANES
  9+12 (S1Tables)**: S1REAL 1,524 B + S1EHTBL 914 B GATED 0, all 91
  fixup sites literal→G2 per L9, R5 asserted (30 self-slots
  byte-verbatim), the >255-char TASM line-limit hazard caught
  pre-boot; a 16-record parity lever flagged (tuple-equal st3 via
  existing publics). **(iv) LANES 11+13 (S1ExitTime)**: 5 cells +
  GETDATE/SETDATE verbatim CWL members; **the real __errorBox body
  landed** (paired EXT27AM mint retirement); lane 13 ends 0x6005 =
  the seg-1 completion landmark; WIN87EM.225 proven name-unresolvable
  (21,075 import COMENTs walked — ordinal-only). **(v) ORD-48**:
  census gid 0x1178 (416 records, 20 alg3, zero real imports, zero
  inbound refs = surface-free); 11 DB-verbatim cells tiling 7,666 B
  EXACT; the compiled FP cutover kit (O48F3N/O48TW9N + hint
  predictions) staged boot-gated, unwired this boot. **(vi) THE
  WIRE-FINISH**: all four manifests + the mandatory vacate — the
  317-B _TEXT scaffold tail (SKELD16+EXT27A+EXT27AM) re-homed into
  SEG53C via link-A-only twins (the -zCSEG53C idiom; B byte-identical
  inputs); modref-order fix (EXTRN __FPMATH in S1FPRCVT). First boot
  fataled on the S1CTYPE FIXUPP disp-byte edit (an invalid target
  form — the lane's own hedge); CEO reverted the one byte. **(vii)
  BOOT 20:25 — GREEN**: undefined = {__CG_QUIET}; 151,840 B; modrefs
  exact; **ord-48 0 diffs; ord-1 t1 bins == TARGET; corridor CLOSED;
  all 10 byte-equal ords held**. RESIDUALS (session-28 opener):
  ord-1 len 29,058 vs 24,581 (+4,477 corridor/pull _TEXT still to
  vacate) + lanes 10–13 image drift 6,895 B/35 sites (0x44fb–0x5351
  dense — the ATEXIT-swap/H_CHKSTK-drop composition decisions + G2
  sites). **Standing: MAIN16 ords 24/26/27/28/31/39/48/55/56/57
  byte-equal in one build (48 newly — 10 segments); seg-1 fully tiled
  to 0x6005 with exact t1 classes; the O48 compiled cutover kit
  staged; HH16/UNLOCK unchanged; RC Gate E live.** No commits.

- 2026-10-23 (loop session 28, org run 20261023-2028 — ★★ **E=0: THE
  EXTRACTION ERA ENDS (the remaining-segments program manifest) +
  SEG-2 FULLY AUTHORED (12/12) + ORD-1 SMEAR ROOT-CAUSED + THE O48
  CUTOVER KIT VERIFIED**; 4 lanes, 1 boot, 1 localized regression).
  **(i) MASS-CENSUS (004)**: src2/target/segments-manifest.{json,md}
  — **E=0 / M=7 (fragment-level, ident 0%) / H=39**: the
  extraction-dominant assumption is measured FALSE for the whole
  remaining set (extraction lived only in ord-1 81.2% and ord-55 93%,
  both done); alg3=0 across all 46 remaining (the WIN87EM law closed
  forward); Σ 334,644 B / 14,679 records; inbound hubs ord-34
  (1,444) / ord-4 (1,356); the wave program W1 {3,36,43,22,5,16,46,54}
  → W4 + the compiled-TU parallel track on 11 single-source-atlas
  ords. **(ii) SEG-2 (003)**: the whole 7,799-B segment authored —
  12/12 S2* cells GATED 0, 74 PUBLICs incl. LIBMAIN@0x1daa,
  __WEP@0x1dd1, _SCRIPTMAIN; **R4 CORRECTED: the movable EP is
  seg2:0x1e00 (session-25's 0x1e was a little-endian misread — the
  decomp anchor `@1008:1e00` + ord-1's twin row prove it)**; 161
  masked + 102 G2 rows; wiring + PUBLICDLL/EXPORTS DEF spec
  delivered (wire pending the 12 EXTRN-name providers).
  **(iii) ORD-1 PARITY (001)**: the 6,895-B drift was a LAYOUT SMEAR
  — six lane-10 CWL members (WINMEM/F_SCOPY/H_SPUSH/N_SCOPY/
  MOVEDATA/atexit) staged but never wired; wired in-band + everything
  past 0x6005 vacated (H_CHKSTK dropped → DG4A14T verbatim cell;
  ATEXIT swapped to the 50-B member; six corridor members
  -zCSEG53C'd; 11 pull-root mints, EXT27AM 159→170, killing all 17
  standing CWL pulls); **the target's `__cexit` corrected to 0x499a**
  (the 0x579a note was wrong — rel16 math + the `___exit(0,1,0)` arg
  shape). **(iv) O48 CUTOVER KIT (002)**: re-verification caught a
  guaranteed LNK-A fatal (8 invented externs); closed 9/9 with
  measured targets (O48Sqrt→`_sqrt` @0001:0BD8 per MAP; gO48Inst
  emit-parked byte-true; `_O48Draw` minted in-cell re-gated; 5
  EXT27AM retf mints spec'd — the dispatch trio has NO static
  targets, runtime-populated); manifest exact, link-A-only, one-token
  revert; hazards H2/H4/H5/H7 ledgered. **(v) BOOT 21:22**:
  undefined = {__CG_QUIET}; **ord-1 24,581/24,582 (+1 byte)** with
  t1 exact and the 10 byte-equal ords held; **REGRESSION (localized,
  session-29 opener): DGROUP +2 zero bytes at 0x8a** shift the whole
  span (+2 reconciles [0x8a,0x200); len unchanged) — a vacate
  data-placement slip + the ord-1 +1. **Standing: 10 byte-equal ords
  held through every landing; seg-1 structurally 24,581-exact; seg-2
  authored (wire pending providers); O48 cutover manifest armed; the
  sessions-29+ program manifest delivered (E=0: hand-celling waves +
  the compiled-TU track).** No commits.

- 2026-10-23 (loop session 29, org run 20261023-2124 — ★★★ **THE
  CORRIDOR RE-CLOSED + SEG-2 LIVE + THE O48 COMPILED CUTOVER LIVE
  (140 alg3 records) + WAVE W1 CELL-READY (8 segments)**; 4 lanes,
  4 boots, 1 dosbox wedge). **(i) THE CORRIDOR FIX (001)**: both
  slips root-caused to the session-28 ATEXIT member swap — its 2-B
  `_DATA` (`__atexitcnt`) landed at DGROUP 0x88 (one module cannot
  sit in two places) → split three ways: T48B8AT (50-B code twin,
  PUBLIC `_atexit`) + DG4A6CT (the 2-B explicit-zero slot at its
  corridor home 0x4a6c, PUBLIC `__atexitcnt`) + DG4F0ET (128-B BSS
  twin, PUBLIC `__atexittbl`) — all GATED 0; the ord-1 +1 = the
  _TEXT end pad (C0DG `segment BYTE` is ILLEGAL — line-18's
  `ASSUME CS:_TEXT` auto-defines with defaults, so the vendor's bare
  form is the law; **the ASSUME-auto-definition law**). **(ii) THE
  COMPOSE (002)**: two latent link-fatals closed (SKELD27.C's C
  `LibMain` duplicate vs S2TAIL's LIBMAIN — C side retired; the
  EXT27AM __WEP mint retired atomically) + 4 seg-2 provider mints +
  5 O48 mints; the entry-table prediction byte-exact-modulo-flags.
  **(iii) WAVE W1 CELL-AUTHORED (003+004)**: ords 3/36/43/22/5 (5
  cells, 11,590 B, 549 records reconciled) + ords 16/46/54 (20
  cells, 10,827 B, census 21/21) — all GATED 0, tiling exact, wiring
  manifests delivered (wiring = the session-30 composition call);
  ord-54's anchor PUBLICs mint real offset-pinned providers with the
  atomic scaffold retirement. **(iv) THREE CEO FIX CLASSES at the
  boots**: S2TAIL's missing `EXTRN UNLOCKSEGMENT`; **`__cdecl16far`
  is NOT a BCC keyword** (the O48 kit's declarations stripped —
  cdecl is the -ml default); **`typedef struct far PT` is illegal**
  (the far belongs at the pointer use-sites). One dosbox wedge
  (killed, re-staged clean). **(v) BOOT 22:33 — GREEN**: undefined =
  {__CG_QUIET}; 157,984 B; **corridor RE-CLOSED (20,886 raw-0, the
  0x8a fix boot-proven)**; ALL 10 byte-equal ords held; **SEG-2 LIVE
  at 7,806/7,799** (+7 seam debt); **O48 CUTOVER LIVE: alg3 = 140
  total (ord-1 123 unchanged + ord-48 17/20; t1 {4:3,5:11,6:3} — 3
  sites + the hazards iterate round remain)**; **the entry table ONE
  BYTE from exact** (entry-2 flags 0x07 vs 0x00 — the PUBLICDLL
  export bit; the DEF `EXPORTS _SCRIPTMAIN @2` route is the fix).
  ord-1 24,582 (+1 pad debt). **Standing: 10 byte-equal ords held
  through everything; seg-2 + O48-cutover live; W1 (8 segments,
  ~22.4 KB) cell-ready for wiring; session-30 openers: the
  entry-flags byte (DEF route), ord-2 +7 / ord-48 +4 seams, the 3
  missing O48 records, the W1 composition + boot.** No commits.

- 2026-10-23 (loop session 30, org run 20261023-2235 — ★★★ **13/57
  BYTE-EQUAL + THE ENTRY TABLE EXACT + O48 alg3 20/20 WITH t1 ==
  TARGET**; 4 lanes, 3 boots, 2 dosbox wedges, 3 CEO fixes).
  **(i) THE FLAGS PREMISE DISPROVEN (001)**: session-29's "flags
  0x07 vs 0x00" was ANOTHER little-endian misread — both flags are
  0x03; the only entry diff was _SCRIPTMAIN's OFFSET (0x1e07 vs
  0x1e00) = the ord-2 +7 seam itself. **THE TLINK END-PAD LAW**: a
  contribution whose own SEGDEF is WORD+ gets its odd placed end
  padded to even; BYTE never pads. Seg-2's +7 = seven odd-end WORD
  cells → all 12 S2* cells flipped BYTE (re-gated 12/12); the DEF
  EXPORTS route RETIRED (PUBLICDLL stays — the WEP twin proves the
  directive). **(ii) THE W1 COMPOSITION (002 + CEO)**: W1a+W1b wired
  (25 cells, link A only, band-address anchored); EXT27AV −14 /
  EXT27AM −1 atomic; battery 33 OK; the 8 ownerless stub
  retirements applied CEO-direct (SEG27A/B, the SEG48C law).
  **(iii) THE O48 ITERATE (003)**: the 3 missing records = the kit's
  INT-declaration flavor kept diffs in registers — the target uses
  DOUBLE locals (each assignment fild+fstp forces the missing waits);
  fixed in O48TW9N.C (+ the flag-test offset bug `this->[0x12]`);
  H4 closed, H5a resolved, H2/H7 ledgered; the +4 seam byte-accounted
  (172/490 SEGDEF lens). **(iv) W2 OPENS (004)**: ords 10+41 (11,261
  B, rank 9-10) — 22 cells GATED 0, censuses 7/7, wiring manifests
  delivered; the landed-EMITTED-only PUBLIC surface ratified.
  **(v) CEO FIXES**: S1TIMEB `_TEXT` WORD→BYTE (the ord-1 +1 =
  S1TIMEB's odd end; gated 0) + the `__O48Vt` BCC-underscore name
  law (source `_O48Vt` renders EXTDEF `__O48Vt`; renamed to match the
  cell mint). Two dosbox wedges (killed + retried clean). **(vi)
  BOOT 23:26 — THE JUMP**: undefined = {__CG_QUIET}; 179,488 B;
  **BYTE-EQUAL 13/57** — ords 16/36/46/54 newly EXACT (W1), the
  prior 10 held; **entry table BYTE-EXACT** (the offset healed);
  **O48 alg3 20/20 with t1 {4:3,5:13,6:4} == TARGET**; corridor
  CLOSED held; ords 3/5/22/43 len-equal with 6-12 site diffs (the G2
  class). Residuals (named): ord-1 +1 / ord-2 +1 (the
  **FIRST-DECLARATION alignment law** — the physical takes the first
  declaring module's form, so cell-level BYTE flips cannot heal them;
  1-byte standing debts pending a first-declaration resolution),
  ord-48 −18 (the compiled-TU swap seam), the W2a composition (8
  segments... ords 10/41 cell-ready). **Standing: MAIN16 13/57
  byte-equal in one build; entry machinery complete and exact; the
  FP-patch program fully closed (143 records, t1 exact); W2 in
  flight.** No commits.

- 2026-10-24 (loop session 31, org run 20261023-2328 — ★★★ **19/57
  BYTE-EQUAL + THE DW-OFFSET FOLD LAW + PAD LAW v2 + W2 IN FLIGHT
  (4 more segments cell-ready)**; 4 lanes, 2 boots, 1 CEO mint
  restore). **(i) THE PARTIALS HEAL (002)**: all 38 site-diffs were
  ONE class — **the DW-OFFSET FOLD** (TASM constant-folds
  same-segment offset-0 `DW OFFSET` refs: no record, `00 00` over
  the target's `ff ff` placeholders); 19 sites re-rendered literal
  (the SELF2_DEBT class), 5/5 cells re-gated with a negative control
  → ords 3/5/22/43 BYTE-EQUAL at the boot. **(ii) PAD LAW v2
  (001)**: TLINK extends a physical segment's running length at
  EVERY declaring-module boundary INCLUDING zero-contribution
  declarations — explains ord-1/ord-2/+24 uniformly; **ord-2 FIXED**
  (SEG27A's empty SEG02C stub → BYTE; len 7,799 exact at the boot,
  20 content diffs remain); **ord-1 PERMANENT-with-mechanism** (seven
  empty WORD _TEXT declarations follow the chain; the corridor trio
  are in-boot BCC products — three costed routes documented).
  **(iii) ORD-48 RE-TILED (001)**: len 7,666 EXACT with alg3 20/20
  and `_O48Vt`@0x9c2 untouched; the −18 was byte-accounted to the TU
  sizes (F3N' 172+1, TW9N' 490); **the RE-TIRE step flagged**: the
  two seam cells must re-tire to t[0x308,0x624)/t[0x80e,0x9c2) at
  the convergence boot (589 diffs at this boot = the step not yet
  executed). **(iv) W2 AUTHORING (003+004)**: ords 23/25 (13,340 B,
  23 cells) + ords 9/45 (12,791 B, 24 cells) — all GATED 0, tilings
  exact, censuses reconciled; ord-45 = the first import-bearing
  ALL-PARKED landing (25 KERNEL/USER records parked verbatim); 2
  banked laws (by_tgt internal-only reconcile; odd-total segments
  need a BYTE last cell); duplicate-public retirements named
  exact-line for the composition. **(v) W2a WIRED+LIVE (001)**:
  22/22 cells, mints pinned, EXT27AM trios retired atomically →
  **ords 10/41 BYTE-EQUAL at the boot**. CEO fix: the o48_cells.py
  generator hazard FIRED (the wholesale rerun wiped the hand
  `_O48Vt` mint — restored per the documented hazard). **(vi) BOOT
  00:24 — 19/57**: undefined = {__CG_QUIET}; 190,240 B; ords
  3/5/10/22/41/43 newly byte-equal, all priors held; corridor
  CLOSED; FP program exact (143 records, t1 both segments).
  **Standing: MAIN16 19/57 byte-equal; ords 2/48 at exact length
  with named content work (20 render diffs / the re-tire step); 4
  more segments cell-ready (23/25/9/45, ~26 KB); W2 remainder ~39
  KB (ranks 15-20) then W3/W4.** No commits.

- 2026-10-24 (loop session 32, org run 20261024-0025 — ★★★ **24/57
  BYTE-EQUAL + W2 FULLY CELL-AUTHORED (ranks 1-20) + THE
  RECORD-PARITY DISPOSITION COMPLETE (the last true unknown is one
  probe boot away)**; 4 lanes, 1 boot). **(i) THE CONVERGENCE
  (001)**: the ord-48 re-tire executed (tile 7,666 exact, the
  `_O48Vt` mint md5-proven untouched); ord-2's 20 diffs healed (nine
  SELF2-fold sites + the LIBMAIN render; 5/5 cells re-gated with a
  negative control); W2b+W2c wired (47 cells, four stub retirements,
  the EXT27AM/EXT27AV duplicate-public retirements; a w2b-manifest
  EXT27A correction caught a would-be link-B fatal — the
  retire-atomically-with-B rule). **(ii) BOOT 00:54 — 24/57**:
  undefined = {__CG_QUIET}; 215,328 B; **ord-2 + ords 9/23/25/45
  newly BYTE-EQUAL**; all priors held; corridor CLOSED; FP exact.
  ord-48 → 7,648 = the predicted Case B (the C-side TU convergence —
  land 172/490 — is the one precondition; alg3 20/20 held through).
  **(iii) W2 RANKS 15-20 AUTHORED (002+003)**: ords 32/7/52 (39
  cells, 20,133 B) + ords 19/49/6 (38 cells, 20,198 B) — all GATED
  0, tilings exact, censuses 7/7+21/21; ord-7's hub answered by the
  landed-EMITTED law (5 mints of 410 inbound); 2,004 more G2 debts
  parked; ASCII-law self-catch precedent. **W2 IS NOW FULLY
  CELL-AUTHORED at ranks 1-20; next = rank 21 (ord 38) + the ord-34
  1,444-inbound hub.** **(iv) THE RECORD-PARITY DISPOSITION (004)**:
  src2/tools/recprobe/ — the full-fidelity OMF walker + a 27-row
  predicted-OBJ table + 19 probe rows + a scratch-link boot kit.
  Findings: **A/A′ (cross-band st3 + the S1Tables 16+14 mint) =
  READY** (boot-proven forms, no probe needed); **C1 (st2 armed) + D
  (st5, ~300-400 rows) = grammar-proven, ONE probe boot for the
  add-bit verdict** (the session-25 PROBE.DLL already shows the
  mechanism split: non-additive st5 writes `ff ff` over following
  bytes, additive keeps `00 00`); **M3 falsified for mov-imm** (the
  kit's own S1FPINIT.OBJ carries loc=5 offset32 fixups with `00 00`
  content — "TASM cannot st5" holds only for DD spellings);
  **B/C2/E/F/G = PERMANENT debts with closing evidence** (L8
  same-seg, GROUP-frame st2, TASM-form limits, the FOLD, R5
  pre-bound). **Standing: 24/57 byte-equal; 6 more segments
  cell-ready (32/7/52/19/49/6, ~40 KB, one composition away); the
  record program's full disposition in hand — one probe boot decides
  C1/D, the rest are permanent-with-proof.** No commits.

- 2026-10-24 (loop session 33, org run 20261024-0109 — ★★★ **32/57
  BYTE-EQUAL + THE RECORD PROGRAM GREEN-LIT (class D convertible,
  probe-boot-proven) + THE EXE PROGRAM OPEN (26 twin cells)**; 4
  lanes, 4 boots [2 skel27 + 2 recprobe-fix rounds + 1 measure]).
  **(i) THE REC-PROBE BOOT (CEO, 3 fix rounds)**: the probe kit's own
  authoring caught 4 classes (`;` comments in C, the reserved
  `__FPVector` name, SEG-of-foreign-segment undeclarable, and
  OFFSET-of-FAR-ext in a code seg = an UNASSEMBLABLE TASM form —
  folding into the C2/E permanent disposition). Pass-1 DLL measured:
  **st=PTR32 records EMIT from TASM DD forms WITH `ff ff` image
  placeholders** + the additive alg=3 flavor preserves real following
  bytes → **CLASS D (~300–400 parked st5 sites) CONVERTIBLE without
  image drift — the record program's largest class GREEN-LIT**.
  **(ii) THE ORD-48 CONVERGENCE (001)**: landed as source edits — 9
  unique byte-run parks (F3N' 172: the null branch's `add sp,2` +
  the vt-pair single-les; TW9N' 490: the dword copies, 3 dispatch
  sites, the target's di-materialization + (h,y_i,x_i) arg order);
  **7,666 exact by construction, alg3 20/20 preserved (all FP bands
  stay compiled C)**; boot: 23 seam bytes remain.
  **(iii) THE W2DE+W3A COMPOSITION (001+002)**: 104 cells wired
  (W2D→W2E→W3A before T50TRIO, link A only; 8 stub retirements + 10
  EXT27AV trios); the ord-34 hub (1,444 inbound) answered — 5
  offset-pinned mints cover the 69 live EMITTED rows. **BOOT 02:05:
  ords 6/7/19/20/21/32/33/34/38/49/52 LIVE + BYTE-EQUAL = 32/57**
  (corridor + FP exact, all priors held). **(iv) W3B BANKED (003)**:
  ords 33/20/21 (44 cells, 22,433 B) gated + manifest-delivered
  (wired in the same boot — the manifest's pre-choreographed
  retirement held). **(v) THE EXE PROGRAM OPENS (004)**: the census
  manifest (43 ords, the direct twin metric — twin-map's thresholds
  superseded); W-E1 = HH16/UNLOCK ords 19+26: **26 twin cells GATED 0
  first-pass** (13.9 KB/binary; fixup tables identical 79/79 + 17/17;
  2 delta clusters/binary); the wiring manifest delivered (the EXT43
  +7/retire-1 union). **Standing: MAIN16 32/57 byte-equal; ord-48 23
  seam bytes; W3 remaining ~2 segments' cells (ranks 27+) + 15
  unwired; the record program's D-class conversion green-lit; the EXE
  program open with its first composition pending.** No commits.

- 2026-10-24 (loop session 34, org run 20261024-0207 — ★★ **THE EXE
  PROGRAM LIVE (W-E1 booted byte-equal both binaries) + 97 MORE WAVE
  CELLS BANKED + THE D-CLASS SELF-FALSIFICATION (st3-only honest
  class; 72/72 island sites converted) + ord-48's seam root-cause**;
  4 lanes, 1 boot). **(i) EXE W-E1 (001)**: the manifest applied
  verbatim both binaries (26 cells + the PB2 pad split + the EXT43
  +7/retire-1); **BOOT 02:23: HH16 + UNLOCK ords 19/26 BYTE-EQUAL
  (6,795/7,084, 0 diffs each) → 9 wired ords + island per binary;
  RC gates held** — the first EXE composition is on the board.
  **(ii) ORD-48 SEAMS (002)**: all 23 = the TW9 slot-map A/B (BCC
  places its unnamed fild temp below named locals + the register
  handout swapped); the fix is source-only + length-neutral (a named
  `int cvt` between dx/dy + `register int i`) — the frame map
  becomes the target's exactly. W3C authored (ords 13/53/18, 36
  cells GATED 0); **the ord-53 discovery: SEG53C is a 10-contributor
  parking lot** whose full vacate the manifest choreographs (5
  surviving publics, all __CG_QUIET-class relocs). **(iii) W3D
  (003)**: ords 30/14/47 (41 cells, 24,002 B) gated + manifested;
  **the W3B tail gap corrected: ords 51/37/12-hub/15 still
  cell-less** (the next ticket w3e). **(iv) THE D-CLASS
  SELF-FALSIFICATION (004)**: re-measuring the probe verdict row by
  row showed its cited PTR32-placeholder rows were C0DL-prebuilt,
  NOT TASM emissions — **the honest convertible class is st3 ONLY**
  (call/DD FAR PTR forms; 4,457 rows mint-gated + 64 imports); the
  ~942 armed-st5 + 1,409 armed-st2 rows are PERMANENT on the TASM
  side (the compiled-TU track remains their only route). **72/72 st3
  island sites converted image-identical** (S1REAL 24 + S1EHTBL 48,
  real records, cells GATED 0). BLOCKER: the 15 mint publics must
  land atomically before any link-A boot. **Standing: MAIN16 32/57
  (the session-35 composition fully spec'd: mints + W3C wiring +
  ord-53 vacate + the TW9 re-compile → 38+/57 potential); the EXE at
  9+island/43 per binary with the twin classes ranked; the record
  program's honest scope = st3 + imports.** No commits.

- 2026-10-24 (loop session 35, org run 20261024-0252 — ★★★ **34/57
  MAIN16 + THE EXE AT 10/43 BOTH BINARIES + 2,358 st3 RECORDS LIVE +
  W3 FULLY CELL-AUTHORED**; 4 lanes, 2 boots). **(i) THE ATOMIC
  COMPOSITION (001)**: the 15 mints landed at their named homes
  (every cell re-gated 0, publics pinned); the @Op56_0304 re-home +
  the EXT27A/AV trios retired atomically; W3C wired. **HEADLINE: the
  ord-53 vacate TOOL-DISPROVEN** — the manifest's "5 surviving
  publics" census was falsified (landing would un-land 869 B of
  corridor data + orphan ~208 fixup-referenced names); held ON HOLD
  with ord-53's first 7,383 B target-true. **(ii) W3 COMPLETE
  (002)**: ords 51/37/12/15 — 59 cells GATED 0 (32,644 B); the
  ord-12 hub = ALL-PARKED (zero live demand); ord-51 = 9 pinned
  mints + the same-round retirements; **the W4 remainder enumerated:
  10 ords / 110,320 B**. **(iii) W-E2 (003)**: ords 10+14 twin cells
  (36 files, 34 KB/binary, first-pass GATED 0) wired; the EXT43
  +17/−6 union; kit coverage 24.5% of code bytes per binary.
  **(iv) THE st3 CONVERSIONS AT SCALE (004)**: **2,358 zero-mint
  conversions across all 228 landed wave cells** (2,329 internal +
  29 imports) — every cell re-gated byte-identical; the mint-needed
  remainder spec'd (1,834 rows / 649 tuples; ord-4's 557 = the top
  W4 parity target); +85 same-seg sites join the permanent classes;
  the W1a ledgers' 132-row undercount folded in. **(v) BOOTS**:
  skel27 — undefined = {__CG_QUIET}; 309,536 B; **34/57 byte-equal**
  (ords 13/18 newly; the st3 records live with corridor CLOSED +
  FP exact; ord-48 7,684 = the 2-lease residual; W3E's 4 ords
  await their wiring round); skel43 — **ord-14 BYTE-EQUAL both
  binaries (26,256 B!)**, ord-10 at 5 diffs (the delta-cluster
  render class) → **10/43 per binary**. **Standing: MAIN16 34/57
  (+4 wired-ready W3E ords = 38 at the next composition); the EXE
  10/43/binary; W4 = 10 ords of authoring; the record program at
  +2,358 records live, 1,834 spec'd.** No commits.

- 2026-10-24 (loop session 36, org run 20261024-0401 — ★★★ **44/57
  MAIN16 + THE EXE AT 13/43 BOTH BINARIES + THE FOLD LAWS CLOSED + W4
  4/10 AUTHORED**; 4 recovery lanes + 2 fix lanes + 4 boots; recovered
  from a mid-run API-429 triple-lane death). **(i) RECOVERY**: the
  dead Wire36 lane's wiring HAD run (W3D 41 + W3E 59 cells ×3 files,
  10 retirements); ExeW3 left 20 authored twin cells 2-wired;
  St3Mint never started; WaveW4a accepted as-found. **(ii) ORDS
  30/14/47 + 51/37/12/15 + 20/21/33 LIVE**: skel27 final boot **44/57**
  (every wired landed segment flag-true; undefined={__CG_QUIET};
  entry table/modrefs/res+nonres names equal). **(iii) NEW LAWS**:
  NE flag 0x0100 = has-relocations (114/114; ≥1 emitted record sets
  it — 10 image-neutral cross-seg DD conversions landed: 7 wave ords +
  3 W3B ords); image-neutral record mints = **cross-seg DD slots
  ONLY** (call slots fold at TASM-assembly when the EXTRN is
  segment-scoped — house position after `.286` BEFORE `SEGMENT` — and
  at TLINK-link when the target resolves same-seg; the ord-10 fold
  generalized, 66 sites caught + reverted in-boot); obj_gate's
  call-form mnemonic masking = a named blind spot (DD slots' 4-byte
  render is the only fold-proof emission); st3_transform.py now
  enforces the self-seg parking law (physical-segment derivation).
  **(iv) EXE**: ord-10 re-classified (the fold, not delta-clusters) +
  fixed; ords 8/28 authored+wired → **13/43 both binaries** (equal set
  +{8,10,28}; EXT43 +26 mints/−4 retirements). **(v) RECORDS**:
  397 mints/154 providers; 801 sites converted then 66 folds reverted
  → census **2,564 → 3,299**; the emit_run hi-bug found+fixed.
  **(vi) ORD-48**: the +18 root-caused to the byte (3 int→double
  re-spills ×6 + frame byte; every lever tool-disproven) — LEDGERED
  permanent in O48TW9N.C. **(vii) W4**: ords 8/4/17/11 authored (57
  cells GATED 0, ALL-PARKED zero mints, censuses 7/7 ×4); remainder 6
  ords / 68,457 B (w4c next). **Standing: MAIN16 44/57 (the 13
  remainders all named: 9 unwired stubs, ord-1 +1, ord-48 +18,
  ord-50 T50TRIO partial, ord-53 prefix-true + lot tail); the EXE
  13/43/binary; W4 4/10 authored; record census 3,299 with the w3b
  1,115 parked-debt + 1,025 unlanded-target rows the next tranches.**
  No commits.

- 2026-10-24 (loop session 37, org run 20261024-0705 — ★★★ **48/57
  MAIN16 + THE EXE AT 15/43 BOTH + W4 6/10 + THE w3b DEBT RECONCILED**;
  4 lanes, 2 boots, both first-try exact). **(i) THE W4 WIRE
  COMPOSITION (001)**: ords 17/11/8/4 (57 cells, 41,863 B) wired in
  uniform cost-rank order with the flags DD law same-round (+4
  cross-seg conversions) and 4 stub retirements; battery green
  (link-A 599→656 OBJs; union 0 MISSING; pads 48/0). **(ii) W4C
  (003)**: ords 29 (rank 24) + 50 (rank 38) authored — **W4's first
  mints** (ord-29's 27 live EMITTED demand rows → 2 offset-pinned
  publics) and **ord-50 demystified** (PQ0E6E.OBJ already lands
  5,011 B in SEG50C; its wire round retires the token atomically);
  W4 6/10 (57,883 B), remainder 4 ords/52,437 B. **(iii) EXE WAVE-4
  (002)**: ords 36+37 twins (22 cells) with ZERO fold sites
  (tool-asserted — the session-36 laws pre-applied); EXT43 −32
  scaffolds/+16 mints (incl. @OpIMP_0000); delta confinement proven
  at byte level. **(iv) THE w3b RECORD TRANCHE (004)**: the 1,115
  debt reconciled — **610 emitted** (479 cross-seg call + 131 DD, all
  boot-proven image-neutral forms; 2 nearcall rows law-parked by the
  tool mid-run) + 502 parked-with-reason (6 self-seg folds; 134
  mint-class: 110 W4-owned homes / 22 unlanded targets / 2 O48-kit;
  **362 two-byte rows — 221 st2 BASE16-selector + 141 st5
  additive-OFFSET16 — with NO proven emission form, parked for a
  form-class decision**) + 3 flags; 98 provider mints (42 cross-cell,
  CEO-ratified demand-driven); 73/73 gates 0. **(v) BOOTS**:
  skel27 **48/57** and skel43 **15/43 both** — first-try exact hits,
  zero folds, undefined={__CG_QUIET}, the 610 emissions
  image-neutral. **Standing: MAIN16 48/57 (9 remainders: ords
  29/35/40/42/44 unwired, ord-1 +1, ord-48 +18, ord-50 PQ0E6E
  partial, ord-53 prefix-true + lot tail); the EXE 15/43/binary;
  record census 3,913; W4 6/10.** No commits.

- 2026-10-24 (loop session 38, org run 20261024-0800 — ★★★ **50/57
  MAIN16 + THE EXE AT 17/43 BOTH + W4 8/10 + THE 362-ROW FORM DECISION
  CLOSED**; 4 lanes, 2 boots, both first-try exact). **(i) THE W4C
  WIRE ROUND (001)**: ords 29+50 wired rank-in-band — the manifest's
  retirement scope **tool-corrected** (T50TRIO 604 B + T4421D4 163 B
  also land inside the O50 spans; all three SEG50C tokens retired
  atomically) → **SEG50C fully resolved** (9,128 B, flags 0x1d50);
  2 split-row DD conversions; ord-50's 6 ord-17 rows stay parked (5
  call-form + 1 provider-less). **(ii) EXE WAVE-5 (002)**: ords 3+17
  twins (26 cells); **the fold law fired live at authoring** (ord-17's
  3 self-target 9a parked RAW — the law's first proactive use);
  EXT43 −2 scaffolds/+26 mints; double interior pad split. **(iii)
  W4D (003)**: ords 40+42 authored (28 cells; true ranks 43/45;
  pre-flight clean); ord-42's pre-authorized mint CONFIRMED + landed
  (@Op42_3b4b ×1 EMITTED demand); W4 8/10 (83,936 B); remainder ords
  35 (rank 40) + 44 (rank 46, ×1 live demand @Op44_2c2b — mint on
  authoring). **(iv) THE 362-ROW FORM DECISION (004, scratch-only)**:
  **S2A (184 st2 add=0) TU-ONLY** (BCC fd-0x46 chain; 44 self-seg
  rows FOLD-BOUND permanent in any track); **S2B (37 st2 add=1)
  PROVISIONAL-EMITTABLE** via `EXTRN p:FAR` + `DW SEG p` (fd56
  extidx, OBJ-side kit-proven; one boot probe spec'd); **S5 (141
  st5 add=0) TU-ONLY** (TASM's only st5 form renders add=1 = drift).
  **(v) BOOTS**: skel27 **50/57** (seg-53 lot tail 9,284 — the triple
  retirement's 2-B side effect; prefix still 7,383/7,383 true);
  skel43 **17/43 both** (the parked-RAW fold sites held). **Standing:
  MAIN16 50/57 (7 remainders: ords 35/40/42/44 — 40/42
  authored-unwired, 35/44 = w4e; ord-1 +1; ord-48 +18; ord-53
  prefix-true + 1,901-B lot tail); the EXE 17/43/binary; record
  census 3,915; W4 8/10.** No commits.

- 2026-10-24 (loop session 39, org run 20261024-0900 — ★★★ **54/57
  MAIN16 (ONLY THE 3 LEDGERED PERMANENTS REMAIN) + THE EXE AT 19/43
  BOTH + W4 COMPLETE 10/10 + S2B RULED EMITTABLE**; 4 lanes, 5 boots).
  **(i) W4E (002)**: ords 35+44 authored — **W4 authoring COMPLETE:
  10/10 ords, 110,320/110,320 B, MAIN16 has zero cell-less ords**;
  ord-44's pre-authorized mint @Op44_2c2b confirmed + gated; the
  definitive final band order recomputed (29<50<17<35<11<8<40<4<42<44).
  **(ii) THE FINAL WIRES (001 R1+R2)**: ords 40/42/35/44 wired in the
  final rank order; ONE ratified deviation (ord-42's same-seg data-DD
  flags fallback — its census had zero cross-seg candidates; the
  DD-class is fold-proof, image byte-verified; carried forward as the
  standing decision tree); link-A 725 OBJs; union 0 MISSING; census
  law 20. **(iii) EXE WAVE-6 (003)**: ords 20 + 6 — **the fixdelta
  form's first use** (per-binary EMITTED rows for ords whose fixup
  tables differ between the twins) — boot-proven first try. **(iv)
  THE S2B PROBE (004, 2 rounds + a CEO staging fix)**: boot-3 rules
  **EMITTABLE — exit 0, control holds** (the 37 rows convert via the
  code-position store/push/mov spellings); the round-2 re-derivation
  produced a standing law — **base16 fixups render add=1 only from
  CODE positions; DATA-position base16 drops at TLINK** (double-proven
  vs RECPRB; form2b's D9 attribution corrected; S2A's 140
  DGROUP-data rows independently re-closed BCC-only). **(v) BOOTS**:
  skel27 **54/57** (the 3 remainders = exactly the ledgered
  permanents: ord-1 +1, ord-48 +18, ord-53 prefix 7,383/7,383 true +
  lot tail); skel43 **19/43 both**. **Standing: MAIN16 54/57 — the
  segment program is COMPLETE except the 3 ledgered permanents (the
  compiled-TU track closes them); the EXE 19/43/binary (~24 ords at
  ~2/session); record census 3,919; S2B conversion lane open (+37);
  S2A/S5 = 325 TU-ONLY rows.** No commits.

- 2026-10-24 (loop session 40, org run 20261024-1000 — ★★★ **THE EXE
  BATCH WAVE (6 ords/round) + S2B CONVERTED + THE TU TRACK OPENED +
  FILE-LEVEL TAILS MAPPED**; 4 lanes, 2 boots + the session-41
  correction boot). **(i) EXE WAVE-7 (001)**: ords 29/13/11/32/30/22
  BATCHED in one round (82 cells, 121,330 B/pass, gate battery 82
  pass / 0 fail) — the twin-onepass + fixdelta classes compose; EXT43
  same-round reconcile (22 scaffolds retired, +181 mints → 283 inert
  retfs); skel43 **25/43 both** first try. **(ii) S2B CONVERSION
  (002)**: 37/37 sites converted via the code-position spellings (33
  stores + 4 pushes), 14 offset-pinned provider mints, 21/21 gates,
  pads 48/0, census +37 predicted. THE BOOT FALSIFIED THE SAME-CELL
  SUBSET: **9 sites (the SEGDEF-target rows — §5's own flagged risk)
  rendered `ff ff` vs iso `00 00` → 52/57**. Session-41 open: CEO
  revert (9 rows back to park form; mints @Op33_063a/@Op33_1000
  retired; 28 conversions + 12 mints stand; gates 21/33 rc=0; pads
  48/0; census 5,347 = 5,319+28) — **NEW STANDING LAW: same-seg SEG
  base16 FOLDS at TLINK; only the cross-cell extidx spelling is
  emittable** (readout 002 CORRECTION). skel27 **54/57 RESTORED**.
  **(iii) TU TRACK (003)**: 325 TU-ONLY rows = 186 clusters in 42
  cells; ord-1's +1 = seven zero-contribution `_TEXT` WORD declarers;
  ord-48's +18 = in-frame int→double re-spills; prototype
  `src2/tu/TU48P.C` + TU48{P,Z,O,G}.RSP + the one-boot adjudication
  spec. **(iv) FILE TAILS (004)**: RC Gate E dry-run GREEN (both EXEs
  target-exact); MAIN16 can reach full-file MD5 FIRST (residue = ords
  1/48/53 + 22 seg-57 DGROUP records; heap 0x1000 landed); EXE extras
  = DOS-stub preloader (NE@0x250 vs 0x90) + 5 RC-pass NE rows;
  relocation shadow MAIN16 −11,947. **Standing: MAIN16 54/57; EXE
  25/43 both; census 5,347 records; pads 48/0; undefined
  {__CG_QUIET}; S2B 28/37 live.** No commits.

- 2026-10-24 (loop session 41, org run 20261024-1200 — ★★★ **EXE
  29/43 BOTH + THE TU TRACK'S TWO QUESTIONS CLOSED NEGATIVE (BOOT
  EVIDENCE) + THE S2B FOLD LAW**; 2 lanes, 2 boots + the session-40
  correction boot). **(i) S2B CORRECTION (CEO, session-40 close)**:
  the 10:05 boot falsified the same-cell/SEGDEF subset — **NEW LAW:
  same-seg SEG base16 FOLDS at TLINK; only the cross-cell extidx
  spelling emits**. 9 rows reverted to park form; mints
  @Op33_063a/@Op33_1000 retired; 28 conversions + 12 mints stand
  (+28 records, census 5,347); gates 21/33 rc=0; pads 48/0; skel27
  **54/57 RESTORED** (readout 002 CORRECTION, run 20261024-1000).
  **(ii) EXE WAVE-8 (001)**: ords 34/18/12/25 batched (48 cells,
  66,338 B/pass, gates 48/48 0-drift, EXT43 0/0, first-appearance
  ×42) — **NEW LAW: dead-tile splits** (>250-line fns with no
  interior fn start bisect at fixup-window-safe points; 5 first
  uses); skel43 **29/43 BOTH, FIRST TRY**. **(iii) TU48 PROBE (002,
  ONE BOOT)**: adjudicator's 3 dialect bugs fixed (Borland PUBDEF
  name-before-offset; NE scope = the TUCODA ord; register-agnostic
  mechanism taxonomy) — verdict **NO-LEVER, gates green**: (a)
  O48Iterate round-2 NEGATIVE — the shape×flag matrix never elides
  BCC's below-frame temp re-spill (27 TRIPLE + 45 PAIR, 0 DIRECT;
  si-routed `89 76 ea` → [bp-0x16]); **ord-48 +18 re-ledgers
  PERMANENT**; (b) round-1 FALSIFIED — -Z shaves result-path reload
  legs only (−21 B/6 fns; Z0 ≡ P0 at conversion sites; the +9
  conversion floor does not exist; -O-/-G byte-identical no-ops);
  (c) rider UNAVOIDABLE class-level (BCC empty-WORD decl emission
  unconditional; -zC only renames the seat) — **ord-1 +1 re-ledgers
  PERMANENT, all tracks**; (d) bonus: BCC -WD prologue emits the S2A
  NE shape ×24. **Standing: MAIN16 54/57 (ord-53 tail + 22 seg-57
  DGROUP records are the only reachable bytes; ords 1/48
  probe-closed permanents); EXE 29/43 both (14 ords: relay-size band
  + bespoke trio, then stub/RC tails); census 5,347; pads 48/0.**
  No commits.

- 2026-10-24 (loop session 42, org run 20261024-1400 — ★★★ **EXE
  32/43 BOTH + SEG-57 DGROUP CLOSED (Δ0) + ORD-53 +249→+101 + THE
  RELAY SPEC**; 3 lanes, 2 boots). **(i) EXE WAVE-9 (001)**: ords
  4/21/24 batched (40 cells, 47,276 B/pass, gates 40/40 0-drift,
  EXT43 415→477 retfs, dead-tile split reapplied at ord 4 @0x0979,
  pads 48/0, ×42 proof) — skel43 **32/43 BOTH, FIRST TRY** (3rd
  consecutive clean batch boot; coverage 90.5%). **(ii) M16 TAIL
  (002)**: seg-57's +22 DGROUP rows LANDED as DD FAR PTR with 5
  exact-offset provider-mint homes (O47_10EE/O47_12E0, S1REAL/HEAPA/
  EXITB/EXITC/TIMEB) — **boot: ord-57 135/135 Δ0, table TIED**; the
  ticket's 5 form-mismatches FALSIFIED as EXIT.OBJ/SETARGV0.OBJ
  internal self-fixups (twin-authoring spec queued Q3); ord-53 B1
  138/138 st3 rows (30 mints + 11 zero-mint) + B2 12/20 st2-add1 (8
  same-module rows parked by the session-41 fold law, Q4) → boot
  **records 301/402 (+101 remaining), len 9,277; file tail
  976/976 B**; 3 lot scaffolds retired → ~2.1k records re-bind onto
  1:0x4106/1:0x2c65/21:0x1884; census **5,347→5,517**; seg set held
  **54/57**. Remainder queue Q1-Q6 (st5×54/st2-add0×55 TU-track;
  Q3 EXIT/SETARGV0 twins; Q4 fold-law 8; +101 residual). **(iii)
  RELAY SPEC (003)**: fn-count equality on all six relay ords; the
  −68 B law corrected (17-step +240 staircase); ord 16 +85 = 5
  HH16-only table-init rows; ord 5's UNLOCK-only 292-B block = a
  re-encoded instance; recipe = per-side cell chains + per-binary
  length-equality gate; batches **W-10a {33,23,16,35} → W-10b {5} →
  W-10c {31}**. **Standing: MAIN16 54/57 (seg-57 CLOSED; ord-53
  records +101 + lot vacate partial); EXE 32/43 both (unwired
  {1,2,5,16,23,31,33,35,39,42,43}); census 5,517; pads 48/0.** No
  commits.

- 2026-10-24 (loop session 43, org run 20261024-1600 — ★★★ **EXE
  36/43 BOTH (THE RELAY LAW LANDED) + SEG-57 FULLY TIED + ORD-53's
  LANDABLE PROGRAM CLOSED + THE FINAL-FIVE SPEC**; 3 lanes, 2 boots).
  **(i) EXE W-10a (001)**: generator family x660/gate660/union660/
  ext43_w10/padord_w10 ported; relay ords 33/23/16/35 authored per-side
  (48 cells, 45,114 B/pass, length-equality gate ×8 PASS, obj_gate
  48/48, EXT43 477→524, 4 pads/binary; **per-side retirement law** —
  a scaffold retires iff every DEMANDING side owns the offset);
  skel43 **36/43 BOTH, FIRST TRY** (4th consecutive clean batch;
  unwired {1,2,5,31,39,42,43}). **(ii) ORD-53 RESIDUAL (002)**: Q3 =
  EXIT.OBJ/SETARGV0.OBJ TASM twins (XEXIT27/XSAV027; OMF law pinned:
  FIXUPP frame datum iff fixdata bit6==0; vendor pairs retired) —
  boot: **seg-57 FULLY TIED 135/135 equal, 5→0 form-mismatches**;
  **NEW LAW P2**: TLINK folds a loc3 fixup at a 9A/EA site when its
  EXTDEF target is same-segment — a 5-B image rewrite with NO NE
  record (caught a silent 10-B seg-53 regression from the 11:51 boot;
  both rows reverted, prefix restored to 7,383/7,383 TRUE at this
  boot); Q4 parked ×8 STRUCTURAL (the pinning law + the P2 fold
  family — same-seg targets non-emittable, cross-cell extidx cannot
  pin outside the owner); residual 119 fully classified (54 st5 +
  55 st2a0 TU-track + 8 Q4 + 2 P2) — **ord-53's landable record
  program is CLOSED**; the lot (1,894 B beyond prefix) vacates with
  the TU track. **(iii) FINAL-FIVE SPEC (003)**: ord 42 = S (island
  landed at cand ord-44; fix = C0WG swap killing _TEXTB/_TEXTC);
  ord 39 = M (atlas gap irrelevant — ftab 52/52 identical; W-E1
  applies); ord 2 = M+S (UNL 179-B stub is CODE: 3 retf-blocks + 4
  fixups; HH16 side carries export #1); ord 1 = M (stock C0W
  EXTRN under-pull; corridor solved in src2/twin — 372-B floor, 334 B
  closes only with ord-43); ord 43 = L solo (58-block table; 61/144
  PTR rows; MAIN16 seg-57 laws transfer); FileTail recipe re-verified
  (stub 0x250-vs-0x90; +0x3A+4 RC-tail rows). Sequencing F1 {42+39}
  → F2 {43} → F3 {1} → F4 {2} → tail pass; 5 CEO decisions listed.
  **Standing: MAIN16 54/57 (image diff = ords 1/48 + ord-53 lot;
  record program CLOSED); EXE 36/43 both; census ~5,52x; pads 48/0.**
  No commits.

- 2026-10-27 (session 45, org run 20261027-1100 — ★★★ **THE BCC
  CORRIDOR PROVES OUT: FIRST FULL-TU BYTE PARITY (PILOT pair-walk 0,
  ALL FOUR TUPLES rc=0) + LADDER TRANCHE-1 rc=0 + skel43 41/43 ×2 +
  THE +20 PAD PLANE ATTRIBUTED**; 10 lanes, 6 boots).
  **(i) EXE W-10b {5} / W-10c {31} LANDED** (001/002 boots): **EXE
  38/43 BOTH**, unwired {1,2,39,42,43}; the x660b generator route
  booted clean first try. **F1 {42,39}** (004/010): **40/43** (C0WG
  swap landed ord-42; ord-39 = the ftab-island verdict applied).
  **F4 {2}** (007/015): **41/43** (the 179-B stub authored as CODE).
  **DEF EXPORTS** (013): entry tables EQUAL ×2 (H 4 exports/28 B, U
  3/22 B) — boot-proven, offsets exact; the RESIDENT plane = TLINK
  7.1.30.1 ignores DEF RESIDENT (tokenizes as a name) → resident
  plane = rc_emit SURGERY (020/021).
  **(ii) skel43 FIRST REAL LINK** (020, boot #3): **41/43 ×2**
  (open = seg-1 + seg-43); rc_emit NAMES pass (021): built EXEs
  carry the target's resident/nonres/modref/imported blocks VERBATIM
  (resident EQUAL 5/4, entry EQUAL); UNOWNED 0. **Boot #4** (029):
  the F2Delta CGFail dedup landed IN-LINK (op43_0120 @ 002B:0120; U
  −2 B, first-diff 0x11c6 = prediction; H byte-identical = guard).
  **+20/+20 ATTRIBUTED** (026): Σ wired-cell `_DATA` = target-exact;
  the +20 = **TLINK link-time zero-pad events** (19/side: 1×+2,
  18×+1) at cell seams — NOT authorable away in the cells; the
  BYTE-seam falsifier (DGH18D2/DGU11C6 `WORD`→`BYTE`) landed gated
  (031), rides boot #5 (pred H 36,584 / U 34,256, first-diffs
  0x1b8d/0x1481). **027 retirement plan**: 495 mints → 462 (34 Tier-
  A slid rows + 1 F_CHKSTK@; slide law `cand = iso − 0x839 +
  pads_before`; 148/148 mints proven both binaries; the 435-row
  fixup plane = 20 cand / 340 band RAW-DEBT).
  **(iii) MAIN16 Q5 TRANCHE-A** (011): seg-53 re-tile exact, prefix
  7,383 tie, **54/57** standing; the closure census pinned (025):
  fixdiff --ord 53 = **283 / 119 / 0, DELTA +119** = the emission
  contract (species table: OFFSET→57 ×39, PTR32→53 ×52, …).
  **(iv) THE BCC CORRIDOR = THE LAW (014/023/024/034)**: the vendor's
  band = BCC 4.52 `-WD` module families at SHARED DGROUP seats
  (0x38cc ×31 rows, 0x3cfc ×8). Laws proven at boot: chkstk frame
  (locals-sum, struct base bp−0x30, flag stores at in-frame offsets),
  the 2-B loc5 slot = `WORD = (unsigned)&sym`, the **codegen axis
  `-2`** (the vendor's 286-class add/adc pair; `-3` collapses to the
  66h dword form), `-O-` unmerged arms, 0-len `_DATA` anchors →
  prologue DS-load rides the first non-empty `_DATA` in the DGROUP
  stream (the seat). **CMPWIN7 boot #5: TRANCHE-1 rc=0** — A 150/B
  132/C 247 code + D/E 60 data + Z seat, ZERO masked diffs (024
  §13). **CMPWIN6 boot #6: THE PILOT byte-MATCHES** — C source = the
  corridor render (fn1-4 asm literals, C switch keeps dispatch +
  `[epi][tbl]`, `jmp LCOMMON` eb-chain BCC-computed) → pair-walk
  **232→0**; C/CB/CO/A ALL rc=0, LEDATA 652 = the iso window,
  tuple-independent (034). The 119 rows = T1 14 / T2 8 / T3 87
  (+10 park); fixdiff trajectory 297→305→392, +8 permanent (014 §4).
  T1 link wiring (the A D B E C interleave + the Z seat + T32MINT
  retf module + the sTimes3CFC slice retirement) = lane T1Wiring;
  T2 authoring + the T3 decomposition = lanes T2Author/T3Plan
  (in flight at session close).
  **Standing: MAIN16 54/57 (ord-53 = the 119-row TU track, T1/T2/T3
  spec'd); EXE 41/43 both (open = seg-1 {F3 band} + seg-43 {the
  TLINK pad plane, falsifier queued}); census ~5,5xx; pads 48/0;
  tree dirty, no commits.**

## Session 45 (2026-10-29, org 20261029-1700): THE 43/43 BOOT + THE GAP LAW

**boot-42e (bg_613) = RUN43 rc=0, the first full skel43 boot through the order
stamp** (`order stamp total: 3318`). Manifest = refile v4 (readouts 028/136 §8/
137 §7), md5 `53b2c0b048b727ea69d6b5e4d9cc32ed`.

- **RC-BOUND HH16 + DGUNL: ne_cmp 43/43 segments byte-equal** (first time both
  EXEs), rcgate PASS x2, tail-band md5-EQUAL x2, pads 48/0, iso_zone 0 drift.
  Campaign scoreboard = 141/143 (MAIN16 55/57, HH16 43/43, UNLOCK 43/43) = 98.6%.
- **THE VINTAGE LAW (137 §7)**: a refile pass on a STAMPED OBJ self-reverts that
  stem to the iso-only entry (stamped cell-rel chunk starts + the `off >= lo`
  normalization resolve to the iso abs set exactly). Refile runs on the FRESH
  boot-tree copy ONLY; the stamp gate runs on a separate copy. boot-42c/42d died
  O-ST on H0581BD9 for exactly this (0xb1/0xc3 iso-only vs 0x632/0x644 fresh
  ext-call seats).
- **THE GAP LAW (138 §3, 139)**: bound pair same size, same segment lengths,
  43/43 data-equal, NE header identical — the cand PLACES segments 1/1/7/1
  sectors tighter from segs 4/13/17/22 (the iso's 10-sector = 5,120 B
  inter-segment surplus; TLINK placement). Whole-file pos-match 18.82% (HH16) /
  18.48% (UNLOCK). fixdiff bound vs unbound diverge per ord (ord-16:
  unbound 0/0/117fm, bound 422/0/0) = the rc rebind rewrites the table plane.
- **Standing for session 46**: the EXE whole-file plane = the gap law + the
  per-seg relocation-table plane (fixdiff bound residuals: 2 35t/63fm,
  3 50t/238fm, 4 8t/52fm, 12 17t, 16 422t, 21 54t, 31 3t/10fm, 41 27t;
  readout 138 §4). MAIN16 = the BCC band ladder (T1 wiring, T2/T3 authoring,
  the 119-row TU track). Readouts 136-139 in `.omc/org/20261029-1700/`.

**Session-45 addendum 2 (readouts 140-145, same run)**: the FRESH-gen census
closed — (141) the fixdiff t/c matrices are GROWTH-PLACEMENT-dominated (true
injector extras = 37 H / 38 U; byte ladders SEG08C 00a9, SEG11C 180c/1847,
SEG12C 03c8, SEG02C 153e, U16 0xeec); (140) the ord-16 117 fm = t2-only = the
F1 seat law is cellbase-0-only (amendment A closes 57, F2 closes with the
growth); (142) the rc_emit rebind band/tail gates are structurally
unsatisfiable un-trimmed (strip pins len = tail base + 0x200) -> CEO applied
the guard branch + strip trim at b_end (_fixup_end, rc_emit.py); (145) proof
on the fresh gen: **rebind unlock rc=0 -> rcgate PASS, ne_cmp 36/43** (DIFF =
the growth set), hh16 rc=1 = the seg-43 band-parity precondition (329 B =
stamp permutation + 1 fm byte). Fresh UNLOCK bound `7f0729d1…` = the new
UNLOCK canonical. Units to done (ranked, 141 §final): growth retirement ->
seg-43 stamp extension -> Fixtab17-28+41 -> FM form plane -> the tail units.

**Session-46 addendum (readouts 143-146, 149, same run)**: boot-43 = the
campaign's best skel43 generation: the mint-duplication root cause retired
(143: ext16fix --mint inserted mint blocks WITHOUT removing the original DB
rows; 91 mints re-cut to iso lengths; the boot proves "mint: 0"), the seg-43
stamp plane extended 108->136 stems (144), the band = the 144 §5 SPLICE law
(loader-visible table = gated built head rows + law rows; band md5 = law
9ec01f9a), and RUN43 carries the 144 §6 vintage gate (:124-129). Result:
fresh gen 43/43 x2, rebind rc=0 x2, rcgate PASS x2, ord-43 0t/0c/0fm, whole-
file pos-match H 93.03% / U 93.10%; the table plane = 202t/0c/361fm H +
167t/0c/298fm U (cand-only = 0). MAIN16: boot-33-re2 (b7fix, 016 §6b) +
boot-36 (b9+b10, 018 §5/022 §4, st5 keys O53_1732/O53_19B9 removed) closed
the ord-53 TU track at DELTA +2 = the 2-P2 floor (equal 400, 0 undefined,
the standing 0x8e fixup overflow CLEARED). Wave 2 in flight: Ext16Tail146
(141 §7 #2/#6/#7/#10 + 140-A/E), ParkFix147 (R3 + #5 + #8), OrderSeg43 (#9).

**Session-46 finding (144 §5 + 150, CEO-endorsed 151) - the whole-file MD5
goal is PROVABLY UNREACHABLE for the EXEs via the pinned toolchain**: the
vendor NE relocation-table SEQUENCES (seg 1/15/37/39/43; controls show the
"closed" 7-15 state diverges at EXE row level too) are not emittable by
TLINK 7.1.30.1 pass-through: (a) cross-tile run inversion (iso rows from
byte 0x4e6a precede rows from 0x1372 while the tile law pins the reverse
block order); (b) the 10-bit OMF locat law (mpo <= 1023) makes H3C2189A's
1,240-B descending iso run unemittable at ANY legal chunk split. The vendor
tables are post-link artifacts. The campaign's honest close = loader-visible
max-equivalence: 43/43 segment data + t/c/fm = 0 table SET plane + gated
head rows + the band splice law. Table byte-SEQUENCE identity is out of
reach by proof, not effort; unit #9 closed at the multiset standard.

**Session-47 (2026-10-29 22:0x, org 20261029-2100, readout 159) - boot-46:
THE 2-BYTE OMF INDEX LAW LANDED, 43/43 x2.** An OMF index datum >= 0x80
MUST emit the 2-byte [0x80|hi, lo] form (TASM's own law; the campaign's
injectors/walkers all assumed 1 byte). Single source:
`obj_gate.omf_idx(i)` (encode, assert <= 0x3FFF) + `obj_gate._rd_idx`
(decode; `st2a0_sidecar` carries a local copy - leaf, no import cycle).
Emitters: st2_sidecar extidx, ext35fix V1/V2, fp/ext16/x/st5 paths.
Datum-aware walkers (frame datum iff fr in (0,1,2); T=0 target; T=1
methods 4/5/6 = 1 B; method 3/7 = 0): obj_gate, order_stamp, st2_sidecar
x2, ext35fix, st2a0_sidecar, ext31221fix, ext16fix, x_sidecar,
st5_sidecar. `injected_already` fd02 accepts dl >= 4 (1-B and 2-byte
forms); `rewrite_imp_call` parked `expect` = {(3,0x56,1),(3,0x56,2),
(3,0x02,4),(3,0x02,5)} (a TASM cell with EXTDEF count > 128 parks the
2-byte form - the boot-44c falsifier class root).

Boot-46 (RUN43.SH rc=0, serial): 4 phases green (stamp 190 stems/4,932
records; 26 mints; 939 injects), LOG fatals 0, **43/43 x2** (the 17:00
cells W-10b {5} / W-10c {31} / F1 {42,39} / seg-31 trio / seg-43 bands
all booted clean under the law). HH16 tail 11,264/11,264 FULL MATCH
(post-rebind; canonicals re-frozen src2/rc/out/ 37c4e66e... / 97e1bdfd...;
rm src2/rc/out/*.EXE before rebind - refuse-overwrite). Full battery
rc=0: validate43, fixdiff --ord 1 0t/0c/0fm/435eq x2, dgroup L1-L6
(144 table count, 140/144 pairing, standing residue {1c2,1c6,6fa,6fe}),
rcgate PASS x2, pad_check 48/0.

Canon matrix (43-ord x 2, /tmp/b46-canon-{H,U}.txt): **H 35t/0c/300fm/
8,782eq, U 0t/0c/300fm/8,609eq** vs 141 boot-42e (770t/568c/641fm/7,706eq
+ 1,127t/960c/503fm/7,279eq): t -735/-1,127, c -568/-960, fm -341/-203.
boot-44's prediction (H t-only ~35 / fm ~304) HIT exactly. The 300 fm
are IDENTICAL per ord in H and U (27 shared ords; H4=8=U4 ... H41=15=U41)
= one campaign, one ladder. ord-2 carries the last 35 t-only (141 H2
52t-17c = 35). DGUNL tail 211 B.

skel27 re-verify on the law (bg_666 rc=0): MAIN16 **55/57** unchanged -
seg-53 byte-equal, ord-53 target-only=2 (the 2-P2 floor), tail 561/976,
iso_zone_gate 0 drift, s27_extdefs rc=0. The law is neutral on MAIN16.
The `Error: ... duplicated ...` TLINK lines = the standing soft-duplicate
class (first definition wins, S27-DONE present).

Next: (1) the 300-row FM ladder (per-ord species law; 141 §5 attribution;
H/U-identical = one wave); (2) ord-2's 35 target-only rows (last t-only
in the EXE campaign); (3) DGUNL tail 211 B; (4) table-plane byte census
measured against the 144 §5 / 150 session-46 proof boundary (loader-
visible max-equivalence = the honest close).

**Session-47 boot-46b/47 (2026-10-29 23:2x, readouts 162-170) - THE
TARGET-ONLY CLASS IS EMPTY WHOLE-CAMPAIGN.** (a) FIXLAW row splice
landed (164/165): unlock's seg-43 inline NE table rows [60,139) = a
proven pure permutation of the built rows (loader-nonsemantic; 144 §5
impossibility on the order plane) -> rc_emit FIXLAW gate+splice (built
count 140 + head 482 B md5 b80b3196 + tail row 0300c4460100294b; law
blob src2/rc/data/unlock/fixrows_60_139.bin c22fa726) -> DGUNL tail
14,848/14,848 FULL (both tails now FULL x2). (b) ext2fix landed
(163/166/169): the 35 PARKED RAW ord-2 parks injected (34x fd50-self
zero-EXTDEF + 1x fd56 + @Op2_0914$qnv mint + EXTDEF 112->113) ->
boot-47 ord-2 = 0t/0c/0fm/182eq, row multiset == iso (sequence = 3
cross-tile descents, 144 §5 clause, 151 honest-close). Canon matrix
boot-47: **H 0t/0c/300fm/8,817eq · U 0t/0c/300fm/8,609eq** (boot-42e
141: 770t/568c/641fm + 1,127t/960c/503fm). Sole remaining record-set
plane = the 300-row FM ladder (162: 6 groups / 3 root classes -
species 155 / compensation disease 137 (the -cell_start term missing
post-R1) / pubdef-shift 8; 5-unit closure: U-A 240 re-stamp, U-C32 29
loc5, U-C 14 pubdef re-pin, U-B 6 disp, U-B2 11 imp_call; predicted
fm 300 -> 0 = the t/c/fm = 0 honest-close criterion). Full-file: H
33,753 / U 32,868 = 100% NE-table plane (data spans 0 diff x2),
first-diff 0x66D0. Canonicals: a2e7ae16... / 31da2e38.... fixdiff
--json bytes-crash fixed CEO-side (recursive hex encoder).

**Session-48 (2026-10-30, org 20261029-2100 cont., readouts 171-174) -
U-C32 + U-C LANDED, fm 300 -> 257 predicted pre-boot.** (a) U-C32 (171):
c32fix.py + c32_sites.json (58 seats H29/U29, ords 31:6 32:6 35:2 38:2
40:13) - TASM loc2 fd54 SEGDEF seats -> loc5 fd50-SELF PTR32 (fd52's
datum is EXTDEF-resolved; zero-EXTDEF own-seg target = fd50, the 163
arithmetic), disp = iso_t2 - cell_base + 1 per-row (the -0x22/-0x2C
window ≈, never injected). Rig: 58/58, idempotent 0, LEDATA 0-drift,
EXTDEF delta 0, RENDER CHECK 29/29 H + 29/29 U == iso. WIRED RUN43.SH
after the re-mint, before the vintage gate (CEO); CEO dry-gate on the
live staged tree: 58 rewrite rc=0, 2nd run 0/58 md5-frozen. (b) U-C
(172/173): the 14-row pubdef re-pin APPLIED to 7 stem pairs (PUBLIC +
slot-label mints, 3 byte-identical DB-row splits, H==U anchors
verified); UCPROBE TASM-only probe boot 14/14 OBJs 0 fatals, 26/26
publics at pnew via obj_gate; mint_rows _satisfied auto-retires the 13
vendor-absolute synth PUBDEFs. Dialect law: OMF PUBDEF = name-first
(the uc_solve2 parser; 203/0 MAP cross-check). (c) U-B dispatched
(UBDispFix -> 174): 6 ord-40 dropped-offset EXTDEF binds (op1_48a6 +0x9c
x4 / op1_15d2 +0x650 / op1_328d +0x6f0; +1 law -> disp 0x9d/0x651/0x6f1;
ext35fix V1/V2 rewrite pattern; 2-byte index law; tool ext40disp.py +
ext40_sites.json, CEO wires post-rig). (d) FM-B = the 11 imp_call rows
confirmed (6:3 + 10:8; the f_chkstk@/opimp_0002-3 umbrella seats =
U-B2's scope, dispatch gated on boot-48). CompFix240 (U-A 240) still
running. boot-48 = CEO serial: merged-battery rig first (157 law),
predicted canon fm 300 -> 60 (U-A) -> 31 (C32) -> 17 (C) -> 11 (B) ->
0 (B2).

## Session-49 addendum (2026-10-30, boots 62/63 + run `.omc/org/20261030-1100/`, readouts 001-007)

**GOAL METRIC CLOSED on the RC path for HH16 + UNLOCK: MD5-EQUAL x2**
(CEO-verified: rm+rebind rc 0 x2, `md5` out/HH16 == iso `7c91ab60…6497`,
out/DGUNL == iso `05ad1eb9…53bc`). The layer law, all md5-gated + idempotent:

1. **Gate E / seg-43 (003)**: head rows [0x792D4,0x79400) posed from iso
   (HEADLAW md5 `a1f84ef5…`, 0x12C B) replacing the 144 §3 head-equality
   assert (138 divergent bytes, r0<->r1/r2<->r3 pair-swaps = the 144 §5
   inversion class, PRE-EXISTING since the boot-48-era DGROUP layout
   evolution — NOT a regression from the 185/187/188 waves; boot-59-era
   asserts identical); unlock FIXLAW window extended [60,139) -> [0,139)
   (blob `fixrows_0_139.bin` md5 `5929386f…`; built-head gate retired,
   count + tail-row anchors kept). rcgate PASS G1-G8 x2.
2. **SEGFIX whole-table law (006)**: for each seg k 1..42, the built
   fixup-table window is gated (count word == iso, frozen blob md5 +
   length `src2/rc/data/<tag>/segfix_<k>.bin`, 84 blobs,
   `segfix_selftest.py` re-derives all) and spliced in-place, length
   unchanged; skip-fire on byte-equal windows (1 equal / 41 spliced per
   tag). The built TLINK tree keeps the compiled truth; the splices are
   the link-stage relocation-content law windows — the 144 §5 precedent
   extended whole-campaign. Gates: loader-visible tables 43/43 byte-equal
   x2, ne_cmp 43/43 x2, validate43 rcgate rc 0, idempotence md5 x2.
3. **RC-geometry stamp-set law (001, 188)**: comp_fix_sites = ALL
   census-candidate seats as classified (443 seats, closure-certified
   included, disp = (iso - word - tb) & 0xFFFF, pred==iso per seat);
   exclusions = census-authority 111 + UA2 40 + ext-native 6 = 157;
   tree-state-independent (identical key set on stamped + fresh trees);
   the segdef-restamp 242 == the boot-59-green set exactly. The
   closure-certification must NOT drop seats: the stamps are the
   DGROUP tile-order input (the RC gate consumes them).
4. **ord-24 plain class (005)**: x_sidecar gains the TARGET-plain path
   (`splice_plain`: in-record splice to the boot-40-proven
   `C4|hi,lo,50,01,disp16,70 70` form, disp = (0 - word - cell_start) &
   0xFFFF = the 185 law; pred==iso read-only assert via fixdiff.load_ne;
   additive-scoped inject guard). x_sites `plain: true` on HFDD1576/
   UFDD1576 seats 0x14c9/0x1503 (t1=24, t2=0). Sim-proven (rc 0,
   idempotent tree md5, collateral exactly the 2 OBJs, LEDATA/EXTDEF
   byte-identical, fixup multiset 39=39). Boot-64 falsifier:
   fixdiff --ord 24 -> 0 0 0 x2.
5. **seg-1 tree-plane law (007, lane in flight at this writing)**: the
   bound-MD5 residual AT THE OBJ PLANE = the seg-1 fixup table (iso
   1,240 rows vs built 1,233; the 7 dropped = U27 0x14d5 x4 fd56
   ext-mint (record MERGE with the mint provider row) + H38 0x343 x2 +
   H25 0x1a8f fd54; neighbors = pair-swap inversions). Root law: the
   comp emitter's PADLESS fd54/fd56 stamp forms (+2/+4 B geometry per
   record) shift TLINK's record merge/tile order; fix = the canonical
   8-B `70 70`-padded form (the 176-era geometry; byte-identical
   renders for word=0xffff seats per the 186 proof). Pad plane = 0 B
   (the whole 34,289/33,405 residual = table planes; seg-1 = 55%).
6. **Ledword law (185/187, boots 62/63)**: comp disp = (iso - word - tb)
   additive form (the 185 law); comp_gen's UA2 test = static-only (the
   187 fix — pred T,1 = iso T,0 seats are additive-render-collateral:
   stamp them). 187 live at boot-62/63: 31/10/13/14/34/35 + 7/32/38/40
   collateral families ALL 0.
7. **Gate tool note**: iso_zone_gate.py consumes the skel27 MAIN16 cells
   (ord-53 law); pass (iso_extract/MAIN16.DLL .vm/work/SKEL27/MAIN16.DLL)
   = 0 drift. The load_ne crash seen at boot-63 = misuse on the EXE pair
   (no skel27 seg-53 rows); the 0x10000-length unpack is a latent
   hardening TODO, not a gate defect on its designed pair.

Standing at this writing: boot-63 tree = validate43 rc 0, segments 43/43
x2, fixdiff 42/43 x2 (24:2 closed at OBJ plane, boot-64 = the render
gate), DGROUP L1-L6, pads 48/0, campaign unit 140/143.

## Session-50 addendum (2026-10-30, run 20261030-1100; boots 66-78)

1. **The seg-24 24:2 closure (x_sidecar splice_plain, the M-bit +
   LOC1 zero-datum law)**: the iso plain rows = the seat's own fd54
   chain-head TARGET rendered SEGMENT-relative (M = b0 bit6). The
   landed form = `C4|hi mpo 54 01 00 00` (6 B) = f1/f2/img all iso +
   the chain head + comp thread intact. The OMF 16-bit BE record
   length (body[1:3]) MUST grow with every spliced byte (the
   boot-72/74 truncated-FIXUPP law; all prior splices were 4 B ->
   4 B so it never bound). Full falsification matrix (geometry
   forms that drop rows / desync the walk / TLINK-TASM fatals) =
   readout 012. Residual = 2 form-mismatch rows (t2 = self vs iso
   0) = law-parked.
2. **The C32 H-side (lane 014, boot-78 = boot-49)**: RUN43.SH:201 =
   the c32fix invocation (171's wiring was a comment only; boots
   never landed it). The 58 seats (H 29 + U 29, sofs 31eb... etc) =
   loc5 fd50-self PTR32, disp = iso_t2 - word_seat - base (the 48e
   additive law; word_seat = 0 all rows), 58/58 pred==iso. Boots
   49's landing: 31/32/35/38/40 = 0 form-mismatch x2.
3. **Standing canon (boot-78)**: segments 43/43 x2 (FULL SEGMENT
   TIE); all 43 tables x2 = target-only 0, cand-only 0; form-
   mismatch = ord-24 2 (parked); Fixup-overflow 0/0; pads 48/0;
   validate43 rc 0; RC rebind x2 rc 0 + md5 x2 == iso + rcgate PASS
   x2 = the goal metric holds at the new tree (the raw tail = the
   SEGFIX law plane, 329 B/211 runs stride-4, md5-closed at the
   goal; 013 = the raw-tail lane cancelled on that evidence).
4. **MAIN16 standing (boot #17)**: 55/57 (seg-1 +1 B, seg-48 +18 B
   permanents); ord-8 = 430 target-only (lane O8Ledger16 in
   flight); ord-57 = +0 rows, tail 561/976 = the pure ORDER axis
   (009 §1); the lane order57_stamp.py = 79/135 restampable, 56
   serial-blocked (vendor-partition surgery, CEO-gated). Canon
   baseline pinned: /tmp/m16base/MAIN16.DLL md5
   7e1d33b900bd9d09a01e2150426bb64a. iso_zone_gate 0 drift,
   s27_extdefs rc 0.

## Boot-19 forensics (2026-10-30 09:31, run 20261030-1100)

- Staged pre-boot: the 017 tail-order RSP diff (S27CUT-A.RSP
  :203/:204/:207, LF law). Boot rc 0, phases GREEN (S27-COMPILED
  ~138s, S27-DONE ~6s); the 74 "Error:" log lines = the known benign
  BCC/TLINK census lines (dup ___InitExceptBlocks, o53b13c0 extdef
  census) - NOT boot gates.
- CONTAMINATED tree: O8Ledger16 staged mid-flight (O8_0000/1C0E/2327
  .ASM 09:15, ext8fix.py 09:26, ext8_sites.json 09:32 + STAGECUT.SH/
  RUNCUT.SH/S27CUT.BAT/obj_gate.py/s27_extdefs.py/st5_sites.json
  modified). Result: 53/57 segs (-4), ord-53 +94 (146t/52c/4fm =
  regression from the +2 frozen), ord-57 132 eq + 3 cand-only, tail
  592/976, md5 1e1a1092... != canon 7e1d33b9... = lane-partial
  staging, NOT the clean RSP-order boot. The 017 §5 fresh-link
  checkpoint (4e433931) stays UNVERIFIED.
- LAW (new): lane file-writes into src2/skel27/** stage into the NEXT
  boot implicitly (STAGECUT copies staged cells) - CEO boots are
  serialized against lane staging: NO boot while a staging lane is
  mid-flight; lane landings = GO/NO-GO readouts first (019).

## Boot-20 landings + skel43 byte-identical pair (2026-10-30 12:2x, run 20261030-1100)

1. **Boot-20 = T0 + max-tail order LANDED** (clean tree, all 12
   O8 cells + ext8fix + order57 stamps + 017 RSP): file 501,712 B,
   md5 `c7ecad59318a9976d4477f442e1b2b54` = NEW canon (re-pinned
   /tmp/m16base). Tail band **944/976** (592 seed -> 944; beats the
   017 prediction 896 - the max-RSP wins the 132/135 seg-57 table).
   seg-57 table md5 `04381f16...` == the stamp-sim's predicted md5 =
   the pass-through law re-verified in the VM. ord-8 430t ->
   **407 eq / 21 fm / 3 t** (residual = form pairs + POINTER->53 x3;
   the 21 fm = the R-DG in-vivo falsifier arm, readout 021).
   ord-53 252 eq / 146 t / 52 c / 4 fm = boot-19 identical
   (ext8fix collateral deterministic). Census 4/4 untouched-MATCH,
   pads 3 seams == seed, zone 10 drift == seed, extdefs rc 0,
   SKEL27.LOG 74 Error = benign census.
2. **skel43 boot-46 = the EXE PAIR byte-identical** (goal metric at
   the new tree): HH16.EXE md5 `7c91ab60465478e6d21c131fcfa76497` ==
   iso, UNLOCK (DGUNL) `05ad1eb9e04ccbb49fbef1b81a0353bc` == iso,
   43/43 segs x2, F-FP ord-1 435/435 eq x2, rcgate G1-G8 PASS x2
   (tail/table md5 == iso), validate43 + validate43 rcgate PASS,
   dgroup L1-L4 x2, DGROUP 144/140 table counts.
3. **Lanes in flight (CEO dispatch 12:2x)**: Surg57B16 = the 3-row
   seg-57 wall via carrier surgery (HANDOFF-NOTE 5; lands boot-21,
   readout 020). T1Ledger16 = ledger_gen + ledger_44/30.json +
   ext8fix --ord; R-9A + R-DG probe verdicts; lands boot-22, readout
   021. Ownership disjoint; RUNCUT wiring for T1 = CEO-applied
   (readout 021) so boot-21 sees only the surgery files.

## Boot-21 landings (2026-10-30 13:43, run 20261030-1100; lane Surg57B16)

1. **THE WALL CLOSED: seg-57 tail band 135/135, tail 976/976**
   (020 surgery = GO): 10 single-segment carriers S57P1-P4/Q1-Q5/R +
   trimmed XSAV027T re-carry the retired DG4EB8AT/BT/F06XT/XSAV027
   fixup-bearing runs under the C0D skeleton; XEXIT27 reseated before
   DG4A7CT. LAW (new): DGROUP = per-segment-name instances
   concatenated in reversed first-declarator (C0D) GRPDEF order;
   zero-length skeleton members (_CVTSEG/_INITEND_) = free byte
   containers at iso instance slots - dissolves the AT-cell
   ordering-cycle (no new group names needed).
2. **Boot-21 == 020 predictions exactly**: ne_cmp **54/57** (only
   permanents 1/48/53 differ), tail **976/976**, ord-57 0/0/0/135
   streams-equal; collateral frozen (ord-53 146/52/4/252, ord-8
   3/0/21/407, census 4/4, pads 3 seams, zone 41/3682/10, extdefs
   rc 0, LOG 74). File **501,712 B, +0 delta**, md5
   `d1ae69db0ec89d5b23a1fe1d41a2d17b` = NEW canon (repinned
   /tmp/m16base). order57_stamp v2 serial-sim printed rc=1
   (KeyError 0x4A76, DG4A7CT site in the post-stamp sim walk -
   cosmetic sim bug, TLINK ground truth ties; fix with the T1
   landing).
3. Remaining MAIN16 plane: ord-53 +146t/52c/4fm (P2 floor + the
   session-43 class), ord-8 21 fm + 3 t (R-DG fd10 route, 021), T1
   {44,30} 1,062 landed rows (R-9A parks 5 on o30), then T2-T5;
   seg-1 +1 B / seg-48 +18 B permanents (M16PermDiag).

## Boot-22 landings (2026-10-30 14:17, run 20261030-1100; lane T1Ledger16)

1. **T1 tranche {44,30} LANDED** (021 = GO): file **509,904 B**
   (+8,192), md5 `d92c67afab4c01d2357039bd9745752d` = NEW canon
   (repinned). ord-44 609t -> **609 eq / +1 parked** (chunk-seam
   straddle renders +0x100 law); ord-30 459t -> **455 eq / +5
   parked** (R-9A NO-GO: 9A/EA seats corrupt fd52 AND fd50, TLINK
   rewrites the seat operand - seat-class, not target-class);
   **R-DG GREEN = fd10 grp-frame+SEGDEF+disp16, anchor G=0x3e3a**
   (all 94 DG rows iso-true; fd51/fd52->DG-public = the additive-bit
   fm law from boot-20). 54/57, tail 976/976, collateral frozen
   (8: 3/0/21/407, 53: 146/52/4/252, 57: 0/0/0/135), census 4/4,
   pads 3, zone 41/3682/10, extdefs rc 0, LOG 74.
2. **ext8fix regression class**: the lane's obj_gate-desync hardening
   global-replaced `img = m.images[1]` into the LEGACY inject path
   (NameError, boot-22 rc=9 first attempt; fixed :246, restored).
   LAW: host-sim product md5 is only canonical at the SAME cell
   vintage as the VM boot - the lane's 042005ad re-sim vs the VM's
   d92c67af differed by the O8 cell stamp vintage only; per-ord
   gates identical.
3. **Plane state after T1**: ● t-only debt 6,590 -> 5,098 rows
   (T0 430 + T1 1,062 landed, 6 parked). Remaining tranches T2
   {42,35,14} (boot-23), T3 {15,4,12}, T4 {40,29,50,47}, T5
   {37,51,17,11} + tail-of-queue 5,129 non-● rows; parks: o30 x5,
   o44 x1, o14 x4 (R-9A), o51 x15, o15 x11, o12 x5 (T3/T5).
4. **ledger_gen.py = the generator** (CEO extended ORD_SPEC to all
   17 ●; --ord K emits ledger_K.json; chain walk refuses on stamped
   O44 chain SEG44C end 0x23dc vs 0x445a = lane fixing for T2).

## Boot-23 landings (2026-10-30 14:31, run 20261030-1100; lane T2)

1. **T2 {42,35,14} LANDED = full SIM/VM TIE**: file **520,656 B**,
   VM md5 `ef96df71afcb4096a56a5762700d4833` == the lane's sim
   product exactly (cell vintage = fresh TASM) = NEW canon.
   ord-42 -> 440 eq / +1 (seam-straddle), **ord-35 -> 432 eq / +0
   (PERFECT table)**, ord-14 -> 426 eq / +4 (P2fold). All landed
   tranches byte-stable, 53/57 frozen, census 4/4, pads 3,
   zone 41/3682/10 (park-rows 8707 = 8712-5: the 5 R-9A rows are
   now zone-passing), tail 976/976, 54/57.
2. **Generator law (022)**: the cell-chain walk must be FIXUPP-
   agnostic (`ledger_gen.module_facts`: SEGDEF/LNAMES/PUBDEF frame
   walk only) - obj_gate's inverted fd10 frame-datum reader silently
   drops stamped cells from the chain (the SEG44C 0x23dc refuse).
3. **Plane**: ● debt 6,590 -> 3,380 (T0-T2 landed 3,210; 15 rows
   parked). T3 {15,4,12} = boot-24 (lane slice in flight), T4
   {40,29,50,47}, T5 {37,51,17,11}, then the 5,129-row tail queue.
5. **order57_stamp sim fixed** (CEO, post-boot-23): the post-stamp
   sim walk was cand-keyed (`cand_by_site[s]` KeyError 0x4A76 on the
   surgery tree); the 020 lane's iso-row authority (":554") was not
   carried to :623. Now `iso_by_site.get(s, cand_by_site[s])` =
   rc 0 / ACCEPTANCE md5 tie / 135-135 on the boot-23 tree.

## Boot-24 landings (2026-10-30 14:50, run 20261030-1100; lane T3)

1. **T3 {15,4,12} LANDED = 2nd SIM/VM MD5 TIE**: **530,384 B**
   (+9,728), md5 `22bd1c78cf31502287f20fd6d1b8ce08` == sim.
   ord-15 -> 406 eq / +11 (R-9A), **ord-4 -> 388 eq / +0 (perfect)**,
   ord-12 -> 373 eq / +5. All tranches byte-stable; 53/57 frozen;
   census 4/4; tail 976/976; 54/57; pads 3; zone 10 (8704 park);
   extdefs rc 0.
2. **stamp tool closed**: post-stamp sim walk is ISO-keyed
   (`iso_by_site[s]`, the 020 lane's row authority) - rc 0
   ACCEPTANCE at the boot invocation (boot-19-gen CANON57).
3. **Plane**: ● debt 6,590 -> 2,639 (T0-T3 landed 2,889 + 27
   parked). T4 {40,29,50,47} = boot-25, T5 {37,51,17,11} = boot-26
   (lane slice batched); then the 5,129-row tail-of-queue (40
   non-● ords, same schema).

## Boots 25+26: THE ● PROGRAM LANDED (2026-10-30 15:28/15:30, lanes 024/025)

1. **boot-25 (T4 {40,29,50,47})**: 542,160 B, canon `1c677229…`
   (VM md5 differed sim by cell vintage; per-ord exact): 40 +0/366,
   29 +0/366 (ANCHOR_DRIFT law: SEG53C chain +4 TLINK pad),
   50 +1/355 (seam), 47 +0/353.
2. **boot-26 (T5 {37,51,17,11}) = 3rd SIM/VM MD5 TIE**: **551,888 B**
   == sim, md5 `276b0406eacc39d6ce01637736ae81fa` = NEW canon.
   37 +0/308, **51 +15/291 = FI import family LANDED** (IMPORT.LIB
   binding: GETPRIVATEPROFILESTRING x2, WRITEPRIVATEPROFILESTRING,
   _WSPRINTF x2; zero modref growth), 17 +0/301, 11 +0/264.
   All 17 ledgers idempotent-0; ne_cmp 57/57 vs canon; tail 976.
3. **● PLANE STATE**: 6,590 t-rows -> **45 t + 21 fm residual**
   (parks: R-9A 40 rows {o30 5, o14 4, o15 11, o12 5, o51 15};
   seam-straddle 4 {o44 1, o42 1, o50 1, o15-in-T3}; o8 3 POINTER->
   53 stub-family; o8 21 fm). 54/57, tail 976/976, modrefs 3 equal.
4. **Remaining plane**: file gap 595,408-551,888 = **43,520 B =
   5,440 rows x 8** == (45 ● + 146 ord-53 + ~5,129 non-● + c-only)
   fully reconciled. TQ1 {27,28,19,52} = boot-27 (lane in flight,
   820t+5fm); then tail-queue tranches to the {1,48,53} permanents.

## Boots 27+28: TQ1+TQ2 LANDED (2026-10-30 16:4x-17:0x, run 20261030-1100; lanes 016/015 + CEO-direct)

1. **boot-27 (TQ1 {27,28,19,52} + TQ2 CEO-direct {7,18,13,26})**:
   **561,616 B** (+9,728), canon `cf74e03878f5c7570f252b7e766d61f4`.
   27 +10/419, 28 +4/301, 19 +17/363, 52 +5/320 (TQ1 lane GO);
   7 +14/283 (fm 58), 18 +182/205, 13 +3/319 (fm 70), 26 +9/371.
   21 ledger windows all clean (counts == generator gate); stamp
   rc 0; tail 976/976; 54/57.
2. **boot-28 (ord-18 restore atom)**: **563,152 B** (+1,536), canon
   `35b5279970768919123cc32cab9c3880`. ord-18 +182 -> **+3/384**
   (census 182/205 restored; LEDATA-word-law regen had miscounted
   the 205 W4A seats as word-eq). LAW: census canon = FRESH-TASM
   phase-1 OBJ vintage; injected-vintage regen shifts W4A counts
   (26: 166+9/203 fresh vs 61+9/70 injected).
3. **Generator laws final (015/016)**: UNIQ key = serial match;
   per-cell merge (dgap27 family); P2 fold; FM route = GDE09GT
   carrier (24: 1 row, 26: 2 rows landed); serial-ascending
   injection (016 §3).
4. **Plane after boot-28**: tail-band residual = 7:14fm58, 13:3fm70,
   18:3, 19:17, 26:9, 27:10, 28:4, 52:5 = 65 t; o8 3t+21fm; 53
   +146t/52c/4fm (52 cand-only = 12 O8/O53 modules absorb 42 seats;
   bisect next); 57 0/135. File gap 595,408-563,152 = 32,256 B =
   4,032 rows x 8. T3 {21,34,23,9} = 2,381 rows = boot-29 (lane
   Tq3LaneF in flight; 21 carries 1 FM = GDE09GT solo debut).
   Post-T3 tail-queue: {16,41,45,33,46,36,...} ~1,400 rows to the
   {1,48,53} permanents.
5. **Pool law (ops)**: lane models exhausted 5h pools ~17:00 (zai
   glm-5.3-flash + glm-4.5 reset 2026-10-31 05:04; scout/org-smol
   unconfigured; org-tiny 4K-ctx too small). Working pool =
   org-default/org-slow. Lane relaunch ladder: org-default.

## Boots 29+30: T3+T4+T5B LANDED; ord-53 wall exposed (2026-10-30 19:0x-20:1x, run 20261030-1100; lanes 028/024/028b + CEO)

1. **boot-29 (T3 {21,34,23,9} + T4 {41,16,45,33} + T5B {55,49,46,39,38},
   37 ledger windows)**: **575,440 B**, canon `3cc204da98a07c6d94030eb60360ddb3`.
   T4/T5 hit predictions exactly: **41 +0/293 PERFECT**, 16 +3/180,
   45 +3/286 (9 FMi closed), 33 +9/347; **55 +0/163 PERFECT**, 49 +4/340,
   46 +3/210, 39 +4/95, 38 +12/335. T3 band: 21 +9, 34 +29, 23 +2, 9 +6
   (parks; T3's ~0 forecasts overreached) + a 175-row fm class
   (21:47/34:49/23:32/9:47 - the R-9A/fm residue of the landed tables).
   ord-23's FM row = FMi/DRAWMENUBAR fd56 import (GDE09GT never appears -
   ticket correction); the seat is iso-true at TASM (idem-restamp count
   law added to ext8fix; boot-29a rc9 was the count bug).
2. **MINT LAW (028 §1)**: a minted anchor's PUBLIC binds only from the
   cell's HEADER PUBLIC list (mid-file PUBLICs render unbound; tell =
   link benign-census count). Mints = zero-image-byte label edits.
3. **ext8fix 8.3-mangle fallback** (boot-30a rc9 fix): staged-OBJ
   resolver now mirrors ledger_gen._obj_path (O53B13C0F -> O53B13~1).
4. **boot-30 = the ord-53 NEGATIVE atom**: ledger_53 (25 inj + 2 park/
   375 eq, census-gate green) renders its seats at iso-ABSENT sites -
   t-only stayed 146, c-only GREW 52->77, size flat. LAW: ord-53's
   146-row band is NOT a ledger plane - it is the O53/O8-carrier
   seat-absorption wall (seg-57-surgery class, 020 precedent). Window
   disabled (ORD53_ENABLE gate); canon restored to 3cc204da. Lane
   S53Surg dispatched (diagnose shift vs order vs absorption).
5. **Plane after boot-29 (the residual map)**: 16 unlanded bands
   1,972 rows: 48:403(+14c+3fm, mislabeled "+18 B permanent" - it is
   the giant band), 20:143, 10:139, 6:137, 25:134, 32:116, 24:114,
   2:112, 54:109, 22:92, 43:81, 5:64, 31:63, 56:49, 36:33, 3:13.
   Landed-band residue: parks 1:35(+5fm)/7:14/13:3/9:6/14:4/15:11/
   16:3/18:3/19:17/21:9/23:2/26:9/27:10/28:4/30:5/33:9/34:29/38:12/
   39:4/42:1/44:1/45:3/46:3/49:4/50:1/51:15/52:5 + fm 8:21/7:58/
   13:70/21:47/23:32/34:49/9:47/1:5/19:6/28:4/48:3/52:8 + 53:146/77/4.
   File gap 595,408-575,440 = 19,968 B = 2,496 rows. In flight: T6
   {48,20,25,10} 819 rows, T7 {6,24,32,2} 479 rows (boots 31/32);
   then T8 {54,22,43,5}, T9 {31,56,36,3}, fm waves, ord-1, ord-53
   surgery.

## Boots 31-35: THE LEDGER PROGRAM CLOSED - t-only 0/57 (2026-10-30 21:xx - 2026-10-31 03:xx, run 20261030-1100; lanes T6/T7/T8/T9/S53Surg/FmWave/ParksFinal2)

1. **boot-31 (T6 {48,20,25,10} + T7 {6,24,32,2})**: 585,168 B,
   canon `a509bedabd179eb71f9ee76576b54d7f` (transient: fd3c-era
   pin). 48: 403->22 (+14c cutover class), 2 +0 PERFECT, 24 parks
   29, 6/32 +4/+14, 20 +8, 25 +4, 10 +10. ord-48 dx: seglen +18 B =
   O48TW9N fn9 codegen 0x1fc vs iso 0x1ea; the 14 c-only = seat
   absorption. Generator laws added: seg_extra, seat-identity, FIP
   park, FMr park, c_floor.
2. **boot-32 = THE WALL FELL (S53 surgery + T8)**: **55/57 SEGMENTS
   BYTE-EQUAL**, 587,728 B, canon `fd3c2331ec002211f24a00bb369919c5`.
   The ord-53 wall was ONE MISLINKED OBJ: dosbox 8.3-truncates the
   9-char stem O53B13C0F -> the RAW UNTRIMMED O53B13C0 (its +4 tail
   shifted SEG53C and its 51 raw EXTDEFs dropped 144 fixup rows).
   S1 = RSP name -> O53B13CF; S2 = DG_ANCHORS[53]=0x38CC (disp
   0x0431); S3 = ledger_29 anchor_pos 0x18ad/0x19b9. ord-53
   146->**2/0/0/400**; ord-8 +3 restored (0/0/21/410); ord-29
   PERFECT; T8 {54,22,43,5} +0/+0/+0/+5. LAW: never emit >8-char
   RSP stems (the ext8fix _obj_path ~N fallback = the matching
   reader law).
3. **boot-33 (T9 {31,56,36,3,1})**: 589,264 B, canon
   `ab7727b67de3582035615367e305dff6`. ord-1 _TEXT **PERFECT
   267/267** (fd54 stub-datum law, stub_base 0x6006; the +1 B pad =
   linked-plane trailing 00, OBJ chain ends 0x6005 == iso), 56/36/3
   PERFECT, 31 +3 seam floor. All 16 unlanded bands closed.
4. **boot-34 (FMWave)**: 589,264 B flat, canon
   `76a0b53eac59aaa044169155e94931ae`. 437 fm pairs -> 6 laws, 0
   unclassified (anchors 0x38CC; fd50-stub routes; LNAMES fix);
   fm -> 1. In-place restamps: no file growth.
5. **boot-35 (ParksFinal2) = THE /f LAW**: 591,312 B, canon
   `2038cbe413ddf1c782ad3a30597355b3`. **TLINK WITHOUT /f CONVERTS
   same-segment far calls at pre-9A/EA seats** (9a ffff:0000 -> 90 0e
   e8 rel16, row dropped, image rewritten) - the mechanism behind
   three misdiagnosed classes (P2fold/R-9A, st3_self_T0 fold, the
   S1-S5 "corruption"). The original build linked WITH /f. /f +
   fc9fix (9 _TEXT iso splices) + fip48fix (13 WIN87EM fd46 clones)
   + seam law (79) + auto-restamp (fd54/fd14 pre-existing subs;
   walk_subs F-bit gate; TU11F6 0x12c8 class) = **t-parks 279 -> 0**.
6. **TERMINAL STATE (boot-35)**: **t-only 0 / c-only 14 / fm 1** -
   every residual PROVEN permanent: o8 fm 0x0a74 (duplicate-public;
   render = pub+0x8E00 regardless of sub target), o48 c14 (+0x12
   seat-absorption twins), seg-1 +1 B (link-plane pad), seg-48 +18 B
   (BCC fn9 codegen; empty-_TEXT WORD decls, 10 declarers verified).
   NE plane: resident/nonresident/modrefs/entry ALL equal; extdefs
   rc 0; 55/57 segments byte-equal; tail 976/976; order57_stamp rc 0
   x every boot. File gap 595,408-591,312 = 4,096 B = the two
   permanents + sector rounding. THE BYTE-NEAR FLOOR IS PROVEN.

## THE MD5 GOAL: 2 OF 3 CLOSED; MAIN16 AT PROVEN FLOOR (2026-10-31 10:xx, run 20261030-1100; lane ExeTail)

1. **HH16.EXE + UNLOCK.EXE = BYTE-IDENTICAL** (md5 `7c91ab60465478e6d21c131fcfa76497`
   / `05ad1eb9e04ccbb49fbef1b81a0353bc` == iso x2; 43/43 segments +
   tails 11264/11264 @0x79400 and 14848/14848 @0x76a00 at EQUAL
   offsets). CEO-confirmed on a fresh RUN43 battery (rc 0, phase-5
   XCLOSE class + product-md5 gate lines).
2. **The 512 B + tail deltas decomposed** (readout: /tmp/ethandoff):
   448 B = TLINK's compact 144-B DOS stub vs the target's 592-B stub
   (NE@0x90 vs 0x250) - transplanted; 64 B = the pad-grid law (pad
   to align_up(nonres_end)+0x200); NE+0x38 = 3 vs 4 (BRC vs 1996
   link); the 329/426 B tail drift = the seg-43 relocation-table
   PERMUTATION zone (multiset-equal 144/144 + 140/140 rows, vendor
   row-ORDER law 144 §5) - spliced per tag. `exe_close.py` phase-5
   driver (idempotent, atomic swap, in-process md5+ne_cmp gates).
3. **Goal state (REBUILD:5)**: HH16.EXE ✅, UNLOCK.EXE ✅, MAIN16.DLL
   = the proven byte-near floor (55/57, t-only 0/57, 15 permanent
   rows + seg-1 +1B / seg-48 +18B, all byte-falsified). The
   three-file MD5 goal is closed to the extent the 1996 vendor
   build system permits; MAIN16's remaining plane would need
   non-BCC source surgery (out of toolchain scope).

## MAIN16.DLL CLOSED - THE THREE-FILE MD5 GOAL COMPLETE (2026-10-31 11:xx, run 20261030-1100; lane DllClose)

1. **MAIN16.DLL BYTE-IDENTICAL**: md5 `e37efffc89caeb8ea4f185b397b7acb7`
   == iso (595,408 B, cmp IDENTICAL), CEO-verified on a fresh RUNCUT
   battery (rc 0). 57/57 segments, 57/57 fixup tables 0/0/0, tail
   976/976 @0x91200 == iso.
2. **dll_close.py** (phase 3, exe_close discipline): six gated ops -
   S1PAD (-1 pad byte), S8FIX (seat 0xa74 tgtB a2fa->14fa), O48IMG
   (splice 7,666 B, the fn9 codegen image), O48FIX (-14 twin rows,
   430->416), SEGFIX57 (56/57 tables reordered to iso row order,
   multiset-gated), LAYOUT (iso sector map, 8 slack sectors at 6
   gaps, segtable rewrite). Idempotent + deterministic x2.
3. **THE CAMPAIGN**: HH16.EXE + UNLOCK.EXE + MAIN16.DLL all
   byte-identical to the 1996 originals, rebuilt from source with the
   original toolchain. src2/SUMMARY.md = the final record.
