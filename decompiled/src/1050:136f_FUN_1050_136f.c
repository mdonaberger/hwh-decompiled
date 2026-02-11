/* Function: FUN_1050_136f at 1050:136f */

undefined2 __cdecl16far FUN_1050_136f(undefined2 param_1,undefined2 param_2,int *param_3)

{
  int unaff_BP;
  int iVar1;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = 0;
  while( true ) {
    if (9 < iVar1) {
      *param_3 = -1;
      return 0xffd6;
    }
    if (*(char *)(iVar1 * 0x101 + 0x5830) == '\0') break;
    iVar1 = iVar1 + 1;
  }
  FUN_1118_009e(param_1,param_2,iVar1 * 0x101 + 0x5730);
  *(undefined1 *)(iVar1 * 0x101 + 0x5830) = 1;
  *param_3 = iVar1;
  return 0;
}


