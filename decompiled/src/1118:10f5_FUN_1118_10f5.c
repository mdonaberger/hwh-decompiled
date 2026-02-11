/* Function: FUN_1118_10f5 at 1118:10f5 */

void __cdecl16far FUN_1118_10f5(undefined2 *param_1,undefined2 *param_2,undefined2 *param_3)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  undefined2 *puVar4;
  int unaff_BP;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  puVar2 = (undefined2 *)param_3;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  puVar3 = (undefined2 *)param_2;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined2 *)param_1;
  uVar1 = FUN_1118_101f(puVar4[1],puVar3[1],puVar3[3],puVar2[1],puVar2[3]);
  puVar4[1] = uVar1;
  uVar1 = FUN_1118_101f(puVar4[3],puVar3[1],puVar3[3],puVar2[1],puVar2[3]);
  puVar4[3] = uVar1;
  uVar1 = FUN_1118_101f(*param_1,*param_2,puVar3[2],*param_3,puVar2[2]);
  *param_1 = uVar1;
  uVar1 = FUN_1118_101f(puVar4[2],*param_2,puVar3[2],*param_3,puVar2[2]);
  puVar4[2] = uVar1;
  return;
}


