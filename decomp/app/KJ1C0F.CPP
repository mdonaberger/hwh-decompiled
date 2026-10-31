/*
 * KJ1C0F.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x1c0f - the unescape
 * reader (fn47, 319 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn47 [0x1c0f,0x1d4e) 319 B - TextUnescape(this) -> dx:ax: CHK(0x2c);
 *   EH ON (cell [bp-0x18], states 6/0xe; ax=seg34/bx=0x1bf9 pair +
 *   lcall seg55:0 0x1c21..0x0122b); out = FarAlloc(0x10)
 *   seg1:0x402a 0x1c2c..0x0133; ladder 0xe: TextAlloc2(SELF fn32
 *   near)(out, +4) 0x1c40..0x0157; gInstCount -= 4; ladder 6; loop i
 *   < +4 (0f 87 59 ff): c = buf[i] -> [bp-0x2d]; c == 0x5c (jne
 *   0x1d01): i++; c = buf[i]; THE FOUR-WAY LITERAL SWITCH ('s' ->
 *   0x20 0x1cb5; 't' -> 0x09 0x1cc4; 'r' -> 0x0d 0x1cd3; 0x5c ->
 *   0x5c 0x1ce2; '0' -> DONE (jmp 0x1d26 - the terminator)
 *   0x1cef..0x01cf3; else -> ErrBuild(seg29:0x1963)(ds:0x23cd)
 *   0x1cf5..0x01cfe); AppendChar(SELF fn46 near via push cs)(out2,
 *   c) 0x1d01..0x01d0f; i++ 0x1d12; tail: Flush(seg10:0x12cd)
 *   (out2->+8 pair) 0x1d26..0x01336 (add sp,4); return out2. EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void far * far TextAlloc2(void far *p, LONG n);
                             /* SELF:0x12cc (fn32, near-called) */
extern void far AppendChar(void far *p, BYTE c);
                             /* SELF:0x1b81 (fn46, near-called) */
extern void       far ErrBuild29(void far *cell);
                             /* seg29:0x1963 */
extern void       far Flush10(void far *p);
                             /* seg10:0x12cd */
#define DG_23cd ((void far *)0x23cdL)  /* ds:0x23cd */

void far * far TextUnescape(void far *thisp)
{
    void far *out;                      /* [bp-6] */
    void far *out2;                     /* [bp-0x28] */
    LONG tally;                         /* [bp-0x18] */
    BYTE c;                             /* [bp-0x2d] */
    register LONG i;                    /* [bp-0x2c] */

    out = FarAlloc(0x10);               /* 0x1c2c */
    if (out != (void far *)0L) {
        TextAlloc2(out,
            *(LONG far *)((char far *)thisp + 4));    /* 0x1c53 */
        (*(LONG near *)0x10) -= 4;      /* 0x1c5a */
    }
    out2 = out;                         /* 0x1c68 */
    for (i = 0; i < *(LONG far *)((char far *)thisp + 4); i++) {
        c = *(BYTE far *)
            ((char far *)*(void far * far *)((char far *)thisp + 8)
             + (WORD)i);                /* 0x1ca2 */
        if (c == 0x5c) {                /* 0x1c93 */
            i += 1;                     /* 0x1c98 */
            c = *(BYTE far *)
                ((char far *)*(void far * far *)((char far *)thisp + 8)
                 + (WORD)i);            /* 0x1ca6 */
            if (c == 's')       c = 0x20;   /* 0x1cb5 */
            else if (c == 't')  c = 0x09;   /* 0x1cc4 */
            else if (c == 'r')  c = 0x0d;   /* 0x1cd3 */
            else if (c == 0x5c) c = 0x5c;   /* 0x1ce2 */
            else if (c == '0')  break;      /* 0x1cef -> 0x1d26 */
            else ErrBuild29(DG_23cd);       /* 0x1cf6 */
        }
        AppendChar(out2, c);            /* 0x1d0b near */
    }
    Flush10(*(void far * far *)((char far *)out2 + 8));  /* 0x1d31 */
    return out2;                        /* 0x1d39 */
}
