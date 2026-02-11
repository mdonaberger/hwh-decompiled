/* Function: FUN_10a8_07c4 at 10a8:07c4 */

void __cdecl16far FUN_10a8_07c4(undefined2 param_1,undefined2 param_2,int param_3)

{
  int iVar1;
  int unaff_BP;
  int iVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = FUN_10a8_0ac1(param_1,param_2,param_3);
  for (iVar2 = 1; iVar2 <= iVar1; iVar2 = iVar2 + 1) {
    FUN_10a8_0bdb(param_1,param_2,(long)param_3 * 100 + (long)iVar2);
  }
  return;
}


