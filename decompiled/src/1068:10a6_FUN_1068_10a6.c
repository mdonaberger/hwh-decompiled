/* Function: FUN_1068_10a6 at 1068:10a6 */

int __cdecl16far FUN_1068_10a6(undefined4 param_1)

{
  int iVar1;
  int in_DX;
  int iVar2;
  int iVar3;
  int unaff_BP;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined4 local_2a;
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_1138_0000();
  iVar1 = FUN_1000_415e(0x47);
  if (iVar1 != 0 || in_DX != 0) {
    FUN_1068_0000();
    *(long *)0x10 = *(long *)0x10 + -2;
  }
  local_2a = CONCAT22(in_DX,iVar1);
  *(undefined4 *)(iVar1 + 8) = param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(undefined4 *)(iVar1 + 0x10) = *(undefined4 *)(iVar2 + 0x14);
  if (*(long *)(iVar2 + 0x14) != 0) {
    uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x14) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar2 + 0x14);
    *(int *)(iVar3 + 0xe) = in_DX;
    *(int *)(iVar3 + 0xc) = iVar1;
  }
  *(undefined4 *)(iVar2 + 0x14) = local_2a;
  *(long *)(iVar2 + 0x19) = *(long *)(iVar2 + 0x19) + 1;
  if (3 < *(long *)(iVar2 + 0x19)) {
    FUN_1068_0290(iVar2,uVar4);
  }
  *(undefined2 *)0x14 = local_26;
  return iVar1;
}


