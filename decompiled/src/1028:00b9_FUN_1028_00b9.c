/* Function: FUN_1028_00b9 at 1028:00b9 */

undefined2 __cdecl16far FUN_1028_00b9(undefined4 param_1)

{
  int unaff_BP;
  undefined2 uVar1;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((*(int *)0x11d8 != 0) &&
     (uVar1 = (undefined2)((ulong)param_1 >> 0x10), *(int *)((int)param_1 + 2) == *(int *)0x11d8)) {
    FUN_1028_006d(*(undefined2 *)((int)param_1 + 4));
    return 1;
  }
  return 0;
}


