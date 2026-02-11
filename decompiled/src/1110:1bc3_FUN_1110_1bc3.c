/* Function: FUN_1110_1bc3 at 1110:1bc3 */

uint __cdecl16far FUN_1110_1bc3(uint param_1)

{
  uint uVar1;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = 0x80;
  if ((param_1 & 4) != 0) {
    uVar1 = 0x280;
  }
  if ((param_1 & 8) != 0) {
    uVar1 = uVar1 | 0x800;
  }
  if ((param_1 & 1) != 0) {
    uVar1 = uVar1 & 0xff7f;
  }
  if ((param_1 & 2) != 0) {
    uVar1 = uVar1 | 0x100;
  }
  if ((param_1 & 0x200) != 0) {
    uVar1 = uVar1 | 0x400;
  }
  return uVar1;
}


