/*
 * SC1D7B.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — SetCallbacks @ 10d0:1d7b (FUN_10d0_1d7b)
 *
 *   span [0x1d7b,0x1e2f)  180 B  (ends at 0x1e2e; the pose method table
 *                                begins at 0x1e2f)
 *   pilot:  src/sprite/actor_manager.cpp:1295-1303
 *   decomp: decomp/main16_raw.c:18011-18025 (FUN_10d0_1d7b, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x1d7b..0x1e2e (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * CLEAN: the decomp shows `*(undefined4 *)(node+0x23) = param_2;
 * *(undefined4 *)(node+0x27) = param_3` — two dword stores. The
 * pilot writes `*(long far *)&node->cbOff = callback; *(long
 * far *)&node->argOff = argument` — the same. The decomp's param_1
 * is the node (undefined4 = far pointer), param_2 = callback (dword),
 * param_3 = argument (dword). The pilot matches.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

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

/* SetCallbacks @ 10d0:1d7b (FUN_10d0_1d7b) — two-field setter: the
 * callback/argument far pairs at +0x23/+0x27. (the census's "sort by
 * z-order" label was wrong — no sorting; map set_callbacks_1d7b.) */
void far SetCallbacks(POSENODE node, LONG callback, LONG argument)
{
    *(long far *)&node->cbOff  = callback;
    *(long far *)&node->argOff = argument;
}
