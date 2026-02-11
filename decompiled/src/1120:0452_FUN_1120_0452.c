/* Function: FUN_1120_0452 at 1120:0452 */

uint __cdecl16far FUN_1120_0452(undefined4 param_1)

{
  uint uVar1;
  uint uVar2;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined4 uVar3;
  
  uVar1 = FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x3be8 != 0) {
    uVar3 = (*(code *)*(undefined2 *)0x3be8)(0x1000,param_1);
    uVar2 = (uint)uVar3 | (uint)((ulong)uVar3 >> 0x10);
    uVar1 = 0;
    if (uVar2 != 0) {
      return CONCAT11((char)(uVar2 >> 8),1);
    }
  }
  return uVar1 & 0xff00;
}


