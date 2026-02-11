/* Function: FUN_1120_02ed at 1120:02ed */

undefined2 __cdecl16far FUN_1120_02ed(void)

{
  long lVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  lVar1 = *(long *)0x8db4;
  while (*(uint *)0x8db4 < *(uint *)0x8db0) {
    if (*(long *)*(undefined4 *)0x8db4 == -1) goto LAB_1120_0339;
    *(int *)0x8db4 = *(int *)0x8db4 + 8;
  }
  *(undefined4 *)0x8db4 = *(undefined4 *)0x3bf0;
  while( true ) {
    if (*(long *)0x8db4 == lVar1) {
      FUN_1120_02cf();
      return 0;
    }
    if (*(long *)*(undefined4 *)0x8db4 == -1) break;
    *(int *)0x8db4 = *(int *)0x8db4 + 8;
  }
LAB_1120_0339:
  return *(undefined2 *)0x8db4;
}


