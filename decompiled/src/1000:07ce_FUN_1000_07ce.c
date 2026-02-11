/* Function: FUN_1000_07ce at 1000:07ce */

void FUN_1000_07ce(uint param_1)

{
  uint *puVar1;
  undefined4 in_stack_0000000e;
  
  puVar1 = (uint *)(param_1 + (int)in_stack_0000000e);
  *puVar1 = *puVar1 & 0x7fff;
                    /* WARNING: Could not recover jumptable at 0x100007f9. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)*(undefined2 *)((param_1 >> 2) * 2 + 0x7fe))();
  return;
}


