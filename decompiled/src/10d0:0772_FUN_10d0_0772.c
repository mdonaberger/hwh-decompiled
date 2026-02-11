/* Function: FUN_10d0_0772 at 10d0:0772 */

void __cdecl16far FUN_10d0_0772(int *param_1,int param_2,int param_3)

{
  int *piVar1;
  undefined2 in_DX;
  int unaff_BP;
  int *piVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  piVar1 = (int *)FUN_10d0_0f03((int *)param_1,param_1._2_2_);
  piVar2 = (int *)CONCAT22(in_DX,piVar1);
  if (piVar2 != (int *)0x0) {
    for (; *piVar2 != 0x7fff; piVar2 = (int *)CONCAT22(uVar3,(int *)piVar2 + 1)) {
      *piVar2 = *piVar2 + param_3;
      piVar2 = (int *)CONCAT22((int)((ulong)piVar2 >> 0x10),(int *)piVar2 + 1);
      while( true ) {
        uVar3 = (undefined2)((ulong)piVar2 >> 0x10);
        if (*piVar2 == 0x7fff) break;
        *piVar2 = *piVar2 + param_2;
        piVar2 = (int *)CONCAT22(uVar3,(int *)piVar2 + 1);
      }
    }
    FUN_10d0_101a((int *)param_1,param_1._2_2_);
  }
  FUN_1118_0cfe(*param_1 + 2,((int *)param_1)[1],param_2,param_3);
  return;
}


