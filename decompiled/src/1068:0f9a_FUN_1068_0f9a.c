/* Function: FUN_1068_0f9a at 1068:0f9a */

void __cdecl16far FUN_1068_0f9a(undefined4 param_1,undefined4 param_2)

{
  long *plVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int unaff_BP;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  *(undefined4 *)(iVar3 + 8) = *(undefined4 *)(iVar2 + 8);
  *(undefined4 *)(iVar3 + 0xc) = param_1;
  if (*(long *)(iVar2 + 0x10) != 0) {
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x10) >> 0x10);
    iVar4 = (int)*(undefined4 *)(iVar2 + 0x10);
    *(undefined2 *)(iVar4 + 0xe) = uVar6;
    *(int *)(iVar4 + 0xc) = iVar3;
    *(undefined4 *)(iVar3 + 0x10) = *(undefined4 *)(iVar2 + 0x10);
  }
  FUN_1068_17b8(*(undefined2 *)(iVar2 + 8),*(undefined2 *)(iVar2 + 10),
                *(long *)((int)*(undefined4 *)(iVar2 + 8) + 0x1d) + *(long *)(iVar3 + 0x1d));
  FUN_1068_1818(*(undefined2 *)(iVar2 + 8),*(undefined2 *)(iVar2 + 10),
                *(long *)((int)*(undefined4 *)(iVar2 + 8) + 0x21) + *(long *)(iVar3 + 0x21));
  *(undefined4 *)(iVar2 + 0x10) = param_2;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 8) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar2 + 8);
  plVar1 = (long *)(iVar3 + 0x19);
  *plVar1 = *plVar1 + 1;
  if (3 < *(long *)(iVar3 + 0x19)) {
    FUN_1068_0290(*(undefined2 *)(iVar2 + 8),*(undefined2 *)(iVar2 + 10));
  }
  return;
}


