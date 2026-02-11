/* Function: FUN_1080_118b at 1080:118b */

void __cdecl16far FUN_1080_118b(int param_1)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  *(undefined2 *)(param_1 * 7 + 0x6288) = 0;
  *(undefined2 *)(param_1 * 7 + 0x6286) = 0;
  if (*(char *)(param_1 * 7 + 0x628b) != '\0') {
    FUN_1080_1117(param_1,0xffff);
  }
  return;
}


