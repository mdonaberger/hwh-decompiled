/*
 * HH025C.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x025c - the cast-list
 * object ctor/dtor pair (fns 3-4)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn03 [0x025c,0x02f0) 148 B - CastNew(this LONG): null -> FarAlloc
 *   (0x37) via seg1:0x402a 0x0274..0x027b (je 0x2e0); ListClear
 *   seg19:0x1518 0x0288..0x0293; vt pair {0x1990, sel(seg32-self)}
 *   0x0296..0x02a1 (the SEG fixup 0x20:0x1988 + literal 0x1990 - the
 *   object's vt cell inside the [0x18c0,0x19ac) table); sub-init
 *   CastSubNew(this+0x17) lcall SELF:0x1aed (fn29) 0x02a4..0x02b6
 *   (add sp,8); CastListNew(this+0x27) lcall seg33:0x28e (ord33 fn16)
 *   0x02b9..0x02c8; es:[bx+0x23] = 0x80 dword 0x02cb..0x02d6;
 *   es:[bx+0x15] = 0 0x02d7..0x02de; gInstCount (ss:[0x10]) inc
 *   0x02e0; NON-EH (no ladder).
 * fn04 [0x02f0,0x03cc) 220 B - CastFree(this, flag): si=flag;
 *   gInstCount dec 0x0307; null -> exit 0x0312 (0f 84 ad 00 - the
 *   386-branch row); vt reset {0x1990, sel} 0x0316..0x0321; loop
 *   di < 5: CastCellGet(this+0x17, di) lcall SELF:0x1aab (fn28)
 *   0x0328..0x033d -> [bp-6]; vcall es:[bx+4] (the cell's release
 *   slot) 0x0346..0x0356 (add sp,4); then the +0x27 list vcall
 *   es:[bx+4] 0x035f..0x0374; Release(this+0x27, 2) lcall
 *   seg33:0x39 (ord33 fn1) 0x0377..0x038c (add sp,6); Release(this+
 *   0x17, 2) lcall SELF:0x1a09 (fn27) 0x038b..0x039c; Release
 *   seg19:0x1596 0x039f..0x03ac (add sp,6); test si,1 -> FarFree
 *   seg1:0x3f8a 0x03b5..0x03c0.
 *
 * The five vt slots: cells 0..4 of this+0x17 (the sub-object list
 * is a fixed five-slot array - the di<5 law shared with fns 8/9/13/
 * 18/19/22). 66-form class: the dword compares/pushes throughout.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a -> dx:ax */
extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a */
extern void       far CastClear19(void far *lst);
                             /* seg19:0x1518 */
extern void       far CastRelease19(void far *lst, WORD flag);
                             /* seg19:0x1596 */
extern void far * far CastCellGet(void far *tbl, LONG idx);
                             /* SELF:0x1aab (fn28) */
extern void       far CastSubRelease(void far *sub, WORD flag);
                             /* SELF:0x1a09 (fn27) */
extern void       far CastSubNew(void far *sub, LONG init);
                             /* SELF:0x1aed (fn29) */
extern void       far ListNew33(void far *lst, LONG init);
                             /* seg33:0x028e (ord33 fn16) */
extern void       far ListRelease33(void far *lst, WORD flag);
                             /* seg33:0x0039 (ord33 fn1) */

#define gInstCount (*(LONG near *)0x10)
#define CAST_VT    ((void far *)0x1990L)   /* = seg32:0x1990 (SELF) */

void far * far CastNew(LONG thisp)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x37);             /* 0x0274 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    CastClear19((char far *)p + 0x27);  /* 0x0288 */
    *(void far * far *)p = CAST_VT;     /* 0x0296 vt pair */
    CastSubNew((char far *)p + 0x17, 5L);         /* 0x02a4 */
    ListNew33((char far *)p + 0x27, 5L);          /* 0x02b9 */
    *(LONG far *)((char far *)p + 0x23) = 0x80;   /* 0x02cb */
    *(WORD far *)((char far *)p + 0x15) = 0;      /* 0x02d7 */
    gInstCount += 1;                    /* 0x02e0 */
    return p;
}

void far CastFree(void far *p, WORD flag)
{
    register WORD f = flag;
    register WORD di;
    void far *cell;

    gInstCount -= 1;                    /* 0x0307 */
    if (p == (void far *)0L)            /* 0x0312 (0f 84) */
        return;
    *(void far * far *)p = CAST_VT;     /* 0x0316 */
    for (di = 0; di < 5; di++) {        /* 0x0324..0x035d */
        cell = CastCellGet((char far *)p + 0x17, di);
        ((void(far *)(void far *))(*(void far * far *)cell))(cell);
    }
    ((void(far *)(void far *))*(void far * far *)
        ((char far *)p + 0x27))((char far *)p + 0x27);
    ListRelease33((char far *)p + 0x27, 2);       /* 0x0377 */
    CastSubRelease((char far *)p + 0x17, 2);      /* 0x038b */
    CastRelease19((char far *)p + 0x27, 0);       /* 0x039f */
    if (f & 1)                          /* 0x03af */
        FarFree(p);                     /* 0x03b5 */
}
