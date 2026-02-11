/* Function: FUN_10c0_0cbc at 10c0:0cbc */

byte * __cdecl16far FUN_10c0_0cbc(byte *param_1,byte *param_2)

{
  uint uVar1;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = (uint)*param_1 + (uint)*param_2;
  if (0xff < uVar1) {
    uVar1 = 0xff;
  }
  FUN_1120_103c((byte *)param_2 + 1,param_2._2_2_,(byte *)param_1 + *param_1 + 1,param_1._2_2_);
                    /* WARNING: Store size is inaccurate */
  *(int *)param_1 = (int)uVar1 >> 0xf;
  return (byte *)param_1;
}


