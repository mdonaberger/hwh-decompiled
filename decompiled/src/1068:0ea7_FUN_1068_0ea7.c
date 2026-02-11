/* Function: FUN_1068_0ea7 at 1068:0ea7 */

int __cdecl16far FUN_1068_0ea7(undefined4 param_1)

{
  long *plVar1;
  int iVar2;
  int in_DX;
  int iVar3;
  int iVar4;
  int unaff_BP;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined4 local_2a;
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_1138_0000();
  iVar2 = FUN_1000_415e(0x47);
  if (iVar2 != 0 || in_DX != 0) {
    FUN_1068_0000();
    *(long *)0x10 = *(long *)0x10 + -2;
  }
  local_2a = CONCAT22(in_DX,iVar2);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  *(undefined4 *)(iVar2 + 8) = *(undefined4 *)(iVar3 + 8);
  *(undefined4 *)(iVar2 + 0xc) = param_1;
  if (*(long *)(iVar3 + 0x10) != 0) {
    uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x10) >> 0x10);
    iVar4 = (int)*(undefined4 *)(iVar3 + 0x10);
    *(int *)(iVar4 + 0xe) = in_DX;
    *(int *)(iVar4 + 0xc) = iVar2;
    *(undefined4 *)(iVar2 + 0x10) = *(undefined4 *)(iVar3 + 0x10);
  }
  *(undefined4 *)(iVar3 + 0x10) = local_2a;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 8) >> 0x10);
  iVar4 = (int)*(undefined4 *)(iVar3 + 8);
  plVar1 = (long *)(iVar4 + 0x19);
  *plVar1 = *plVar1 + 1;
  if (3 < *(long *)(iVar4 + 0x19)) {
    FUN_1068_0290(*(undefined2 *)(iVar3 + 8),*(undefined2 *)(iVar3 + 10));
  }
  *(undefined2 *)0x14 = local_26;
  return iVar2;
}


