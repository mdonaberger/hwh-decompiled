/*
 * HC13D5.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x13d5 - the actor
 * packer (fn27, 293 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn27 [0x13d5,0x14fa) 293 B - ActorPack(this, src LONG): CHK(0x62)
 *   0x013df; EH ON (cell [bp-0x54], ladders 6/0xe/0x16); ax=seg
 *   bx=0x13b7, lcall seg55:0 0x013e7..0x013f1; eax = [bp+a]->+0x48
 *   word -> [bp-0x64]; WaveKind(ax) lcall seg30:0x1c73 (fn43 -
 *   SAME-SEGMENT far, add sp,2) 0x013f9..0x013fe -> [bp-0x62];
 *   ladder 6; the TRIPLE MenuEntry pack (7-arg forms): call 0x0f96
 *   (placement-3 Init1) with (src+0x2c, [bp+c], ds:0x20e0, +0x44+
 *   0x19 pair, src+0x1c) 0x01446..0x01449; call 0x1127 (placement-3
 *   InitKey1) 0x01456..0x01459; call 0x0f96 0x01466..0x01469; call
 *   0x0f96 0x01476..0x01479 (the FOUR-call pack - one more than
 *   FX0A1E's three); the three EntryRelease lcalls seg34:0xf3c
 *   0x0147c..0x014a6; ladder 0xe; EntryQuery(this, [bp-0x42]) lcall
 *   seg34:0xfa8 0x014ae..0x014be; ladder 0x16; EntryRelease
 *   ([bp-0x42], 2) 0x014c1..0x014da; tally [bp-0x46] += 4; return
 *   [bp-0x60]. RUN [0x136f,0x13d5) 102 B (9 fixups, md5 ff3190e9)
 *   ==ord27@0x091c precedes; RUN [0x14fa,0x1542) = ZP18BA's block.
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
                             /* the trio renders (placement 3) */
extern void far * far MenuEntryInitKey1(void far *node,
                                        void far *dead,
                                        void far *key);
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x0fa8 */
extern WORD       far WaveKind(WORD id);
                             /* fn43 @ 0x1c73 (same segment, far) */
extern void far * far PropRec(void far *p);

void far * far ActorPack(void far *p, LONG src)
{
    BYTE  l1[14], l2[14], l3[14], l4[14];
                             /* [bp-0x12]/[bp-0x22]/[bp-0x32]/[bp-0x42] */
    LONG  tally;                        /* [bp-0x46] */
    void far *r;
    WORD  kind;
    void far *rec = PropRec(*(void far * far *)&src);

    kind = WaveKind(*(WORD far *)((char far *)&src + 0x48));
    MenuEntryInit1(&l1[0], (char far *)&src + 0x2c,
                   MK_FP(0 /*ds*/, 0x20e0));
    MenuEntryInit1(&l2[0], &l1[0],
                   (char far *)rec + 0x19 + 0x44 - 0x44);
    MenuEntryInit1(&l3[0], &l2[0], (char far *)&src + 0x1c);
    MenuEntryInit1(&l4[0], &l3[0], (void far *)&kind);
    EntryRelease(&l1[0], 2);            /* 0x01483 */
    EntryRelease(&l2[0], 2);            /* 0x01492 */
    EntryRelease(&l3[0], 2);            /* 0x014a1 */
    r = EntryQuery(p, &l4[0]);          /* 0x014ae */
    EntryRelease(&l4[0], 2);
    tally += 4;
    return r;
}
