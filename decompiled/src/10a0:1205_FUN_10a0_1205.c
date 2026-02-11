/* Function: FUN_10a0_1205 at 10a0:1205 */

void __cdecl16far FUN_10a0_1205(void)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x62d6 != 0) {
    puVar1 = (undefined2 *)(undefined2 *)*(undefined4 *)((int)*(undefined4 *)0x62d6 + 1);
    (*(code *)*puVar1)(0x1000,*(undefined2 *)0x62d6,*(undefined2 *)0x62d8);
    *(undefined4 *)0x62d6 = 0;
  }
  return;
}


