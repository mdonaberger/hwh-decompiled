/* Function: FUN_10e0_0938 at 10e0:0938 */

void __cdecl16far FUN_10e0_0938(void)

{
  int unaff_BP;
  int iVar1;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_10e0_05d6(0);
  *(undefined2 *)0x203a = 0;
  FUN_10e0_0814();
  if (*(long *)0x203c != 0) {
    FUN_1120_0833(*(undefined2 *)0x203c,*(undefined2 *)0x203e);
  }
  *(undefined4 *)0x203c = 0;
  if (*(int *)0x2032 != 0 || *(int *)0x2034 != 0) {
    for (iVar1 = 0; iVar1 < 6; iVar1 = iVar1 + 1) {
      FUN_1120_0833(*(undefined2 *)(iVar1 * 4 + 0x772c),*(undefined2 *)(iVar1 * 4 + 0x772e));
      *(undefined2 *)(iVar1 * 4 + 0x772e) = 0;
      *(undefined2 *)(iVar1 * 4 + 0x772c) = 0;
    }
  }
  return;
}


