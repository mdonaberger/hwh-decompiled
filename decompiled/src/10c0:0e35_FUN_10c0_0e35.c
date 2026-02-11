/* Function: FUN_10c0_0e35 at 10c0:0e35 */

int __cdecl16far FUN_10c0_0e35(byte *param_1,undefined4 param_2)

{
  byte bVar1;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  bVar1 = *param_1;
  FUN_1120_103c((byte *)param_1 + 1,param_1._2_2_,(int)param_2,param_2._2_2_,(uint)bVar1);
  *(undefined1 *)((int)param_2 + (uint)bVar1) = 0;
  return (int)param_2;
}


