/* Function: FUN_1080_07a6 at 1080:07a6 */

undefined2 __cdecl16far FUN_1080_07a6(undefined2 param_1,undefined2 param_2)

{
  char cVar1;
  int unaff_BP;
  int iVar2;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  for (iVar2 = 0; iVar2 < *(int *)0x1370; iVar2 = iVar2 + 1) {
    cVar1 = FUN_1050_1d9c(iVar2 * 6 + 0x6168);
    if (cVar1 != '\0') {
      return 0;
    }
  }
  if (0x13 < *(int *)0x1370) {
    return 0;
  }
  FUN_1000_480f(param_1,param_2,*(int *)0x1370 * 6 + 0x6168,unaff_SS);
  *(int *)0x1370 = *(int *)0x1370 + 1;
  return 1;
}


