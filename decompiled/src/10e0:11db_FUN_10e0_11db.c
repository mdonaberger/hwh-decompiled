/* Function: FUN_10e0_11db at 10e0:11db */

int __cdecl16far FUN_10e0_11db(void)

{
  int iVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = 1;
  while( true ) {
    if (4 < iVar1) {
      return 0;
    }
    if (*(int *)(iVar1 * 4 + 0x7592) == 0 && *(int *)(iVar1 * 4 + 0x7594) == 0) break;
    iVar1 = iVar1 + 1;
  }
  return iVar1;
}


