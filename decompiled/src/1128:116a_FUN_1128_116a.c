/* Function: FUN_1128_116a at 1128:116a */

void __cdecl16far
FUN_1128_116a(undefined4 param_1,undefined2 param_2,undefined2 param_3,char param_4,
             undefined1 param_5)

{
  undefined2 uVar1;
  undefined2 local_c;
  undefined2 *local_a;
  
  FUN_1000_41cb();
  local_a = &local_c;
  local_c = CONCAT11((char)((uint)local_a >> 8),param_5);
  FUN_1128_10d7(*(undefined2 *)((int)param_1 + 5));
  local_a = (undefined2 *)0x0;
  local_c = 0;
  if (param_4 == '\0') {
    uVar1 = 0x15;
  }
  else {
    uVar1 = 1;
  }
  SETWINDOWPOS(0x1000,uVar1,0,0,0);
  return;
}


