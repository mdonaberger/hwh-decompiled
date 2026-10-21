/*
 * FV07F8.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x07f8 - the 0x4c-class
 * prop family: ctor / dtor / dup (fns 11-13)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn11 [0x07f8,0x087c) 132 B - PropNew(this LONG, tag WORD, rec
 *   LONG): CHK(0); EH OFF; null this -> FarAlloc(0x4c) 0x0810..
 *   0x0822 (je 0x86c); fn16() cwde push (the class-id getter);
 *   PropInit9(this, tag, 3, 0, 0, n, [bp+e] dword) lcall seg9:0x9ac
 *   0x083b..0x0840 (add sp,0xe); vt pair +2=seg(fix seg0x1e@0xeda
 *   = SELF), = 0xee2 literal; vt2 +0x18/+0x1a = 0xf3e literal
 *   0x0851..0x085f; +0x48 = [bp+e] dword 0x0860..0x086b;
 *   gInstCount inc; return this.
 * fn12 [0x087c,0x08e4) 104 B - PropFree(this, flag): si=flag;
 *   gInstCount dec; vt pairs reset 0x089e..0x08ba; PropDrop(this, 0)
 *   lcall seg9:0xa50 0x08bb..0x08c8 (add sp,6); test si,1 ->
 *   FarFree 0x08d1..0x08dc.
 * fn13 [0x0908,0x09c2) 186 B - PropDup(this, src LONG): CHK(0x26)
 *   0x0912; EH ON (cell [bp-0x18], ladders 0xe/6); [bp+a]==0 ->
 *   FarAlloc(0x4c), je 0x973; ladder 0xe; the +0x48 dword push +
 *   +0x44/+0x46 word pushes; PropNew(local, ...) push cs; call
 *   0x07f8 0x095e..0x0962 (add sp,0xc); tally -= 0xe; ladder 6;
 *   result -> [bp-0x28]; PropBind([bp-0x28], this) lcall seg9:0xb32
 *   0x0989..0x099a (add sp,8); +0x48 dword swap 0x099d..0x09ac;
 *   return [bp-0x28].
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far PropInit9(void far *p, WORD tag, WORD a,
                                WORD b, WORD c, WORD n, LONG rec);
                             /* seg9:0x09ac (FUN_1040_09ac); add sp,0xe */
extern void       far PropDrop(void far *p, WORD flag);
                             /* seg9:0x0a50 */
extern void       far PropBind(void far *dup, void far *src);
                             /* seg9:0x0b32 */
extern void far * far FarAlloc(WORD cb);
extern void       far FarFree(void far *p);
extern WORD       far PropClass(void);
                             /* fn16 @ 0x0c3a (same TU) */

#define gInstCount (*(LONG near *)0x10)

void far * far PropNew(LONG thisp, WORD tag, LONG rec)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x4c);             /* 0x0810 */
        if (p == (void far *)0L)
            return p;
    }
    PropInit9(p, tag, 3, 0, 0, (WORD)PropClass(), rec);  /* 0x083b */
    *(void far * far *)p = (void far *)0xee2L;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0xf3eL;
    *(LONG far *)((char far *)p + 0x48) =
        *(LONG far *)&rec;              /* 0x0863 */
    gInstCount += 1;
    return p;
}

void far PropFree(void far *p, WORD flag)
{
    register WORD f = flag;
    gInstCount -= 1;
    if (p == (void far *)0L)
        return;
    *(void far * far *)p = (void far *)0xee2L;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0xf3eL;
    PropDrop(p, 0);
    if (f & 1)
        FarFree(p);
}

void far * far PropDup(void far *p, LONG src)
{
    void far *dup = *(void far * far *)&src;
    LONG tally;

    if (dup == (void far *)0L) {
        dup = FarAlloc(0x4c);           /* 0x092c */
        if (dup != (void far *)0L)
            PropNew(*(LONG far *)&dup, *(WORD far *)&src,
                    *(LONG far *)((char far *)p + 0x48));
    }
    PropBind(dup, p);                   /* 0x0989 */
    *(LONG far *)((char far *)dup + 0x48) =
        *(LONG far *)((char far *)p + 0x48);         /* 0x099d */
    return dup;
}
