/* Function: FUN_1080_00c0 at 1080:00c0 */

void __cdecl16far FUN_1080_00c0(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)((int)*(undefined4 *)0x1938 + 0x18) != 0) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)0x1938 + 0x18);
    (*(code *)*puVar1)(0x1000,param_1,param_2,param_3);
  }
  return;
}


