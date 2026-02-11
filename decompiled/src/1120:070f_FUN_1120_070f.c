/* Function: FUN_1120_070f at 1120:070f */

uint __cdecl16far FUN_1120_070f(undefined4 param_1)

{
  uint uVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_1120_06ba((undefined2)param_1,param_1._2_2_);
  if ((char)uVar1 != '\0') {
    uVar1 = param_1._2_2_;
    if (param_1._2_2_ == (uint)((ulong)*(undefined4 *)0x3bf0 >> 0x10)) {
      return (uint)CONCAT31((uint3)(byte)((ulong)param_1 >> 0x18),1);
    }
  }
  return uVar1 & 0xff00;
}


