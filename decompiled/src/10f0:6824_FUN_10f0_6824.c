/* Function: FUN_10f0_6824 at 10f0:6824 */

void __cdecl16far FUN_10f0_6824(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined4 local_c;
  
  FUN_1000_41cb();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  local_c = *(undefined4 *)(iVar1 + 0x14);
  FUN_10f0_3e52(*(undefined2 *)(iVar1 + 0xc),*(undefined2 *)(iVar1 + 0xe));
  local_c = CONCAT22(&local_c,uVar2);
  FUN_10f0_67e0(iVar1);
  return;
}


