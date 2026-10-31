/*
 * JX0F3C.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x0f3c - EntryRelease
 * (fn26, 108 B - THE cell every Z-trio placement calls as
 * seg34:0x0f3c)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn26 [0x0f3c,0x0fa8) 108 B - EntryRelease(this, flag): si=flag;
 *   gInstCount dec 0x0f51; null skip (74 45); vt reset {0x1de3, sel}
 *   0x0f5e..0x0f6b; Free1(seg1:0x3fa4)(this->+8) 0x0f6c..0x0f7c
 *   (add sp,4); Drop(seg51:0x58)(this, 0) 0x07f..0x08c (add sp,6);
 *   test si,1 -> FarFree seg1:0x3f8a 0x0f95..0x0fa0. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a */
extern void       far Free1(void far *p);
                             /* seg1:0x3fa4 */
extern void       far ClipDrop51(void far *p, WORD flag);
                             /* seg51:0x0058 */

#define gInstCount (*(LONG near *)0x10)
#define TXT_VT     ((void far *)0x1de3L)  /* = seg34:0x1de3 (SELF) */

void far EntryRelease(void far *p, WORD flag)
{
    register WORD f = flag;

    gInstCount -= 1;                    /* 0x0f51 */
    if (p == (void far *)0L)            /* 0x0f57 */
        return;
    *(void far * far *)p = TXT_VT;      /* 0x0f5e */
    Free1(*(void far * far *)((char far *)p + 8)); /* 0x0f73 */
    ClipDrop51(p, 0);                   /* 0x0f81 */
    if (f & 1)                          /* 0x0f8f */
        FarFree(p);                     /* 0x0f95 */
}
