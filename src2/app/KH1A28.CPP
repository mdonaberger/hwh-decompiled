/*
 * KH1A28.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x1a28 - the escape
 * writer (fn45, 345 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn45 [0x1a28,0x1b81) 345 B - TextEscape(this) -> dx:ax: CHK(0x2c);
 *   EH ON (cell [bp-0x18], states 6/0xe; ax=seg34/bx=0x1a12 pair +
 *   lcall seg55:0 0x1a3a..0x0144); out = FarAlloc(0x10)
 *   seg1:0x402a 0x1a45..0x014c -> [bp-6]; null skip; ladder 0xe:
 *   TextAlloc2(SELF fn32 near via push cs)(out, this->+4) 0x1a59..
 *   0x1a70 (add sp,8); gInstCount -= 4 0x1a73; ladder 6; out2 =
 *   [bp-0x28]; loop i < this->+4 (0f 87 4c ff ja 0x1a98): c =
 *   buf[i]; THE FOUR-WAY LITERAL SWITCH (space 0x20 -> 's' 0x73
 *   0x1aa9; tab 0x9 -> 't' 0x1ac4; CR 0xd -> 'r' 0x1add; backslash
 *   0x5c -> 0x5c 0x1af6; else 0 0x1afc): esc != 0 -> AppendChar
 *   (SELF fn46 far lcall 0x22:0x1b81)(out2, 0x5c) 0x1b06..0x1b13
 *   (add sp,6) then AppendChar(c) 0x1b16..0x1b35; else AppendChar(c)
 *   0x1b1c..0x1b35; tail: AppendChar(0x5c) 0x1b4c..0x015b9 +
 *   AppendChar('0') 0x1b5c..0x1b69; return out2. EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void far * far TextAlloc2(void far *p, LONG n);
                             /* SELF:0x12cc (fn32, near-called) */
extern void far AppendChar(void far *p, BYTE c);
                             /* SELF:0x1b81 (fn46, far-called) */

void far * far TextEscape(void far *thisp)
{
    void far *out;                      /* [bp-6] */
    void far *out2;                     /* [bp-0x28] */
    LONG tally;                         /* [bp-0x18] */
    BYTE esc;                           /* [bp-0x2d] */
    register LONG i;                    /* [bp-0x2c] */

    out = FarAlloc(0x10);               /* 0x1a45 */
    if (out != (void far *)0L) {
        TextAlloc2(out,
            *(LONG far *)((char far *)thisp + 4));    /* 0x1a6c */
        (*(LONG near *)0x10) -= 4;      /* 0x1a73 */
    }
    out2 = out;                         /* 0x1a81 */
    for (i = 0; i < *(LONG far *)((char far *)thisp + 4); i++) {
        BYTE c = *(BYTE far *)
            ((char far *)*(void far * far *)((char far *)thisp + 8)
             + (WORD)i);                /* 0x1aa2 */
        if (c == 0x20)      esc = 0x73; /* 0x1aa9 's' */
        else if (c == 0x09) esc = 0x74; /* 0x1abf 't' */
        else if (c == 0x0d) esc = 0x72; /* 0x1ad8 'r' */
        else if (c == 0x5c) esc = 0x5c; /* 0x1af1 '\\' */
        else                esc = 0;    /* 0x1afc */
        if (esc != 0) {                 /* 0x1b00 */
            AppendChar(out2, 0x5c);     /* 0x1b0e */
            AppendChar(out2, esc);      /* 0x1b30 */
        } else {
            AppendChar(out2, c);        /* 0x1b30 */
        }
    }
    AppendChar(out2, 0x5c);             /* 0x1b54 */
    AppendChar(out2, 0x30);             /* 0x1b64 '0' */
    return out2;                        /* 0x1b6c */
}
