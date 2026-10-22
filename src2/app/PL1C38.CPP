/*
 * PL1C38.CPP - MAIN16.DLL gid 0x1178 ord 48 @ 0x1c38 - the 0x18-class
 * tail (vt 0x1dc2/0x1dca): ctor/dtor/getters (fns 36-42, decomp defs
 * at 0x1c38/0x1cd0/0x1d29/0x1d4a/0x1d80) - EH cell DGROUP 0x2e24
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord48.bin
 * (7666 B, NE file off 0x75800, MD5 per census6, 416 fixups), base
 * 0x11780000. NOTE: 0x2e24 = the THIRD EH cell of ord48 (fns 36-42;
 * 0x2cc8 = fns 0-11, 0x2cfa = fns 12-35).
 *
 * fn36 [0x1c38,0x1cd0) TRUE 152 B (walk 79 + continuation [0x1c87,
 *   0x1cd0); ARTIFACT row; decomp FUN_1178_1c38) - ctor(this, a, b):
 *   if !p: p = New(0x18) 0x1c53 (push 0x18); if !p -> 0x1cc0;
 *   Ord7Base(p, a, b) 0x1c71 (ord7:0x0913 add sp,8); vt set ([p+2] =
 *   ord48:0x1dc2 (the vt run [0x1dc2,0x1df2) 48 B 11 fx), [p] =
 *   0x1dca 0x1c7b-0x1c85); [0x1c87..]: [p+8] etc field inits (the
 *   `5e 06 8b 46 0e 26 89 47` continuation); inc gInstCount; return p.
 * fn37 [0x1cd0,0x1d01) 49 B (decomp FUN_1178_1cd0) - dtor(this, flags):
 *   si = flags; dec gInstCount; vt reset ([p+2] = 0x1dc2, [p] = 0x1dca
 *   0x1cf2-0x1cff); (the del tail in the [0x1d01,0x1d29) F-40 cell run
 *   bed92fdd =ord24@0x0b6b).
 * fn38 [0x1d29,0x1d4a) 33 B (decomp FUN_1178_1d29) - setter(this, v):
 *   [p+8] = v dword (0x1d3d 66-form). NON-EH.
 * fn39 [0x1d4a,0x1d6b) 33 B (decomp FUN_1178_1d4a) - clear(this):
 *   [p+8] = 0L (0x1d5e 66-form). NON-EH.
 * fn40 [0x1d6b,0x1d80) 21 B - CHK stub. NON-EH.
 * fn41 [0x1d80,0x1dad) 45 B (decomp FUN_1178_1d80) - swap41(this, v):
 *   [p+0x16] = [p+0x14] (0x1d98); [p+0x14] = v (0x1da5). NON-EH.
 * fn42 [0x1dad,0x1dc2) 21 B - CHK stub. NON-EH.
 * RUN [0x1dc2,0x1df2) 48 B fx11 = the 0x1dca-class vtable (data).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void far * far New(WORD cb);
extern void  far Delete1(void far *p);
extern void  far Ord7Base(void far *p, void far *a, void far *b);
                                        /* ord7:0x0913 add sp,8 */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */

void far * far Ord48Ctor36(void far *p, void far *a, void far *b)
{
    if (p == (void far *)0L) {              /* 0x1c49 66-form cmp */
        p = New(0x18);                      /* 0x1c53 add sp,2 */
        if (p == (void far *)0L)            /* 0x1c60 */
            return (void far *)0L;          /* 0x1c62 je 0x1cc0 */
        Ord7Base(p, a, b);                  /* 0x1c71 add sp,8 */
        /* 0x1c78-0x1c85: [p+2] = vt 0x1dc2; [p] = 0x1dca */
        gInstCount += 1L;                   /* 0x1cc0-adjacent (in the
                             * continuation tail) */
    }
    return p;
}

void far Ord48Dtor37(void far *p, WORD flags)
{
    WORD si = flags;
    gInstCount -= 1L;                       /* 0x1ce5 66-form dec */
    if (p == (void far *)0L)                /* 0x1ceb */
        return;                             /* 0x1cf0 je 0x1d24 */
    /* 0x1cf2-0x1cff: vt reset */
}

void far Ord48Set38(void far *p, LONG v)
{
    *(LONG far *)((char far *)p + 8) = v;   /* 0x1d3d 66-form */
}

void far Ord48Clear39(void far *p)
{
    *(LONG far *)((char far *)p + 8) = 0L;  /* 0x1d5e 66-form */
}

void far Ord48Chk40(void)
{
    Chkstk1(0);
}

void far Ord48Swap41(void far *p, WORD v)
{
    *(WORD far *)((char far *)p + 0x16) =
        *(WORD far *)((char far *)p + 0x14);        /* 0x1d98 */
    *(WORD far *)((char far *)p + 0x14) = v;        /* 0x1da5 */
}

void far Ord48Chk42(void)
{
    Chkstk1(0);
}

/* ---- RUN [0x1dc2,0x1df2) 48 B fx11: the 0x1dca-class vtable ---- */
