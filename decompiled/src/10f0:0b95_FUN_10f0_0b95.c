/* Function: FUN_10f0_0b95 at 10f0:0b95 */

void __cdecl16far FUN_10f0_0b95(void)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((*(long *)0x2b38 != 0) && (*(long *)0x2b44 == 0)) {
    FUN_1120_0fd1(*(undefined2 *)0x2b38,*(undefined2 *)0x2b3a);
  }
  *(long *)0x2b44 = *(long *)0x2b44 + 1;
  return;
}


