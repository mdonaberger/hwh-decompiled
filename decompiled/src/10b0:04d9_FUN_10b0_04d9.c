/* Function: FUN_10b0_04d9 at 10b0:04d9 */

bool __cdecl16far
FUN_10b0_04d9(undefined2 param_1,undefined2 param_2,undefined2 param_3,code *param_4,
             undefined2 param_5)

{
  code *pcVar1;
  undefined2 in_DX;
  undefined2 unaff_SS;
  code *local_8;
  
  FUN_1000_41cb();
  pcVar1 = (code *)FUN_10b0_0373();
  _local_8 = (code *)CONCAT22(in_DX,pcVar1);
  if (_local_8 != (code *)0x0) {
    _local_8 = (code *)CONCAT22(param_5,param_4);
    (*param_4)(0x1000,param_2,param_3);
  }
  return _local_8 != (code *)0x0;
}


