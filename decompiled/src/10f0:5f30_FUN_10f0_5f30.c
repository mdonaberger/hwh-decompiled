/* Function: FUN_10f0_5f30 at 10f0:5f30 */

void __cdecl16far FUN_10f0_5f30(void)

{
  undefined4 uVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  *(undefined2 *)0x88a4 = unaff_SS;
  *(undefined2 *)0x88a2 = 0x88a8;
  uVar1 = *(undefined4 *)0x88a2;
  *(undefined4 *)*(undefined4 *)0x88a2 = uVar1;
  *(undefined4 *)((int)*(undefined4 *)0x88a2 + 4) = uVar1;
  *(undefined2 *)0x88a6 = 0;
  return;
}


