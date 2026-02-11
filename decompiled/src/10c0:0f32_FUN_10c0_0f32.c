/* Function: FUN_10c0_0f32 at 10c0:0f32 */

undefined2 __cdecl16far FUN_10c0_0f32(void)

{
  int iVar1;
  undefined2 uVar2;
  int in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  *(undefined2 *)0x7562 = 0x10c0;
  *(undefined2 *)0x7560 = 0xfde;
  FUN_1120_0419(*(undefined2 *)0x7560,*(undefined2 *)0x7562);
  FUN_10a0_0f5a();
  iVar1 = FUN_10b0_0bc6();
  if (iVar1 == 0 && in_DX == 0) {
    FUN_10a8_0e38((char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc);
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_1110_0974();
  }
  FUN_10c0_0f96(1);
  return uVar2;
}


