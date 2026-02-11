/* Function: FUN_1068_1180 at 1068:1180 */

void __cdecl16far FUN_1068_1180(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int unaff_BP;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  *(undefined4 *)(iVar1 + 8) = param_1;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(undefined4 *)(iVar1 + 0x10) = *(undefined4 *)(iVar2 + 0x14);
  if (*(long *)(iVar2 + 0x14) != 0) {
    uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x14) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar2 + 0x14);
    *(undefined2 *)(iVar3 + 0xe) = uVar4;
    *(int *)(iVar3 + 0xc) = iVar1;
  }
  *(undefined4 *)(iVar2 + 0x14) = param_2;
  FUN_1068_17b8(iVar2,uVar5,*(long *)(iVar2 + 0x1d) + *(long *)(iVar1 + 0x1d));
  FUN_1068_1818(iVar2,uVar5,*(long *)(iVar2 + 0x21) + *(long *)(iVar1 + 0x21));
  *(long *)(iVar2 + 0x19) = *(long *)(iVar2 + 0x19) + 1;
  if (3 < *(long *)(iVar2 + 0x19)) {
    FUN_1068_0290(iVar2,uVar5);
  }
  return;
}


