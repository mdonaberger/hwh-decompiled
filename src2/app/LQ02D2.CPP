/*
 * LQ02D2.CPP - MAIN16.DLL gid 0x1138 ord 40 @ 0x02d2 - the actor
 * ctor/dtor (fns 6-7; TRUE spans after the roll-6 artifact fixes;
 * decomp FUN_1138_02d2)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord40.bin,
 * base 0x11380000. Two of the eleven roll-6 retf-scan artifact fixes
 * live here: fn6's walk end 0x033a was the imm16 of `26 c7 07 cb 26`
 * (true end 0x075f, 1165 B) and fn7's walk end 0x07fc was the same
 * class (true end 0x0a6f, 688 B); each span holds exactly one
 * `5d 4d cb` candidate.
 *
 * Actor object: +0/+2 stamp 0x26cb/FX ord40:0x26c3, +4/+6 vt-pair
 * 0x26e7/FX ord40:0x26c3 (the tail vt runs), +8 prop DynArray
 * (ord18:0x0315), +0x18 list (ord41:0x0348 = inst-A ctor), +0x38
 * list (ord18:0x0315), +0x50 list (ord41:0x086d = inst-B), +0x6e
 * list (ord41:0x0dc4 = inst-C), +0x66/0x68 far pair (ord2:0x0284),
 * +0x2c sel (ord35:0x0280 ctor with the [0x2106] BUILD-TAG cell),
 * +0x6a script (ord38:0x0772), +0x96/0xa2/0xae sub-records
 * (ord48:0x09d2), +0x91..0x95/0xbb/0xbc flags, +0xb2/0xb6 -1 dwords.
 *
 * fn6 [0x02d2,0x075f) 1165 B - ActorCreate(this in/out, ...): EH
 *   (CHK 0x74; the SEVEN-state ladder [bp-0x30]: 6/0xe/0x16/0x1e/
 *   0x26/0x2e/0x36; the 0f843804 je FLAG row 0x0309): EH reg 0x02eb
 *   (ax = ord40:0x0000, bx = ord40:0x0294); if !this: FarAlloc(0xbd)
 *   0x02fa; Op2_1ba7(this) 0x0314 add sp,4; F29_18d0(this+4) 0x0326
 *   add sp,4 (seg29:0x18d0); stamps 0x0334/0x0336/0x0342/0x0344;
 *   F18_0315(this+8) 0x0355; InstA41(this+0x18) 0x0367 (seg41:
 *   0x0348); F18_0315(this+0x38) 0x0379; InstB41(this+0x50) 0x038b
 *   (seg41:0x086d); InstC41(this+0x6e) 0x039d (seg41:0x0dc4);
 *   F48_09d2(this+0x96/0xa2/0xae) 0x03af/0x03c1/0x03d3; alloc 0x14
 *   0x03dd + Op2_0284(0x800b, 0, pair) 0x0400 add sp,0xa +
 *   gInstCount -= 1 0x0407 (arm 0xe/6); +0x66 = pair 0x041d;
 *   Op2_11d5(this, pair) 0x0437 add sp,8; +0xbb = 0 0x0441; the
 *   0xffffd8f0 coord sextet 0x0447-0x0473 (66-forms); Op2_0e2f(rec,
 *   1, 0, pair) 0x04a1 add sp,0xe; the 18-word rec 0x04a8-0x04f8;
 *   apiSlot138(ds, 0x295a, ss:&rec) 0x050a add sp,8; rec[+0x10] = 0xe
 *   0x0512; Op2_0dba(-1, 0, ss:&rec, pair) 0x052e add sp,0x10; the
 *   field wipes (+0x88/+0x28/+0x60/+0x34/+0x48/+0x4c dwords, +0x7e/
 *   0x7f/0x80..0x95/0xba/0xbb/0xbc bytes, +0x84/0x8c/0xa6/0xaa
 *   dwords, +0xb2/0xb6 = -1) 0x0538-0x0632 (66 xor eax/eax law);
 *   arm 0x16 0x0638; F18_0315(local [bp-0x12]) 0x0643; alloc 0x68
 *   0x064d; arm 0x26 0x065e: KM0280(clone, [0x2106], local) 0x0673
 *   add sp,0xa (seg35:0x0280 - THE BUILD-TAG CELL READER) +
 *   gInstCount -= 0x19 0x067a (arm 0x1e); +0x2c = clone 0x0691;
 *   VtArr34(+0x2c) 0x06ae add sp,4 (the les bx,es:[bx] vt hop);
 *   Op51_1be4(-1, +0x2c) 0x06c4 add sp,8; VtArr34 again 0x06e0;
 *   +0x64 = 0 0x06ea; alloc 0x16 0x06f3; arm 0x36 0x0704:
 *   SF0772(script, w) 0x0710 (seg38:0x0772) + gInstCount -= 8
 *   0x0717 (arm 0x2e); +0x6a = script 0x072e; F18_0039(local, 2)
 *   0x073e add sp,6; inc gInstCount 0x0745; return this.
 * fn7 [0x07bf,0x0a6f) 688 B - ActorDestroy(this, flag): EH (CHK
 *   0x2a; ladder [bp-0x20]: 6/0xe/0x16/0x1e/0x26/0x2e; the
 *   0f847102 je 0x07eb): EH reg 0x07dc (bx = ord40:0x0789); dec
 *   gInstCount 0x07e0; if this: stamps; the refund law x3: for
 *   +0x66/+0x6a/+0x2c pairs: if != 0: EhTally55(pair) 0x0833/0x08f7/
 *   0x095b (seg55:0x030b; movzx eax; add ss:[0x10], eax - the
 *   DESTRUCTOR REFUND law), arm, then Vt0(pair, 3) 0x0857/0x091b/
 *   0x097f add sp,6 (lcall es:[bx] - the vt[0] dtor slot), +field =
 *   0; vt+4 dtor chain 0x0881/0x0899/0x08b1/0x08c9 (the +8/+0x18/
 *   +0x50/+0x6e sub-objects, lcall es:[bx+4]); Op48_0a42(this+
 *   0xae/0xa2/0x96, 2) 0x09a5/0x09b9/0x09cd add sp,6; InstC41dtor
 *   (this+0x6e, 2) 0x09e1 (seg41:0x0ab5); InstB41dtor(this+0x50, 2)
 *   0x09f5 (seg41:0x0591); F18_0039(this+0x38, 2) 0x0a09;
 *   InstAdtor41(this+0x18, 2) 0x0a1d (seg41:0x0039); F18_0039
 *   (this+8, 2) 0x0a31; F29_191a(this+4, 0) 0x0a45 add sp,6
 *   (seg29:0x191a); if flag&1: FarFree(this) 0x0a59.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far EhInit55(void);
                             /* seg55:0x0000 register-arg EH law */
extern void       far EhTally55(void far *obj, WORD a);
                             /* seg55:0x030b add sp,6 - the refund
                              * tally (movzx + add ss:[0x10]) */
extern void       far Op2_1ba7(void far *a);
                             /* seg2:0x1ba7 add sp,4 */
extern void       far F29_18d0(void far *a);
                             /* seg29:0x18d0 add sp,4 */
extern void       far F18_0315(void far *a);
                             /* seg18:0x0315 add sp,4 */
extern void       far F18_0039(void far *a, WORD flag);
                             /* seg18:0x0039 add sp,6 */
extern void far * far InstA41(void far *lst);
                             /* seg41:0x0348 add sp,4 */
extern void far * far InstB41(void far *lst);
                             /* seg41:0x086d add sp,4 */
extern void far * far InstC41(void far *lst);
                             /* seg41:0x0dc4 add sp,4 */
extern void       far InstAdtor41(void far *lst, WORD flag);
                             /* seg41:0x0039 add sp,6 */
extern void       far InstBdtor41(void far *lst, WORD flag);
                             /* seg41:0x0591 add sp,6 */
extern void       far InstCdtor41(void far *lst, WORD flag);
                             /* seg41:0x0ab5 add sp,6 */
extern void       far F48_09d2(void far *r);
                             /* seg48:0x09d2 add sp,4 */
extern void       far F48_0a42(void far *r, WORD flag);
                             /* seg48:0x0a42 add sp,6 */
extern void       far Op2_0284(WORD a, LONG b, void far *pair);
                             /* seg2:0x0284 add sp,0xa */
extern void       far Op2_11d5(void far *a, void far *pair);
                             /* seg2:0x11d5 add sp,8 */
extern void       far Op2_0dba(LONG a, LONG b, void far *rec,
                               void far *pair);
                             /* seg2:0x0dba add sp,0x10 */
extern void       far Op2_0e2f(void far *rec, WORD a, LONG b,
                               void far *pair);
                             /* seg2:0x0e2f add sp,0xe */
extern void       far KM0280(void far *clone, WORD tag, void far *local);
                             /* seg35:0x0280 add sp,0xa - reads the
                              * [0x2106] BUILD-TAG cell */
extern void       far SF0772(void far *script, WORD w);
                             /* seg38:0x0772 add sp,4 */
extern void       far Op51_1be4(LONG a, void far *sel);
                             /* seg51:0x1be4 add sp,8 */
extern void       far F29_191a(void far *a, WORD flag);
                             /* seg29:0x191a add sp,6 */
extern void       far VtArr34(void far *sel);
                             /* the es:[bx+0x34] vt slot entry */
extern void       far Vt0(void far *obj, WORD a);
                             /* the es:[bx] vt[0] dtor slot entry */
extern void       far VtArr4(void far *sub);
                             /* the es:[bx+4] vt slot entry */
extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a add sp,2 */
extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a add sp,4 */

/* the [0x4f0c] APIVTBL slot */
extern void       far apiSlot138(void far *str, void far *rec);
                             /* es:[bx+0x138] add sp,8 */

#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] */

void far * far ActorCreate(void far *a, WORD w1, WORD w2, WORD w3,
                           WORD w4)
{
    WORD rec[10];                       /* [bp-0x76] */
    void far *clone;                    /* [bp-0x1a] */
    void far *local;                    /* [bp-0x12] */
    void far *pair;                     /* [bp-0x16] */
    void far *script;                   /* [bp-0x1e] */

    EhInit55();                         /* 0x02eb */
    if ((char far *)a == (char far *)0L) {           /* 0x02ef */
        a = FarAlloc(0xbd);             /* 0x02fa add sp,2 */
        if ((char far *)a == (char far *)0L)
            return (void far *)0L;      /* 0x0309 FLAG je 0x745 */
    }
    Op2_1ba7(a);                        /* 0x0314 add sp,4 */
    F29_18d0((char far *)a + 4);        /* 0x0326 add sp,4 */
    *(WORD far *)((char far *)a + 2) = (WORD)0x26c3;
                                        /* 0x0334 FX ord40:0x26c3 */
    *(WORD far *)((char far *)a) = 0x26cb;           /* 0x0336 */
    *(WORD far *)((char far *)a + 6) = (WORD)0x26c3;
                                        /* 0x0342 FX ord40:0x26c3 */
    *(WORD far *)((char far *)a + 4) = 0x26e7;       /* 0x0344 */
    F18_0315((char far *)a + 8);        /* 0x0355 */
    InstA41((char far *)a + 0x18);      /* 0x0367 */
    F18_0315((char far *)a + 0x38);     /* 0x0379 */
    InstB41((char far *)a + 0x50);      /* 0x038b */
    InstC41((char far *)a + 0x6e);      /* 0x039d */
    F48_09d2((char far *)a + 0x96);     /* 0x03af */
    F48_09d2((char far *)a + 0xa2);     /* 0x03c1 */
    F48_09d2((char far *)a + 0xae);     /* 0x03d3 */
    pair = FarAlloc(0x14);              /* 0x03dd */
    if ((char far *)pair != (char far *)0L) {        /* 0x03ec */
        Op2_0284(0x800b, 0L, pair);     /* 0x0400 add sp,0xa */
        gInstCount -= 1L;               /* 0x0407 */
    }
    *(void far * far *)((char far *)a + 0x66) = pair;/* 0x041d */
    Op2_11d5(a, pair);                  /* 0x0437 add sp,8 */
    *(BYTE far *)((char far *)a + 0xbb) = 0;         /* 0x0441 */
    apiSlot138((void far *)0x295aL, (void far *)rec);
                                        /* 0x050a add sp,8 */
    *(WORD far *)((char far *)rec + 0x10) = 0xe;     /* 0x0512 */
    Op2_0dba(-1L, 0L, (void far *)rec, pair);
                                        /* 0x052e add sp,0x10 */
    clone = FarAlloc(0x68);             /* 0x064d */
    if ((char far *)clone != (char far *)0L) {       /* 0x065c */
        KM0280(clone, *(WORD near *)0x2106, (void far *)local);
                                        /* 0x0673 add sp,0xa - the
                                         * BUILD-TAG cell [0x2106] */
        gInstCount -= 0x19L;            /* 0x067a */
    }
    *(void far * far *)((char far *)a + 0x2c) = clone;/* 0x0691 */
    VtArr34(clone);                     /* 0x06ae add sp,4 */
    Op51_1be4(-1L, clone);              /* 0x06c4 add sp,8 */
    VtArr34(clone);                     /* 0x06e0 add sp,4 */
    script = FarAlloc(0x16);            /* 0x06f3 */
    if ((char far *)script != (char far *)0L) {      /* 0x0702 */
        SF0772(script, w1);             /* 0x0710 add sp,4 */
        gInstCount -= 8L;               /* 0x0717 */
    }
    *(void far * far *)((char far *)a + 0x6a) = script;/* 0x072e */
    F18_0039((void far *)local, 2);     /* 0x073e add sp,6 */
    gInstCount += 1L;                   /* 0x0745 */
    return a;                           /* 0x0752 dx:ax */
}

void far ActorDestroy(void far *a, WORD flag)
{
    WORD keep = flag;                   /* si */
    void far *p;

    EhInit55();                         /* 0x07dc */
    gInstCount -= 1L;                   /* 0x07e0 */
    if (a == (void far *)0L)            /* 0x07e6 FLAG je 0xa60 */
        return;
    *(WORD far *)((char far *)a + 2) = (WORD)0x26c3; /* 0x07f6 */
    *(WORD far *)((char far *)a) = 0x26cb;           /* 0x07f8 */
    *(WORD far *)((char far *)a + 6) = (WORD)0x26c3; /* 0x0804 */
    *(WORD far *)((char far *)a + 4) = 0x26e7;       /* 0x0806 */
    p = *(void far * far *)((char far *)a + 0x66);   /* 0x081a */
    if (p != (void far *)0L) {          /* 0x0828 */
        EhTally55(p, 0);                /* 0x0833 add sp,6 */
        Vt0(p, 3);                      /* 0x0857 add sp,6 */
    }
    *(void far * far *)((char far *)a + 0x66) = (void far *)0L;
                                        /* 0x0867 */
    VtArr4((char far *)a + 8);          /* 0x0881 add sp,4 */
    VtArr4((char far *)a + 0x18);       /* 0x0899 add sp,4 */
    VtArr4((char far *)a + 0x50);       /* 0x08b1 add sp,4 */
    VtArr4((char far *)a + 0x6e);       /* 0x08c9 add sp,4 */
    p = *(void far * far *)((char far *)a + 0x6a);   /* 0x08de */
    if (p != (void far *)0L) {          /* 0x08e7 */
        EhTally55(p, 0);                /* 0x08f7 */
        Vt0(p, 3);                      /* 0x091b */
    }
    *(void far * far *)((char far *)a + 0x6a) = (void far *)0L;
                                        /* 0x092b */
    p = *(void far * far *)((char far *)a + 0x2c);   /* 0x0942 */
    if (p != (void far *)0L) {          /* 0x094b */
        EhTally55(p, 0);                /* 0x095b */
        Vt0(p, 3);                      /* 0x097f */
    }
    *(void far * far *)((char far *)a + 0x2c) = (void far *)0L;
                                        /* 0x098f */
    F48_0a42((char far *)a + 0xae, 2);  /* 0x09a5 add sp,6 */
    F48_0a42((char far *)a + 0xa2, 2);  /* 0x09b9 add sp,6 */
    F48_0a42((char far *)a + 0x96, 2);  /* 0x09cd add sp,6 */
    InstCdtor41((char far *)a + 0x6e, 2);            /* 0x09e1 */
    InstBdtor41((char far *)a + 0x50, 2);            /* 0x09f5 */
    F18_0039((char far *)a + 0x38, 2);  /* 0x0a09 */
    InstAdtor41((char far *)a + 0x18, 2);            /* 0x0a1d */
    F18_0039((char far *)a + 8, 2);     /* 0x0a31 */
    F29_191a((char far *)a + 4, 0);     /* 0x0a45 add sp,6 */
    if (keep & 1)                       /* 0x0a4c */
        FarFree(a);                     /* 0x0a59 add sp,4 */
}
