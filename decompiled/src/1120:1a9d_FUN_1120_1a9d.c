/* Function: FUN_1120_1a9d at 1120:1a9d */

void __cdecl16far FUN_1120_1a9d(undefined2 *param_1,undefined1 param_2,undefined1 *param_3)

{
  undefined1 *puVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  *param_3 = (char)((uint)*param_1 >> 8);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  puVar1 = (undefined1 *)param_3;
  puVar1[1] = (char)((uint)((undefined2 *)param_1)[1] >> 8);
  puVar1[2] = (char)((uint)((undefined2 *)param_1)[2] >> 8);
  puVar1[3] = param_2;
  return;
}


