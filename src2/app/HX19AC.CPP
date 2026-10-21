/*
 * HX19AC.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x19ac - the bare CHK
 * stub + the sub-cell dtor (fns 26-27)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn26 [0x19ac,0x19c1) 21 B - the bare CHK stub twin (frame + CHK(0)
 *   + retf; twin ord24@0x8ea/0xb12, ord26@0x19d9, ord27@0x44a/0x120c,
 *   ord28@0x0000/0x04cc/0x131b, ord29@0x0d50, ord30@0x1c0f,
 *   ord38@0x0000/0x0a8c/0x14f6/0x165a - the Noop21 family). -w-par.
 * fn27 [0x1a09,0x1aab) 162 B - SubCellFree(this, flag): si=flag;
 *   EH ON (cell [bp-0x18], states 6/0xe; the ax=seg32:0x19ac/bx=
 *   0x19f3 pair + lcall seg55:0 0x1a1f..0x1a29); gInstCount dec
 *   0x1a2a; null skip (74 65); vt reset {0x1978, sel} 0x1a37..0x1a44;
 *   h = this->+8 0x1a45..0x1a4d; ladder 0xe: hfree(seg1:0x3bea)
 *   (h, 6, 0x10, 0, 0x1d, seg9:0x235) 0x1a56..0x1a70 (add sp,0x12 -
 *   the 9-word ABI; seg9:0x235 = the literal far ptr arg); ladder 6;
 *   Release51(seg51:0x122)(this, 0) 0x1a78..0x1a85 (add sp,6); test
 *   si,1 -> FarFree seg1:0x3f8a 0x1a8e..0x1a99; [0x14] = [bp-0x24].
 * EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a */
extern void       far HFree1(void far *h, WORD a, WORD b, LONG c,
                             WORD d, void far *lit);
                             /* seg1:0x3bea (add sp,0x12) */
extern void       far Release51(void far *p, WORD flag);
                             /* seg51:0x0122 */

#define gInstCount (*(LONG near *)0x10)
#define CELL_VT    ((void far *)0x1978L)  /* = seg32:0x1978 (SELF) */
#define LIT_9235   ((void far *)0x235L)   /* = seg9:0x0235 */

void far SubStub26(void)
{
    /* fn26: the bare CHK stub (frame + CHK(0) + retf, -w-par law) */
}

void far SubCellFree(void far *p, WORD flag)
{
    void far *h;                        /* [bp-6] */
    register WORD f = flag;

    gInstCount -= 1;                    /* 0x1a2a */
    if (p == (void far *)0L)            /* 0x1a30 */
        goto done;
    *(void far * far *)p = CELL_VT;     /* 0x1a37 */
    h = *(void far * far *)((char far *)p + 8);   /* 0x1a45 */
    HFree1(h, 6, 0x10, 0L, 0x1d, LIT_9235);       /* 0x1a56 */
    Release51(p, 0);                    /* 0x1a78 */
    if (f & 1)                          /* 0x1a88 */
        FarFree(p);                     /* 0x1a8e */
done:
    (void)h;
}
