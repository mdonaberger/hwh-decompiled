/* Function: FUN_1128_0dcf at 1128:0dcf */

void __cdecl16far FUN_1128_0dcf(long param_1,int param_2)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 != 0) {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    *(undefined2 *)(iVar1 + 5) = 0;
    uVar3 = (undefined2)((ulong)*(long *)(iVar1 + 7) >> 0x10);
    if (*(long *)(iVar1 + 7) != 0) {
      *(undefined4 *)(iVar1 + 7) = 0;
      FUN_1098_0c5b(uVar3);
      FUN_1098_0be7(uVar3);
    }
    FUN_1120_0833(iVar1,uVar2);
  }
  if (param_2 != 0) {
    FUN_1128_0f1d(param_2,0,0);
    DESTROYWINDOW((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10,param_2);
  }
  return;
}


