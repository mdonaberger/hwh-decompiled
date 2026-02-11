/* Function: FUN_1030_08a7 at 1030:08a7 */

void __cdecl16far FUN_1030_08a7(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_1030_0000((int)param_1,param_1._2_2_);
  if (*(long *)((int)param_1 + 8) != 0) {
    uVar1 = *(undefined2 *)((int)param_1 + 0xc);
    uVar3 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 8) >> 0x10);
    iVar2 = (int)*(undefined4 *)((int)param_1 + 8);
    *(undefined2 *)(iVar2 + 0xe) = *(undefined2 *)((int)param_1 + 0xe);
    *(undefined2 *)(iVar2 + 0xc) = uVar1;
  }
  if (*(long *)((int)param_1 + 0xc) != 0) {
    uVar1 = *(undefined2 *)((int)param_1 + 8);
    uVar3 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 0xc) >> 0x10);
    iVar2 = (int)*(undefined4 *)((int)param_1 + 0xc);
    *(undefined2 *)(iVar2 + 10) = *(undefined2 *)((int)param_1 + 10);
    *(undefined2 *)(iVar2 + 8) = uVar1;
  }
  *(undefined4 *)((int)param_1 + 0xc) = 0;
  *(undefined4 *)((int)param_1 + 8) = 0;
  return;
}


