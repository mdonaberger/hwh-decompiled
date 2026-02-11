/* Function: FUN_10c0_0657 at 10c0:0657 */

void __cdecl16far FUN_10c0_0657(undefined4 param_1)

{
  char cVar1;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  cVar1 = FUN_10a0_02a4();
  if (cVar1 != '\0') {
    SHOWWINDOW(0x10a0,4);
  }
  *(undefined1 *)((int)param_1 + 0x10c) = 1;
  return;
}


