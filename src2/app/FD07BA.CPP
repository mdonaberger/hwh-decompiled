/*
 * FD07BA.CPP - MAIN16.DLL gid 0x10d8 ord 28 @ 0x07ba - the 0x46-class
 * sprite family: ctor / dtor / dup / formatter / combiner
 * (fns 23-27)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord28.bin,
 * base 0x10d80000.
 *
 * fn23 [0x07ba,0x0836) 124 B - SpriteNew(this LONG, tag WORD):
 *   CHK(0); EH OFF; null this -> FarAlloc(0x46) 0x07d2..0x07e4 (je
 *   0x826); fn28() cwde push (the class-id getter, SAME-TU near)
 *   0x07e6..0x07ec; SpriteInit(this, 0xd, n) lcall seg9:0x9ac
 *   (FUN_1040_09ac) 0x07f7..0x07fc (add sp,0xe); vt pair +2=seg(fix
 *   seg0x1c@0xcc6 = SELF), = 0xcce literal; vt2 +0x18/+0x1a =
 *   0xd2a literal 0x080d..0x0816; +0x44 = [bp+a] 0x081c..0x0822;
 *   gInstCount inc; return this.
 * fn24 [0x0836,0x089e) 104 B - SpriteFree(this, flag): si=flag;
 *   gInstCount dec; vt pairs reset (0xcce/0xd2a) 0x0858..0x0874;
 *   SpriteDrop(this, 0) lcall seg9:0xa50 (FUN_1040_0a50) 0x0875..
 *   0x0882 (add sp,6); test si,1 -> FarFree 0x088b..0x0896.
 * fn25 [0x08c2,0x096e) 172 B - SpriteDup(this, src LONG): CHK(0x26);
 *   EH ON (cell [bp-0x18], ladders 0xe/6); [bp+a]==0 -> FarAlloc
 *   (0x46), je 0x921; ladder 0xe; SpriteNew(local, [bp+6]->+0x44)
 *   push cs; call 0x07ba 0x08ff..0x0910 (add sp,6); tally -= 0xd;
 *   ladder 6; result -> [bp-0x28]; SpriteBind([bp-0x28], this)
 *   lcall seg9:0xb32 (FUN_1040_0b32) 0x0937..0x0948 (add sp,8);
 *   +0x44 swap: [bp-0x28]->+0x44 = this->+0x44 0x094b..0x0958;
 *   return [bp-0x28].
 * fn26 [0x09b6,0x0a92) 220 B - SpriteFmt(this, src LONG): CHK(0xb2);
 *   EH ON (cell [bp-0x24], ladders 6/0xe/0x16); [bp+a]->+0x44 word
 *   push; RecFmt(&[bp-0xb4], ds:0x1fe4, 0xd) lcall seg1:0x2bdf
 *   0x09e6..0x09eb (add sp,0xc) -> [bp-0x32]; == -1 -> ErrBuild7
 *   (0xffff:0x1bf3) lcall seg54:0xf2e 0x0a0e..0x0a13; RecFail10
 *   (ds:0x1bbf) lcall seg55:0x18c9 0x0a21..0x0a26 (add sp,0x1a);
 *   ladder 6; TextListInit([bp-0x12] <- &[bp-0xb4]) 0x0a2e..0x0a3e;
 *   ladder 0xe; EntryQuery(this, [bp-0x12]) lcall seg34:0xfa8
 *   0x0a46..0x0a56; ladder 0x16; EntryRelease(this, 2) 0x0a59..;
 *   tally += 4; return [bp-0x30].
 * fn27 [0x0ae4,0x0b9b) 183 B - SpriteJoin(this, src LONG): CHK(0x3e);
 *   EH ON (cell [bp-0x34], ladders 6/0xe/0x16); the DOUBLE combine:
 *   MenuEntryInitList(&[bp-0x12], src+0x2c, ds:0x1ff2, src+0x1c)
 *   push cs; call 0x0737 (fn22 = the trio InitKey1) 0x0b24..0x0b28
 *   (add sp,0xc); MenuEntryInitList([bp-0x12], [bp-0x22]) push cs;
 *   call 0x05a6 (fn20 = trio InitList1) 0x0b34..0x0b38; EntryRelease
 *   ([bp-0x12], 2) lcall seg34:0xf3c 0x0b3b..0x0b47; ladder 0xe;
 *   EntryQuery(this, [bp-0x22]) lcall seg34:0xfa8 0x0b4f..0x0b5f;
 *   ladder 0x16; EntryRelease([bp-0x22], 2) 0x0b62..0x0b7b; tally
 *   [bp-0x26] += 4; return [bp-0x40].
 *
 * The 0x46-byte class + the ds:0x1fe4/0x1ff2 fmt lits (DGROUP, this
 * band) = the sprite-name grammar. fns 23-27 form ONE TU with the
 * trio (push-cs chain 0x07ba <- 0x090d; 0x0b24 -> 0x0737).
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

extern BYTE err10[10];                  /* fn26's [bp-0x34] error cell */
extern void far * far FarAlloc(WORD cb);
extern void       far FarFree(void far *p);
extern void       far SpriteInit(void far *p, WORD tag, WORD n);
                             /* seg9:0x09ac (FUN_1040_09ac); add sp,0xe */
extern void       far SpriteDrop(void far *p, WORD flag);
                             /* seg9:0x0a50 */
extern void       far SpriteBind(void far *dup, void far *src);
                             /* seg9:0x0b32 */
extern WORD       far SpriteClass(void);
                             /* fn28 @ 0x0b9b (same TU) */
extern WORD       far RecFmt(void far *buf, void far *fmt, ...);
                             /* seg1:0x2bdf */
extern void       far ErrBuild7(void far *out, LONG a, LONG b,
                                LONG c, WORD n, void far *lit, LONG d);
                             /* seg54:0x0f2e */
extern void       far RecFail10(void far *rec, WORD sseg,
                                void far *lit);
                             /* seg55:0x18c9 */
extern void       far TextListInit(void far *buf, void far *src);
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x0fa8 */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void far * far MenuEntryInitList1(void far *node,
                              void far *list, void far *key);
                             /* fn20 @ 0x05a6 (same TU) */
extern void far * far MenuEntryInitKey1(void far *node,
                              void far *dead, void far *key);
                             /* fn22 @ 0x0737 (same TU) */

#define gInstCount (*(LONG near *)0x10)

void far * far SpriteNew(LONG thisp, WORD tag)
{
    void far *p = *(void far * far *)&thisp;

    (void)tag;
    if (p == (void far *)0L) {
        p = FarAlloc(0x46);             /* 0x07d2 */
        if (p == (void far *)0L)
            return p;
    }
    SpriteInit(p, 0xd, (WORD)SpriteClass());     /* 0x07f7 */
    *(void far * far *)p = (void far *)0xcceL;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0xd2aL;
    *(WORD far *)((char far *)p + 0x44) =
        *(WORD far *)((char far *)&thisp);           /* 0x081f */
    gInstCount += 1;
    return p;
}

void far SpriteFree(void far *p, WORD flag)
{
    register WORD f = flag;
    gInstCount -= 1;
    if (p == (void far *)0L)
        return;
    *(void far * far *)p = (void far *)0xcceL;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0xd2aL;
    SpriteDrop(p, 0);
    if (f & 1)
        FarFree(p);
}

void far * far SpriteDup(void far *p, LONG src)
{
    void far *dup = *(void far * far *)&src;
    LONG tally;

    if (dup == (void far *)0L) {
        dup = FarAlloc(0x46);           /* 0x08e6 */
        if (dup != (void far *)0L)
            SpriteNew(*(LONG far *)&dup,
                      *(WORD far *)((char far *)p + 0x44));
    }
    SpriteBind(dup, p);                 /* 0x0937 */
    *(WORD far *)((char far *)dup + 0x44) =
        *(WORD far *)((char far *)p + 0x44);         /* 0x094b */
    return dup;
}

void far SpriteFmt(void far *p, LONG src)
{
    BYTE  buf[0xac];                    /* [bp-0xb4] */
    BYTE  l1[14];                       /* [bp-0x12] */
    WORD  fh;
    LONG  tally;

    fh = RecFmt(buf, MK_FP(0 /*ds*/, 0x1fe4),
                *(WORD far *)((char far *)&src + 4));
    if (fh == (WORD)-1) {
        ErrBuild7(err10, 0, 0, 0, 5, MK_FP(0 /*seg8*/, 0x1bf3), 0);
        RecFail10(err10, FP_SEG(err10), MK_FP(0 /*seg8*/, 0x1bbf));
    }
    TextListInit(&l1[0], buf);          /* 0x0a2e */
    EntryQuery(p, &l1[0]);              /* 0x0a46 */
    EntryRelease(p, 2);
    tally += 4;
}

void far * far SpriteJoin(void far *p, LONG src)
{
    BYTE  l1[14], l2[14];               /* [bp-0x12], [bp-0x22] */
    void far *r;
    LONG  tally;

    MenuEntryInitKey1(&l1[0],
                      (char far *)&src + 0x2c,
                      MK_FP(0 /*ds*/, 0x1ff2));
    MenuEntryInitList1(&l2[0], &l1[0], &l1[0]);  /* the 12-B
                              * cleanup = the 3-dword form; the key
                              * slot rides the [bp-0x12] buffer */
    EntryRelease(&l1[0], 2);            /* 0x0b3b */
    r = EntryQuery(p, &l2[0]);          /* 0x0b4f */
    EntryRelease(&l2[0], 2);
    tally += 4;
    return r;
}
