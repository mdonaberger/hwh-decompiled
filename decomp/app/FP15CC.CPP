/*
 * FP15CC.CPP - MAIN16.DLL gid 0x10e0 ord 29 @ 0x15cc - the loop
 * set/reset + the send (fns 26-28)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord29.bin,
 * base 0x10e00000.
 *
 * fn26 [0x15cc,0x160d) 65 B - LoopSet(on WORD): CHK(0); EH OFF;
 *   dword [0x2c8c] != 0 -> StageLoop([0x2c8c] pair, 1) lcall
 *   seg47:0x1aa7 (FUN_1170_1aa7) 0x015ef..0x015f4 (add sp,6);
 *   ScriptWinShow([0x4f4c] pair, 1) lcall seg50:0xe6e 0x015f7..
 *   0x01606 (add sp,6). NON-EH.
 * fn27 [0x160d,0x164e) 65 B - LoopReset(): same shape, arg 0
 *   0x01626..0x01635; then ScriptWinShow(.., 1) 0x01638..0x01647.
 * fn28 [0x164e,0x1673)  37 B - MenuPing2(): CHK(0); push the
 *   [0x4f52]/[0x4f50] pair; lcall seg44:0xd01 0x01667..0x0166c
 *   (add sp,4). NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far StageLoop(void far *st, WORD on);
                             /* seg47:0x1aa7 (FUN_1170_1aa7) */
extern void       far ScriptWinShow(void far *w, WORD mode);
                             /* seg50:0x0e6e (FUN_1188_0e6e cell) */
extern void       far MenuPing44(void far *h);
                             /* seg44:0x0d01 via the [0x4f50] pair */

#define StagePtr (*(void far * near *)0x2c8c)
#define ScriptW  (*(void far * near *)0x4f4c)
#define MenuHnd  (*(void far * near *)0x4f50)

void far LoopSet(WORD on)
{
    if (StagePtr != (void far *)0L)     /* 0x015dd */
        StageLoop(StagePtr, 1);         /* 0x015ef */
    ScriptWinShow(ScriptW, 1);          /* 0x015f7 */
}

void far LoopReset(void)
{
    if (StagePtr != (void far *)0L)
        StageLoop(StagePtr, 0);         /* 0x01630 */
    ScriptWinShow(ScriptW, 1);          /* 0x01638 */
}

void far MenuPing2(void)
{
    MenuPing44(MenuHnd);                /* 0x01667 */
}
