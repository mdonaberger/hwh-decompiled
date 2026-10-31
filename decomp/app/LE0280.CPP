/*
 * LE0280.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x0280 - the world
 * ctor/dtor (fns 6-7; fn6 = the 878-B WorldCreate, TRUE span after
 * the roll-6 retf-scan artifact fix)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin,
 * base 0x11200000. The walk's [0x0280,0x0425) ended in the imm16 of
 * `c7 46 ca 00 00` (mov word [bp-0x36],0); linear disassembly from
 * the containing instruction gives the true retf at 0x05ed (exactly
 * one 5d 4d cb candidate in the span) -> fn6 = [0x0280,0x05ee)
 * 878 B; the old run [0x0425,0x05ee) 457 B was fn6's body.
 *
 * World object: +0x18 thing DynArray (ord38:0x02e2 ctor), +0x28
 * Rsrc36 (ord36:0x0536), +0x3a rsrc (ord12:0x1c58), rect pairs via
 * ord21:0x025c, +0x42/+0x44 vt-handle pair (APIVTBL +0x50), +0x49/
 * +0x6f sub-objects, +0x95 flag byte, +0x96 gizmo dword, +0x9a
 * palette word, +0x9c/+0x9d flags, +0x9e..0xa4 coords, +0x1c count
 * dword, +0x14/+0x16 mode. DGROUP [0x5084] dword = the gWorld cell.
 *
 * fn6 [0x0280,0x05ee) 878 B - WorldCreate(this in/out, x, y, w, h,
 *   id, flag) - EH (CHK 0x4c; state [bp-0x24] ladder; the 0f841703
 *   je FLAG row 0x02b8): EH reg 0x0299 (seg55:0x0000, ax = ord37:
 *   0x0000, bx = ord37:0x026a register args); if !this: this =
 *   FarAlloc(0xa6) 0x02a9; Op48_1c38(this, x, y, w, h, id, flag)
 *   0x02d5 add sp,0x10; stamp +2 = FX ord37:0x2081 0x02e3, +0 =
 *   0x2089 raw 0x02e5; ArrCtor38(this+0x18) 0x02f5; RsrcCtor36 pair
 *   (0,0,this,this+0x28) 0x0311 add sp,0xc; Op12_1c58 pair (0,0,
 *   this,this+0x3a) 0x032d add sp,0xc; Op21_025c rects x2
 *   0x036b/0x03a9 add sp,0x12; apiSlot50(this+0x42 pair) 0x03c1 add
 *   sp,6; gWorld = this 0x03cc; the staged record [bp-0x4e] init
 *   0x03d0-0x0424; apiSlot138(ds, 0x26f8, ss:&rec) 0x0432 add sp,8;
 *   record re-init (0x24/0x2d/1, |= 0x10) 0x043a-0x044c; JF0964
 *   (0xf3ff, ss:&rec, this+0x49) 0x0460 add sp,0xa; record words =
 *   0xd900/0xe700/0x4100 0x0467-0x0476; Sel48(ss:&rec, this) 0x0483
 *   (push cs near call 0x1996, add sp,8); +0x9e = [+0x12] 0x0493;
 *   +0xa2 = [+0x12]+[+0xe] 0x04a9; +0xa0 = [+0x10] 0x04b8; +0xa4 =
 *   [+0x10]+[+0xc] 0x04ce; si-loop 0x17 0x04d7-0x054d (FarAlloc
 *   0xa6 0x04db; Op11_025c(this+0x9e pair, this pair, clone) 0x0508
 *   add sp,0xc; gInstCount -= 0x19 0x050f the BATCH law; OrdPut5
 *   (this+0x18, clone) 0x0542 add sp,8); apiSlot68 x3 on the +0x42/
 *   +0x51/+0x77 pairs 0x055e/0x0574/0x058a add sp,4; +0x96 = 0
 *   0x0594; +0x9a = 1 0x05a1; +0x95 = 1 0x05ab; +0x9c = 0 0x05b4;
 *   +0x9d = 0 0x05bd; ShowTl(this, 1) 0x05cd (push cs near call
 *   0xac8, add sp,6); inc gInstCount 0x05d3; return this (dx:ax).
 * fn7 [0x05ee,0x06c5) 215 B - WorldDestroy(this, flag): dec
 *   gInstCount 0x0603; if this: stamp (0x2081 FX / 0x2089 raw);
 *   vt-in-object call es:[bx+0x18]->+4 0x0631 add sp,4 (the
 *   [es:bx+0x18] vt law); Op21_02f7(this+0x6f, 2) 0x0645;
 *   Op21_02f7(this+0x49, 2) 0x0659; Op12_1d01(this+0x3a, 2)
 *   0x066d; RsrcDtor36(this+0x28, 2) 0x0681; ArrDtor38(this+0x18,
 *   2) 0x0695; Op48_1cd0(this, 0) 0x06a5 add sp,6; if flag&1:
 *   FarFree(this) 0x06b9 add sp,4.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far Op48_1c38(void far *w, WORD x, WORD y, WORD wd,
                                WORD h, WORD id, WORD flag);
                             /* seg48:0x1c38 add sp,0x10 */
extern void far * far ArrCtor38(void far *arr);
                             /* seg38:0x02e2 add sp,4 */
extern void       far ArrDtor38(void far *arr, WORD flag);
                             /* seg38:0x0235 add sp,6 */
extern void       far RsrcCtor36(void far *zero, void far *zero2,
                                 void far *w, void far *r);
                             /* seg36:0x0536 (LD0536) add sp,0xc */
extern void       far RsrcDtor36(void far *r, WORD flag);
                             /* seg36:0x05bd (LD0536) add sp,6 */
extern void       far Op12_1c58(void far *zero, void far *zero2,
                                void far *w, void far *r);
                             /* seg12:0x1c58 add sp,0xc */
extern void       far Op12_1d01(void far *r, WORD flag);
                             /* seg12:0x1d01 add sp,6 */
extern void       far Op21_025c(WORD a, WORD b, WORD c, WORD d, WORD e,
                                void far *w, void far *at);
                             /* seg21:0x025c add sp,0x12 */
extern void       far Op21_02f7(void far *sub, WORD flag);
                             /* seg21:0x02f7 add sp,6 */
extern void       far JF0964(WORD fl, void far *rec, void far *sub);
                             /* seg34:0x0964 add sp,0xa */
extern void       far Op48_1cd0(void far *w, WORD a);
                             /* seg48:0x1cd0 add sp,6 */
extern void       far Op11_025c(void far *srcpair, void far *w,
                                void far *clone);
                             /* seg11:0x025c add sp,0xc */
extern void       far OrdPut5(void far *lst, void far *key);
                             /* seg5:0x095b add sp,8 */
extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a add sp,2 */
extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a add sp,4 */
extern void       far EhInit55(void);
                             /* seg55:0x0000 register-arg EH law */
extern void       far VtArr4(void far *arr);
                             /* the es:[bx+0x18]->+4 slot entry
                              * (?-name: link-time surface) */

/* the [0x4f0c] APIVTBL slots (the RR0727 law) */
extern void       far apiSlot50(void far *pair);
                             /* es:[bx+0x50] add sp,6 */
extern void       far apiSlot138(void far *str, void far *rec);
                             /* es:[bx+0x138] add sp,8 */
extern void       far apiSlot68(void far *pair);
                             /* es:[bx+0x68] add sp,4 */

#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] */
#define gWorld     (*(void far * near *)0x5084)  /* [0x5084] dword */

extern void      far Sel48(void far *rec, void far *w);
                             /* fn48 (LN1996) - the landed spelling */
extern void      far ShowTl(void far *w, WORD on);
                             /* fn13 (LG0A16) - the landed spelling */

void far * far WorldCreate(void far *w, WORD x, WORD y, WORD wd,
                           WORD h, WORD id, WORD flag)
{
    WORD rec[10];                       /* [bp-0x4e] the staged record */
    WORD si;                            /* the 23-clone loop */
    void far *clone;

    EhInit55();                         /* 0x0299 ax=37:0, bx=37:0x26a */
    if ((char far *)w == (char far *)0L) {           /* 0x029e */
        w = FarAlloc(0xa6);             /* 0x02a9 add sp,2 */
        if ((char far *)w == (char far *)0L)
            return (void far *)0L;      /* 0x02b8 FLAG je 0x5d3 */
    }
    Op48_1c38(w, x, y, wd, h, id, flag);             /* 0x02d5 */
    *(WORD far *)((char far *)w + 2) = (WORD)0x2081;
                                        /* 0x02e3 FX ord37:0x2081 */
    *(WORD far *)((char far *)w) = 0x2089;           /* 0x02e5 tag */
    ArrCtor38((char far *)w + 0x18);    /* 0x02f5 add sp,4 */
    RsrcCtor36((void far *)0L, (void far *)0L, w,
               (char far *)w + 0x28);   /* 0x0311 add sp,0xc */
    Op12_1c58((void far *)0L, (void far *)0L, w,
              (char far *)w + 0x3a);    /* 0x032d add sp,0xc */
    Op21_025c(1, *(WORD far *)((char far *)w + 0x12) + 0x40,
              *(WORD far *)((char far *)w + 0x10) + 0x24,
              0x87, *(WORD far *)((char far *)w + 0xc) - 0x48,
              w, (char far *)w + 0x49); /* 0x036b add sp,0x12 */
    Op21_025c(1, *(WORD far *)((char far *)w + 0x12) + 0x3c,
              *(WORD far *)((char far *)w + 0x10) + 0x22,
              0x87, *(WORD far *)((char far *)w + 0xc) - 0x48,
              w, (char far *)w + 0x6f); /* 0x03a9 add sp,0x12 */
    apiSlot50(*(void far * far *)((char far *)w + 0x42));
                                        /* 0x03c1 add sp,6 */
    gWorld = w;                         /* 0x03cc 66 mov [0x5084] */
    rec[0] = 0; rec[1] = 0; rec[2] = 0;              /* 0x03d0-0x03da */
    rec[3] = (WORD)-1; rec[4] = (WORD)-1; rec[5] = (WORD)-1;
                                        /* 0x03df-0x03e9 */
    rec[6] = 0; rec[7] = 9; rec[8] = 0; rec[9] = 0;  /* 0x03ee-0x0402 */
    apiSlot138((void far *)0x26f8L, (void far *)rec);
                                        /* 0x0432 add sp,8 */
    rec[7] = 0x24; rec[8] = 0x2d; rec[9] = 1;
                                        /* 0x043a-0x0444 */
    JF0964(0xf3ff, (void far *)rec, (char far *)w + 0x49);
                                        /* 0x0460 add sp,0xa */
    *(WORD far *)((char far *)rec + 4) = 0xd900;     /* 0x0467 */
    *(WORD far *)((char far *)rec + 6) = 0xe700;     /* 0x046c */
    *(WORD far *)((char far *)rec + 8) = 0x4100;     /* 0x0471 */
    Sel48((void far *)rec, w);          /* 0x0483 push cs, add sp,8 */
    *(WORD far *)((char far *)w + 0x9e) =
        *(WORD far *)((char far *)w + 0x12);         /* 0x0493 */
    *(WORD far *)((char far *)w + 0xa2) =
        (WORD)(*(WORD far *)((char far *)w + 0x12) +
              *(WORD far *)((char far *)w + 0xe));   /* 0x04a9 */
    *(WORD far *)((char far *)w + 0xa0) =
        *(WORD far *)((char far *)w + 0x10);         /* 0x04b8 */
    *(WORD far *)((char far *)w + 0xa4) =
        (WORD)(*(WORD far *)((char far *)w + 0x10) +
              *(WORD far *)((char far *)w + 0xc));   /* 0x04ce */
    for (si = 0; si < 0x17; si += 1) {  /* 0x04d5-0x054d the 23 loop */
        clone = FarAlloc(0xa6);         /* 0x04db add sp,2 */
        if ((char far *)clone != (char far *)0L) {   /* 0x04ea */
            Op11_025c((char far *)w + 0x9e, w, clone);
                                        /* 0x0508 add sp,0xc */
            gInstCount -= 0x19L;        /* 0x050f the BATCH law */
        }
        OrdPut5((char far *)w + 0x18, clone);
                                        /* 0x0542 add sp,8 */
    }
    apiSlot68(*(void far * far *)((char far *)w + 0x42));
                                        /* 0x055e add sp,4 */
    apiSlot68(*(void far * far *)((char far *)w + 0x51));
                                        /* 0x0574 add sp,4 */
    apiSlot68(*(void far * far *)((char far *)w + 0x77));
                                        /* 0x058a add sp,4 */
    *(LONG far *)((char far *)w + 0x96) = 0L;        /* 0x0594 */
    *(WORD far *)((char far *)w + 0x9a) = 1;         /* 0x05a1 */
    *(BYTE far *)((char far *)w + 0x95) = 1;         /* 0x05ab */
    *(BYTE far *)((char far *)w + 0x9c) = 0;         /* 0x05b4 */
    *(BYTE far *)((char far *)w + 0x9d) = 0;         /* 0x05bd */
    ShowTl(w, 1);                       /* 0x05cd push cs, add sp,6 */
    gInstCount += 1L;                   /* 0x05d3 */
    return w;                           /* 0x05e0 dx:ax */
}

void far WorldDestroy(void far *w, WORD flag)
{
    WORD keep = flag;                   /* si */

    gInstCount -= 1L;                   /* 0x0603 */
    if (w != (void far *)0L) {          /* 0x0609 FLAG je 0x6c0 */
        *(WORD far *)((char far *)w + 2) = (WORD)0x2081;
                                        /* 0x0619 FX ord37:0x2081 */
        *(WORD far *)((char far *)w) = 0x2089;       /* 0x061b */
        VtArr4(*(void far * far *)((char far *)w + 0x18));
                                        /* 0x0631 add sp,4 */
        Op21_02f7((char far *)w + 0x6f, 2);          /* 0x0645 */
        Op21_02f7((char far *)w + 0x49, 2);          /* 0x0659 */
        Op12_1d01((char far *)w + 0x3a, 2);          /* 0x066d */
        RsrcDtor36((char far *)w + 0x28, 2);         /* 0x0681 */
        ArrDtor38((char far *)w + 0x18, 2);          /* 0x0695 */
        Op48_1cd0(w, 0);                /* 0x06a5 add sp,6 */
        if (keep & 1)                   /* 0x06ac */
            FarFree(w);                 /* 0x06b9 add sp,4 */
    }
}
