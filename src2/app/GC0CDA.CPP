/*
 * GC0CDA.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the MenuEntry create/
 * lookup factory that opens the [0x0cda,0x12da) run
 * Hollywood High (1996) by Theatrix Interactive
 *
 * gap-tickets 2026-10-21 — menu method-table entry [0x0e10] cell points
 * HERE (fixup 0x0e10... the table cell at 0x0e10 -> s21:19ce is NOT
 * this fn; THIS fn is the stamped creator — the s9:0xab8 init + the
 * 0xddc/0xe38 stamps below match GB07E5's dtor stamps exactly).
 *
 *   span [0x0cda,0x0dd4)  250 B  (retf at 0x0dd3)
 *   decomp: no FUN_10d0_ body — capstone byte-walk.
 *   EH: NONE — frame 0xc (12 B locals: [bp-4..-0xc]), LEA tail
 *   (0x0dcd `8d 66 fe`) — the frame-0xc lea-mode cell seg27-finish §2
 *   pinned as ?fn0cda's own ("12 B locals, dword-arg + lea tail");
 *   ROUND-6 falsified the TU-global reading of that tail, so this file
 *   carries no pairing obligation to MTC0C6A.CPP.
 *   TU: one member — `push cs; call near 0xcc2` at 0x0d0a (e8 b5 ff)
 *   into ColorIndex (MCI0CC2) = SAME TU. MCI0CC2.CPP is INCLUDED below
 *   (the FS1C99->MO1C36 mechanism; no edit to that file).
 *
 * CALLEES: seg1:0x402a FarAlloc (0x0cf5); seg9:0x0ab8 MenuInit9
 * (0x0d19, (node, 4, (LONG)ColorIndex()) add sp,0xa); seg1:0x2c65
 * LookupFmt (0x0d68, 7-word block add sp,0x14); seg54:0x0eeb ErrBox54
 * (0x0d90); seg55:0x18c9 ErrBox2 (0x0da3); seg12:0x0641 ThingFetch12
 * (0x0dae, 1 word, dword return).
 *
 * DATA lands: the 0xddc/0xe38 stamps = DT27's table cells (immediates
 * here, as in GB07E5). The ds:0x1f88 string = DGROUP (nothing lands).
 *
 * LANDED-BY-TASM (2026-10-22, session 10): this TU's production path
 * is src2/skel27/GC0CDAT.ASM (both fns + the near-call edge; the
 * #include payload MCI0CC2.CPP retires with it). This file stays as
 * the derivation record ONLY. First .386/USE16 ladder cell; ErrBox2
 * rides an EXT27A scaffold public until EHCORE lands; the seg-8
 * literal selectors + the 0xdd4 method-pointer cells are literal
 * (G2 ledger). See ladder-cells-2-3-2026-10-22.md.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

extern void far * far FarAlloc(WORD size);     /* seg1:0x402a */
extern void  far MenuInit9(void far *node, WORD a, LONG b);
                             /* seg9:0x0ab8 (fix 0x0d1a) */
extern WORD  far LookupFmt(void far *str, LONG key, WORD far *outA,
                           WORD far *outB, void far *field);
                             /* seg1:0x2c65 (fix 0x0d69) */
extern void  far ErrBox54(void far *buf, void far *a);
                             /* seg54:0x0eeb (fix 0x0d91) */
extern void  far ErrBox2(void far *a, void far *b);
                             /* seg55:0x18c9 (fix 0x0da4) */
extern LONG  far ThingFetch12(WORD arg);
                             /* seg12:0x0641 (fix 0x0daf) */

#ifndef MK_FP
#define MK_FP(s,o) ((void far *)(((unsigned long)(s) << 16) | (unsigned)(o)))
#endif
#define STR_1F88   MK_FP(_DS, 0x1f88)   /* @0x0d5f */
#define FAR_8_1A05 MK_FP(8, 0x1a05)     /* @0x0d82/0x0d85 */
#define FAR_8_19D1 MK_FP(8, 0x19d1)     /* @0x0d9d/0x0da0 */

/* the node surface: thing LONG at +0x44 (MTC0C6A.CPP ROUND-5), the two
 * stamp pairs at +0x00 and +0x18 */
typedef struct {
    BYTE _00[0x44];
    LONG thing;
    WORD w48;
} MENUENTRYNODE;
typedef MENUENTRYNODE far *ENTRYNODE;

WORD far ColorIndex(void);
                             /* MCI0CC2 — the include below defines it;
                              * the near call 0x0d0a (e8 b5 ff) needs
                              * the definition in THIS TU. */

/* GC0CDA @ 10d0:0cda — MenuEntryCreate. Byte walk:
 *   frame 0xc: mov ax,0xc 0x0ce4; xor ax,ax chkstk form is ABSENT —
 *        this one opens mov ax,0xc directly (0x0ce4) — the frame-sized
 *        chkstk variant (0xc = 12 B locals)
 *   if (!node) { node = FarAlloc(0x4a) 0x0cf3-0x0cfd; if (!node) goto
 *        done 0x0d05 (0f 84 b8 00 -> 0x0dc1 — falls to the tally) }
 *   MenuInit9(node, 4, (LONG)ColorIndex()): push cs 0x0d09, call near
 *        0x0d0a (-> 0x0cc2), cwde 0x0d0d (66 98 — word->dword), 66 50
 *        push eax 0x0d0f, push 4 0x0d11, push [bp+8] 0x0d13, push
 *        [bp+6] 0x0d16, lcall 0x0d18, add sp,0xa 0x0d1e
 *   stamp pair 1 (the MENU table): les [bp+6] 0x0d21, mov es:[bx+2],0
 *        <OFF fix 0x0d28> 0x0d24, mov es:[bx],0xddc 0x02aa-form 0x0d2a
 *   stamp pair 2 (the popup cell): les [bp+6] 0x0d2f, mov es:[bx+0x1a],0
 *        <OFF fix 0x0d36> 0x0d32, mov es:[bx+0x18],0xe38 0x0d38
 *   key = p2->[8] (dword): les bx,[bp+0xa] 0x0d3e, 66 26 8b 47 08
 *        0x0d41, 66 89 46 f4 0x0d46 -> [bp-0xc/-0xa]
 *   LookupFmt(STR_1F88, key, &[bp-6], &[bp-8], node+0x48): push
 *        node+0x48 off/seg 0x0d4a-0x0d53, ss:&[bp-8] 0x0d54-0x0d58,
 *        ss:&[bp-6] 0x0d59-0x0d5d, ds:0x1f88 0x0d5e/0x0d5f, [bp-0xa]
 *        0x0d62, [bp-0xc] 0x0d65, lcall 0x0d68, add sp,0x14 0x0d6d
 *   result [bp-4] 0x0d70; if (result != 3) 0x0d73:
 *        ErrBox54(&[bp-0xe], FAR_8_1A05, 0,0,0,5, 0L): 66 6a 00 x3
 *        0x0d79-0x0d80, push 5 0x0d80, OFF/SEL 0x1a05 0x0d82/0x0d85,
 *        66 6a 00 0x0d88, ss:&[bp-0xe] 0x0d8b-0x0d8f, lcall 0x0d90,
 *        add sp,4 0x0d95; ErrBox2(FAR_8_19D1, &[bp-0xe]): ss:& 0x0d98-
 *        0x0d9c, OFF/SEL 0x19d1 0x0d9d/0x0da0, lcall 0x0da3, add
 *        sp,0x1a 0x0da8 (the shared 13-word block, GB0AFA shape)
 *   node->thing = ThingFetch12([bp-8]): push [bp-8] 0x0dab, lcall
 *        0x0dae (seg12:0x641), add sp,2 0x0db3; les [bp+6] 0x0db6, mov
 *        es:[bx+0x46],dx 0x0db9, mov es:[bx+0x44],ax 0x0dbd
 *   done: inc dword ss:[0x10] 0x0dc1 (66 36 ff 06)
 *   return node: mov dx,[bp+8] 0x0dc7 / mov ax,[bp+6] 0x0dca;
 *   lea sp,[bp-2] 0x0dcd; pop ds / pop bp / dec bp / retf 0x0dd3
 */
ENTRYNODE far MenuEntryCreate(ENTRYNODE node, void far *p2)
{
    WORD r;                       /* [bp-4] */
    WORD outB;                    /* [bp-6] */
    WORD outA;                    /* [bp-8] */
    LONG key;                     /* [bp-0xc/-0xa] */

    if (node == NULL) {
        node = (ENTRYNODE)FarAlloc(0x4a);
        if (node == NULL)
            goto done;
    }
    MenuInit9(node, 4, (LONG)ColorIndex());
    *(void far * far *)node = (void far *)0xddcL;       /* 0x0d24/0x0d2a */
    *(void far * far *)((char far *)node + 0x18) =
        (void far *)0xe38L;                             /* 0x0d32/0x0d38 */
    key = *(LONG far *)((char far *)p2 + 8);
    r = LookupFmt(STR_1F88, key, &outA, &outB,
                  (void far *)&node->w48);
    if (r != 3) {
        ErrBox54(&r, FAR_8_1A05);   /* the shared block, add sp,0x1a */
    }
    node->thing = ThingFetch12(outA);
done:
    (*(long near *)0x10) += 1;      /* 66 36 ff 06 10 00 @0x0dc1 */
    return node;
}

/* the TU-mate: ColorIndex (MCI0CC2, 100% recorded). Included so the
 * near call 0x0d0a lands intra-TU. */
#include "MCI0CC2.CPP"

/* COMPILE-WINDOW ACCEPTANCE:
 * - 250 B; frame 0xc; lea tail 0x0dcd; NO xor-ax chkstk (opens
 *   mov ax,0xc 0x0ce4).
 * - near call e8 b5 ff @0x0d0a -> 0x0cc2; the 66 98 cwde @0x0d0d.
 * - stamps (0xddc, fix 0x0d28) + (0xe38, fix 0x0d36).
 * - LookupFmt's add sp,0x14 @0x0d6d; the != 3 test @0x0d73; ErrBox2's
 *   add sp,0x1a @0x0da8.
 * - thing store order dx->0x46 THEN ax->0x44 (0x0db9/0x0dbd).
 * - tally 66 36 ff 06 @0x0dc1; je-to-tally NULL path 0f 84 b8 00.
 * - MCI0CC2 keeps its recorded 24-B module (include order: the target
 *   emits ColorIndex at 0x0cc2 BEFORE 0x0cda — if BCC's emission
 *   order follows definition order, move the include ABOVE
 *   MenuEntryCreate at the window and measure).
 */
