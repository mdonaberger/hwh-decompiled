/* Function: FUN_10e0_09be at 10e0:09be */

void __cdecl16far FUN_10e0_09be(void)

{
  char cVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_10e0_0000((char *)s_qwaveNext_p____d_1150_21cc);
  if (*(int *)0x203a < 4) {
    cVar1 = FUN_10e0_22f6();
    if (cVar1 == '\0') {
      if (*(int *)0x203a == 0) {
        FUN_10e0_0814();
      }
    }
    else {
      cVar1 = FUN_10e0_24d4();
      if (cVar1 == '\0') {
        return;
      }
      FUN_10e0_22dd();
      while ((*(int *)0x203a < 4 && (cVar1 = FUN_10e0_22f6(), cVar1 != '\0'))) {
        cVar1 = FUN_10e0_24d4();
        if (cVar1 == '\0') {
          return;
        }
        FUN_10e0_22dd();
      }
    }
  }
  FUN_10e0_19aa();
  return;
}


