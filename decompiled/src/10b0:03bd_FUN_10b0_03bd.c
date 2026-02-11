/* Function: FUN_10b0_03bd at 10b0:03bd */

void __cdecl16far FUN_10b0_03bd(undefined1 *param_1)

{
  ulong uVar1;
  undefined1 *puVar2;
  int unaff_BP;
  undefined1 *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  local_8 = (undefined1 *)param_1;
  puVar2 = local_8 + 0x7c;
  _local_8 = param_1;
  while (local_8 < puVar2) {
    *_local_8 = 0;
    uVar1 = (ulong)_local_8 >> 0x10;
    _local_8 = (undefined1 *)CONCAT22((int)uVar1,local_8 + 1);
  }
  return;
}


