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

extern void far * far DynListFetch(void far *lst);
                             /* seg34:0x1a28 - the 4-B call (push the
                              * src+0x44 pair, add sp,4); the result
                              * dx:ax -> the slot ([bp-0x3c]/[bp-0x40]) */
extern void       far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x0fa8 (the 2-word form) */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern WORD       far ObjDrop(void far *p, WORD flag);
                             /* seg55:0x030b; add sp,6; the result
                              * movzx'd into the tally (0x018ad) */
extern char ED_FMTE42[4];                /* ds:0x1e42 - the RecFmt fmt
                                          * DGROUP-array law */
extern WORD       far RecFmt(void far *buf, void far *fmt, WORD a,
                             void far *b, void far *c);
                             /* seg1:0x2bdf; add sp,0x12 - the 18-B
                              * five-arg formatted build */
extern void       far errFmt1(void far *rec);
                             /* seg54:0x0f2e; the 4-B interleave call
                              * (add sp,4) of the staged error block */
extern void       far RecFail10(void far *rec, WORD z1, WORD lit,
                                LONG z2, WORD ffff, WORD z3, WORD five,
                                WORD z4, WORD z5, LONG z6);
                             /* seg55:0x18c9; add sp,0x1a - THE 13-WORD
                              * errFmt2-family ABI (the PL0FF3 law) */

/* the TLBuf guard (l1 [bp-0x12]): INSERT1 dtor-carrying local - the
 * target arms the RecFmt..EntryRelease span with the {6,0xe,0x16,
 * 0x1e,0x26,0x2e,0x36} ladder at [bp-0x2c]; l1's target release is
 * IMPLICIT (the entries hand off to self via EntryQuery), so the
 * scope-end dtor is the named +9 probe cell */
class TLBuf {
public:
    TLBuf(void far *src) { TextListInit(this, src); }
    ~TLBuf()             { EntryRelease(this, 2); }
private:
    BYTE _pad[14];
};

/* the vtable-object class for the freed-list dtor vcalls (slot 0,
 * the es:[bx] form at 0x018ca/0x01913); the MCD1968 armed-delete
 * law renders them as `delete` (arm/disarm states around the vcall) */
class RecVt {
public:
    virtual ~RecVt();                    /* the MCD1968 armed-delete
                                          * law: the deleting-dtor
                                          * vcall (slot 0, flag 3) is
                                          * `delete`'s render, and the
                                          * dtor-carrying class arms
                                          * the region */
    virtual void far v00(WORD flag);
};

void far * far CastTextLoad(void far *self, LONG src)
{
    RecVt far *s1, *s2;                 /* [bp-0x3c], [bp-0x40] */
    RecVt far *d1, *d2;                 /* [bp-0x16], [bp-0x1a]: the
                                         * release-path slot copies */
    BYTE  fmt[0x440];                   /* [bp-0x444] */
    WORD  fh;                           /* [bp-0x42] */
    BYTE  l1[14];                       /* [bp-0x12]: POD (V5 handoff -
                                         * the A-side's tracked cell) */

    BYTE  errrec[10];                   /* [bp-0x44] */
    LONG  tally;                        /* [bp-0x1e] */

    s1 = (RecVt far *)DynListFetch((char far *)src + 0x44);  /* 0x0183b */
    s2 = (RecVt far *)DynListFetch((char far *)src + 0x54);  /* 0x01853 */
    fh = RecFmt(fmt, ED_FMTE42, 0x11,
                *(void far * far *)((char far *)s2 + 8),
                *(void far * far *)((char far *)s1 + 8));
                             /* 0x01861..0x01888: add sp,0x12 - the
                              * 18-B formatted build (buf, ds:0x1e42,
                              * 6a 11, deref s2+8, deref s1+8) */
    d1 = s1;                            /* 66 8b -> [bp-0x16] */
    if (d1 != (RecVt far *)0L) {        /* 0x01896 */
        tally += (LONG)(unsigned)ObjDrop(d1, 0);   /* add sp,6;
                                          * movzx eax,ax; add [0x10] */
        delete d1;                      /* 0x018bc: the ARMED DELETE
                                         * (flag-3 deleting vcall) */
    }
    d2 = s2;                            /* 66 8b -> [bp-0x1a] */
    if (d2 != (RecVt far *)0L) {        /* 0x018df */
        tally += (LONG)(unsigned)ObjDrop(d2, 0);
        delete d2;                      /* 0x01913 */
    }
    if (fh == (WORD)-1) {               /* 0x01920 cmp [bp-0x42],-1 */
        errFmt1(&errrec[0]);            /* 0x0193d; add sp,4 - the
                                         * interleave call */
        RecFail10(&errrec[0], 0, 0x1bbf, 0L, 0xffff, 0, 5, 0, 0, 0L);
                             /* 0x01950; add sp,0x1a - THE 13-WORD
                              * errFmt2-family ABI, byte-identical to
                              * FD07BA fn26's block (0x1926..0x01955):
                              * 11 words staged, call #1 eats the top
                              * pair, the last 4 words complete #2 */
    }
    /* V5 PROBE B-side (varargs-fix sec.4 row V5, the ED1814 cell): l1
     * as the HANDOFF spelling - POD + explicit TextListInit, NO
     * tracked local, so the scope-end dtor (+9 the target lacks - its
     * entries hand off to self via EntryQuery) is NOT armed. A-side =
     * the window's ED1814 (TLBuf l1, armed). */
    TextListInit(&l1[0], fmt);           /* 0x0195d; add sp,8 */
    EntryQuery(self, &l1);               /* 0x01975; add sp,8 - the
                                          * dx:ax ret-save rides the
                                          * ladder (priced) */
    EntryRelease(self, 2);              /* 0x0199c; add sp,6 */
    tally += 4;                         /* 0x019a9 add/adc */
    return (void far *)0L;              /* the park [bp-0x38] cell is
                                         * EH-domain (priced) */
}

char ED_FMTE42[4] = { 0, 0, 0, 0 };      /* ds:0x1e42 stand-in */
