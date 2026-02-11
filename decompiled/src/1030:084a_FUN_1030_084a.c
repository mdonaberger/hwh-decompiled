/* Function: FUN_1030_084a at 1030:084a */

void __cdecl16far FUN_1030_084a(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int unaff_BP;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  *(undefined4 *)(iVar2 + 8) = *(undefined4 *)(iVar1 + 8);
  if (*(long *)(iVar1 + 8) != 0) {
    uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar1 + 8) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar1 + 8);
    *(undefined2 *)(iVar3 + 0xe) = uVar5;
    *(int *)(iVar3 + 0xc) = iVar2;
  }
  *(undefined4 *)(iVar2 + 0xc) = param_1;
  *(undefined4 *)(iVar1 + 8) = param_2;
  return;
}


