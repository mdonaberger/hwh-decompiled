/*
 * WD05F9.CPP - MAIN16.DLL gid 0x10f0 ord 31 @ 0x05f9 - the 7-global
 * vtable-construct (EH)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord31.bin
 * (3763 B, MD5 d756d71ec357785f155247785b597978), capstone CS_MODE_16,
 * base 0x10f00000. Bytes [0x05f9,0x08bd) 708 B. NOT in the decomp -
 * byte-walked. EH BAND (-Vf, no -Vs): EH registration trio 0x060b-0x0615
 * (ax = the shared DGROUP block, bx = this module's table, both masked
 * - the RF0575 registration class), state cell [bp-0x30]; its EH table
 * = run216a [0x0521,0x05f9) (7 type-desc cells 8f40 + the state ladder
 * 6/5/0 .. 6/5/0x66).
 *
 * CHK(0x3a) frame 0x0603. SEVEN identical arms (i = 0..6; globals
 * 0x5068/506c/5070/5074/5078/507c/5080; locals [bp-6/-0xa/-0xe/
 * -0x12/-0x16/-0x1a/-0x1e]; states 0xe/6, 0x1e/0x16, 0x2e/0x26,
 * 0x3e/0x36, 0x4e/0x46, 0x5e/0x56, 0x6e/0x66), arm 0 shown:
 *   g->vt[+4](g)          0x0616-0x0628 (push [0x506a],[0x5068];
 *                          les bx,[0x5068]; les bx,es:[bx];
 *                          lcall es:[bx+4]; add sp,4)
 *   g = result            0x062c-0x0633 (66 a1/66 89 46 - dword store)
 *   if (g != 0)           0x0634-0x0639 (66 83 7e fa 00; je)
 *     tally += h(g, 0)    0x063b-0x0650 (push 0,hi,lo; lcall; add sp,6;
 *                          66 0f b7 c0 movzx; add dword ss:[0x10])
 *     ARM [bp-0x30] = 0xe 0x0655
 *     g->vt[0](g, 3)      0x065a-0x066c (push 3,hi,lo; les/les;
 *                          lcall es:[bx]; add sp,6)
 *     DISARM [bp-0x30]=6  0x066e
 * Tail: park store [bp-0x3c] -> ss:[0x14] 0x08af-0x08b5 (the EH park),
 * lea sp epilogue.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#endif

extern void far * far FarAlloc(WORD cb);        /* FUN_1000_402a */
extern WORD far tallyHelper2(void far *obj, WORD zero);
                             /* the (obj, 0) add sp,6 lcall 0x063b-0x0648
                              * (?-name, masked; the movzx'd result adds
                              * to the ss:[0x10] tally) */
extern void far * far ObjVt4(void far *obj);
                             /* the g->vt[+4] far call 0x061e-0x0628
                              * (les bx,[g]; les bx,es:[bx];
                              * lcall es:[bx+4]; the obj is its own
                              * single arg) - compile window: the vtable
                              * cell render */
extern void far ObjVt0(void far *obj, WORD three);
                             /* the g->vt[0] far call 0x065c-0x066c with
                              * the constant 3 as arg2 */

#define gInstCount (*(LONG near *)0x10)

/* the 7 thing globals (see SC025C.CPP for the arm mapping) */
#define G0 (*(void far * far *)0x5068)
#define G1 (*(void far * far *)0x506c)
#define G2 (*(void far * far *)0x5070)
#define G3 (*(void far * far *)0x5074)
#define G4 (*(void far * far *)0x5078)
#define G5 (*(void far * far *)0x507c)
#define G6 (*(void far * far *)0x5080)

void far ThingsVtConstruct(void)
{
    void far *o0, *o1, *o2, *o3, *o4, *o5, *o6;
    WORD state;               /* [bp-0x30] the EH state cell */

    /* CHK(0x3a) @ 0x0603 */
    o0 = ObjVt4(G0);                                       /* 0x0616 */
    if (o0 != (void far *)0L) {                            /* 0x0634 */
        gInstCount += (LONG)tallyHelper2(o0, 0);           /* 0x063b */
        state = 0xe;                                       /* 0x0655 */
        ObjVt0(o0, 3);                                     /* 0x065a */
        state = 6;                                         /* 0x066e */
    }
    o1 = ObjVt4(G1);                                       /* 0x0675 */
    if (o1 != (void far *)0L) {                            /* 0x0693 */
        gInstCount += (LONG)tallyHelper2(o1, 0);           /* 0x069a */
        state = 0x1e;                                      /* 0x06b4 */
        ObjVt0(o1, 3);                                     /* 0x06b9 */
        state = 0x16;                                      /* 0x06cd */
    }
    o2 = ObjVt4(G2);                                       /* 0x06d4 */
    if (o2 != (void far *)0L) {                            /* 0x06f2 */
        gInstCount += (LONG)tallyHelper2(o2, 0);           /* 0x06f9 */
        state = 0x2e;                                      /* 0x0713 */
        ObjVt0(o2, 3);                                     /* 0x0718 */
        state = 0x26;                                      /* 0x072c */
    }
    o3 = ObjVt4(G3);                                       /* 0x0733 */
    if (o3 != (void far *)0L) {                            /* 0x0751 */
        gInstCount += (LONG)tallyHelper2(o3, 0);           /* 0x0758 */
        state = 0x3e;                                      /* 0x0772 */
        ObjVt0(o3, 3);                                     /* 0x0777 */
        state = 0x36;                                      /* 0x078b */
    }
    o4 = ObjVt4(G4);                                       /* 0x0792 */
    if (o4 != (void far *)0L) {                            /* 0x07b0 */
        gInstCount += (LONG)tallyHelper2(o4, 0);           /* 0x07b7 */
        state = 0x4e;                                      /* 0x07d1 */
        ObjVt0(o4, 3);                                     /* 0x07d6 */
        state = 0x46;                                      /* 0x07ea */
    }
    o5 = ObjVt4(G5);                                       /* 0x07f1 */
    if (o5 != (void far *)0L) {                            /* 0x080f */
        gInstCount += (LONG)tallyHelper2(o5, 0);           /* 0x0816 */
        state = 0x5e;                                      /* 0x0830 */
        ObjVt0(o5, 3);                                     /* 0x0835 */
        state = 0x56;                                      /* 0x0849 */
    }
    o6 = ObjVt4(G6);                                       /* 0x0850 */
    if (o6 != (void far *)0L) {                            /* 0x086e */
        gInstCount += (LONG)tallyHelper2(o6, 0);           /* 0x0875 */
        state = 0x6e;                                      /* 0x088f */
        ObjVt0(o6, 3);                                     /* 0x0894 */
        state = 0x66;                                      /* 0x08a8 */
    }
    (void)o1; (void)o2; (void)o3; (void)o4; (void)o5; (void)o6;
}
