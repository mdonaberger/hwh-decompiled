/* Function: FUN_10f0_3524 at 10f0:3524 */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl16far FUN_10f0_3524(undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_1138_0000();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(long *)(iVar2 + 0x40) != 0) {
    if (*(long *)(iVar2 + 0x40) != 0) {
      uVar1 = FUN_1138_030b(0);
      *(long *)0x10 = *(long *)0x10 + (ulong)uVar1;
      (*(code *)*(undefined2 *)_DAT_0003_0003)
                ((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,3);
    }
    *(undefined4 *)(iVar2 + 0x40) = 0;
  }
  *(undefined2 *)0x14 = local_26;
  return;
}


