/*
 * FT03F9.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x03f9 - the scene
 * click dispatcher (fn06, 302 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn06 [0x03f9,0x0527) 302 B - SceneClick(this, w1, w2, which):
 *   CHK(0x32) 0x0403; EH ON (cell [bp-0x24], ladder 6; ax=seg
 *   bx=0x3eb, lcall seg55:0 0x0410..0x041a); si=which 0x040d;
 *   TextListInit([bp-0x12], 0) 8-word 0x0420..0x042d; which == 0x63
 *   -> tail 0x0430 (0f 84 d1 00 at 0x0433); SceneGet/SceneReset
 *   pair lcalls seg40:0x2111 + seg40:0xcad 0x0437..0x0454 ->
 *   [bp-0x34]; which==3 -> 0x0460 (0f 85 8a 00 jne 0x4ee - the
 *   386-branch row); arm 3: DynListOp(this, 3, 1) lcall seg7:0x6ab
 *   0x0464..0x0473 (add sp,8) -> ax-1 -> di; loop di >= 0:
 *   SceneCell(sc, di) lcall seg12:0x8e6 (FUN_1058_08e6) 0x047d..
 *   0x0489 (add sp,6); the THREE-WAY literal switch on this->+0x1a:
 *   0 -> ds:0x2090, 1 -> ds:0x209b, else ds:0x20a5 (the push
 *   ds/imm chains 0x048c..0x04b0); EntryAdopt([bp-0x12] <- lit)
 *   lcall seg34:0x10a6 0x04b0..0x04ba; SceneApply(sc, [bp-0x12])
 *   lcall seg40:0x204a 0x04c2..0x04cf (add sp,8); +0x1a++ and the
 *   ==3 wrap 0x04d2..0x04e6; jmp tail; arm 2 (0x04ee cmp si,2
 *   jne 0x508): SceneCell(sc, this->+0x1c) 0x04f3..0x0505; tail:
 *   EntryRelease([bp-0x12], 2) lcall seg34:0xf3c 0x0508..0x0514;
 *   ladder 0xe epilogue reads [bp-0x30].
 *
 * The ds:0x2090/0x209b/0x20a5 lits = the click-grammar strings
 * (DGROUP, this band). The which switch = the linear cmp form
 * (NOT a jump table - the TT025C NO-PLACEMENT class row).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void       far TextListInit(void far *buf, void far *src);
extern WORD       far DynListOp(void far *lst, WORD op, WORD v);
                             /* seg7:0x06ab; add sp,8 */
extern void       far EntryAdopt(void far *dst, void far *src);
                             /* seg34:0x10a6; add sp,8 - the literal
                              * pair rides arg2 (pushed FIRST by the
                              * ternary chain, right-to-left) */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c; add sp,6 */
extern void far * far SceneGet2(void far *h);
                             /* seg40:0x0cad via the [0x4f50] pair */
extern void       far SceneReset(void far *h);
                             /* seg40:0x2111; the FIRST call's result
                              * is IGNORED (0x043f, add sp,4) */
extern void far * far SceneCell(void far *sc, WORD i);
                             /* seg12:0x08e6 (FUN_1058_08e6); add sp,6 */
extern void       far SceneApply(void far *h, void far *msg);
                             /* seg40:0x204a - arg1 = the GLOBAL pair
                              * pushed DIRECTLY (ff 36 52 4f), not the
                              * sc local (0x04c2); add sp,8 */

#define SCENE_MAX 0x63
#define SceneH  (*(void far * near *)0x4f50)

WORD far SceneClick(void far *p, WORD w1, WORD w2, WORD which)
{
    void far *l1;                       /* [bp-0x12] */
    void far *sc;                       /* [bp-0x34] */
    LONG  tally;                        /* [bp-0x30] park (priced) */
    register WORD i;

    (void)w1; (void)w2;
    TextListInit(&l1, (void far *)0);   /* 0x0420; add sp,8 */
    if (which == SCENE_MAX)             /* cmp si,0x63; je (0f 84) */
        goto tail;
    SceneReset(SceneH);                 /* 0x043f: the global pair
                                         * pushed DIRECTLY; result
                                         * ignored; add sp,4 */
    sc = SceneGet2(SceneH);             /* 0x044f -> [bp-0x34] */
    if (which != 3) {                   /* 0f 85 8a 00 */
        if (which == 2)                 /* 0x04ee */
            SceneCell(sc,
                *(WORD far *)((char far *)p + 0x1c)); /* 0x04f3 */
    } else {
        /* NOT a loop: dec ax / mov di,ax / or di,di / jl = ONE
         * guarded pass (0x0476..0x047b); there is NO back edge */
        i = (WORD)DynListOp(p, 3, 1) - 1;            /* 0x0464 */
        if (i >= 0) {
            SceneCell(sc, i);           /* 0x047d; add sp,6 */
            /* the three-way literal pick, evaluated as arg2
             * (right-to-left): each arm = push ds; push lit; jmp */
            EntryAdopt(&l1,
                (WORD far *)(*(WORD far *)((char far *)p + 0x1a) == 0
                    ? MK_FP(0 /*ds*/, 0x2090)
                    : (*(WORD far *)((char far *)p + 0x1a) == 1
                        ? MK_FP(0 /*ds*/, 0x209b)
                        : MK_FP(0 /*ds*/, 0x20a5))));
                             /* 0x048c..0x04b5; add sp,8 */
            SceneApply(SceneH, &l1);    /* 0x04c2: the GLOBAL pair is
                                         * arg1; add sp,8 */
            *(WORD far *)((char far *)p + 0x1a) += 1; /* 26 ff 47 1a */
            if (*(WORD far *)((char far *)p + 0x1a) >= 3)
                *(WORD far *)((char far *)p + 0x1a) = 0;  /* 0x04e6 */
        }
    }
tail:
    EntryRelease(&l1, 2);               /* 0x0508; add sp,6 */
    return 0;                           /* the target leaves ax at the
                                         * EntryRelease result (the
                                         * xor is absent) - priced -2 */
}
