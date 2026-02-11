/* Function: FUN_1060_67a1 at 1060:67a1 */

void __cdecl16far FUN_1060_67a1(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) != -1) {
    FUN_10f0_24b9(*(undefined2 *)(iVar1 + 4),param_2,param_3);
  }
  *(undefined1 *)(iVar1 + 0x7e) = 0;
  return;
}


