/* Function: FUN_1120_19ae at 1120:19ae */

void __cdecl16far
FUN_1120_19ae(undefined2 param_1,undefined2 param_2,undefined4 param_3,int param_4,uint param_5)

{
  uint uVar1;
  int unaff_BP;
  int iVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = param_5;
  FUN_1098_04e1(param_3);
  for (iVar2 = 0; iVar2 < param_4; iVar2 = iVar2 + 1) {
    FUN_1120_17a7(&param_1);
    param_3 = CONCAT22((int)((ulong)param_3 >> 0x10) +
                       (((int)uVar1 >> 0xf) + (uint)CARRY2((uint)param_3,uVar1)) * 0x100,
                       (uint)param_3 + uVar1);
  }
  return;
}


