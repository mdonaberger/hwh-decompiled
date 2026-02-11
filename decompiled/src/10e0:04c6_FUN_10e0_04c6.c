/* Function: FUN_10e0_04c6 at 10e0:04c6 */

undefined2 __cdecl16far FUN_10e0_04c6(undefined2 param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined2 in_DX;
  int unaff_BP;
  long lVar2;
  undefined4 uVar3;
  int *piVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = 0x100004e9;
  puVar1 = (undefined2 *)FUN_10a8_03dd(0x54);
  if ((undefined2 *)CONCAT22(in_DX,puVar1) == (undefined2 *)0x0) {
    return 0;
  }
  lVar2 = 0;
  FUN_10a0_1c3d(param_1,param_2,0,*(undefined2 *)CONCAT22(in_DX,puVar1),puVar1[1],uVar3);
  uVar3 = 0;
  if (lVar2 != 0) {
    piVar4 = (int *)0x1;
    uVar3 = 0x10a0053b;
    FUN_10c8_022d((int)lVar2,(int)((ulong)lVar2 >> 0x10));
    if ((*piVar4 != 1) && (*piVar4 != 2)) {
      FUN_1120_0ddd((int)uVar3,(int)((ulong)uVar3 >> 0x10));
      return 0;
    }
  }
  return (int)uVar3;
}


