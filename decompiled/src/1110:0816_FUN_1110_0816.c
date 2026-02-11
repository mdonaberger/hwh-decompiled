/* Function: FUN_1110_0816 at 1110:0816 */

void __cdecl16far FUN_1110_0816(void)

{
  undefined4 *puVar1;
  undefined2 in_DX;
  undefined1 local_108 [244];
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined1 *puStack_c;
  undefined4 *local_8;
  
  FUN_1000_41cb();
  puVar1 = (undefined4 *)FUN_10a0_1bd2();
  _local_8 = (undefined4 *)CONCAT22(in_DX,puVar1);
  puStack_c = local_108;
  uStack_e = *(undefined2 *)(*(byte *)*_local_8 + 3);
  uStack_10 = *(undefined2 *)(long)(int)(*(byte *)*_local_8 + 1);
  uStack_12 = 0x10a0;
  uStack_14 = 0x85e;
  FUN_1120_103c();
  puStack_c = (undefined1 *)0x86e;
  FUN_1088_148b();
  puStack_c = local_108;
  uStack_e = 0x1088;
  uStack_10 = 0x880;
  FUN_1058_0056();
  return;
}


