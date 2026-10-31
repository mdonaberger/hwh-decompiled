/*
 * GA025C.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the POSE-CLASS family of
 * the G27A run (five functions + the class method table)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * LANDED-BY-TASM (session 13): this TU's render is retired from the
 * band link by src2/skel27/GA025CT.ASM (the pose-class ladder cell,
 * 543 B = 515 code + the 28-B method table folded in; predictor 0
 * hard diffs, 28/28 record sites exact). Residual classes closed:
 * si-frame inversion, pop-cx, or->cmp re-test, ss-prefix drop,
 * 74-00 empty-if, the PCM27 fill. See
 * src2/target/ord27-residuals-2026-10-22.md.
 *
 * gap-tickets 2026-10-21. decomp: no FUN_10d0_ bodies at any of these
 * offsets (Ghidra skipped the prefix) — capstone byte-walk only.
 *
 *   GA025C PoseCreate  @ 10d0:025c  272 B  [0x025c,0x036c)
 *   GA036C PoseDestroy @ 10d0:036c  109 B  [0x036c,0x03d9)
 *   GA03D9 PoseReset1  @ 10d0:03d9   86 B  [0x03d9,0x042f)
 *   GA042F PoseQuery99 @ 10d0:042f   27 B  [0x042f,0x044a)
 *   GA044A PoseNoop    @ 10d0:044a   21 B  [0x044a,0x045f)
 *   DATA  PoseClassMethods          29 B  [0x045f,0x047c)  (+ the
 *         unit-2 EH block tail [0x047c,0x04c4) — NOT this TU's; the
 *         block is GA04C4.CPP's module EH block, see that file)
 *
 * ONE TU evidence: the class table sits at [0x045f,0x047c), AFTER the
 * last function (BCC emits a TU's far statics behind its functions —
 * source order = segment order 0x025c..0x044a, table, end). No member
 * near-calls another (all callees are far), so the near-call proof is
 * unavailable; the table membership is the cohesion evidence
 * (?-hypothesis, single merge candidate).
 *
 * The class pointer stamped into every object (GA025C 0x02a1-0x02ad,
 * GA036C 0x038e-0x039a):
 *   mov word es:[bx], 0x467          — the offset as an IMMEDIATE
 *   mov word es:[bx+2], 0            — OFF fixup 0x02a8/0x0395 -> s27
 * i.e. the far value seg27:0x0467 = &PoseClassMethods[2] (entries are
 * 4 B: 0x045f + 2*4 = 0x0467). Table content (fixups):
 *   [0] 0x045f -> s26:0x1068        (external method — seg 26)
 *   [1] 0x0463 NULL (00 00 00 00, no fixup)
 *   [2] 0x0467 -> s27:0x036c  PoseDestroy
 *   [3] 0x046b -> s27:0x03d9  PoseReset1
 *   [4] 0x046f -> s27:0x042f  PoseQuery99
 *   [5] 0x0473 -> s7:0x03ae   (external method — seg 7)
 *   [6] 0x0477 -> s27:0x044a  PoseNoop
 * The stamped view starts at entry [2] — the dispatcher that receives
 * the stamp lands on the destroy slot first (?-reading).
 *
 * CALLEES: seg1:0x402a FarAlloc (0x0277); seg7:0x025c PoseInit7
 * (0x0299, (node, w[bp+0xa], 1, 2, -1) — 5 args, add sp,0xc);
 * seg34:0x0e42 TextListInit (0x02bc, (node+0x16, 0L)); seg34:0x10a6
 * ListAppendStr (0x02e4, 0x0300, 0x031c, 0x0338, 0x0354 — (node+0x16,
 * ds:<str>) 2-word args); seg34:0x0f3c EntryRelease (0x03a8);
 * seg7:0x0303 PoseCleanup7 (0x03b8, (node, 0)); seg1:0x3f8a FarFree
 * (0x03cc/0x0840); seg7:0x04db PoseField7 (0x03fc, (node, 0xa,
 * node+0x16) add sp,0xa); seg7:0x0584 PoseMode7 (0x040e, 0x0420,
 * (node, 1, 0) / (node, 3, 0) add sp,8).
 *
 * DGROUP literals (ds-absolute near-abs idiom, zero fixups — the
 * established render): strings ds:0x1e5c (0x02d7), 0x1e7d (0x02f3),
 * 0x1eb5 (0x030f), 0x1efc (0x032b), 0x1f52 (0x0347); the live-objects
 * tally ss:[0x10] (inc 0x035c, dec 0x0381); ss:[0x14] untouched here.
 *
 * EH: NONE — all five open xor ax,ax / lcall F_CHKSTK (frame 0) and
 * carry no registration trio (the [0x0457,0x0459) masked cells inside
 * the run dump are GA044A's own chkstk operand, not a block).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

extern void far * far FarAlloc(WORD size);
                             /* seg1:0x402a (fix 0x0277) */
extern void  far FarFree(void far *p);
                             /* seg1:0x3f8a (fixes 0x03cc) */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c (fix 0x03a9) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 (fix 0x02bd) */
extern void  far ListAppendStr(void far *list, void far *str);
                             /* seg34:0x10a6 (fixes 0x02e5, 0x0301,
                              * 0x031d, 0x0339, 0x0355) */
extern LONG  far PoseInit7(void far *node, WORD kind, WORD a, WORD b,
                           WORD c);
                             /* seg7:0x025c (fix 0x029a) */
extern void  far PoseCleanup7(void far *node, WORD flag);
                             /* seg7:0x0303 (fix 0x03b9) */
extern void  far PoseField7(void far *node, WORD idx, void far *field);
                             /* seg7:0x04db (fix 0x03fd) */
extern void  far PoseMode7(void far *node, WORD mode, WORD val);
                             /* seg7:0x0584 (fixes 0x040f, 0x0421) */

/* the far string cells (DGROUP ds-absolute; content is DGROUP's, not
 * seg 27's — nothing lands here) */
#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                          (unsigned)(ofs)))
#endif
#if !defined(__BORLANDC__)
#define _DS 0                    /* host-parse guard (session 13): the
                             * mandated g++ line has no Borland dos.h
                             * _DS; value inert under the host parse */
#endif
#define STR_DEFAULT  MK_FP(_DS, 0x1e5c)   /* ds 0x1e5c @0x02d7 */
#define STR_BIT0     MK_FP(_DS, 0x1e7d)   /* ds 0x1e7d @0x02f3 */
#define STR_BIT2     MK_FP(_DS, 0x1eb5)   /* ds 0x1eb5 @0x030f */
#define STR_BIT1     MK_FP(_DS, 0x1efc)   /* ds 0x1efc @0x032b */
#define STR_BIT3     MK_FP(_DS, 0x1f52)   /* ds 0x1f52 @0x0347 */

void far * far PoseDestroy(void far *node, WORD flags);
WORD far  far PoseReset1(void far *node);
void far PoseQuery99(void far *node, WORD a, WORD b, WORD c);
void far PoseNoop(void);

/* the class method table — the [0x045f,0x047c) run. far static in THIS
 * TU (the stamps reference &table[2] = seg27:0x0467: immediate offset
 * 0x467 + segment fixup, exactly what a far-static address renders). */
extern void far * far PoseClassMethods[7];
/* definition staged for the merged TU (8.3-safe assembler-equivalent):
 *   void far * far PoseClassMethods[7] = {
 *       (void far *)mkFar(26, 0x1068), NULL,
 *       (void far *)PoseDestroy, (void far *)PoseReset1,
 *       (void far *)PoseQuery99, (void far *)mkFar(7, 0x03ae),
 *       (void far *)PoseNoop };
 * (the two external slots are link-time far data — the OMF far-static
 * initialization path; staged, not compiled this window) */

/* GA025C @ 10d0:025c — PoseCreate. Byte walk:
 *   xor ax,ax chkstk 0x0266-0x026c (frame 0)
 *   if (!node) { node = FarAlloc(0x26) 0x0274-0x027d; if (!node) goto
 *        done 0x0286 (0f 84 d2 00 -> 0x035c — the NULL falls THROUGH
 *        to the tally, no early return) }
 *   PoseInit7(node, w[bp+0xa], 1, 2, -1) 0x028a-0x029e (push -1,2,1,
 *        [bp+0xa],[bp+8],[bp+6]; add sp,0xc)
 *   node->classPtr = seg27:0x0467: les bx,[bp+6] 0x02a1, mov
 *        es:[bx+2],0 <OFF fix 0x02a8> 0x02a4, mov es:[bx],0x467
 *        0x02aa
 *   TextListInit(node+0x16, 0L) 0x02af-0x02c1 (66 6a 00 dword push
 *        0x02af, node+0x16 lea/add 0x02b2-0x02b5; add sp,8)
 *   node->[6] = 0xe 0x02c4-0x02ca; node->[8] = 0xd 0x02cd-0x02d3
 *   ListAppendStr(node+0x16, STR_DEFAULT) 0x02d6-0x02e9
 *   flag ladder on [bp+0xc] (test byte, je next): bit0 -> STR_BIT0
 *        0x02ec-0x0305; bit2 -> STR_BIT2 0x0308-0x0321; bit1 ->
 *        STR_BIT1 0x0324-0x033d; bit3 -> STR_BIT3 0x0340-0x0359
 *        (NOTE the bit order 1,4,2,8 — as decoded)
 *   done: inc dword ss:[0x10] 0x035c (66 36 ff 06 — the live-objects
 *        tally, incremented even on the NULL path)
 *   return node: mov dx,[bp+8] 0x0362 / mov ax,[bp+6] 0x0365;
 *   pop ds / pop bp / dec bp / retf 0x0368-0x036b
 *
 * FLAG (66-form): `inc dword ss:[0x10]` renders 66 36 ff 06 10 00 —
 * the 386 dword form IS present in this TU (unlike the Z-run) — the
 * two generations coexist in one band; keep the plain dword idiom.
 */
void far * far PoseCreate(void far *node, WORD kind, WORD flags)
{
    if (node == NULL) {
        node = FarAlloc(0x26);
        if (node == NULL)
            goto done;
    }
    PoseInit7(node, kind, 1, 2, -1);
    *(void far * far *)node =
        (void far *)&PoseClassMethods[2];
    TextListInit((char far *)node + 0x16, NULL);
    *(WORD far *)((char far *)node + 6) = 0xe;
    *(WORD far *)((char far *)node + 8) = 0xd;
    ListAppendStr((char far *)node + 0x16, STR_DEFAULT);
    if (flags & 1) ListAppendStr((char far *)node + 0x16, STR_BIT0);
    if (flags & 4) ListAppendStr((char far *)node + 0x16, STR_BIT2);
    if (flags & 2) ListAppendStr((char far *)node + 0x16, STR_BIT1);
    if (flags & 8) ListAppendStr((char far *)node + 0x16, STR_BIT3);
done:
    (*(long near *)0x10) += 1;     /* 66 36 ff 06 10 00 @0x035c */
    return node;
}

/* GA036C @ 10d0:036c — PoseDestroy (the create's mirror).
 *   push si 0x037d; si = [bp+0xa] 0x037e (flags, register-carried)
 *   dec dword ss:[0x10] 0x0381 (66 36 ff 0e — tally decremented FIRST,
 *        before the null test)
 *   if (!node) goto out 0x038c (je 0x3d4)
 *   node->classPtr = seg27:0x0467 (re-stamp! 0x038e-0x039a — the SAME
 *        stamp as create; a kill-marker rewrite, byte-identical cells)
 *   EntryRelease(node+0x16, 2) 0x039c-0x03ad (add sp,6)
 *   PoseCleanup7(node, 0) 0x03b0-0x03bd (add sp,6)
 *   if (si & 1) FarFree(node) 0x03c0-0x03d1 (test si,1 0x03c0; push
 *        [bp+8],[bp+6] 0x03c6/0x03c9; lcall seg1:0x3f8a; add sp,4)
 *   out: pop si 0x03d4 / pop ds / pop bp / dec bp / retf 0x03d8
 */
void far * far PoseDestroy(void far *node, WORD flags)
{
    (*(long near *)0x10) -= 1;     /* 66 36 ff 0e 10 00 @0x0381 */
    if (node) {
        *(void far * far *)node =
            (void far *)&PoseClassMethods[2];
        EntryRelease((char far *)node + 0x16, 2);
        PoseCleanup7(node, 0);
        if (flags & 1)
            FarFree(node);
    }
    return node;
}

/* GA03D9 @ 10d0:03d9 — PoseReset1 (the table's [3]).
 *   PoseField7(node, 0xa, node+0x16) 0x03ea-0x0401 (push [bp+8],
 *        node+0x16 lea 0x03ea-0x03ed, push 0xa, [bp+8],[bp+6]; add
 *        sp,0xa)
 *   PoseMode7(node, 1, 0) 0x0404-0x0413 (add sp,8)
 *   PoseMode7(node, 3, 0) 0x0416-0x0425 (add sp,8)
 *   return 1: mov ax,1 0x0428; pop ds/pop bp/dec bp/retf 0x042b-0x042e
 */
WORD far  far PoseReset1(void far *node)
{
    PoseField7(node, 0xa, (char far *)node + 0x16);
    PoseMode7(node, 1, 0);
    PoseMode7(node, 3, 0);
    return 1;
}

/* GA042F @ 10d0:042f — PoseQuery99 (the table's [4]). 27 B.
 *   cmp word [bp+0xe],0x63 0x0440; je +0 0x0444 (74 00 — the branch
 *        target IS the next instruction: a degenerate empty-if)
 *   pop ds / pop bp / dec bp / retf 0x0446-0x0449
 * FLAG (generation cell): BCC 4.52 emits the dead compare + 74 00 only
 * from a source-side empty statement (`if (c == 'c') ;`). If the
 * compile peephole drops it, the 27-B pin fails and the row is a
 * named-constant residual — do NOT invent a body to fill it.
 */
void far PoseQuery99(void far *node, WORD a, WORD b, WORD c)
{
    if (c == 0x63) {
        /* empty in the target: 74 00 @0x0444 */
    }
}

/* GA044A @ 10d0:044a — PoseNoop (the table's [6]). 21 B.
 *   mov ax,DGROUP (fix 0x044b) / 45 55 8b ec / 1e / 8e d8 / xor ax,ax /
 *   lcall F_CHKSTK (fix 0x0457) / pop ds / pop bp / dec bp / retf
 *   0x045b-0x045e. The 21-B empty function; its chkstk operand cells
 *   are the masked head of the [0x0457,0x04c4) data run.
 */
void far PoseNoop(void)
{
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - module = 272+109+86+27+21 = 515 B + the 29-B table (+pads); spans
 *   [0x025c,0x036c)/[0x036c,0x03d9)/[0x03d9,0x042f)/[0x042f,0x044a)/
 *   [0x044a,0x045f) exact; table [0x045f,0x047c).
 * - the create/destroy stamp cells: mov es:[bx],0x467 (0x02aa/0x0397)
 *   with the OFF fixup one word later (0x02a8/0x0395).
 * - the flag ladder order 1,4,2,8 with je-skip form 74 16 (0x02f0/
 *   0x030c/0x0328/0x0344).
 * - tallies: 66 36 ff 06 (inc @0x035c) / 66 36 ff 0e (dec @0x0381).
 * - PoseQuery99's 74 00 (0x0444) and PoseNoop's 21-B body.
 * - the two external table slots stay EXTDEF-linked (s26:0x1068,
 *   s7:0x03ae) — they resolve through EXT27 additions at the window
 *   (add to the stub list if the band demands them; NOT this ticket).
 */
