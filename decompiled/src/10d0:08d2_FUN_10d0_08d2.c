/* Function: FUN_10d0_08d2 at 10d0:08d2 */

void __cdecl16far FUN_10d0_08d2(undefined4 param_1,int param_2)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (param_2 < *(int *)(iVar1 + 0x15)) {
    *(int *)(iVar1 + 0x15) = param_2;
  }
  if (*(int *)(iVar1 + 0x19) < param_2) {
    *(int *)(iVar1 + 0x19) = param_2;
  }
  return;
}


