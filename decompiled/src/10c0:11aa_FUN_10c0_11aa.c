/* Function: FUN_10c0_11aa at 10c0:11aa */

bool __cdecl16far FUN_10c0_11aa(undefined4 *param_1,undefined4 *param_2)

{
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((param_1 != (undefined4 *)0x0) && (param_2 != (undefined4 *)0x0)) {
    return *(long *)*param_1 == *(long *)*param_2;
  }
  return param_1 == param_2;
}


