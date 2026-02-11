/* Function: FUN_1080_0fff at 1080:0fff */

void __cdecl16far FUN_1080_0fff(undefined2 **param_1,undefined2 param_2,undefined2 **param_3)

{
  int iVar1;
  undefined2 unaff_SS;
  undefined2 **local_a;
  
  FUN_1000_41cb();
  local_a = param_1;
  FUN_1090_0000(&local_a);
  for (iVar1 = 0; iVar1 < 0x14; iVar1 = iVar1 + 1) {
    if (*(int *)(iVar1 * 8 + 0x61e6) != 0 || *(int *)(iVar1 * 8 + 0x61e8) != 0) {
      local_a = param_3;
      FUN_10c0_05af(*(undefined2 *)(iVar1 * 8 + 0x61e6),*(undefined2 *)(iVar1 * 8 + 0x61e8));
    }
  }
  local_a = &local_a;
  FUN_1090_003a();
  return;
}


