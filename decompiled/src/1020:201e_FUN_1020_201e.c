/* Function: FUN_1020_201e at 1020:201e */

void __cdecl16far FUN_1020_201e(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  FUN_1120_0ddd(*(undefined2 *)(iVar1 + 0x20),*(undefined2 *)(iVar1 + 0x22));
  *(undefined4 *)(iVar1 + 0x20) = 0;
  *(undefined4 *)(iVar1 + 8) = 0x6d696e61;
  FUN_1120_0833(iVar1,uVar2);
  return;
}


