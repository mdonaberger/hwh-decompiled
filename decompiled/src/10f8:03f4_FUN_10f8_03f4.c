/* Function: FUN_10f8_03f4 at 10f8:03f4 */

uint __cdecl16far
FUN_10f8_03f4(int *param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  uint uVar3;
  long lVar4;
  uint uVar6;
  undefined2 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = *(int *)((int)*(undefined4 *)param_1 + 6) + 1;
  lVar4 = 0;
  uVar6 = 0xffff;
  if (0xff < iVar1) {
    iVar1 = 0xff;
  }
  for (uVar3 = 1; (int)uVar3 < iVar1; uVar3 = uVar3 + 1) {
    if (*(byte *)((int)param_4 + uVar3) == uVar3) {
      uVar5 = (undefined2)((ulong)lVar4 >> 0x10);
      lVar4 = CONCAT22(uVar5,param_3);
      iVar2 = FUN_10f8_0371(*param_1 + uVar3 * 8 + 10,((int *)param_1)[1],param_2,param_3,uVar5);
      if (iVar2 < lVar4) {
        lVar4 = (long)iVar2;
        uVar6 = uVar3;
      }
    }
  }
  return uVar6;
}


