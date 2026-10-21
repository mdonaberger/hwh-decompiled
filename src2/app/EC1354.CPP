/*
 * EC1354.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x1354 - the cast
 * member family: ctor / dtor / dup / field-dtor (fns 13-16)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin,
 * base 0x10c80000.
 *
 * fn13 [0x1354,0x1507) 435 B - CastNew(tag LONG, a LONG, b LONG):
 *   CHK(0x36) 0x135e; EH ON (ladder cell [bp-0x24], module block
 *   DGROUP 0x1e00); null this -> FarAlloc(0x64) 0x01378, je 0x14ed
 *   (0f 84 5f 01 at 0x138a); fn18() cwde push (the cast-count
 *   getter, SAME-TU far) 0x138e..0x1395; CastInit(this, 0x11, n)
 *   lcall seg21:0x1884 (FUN_10a0_1884) 0x0139f..0x13a4 (add sp,0xa);
 *   vt pair #1: +2 = seg(fix 0x1f8b), = 0x1f93 literal 0x13a7..;
 *   vt pair #2 (+0x18/+0x1a): = seg(0x1f8b), = 0x1fef literal
 *   0x13b5..0x13be (BOTH vt cells inside the [0x1f8b,0x1fff) tail
 *   run - the APIV/vt shared table); TextListInit(+0x44) and
 *   (+0x54) 8-word forms 0x13c4..0x13eb; EntryAdopt(+0x44 <- [bp+a]
 *   pair) seg34:0x10a6 0x013ee..0x1410; the +0x48 dword count dec
 *   + push + vcall es:[bx+4] (list delete-one) 0x01413..0x01434;
 *   byte es:[bx] == 0x20 (space) -> skip 0x0143b..0x01442 (je
 *   0x1480); else EntryAdopt(ss:&[bp-0x12] <- ds:0x1e40) 8-word
 *   0x01449..0x01457; EntryQuery(+0x44, [bp-0x12]) 0x0145a..0x0146e;
 *   EntryRelease(ss:&[bp-0x12], 2) 0x01471..0x0147d; EntryAdopt
 *   (+0x54 <- [bp+e] pair) 0x01480..0x014a2; the +0x58 count >
 *   0x1e clamp: vcall es:[bx+4] (this+0x54, 0x1e), byte es:[bx]=0,
 *   DynListPurge(this+0x54) lcall seg34:0x1668 0x014b0..0x014e2;
 *   byte +0x41 = 0 0x014e8; gInstCount inc 0x014ed; return this.
 * fn14 [0x1507,0x1597) 144 B - CastFree(this, flag): si=flag;
 *   gInstCount dec 0x0151c; vt pairs reset (0x1f93/0x1fef both)
 *   0x01529..0x01545; DynListDtor(+0x54, 2) then (+0x44, 2) lcall
 *   seg34:0x0f3c 0x01546..0x0156b; CastDrop(this, 0) lcall
 *   seg21:0x18fa 0x0156e..0x0157b (add sp,6); test si,1 ->
 *   FarFree(this) 0x01584..0x0158f.
 * fn15 [0x15bb,0x16be) 259 B - CastDup(this, src LONG):
 *   CHK(0x2e) 0x015c5; EH ON; [bp+a]==0 -> FarAlloc(0x64), je
 *   0x1627; ladder 0xe; CastNew(local=FarAlloc result, 0, this+0x54,
 *   this+0x44) push cs; call 0x1354 0x015f8..0x01616 (add sp,0xc);
 *   tally -= 0x15 0x01619; ladder 6; result -> [bp-0x28];
 *   CastBind([bp-0x28], this) lcall seg21:0x1962 0x01643..0x0164e
 *   (add sp,8); EntryAdopt(+0x44 <- dup+0x44 pair) 0x01651..0x0167a;
 *   EntryAdopt(+0x54 <- dup+0x54 pair) 0x0167d..0x016a6; return.
 * fn16 [0x1706,0x1790) 138 B - CastFieldSet(this, src LONG, a
 *   LONG): EH ON; EntryQuery(src+0x44, [bp-0x12]) 0x01728..0x0173c;
 *   EntryQuery(this, [bp-0x12] again) 0x01744..0x01754; EntryRelease
 *   (this, 2) 0x01757..0x0176b; ladder dance; [bp-0x16] += 4 -
 *   the same-tail epilogue shape as the trio (the [bp-0x30] read at
 *   0x01780).
 *
 * The 21:0x1884/0x18fa/0x1962 family = ord21 (gid 0x10a0, auth/
 * unlock_launcher band). fns 13-16 form ONE TU (fn13 <- fn15 push-cs).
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

extern void far * far FarAlloc(WORD cb);   /* FUN_1000_402a */
extern void       far FarFree(void far *p);/* FUN_1000_3f8a */
extern void       far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */
extern void       far EntryAdopt(void far *dst, void far *src);
                             /* seg34:0x10a6 */
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void       far DynListPurge(void far *lst);
                             /* seg34:0x1668 (FUN_1108_1668) */
extern void       far DynListDtor(void far *lst, WORD flag);
                             /* seg34:0x0f3c shared list-dtor cell */
extern void       far CastInit(void far *p, WORD tag, WORD n);
                             /* seg21:0x1884 (FUN_10a0_1884) */
extern void       far CastDrop(void far *p, WORD flag);
                             /* seg21:0x18fa */
extern void       far CastBind(void far *dup, void far *src);
                             /* seg21:0x1962 */
extern WORD       far CastCount(void);
                             /* fn18 @ 0x19c1 (same TU) */
extern void       far ListTrim(void far *lst, WORD keep);
                             /* the vcall +4 trim cited at 0x014c4
                              * (list delete-one on the +0x54 list) */

#define gInstCount (*(LONG near *)0x10)

void far * far CastNew(LONG tag, LONG a, LONG b);
void       far CastFree(void far *p, WORD flag);
void far * far CastDup(void far *p, LONG src);
void       far CastFieldSet(void far *p, LONG src, LONG a);

void far * far CastNew(LONG tag, LONG a, LONG b)
{
    void far *p;                        /* [bp+6] */
    void far *l1, *l2;                  /* [bp-0x12] */

    p = (void far *)0L;
    if (p == (void far *)0L) {
        p = FarAlloc(0x64);             /* 0x01378 */
        if (p == (void far *)0L)
            return p;
    }
    CastInit(p, 0x11, (WORD)CastCount());       /* 0x0139f */
    *(void far * far *)p = (void far *)0x1f93L;      /* vt1 */
    *(void far * far *)((char far *)p + 0x18) =
        (void far *)0x1fefL;                         /* vt2 */
    TextListInit((char far *)p + 0x44, (void far *)0L);
    TextListInit((char far *)p + 0x54, (void far *)0L);
    EntryAdopt((char far *)p + 0x44, *(void far * far *)&a);
    /* the +0x48 seed row: delete-one + the space-char scan */
    {
        void far *seed = EntryQuery((char far *)p + 0x44, &l2);
        if (*(BYTE far *)seed != 0x20) {
            TextListInit(&l1, MK_FP(0 /*ds*/, 0x1e40)); /* 0x0144a */
            EntryQuery((char far *)p + 0x44, &l1);
            EntryRelease(&l1, 2);
        }
    }
    EntryAdopt((char far *)p + 0x54, *(void far * far *)&b);
    if (*(LONG far *)((char far *)p + 0x58) > 0x1e) {   /* 0x014a8 */
        ListTrim((char far *)p + 0x54, 0x1e);           /* vcall+4 */
        DynListPurge((char far *)p + 0x54);             /* 0x014dd */
    }
    *(BYTE far *)((char far *)p + 0x41) = 0;            /* 0x014e8 */
    gInstCount += 1;
    return p;
}

void far CastFree(void far *p, WORD flag)
{
    register WORD f = flag;
    gInstCount -= 1;
    if (p == (void far *)0L)
        return;
    *(void far * far *)p = (void far *)0x1f93L;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0x1fefL;
    DynListDtor((char far *)p + 0x54, 2);
    DynListDtor((char far *)p + 0x44, 2);
    CastDrop(p, 0);
    if (f & 1)
        FarFree(p);
}

void far * far CastDup(void far *p, LONG src)
{
    void far *dup;                      /* [bp-0x28] */

    dup = (void far *)src;
    if (dup == (void far *)0L) {
        dup = FarAlloc(0x64);           /* 0x015df */
        if (dup != (void far *)0L) {
            CastNew(*(LONG far *)&dup, 0,
                    *(LONG far *)&p);   /* 0x015f8 (a=+0x54 path) */
        }
    }
    CastBind(dup, p);                   /* 0x01643 */
    EntryAdopt((char far *)p + 0x44, (char far *)dup + 0x44);
    EntryAdopt((char far *)p + 0x54, (char far *)dup + 0x54);
    return dup;
}

void far CastFieldSet(void far *p, LONG src, LONG a)
{
    void far *l1;                       /* [bp-0x12] */

    EntryQuery((char far *)src + 0x44, &l1);    /* 0x01728 */
    EntryQuery(p, &l1);                         /* 0x01744 */
    EntryRelease(p, 2);
    /* [bp-0x16] += 4 (0x01778) - the trio-shared tally epilogue */
    (void)a;
}
