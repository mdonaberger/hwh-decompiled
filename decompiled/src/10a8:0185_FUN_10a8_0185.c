/* Function: FUN_10a8_0185 at 10a8:0185 */

int __cdecl16far FUN_10a8_0185(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  int unaff_BP;
  int iVar2;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  for (iVar2 = 0; iVar2 < *(int *)0x18d0; iVar2 = iVar2 + 1) {
    iVar1 = FUN_1000_153a(iVar2 * 0x100 + 0x6c68);
    if (iVar1 == 0) {
      return iVar2 + 8;
    }
  }
  if (*(int *)0x18d0 < 5) {
    FUN_1000_156c(*(int *)0x18d0 * 0x100 + 0x6c68);
    iVar2 = *(int *)0x18d0;
    *(int *)0x18d0 = *(int *)0x18d0 + 1;
    return iVar2 + 8;
  }
  iVar2 = FUN_1000_153a(param_1,param_2,0x18da);
  if (iVar2 == 0) {
    return 2;
  }
  return 0;
}


