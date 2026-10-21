/*
 * FU0527.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x0527 - the scene
 * cell pick (fn07, 89 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn07 [0x0527,0x0580)  89 B - ScenePick(this, w1, w2): CHK(4)
 *   0x0531; EH OFF; si saved; SceneGet pair lcall seg40:0xcad
 *   0x053a..0x0547 -> [bp-6]; DynListOp(this, 3, 1) lcall seg7:0x6ab
 *   0x0550..0x055f (add sp,8) -> ax-1 -> si; loop si >= 0:
 *   SceneCell(sc, si) lcall seg12:0x8e6 0x0569..0x0575 (add sp,6);
 *   si--; ret. RUN [0x0580,0x05e4) = ZN05E4's module block.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD       far DynListOp(void far *lst, WORD op, WORD v);
                             /* seg7:0x06ab */
extern void far * far SceneCell(void far *sc, WORD i);
                             /* seg12:0x08e6 (FUN_1058_08e6) */
extern void far * far SceneGet2(void far *h);
                             /* seg40:0x0cad via the [0x4f50] pair */
extern void far * far SceneHandlePair(void);

void far ScenePick(void far *p, WORD w1, WORD w2)
{
    void far *sc;                       /* [bp-6] */
    register WORD i;

    (void)w1; (void)w2;
    sc = SceneGet2(SceneHandlePair());  /* 0x053a */
    for (i = (WORD)DynListOp(p, 3, 1) - 1; i >= 0; i--)
        SceneCell(sc, i);               /* 0x0569 */
}
