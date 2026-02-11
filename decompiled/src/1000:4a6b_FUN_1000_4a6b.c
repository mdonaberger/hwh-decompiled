/* Function: FUN_1000_4a6b at 1000:4a6b */

void FUN_1000_4a6b(undefined2 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined2 *)0x14;
  *(undefined2 *)((int)param_2 + 0x14) = uVar1;
  FUN_1138_35cc(uVar1);
  *(undefined2 *)((int)param_2 + 0x16) = 0;
  CATCH();
  return;
}


