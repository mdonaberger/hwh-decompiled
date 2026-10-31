/*
 * PSD1706.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — PoseDtor @ 10d0:1706 (FUN_10d0_1706)
 *
 *   span [0x1706,0x17a3)  157 B  (0x17a3..0x18b2 is unnamed code;
 *                                the next atlas function is at 0x18b2)
 *   pilot:  src/sprite/actor_manager.cpp:1101-1121
 *   decomp: decomp/main16_raw.c:17563-17595 (FUN_10d0_1706, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x1706..0x18b1 (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * DISCREPANCY (bytes win): store order. The bytes at 0x172b/0x1731 show
 *   mov es:[bx+2], 0       (method word, stored raw 0, NE additive
 *                          fixup -> 10d0:0x1e47)
 *   mov es:[bx], 0x1e37    (tag)
 * i.e. METHOD-WORD-FIRST, TAG-SECOND. The pilot (actor_manager.cpp:1111-1112)
 * writes tag-first, method-second — the REVERSE. THE BYTES WIN.
 *
 * The call after the tag stores is FUN_10d0_1968 = MenuCreateDrain
 * (NOT PoseReset). The decomp confirms: `FUN_10d0_1968(puVar2,uVar3)`.
 * The pilot renders it as `MenuCreateDrain(node)`. CLEAN.
 *
 * The ListDtor (FUN_10d8_0039) call: the bytes push 2 (immediate) then
 * node+5 (off) then seg — so arg0=2, arg1=node+5 (off), arg2=seg.
 * The decomp shows `FUN_10d8_0039((int)puVar2 + 5, uVar3, 2)` —
 * three args (off+5, seg, 2). For byte-identity the push order is
 * 2-then-seg-then-off+5 (top of stack = first arg = 2). So the source
 * must declare ListDtor(WORD tag, WORD seg, WORD off) OR match the
 * decomp's (off, seg, tag) order. The pilot writes `ListDtor(node+5, 2)`
 * — two args. The decomp shows three. THE DECOMP WINS on arg count.
 * FLAG: the exact arg order for ListDtor (3 args per decomp, 2 per pilot).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

typedef struct {
    WORD tag;        /* +0x00 = 0x1e37 */
    WORD methodOff;  /* +0x02 = 0x1e47 (stored raw 0, NE additive fixup) */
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
/* POSE_TAG retires (session-12 stamps): the tag rides the cast
 * index below — [2] = base+8 = 0x1e37 at target placement */

extern void far * far PoseMethods[];     /* target base 10d0:0x1e2f
                             * (fix_census t2; 0x1e47 was the stale
                             * band-placement value); 4-B elements
                             * so [2] carries the 0x1e37 tag */

/* the popup API table pointer: DGROUP:0x4f0c holds a far pointer to
 * the engine's API vtable; the calls dispatch through it
 * (les bx,[0x4f0c]; lcall es:[bx+slot]). ROUND-1 FIX (appc 2026-10-20):
 * the draft's plain extern far calls never matched — the target
 * dispatches through this table. */
typedef struct {
    BYTE _00[0x234];
    void (far *Dispose)(WORD popupOff, WORD popupSeg);   /* +0x234 */
} APIVTBL;
#define APIV (*(APIVTBL far * near *)0x4f0c)

/* cross-module surface (FUN_ ids are the permanent crosswalk).
 * ROUND-1 FIX: helpers take (OFFSET, SEGMENT) — off word pushed last
 * (top of stack = first arg = off); draft had (seg, off), reversed. */
extern void  far * far FarAlloc(WORD cb);          /* FUN_1000_402a */
extern void  far   FarFree(void far *node);
                             /* FUN_1000_3f8a — ROUND-3 CONFIRMED (appc
                              2026-10-20: 89.63->96.30, module 162B):
                              target 0x1790-0x1793 pushes [bp+8], [bp+6] */
extern void  far   ListDtor(void far *list, WORD tag);
                             /* FUN_10d8_0039 — ROUND-3 CONFIRMED (appc
                              2026-10-20): the target's
                              push sequence at 0x1766-0x1771 (push 2;
                              mov ax,[bp+6]; add ax,5; push [bp+8];
                              push ax) is the far-pointer arg form —
                              the compute-then-push interleave */
extern void  far   ListFinalize(void far *list, WORD extra);
                             /* FUN_10e0_191a — ROUND-3 CONFIRMED: target
                              0x177a-0x177f pushes 0, [bp+8], [bp+6] */
extern void  far   MenuCreateDrain(void far *node);
                             /* FUN_10d0_1968 */

/* PoseDtor @ 10d0:1706 (FUN_10d0_1706) — the pose-node destructor:
 * decrement the live count, then (when node != NULL): set method+tag
 * (METHOD-FIRST: 0x1e47 then 0x1e37, per the bytes at 0x172b/0x1731),
 * MenuCreateDrain, DISPOSE the committed popup through the API table
 * (gated on popupId != 0:0), ListDtor the interior list (+5, tag 2),
 * ListFinalize, FarFree when mode&1. (the census's "set pose mode"
 * label was wrong; map pose_dtor_1706.)
 * ROUND-1 FIX: live count via the direct near-cast (the target has
 * dec dword ss:[0x10], no pointer load); `mode` is cached in si by
 * the target (push si; mov si,[bp+0xa] before the live-count dec) —
 * render as a register local assigned first. */
void far PoseDtor(POSENODE node, WORD mode)
{
    register WORD m = mode;

    (*(long near *)0x10) -= 1;
    if (node != NULL) {
        *(void far * far *)node =
            (void far *)&PoseMethods[2];
                             /* session-12 stamps (ext27a row 7c):
                              * target 0x172b-0x1734 — les; [bx+2]<-0
                              * +ADDITIVE OFFSET(&_PoseMethods);
                              * [bx]<-lit(0x1e37 = &[2]) */
        MenuCreateDrain(node);
        if (*(long far *)&node->popupId != 0L)
            APIV->Dispose(node->popupId, node->popupSeg);
        ListDtor((char far *)node + 5, 2);
        ListFinalize(node, 0);
        if (m & 1)
            FarFree(node);
    }
}
