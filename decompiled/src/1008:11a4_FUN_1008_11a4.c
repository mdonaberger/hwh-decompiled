/* Function: FUN_1008_11a4 at 1008:11a4 */

undefined4 __cdecl16near FUN_1008_11a4(int param_1)

{
  int iVar1;
  undefined2 uVar2;
  int local_6;
  
  FUN_1000_41cb();
  _local_6 = DAT_1150_076c;
  iVar1 = 0;
  while( true ) {
    if (DAT_1150_0770 <= iVar1) {
      return 0;
    }
    uVar2 = (undefined2)((ulong)_local_6 >> 0x10);
    if (*(int *)((int)_local_6 + 6) == param_1) break;
    _local_6 = CONCAT22(uVar2,(int)_local_6 + 0x6d0);
    iVar1 = iVar1 + 1;
  }
  return _local_6;
}


