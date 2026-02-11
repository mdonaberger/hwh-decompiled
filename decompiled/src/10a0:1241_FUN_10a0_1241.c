/* Function: FUN_10a0_1241 at 10a0:1241 */

undefined2 __cdecl16far FUN_10a0_1241(void)

{
  undefined2 uVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(int *)0x1570 == 0) {
    uVar1 = FINDWINDOW(0x1000,0,(char *)s_Mac_Window_1150_3c1e);
    *(undefined2 *)0x1570 = uVar1;
  }
  return *(undefined2 *)0x1570;
}


