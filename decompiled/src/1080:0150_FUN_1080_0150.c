/* Function: FUN_1080_0150 at 1080:0150 */

void __cdecl16far FUN_1080_0150(undefined4 param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)((int)param_1 + 0x24) != 0) {
    puVar1 = (undefined2 *)((int)param_1 + 0x24);
    (*(code *)*puVar1)(0x1000);
  }
  return;
}


