/* Function: FUN_1070_0c8a at 1070:0c8a */

void __cdecl16far FUN_1070_0c8a(undefined4 *param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 != (undefined4 *)0x0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x10);
    (*(code *)*puVar1)(0x1000,(undefined4 *)param_1,param_1._2_2_,param_2);
  }
  return;
}


