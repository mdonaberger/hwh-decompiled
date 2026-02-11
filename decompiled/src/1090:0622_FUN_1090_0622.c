/* Function: FUN_1090_0622 at 1090:0622 */

void __cdecl16far FUN_1090_0622(undefined4 param_1,undefined4 param_2,long param_3,int *param_4)

{
  int unaff_BP;
  int iVar1;
  int iVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar2 = 0;
  for (iVar1 = 0; iVar1 < param_3; iVar1 = iVar1 + 1) {
    if (*(char *)((int)param_2 + iVar1) == -6) {
      FUN_1098_2b8f((int)param_1,param_1._2_2_,(int)param_2,param_2._2_2_,(long)iVar1,(int *)param_4
                    ,param_4._2_2_);
      param_2 = CONCAT22(param_2._2_2_,(int)param_2 + iVar1 + 1);
      param_3 = param_3 - (iVar1 + 1);
      iVar1 = 0;
      iVar2 = iVar2 + *param_4 + *(int *)((int)param_1 + 0x16);
    }
  }
  if ((0 < param_3) && (*(char *)((int)param_3 + (int)param_2 + -1) == '\r')) {
    param_3 = param_3 + -1;
  }
  FUN_1098_2b8f((int)param_1,param_1._2_2_,(int)param_2,param_2._2_2_,param_3,(int *)param_4,
                param_4._2_2_);
  *param_4 = *param_4 + iVar2;
  return;
}


