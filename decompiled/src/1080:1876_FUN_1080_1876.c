/* Function: FUN_1080_1876 at 1080:1876 */

void __cdecl16far FUN_1080_1876(int param_1)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((((-1 < param_1) && (param_1 < 8)) &&
      (*(int *)(param_1 * 7 + 0x6286) != 0 || *(int *)(param_1 * 7 + 0x6288) != 0)) &&
     (*(char *)(param_1 * 7 + 0x628a) == '\0')) {
    if (*(char *)(param_1 * 7 + 0x628c) == '\0') {
      FUN_1080_1708(param_1);
    }
    else {
      FUN_1080_16ae(param_1);
    }
  }
  return;
}


