/*
 * PH09D2.CPP - MAIN16.DLL gid 0x1178 ord 48 @ 0x09d2 - the 0xc-class
 * pair (vt 0xb13/0xb1b) + the trio-2 of the 0x2cfa TU (fns 12-17,
 * decomp defs at 0x09d2/0x0a42) - EH cell DGROUP 0x2cfa
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord48.bin
 * (7666 B, NE file off 0x75800, MD5 per census6, 416 fixups), base
 * 0x11780000.
 *
 * fn12 [0x09d2,0x0a42) 112 B (decomp FUN_1178_09d2) - ctor(this, n):
 *   if !p: p = New(0xc) 0x09ed (push 0xc); Ord29Init(p) 0x0a05 (ord29:
 *   0x18d0 add sp,4); vt set ([p+2] = ord48:0x0b13 (the vt run
 *   [0x0b13,0x0b68) 85 B =ord34@0x0bd9), [p] = 0xb1b 0x0a0f-0x0a19);
 *   [p+4] = 0L (66-form 0x0a1d); [p+8] = -1L (0x0a26 66-form);
 *   inc gInstCount 0x0a32; return p.
 * fn13 [0x0a42,0x0a9b) 89 B (decomp FUN_1178_0a42) - dtor(this, flags):
 *   si = flags; dec gInstCount; vt reset; Ord29Rel(p, 0L) 0x0a7b
 *   (ord29:0x191a add sp,6); if flags&1: Delete1(p) 0x0a8f.
 * fn14 [0x0a9b,0x0b13) 120 B - ctor2(this, src): if !p: p = New(0xc);
 *   Ord29Init(p) 0x0ace; vt set ([p+2] = 0x0b13, [p] = 0xb1b
 *   0x0ad8-0x0ae2); [p+4] = [src+4] dword (0x0ae6-0x0af1 66-form);
 *   [p+8] = [src+8] dword (0x0af6-0x0afe); inc gInstCount; return p.
 * BYTE-IDENTITY: fns 15-17 are the Z-trio twin AGAIN (the second trio
 * of the 0x2cfa TU; cell DGROUP 0x2cfa, reg args ax = ord48:0x0b20,
 * bx = 0x0b4a / 0x0c24 / 0x0ce3; spans [0x0b68,0x0bfe) head +
 * [0x0c3a,0x0cbd) + [0x0cf9,0x0d7c); trio states 6/0xe/0x16; the
 * inner `push cs; call` targets 0x0b68) - by reference to the PROVEN
 * GA0048/ZX0048 render.
 * RUN [0x0b13,0x0b68) 85 B fx8 =ord34@0x0bd9 (the 0xc-class vtable,
 * byte-twin of ord34's table).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void far * far New(WORD cb);
extern void  far Delete1(void far *p);  /* ord1:0x3f8a add sp,4 */
extern void  far Ord29Init(void far *p);        /* ord29:0x18d0 add sp,4 */
extern void  far Ord29Rel(void far *p, LONG n); /* ord29:0x191a add sp,6 */
extern void  far TrioReg55(void);       /* ord55:0x0000 */
extern void  far Assign34(void far *buf, LONG src);
                                        /* ord34:0x0fa8 add sp,8 */
extern void  far Concat34(void far *buf, LONG src);
                                        /* ord34:0x0e42 add sp,8 */
extern void  far Cmp34(void far *buf, WORD mode);
                                        /* ord34:0x0f3c add sp,6 */
extern void  far Assign34b(void far *buf, LONG src);
                                        /* ord34:0x1486 add sp,8 */
extern void  far Ord48Trio15(void far *a, void far *b, void far *c);
                                        /* ord48:0x0b68 */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */

void far * far Ord48Ctor12(void far *p, WORD n)
{
    if (p == (void far *)0L) {              /* 0x09e3 66-form cmp */
        p = New(0xc);                       /* 0x09ed add sp,2 */
        if (p == (void far *)0L)            /* 0x09fa or ax,dx */
            return (void far *)0L;          /* 0x09fc je 0xa32 */
        Ord29Init(p);                       /* 0x0a05 add sp,4 */
        /* 0x0a0c-0x0a19: [p+2] = vt 0x0b13; [p] = 0xb1b */
        *(LONG far *)((char far *)p + 4) = 0L;      /* 0x0a1d */
        *(LONG far *)((char far *)p + 8) = -1L;     /* 0x0a26 */
        gInstCount += 1L;                   /* 0x0a32 66-form inc */
    }
    return p;                               /* 0x0a38 mov dx:ax */
}

void far Ord48Dtor13(void far *p, WORD flags)
{
    WORD si = flags;                        /* 0x0a54 */
    gInstCount -= 1L;                       /* 0x0a57 66-form dec */
    if (p == (void far *)0L)                /* 0x0a5d 66-form cmp */
        return;                             /* 0x0a62 je 0xa96 */
    /* 0x0a64-0x0a71: vt reset */
    Ord29Rel(p, 0L);                        /* 0x0a7b add sp,6 */
    if (si & 1)                             /* 0x0a82 test si,1 */
        Delete1(p);                         /* 0x0a8f add sp,4 */
}

void far * far Ord48Ctor14(void far *p, void far *src)
{
    if (p == (void far *)0L) {              /* 0x0aac 66-form cmp */
        p = New(0xc);                       /* 0x0ab6 add sp,2 */
        if (p == (void far *)0L)            /* 0x0ac3 */
            return (void far *)0L;          /* 0x0ac5 je 0xb03 */
        Ord29Init(p);                       /* 0x0ace add sp,4 */
        *(LONG far *)((char far *)p + 4) =
            *(LONG far *)((char far *)src + 4);     /* 0x0ae6 66-form */
        *(LONG far *)((char far *)p + 8) =
            *(LONG far *)((char far *)src + 8);     /* 0x0af6 */
        gInstCount += 1L;                   /* 0x0b03 */
    }
    return p;
}

/* ---- fns 15-17: the trio-2 twin (see header; spans [0x0b68,0x0bfe),
 * [0x0c3a,0x0cbd), [0x0cf9,0x0d7c); rendered by reference ---- */
void far Ord48Trio15Head(void far *a, void far *b, void far *c)
{
    TrioReg55();                            /* 0x0b81 ord55:0x0000 */
    Assign34((void far *)0L, 0L);           /* 0x0b96 add sp,8 */
    Assign34b((void far *)0L, 0L);          /* 0x0bae add sp,8 */
    Assign34((void far *)0L, 0L);           /* 0x0bbe add sp,8 */
    Cmp34((void far *)0L, 2);               /* 0x0bda add sp,6 */
    /* += 4 tail; ss:[0x14] restore 0x0bee-0x0bfd */
}
