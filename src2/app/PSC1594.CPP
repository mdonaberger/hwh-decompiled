/*
 * PSC1594.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — PoseCtor @ 10d0:1594 (FUN_10d0_1594)
 *
 *   span [0x1594,0x160c)  120 B  (0x160c..0x1698 is the unnamed function)
 *   pilot:  src/sprite/actor_manager.cpp:1062-1082
 *   decomp: decomp/main16_raw.c:17507-17532 (FUN_10d0_1594, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x1594..0x1697 (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * DISCREPANCY (bytes win): store order. The bytes at 0x15d1/0x15d7 show
 *   mov es:[bx+2], 0       (method word, stored raw 0, NE additive
 *                          fixup -> 10d0:0x1e47)
 *   mov es:[bx], 0x1e37    (tag)
 * i.e. METHOD-WORD-FIRST, TAG-SECOND. The pilot (actor_manager.cpp:1075-1076)
 * writes tag-first, method-second — the REVERSE. The 06d8 model
 * (ACTR10D0.CPP) and the bytes agree: method-first. THE BYTES WIN.
 *
 * The ListCtor (FUN_10d8_02e2) call pushes seg-then-off+5 (the bytes
 * `push [bp+8]; add ax,[bp+6],5; push ax`) — one far pointer + no tag.
 * The pilot writes `ListCtor((char far *)node + 5)` — one far arg, no tag.
 * The decomp shows `FUN_10d8_02e2((int)param_1 + 5, param_1._2_2_)` —
 * two args (off+5, seg). For byte-identity the push order is
 * seg-then-off+5, so the source must declare ListCtor taking
 * (WORD seg, WORD off) OR a far pointer that pushes seg-first.
 * The pilot's single-far-pointer form is correct if the compiler
 * pushes seg-first for a far pointer arg. CLEAN.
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

/* the pose method table — target base 10d0:0x1e2f (fix_census t2;
 * the 0x1e47 spelling was the stale band-placement value) */
extern void far * far PoseMethods[];

/* cross-module surface (FUN_ ids are the permanent crosswalk).
 * ROUND-2/3 FIX (appc 2026-10-20): the list-family helpers take ONE
 * FAR POINTER arg — the target's compute-then-push interleave
 * (mov ax,[bp+6]; add ax,5 BEFORE push [bp+8]; push ax, ListCtor at
 * 0x15dc-0x15e5) is the far-pointer evaluation order; the round-2
 * (WORD off, WORD seg) render pushed seg first and scored worse.
 * BaseInit/PoseReset ride param slots so both forms emit identical
 * bytes there, but the family is far-pointer throughout. */
extern void  far * far FarAlloc(WORD cb);          /* FUN_1000_402a */
extern void  far   BaseInit(void far *node);       /* FUN_10e0_18d0 */
extern void  far   ListCtor(void far *list);       /* FUN_10d8_02e2 —
                              the interior RefArrayBase header at +5 */
extern void  far   PoseReset(void far *node);      /* FUN_10d0_1698 */

/* PoseCtor @ 10d0:1594 (FUN_10d0_1594) — the pose-node constructor.
 * ROUND-3 VERDICT (appc 2026-10-20, compiled + measured): LANDED —
 * 68.89% -> 91.01% hard (81/89), module 113B (r2 120, target span 120).
 * The far-pointer + one-assignment-in-condition form is CONFIRMED
 * (three-independent-site evidence held). Remaining: 8 divs + resync
 * seams 0x15ad(t+9)/0x15d7(m+3)/0x15fd(t+1) over the standing classes
 * (B×1, extra-les, F). Staged-shape text (now measured) was: the
 * target merges the null-check and the alloc into ONE
 * assignment-in-condition on the PARAMETER, storing the fresh node
 * back into the param slots ([bp+6]/[bp+8], 0x15b6-0x15b9) and
 * testing the return in registers (`or ax,dx; je 0x15fc`) — the
 * round-1/2 nested-if form kept a local and lost the param-store.
 * Expected bytes: push 0x2b; lcall; add sp,2 [B class]; mov
 * [bp+8],dx; mov [bp+6],ax; or ax,dx; je done; push [bp+8]; push
 * [bp+6]; lcall BaseInit; add sp,4; les bx,[bp+6]; mov es:[bx+2],0;
 * mov es:[bx],0x1e37 [extra-les at the store pair]; mov ax,[bp+6];
 * add ax,5; push [bp+8]; push ax; lcall ListCtor; add sp,4; push
 * [bp+8]; push [bp+6]; lcall PoseReset; add sp,4; inc dword
 * ss:[0x10] [F]; mov dx,[bp+8]; mov ax,[bp+6]; retf. */
POSENODE far PoseCtor(POSENODE node)
{
    if (node == NULL) {              /* session-13 residuals: the head
                             * test (cmp dword [bp+6],0; jne 0x15c0 =
                             * +7) — the GA025C PoseCreate shape; the
                             * target tests the incoming param BEFORE
                             * allocating (fdiff vs the 11:48 build) */
        node = (POSENODE)FarAlloc(POSE_NODE_SIZE);
        if (node == NULL)
            goto done;                /* the failed-alloc arm */
    }
    BaseInit(node);
    *(void far * far *)node =
        (void far *)&PoseMethods[2];
                             /* session-12 stamps (ext27a row 7a):
                              * target 0x15ce-0x15da — les; [bx+2]<-0
                              * +ADDITIVE OFFSET(&_PoseMethods);
                              * [bx]<-lit(0x1e37 = &[2]); the old
                              * FP_OFF form link-resolved the operand
                              * cell (0x1e0e-class literal, no record,
                              * extra les) */
    ListCtor((char far *)node + 5);
    PoseReset(node);
done:
    (*(long near *)0x10) += 1;
    return node;
}
