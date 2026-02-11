/* Function: FUN_1088_09a7 at 1088:09a7 */

void __cdecl16far FUN_1088_09a7(undefined4 param_1,undefined2 param_2)

{
  int unaff_BP;
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)((int)param_1 + 0xc) == '\0') {
    uVar2 = 2;
  }
  else {
    uVar2 = 0;
  }
  FUN_1088_07d9((int)param_1,uVar1,uVar2,param_2);
  return;
}


