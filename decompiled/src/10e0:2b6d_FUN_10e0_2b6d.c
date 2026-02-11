/* Function: FUN_10e0_2b6d at 10e0:2b6d */

int __cdecl16far FUN_10e0_2b6d(int param_1)

{
  char cVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  long local_c;
  int local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  local_c = 0;
  _local_8 = 1;
  do {
    if (4 < _local_8) {
      return (int)local_c;
    }
    if (*(int *)(local_8 * 2 + 0x75a6) == param_1) {
      cVar1 = FUN_10e0_2692();
      if (cVar1 == '\0') {
        return local_8;
      }
      local_c = _local_8;
    }
    _local_8 = _local_8 + 1;
  } while( true );
}


