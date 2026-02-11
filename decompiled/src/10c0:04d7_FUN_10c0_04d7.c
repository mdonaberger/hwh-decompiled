/* Function: FUN_10c0_04d7 at 10c0:04d7 */

void __cdecl16far FUN_10c0_04d7(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 0x119) != 0) {
    DESTROYWINDOW(0x1000,*(undefined2 *)(iVar1 + 0x119));
  }
  FUN_1120_0833(iVar1,uVar2);
  return;
}


