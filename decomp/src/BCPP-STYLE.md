# BCPP-STYLE.md — the 1994 Borland C++ rendering contract for `src/`

We are re-expressing the Ghidra decompilation as the code a senior Borland
C++ developer at Theatrix Interactive would have plausibly written in
1994-95, shipping Hollywood High for Windows 3.1. Every choice below is
either evidenced by the binaries or is the lazy/obvious period move.

## The machine and the toolchain (keep this in your head while writing)

- Borland C++ 4.x, 16-bit NE targets, Windows 3.10 (header says so).
- Memory model: multiple data segments, far data everywhere — write `far`
  pointers explicitly (`ActorToken far *`), use `FP_OFF`/`FP_SEG`/`MK_FP`,
  `_fmemcpy`/`movedata` for cross-segment copies. Near pointers only for
  stack locals and DGROUP residents.
- The RTL is LINKED, NOT AUTHORED: `strlen`, `_fmemcpy`, `sprintf`,
  `__scan_real`, the exception machinery — a 1994 dev pulled those from
  the BC++ RTL libraries. Render RTL-internal bodies as a one-line census
  note (`// Borland RTL — strlen, seg 1000:09xx; linked, not authored`)
  and move on. Do NOT hand-write loop bodies for RTL functions; no human
  wrote them in 1994 and no human wants to read them now.
- The app itself is C++-compiled C-with-classes: hand-rolled vtables in
  some places (the `ddc`/`e38` tagged records), real Borland classes with
  RTTI in others (`TitleToken`, `HoboLiteDialog`, `PopupMenu`). Match
  whichever the census evidence shows per object.

## Naming law (the actual point of this pass)

1. Every function keeps its evidence line, upgraded to:
   `// <NewName> @ <seg>:<off> (FUN_<seg>_<off>)` — the `FUN_` id stays
   as the permanent crosswalk to Ghidra, the asm, and the Rust ports.
2. `NewName` sources, in priority order:
   a. The binary's own strings (strongest): `GetPopupId`,
      `DisposeGamePopup`, `LoadSpritePtr`, `sDlogCreate` are literally in
      the trace/error text — use exactly those.
   b. The Rust port name from `recomp/target/w64-rename-map.json`
      (snake_case → CamelCase, drop any trailing address suffix:
      `menu_append_18b2` → `MenuAppend`; keep a distinguishing word on
      collision, e.g. `MenuCreateDrain` vs `MenuCreate`).
   c. The decoded laws in `recomp/PROGRESS.md` (the ledger rows) and
      `recomp/target/*/FINDINGS.md`.
   d. The existing annotation role (most are decent:
      "ActorToken: constructor" → `ActorToken::ActorToken`).
   e. Fresh from the decomp body — then mark
      `[NAMED 2026-10-19; body at <raw>.c:<line>]`.
3. One id = one name, everywhere, all files. If two lanes need the same
   id, the map file wins; if the map has several candidates, the first
   Rust `pub fn` wins. Never invent a second spelling.
4. Where an old annotation contradicts a decoded law, the LAW wins and
   the note says so (`// (the old "render" label was wrong — see w24)`).

## 1994 house idioms (write like this)

- Types: `WORD`, `DWORD`, `BOOL`, `HANDLE`, `HWND`, `LPSTR`, `char far *`.
  Structs are `typedef struct { ... } Thing;` with field offsets pinned in
  a comment when the layout is evidence (`+0x41/+0x43 far char-DB ptr`).
- Locals: short and typed (`int n;`, `WORD id;`, `ActorToken far *tok;`).
  The Ghidra `uVar1/pcVar2` names are noise — name them what they are.
- Control flow: `while (1) { ... break; }`, `goto done;` for the single
  cleanup exit, `register int i;` in the hot blit loops, early returns
  for the NULL guards (`if (tok == NULL) return 0;`).
- Constants: `#define POPUP_MAX 20` caps at the top of the file, not
  magic numbers inline (except where the census cites the asm literal —
  then keep the literal AND name it).
- Errors: `printf`-style trace calls with the binary's exact strings
  (`Trace("GetPopupId returned invalid id")` — underscore style is the
  house convention, keep it verbatim).
- Comments: sparse, purpose-level. A 1994 dev did not narrate register
  moves. The census annotations move into the file header and per-entry
  evidence lines; bodies carry only intent comments.

## Pilot-file rule (wave 64)

`src/sprite/actor_manager.cpp` gets FULL conversion this wave (real
structs, real bodies from the verified laws, stubs marked `[UNVERIFIED —
census only]` where the body is not decoded). Every other file gets the
NAMING PASS ONLY (evidence lines upgraded per §Naming). Mass body
conversion is wave 65+, gated on the owner's read of the pilot.
