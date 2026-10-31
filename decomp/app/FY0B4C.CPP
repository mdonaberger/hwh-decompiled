/*
 * FY0B4C.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x0b4c - the prop
 * formatter (fn15, 238 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn15 [0x0b4c,0x0c3a) 238 B - PropFmt(this, src LONG): CHK(0xb2)
 *   0x0b56; EH ON (cell [bp-0x24], ladders 6/0xe/0x16); ax=seg
 *   bx=0xb2e, lcall seg55:0 0x0b5e..0x0b68; the RecFmt build:
 *   [bp+a]->+0x48 word, [bp+a]->+0x4a word, ([bp+a]->+0x44)->+0x15
 *   word, 3, ds:0x20b9 -> RecFmt(&[bp-0xb4], ...) lcall seg1:0x2bdf
 *   0x0b8e..0x0b93 (add sp,0x10) -> [bp-0x32]; == -1 -> ErrBuild7
 *   (0xffff:0x1bf3) lcall seg54:0xf2e 0x0bb6..0x0bbb (add sp,4);
 *   RecFail10 (ds:0x1bbf) lcall seg55:0x18c9 0x0bc3..0x0bc9 (add
 *   sp,0x1a); ladder 6; TextListInit([bp-0x12] <- &[bp-0xb4]) lcall
 *   seg34:0xe42 0x0bd6..0x0be6; ladder 0xe; EntryQuery(this,
 *   [bp-0x12]) lcall seg34:0xfa8 0x0bee..0x0bfe; ladder 0x16;
 *   EntryRelease([bp-0x12], 2) 0x0c01..0x0c15; tally += 4; return
 *   [bp-0x30]. RUN [0x0c3a,0x0c52) = fn16's cell; RUN
 *   [0x0af1,0x0b4c) precedes.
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
                             /* seg34:0x0e42 */
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x0fa8 */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void far * far PropRec(void far *p);
extern BYTE err15[10];                  /* the fn15 error cell */

void far * far PropFmt(void far *p, LONG src)
{
    BYTE  buf[0xac];                    /* [bp-0xb4] */
    BYTE  l1[14];                       /* [bp-0x12] */
    WORD  fh;
    LONG  tally;                        /* [bp-0x30] */
    void far *r;
    void far *rec = PropRec(*(void far * far *)&src);

    fh = RecFmt(buf, MK_FP(0 /*ds*/, 0x20b9),
                *(WORD far *)((char far *)&src + 0x48),
                *(WORD far *)((char far *)&src + 0x4a),
                *(WORD far *)((char far *)rec + 0x15), 3);
    if (fh == (WORD)-1) {
        ErrBuild7(err15, 0, 0, 0, 5, MK_FP(0 /*seg8*/, 0x1bf3), 0);
        RecFail10(err15, FP_SEG(err15), MK_FP(0 /*seg8*/, 0x1bbf));
    }
    TextListInit(&l1[0], buf);          /* 0x0bd6 */
    r = EntryQuery(p, &l1[0]);          /* 0x0bee */
    EntryRelease(&l1[0], 2);
    tally += 4;
    return r;
}
