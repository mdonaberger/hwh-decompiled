/*
 * FM10EC.CPP - MAIN16.DLL gid 0x10e0 ord 29 @ 0x10ec - the menu
 * enable sweep + the two sends (fns 20-22)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord29.bin,
 * base 0x10e00000.
 *
 * fn20 [0x10ec,0x1336) 586 B - MenuBaseEnable(mb, on BYTE, dead
 *   WORD): CHK(0); EH OFF; the THIRTEEN-cell enable sweep, each
 *   cell = MenuSetCell(((on && mode-check)), field) via
 *   seg12:0x1a58 (6-byte) or seg12:0x1a8e (6-byte) 0x1103..0x131c:
 *   +0x8f(1a58), +0x85(1a58), +0x8f(1a8e), +0x85(1a8e), +0x5d(1a8e),
 *   +0x67(1a8e), +0x7b(1a8e), +0x71(1a8e), +0x99(1a8e), +0xa3(1a8e),
 *   +0xad(1a8e), +0xb7(1a8e), +0xc1(1a8e); each enable compute =
 *   `on==0 && mode==2` (or mode==1/3 per cell) - the byte-cited
 *   per-cell conditions (0x1103 cmp byte [bp+a],0; jne +0x750f
 *   style; the mode cmp per cell); then ScriptSend2([bp+8]/[bp+6],
 *   [bp+c]) push cs; call 0x10ae (fn19 SAME-TU) 0x1328..0x132c
 *   (add sp,6); return ax=1 0x132f.
 * fn21 [0x1336,0x135b)  37 B - MenuPing(): CHK(0); push the
 *   [0x4f52]/[0x4f50] pair; lcall seg44:0x2046 0x134f..0x1354
 *   (add sp,4). NON-EH.
 * fn22 [0x135b,0x1382)  39 B - ScriptWinShow(): CHK(0); push 3;
 *   push the [0x4f4e]/[0x4f4c] pair; lcall seg50:0xe6e 0x1376..
 *   0x137b (add sp,6). NON-EH.
 *
 * FLAG: fn20 is the segment's largest literal-unrolled arm (13
 * cells x (cmp+set) - expected to HOLD size per the ord-31 law;
 * verify ~586 B in the compile window). The 0x1a58/0x1a8e pair =
 * seg12's set/toggle cells.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far MenuSetCell(void far *fld, WORD en);
                             /* seg12:0x1a58 (FUN_1058_1a58) - (far fld,
                              * WORD en) = 6-B call (add sp,6); the mb
                              * pair the R1 draft pushed is NOT in the
                              * target ABI */
extern void       far MenuSetCell2(void far *fld, WORD en);
                             /* seg12:0x1a8e (FUN_1058_1a8e); 6-B call */
extern void       far ScriptSend19(void far *p, WORD arg);
                             /* fn19 @ 0x10ae (same TU in the target;
                              * our split renders lcall, +1 code B
                              * priced); add sp,6 */
extern void       far PlayPing(void far *h);
                             /* seg44:0x2046 via the [0x4f50] pair */
extern void       far ScriptWinShow(void far *w, WORD mode);
                             /* seg50:0x0e6e (FUN_1188_0e6e cell) */

#define FLD(base, off) ((char far *)(base) + (off))
#define MenuHnd  (*(void far * near *)0x4f50)
#define ScriptW  (*(void far * near *)0x4f4c)
/* the mode word is read INLINE per arm in the target (les bx,[bp+6];
 * cmp word es:[bx+0x14],K) - NO hoisted local (the R1 hoist cost the
 * per-arm les/cmp shape and the +22 drift) */
#define MODE (*(WORD far *)((char far *)mb + 0x14))

BYTE far MenuBaseEnable(void far *mb, BYTE on, WORD dead)
{
    (void)dead;
    /* the 13 arms, each: cmp byte [bp+0xa],0 / jcc / les+cmp mode,K /
     * jcc / mov ax,1 / jmp / xor ax,ax / push ax, then the 6-B call.
     * Polarity per arm from the jcc: jne = require on==0, je =
     * require on!=0; arm 8's mode compare is INVERTED (je skips). */
    MenuSetCell (FLD(mb, 0x8f), (WORD)((on == 0 && MODE == 2) ? 1 : 0));
    MenuSetCell (FLD(mb, 0x85), (WORD)((on != 0 && MODE == 2) ? 1 : 0));
    MenuSetCell2(FLD(mb, 0x8f), (WORD)((on == 0 && MODE == 2) ? 1 : 0));
    MenuSetCell2(FLD(mb, 0x85), (WORD)((on != 0 && MODE == 2) ? 1 : 0));
    MenuSetCell2(FLD(mb, 0x5d), (WORD)((on == 0 && MODE == 2) ? 1 : 0));
    MenuSetCell2(FLD(mb, 0x67), (WORD)((on == 0 && MODE == 1) ? 1 : 0));
    MenuSetCell2(FLD(mb, 0x7b), (WORD)((on == 0 && MODE == 2) ? 1 : 0));
    MenuSetCell2(FLD(mb, 0x71), (WORD)((on == 0 && MODE != 3) ? 1 : 0));
    MenuSetCell2(FLD(mb, 0x99), (WORD)((on == 0 && MODE == 2) ? 1 : 0));
    MenuSetCell2(FLD(mb, 0xa3), (WORD)((on == 0 && MODE == 2) ? 1 : 0));
    MenuSetCell2(FLD(mb, 0xad), (WORD)((on == 0 && MODE == 2) ? 1 : 0));
    MenuSetCell2(FLD(mb, 0xb7), (WORD)((on == 0 && MODE == 2) ? 1 : 0));
    MenuSetCell2(FLD(mb, 0xc1), (WORD)((on == 0 && MODE == 2) ? 1 : 0));
    ScriptSend19(mb, dead);             /* 0x1328 (p=[bp+6], arg=[bp+c]) */
    return 1;                           /* mov ax,1 0x132f */
}

void far MenuPing(void)
{
    PlayPing(MenuHnd);                  /* 0x134f */
}

void far ScriptWinShowW(void)
{
    ScriptWinShow(ScriptW, 3);          /* 0x136c..0x137b */
}
