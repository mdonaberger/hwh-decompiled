/* Function: FUN_1080_01d5 at 1080:01d5 */

undefined1 __cdecl16far FUN_1080_01d5(void)

{
  undefined2 *puVar1;
  undefined1 uVar2;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = 1;
  if (*(long *)((int)*(undefined4 *)0x1938 + 0x30) != 0) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)0x1938 + 0x30);
    uVar2 = (*(code *)*puVar1)();
  }
  return uVar2;
}


