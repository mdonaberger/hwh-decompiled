/*
 * SB0360.CPP - MAIN16.DLL gid 0x1130 ord 39 @ 0x0360 - ScriptArm
 * (244 B, fn06)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord39.bin
 * (1964 B, MD5 e08edeff8de3b28a611058ff7bd691b2), capstone CS_MODE_16,
 * base 0x11300000. Bytes [0x0360,0x0454). NOT in the decomp -
 * byte-walked. App band, NON-EH (the 0x036a `mov ax,8; lcall` is the
 * CHK(8) frame probe; no state cell, no registration trio).
 *
 * Flow: CHK(8) 0x036a; si/di save 0x0372-0x0377; byte [0x5088] = 0
 * 0x0374; gExpr = [0x4f50]->[0x6a] (66-form dword load 0x0379-0x0384)
 * -> [bp-6]; the +0x400 dispatch (script->[0x12],[0x14], 3,
 * ds:0x2949) add sp,0xa 0x0386-0x03a3; h(p, ?, 3, 0) add sp,8
 * 0x03a4-0x03b5 (pushes 0, 3, hi, lo); p->[0x1a] = -1 0x03b6-0x03be;
 * p->[0x16] = [0x508a] 0x03bf-0x03c8; n = h(gExpr) add sp,4
 * 0x03c9-0x03d7 (di = n, si = 0 0x03d7-0x03da); loop si<n
 * 0x03db-0x0418: item = h(gExpr, si) add sp,6 0x03dd-0x03e9 ->
 * [bp-8]; s = h(item) add sp,4 0x03f2-0x03fd; h(p, 4, 0xc7, s)
 * add sp,0xc 0x0400-0x0412 (pushes hi,lo,0xc7,4,hi,lo); end: n2 =
 * p->[0x16]+1 0x041a-0x0422; h(p, 4, n2) add sp,8 0x0423-0x0430;
 * h(p, p->[0x16]) near 0x5a8 add sp,6 0x0433-0x0445 (push-cs call);
 * return 1 (mov ax,1 0x0448).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP_STR
#define MK_FP_STR(ofs) ((void far *)(unsigned)(ofs))
#endif

extern WORD far scriptApi400(WORD a2, WORD a3, WORD a4, void far *str);
                             /* the +0x400 cell (as ST025C.CPP) */
extern void far armHelp4(void far *p, WORD b, WORD c, WORD d);
                             /* 0x03a4-0x03b5 (p, ?, 3, 0) add sp,8 */
extern WORD far armCount(void far *gexpr);
                             /* 0x03c9-0x03d4 (gExpr) add sp,4 */
extern void far * far armItem(void far *gexpr, WORD i);
                             /* 0x03dd-0x03e9 (gExpr, i) add sp,6 */
extern WORD far armSym(void far *item);
                             /* 0x03f2-0x03fd (item) add sp,4 */
extern void far armPut(void far *p, WORD c, WORD tag, WORD s);
                             /* 0x0400-0x0412 (p, 4, 0xc7, s)
                              * add sp,0xc */
extern void far armSet(void far *p, WORD c, WORD n);
                             /* 0x0423-0x0430 (p, 4, n) add sp,8 */
extern void far ScriptOptimize(void far *p, WORD idx);
                             /* fn08 (SO05A8.CPP); the push-cs near
                              * call 0x0441-0x0445; add sp,6 */

#define gScriptStop (*(BYTE near *)0x5088)
#define gScriptIdx (*(WORD near *)0x508a)

/* the shared-script globals (gExpr = [[0x4f50]]->[0x6a] dword) */
extern void far * far scriptExprGet(void);
                             /* the [0x4f50]->[0x6a] load render */

WORD far ScriptArm(void far *p)
{
    void far *gexpr;          /* [bp-6] */
    WORD n, i;
    register WORD si = 0;     /* 0x03d9 */

    /* CHK(8) 0x036a */
    gScriptStop = 0;                             /* 0x0374 */
    gexpr = scriptExprGet();                     /* 0x0379 */
    scriptApi400(0, 0, 3, MK_FP_STR(0x2949));    /* 0x0386 */
    armHelp4(p, 0, 3, 0);                        /* 0x03a4 */
    *(WORD far *)((char far *)p + 0x1a) = (WORD)-1;   /* 0x03b6 */
    *(WORD far *)((char far *)p + 0x16) = gScriptIdx; /* 0x03bf */
    n = armCount(gexpr);                         /* 0x03c9 */
    for (si = 0; si < n; si += 1) {              /* 0x03db-0x0418 */
        void far *item = armItem(gexpr, si);     /* 0x03dd */
        armPut(p, 4, 0xc7, armSym(item));        /* 0x03f2+0x0400 */
    }
    armSet(p, 4, (WORD)(*(WORD far *)((char far *)p + 0x16) + 1));
                                                 /* 0x041a-0x0430 */
    ScriptOptimize(p, *(WORD far *)((char far *)p + 0x16));
                                                 /* 0x0433 */
    return 1;                                    /* 0x0448 */
}
