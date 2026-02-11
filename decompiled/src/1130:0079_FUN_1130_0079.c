/* Function: FUN_1130_0079 at 1130:0079 */

void __cdecl16far FUN_1130_0079(void)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((*(int *)0x3c54 != 0) && (*(int *)0x3c48 == 0)) {
    *(undefined2 *)0x3c48 = 1;
    (*(code *)*(undefined2 *)0x8dc8)(0x1000,*(undefined2 *)0x3c54);
  }
  return;
}


