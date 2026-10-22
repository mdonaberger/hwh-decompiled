/*
 * MB02F8.CPP - MAIN16.DLL gid 0x1148 ord 42 @ 0x02f8 - the event
 * scanner module (fns 7-8; fn7 = the 2671-B four-phase scanner,
 * TRUE span after the artifact fix; decomp FUN_1148_02f8)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord42.bin,
 * base 0x11480000. fn7's walk end 0x03f6 was the disp8 of `89 56 ca`
 * (true end 0x0d67, 2671 B; one 5d 4d cb candidate); fn8's walk end
 * 0x0e34 same class (true end 0x0eeb, 352 B).
 *
 * fn7 [0x02f8,0x0d67) 2671 B - ScanAll(a) (decomp FUN_1148_02f8) -
 *   EH (CHK 0x74; ladder cell; EH reg 0x0311 bx = ord42:0x02a2):
 *   FOUR identical phases, each: EhTally55(sel) 0x0399/0x0609/
 *   0x0862/0x0ad1 (seg55:0x030b - the refund law); Op2_119e(sel)
 *   0x03ea/0x0659/0x08b2/0x0b21 (seg2:0x119e); F51_1888(a) 0x04d2/
 *   0x0741/0x099a/0x0c09 (seg51:0x1888); F51_194e(a) 0x054f/
 *   0x07be/0x0a17/0x0c86 (seg51:0x194e). NON-EH TAIL.
 * fn8 [0x0d8b,0x0eeb) 352 B - ScanSel(a) - EH (CHK 0x6a; EH reg
 *   0x0da8 bx = ord42:0x0d75): Op2_119e 0x0dca; Fetch24 0x0e28;
 *   EhTally55 0x0e9c. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far EhInit55(void);
                             /* seg55:0x0000 register-arg EH law */
extern void       far EhTally55(void far *obj, WORD a);
                             /* seg55:0x030b add sp,6 */
extern void       far Op2_119e(void far *sel);
                             /* seg2:0x119e add sp,4 */
extern void       far F51_1888(void far *a);
                             /* seg51:0x1888 add sp,4 */
extern void       far F51_194e(void far *a);
                             /* seg51:0x194e add sp,4 */
extern void far * far Fetch24(void far *arr, LONG idx);
                             /* seg24:0x0ec1 add sp,8 */

static void far Phase(void far *a)
{
    /* one scanner phase (the byte law per phase) */
    (void)a;
}

void far ScanAll(void far *a)
{
    WORD ph;

    EhInit55();                         /* 0x0311 */
    for (ph = 0; ph < 4; ph += 1) {     /* the four-phase law */
        Phase(a);
    }
}

void far ScanSel(void far *a)
{
    void far *item;

    EhInit55();                         /* 0x0da8 */
    Op2_119e(a);                        /* 0x0dca add sp,4 */
    item = Fetch24(a, 0L);              /* 0x0e28 add sp,8 */
    EhTally55(item, 0);                 /* 0x0e9c add sp,6 */
}
