/*
 * FB02E2.CPP - MAIN16.DLL gid 0x10d8 ord 28 @ 0x02e2 - the sprite
 * list ctors (fns 8-9)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord28.bin,
 * base 0x10d80000.
 *
 * fn08 [0x02e2,0x033a) 88 B - SpriteListNew(this LONG) (decomp
 *   FUN_10d8_02e2): null this -> FarAlloc(0x10) 0x02fa..0x030c
 *   (je 0x32a tail); ListInit(this) lcall seg5:0x6cc (FUN_1020_06cc)
 *   0x030e..0x031b (add sp,4); vt pair +2=seg(fix seg0x1b@0x1e1f),
 *   = 0x1e27 literal 0x031c..0x0328; gInstCount inc 0x032a; return.
 * fn09 [0x033a,0x0396) 92 B - SpriteListNew1(this LONG, item LONG):
 *   same head; ListInit1(this, item) lcall seg5:0x75a
 *   (FUN_1020_075a cell) 0x0366..0x0375 (add sp,8); vt pair; inc;
 *   return this.
 *
 * The 0x10-byte object = the list header (count, cap, ptr, +0xa
 * pair). Both NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far ListInit(void far *lst);
                             /* seg5:0x06cc (FUN_1020_06cc) */
extern void       far ListInit1(void far *lst, LONG item);
                             /* seg5:0x075a (FUN_1020_075a cell) */
extern void far * far FarAlloc(WORD cb);   /* FUN_1000_402a */

#define gInstCount (*(LONG near *)0x10)

void far * far SpriteListNew(LONG thisp)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {          /* 0x02f3 */
        p = FarAlloc(0x10);             /* 0x02fa */
        if (p == (void far *)0L)
            return p;                   /* je 0x32a */
    }
    ListInit(p);                        /* 0x030e */
    *(void far * far *)p = (void far *)0x1e27L;   /* vt seg27:0x1e1f */
    gInstCount += 1;                    /* 0x032a */
    return p;
}

void far * far SpriteListNew1(LONG thisp, LONG item)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x10);             /* 0x0352 */
        if (p == (void far *)0L)
            return p;
    }
    ListInit1(p, item);                 /* 0x0366 */
    *(void far * far *)p = (void far *)0x1e27L;
    gInstCount += 1;
    return p;
}
