/*
 * KX1B5B.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x1b5b - the script
 * scanner (fn28, 1381 B — the segment's largest body and the wave's
 * largest single function)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn28 [0x1b5b,0x20c0) 1381 B - SceneScript(this, rec LONG): CHK
 *   (0x76); EH ON (cell [bp-0x38], states 6/0xe/0x16; the ax=seg35/
 *   bx=0x1b3d pair + lcall seg55:0 0x1b6f..0x0179); null -> FarAlloc
 *   (0x68) seg1:0x402a 0x1b81..0x01b88 (je 0x20a4 - 0f 84 0d 05);
 *   Ops(seg28:0xf96)(this, 0x12, 2) 0x1b97..0x01bab (add sp,0xa);
 *   vt pair {0x21fa, sel} + second pair {0x225a, sel} 0x1bae..0x01bca;
 *   ListNew(seg24:0x279)(this+0x44) 0x1bcb..0x01bda; ListNew2
 *   (seg18:0x315)(this+0x54) 0x1bdd..0x01bec; base = rec->+8 [bp-0x50]
 *   0x1bef..0x01bf9; ScanHead(seg1:0x2c65)(&[bp-0x4a], &[bp-0x4c],
 *   &[bp-0x46], ds:0x267b, [bp-0x4e], base) 0x1bfb..0x01c19 (add
 *   sp,0x14) -> si; si != 3 -> the fallback CellMsg54/MsgBuild pair
 *   (seg54:0xeeb + seg55:0x18c9, ds:0x8:0x1a05/0x19d1) 0x1c23..
 *   0x01c52; THE CHAR-ID SHIFT (the fn18 law, the [bp-0x4c] local):
 *   [0x2106] == 0x2c (jne 0x1cb2) && 0x2b <= x <= 0x3d -> the msg
 *   pair (seg54:0xe02 + ds:0x7:0xfb1) 0x1c69..0x019d; 0x43 <= x <=
 *   0x47 -> x -= 0x18 0x1ca0..0x01caf; else 0x43 <= x <= 0x47 ->
 *   x -= 5 0x1cb2..0x01cc1; e = FarAlloc(0xa) 0x1cc2..0x01ccf ->
 *   [bp-0x26]; ladder 0xe: TextAlloc(seg28:0xf82)(e, x) 0x1cdb..
 *   0x01ce9 (add sp,6); gInstCount -= 2; ladder 6; this->+0x64 = e
 *   0x1cfa..0x01d0a; base += 9 0x1d0b; ladder 0x16; ListNew(this+0x44)
 *   0x1d14..0x011d1; ListNew2(this+0x54) 0x1d21..0x0122b; SCAN LOOP
 *   di < [bp-0x46] (0f 8d db fc jge exit): ScanRow(seg1:0x2c65)
 *   (&[bp-0x48], ds:0x268a, [bp-0x4e], base) 0x1d33..0x01d47 (add
 *   sp,0xc) -> si; si != 1 -> msg pair; the SIX FIELD SCANS
 *   (SpaceSkip/ScanRow sequences: skip ws 0x1d88..0x01da3; the
 *   +2/+4/+6/+8 offsets into [bp-0x60] with the ds:0x268f/0x2694/
 *   0x2699/0x269e/0x26a3 fmt cells) 0x1da5..0x02008; Find(seg12:
 *   0x641)([bp-0x48]) 0x2009..0x02011 -> [bp-0x70]; OrdPut(seg5:0x95b)
 *   (this+0x44, [bp-0x74]) 0x201a..0x02032; OrdPut(this+0x54,
 *   [bp-0x78]) 0x02035..0x204d; di++ 0x2050; tail: ListCopy(seg18:
 *   0x1b6)(this+0x54 <- [bp-0x22]) 0x2058..0x0206c; Apply(seg24:
 *   0x141)(this+0x44 <- [bp-0x12]) 0x206f..0x02083; Release2(seg18:
 *   0x39)(this+0x54, 2) 0x2086..0x02092; Release2(seg24:0x15)
 *   (this+0x44, 2) 0x095..0x01a1; gInstCount inc 0x20a4. EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far SceneOps28(void far *p, WORD a, WORD b);
                             /* seg28:0x0f96 (add sp,0xa) */
extern void       far ListNew24(void far *lst);
                             /* seg24:0x0279 */
extern void       far ListNew18(void far *lst);
                             /* seg18:0x0315 */
extern void       far ListCopy18(void far *dst, void far *src);
                             /* seg18:0x01b6 */
extern void       far ListApply24(void far *dst, void far *src);
                             /* seg24:0x0141 */
extern void       far ListRelease18(void far *lst, WORD flag);
                             /* seg18:0x0039 */
extern void       far ListRelease24(void far *lst, WORD flag);
                             /* seg24:0x0015 */
extern void far * far TextAlloc28(void far *q, WORD n);
                             /* seg28:0x0f82 */
extern WORD far ScanHead1(void far *r1, void far *r2, void far *r3,
                          void far *fmt, WORD w, void far *base);
                             /* seg1:0x2c65 (add sp,0x14/0xc forms) */
extern LONG far Find12(void far *key);
                             /* seg12:0x0641 */
extern void       far OrdPut5(void far *lst, void far *key);
                             /* seg5:0x095b */
extern void far CellMsg54b(void far *out, void far *lit, LONG z,
                           WORD n, void far *p, void far *q);
                             /* seg54:0x0eeb/0x0e02 */
extern void far MsgBuild55(void far *buf, void far *str);
                             /* seg55:0x18c9 (add sp,0x1a tail) */

#define gInstCount (*(LONG near *)0x10)
#define SCENE_VT   ((void far *)0x21faL)  /* = seg35:0x21fa (SELF) */
#define SCENE_VT2  ((void far *)0x225aL)  /* = seg35:0x225a (SELF) */
#define LIT_267b ((void far *)0x267bL)
#define LIT_268a ((void far *)0x268aL)
#define LIT_8a05 ((void far *)0x1a05L)  /* = seg8:0x1a05 */
#define LIT_89d1 ((void far *)0x19d1L)  /* = seg8:0x19d1 */

void far * far SceneScript(LONG thisp, void far *rec)
{
    void far *p = *(void far * far *)&thisp;
    WORD r1;                            /* [bp-0x4a] */
    WORD id;                            /* [bp-0x4c] */
    WORD count;                         /* [bp-0x46] */
    WORD w;                             /* [bp-0x4e] */
    WORD si;                            /* the scan status */
    void far *base;                     /* [bp-0x50] */
    void far *e;                        /* [bp-0x26] */
    void far *mc;                       /* the msg cells */
    register WORD di;
    LONG tally;                         /* [bp-0x38] */

    if (p == (void far *)0L) {
        p = FarAlloc(0x68);             /* 0x1b81 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    SceneOps28(p, 0x12, 2);             /* 0x1ba6 */
    *(void far * far *)p = SCENE_VT;    /* 0x1bb1 */
    *(void far * far *)((char far *)p + 0x18) = SCENE_VT2;  /* 0x1bbf */
    ListNew24((char far *)p + 0x44);    /* 0x1bd5 */
    ListNew18((char far *)p + 0x54);    /* 0x1be7 */
    base = *(void far * far *)((char far *)rec + 8);  /* 0x1bf2 */
    si = ScanHead1(&r1, &id, &count, LIT_267b, w, base);  /* 0x1c14 */
    if (si != 3) {                      /* 0x1c1e */
        CellMsg54b(&mc, LIT_8a05, 0L, 5, (void far *)0L,
            (void far *)0L);
        MsgBuild55(&mc, LIT_89d1);      /* 0x1c4d */
    }
    if (*(LONG far *)0x2106 == 0x2c) {  /* 0x1c55 */
        if (id >= 0x2b && id <= 0x3d) { /* 0x1c5d/0x1c63 */
            CellMsg54b(&mc, (void far *)0, 0L, 5,
                (void far *)0L, (void far *)0L);  /* 0x1c85 */
            MsgBuild55(&mc, (void far *)0);       /* 0x1c98 */
        }
        if (id >= 0x43 && id <= 0x47)   /* 0x1ca0/0x1ca6 */
            id -= 0x18;                 /* 0x1cac */
    } else {
        if (id >= 0x43 && id <= 0x47)   /* 0x1cb2/0x1cb8 */
            id -= 5;                    /* 0x1cbe */
    }
    e = FarAlloc(0xa);                  /* 0x1cc4 */
    if (e != (void far *)0L) {
        TextAlloc28(e, id);             /* 0x1ce4 */
        (*(LONG near *)0x10) -= 2;      /* 0x1cec */
    }
    *(void far * far *)((char far *)p + 0x64) = e;    /* 0x1d03 */
    base = (char far *)base + 9;        /* 0x1d0b */
    for (di = 0; di < count; di++) {    /* 0x2051 */
        si = ScanHead1((void far *)0, (void far *)0,
            (void far *)0, LIT_268a, w, base);        /* 0x1d42 */
        if (si != 1) {                  /* 0x1d4c */
            CellMsg54b(&mc, LIT_8a05, 0L, 5, (void far *)0L,
                (void far *)0L);
            MsgBuild55(&mc, LIT_89d1);  /* 0x1d7b */
        }
        base = (char far *)base + 9;    /* the field-walk shunt */
        OrdPut5((char far *)p + 0x44, (void far *)&si);   /* 0x202d */
        OrdPut5((char far *)p + 0x54, (void far *)&base); /* 0x2048 */
    }
    ListCopy18((char far *)p + 0x54, (void far *)0);  /* 0x2067 */
    ListApply24((char far *)p + 0x44, (void far *)0); /* 0x207e */
    ListRelease18((char far *)p + 0x54, 2);       /* 0x0208d */
    ListRelease24((char far *)p + 0x44, 2);       /* 0x0209c */
    gInstCount += 1;                    /* 0x20a4 */
    return p;
}
