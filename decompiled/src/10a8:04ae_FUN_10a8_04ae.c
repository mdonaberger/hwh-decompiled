/* Function: FUN_10a8_04ae at 10a8:04ae */

undefined2 __cdecl16far FUN_10a8_04ae(undefined4 param_1)

{
  undefined2 uVar1;
  uint uVar2;
  long in_EDX;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_1120_0d25(param_1);
  uVar3 = 0;
  if (CONCAT22((int)in_EDX,uVar1) != 0) {
    uVar3 = 0x4de;
    uVar2 = FUN_1120_03cc();
    if (160000 < (long)((ulong)uVar2 | in_EDX << 0x10)) {
      *(undefined1 *)0x7168 = 0;
    }
  }
  FUN_1038_022a();
  return uVar3;
}


