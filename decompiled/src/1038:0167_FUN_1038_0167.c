/* Function: FUN_1038_0167 at 1038:0167 */

void __cdecl16far FUN_1038_0167(undefined2 param_1,undefined4 param_2)

{
  int unaff_BP;
  undefined2 uVar1;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined4 uVar2;
  
  uVar2 = CONCAT22(unaff_CS,0x179);
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x11f6 != 0) {
    uVar2 = *(undefined4 *)0x11f6;
    *(undefined4 *)0x11f6 = *(undefined4 *)((int)*(undefined4 *)0x11f6 + 0x18);
    uVar1 = (undefined2)((ulong)uVar2 >> 0x10);
    *(undefined2 *)((int)uVar2 + 0x1d) = param_1;
    *(undefined4 *)((int)uVar2 + 0x1f) = param_2;
    FUN_1000_4a8f(0x1000,1);
  }
  FUN_1050_19ba((char *)s_Failure_with_no_catch_block_acti_1150_11fa);
  FUN_1120_15b5(uVar2);
  return;
}


