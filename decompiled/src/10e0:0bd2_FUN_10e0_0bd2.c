/* Function: FUN_10e0_0bd2 at 10e0:0bd2 */

void __cdecl16far FUN_10e0_0bd2(void)

{
  int unaff_BP;
  undefined2 unaff_SI;
  int iVar1;
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  undefined4 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = CONCAT22(unaff_SI,unaff_DI);
  if (*(char *)0x2044 == '\0') {
    *(undefined1 *)0x2044 = 1;
    TIMEGETTIME();
    FUN_10e0_0a76(uVar2);
    if (*(int *)0x2022 == 0) {
      *(undefined4 *)0x2040 = 0x11e00c0c;
      FUN_10e0_0bb5();
      if (*(int *)0x2046 == 0) {
        for (iVar1 = 0; iVar1 < 0x1e; iVar1 = iVar1 + 1) {
          if (CONCAT22(*(undefined2 *)(iVar1 * 8 + 0x7746),*(undefined2 *)(iVar1 * 8 + 0x7744)) != 0
             ) {
            *(undefined2 *)(iVar1 * 8 + 0x7746) = 0;
            *(undefined2 *)(iVar1 * 8 + 0x7744) = 0;
            *(undefined2 *)(iVar1 * 8 + 0x7748) = 0;
            *(undefined2 *)0x2046 = 1;
            FUN_1038_0035();
            *(undefined2 *)0x2046 = 0;
          }
        }
      }
      else {
        FUN_1050_19ba((char *)s_inCallBack_1150_2280);
      }
    }
    *(undefined1 *)0x2044 = 0;
  }
  return;
}


