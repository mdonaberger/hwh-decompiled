/*
 * MTL1A18.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — SetLabels @ 10d0:1a18 (FUN_10d0_1a18)
 *
 *   span [0x1a18,0x1a68)  80 B
 *   pilot:  src/sprite/actor_manager.cpp:1165-1174
 *   decomp: decomp/main16_raw.c:17717-17741 (FUN_10d0_1a18, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x1a18..0x1a67 (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * CLEAN: the bytes copy four far words from the source (es:[si],
 * es:[bx+2], es:[bx+4], es:[bx+6]) into node+0x19/+0x1b/+0x1d/+0x1f,
 * in order. The pilot writes the same. The decomp's frame-garble
 * (the "Stack frame is not setup normally" warning) obscures the
 * source pointer, but the store order matches.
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

/* SetLabels @ 10d0:1a18 (FUN_10d0_1a18) — set label block +0x19..+0x1f
 * from the four far words. (map set_labels_1a18.) */
void far SetLabels(POSENODE node, WORD far *labels)
{
    node->labels[0] = labels[0];
    node->labels[1] = labels[1];
    node->labels[2] = labels[2];
    node->labels[3] = labels[3];
}
