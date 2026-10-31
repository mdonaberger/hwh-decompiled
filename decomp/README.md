# decomp/ — the Hollywood High reconstruction (final, build-verified)

The complete, cleaned-up codebase that rebuilds the three 1996 link
products **byte-identically** with the original Borland toolchain
(BCC 4.52 + TASM 5.0 + TLINK 7.1.30.1 under dosbox-x), plus only the
build tools needed to reproduce them. This tree is the reference
baseline for the modern Rust port.

| Product | Bytes | MD5 |
|---|---|---|
| HH16.EXE | 507,904 | `7c91ab60465478e6d21c131fcfa76497` |
| UNLOCK.EXE | 500,736 | `05ad1eb9e04ccbb49fbef1b81a0353bc` |
| MAIN16.DLL | 595,408 | `e37efffc89caeb8ea4f185b397b7acb7` |

All three equal the `iso_extract/` originals. Verified from THIS tree
(2026-10-31). Campaign history and law corpus: `../src2/SUMMARY.md`,
`../src2/REBUILD.md` (dated addenda), `../src2/PLAN.md`.

## Build (from the repository root)

```sh
sh decomp/skel43/RUN43.SH    # EXE pair  -> .vm/work/SKEL43/{HH16.EXE,DGUNL.EXE}
sh decomp/skel27/RUNCUT.SH   # MAIN16    -> .vm/work/SKEL27/MAIN16.DLL
```

External inputs (not part of this tree): `iso_extract/` (the target
binaries — gate authority and per-record splice source), the dosbox-x
VM at `.vm/` (Win31 + Borland install), and the `*.RF` payload assets.
The batteries are idempotent and deterministic; never run two boots
concurrently (serial dosbox law). Runbooks: `skel43/RUNBOOK43.md`,
`skel27/RUNBOOK27.md`.

## Layout — where the code actually lives

- `src/` — the readable atlas: engine/, sprite/, scene/, text/, util/,
  auth/, debug/, sound/ (game logic as authored C++; `BCPP-STYLE.md`).
  Start here for the Rust port.
- `app/`, `twin/` — BCC "carrier" cells (`*.CPP`): the app-code modules
  as the 1996 build sliced them (one cell per load-unit; H/U twins for
  HH16 vs UNLOCK).
- `skel/`, `rtlvar/` — shared skeleton scaffolding + runtime variables.
- `skel27/`, `skel43/` — the two link rigs: the ~1,500 TASM carrier
  cells (`*.ASM`), `*.RSP` compile lists, DEF/RC, the host-window build
  tools (`*.py` — fixup-ledger generation/injection, restamps, the
  post-link closers `exe_close.py` / `dll_close.py`), and the battery
  runners (`RUNCUT.SH` / `RUN43.SH` + STAGE scripts).
- `rc/` — resource-compiler bind layer (`rc_emit.py`, `rcgate.py`).
- `tools/` — analysis/gating tools (`ne_cmp.py` — NE segment/table
  comparator, `fixdiff.py` — per-ord fixup-record diff, and friends).

## How a build works (three layers)

1. **Phase 1 (VM)**: BCC + TASM compile the cells into `.vm/work/*/OBJ`.
2. **Host windows**: Python tools inject FIXUPP/EXTDEF sidecars into the
   staged OBJs between phases (the "ledger program" — per-ord manifests
   census-gated against the iso), then TLINK links (phase 2) and BRC
   binds resources (phase 3/4).
3. **Close (phase 5/3)**: `exe_close.py` / `dll_close.py` transplant the
   last vendor-plane deltas (DOS stub, pad grid, relocation-table row
   order, two codegen images, sector map) — per-op gates, atomic,
   idempotent — to the final md5.

## Porting notes

- The NE plane (57/43 segments, ~21k fixup records) is now fully
  understood; the table laws live in the REBUILD addenda and are
  encoded in `skel27/ledger_gen.py` + `ext8fix.py` (read their module
  docstrings first — they are the law book).
- Ordinal maps: MAIN16 = NE seg ordinals 1–57 (per-ord ledgers
  `skel27/ledger_*.json`); EXEs = 43 ords (gid = 0x1000 + 8·(ord−1)).
- `SUMMARY.md` (copied here) is the one-file orientation.
