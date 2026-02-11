/* Function: FUN_1080_08c4 at 1080:08c4 */

undefined2 __cdecl16far FUN_1080_08c4(void)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  int in_stack_0000000a;
  long in_stack_0000000c;
  undefined2 *in_stack_00000014;
  undefined1 local_44 [32];
  undefined1 local_24 [12];
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined *puStack_12;
  undefined1 *puStack_e;
  
  FUN_1000_41cb();
  if ((-1 < in_stack_0000000a) && (in_stack_0000000a < *(int *)0x1370)) {
    puStack_e = local_24;
    puStack_12 = &UNK_1000_08f8;
    FUN_1000_156c();
    if (in_stack_0000000c != 0) {
      puStack_e = local_24;
      puStack_12 = &UNK_1000_0911;
      FUN_1080_0856();
    }
    FUN_1080_0815();
    puStack_e = local_24;
    puStack_12 = &UNK_1000_092a;
    FUN_1000_14b6();
    puStack_e = local_24;
    puStack_12 = &UNK_1000_093c;
    FUN_10c0_0ede();
    puStack_e = local_44;
    puStack_12 = (undefined *)*(undefined4 *)(in_stack_0000000a * 6 + 0x616a);
    uStack_14 = *(undefined2 *)(in_stack_0000000a * 6 + 0x6168);
    uStack_16 = 0x10c0;
    uStack_18 = 0x962;
    uVar1 = FUN_1118_00d6();
    *in_stack_00000014 = uVar1;
    return 1;
  }
  return 0;
}


