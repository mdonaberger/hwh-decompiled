/* Function: FUN_10b0_0758 at 10b0:0758 */

void __cdecl16far FUN_10b0_0758(undefined4 param_1,undefined4 param_2)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x1948 != 0) {
    FUN_1050_19ba((char *)s_already_have_deferred_unload_in_e_1150_1b51);
    if (*(int *)((int)*(undefined4 *)0x1948 + 0x20) == *(int *)((int)param_2 + 0x20)) {
      *(undefined2 *)((int)*(undefined4 *)0x1948 + 0x20) = 0;
    }
    FUN_10b0_06cc(0x1948);
  }
  *(undefined4 *)0x1948 = param_1;
  return;
}


