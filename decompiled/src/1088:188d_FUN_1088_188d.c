/* Function: FUN_1088_188d at 1088:188d */

void __cdecl16far
FUN_1088_188d(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_1088_12f7((int)param_1,param_1._2_2_,param_2,param_3,param_4);
  uVar1 = FUN_1120_153d(param_5,param_6);
  *(undefined2 *)((int)param_1 + 0xc) = in_DX;
  *(undefined2 *)((int)param_1 + 10) = uVar1;
  FUN_1128_0ffa(*(undefined2 *)((int)param_1 + 0x10),*(undefined2 *)((int)param_1 + 0x12),param_5,
                param_6);
  return;
}


