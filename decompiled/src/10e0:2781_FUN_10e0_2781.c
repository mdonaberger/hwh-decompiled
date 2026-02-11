/* Function: FUN_10e0_2781 at 10e0:2781 */

uint __cdecl16far FUN_10e0_2781(uint param_1)

{
  uint unaff_SS;
  undefined2 **local_c;
  
  FUN_1000_41cb();
  if (param_1 == 0) {
    return 0;
  }
  local_c = &local_c;
  WAVEOUTGETPOSITION(0x1000,8);
  return unaff_SS >> 1 | (uint)((param_1 & 1) != 0) << 0xf;
}


