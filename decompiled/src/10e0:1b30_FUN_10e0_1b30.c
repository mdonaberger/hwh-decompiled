/* Function: FUN_10e0_1b30 at 10e0:1b30 */

undefined2 __cdecl16far FUN_10e0_1b30(undefined4 param_1)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(int *)0x7584 == 0 && *(int *)0x7586 == 0) {
    return 0;
  }
  *(int *)0x2036 = *(int *)0x2036 + 1;
  if (5 < *(int *)0x2036) {
    *(undefined2 *)0x2036 = 0;
  }
  FUN_10e0_0000((char *)s_RotPrepBufs___ld_bytes_1150_2564);
  *(undefined1 *)(*(int *)0x758c + 0x7724) = 0x70;
  *(undefined4 *)0x7588 = param_1;
  return (int)CONCAT31((int3)((ulong)param_1 >> 8),1);
}


