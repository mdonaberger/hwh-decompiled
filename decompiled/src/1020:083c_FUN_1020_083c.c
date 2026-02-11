/* Function: FUN_1020_083c at 1020:083c */

void __cdecl16far FUN_1020_083c(undefined4 param_1,int param_2,int param_3,int param_4)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (((*(int *)*(undefined4 *)(iVar2 + 0x14) != param_2) || (*(int *)(iVar2 + 0x1a) != param_3)) ||
     (*(int *)(iVar2 + 0x18) != param_4)) {
    FUN_1020_0779(iVar2,uVar3);
    uVar1 = FUN_10f0_2a0f(param_2);
    *(undefined2 *)(iVar2 + 0x16) = in_DX;
    *(undefined2 *)(iVar2 + 0x14) = uVar1;
    *(int *)(iVar2 + 0x1a) = param_3;
    *(int *)(iVar2 + 0x18) = param_4;
  }
  return;
}


