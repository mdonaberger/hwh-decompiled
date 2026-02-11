/* Function: FUN_1100_0a30 at 1100:0a30 */

void __cdecl16far FUN_1100_0a30(undefined1 *param_1,int *param_2,int param_3)

{
  int unaff_BP;
  byte *pbVar1;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  pbVar1 = (byte *)CONCAT22(((int *)param_2)[1],(byte *)(*param_2 + 2));
  if ((param_3 < 1) || (**(int **)param_2 < param_3)) {
    *param_1 = 0;
  }
  else {
    while( true ) {
      uVar2 = (undefined2)((ulong)pbVar1 >> 0x10);
      if (param_3 < 2) break;
      pbVar1 = (byte *)CONCAT22(uVar2,(byte *)pbVar1 + *pbVar1 + 1);
      param_3 = param_3 + -1;
    }
    FUN_10c0_0d2e((undefined1 *)param_1,param_1._2_2_,(byte *)pbVar1,uVar2);
    FUN_10c8_0206();
  }
  return;
}


