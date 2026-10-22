/*
 * PQ0E6E.CPP - MAIN16.DLL gid 0x1188 ord 50 @ 0x0e6e - THE COMMAND
 * FARM: ~35 literal-sibling handlers (0x0d9c..0x1d87) + the top relays
 * (fns 8-39, decomp defs at 0x0e6e/0x1941) - EH cell DGROUP 0x2e8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord50.bin
 * (9128 B, NE file off 0x7aa00, MD5 per census6, 356 fixups), base
 * 0x11880000.
 *
 * THE FARM LAW (RP0667): every handler = the PP0334 fn7 body with ONE
 * DGROUP string cell + TWO call-slot variances. Full slot table (cell |
 * main lcall | tail lcall):
 *   fn8  0x0e6e decomp 0x2f08 o48:1d80 o51:03fc o16:08b1 o37:1c81
 *        o4:2790 o29:0951 o47:0a60 o54:0c38 o16:08e1 o37:1ccc o4:27c0
 *        o29:0a51 (the 403-B register8 - the farm's biggest)
 *   fn9  0x1001 139 B  0x2f52 o40:0cad o12:07c7 o49:0ffc o29:1a98
 *   fn10 0x108c 135 B  o17:0785 o17:08af o17:09d3 o10:12cd
 *   fn11 0x1113 210 B  0x2f6a o37:10bd o4:1340
 *   fn12 0x11e5  59 B  o37:1348
 *   fn13 0x1220  59 B  o37:13a1
 *   fn14 0x125b  69 B  o51:03fc o37:13fa
 *   fn15 0x12a0  69 B  o51:041f o37:1436
 *   fn16 0x12e5 163 B  0x2fb4 o37:098c o4:0daa
 *   fn17 0x1388 145 B  0x2ffe o40:1e2a
 *   fn18 0x1419 175 B  0x302d o37:0d84 o4:0f2b
 *   fn19 0x14c8 136 B  0x3077 o4:1274
 *   fn20 0x1550 263 B  0x30c1 o29:1a6d o40:0cad o12:07c7 o49:0ffc
 *        o29:1a98 x2 o29:1963
 *   fn21 0x1657 208 B  0x315a o29:10ec o54:0ab9 o4:196a
 *   fn22 0x1727 133 B  0x31a4 o37:189b
 *   fn23 0x17ac 133 B  0x31ee o37:194d
 *   fn24 0x1831 136 B  0x3238 o54:0a20
 *   fn25 0x18b9 136 B  0x3282 o37:19c6
 *   fn26 0x1941 136 B decomp 0x32cc o16:063d
 *   fn27 0x19c9 148 B  0x3316 o37:1254
 *   fn28 0x1a5d  49 B  o37:1058
 *   fn29 0x1a8e 205 B  0x3360 o37:12bd o40:0cad o4:166e
 *   fn30 0x1b5b 142 B  0x33aa o37:11f1
 *   fn31 0x1be9 136 B  0x33f4 o37:1194
 *   fn32 0x1c71 136 B  0x343e o37:1137
 *   fn33 0x1cf9 142 B  0x3488 o37:1ace
 *   fn36 0x1f0b 165 B  0x34d2 o40:0cad o4:17bc
 *   fn37 0x1fb0 165 B  0x351c o40:0cad o4:16b2
 *   fn38 0x2055 208 B  0x3566 o37:1ebc o47:0f8f o4:187e
 *   fn39 0x2125 175 B  0x35b0 o37:1f74 o4:190b
 * ALL bodies: si = mode; the [this+si*2+0x34] cell check + ord29:0x1963
 * dtor; the 7-word main push + lcall; += ax; Ord40Get pair compare;
 * the tail lcall; the ord29:0x1963 tail. NO cross-branch factoring.
 * fn34 [0x1e3a-adjacent] fn35 [0x1e96,0x1ec4) 46 B relay43;
 * fn41 [0x1ec4,0x1f0b) 71 B (0x10 cell read).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void  far Ord29StrDtor(void far *cell);  /* ord29:0x1963 */
extern void  far Ord37Cmd(void far *p); /* add sp,0xe */
extern void  far Ord4Cmd(void far *p);  /* add sp,0xa */
extern void far * far Ord40Get(LONG h); /* ord40:0x0cad add sp,4 */
extern WORD  far Ord48SwapW(void far *p);       /* ord48:0x1d80 */

#define DG_4f50   (*(WORD near *)0x4f50)
#define DG_4f52   (*(WORD near *)0x4f52)

/* ---- THE COMMAND FARM (one render; each fn row names its slots) ---- */
void far Ord50Farm(void far *this_, WORD a, WORD b, WORD mode)
{
    WORD si = mode;
    void far *r;

    if (*(WORD far *)((char far *)this_ + si * 2 + 0x34) != 0) {
        Ord29StrDtor((void far *)0x2f08);   /* the fn's cell */
        *(WORD far *)((char far *)this_ + si * 2 + 0x34) = 0;
    }
    Ord37Cmd(this_);                        /* the fn's main slot */
    *(WORD far *)((char far *)this_ + si * 2 + 0x34) += 0;
    r = Ord40Get(*(LONG far *)((char far *)this_ + 8));
    if (r == (void far *)0L) {
        Ord4Cmd(this_);                     /* the fn's tail slot */
        *(WORD far *)((char far *)this_ + si * 2 + 0x34) += 0;
    }
    Ord29StrDtor((void far *)0x2f08);       /* tail */
}
