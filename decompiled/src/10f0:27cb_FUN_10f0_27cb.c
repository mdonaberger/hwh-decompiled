/* Function: FUN_10f0_27cb at 10f0:27cb */

undefined2 __cdecl16far FUN_10f0_27cb(uint param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  _local_8 = 0;
  if (param_1 == 1) {
    uVar1 = FUN_10f0_2702();
    _local_8 = CONCAT22(in_DX,uVar1);
  }
  else if (param_1 == 2) {
    uVar1 = FUN_10f0_2745();
    _local_8 = CONCAT22(in_DX,uVar1);
  }
  else if (param_1 == 3) {
    uVar1 = FUN_10f0_2788();
    _local_8 = CONCAT22(in_DX,uVar1);
  }
  if (_local_8 == 0) {
    _local_8 = (ulong)param_1;
    FUN_1050_19ba((char *)s_MakeSpriteRec_returning_nil_1150_2de9);
  }
  return local_8;
}


