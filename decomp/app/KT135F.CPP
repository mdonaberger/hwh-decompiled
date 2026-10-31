/*
 * KT135F.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x135f - the prop list
 * renderer (fn19, 471 B; the fn18 sibling with the prop-side fields)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn19 [0x135f,0x1536) 471 B - PropRender(this, m LONG): CHK(0x7e);
 *   EH ON (cell [bp-0x64], states 6/0xe/0x16/0x1e/0x26/0x2e; the
 *   ax=seg35/bx=0x1329 pair + lcall seg55:0 0x1371..0x0137b);
 *   TextListInit([bp-0x12]/[bp-0x22], 0) x2 0x1381..0x0139e; ladder
 *   0xe; TextListInit([bp-0x32] <- ds:0x2653) 0x13a6..0x013b4 ->
 *   [bp-0x74]; EntryQuery([bp-0x12] <- pair) 0x13bd..0x013cd;
 *   Release([bp-0x32], 2) 0x013d7; h = m->+0x64->+8 : +6 + 0x2e
 *   0x13df..0x013f6 (the +0x2e offset chase) -> [bp-0x78];
 *   EntryAdopt([bp-0x22] <- h->+8 pair) 0x13f7..0x0140c; ClipGet2
 *   (seg34:0x105a)([bp-0x22], 0) 0x140f..0x0141c -> al; Put(seg10:
 *   0x1294)(al) 0x1427..0x0142c (add sp,2) -> ax; ClipGet2(.., 0)
 *   again 0x1430..0x0143d -> *bx = al (the double-fetch compare-
 *   collapse row); EntryQuery([bp-0x12] <- [bp-0x22]) 0x1448..
 *   0x01457; ladder 0x16; the [bp-0x42] module (ds:0x2658)
 *   0x145f..0x01495; ladder 0x1e; the [bp-0x52] module (ds:0x265b)
 *   0x149d..0x014d3; ladder 0x26; EntryInit10([bp-0x12] <- this, m)
 *   0x14db..0x014eb; ladder 0x2e; Release([bp-0x22]/[bp-0x12], 2) x2
 *   0x14fa..0x01516; ladder 0x26; tally += 4 0x151e. EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 */
extern void far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void far EntryInit10(void far *fresh, void far *entry);
                             /* seg34:0x0fa8 */
extern void far EntryAdopt(void far *p, LONG src);
                             /* seg34:0x10a6 */
extern LONG far ClipGet2(void far *p, LONG i);
                             /* seg34:0x105a */
extern BYTE far Put10(BYTE v);
                             /* seg10:0x1294 */

#define LIT_2653 ((void far *)0x2653L)
#define LIT_2658 ((void far *)0x2658L)
#define LIT_265b ((void far *)0x265bL)

void far PropRender(void far *sc, void far *m)
{
    void far *m1;                       /* [bp-0x12] */
    void far *m2;                       /* [bp-0x22] */
    void far *m3;                       /* [bp-0x32] */
    void far *m4;                       /* [bp-0x42] */
    void far *mb;                       /* [bp-0x52] */
    void far *h;                        /* [bp-0x78] */
    BYTE al;
    LONG tally;                         /* [bp-0x64] */

    TextListInit(&m1, (void far *)0L);  /* 0x1389 */
    TextListInit(&m2, (void far *)0L);  /* 0x1399 */
    TextListInit(&m3, LIT_2653);        /* 0x13af */
    EntryQuery(&m1, &m3);               /* 0x13c8 */
    EntryRelease(&m3, 2);               /* 0x013d7 */
    h = (char far *)
        *(void far * far *)((char far *)
          *(void far * far *)((char far *)m + 0x64) + 6) + 0x2e;
                                        /* 0x013e6 */
    EntryAdopt(&m2,
        *(LONG far *)((char far *)h + 8));        /* 0x01407 */
    al = (BYTE)ClipGet2(&m2, 0);        /* 0x01417 */
    al = Put10(al);                     /* 0x01427 */
    ClipGet2(&m2, 0);                   /* 0x01438 refetch */
    *(BYTE far *)((char far *)h + 0) = al;        /* 0x01445 */
    EntryQuery(&m1, &m2);               /* 0x01452 */
    TextListInit(&m4, LIT_2658);        /* 0x01468 */
    EntryQuery(&m1, &m4);               /* 0x01481 */
    EntryRelease(&m4, 2);               /* 0x01490 */
    TextListInit(&mb, LIT_265b);        /* 0x014a6 */
    EntryQuery(&m1, &mb);               /* 0x014bf */
    EntryRelease(&mb, 2);               /* 0x014ce */
    EntryInit10(&m1, sc);               /* 0x14e6 */
    EntryRelease(&m2, 2);               /* 0x01502 */
    EntryRelease(&m1, 2);               /* 0x01511 */
}
