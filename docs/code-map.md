# Code map — function recovery census (Stage 0, from-scratch lift)

> Generated 2026-11-23 with [pcrecomp](https://github.com/sp00nznet/pcrecomp)
> `ne_codemap.py` (fork pinned at `7c07a0b`, MIT) — native recursive-descent
> recovery (no IDA): entry-table + CS:IP roots, branches, near/far calls,
> jump tables, prologue seeds; speculative seeds kept only when everything
> they reach decodes cleanly. Raw maps: `work/ne/<module>.codemap.json`
> (gitignored scratch, regenerable — command at the bottom).

## Per-module census

| Module | Code segs | Functions recovered | Instruction heads | Code ranges |
|---|---|---|---|---|
| UNMAIN16.DLL | 2 | 197 | 7,685 | 34 |
| MAIN16.DLL | 56 | 3,176 | 129,512 | 718 |
| HH16.EXE | 41 | 2,599 | 134,190 | 229 |
| UNLOCK.EXE | 41 | 2,550 | 131,712 | 225 |
| **Tree total** | **140** | **8,522** | **403,099** | **1,206** |

### Coverage

**Coverage score vs an external reference catalog: not computable** — no
IDA export, linker map, or `.SYM` ships with these binaries, and
`test_ne_codemap.py` skips without IDA exports. **Unresolved/indirect
targets are a Stage-2 product**: they materialize when `ne_link.py` runs
(`gen_unresolved_stubs.py` emits abort-loud stubs; `seed_misses.py` +
run logs close them), per PLAN §5.3's coverage ledger.

A **byte-coverage proxy is computable now** (codemap `code_ranges` spans vs
segment bytes, from `work/ne/*.parse.txt`):

| Module | Covered bytes | Code+data bytes | Proxy |
|---|---|---|---|
| UNMAIN16.DLL | 18,162 | 18,321 | 99.1% |
| MAIN16.DLL | 358,750 | 416,399 | 86.2% |
| HH16.EXE | 364,447 | 374,398 | 97.3% |
| UNLOCK.EXE | 358,485 | 368,360 | 97.3% |

(Denominator includes the data segment(s); ranges overlap-tolerant. MAIN16's
86.2% = the 56-segment DLL with its DGROUP/data plane — the lift, not the
codemap, is the authority on what executes.)

JSON shape: top-level keys are 1-based segment numbers; each segment holds
`functions` (entry offsets), `heads` (instruction-head offsets), and
`code_ranges` (`[start, end]` spans covered by the map).

Notes:

- **HH16.EXE ≈ UNLOCK.EXE** again at the code-map level (2,599 vs 2,550
  functions, same 41 code segments) — consistent with the census finding
  that UNLOCK is HH16 with the unlock/DDE segment rewritten. Whether both
  hosts can come out of **one** `ne_link.py` run is `[VERIFY]` (the
  documented shape is DLLs first, ONE host last); otherwise each host links
  against the shared DLL tree separately.
- Function counts here are *recovered entry points*, not the final truth:
  Stage 2's per-function `difftest16 --ne` plus reached-stub accounting is
  what turns a miss into a loud failure (PLAN §5.3, §8 R2).
- No MAPSYM `.SYM` / linker map ships with the binaries (checked: none in
  `iso_extract/`), so names come from what the binaries carry (Borland
  mangled export names like `@WNDPROC$QPX6HWND__UIUIL`) plus subsystem
  attribution from the surviving `src/` annotated C++ — naming only, never a
  build input.

## Semantic cross-reference (`src/`, read-only)

The surviving annotated C++ attributes the tree by subsystem — attribution
lives in each `src/` file's header comment (binary + segment offsets) — and
is the naming reference during lift:

| `src/` area | Subsystem | Origin module |
|---|---|---|
| `src/engine/` | entry point, window manager, scene composition, animation, sprite renderer, Borland runtime | HH16.EXE |
| `src/sprite/` | actor manager | MAIN16.DLL |
| `src/scene/` | scene manager, dialog handlers | MAIN16.DLL |
| `src/text/` | script editor, TTS glue, text buffers | MAIN16.DLL |
| `src/auth/` | registration algorithm, unlock launcher | MAIN16.DLL seg 51, UNLOCK.EXE |
| `src/util/` | resource manager (UNMAIN16), module utility | UNMAIN16.DLL, MAIN16.DLL |

## Reproduce

```sh
PC=/Users/mitch/Developer/forge.mitch.science/pcrecomp
for m in UNMAIN16.DLL MAIN16.DLL HH16.EXE UNLOCK.EXE; do
  python3 $PC/tools/ne/ne_codemap.py "iso_extract/$m" "work/ne/$m.codemap.json"
done
```
