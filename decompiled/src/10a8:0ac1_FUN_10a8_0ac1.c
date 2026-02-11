/* Function: FUN_10a8_0ac1 at 10a8:0ac1 */

undefined2 __cdecl16far FUN_10a8_0ac1(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 uVar2;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = FUN_10a8_0a95(param_1,param_2,param_3);
  if (iVar1 == 0) {
    uVar2 = 0;
  }
  else {
    uVar2 = GETMENUITEMCOUNT(0x1000,iVar1);
  }
  return uVar2;
}


