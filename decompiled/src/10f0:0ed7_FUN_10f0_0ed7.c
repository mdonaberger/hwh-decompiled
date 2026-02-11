/* Function: FUN_10f0_0ed7 at 10f0:0ed7 */

void __cdecl16far FUN_10f0_0ed7(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 *puVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  puVar1 = (undefined4 *)*(undefined4 *)(iVar2 + 0x40);
  FUN_1038_022a();
  FUN_10f0_0dda(iVar2,uVar3,param_2,param_3,
                (long)*(int *)(iVar2 + 0x50) * (long)*(int *)((int)*puVar1 + 4));
  return;
}


