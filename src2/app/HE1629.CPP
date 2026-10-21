/*
 * HE1629.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x1629 - the actor
 * cell ops: play/fetch/match/class-getter/2nd-ctor (fns 29-33)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn29 [0x1629,0x1660)  55 B - ActorPlay(p) (twin ord27@0x0be1):
 *   CHK(0); EH OFF; push [bp+6]->+0x48/+0x46/+0x44 words; push the
 *   [0x4f52]/[0x4f50] pair; lcall seg45:0x982 0x01654..0x01659
 *   (add sp,0xa - 5 words). NON-EH.
 * fn30 [0x1660,0x16b2)  82 B - ActorFetch(p) (twin ord27@0x0c18):
 *   CHK(0); EH OFF; the same 5-word push + lcall seg45:0x982
 *   0x0168b..0x01690; then the 4-word push + lcall seg44:0x2b38
 *   0x016a6..0x016ab (add sp,8). NON-EH.
 * fn31 [0x16b2,0x16ec)  58 B - ActorMatch(p, rec LONG, w WORD):
 *   CHK(0); EH OFF; eax = [bp+6]->+0x44 dword; cmp [bp+e] dword;
 *   jne fail (0x16cf 75 15); ax = [bp+6]->+0x48; cmp [bp+a]->+8
 *   word; jne fail (0x16df 75 05); return ax=1/0 0x16e1..0x16e8.
 * fn32 [0x16ec,0x1704)  24 B - ActorClass(): CHK(0); return ax=2
 *   0x016fd (twin ord27@0x0cc2; decomp FUN_10e8_16ec).
 * fn33 [0x1704,0x17fe) 250 B - ActorNew2(this LONG, rec LONG):
 *   CHK(0xc) 0x0170e; EH OFF; null this -> FarAlloc(0x4a) 0x0171d..
 *   0x0172f (je 0x17eb, 0f 84 b8 00 at 0x0172f); fn32() cwde push;
 *   ActorInit9b(this, 2, n) lcall seg9:0xab8 0x01743..0x01748
 *   (add sp,0xa); vt pairs (0x1806/0x1862, seg fix 0x17fe)
 *   0x0174b..0x01767; eax = [bp+a]->+8 dword -> [bp-0xc];
 *   ScanFields(this+0x48, ss:&[bp-8], ss:&[bp-6], ds:0x20fa,
 *   [bp-0xa], [bp-0xc]) lcall seg1:0x2c65 0x01792..0x01797 (add
 *   sp,0x14) -> [bp-4]; == 3 -> ok je 0x17d5; ErrBuild7
 *   (0xffff:0x1a05) lcall seg54:0xeeb 0x017ba..0x017bf; RecFail10
 *   (ds:0x19d1) lcall seg55:0x18c9 0x017c7..0x017cd (add sp,0x1a);
 *   TokenPut([bp-8]) lcall seg12:0x641 0x017d5..0x017dd (add sp,2)
 *   -> +0x44/+0x46 pair 0x017e0..0x017e7; gInstCount inc; return.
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

extern void       far ActorPlay45(void far *h, void far *p);
                             /* seg45:0x0982 - 5-word call through
                              * the [0x4f50] pair */
extern void       far ActorFetch44(void far *h, void far *p);
                             /* seg44:0x2b38 - 4-word call */
extern void       far ActorInit9b(void far *p, WORD a, WORD n);
                             /* seg9:0x0ab8 (FUN_1040_0ab8) */
extern void far * far FarAlloc(WORD cb);
extern WORD       far ScanFields(void far *o1, void far *o2,
                                 void far *fmt, ...);
                             /* seg1:0x2c65 */
extern void       far ErrBuild7(void far *out, LONG a, LONG b,
                                LONG c, WORD n, void far *lit, LONG d);
                             /* seg54:0x0eeb */
extern void       far RecFail10(void far *rec, WORD sseg,
                                void far *lit);
                             /* seg55:0x18c9 */
extern void       far TokenPut(void far *w);
                             /* seg12:0x0641 */
extern void far * far SceneHandlePair(void);

#define gInstCount (*(LONG near *)0x10)

void far ActorPlay(void far *p)
{
    ActorPlay45(SceneHandlePair(), p);  /* 0x01654 */
}

void far ActorFetch(void far *p)
{
    ActorPlay45(SceneHandlePair(), p);  /* 0x0168b */
    ActorFetch44(SceneHandlePair(), p); /* 0x016a6 */
}

BYTE far ActorMatch(void far *p, LONG rec, WORD w)
{
    (void)w;
    if (*(LONG far *)((char far *)p + 0x44) !=
        *(LONG far *)&rec)              /* 0x016cb */
        return 0;
    if (*(WORD far *)((char far *)p + 0x48) !=
        *(WORD far *)((char far *)&rec + 8))         /* 0x016db */
        return 0;
    return 1;                           /* 0x016e1 */
}

WORD far ActorClass(void)
{
    return 2;                           /* 0x016fd */
}

void far * far ActorNew2(LONG thisp, LONG rec)
{
    void far *p = *(void far * far *)&thisp;
    BYTE  l1[8];                        /* [bp-6]/[bp-8] */
    WORD  nf;                           /* [bp-4] */

    if (p == (void far *)0L) {
        p = FarAlloc(0x4a);             /* 0x0171d */
        if (p == (void far *)0L)
            return p;
    }
    ActorInit9b(p, 2, (WORD)ActorClass());       /* 0x01743 */
    *(void far * far *)p = (void far *)0x1806L;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0x1862L;
    nf = ScanFields((char far *)p + 0x48, l1,
                    MK_FP(0 /*ds*/, 0x20fa),
                    *(LONG far *)((char far *)&rec + 8));
    if (nf != 3) {                      /* 0x0179d */
        ErrBuild7(l1, 0, 0, 0, 5, MK_FP(0 /*seg8*/, 0x1a05), 0);
        RecFail10(l1, FP_SEG(l1), MK_FP(0 /*seg8*/, 0x19d1));
    }
    TokenPut(l1);                       /* 0x017d5 */
    gInstCount += 1;
    return p;
}
