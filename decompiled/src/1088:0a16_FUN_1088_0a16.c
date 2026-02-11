/* Function: FUN_1088_0a16 at 1088:0a16 */

void __cdecl16far FUN_1088_0a16(long *param_1)

{
  undefined2 unaff_SS;
  undefined2 **local_e;
  long lVar1;
  
  FUN_1000_41cb();
  local_e = &local_e;
  FUN_1090_0000();
  if (*(long *)0x13d2 != 0) {
    lVar1 = *(long *)0x13d2;
    do {
      local_e = (undefined2 **)0x1090;
      FUN_1088_09a7();
      lVar1 = *(long *)CONCAT22((int)((ulong)lVar1 >> 0x10),param_1);
    } while (lVar1 != *(long *)0x13d2);
  }
  local_e = (undefined2 **)0xa7f;
  FUN_1090_003a();
  return;
}


