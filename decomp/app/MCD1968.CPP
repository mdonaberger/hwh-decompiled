/*
 * MCD1968.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — MenuCreateDrain @ 10d0:1968 (FUN_10d0_1968)
 *
 *   span [0x1968,0x1a18)  176 B
 *   pilot:  src/sprite/actor_manager.cpp:1141-1163
 *   decomp: decomp/main16_raw.c:17627-17715 (FUN_10d0_1968, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x1968..0x1a17 (prologue..retf)
 *   EH:     src2/target/eh-shape-2026-10-20.md (the NEW-3 derivation)
 *
 * EH SHAPE (NEW-3, eh-shape-2026-10-20): same machinery family as
 * MA18B2 — the registration sequence mov ax,off / mov bx,seg / lcall
 * ___InitExceptBlock at 0x197a-0x1984 (the per-function table sits in
 * the 0x1944..0x1968 zone), the state stores `mov word
 * [bp-0x18],0xe` / `,6` wrapping the vtable destructor call
 * (0x19cb/0x19e4), and the compiler-emitted EH tail `mov ax,
 * [bp-0x24]; mov ss:[0x14],ax` at 0x1a0a-0x1a0d. The shape here is
 * the DELETE path of the same class (see MA18B2.CPP): the 3-word call
 * through vtable slot 0
 *   6a 03              push 3                  (deleting-dtor flag)
 *   ff 76 fc / ff 76 fa  push e2.seg, e2.off   (this)
 *   c4 5e fa / 26 c4 1f  les bx,[bp-6]; les bx,es:[bx]  (vtable)
 *   26 ff 1f            lcall es:[bx]
 * is exactly BCC 4.52's `delete e2` for a class with a virtual dtor
 * (state armed 0xe before it, disarmed 6 after — 0x19cb/0x19e4).
 * The old draft rendered it as a raw vtable-slot call with a hand-
 * pushed 3; the delete form is the byte-identical canonical render.
 *
 * FLAG retired (round 1, kept as decode evidence): the drain loop
 * itself is the pilot's clean form — while (count != 0) { entry =
 * RemoveAt(list, 0); if (entry) { TallyFree(entry); delete entry; } }
 * selection = 0. The decomp (17627-17715) is frame-garbled ("Stack
 * frame is not setup normally") — the EH park slot [bp-0x24] is
 * runtime-written, which is what garbles it.
 *
 * R4 DISPOSITION (owner-shapes 2026-10-21): the module is ALREADY
 * SIZE-EXACT at the zone level and needs NO source edit. The realized
 * OBJ (SKEL27) = 36-B module-head EH block + the 212-B function = 248
 * B; the target zone = the SAME two runs (the function [1968,1a18)
 * 212 + its block [1944,1968) 36) = 248. The gap-tickets per-module
 * table's "+36" row compared the module against the FUNCTION span
 * only while the block run was listed separately — a span-convention
 * artifact, not drift. (The header's "176 B" span line above is the
 * stale round-2 reading; the coverage-map census value is 212.) The
 * -83 content drift over the band therefore shrinks by 36 once the
 * spans are counted zone-consistently (MEI1380's 698 already includes
 * its tables; MCD1968's 248 includes its block).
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
    WORD dataOff;    /* +0x05 interior RefArrayBase header */
    WORD dataSeg;    /* +0x07 */
    LONG count;      /* +0x09 */
    BYTE _0d[8];     /* +0x0d..+0x14 — ROUND-1 FIX (appc 2026-10-20):
                         8 bytes sit between count and popupId; the
                         target stores +0x15/+0x21/+0x23/+0x27, all +8
                         over the draft layout */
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
 * ROUND-1 FIX retained (appc 2026-10-20): RefArrayRemoveAt's index is
 * a LONG (the dword 0 push at 0x1987, cleanup add sp,8); the release
 * call is the THREE-word (entryOff, entrySeg, 0) form at 0x19b1 whose
 * word return feeds the live count (movzx; add dword ss:[0x10],
 * 0x19c1/0x19c5). ROUND-3 STAGED (unverified): far-pointer form for
 * the list argument (target 0x198a-0x1993 computes off = [bp+6]+5
 * and pushes [bp+8], ax). */
extern void  far * far RefArrayRemoveAt(void far *list, LONG idx);
                             /* FUN_1020_0aa1 */
extern WORD  far   TallyFree(WORD entryOff, WORD entrySeg, WORD extra);
                             /* FUN_11b0_030b — 3-word form; word return
                              * is added to the live count */

/* MenuEntry — the EH-carrying class (NEW-3 shape, see MA18B2.CPP).
 * This TU only needs the DELETE side: the virtual dtor (vtable slot
 * 0, the compiler's deleting-dtor form — the flag 3 the target
 * pushes at 0x19d0) is what forces the registration + state
 * machinery around the delete. */
class MenuEntry {
public:
    virtual ~MenuEntry();                    /* vtable slot 0 */
};

/* MenuCreateDrain @ 10d0:1968 (FUN_10d0_1968) — menu create/drain:
 * while the interior count (+9) is non-zero: RefArrayRemoveAt(node+5,
 * 0L); when an entry comes back: TallyFree(entryOff, entrySeg, 0)
 * (+= its return into the live count), then `delete e2` — the
 * virtual deleting dtor through vtable slot 0 (armed region, state
 * 0xe/6 at 0x19cb/0x19e4); finally zero the selection +0x21 and let
 * the EH tail pop the except-frame chain (0x1a0a-0x1a0d; NO source
 * statement — compiler-emitted).
 *
 * COMPILE-WINDOW ACCEPTANCE (eh-shape-2026-10-20 §5): module opens
 * mov ax,0x26 / lcall F_CHKSTK / mov ax,off / mov bx,seg / lcall
 * ___InitExceptBlock / eb 64 (the while-rewrite jump), the loop body
 * carries the push-0-then-far-ptr RemoveAt form, the armed delete
 * region 6a 03 / ff 76 fc / ff 76 fa / c4 5e fa / 26 c4 1f /
 * 26 ff 1f / 83 c4 06 flanked by c7 46 e8 0e 00 / c7 46 e8 06 00,
 * and the tail c4 5e 06 / 66 26 83 7f 09 00 / 75 05 / b8 01 00 /
 * eb 02 / 33 c0 / 0a c0 / 74 86 / c4 5e 06 / 26 c7 47 21 00 00 /
 * 8b 46 dc / 36 a3 14 00 / 8d 66 fe / 1f 5d 4d cb.
 *
 * ROUND R1-R2 VERDICT (appc 2026-10-20, vm-windows): frame 0x26,
 * registration, {0xe,6}@[bp-0x18], 20-B table and the armed vtable
 * region all LAND; frame word 0x2a vs 0x26 resolved by the
 * single-variable render (e2 = (MenuEntry far *)RefArrayRemoveAt(...)
 * — the separate void* e1 + cast created a third slot). The virtual
 * view is REQUIRED: the non-virtual probe cell (MCDV6) loses the
 * machinery entirely (no registration/arm/disarm).
 *
 * NEW-5 VERDICT (app-window2 2026-10-20, 4 boots, refined tuple):
 * fresh % measured: 84.17% hard (117/139) on [0x1968,0x1a18), module
 * 248B (anch "in"). The ranked delete-form levers are ALL
 * byte-inert: (b) base-scoped `delete (MenuBase far *)e2` with the
 * vdtor hoisted into a base — byte-identical 248B module; (b')
 * vdtor-in-base + delete through the DERIVED pointer — byte-identical.
 * BCC emits the direct-dtor(flag 0) + `__GetPolymorphicDTC` pre-arm
 * block regardless of base scoping or derivation view; -O1 cell —
 * REFUTED (252B, +4B si/di ring, hard 115/136, no EH delta; the
 * while-rewrite jump widths `e9/0f 85` vs the target's `eb/short-chain`
 * ride on the block's size inflation). The three NEW-5 residuals (the
 * GetPolymorphicDTC pre-arm block beside the armed vtable call, the
 * call-form tail, and MA's RefCount slot — see MA18B2.CPP) are BCC
 * 4.52 codegen CONSTANTS for this class shape; NEW-5 stays OPEN as a
 * codegen-constant class. Remaining known classes in the divs: the
 * while-rewrite `e9 8f 00` vs `eb 64` (block-shifted), the `0f 85`
 * long-jne vs the short-je chain, standing F-class ss:-overrides. */
void far MenuCreateDrain(POSENODE node)
{
    MenuEntry far *e2;

    while (*(long far *)((char far *)node + 9) != 0) {
        e2 = (MenuEntry far *)RefArrayRemoveAt((char far *)node + 5, 0L);
        if (e2 != NULL) {
            (*(long near *)0x10) +=
                (WORD)TallyFree(FP_OFF(e2), FP_SEG(e2), 0);
            delete e2;
        }
    }
    node->selection = 0;
}
