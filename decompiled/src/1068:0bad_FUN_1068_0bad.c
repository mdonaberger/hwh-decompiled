/* Function: FUN_1068_0bad at 1068:0bad */

int __cdecl16far FUN_1068_0bad(undefined4 param_1)

{
  int unaff_BP;
  undefined2 uVar1;
  int local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  _local_8 = *(long *)((int)param_1 + 8);
  while ((_local_8 != 0 &&
         (uVar1 = (undefined2)((ulong)_local_8 >> 0x10), *(char *)(local_8 + 0x18) != '\0'))) {
    _local_8 = *(long *)(local_8 + 8);
  }
  return local_8;
}


