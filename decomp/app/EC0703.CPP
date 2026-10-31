/*
 * EC0703.CPP - MAIN16.DLL gid 0x1130 ord 39 @ 0x0703 - the expression
 * compile (141 B, fn10; decomp FUN_1130_0703)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord39.bin
 * (1964 B, MD5 e08edeff8de3b28a611058ff7bd691b2), capstone CS_MODE_16,
 * base 0x11300000. Bytes [0x0703,0x0790), decomp FUN_1130_0703
 * (main16_raw.c:21605; atlas name ExpressionCompile,
 * util/module_utility.cpp 1130:0703).
 *
 * Params: p=[bp+6] pair (the script node), out=[bp+0xa] pair (the
 * result far*). CHK(0xa) 0x070d. App band, NON-EH.
 *
 * Flow: di = -1 0x0717; doneFlag [bp-3] = 0 0x071a; gExpr =
 * [0x4f50]->[0x6a] 0x071e-0x0727 -> [bp-8]; if p->[0x16] >= 0 (jl
 * 0x0733): lst = h(gExpr pair, p->[0x16]) add sp,6 0x0735-0x0747 ->
 * [bp-0xc]; n = h(p, 5, 1) add sp,8 0x0750-0x075f; n-- 0x0762 (si =
 * n); if n >= 0 (jl 0x0767): v = h(lst pair, si) add sp,6
 * 0x0769-0x0775 (di = v 0x0778), doneFlag = 1 0x077a; *out = di
 * (les bx,[bp+0xa]; mov es:[bx],di 0x077e-0x0781); return doneFlag
 * (mov al,[bp-3] 0x0784).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ecFetch(void far *gexpr, WORD idx);
                             /* 0x0735-0x0747 (gExpr pair, p->[0x16])
                              * add sp,6 */
extern WORD far ecCount(void far *p, WORD five, WORD one);
                             /* 0x0750-0x075f (p, 5, 1) add sp,8 */
extern WORD far ecAt(void far *lst, WORD i);
                             /* 0x0769-0x0775 (lst pair, si) add sp,6 */

extern void far * far scriptExprGet(void);   /* SB0360.CPP's render */

BYTE far ExpressionCompile(void far *p, void far *out)
{
    void far *gexpr;          /* [bp-8] */
    void far *lst;            /* [bp-0xc] */
    BYTE doneFlag;            /* [bp-3] */
    WORD n, v;
    register WORD di = (WORD)-1;                 /* 0x0717 */
    register WORD si;

    /* CHK(0xa) 0x070d */
    doneFlag = 0;                                /* 0x071a */
    gexpr = scriptExprGet();                     /* 0x071e */
    if (*(WORD far *)((char far *)p + 0x16) >= 0) {   /* 0x072b */
        lst = ecFetch(gexpr,
              *(WORD far *)((char far *)p + 0x16));   /* 0x0735 */
        n = ecCount(p, 5, 1);                    /* 0x0750 */
        si = n - 1;                              /* 0x0762 */
        if (si >= 0) {                           /* 0x0765 */
            di = ecAt(lst, si);                  /* 0x0769 */
            doneFlag = 1;                        /* 0x077a */
        }
    }
    *(WORD far *)out = di;                       /* 0x077e */
    return doneFlag;                             /* 0x0784 */
}
