/* Function: FUN_1078_0320 at 1078:0320 */

void __cdecl16far FUN_1078_0320(undefined2 *param_1)

{
  int unaff_BP;
  undefined2 uVar1;
  undefined2 *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  _local_8 = param_1;
  while (local_8 < (undefined2 *)param_1 + 0x2e2) {
    uVar1 = (undefined2)((ulong)_local_8 >> 0x10);
    local_8[1] = 0x1078;
    *_local_8 = 0x2e6;
    _local_8 = (undefined2 *)CONCAT22(uVar1,local_8 + 2);
  }
  return;
}


