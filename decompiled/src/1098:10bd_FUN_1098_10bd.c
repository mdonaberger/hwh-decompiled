/* Function: FUN_1098_10bd at 1098:10bd */

void __cdecl16far FUN_1098_10bd(undefined4 param_1)

{
  undefined2 local_c;
  undefined2 *local_a;
  
  FUN_1000_41cb();
  if (*(int *)((int)param_1 + 0x14) != 0) {
    local_a = &local_c;
    local_c = 0x1000;
    VALIDATERECT();
  }
  return;
}


