/* Function: FUN_1100_05fc at 1100:05fc */

undefined4 ** __cdecl16far FUN_1100_05fc(undefined4 **param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined4 **local_8;
  
  _local_8 = (undefined4 ***)CONCAT22(unaff_CS,0x60e);
  FUN_1000_41cb();
  _local_8 = (undefined4 ***)param_1;
  if (param_1 != (undefined4 **)0x0) {
    _local_8 = (undefined4 ***)CONCAT22(unaff_SS,&local_8);
    FUN_10a8_06c8();
    _local_8 = (undefined4 ***)0x10a8062f;
    uVar2 = FUN_1120_15d9();
                    /* WARNING: Load size is inaccurate */
    puVar1 = *_local_8;
    ((undefined2 *)puVar1)[1] = in_DX;
    *puVar1 = uVar2;
  }
  return local_8;
}


