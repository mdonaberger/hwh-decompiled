/*
 * GY025C.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x025c - the scene
 * thing family: ctor / dtor / builder (fns 3-5)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn03 [0x025c,0x02d8) 124 B - SceneThingNew(this LONG, tag WORD)
 *   (decomp's seg30:0x25c target - the 0xcd importer's callee):
 *   CHK(0); EH OFF; null this -> FarAlloc(0x1e) 0x0274..0x0286 (je
 *   0x2c8); DynListCtor(this, tag, -1, 2, 1) lcall seg7:0x25c
 *   6-word 0x0288..0x029c; vt pair +2=seg(fix seg0x1e@0x580 =
 *   SELF), = 0x588 literal 0x029f..0x02ad; +6 = 0xe, +8 = 0x111
 *   0x02ad..0x02bf; +0x1a = 0 (the pair-store with the masked seg
 *   cell) 0x02bf..0x02c6; gInstCount inc; return this.
 * fn04 [0x02d8,0x0331)  89 B - SceneThingFree(this, flag): si=flag;
 *   gInstCount dec; vt reset 0x02fa..0x0307; DynListDtor(this, 0)
 *   lcall seg7:0x303 0x0308..0x0315 (add sp,6); test si,1 ->
 *   FarFree 0x031e..0x0329.
 * fn05 [0x0331,0x03dd) 172 B - SceneThingBuild(this, dead WORD):
 *   CHK(0xc) 0x033b; EH OFF; si/di saved; SceneGet pair lcall
 *   seg40:0xcad 0x0345..0x0352 -> [bp-0xa]; TokenAt(sc) lcall
 *   seg12:0x7c7 (FUN_1058_07c7) 0x035b..0x0366 -> [bp-0xe];
 *   es:[bx+8] -> +0x1c 0x036f..0x037c; SpriteCount() lcall
 *   seg32:0xfc8 (FUN_1188_0fc8 cell) 0x037d..0x0382 -> di; loop
 *   si < di: SpriteFetch(si) lcall seg32:0xf9c 0x0389..0x038e ->
 *   [bp-6]; DynListPut(this, 3, 0x63, [bp-6]+0xe pair) lcall
 *   seg7:0x461 0x0397..0x03b0 (add sp,0xc); si++; the 0x3b4 jl
 *   back-edge; DynListFill(this, 3, +0x1c+1) lcall seg7:0x520
 *   0x03b8..0x03ce (add sp,8); return ax=1 0x03d1.
 * RUN [0x03dd,0x03f9) 28 B (2 fixups, md5 b6bbde63) = the ctype
 * table twin (== ord26@0x0416). RUN [0x0580,0x05e4) 100 B (12
 * fixups, md5 3cc2b0d7) = this class's vt/type region.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far DynListCtor(void far *lst, WORD a, WORD b,
                                  WORD c, WORD d, WORD e);
                             /* seg7:0x025c (FUN_1030_025c) */
extern void       far DynListDtor(void far *lst, WORD flag);
                             /* seg7:0x0303 (FUN_1030_0303) */
extern void       far DynListPut(void far *lst, WORD op, WORD lim,
                                   void far *src);
                             /* seg7:0x0461 */
extern WORD       far DynListFill(void far *lst, WORD op, WORD v);
                             /* seg7:0x0520 */
extern void far * far FarAlloc(WORD cb);
extern void       far FarFree(void far *p);
extern void far * far SceneGet2(void far *h);
                             /* seg40:0x0cad via the [0x4f50] pair */
extern void far * far TokenAt(void far *sc);
                             /* seg12:0x07c7 (FUN_1058_07c7) */
extern WORD       far SpriteCount(void);
                             /* seg32:0x0fc8 (FUN_1188_0fc8 cell) */
extern void far * far SpriteFetch(WORD i);
                             /* seg32:0x0f9c (FUN_1188_0f9c cell) */
extern void far * far SceneHandlePair(void);
                             /* the [0x4f50]/[0x4f52] far cell */

#define gInstCount (*(LONG near *)0x10)

void far * far SceneThingNew(LONG thisp, WORD tag)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x1e);             /* 0x0274 */
        if (p == (void far *)0L)
            return p;                   /* je 0x2c8 */
    }
    DynListCtor(p, tag, (WORD)-1, 2, 1, 0);      /* 0x0288 */
    *(void far * far *)p = (void far *)0x588L;   /* vt seg-self */
    *(WORD far *)((char far *)p + 6) = 0xe;      /* 0x02b0 */
    *(WORD far *)((char far *)p + 8) = 0x111;    /* 0x02b9 */
    *(WORD far *)((char far *)p + 0x1a) = 0;     /* 0x02c2 */
    gInstCount += 1;
    return p;
}

void far SceneThingFree(void far *p, WORD flag)
{
    register WORD f = flag;
    gInstCount -= 1;
    if (p == (void far *)0L)
        return;
    *(void far * far *)p = (void far *)0x588L;
    DynListDtor(p, 0);                  /* 0x0308 */
    if (f & 1)
        FarFree(p);
}

WORD far SceneThingBuild(void far *p, WORD dead)
{
    void far *sc, *tk, *sp;
    register WORD i, n;

    (void)dead;
    sc = SceneGet2(SceneHandlePair());  /* 0x0345 */
    tk = TokenAt(sc);                   /* 0x035b */
    *(WORD far *)((char far *)p + 0x1c) =
        *(WORD far *)((char far *)tk + 8);           /* 0x036f */
    n = SpriteCount();                  /* 0x037d */
    for (i = 0; i < n; i++) {           /* 0x0384/0x03b4 jl */
        sp = SpriteFetch(i);            /* 0x0389 */
        DynListPut(p, 3, 0x63,
                   (char far *)sp + 0xe);            /* 0x0397 */
    }
    DynListFill(p, 3,
        (WORD)(*(WORD far *)((char far *)p + 0x1c) + 1)); /* 0x03b8 */
    return 1;                           /* 0x03d1 */
}
