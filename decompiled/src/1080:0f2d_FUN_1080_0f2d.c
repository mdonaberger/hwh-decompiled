/* Function: FUN_1080_0f2d at 1080:0f2d */

void __cdecl16far FUN_1080_0f2d(void)

{
  int unaff_BP;
  int iVar1;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  for (iVar1 = 0; iVar1 < 0x14; iVar1 = iVar1 + 1) {
    if (*(int *)(iVar1 * 8 + 0x61e6) != 0 || *(int *)(iVar1 * 8 + 0x61e8) != 0) {
      FUN_1080_0eaf(*(undefined2 *)(iVar1 * 8 + 0x61e6),*(undefined2 *)(iVar1 * 8 + 0x61e8));
    }
  }
  return;
}


