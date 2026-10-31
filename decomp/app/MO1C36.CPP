/*
 * MO1C36.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — MenuOpen @ 10d0:1c36 (FUN_10d0_1c36)
 *
 *   span [0x1c36,0x1c99)  99 B
 *   pilot:  src/sprite/actor_manager.cpp:1243-1259
 *   decomp: decomp/main16_raw.c:17931-17959 (FUN_10d0_1c36, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x1c36..0x1c98 (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * FLAG: the out-of-range return. The decomp writes
 *   `return (int)(char)((uint)param_2 >> 8) << 8;`
 * which is `(int)(char)(idx >> 8) << 8` — take the HIGH BYTE of idx,
 * sign-extend to int, then left-shift 8. This is the asm's "AH<<8
 * garbage-in-register" path — the return register's high byte is
 * whatever idx's high byte was, and the low byte is 0. The pilot
 * renders it verbatim. The decomp's `*(ulong *)(iVar4 + 9) <= uVar3`
 * is the bounds check (count <= idx, unsigned compare). The pilot
 * matches.
 *
 * The +0x250 commit: the bytes push (selection+1) then popupSeg then
 * popupOff — so the args are (popupOff, popupSeg, selection+1). The
 * decomp shows `(**ppcVar1)(0x1000, popupOff, popupSeg, selection+1)`
 * — 4 args (the 0x1000 is the patched reloc pair, the decomp's
 * frame-garble artifact). The pilot writes 3 args (popupOff, popupSeg,
 * selection+1). THE BYTES WIN: the 0x1000 is a reloc pair, not a real
 * arg. The pilot's 3-arg form is correct.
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
    LONG popupId;    /* +0x15 (off low, seg high) — ROUND-5 (app-compile3
                         2026-10-20): a LONG MEMBER, not a word pair.
                         The target's arg block is `les; push [0x17];
                         push [0x15]` (word pair after one les); the
                         round-4 pointer-cast render compiled to a 386
                         `66 ff 77 15` push-dword (92.13%). Plain member
                         reads re-les per argument = the target form. */
    WORD labels[4];  /* +0x19..+0x1f */
    WORD selection;  /* +0x21 */
    WORD cbOff;      /* +0x23 */
    WORD cbSeg;      /* +0x25 */
    WORD argOff;     /* +0x27 */
    WORD argSeg;     /* +0x29 */
} PoseNode;
typedef PoseNode far *POSENODE;

/* the popup API table pointer: DGROUP:0x4f0c holds a far pointer to
 * the engine's API vtable; the calls dispatch through it
 * (les bx,[0x4f0c]; lcall es:[bx+slot]). ROUND-1 FIX (appc 2026-10-20):
 * the draft's plain extern far call never matched — the target
 * dispatches CountCommit through this table.
 * ROUND-4 (seg27-finish 2026-10-20): the target's arg block pushes
 * count FIRST then the id PAIR with ONE les serving both words
 * (0x1c3c-0x1c4f: les; mov ax,es:[bx+0x21]; inc ax; push ax; les;
 * push es:[bx+0x17]; push es:[bx+0x15]) — the id is ONE LONG argument
 * (dword pushed high-word-first), not two word args (which force a les
 * per field read; the old render had 3 les where the target has 2).
 * Prototype: (LONG popupId, WORD count); add sp,6 = 3 words ✓. */
typedef struct {
    BYTE _00[0x250];
    void (far *CountCommit)(LONG popupId, WORD count);
                             /* +0x250 — ROUND-6 (app-compile3 2026-10-20): the
                              * target's id arg = `les; push [0x17]; push [0x15]` —
                              * the C-front-end word-pair marshal; every C++ spelling
                              * (prototyped/cast/member/()/...) emits the 386
                              * push-dword (93 B module, 92.13%). Compile as .C. */
                             /* +0x250 — ROUND-6 (app-compile3 W3):
                              * UNPROTOTYPED (K&R) field: the target's id
                              * arg = `les; push [0x17]; push [0x15]`
                              * (old-ABI word-pair marshal); the
                              * prototyped (LONG, WORD) marshal emitted a
                              * 386 push-dword (W1/W2: 93 B, 92.13%). */
} APIVTBL;
#define APIV (*(APIVTBL far * near *)0x4f0c)

/* MenuOpen @ 10d0:1c36 (FUN_10d0_1c36) — select/open: bounds
 * idx < count(+9); store +0x21; if committed, +0x250 with idx+1 (the
 * engine side is HH16 10c0:082f: bounds + store + LB_DELETESTRING).
 * (the census's "get actor at point" label was wrong; map
 * menu_open_1c36.)
 * ROUND-1 FIX: the target's returns are `mov al,0` / `mov al,1` —
 * the out-of-range path is a plain `return 0` and the success path
 * `return 1`, both as a char-width return; the decomp's
 * `(char)(idx>>8)<<8` AH<<8 render was register garbage, not source.
 * ROUND-4 (seg27-finish 2026-10-20), NEW-2: the target INLINES the
 * epilogue at the early return (`mov al,0; pop si; pop ds; pop bp;
 * dec bp; retf` at 0x1c43-0x1c49) and repeats it on the success path
 * (0x1c8c-0x1c98) — the -O epilogue-subsumption pass merges them in
 * our module (`jmp` to one shared tail, the recorded 3 B cell). The
 * jb displacement self-heals with the inline form. No source lever
 * for the guard return; the early return here is the one
 * shared-tail-vs-inline cell whose target shape is inline. */
char far MenuOpen(POSENODE node, int idx)
{
    register int i = idx;

    if ((DWORD)node->count <= (DWORD)i)
        return 0;
    node->selection = (WORD)i;
    if (node->popupId != 0)
        APIV->CountCommit(node->popupId,
                          (WORD)(node->selection + 1));
    return 1;
}
