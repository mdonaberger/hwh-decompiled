/*
 * HR0BE7.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x0be7 - the entry
 * importer (fn18, 338 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn18 [0x0be7,0x0d39) 338 B - CastImport(this, cast2): CHK(0x56);
 *   EH ON (cell [bp-0x44], the ladder with 6/0xe/0x16 states; the
 *   ax=seg/bx pair + lcall seg55:0 0x0bfb..0x0c05); EntryAdopt
 *   (this+4 <- ds:0x2254) lcall seg34:0x10a6 0x0c06..0x0c19 (add
 *   sp,8); double loop di<5 x si<count (jb 0xc44 / jl 0xd25 - the
 *   0f 82 386-branch row): cell = CastCellGet(this+0x17, di) lcall
 *   SELF:0x1aab 0x0c21..0x0c36 -> [bp-0x54]; body arm: ladder 6;
 *   TextListInit([bp-0x12], ds:0x225c) seg34:0xe42 0x0c49..0x0c57;
 *   EntryQuery([bp-0x12] <- this+4) seg34:0x1486 0x0c5a..0x0c6e;
 *   Release([bp-0x12], 2) seg34:0xf3c 0x0c71..0x07d (the MenuEntry
 *   query/release module); ladder 0xe; ent = ListFetch24(cell, si)
 *   0x0c86..0x0c9d; NameGet(seg25:0x1510)(ent -> [bp-0x22])
 *   0x0ca0..0x0cac; EntryQuery([bp-0x22] <- this+4) 0x0caf..0x0cc2;
 *   Release([bp-0x22], 2) 0x0cc5..0x0cd1; ladder 0x16; the THIRD
 *   MenuEntry module on [bp-0x32] (ds:0x225f / e42 / 1486 / f3c)
 *   0x0cd9..0x0d0d; si++.
 * The three [bp-0x12]/[bp-0x22]/[bp-0x32] locals = the MenuEntry
 * trio instantiations (the Z-trio law at the call level). EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far EntryAdopt34(void far *dst, void far *src);
                             /* seg34:0x10a6 */
extern void far * far EntryQuery34(void far *obj, void far *key);
                             /* seg34:0x1486 */
extern void far Release34(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */
extern void far * far CastCellGet(void far *tbl, LONG idx);
                             /* SELF:0x1aab (fn28) */
extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg24:0x0ec1 */
extern void far * far NameGet25(void far *ent, void far *buf);
                             /* seg25:0x1510 */

#define DG_2254 ((void far *)0x2254L)  /* ds:0x2254 */
#define DG_225c ((void far *)0x225cL)  /* ds:0x225c */
#define DG_225f ((void far *)0x225fL)  /* ds:0x225f */

void far CastImport(void far *cast, void far *cast2)
{
    void far *m1;                       /* [bp-0x12] */
    void far *m2;                       /* [bp-0x22] */
    void far *m3;                       /* [bp-0x32] */
    void far *cell;                     /* [bp-0x54] */
    void far *ent;                      /* [bp-0x62] */
    LONG tally;                         /* [bp-0x50] */
    register WORD di, si;

    EntryAdopt34((char far *)cast + 4,
        DG_2254);                       /* 0x0c06 ds:0x2254 */
    for (di = 0; di < 5; di++) {        /* 0x0c1c..0x0d25 */
        cell = CastCellGet((char far *)cast + 0x17, di);
        for (si = 0; si < *(LONG far *)((char far *)cell + 4); si++) {
            TextListInit(&m1, DG_225c);                /* 0x0c49 */
            EntryQuery34(&m1, (char far *)cast + 4);   /* 0x0c5a */
            Release34(&m1, 2);          /* 0x0c71 */
            ent = ListFetch24(cell, si);               /* 0x0c86 */
            NameGet25(ent, &m2);        /* 0x0ca0 */
            EntryQuery34(&m2, (char far *)cast + 4);   /* 0x0caf */
            Release34(&m2, 2);          /* 0x0cc5 */
            TextListInit(&m3, DG_225f);                /* 0x0cd9 */
            EntryQuery34(&m3, (char far *)cast + 4);   /* 0x0ce9 */
            Release34(&m3, 2);          /* 0x0d01 */
        }
    }
    (void)tally;
}
