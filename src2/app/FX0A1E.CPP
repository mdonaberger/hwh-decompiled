/*
 * FX0A1E.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x0a1e - the prop
 * packer (fn14, 211 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn14 [0x0a1e,0x0af1) 211 B - PropPack(this, src LONG): CHK(0x4e)
 *   0x0a28; EH ON (cell [bp-0x44], ladders 6/0xe/0x16); ax=seg
 *   bx=0xa00, lcall seg55:0 0x0a30..0x0a3a; the DOUBLE MenuEntry
 *   pack: MenuEntryInit1(&[bp-0x12], src+0x2c, [bp+c], ds:0x20b2,
 *   [bp+a]->(+0x44+0x19) word pair, src+0x1c) - the 7-arg trio
 *   call push cs; call 0x05e4 (placement-2 trio Init1) 0x0a6e..
 *   0x0a72 (add sp,0xc); MenuEntryInit1([bp-0x22], [bp-0x12]) call
 *   0x0775 (placement-2 InitKey1) 0x0a7e..0x0a82; MenuEntryInit1
 *   ([bp-0x32], [bp-0x22]) call 0x05e4 0x0a8e..0x0a92; the three
 *   EntryRelease([bp-0x12]/[bp-0x22], 2) lcalls seg34:0xf3c
 *   0x0a95..0x0ab1; ladder 0xe; EntryQuery(this, [bp-0x32]) lcall
 *   seg34:0xfa8 0x0ab8..0x0ac8; ladder 0x16; EntryRelease
 *   ([bp-0x32], 2) 0x0acb..0x0ae4; tally [bp-0x36] += 4.
 *
 * The ds:0x20b2 fmt lit + the +0x44+0x19 offset = the prop-attr
 * fetch (the scene-side record stride). RUN [0x0af1,0x0b4c) 91 B
 * (6 fixups, md5 30a986a7) = fn15's EH/vt cells.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void far * far MenuEntryInit1(void far *node, void far *src,
                                     void far *key);
                             /* the trio renders (placements 1/2) */
extern void far * far MenuEntryInitKey1(void far *node,
                                        void far *dead,
                                        void far *key);
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x0fa8 */
extern void far * far PropRec(void far *p);
                             /* the [bp+a]->+0x44 record fetch */

void far * far PropPack(void far *p, LONG src)
{
    BYTE  l1[14], l2[14], l3[14];       /* [bp-0x12]/[bp-0x22]/[bp-0x32] */
    LONG  tally;                        /* [bp-0x36] */
    void far *r;
    void far *rec = PropRec(*(void far * far *)&src);

    MenuEntryInit1(&l1[0], (char far *)&src + 0x2c,
                   MK_FP(0 /*ds*/, 0x20b2));
    MenuEntryInit1(&l2[0], &l1[0],
                   (char far *)rec + 0x19 + 0x44 - 0x44);
    MenuEntryInit1(&l3[0], &l2[0], (char far *)&src + 0x1c);
    EntryRelease(&l1[0], 2);            /* 0x0a95 */
    EntryRelease(&l2[0], 2);            /* 0x0aa4 */
    r = EntryQuery(p, &l3[0]);          /* 0x0ab8 */
    EntryRelease(&l3[0], 2);
    tally += 4;
    return r;
}
