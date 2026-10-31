/*
 * HD1542.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x1542 - the actor
 * formatter (fn28, 231 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn28 [0x1542,0x1629) 231 B - ActorFmt(this, src LONG): CHK(0xb2)
 *   0x0154c; EH ON (cell [bp-0x24], ladders 6/0xe/0x16); ax=seg
 *   bx=0x1524, lcall seg55:0 0x01554..0x0155e; RecFmt(&[bp-0xb4],
 *   ds:0x20e8, [bp+a]->+0x48 word, ([bp+a]->+0x44)->+0x15 word, 2)
 *   lcall seg1:0x2bdf 0x0157d..0x01582 (add sp,0xe) -> [bp-0x32];
 *   == -1 -> ErrBuild7 (0xffff:0x1bf3) lcall seg54:0xf2e
 *   0x015a5..0x015aa (add sp,4); RecFail10 (ds:0x1bbf) lcall
 *   seg55:0x18c9 0x015b2..0x015b8 (add sp,0x1a); ladder 6;
 *   TextListInit([bp-0x12] <- &[bp-0xb4]) lcall seg34:0xe42
 *   0x015c5..0x015d5; ladder 0xe; EntryQuery(this, [bp-0x12]) lcall
 *   seg34:0xfa8 0x015dd..0x015ed; ladder 0x16; EntryRelease
 *   ([bp-0x12], 2) 0x015f0..0x01609; tally += 4; return [bp-0x30].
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

extern WORD       far RecFmt(void far *buf, void far *fmt,
                             ...);
                             /* seg1:0x2bdf */
extern void       far ErrBuild7(void far *out, LONG a, LONG b,
                                LONG c, WORD n, void far *lit, LONG d);
                             /* seg54:0x0f2e */
extern void       far RecFail10(void far *rec, WORD sseg,
                                void far *lit);
                             /* seg55:0x18c9 */
extern void       far TextListInit(void far *buf, void far *src);
extern void far * far EntryQuery(void far *obj, void far *key);
extern void       far EntryRelease(void far *obj, WORD flag);
extern void far * far PropRec(void far *p);
extern BYTE err28[10];                  /* the fn28 error cell */

void far * far ActorFmt(void far *p, LONG src)
{
    BYTE  buf[0xac];                    /* [bp-0xb4] */
    BYTE  l1[14];                       /* [bp-0x12] */
    WORD  fh;
    LONG  tally;                        /* [bp-0x30] */
    void far *r;
    void far *rec = PropRec(*(void far * far *)&src);

    fh = RecFmt(buf, MK_FP(0 /*ds*/, 0x20e8),
                *(WORD far *)((char far *)&src + 0x48),
                *(WORD far *)((char far *)rec + 0x15), 2);
    if (fh == (WORD)-1) {
        ErrBuild7(err28, 0, 0, 0, 5, MK_FP(0 /*seg8*/, 0x1bf3), 0);
        RecFail10(err28, FP_SEG(err28), MK_FP(0 /*seg8*/, 0x1bbf));
    }
    TextListInit(&l1[0], buf);          /* 0x015c5 */
    r = EntryQuery(p, &l1[0]);          /* 0x015dd */
    EntryRelease(&l1[0], 2);
    tally += 4;
    return r;
}
