/*
 * HI03CC.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x03cc - the script-
 * window handle pair get/put (fns 5-6)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn05 [0x03cc,0x03fd) 49 B - ScriptIdGet(): CHK(2); push 4; push the
 *   [0x4f4a]/[0x4f48] far-handle pair; lcall seg6:0x602 0x03e8..0x03ed
 *   (add sp,6) -> ax -> [bp-4]; return ax. NON-EH.
 * fn06 [0x03fd,0x0427) 42 B - ScriptIdPut(w): CHK(0); push 4; push w;
 *   push the [0x4f4a]/[0x4f48] pair; lcall seg6:0x6c4 0x041b..0x0420
 *   (add sp,8). NON-EH.
 *
 * The [0x4f48]/[0x4f4a] pair = the script-window DGROUP handle
 * (the [0x4f0c]-adjacent cell family; roll4's ord30 rows cite the
 * same pair shape). NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD far ScriptGet6(WORD kind, void far *h);
                             /* seg6:0x0602 */
extern void far ScriptPut6(WORD kind, WORD v, void far *h);
                             /* seg6:0x06c4 */

#define ScriptH (*(void far * near *)0x4f48)

WORD far ScriptIdGet(void)
{
    WORD r;                             /* [bp-4] */

    r = ScriptGet6(4, ScriptH);         /* 0x03e8 */
    return r;
}

void far ScriptIdPut(WORD w)
{
    ScriptPut6(4, w, ScriptH);          /* 0x041b */
}
