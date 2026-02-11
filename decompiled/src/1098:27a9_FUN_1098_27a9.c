/* Function: FUN_1098_27a9 at 1098:27a9 */

char * __cdecl16far FUN_1098_27a9(int param_1)

{
  int unaff_BP;
  char *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 < 0) {
    return (char *)0x1525;
  }
  if (0x18 < param_1) {
    return (char *)(param_1 * 0x40 + 0x5e18);
  }
  if (param_1 == 4) {
    local_8 = (char *)s_Courier_New_1150_1534;
    return local_8;
  }
  if (param_1 < 5) {
    if (param_1 == 0) {
      local_8 = (char *)s_MS_Sans_Serif_1150_1526;
      return local_8;
    }
    if ((param_1 != 2) && (param_1 == 3)) {
LAB_1098_280a:
      local_8 = (char *)s_Arial_1150_1540;
      return local_8;
    }
  }
  else if ((param_1 != 0x14) && (param_1 == 0x15)) goto LAB_1098_280a;
  local_8 = (char *)s_MS_Serif_1150_1546;
  return local_8;
}


