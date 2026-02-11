/* Function: FUN_1098_0646 at 1098:0646 */

undefined2 __cdecl16far FUN_1098_0646(undefined4 param_1,long param_2)

{
  char cVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = 0;
  if (param_2 != 0) {
    FUN_10a8_06c8(&param_2);
  }
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(long *)(iVar2 + 6) != 0) {
    FUN_1120_162f(*(undefined2 *)(iVar2 + 6),*(undefined2 *)(iVar2 + 8));
  }
  *(long *)(iVar2 + 6) = param_2;
  if (param_2 != 0) {
    cVar1 = FUN_1098_015b((undefined2)param_2,(int)((ulong)param_2 >> 0x10));
    if (cVar1 != '\0') {
      FUN_10f8_0695((undefined2)param_2,param_2._2_2_,0x6358);
    }
    uVar3 = FUN_1120_1f68((undefined2)param_2,param_2._2_2_,1,0);
  }
  FUN_1098_055f(iVar2,uVar4,uVar3);
  return (undefined2)param_2;
}


