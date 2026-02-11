/* Function: FUN_10a8_0fff at 10a8:0fff */

int __cdecl16far FUN_10a8_0fff(int param_1)

{
  char cVar1;
  byte extraout_AH;
  byte extraout_AH_00;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_204 [256];
  undefined1 local_104 [242];
  undefined2 uStack_12;
  char *pcStack_10;
  undefined1 *puStack_e;
  
  uVar2 = 0x1000;
  FUN_1000_41cb();
  if (param_1 == 0) {
    return (int)CONCAT31((uint3)extraout_AH,1);
  }
  _puStack_e = (undefined1 *)0xc81000;
  pcStack_10 = (char *)0x1033;
  FUN_10a8_0f13();
  _puStack_e = (undefined1 *)CONCAT22(param_1,0x1000);
  pcStack_10 = (char *)0x1041;
  cVar1 = FUN_10a8_0f3e();
  if (cVar1 == '\0') {
    _puStack_e = (undefined1 *)0x1000;
    pcStack_10 = (char *)0x1054;
    cVar1 = FUN_10a8_0f3e();
    if (cVar1 == '\0') {
      _puStack_e = (undefined1 *)CONCAT22(unaff_SS,local_204);
      pcStack_10 = (char *)0x1000;
      uVar2 = 0x10c0;
      uStack_12 = 0x106a;
      FUN_10c0_0d2e();
    }
    _puStack_e = (undefined1 *)(long)param_1;
    uStack_12 = 0x107e;
    pcStack_10 = (char *)uVar2;
    FUN_1120_1498();
    _puStack_e = (undefined1 *)CONCAT22(unaff_SS,local_204);
    pcStack_10 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
    uVar2 = 0x10c0;
    uStack_12 = 0x1092;
    FUN_10c0_0cbc();
  }
  _puStack_e = (undefined1 *)CONCAT22(unaff_SS,local_104);
  uStack_12 = 0x10a6;
  pcStack_10 = (char *)uVar2;
  FUN_10c0_0cbc();
  _puStack_e = (undefined1 *)0x10c010b3;
  FUN_10a8_0df0();
  *(undefined1 *)0x71ba = 1;
  return (uint)extraout_AH_00 << 8;
}


