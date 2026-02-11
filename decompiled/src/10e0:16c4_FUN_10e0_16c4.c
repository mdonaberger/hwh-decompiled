/* Function: FUN_10e0_16c4 at 10e0:16c4 */

undefined2 __cdecl16far FUN_10e0_16c4(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = FUN_10e0_04c6(*(undefined2 *)(iVar2 + 0xc));
  if (CONCAT22(in_DX,uVar1) == 0) {
    FUN_1120_0833(iVar2,uVar3);
    *(undefined2 *)0x2026 = 0x44d;
    return 0;
  }
  uVar1 = FUN_10e0_12f2(iVar2,uVar3);
  return uVar1;
}


