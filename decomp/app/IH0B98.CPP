/*
 * IH0B98.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x0b98 - the +0x0e/
 * +0x1e/+0x2e getter trio + the label search (fns 29-32)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn29 [0x0b98,0x0bb6) 30 B - ListA(p) -> dx:ax = p+0x0e.
 *   (decomp FUN_1100_0b98.) NON-EH.
 * fn30 [0x0bb6,0x0bd4) 30 B - ListB(p) -> p+0x1e. NON-EH.
 * fn31 [0x0bd4,0x0bf2) 30 B - ListC(p) -> p+0x2e. NON-EH.
 * fn32 [0x0bf2,0x0c48) 86 B - WaveFind(w, id) -> WORD: n = WaveFind2
 *   (SELF fn28 near via push cs) 0x0c06..0x0c0c -> [bp-4]; si = 1;
 *   loop si <= n: rec = TokenGet5(seg24:0x7a5-class via fn27?
 *   no - fn27 near (push cs) 0x0c14..0x0c19 with arg si) -> [bp-8];
 *   rec->+0x40 == id (3b 46 jne 0xc37)? -> di = rec->+8 0x0c2e..
 *   0x0c35 + break; return di. NON-EH. (The near-call forwarder
 *   chain: fn32 -> fn27/fn28 push-cs law.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far TokenGetN(WORD idx);
                             /* SELF:0x0af5 (fn27, near-called) */
extern WORD far TokenSum(void);
                             /* SELF:0x0b21 (fn28, near-called) */

void far * far ListA(void far *p)
{
    return (char far *)p + 0x0e;        /* 0x0ba9 */
}

void far * far ListB(void far *p)
{
    return (char far *)p + 0x1e;        /* 0x0bc7 */
}

void far * far ListC(void far *p)
{
    return (char far *)p + 0x2e;        /* 0x0be5 */
}

WORD far WaveFind(void far *w, WORD id)
{
    WORD n;                             /* [bp-4] */
    void far *rec;                      /* [bp-8] */
    register WORD di = 0;
    register WORD si;

    n = TokenSum();                     /* 0x0c06 near */
    for (si = 1; si <= n; si++) {       /* 0x0c0f..0x0c3b */
        rec = TokenGetN(si);            /* 0x0c14 near */
        if (*(WORD far *)((char far *)rec + 0x40) == id) {
            di = *(WORD far *)((char far *)rec + 8);  /* 0x0c2e */
            break;
        }
    }
    return di;                          /* 0x0c3d */
}
