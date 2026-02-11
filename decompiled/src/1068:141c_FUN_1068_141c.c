/* Function: FUN_1068_141c at 1068:141c */

undefined2 __cdecl16far FUN_1068_141c(long param_1)

{
  uint uVar1;
  long lVar2;
  int iVar3;
  int unaff_BP;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined4 local_c;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(long *)(iVar3 + 8) == 0) {
    lVar2 = 0;
  }
  else {
    uVar1 = FUN_1068_141c(*(undefined2 *)(iVar3 + 8),*(undefined2 *)(iVar3 + 10));
    lVar2 = (ulong)uVar1 + *(long *)((int)*(undefined4 *)(iVar3 + 8) + 0x25);
  }
  uVar5 = (undefined2)lVar2;
  if (*(long *)(iVar3 + 8) != 0) {
    uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 8) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar3 + 8);
    for (local_c = CONCAT22(*(undefined2 *)(iVar3 + 0x16),*(undefined2 *)(iVar3 + 0x14));
        uVar5 = (undefined2)lVar2, local_c != param_1; local_c = *(long *)((int)local_c + 0x10)) {
      uVar4 = (undefined2)((ulong)local_c >> 0x10);
      lVar2 = lVar2 + *(long *)((int)local_c + 0x21);
    }
  }
  return uVar5;
}


