/*
 * FE0B9B.CPP - MAIN16.DLL gid 0x10d8 ord 28 @ 0x0b9b - the 0x2-id
 * getter + the APIVTBL dispatch + the 2nd ctor (fns 28-30)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord28.bin,
 * base 0x10d80000.
 *
 * fn28 [0x0b9b,0x0bb3) 24 B - SpriteClass(): CHK(0); return ax=2
 *   0x0bac (the class-id cell the ctors push). NON-EH.
 * fn29 [0x0bb3,0x0be7) 52 B - SpritePlay(this): push cs; call 0xb9b
 *   (fn28) cwde push 0x0bc4..0x0bca; push [bp+6]->+0x44 word;
 *   push the [0x4f52]/[0x4f50] DGROUP far pair; lcall seg44:0x2c2b
 *   0x0bdb..0x0be0 (add sp,0xa - 5 words; the APIVTBL-side play
 *   dispatch). NON-EH.
 * fn30 [0x0be7,0x0cc6) 223 B - SpriteNew2(this LONG, rec LONG):
 *   CHK(0xa); EH OFF; null this -> FarAlloc(0x46) je 0xcb3 (0f 84
 *   9d 00 at 0x0c12); fn28() cwde push; SpriteInit(this, 0xd, n)
 *   lcall seg9:0x9ac 0x0c26..0x0c2b (add sp,0xa); vt pairs
 *   (0xcce/0xd2a, seg fix 0xcc6) 0x0c2e..0x0c45; eax = [bp+a]->+8
 *   dword -> [bp-0xa] 0x0c4b..0x0c56; ScanFields(this+0x44,
 *   ss:&[bp-6], ds:0x1ff8, [bp-8], [bp-0xa]) lcall seg1:0x2c65
 *   0x0c66..0x0c75 (add sp,0x10) -> [bp-4]; == 2 -> ok je 0xcb3;
 *   ErrBuild7 (0xffff:0x1a05) lcall seg54:0xeeb 0x0c98..0x0c9d;
 *   RecFail10 (ds:0x19d1) lcall seg55:0x18c9 0x0ca5..0x0cb0 (add
 *   sp,0x1a); gInstCount inc 0x0cb3; return this.
 *
 * The ds:0x1ff8/0x1a05/0x19d1 lits = the 2-field grammar (vs
 * fn30-cousin's 3-field). The 44:0x2c2b cell joins the seg44 world
 * (MAIN16's biggest segment).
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

extern void       far SpriteInit(void far *p, WORD tag, WORD n);
                             /* seg9:0x09ac (FUN_1040_09ac) */
extern void       far PlayDispatch(void far *h, WORD id, WORD cls);
                             /* seg44:0x2c2b - 5-word call through the
                              * [0x4f50]/[0x4f52] DGROUP pair */
extern void far * far FarAlloc(WORD cb);
extern WORD       far ScanFields(void far *out, LONG src,
                                 void far *fmt, ...);
                             /* seg1:0x2c65 */
extern void       far ErrBuild7(void far *out, LONG a, LONG b,
                                LONG c, WORD n, void far *lit, LONG d);
                             /* seg54:0x0eeb */
extern void       far RecFail10(void far *rec, WORD sseg,
                                void far *lit);
                             /* seg55:0x18c9 */
extern void far * far SceneHandle(void);
                             /* the [0x4f50]/[0x4f52] far cell */

#define gInstCount (*(LONG near *)0x10)

WORD far SpriteClass(void)
{
    return 2;                           /* 0x0bac */
}

void far SpritePlay(void far *p)
{
    PlayDispatch(SceneHandle(),
                 *(WORD far *)((char far *)p + 0x44),
                 (WORD)SpriteClass());  /* 0x0bdb */
}

void far * far SpriteNew2(LONG thisp, LONG rec)
{
    void far *p = *(void far * far *)&thisp;
    BYTE  l1[8];                        /* [bp-6] */
    WORD  nf;                           /* [bp-4] */

    (void)rec;
    if (p == (void far *)0L) {
        p = FarAlloc(0x46);             /* 0x0c00 */
        if (p == (void far *)0L)
            return p;
    }
    SpriteInit(p, 0xd, (WORD)SpriteClass());     /* 0x0c16 */
    *(void far * far *)p = (void far *)0xcceL;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0xd2aL;
    nf = ScanFields((char far *)p + 0x44,
                    *(LONG far *)((char far *)&rec + 8),
                    MK_FP(0 /*ds*/, 0x1ff8), l1);
    if (nf != 2) {                      /* 0x0c7b */
        ErrBuild7(l1, 0, 0, 0, 5, MK_FP(0 /*seg8*/, 0x1a05), 0);
        RecFail10(l1, FP_SEG(l1), MK_FP(0 /*seg8*/, 0x19d1));
    }
    gInstCount += 1;                    /* 0x0cb3 */
    return p;
}
