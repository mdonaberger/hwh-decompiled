/* Function: FUN_10e0_0db1 at 10e0:0db1 */

void __cdecl16far FUN_10e0_0db1(long param_1)

{
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 == 0) {
    for (param_1 = 1; param_1 < 5; param_1 = param_1 + 1) {
      FUN_10e0_0d68(param_1);
    }
  }
  else {
    FUN_10e0_0d68(param_1);
  }
  FUN_10e0_19aa();
  return;
}


