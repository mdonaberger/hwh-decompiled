/* Function: FUN_1120_0752 at 1120:0752 */

undefined2 __cdecl16far FUN_1120_0752(long *param_1)

{
  char cVar1;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  cVar1 = FUN_1120_070f((long *)param_1,param_1._2_2_);
  if (cVar1 != '\0') {
    if (*param_1 == -1) {
      FUN_1120_0269(0xff91);
    }
    else {
      if (*param_1 != 0) {
        return 1;
      }
      FUN_1120_0269(0xff93);
    }
  }
  return 0;
}


