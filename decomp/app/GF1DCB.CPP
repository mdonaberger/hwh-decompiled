/*
 * GF1DCB.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the APIVTBL +0x254
 * commit/callback dispatcher
 * Hollywood High (1996) by Theatrix Interactive
 *
 * gap-tickets 2026-10-21 — the G27F tail run's second function; the
 * APIVTBL slot law seg27-finish §5 derived (?fn1dcb: "APIV slot +0x254,
 * then node->selection = count−1, then the node->cb call through
 * es:[bx+0x23] — a NEW APIVTBL slot law"), now byte-complete.
 *
 *   span [0x1dcb,0x1e1f)   84 B  (retf at 0x1e1e)
 *   decomp: no FUN_10d0_ body — capstone byte-walk.
 *   EH: NONE — frame 0.
 *   TU: separate from GF1DA8 (the forwarder far-calls here); the node
 *   surface is POP1AE2's popup-node layout (+0x15/0x17 popupId,
 *   +0x21 selection, +0x23 cb far ptr, +0x27/0x29 cb arg) — the same
 *   family, but no near-call evidence ties it to POP1AE2's TU; staged
 *   standalone (the window may fold it into the popup TU; no byte
 *   consequence either way — all its dispatches are indirect).
 *
 * CALLEES: none direct — two INDIRECT dispatches:
 *   APIVTBL slot +0x254 through ds:[0x4f0c] (the APIV pointer,
 *   POP1AE2.CPP's #define APIV idiom) with the node's popupId dword;
 *   the node's OWN method pointer at [0x23] (es:[bx+0x23] lcall) with
 *   the [0x27/0x29] pair.
 *
 * CUTOVER RENDER (cutover-prep 2026-10-21, ticket 3): the declared
 * placeholder is GONE — the dispatch rides POP1AE2.CPP's APIVTBL
 * extension (the `WORD (far *CommitQuery)(LONG popupId)` slot at
 * +0x254, wired there after CountCommit). The marshal is the
 * ROUND-5/ROUND-6 law verbatim: popupId is the LONG MEMBER (the
 * les + seg-first word-pair push form; the pointer-cast render
 * 386-push-dword'ed), and the slot call is a vtable-struct member
 * call (les bx,[0x4f0c]; lcall es:[bx+0x254]). POP1AE2's ROUND-6
 * note: if the compile shows the dword-push form, the TU compiles
 * as .C (the word-pair marshal is C-front-end only).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* the popup-node surface — POP1AE2.CPP's layout, tail fields */
typedef struct {
    BYTE _00[0x15];
    LONG popupId;      /* +0x15 (off low, seg high) — LONG MEMBER (the
                          POP1AE2 ROUND-5 law): the member spelling is
                          what marshals `les; push es:[bx+0x17];
                          push es:[bx+0x15]` (seg first); the pointer-
                          cast render 386-push-dword'ed */
    BYTE _19[0x8];
    WORD selection;    /* +0x21 */
    WORD cbOff;        /* +0x23 (the dword method pointer) */
    WORD cbSeg;        /* +0x25 */
    WORD cbArgOff;     /* +0x27 */
    WORD cbArgSeg;     /* +0x29 */
} POPUPNODE;
typedef POPUPNODE far *POPUPREF;

/* the APIVTBL tail view — the +0x254 slot law (seg27-finish §5),
 * now WIRED: POP1AE2.CPP's APIVTBL carries the same slot after
 * CountCommit. The member call is the exact byte render of
 * 0x1de7-0x1ef: les bx,[0x4f0c]; lcall es:[bx+0x254]. */
typedef struct {
    BYTE _00[0x254];
    WORD (far *CommitQuery)(WORD idOff, WORD idSeg);
                             /* +0x254 — one 4-byte arg in, WORD out =
                              * the selection count. R2 (band-fixes):
                              * the WORD-HALVES ABI — the C++ LONG-member
                              * spelling measured the 386 dword-push
                              * form `66 26 ff 77 15` (CutoverBoot OBJ
                              * decode); the two-WORD list marshals the
                              * target's seg-first pair (push idSeg
                              * es:[bx+0x17] FIRST, idOff es:[bx+0x15]
                              * second — same 4 stack bytes, the same
                              * one-LONG ABI to the engine callee; the
                              * ROUND-6 word-pair lever, POP1AE2 law) */
} APIVTBL;
#define APIV (*(APIVTBL far * near *)0x4f0c)

/* the node's own tail view for the cb dispatch: the method pointer
 * and its LONG arg ride the NODE (+0x23/+0x27) — the call must go
 * THROUGH the node (lcall es:[bx+0x23]) with the arg read through the
 * node seg-first (push es:[bx+0x29]; push es:[bx+0x27]); constructing
 * a local function pointer renders the shift/or dance + a local
 * call form the target does not have (the +79 concentration — both
 * cb-path byte shapes 26 ff 5f 23 / 66 26 83 7f were ABSENT from the
 * measured OBJ, CutoverBoot 2026-10-21). */
typedef struct {
    BYTE _00[0x23];
    void (far *cb)(LONG arg);   /* +0x23 — the node's own method ptr */
    LONG cbArg;                 /* +0x27 — seg-first LONG member */
} CBNODE;
#define NP18 (((POPUPNODE far *)node))
#define NPC  (((CBNODE far *)node))

/* GF1DCB @ 10d0:1dcb — CommitDispatch. Byte walk:
 *   mov ax,DGROUP (fix 0x1dcc) / 45 55 8b ec / 1e / 8e d8 / xor ax,ax /
 *   lcall F_CHKSTK (fix 0x1dd8)
 *   count = APIV->Slot254(node->popupId):
 *        les bx,[bp+6] 0x1ddc; push es:[bx+0x17] 0x1ddf; push
 *        es:[bx+0x15] 0x1de3 (the popupId dword, seg first);
 *        les bx,[0x4f0c] 0x1de7 (c4 1e 0c 4f); lcall es:[bx+0x254]
 *        0x1deb (26 ff 9f 54 02); add sp,4 0x1df0
 *   node->selection = count - 1: dec ax 0x1df3; les [bp+6] 0x1df4;
 *        mov es:[bx+0x21],ax 0x1df7
 *   if (node->cb != NULL): les [bp+6] 0x1dfb; 66 26 83 7f 23 00
 *        0x1dfe (cmp dword es:[bx+0x23],0 — the 386 dword test);
 *        je out 0x1e04 (74 15)
 *        node->cb(node->cbArg): les [bp+6] 0x1e06; push es:[bx+0x29]
 *        0x1e09; push es:[bx+0x27] 0x1e0d (the cbArg dword);
 *        les [bp+6] 0x1e11; lcall es:[bx+0x23] 0x1e14 (26 ff 5f 23);
 *        add sp,4 0x1e18
 *   out: pop ds / pop bp / dec bp / retf 0x1e1b-0x1e1e
 */
void far CommitDispatch(void far *node)
                             /* the far-pointer param: off [bp+6],
                              * seg [bp+8] — every access renders the
                              * target's les bx,[bp+6] (the -Z- law);
                              * the R1 MK_FP local + shift/or node
                              * construction is retired (the +17) */
{
    NP18->selection =
        APIV->CommitQuery(*(WORD far *)((char far *)node + 0x15),
                          *(WORD far *)((char far *)node + 0x17)) - 1;
                             /* 0x1ddc-0x1df7: the word-halves marshal
                              * (seg +0x17 pushed FIRST, off +0x15
                              * second — the direct slot-push spelling
                              * of the owner-shapes word-halves law);
                              * ONE expression: dec ax rides the return
                              * in ax and the store re-les's — the
                              * 0x1df3-0x1df7 walk, no count local */
    if (NPC->cb)
        NPC->cb(NPC->cbArg);
                             /* 0x1dfb-0x1e18: the test reads the node
                              * dword (66 26 83 7f 23 00), the arg
                              * marshals seg-first through the node,
                              * and the call is lcall es:[bx+0x23] —
                              * no constructed local function pointer
                              * (the +79's cb-path half) */
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - 84 B; the les/lcall pair: c4 1e 0c 4f (0x1de7), 26 ff 9f 54 02
 *   (0x1deb); add sp,4 (0x1df0); dec ax (0x1df3) — the dispatch line
 *   above is the render (the +0x254 slot is POP1AE2.CPP's struct).
 * - selection store es:[bx+0x21] (0x1df7); the 66-form dword test
 *   66 26 83 7f 23 00 (0x1dfe); je +0x15 (0x1e04).
 * - the cb call: pushes 0x1e09/0x1e0d, lcall es:[bx+0x23] (26 ff 5f 23,
 *   0x1e14), add sp,4 (0x1e18).
 * - APIVTBL +0x254 = the new slot law (extends the w60-popup family);
 *   POP1AE2.CPP's CountCommit slot (+0x250) precedes it.
 */
