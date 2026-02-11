/* Function: FUN_1088_12f7 at 1088:12f7 */

void __cdecl16far FUN_1088_12f7(undefined4 param_1,long param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(undefined1 *)(iVar2 + 5) = 0;
  *(undefined4 *)(iVar2 + 6) = 0;
  *(undefined4 *)(iVar2 + 10) = 0;
  *(undefined2 *)(iVar2 + 0xe) = param_3;
  *(long *)(iVar2 + 0x10) = param_2;
  if (param_2 != 0) {
    FUN_1128_0fbb((undefined2)param_2,param_2._2_2_,param_1);
  }
  FUN_1088_148b((undefined2)param_2,param_2._2_2_);
  if (param_2 != 0) {
    uVar1 = FUN_1098_0ae1((undefined2)param_2,param_2._2_2_);
    *(undefined2 *)(iVar2 + 0x16) = in_DX;
    *(undefined2 *)(iVar2 + 0x14) = uVar1;
  }
  return;
}


