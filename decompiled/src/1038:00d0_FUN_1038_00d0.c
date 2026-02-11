/* Function: FUN_1038_00d0 at 1038:00d0 */

undefined2 __cdecl16far FUN_1038_00d0(undefined4 param_1,undefined1 param_2)

{
  int unaff_BP;
  undefined2 uVar1;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined4 *)((int)param_1 + 0x18) = *(undefined4 *)0x11f6;
  *(undefined1 *)((int)param_1 + 0x1c) = param_2;
  *(undefined4 *)0x11f6 = param_1;
  return (int)CONCAT31((int3)((ulong)param_1 >> 8),param_2);
}


