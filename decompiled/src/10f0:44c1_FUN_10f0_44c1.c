/* Function: FUN_10f0_44c1 at 10f0:44c1 */

void __cdecl16far FUN_10f0_44c1(undefined2 *param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined4 in_stack_00000018;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  if (*(long *)(puVar1 + 0x12) != 0) {
    FUN_1000_4831(in_stack_00000018);
    FUN_1000_4831();
    FUN_1080_06b7(puVar1[0x12],puVar1[0x13],*param_1);
  }
  return;
}


