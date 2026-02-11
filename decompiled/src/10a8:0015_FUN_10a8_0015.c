/* Function: FUN_10a8_0015 at 10a8:0015 */

int __cdecl16far FUN_10a8_0015(undefined4 param_1,int param_2)

{
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((0 < param_2) && (*(char *)(param_2 + (int)param_1 + -1) == '\\')) {
    param_2 = param_2 + -1;
    *(undefined1 *)((int)param_1 + param_2) = 0;
  }
  return param_2;
}


