/* Function: FUN_1080_0dac at 1080:0dac */

void __cdecl16far FUN_1080_0dac(undefined2 param_1,undefined2 param_2)

{
  undefined2 local_c;
  undefined2 uStack_a;
  undefined2 *puStack_8;
  
  puStack_8 = (undefined2 *)0xdbe;
  FUN_1000_41cb();
  puStack_8 = &local_c;
  uStack_a = param_2;
  local_c = param_1;
  FUN_10c0_0582();
  puStack_8 = &local_c;
  uStack_a = 0x10c0;
  local_c = 0xdda;
  FUN_1080_0d89();
  return;
}


