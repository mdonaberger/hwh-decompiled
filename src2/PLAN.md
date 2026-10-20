# src2/PLAN.md — THE BORLAND REBUILD CAMPAIGN (byte-identical HH16 from real C++ source)

Mission: author a Borland C++ source tree (`src2/`) that, compiled with
the ORIGINAL toolchain, produces **byte-identical** copies of the three
shipped targets — `HH16.EXE`, `MAIN16.DLL`, `UNLOCK.EXE` — proven by
equal CRC32/MD5. Then boot our build in the QEMU VM and verify behavior
against the golden captures. When MD5 matches, `src2/` IS the original
source for all practical purposes, and all future work happens there.

This is a LOOP document: every session picks the highest-value open item,
executes it, records it in `src2/REBUILD.md`, and re-runs the gates.
Tedious is the point — the bot cranks until done.

## 0. Ground truth already established (2026-10-19 pre-flight)

- All three targets: NE, **TLINK 7.1** (Borland C++ 4.0x–4.5x era);
  HH16 43 segs / 410,976 code bytes; MAIN16 57 segs (3 modrefs,
  19,718 resident resource bytes); UNLOCK 43 segs (7 modrefs, 9 resids).
- **HH16 ↔ UNLOCK are twin builds of ONE project**: 3 segments
  byte-identical, most others 90–99% byte-equal (seg7 8200/8219,
  seg13 27603/27621, seg40 15680/15716); the low-match zones (seg5,
  seg23, seg31, seg35, seg43) are the unlock-variant code + strings.
  ONE source tree with variant files/`#ifdef UNLOCK_BUILD` converges
  BOTH — that is how Theatrix shipped it.
- The seg-1000/1138 CRT bands in HH16 and UNLOCK (142 same-spelling
  ids) are the **statically linked BC++ RTL** — byte-identical linked
  code, not authored code. We LINK the same RTL objects; we never
  rewrite the RTL.
- `qemu-system-i386` is installed (homebrew). No DOSBox / no Borland
  toolchain on disk yet (phase 1 acquires).
- The atlas: `src/` (wave 64 — every function named, laws cited,
  `FUN_` aliases kept) + `decomp/*_raw.c` + the Rust tree as the
  behavioral oracle + `recomp/PROGRESS.md` law base.

## 1. The strategy (five pillars)

1. **RTL by linkage, not authorship.** Acquire the era Borland C++
   distribution (4.0 / 4.02 / 4.5 / 4.52 candidates — TLINK 7.1 rules
   them all in initially; the RTL byte-match will rule all but one OUT).
   Link its `.OBJ`/`.LIB` CRT modules so segments 1/2/15/etc. come out
   identical for free. If our linked RTL bytes ≠ target RTL bytes, the
   compiler version is wrong — try the next candidate. This is the
   campaign's earliest, cheapest, most decisive gate.
2. **One tree, three targets.** `src2/` builds HH16.EXE, UNLOCK.EXE,
   MAIN16.DLL via makefile variants (they share 90%+ of source; the
   pairwise diff tells us exactly which files are variant-specific).
3. **The convergence ladder.** Function-level: capstone-diff our
   compiled bytes vs the target (reloc-aware: compare opcodes +
   resolved targets, then raw bytes). Segment-level: byte-equal after
   function parity + ordering + alignment. File-level: NE tables +
   resources + appended payload, then MD5. Never declare a level done
   from the level above.
4. **The 1994-developer lens is the codegen search heuristic.** When
   BCC emits different bytes, the answer is almost never clever hacks —
   it is writing the source the way a Borland programmer did: the
   obvious loop, the temp local, `register`, the `#pragma`, the
   cdecl/pascal choice, the struct layout. The decomp shows us the
   compiler's output shape; we invert it to the source shape that
   produces it. Where C genuinely cannot produce the bytes (naked
   prologues, hand-tuned x87, the DS-swap entry thunks), write a TASM
   `.ASM` module — period-authentic, they had TASM on the desk.
5. **Resources and appended data are DATA.** MAIN16's 19.7KB resident
   resources and the EXEs' post-NE tails are extracted and re-emitted
   by deterministic binders (or BRCC where source-able) — not
   re-authored. Byte-copiers are honest here; the artists' data is not
   source code.

## 2. Build & diff harness (build FIRST, before mass authoring)

- `src2/tools/dosbuild.sh` — headless toolchain runner: DOSBox-x or
  QEMU+FreeDOS image with the Borland tools + `src2/` mounted; invokes
  `BCC.EXE`/`TLINK.EXE`/`BRCC.EXE`/`TASM.EXE` via a scripted `BUILD.BAT`,
  pulls outputs to the host. Must be deterministic and cache the
  toolchain image (never re-download per session).
- `src2/tools/ne_cmp.py` — NE-aware binary diff: segment table,
  per-segment byte equality with first-diff offset, import/export/
  name/resident tables, entry table, alignment/padding map. Extends
  `scripts/ne_disasm.py` / `scripts/ne_fixups.py`.
- `src2/tools/func_cmp.py` — reloc-aware function diff: capstone both
  sides at matching `(binary, seg, off)`, normalize reloc operands
  (both binaries' fixups applied), report first divergent instruction
  + a window. The per-function convergence loop's instrument.
- `src2/tools/extract_rsrc.py` + `bind_rsrc.py` — resource segment
  extraction/re-emission for MAIN16 (and HH16/UNLOCK's small tables).
- `src2/Makefile` (host-side orchestrator) + `BUILD.BAT` (in-VM) +
  `HH16.DEF` / `UNLOCK.DEF` / `MAIN16.DEF` derived from the targets'
  segment tables (order, flags, movable/discardable, GROUPS, STACK/HEAP
  sizes from the NE header: HH16 heap 0x1000 stack 0x2000).
- Import libraries: enumerate the targets' import tables
  (`scripts/ne_imports.py`); generate `.LIB` stubs via IMPLIB from the
  DLLs themselves (KERNEL/USER/GDI/SVTTS…), so import bytes match.

## 3. Phases (each with a hard acceptance gate)

### Phase 1 — TOOLCHAIN (gate: RTL byte-match)
Acquire Borland C++ candidates (archive.org mirrors, winworldpc,
borland/BC* archives; version 4.5 and 4.52 first — TLINK 7.1 fits).
Stand up the DOS runner. Compile+link a minimal Win16 large-model app
whose main() calls a few CRT functions; extract its RTL-linked
segments; byte-compare the CRT functions (memcpy-class, __stkchk,
__scan_real, the EH FEED-registry init we decoded in wave 9) against
the targets' seg-1000 band. Iterate version × memory-model × flags
until a candidate matches ≥95% of CRT bytes; the residual differences
teach us the exact flags (optimization level, -K, -N, -y, jump opts).
**GATE: a (compiler, flags) tuple whose linked CRT bytes match the
targets' RTL band byte-for-byte on a 20-function sample. Record the
tuple in REBUILD.md. This kills or confirms the whole campaign early.**

### Phase 2 — SKELETON LINK (gate: valid NE from our tree)
From the empty app: derive the three .DEF files, import libs, entry
points, and the twin-build makefile. Link a skeleton (RTL + one real
function) producing a loadable NE with the right segment count/order/
attributes. **GATE: `ne_cmp.py` shows segment TABLE equality (not
contents) for all three targets; the NE loads in the QEMU VM without
crashing (a stub WinMain that just returns).**

### Phase 3 — SEGMENT-BY-SEGMENT AUTHORING (the long tail; gate ladder per segment)
Work one target-segment at a time, HH16 first, ordered by (a) already
fully-decoded in the atlas, (b) least reloc complexity. Per segment:
write/rename the C++ from `src/`'s atlas bodies, compile, run
`func_cmp.py` against the binary, iterate source until every function's
bytes match (relocs normalized then raw). Order the object files to
match the linker's segment packing (BCC emits one logical segment per
named code segment; `-n` rename and DEF SEGMENTS control placement).
**GATE per segment: byte-equal segment in a full link. Track in
REBUILD.md's table (43 + 57 + 43 rows, minus shared).**
Priority order: seg 1000 band (RTL — comes free from phase 1), then
HH16 segs 1018→1190 app code, then the UNLOCK-variant zones (the
pairwise map shows exactly where they diverge), then MAIN16's 57
(segments shared with HH16's engine twin-build first).

### Phase 4 — TABLES + RESOURCES + TAIL (gate: full-file equality minus payload)
Resident/nonresident name tables (ordinals, the exported
`_SCRIPTMAIN`), the 19.7KB MAIN16 resource segment via the binder,
HH16/UNLOCK resource tables, the entry table, and the post-NE appended
payload (the EXEs are ~500KB vs ~411KB of segments — locate the tail,
identify it (likely embedded data/RF), reproduce or byte-bind it).
**GATE: `cmp` clean on all three files.**

### Phase 5 — PROOF (gate: MD5 + behavior)
**GATE A: `md5(src2/out/HH16.EXE) == md5(iso_extract/HH16.EXE)` (and
the DLL/UNLOCK). Announce the digests.**
**GATE B: QEMU/SheepShaver-class VM boots OUR HH16.EXE + MAIN16.DLL:
the unlock handshake passes (the matched keygen), bioclass.hhi plays,
and captured frames match the golden VM captures (reuse the
goldendiff oracle pipeline).** The weird corners the owner predicts
will surface here; fix by returning to phase 3 for the implicated
functions — never by patching bytes.

## 4. Agent protocol (the loop's engine)

- **≤3 concurrent sub-agents**, flash-class (`org-smol`), director
  (parent session) writes tickets + checks adherence vs the binary.
  On org-smol admission failures (seen 2026-10-19), respawn the ticket
  on the default `task` agent — recorded as a deviation, never silent.
- Ticket unit = one segment (or one harness tool). Every ticket:
  target bytes path, atlas cites (`src/` file + `FUN_` ids), the
  func_cmp loop instructions, acceptance = segment byte-equal or an
  explicit residual table with first-diff addresses.
- The parent NEVER accepts "looks right": every claim is re-diffed
  tool-side. No agent ever commits; the owner sweeps.

## 5. Record-keeping

- `src2/REBUILD.md` — the per-segment status table for all three
  targets (columns: target, seg, atlas source, status
  `todo/authoring/cmp-iterate/BYTE-EQUAL`, residual first-diff,
  ticket id). Updated EVERY session, summarizable by a small LLM.
- `recomp/PROGRESS.md` — one addendum per wave, as always.
- Toolchain image + checksums recorded in `src2/TOOLCHAIN.md` (source
  URLs, exact versions, the winning flags tuple).

## 6. Risk register (honest)

| risk | mitigation |
|---|---|
| Exact compiler version unobtainable | RTL byte-match gate tries 4.0/4.02/4.5/4.52 + patch levels; winworld/archive.org coverage of BC++ is historically excellent |
| IDE-only project settings (flags not in any makefile) | brute-force flag matrix on canary functions (the wave-9-decoded EH init is a perfect canary — its bytes are extremely settings-sensitive) |
| Source-form codegen variance (the same logic, different bytes) | the 1994 lens + func_cmp's first-divergent-instruction report; the decomp shows the winning shape; iterate source, never patch output |
| Functions that resist C | TASM modules — authentic; the binaries themselves contain naked thunk bands (the 1018 wrapper band) that were almost certainly asm or compiler-emitted thunks |
| Link-order/packing drift | DEF SEGMENTS + object order experiments; TLINK is deterministic; ne_cmp's table diff narrows fast |
| Resources not BRCC-source-able | the binder path (byte re-emit) — data, not code |
| Appended-tail complexity | identify first (`ne_cmp` tail report); worst case bind the extracted tail verbatim — it shipped bytes, not source |
| Scale (≈40K app-code bytes/EXE, 3 targets, one tree) | the twin-build collapse + atlas coverage + 24/7 loop; measured, not estimated |

## 7. Definition of done

1. `md5` equality on all three targets (digests published).
2. `src2/` builds them from scratch in ≤3 commands on the host harness.
3. QEMU behavioral pass: unlock + bioclass playback + frame oracle.
4. REBUILD.md table all BYTE-EQUAL; PROGRESS.md records the campaign.
5. The Rust recomp is retired to the oracle role; day-to-day work
   moves to `src2/` per the owner's direction.
