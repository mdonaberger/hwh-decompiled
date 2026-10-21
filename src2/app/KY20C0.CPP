/*
 * KY20C0.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x20c0 - the copy-back
 * (fn29, 159 B - the segment's last function)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn29 [0x20c0,0x215f) 159 B - CopyBack(this, m LONG): CHK(0xc);
 *   m->+4 != this->+0x58 (je 0x20f0) -> ErrAssert(seg29:0x1a6d)
 *   (ds:0x26a8) 0x20e4..0x012ed; COPY LOOP i < m->+4 (0f 87 a2 ja
 *   exit): e = ListFetch24b(seg18:0xf0e)(m, i) 0x20fa..0x01211 -> es;
 *   v = e->+0 dword 0x2118..0x0121c; slot = ListFetch24(this+0x44, i)
 *   0x2124..0x01339 (the 18:0xec1 fetch); slot->+0 = v (the pop/eax
 *   store) 0x213c..0x0142; i++ 0x2146. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg18:0x0ec1 */
extern void far * far ListFetch24b(void far *lst, LONG idx);
                             /* seg18:0x0f0e */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define DG_26a8 ((void far *)0x26a8L)  /* ds:0x26a8 */

void far CopyBack(void far *sc, void far *m)
{
    void far *e;
    void far *slot;
    LONG v;
    register LONG i;                    /* [bp-6] */

    if (*(LONG far *)((char far *)m + 4)
        != *(LONG far *)((char far *)sc + 0x58))  /* 0x020dd */
        ErrAssert29(DG_26a8);           /* 0x020e4 */
    for (i = 0; i < *(LONG far *)((char far *)m + 4); i++) {
        e = ListFetch24b(m, i);         /* 0x0210c */
        v = *(LONG far *)e;             /* 0x02118 */
        slot = ListFetch24((char far *)sc + 0x44, i); /* 0x02134 */
        *(LONG far *)slot = v;          /* 0x02142 */
    }
}
