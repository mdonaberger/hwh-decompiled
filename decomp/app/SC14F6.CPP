/*
 * SC14F6.CPP - MAIN16.DLL gid 0x1128 ord 38 @ 0x14f6 - the scope
 * stubs (4 functions, 0x14f6..0x1586)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord38.bin
 * (6947 B, MD5 ff3d367806f36c7f49224855847bdc6c), capstone CS_MODE_16,
 * base 0x11280000.
 *
 * Per-function census:
 *   52 [0x14f6,0x150b)  21 Noop21c   (CHK(0) only; the -w-par stub
 *      class: body = the EH-context probe lcall 0x1502 + epilogue)
 *   53 [0x150b,0x1526)  27 NullFarRet (CHK(0); mov dx,0xffff;
 *      mov ax,0xffff 0x151c-0x1521 - the far-NULL return, both
 *      halves fixup-masked DGROUP cells)
 *   54 [0x1526,0x1552)  44 ScopePush (CHK(0); the 5-word lcall
 *      (g[0x4f44], g[0x4f46], this, 0xe, 0) add sp,0xa 0x1537-0x154b
 *      - the shared-script globals pair 0x4f44/0x4f46)
 *   55 [0x1552,0x1586)  52 VarNameGet  decomp FUN_1128_1552 (CHK(2)
 *      0x155c; the SAME 5-word lcall 0x1564-0x1576; result word ->
 *      [bp-4] 0x1579; return it - the decomp's raw-stack render
 *      normalizes to this)
 * run45 [0x162d,0x165a) (after fn59) = the 10-slot far-pointer table
 * (9 fixup-masked dword cells at 0x162d/0x1635/0x1639/0x163d/0x1641/
 * 0x1649/0x164d/0x1651/0x1655 + the explicit NULL cell 0x1645) + 1
 * pad byte - the class vtable of the 0x1635 word-array family
 * (LA166F.CPP); compiler-emitted.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD far scopeCall(void far *ga, void far *gb, void far *p,
                          WORD e, WORD zero);
                             /* the 5-word lcall 0x1546-0x154b /
                              * 0x1571-0x1576 (masked; args pushed
                              * 0, 0xe, this, gb, ga - p1 = ga) */

void far Noop21c(void)                           /* fn52 */
{
    /* CHK(0) 0x1502; body empty (the EH-context probe only);
     * -w-par stub law: no params to name */
}

void far * far NullFarRet(void)                  /* fn53 */
{
    /* CHK(0) 0x1517; return (void far *)0L: dx=ffff/ax=ffff are the
     * MASKED DGROUP cells (0x151c/0x151f) - the raw words are the
     * fixup placeholders, the render returns the DGROUP-relative
     * NULL the fixups produce */
    return (void far *)0L;
}

void far ScopePush(void far *p)                  /* fn54 */
{
    /* CHK(0) 0x1532 */
    scopeCall(*(void far * far *)0x4f44, *(void far * far *)0x4f46,
              p, 0xe, 0);                        /* 0x1537 */
}

WORD far VarNameGet(void far *p)   /* fn55, FUN_1128_1552 */
{
    WORD r;   /* [bp-4] */
    /* CHK(2) 0x155c */
    r = scopeCall(*(void far * far *)0x4f44,
                  *(void far * far *)0x4f46, p, 0xe, 0);  /* 0x1564 */
    return r;                                    /* 0x157c */
}
