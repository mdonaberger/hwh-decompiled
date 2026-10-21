/*
 * ED1814.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x1814 - the cast
 * text loader (fn17, 429 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin,
 * base 0x10c80000.
 *
 * fn17 [0x1814,0x19c1) 429 B - CastTextLoad(this, src LONG):
 *   CHK(0x442) 0x0181e (the segment's biggest frame); EH ON
 *   (ladder cell [bp-0x2c], ladders 6/0xe/0x16/0x1e/0x26/0x2e/0x36
 *   through the body); ax=seg bx=0x17d6, lcall seg55:0 0x01826..
 *   DynListFetch(src+0x44, [bp+c]) lcall seg34:0x1a28 4-byte form
 *   0x0183b -> [bp-0x3c]; DynListFetch(src+0x54, [bp+c]) -> [bp-0x40]
 *   0x01849..0x01860; RecFmt(&[bp-0x444], ds:0x1e42, 0x11,
 *   [bp-0x40] pair, [bp-0x3c] pair) lcall seg1:0x2bdf (FUN_1000_2bdf,
 *   the varargs formatter) 0x01877..0x01888 (add sp,0x12) -> [bp-0x42];
 *   [bp-0x16] = [bp-0x3c]; nonnull -> ObjDrop(l, 0) seg55:0x30b +
 *   tally += + vcall es:[bx] free 0x0189d..0x018d5 (ladders 0xe/6);
 *   same for [bp-0x40] -> [bp-0x1a] 0x018d7..0x0191f (ladders
 *   0x1e/0x16); [bp-0x42] == -1 -> the error path 0x01920..0x01955:
 *   ErrBuild7(&[bp-0x44], 0, 0, 0, 5, 0xffff:0x1bf3(seg8 lit), 0)
 *   lcall seg54:0xf2e 0x0193d..0x01942 (add sp,4); RecFail10
 *   (&[bp-0x44], ss, ds:0x1bbf) lcall seg55:0x18c9 0x0194a..0x01955
 *   (add sp,0x1a); ladder 0x26; TextListInit(&[bp-0x12] <-
 *   &[bp-0x444]) lcall seg34:0xe42 0x0195d..0x0196d; ladder 0x2e;
 *   EntryQuery(this, [bp-0x12]) lcall seg34:0xfa8 0x01975..0x01985;
 *   ladder 0x36; EntryRelease(this, 2) 0x01988..0x019a1; tally
 *   [bp-0x1e] += 4 0x019a9; return [bp-0x38].
 *
 * The ds:0x1e42/0x1bbf literals live in ord 8 (seg8, 0x1040). The
 * double free-with-tally of the two fetched strings = the ladder
 * pattern roll3's WS0995 named (the version-gate cousins).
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

extern void       far DynListFetch(void far *lst, WORD idx,
                                   void far *out);
                             /* seg34:0x1a28 - 4-byte (off-pair) call */
extern void       far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x0fa8 (the 2-word form) */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern WORD       far ObjDrop(void far *p, WORD flag);
                             /* seg55:0x030b */
extern void       far ObjFree(void far *p);
                             /* the es:[bx] vcall */
extern WORD       far RecFmt(void far *buf, void far *fmt,
                             ...);
                             /* seg1:0x2bdf (FUN_1000_2bdf); add
                              * sp,0x12 here = 6 words after the
                              * (ss:buf, ds:fmt, w) head */
extern void       far ErrBuild7(void far *out, LONG a, LONG b,
                                LONG c, WORD n, void far *lit, LONG d);
                             /* seg54:0x0f2e (FUN_11a8_0f2e cell) */
extern void       far RecFail10(void far *rec, WORD sseg,
                                void far *lit);
                             /* seg55:0x18c9 (FUN_11b0_18c9);
                              * add sp,0x1a */

void far * far CastTextLoad(void far *self, LONG src)
{
    void far *s1, *s2;                  /* [bp-0x3c], [bp-0x40] */
    BYTE  fmt[0x432];                   /* [bp-0x444] */
    WORD  fh = -1;                      /* [bp-0x42] */
    void far *l1;                       /* [bp-0x12] */
    BYTE  err[0x32];                    /* [bp-0x44] */
    LONG  tally;                        /* [bp-0x1e] */

    DynListFetch((char far *)src + 0x44, *(WORD far *)&src, &s1);
    DynListFetch((char far *)src + 0x54, *(WORD far *)&src, &s2);
    fh = RecFmt(fmt, MK_FP(0 /*ds*/, 0x1e42), 0x11, s2, s1);
    if (s1 != (void far *)0L) {         /* 0x01896 */
        tally += ObjDrop(s1, 0);
        ObjFree(s1);
    }
    if (s2 != (void far *)0L) {         /* 0x018df */
        tally += ObjDrop(s2, 0);
        ObjFree(s2);
    }
    if (fh == (WORD)-1) {                     /* 0x01920 */
        ErrBuild7(err, 0, 0, 0, 5,
                  MK_FP(0 /*seg8*/, 0x1bf3), 0);
        RecFail10(err, FP_SEG(err), MK_FP(0 /*seg8*/, 0x1bbf));
    }
    TextListInit(&l1, fmt);             /* 0x0195d */
    EntryQuery(self, &l1);              /* 0x01975 */
    EntryRelease(self, 2);
    tally += 4;                         /* 0x019a9 */
    return (void far *)0L;
}
