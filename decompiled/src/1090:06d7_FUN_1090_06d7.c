/* Function: FUN_1090_06d7 at 1090:06d7 */

void __cdecl16far
FUN_1090_06d7(int param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4,int param_5)

{
  int unaff_BP;
  int iVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  for (iVar1 = 0; iVar1 < param_5; iVar1 = iVar1 + 1) {
    if (*(char *)((int)param_4 + iVar1) == -6) {
      param_1 = FUN_1098_2d2b(param_1,param_2,(int)param_3,param_3._2_2_,(int)param_4,param_4._2_2_,
                              iVar1);
      param_4 = CONCAT22(param_4._2_2_,(int)param_4 + iVar1 + 1);
      param_5 = param_5 - (iVar1 + 1);
      iVar1 = 0;
      param_1 = param_1 + *(int *)((int)param_3 + 0x16);
    }
  }
  if ((0 < param_5) && (*(char *)((int)param_4 + param_5 + -1) == '\r')) {
    param_5 = param_5 + -1;
  }
  FUN_1098_2d2b(param_1,param_2,(int)param_3,param_3._2_2_,(int)param_4,param_4._2_2_,param_5);
  return;
}


