/*
 * OW061A.CPP - MAIN16.DLL gid 0x1170 ord 47 @ 0x061a - the scene dtor
 * + the mute/resume pair (fns 4-6) - EH cell DGROUP 0x2c8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord47.bin
 * (8698 B, NE file off 0x72800, MD5 per census6, 353 fixups), base
 * 0x11700000.
 *
 * fn4 [0x061a,0x082c) 530 B - dtor(this, flags) (frame 0x26, EH cell
 *   0x2c8c reg args ax = ord47:0x0000, bx = ord47:0x05f4): push
 *   si/di; si = flags 0x062e; dec gInstCount 0x063c; vt reset
 *   ([p+2]=0x215a, [p]=0x2162 0x064e-0x0658); CHANNEL LOOP A
 *   (0x0659-0x06d2, di<7): if [p+di*4+0x82] dword nonzero: ehRelease
 *   (0x069d lcall ord55:0x030b add sp,6; movzx; gInstCount += ax;
 *   state 0xe) then vt[0] call 3 (0x06c1 es:[bx] add sp,6; state 6);
 *   CHANNEL LOOP B (0x06d4-0x074d, di<6): same for [p+di*4+0x9e]
 *   (states 0x1e/0x16);
 *   0x074f mov [0x2c8c], 0L (66-form - the singleton clear);
 *   Ord12Rel(p+0x78, 2) 0x0765 (ord12:0x1916 add sp,6); same for
 *   p+0x6e 0x0779, p+0x64 0x078d, p+0x5a 0x07a1; Ord12Rel2(p+0x4b, 2)
 *   0x07b5 (ord12:0x1d01); Ord12Rel2(p+0x3c, 2) 0x07c9;
 *   Ord48Dtor(p+0x30, 2) 0x07dd (ord48:0x0a42); Cmp34(p+0x1c, 2)
 *   0x07f1 (ord34:0x0f3c); Ord48Rel(p, 0L) 0x0801 (ord48:0x1cd0 add
 *   sp,6); if flags&1: Delete1(p) 0x0815 (ord1:0x3f8a); ss:[0x14]
 *   restore 0x081f.
 * fn5 [0x082c,0x0941) 277 B - mute(this, a, m): Ord48Pair(p, a, m)
 *   0x084b lcall ord48:0x1d29 add sp,8; Sel11(p, n) 0x085a call
 *   0x1087 add sp,4; Ord12X(p+0x5a, 1) 0x086d (ord12:0x1a8e add
 *   sp,6); same p+0x64 0x0881, p+0x6e 0x0895, p+0x78 0x08a9; LOOP si<6
 *   (0x08b0-0x08f4): push 1; ord13:0x034b (add sp,6) on [p+si*4+0x9e];
 *   then ord13:0x0315 (add sp,6); LOOP si<7 (0x08f6-0x093a): same on
 *   [p+si*4+0x82].
 * fn6 [0x0941,0x0a60) 287 B - resume(this, n): if [p+0x14]==1:
 *   Sel11(p, n) 0x0965 call 0x1113 add sp,4; Xfer34(p+0x1c, DGROUP
 *   0x2cc5) 0x097a (ord34:0x10a6); Ord12Y(p+0x5a) 0x098c (ord12:0x1bb9
 *   add sp,4); same p+0x64 0x099e, p+0x6e 0x09b0, p+0x78 0x09c2;
 *   LOOP si<6 (0x09c9-0x0a09): ord13:0x04f1 (add sp,4) then
 *   ord13:0x040f (add sp,4) on [p+si*4+0x9e]; LOOP si<7 (0x0a0b-0x0a4b):
 *   same on [p+si*4+0x82]; Ord48Pair2(p, n) 0x0a54 (ord48:0x1d4a).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void  far Delete1(void far *p);  /* ord1:0x3f8a add sp,4 */
extern void  far TrioReg55(void);       /* ord55:0x0000 */
extern void  far EhRelease55(void far *old);
                                        /* ord55:0x030b add sp,6 */
extern void  far Cmp34(void far *buf, WORD mode);
                                        /* ord34:0x0f3c add sp,6 */
extern void  far Xfer34(void far *buf, LONG src);
                                        /* ord34:0x10a6 add sp,8 */
extern void  far Ord12Rel(void far *cell, WORD n);
                                        /* ord12:0x1916 add sp,6 */
extern void  far Ord12Rel2(void far *cell, WORD n);
                                        /* ord12:0x1d01 add sp,6 */
extern void  far Ord12X(void far *cell, WORD n);
                                        /* ord12:0x1a8e add sp,6 */
extern void  far Ord12Y(void far *cell);/* ord12:0x1bb9 add sp,4 */
extern void  far Ord48Pair(void far *p, void far *a, void far *m);
                                        /* ord48:0x1d29 add sp,8 */
extern void  far Ord48Pair2(void far *p, void far *n);
                                        /* ord48:0x1d4a add sp,4 */
extern void  far Ord48Dtor(void far *p, WORD n);
                                        /* ord48:0x0a42 add sp,6 */
extern void  far Ord48Rel(void far *p, LONG n);
                                        /* ord48:0x1cd0 add sp,6 */
extern void  far S13Stop34b(void far *h, WORD n);
                                        /* ord13:0x034b add sp,6 */
extern void  far S13Stop15b(void far *h, WORD n);
                                        /* ord13:0x0315 add sp,6 */
extern void  far S13Stop34c(void far *h, WORD n);
                                        /* ord13:0x04f1 add sp,4 */
extern void  far S13Stop15c(void far *h, WORD n);
                                        /* ord13:0x040f add sp,4 */
extern void  far Ord47Sel11b(void far *this_, void far *n);
                                        /* ord47:0x1087 */
extern void  far Ord47Sel11c(void far *this_, void far *n);
                                        /* ord47:0x1113 */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_2c8c  (*(void far * near *)0x2c8c)

void far Ord47Dtor4(void far *p, WORD flags)
{
    WORD di;

    TrioReg55();                            /* 0x0638 ord55:0x0000 */
    gInstCount -= 1L;                       /* 0x063c 66-form dec */
    if (p == (void far *)0L)                /* 0x0642 66-form cmp */
        return;                             /* 0x0647 0f 84 je 0x81c */
    /* 0x064e-0x0658: vt reset ([p+2]=0x215a, [p]=0x2162) */
    for (di = 0; di < 7; di++) {            /* 0x0659-0x06d2 */
        LONG h = *(LONG far *)((char far *)p + 0x82 + di * 4);
        if (h != 0L) {                      /* 0x0667 or ax / je */
            EhRelease55((void far *)h);     /* 0x069d add sp,6 */
            gInstCount += (LONG)(WORD)0;    /* 0x06a4 movzx add */
            /* 0x06ae state 0xe; 0x06b3 vt[0] call 3 (es:[bx], add
             * sp,6); 0x06c7 state 6 */
        }
    }
    for (di = 0; di < 6; di++) {            /* 0x06d4-0x074d */
        LONG h = *(LONG far *)((char far *)p + 0x9e + di * 4);
        if (h != 0L) {
            EhRelease55((void far *)h);     /* 0x0717 add sp,6 */
            gInstCount += (LONG)(WORD)0;
            /* 0x0729 state 0x1e; vt[0] call 3; 0x0742 state 0x16 */
        }
    }
    DG_2c8c = (void far *)0L;               /* 0x074f 66-form */
    Ord12Rel((char far *)p + 0x78, 2);      /* 0x0765 add sp,6 */
    Ord12Rel((char far *)p + 0x6e, 2);      /* 0x0779 add sp,6 */
    Ord12Rel((char far *)p + 0x64, 2);      /* 0x078d add sp,6 */
    Ord12Rel((char far *)p + 0x5a, 2);      /* 0x07a1 add sp,6 */
    Ord12Rel2((char far *)p + 0x4b, 2);     /* 0x07b5 add sp,6 */
    Ord12Rel2((char far *)p + 0x3c, 2);     /* 0x07c9 add sp,6 */
    Ord48Dtor((char far *)p + 0x30, 2);     /* 0x07dd add sp,6 */
    Cmp34((char far *)p + 0x1c, 2);         /* 0x07f1 add sp,6 */
    Ord48Rel(p, 0L);                        /* 0x0801 add sp,6 */
    if (flags & 1)                          /* 0x0808 test si,1 */
        Delete1(p);                         /* 0x0815 add sp,4 */
}

void far Ord47Mute5(void far *p, void far *a, void far *m)
{
    WORD si;

    Ord48Pair(p, a, m);                     /* 0x084b add sp,8 */
    Ord47Sel11b(p, a);                      /* 0x085a call 0x1087 */
    Ord12X((char far *)p + 0x5a, 1);        /* 0x086d add sp,6 */
    Ord12X((char far *)p + 0x64, 1);        /* 0x0881 add sp,6 */
    Ord12X((char far *)p + 0x6e, 1);        /* 0x0895 add sp,6 */
    Ord12X((char far *)p + 0x78, 1);        /* 0x08a9 add sp,6 */
    for (si = 0; si < 6; si++) {            /* 0x08b0-0x08f4 */
        void far *h = *(void far * far *)
            ((char far *)p + 0x9e + si * 4);
        S13Stop34b(h, 1);                   /* 0x08cb add sp,6 */
        S13Stop15b(h, 1);                   /* 0x08e9 add sp,6 */
    }
    for (si = 0; si < 7; si++) {            /* 0x08f6-0x093a */
        void far *h = *(void far * far *)
            ((char far *)p + 0x82 + si * 4);
        S13Stop34b(h, 1);                   /* 0x0911 add sp,6 */
        S13Stop15b(h, 1);                   /* 0x092f add sp,6 */
    }
}

void far Ord47Resume6(void far *p, void far *n)
{
    WORD si;

    if (*(WORD far *)((char far *)p + 0x14) == 1)
        Ord47Sel11c(p, n);                  /* 0x0965 call 0x1113 */
    Xfer34((char far *)p + 0x1c, (LONG)(WORD)0x2cc5);
                                            /* 0x097a add sp,8 */
    Ord12Y((char far *)p + 0x5a);           /* 0x098c add sp,4 */
    Ord12Y((char far *)p + 0x64);           /* 0x099e add sp,4 */
    Ord12Y((char far *)p + 0x6e);           /* 0x09b0 add sp,4 */
    Ord12Y((char far *)p + 0x78);           /* 0x09c2 add sp,4 */
    for (si = 0; si < 6; si++) {            /* 0x09c9-0x0a09 */
        void far *h = *(void far * far *)
            ((char far *)p + 0x9e + si * 4);
        S13Stop34c(h, 0);                   /* 0x09e2 add sp,4 */
        S13Stop15c(h, 0);                   /* 0x09fe add sp,4 */
    }
    for (si = 0; si < 7; si++) {            /* 0x0a0b-0x0a4b */
        void far *h = *(void far * far *)
            ((char far *)p + 0x82 + si * 4);
        S13Stop34c(h, 0);                   /* 0x0a24 add sp,4 */
        S13Stop15c(h, 0);                   /* 0x0a40 add sp,4 */
    }
    Ord48Pair2(p, n);                       /* 0x0a54 add sp,4 */
}
