/*
 * MF1CE0.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — MenuFind @ 10d0:1ce0 (FUN_10d0_1ce0)
 *
 *   span [0x1ce0,0x1d7b)  155 B  (retf at 0x1d7a)
 *   pilot:  src/sprite/actor_manager.cpp:1273-1293
 *   decomp: decomp/main16_raw.c:17985-18007 (FUN_10d0_1ce0, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x1ce0..0x1d7a (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * FLAG: the Fstrcmp call. The decomp shows `FUN_1000_0ef4()` with no
 * visible args (the frame-garble hides the push order). The pilot
 * writes `Fstrcmp(EntryLabel(e), name)` — 2 far string args. The
 * bytes must show the push order. The decomp's `FUN_10b8_0ec1()`
 * (RefArrayFetch) also has no visible args. The pilot's forms are the
 * canonical render. FLAG: the exact Fstrcmp/RefArrayFetch arg order —
 * the decomp's frame-garble makes it ambiguous.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;
typedef unsigned long  DWORD;

typedef struct {
    WORD tag;        /* +0x00 = 0x1e37 */
    WORD methodOff;  /* +0x02 = 0x1e47 */
    BYTE mode;       /* +0x04 */
    WORD dataOff;    /* +0x05 */
    WORD dataSeg;    /* +0x07 */
    LONG count;      /* +0x09 */
    BYTE _0d[8];     /* +0x0d..+0x14 — ROUND-1 FIX (appc 2026-10-20):
                         8 bytes sit between count and popupId; the
                         target stores +0x15/+0x21/+0x23/+0x27, all +8
                         over the draft layout (constant displacement
                         deltas in PSR1698/MTL1A18/SC1D7B round 1) */
    WORD popupId;    /* +0x15 */
    WORD popupSeg;   /* +0x17 */
    WORD labels[4];  /* +0x19..+0x1f */
    WORD selection;  /* +0x21 */
    WORD cbOff;      /* +0x23 */
    WORD cbSeg;      /* +0x25 */
    WORD argOff;     /* +0x27 */
    WORD argSeg;     /* +0x29 */
} PoseNode;
typedef PoseNode far *POSENODE;

/* cross-module surface (FUN_ ids are the permanent crosswalk).
 * ROUND-1 FIX (appc 2026-10-20): RefArrayFetch's index is a DWORD
 * (target: `push dword`, cleanup add sp,8 — 0x1d07/0x1d1a). */
extern void  far * far RefArrayFetch(void far *list, LONG idx);
                             /* FUN_10b8_0ec1 — ROUND-3 CONFIRMED (appc
                              2026-10-20: 86.40->93.60, module 138B):
                              target
                              0x1d07-0x1d14 pushes the dword idx, THEN
                              computes off (mov ax,[bp+6]; add ax,5)
                              and pushes [bp+8], ax — the far-pointer
                              evaluation order; the round-2 word-pair
                              form pushed seg first */
extern int   far   Fstrcmp(char far *a, char far *b);  /* FUN_1000_0ef4 */

/* MenuFind @ 10d0:1ce0 (FUN_10d0_1ce0) — find-by-string.
 * ROUND-1 REWRITE from the target bytes (0x1ce0..0x1d7a):
 *   - locals frame 0x10 = FOUR locals, in this order: the name copy
 *     (nm, dword [bp-6]), the index as a long (ix, [bp-0xa]), the
 *     fetched entry (e, pair [bp-0xc/-0xe]), and the label pointer
 *     read from nm+8 (lbl, pair [bp-0x12/-0x10]).
 *   - the compared strings are the far pointers stored AT name+8 and
 *     AT entry+8 — Fstrcmp(*(far*)(e+8), lbl); the draft's
 *     EntryLabel(e)/name render was wrong on both args.
 *   - the loop is a rotated while (condition at 0x1d62) with an
 *     UNSIGNED test: movsx eax,si; cmp eax,es:[bx+9]; jb.
 *   - return i rides in si (mov ax,si); miss returns mov ax,0xffff.
 *
 * ROUND-4 (seg27-finish 2026-10-20):
 * - MATCH-TEMP FIX (was 2 of the 8 divs): the target materializes the
 *   comparison into a 0/1 value and THEN tests it (0x1d48-0x1d55:
 *   `or ax,ax; jne L1; mov ax,1; jmp L2; xor ax,ax; L2: or al,al;
 *   je L3`). ROUND-5 (app-compile3 2026-10-20): the round-4 render
 *   `int match = (...); if (match)` produced the materialization BUT
 *   SPILLED it to a 5th local (chkstk 0x12 vs the target's 0x10,
 *   `mov [bp-0x14],ax; cmp word [bp-0x14],0`, module +16 B, 92.24%).
 *   The materialization WITHOUT a slot is BCC's `!x` render: the
 *   0/1 value lives in AX and `or al,al; je` tests the copy —
 *   the source form is `if (! Fstrcmp(...))`.
 * - NEW-2: the target INLINES both epilogues (found 0x1d57-0x1d60:
 *   `mov ax,si; pop si; lea sp,[bp-2]...retf`; miss 0x1d70-0x1d79) —
 *   the -O epilogue-subsumption pass merges them in our module
 *   (`jmp` to one shared tail). No source lever; the 16 B local frame
 *   puts this function in lea mode in both builds (release form
 *   matches today at 93.60%).
 * - NEW-1 note: lea-form epilogue confirmed reachable per-function
 *   here (own TU, 16 B locals > the 8 B threshold) — this module
 *   already emitted `pop si; lea sp,[bp-2]` (93.60% round 3). */
int far MenuFind(POSENODE node, char far *name)
{
    char far *nm;
    LONG ix;
    void far *e;
    char far *lbl;
    register int i = 0;

    while ((DWORD)(LONG)i < node->count) {
        nm = name;
        ix = i;
        e = RefArrayFetch((char far *)node + 5, ix);
        lbl = *(char far * far *)((char far *)nm + 8);
        if ((Fstrcmp(*(char far * far *)((char far *)e + 8), lbl) == 0) != 0)
            return i;
                             /* ROUND-6 PROMOTED (app-compile3 W4, PRBP9):
                              * 96.55% (149 B, 4 divs) — the explicit
                              * `!= 0` on the comparison keeps the 0/1
                              * materialization as an rvalue (or ax,ax;
                              * jne; mov ax,1; jmp; xor ax,ax; or al,al;
                              * je) WITHOUT a slot; the W2 `!` form and
                              * the r3 direct form both folded back to a
                              * bare or/jne (93.60), and the r4 named
                              * int materialized but spilled (92.24). */
        i++;
    }
    return -1;
}
