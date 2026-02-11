/* Function: FUN_1080_05e7 at 1080:05e7 */

void __cdecl16far FUN_1080_05e7(undefined2 param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)((int)*(undefined4 *)0x1938 + 0x78) != 0) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)0x1938 + 0x78);
    (*(code *)*puVar1)(0x1000,param_1,param_2);
  }
  return;
}


