/* Function: FUN_1080_00f6 at 1080:00f6 */

void __cdecl16far FUN_1080_00f6(void)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((*(long *)0x1938 != 0) && (*(long *)((int)*(undefined4 *)0x1938 + 0x1c) != 0)) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)0x1938 + 0x1c);
    (*(code *)*puVar1)(0x1000);
  }
  return;
}


