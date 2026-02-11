/* Function: FUN_1030_1e95 at 1030:1e95 */

void __cdecl16far
FUN_1030_1e95(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(long *)(iVar1 + 0x44) != 0) {
    FUN_1030_1ee7(iVar1,uVar2);
  }
  *(undefined4 *)(iVar1 + 0x44) = param_2;
  *(undefined4 *)(iVar1 + 0x48) = param_3;
  *(undefined4 *)(iVar1 + 0x4c) = param_4;
  return;
}


