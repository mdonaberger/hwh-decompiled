/* Function: FUN_10e0_1a6a at 10e0:1a6a */

void __cdecl16far FUN_10e0_1a6a(void)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int unaff_BP;
  int iVar2;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(int *)0x2032 == 0 && *(int *)0x2034 == 0) {
    for (iVar2 = 0; iVar2 < 6; iVar2 = iVar2 + 1) {
      uVar1 = FUN_10a8_0689(0x4000);
      *(undefined2 *)(iVar2 * 4 + 0x772e) = in_DX;
      *(undefined2 *)(iVar2 * 4 + 0x772c) = uVar1;
    }
  }
  return;
}


