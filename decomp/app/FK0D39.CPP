/*
 * FK0D39.CPP - MAIN16.DLL gid 0x10e0 ord 29 @ 0x0d39 - the small
 * anchors + the scene-check loader (fns 12-14; fn13 = the CHK
 * stub twin @ 0x0d50)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord29.bin,
 * base 0x10e00000.
 *
 * fn12 [0x0d39,0x0d50) 23 B - MenuBaseNull(): CHK(0); return ax=0
 *   0x0d4a. NON-EH.
 * fn13 [0x0d50,0x0d65) 21 B - the bare CHK stub twin (DGROUP cell
 *   0x2046). -w-par law. RUN [0x0d65,0x0dc5) 96 B (6 fixups,
 *   md5 913890fb) follows = fn14's EH/type cells.
 * fn14 [0x0dc5,0x0f0a) 325 B - SceneCheck(): CHK(0x2e) 0x0dcf;
 *   EH ON (cell [bp-0x20], ladders 0xe/6/0x1e/0x16/0x2e/0x26);
 *   ax=seg bx=0xd8f, lcall seg55:0 0x0dd7..0x0de1; SceneGet pair
 *   ([0x4f52]/[0x4f50]) lcall seg40:0xcad 0x0dea..0x0def -> [bp-0x30];
 *   es:[bx+0x17] == 0 -> the scene-missing arm 0x0df8..0x0e0b (je
 *   0xe4d when nonzero): FarAlloc(0x1e) -> [bp-6]; ladder 0xe;
 *   SceneThingNew30([bp-6], 0xcd) lcall seg30:0x25c (ord30 fn03,
 *   gid 0x10e8) 0x0e26..0x0e34 (add sp,6); tally -= 3; ladder 6;
 *   -> [bp-4]; else arm: FarAlloc(0x32) -> [bp-0xa]; ladder 0x1e;
 *   PropNew9([bp-0xa], 0xcc) lcall seg9:0xe9a (FUN_1040_0e9a cell)
 *   0x0e66..0x0e74 (add sp,6); tally -= 7; ladder 0x16; -> [bp-8];
 *   join 0x0e8b: gCache ([0x4f58]/[0x4f5a]) = result 0x0e8b..0x0e92;
 *   CachePut(gCache) lcall seg7:0x35c 0x0e92..0x0e9f; null ->
 *   0xefc; ObjDrop + tally += + ObjFree vcall 0x0eb9..0x0ee9
 *   (ladders 0x2e/0x26); gCache = 0 0x0ef3; return [bp-0x2c].
 *
 * The 0xcd/0xcc tags = the scene/prop class ids (the fn14 twins
 * of EB0B10's 0xd1/0xd2 imports).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
extern void far * far SceneGet2(void far *h);
                             /* seg40:0x0cad via the [0x4f50] pair */
extern void       far SceneThingNew30(void far *p, WORD tag);
                             /* seg30:0x025c (ord30 fn03, gid 0x10e8) */
extern void       far PropNew9(void far *p, WORD tag);
                             /* seg9:0x0e9a (FUN_1040_0e9a cell) */
extern void       far CachePut(void far *p);
                             /* seg7:0x035c */
extern WORD       far ObjDrop(void far *p, WORD flag);
                             /* seg55:0x030b */
extern void       far ObjFree(void far *p);
extern void far * far SceneHandlePair(void);
                             /* the [0x4f50]/[0x4f52] far-cell read */

#define gCache (*(void far * near *)0x4f58)
#define gTally (*(LONG near *)0x10)

void far * far MenuBaseNull(void)
{
    return (void far *)0L;              /* 0x0d4a */
}

void far MenuStub13(void)
{
    /* fn13: the bare CHK stub (DGROUP 0x2046), -w-par law */
}

void far * far SceneCheck(void)
{
    void far *sc;                       /* [bp-0x30] */
    void far *cell = (void far *)0L;    /* [bp-6] / [bp-0xa] */
    LONG  tally;                        /* [bp-0x20] */

    sc = SceneGet2(SceneHandlePair());  /* 0x0dea */
    if (*(WORD far *)((char far *)sc + 0x17) == 0) {  /* 0x0dfb */
        cell = FarAlloc(0x1e);          /* 0x0e0d */
        if (cell != (void far *)0L) {
            SceneThingNew30(cell, 0xcd);        /* 0x0e26 */
            gTally -= 3;
        }
    } else {
        cell = FarAlloc(0x32);          /* 0x0e4d */
        if (cell != (void far *)0L) {
            PropNew9(cell, 0xcc);       /* 0x0e66 */
            gTally -= 7;
        }
    }
    gCache = cell;                      /* 0x0e8b */
    CachePut(gCache);                   /* 0x0e92 */
    if (gCache != (void far *)0L) {     /* 0x0ea2 */
        gTally += ObjDrop(gCache, 0);
        ObjFree(gCache);
        gCache = (void far *)0L;        /* 0x0ef3 */
    }
    return gCache;
}
