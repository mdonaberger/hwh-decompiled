/*
 * LN1996.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x1996 - the record
 * apply + thing show (fns 48-49)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin,
 * base 0x11200000.
 *
 * fn48 [0x1996,0x19c6) 48 B - Sel48(rec, this): JF0964(0xf3ff,
 *   rec, this+0x6f) 0x19bb add sp,0xa (seg34:0x0964; the LE0280
 *   ctor's staged call rides this).
 * fn49 [0x19c6,0x1ace) 264 B - ShowThing(this, e, w): if
 *   e->[+4 dword] > 0 0x19e0: Pair3443f(this+0x6f, e handle)
 *   0x19f8 add sp,8 (seg34:0x043f); Pair3443f(this+0x49, e handle)
 *   0x1a15 add sp,8; Op21_04f4(this+0x6f) 0x1a27 add sp,4;
 *   Op21_04f4(this+0x49) 0x1a39 add sp,4; +0x9d = 0 0x1a43;
 *   Op21_060a() 0x1a4a (no-arg lcall, add sp,0); else: Pair3443f
 *   x2 (the same two rows) 0x1a66/0x1a83; Op21_049a(this+0x6f)
 *   0x1a95; Op21_049a(this+0x49) 0x1aa7; +0x9d = 1 0x1ab1; tail:
 *   Op48_1cd0w(this, w) 0x1ac1 (push cs near call 0x190f, add
 *   sp,6); return 1. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far JF0964(WORD fl, void far *rec, void far *sub);
                             /* seg34:0x0964 add sp,0xa */
extern void       far Pair3443f(void far *sub, void far *handle);
                             /* seg34:0x043f add sp,8 */
extern void       far Op21_04f4(void far *sub);
                             /* seg21:0x04f4 add sp,4 */
extern void       far Op21_049a(void far *sub);
                             /* seg21:0x049a add sp,4 */
extern void       far Op21_060a(void);
                             /* seg21:0x060a no-arg lcall */
extern void       far Op48_1cd0w(void far *w, WORD a);
                             /* seg48:0x1cd0 add sp,6 */

void far Sel48(void far *rec, void far *w)
{
    JF0964(0xf3ff, rec, (char far *)w + 0x6f);
                                        /* 0x19bb add sp,0xa */
}

WORD far ShowThing(void far *w, void far *e, WORD a)
{
    if (*(LONG far *)((char far *)e + 4) > 0L) {     /* 0x19e0 */
        Pair3443f((char far *)w + 0x6f,
                  *(void far * far *)((char far *)e + 8));
                                        /* 0x19f8 add sp,8 */
        Pair3443f((char far *)w + 0x49,
                  *(void far * far *)((char far *)e + 8));
                                        /* 0x1a15 add sp,8 */
        Op21_04f4((char far *)w + 0x6f);             /* 0x1a27 */
        Op21_04f4((char far *)w + 0x49);             /* 0x1a39 */
        *(BYTE far *)((char far *)w + 0x9d) = 0;     /* 0x1a43 */
        Op21_060a();                    /* 0x1a4a */
    } else {
        Pair3443f((char far *)w + 0x6f,
                  *(void far * far *)((char far *)e + 8));
                                        /* 0x1a66 add sp,8 */
        Pair3443f((char far *)w + 0x49,
                  *(void far * far *)((char far *)e + 8));
                                        /* 0x1a83 add sp,8 */
        Op21_049a((char far *)w + 0x6f);             /* 0x1a95 */
        Op21_049a((char far *)w + 0x49);             /* 0x1aa7 */
        *(BYTE far *)((char far *)w + 0x9d) = 1;     /* 0x1ab1 */
    }
    Op48_1cd0w(w, a);                   /* 0x1ac1 push cs, add sp,6 */
    return 1;                           /* 0x1ac7 */
}
