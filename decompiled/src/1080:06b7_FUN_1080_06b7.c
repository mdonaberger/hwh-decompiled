/* Function: FUN_1080_06b7 at 1080:06b7 */

void __cdecl16far FUN_1080_06b7(code *param_1,undefined2 param_2)

{
  int unaff_BP;
  undefined2 unaff_SS;
  undefined4 in_stack_0000001a;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 != (code *)0x0) {
    FUN_1000_4831(in_stack_0000001a);
    FUN_1000_4831();
    (*(code *)param_1)(0x1000,param_2);
  }
  return;
}


