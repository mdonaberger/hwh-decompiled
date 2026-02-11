/* Function: FUN_1000_4e0c at 1000:4e0c */

void __cdecl16far
FUN_1000_4e0c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 in_DX;
  
  iVar1 = FUN_1000_360b(param_1,param_2,(char *)s_Attempted_to_remove_current_dire_1150_4931 + 0x13,
                        0x180);
  if (iVar1 != -1) {
    uVar2 = FUN_1000_4daa();
    FUN_1000_1f04(iVar1,0,0,2);
    uVar3 = FUN_1000_15dc(uVar2,in_DX);
    FUN_1000_3808(iVar1,uVar2,in_DX,uVar3);
    uVar2 = FUN_1000_15dc(param_3,param_4);
    FUN_1000_3808(iVar1,param_3,param_4,uVar2);
    FUN_1000_3808(iVar1,0x4deb,(char *)s_AnimateIdle_____a_>things__1150_114b + 5,1);
    FUN_1000_359e(iVar1);
  }
  return;
}


