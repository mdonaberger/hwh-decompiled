/*
 * KN061D.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x061d - the scene
 * duplicator (fn05, 563 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn05 [0x061d,0x0850) 563 B - SceneDup(dst LONG, src LONG): CHK
 *   (0x4a); EH ON (cell [bp-0x1c], states 6/0xe/0x16/0x1e; the
 *   ax=seg35/bx=0x5f7 pair + lcall seg55:0 0x062f..0x0639); src == 0
 *   (jne 0x684): p = FarAlloc(0x68) seg1:0x402a 0x0641..0x0648;
 *   ladder 0xe: SceneInit6 near (nop+push cs) 0x0655..0x0665 (add
 *   sp,4); gInstCount -= 0x19 0x0668; ladder 6; else p = src? no:
 *   [bp-0x2c] = [bp+0xa] 0x0684..0x068c (the dst==src passthrough);
 *   CopyOps(seg28:0x1074)(p, this) 0x068c..0x069d (add sp,8);
 *   ListCopy(seg18:0x1b6)(p+0x54, this+0x54) 0x06a0..0x06b9 (add
 *   sp,8); q = FarAlloc(0xa) 0x06bc..0x06c3 -> [bp-0xa]; null skip;
 *   ladder 0x1e: TextAlloc(seg28:0xf82)(q, +0x64->+4) 0x06d5..0x06eb
 *   (add sp,6); gInstCount -= 2 0x06ee; ladder 0x16; +0x64 = q
 *   0x0702..0x070c; COPY LOOP i < src->+0x48 (0f 87 dd fe ja 0x718):
 *   e2 = FarAlloc(0xa) 0x0718..0x0722 -> [bp-0x34]; ent =
 *   ListFetch24(this+0x44, i) 0x0730..0x0743 -> es; e2->+4 =
 *   ent->+4 0x074a..0x0755; e2->+6 = fetch(+0x44,i)->+6 0x0755..
 *   0x0782; e2->+8 = fetch->+8 0x0782..0x07af; e2->+2 = fetch->+2
 *   0x07af..0x07dc; e2->+0 = fetch->+0 0x07dc..0x0807 (the FIVE
 *   refetch compare-collapse row); OrdPut(seg5:0x95b)(p+0x44, e2)
 *   0x080f..0x0824 (add sp,8); i++ 0x0827; return p via the [bp-0x28]
 *   shunt + the [0x14] store.
 * EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void far * far SceneInit6(void far *p);
                             /* SELF:0x0850 (fn6, near-called) */
extern void       far CopyOps28(void far *dst, void far *src);
                             /* seg28:0x1074 */
extern void       far ListCopy18(void far *dst, void far *src);
                             /* seg18:0x01b6 */
extern void far * far TextAlloc28(void far *q, LONG n);
                             /* seg28:0x0f82 */
extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg18:0x0ec1 */
extern void far OrdPut5(void far *lst, void far *key);
                             /* seg5:0x095b */

void far * far SceneDup(LONG dstp, LONG srcp)
{
    void far *dst = *(void far * far *)&dstp;
    void far *src = *(void far * far *)&srcp;
    void far *p;                        /* [bp-0x2c] */
    void far *q;                        /* [bp-0xa] */
    void far *e2;                       /* [bp-0x34] */
    void far *ent;                      /* the five refetches */
    LONG i;                             /* [bp-0x30] */
    LONG tally;                         /* [bp-0x1c] */

    if (src == (void far *)0L) {        /* 0x063a */
        p = FarAlloc(0x68);             /* 0x0641 */
        if (p != (void far *)0L) {
            SceneInit6(p);              /* 0x0660 near */
            (*(LONG near *)0x10) -= 0x19;         /* 0x0668 */
        }
    } else {
        p = src;                        /* 0x0684 */
    }
    CopyOps28(p, src);                  /* 0x0698 */
    ListCopy18((char far *)p + 0x54, (char far *)src + 0x54);
                                        /* 0x06b4 */
    q = FarAlloc(0xa);                  /* 0x06bc */
    if (q != (void far *)0L) {
        TextAlloc28(q,
            *(LONG far *)((char far *)
                *(void far * far *)((char far *)src + 0x64) + 4));
                                        /* 0x06e0 */
        (*(LONG near *)0x10) -= 2;      /* 0x06ee */
    }
    *(void far * far *)((char far *)p + 0x64) = q;    /* 0x0705 */
    for (i = 0; i < *(LONG far *)((char far *)src + 0x48); i++) {
        e2 = FarAlloc(0xa);             /* 0x0718 */
        ent = ListFetch24((char far *)src + 0x44, i); /* 0x073e */
        *(WORD far *)((char far *)e2 + 4) =
            *(WORD far *)((char far *)ent + 4);       /* 0x0751 */
        ent = ListFetch24((char far *)src + 0x44, i); /* 0x076b */
        *(WORD far *)((char far *)e2 + 6) =
            *(WORD far *)((char far *)ent + 6);       /* 0x077e */
        ent = ListFetch24((char far *)src + 0x44, i); /* 0x0798 */
        *(WORD far *)((char far *)e2 + 8) =
            *(WORD far *)((char far *)ent + 8);       /* 0x07ab */
        ent = ListFetch24((char far *)src + 0x44, i); /* 0x07c5 */
        *(WORD far *)((char far *)e2 + 2) =
            *(WORD far *)((char far *)ent + 2);       /* 0x07d8 */
        ent = ListFetch24((char far *)src + 0x44, i); /* 0x07f2 */
        *(WORD far *)((char far *)e2 + 0) =
            *(WORD far *)((char far *)ent + 0);       /* 0x0804 */
        OrdPut5((char far *)p + 0x44, e2);        /* 0x081f */
    }
    return p;                           /* 0x083b */
}
