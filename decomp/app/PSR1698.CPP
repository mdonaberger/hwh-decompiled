/*
 * PSR1698.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — PoseReset @ 10d0:1698 (FUN_10d0_1698)
 *
 *   span [0x1698,0x1706)  110 B
 *   pilot:  src/sprite/actor_manager.cpp:1084-1099
 *   decomp: decomp/main16_raw.c:17536-17558 (FUN_10d0_1698, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x1698..0x1705 (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* Pose-list node — 0x2b bytes; the popup machinery's container.
 * Layout pinned by the decoded laws (seg10d0.rs; the pilot's evidence). */
typedef struct {
    WORD tag;        /* +0x00 = 0x1e37 */
    WORD methodOff;  /* +0x02 = 0x1e47 (stored raw, NE additive fixup) */
    BYTE mode;       /* +0x04 the show/hide latch byte */
    WORD dataOff;    /* +0x05 interior RefArrayBase header, far data */
    WORD dataSeg;    /* +0x07 */
    LONG count;      /* +0x09 interior RefArrayBase count */
    BYTE _0d[8];     /* +0x0d..+0x14 — ROUND-1 FIX (appc 2026-10-20):
                         8 bytes sit between count and popupId; the
                         target stores +0x15/+0x21/+0x23/+0x27, all +8
                         over the draft layout (constant displacement
                         deltas in PSR1698/MTL1A18/SC1D7B round 1) */
    WORD popupId;    /* +0x15 committed engine-popup id far, offset */
    WORD popupSeg;   /* +0x17 (0:0 = none) */
    WORD labels[4];  /* +0x19..+0x1f the four-word label block */
    WORD selection;  /* +0x21 selection word */
    WORD cbOff;      /* +0x23 callback far, offset */
    WORD cbSeg;      /* +0x25 */
    WORD argOff;     /* +0x27 argument far, offset */
    WORD argSeg;     /* +0x29 */
} PoseNode;          /* POSE_NODE_SIZE = 0x2b */
typedef PoseNode far *POSENODE;

#define POSE_NODE_SIZE 0x2b
#define POSE_TAG       0x1e37
#define POSE_METHODS   0x1e47

/* PoseReset @ 10d0:1698 (FUN_10d0_1698) — clears the node for reuse:
 * popup id 0:0, latch = 1, selection 0, callback/arg pairs 0, labels
 * 0. Store order per the bytes: dword +0x15, byte +0x04, word +0x21,
 * dword +0x23, dword +0x27, then words +0x19/+0x1b/+0x1d/+0x1f. */
void far PoseReset(POSENODE node)
{
    *(long far *)&node->popupId = 0L;
    node->mode = 1;
    node->selection = 0;
    *(long far *)&node->cbOff  = 0L;
    *(long far *)&node->argOff = 0L;
    node->labels[0] = 0;
    node->labels[1] = 0;
    node->labels[2] = 0;
    node->labels[3] = 0;
}
