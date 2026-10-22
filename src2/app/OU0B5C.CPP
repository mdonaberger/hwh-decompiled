/*
 * OU0B5C.CPP - MAIN16.DLL gid 0x1168 ord 46 @ 0x0b5c - the 0x1e-class
 * pair + setter + lookup twins (fns 13-19) - EH cell DGROUP 0x2c88
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord46.bin
 * (3371 B, NE file off 0x71400, MD5 per census6, 213 fixups), base
 * 0x11680000.
 *
 * fn13 [0x0b5c,0x0bb4) 88 B - ctor of the 0x1e class (trio-2 TU):
 *   if !p: p = New(0x1e) 0x0b76 (push 0x1e, ord1:0x402a); if p:
 *   Ord7Add(p) 0x0b8f lcall ord7:0x0ca8 add sp,4; vt set ([p+2] =
 *   ord46:0x0d13 (the 24-B SMALL VTABLE run [0x0d13,0x0d2b) 5 fx),
 *   [p] = 0xd1b 0x0b96-0x0ba2); inc gInstCount 0x0ba4 (66-form);
 *   return p.
 * fn14 [0x0bb4,0x0c0d) 89 B - its dtor (TWIN =ord24@0x0cba): push si;
 *   si = flags 0x0bc6; dec gInstCount 0x0bc9; vt reset ([p+2]=vt
 *   0x0d13, [p]=0xd1b 0x0bd6-0x0be2); Ord7Rel(p, 0L) 0x0bed lcall
 *   ord7:0x0d36 add sp,6; if flags&1: Delete1(p) 0x0c00 (ord1:0x3f8a).
 * fn15 [0x0c0d,0x0c83) 118 B - the setter (frame 8):
 *   [this+8] = arg 0x0c25; push [this+8] 0x0c2c; w = [0x4f50] deref:
 *   les bx,[0x4f50]; push es:[bx+0x6c]; push es:[bx+0x6a] 0x0c30-0x3c;
 *   Lookup38 0x0c3d lcall ord38:0x0968 add sp,6 -> [bp-6]; if !r:
 *   push ds; push 0x2c88 (the EH cell as the NULL assert arg) 0x0c51;
 *   else r pair (+8/+0xa) 0x0c62; Xfer34(this+0xe, pair) 0x0c75
 *   (ord34:0x10a6 add sp,8).
 * fn16 [0x0c83,0x0c98) 21 B - CHK stub (36-placement family): xor
 *   ax,ax chkstk; return void.
 * fn17 [0x0c98,0x0cb3) 27 B - the -1L getter (TWIN =ord27@0x1221
 *   family): xor ax,ax chkstk; dx:ax = -1L (0x0ca9 mov dx,0xffff;
 *   0x0cac mov ax,0xffff).
 * fn18 [0x0cb3,0x0cdf) 44 B (decomp FUN_1168_0cb3) - the list lookup:
 *   push 0; push 0xc; push arg 0x0cc8; push [0x4f46]; push [0x4f44]
 *   (the DGROUP dword list head); Ins24 0x0cd4 lcall ord24:0x07a5 add
 *   sp,0xa. NON-EH.
 * fn19 [0x0cdf,0x0d13) 52 B - the list find (frame 2): push 0 (66);
 *   push 0xc; push [0x4f46]; push [0x4f44]; Find24 0x0cff lcall
 *   ord24:0x0727 add sp,0xa -> [bp-4] -> ax. NON-EH.
 * RUN [0x0d13,0x0d2b) 24 B fx5 - THE 0xd1b-CLASS SMALL VTABLE (the
 *   fn13/fn14 `es:[bx+2]` fixup target). Data; cited, not named.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);      /* ord1:0x4106 */
extern void far * far New30(WORD cb);   /* ord1:0x402a (0x1e in ax) */
extern void  far Delete1(void far *p);  /* ord1:0x3f8a add sp,4 */
extern void  far Ord7Add(void far *p);  /* ord7:0x0ca8 add sp,4 */
extern void  far Ord7Rel(void far *p, LONG key);
                                        /* ord7:0x0d36 add sp,6 */
extern void  far Xfer34(void far *buf, LONG src);
                                        /* ord34:0x10a6 add sp,8 */
extern void far * far Lookup38(void far *w, WORD n);
                                        /* ord38:0x0968 add sp,6 */
extern void far * far Ins24(WORD a, WORD b, void far *item);
                                        /* ord24:0x07a5 add sp,0xa */
extern WORD  far Find24(WORD a, WORD b);/* ord24:0x0727 add sp,0xa */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_4f44   (*(WORD near *)0x4f44)
#define DG_4f46   (*(WORD near *)0x4f46)
#define DG_4f50   (*(WORD near *)0x4f50)

void far * far Ord46Ctor13(void far *p)
{
    if (p == (void far *)0L) {              /* 0x0b6d 66-form cmp */
        p = New30(0x1e);                    /* 0x0b76 add sp,2 */
        if (p == (void far *)0L)            /* 0x0b84 or ax,dx */
            return (void far *)0L;          /* 0x0b86 je 0xba4 */
        Ord7Add(p);                         /* 0x0b8f add sp,4 */
        /* 0x0b96-0x0ba2: [p+2]=vt 0x0d13; [p]=0xd1b */
        gInstCount += 1L;                   /* 0x0ba4 66-form inc */
    }
    return p;                               /* 0x0baa mov dx:ax */
}

void far Ord46Dtor14(void far *p, WORD flags)
{
    WORD si = flags;                        /* 0x0bc6 */
    gInstCount -= 1L;                       /* 0x0bc9 66-form dec */
    if (p == (void far *)0L)                /* 0x0bcf 66-form cmp */
        return;                             /* 0x0bd4 je 0xc08 */
    /* 0x0bd6-0x0be2: vt reset ([p+2]=0x0d13, [p]=0xd1b) */
    Ord7Rel(p, 0L);                         /* 0x0bed add sp,6 */
    if (si & 1)                             /* 0x0bf4 test si,1 */
        Delete1(p);                         /* 0x0c00 add sp,4 */
}

void far Ord46Set15(void far *this_, WORD arg)
{
    void far *r;                            /* [bp-6] */
    WORD w = DG_4f50;                       /* 0x0c30 les bx,[0x4f50] */

    *(WORD far *)((char far *)this_ + 8) = arg;     /* 0x0c25 */
    r = Lookup38((void far *)(LONG)w, arg); /* 0x0c3d add sp,6 */
    if (r == (void far *)0L) {              /* 0x0c4a 66-form cmp */
        /* 0x0c51: push ds; push 0x2c88 (the EH cell as assert arg) */
        return;
    }
    Xfer34((char far *)this_ + 0xe,
           *(LONG far *)((char far *)r + 8));       /* 0x0c75 add sp,8 */
}

void far Ord46Chk16(void)
{
    Chkstk1(0);                             /* 0x0c8f xor ax,ax */
}

LONG far Ord46Neg17(void)
{
    Chkstk1(0);                             /* 0x0ca4 xor ax,ax */
    return -1L;                             /* 0x0ca9-0x0cac dx:ax */
}

void far * far Ord46Lookup(WORD key)
{
    return Ins24(0xc, key, (void far *)&key);
    /* 0x0cd4 lcall ord24:0x07a5 add sp,0xa; args push 0, 0xc, [bp+6],
     * [0x4f46], [0x4f44] (the DGROUP list dword); shape render */
}

WORD far Ord46Find19(void)
{
    return Find24(DG_4f46, DG_4f44);        /* 0x0cff add sp,0xa
                             * (push 0 imm32; push 0xc; [0x4f46];
                              * [0x4f44] - the 0xc-key find) */
}

/* ---- RUN [0x0d13,0x0d2b) 24 B fx5: the 0xd1b-class vtable ---- */
