/* Function: FUN_10f0_4557 at 10f0:4557 */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl16far
FUN_10f0_4557(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  int iVar1;
  undefined2 in_DX;
  int unaff_BP;
  int local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = FUN_10f0_2a32();
  _local_8 = CONCAT22(in_DX,iVar1);
  if ((_local_8 != 0) && (*(char *)(iVar1 + 2) == '\x02')) {
    FUN_1000_4831();
    FUN_1000_4831();
    FUN_10f0_4518();
    _FUN_1000_45b4 = param_2;
    uRam100045b6 = param_3;
    uRam100045b8 = param_4;
    uRam100045ba = param_5;
  }
  return;
}


