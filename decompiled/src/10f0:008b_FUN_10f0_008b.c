/* Function: FUN_10f0_008b at 10f0:008b */

void __cdecl16far FUN_10f0_008b(void)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(int *)0x884a != 0 || *(int *)0x884c != 0) {
    FUN_1120_0833(*(undefined2 *)0x884a,*(undefined2 *)0x884c);
    *(undefined4 *)0x884a = 0;
  }
  FUN_10f0_0992();
  return;
}


