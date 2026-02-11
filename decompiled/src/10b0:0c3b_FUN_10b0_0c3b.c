/* Function: FUN_10b0_0c3b at 10b0:0c3b */

undefined2 __cdecl16far FUN_10b0_0c3b(void)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined1 local_28 [24];
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined1 *puStack_c;
  
  FUN_1000_41cb();
  if (*(long *)0x193c == 0) {
    uVar1 = 0;
  }
  else {
    puStack_c = local_28;
    uStack_e = 0x1000;
    uStack_10 = 0xc67;
    FUN_1000_156c();
    puStack_c = local_28;
    uStack_e = 0x1000;
    uStack_10 = 0xc77;
    uVar1 = FUN_10b0_0b5c();
  }
  return uVar1;
}


