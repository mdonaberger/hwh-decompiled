/*
 * SO05A8.CPP - MAIN16.DLL gid 0x1130 ord 39 @ 0x05a8 - ScriptStep /
 * ExpressionOptimize (293 B, fn08; decomp FUN_1130_05a8) - EH
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord39.bin
 * (1964 B, MD5 e08edeff8de3b28a611058ff7bd691b2), capstone CS_MODE_16,
 * base 0x11300000. Bytes [0x05a8,0x06cd), decomp FUN_1130_05a8
 * (main16_raw.c:21454; atlas name ExpressionOptimize,
 * util/module_utility.cpp 1130:05a8).
 *
 * EH BAND (-Vf, no -Vs): registration trio 0x05bc-0x05c6 (ax=ffff,
 * bx=ffff masked), state cell [bp-0x34], ladder 6 -> 0xe. CHK(0x4e)
 * 0x05b2. The 386 jcc: jl 0f8caf 00 at 0x05fb - FLAG row (the -3
 * branch form).
 *
 * Flow: ctor(g LOCAL) - the (0, ss:&[bp-0x12]) add sp,8 lcall
 * 0x05cc-0x05d8 with ARM 6 first 0x05c7 (the Z1-class local-ctor
 * cell); gExpr = [0x4f50]->[0x6a] 0x05dc-0x05e7 -> [bp-0x44];
 * p->[0x16] = [bp+0xa] 0x05e9-0x05f2; if p->[0x16] >= 0 (jl skips
 * 0x05f3-0x05fb): n = h(gExpr pair, p->[0x16]) add sp,6 0x05ff-0x0611
 * -> [bp-0x48]; cnt = h(n pair) add sp,4 0x061a-0x0625 (di = cnt,
 * si = 0); loop si<di 0x062c-0x0697: item = h(n pair, si) add sp,6
 * 0x062e-0x063a -> [bp-0x4c]; ARM 0xe 0x0656 after h(item pair,
 * ss:&[bp-0x12]) add sp,8 0x0643-0x0653 (the (item, &local) pair
 * call); h(ss:&[bp-0x22], ds:0x2956, ss:&[bp-0x12]) add sp,8
 * 0x065b-0x0669 (the THREE-arg staged lcall with the ds:0x2956
 * literal string - the twin-lcall staged-block family, p1-roll2's
 * PL0FF3 FLAG-b class); h(item pair again, ss:&[bp-0x12]) add sp,8
 * 0x0672-0x0682; h(2, ss:&[bp-0x22]) add sp,6 0x0685-0x0691;
 * end: h(p, 5, ss:&[bp-0x12]) add sp,0xa 0x0699-0x06ab; h(2,
 * ss:&[bp-0x12]) add sp,6 0x06ae-0x06ba; park [bp-0x40] -> ss:[0x14]
 * 0x06bd-0x06c0; epilogue.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP_STR
#define MK_FP_STR(ofs) ((void far *)(unsigned)(ofs))
#endif

extern void far stepCtor(void far *zero, void far *local);
                             /* 0x05cc-0x05d8 (0, ss:&[bp-0x12]) add
                              * sp,8 - the local ctor (?-name) */
extern WORD far stepCount(void far *gexpr, WORD idx);
                             /* 0x05ff-0x0611 add sp,6 */
extern WORD far stepListLen(void far *n);
                             /* 0x061a-0x0625 add sp,4 */
extern void far * far stepItem(void far *n, WORD i);
                             /* 0x062e-0x063a add sp,6 */
extern void far stepUse(void far *item, void far *local);
                             /* 0x0643-0x0653 (item, ss:&local)
                              * add sp,8 */
extern void far stepStage(void far *buf, void far *str, void far *local);
                             /* 0x065b-0x0669 (ss:&[bp-0x22],
                              * ds:0x2956, ss:&[bp-0x12]) add sp,8 - the
                              * staged triple (FLAG-b family) */
extern void far stepDispose2(WORD two, void far *buf);
                             /* 0x0685-0x0691 (2, ss:&buf) add sp,6 */
extern void far stepFinish(void far *p, WORD five, void far *local);
                             /* 0x0699-0x06ab (p, 5, ss:&local)
                              * add sp,0xa */

#define gScriptStop (*(BYTE near *)0x5088)

extern void far * far scriptExprGet(void);   /* SB0360.CPP's render */

void far ScriptOptimize(void far *p, WORD idx)
{
    void far *gexpr;          /* [bp-0x44] */
    void far *n;              /* [bp-0x48] */
    BYTE local[0x10];         /* [bp-0x12] - the ctored local */
    BYTE buf[0x10];           /* [bp-0x22] - the staged buffer */
    WORD state;               /* [bp-0x34] */
    WORD cnt, i;

    /* CHK(0x4e) 0x05b2; EH registration 0x05bc */
    state = 6;                                   /* 0x05c7 */
    stepCtor((void far *)0L, (void far *)local); /* 0x05cc */
    gexpr = scriptExprGet();                     /* 0x05dc */
    *(WORD far *)((char far *)p + 0x16) = idx;   /* 0x05e9 */
    if (*(WORD far *)((char far *)p + 0x16) >= 0) {   /* 0x05f3 */
        n = (void far *)stepCount(gexpr,
              *(WORD far *)((char far *)p + 0x16));   /* 0x05ff */
        cnt = stepListLen(n);                    /* 0x061a */
        for (i = 0; i < cnt; i += 1) {           /* 0x062c-0x0697 */
            void far *item = stepItem(n, i);     /* 0x062e */
            stepUse(item, (void far *)local);    /* 0x0643 */
            state = 0xe;                         /* 0x0656 */
            stepStage((void far *)buf, MK_FP_STR(0x2956),
                      (void far *)local);        /* 0x065b */
            stepUse(item, (void far *)local);    /* 0x0672 */
            stepDispose2(2, (void far *)buf);    /* 0x0685 */
        }
        stepFinish(p, 5, (void far *)local);     /* 0x0699 */
    }
    stepDispose2(2, (void far *)local);          /* 0x06ae */
    (void)gScriptStop;
}
