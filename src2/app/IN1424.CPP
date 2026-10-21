/*
 * IN1424.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x1424 - the text
 * query + the scroll seek (fns 45-46)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn45 [0x1424,0x1469) 69 B - TextQuery(this, a, b): CHK(0x100 - the
 *   0x100-frame row); buf [bp-0x102] (the 256-B local); push ss:&buf,
 *   a, b -> vcall [0x4f0c]+0x560 0x1436..0x0144b (add sp,8) - the
 *   APIVTBL slot law (the +0x560 text-fetch slot, NEW row beside the
 *   +0x54c family); then Query33(SELF fn66 near? no - far lcall
 *   SELF:0x1aeb fn66) (this, &buf) 0x144e..0x0145f (add sp,8).
 *   NON-EH.
 * fn46 [0x1469,0x1515) 172 B - ScrollSeek(this, pos LONG): CHK(8);
 *   base = this->+8 ->+8/+0xa dword pair 0x147b..0x0148f -> [bp-6];
 *   n = Len(seg1:0xf52)(pos) 0x1490..0x149b (add sp,4) -> [bp-0xa]
 *   (movzx dword form - the 66-pack row); n == this->+4 (jne
 *   0x14d2): Move(seg1:0xf26)(pos, base + this->+0xc) 0x14b4..
 *   0x14cd (add sp,8) + return; n < this->+4 (jae skip): ErrAssert
 *   (seg29:0x1a6d)(ds:0x2305) 0x14e0..0x014e9; n > this->+4 (jbe
 *   skip): ErrAssert (ds:0x2331) 0x14fc..0x1505; return.
 *   NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */
#define TEXTQ_SLOT 0x560                /* the +0x560 slot (roll5 row) */
extern WORD far Len1(void far *s);
                             /* seg1:0x0f52 */
extern void far Move1(void far *dst, void far *src);
                             /* seg1:0x0f26 */
extern void       far KeyTest66(void far *lst, void far *buf);
                             /* SELF:0x1aeb (fn66) */

void far TextQuery(void far *thisp, WORD a, WORD b)
{
    BYTE buf[0x100];                    /* [bp-0x102] */

    ((void(far *)(void far *, WORD, WORD))
        *(void far * far *)((char far *)ApiVtbl() + TEXTQ_SLOT))
        (buf, a, b);                    /* 0x1436 */
    KeyTest66(thisp, buf);              /* 0x144e */
}

void far ScrollSeek(void far *thisp, void far *pos)
{
    void far *base;                     /* [bp-6] */
    LONG n;                             /* [bp-0xa] */

    base = *(void far * far *)
        *(void far * far *)((char far *)thisp + 8);   /* 0x147b */
    n = (LONG)(WORD)Len1(pos);          /* 0x1490 */
    if (n == *(LONG far *)((char far *)thisp + 4)) {  /* 0x14a9 */
        Move1(pos, (char far *)base
            + *(WORD far *)((char far *)thisp + 0xc));  /* 0x14b4 */
        return;
    }
    if (n < *(LONG far *)((char far *)thisp + 4)) {   /* 0x14d5 */
        /* ErrAssert ds:0x2305 (seg29:0x1a6d) 0x14e0 */
    } else if (n > *(LONG far *)((char far *)thisp + 4)) {
        /* ErrAssert ds:0x2331 (seg29:0x1a6d) 0x14fc */
    }
}
