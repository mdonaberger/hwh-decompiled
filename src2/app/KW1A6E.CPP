/*
 * KW1A6E.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x1a6e - the world head
 * adopt + the 37-B twin (fns 26-27)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn26 [0x1a6e,0x1af2) 132 B - WorldHead(this, m LONG): CHK(0x2e);
 *   EH ON (cell [bp-0x24], states 6/0xe/0x16 - the trio-fn0 shape;
 *   the ax=seg35/bx=0x1a50 pair + lcall seg55:0 0x1a80..0x1a8a);
 *   TextListInit([bp-0x12] <- ds:0x2675) 0x1a90..0x01a9e; ladder 0xe;
 *   EntryInit10([bp-0x12] <- this, m) 0x1aa6..0x01ab6 (add sp,8);
 *   ladder 0x16; Release([bp-0x12], 2) 0x1acd..0x1ad2; tally += 4
 *   0x1ada; return. EH band.
 * fn27 [0x1af2,0x1b17) 37 B - WorldTick(): CHK(0); Op(seg42:0x3502)
 *   (WorldH) 0x1b03..0x1b10 (add sp,4). NON-EH. TWIN
 *   ord29@0x1336-family (the 37-B Op-wrapper law).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */
extern void       far EntryInit10(void far *fresh, void far *entry);
                             /* seg34:0x0fa8 */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void       far Op42(void far *h);
                             /* seg42:0x3502 */

#define WorldH (*(void far * near *)0x4f50)
#define LIT_2675 ((void far *)0x2675L)

void far WorldHead(void far *sc, void far *m)
{
    void far *m1;                       /* [bp-0x12] */
    LONG tally;                         /* [bp-0x16] */

    TextListInit(&m1, LIT_2675);        /* 0x1a99 */
    EntryInit10(&m1, sc);               /* 0x1ab1 */
    EntryRelease(&m1, 2);               /* 0x1acd */
    tally += 4;                         /* 0x1ada */
}

void far WorldTick(void)
{
    Op42(WorldH);                       /* 0x1b0b */
}
