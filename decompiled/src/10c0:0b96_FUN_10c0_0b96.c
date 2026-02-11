/* Function: FUN_10c0_0b96 at 10c0:0b96 */

int __cdecl16far
FUN_10c0_0b96(undefined2 param_1,undefined2 param_2,int param_3,long param_4,undefined4 param_5)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  int unaff_BP;
  long lVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = FUN_10c0_0afc(param_1,param_2,(undefined2)param_4,param_4._2_2_,param_5);
  if (iVar1 == 0) {
    uVar4 = 0x1dc9;
    uVar2 = FUN_1000_12cc((undefined2)param_4,param_4._2_2_,0x1dc9);
    iVar1 = -0x27;
    lVar3 = CONCAT22(in_DX,uVar2);
    while (lVar3 != 0) {
      if (param_3 == 1) {
        if (lVar3 != param_4) {
          iVar1 = FUN_1000_15dc((int)lVar3);
          FUN_1120_103c(iVar1 + 1,0,(undefined2)param_4,param_4._2_2_);
        }
        return 0;
      }
      uVar2 = FUN_1000_12cc(0,uVar4);
      param_3 = param_3 + -1;
      lVar3 = CONCAT22(in_DX,uVar2);
    }
  }
  return iVar1;
}


