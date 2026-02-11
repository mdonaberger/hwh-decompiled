/* Function: FUN_10b0_07b5 at 10b0:07b5 */

void __cdecl16far FUN_10b0_07b5(char param_1)

{
  char cVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x193c != 0) {
    FUN_1080_0150(*(int *)0x193c + 0x22,*(undefined2 *)0x193e);
    FUN_10e0_0cc1();
    if ((param_1 != '\0') && (cVar1 = FUN_1080_019e(), cVar1 != '\0')) {
      while (cVar1 = FUN_1020_13f3(), cVar1 != '\0') {
        FUN_10e0_0cc1();
      }
    }
  }
  FUN_10b0_0c99();
  return;
}


