# NE census — the HAL TODO list (Stage 0, from-scratch lift)

> Generated 2026-11-23 with [pcrecomp](https://github.com/sp00nznet/pcrecomp)
> `tools/ne/` (vendored at `../pcrecomp`, fork pinned at `7c07a0b42059b6dc4313d9b4ebded6f7a72db8f3`,
> MIT, fetched 2026-11-23). Raw tool outputs: `work/ne/*.parse.txt`,
> `work/ne/*.imports.txt` (gitignored scratch, regenerable — commands at the
> bottom). Targets: `iso_extract/{HH16.EXE, MAIN16.DLL, UNMAIN16.DLL, UNLOCK.EXE}`.

## Module summary

| Module | Bytes | Segments | Code bytes | Relocs | Entry | Exports (resident) |
|---|---|---|---|---|---|---|
| HH16.EXE | 507,904 | 43 (41 CODE, 2 DATA) | 374,398 | 9,117 | seg 1:0x0000 | `HH16`, `WINNETSETUPDIALOGPROC`, `SDLOGWINPROC`, `@WNDPROC$QPX6HWND__UIUIL`, `@DDECALLBACK$QUIUINX7HCONV__NX5HSZ__T4NX10HDDEDATA__ULUL` |
| MAIN16.DLL | 595,408 | 57 (56 CODE, 1 DATA) | 416,399 | 17,294 | seg 1:0x0000 | `MAIN16`, `WEP`, **`_SCRIPTMAIN`** |
| UNMAIN16.DLL | 26,530 | 3 (2 CODE, 1 DATA) | 18,321 | 259 | seg 1:0x0000 | `UNMAIN16`, `WEP`, **`_SCRIPTMAIN`** |
| UNLOCK.EXE | 500,736 | 43 (41 CODE, 2 DATA) | 368,360 | 8,909 | seg 1:0x0000 | `UNLOCK`, `SDLOGWINPROC`, `@WNDPROC…`, `@DDECALLBACK…` |

Findings:

- **`_SCRIPTMAIN` is exported by both MAIN16.DLL and UNMAIN16.DLL** — the
  host/guest seam the lifted host calls after LibMain, confirmed directly
  from the resident-name tables.
- **HH16.EXE and UNLOCK.EXE are near-twins**: same 43-segment layout (seg 1
  = 21,366 B in both; seg 31 = 27,522 vs 27,282; seg 23 = 4,315 vs 4,307),
  imports differ by only ~11 ordinals (HH16 has `USER.452`, `USER.466`,
  `KERNEL.203` etc. that UNLOCK lacks). UNLOCK = HH16 with the unlock/DDE
  path rewritten. Lift/verify them together.
- **MMSYSTEM is imported** (ordinals 404, 405, 406, 407, 408, 411, 412, 607 —
  the `waveOut*` family plus `607 = timeGetTime`, the only name the ordinal
  map resolves). `607 timeGetTime` is the *only* wall-clock-adjacent import;
  the game path's determinism law (no wall-clock reads) means it is expected
  in an error/timing fallback path — `[VERIFY]` call sites during lift.
- **WinG: absent. VBRUN: absent.** (`[VERIFY]` items in PLAN §9.2 resolved.)
- `WIN87EM` (Borland's x87 emulator, ordinal 1 = `__FPMATH`) is imported by
  all four modules — with a host FPU, `ne_lift`'s x87 handling makes this a
  no-op relay candidate, not real work. `[VERIFY]` at Stage 2.

## Import census — the HAL surface (finite, enumerated)

Distinct (module, ordinal) pairs actually imported across the tree:

| Module | Distinct ordinals |
|---|---|
| USER | 116 |
| GDI | 60 |
| KERNEL | 54 |
| MMSYSTEM | 8 |
| DDEML | 6 |
| COMMDLG | 4 |
| WIN87EM | 1 |
| **Total** | **249** |

Per-binary distinct-import counts:

| Module | COMMDLG | DDEML | GDI | KERNEL | MMSYSTEM | USER | WIN87EM |
|---|---|---|---|---|---|---|---|
| HH16.EXE | 4 | 6 | 60 | 51 | 8 | 115 | 1 |
| MAIN16.DLL | — | — | — | 21 | — | 11 | 1 |
| UNMAIN16.DLL | — | — | — | 18 | — | 3 | — |
| UNLOCK.EXE | 4 | 6 | 60 | 49 | 8 | 106 | 1 |

`DDEML` is imported only from segment 35 (the DDE/unlock path in both EXEs).
`COMMDLG` only from the file-open/save dialogs. `KERNEL.113` (GetProcAddress)
is the hottest import (dozens of call sites; the engine resolves `SVTTS`/
`SVTRAN` through it at runtime — the §6 sidecar hook point).

### Ordinal names — provenance caveat

Ordinal→name resolution uses `work/win16_imports.json` (from
[catz-recomp](https://github.com/sp00nznet/catz-recomp) `analysis/`, MIT).
That map is **incomplete for this target**: it resolves `MMSYSTEM.607
timeGetTime` and `WIN87EM.1 __FPMATH`, but most KERNEL/COMMDLG entries are
missing or wrong-for-target (e.g. it maps `KERNEL.113 → __AHSHIFT`, which is
not GetProcAddress). **Names are cosmetic** — the relay surface is defined by
`(module, ordinal, PASCAL purge)`, which `gen_win16_stubs.py` derives from
the import call sites. If name resolution is wanted later, build the map from
Wine's 16-bit `.spec` files via pcrecomp's `wine_spec_to_json.py`.

## Reproduce

```sh
PC=/Users/mitch/Developer/forge.mitch.science/pcrecomp   # pinned fork
for m in HH16.EXE MAIN16.DLL UNMAIN16.DLL UNLOCK.EXE; do
  python3 $PC/tools/ne/ne_parse.py  "iso_extract/$m" > work/ne/$m.parse.txt
  python3 $PC/tools/ne/ne_xref.py   "iso_extract/$m" --imports > work/ne/$m.imports.txt
  python3 $PC/tools/ne/ne_codemap.py "iso_extract/$m" work/ne/$m.codemap.json
done
```

(`work/` is gitignored scratch; `win16_imports.json` sits at `work/` where
pcrecomp's `win16.py` finds it.)
