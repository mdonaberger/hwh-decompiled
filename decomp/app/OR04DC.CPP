/*
 * OR04DC.CPP - MAIN16.DLL gid 0x1168 ord 46 @ 0x04dc - the
 * DGROUP-literal picker + string builder (fns 6-7) - EH cell
 * DGROUP 0x2c66 (trio 1 TU)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord46.bin
 * (3371 B, NE file off 0x71400, MD5 per census6, 213 fixups), base
 * 0x11680000.
 *
 * fn6 [0x04dc,0x05e7) TRUE 267 B (walk [0x04dc,0x05d4) + continuation
 *   [0x05d4,0x05e7); ARTIFACT row: the `83 46 ca 04` @0x5cf operand
 *   0xCA swallowed the walk terminator; linear-decoded clean to the
 *   retf @0x05e6) - pick4(this, sel, mode) (frame 0x52, EH reg args
 *   ax = ord46:0x0000, bx = ord46:0x04be):
 *   range test [arg+0x44] 0x04fc: 1000 <= n <= 0x44b -> pair =
 *   DGROUP 0x2c66 else 0x2c6b (the 0x050f/0x0516 dx:ax literal
 *   select); state 6; then FOUR ss-relative builds:
 *   fn2(this+0x2c, mode, &b1) 0x0552 call 0x1d9 add sp,0xc (args
 *   this+0x2c/mode/[bp-0x12] with this+0x46 pair interleaved);
 *   fn0(&b1, &b2) 0x0562 call 0x48 add sp,0xc; fn0(&b2, &b3) 0x0572;
 *   Cmp34(&b2, 2) 0x0580 (ord34:0x0f3c); Cmp34(&b1, 2) 0x058f;
 *   state 0xe; Assign34(&b3, dst) 0x05a7 (ord34:0x0fa8);
 *   state 0x16; Cmp34(&b3, 2) 0x05c3; state 0xe; [bp-0x36]+=4 /
 *   [bp-0x34] adc 0x05cf-0x05d6 (the trio += 4 tail); ax = [bp-0x50]
 *   -> ss:[0x14] restore 0x05da; pop ax/dx; retf.
 *   RUN [0x05e7,0x062f) 72 B fx6 md5 (twin =ord30@0xb04): the
 *   fn6-continuation tail block (data twin of ord30's post-retf run).
 * fn7 [0x062f,0x070b) 220 B - load7(this, dst, src) (frame 0xb2, EH
 *   reg args ax = ord46:0x0000, bx = ord46:0x0611):
 *   StrLit(&big, [src+0x44], 5, DGROUP 0x2c71) 0x0660 lcall
 *   ord1:0x2bdf add sp,0xc (the literal ctor, 0x2c71 = "..." cell);
 *   [bp-0x32] = ax; if ax == -1: THROW PATH 0x0670-0x069f:
 *   ErrFill(&err, 0L, 0L, 0L, 5, ord8:0x1bf3 (the -1L cell), 0L)
 *   0x0688 lcall ord54:0x0f2e add sp,4; Throw55(&err, ord8:0x1bbf)
 *   0x069b lcall ord55:0x18c9 add sp,0x1a; state 6;
 *   Concat34(&b1, &big) 0x06b3 (ord34:0x0e42); state 0xe;
 *   Assign34(dst, this) 0x06cb (ord34:0x0fa8); state 0x16;
 *   Cmp34(dst, 2) 0x06e7 (ord34:0x0f3c); state 0xe; += 4 tail
 *   0x06f3-0x06fa; ss:[0x14] restore 0x06fe.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);      /* ord1:0x4106 */
extern void  far TrioReg55(void);       /* ord55:0x0000 */
extern void  far Concat34(void far *buf, LONG src);
                                        /* ord34:0x0e42 add sp,8 */
extern void  far Cmp34(void far *buf, WORD mode);
                                        /* ord34:0x0f3c add sp,6 */
extern void  far Assign34(void far *buf, LONG src);
                                        /* ord34:0x0fa8 add sp,8 */
extern void  far StrLit1(void far *dst, LONG n, void far *lit);
                                        /* ord1:0x2bdf add sp,0xc */
extern void  far ErrFill54(void far *err, LONG a, LONG b, LONG c,
                           WORD d, LONG e, LONG f);
                                        /* ord54:0x0f2e add sp,4 */
extern void  far Throw55(void far *err, LONG id);
                                        /* ord55:0x18c9 add sp,0x1a */
extern void  far Ord46Trio2(void far *a, WORD m, void far *b);
                                        /* ord46:0x01d9 (call 0x1d9) */
extern void  far Ord46Trio0(void far *a, void far *b);
                                        /* ord46:0x0048 (call 0x48) */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */

/* DGROUP literal cells (the frame-0x52 picker's two form cells) */
#define DG_2c66  0x2c66
#define DG_2c6b  0x2c6b
#define DG_2c71  0x2c71

LONG far Ord46Pick4(void far *this_, void far *arg, WORD mode)
{
    WORD pair;                              /* dx:ax literal select */
    char b1[0x12];                          /* [bp-0x12] trio buffer */
    char b2[0x12];                          /* [bp-0x22] */
    char b3[0x12];                          /* [bp-0x32] */

    TrioReg55();                            /* 0x04f5 ord55:0x0000 */
    {
        WORD n = *(WORD far *)((char far *)arg + 0x44);
        pair = (n >= 1000 && n <= 0x44b) ? DG_2c66 : DG_2c6b;
                                            /* 0x04fc-0x0518 jl/jg */
    }
    Ord46Trio2((char far *)this_ + 0x2c, mode, b1);
                                            /* 0x0552 call 0x1d9 */
    Ord46Trio0(b1, b2);                     /* 0x0562 call 0x48 */
    Ord46Trio0(b2, b3);                     /* 0x0572 call 0x48 */
    Cmp34(b2, 2);                           /* 0x0580 add sp,6 */
    Cmp34(b1, 2);                           /* 0x058f add sp,6 */
    Assign34(b3, 0L);                       /* 0x05a7 add sp,8 */
    Cmp34(b3, 2);                           /* 0x05c3 add sp,6 */
    /* 0x05cf-0x05d6: [bp-0x36] += 4; [bp-0x34] adc 0 */
    /* 0x05d7-0x05e6: ax = [bp-0x50] -> ss:[0x14]; pop ax/dx; retf */
    return (LONG)pair;                      /* shape render */
}

void far Ord46Load7(void far *this_, void far *dst, void far *src)
{
    WORD h;                                 /* [bp-0x32] */
    char big[0xb4 - 0x34];                  /* [bp-0xb4] literal buf */
    char b1[0x12];                          /* [bp-0x12] */
    char err[0xc];                          /* [bp-0x34] (0x0677 lea) */

    TrioReg55();                            /* 0x0648 ord55:0x0000 */
    StrLit1(big,
        (LONG)*(WORD far *)((char far *)src + 0x44),
        (void far *)DG_2c71);               /* 0x0660 add sp,0xc */
    h = *(WORD near *)&big;                 /* 0x0667 shape (ax) */
    if (h == (WORD)-1) {                    /* 0x066a cmp -1 */
        ErrFill54(err, 0L, 0L, 0L, 5, -1L, 0L);
                                            /* 0x0688 add sp,4
                             * (ord8:0x1bf3 dword cell pushed 0x067a) */
        Throw55(err, (LONG)(WORD)0x1bbf);   /* 0x069b add sp,0x1a
                             * (ord8:0x1bbf literal id 0x0695) */
    }
    Concat34(b1, (LONG)big);                /* 0x06b3 add sp,8 */
    Assign34(dst, (LONG)this_);             /* 0x06cb add sp,8 */
    Cmp34(dst, 2);                          /* 0x06e7 add sp,6 */
    /* 0x06f3-0x06fa: += 4 tail; 0x06fe ss:[0x14] restore */
}
