/*
 * FS1C99.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — FindSelect @ 10d0:1c99 (FUN_10d0_1c99)
 *
 *   span [0x1c99,0x1ce0)  71 B (target retf at 0x1cdf)
 *   pilot:  src/sprite/actor_manager.cpp:1261-1271
 *   decomp: decomp/main16_raw.c:17963-17981 (FUN_10d0_1c99, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x1c99..0x1cdf (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * ROUND-1 FIX (appc 2026-10-20): MenuOpen's definition is pulled into
 * this translation unit (its own file, below) because the target's
 * MenuOpen call at 0x1cd4 is `push cs; call near` — BCC only emits
 * that intra-segment form when the callee's definition is visible in
 * the same TU; a cross-TU extern compiles to a full far lcall and can
 * never match. REBUILD-ARCHITECTURE NOTE: the final seg-27 rebuild
 * needs caller and callee in one unit (or equivalent). The MenuFind
 * call stays a full far lcall in the target (0x1cb7) — MenuFind was
 * cross-TU in the original build too.
 * ROUND-1 FIX: the target's miss path is `mov al,0` — a plain
 * char-width `return 0`, NOT the pilot's 0xff00; MenuOpen's result
 * rides in al as well (char return).
 * ROUND-4 (seg27-finish 2026-10-20), NEW-2: the target INLINES both
 * epilogues (miss `mov al,0; pop si; pop ds...retf` at 0x1cad-0x1cd3;
 * success path repeats at 0x1cd4-0x1cdf) — the -O subsumption pass
 * merges them in our module. No source lever for guard returns; the
 * unit {MenuOpen, FindSelect} stays as is (the MenuOpen-side fixes in
 * MO1C36.CPP — the LONG-id CountCommit prototype — carry into this
 * module via the include).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

#include "MO1C36.CPP"

extern int  far  MenuFind(POSENODE node, char far *name);  /* FUN_10d0_1ce0 */

/* FindSelect @ 10d0:1c99 (FUN_10d0_1c99) — find-by-string + select. */
char far FindSelect(POSENODE node, char far *name)
{
    int idx = MenuFind(node, name);

    if (idx == -1)
        return 0;
    return MenuOpen(node, idx);
}
