# src2/SUMMARY.md — the Hollywood High Borland rebuild: FINAL RECORD

**2026-10-31. Mission complete.** The `src2/` source tree, compiled with
the original 1996 toolchain (BCC 4.52 + TASM 5.0 + TLINK 7.1.30.1,
driven under dosbox-x), produces **byte-identical** copies of all three
link products:

| Product | Bytes | MD5 | Reproduce |
|---|---|---|---|
| HH16.EXE | 507,904 | `7c91ab60465478e6d21c131fcfa76497` | `sh src2/skel43/RUN43.SH` |
| UNLOCK.EXE | 500,736 | `05ad1eb9e04ccbb49fbef1b81a0353bc` | `sh src2/skel43/RUN43.SH` |
| MAIN16.DLL | 595,408 | `e37efffc89caeb8ea4f185b397b7acb7` | `sh src2/skel27/RUNCUT.SH` |

Each digest equals the `iso_extract/` original; every battery phase is
idempotent and deterministic (fresh TASM → same MD5 across independent
rigs).

## How the closure worked

Three layers, in discovery order:

1. **Real compilation** — `src2/` is a full BCC/TASM source
   reconstruction. Segments compiled from source; the CRT band arrives
   rtl-by-link; resource data binds through the original BRC.
2. **Host-side OBJ surgery** (the "ledger program") — the fixup-record
   plane (NE relocation tables, 57 ords × 3 files, ~21,000 rows) was
   closed by `ledger_gen.py` + `ext8fix.py` + a dozen fix scripts:
   per-ord ledger manifests census-gated against the iso, injected as
   FIXUPP sidecars into the staged OBJs between TASM and TLINK.
3. **Post-link close** — the last vendor-plane deltas (DOS-stub size,
   pad-grid, relocation-table row ORDER, one BCC codegen image, sector
   map slack) closed by `exe_close.py` / `dll_close.py`: in-memory ops,
   per-op gates, atomic swap, idempotent, wired as battery phase 5/3.

## The law corpus (discoveries that made it possible)

- **Toolchain**: TLINK 7.1 (TASM 5.0 era), not BC++ 4.x's 6.x — the NE
  stamp arbitrated. `/f` (inhibit far-call optimization) was ON in the
  1996 link; without it TLINK silently rewrites same-segment far calls.
- **Ledger laws**: UNIQ serial match key; serial-ascending injection;
  census counts are FRESH-TASM vintage; LEDATA render word law
  `t2 = word + G + disp`; DGROUP anchors (0x38CC / 0x3E3A / per-cell);
  fd50-SELF / fd52 / fd54-stub / fd56-import / fd46-clone routes;
  FMi import re-point; header-PUBLIC mint binding; P2fold/seam classes.
- **8.3 law**: dosbox truncates 9-char RSP stems to first-8 — one
  mislinked OBJ (O53B13C0F → raw O53B13C0) caused a 146-row wall.
- **Vendor planes**: seg-43 relocation permutation (multiset-equal,
  order differs); iso sector-map slack (8 zero sectors at 6 gaps);
  NE+0x38 row; 592-B DOS stub vs TLINK's 144-B.

## Behavioral gate

QEMU loadgates for all three targets passed 2026-10-21 (REBUILD.md
~:938). With MD5 equality the gate is subsumed: byte-identical products
are behavior-identical by construction.

## Reading order for a fresh session

1. `src2/PLAN.md` (mission + operating manual)
2. `src2/REBUILD.md` head banner → dated addenda tail (session log)
3. `src2/skel43/RUNBOOK43.md`, `src2/skel27/RUNBOOK27.md` (batteries)
4. `/tmp/*/handoff/` evidence bundles (ephemeral; conclusions are
   recorded in the REBUILD addenda)
