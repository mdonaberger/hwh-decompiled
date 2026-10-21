/*
 * KQ0BEB.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x0beb - the actor
 * spawn + the actor delete (fns 12-13)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn12 [0x0beb,0x0d1b) 304 B - ActorSpawn(this, src LONG, a, b):
 *   CHK(0x14); Find(seg5:0xb5b)(this+0x54, src) 0x0c05..0x0c23 (the
 *   66-pack); == -1 -> assert (ds:0x25c4) 0x0c37..0x0c40 (je 0xc43);
 *   OrdPut(seg5:0x95b)(this+0x54, src) 0x0c4b..0x0c60 (add sp,8);
 *   e = FarAlloc(0xa) seg1:0x402a 0x0c63..0x0c6a -> [bp-0xe];
 *   e->+4 = Load12(seg12:0x11df)(a, b) 0x0c73..0x0c84 (add sp,4);
 *   h = Get12(seg12:0x764)(a, b) 0x0c88..0x0c93 (add sp,4) -> dx:ax;
 *   n = Count12(seg12:0x7a4)(a, b) 0x0c98..0x0ca3; Poly14(seg14:
 *   0x19f3)(h, n) 0x0ca8..0x0cad (add sp,8) -> e->+6 0x0cb0..0x0cb6;
 *   m = Bond(seg12:0x71c)(a, b) 0x0cb7..0x0cc2 -> [bp-0x12]; e->+8 =
 *   m->+8 0x0ccb..0x0cd8; e->+2 = src->+0x3b 0x0cd9..0x0ce6; e->+0 =
 *   src->+0x39 0x0ce7..0x0cf4; OrdPut(this+0x44, e) 0x0cfc..0x0d11.
 *   NON-EH.
 * fn13 [0x0d1b,0x0de8) 205 B - ActorKill(this, src LONG, a, b):
 *   CHK(0x14); Find == -1 -> assert (ds:0x25ef) 0x0d67..0x0d70 (jne
 *   0xd73); slot = Fetch(seg18:0xdd)(this+0x54, src) 0x0d79..0x0d88;
 *   Remove(seg5:0xaa1)(this+0x54, slot) 0x0d99..0x0dac (add sp,8);
 *   e = Remove(seg5:0xaa1)(this+0x44, slot-1?) 0x0daf..0x0dca ->
 *   [bp-0x12]; FarFree(seg1:0x3f8a)(e) 0x0dd3..0x0dde (add sp,4).
 *   NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern LONG far Find5(void far *lst, LONG key);
                             /* seg5:0x0b5b */
extern void       far OrdPut5(void far *lst, void far *key);
                             /* seg5:0x095b */
extern void       far Remove5(void far *lst, LONG idx);
                             /* seg5:0x0aa1 */
extern void far * far Remove5R(void far *lst, LONG idx);
                             /* seg5:0x0aa1 (the dx:ax-returning view) */
extern void far * far Fetch18(void far *lst, LONG key);
                             /* seg18:0x00dd */
extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a */
extern WORD far Load12(WORD a, WORD b);
                             /* seg12:0x11df */
extern void far * far Get12(WORD a, WORD b);
                             /* seg12:0x0764 */
extern WORD far Count12(WORD a, WORD b);
                             /* seg12:0x07a4 */
extern void far * far Poly14(void far *h, WORD n);
                             /* seg14:0x19f3 */
extern void far * far Bond12(void far *h, WORD n);
                             /* seg12:0x071c */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define DG_25c4 ((void far *)0x25c4L)  /* ds:0x25c4 */
#define DG_25ef ((void far *)0x25efL)  /* ds:0x25ef */

void far ActorSpawn(void far *sc, LONG src, WORD a, WORD b)
{
    void far *e;                        /* [bp-0xe] */
    void far *m;                        /* [bp-0x12] */
    void far *h;                        /* dx:ax */

    if (Find5((char far *)sc + 0x54, src) != -1L) /* 0x0c26 je */
        ErrAssert29(DG_25c4);           /* 0x0c37 */
    OrdPut5((char far *)sc + 0x54, (void far *)&src); /* 0x0c5b */
    e = FarAlloc(0xa);                  /* 0x0c65 */
    *(WORD far *)((char far *)e + 4) = Load12(a, b);  /* 0x0c79 */
    h = Get12(a, b);                    /* 0x088e */
    Poly14(h, Count12(a, b));           /* 0x0ca8 */
    *(WORD far *)((char far *)e + 6) = (WORD)(unsigned long)h;
                                        /* 0x0cb3 */
    m = Bond12(h, 0);                   /* 0x0cbd */
    *(WORD far *)((char far *)e + 8) =
        *(WORD far *)((char far *)m + 8);         /* 0x0cce */
    *(WORD far *)((char far *)e + 2) =
        *(WORD far *)((char far *)&src + 0x3b);   /* 0x0ce0 */
    *(WORD far *)((char far *)e + 0) =
        *(WORD far *)((char far *)&src + 0x39);   /* 0x0cee */
    OrdPut5((char far *)sc + 0x44, e);  /* 0x0d0c */
}

void far ActorKill(void far *sc, LONG src, WORD a, WORD b)
{
    void far *slot;                     /* [bp-0xa] */
    void far *e;                        /* [bp-0x12] */

    if (Find5((char far *)sc + 0x54, src) == -1L) /* 0x0d56 */
        ErrAssert29(DG_25ef);           /* 0x0d67 */
    slot = Fetch18((char far *)sc + 0x54, src);   /* 0x0d7f */
    Remove5((char far *)sc + 0x54, (LONG)slot);   /* 0x0da7 */
    e = Remove5R((char far *)sc + 0x44, (LONG)slot);  /* 0x0dc5 */
    FarFree(e);                         /* 0x0dd9 */
    (void)b;
}
