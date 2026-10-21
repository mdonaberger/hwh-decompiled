/*
 * KS1019.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x1019 - the actor
 * list renderer (fn18, 690 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn18 [0x1019,0x12cb) 690 B - SceneRender(this, m LONG): CHK(0x18a);
 *   EH ON (cell [bp-0x64], states 6/0xe/0x16/0x1e/0x26/0x2e/0x36 -
 *   the SEVEN-state ladder, the segment's deepest); the ax=seg35/bx=
 *   0xfdb pair + lcall seg55:0 0x102c..0x1036; FillMem(seg1:0x47c9)
 *   (ss:&[bp-0x18c], ds:0x23f8, 0x100) 0x1037..0x1049 (the 256-B
 *   scratch init); TextListInit([bp-0x12], 0) 0x104e..0x105b; n =
 *   m->+0x58 [bp-0x74] 0x105e..0x069; si = m->+0x64->+4 0x06a..0x075;
 *   THE CHAR-ID SHIFT: [0x2106] == 0x2c (jne 0x108c) && 0x2b <= si
 *   <= 0x2f -> si += 0x18 0x107d..0x108a; else 0x3e <= si <= 0x42 ->
 *   si += 5 0x108c..0x1096; Scan(seg1:0x2bdf)([bp-0x18c], ds:0x261d,
 *   0x12, si, [bp-0x74]) 0x109d..0x10ae (add sp,0xe) -> [bp-0x76];
 *   == -1 -> the fallback: CellMsg54(seg54:0xf2e)([bp-0x78]...
 *   seg8:0x1bf3) 0x10ba..0x10d6 (add sp,4) + MsgBuild(seg55:0x18c9)
 *   (seg8:0x1bbf) 0x10d9..0x10e9 (add sp,0x1a); ladder 0xe;
 *   TextListInit([bp-0x22] <- [bp-0x18c]) + EntryQuery([bp-0x12] <-
 *   pair) + Release([bp-0x22], 2) (the MenuEntry module) 0x10f1..
 *   0x111f; RENDER LOOP i < n (0f 82 e8 fe jb 0x112d): a =
 *   ListFetch24(this+0x44, i) 0x1136..0x114a -> [bp-0x80]; e =
 *   ListFetch24(this+0x54, i) 0x115c..0x1170 -> [bp-0x8c]; Scan
 *   ([bp-0x18c], ds:0x262f, e->+0x15) 0x117b..0x1192 (add sp,0xa);
 *   ladder 0x16; the second MenuEntry module ([bp-0x32]) 0x119a..
 *   0x11c8; Scan ([bp-0x18c], ds:0x2635, a->+0/+2/+4/+6/+8 words)
 *   0x11cb..0x11fc (add sp,0x12); ladder 0x1e; the THIRD module
 *   ([bp-0x42]) 0x1204..0x1232; i++ 0x1235; ladder 0x26; the FOURTH
 *   module ([bp-0x52] <- ds:0x264f) 0x124a..0x1276; ladder 0x2e;
 *   EntryInit10([bp-0x12] <- this, m) 0x127e..0x0128e (add sp,8);
 *   ladder 0x36; Release([bp-0x12], 2) 0x129c..0x012aa; ladder 0x2e;
 *   tally [bp-0x56] += 4 0x12b2; return.
 * EH band (the deepest ladder in the wave).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far FillMem1(void far *dst, void far *v, WORD n);
                             /* seg1:0x47c9 */
extern void far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void       far EntryInit10(void far *fresh, void far *entry);
                             /* seg34:0x0fa8 */
extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg18:0x0ec1 */
extern WORD far Scan1(void far *buf, void far *fmt, ...);
                             /* seg1:0x2bdf (the +0xe/+0xa/+0x12 forms) */
extern void far CellMsg54(void far *out, void far *lit, LONG z,
                          WORD n, void far *p);
                             /* seg54:0x0f2e (add sp,4 tail) */
extern void far MsgBuild55(void far *buf, void far *str);
                             /* seg55:0x18c9 (add sp,0x1a tail) */

#define DG_23f8  ((void far *)0x23f8L)  /* ds:0x23f8 */
#define LIT_261d ((void far *)0x261dL)
#define LIT_262f ((void far *)0x262fL)
#define LIT_2635 ((void far *)0x2635L)
#define LIT_264f ((void far *)0x264fL)
#define LIT_8bf3 ((void far *)0x1bf3L)  /* = seg8:0x1bf3 */
#define LIT_8bbf ((void far *)0x1bbfL)  /* = seg8:0x1bbf */

void far SceneRender(void far *sc, void far *m)
{
    BYTE scratch[0x100];                /* [bp-0x18c] */
    void far *m1;                       /* [bp-0x12] */
    void far *m2;                       /* [bp-0x22] */
    void far *m3;                       /* [bp-0x32] */
    void far *m4;                       /* [bp-0x42] */
    void far *mb;                       /* [bp-0x52] */
    void far *mc;                       /* [bp-0x78] */
    LONG n;                             /* [bp-0x74] */
    LONG i;                             /* [bp-0x7c] */
    void far *a;                        /* [bp-0x80] */
    void far *e;                        /* [bp-0x8c] */
    WORD r;                             /* [bp-0x76] */
    WORD si;                            /* the char id */
    LONG tally;                         /* [bp-0x64] */

    FillMem1(scratch, DG_23f8, 0x100);  /* 0x1044 */
    TextListInit(&m1, (void far *)0L);  /* 0x1056 */
    n = *(LONG far *)((char far *)m + 0x58);      /* 0x1066 */
    si = *(WORD far *)
        ((char far *)*(void far * far *)((char far *)m + 0x64) + 4);
    if (*(LONG far *)0x2106 == 0x2c) {  /* 0x1075 */
        if (si >= 0x2b && si <= 0x2f)   /* 0x107d/0x1082 */
            si += 0x18;                 /* 0x1087 */
    } else {
        if (si >= 0x3e && si <= 0x42)   /* 0x108c/0x1091 */
            si += 5;                    /* 0x1096 */
    }
    r = Scan1(scratch, LIT_261d, 0x12, si, (WORD)n);  /* 0x10a9 */
    if (r == (WORD)-1) {                /* 0x10b4 */
        CellMsg54(&mc, LIT_8bf3, 0L, 5, (void far *)0L);
        MsgBuild55(&mc, LIT_8bbf);      /* 0x10de */
    }
    TextListInit(&m2, scratch);         /* 0x10fc */
    EntryQuery(&m1, &m2);               /* 0x110b */
    EntryRelease(&m2, 2);               /* 0x0111a */
    for (i = 0; i < n; i++) {           /* 0x1239 */
        a = ListFetch24((char far *)sc + 0x44, i);    /* 0x1145 */
        e = ListFetch24((char far *)sc + 0x54, i);    /* 0x116b */
        Scan1(scratch, LIT_262f,
            *(WORD far *)((char far *)e + 0x15));     /* 0x118d */
        TextListInit(&m3, scratch);     /* 0x011a5 */
        EntryQuery(&m1, &m3);           /* 0x11b4 */
        EntryRelease(&m3, 2);           /* 0x011c3 */
        Scan1(scratch, LIT_2635,
            *(WORD far *)((char far *)a + 2),
            *(WORD far *)((char far *)a + 0),
            *(WORD far *)((char far *)a + 4),
            *(WORD far *)((char far *)a + 6),
            *(WORD far *)((char far *)a + 8));        /* 0x11f7 */
        TextListInit(&m4, scratch);     /* 0x120f */
        EntryQuery(&m1, &m4);           /* 0x121e */
        EntryRelease(&m4, 2);           /* 0x0122d */
    }
    TextListInit(&mb, LIT_264f);        /* 0x1253 */
    EntryQuery(&m1, &mb);               /* 0x1262 */
    EntryRelease(&mb, 2);               /* 0x01271 */
    EntryInit10(&m1, sc);               /* 0x1289 */
    EntryRelease(&m1, 2);               /* 0x012a5 */
}
