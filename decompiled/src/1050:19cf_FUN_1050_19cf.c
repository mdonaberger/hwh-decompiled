/* Function: FUN_1050_19cf at 1050:19cf */

void __cdecl16far FUN_1050_19cf(void)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_10a8_03dd(500);
  *(undefined2 *)0x62cc = in_DX;
  *(undefined2 *)0x62ca = uVar1;
  if (*(long *)0x62ca != 0) {
    FUN_10a8_0740(*(undefined2 *)0x62ca,*(undefined2 *)0x62cc);
  }
  return;
}


