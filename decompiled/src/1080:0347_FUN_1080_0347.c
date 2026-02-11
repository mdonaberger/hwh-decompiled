/* Function: FUN_1080_0347 at 1080:0347 */

undefined2 __cdecl16far
FUN_1080_0347(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = 0xffff;
  if (*(long *)((int)*(undefined4 *)0x1938 + 0x48) != 0) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)0x1938 + 0x48);
    uVar2 = (*(code *)*puVar1)(0x1000,param_1,param_2,param_3,param_4);
  }
  return uVar2;
}


