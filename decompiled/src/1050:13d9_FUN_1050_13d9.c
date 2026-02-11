/* Function: FUN_1050_13d9 at 1050:13d9 */

undefined2 __cdecl16far FUN_1050_13d9(int param_1)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (((-1 < param_1) && (param_1 < 10)) && (*(char *)(param_1 * 0x101 + 0x5830) != '\0')) {
    *(undefined1 *)(param_1 * 0x101 + 0x5830) = 0;
    return 0;
  }
  return 0xffda;
}


