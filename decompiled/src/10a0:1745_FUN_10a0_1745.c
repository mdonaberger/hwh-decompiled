/* Function: FUN_10a0_1745 at 10a0:1745 */

void __cdecl16far FUN_10a0_1745(int param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 == -1) {
    FUN_1050_1ac5((char *)s_UseResFile_emulation_passed_refN_1150_1586);
  }
  else {
    puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)0x6c64 + 0x34);
    (*(code *)*puVar1)(0x1000,*(undefined2 *)0x6c64,*(undefined2 *)0x6c66,param_1);
  }
  return;
}


