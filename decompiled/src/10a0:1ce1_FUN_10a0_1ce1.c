/* Function: FUN_10a0_1ce1 at 10a0:1ce1 */

void __cdecl16far FUN_10a0_1ce1(void)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x6c64 != 0) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)0x6c64 + 0x2c);
    (*(code *)*puVar1)(0x1000,*(undefined2 *)0x6c64,*(undefined2 *)0x6c66);
    FUN_1000_40be(*(undefined2 *)0x6c64,*(undefined2 *)0x6c66);
    *(undefined4 *)0x6c64 = 0;
  }
  return;
}


