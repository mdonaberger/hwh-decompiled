/* Function: FUN_1000_4a8f at 1000:4a8f */

/* WARNING: Unable to track spacebase fully for stack */

void FUN_1000_4a8f(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  iVar1 = *(int *)(iVar2 + 0x14);
  if (*(int *)0x14 != iVar1) {
    FUN_1138_1a93(iVar1,0);
    iVar1 = *(int *)(iVar2 + 0x14);
    *(int *)0x14 = iVar1;
  }
  iVar1 = FUN_1138_35cc(iVar1);
  if (iVar1 != -1) {
    if (iVar1 != *(int *)(iVar2 + 0x16)) {
      FUN_1138_273b(uVar3,*(undefined2 *)(iVar2 + 0x16));
    }
  }
  THROW();
  return;
}


