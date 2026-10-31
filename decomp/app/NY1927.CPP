/*
 * NY1927.CPP - MAIN16.DLL gid 0x1160 ord 45 @ 0x1927 - the paste
 * relay + the ord2 forwarder quad (fns 24-28) - EH cell 0x2c66
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord45.bin,
 * base 0x11600000.
 *
 * fn24 [0x1927,0x19de) 183 B (frame 0x2a; own EH block ord45:0x1919,
 *   state [bp-0x20] 6/0xe; TWO import sites: KERNEL.19 0x1541?? NO -
 *   see correction below) - the paste relay:
 *   ApiVtbl ([0x4f0c])->[+0x294] 0x1948 (clipboard open);
 *   Ord48Ctor(&[bp-0xe]) 0x1958; Ord2Get(this->[+0x66]) 0x196b add
 *   sp,4 (ord2:0x0b88); Ord42Fill3(r, 0, this) 0x197e add sp,0xc
 *   (ord42:0x3b9d); Ord42Extents(this, &r0, &r1) 0x1996; vt
 *   this->[+0xc] 5-word 0x19b1 add sp,0xc (the redraw slot);
 *   ApiVtbl +0x290 0x19bc (clipboard close); Ord48Dtor(&[bp-0xe], 2)
 *   0x19c9; park [bp-0x2c] -> ss:[0x14] 0x19d0; retf 0x19dd.
 *   CORRECTION: the two remaining IMPORT sites (KERNEL ordinal 19 at
 *   0x1541 and USER ordinal 138 at 0x1546) sit in NX133D's fn23 tail
 *   range - fn24 itself carries NO import fixups (fx10 = 2 chkstk/EH
 *   + 8 segment-internal).
 * fn25 [0x19de,0x1a06) 40 B - fwd Ord2x138c(this->[+0x66]) 0x19fb
 *   add sp,4.
 * fn26 [0x1a06,0x1a2e) 40 B - fwd Ord2x13b8(this->[+0x66]) 0x1a23
 *   add sp,4.
 * fn27 [0x1a2e,0x1a5c) 46 B - fwd Ord2x0ec1(this->[+0x66], 0, 0)
 *   0x1a51 add sp,0xc (SIX words: the pair + two 66-form zero
 *   dwords).
 * fn28 [0x1a5c,0x1a84) 40 B - fwd Ord2x126f(this->[+0x66]) 0x1a79
 *   add sp,4.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Ord48Ctor(void far *obj);      /* ord48:0x09d2 */
extern void  far Ord48Dtor(void far *obj, WORD flag);
                             /* ord48:0x0a42 */
extern void far * far Ord2Get(void far *sel);   /* ord2:0x0b88 */
extern void  far Ord42Fill3(void far *r, LONG zero, void far *this_);
                             /* ord42:0x3b9d add sp,0xc */
extern void  far Ord42Extents(void far *this_, void far *r0,
                              void far *r1);    /* ord42:0x3be5 */
extern void  far Ord2x138c(void far *sel);      /* ord2:0x138c */
extern void  far Ord2x13b8(void far *sel);      /* ord2:0x13b8 */
extern void  far Ord2x0ec1(void far *sel, LONG z1, LONG z2);
                             /* ord2:0x0ec1 add sp,0xc */
extern void  far Ord2x126f(void far *sel);      /* ord2:0x126f */
extern void  far TrioReg55(void);               /* ord55:0x0000 */

#define DG_4f0c   (*(void far * near *)0x4f0c) /* the APIVTBL cell */

void far PasteRelay45(void far *this_)
{
    BYTE obj48[0x12];                   /* [bp-0xe] */
    void far *r;                        /* [bp-6] */
    void far *r0, *r1;                  /* [bp-0xa]/[bp-0x6] render */
    WORD state;                         /* [bp-0x20] */

    TrioReg55();                        /* 0x1940 ord55:0x0000 */
    /* 0x1948: ApiVtbl +0x294 (clipboard open) */
    Ord48Ctor(obj48);                   /* 0x1958 add sp,4 */
    r = Ord2Get(*(void far * far *)((char far *)this_ + 0x66));
                                        /* 0x196b add sp,4 */
    Ord42Fill3(r, 0L, this_);           /* 0x197e add sp,0xc */
    Ord42Extents(this_, &r0, &r1);      /* 0x1996 add sp,0xc */
    /* 0x19b1: vt this->[+0xc] 5-word redraw slot; 0x19bc: ApiVtbl
     * +0x290 (clipboard close) */
    Ord48Dtor(obj48, 2);                /* 0x19c9 add sp,6 */
}

void far Fwd38c(void far *this_)
{
    Ord2x138c(*(void far * far *)((char far *)this_ + 0x66));
                                        /* 0x19de fn25 */
}

void far Fwd3b8(void far *this_)
{
    Ord2x13b8(*(void far * far *)((char far *)this_ + 0x66));
                                        /* 0x1a06 fn26 */
}

void far FwdEc1(void far *this_)
{
    Ord2x0ec1(*(void far * far *)((char far *)this_ + 0x66),
              0L, 0L);                  /* 0x1a2e fn27 add sp,0xc */
}

void far Fwd26f(void far *this_)
{
    Ord2x126f(*(void far * far *)((char far *)this_ + 0x66));
                                        /* 0x1a5c fn28 */
}
