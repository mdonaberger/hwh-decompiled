/*
 * JZ105A.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x105a - the clip
 * query + EntryAdopt (fns 28-29)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn28 [0x105a,0x1094) 58 B - ClipGet2(this, i LONG) -> LONG:
 *   CHK(0); i == -1 (je 0x1080) or this->+4 <= i (0f 87 14 00 ja)
 *   -> ErrAssert(seg29:0x1a6d)(ds:0x2398) 0x1080..0x1089 + return 0.
 *   NON-EH.
 * fn29 [0x10a6,0x10e3) 61 B - EntryAdopt(this, src LONG) -> this:
 *   (THE cell every Z-trio caller uses as seg34:0x10a6) src == 0
 *   (jne 0x10e3): this->+4 = 0; *this->+8 = 0 (the NUL)
 *   0x10bf..0x013d5; return this. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define DG_2398 ((void far *)0x2398L)  /* ds:0x2398 */

LONG far ClipGet2(void far *p, LONG i)
{
    if (i == -1L                        /* 0x106b */
        || *(LONG far *)((char far *)p + 4) <= i) {   /* 0x107a */
        ErrAssert29(DG_2398);           /* 0x1080 */
        return 0;
    }
    return i;
}

void far * far EntryAdopt(void far *p, LONG src)
{
    if (src == 0L) {                    /* 0x10b8 jne */
        *(LONG far *)((char far *)p + 4) = 0;     /* 0x10bf */
        *(BYTE far *)
          *(void far * far *)((char far *)p + 8) = 0; /* 0x10d2 */
    }
    return p;                           /* 0x10d6 */
}
