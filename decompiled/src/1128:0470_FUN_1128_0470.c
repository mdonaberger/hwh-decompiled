/* Function: FUN_1128_0470 at 1128:0470 */

void __cdecl16far FUN_1128_0470(int *param_1,undefined2 param_2,undefined2 param_3)

{
  int unaff_BP;
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (**(int **)param_1 == 0x7fff) {
    uVar1 = *(undefined2 *)((int)*(undefined4 *)param_1 + 10);
    OFFSETRGN(0x1000,param_3,param_2);
    FUN_1118_0cfe(*param_1 + 2,((int *)param_1)[1],param_2,param_3,uVar1);
  }
  else {
    FUN_10d0_0772((int *)param_1,param_1._2_2_,param_2,param_3);
  }
  return;
}


