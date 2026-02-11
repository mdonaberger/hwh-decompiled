/* Function: FUN_1000_0ed4 at 1000:0ed4 */

void FUN_1000_0ed4(void)

{
  undefined8 uVar1;
  uint uVar2;
  int iVar3;
  uint in_stack_00000008;
  uint in_stack_0000000a;
  
  if (0x4007 < (in_stack_0000000a & 0x7fff)) {
    uVar2 = 0xffff;
    if ((in_stack_0000000a & 0x7fff) < 0x4009) {
      uVar2 = in_stack_00000008;
    }
    if ((in_stack_0000000a & 0x8000) == 0) {
      if (0xb171 < uVar2) {
        iVar3 = 3;
code_r0x10000f0d:
        uVar1 = DAT_1150_3ea6;
        if (iVar3 == 4) {
          uVar1 = 0;
        }
        FUN_1000_0e18(iVar3,0x3f38,(char *)s_AnimateIdle_____a_>things__1150_114b + 5,0,0,0,0,uVar1)
        ;
        return;
      }
    }
    else if (0xb171 < uVar2) {
      iVar3 = 4;
      goto code_r0x10000f0d;
    }
  }
  FUN_1000_0cff();
  return;
}


