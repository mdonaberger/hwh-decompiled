/* Function: FUN_1098_0be7 at 1098:0be7 */

void __cdecl16far FUN_1098_0be7(long param_1)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 != 0) {
    FUN_1098_090d((undefined2)param_1,param_1._2_2_);
    FUN_1098_00e1((undefined2)param_1,param_1._2_2_);
    FUN_1120_0833((undefined2)param_1,param_1._2_2_);
    if (param_1 == *(long *)0x1498) {
      *(undefined4 *)0x1498 = 0;
    }
  }
  return;
}


