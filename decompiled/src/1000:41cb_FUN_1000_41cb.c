/* Function: FUN_1000_41cb at 1000:41cb */

/* WARNING: Unable to track spacebase fully for stack */

uint __cdecl16far FUN_1000_41cb(void)

{
  undefined1 *in_AX;
  uint uVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 in_stack_00000000;
  undefined2 in_stack_00000002;
  
  if ((in_AX < &stack0x0004) &&
     (uVar1 = -((int)in_AX - (int)&stack0x0004),
     *(int *)0xa + 0x440U <= uVar1 && -(*(int *)0xa + 0x440U) != (int)in_AX - (int)&stack0x0004)) {
    *(undefined2 *)(uVar1 - 2) = in_stack_00000002;
    *(undefined2 *)(uVar1 - 4) = in_stack_00000000;
    return uVar1;
  }
  FUN_1000_4f92((char *)s_Runtime_Error__Stack_Overflow_1150_4bc6);
  *(char *)(unaff_BP + 0x57) = *(char *)(unaff_BP + 0x57) + (char)in_stack_00000002;
  return 0x8e34;
}


