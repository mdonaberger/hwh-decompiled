/* Function: FUN_1080_0856 at 1080:0856 */

void __cdecl16far FUN_1080_0856(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = FUN_1000_15dc((int)param_1,param_1._2_2_);
  iVar2 = FUN_1000_15dc(param_2,param_3);
  if (8 < iVar1 + iVar2) {
    *(undefined1 *)((int)param_1 + (8 - iVar2)) = 0;
  }
  FUN_1000_14b6((int)param_1,param_1._2_2_,param_2,param_3);
  return;
}


