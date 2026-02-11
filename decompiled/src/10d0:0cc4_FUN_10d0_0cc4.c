/* Function: FUN_10d0_0cc4 at 10d0:0cc4 */

void __cdecl16far FUN_10d0_0cc4(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 0x10) != 0x7fff) {
    if ((*(int *)(iVar1 + 0xc) + 2U < (uint)param_2) &&
       (uVar3 = (undefined2)((ulong)param_2 >> 0x10), *(int *)((uint)param_2 - 2) == 0x7fff)) {
      FUN_10d0_0843(iVar1,uVar2,*(undefined2 *)*(undefined4 *)(iVar1 + 0xc),
                    *(undefined2 *)(iVar1 + 0x10));
      FUN_10d0_08d2(iVar1,uVar2,*(undefined2 *)((uint)param_2 - 4));
      *(undefined4 *)(iVar1 + 0xc) = param_2;
    }
    else {
      *(int *)(iVar1 + 0xc) = *(int *)(iVar1 + 0xc) + -2;
    }
    *(undefined2 *)(iVar1 + 0x10) = 0x7fff;
  }
  return;
}


