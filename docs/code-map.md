# Code map — function recovery census (Stage 0, from-scratch lift)

> Generated 2026-11-23 with [pcrecomp](https://github.com/sp00nznet/pcrecomp)
> `ne_codemap.py` — fork pinned at upstream `7c07a0b` **plus**
> `tools/pcrecomp-patches/0001-*.patch` (LP64 CRC fix; guard
> `tools/check-pcrecomp-pin.sh`). Native recursive-descent recovery (no IDA):
> entry-table + CS:IP roots, branches, near/far calls, jump tables, prologue
> seeds; speculative seeds kept only when everything they reach decodes
> cleanly. Raw maps: `work/ne/<module>.codemap.json` (gitignored scratch,
> regenerable — command at the bottom).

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

### Tree-wide difftest16 — standalone-testable instruction proof

Ran `difftest16.py --ne` over **every code segment** of every module
(2026-11-23, fork pinned at `7c07a0b` + LP64 CRC patch + LAR/LSL/VERR/VERW
helpers + CS-read rejection — 3 fork commits `06d7117`, `b0d1121`, `c147c32`):

**Scope caveat:** this proves the *standalone-testable* instruction set only.
`testable()` excludes: control transfer (`call`/`jcc`/`ret`/`loop`/`int`),
stack ops (`push`/`pop`/`enter`/`leave`), string ops, segment-register
writes, `cs:` overrides, CS reads, and any instruction the Unicorn reference
refuses. Those classes are exactly what the Stage-2 stock-host boot +
function-level testing must cover — they are not verified at instruction
level by this table.

| Module | Segs tested | Instructions | Pairs vs Unicorn | Result |
|---|---|---|---|---|
| UNMAIN16.DLL | 2 of 2 | 2106+267 = 2373 | 4206+534 = 4740 | **all agree** |
| MAIN16.DLL | 56 of 56 | 1692+14876 = 16,568 | 3380+29,742 = 33,122 | **all agree** |
| HH16.EXE | 41 of 41 | 1524+15559 = 17,083 | 3042+31,116 = 34,158 | **all agree** |
| UNLOCK.EXE | 41 of 41 | 1524+15304 = 16,828 | 3042+30,606 = 33,648 | **all agree** |
| **Tree total** | **140 of 140** | **52,952** | **105,668** | **0 disagreements** |

Three fork fixes were needed to get here:

1. **LP64 CRC width** (`06d7117`): the generated harness accumulated the
   memory CRC in `unsigned long` (64-bit on macOS/Linux) while the Python
   reference masks to 32 bits per step — every instruction reported
   "memory differs" on macOS. Fix: `uint32_t` + `%08X`.
2. **Missing selector helpers** (`b0d1121`): `lift16.py` emits
   `cpu_lar`/`cpu_lsl`/`cpu_verr`/`cpu_verw` for 286 protected-mode
   selector instructions (`verr`, `verw`, `lar`, `lsl`) — the Borland RTL
   init (seg 1) calls `verr ax` at its selector-validation step, but
   `recomp16/cpu.h` never defined them. Added: in the flat-memory recomp
   model all selectors resolve to the same arena, so all four succeed
   (ZF=1 = usable) with a plausible access-rights byte (0xC09B: present,
   32-bit, RW). **`[VERIFY]`** — the helpers' semantics are compile-fixes,
   not verified: Unicorn has no GDT/LDT in this harness, so `verr ax` is
   either refused (pair skipped) or evaluated against empty tables; the
   helpers' "always valid" answers are never compared to anything. Which
   selector the RTL tests and what it does with ZF needs a Stage-2 look.
   `[VERIFY]` whether `lar`/`lsl`/`verr`/`verw` occur anywhere outside
   seg 1 (if not, the [VERIFY] scope is just the RTL startup path).
3. **CS-read rejection** (`c147c32`): instructions that READ `cpu->cs`
   (e.g. `mov ds:[si-0x64], cs` — the RTL saving its CS for far jumps)
   cannot be compared: the C side's CS is 0 (flat `SEG_OFF`), the Unicorn
   side's is `CODE_AT>>4` (16-bit IP fetch requires it). Both are correct
   in their own model; the discrepancy is a harness property, not a lift
   defect. Added to the same rejection class as `cs:` overrides.

Reproduce:

```sh
for spec in "UNMAIN16.DLL:2" "MAIN16.DLL:56" "HH16.EXE:41" "UNLOCK.EXE:41"; do
  mod="${spec%%:*}"; nseg="${spec##*:}"
  for s in $(seq 1 "$nseg"); do
    python3 ../pcrecomp/tools/lift/difftest16.py --ne "iso_extract/$mod" --seg "$s"
  done
done > work/ne/difftest-all-segments.log 2>&1
```

Log: `work/ne/difftest-all-segments.log` (gitignored scratch; the table
above is the committed summary).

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
