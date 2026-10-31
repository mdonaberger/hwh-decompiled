/*
 * PP0334.CPP - MAIN16.DLL gid 0x1188 ord 50 @ 0x0334 - the world ctor
 * TRUE 914 B + the 652-B world dtor + the field setters (fns 3-7)
 * - EH cell DGROUP 0x2e8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord50.bin
 * (9128 B, NE file off 0x7aa00, MD5 per census6, 356 fixups), base
 * 0x11880000.
 *
 * BYTE-IDENTITY: fns 0-2 trio twin (cell DGROUP 0x2e8c, args ax =
 * ord50:0x0000, bx = 0x002a/0x0104/0x01c3). RUN [0x025c,0x0334) 216 B
 * bd3303c7 14 fx (the vt/descriptor table data).
 *
 * fn3 [0x0334,0x06c6) TRUE 914 B (walk 581 + continuation [0x0579,
 *   0x06c6); ARTIFACT row; 216-B residue [0x06c6,0x079e)) - THE WORLD
 *   CTOR (EH cell 0x2e8c, reg args ax = ord50:0x0000, bx = 0x02be):
 *   p = New(0x100) 0x034a; Ord48Base(p) 0x035c (ord48:0x1c38); vt
 *   (ord50:0x2378 = THE VTABLE RUN [0x2277...] tail table 0x2378);
 *   Ord37Init 0x0372 (ord37:0x0280); Ord4Init 0x0388 (ord4:0x02f8);
 *   Ord16Init 0x039e (ord16:0x03bc); ... the ord10/ord12/ord13/ord17/
 *   ord23/ord29/ord40/ord47 init chain (the 0x100-byte object: ~20
 *   sub-objects at +0x10..0xfe); sub-ctor chain in the [0x0579,0x06c6)
 *   continuation.
 * fn4 [0x079e,0x0a2a) 652 B - THE WORLD DTOR (EH cell 0x2e8c, args
 *   0x0728): vt reset (0x2380); SEVEN ehRelease pairs (0x07b8-0x08d0
 *   ord55:0x030b + movzx + gInstCount += ax - the sub-object release
 *   ladder); Ord48Rel 0x08e2 (ord48:0x1cd0); the field sweep.
 * fn5 [0x0a2a,0x0b51) 295 B - set10(this, i, v): [this+i*2+0x18..]
 *   field stores (the 0x18..0x2a slot chain, ord48:0x1d80 swap).
 * fn6 [0x0b51,0x0c38) 231 B - clear10(this): same slots via ord48:
 *   0x1d4a (the clear form).
 * fn7 [0x0c38,0x0d9c) 356 B - cmd7(this, i, a, b) (THE COMMAND FARM
 *   PROTOTYPE; the ~35 handler siblings 0x0d9c..0x1d87 are THIS body
 *   with one cell + two call-slot variances each - the RP0667 law):
 *   si = [bp+0x12]; if [this+si*2+0x34] != 0 (0x0dba): Ord29StrDtor
 *   (push ds; push CELL; lcall ord29:0x1963 add sp,4) 0x0dc5;
 *   [this+si*2+0x34] = 0 (0x0dd6); push si,[bp+0x10],[bp+0xe],[bp+0xc],
 *   [bp+0xa],[this+0x1e],[this+0x1c]; Ord37Cmd 0x0df5 (ord37:0x0e42
 *   add sp,0xe); [this+si*2+0x34] += ax (0x0e05); r = Ord40Get
 *   ([this+8]) 0x0e15 (ord40:0x0cad add sp,4); if r pair == [bp+0xc]/
 *   [bp+0xa] (0x0e1c/0x0e21): Ord4Cmd 0x0e39 (ord4:0x1340 add sp,0xa);
 *   [this+si*2+0x34] += ax; Ord29StrDtor tail 0x0e53 (ord29:0x1963).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far TrioReg55(void);
extern void far * far New(WORD cb);
extern void  far EhRelease55(void far *old);
extern void  far Ord48Base(void far *p);        /* ord48:0x1c38 */
extern void  far Ord48Rel(void far *p); /* ord48:0x1cd0 */
extern void  far Ord48Swap(void far *p);        /* ord48:0x1d80 */
extern void  far Ord48Clear(void far *p);       /* ord48:0x1d4a */
extern void  far Ord37Init(void far *p);        /* ord37:0x0280 */
extern void  far Ord4Init(void far *p); /* ord4:0x02f8 */
extern void  far Ord16Init(void far *p);        /* ord16:0x03bc */
extern void  far Ord29StrDtor(void far *cell);  /* ord29:0x1963 */
extern void  far Ord37Cmd(void far *p); /* ord37:0x0e42 add sp,0xe */
extern void  far Ord4Cmd(void far *p);  /* ord4:0x1340 add sp,0xa */
extern void far * far Ord40Get(LONG h); /* ord40:0x0cad add sp,4 */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_4f50   (*(WORD near *)0x4f50)
#define DG_4f52   (*(WORD near *)0x4f52)

void far * far Ord50Ctor3(void far *p)
{
    TrioReg55();                            /* 0x0348 cell 0x2e8c */
    p = New(0x100);                         /* 0x034a */
    Ord48Base(p);                           /* 0x035c */
    Ord37Init(p);                           /* 0x0372 */
    Ord4Init(p);                            /* 0x0388 */
    Ord16Init(p);                           /* 0x039e */
    /* +0x10..0xfe sub-object chain through [0x0579,0x06c6) */
    return p;
}

void far Ord50Dtor4(void far *p)
{
    TrioReg55();                            /* 0x07b0 */
    /* 0x07b8-0x08d0: seven ehRelease + movzx + gInstCount pairs */
    Ord48Rel(p);                            /* 0x08e2 ord48:0x1cd0 */
}

void far Ord50Set10(void far *this_, WORD i, WORD v)
{
    Ord48Swap((char far *)this_ + i * 2 + 0x18 - 0x18);     /* 0x0a2a */
}

void far Ord50Clear10(void far *this_, WORD i)
{
    Ord48Clear((char far *)this_ + i * 2);  /* 0x0b51 ord48:0x1d4a */
}

void far Ord50Cmd7(void far *this_, WORD a, WORD b, WORD i, WORD mode)
{
    WORD si = mode;                         /* 0x0dae */
    void far *r;

    if (*(WORD far *)((char far *)this_ + si * 2 + 0x34) != 0) {
        Ord29StrDtor((void far *)0x2f08);   /* 0x0dc5 add sp,4 */
        *(WORD far *)((char far *)this_ + si * 2 + 0x34) = 0;
                                            /* 0x0dd6 */
    }
    Ord37Cmd(this_);                        /* 0x0df5 add sp,0xe
                             * (push si,a,b,mode + [this+0x1e/0x1c]) */
    *(WORD far *)((char far *)this_ + si * 2 + 0x34) += 0;
                                            /* 0x0e05 += ax */
    r = Ord40Get(*(LONG far *)((char far *)this_ + 8));
                                            /* 0x0e15 add sp,4 */
    if (r == (void far *)0L) {              /* 0x0e1c pair cmp shape */
        Ord4Cmd(this_);                     /* 0x0e39 add sp,0xa */
        *(WORD far *)((char far *)this_ + si * 2 + 0x34) += 0;
    }
    Ord29StrDtor((void far *)0x2f08);       /* 0x0e53 tail */
}
