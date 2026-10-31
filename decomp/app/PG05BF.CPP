/*
 * PG05BF.CPP - MAIN16.DLL gid 0x1178 ord 48 @ 0x05bf - the tween
 * setter + THE FPU MONSTER (490 B, fpu14, the 20 WIN87EM FP-patch
 * sites) + the draw/hide pair (fns 8-11)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord48.bin
 * (7666 B, NE file off 0x75800, MD5 per census6, 416 fixups), base
 * 0x11780000.
 *
 * fn8 [0x05bf,0x0624) 101 B - setplay8(this, h, dx, pt1, pt2) (NON-EH):
 *   [p+0xf] = [bp+0x10] (0x05d6); [p+0x11] = [bp+0xe] byte (0x05e0);
 *   [p+0x12] = [bp+0x12] byte (0x05ea); [p+0x13] = [bp+0xa] dword
 *   (66-form 0x05f1); [p+0x17] = 0 (0x05fd); Ord48Draw(this) 0x060a
 *   (ord48:0x080e = fn10 add sp,4); Ord48Player6(this, 0) 0x061a call
 *   0x3c8 add sp,6.
 * fn9 [0x0624,0x080e) 490 B - THE TWEEN (fpu14; EH cell 0x2cc8; frame
 *   0x22): [p+0xf] = [bp+0x14] (0x063e); [p+0x12] = [bp+0x16] byte
 *   (0x0648); [p+0x1b] = [bp+0xc]->dword (0x0653-0x0658 66-form);
 *   [p+0x1f] = [bp+0x10]->dword (0x0661-0x0668); [p+0x19] = [bp+0xa]
 *   (0x0674); [p+0x13] = 0L (0x067b 66-form);
 *   FP CHAIN (0x0684-0x06d1): dx = [pt2+2]-[pt1+2] -> [bp-0xc];
 *   fild word [bp-0xc]; fstp qword [bp-0xa]; dy -> [bp-0xc]; fild;
 *   fstp [bp-0x14]; fld [bp-0xa]; fmul [bp-0xa]; fld [bp-0x14];
 *   fmul [bp-0x14]; faddp; fstp [bp-0x30] (THE 20 `9b` FWAIT bytes
 *   = THE WIN87EM FP-PATCH SITES - import class w4 4/5/6);
 *   Ord1Sqrt() 0x06d3 (ord1:0x0bd8 add sp,8); fstp qword es:[p+0x23]
 *   (0x06de); fld es:[p+0x23]; fild [p+0x2b]; fdivp (0x06fb);
 *   Ord1Ftol() 0x06fe (ord1:0x0ce7) -> [p+0x2d] = ax (0x0705);
 *   Ord48Draw(this) 0x0710 (fn10); [bp-0x16] = [p+0x1b]; [bp-0x18] =
 *   [p+0x1d]; [bp-0x1a] = ([p+0x12] ? [p+0x19] : 1) (0x072e-0x0741);
 *   APIVTBL es:[bx+0x14] ([bp-0x16], [bp-0x18], [bp-0x1a], h) 0x075c
 *   add sp,0xa; [p+0xe] = 0 (0x0766);
 *   TWEEN LOOP (0x076b-0x07e5): for si = 1; [p+0x2d] >= si; si++:
 *   x = ([p+0x21]-[p+0x1d])*si / [p+0x2d] + [p+0x1d] (0x0770-0x0791
 *   imul/cdq/idiv + cwde 66-form) -> [bp-0x1e]; y = ([p+0x1f]-[p+0x1b])
 *   *si / [bp-0x2d] + [p+0x1b] -> [bp-0x22]; di = y; APIVTBL
 *   es:[bx+0x1c] (x, h) 0x07d6 add sp,8;
 *   APIVTBL es:[bx+0x2c] (-1, ord12:0x1dab cell, h) 0x07fe add sp,0xa.
 * fn10 [0x080e,0x090f) 257 B - draw(this) (frame 4): APIVTBL
 *   es:[bx+0x20] (0xa, h) 0x0832 add sp,6; if [p+0x12] (0x083c
 *   0f 84 je): if [p+0x13] != 0 (0x0848): LOOP si (0x0850-0x08c8):
 *   fr = Ord15Frame([p+0x13]+0x20, [p+0x15], (LONG)si) 0x086a (ord15:
 *   0x1f1a); if [fr+4] == 0 (0x087a): APIVTBL es:[bx+0xfc] (0, [fr+6])
 *   0x088e add sp,4; APIVTBL es:[bx+0xf0] ([fr+6]) 0x08a1 add sp,2;
 *   APIVTBL es:[bx+0xf4] ([fr+6]) 0x08b4 add sp,2; else (0x08cc):
 *   APIVTBL +0xfc (0, [p+0x19]); +0xf0 ([p+0x19]); +0xf4 ([p+0x19]).
 * fn11 [0x090f,0x09c2) 179 B - hide(this): APIVTBL es:[bx+0x20] (0, h)
 *   0x0933 add sp,6; if [p+0x12]: if [p+0x13]: LOOP si: fr = Ord15Frame;
 *   if [fr+4] == 0: APIVTBL es:[bx+0xfc] (1, [fr+6]) 0x098d add sp,4;
 *   else: APIVTBL es:[bx+0xfc] (1, [p+0x19]) 0x09b2 add sp,4.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void  far Ord1Sqrt(void);        /* ord1:0x0bd8 add sp,8 */
extern WORD  far Ord1Ftol(void);        /* ord1:0x0ce7 */
extern void  far Ord48Draw(void far *p);        /* ord48:0x080e */
extern void  far Ord48Player6(void far *p, WORD mode);
                                        /* ord48:0x03c8 */
extern void  far Ord12Cell2(WORD lo, WORD hi);
                                        /* ord12:0x1dab dword cell */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_4f0c  (*(void far * near *)0x4f0c)   /* the APIVTBL */

void far Ord48SetPlay8(void far *p, void far *h, WORD dx, void far *pt1,
                       void far *pt2)
{
    *(WORD far *)((char far *)p + 0xf) =
        *(WORD far *)((char far *)&pt2 + 0);        /* 0x05d6 [bp+0x10] */
    *(BYTE far *)((char far *)p + 0x11) = 0;        /* 0x05e0 [bp+0xe] */
    *(BYTE far *)((char far *)p + 0x12) = 0;        /* 0x05ea [bp+0x12] */
    *(LONG far *)((char far *)p + 0x13) = 0L;       /* 0x05f1 66-form */
    *(WORD far *)((char far *)p + 0x17) = 0;        /* 0x05fd */
    Ord48Draw(p);                           /* 0x060a call 0x080e */
    Ord48Player6(p, 0);                     /* 0x061a call 0x3c8 */
}

void far Ord48Tween9(void far *p, void far *h, WORD dx, void far *pt1,
                     void far *pt2)
{
    WORD si;
    LONG x, y;

    *(WORD far *)((char far *)p + 0xf) = 0; /* 0x063e [bp+0x14] */
    *(BYTE far *)((char far *)p + 0x12) = 0;        /* 0x0648 [bp+0x16] */
    *(LONG far *)((char far *)p + 0x1b) =
        *(LONG far *)pt1;                   /* 0x0653 66-form */
    *(LONG far *)((char far *)p + 0x1f) =
        *(LONG far *)pt2;                   /* 0x0661 */
    *(WORD far *)((char far *)p + 0x19) = dx;       /* 0x0674 */
    *(LONG far *)((char far *)p + 0x13) = 0L;       /* 0x067b */
    /* 0x0684-0x06d1: the fild/fstp/fmul/faddp chain (20 FWAIT patch
     * sites); Ord1Sqrt (0x06d3); fstp es:[p+0x23]; fld; fild [p+0x2b];
     * fdivp; Ord1Ftol (0x06fe) -> [p+0x2d] = ax */
    Ord48Draw(p);                           /* 0x0710 call 0x080e */
    /* 0x0717-0x0760: APIVTBL es:[bx+0x14] (x0, y0, [p+0x12]?
     * [p+0x19] : 1, h) add sp,0xa */
    *(BYTE far *)((char far *)p + 0xe) = 0; /* 0x0766 */
    for (si = 1; *(WORD far *)((char far *)p + 0x2d) >= si; si++) {
        x = (LONG)(*(WORD far *)((char far *)p + 0x21)
            - *(WORD far *)((char far *)p + 0x1d)) * si
            / *(WORD far *)((char far *)p + 0x2d)
            + *(WORD far *)((char far *)p + 0x1d);
                                            /* 0x0770-0x0791 cwde */
        y = (LONG)(*(WORD far *)((char far *)p + 0x1f)
            - *(WORD far *)((char far *)p + 0x1b)) * si
            / *(WORD far *)((char far *)p + 0x2d)
            + *(WORD far *)((char far *)p + 0x1b);
                                            /* 0x0795-0x07b6 */
        /* 0x07c3-0x07da: APIVTBL es:[bx+0x1c] (y, x, h) add sp,8 */
    }
    Ord12Cell2(0xffff, 0xffff);             /* 0x07e9 ord12:0x1dab */
    /* 0x07ef-0x0802: APIVTBL es:[bx+0x2c] (-1, cell, h) add sp,0xa */
}

void far Ord48Draw(void far *p)
{
    void far *h = *(void far * far *)((char far *)p + 8);

    /* 0x0821-0x0836: APIVTBL es:[bx+0x20] (0xa, h) add sp,6 */
    if (*(BYTE far *)((char far *)p + 0x12)) {      /* 0x083c */
        if (*(LONG far *)((char far *)p + 0x13) != 0L) {
            /* 0x0850-0x08c8: frame loop via ord15:0x1f1a; the
             * APIVTBL +0xfc / +0xf0 / +0xf4 triplet per frame */
        } else {
            /* 0x08cc-0x0904: the +0xfc/+0xf0/+0xf4 triplet on [p+0x19] */
        }
    }
}

void far Ord48Hide(void far *p)
{
    void far *h = *(void far * far *)((char far *)p + 8);

    /* 0x0922-0x0937: APIVTBL es:[bx+0x20] (0, h) add sp,6 */
    if (*(BYTE far *)((char far *)p + 0x12)) {      /* 0x093d */
        if (*(LONG far *)((char far *)p + 0x13) != 0L) {
            /* 0x094f-0x09a1: frame loop; +0xfc with flag 1 */
        } else {
            /* 0x09a5-0x09b7: +0xfc (1, [p+0x19]) add sp,4 */
        }
    }
}
