/* Function: FUN_10e0_123d at 10e0:123d */

void __cdecl16far FUN_10e0_123d(uint param_1,int param_2,uint param_3,int param_4,long param_5)

{
  int iVar1;
  int unaff_BP;
  uint uVar2;
  undefined2 local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  for (uVar2 = 0; (int)uVar2 < param_5; uVar2 = uVar2 + 1) {
    iVar1 = (int)uVar2 >> 0xf;
    _local_8 = (long)*(int *)(uVar2 * 2 + param_1) + (long)*(int *)(uVar2 * 2 + param_3);
    if (_local_8 < 0x8000) {
      if (_local_8 < -0x8000) {
        _local_8 = -0x8000;
      }
    }
    else {
      _local_8 = 0x7fff;
    }
    *(undefined2 *)(uVar2 * 2 + param_1) = local_8;
  }
  return;
}


