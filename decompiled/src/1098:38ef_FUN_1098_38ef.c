/* Function: FUN_1098_38ef at 1098:38ef */

void __cdecl16far
FUN_1098_38ef(uint param_1,int param_2,uint param_3,int param_4,uint param_5,int param_6)

{
  long lVar1;
  int unaff_BP;
  bool bVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  lVar1 = (long)(int)param_5 * (long)(param_6 + -1) + (ulong)param_3;
  param_3 = (uint)lVar1;
  param_4 = param_4 + (int)((ulong)lVar1 >> 0x10) * 0x100;
  for (; 0 < param_6; param_6 = param_6 + -1) {
    FUN_1120_103c(param_1,param_2,param_3,param_4,(long)(int)param_5);
    bVar2 = CARRY2(param_1,param_5);
    param_1 = param_1 + param_5;
    param_2 = param_2 + (((int)param_5 >> 0xf) + (uint)bVar2) * 0x100;
    bVar2 = param_3 < param_5;
    param_3 = param_3 - param_5;
    param_4 = param_4 + (-(uint)bVar2 - ((int)param_5 >> 0xf)) * 0x100;
  }
  return;
}


