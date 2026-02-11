/* Function: FUN_10c0_101e at 10c0:101e */

void __cdecl16far FUN_10c0_101e(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 in_stack_0000000c;
  
  FUN_1000_41cb();
  if (*(long *)0x6312 == 0) {
    uVar2 = unaff_SS;
    FUN_1000_4831(in_stack_0000000c);
    uVar1 = FUN_1098_0b82();
    *(undefined2 *)0x6318 = uVar2;
    *(undefined2 *)0x6316 = uVar1;
    FUN_1098_1798();
    uVar2 = unaff_SS;
    FUN_1000_4831();
    uVar1 = FUN_1098_0b82();
    *(undefined2 *)0x6314 = uVar2;
    *(undefined2 *)0x6312 = uVar1;
  }
  else {
    FUN_1098_17ad();
    FUN_1098_17ad();
    FUN_1000_4831(in_stack_0000000c);
    FUN_1098_0d9f(*(undefined2 *)0x6316,*(undefined2 *)0x6318);
    FUN_1000_4831();
    FUN_1098_0d9f();
    FUN_1098_1798();
  }
  FUN_1098_1798();
  FUN_1090_0000();
  FUN_1098_19ce();
  FUN_1090_003a();
  return;
}


