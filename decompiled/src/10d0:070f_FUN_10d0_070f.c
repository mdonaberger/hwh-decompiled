/* Function: FUN_10d0_070f at 10d0:070f */

void __cdecl16far FUN_10d0_070f(undefined4 *param_1,undefined2 *param_2)

{
  int iVar1;
  int unaff_BP;
  undefined4 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_1120_0e6c((undefined2 *)param_2,param_2._2_2_,(long)*(int *)*param_1);
  uVar2 = 0x11200747;
  iVar1 = FUN_1120_029c();
  if (iVar1 == 0) {
    FUN_1120_103c(*(undefined2 *)param_1,*(undefined2 *)((int)(undefined4 *)param_1 + 2),*param_2,
                  ((undefined2 *)param_2)[1],uVar2);
  }
  return;
}


