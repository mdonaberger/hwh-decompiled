/* Function: FUN_1068_1878 at 1068:1878 */

void __cdecl16far FUN_1068_1878(long param_1,long param_2)

{
  long *plVar1;
  int unaff_BP;
  undefined2 uVar2;
  long local_c;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  param_2 = param_2 - *(long *)((int)param_1 + 0x21);
  if (param_2 == 0) {
    return;
  }
  *(undefined1 *)((int)param_1 + 0x42) = 1;
  for (local_c = param_1; local_c != 0; local_c = *(long *)((int)local_c + 8)) {
    uVar2 = (undefined2)((ulong)local_c >> 0x10);
    plVar1 = (long *)((int)local_c + 0x21);
    *plVar1 = *plVar1 + param_2;
  }
  return;
}


