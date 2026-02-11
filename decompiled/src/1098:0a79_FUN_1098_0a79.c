/* Function: FUN_1098_0a79 at 1098:0a79 */

undefined2 __cdecl16far
FUN_1098_0a79(int param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_1098_0a3c();
  _local_8 = CONCAT22(in_DX,uVar1);
  if (_local_8 != 0) {
    _local_8 = CONCAT22(in_DX,param_2);
    FUN_1098_0740(param_2,in_DX,param_5,param_3,param_4,param_6,param_7,param_1);
    if (param_1 != 0) {
      _local_8 = CONCAT22(in_DX,in_DX);
      FUN_1128_0f5f(param_1,in_DX);
    }
  }
  return local_8;
}


