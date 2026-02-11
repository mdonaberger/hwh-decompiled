/* Function: FUN_10f0_07c8 at 10f0:07c8 */

undefined2 __cdecl16far FUN_10f0_07c8(void)

{
  int unaff_BP;
  int unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((*(long *)0x8896 != 0) && ((*(int *)0x8898 != unaff_SS || (*(int *)0x8896 != -0x77b2)))) {
    FUN_10f0_05ae(*(undefined2 *)0x8896,*(undefined2 *)0x8898);
    return 1;
  }
  return 0;
}


