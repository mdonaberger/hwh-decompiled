/* Function: FUN_10d0_0f03 at 10d0:0f03 */

int __cdecl16far FUN_10d0_0f03(int *param_1)

{
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((param_1 != (int *)0x0) && (10 < **(int **)param_1)) {
    FUN_1120_0ffb((int *)param_1,param_1._2_2_);
    return *param_1 + 10;
  }
  return 0;
}


