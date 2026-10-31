/*
 * HB11AA.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x11aa - the 0x4a-class
 * actor family: ctor / dtor / dup (fns 24-26)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn24 [0x11aa,0x122c) 130 B - ActorNew(this LONG, tag WORD, rec
 *   LONG): CHK(0); EH OFF; null this -> FarAlloc(0x4a) 0x011c2..
 *   0x011d4 (je 0x121c); fn32() cwde push (the class-id getter);
 *   ActorInit9(this, tag, 2, 0, 0, n, [bp+e]) lcall seg9:0x9ac
 *   0x011ed..0x011f2 (add sp,0xe); vt pair +2=seg(fix seg0x1e@0x17fe
 *   = SELF), = 0x1806 literal; vt2 +0x18/+0x1a = 0x1862 literal
 *   0x011f8..0x01211; +0x48 = [bp+e] word 0x01212..0x01218;
 *   gInstCount inc; return this.
 * fn25 [0x122c,0x1294) 104 B - ActorFree(this, flag): si=flag;
 *   gInstCount dec; vt pairs reset 0x0124e..0x0126a; ActorDrop
 *   (this, 0) lcall seg9:0xa50 0x0126b..0x01278 (add sp,6); test
 *   si,1 -> FarFree 0x01281..0x0128c.
 * fn26 [0x12b8,0x136f) 183 B - ActorDup(this, src LONG): CHK(0x26)
 *   0x012c2; EH ON (cell [bp-0x18], ladders 0xe/6); [bp+a]==0 ->
 *   FarAlloc(0x4a), je 0x1322; ladder 0xe; the +0x48 word push +
 *   +0x44/+0x46 pair push; ActorNew(local, ...) push cs; call
 *   0x11aa 0x0130d..0x01311 (add sp,0xa); tally -= 0xe; ladder 6;
 *   -> [bp-0x28]; PropBind([bp-0x28], this) lcall seg9:0xb32
 *   0x01338..0x01349 (add sp,8); +0x48 word swap 0x0134c..0x01358;
 *   return [bp-0x28].
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far ActorInit9(void far *p, WORD tag, WORD a,
                                 WORD b, WORD c, WORD n, WORD rec);
                             /* seg9:0x09ac (FUN_1040_09ac) */
extern void       far ActorDrop(void far *p, WORD flag);
                             /* seg9:0x0a50 */
extern void       far ActorBind(void far *dup, void far *src);
                             /* seg9:0x0b32 */
extern void far * far FarAlloc(WORD cb);
extern void       far FarFree(void far *p);
extern WORD       far ActorClass(void);
                             /* fn32 @ 0x16ec (same TU) */

#define gInstCount (*(LONG near *)0x10)

void far * far ActorNew(LONG thisp, WORD tag, WORD rec)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x4a);             /* 0x011c2 */
        if (p == (void far *)0L)
            return p;
    }
    ActorInit9(p, tag, 2, 0, 0, (WORD)ActorClass(), rec);
    *(void far * far *)p = (void far *)0x1806L;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0x1862L;
    *(WORD far *)((char far *)p + 0x48) = rec;       /* 0x01215 */
    gInstCount += 1;
    return p;
}

void far ActorFree(void far *p, WORD flag)
{
    register WORD f = flag;
    gInstCount -= 1;
    if (p == (void far *)0L)
        return;
    *(void far * far *)p = (void far *)0x1806L;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0x1862L;
    ActorDrop(p, 0);
    if (f & 1)
        FarFree(p);
}

void far * far ActorDup(void far *p, LONG src)
{
    void far *dup = *(void far * far *)&src;
    LONG tally;

    if (dup == (void far *)0L) {
        dup = FarAlloc(0x4a);           /* 0x012dc */
        if (dup != (void far *)0L)
            ActorNew(*(LONG far *)&dup,
                     *(WORD far *)((char far *)p + 0x48), 0);
    }
    ActorBind(dup, p);                  /* 0x01338 */
    *(WORD far *)((char far *)dup + 0x48) =
        *(WORD far *)((char far *)p + 0x48);         /* 0x0134f */
    return dup;
}
