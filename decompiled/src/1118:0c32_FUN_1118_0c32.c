/* Function: FUN_1118_0c32 at 1118:0c32 */

void __cdecl16far
FUN_1118_0c32(undefined2 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  puVar1[1] = param_2;
  puVar1[3] = param_4;
  *param_1 = param_3;
  puVar1[2] = param_5;
  return;
}


