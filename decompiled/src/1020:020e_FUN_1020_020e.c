/* Function: FUN_1020_020e at 1020:020e */

void __cdecl16far FUN_1020_020e(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  FUN_10f0_3e52(*param_1,puVar1[1],*(undefined4 *)(puVar1 + 2),param_2,param_3);
  if (*(char *)(puVar1 + 4) != '\0') {
    FUN_1118_0de0(param_2,param_3,(int)puVar1 + 9,uVar2,param_2,param_3);
  }
  return;
}


